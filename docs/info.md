## How it works

This project is a purely combinational 1-to-8 demultiplexer (`tt_um_demultiplexor_1a8`).

The single data input `din` is routed to one of eight outputs (`y0` to `y7`),
chosen by the 3-bit select `sel[2:0]`. All the other outputs stay at 0.
An `enable` input forces all outputs to 0 when it is low.

Inputs:

| Pin     | Name   | Function                    |
|---------|--------|-----------------------------|
| ui[0]   | din    | Data input                  |
| ui[1]   | sel0   | Select bit 0 (LSB)          |
| ui[2]   | sel1   | Select bit 1                |
| ui[3]   | sel2   | Select bit 2 (MSB)          |
| ui[4]   | enable | Enable (1 = active)         |

Outputs: `uo[0]` to `uo[7]` correspond to `y0` to `y7`.

Truth table (with `enable = 1`):

| sel[2:0] | Active output |
|----------|---------------|
| 000      | y0 = din      |
| 001      | y1 = din      |
| 010      | y2 = din      |
| 011      | y3 = din      |
| 100      | y4 = din      |
| 101      | y5 = din      |
| 110      | y6 = din      |
| 111      | y7 = din      |

The clock and reset are not used. The bidirectional pins (`uio`) are unused and
configured as inputs.

## How to test

1. Set `ui[4]` (enable) to 1.
2. Set `ui[0]` (din) to 1.
3. Change `ui[3:1]` (sel) from 000 to 111.
4. Check that exactly one output of `uo[7:0]` goes high each time, following the
   truth table above (for example, sel = 011 turns on `uo[3]`).
5. Set `din` to 0 and check that all outputs are 0.
6. Set `enable` to 0 and check that all outputs are 0 regardless of `din` and `sel`.

## External hardware

No external hardware is required. Optionally, you can connect 8 LEDs (with
current-limiting resistors) to `uo[7:0]` to see which output is active, and use
switches or a DIP switch on `ui[4:0]` to control the inputs.
