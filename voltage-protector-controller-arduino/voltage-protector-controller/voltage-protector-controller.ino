#define OUT_PIN 8
#define BUTTON_PIN 2

void setup() {
  pinMode(OUT_PIN, OUTPUT);
  digitalWrite(OUT_PIN, LOW);

  pinMode(BUTTON_PIN, INPUT_PULLUP);  // دکمه با پول‌آپ داخلی

  Serial.begin(9600);
  Serial.println("Send 1, 2 or 3");
}

void sendPulse() {
  digitalWrite(OUT_PIN, HIGH);
  delay(100);
  digitalWrite(OUT_PIN, LOW);
  delay(300);
}

void send4SecondPulse() {
  digitalWrite(OUT_PIN, HIGH);
  delay(4000);              // پالس ۴ ثانیه‌ای
  digitalWrite(OUT_PIN, LOW);
}

void loop() {

  // ----------- دکمه -----------
  if (digitalRead(BUTTON_PIN) == LOW) {   // دکمه فشرده شده
    delay(50); // debounce ساده

    if (digitalRead(BUTTON_PIN) == LOW) {
      Serial.println("Button pressed -> 4s pulse");
      send4SecondPulse();

      // صبر تا رها شدن دکمه
      while (digitalRead(BUTTON_PIN) == LOW);
      delay(50);
    }
  }

  // ----------- سریال -----------
  if (Serial.available()) {
    char c = Serial.read();

    if (c == '1' || c == '2' || c == '3') {
      int n = c - '0';

      for (int i = 0; i < n; i++) {
        sendPulse();
      }
      delay(300);
      digitalWrite(OUT_PIN, HIGH);
      delay(1000);
      digitalWrite(OUT_PIN, LOW);

      Serial.print("Scenario ");
      Serial.print(n);
      Serial.println(" sent");
    }
  }
}
