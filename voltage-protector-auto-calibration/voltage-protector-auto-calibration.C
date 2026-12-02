#include "SYSCFG.h"
#define _XTAL_FREQ 32000000UL

// ===================== voltages ======================
unsigned int ADC_HIGH_OUT;
unsigned int ADC_HIGH_IN;
unsigned int ADC_LOW_OUT;
unsigned int ADC_LOW_IN;

// ===================== pins ==========================
#define LED_RED     PC2
#define LED_YELLOW  PC3
#define LED_GREEN   PA6
#define OUT_PUT     PA0
#define ADC_PIN     PA1
#define CONFIG_PIN  PC1

// ===================== EEPROM ==========================
#define EEPROM_MAGIC       0xA5
#define EEPROM_ADDR_MAGIC  0x00
#define EEPROM_ADDR_SCEN   0x01
#define EEPROM_ADDR_CSUM   0x02
#define EEPROM_ADDR_ADC220_L  0x10
#define EEPROM_ADDR_ADC220_H  0x11
#define EEPROM_ADDR_CAL_FLAG  0x12

// ===================== LED Helpers =====================
static void red_on(void){ LED_RED = 1; }
static void red_off(void){ LED_RED = 0; }

static void yellow_on(void){ LED_YELLOW = 0; }  
static void yellow_off(void){ LED_YELLOW = 1; }

static void green_on(void){ LED_GREEN = 1; }
static void green_off(void){ LED_GREEN = 0; }

static void OUT_PUT_on(void){ OUT_PUT = 1; }
static void OUT_PUT_off(void){ OUT_PUT = 0; }

static void all_off(void){ red_off(); green_off(); yellow_off(); OUT_PUT_off(); }
static void all_LED_on(void){ red_on(); green_on(); yellow_on();}
static void all_LED_off(void){ red_off(); green_off(); yellow_off();}

// ===================== ADC =============================
static void adc_init_an1_int3v(void)
{
    TRISA |= (1<<1);   
    ANSEL |= (1<<1);   

    ADCON1 = 0b00100000;  
    ADCON0 = 0b11000101;  
    __delay_us(500);  
}

static unsigned int adc_read_10bit(void)
{
    ADCON0 |= (1<<1);       
    while(ADCON0 & (1<<1)); 
    return (((unsigned int)ADRESH << 8) | ADRESL) & 0x03FF;
}

// ================= ADC Threshold Builder ===============
static void build_adc_thresholds(unsigned int adc220)
{
    unsigned long temp;

    temp = (unsigned long)adc220 * 175;
    ADC_LOW_OUT = (temp + 110) / 220;

    temp = (unsigned long)adc220 * 183;
    ADC_LOW_IN = (temp + 110) / 220;

    temp = (unsigned long)adc220 * 243;
    ADC_HIGH_IN = (temp + 110) / 220;

    temp = (unsigned long)adc220 * 250;
    ADC_HIGH_OUT = (temp + 110) / 220;
}

// ================= Calibration Error Blink =============
static void calibration_error(void)
{
    while(1)
    {
        green_on();
        yellow_off();
        red_on();
        __delay_ms(300);

        green_off();
        yellow_on();
        red_off();
        __delay_ms(300);
    }
}
// ================= Calibration Success Blink ============
static void calibration_Success(void)
{
	    for(unsigned char i=0;i<2;i++)      
    {
        red_on(); __delay_ms(200); red_off();
        yellow_on(); __delay_ms(200); yellow_off();
        green_on(); __delay_ms(200); green_off();
    }
}
// ===================== Boot animation ===================
void boot_animation(void)
{
    all_off();
    __delay_ms(500);

    for(unsigned char i=0;i<5;i++){
        all_LED_on(); 
        __delay_ms(500);
        all_LED_off(); 
        __delay_ms(500);
    }

    all_off();
}
// ===================== Auto Calibration =================
static void auto_calibration(void)
{
    unsigned long sum = 0;
    unsigned int adc220;

    yellow_on();   // Calibratig

    for(unsigned char i=0;i<64;i++)
    {
        sum += adc_read_10bit();
        __delay_ms(20);
    }

    adc220 = sum / 64;

    
    if(adc220 < 364 || adc220 > 437)    // acceptable voltage range
    {
        calibration_error();
    }

    eeprom_write(EEPROM_ADDR_ADC220_L, adc220 & 0xFF);
    eeprom_write(EEPROM_ADDR_ADC220_H, adc220 >> 8);
    eeprom_write(EEPROM_ADDR_CAL_FLAG, 0x55);

    build_adc_thresholds(adc220);
	yellow_off();
	calibration_Success();                // calibration ended successfully

}

// ===================== Load Calibration =================
static void load_calibration(void)
{
    unsigned int adc220;

    if(eeprom_read(EEPROM_ADDR_CAL_FLAG) != 0x55)
    {
        auto_calibration();
        return;
    }

    adc220 = eeprom_read(EEPROM_ADDR_ADC220_L);
    adc220 |= ((unsigned int)eeprom_read(EEPROM_ADDR_ADC220_H) << 8);

    if(adc220 < 364 || adc220 > 437)
    {
        auto_calibration();
        return;
    }

    build_adc_thresholds(adc220);
}

// ===================== Power Init ======================
static void init_hw(void)
{
    OSCCON  = 0b01111000;  
    CMCON0  = 0b00000111;  

    TRISA &= ~((1<<0) | (1<<6));  
    TRISC &= ~((1<<3) | (1<<2) | (0<<1));             

    ANSEL = 1<<1;

    all_off();
}

// ===================== EEPROM Functions =================
void eeprom_write(unsigned char addr, unsigned char data)
{
    GIE = 0;           
    EEADR = addr;       
    EEDAT = data;       
    EEIF = 0;           
    WREN1 = 1; WREN2 = 1; WREN3 = 1;  
    WR = 1;             
    while(WR);          
    WREN1 = WREN2 = WREN3 = 0; 
    GIE = 1;            
}

unsigned char eeprom_read(unsigned char addr)
{
    EEADR = addr;
    RD = 1;
    return EEDAT;
}

static void eeprom_save_scenario(unsigned char scen)
{
    unsigned char checksum = scen ^ EEPROM_MAGIC;

    eeprom_write(EEPROM_ADDR_MAGIC, EEPROM_MAGIC);
    eeprom_write(EEPROM_ADDR_SCEN, scen);
    eeprom_write(EEPROM_ADDR_CSUM, checksum);
}

static unsigned char eeprom_load_scenario(void)
{
    unsigned char magic = eeprom_read(EEPROM_ADDR_MAGIC);
    unsigned char scen  = eeprom_read(EEPROM_ADDR_SCEN);
    unsigned char csum  = eeprom_read(EEPROM_ADDR_CSUM);

    if(magic != EEPROM_MAGIC) return 2;
    if((scen ^ EEPROM_MAGIC) != csum) return 2;
    if(scen < 1 || scen > 3) return 2;

    return scen;
}

// ===================== scenario ========================
#define SCENARIO_1_DELAY 10
#define SCENARIO_2_DELAY 45
#define SCENARIO_3_DELAY 270

unsigned char selected_scenario = 2;
unsigned int delay_seconds = SCENARIO_2_DELAY;

// ===================== Listening Mode ==================
static unsigned char listen_for_scenario(void)
{
    unsigned char pulse_count = 0;
    unsigned int timeout = 0;

    while(timeout < (60*1000))
    {
        if(CONFIG_PIN == 1) 
        {
            unsigned int high_time = 0;            

            while(CONFIG_PIN == 1)
            {
                __delay_ms(1);
                high_time++;
            }

            if(high_time >= 800)
            {
                if(pulse_count == 0) pulse_count = 1;
                if(pulse_count > 3) pulse_count = 3;
                return pulse_count;
            }
            else if(high_time >= 80 && high_time <= 200) 
            {
                pulse_count++;
                if(pulse_count > 3) pulse_count = 3;

                yellow_on();
                __delay_ms(150);
                yellow_off();
            }
        }

        __delay_ms(1);
        timeout++;
    }

    if(pulse_count == 0) pulse_count = 1;
    if(pulse_count > 3) pulse_count = 3;

    return pulse_count;
}

static void check_config_mode(void)
{
    if(CONFIG_PIN == 1)
    {
        for(unsigned char i=0;i<3;i++){
            red_on();  __delay_ms(300);
            red_off(); __delay_ms(300);
        }

        selected_scenario = listen_for_scenario();

        switch(selected_scenario){
            case 1: delay_seconds = SCENARIO_1_DELAY; break;
            case 2: delay_seconds = SCENARIO_2_DELAY; break;
            default: delay_seconds = SCENARIO_3_DELAY; break;
        }

        eeprom_save_scenario(selected_scenario);
    }
}

// ===================== State Machine ==================
typedef enum {
    ST_FAULT_HIGH = 0,
    ST_FAULT_LOW,
    ST_COUNTDOWN,
    ST_ON
} state_t;



// ===================== MAIN =============================
 void main(void)
{
    init_hw();
    adc_init_an1_int3v();
    boot_animation();
    load_calibration();
    selected_scenario = eeprom_load_scenario();

    switch(selected_scenario){
        case 1: delay_seconds = SCENARIO_1_DELAY; break;
        case 2: delay_seconds = SCENARIO_2_DELAY; break;
        default: delay_seconds = SCENARIO_3_DELAY; break;
    }

    check_config_mode();  

    state_t st = ST_COUNTDOWN;

    while(1)
    {
        unsigned int adc = adc_read_10bit();

        switch(st)
        {
            case ST_FAULT_HIGH:
                green_off(); yellow_off(); OUT_PUT_off();  
                red_on();

                if(adc <= ADC_HIGH_IN){
                    red_off();
                    st = ST_COUNTDOWN;
                }

                __delay_ms(50);
            break;

            case ST_FAULT_LOW:
                green_off(); yellow_off(); OUT_PUT_off();  

                red_on();  __delay_ms(250);
                red_off(); __delay_ms(250);

                if(adc >= ADC_LOW_IN)
                    st = ST_COUNTDOWN;
            break;

            case ST_COUNTDOWN:
            {
                green_off(); OUT_PUT_off();  
                red_off();

                for(unsigned int sec=0; sec<delay_seconds; sec++)
                {
                    adc = adc_read_10bit();

                    if(adc > ADC_HIGH_OUT){
                        yellow_off();
                        st = ST_FAULT_HIGH;
                        break;
                    }

                    if(adc < ADC_LOW_OUT){
                        yellow_off();
                        st = ST_FAULT_LOW;
                        break;
                    }

                    yellow_on();  __delay_ms(200);
                    yellow_off(); __delay_ms(800);
                }

                if(st == ST_COUNTDOWN){
                    yellow_off();
                    st = ST_ON;
                }
            }
            break;

            case ST_ON:
                red_off(); yellow_off(); green_on(); OUT_PUT_on();  

                adc = adc_read_10bit();

                if(adc > ADC_HIGH_OUT){
                    green_off();
                    OUT_PUT_off();
                    st = ST_FAULT_HIGH;
                }
                else if(adc < ADC_LOW_OUT){
                    green_off();
                    OUT_PUT_off();
                    st = ST_FAULT_LOW;
                }

                __delay_ms(100);
            break;
        }
    }
}
