# Smart Voltage Protection Controller with Configurable Reconnection Delay

A microcontroller-based AC voltage protector that disconnects its output when the monitored voltage leaves a calibrated safe range, then reconnects only after the voltage has remained stable for a selected delay.

The project contains two firmware components in the development workspace:

- **Voltage protection controller** — samples the scaled input through an ADC, controls the output relay/driver, reports its state through LEDs, calibrates its voltage thresholds at startup, and stores the reconnection-delay selection in EEPROM.
- **Arduino configuration pulse sender** — a small utility that sends the pulse sequence used to select one of the controller's delay scenarios. It can also send a long pulse from a push button.

> The controller firmware uses a device-specific `SYSCFG.h` header and register names. The exact target MCU, compiler version, relay circuit, voltage-sensing circuit, and board pin mapping must be confirmed from the hardware design before building or connecting the device.

## Contents

- [How it works](#how-it-works)
- [Protection thresholds](#protection-thresholds)
- [Reconnection-delay scenarios](#reconnection-delay-scenarios)
- [Automatic calibration](#automatic-calibration)
- [Status LEDs](#status-leds)
- [Configuration input](#configuration-input)
- [Arduino pulse sender](#arduino-pulse-sender)
- [Building and programming](#building-and-programming)
- [Suggested hardware connections](#suggested-hardware-connections)
- [Safety](#safety)
- [Known implementation details](#known-implementation-details)
- [License](#license)

## How it works

At startup, the controller initializes its pins and ADC, plays a short LED boot animation, loads or performs calibration, and reads the previously saved delay scenario from EEPROM. The output starts disconnected while the controller checks that the voltage is within range for the selected reconnection delay.

During normal operation, the firmware repeatedly reads the input voltage and runs a four-state protection loop:

1. **High-voltage fault:** the output is off. The controller waits until the reading falls below the high-voltage recovery threshold.
2. **Low-voltage fault:** the output is off. The controller waits until the reading rises above the low-voltage recovery threshold.
3. **Reconnection countdown:** the output stays off while the voltage remains within the safe range. A new high or low fault cancels the countdown and returns the controller to the matching fault state.
4. **Output on:** the output is enabled while the voltage remains between the trip thresholds. Crossing either trip threshold disconnects the output immediately in the control loop.

The delay is therefore applied after the voltage returns to the acceptable band. Any voltage fault during the countdown restarts the waiting period after the input recovers.

## Protection thresholds

The controller measures a conditioned, low-voltage representation of the AC input with its ADC. On first startup, it averages 64 ADC samples and treats that average as the reference reading for 220 V. It derives the four thresholds from that reference:

| Threshold | Formula based on the 220 V ADC reference | Approximate mains voltage |
| --- | ---: | ---: |
| Low-voltage trip | `reference × 175 / 220` | 175 V |
| Low-voltage recovery | `reference × 183 / 220` | 183 V |
| High-voltage recovery | `reference × 243 / 220` | 243 V |
| High-voltage trip | `reference × 250 / 220` | 250 V |

Separate trip and recovery thresholds provide hysteresis, reducing rapid switching around the limits. These voltage values are the firmware's intended scaling; the actual accuracy depends on the voltage-sensing circuit, ADC reference, component tolerances, and calibration conditions.

## Reconnection-delay scenarios

The controller stores the selected scenario in EEPROM and restores it after restart. The available delays are:

| Scenario | Reconnection delay | Relative delay |
| --- | ---: | --- |
| 1 | 10 seconds | Shortest |
| 2 | 45 seconds | Default when EEPROM data is invalid |
| 3 | 270 seconds (4 minutes 30 seconds) | Longest |

The scenario is saved with a magic value and a simple checksum. If the stored data is missing, invalid, or outside the supported range, the firmware selects scenario 2.

## Automatic calibration

Calibration runs automatically if no valid calibration flag is found in EEPROM or if the saved reference reading is outside the accepted ADC range. The controller:

1. Samples the ADC 64 times at 20 ms intervals.
2. Averages those readings as the ADC reference at nominal 220 V.
3. Accepts a reference from 364 through 437 counts.
4. Stores the reference and a calibration marker in EEPROM.
5. Builds the low and high trip/recovery thresholds from that reference.

A successful calibration is indicated by two red-yellow-green LED sequences. An out-of-range reading enters a repeating calibration-error LED pattern and does not continue into normal protection operation. For a meaningful calibration, power the sensing circuit with a known, stable input near its nominal 220 V reference condition.

## Status LEDs

The firmware assigns the indicators as follows:

| Indicator | MCU pin | Meaning in the firmware |
| --- | --- | --- |
| Red | `PC2` | High- or low-voltage fault; also blinks during configuration-mode entry |
| Yellow | `PC3` | Calibration in progress or reconnection countdown / received configuration pulse |
| Green | `PA6` | Output is enabled |

The yellow LED is active-low in the provided controller source; verify LED polarity against the board circuitry.

## Configuration input

The controller reads the configuration signal on `PC1`. During startup, if this input is high, the firmware flashes the red LED three times and listens for pulse commands for up to 60 seconds.

- A high pulse lasting **80–200 ms** increments the scenario selection by one.
- A high pulse lasting **800 ms or longer** ends pulse collection.
- The resulting selection is saved to EEPROM and used as the reconnection delay.

The firmware limits the pulse count to scenarios 1–3. Its listener starts counting at zero and falls back to scenario 1 when it receives no valid short pulse before the terminating pulse or timeout. Send only clean, well-separated logic-level pulses; electrical levels and input conditioning must match the target MCU.

## Arduino pulse sender

The Arduino sketch is located in the development workspace at:

`voltage-protector-controller-arduino/voltage-protector-controller/voltage-protector-controller.ino`

It uses:

| Arduino pin | Function |
| --- | --- |
| D8 | Pulse output to the controller's configuration interface |
| D2 | Push button input, configured with `INPUT_PULLUP`; connect a momentary button between D2 and GND |
| USB serial | Accepts scenario commands at 9600 baud |

Enter `1`, `2`, or `3` in the serial monitor to send that many 100 ms pulses, with 300 ms low gaps, followed by a 1-second terminating pulse. The sketch prints a confirmation when the sequence is sent. Pressing the D2 button sends a 4-second high pulse. The controller firmware treats a pulse of 800 ms or longer as the end of pulse collection; with no preceding short pulses, the current controller code selects scenario 1.

The pulse sender and controller require a compatible signal interface. Do not connect MCU pins directly if their logic voltages, grounds, isolation requirements, or transient protection are incompatible.

## Building and programming

### Controller firmware

The controller source in the development workspace is:

`voltage-protector-auto-calibration/voltage-protector-auto-calibration.C`

The file is written for a specific MCU toolchain: it includes `SYSCFG.h` and uses device registers, EEPROM routines, and compiler-specific delay macros. Open it with the toolchain and device support package matching the actual controller MCU, select the correct target and clock configuration, then build and program the generated firmware. The source defines a 32 MHz clock (`_XTAL_FREQ`). Confirm that this matches the oscillator and configuration bits on the board before programming.

The workspace also contains generated build/debug outputs for the controller. These outputs are toolchain-specific and should be regenerated from the C source when changing the target or firmware.

### Arduino pulse sender

1. Open the `.ino` file above in Arduino IDE or a compatible Arduino build environment.
2. Select the board connected to the pulse sender and its serial port.
3. Build and upload the sketch.
4. Open Serial Monitor at **9600 baud** and send `1`, `2`, or `3` to test a scenario command.

No Arduino library dependencies are used by the sketch.

## Suggested hardware connections

The source assigns these controller signals:

| Controller signal | MCU pin | Purpose |
| --- | --- | --- |
| Output control | `PA0` | Relay or external driver control |
| Voltage ADC input | `PA1` / AN1 | Conditioned voltage-sense signal |
| Configuration input | `PC1` | Scenario pulse input |
| Red LED | `PC2` | Fault / configuration indication |
| Yellow LED | `PC3` | Calibration / countdown indication |
| Green LED | `PA6` | Output-on indication |

The relay coil or other load must be driven through a properly rated driver stage; `PA0` is a logic control output. The voltage-sense input must be designed to keep the ADC within the MCU's absolute maximum ratings under every expected mains condition. Confirm the active level of the relay/driver and all LED circuits against the board before use.

## Safety

This project is intended for AC voltage protection, and its sensing and load circuits may be connected to hazardous mains voltage. Mains wiring, isolation, fusing, creepage and clearance, enclosure, grounding, surge protection, and relay ratings must be designed and reviewed by a qualified person for the intended voltage, current, installation category, and local electrical requirements. Never connect mains directly to a microcontroller or USB-connected Arduino. Test the low-voltage firmware interface with a safe, isolated signal source before connecting it to mains hardware.

This firmware is provided as a project example and does not by itself establish product safety, measurement accuracy, or compliance with electrical standards.

## Known implementation details

- The controller source sets `selected_scenario` to 2 initially and also uses scenario 2 when saved scenario data fails validation.
- The calibration acceptance range is an ADC count range, not a direct measurement in volts.
- The provided Arduino button sends a 4-second pulse. In the current controller listener, a long pulse terminates configuration and selects scenario 1 if there were no short selection pulses first.
- Exact MCU model, board schematic, sensing-divider values, relay hardware, and production test procedure are not specified in the source files. These must be documented for a reproducible hardware build.

## License

This project is distributed under the [MIT License](LICENSE).
