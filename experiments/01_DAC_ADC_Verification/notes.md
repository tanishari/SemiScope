# Experiment 01: DAC-ADC Verification

**Date:** December 21, 2026  
**Status:** Functional verification passed; absolute calibration pending

## Objective

Verify that the Arduino UNO R4 WiFi can generate an analog voltage with its built-in DAC and read it back using its ADC. This establishes the voltage generation and acquisition blocks required for SemiScope.

## Equipment and configuration

- Arduino UNO R4 WiFi, USB-powered
- Jumper wires and breadboard
- Arduino IDE with the Arduino UNO R4 board package
- A0: 12-bit DAC output
- A2: 14-bit ADC input (A1 was tested initially)
- Serial baud rate: 115200

For the final loopback, A0 and A2 were connected to the same electrical node. No semiconductor device or external power supply was connected.

## Testing and troubleshooting

1. The original sketch failed to compile because the Arduino IDE had selected Arduino Uno WiFi rather than Arduino UNO R4 WiFi. Installing and selecting the correct board package resolved this.
2. Initial analog voltage readings were unstable. The readings changed when the jumper wires were moved, suggesting intermittent electrical contact or floating inputs.
3. The onboard LED blink and Hello World serial test confirmed basic microcontroller operation, program execution, and USB serial communication.
4. A ground-reference test eventually returned ADC readings around 1–4 counts. A subsequent A2 test using the board's 3.3 V output gave stable readings of 11628–11651 counts.
5. Research identified an open Arduino Renesas core issue involving DAC glitches during repeated analogWrite() calls. The constant-voltage firmware was modified to write to the DAC only once during setup. The resulting midpoint readings were 8192–8194 counts.
6. A three-point sweep then set each DAC value once per measurement step, allowed 500 ms to settle, and read A2.

The improvement supports the revised firmware approach and the need for reliable physical connections, but the relative contribution of each issue was not independently isolated.

## Recorded results

| DAC code | Approximate expected ADC | Observed ADC |
| ---: | ---: | ---: |
| 1024 | 4096 | 4097 |
| 2048 | 8192 | 8192–8193 |
| 3072 | 12288 | 12288 |

The complete seven-line successful three-point serial log provided in the project conversation is preserved in `data/2026-12-21_DAC_ADC_Run01.csv`. The expected values in that file are calculated as four times the DAC code.

## Reference voltage

The first firmware assumed a 5 V ADC reference. Using the 3.3 V rail and the observed ADC ratio suggested an effective reference of approximately 4.65 V. This is consistent with the UNO R4 WiFi USB supply having a diode voltage drop. The true reference and the 3.3 V rail were not independently measured, so the 4.65 V estimate is provisional.

## Conclusion

The relative DAC-ADC response was demonstrated at three setpoints, with the measured readings within one count of the approximate expected values in the successful sweep. This is functional verification, not proof of absolute voltage accuracy or a full calibration.

## Next steps

- Independently verify voltage and resistance with a multimeter.
- Test the measurement circuit under load.
- Characterize a diode at multiple current levels.

## References

- [Arduino UNO R4 WiFi ADC resolution](https://docs.arduino.cc/tutorials/uno-r4-wifi/adc-resolution/)
- [Arduino UNO R4 WiFi datasheet](https://content.arduino.cc/assets/ABX00087_IN-datasheet.pdf)
- [Arduino Renesas core issue #460: DAC spikes](https://github.com/arduino/ArduinoCore-renesas/issues/460)
