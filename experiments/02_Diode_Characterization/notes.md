# Experiment 02: 1N4007 Diode Characterization

**Date:** December 21, 2026  
**Status:** Automated sweep and MATLAB acquisition demonstrated; calibration pending

## Objective

Build a low-current semiconductor testing circuit that automatically measures the forward I-V characteristics of a 1N4007 diode and displays the experimental data in MATLAB.

## Equipment and configuration

- Arduino UNO R4 WiFi (USB power)
- 1N4007 diode
- Nominal 100 kΩ resistor
- Breadboard and jumper wires
- Arduino IDE and MATLAB
- A0: 12-bit DAC stimulus
- A2: 14-bit ADC measurement of applied voltage
- A3: 14-bit ADC measurement of diode voltage

## Circuit

```text
                         100 kΩ          1N4007
A0 (DAC) ----+----------/\/\/\----+-----|>|----- GND
             |                     |
             A2                    A3
```

The diode cathode (striped end) connects to GND. The 100 kΩ resistor limits the test current and avoids heavily loading the DAC. Current is calculated indirectly using Ohm's law:

```text
Id = (Vs - Vd) / R
```

where Vs and Vd are the voltages measured at A2 and A3, respectively. The firmware uses a provisional 4.65 V voltage reference, nominal 100 kΩ resistance, and converts the calculated current to microamperes.

## Testing procedure

1. Assemble the circuit and verify the breadboard connections.
2. Set the DAC code to 2048 and check a single operating point.
3. Sweep DAC codes from 320 to 3520 with a step of 64, producing 51 points.
4. Allow approximately 200 ms of settling time per point and record Vs, Vd, and calculated Id.
5. Output the readings as comma-separated values over USB serial at 115200 baud.
6. Close Arduino Serial Monitor, connect MATLAB to the detected serial port, and wait for the CSV header before collecting a complete sweep.
7. Plot Id in µA versus Vd in V and export the MATLAB measurement table.

## Initial single-point measurements

One representative measurement at DAC code 2048 was:

| Applied voltage (V) | Diode voltage (V) | Current (µA) |
| ---: | ---: | ---: |
| 2.3254 | 0.4519 | 18.74 |

The seven recorded single-point readings had currents ranging from approximately 18.66 to 18.82 µA.

## Automated sweep results

In the complete serial-monitor sweep recorded during development:

| Quantity | Observed range |
| --- | --- |
| Applied voltage | 0.3639–4.0230 V |
| Diode voltage | 0.3315–0.4731 V |
| Calculated diode current | 0.324–35.547 µA |
| Measurement points | 51 |

These values describe the recorded serial-monitor sweep. The separate MATLAB acquisition generated its own CSV file and editable figure; the MATLAB graph was observed to show the expected nonlinear rise in current with forward voltage.

## Analysis

The forward voltage was substantially below the common textbook approximation of 0.7 V because the diode was tested at very low currents. The I-V curve rises nonlinearly rather than behaving like a constant resistance, illustrating semiconductor conduction.

MATLAB successfully received data from the physical Arduino circuit and generated a forward I-V plot. This demonstrates an end-to-end prototype comprising voltage generation, electrical measurement, data transfer, visualization, and storage.

Small fluctuations and non-monotonic voltage readings were observed. They should be investigated rather than automatically interpreted as physical variations in the diode.

## Limitations

- The 4.65 V reference and nominal 100 kΩ resistor have not been independently calibrated.
- The prototype is limited to microampere-range forward measurements; it does not measure reverse breakdown or leakage reliably.
- ADC loading, settling, resistor tolerance, and contact quality may influence the readings.
- The current setup is a proof of concept, not a calibrated source-measure instrument.
- The separate saved MATLAB CSV and figure should be retained as raw experimental records.

## Next steps

- Preserve the raw CSV, MATLAB figure, PNG export, firmware, MATLAB script, and breadboard photo.
- Repeat measurements and quantify noise and repeatability.
- Find or obtain a multimeter for independent calibration.
- Compare the measured I-V curve against an LTspice model under the same operating conditions.
- Extend the test circuit to LEDs and BJTs.
