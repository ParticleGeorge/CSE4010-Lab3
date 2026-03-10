// fullAdder_tb.v
`timescale 1 ns / 1 ns // sets up clock
`include "fullAdder.v" // gives access to modules given in file

module fullAdder_tb; // define testbench

reg A, B, carryIn;  // inputs
wire sum, carryOut; // outputs

fullAdder uut(A, B, carryIn, sum, carryOut); // creating an instance of fullAdder circuit (unit under test)
                                             // 3 inputs 2 outputs
initial begin // start and stop clock
    
    $dumpfile("fullAdder_tb.vcd"); // save waveform to file we can look at later
    $dumpvars(0, fullAdder_tb);    

    // covering all possible combinations
    {A, B, carryIn} = 3'd0; #20; // treat as 3 bit binary number equal to the decimal value of 0 (0, 0, 0)
    {A, B, carryIn} = 3'd1; #20; // treat as 3 bit binary number equal to the decimal value of 1 (0, 0, 1)
    {A, B, carryIn} = 3'd2; #20; // treat as 3 bit binary number equal to the decimal value of 2 (0, 1, 0)
    {A, B, carryIn} = 3'd3; #20; // treat as 3 bit binary number equal to the decimal value of 3 (0, 1, 1)
    {A, B, carryIn} = 3'd4; #20; // treat as 3 bit binary number equal to the decimal value of 4 (1, 0, 0)
    {A, B, carryIn} = 3'd5; #20; // treat as 3 bit binary number equal to the decimal value of 5 (1, 0, 1)
    {A, B, carryIn} = 3'd6; #20; // treat as 3 bit binary number equal to the decimal value of 6 (1, 1, 0)
    {A, B, carryIn} = 3'd7; #20; // treat as 3 bit binary number equal to the decimal value of 7 (1, 1, 1)
    $display("Finished additions!"); // display final message

end

endmodule