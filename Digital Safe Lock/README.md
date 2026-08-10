# Digital Safe Lock using Verilog HDL

## Overview

This project implements a Digital Safe Lock using Verilog HDL. The system authenticates a 4-bit password entered by the user. If the entered password matches the stored password, the safe unlocks. Otherwise, it remains locked and an alarm is activated. The design is verified using a testbench and simulation.

---

## Features

- 4-bit password authentication
- Unlocks only with the correct password
- Alarm for incorrect password
- Lock indication
- Reset functionality
- Easy to modify password
- Verified through simulation

---

## Inputs

| Signal | Description |
|---------|-------------|
| clk | System Clock |
| reset | Reset System |
| enter | Password Enter Signal |
| password[3:0] | User Password |

---

## Outputs

| Signal | Description |
|---------|-------------|
| unlock | Unlock Indicator |
| lock | Lock Indicator |
| alarm | Wrong Password Alarm |

---

## Default Password

1010

---

## Operation

- Reset initializes the safe in the locked state.
- User enters a 4-bit password.
- Pressing **Enter** checks the password.
- If correct:
  - Unlock = 1
  - Lock = 0
  - Alarm = 0
- If incorrect:
  - Unlock = 0
  - Lock = 1
  - Alarm = 1

---

## Tools Used

- Verilog HDL
- ModelSim
- Vivado
- GTKWave

---

## Files

```
src/
    digital_safe_lock.v

testbench/
    digital_safe_lock_tb.v

simulation/
    waveform.png
    expected_output.txt
```

---

## Applications

- Electronic Door Locks
- Security Systems
- Locker Control
- Password Authentication
- Digital Access Control