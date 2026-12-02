//Deviec:FT61EC2X
//-----------------------Variable---------------------------------
		_PA0		EQU		05H
		_PA6		EQU		05H
		_PC1		EQU		07H
		_PC2		EQU		07H
		_PC3		EQU		07H
		_GIE		EQU		0BH
		_EEIF		EQU		0CH
		_RD		EQU		9CH
		_WREN1		EQU		9CH
		_WREN2		EQU		9CH
		_WREN3		EQU		9CH
		_WR		EQU		9DH
		_ADC_HIGH_OUT		EQU		47H
		_ADC_HIGH_IN		EQU		45H
		_ADC_LOW_OUT		EQU		43H
		_ADC_LOW_IN		EQU		41H
		_selected_scenario		EQU		7DH
		_delay_seconds		EQU		49H
//		main@sec		EQU		3CH
//		main@adc		EQU		3FH
//		main@st		EQU		3EH
//		load_calibration@adc220		EQU		37H
//		auto_calibration@i		EQU		32H
//		auto_calibration@sum		EQU		2EH
//		auto_calibration@adc220		EQU		33H
//		calibration_Success@i		EQU		73H
//		build_adc_thresholds@temp		EQU		26H
//		build_adc_thresholds@adc220		EQU		20H
//		___lmul@product		EQU		78H
//		___lmul@multiplier		EQU		70H
//		___lmul@multiplicand		EQU		74H
//		___lldiv@quotient		EQU		78H
//		___lldiv@counter		EQU		7CH
//		___lldiv@divisor		EQU		70H
//		___lldiv@dividend		EQU		74H
//		eeprom_load_scenario@scen		EQU		73H
//		eeprom_load_scenario@csum		EQU		72H
//		eeprom_load_scenario@magic		EQU		71H
//		eeprom_read@addr		EQU		70H
//		eeprom_read@addr		EQU		70H
//		eeprom_read@addr		EQU		70H
//		check_config_mode@i		EQU		7BH
//		listen_for_scenario@high_time		EQU		75H
//		listen_for_scenario@timeout		EQU		73H
//		listen_for_scenario@pulse_count		EQU		77H
//		eeprom_save_scenario@scen		EQU		73H
//		eeprom_save_scenario@checksum		EQU		72H
//		eeprom_save_scenario@scen		EQU		73H
//		eeprom_save_scenario@scen		EQU		73H
//		eeprom_write@addr		EQU		71H
//		eeprom_write@addr		EQU		71H
//		eeprom_write@data		EQU		70H
//		eeprom_write@addr		EQU		71H
//		boot_animation@i		EQU		73H
//-----------------------Variable END---------------------------------

		LJUMP 	7F1H 			//0000 	3FF1
		LJUMP 	714H 			//0001 	3F14
		LJUMP 	733H 			//0002 	3F33
		LJUMP 	761H 			//0003 	3F61
		LJUMP 	7ACH 			//0004 	3FAC
		ORG		03B4H
		BSR 	5H,0 			//03B4 	1805
		RET		 					//03B5 	0004
		BCR 	7H,3 			//03B6 	1187
		RET		 					//03B7 	0004
		BCR 	5H,0 			//03B8 	1005
		RET		 					//03B9 	0004
		LCALL 	3C4H 			//03BA 	33C4
		LCALL 	3C0H 			//03BB 	33C0
		LJUMP 	3C8H 			//03BC 	3BC8
		LCALL 	3D0H 			//03BD 	33D0
		LCALL 	3CCH 			//03BE 	33CC
		LJUMP 	3B6H 			//03BF 	3BB6
		BCR 	STATUS,5 		//03C0 	1283
		BCR 	STATUS,6 		//03C1 	1303
		BCR 	5H,6 			//03C2 	1305
		RET		 					//03C3 	0004
		BCR 	STATUS,5 		//03C4 	1283
		BCR 	STATUS,6 		//03C5 	1303
		BCR 	7H,2 			//03C6 	1107
		RET		 					//03C7 	0004
		BCR 	STATUS,5 		//03C8 	1283
		BCR 	STATUS,6 		//03C9 	1303
		BSR 	7H,3 			//03CA 	1987
		RET		 					//03CB 	0004
		BCR 	STATUS,5 		//03CC 	1283
		BCR 	STATUS,6 		//03CD 	1303
		BSR 	5H,6 			//03CE 	1B05
		RET		 					//03CF 	0004
		BCR 	STATUS,5 		//03D0 	1283
		BCR 	STATUS,6 		//03D1 	1303
		BSR 	7H,2 			//03D2 	1907
		RET		 					//03D3 	0004
		LCALL 	3C4H 			//03D4 	33C4
		LCALL 	3C0H 			//03D5 	33C0
		LCALL 	3C8H 			//03D6 	33C8
		LJUMP 	3B8H 			//03D7 	3BB8
		STR 	70H 			//03D8 	01F0

		//;voltage-protector-auto-calibration.C: 206: EEADR = addr;
		BSR 	STATUS,5 		//03D9 	1A83
		STR 	1BH 			//03DA 	019B

		//;voltage-protector-auto-calibration.C: 207: RD = 1;
		BSR 	1CH,0 			//03DB 	181C

		//;voltage-protector-auto-calibration.C: 208: return EEDAT;
		LDR 	1AH,0 			//03DC 	081A
		RET		 					//03DD 	0004

		//;voltage-protector-auto-calibration.C: 179: OSCCON = 0b01111000;
		LDWI 	78H 			//03DE 	2A78
		BSR 	STATUS,5 		//03DF 	1A83
		STR 	FH 			//03E0 	018F

		//;voltage-protector-auto-calibration.C: 180: CMCON0 = 0b00000111;
		LDWI 	7H 			//03E1 	2A07
		BCR 	STATUS,5 		//03E2 	1283
		STR 	19H 			//03E3 	0199

		//;voltage-protector-auto-calibration.C: 182: TRISA &= ~((1<<0) | (1<<6));
		LDWI 	BEH 			//03E4 	2ABE
		BSR 	STATUS,5 		//03E5 	1A83
		ANDWR 	5H,1 			//03E6 	0285

		//;voltage-protector-auto-calibration.C: 183: TRISC &= ~((1<<3) | (1<<2) | (0<<1));
		LDWI 	F3H 			//03E7 	2AF3
		ANDWR 	7H,1 			//03E8 	0287

		//;voltage-protector-auto-calibration.C: 185: ANSEL = 1<<1;
		LDWI 	2H 			//03E9 	2A02
		STR 	11H 			//03EA 	0191

		//;voltage-protector-auto-calibration.C: 187: all_off();
		LJUMP 	3D4H 			//03EB 	3BD4

		//;voltage-protector-auto-calibration.C: 281: if(pulse_count > 3) pulse_count = 3;
		//;voltage-protector-auto-calibration.C: 278: }
		//;voltage-protector-auto-calibration.C: 280: if(pulse_count == 0) pulse_count = 1;
		STR 	73H 			//03EC 	01F3

		//;voltage-protector-auto-calibration.C: 213: unsigned char checksum = scen ^ 0xA5;
		XORWI 	A5H 			//03ED 	26A5
		STR 	72H 			//03EE 	01F2

		//;voltage-protector-auto-calibration.C: 215: eeprom_write(0x00, 0xA5);
		LDWI 	A5H 			//03EF 	2AA5
		STR 	70H 			//03F0 	01F0
		LDWI 	0H 			//03F1 	2A00
		LCALL 	41DH 			//03F2 	341D

		//;voltage-protector-auto-calibration.C: 216: eeprom_write(0x01, scen);
		LDR 	73H,0 			//03F3 	0873
		STR 	70H 			//03F4 	01F0
		LDWI 	1H 			//03F5 	2A01
		LCALL 	41DH 			//03F6 	341D

		//;voltage-protector-auto-calibration.C: 217: eeprom_write(0x02, checksum);
		LDR 	72H,0 			//03F7 	0872
		STR 	70H 			//03F8 	01F0
		LDWI 	2H 			//03F9 	2A02
		LJUMP 	41DH 			//03FA 	3C1D

		//;voltage-protector-auto-calibration.C: 57: ADCON0 |= (1<<1);
		BCR 	STATUS,5 		//03FB 	1283
		BCR 	STATUS,6 		//03FC 	1303
		BSR 	1FH,1 			//03FD 	189F

		//;voltage-protector-auto-calibration.C: 58: while(ADCON0 & (1<<1));
		BTSC 	1FH,1 			//03FE 	149F
		LJUMP 	3FEH 			//03FF 	3BFE

		//;voltage-protector-auto-calibration.C: 59: return (((unsigned int)ADRESH << 8) | ADRESL)
		//+                           & 0x03FF;
		LDR 	1EH,0 			//0400 	081E
		STR 	71H 			//0401 	01F1
		CLRR 	70H 			//0402 	0170
		BSR 	STATUS,5 		//0403 	1A83
		LDR 	1EH,0 			//0404 	081E
		IORWR 	70H,1 			//0405 	03F0
		LDWI 	FFH 			//0406 	2AFF
		ANDWR 	70H,1 			//0407 	02F0
		LDWI 	3H 			//0408 	2A03
		ANDWR 	71H,1 			//0409 	02F1
		RET		 					//040A 	0004

		//;voltage-protector-auto-calibration.C: 47: TRISA |= (1<<1);
		BSR 	STATUS,5 		//040B 	1A83
		BSR 	5H,1 			//040C 	1885

		//;voltage-protector-auto-calibration.C: 48: ANSEL |= (1<<1);
		BSR 	11H,1 			//040D 	1891

		//;voltage-protector-auto-calibration.C: 50: ADCON1 = 0b00100000;
		LDWI 	20H 			//040E 	2A20
		STR 	1FH 			//040F 	019F

		//;voltage-protector-auto-calibration.C: 51: ADCON0 = 0b11000101;
		LDWI 	C5H 			//0410 	2AC5
		BCR 	STATUS,5 		//0411 	1283
		STR 	1FH 			//0412 	019F

		//;voltage-protector-auto-calibration.C: 52: _delay((unsigned long)((500)*(32000000UL/4000
		//+                          000.0)));
		LDWI 	6H 			//0413 	2A06
		STR 	71H 			//0414 	01F1
		LDWI 	30H 			//0415 	2A30
		STR 	70H 			//0416 	01F0
		DECRSZ 	70H,1 		//0417 	0EF0
		LJUMP 	417H 			//0418 	3C17
		DECRSZ 	71H,1 		//0419 	0EF1
		LJUMP 	417H 			//041A 	3C17
		NOP		 					//041B 	0000
		RET		 					//041C 	0004
		STR 	71H 			//041D 	01F1

		//;voltage-protector-auto-calibration.C: 193: GIE = 0;
		BCR 	INTCON,7 		//041E 	138B

		//;voltage-protector-auto-calibration.C: 194: EEADR = addr;
		BSR 	STATUS,5 		//041F 	1A83
		STR 	1BH 			//0420 	019B

		//;voltage-protector-auto-calibration.C: 195: EEDAT = data;
		LDR 	70H,0 			//0421 	0870
		STR 	1AH 			//0422 	019A

		//;voltage-protector-auto-calibration.C: 196: EEIF = 0;
		BCR 	STATUS,5 		//0423 	1283
		BCR 	CH,7 			//0424 	138C

		//;voltage-protector-auto-calibration.C: 197: WREN1 = 1; WREN2 = 1; WREN3 = 1;
		BSR 	STATUS,5 		//0425 	1A83
		BSR 	1CH,2 			//0426 	191C
		BSR 	1CH,4 			//0427 	1A1C
		BSR 	1CH,5 			//0428 	1A9C

		//;voltage-protector-auto-calibration.C: 198: WR = 1;
		BSR 	1DH,0 			//0429 	181D

		//;voltage-protector-auto-calibration.C: 199: while(WR);
		BTSC 	1DH,0 			//042A 	141D
		LJUMP 	42AH 			//042B 	3C2A

		//;voltage-protector-auto-calibration.C: 200: WREN1 = WREN2 = WREN3 = 0;
		BCR 	1CH,5 			//042C 	129C
		BCR 	1CH,4 			//042D 	121C
		BCR 	1CH,2 			//042E 	111C

		//;voltage-protector-auto-calibration.C: 201: GIE = 1;
		BSR 	INTCON,7 		//042F 	1B8B
		RET		 					//0430 	0004

		//;voltage-protector-auto-calibration.C: 222: unsigned char magic = eeprom_read(0x00);
		LDWI 	0H 			//0431 	2A00
		LCALL 	3D8H 			//0432 	33D8
		STR 	71H 			//0433 	01F1

		//;voltage-protector-auto-calibration.C: 223: unsigned char scen = eeprom_read(0x01);
		LDWI 	1H 			//0434 	2A01
		LCALL 	3D8H 			//0435 	33D8
		STR 	73H 			//0436 	01F3

		//;voltage-protector-auto-calibration.C: 224: unsigned char csum = eeprom_read(0x02);
		LDWI 	2H 			//0437 	2A02
		LCALL 	3D8H 			//0438 	33D8
		STR 	72H 			//0439 	01F2

		//;voltage-protector-auto-calibration.C: 226: if(magic != 0xA5) return 2;
		LDWI 	A5H 			//043A 	2AA5
		XORWR 	71H,0 			//043B 	0471
		BTSS 	STATUS,2 		//043C 	1D03
		RETW 	2H 			//043D 	2102

		//;voltage-protector-auto-calibration.C: 227: if((scen ^ 0xA5) != csum) return 2;
		LDR 	73H,0 			//043E 	0873
		XORWI 	A5H 			//043F 	26A5
		XORWR 	72H,0 			//0440 	0472
		BTSS 	STATUS,2 		//0441 	1D03
		RETW 	2H 			//0442 	2102

		//;voltage-protector-auto-calibration.C: 228: if(scen < 1 || scen > 3) return 2;
		LDR 	73H,0 			//0443 	0873
		BTSC 	STATUS,2 		//0444 	1503
		RETW 	2H 			//0445 	2102
		LDWI 	4H 			//0446 	2A04
		SUBWR 	73H,0 			//0447 	0C73
		BTSC 	STATUS,0 		//0448 	1403
		RETW 	2H 			//0449 	2102

		//;voltage-protector-auto-calibration.C: 230: return scen;
		LDR 	73H,0 			//044A 	0873
		RET		 					//044B 	0004

		//;voltage-protector-auto-calibration.C: 83: while(1)
		//;voltage-protector-auto-calibration.C: 84: {
		//;voltage-protector-auto-calibration.C: 85: green_on();
		LCALL 	3CCH 			//044C 	33CC

		//;voltage-protector-auto-calibration.C: 86: yellow_off();
		LCALL 	3C8H 			//044D 	33C8

		//;voltage-protector-auto-calibration.C: 87: red_on();
		LCALL 	3D0H 			//044E 	33D0

		//;voltage-protector-auto-calibration.C: 88: _delay((unsigned long)((300)*(32000000UL/4000
		//+                          .0)));
		LDWI 	DH 			//044F 	2A0D
		STR 	72H 			//0450 	01F2
		LDWI 	2DH 			//0451 	2A2D
		STR 	71H 			//0452 	01F1
		LDWI 	D7H 			//0453 	2AD7
		STR 	70H 			//0454 	01F0
		DECRSZ 	70H,1 		//0455 	0EF0
		LJUMP 	455H 			//0456 	3C55
		DECRSZ 	71H,1 		//0457 	0EF1
		LJUMP 	455H 			//0458 	3C55
		DECRSZ 	72H,1 		//0459 	0EF2
		LJUMP 	455H 			//045A 	3C55
		LJUMP 	45CH 			//045B 	3C5C

		//;voltage-protector-auto-calibration.C: 90: green_off();
		LCALL 	3C0H 			//045C 	33C0

		//;voltage-protector-auto-calibration.C: 91: yellow_on();
		LCALL 	3B6H 			//045D 	33B6

		//;voltage-protector-auto-calibration.C: 92: red_off();
		LCALL 	3C4H 			//045E 	33C4

		//;voltage-protector-auto-calibration.C: 93: _delay((unsigned long)((300)*(32000000UL/4000
		//+                          .0)));
		LDWI 	DH 			//045F 	2A0D
		STR 	72H 			//0460 	01F2
		LDWI 	2DH 			//0461 	2A2D
		STR 	71H 			//0462 	01F1
		LDWI 	D7H 			//0463 	2AD7
		STR 	70H 			//0464 	01F0
		DECRSZ 	70H,1 		//0465 	0EF0
		LJUMP 	465H 			//0466 	3C65
		DECRSZ 	71H,1 		//0467 	0EF1
		LJUMP 	465H 			//0468 	3C65
		DECRSZ 	72H,1 		//0469 	0EF2
		LJUMP 	465H 			//046A 	3C65
		LJUMP 	46CH 			//046B 	3C6C
		BCR 	STATUS,5 		//046C 	1283
		BCR 	STATUS,6 		//046D 	1303
		LJUMP 	44CH 			//046E 	3C4C

		//;voltage-protector-auto-calibration.C: 156: unsigned int adc220;
		//;voltage-protector-auto-calibration.C: 158: if(eeprom_read(0x12) != 0x55)
		LDWI 	12H 			//046F 	2A12
		LCALL 	3D8H 			//0470 	33D8
		XORWI 	55H 			//0471 	2655
		BTSC 	STATUS,2 		//0472 	1503
		LJUMP 	475H 			//0473 	3C75

		//;voltage-protector-auto-calibration.C: 159: {
		//;voltage-protector-auto-calibration.C: 160: auto_calibration();
		LJUMP 	683H 			//0474 	3E83

		//;voltage-protector-auto-calibration.C: 162: }
		//;voltage-protector-auto-calibration.C: 164: adc220 = eeprom_read(0x10);
		LDWI 	10H 			//0475 	2A10
		LCALL 	3D8H 			//0476 	33D8
		BCR 	STATUS,5 		//0477 	1283
		STR 	37H 			//0478 	01B7
		LDWI 	11H 			//0479 	2A11
		CLRR 	38H 			//047A 	0138

		//;voltage-protector-auto-calibration.C: 165: adc220 |= ((unsigned int)eeprom_read(0x11) <
		//+                          < 8);
		LCALL 	3D8H 			//047B 	33D8
		BCR 	STATUS,5 		//047C 	1283
		STR 	35H 			//047D 	01B5
		CLRR 	36H 			//047E 	0136
		STR 	36H 			//047F 	01B6
		CLRR 	35H 			//0480 	0135
		LDR 	35H,0 			//0481 	0835
		IORWR 	37H,1 			//0482 	03B7
		LDR 	36H,0 			//0483 	0836
		IORWR 	38H,1 			//0484 	03B8

		//;voltage-protector-auto-calibration.C: 167: if(adc220 < 364 || adc220 > 437)
		LDWI 	1H 			//0485 	2A01
		SUBWR 	38H,0 			//0486 	0C38
		LDWI 	6CH 			//0487 	2A6C
		BTSC 	STATUS,2 		//0488 	1503
		SUBWR 	37H,0 			//0489 	0C37
		BTSS 	STATUS,0 		//048A 	1C03
		LJUMP 	474H 			//048B 	3C74
		LDWI 	1H 			//048C 	2A01
		SUBWR 	38H,0 			//048D 	0C38
		LDWI 	B6H 			//048E 	2AB6
		BTSC 	STATUS,2 		//048F 	1503
		SUBWR 	37H,0 			//0490 	0C37
		BTSC 	STATUS,0 		//0491 	1403
		LJUMP 	474H 			//0492 	3C74

		//;voltage-protector-auto-calibration.C: 171: }
		//;voltage-protector-auto-calibration.C: 173: build_adc_thresholds(adc220);
		LDR 	38H,0 			//0493 	0838
		STR 	21H 			//0494 	01A1
		LDR 	37H,0 			//0495 	0837
		STR 	20H 			//0496 	01A0
		LJUMP 	5B8H 			//0497 	3DB8

		//;voltage-protector-auto-calibration.C: 109: all_off();
		LCALL 	3D4H 			//0498 	33D4

		//;voltage-protector-auto-calibration.C: 110: _delay((unsigned long)((500)*(32000000UL/400
		//+                          0.0)));
		LDWI 	15H 			//0499 	2A15
		STR 	72H 			//049A 	01F2
		LDWI 	4BH 			//049B 	2A4B
		STR 	71H 			//049C 	01F1
		LDWI 	BEH 			//049D 	2ABE
		STR 	70H 			//049E 	01F0
		DECRSZ 	70H,1 		//049F 	0EF0
		LJUMP 	49FH 			//04A0 	3C9F
		DECRSZ 	71H,1 		//04A1 	0EF1
		LJUMP 	49FH 			//04A2 	3C9F
		DECRSZ 	72H,1 		//04A3 	0EF2
		LJUMP 	49FH 			//04A4 	3C9F
		NOP		 					//04A5 	0000

		//;voltage-protector-auto-calibration.C: 112: for(unsigned char i=0;i<5;i++){
		CLRR 	73H 			//04A6 	0173

		//;voltage-protector-auto-calibration.C: 113: all_LED_on();
		LCALL 	3BDH 			//04A7 	33BD

		//;voltage-protector-auto-calibration.C: 114: _delay((unsigned long)((500)*(32000000UL/400
		//+                          0.0)));
		LDWI 	15H 			//04A8 	2A15
		STR 	72H 			//04A9 	01F2
		LDWI 	4BH 			//04AA 	2A4B
		STR 	71H 			//04AB 	01F1
		LDWI 	BEH 			//04AC 	2ABE
		STR 	70H 			//04AD 	01F0
		DECRSZ 	70H,1 		//04AE 	0EF0
		LJUMP 	4AEH 			//04AF 	3CAE
		DECRSZ 	71H,1 		//04B0 	0EF1
		LJUMP 	4AEH 			//04B1 	3CAE
		DECRSZ 	72H,1 		//04B2 	0EF2
		LJUMP 	4AEH 			//04B3 	3CAE
		NOP		 					//04B4 	0000

		//;voltage-protector-auto-calibration.C: 115: all_LED_off();
		LCALL 	3BAH 			//04B5 	33BA

		//;voltage-protector-auto-calibration.C: 116: _delay((unsigned long)((500)*(32000000UL/400
		//+                          0.0)));
		LDWI 	15H 			//04B6 	2A15
		STR 	72H 			//04B7 	01F2
		LDWI 	4BH 			//04B8 	2A4B
		STR 	71H 			//04B9 	01F1
		LDWI 	BEH 			//04BA 	2ABE
		STR 	70H 			//04BB 	01F0
		DECRSZ 	70H,1 		//04BC 	0EF0
		LJUMP 	4BCH 			//04BD 	3CBC
		DECRSZ 	71H,1 		//04BE 	0EF1
		LJUMP 	4BCH 			//04BF 	3CBC
		DECRSZ 	72H,1 		//04C0 	0EF2
		LJUMP 	4BCH 			//04C1 	3CBC
		NOP		 					//04C2 	0000
		LDWI 	5H 			//04C3 	2A05
		INCR	73H,1 			//04C4 	09F3
		SUBWR 	73H,0 			//04C5 	0C73
		BTSS 	STATUS,0 		//04C6 	1C03
		LJUMP 	4A7H 			//04C7 	3CA7

		//;voltage-protector-auto-calibration.C: 117: }
		//;voltage-protector-auto-calibration.C: 119: all_off();
		LJUMP 	3D4H 			//04C8 	3BD4
		CLRR 	78H 			//04C9 	0178
		CLRR 	79H 			//04CA 	0179
		CLRR 	7AH 			//04CB 	017A
		CLRR 	7BH 			//04CC 	017B
		BTSS 	70H,0 			//04CD 	1C70
		LJUMP 	4E3H 			//04CE 	3CE3
		LDR 	74H,0 			//04CF 	0874
		ADDWR 	78H,1 			//04D0 	0BF8
		LDR 	75H,0 			//04D1 	0875
		BCR 	STATUS,2 		//04D2 	1103
		BTSC 	STATUS,0 		//04D3 	1403
		ADDWI 	1H 			//04D4 	2701
		BTSS 	STATUS,2 		//04D5 	1D03
		ADDWR 	79H,1 			//04D6 	0BF9
		LDR 	76H,0 			//04D7 	0876
		BCR 	STATUS,2 		//04D8 	1103
		BTSC 	STATUS,0 		//04D9 	1403
		ADDWI 	1H 			//04DA 	2701
		BTSS 	STATUS,2 		//04DB 	1D03
		ADDWR 	7AH,1 			//04DC 	0BFA
		LDR 	77H,0 			//04DD 	0877
		BCR 	STATUS,2 		//04DE 	1103
		BTSC 	STATUS,0 		//04DF 	1403
		ADDWI 	1H 			//04E0 	2701
		BTSS 	STATUS,2 		//04E1 	1D03
		ADDWR 	7BH,1 			//04E2 	0BFB
		BCR 	STATUS,0 		//04E3 	1003
		RLR 	74H,1 			//04E4 	05F4
		RLR 	75H,1 			//04E5 	05F5
		RLR 	76H,1 			//04E6 	05F6
		RLR 	77H,1 			//04E7 	05F7
		BCR 	STATUS,0 		//04E8 	1003
		RRR	73H,1 			//04E9 	06F3
		RRR	72H,1 			//04EA 	06F2
		RRR	71H,1 			//04EB 	06F1
		RRR	70H,1 			//04EC 	06F0
		LDR 	73H,0 			//04ED 	0873
		IORWR 	72H,0 			//04EE 	0372
		IORWR 	71H,0 			//04EF 	0371
		IORWR 	70H,0 			//04F0 	0370
		BTSS 	STATUS,2 		//04F1 	1D03
		LJUMP 	4CDH 			//04F2 	3CCD
		LDR 	7BH,0 			//04F3 	087B
		STR 	73H 			//04F4 	01F3
		LDR 	7AH,0 			//04F5 	087A
		STR 	72H 			//04F6 	01F2
		LDR 	79H,0 			//04F7 	0879
		STR 	71H 			//04F8 	01F1
		LDR 	78H,0 			//04F9 	0878
		STR 	70H 			//04FA 	01F0
		RET		 					//04FB 	0004

		//;voltage-protector-auto-calibration.C: 99: for(unsigned char i=0;i<2;i++)
		CLRR 	73H 			//04FC 	0173

		//;voltage-protector-auto-calibration.C: 100: {
		//;voltage-protector-auto-calibration.C: 101: red_on(); _delay((unsigned long)((200)*(3200
		//+                          0000UL/4000.0))); red_off();
		LCALL 	3D0H 			//04FD 	33D0
		LDWI 	9H 			//04FE 	2A09
		STR 	72H 			//04FF 	01F2
		LDWI 	1EH 			//0500 	2A1E
		STR 	71H 			//0501 	01F1
		LDWI 	E4H 			//0502 	2AE4
		STR 	70H 			//0503 	01F0
		DECRSZ 	70H,1 		//0504 	0EF0
		LJUMP 	504H 			//0505 	3D04
		DECRSZ 	71H,1 		//0506 	0EF1
		LJUMP 	504H 			//0507 	3D04
		DECRSZ 	72H,1 		//0508 	0EF2
		LJUMP 	504H 			//0509 	3D04
		NOP		 					//050A 	0000
		LCALL 	3C4H 			//050B 	33C4

		//;voltage-protector-auto-calibration.C: 102: yellow_on(); _delay((unsigned long)((200)*(3
		//+                          2000000UL/4000.0))); yellow_off();
		LCALL 	3B6H 			//050C 	33B6
		LDWI 	9H 			//050D 	2A09
		STR 	72H 			//050E 	01F2
		LDWI 	1EH 			//050F 	2A1E
		STR 	71H 			//0510 	01F1
		LDWI 	E4H 			//0511 	2AE4
		STR 	70H 			//0512 	01F0
		DECRSZ 	70H,1 		//0513 	0EF0
		LJUMP 	513H 			//0514 	3D13
		DECRSZ 	71H,1 		//0515 	0EF1
		LJUMP 	513H 			//0516 	3D13
		DECRSZ 	72H,1 		//0517 	0EF2
		LJUMP 	513H 			//0518 	3D13
		NOP		 					//0519 	0000
		LCALL 	3C8H 			//051A 	33C8

		//;voltage-protector-auto-calibration.C: 103: green_on(); _delay((unsigned long)((200)*(32
		//+                          000000UL/4000.0))); green_off();
		LCALL 	3CCH 			//051B 	33CC
		LDWI 	9H 			//051C 	2A09
		STR 	72H 			//051D 	01F2
		LDWI 	1EH 			//051E 	2A1E
		STR 	71H 			//051F 	01F1
		LDWI 	E4H 			//0520 	2AE4
		STR 	70H 			//0521 	01F0
		DECRSZ 	70H,1 		//0522 	0EF0
		LJUMP 	522H 			//0523 	3D22
		DECRSZ 	71H,1 		//0524 	0EF1
		LJUMP 	522H 			//0525 	3D22
		DECRSZ 	72H,1 		//0526 	0EF2
		LJUMP 	522H 			//0527 	3D22
		NOP		 					//0528 	0000
		LCALL 	3C0H 			//0529 	33C0
		LDWI 	2H 			//052A 	2A02
		INCR	73H,1 			//052B 	09F3
		SUBWR 	73H,0 			//052C 	0C73
		BTSC 	STATUS,0 		//052D 	1403
		RET		 					//052E 	0004
		LJUMP 	4FDH 			//052F 	3CFD

		//;voltage-protector-auto-calibration.C: 288: if(PC1 == 1)
		BTSS 	7H,1 			//0530 	1C87
		RET		 					//0531 	0004

		//;voltage-protector-auto-calibration.C: 289: {
		//;voltage-protector-auto-calibration.C: 290: for(unsigned char i=0;i<3;i++){
		CLRR 	7BH 			//0532 	017B

		//;voltage-protector-auto-calibration.C: 291: red_on(); _delay((unsigned long)((300)*(3200
		//+                          0000UL/4000.0)));
		LCALL 	3D0H 			//0533 	33D0
		LDWI 	DH 			//0534 	2A0D
		STR 	7AH 			//0535 	01FA
		LDWI 	2DH 			//0536 	2A2D
		STR 	79H 			//0537 	01F9
		LDWI 	D7H 			//0538 	2AD7
		STR 	78H 			//0539 	01F8
		DECRSZ 	78H,1 		//053A 	0EF8
		LJUMP 	53AH 			//053B 	3D3A
		DECRSZ 	79H,1 		//053C 	0EF9
		LJUMP 	53AH 			//053D 	3D3A
		DECRSZ 	7AH,1 		//053E 	0EFA
		LJUMP 	53AH 			//053F 	3D3A
		LJUMP 	541H 			//0540 	3D41

		//;voltage-protector-auto-calibration.C: 292: red_off(); _delay((unsigned long)((300)*(320
		//+                          00000UL/4000.0)));
		LCALL 	3C4H 			//0541 	33C4
		LDWI 	DH 			//0542 	2A0D
		STR 	7AH 			//0543 	01FA
		LDWI 	2DH 			//0544 	2A2D
		STR 	79H 			//0545 	01F9
		LDWI 	D7H 			//0546 	2AD7
		STR 	78H 			//0547 	01F8
		DECRSZ 	78H,1 		//0548 	0EF8
		LJUMP 	548H 			//0549 	3D48
		DECRSZ 	79H,1 		//054A 	0EF9
		LJUMP 	548H 			//054B 	3D48
		DECRSZ 	7AH,1 		//054C 	0EFA
		LJUMP 	548H 			//054D 	3D48
		LJUMP 	54FH 			//054E 	3D4F
		LDWI 	3H 			//054F 	2A03
		INCR	7BH,1 			//0550 	09FB
		SUBWR 	7BH,0 			//0551 	0C7B
		BTSS 	STATUS,0 		//0552 	1C03
		LJUMP 	533H 			//0553 	3D33

		//;voltage-protector-auto-calibration.C: 293: }
		//;voltage-protector-auto-calibration.C: 295: selected_scenario = listen_for_scenario();
		LCALL 	61DH 			//0554 	361D
		STR 	7DH 			//0555 	01FD

		//;voltage-protector-auto-calibration.C: 297: switch(selected_scenario){
		LJUMP 	566H 			//0556 	3D66
		LDWI 	AH 			//0557 	2A0A
		LJUMP 	55AH 			//0558 	3D5A
		LDWI 	2DH 			//0559 	2A2D
		BCR 	STATUS,5 		//055A 	1283
		BCR 	STATUS,6 		//055B 	1303
		STR 	49H 			//055C 	01C9
		CLRR 	4AH 			//055D 	014A
		LJUMP 	56EH 			//055E 	3D6E
		LDWI 	EH 			//055F 	2A0E
		BCR 	STATUS,5 		//0560 	1283
		BCR 	STATUS,6 		//0561 	1303
		STR 	49H 			//0562 	01C9
		LDWI 	1H 			//0563 	2A01
		STR 	4AH 			//0564 	01CA
		LJUMP 	56EH 			//0565 	3D6E
		LDR 	7DH,0 			//0566 	087D
		XORWI 	1H 			//0567 	2601
		BTSC 	STATUS,2 		//0568 	1503
		LJUMP 	557H 			//0569 	3D57
		XORWI 	3H 			//056A 	2603
		BTSC 	STATUS,2 		//056B 	1503
		LJUMP 	559H 			//056C 	3D59
		LJUMP 	55FH 			//056D 	3D5F

		//;voltage-protector-auto-calibration.C: 303: eeprom_save_scenario(selected_scenario);
		LDR 	7DH,0 			//056E 	087D
		LJUMP 	3ECH 			//056F 	3BEC
		CLRR 	78H 			//0570 	0178
		CLRR 	79H 			//0571 	0179
		CLRR 	7AH 			//0572 	017A
		CLRR 	7BH 			//0573 	017B
		LDR 	73H,0 			//0574 	0873
		IORWR 	72H,0 			//0575 	0372
		IORWR 	71H,0 			//0576 	0371
		IORWR 	70H,0 			//0577 	0370
		BTSC 	STATUS,2 		//0578 	1503
		LJUMP 	5AFH 			//0579 	3DAF
		CLRR 	7CH 			//057A 	017C
		INCR	7CH,1 			//057B 	09FC
		BTSC 	73H,7 			//057C 	17F3
		LJUMP 	584H 			//057D 	3D84
		BCR 	STATUS,0 		//057E 	1003
		RLR 	70H,1 			//057F 	05F0
		RLR 	71H,1 			//0580 	05F1
		RLR 	72H,1 			//0581 	05F2
		RLR 	73H,1 			//0582 	05F3
		LJUMP 	57BH 			//0583 	3D7B
		BCR 	STATUS,0 		//0584 	1003
		RLR 	78H,1 			//0585 	05F8
		RLR 	79H,1 			//0586 	05F9
		RLR 	7AH,1 			//0587 	05FA
		RLR 	7BH,1 			//0588 	05FB
		LDR 	73H,0 			//0589 	0873
		SUBWR 	77H,0 			//058A 	0C77
		BTSS 	STATUS,2 		//058B 	1D03
		LJUMP 	597H 			//058C 	3D97
		LDR 	72H,0 			//058D 	0872
		SUBWR 	76H,0 			//058E 	0C76
		BTSS 	STATUS,2 		//058F 	1D03
		LJUMP 	597H 			//0590 	3D97
		LDR 	71H,0 			//0591 	0871
		SUBWR 	75H,0 			//0592 	0C75
		BTSS 	STATUS,2 		//0593 	1D03
		LJUMP 	597H 			//0594 	3D97
		LDR 	70H,0 			//0595 	0870
		SUBWR 	74H,0 			//0596 	0C74
		BTSS 	STATUS,0 		//0597 	1C03
		LJUMP 	5A9H 			//0598 	3DA9
		LDR 	70H,0 			//0599 	0870
		SUBWR 	74H,1 			//059A 	0CF4
		LDR 	71H,0 			//059B 	0871
		BTSS 	STATUS,0 		//059C 	1C03
		INCRSZ 	71H,0 		//059D 	0A71
		SUBWR 	75H,1 			//059E 	0CF5
		LDR 	72H,0 			//059F 	0872
		BTSS 	STATUS,0 		//05A0 	1C03
		INCRSZ 	72H,0 		//05A1 	0A72
		SUBWR 	76H,1 			//05A2 	0CF6
		LDR 	73H,0 			//05A3 	0873
		BTSS 	STATUS,0 		//05A4 	1C03
		INCRSZ 	73H,0 		//05A5 	0A73
		SUBWR 	77H,1 			//05A6 	0CF7
		BSR 	78H,0 			//05A7 	1878
		BCR 	STATUS,0 		//05A8 	1003
		RRR	73H,1 			//05A9 	06F3
		RRR	72H,1 			//05AA 	06F2
		RRR	71H,1 			//05AB 	06F1
		RRR	70H,1 			//05AC 	06F0
		DECRSZ 	7CH,1 		//05AD 	0EFC
		LJUMP 	584H 			//05AE 	3D84
		LDR 	7BH,0 			//05AF 	087B
		STR 	73H 			//05B0 	01F3
		LDR 	7AH,0 			//05B1 	087A
		STR 	72H 			//05B2 	01F2
		LDR 	79H,0 			//05B3 	0879
		STR 	71H 			//05B4 	01F1
		LDR 	78H,0 			//05B5 	0878
		STR 	70H 			//05B6 	01F0
		RET		 					//05B7 	0004

		//;voltage-protector-auto-calibration.C: 65: unsigned long temp;
		//;voltage-protector-auto-calibration.C: 67: temp = (unsigned long)adc220 * 175;
		LDR 	20H,0 			//05B8 	0820
		STR 	70H 			//05B9 	01F0
		LDR 	21H,0 			//05BA 	0821
		STR 	71H 			//05BB 	01F1
		LDWI 	AFH 			//05BC 	2AAF
		LCALL 	616H 			//05BD 	3616
		LCALL 	4C9H 			//05BE 	34C9

		//;voltage-protector-auto-calibration.C: 68: ADC_LOW_OUT = (temp + 110) / 220;
		LCALL 	5EDH 			//05BF 	35ED
		LCALL 	570H 			//05C0 	3570
		LDR 	71H,0 			//05C1 	0871
		STR 	44H 			//05C2 	01C4
		LDR 	70H,0 			//05C3 	0870
		STR 	43H 			//05C4 	01C3

		//;voltage-protector-auto-calibration.C: 70: temp = (unsigned long)adc220 * 183;
		LDR 	20H,0 			//05C5 	0820
		STR 	70H 			//05C6 	01F0
		LDR 	21H,0 			//05C7 	0821
		STR 	71H 			//05C8 	01F1
		LDWI 	B7H 			//05C9 	2AB7
		LCALL 	616H 			//05CA 	3616
		LCALL 	4C9H 			//05CB 	34C9

		//;voltage-protector-auto-calibration.C: 71: ADC_LOW_IN = (temp + 110) / 220;
		LCALL 	5EDH 			//05CC 	35ED
		LCALL 	570H 			//05CD 	3570
		LDR 	71H,0 			//05CE 	0871
		STR 	42H 			//05CF 	01C2
		LDR 	70H,0 			//05D0 	0870
		STR 	41H 			//05D1 	01C1

		//;voltage-protector-auto-calibration.C: 73: temp = (unsigned long)adc220 * 243;
		LDR 	20H,0 			//05D2 	0820
		STR 	70H 			//05D3 	01F0
		LDR 	21H,0 			//05D4 	0821
		STR 	71H 			//05D5 	01F1
		LDWI 	F3H 			//05D6 	2AF3
		LCALL 	616H 			//05D7 	3616
		LCALL 	4C9H 			//05D8 	34C9

		//;voltage-protector-auto-calibration.C: 74: ADC_HIGH_IN = (temp + 110) / 220;
		LCALL 	5EDH 			//05D9 	35ED
		LCALL 	570H 			//05DA 	3570
		LDR 	71H,0 			//05DB 	0871
		STR 	46H 			//05DC 	01C6
		LDR 	70H,0 			//05DD 	0870
		STR 	45H 			//05DE 	01C5

		//;voltage-protector-auto-calibration.C: 76: temp = (unsigned long)adc220 * 250;
		LDR 	20H,0 			//05DF 	0820
		STR 	70H 			//05E0 	01F0
		LDR 	21H,0 			//05E1 	0821
		STR 	71H 			//05E2 	01F1
		LDWI 	FAH 			//05E3 	2AFA
		LCALL 	616H 			//05E4 	3616
		LCALL 	4C9H 			//05E5 	34C9

		//;voltage-protector-auto-calibration.C: 77: ADC_HIGH_OUT = (temp + 110) / 220;
		LCALL 	5EDH 			//05E6 	35ED
		LCALL 	570H 			//05E7 	3570
		LDR 	71H,0 			//05E8 	0871
		STR 	48H 			//05E9 	01C8
		LDR 	70H,0 			//05EA 	0870
		STR 	47H 			//05EB 	01C7
		RET		 					//05EC 	0004
		LDR 	73H,0 			//05ED 	0873
		STR 	29H 			//05EE 	01A9
		LDR 	72H,0 			//05EF 	0872
		STR 	28H 			//05F0 	01A8
		LDR 	71H,0 			//05F1 	0871
		STR 	27H 			//05F2 	01A7
		LDR 	70H,0 			//05F3 	0870
		STR 	26H 			//05F4 	01A6
		LDWI 	DCH 			//05F5 	2ADC
		STR 	70H 			//05F6 	01F0
		LDWI 	6EH 			//05F7 	2A6E
		CLRR 	71H 			//05F8 	0171
		CLRR 	72H 			//05F9 	0172
		CLRR 	73H 			//05FA 	0173
		STR 	22H 			//05FB 	01A2
		CLRR 	23H 			//05FC 	0123
		CLRR 	24H 			//05FD 	0124
		CLRR 	25H 			//05FE 	0125
		LDR 	26H,0 			//05FF 	0826
		ADDWR 	22H,1 			//0600 	0BA2
		LDR 	27H,0 			//0601 	0827
		BTSC 	STATUS,0 		//0602 	1403
		INCRSZ 	27H,0 		//0603 	0A27
		ADDWR 	23H,1 			//0604 	0BA3
		LDR 	28H,0 			//0605 	0828
		BTSC 	STATUS,0 		//0606 	1403
		INCRSZ 	28H,0 		//0607 	0A28
		ADDWR 	24H,1 			//0608 	0BA4
		LDR 	29H,0 			//0609 	0829
		BTSC 	STATUS,0 		//060A 	1403
		INCR	29H,0 			//060B 	0929
		ADDWR 	25H,1 			//060C 	0BA5
		LDR 	25H,0 			//060D 	0825
		STR 	77H 			//060E 	01F7
		LDR 	24H,0 			//060F 	0824
		STR 	76H 			//0610 	01F6
		LDR 	23H,0 			//0611 	0823
		STR 	75H 			//0612 	01F5
		LDR 	22H,0 			//0613 	0822
		STR 	74H 			//0614 	01F4
		RET		 					//0615 	0004
		CLRR 	72H 			//0616 	0172
		CLRR 	73H 			//0617 	0173
		STR 	74H 			//0618 	01F4
		CLRR 	75H 			//0619 	0175
		CLRR 	76H 			//061A 	0176
		CLRR 	77H 			//061B 	0177
		RET		 					//061C 	0004

		//;voltage-protector-auto-calibration.C: 244: unsigned char pulse_count = 0;
		CLRR 	77H 			//061D 	0177

		//;voltage-protector-auto-calibration.C: 245: unsigned int timeout = 0;
		CLRR 	73H 			//061E 	0173
		CLRR 	74H 			//061F 	0174

		//;voltage-protector-auto-calibration.C: 247: while(timeout < (60*1000))
		LDWI 	EAH 			//0620 	2AEA
		SUBWR 	74H,0 			//0621 	0C74
		LDWI 	60H 			//0622 	2A60
		BTSC 	STATUS,2 		//0623 	1503
		SUBWR 	73H,0 			//0624 	0C73
		BTSC 	STATUS,0 		//0625 	1403
		LJUMP 	645H 			//0626 	3E45

		//;voltage-protector-auto-calibration.C: 248: {
		//;voltage-protector-auto-calibration.C: 249: if(PC1 == 1)
		BCR 	STATUS,5 		//0627 	1283
		BCR 	STATUS,6 		//0628 	1303
		BTSS 	7H,1 			//0629 	1C87
		LJUMP 	676H 			//062A 	3E76

		//;voltage-protector-auto-calibration.C: 250: {
		//;voltage-protector-auto-calibration.C: 251: unsigned int high_time = 0;
		CLRR 	75H 			//062B 	0175
		CLRR 	76H 			//062C 	0176

		//;voltage-protector-auto-calibration.C: 253: while(PC1 == 1)
		BCR 	STATUS,5 		//062D 	1283
		BCR 	STATUS,6 		//062E 	1303
		BTSS 	7H,1 			//062F 	1C87
		LJUMP 	63EH 			//0630 	3E3E

		//;voltage-protector-auto-calibration.C: 254: {
		//;voltage-protector-auto-calibration.C: 255: _delay((unsigned long)((1)*(32000000UL/4000.
		//+                          0)));
		LDWI 	BH 			//0631 	2A0B
		STR 	71H 			//0632 	01F1
		LDWI 	62H 			//0633 	2A62
		STR 	70H 			//0634 	01F0
		DECRSZ 	70H,1 		//0635 	0EF0
		LJUMP 	635H 			//0636 	3E35
		DECRSZ 	71H,1 		//0637 	0EF1
		LJUMP 	635H 			//0638 	3E35
		NOP		 					//0639 	0000

		//;voltage-protector-auto-calibration.C: 256: high_time++;
		INCR	75H,1 			//063A 	09F5
		BTSC 	STATUS,2 		//063B 	1503
		INCR	76H,1 			//063C 	09F6
		LJUMP 	62DH 			//063D 	3E2D

		//;voltage-protector-auto-calibration.C: 257: }
		//;voltage-protector-auto-calibration.C: 259: if(high_time >= 800)
		LDWI 	3H 			//063E 	2A03
		SUBWR 	76H,0 			//063F 	0C76
		LDWI 	20H 			//0640 	2A20
		BTSC 	STATUS,2 		//0641 	1503
		SUBWR 	75H,0 			//0642 	0C75
		BTSS 	STATUS,0 		//0643 	1C03
		LJUMP 	652H 			//0644 	3E52

		//;voltage-protector-auto-calibration.C: 260: {
		//;voltage-protector-auto-calibration.C: 261: if(pulse_count == 0) pulse_count = 1;
		LDR 	77H,0 			//0645 	0877
		BTSS 	STATUS,2 		//0646 	1D03
		LJUMP 	64AH 			//0647 	3E4A
		CLRR 	77H 			//0648 	0177
		INCR	77H,1 			//0649 	09F7

		//;voltage-protector-auto-calibration.C: 262: if(pulse_count > 3) pulse_count = 3;
		LDWI 	4H 			//064A 	2A04
		SUBWR 	77H,0 			//064B 	0C77
		BTSS 	STATUS,0 		//064C 	1C03
		LJUMP 	650H 			//064D 	3E50
		LDWI 	3H 			//064E 	2A03
		STR 	77H 			//064F 	01F7

		//;voltage-protector-auto-calibration.C: 263: return pulse_count;
		LDR 	77H,0 			//0650 	0877
		RET		 					//0651 	0004

		//;voltage-protector-auto-calibration.C: 265: else if(high_time >= 80 && high_time <= 200)
		LDWI 	0H 			//0652 	2A00
		SUBWR 	76H,0 			//0653 	0C76
		LDWI 	50H 			//0654 	2A50
		BTSC 	STATUS,2 		//0655 	1503
		SUBWR 	75H,0 			//0656 	0C75
		BTSS 	STATUS,0 		//0657 	1C03
		LJUMP 	676H 			//0658 	3E76
		LDWI 	0H 			//0659 	2A00
		SUBWR 	76H,0 			//065A 	0C76
		LDWI 	C9H 			//065B 	2AC9
		BTSC 	STATUS,2 		//065C 	1503
		SUBWR 	75H,0 			//065D 	0C75
		BTSC 	STATUS,0 		//065E 	1403
		LJUMP 	676H 			//065F 	3E76
		LDWI 	4H 			//0660 	2A04

		//;voltage-protector-auto-calibration.C: 266: {
		//;voltage-protector-auto-calibration.C: 267: pulse_count++;
		INCR	77H,1 			//0661 	09F7

		//;voltage-protector-auto-calibration.C: 268: if(pulse_count > 3) pulse_count = 3;
		SUBWR 	77H,0 			//0662 	0C77
		BTSS 	STATUS,0 		//0663 	1C03
		LJUMP 	667H 			//0664 	3E67
		LDWI 	3H 			//0665 	2A03
		STR 	77H 			//0666 	01F7

		//;voltage-protector-auto-calibration.C: 270: yellow_on();
		LCALL 	3B6H 			//0667 	33B6

		//;voltage-protector-auto-calibration.C: 271: _delay((unsigned long)((150)*(32000000UL/400
		//+                          0.0)));
		LDWI 	7H 			//0668 	2A07
		STR 	72H 			//0669 	01F2
		LDWI 	17H 			//066A 	2A17
		STR 	71H 			//066B 	01F1
		LDWI 	6AH 			//066C 	2A6A
		STR 	70H 			//066D 	01F0
		DECRSZ 	70H,1 		//066E 	0EF0
		LJUMP 	66EH 			//066F 	3E6E
		DECRSZ 	71H,1 		//0670 	0EF1
		LJUMP 	66EH 			//0671 	3E6E
		DECRSZ 	72H,1 		//0672 	0EF2
		LJUMP 	66EH 			//0673 	3E6E
		NOP		 					//0674 	0000

		//;voltage-protector-auto-calibration.C: 272: yellow_off();
		LCALL 	3C8H 			//0675 	33C8

		//;voltage-protector-auto-calibration.C: 273: }
		//;voltage-protector-auto-calibration.C: 274: }
		//;voltage-protector-auto-calibration.C: 276: _delay((unsigned long)((1)*(32000000UL/4000.
		//+                          0)));
		LDWI 	BH 			//0676 	2A0B
		STR 	71H 			//0677 	01F1
		LDWI 	62H 			//0678 	2A62
		STR 	70H 			//0679 	01F0
		DECRSZ 	70H,1 		//067A 	0EF0
		LJUMP 	67AH 			//067B 	3E7A
		DECRSZ 	71H,1 		//067C 	0EF1
		LJUMP 	67AH 			//067D 	3E7A
		NOP		 					//067E 	0000

		//;voltage-protector-auto-calibration.C: 277: timeout++;
		INCR	73H,1 			//067F 	09F3
		BTSC 	STATUS,2 		//0680 	1503
		INCR	74H,1 			//0681 	09F4
		LJUMP 	620H 			//0682 	3E20

		//;voltage-protector-auto-calibration.C: 124: unsigned long sum = 0;
		BCR 	STATUS,5 		//0683 	1283
		CLRR 	2EH 			//0684 	012E
		CLRR 	2FH 			//0685 	012F
		CLRR 	30H 			//0686 	0130
		CLRR 	31H 			//0687 	0131

		//;voltage-protector-auto-calibration.C: 125: unsigned int adc220;
		//;voltage-protector-auto-calibration.C: 127: yellow_on();
		LCALL 	3B6H 			//0688 	33B6

		//;voltage-protector-auto-calibration.C: 129: for(unsigned char i=0;i<64;i++)
		CLRR 	32H 			//0689 	0132

		//;voltage-protector-auto-calibration.C: 130: {
		//;voltage-protector-auto-calibration.C: 131: sum += adc_read_10bit();
		LCALL 	3FBH 			//068A 	33FB
		LDR 	70H,0 			//068B 	0870
		BCR 	STATUS,5 		//068C 	1283
		STR 	2AH 			//068D 	01AA
		LDR 	71H,0 			//068E 	0871
		STR 	2BH 			//068F 	01AB
		CLRR 	2CH 			//0690 	012C
		CLRR 	2DH 			//0691 	012D
		LDR 	2AH,0 			//0692 	082A
		ADDWR 	2EH,1 			//0693 	0BAE
		LDR 	2BH,0 			//0694 	082B
		BCR 	STATUS,2 		//0695 	1103
		BTSC 	STATUS,0 		//0696 	1403
		ADDWI 	1H 			//0697 	2701
		BTSS 	STATUS,2 		//0698 	1D03
		ADDWR 	2FH,1 			//0699 	0BAF
		LDR 	2CH,0 			//069A 	082C
		BCR 	STATUS,2 		//069B 	1103
		BTSC 	STATUS,0 		//069C 	1403
		ADDWI 	1H 			//069D 	2701
		BTSS 	STATUS,2 		//069E 	1D03
		ADDWR 	30H,1 			//069F 	0BB0
		LDR 	2DH,0 			//06A0 	082D
		BCR 	STATUS,2 		//06A1 	1103
		BTSC 	STATUS,0 		//06A2 	1403
		ADDWI 	1H 			//06A3 	2701
		BTSS 	STATUS,2 		//06A4 	1D03
		ADDWR 	31H,1 			//06A5 	0BB1

		//;voltage-protector-auto-calibration.C: 132: _delay((unsigned long)((20)*(32000000UL/4000
		//+                          .0)));
		LDWI 	D0H 			//06A6 	2AD0
		BCR 	STATUS,5 		//06A7 	1283
		BCR 	STATUS,6 		//06A8 	1303
		STR 	2BH 			//06A9 	01AB
		LDWI 	C9H 			//06AA 	2AC9
		STR 	2AH 			//06AB 	01AA
		DECRSZ 	2AH,1 		//06AC 	0EAA
		LJUMP 	6ACH 			//06AD 	3EAC
		DECRSZ 	2BH,1 		//06AE 	0EAB
		LJUMP 	6ACH 			//06AF 	3EAC
		NOP		 					//06B0 	0000
		LDWI 	40H 			//06B1 	2A40
		BCR 	STATUS,5 		//06B2 	1283
		BCR 	STATUS,6 		//06B3 	1303
		INCR	32H,1 			//06B4 	09B2
		SUBWR 	32H,0 			//06B5 	0C32
		BTSS 	STATUS,0 		//06B6 	1C03
		LJUMP 	68AH 			//06B7 	3E8A

		//;voltage-protector-auto-calibration.C: 133: }
		//;voltage-protector-auto-calibration.C: 135: adc220 = sum / 64;
		LDR 	2EH,0 			//06B8 	082E
		STR 	2AH 			//06B9 	01AA
		LDR 	2FH,0 			//06BA 	082F
		STR 	2BH 			//06BB 	01AB
		LDR 	30H,0 			//06BC 	0830
		STR 	2CH 			//06BD 	01AC
		LDR 	31H,0 			//06BE 	0831
		STR 	2DH 			//06BF 	01AD
		LDWI 	6H 			//06C0 	2A06
		BCR 	STATUS,0 		//06C1 	1003
		RRR	2DH,1 			//06C2 	06AD
		RRR	2CH,1 			//06C3 	06AC
		RRR	2BH,1 			//06C4 	06AB
		RRR	2AH,1 			//06C5 	06AA
		ADDWI 	FFH 			//06C6 	27FF
		BTSS 	STATUS,2 		//06C7 	1D03
		LJUMP 	6C1H 			//06C8 	3EC1
		LDR 	2BH,0 			//06C9 	082B
		STR 	34H 			//06CA 	01B4
		LDR 	2AH,0 			//06CB 	082A
		STR 	33H 			//06CC 	01B3

		//;voltage-protector-auto-calibration.C: 138: if(adc220 < 364 || adc220 > 437)
		LDWI 	1H 			//06CD 	2A01
		SUBWR 	34H,0 			//06CE 	0C34
		LDWI 	6CH 			//06CF 	2A6C
		BTSC 	STATUS,2 		//06D0 	1503
		SUBWR 	33H,0 			//06D1 	0C33
		BTSS 	STATUS,0 		//06D2 	1C03
		LJUMP 	6DBH 			//06D3 	3EDB
		LDWI 	1H 			//06D4 	2A01
		SUBWR 	34H,0 			//06D5 	0C34
		LDWI 	B6H 			//06D6 	2AB6
		BTSC 	STATUS,2 		//06D7 	1503
		SUBWR 	33H,0 			//06D8 	0C33
		BTSS 	STATUS,0 		//06D9 	1C03
		LJUMP 	6DCH 			//06DA 	3EDC

		//;voltage-protector-auto-calibration.C: 139: {
		//;voltage-protector-auto-calibration.C: 140: calibration_error();
		LCALL 	44CH 			//06DB 	344C

		//;voltage-protector-auto-calibration.C: 141: }
		//;voltage-protector-auto-calibration.C: 143: eeprom_write(0x10, adc220 & 0xFF);
		BCR 	STATUS,5 		//06DC 	1283
		BCR 	STATUS,6 		//06DD 	1303
		LDR 	33H,0 			//06DE 	0833
		STR 	70H 			//06DF 	01F0
		LDWI 	10H 			//06E0 	2A10
		LCALL 	41DH 			//06E1 	341D

		//;voltage-protector-auto-calibration.C: 144: eeprom_write(0x11, adc220 >> 8);
		BCR 	STATUS,5 		//06E2 	1283
		LDR 	34H,0 			//06E3 	0834
		STR 	70H 			//06E4 	01F0
		LDWI 	11H 			//06E5 	2A11
		LCALL 	41DH 			//06E6 	341D

		//;voltage-protector-auto-calibration.C: 145: eeprom_write(0x12, 0x55);
		LDWI 	55H 			//06E7 	2A55
		STR 	70H 			//06E8 	01F0
		LDWI 	12H 			//06E9 	2A12
		LCALL 	41DH 			//06EA 	341D

		//;voltage-protector-auto-calibration.C: 147: build_adc_thresholds(adc220);
		BCR 	STATUS,5 		//06EB 	1283
		LDR 	34H,0 			//06EC 	0834
		STR 	21H 			//06ED 	01A1
		LDR 	33H,0 			//06EE 	0833
		STR 	20H 			//06EF 	01A0
		LCALL 	5B8H 			//06F0 	35B8

		//;voltage-protector-auto-calibration.C: 148: yellow_off();
		LCALL 	3C8H 			//06F1 	33C8

		//;voltage-protector-auto-calibration.C: 149: calibration_Success();
		LJUMP 	4FCH 			//06F2 	3CFC

		//;voltage-protector-auto-calibration.C: 320: init_hw();
		LCALL 	3DEH 			//06F3 	33DE

		//;voltage-protector-auto-calibration.C: 321: adc_init_an1_int3v();
		LCALL 	40BH 			//06F4 	340B

		//;voltage-protector-auto-calibration.C: 322: boot_animation();
		LCALL 	498H 			//06F5 	3498

		//;voltage-protector-auto-calibration.C: 323: load_calibration();
		LCALL 	46FH 			//06F6 	346F

		//;voltage-protector-auto-calibration.C: 324: selected_scenario = eeprom_load_scenario();
		LCALL 	431H 			//06F7 	3431
		STR 	7DH 			//06F8 	01FD

		//;voltage-protector-auto-calibration.C: 326: switch(selected_scenario){
		LJUMP 	707H 			//06F9 	3F07
		LDWI 	AH 			//06FA 	2A0A
		LJUMP 	6FDH 			//06FB 	3EFD
		LDWI 	2DH 			//06FC 	2A2D
		BCR 	STATUS,5 		//06FD 	1283
		STR 	49H 			//06FE 	01C9
		CLRR 	4AH 			//06FF 	014A
		LJUMP 	70FH 			//0700 	3F0F
		LDWI 	EH 			//0701 	2A0E
		BCR 	STATUS,5 		//0702 	1283
		STR 	49H 			//0703 	01C9
		LDWI 	1H 			//0704 	2A01
		STR 	4AH 			//0705 	01CA
		LJUMP 	70FH 			//0706 	3F0F
		LDR 	7DH,0 			//0707 	087D
		XORWI 	1H 			//0708 	2601
		BTSC 	STATUS,2 		//0709 	1503
		LJUMP 	6FAH 			//070A 	3EFA
		XORWI 	3H 			//070B 	2603
		BTSC 	STATUS,2 		//070C 	1503
		LJUMP 	6FCH 			//070D 	3EFC
		LJUMP 	701H 			//070E 	3F01

		//;voltage-protector-auto-calibration.C: 332: check_config_mode();
		LCALL 	530H 			//070F 	3530

		//;voltage-protector-auto-calibration.C: 334: state_t st = ST_COUNTDOWN;
		LDWI 	2H 			//0710 	2A02
		BCR 	STATUS,5 		//0711 	1283
		STR 	3EH 			//0712 	01BE

		//;voltage-protector-auto-calibration.C: 340: switch(st)
		LJUMP 	7D4H 			//0713 	3FD4

		//;voltage-protector-auto-calibration.C: 343: green_off(); yellow_off(); OUT_PUT_off();
		LCALL 	3C0H 			//0714 	33C0
		LCALL 	3C8H 			//0715 	33C8
		LCALL 	3B8H 			//0716 	33B8

		//;voltage-protector-auto-calibration.C: 344: red_on();
		LCALL 	3D0H 			//0717 	33D0

		//;voltage-protector-auto-calibration.C: 346: if(adc <= ADC_HIGH_IN){
		LDR 	40H,0 			//0718 	0840
		SUBWR 	46H,0 			//0719 	0C46
		BTSS 	STATUS,2 		//071A 	1D03
		LJUMP 	71EH 			//071B 	3F1E
		LDR 	3FH,0 			//071C 	083F
		SUBWR 	45H,0 			//071D 	0C45
		BTSS 	STATUS,0 		//071E 	1C03
		LJUMP 	723H 			//071F 	3F23

		//;voltage-protector-auto-calibration.C: 347: red_off();
		LCALL 	3C4H 			//0720 	33C4

		//;voltage-protector-auto-calibration.C: 348: st = ST_COUNTDOWN;
		LDWI 	2H 			//0721 	2A02
		STR 	3EH 			//0722 	01BE

		//;voltage-protector-auto-calibration.C: 349: }
		//;voltage-protector-auto-calibration.C: 351: _delay((unsigned long)((50)*(32000000UL/4000
		//+                          .0)));
		LDWI 	3H 			//0723 	2A03
		BCR 	STATUS,5 		//0724 	1283
		BCR 	STATUS,6 		//0725 	1303
		STR 	3BH 			//0726 	01BB
		LDWI 	8H 			//0727 	2A08
		STR 	3AH 			//0728 	01BA
		LDWI 	76H 			//0729 	2A76
		STR 	39H 			//072A 	01B9
		DECRSZ 	39H,1 		//072B 	0EB9
		LJUMP 	72BH 			//072C 	3F2B
		DECRSZ 	3AH,1 		//072D 	0EBA
		LJUMP 	72BH 			//072E 	3F2B
		DECRSZ 	3BH,1 		//072F 	0EBB
		LJUMP 	72BH 			//0730 	3F2B
		LJUMP 	732H 			//0731 	3F32

		//;voltage-protector-auto-calibration.C: 352: break;
		LJUMP 	7D4H 			//0732 	3FD4

		//;voltage-protector-auto-calibration.C: 355: green_off(); yellow_off(); OUT_PUT_off();
		LCALL 	3C0H 			//0733 	33C0
		LCALL 	3C8H 			//0734 	33C8
		LCALL 	3B8H 			//0735 	33B8

		//;voltage-protector-auto-calibration.C: 357: red_on(); _delay((unsigned long)((250)*(3200
		//+                          0000UL/4000.0)));
		LCALL 	3D0H 			//0736 	33D0
		LDWI 	BH 			//0737 	2A0B
		BCR 	STATUS,5 		//0738 	1283
		BCR 	STATUS,6 		//0739 	1303
		STR 	3BH 			//073A 	01BB
		LDWI 	26H 			//073B 	2A26
		STR 	3AH 			//073C 	01BA
		LDWI 	5DH 			//073D 	2A5D
		STR 	39H 			//073E 	01B9
		DECRSZ 	39H,1 		//073F 	0EB9
		LJUMP 	73FH 			//0740 	3F3F
		DECRSZ 	3AH,1 		//0741 	0EBA
		LJUMP 	73FH 			//0742 	3F3F
		DECRSZ 	3BH,1 		//0743 	0EBB
		LJUMP 	73FH 			//0744 	3F3F
		NOP		 					//0745 	0000

		//;voltage-protector-auto-calibration.C: 358: red_off(); _delay((unsigned long)((250)*(320
		//+                          00000UL/4000.0)));
		LCALL 	3C4H 			//0746 	33C4
		LDWI 	BH 			//0747 	2A0B
		BCR 	STATUS,5 		//0748 	1283
		BCR 	STATUS,6 		//0749 	1303
		STR 	3BH 			//074A 	01BB
		LDWI 	26H 			//074B 	2A26
		STR 	3AH 			//074C 	01BA
		LDWI 	5DH 			//074D 	2A5D
		STR 	39H 			//074E 	01B9
		DECRSZ 	39H,1 		//074F 	0EB9
		LJUMP 	74FH 			//0750 	3F4F
		DECRSZ 	3AH,1 		//0751 	0EBA
		LJUMP 	74FH 			//0752 	3F4F
		DECRSZ 	3BH,1 		//0753 	0EBB
		LJUMP 	74FH 			//0754 	3F4F
		NOP		 					//0755 	0000

		//;voltage-protector-auto-calibration.C: 360: if(adc >= ADC_LOW_IN)
		BCR 	STATUS,5 		//0756 	1283
		BCR 	STATUS,6 		//0757 	1303
		LDR 	42H,0 			//0758 	0842
		SUBWR 	40H,0 			//0759 	0C40
		BTSS 	STATUS,2 		//075A 	1D03
		LJUMP 	75EH 			//075B 	3F5E
		LDR 	41H,0 			//075C 	0841
		SUBWR 	3FH,0 			//075D 	0C3F
		BTSC 	STATUS,0 		//075E 	1403
		LJUMP 	710H 			//075F 	3F10
		LJUMP 	7D4H 			//0760 	3FD4

		//;voltage-protector-auto-calibration.C: 365: {
		//;voltage-protector-auto-calibration.C: 366: green_off(); OUT_PUT_off();
		LCALL 	3C0H 			//0761 	33C0
		LCALL 	3B8H 			//0762 	33B8

		//;voltage-protector-auto-calibration.C: 367: red_off();
		LCALL 	3C4H 			//0763 	33C4

		//;voltage-protector-auto-calibration.C: 369: for(unsigned int sec=0; sec<delay_seconds; s
		//+                          ec++)
		CLRR 	3CH 			//0764 	013C
		CLRR 	3DH 			//0765 	013D
		LJUMP 	796H 			//0766 	3F96

		//;voltage-protector-auto-calibration.C: 376: break;
		//;voltage-protector-auto-calibration.C: 377: }
		//;voltage-protector-auto-calibration.C: 379: if(adc < ADC_LOW_OUT){
		LDR 	44H,0 			//0767 	0844
		SUBWR 	40H,0 			//0768 	0C40
		BTSS 	STATUS,2 		//0769 	1D03
		LJUMP 	76DH 			//076A 	3F6D
		LDR 	43H,0 			//076B 	0843
		SUBWR 	3FH,0 			//076C 	0C3F
		BTSC 	STATUS,0 		//076D 	1403
		LJUMP 	773H 			//076E 	3F73

		//;voltage-protector-auto-calibration.C: 380: yellow_off();
		LCALL 	3C8H 			//076F 	33C8

		//;voltage-protector-auto-calibration.C: 381: st = ST_FAULT_LOW;
		CLRR 	3EH 			//0770 	013E
		INCR	3EH,1 			//0771 	09BE

		//;voltage-protector-auto-calibration.C: 382: break;
		LJUMP 	7A5H 			//0772 	3FA5

		//;voltage-protector-auto-calibration.C: 383: }
		//;voltage-protector-auto-calibration.C: 385: yellow_on(); _delay((unsigned long)((200)*(3
		//+                          2000000UL/4000.0)));
		LCALL 	3B6H 			//0773 	33B6
		LDWI 	9H 			//0774 	2A09
		BCR 	STATUS,5 		//0775 	1283
		BCR 	STATUS,6 		//0776 	1303
		STR 	3BH 			//0777 	01BB
		LDWI 	1EH 			//0778 	2A1E
		STR 	3AH 			//0779 	01BA
		LDWI 	E4H 			//077A 	2AE4
		STR 	39H 			//077B 	01B9
		DECRSZ 	39H,1 		//077C 	0EB9
		LJUMP 	77CH 			//077D 	3F7C
		DECRSZ 	3AH,1 		//077E 	0EBA
		LJUMP 	77CH 			//077F 	3F7C
		DECRSZ 	3BH,1 		//0780 	0EBB
		LJUMP 	77CH 			//0781 	3F7C

		//;voltage-protector-auto-calibration.C: 386: yellow_off(); _delay((unsigned long)((800)*(
		//+                          32000000UL/4000.0)));
		LCALL 	3C8H 			//0782 	33C8
		LDWI 	21H 			//0783 	2A21
		BCR 	STATUS,5 		//0784 	1283
		BCR 	STATUS,6 		//0785 	1303
		STR 	3BH 			//0786 	01BB
		LDWI 	78H 			//0787 	2A78
		STR 	3AH 			//0788 	01BA
		LDWI 	98H 			//0789 	2A98
		STR 	39H 			//078A 	01B9
		DECRSZ 	39H,1 		//078B 	0EB9
		LJUMP 	78BH 			//078C 	3F8B
		DECRSZ 	3AH,1 		//078D 	0EBA
		LJUMP 	78BH 			//078E 	3F8B
		DECRSZ 	3BH,1 		//078F 	0EBB
		LJUMP 	78BH 			//0790 	3F8B
		BCR 	STATUS,5 		//0791 	1283
		BCR 	STATUS,6 		//0792 	1303
		INCR	3CH,1 			//0793 	09BC
		BTSC 	STATUS,2 		//0794 	1503
		INCR	3DH,1 			//0795 	09BD
		LDR 	4AH,0 			//0796 	084A
		SUBWR 	3DH,0 			//0797 	0C3D
		BTSS 	STATUS,2 		//0798 	1D03
		LJUMP 	79CH 			//0799 	3F9C
		LDR 	49H,0 			//079A 	0849
		SUBWR 	3CH,0 			//079B 	0C3C
		BTSC 	STATUS,0 		//079C 	1403
		LJUMP 	7A5H 			//079D 	3FA5

		//;voltage-protector-auto-calibration.C: 370: {
		//;voltage-protector-auto-calibration.C: 371: adc = adc_read_10bit();
		LCALL 	3FBH 			//079E 	33FB
		LDR 	71H,0 			//079F 	0871

		//;voltage-protector-auto-calibration.C: 373: if(adc > ADC_HIGH_OUT){
		LCALL 	7E6H 			//07A0 	37E6
		BTSC 	STATUS,0 		//07A1 	1403
		LJUMP 	767H 			//07A2 	3F67

		//;voltage-protector-auto-calibration.C: 374: yellow_off();
		LCALL 	3C8H 			//07A3 	33C8

		//;voltage-protector-auto-calibration.C: 375: st = ST_FAULT_HIGH;
		CLRR 	3EH 			//07A4 	013E

		//;voltage-protector-auto-calibration.C: 387: }
		//;voltage-protector-auto-calibration.C: 389: if(st == ST_COUNTDOWN){
		LDWI 	2H 			//07A5 	2A02
		XORWR 	3EH,0 			//07A6 	043E
		BTSS 	STATUS,2 		//07A7 	1D03
		LJUMP 	7D4H 			//07A8 	3FD4

		//;voltage-protector-auto-calibration.C: 390: yellow_off();
		LCALL 	3C8H 			//07A9 	33C8

		//;voltage-protector-auto-calibration.C: 391: st = ST_ON;
		LDWI 	3H 			//07AA 	2A03
		LJUMP 	712H 			//07AB 	3F12

		//;voltage-protector-auto-calibration.C: 397: red_off(); yellow_off(); green_on(); OUT_PUT
		//+                          _on();
		LCALL 	3C4H 			//07AC 	33C4
		LCALL 	3C8H 			//07AD 	33C8
		LCALL 	3CCH 			//07AE 	33CC
		LCALL 	3B4H 			//07AF 	33B4

		//;voltage-protector-auto-calibration.C: 399: adc = adc_read_10bit();
		LCALL 	3FBH 			//07B0 	33FB
		LDR 	71H,0 			//07B1 	0871

		//;voltage-protector-auto-calibration.C: 401: if(adc > ADC_HIGH_OUT){
		LCALL 	7E6H 			//07B2 	37E6
		BTSC 	STATUS,0 		//07B3 	1403
		LJUMP 	7B9H 			//07B4 	3FB9

		//;voltage-protector-auto-calibration.C: 402: green_off();
		LCALL 	3C0H 			//07B5 	33C0

		//;voltage-protector-auto-calibration.C: 403: OUT_PUT_off();
		LCALL 	3B8H 			//07B6 	33B8

		//;voltage-protector-auto-calibration.C: 404: st = ST_FAULT_HIGH;
		CLRR 	3EH 			//07B7 	013E

		//;voltage-protector-auto-calibration.C: 405: }
		LJUMP 	7C5H 			//07B8 	3FC5

		//;voltage-protector-auto-calibration.C: 406: else if(adc < ADC_LOW_OUT){
		LDR 	44H,0 			//07B9 	0844
		SUBWR 	40H,0 			//07BA 	0C40
		BTSS 	STATUS,2 		//07BB 	1D03
		LJUMP 	7BFH 			//07BC 	3FBF
		LDR 	43H,0 			//07BD 	0843
		SUBWR 	3FH,0 			//07BE 	0C3F
		BTSC 	STATUS,0 		//07BF 	1403
		LJUMP 	7C5H 			//07C0 	3FC5

		//;voltage-protector-auto-calibration.C: 407: green_off();
		LCALL 	3C0H 			//07C1 	33C0

		//;voltage-protector-auto-calibration.C: 408: OUT_PUT_off();
		LCALL 	3B8H 			//07C2 	33B8

		//;voltage-protector-auto-calibration.C: 409: st = ST_FAULT_LOW;
		CLRR 	3EH 			//07C3 	013E
		INCR	3EH,1 			//07C4 	09BE

		//;voltage-protector-auto-calibration.C: 410: }
		//;voltage-protector-auto-calibration.C: 412: _delay((unsigned long)((100)*(32000000UL/400
		//+                          0.0)));
		LDWI 	5H 			//07C5 	2A05
		BCR 	STATUS,5 		//07C6 	1283
		BCR 	STATUS,6 		//07C7 	1303
		STR 	3BH 			//07C8 	01BB
		LDWI 	FH 			//07C9 	2A0F
		STR 	3AH 			//07CA 	01BA
		LDWI 	F0H 			//07CB 	2AF0
		STR 	39H 			//07CC 	01B9
		DECRSZ 	39H,1 		//07CD 	0EB9
		LJUMP 	7CDH 			//07CE 	3FCD
		DECRSZ 	3AH,1 		//07CF 	0EBA
		LJUMP 	7CDH 			//07D0 	3FCD
		DECRSZ 	3BH,1 		//07D1 	0EBB
		LJUMP 	7CDH 			//07D2 	3FCD
		LJUMP 	7D4H 			//07D3 	3FD4

		//;voltage-protector-auto-calibration.C: 413: break;
		//;voltage-protector-auto-calibration.C: 337: {
		//;voltage-protector-auto-calibration.C: 338: unsigned int adc = adc_read_10bit();
		LCALL 	3FBH 			//07D4 	33FB
		LDR 	71H,0 			//07D5 	0871
		BCR 	STATUS,5 		//07D6 	1283
		STR 	40H 			//07D7 	01C0
		LDR 	70H,0 			//07D8 	0870
		STR 	3FH 			//07D9 	01BF
		LDR 	3EH,0 			//07DA 	083E
		STR 	FSR 			//07DB 	0184
		LDWI 	4H 			//07DC 	2A04
		SUBWR 	FSR,0 			//07DD 	0C04
		BTSC 	STATUS,0 		//07DE 	1403
		LJUMP 	7D4H 			//07DF 	3FD4
		LDWI 	0H 			//07E0 	2A00
		STR 	PCLATH 			//07E1 	018A
		LDWI 	1H 			//07E2 	2A01
		ADDWR 	FSR,0 			//07E3 	0B04
		STR 	PCL 			//07E4 	0182
		LJUMP 	00H 			//07E5 	3800
		BCR 	STATUS,5 		//07E6 	1283
		STR 	40H 			//07E7 	01C0
		LDR 	70H,0 			//07E8 	0870
		STR 	3FH 			//07E9 	01BF
		LDR 	40H,0 			//07EA 	0840
		SUBWR 	48H,0 			//07EB 	0C48
		BTSS 	STATUS,2 		//07EC 	1D03
		RET		 					//07ED 	0004
		LDR 	3FH,0 			//07EE 	083F
		SUBWR 	47H,0 			//07EF 	0C47
		RET		 					//07F0 	0004
		LDWI 	2DH 			//07F1 	2A2D
		STR 	49H 			//07F2 	01C9
		LDWI 	2H 			//07F3 	2A02
		CLRR 	4AH 			//07F4 	014A
		STR 	7DH 			//07F5 	01FD
		CLRR 	41H 			//07F6 	0141
		CLRR 	42H 			//07F7 	0142
		CLRR 	43H 			//07F8 	0143
		CLRR 	44H 			//07F9 	0144
		CLRR 	45H 			//07FA 	0145
		CLRR 	46H 			//07FB 	0146
		CLRR 	47H 			//07FC 	0147
		CLRR 	48H 			//07FD 	0148
		CLRR 	STATUS 			//07FE 	0103
		LJUMP 	6F3H 			//07FF 	3EF3
			END
