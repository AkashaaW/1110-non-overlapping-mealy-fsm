`timescale 1ns/1ps

module testbench;

reg clk;
reg rst_n;
reg in_bit;
wire Y;

sequence_detector uut (
    .clk(clk),
    .rst_n(rst_n),
    .in_bit(in_bit),
    .Y(Y)
);

always #5 clk = ~clk;

initial begin
    clk = 0;
    rst_n = 0;
    in_bit = 0;

    // Reset
    #12;
    rst_n = 1;

    // Apply 1110
    @(negedge clk) in_bit = 1;
    @(negedge clk) in_bit = 1;
    @(negedge clk) in_bit = 1;
    @(negedge clk) in_bit = 0;

    // Additional idle cycles
    @(negedge clk) in_bit = 0;

    #10;
    $finish;
end

initial begin
    $monitor("Time=%0t | clk=%b | rst_n=%b | in_bit=%b | Q1=%b | Q0=%b | Y=%b",
             $time, clk, rst_n, in_bit, uut.Q1, uut.Q0, Y);
end

initial begin
    $dumpfile("simulation/waveform.vcd");
    $dumpvars(0, testbench);
end

endmodule