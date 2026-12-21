const float VREF = 4.65;
const float R = 100000.0;

void setup() {
  Serial.begin(115200);
  analogWriteResolution(12);
  analogReadResolution(14);
}

void loop() {
  Serial.println("DAC,Vs,Vd,Id_uA");

  for (int dac = 320; dac <= 3520; dac += 64) {
    analogWrite(A0, dac);
    delay(200);

    analogRead(A2);
    float Vs = analogRead(A2) * VREF / 16383.0;

    analogRead(A3);
    float Vd = analogRead(A3) * VREF / 16383.0;

    float Id = (Vs - Vd) / R;

    Serial.print(dac);
    Serial.print(",");
    Serial.print(Vs, 4);
    Serial.print(",");
    Serial.print(Vd, 4);
    Serial.print(",");
    Serial.println(Id * 1000000, 3);
  }

  delay(5000);
}
