import cpu;

fn TestHalfAdder() {
    var sum = false;
    var carry = false;

    //                        a      b
    sum, carry = ALUHalfAdder(false, false);
    assert(sum == false && carry == false);

    sum, carry = ALUHalfAdder(false, true);
    assert(sum == true && carry == false);

    sum, carry = ALUHalfAdder(true, false);
    assert(sum == true && carry == false);

    sum, carry = ALUHalfAdder(true, true);
    assert(sum == false && carry == true);
}

fn TestFullAdder() {
    var sum = false;
    var cout = false;

    //                       a      b      cin
    sum, cout = ALUFullAdder(false, false, false);
    assert(sum == false && cout == false);

    sum, cout = ALUFullAdder(false, false, true);
    assert(sum == true && cout == false);

    sum, cout = ALUFullAdder(false, true, false);
    assert(sum == true && cout == false);

    sum, cout = ALUFullAdder(false, true, true);
    assert(sum == false && cout == true);

    sum, cout = ALUFullAdder(true, false, false);
    assert(sum == true && cout == false);

    sum, cout = ALUFullAdder(true, false, true);
    assert(sum == false && cout == true);

    sum, cout = ALUFullAdder(true, true, false);
    assert(sum == false && cout == true);

    sum, cout = ALUFullAdder(true, true, true);
    assert(sum == true && cout == true);
}

fn main() {
    TestHalfAdder();
    TestFullAdder();
}
