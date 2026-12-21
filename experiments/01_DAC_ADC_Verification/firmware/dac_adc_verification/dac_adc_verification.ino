// SemiScope - Experiment 01: DAC/ADC three-point loopback
// Reconstructed from the successful Arduino sketch used on Dec 21, 2026.
// Wiring: A0 (DAC output) connected to A2 (ADC input). USB power only.

void setup() {
  Serial.begin(115200);
  analogWriteResolution(12);
  analogReadResolution(14);
}

void loop() {
  int values[] = {1024, 2048, 3072};

  for (int i = 0; i < 3; i++) {
    analogWrite(A0, values[i]);
    delay(500);

    int ADC = analogRead(A2);

    Serial.print("DAC: ");
    Serial.print(values[i]);

    Serial.print(" | ADC: ");
    Serial.println(ADC);

    delay(2000);
  }
}
