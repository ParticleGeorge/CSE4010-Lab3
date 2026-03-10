// fullAdder.v
module halfAdder(op1, op2, sum, carry);

    // this is a circuit that represents a half adder
    input op1, op2;    // inputs
    output sum, carry; // outputs

    assign sum = op1 ^ op2;   // ^ represents xor
    assign carry = op1 & op2; // & represents and

endmodule

module fullAdder(A, B, carryIn, sum, carryOut);

    // cirucuit for full adder, which is two half adders
    // inputs and outputs
    input A, B, carryIn;  // inputs
    output sum, carryOut; // outputs

    // intermediary wires
    wire c, d, e, f;

    halfAdder u1(A, B, c, d);       // using the halfAdder module from above
    halfAdder u2(carryIn, c, e, f); // using the halfAdder module from above

    assign carryOut = f | d; // | represents or
    assign sum = e; // sum of intermediary wire e

endmodule

