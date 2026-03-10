// fullSubtractor_tb.v
`timescale 1 ns / 1 ns // sets up clock
`include "fullSubtractor.v" // gives access to modules given in file

module fullSubtractor_tb; // define testbench

reg A, B, borrowIn;  // inputs
wire diff, borrowOut; // outputs

fullSubtractor uut(A, B, borrowIn, diff, borrowOut); // creating an instance of fullSubtractor circuit (unit under test)
                                             // 3 inputs 2 outputs
initial begin // start and stop clock
    
    $dumpfile("fullSubtractor_tb.vcd"); // save waveform to file we can look at later
    $dumpvars(0, fullSubtractor_tb);    

    // covering all possible combinations
    {A, B, borrowIn} = 3'd0; #20; // treat as 3 bit binary number equal to the decimal value of 0 (0, 0, 0)
    {A, B, borrowIn} = 3'd1; #20; // treat as 3 bit binary number equal to the decimal value of 1 (0, 0, 1)
    {A, B, borrowIn} = 3'd2; #20; // treat as 3 bit binary number equal to the decimal value of 2 (0, 1, 0)
    {A, B, borrowIn} = 3'd3; #20; // treat as 3 bit binary number equal to the decimal value of 3 (0, 1, 1)
    {A, B, borrowIn} = 3'd4; #20; // treat as 3 bit binary number equal to the decimal value of 4 (1, 0, 0)
    {A, B, borrowIn} = 3'd5; #20; // treat as 3 bit binary number equal to the decimal value of 5 (1, 0, 1)
    {A, B, borrowIn} = 3'd6; #20; // treat as 3 bit binary number equal to the decimal value of 6 (1, 1, 0)
    {A, B, borrowIn} = 3'd7; #20; // treat as 3 bit binary number equal to the decimal value of 7 (1, 1, 1)
    $display("Finished subtractions!"); // display final message

end

endmodule