import cpu;

// a | b | sum | carry
// --+---+-----+------
// 0 | 0 |  0  |   0
// 0 | 1 |  1  |   0
// 1 | 0 |  1  |   0
// 1 | 1 |  0  |   1
fn TestHalfAdder() {
    var sum = false;
    var carry = false;

    sum, carry = ALUHalfAdder(false, false);
    assert(NOT(sum));
    assert(NOT(carry));

    sum, carry = ALUHalfAdder(false, true);
    assert(sum);
    assert(NOT(carry));

    sum, carry = ALUHalfAdder(true, false);
    assert(sum);
    assert(NOT(carry));

    sum, carry = ALUHalfAdder(true, true);
    assert(NOT(sum));
    assert(carry);
}

// a | b | cin | sum | cout
// --+---+-----+-----+-----
// 0 | 0 |  0  |  0  |  0
// 0 | 0 |  1  |  1  |  0
// 0 | 1 |  0  |  1  |  0
// 0 | 1 |  1  |  0  |  1
// 1 | 0 |  0  |  1  |  0
// 1 | 0 |  1  |  0  |  1
// 1 | 1 |  0  |  0  |  1
// 1 | 1 |  1  |  1  |  1
fn TestFullAdder() {
    var sum = false;
    var cout = false;

    sum, cout = ALUFullAdder(false, false, false);
    assert(NOT(sum));
    assert(NOT(cout));

    sum, cout = ALUFullAdder(false, false, true);
    assert(sum);
    assert(NOT(cout));

    sum, cout = ALUFullAdder(false, true, false);
    assert(sum);
    assert(NOT(cout));

    sum, cout = ALUFullAdder(false, true, true);
    assert(NOT(sum));
    assert(cout);

    sum, cout = ALUFullAdder(true, false, false);
    assert(sum);
    assert(NOT(cout));

    sum, cout = ALUFullAdder(true, false, true);
    assert(NOT(sum));
    assert(cout);

    sum, cout = ALUFullAdder(true, true, false);
    assert(NOT(sum));
    assert(cout);

    sum, cout = ALUFullAdder(true, true, true);
    assert(sum);
    assert(cout);
}

fn main() {
    TestHalfAdder();
    TestFullAdder();
}
