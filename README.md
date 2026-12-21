# SemiScope

An Arduino- and MATLAB-based automated semiconductor characterization system.

**Status:** Version 0.1 | Working diode characterization prototype | In development

## Project Overview

SemiScope is a low-cost engineering project designed to measure and visualize the electrical behavior of semiconductor devices. The goal is to develop a simplified educational instrument inspired by semiconductor characterization equipment used in research and testing laboratories.

The project combines analog circuits, embedded firmware, automated data acquisition, and experimental analysis. It is being developed incrementally, starting with diode characterization and progressing toward transistor testing, a dedicated user interface, and a custom PCB.

## How It Works

1. The Arduino UNO R4 WiFi generates a test voltage using its built-in 12-bit DAC.
2. A current-limiting resistor and the semiconductor device form a test circuit.
3. The Arduino's 14-bit ADC measures the applied voltage and the voltage across the device.
4. Firmware calculates current using the measured voltage drop across the resistor.
5. MATLAB receives the measurements over USB serial communication, plots the current-voltage (I-V) curve, and exports the data to CSV.

```text
Arduino DAC (A0) --> Test circuit --> Arduino ADC (A2, A3)
                                           |
                                           v
                                    USB serial
                                           |
                                           v
                              MATLAB: analysis and plots
```

## Current Progress

- [x] Verify Arduino firmware execution and serial communication
- [x] Verify DAC-to-ADC loopback at multiple voltage setpoints
- [x] Build a 1N4007 diode test circuit
- [x] Measure diode forward voltage and current
- [x] Perform an automated 51-point voltage sweep
- [x] Receive experimental measurements in MATLAB
- [x] Generate an I-V characteristic curve and export CSV data
- [ ] Perform independent voltage and resistance calibration
- [ ] Improve measurement repeatability and evaluate uncertainty
- [ ] Compare experimental data against LTspice simulations
- [ ] Characterize LEDs and BJTs
- [ ] Expand to MOSFET testing
- [ ] Develop a MATLAB App Designer interface
- [ ] Design and fabricate a custom PCB

## Hardware and Software

| Hardware | Purpose |
| --- | --- |
| Arduino UNO R4 WiFi | Voltage generation, measurements, and firmware execution |
| 1N4007 diode | Initial semiconductor device under test |
| 100 kΩ resistor | Current limiting and indirect current measurement |
| Breadboard and jumper wires | Prototyping |
| USB-C data cable | Power and communication |
| Digital multimeter | Planned independent calibration |

| Software | Purpose |
| --- | --- |
| Arduino IDE / C++ | Embedded firmware |
| MATLAB | Serial data acquisition, plotting, and analysis |
| LTspice | Planned circuit simulation and validation |
| KiCad | Planned PCB design |
| Git / GitHub | Version control and documentation |

## Experiment 02: Diode Characterization

### Circuit

```text
                         100 kΩ           1N4007
A0 (DAC) ----+----------/\/\/\----+------|>|------ GND
             |                     |
             A2                    A3
```

The diode cathode (striped end) connects to GND. A2 measures the applied voltage, and A3 measures the forward voltage of the diode. The resistor is intentionally large to keep the load on the Arduino DAC light; this initial circuit is limited to low-current tests.

The current is calculated as:

```text
Id = (Vs - Vd) / R
```

where `Vs` is the applied voltage measured at A2, `Vd` is the diode voltage measured at A3, and `R` is the nominal 100 kΩ resistance.

### Reproduce the experiment

1. Disconnect USB power before assembling the circuit according to the diagram.
2. Connect the Arduino over USB and select **Arduino UNO R4 WiFi** in Arduino IDE.
3. Upload the diode sweep firmware. It uses 12-bit DAC output, 14-bit ADC input, and a 115200 baud serial connection.
4. Verify that the Arduino outputs CSV-formatted measurements in Serial Monitor, then close Serial Monitor.
5. In MATLAB, run `serialportlist("available")` to identify the serial port. Update the port in the MATLAB script to match your computer (for example, `/dev/ttyACM0` on Ubuntu).
6. Run the MATLAB script to collect a complete sweep, generate the I-V plot, and save the measurement table.

### Initial results

The prototype successfully collected 51 points over a single forward-bias voltage sweep. One recorded sweep produced the following approximate ranges:

| Measurement | Observed range |
| --- | --- |
| Applied test voltage | 0.364 to 4.023 V |
| Diode forward voltage | 0.332 to 0.473 V |
| Diode forward current | 0.324 to 35.547 µA |

The measured curve showed the expected nonlinear increase in forward current as diode voltage increased. These are preliminary experimental results rather than calibrated device specifications.

## Development Notes and Limitations

- Initial loopback testing encountered intermittent readings when jumper connections were moved. After correcting the test setup and modifying the firmware to avoid repeatedly initializing the DAC for a constant output, stable ADC readings were obtained.
- The three-point loopback produced approximately 4097, 8192–8193, and 12288 ADC counts for DAC codes 1024, 2048, and 3072, respectively. This verified relative DAC-ADC response, not absolute voltage accuracy.
- USB-powered operation does not guarantee an exact 5 V reference. The prototype currently uses an estimated 4.65 V reference, inferred from the preliminary 3.3 V rail measurement. It has not been independently verified with a multimeter.
- The resistor value is nominal. Both voltage reference and resistor tolerance affect calculated current.
- The DAC is not intended to drive high-current loads directly. Higher-current diode or transistor characterization will require an appropriately designed analog driver and current limiting.
- The current prototype exhibits small measurement fluctuations. Future experiments will evaluate averaging, repeatability, calibration, and uncertainty.

## Repository Organization

The following is the intended repository structure. Each experiment will preserve the relevant firmware, MATLAB code, measurements, figures, photos, simulations, and notes. As the project develops, reusable software and final hardware designs will move into their corresponding top-level directories.

```text
SemiScope/
├── README.md
├── experiments/
│   ├── 01_DAC_ADC_Verification/
│   ├── 02_Diode_Characterization/
│   │   ├── firmware/
│   │   ├── matlab/
│   │   ├── data/
│   │   ├── figures/
│   │   ├── photos/
│   │   ├── simulations/
│   │   └── notes.md
│   ├── 03_LED_Characterization/
│   └── 04_BJT_Characterization/
├── hardware/
├── firmware/
├── matlab/
├── documentation/
└── resources/
```

Raw measurement files should be preserved per run instead of overwritten. Figures and processed results should identify the experiment and run used to generate them.

## Learning Goals

- Semiconductor device behavior and electrical I-V characteristics
- Analog circuit design, current sensing, and signal conditioning
- Digital-to-analog and analog-to-digital conversion
- Embedded firmware and automated measurements
- MATLAB-based instrumentation and data analysis
- Experimental validation, repeatability, and uncertainty
- PCB design and hardware-software integration

## References

- [Arduino UNO R4 WiFi documentation](https://docs.arduino.cc/hardware/uno-r4-wifi/)
- [Arduino UNO R4 ADC resolution](https://docs.arduino.cc/tutorials/uno-r4-wifi/adc-resolution/)
- [Arduino Renesas core: DAC output spikes, issue #460](https://github.com/arduino/ArduinoCore-renesas/issues/460)
- [MATLAB serial port communication](https://www.mathworks.com/help/matlab/import_export/write-and-read-serial-port-data.html)
- [Tektronix: MOSFET I-V characterization](https://www.tek.com/en/blog/how-to-measure-a-mosfet-i-v-curve)
- [Texas Instruments: An Engineer's Guide to Current Sensing](https://www.ti.com/lit/eb/slyy154b/slyy154b.pdf)

## Author

Tanish Arique | Electrical and Computer Engineering student, University at Albany

SemiScope is an independent educational engineering project and is not intended to replace calibrated laboratory instrumentation.
