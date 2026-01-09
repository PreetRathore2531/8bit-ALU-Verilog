# 8bit-ALU-Verilog

## Overview
This project implements an **8-bit Arithmetic Logic Unit (ALU)** using **Verilog HDL**.
The ALU is a **fully combinational RTL module** that performs arithmetic and logical
operations based on control signals.

## Features
- 8-bit data width
- Fully combinational design
- Control-based operation selection
- Synthesizable Verilog RTL

## Operations Supported
- Addition (A + B)
- Subtraction (A − B using two’s complement)
- Bitwise NOR
- Bitwise NAND

## Design Summary
- Addition and subtraction are implemented using a single adder  
- Subtraction is performed as `A + ~B + 1`  
- Multiplexers select the output based on `ALU_ctrl`

## Tools
- Verilog HDL
- Vivado (simulation)

## Author
**Preet Rathore**  
Electronics & Communication Engineering Student
