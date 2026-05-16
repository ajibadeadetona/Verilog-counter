# 4-Bit Synchronous Counter (Verilog)

A simple 4-bit synchronous counter written in Verilog HDL, with an
accompanying testbench. Built as part of self-directed learning while
ramping up on hardware description languages.

## What it does

The counter has three inputs and one output:

| Signal | Direction | Description                       |
|--------|-----------|-----------------------------------|
| clk    | input     | Clock signal                      |
| rst_n  | input     | Active-low synchronous reset      |
| en     | input     | Enable; counter advances only when high |
| count  | output    | 4-bit count value (0 to 15)       |

On each rising edge of `clk`:
- If `rst_n` is low, `count` is set to 0
- Else if `en` is high, `count` is incremented by 1
- Otherwise `count` holds its current value

The counter wraps from 15 (`4'b1111`) back to 0 on the next increment.

## Files

- `counter.v` — RTL design of the counter module
- `tb_counter.v` — Testbench exercising reset, enable, hold, and wrap

## How to simulate

Using [Icarus Verilog](http://iverilog.icarus.com/) and
[GTKWave](http://gtkwave.sourceforge.net/) (both free and open source):

```bash
# Compile design and testbench
iverilog -o counter_sim counter.v tb_counter.v

# Run simulation
vvp counter_sim

# View waveforms
gtkwave counter.vcd
```

## Next steps

- Extend to a parameterized N-bit counter using Verilog parameters
- Add an up/down control input
- Write a finite state machine: traffic light controller or
  vending-machine controller
- Try the same design in SystemVerilog with assertions
