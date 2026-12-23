const int DAC_PIN = A0;
const int VS_PIN = A2;
const int LED_PIN = A3;

const float R = 100000.0;
const float VREF = 5.0;
const int SAMPLES = 16;

float readVoltage(int pin) {
  float sum = 0;

  analogRead(pin); // Discard first reading after channel change

  for (int i = 0; i < SAMPLES; i++) {
    sum += analogRead(pin);
    delay(2);
  }

  return (sum / SAMPLES) * (VREF / 16383.0);
}

void setup() {
  Serial.begin(115200);

  analogWriteResolution(12);
  analogReadResolution(14);

  pinMode(VS_PIN, INPUT);
  pinMode(LED_PIN, INPUT);

  analogWrite(DAC_PIN, 0);
  delay(2000);
}

void loop() {
  Serial.println("DAC,Vs,Vled,Iled_uA");

  for (int dac = 320; dac <= 3520; dac += 64) {

    analogWrite(DAC_PIN, dac);
    delay(150);

    float Vs = readVoltage(VS_PIN);
    float Vled = readVoltage(LED_PIN);

    float Iled = ((Vs - Vled) / R) * 1e6;

    Serial.print(dac);
    Serial.print(",");
    Serial.print(Vs, 4);
    Serial.print(",");
    Serial.print(Vled, 4);
    Serial.print(",");
    Serial.println(Iled, 3);
  }

  analogWrite(DAC_PIN, 0);
  delay(5000);
}
