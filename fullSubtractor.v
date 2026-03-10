// fullSubtractor.v
module halfSubtractor(op1, op2, diff, borrow);

    // this is a circuit that represents a half subtractor
    input op1, op2;      // inputs
    output diff, borrow; // outputs

    assign diff = op1 ^ op2;    // represent xor
    assign borrow = !op1 & op2; // represent and

endmodule 

module fullSubtractor(A, B, borrowIn, diff, borrowOut);

    // cirucuit for full subtractor, which is two half subtractors
    // inputs and outputs
    input A, B, borrowIn;  // inputs
    output diff, borrowOut; // outputs

    // intermediary wires
    wire c, d, e, f;

    halfSubtractor u1(A, B, c, d);       // using the halfSubtractor module from above
    halfSubtractor u2(c, borrowIn, diff, f); // using the halfSubtractor module from above
                                             // slighty different strucutre due to circuit

    assign borrowOut = d | f; // | represents or

endmodule