# 8-bit-ALU-Verilog
A fully synthesizable 8-bit ALU designed in Verilog, featuring 15 operations and comprehensive status flags (Zero, Carry, Negative, Overflow) with a self-checking testbench and verified waveforms.

## What is this?
 
This is an 8-bit Arithmetic Logic Unit (ALU) that I designed and verified using standard Verilog. It acts like the math brain of a processor. You give it two 8-bit numbers, tell it what operation to do, and it gives you the answer.

I also added status flags (Zero, Carry, Negative, Overflow) so the CPU knows if the math went wrong (like if the result was too big to fit in 8 bits).

## What operations can it do?

It uses a 4-bit selector (ALU_Sel) to choose from 15 different operations:

Math: Add, Subtract, Multiply, Divide

Logic: AND, OR, XOR, NAND, NOR, XNOR

Shifting: Shift Left, Shift Right, Rotate Left, Rotate Right

Comparing: A > B, A == B

(Note: Multiplication is truncated to 8 bits because the output is 8-bit).

## How do the flags work?
 
Zero (Z): Turns on if the final answer is exactly 0.

Negative (N): Turns on if the answer is negative (checks the top sign bit).

Carry (C): Turns on if unsigned addition goes over 255.

Overflow (V): Turns on if signed math goes out of bounds

## Some design choices I made
 
The Carry Trick: When adding two 8-bit numbers, the carry (the 9th bit) usually gets thrown away in Verilog. I created a 9-bit temporary register (temp) to catch that 9th bit so the Carry flag works perfectly.

Overflow Logic: I didn't just check if the result was too big. I used the logic (A[7] == B[7]) && (ALU_result[7] != A[7]) to detect if the sign bit accidentally flipped during signed addition.

Testbench Edge Cases: In the testbench, I didn't just test 1+1. I specifically tested 200 + 100 to force a carry, and 100 + 100 to force a signed overflow.

Building this 8-bit ALU from scratch was a huge learning experience for me. Instead of just copying code from the internet, I took the time to understand exactly how the hardware works under the hood.

<img width="1856" height="357" alt="8 bit ALU waveform" src="https://github.com/user-attachments/assets/0723e030-9e74-4b00-aa7a-b5e2cf540b96" />



