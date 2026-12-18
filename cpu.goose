// Defines
// idk what should i even write it's been so long since i haven't code
// i don't even know the goose language, this is my first project on it

// Logic gates
fn XOR(a: bool, b: bool) -> bool {
    return a != b;
}

fn OR(a: bool, b: bool) -> bool {
    return a || b;
}

fn NOT(a: bool) -> bool {
    return !a;
}

fn AND(a: bool, b: bool) -> bool {
    return a && b;
}

import std;
// https://en.wikipedia.org/wiki/Processor_register
struct Register {
    value: u8,
}

// https://en.wikipedia.org/wiki/Arithmetic_logic_unit looked at Arithmetic operations

enum AluOperationType {
    Add,
    Sub,
    Inc,
    And,
    Or,
    Xor,
}

// I needed two results in one function so i came with that solution
struct AluOperationResult {
    result: u8,
    status: bool,
}

// https://en.wikipedia.org/wiki/File:ALU_block.svg
fn ALU(opcode: AluOperationType, status: bool, a: Register, b: Register) -> AluOperationResult {
    if (opcode == AluOperationType.Add) {}
    let result = AluOperationResult { result: 0, status: false };
    return default<AluOperationResult>();
}
// https://www.geeksforgeeks.org/digital-logic/half-adder-in-digital-logic/
fn ALUHalfAdder(a: bool, b: bool) -> bool, bool {
    // Sum = A XOR B
    const sum: bool = XOR(a, b);

    // Carry = A AND B
    const carry: bool = AND(a, b);

    return sum, carry;
}

// https://weinman.cs.grinnell.edu/courses/CSC211/2025S/labs/alu/
// https://weinman.cs.grinnell.edu/courses/CSC211/2025S/labs/alu/full-adder.png
fn ALUFullAdder(carry: bool, a: bool, b: bool) -> bool, bool {
    // first half adder
    const sum1, carry1 = ALUHalfAdder(a, b);

    // second half adder
    const sum2, carry2 = ALUHalfAdder(sum1, carry);

    // Combine both carries, if you may ask why i don't know i just looked into the picture no judge
    return sum2, OR(carry1, carry2);
}
