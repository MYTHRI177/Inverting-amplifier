# Inverting Amplifier using Verilog HDL

## 📌 Project Overview

This project implements a **behavioral model of an Inverting Amplifier** using Verilog HDL.

An inverting amplifier is an operational amplifier configuration in which the output voltage is amplified and inverted relative to the input voltage.

The Verilog model represents the ideal mathematical behavior of the amplifier.

The voltage gain is:

```text
Av = -Rf / Rin
```

For this project:

```text
Rin = 10 kΩ
Rf  = 20 kΩ
```

Therefore:

```text
Av = -20k / 10k
Av = -2
```

Thus:

```text
Vout = -2 × Vin
```

---

## 🔹 Features

* Behavioral Verilog model
* Configurable input and feedback resistance
* Negative voltage gain
* Output inversion
* Verilog testbench included
* Multiple input conditions tested
* Simulation output included

---

## 🔹 Circuit Concept

The ideal inverting amplifier can be represented as:

```text
                 Rf
          ┌────/\/\/\────┐
          │              │
          │              │
Vin ──Rin─┴───(-)        │
             │   \       │
             │    \______┴── Vout
             │    /
GND ─────────(+) /
```

---

## 🔹 Components / Parameters

| Parameter                | Value                  |
| ------------------------ | ---------------------- |
| Input Resistance (Rin)   | 10 kΩ                  |
| Feedback Resistance (Rf) | 20 kΩ                  |
| Voltage Gain             | -2                     |
| Input Type               | DC test values         |
| Output                   | Inverted and amplified |

---

## 🔹 Voltage Gain

The voltage gain of an ideal inverting amplifier is:

```text
Av = -Rf / Rin
```

Substituting the selected resistor values:

```text
Av = -20 kΩ / 10 kΩ

Av = -2
```

The negative sign indicates that the output is inverted relative to the input.

---

## 🔹 Mathematical Model

The Verilog module implements:

```text
Vout = Gain × Vin
```

where:

```text
Gain = -(Rf / Rin)
```

Therefore:

```text
Vout = -2 × Vin
```

---

## 📊 Input and Output Verification

|    Vin | Expected Vout | Simulated Vout | Result |
| -----: | ------------: | -------------: | :----: |
|  0.0 V |         0.0 V |          0.0 V |  PASS  |
|  0.5 V |        -1.0 V |         -1.0 V |  PASS  |
|  1.0 V |        -2.0 V |         -2.0 V |  PASS  |
| -1.0 V |         2.0 V |          2.0 V |  PASS  |
|  2.0 V |        -4.0 V |         -4.0 V |  PASS  |

**Simulation Status: PASS ✅**

---

## 📂 Project Structure

```text
inverting-amplifier-verilog/
│
├── inverting_amplifier.v
├── inverting_amplifier_tb.v
├── simulation_output.txt
└── README.md
```

### File Description

**`inverting_amplifier.v`**

Contains the behavioral Verilog model of the ideal inverting amplifier.

**`inverting_amplifier_tb.v`**

Contains the testbench used to apply different input voltages and verify the output.

**`simulation_output.txt`**

Contains the expected simulation results.

**`README.md`**

Contains the project documentation, theory, equations, verification table, and simulation instructions.

---

## 🛠️ Tools Used

* Verilog HDL
* Icarus Verilog
* ModelSim / QuestaSim
* Vivado
* GitHub

---

## ▶️ Simulation using Icarus Verilog

Compile the design and testbench:

```bash
iverilog -g2012 -o inverting_amp_sim inverting_amplifier.v inverting_amplifier_tb.v
```

Run the simulation:

```bash
vvp inverting_amp_sim
```

---

## 📋 Expected Simulation Output

```text
==============================================
       INVERTING AMPLIFIER SIMULATION
==============================================
Rin = 10 kOhm
Rf  = 20 kOhm
Gain = -Rf/Rin = -2
----------------------------------------------
Time=10 | Vin=0.00 V | Vout=-0.00 V
Time=20 | Vin=0.50 V | Vout=-1.00 V
Time=30 | Vin=1.00 V | Vout=-2.00 V
Time=40 | Vin=-1.00 V | Vout=2.00 V
Time=50 | Vin=2.00 V | Vout=-4.00 V
----------------------------------------------
Simulation Completed Successfully
==============================================
```

---

## 🎯 Applications

Inverting amplifier configurations are commonly used in:

* Analog signal processing
* Audio circuits
* Signal conditioning
* Active filters
* Sensor interfaces
* Instrumentation systems
* Analog computation

---

## 📚 Learning Outcomes

This project helps understand:

* Operational amplifier fundamentals
* Inverting amplifier operation
* Negative feedback
* Voltage gain
* Behavioral Verilog modeling
* Real-number signals in Verilog
* Testbench development
* Functional verification
* Simulation-based circuit analysis

---

## 🚀 Future Improvements

This project can be extended to implement:

1. Non-Inverting Amplifier
2. Voltage Follower
3. Summing Amplifier
4. Differential Amplifier
5. Integrator
6. Differentiator
7. Active Low-Pass Filter
8. Active High-Pass Filter

---

## 👩‍💻 Author

**Mythri**

Electronics and Communication Engineering (ECE)

---

## ⭐ Conclusion

The inverting amplifier was successfully modeled using Verilog HDL.

For `Rin = 10 kΩ` and `Rf = 20 kΩ`, the calculated voltage gain is `-2`. Simulation results confirm that the output voltage is twice the input voltage in magnitude and has the opposite polarity.

This project demonstrates how an analog circuit's ideal mathematical behavior can be represented and verified using behavioral Verilog.
