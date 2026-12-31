# RV32IM RISC-V MCU on FPGA (VHDL)

A RISC-V microcontroller built around a single-cycle RV32IM core, implemented in VHDL and running on an Intel Cyclone IV E FPGA (EP4CE115F29C7).

Final project of the **Advanced CPU Architecture & Hardware Accelerators Lab** (361-1-4693), Ben-Gurion University of the Negev, 2026.
Lab engineer: **Hananya Ribo**. Team: **Priel Tiran** and **Oshrath Elijah**.

## What we built

Starting from the course's single-cycle RV32IM core, we extended it into a full MCU:

- **Division accelerator** – 32-bit unsigned multi-cycle divider (shift-and-subtract) for `DIV`, `DIVU`, `REM`, `REMU`. Runs in its own fast clock domain; the CPU stalls the PC until the result is ready.
- **Clock-domain crossing** – CPU at 25 MHz (MCLK), divider at 75 MHz (DIVCLK). Two-flop synchronizer for the request, edge detection for a single start pulse, operands held stable before the request crosses.
- **Memory-mapped I/O** – LEDs, 7-segment displays and switches on a shared bidirectional data bus (address bit A13 separates DTCM from I/O).
- **Basic Timer** – Compare mode (periodic interrupts), Output Compare (PWM) and Input Capture.
- **Interrupts** – KEY1–KEY3 and the timer, through an interrupt controller (IE / IFG / TYPE registers, priority, GIE) and an interrupt service sequence in the control unit.

```mermaid
flowchart LR
    CLK[50 MHz board clock] --> CT[Clock Tree<br/>PLLs]
    CT -- MCLK 25 MHz --> CORE[RV32IM single-cycle core<br/>ITCM / DTCM]
    CT -- DIVCLK 75 MHz --> DIV[Divider accelerator<br/>32 cycles]
    CT -- SMCLK 25 MHz --> PER
    CORE <-->|CDC request and result| DIV
    CORE <-->|memory-mapped bus| PER[Peripherals<br/>GPIO, Basic Timer, Interrupt Controller]
    PER -- INTR / INTA --> CORE
```

## Results

| Metric | Value |
|---|---|
| Clocks | MCLK / SMCLK 25 MHz, DIVCLK 75 MHz |
| Timing | Positive slack on all three clocks |
| DIVCLK tuning | 100 MHz failed timing → lowered to 75 MHz |
| Divider latency | 32 DIVCLK cycles |

## Verification

- ModelSim simulation, checked against the RARS RISC-V simulator as a golden model
- On-board validation with SignalTap Logic Analyzer and the In-System Memory Content Editor
- Quartus synthesis and timing analysis

![ModelSim simulation](docs/modelsim_waveform.png)

## Repository layout

| Folder | Contents |
|---|---|
| `rtl/` | Synthesizable VHDL |
| `tb/` | Testbench with stimulus options for GPIO, KEY interrupts and timer input capture |
| `sim/` | ModelSim wave setup |
| `constraints/` | Timing constraints (`.sdc`) |

Key files for the accelerator and CDC: `rtl/div_accelerator.vhd`, `rtl/Divider.vhd`, `rtl/Sync.vhd`, `rtl/clock_tree.vhd`.

## Notes

- The core baseline files (`RV32IM_CORE`, `IFETCH`, `IDECODE`, `EXECUTE`, `DMEMORY`, `CONTROL` and the packages) come from the course lab and keep their original copyright headers; we modified them for the accelerator and interrupts.
- `PLL.vhd` and `DIV_PLL.vhd` are Quartus-generated IP.
- Test programs (`ITCM.hex`, `DTCM.hex`) are not included. Set the `init_file` paths in `IFETCH.VHD` and `DMEMORY.VHD` to your own program images, and set `G_MODELSIM` in `cond_compilation_package.vhd` (1 for ModelSim, 0 for the FPGA).
