`timescale 1ns/1ps

module testbench;

reg clk;
reg rst_n;
reg in_bit;
wire Y;

// Instantiate sequence detector
sequence_detector uut (
    .clk(clk),
    .rst_n(rst_n),
    .in_bit(in_bit),
    .Y(Y)
);

// Clock generation (10 ns period)
always #5 clk = ~clk;

// Test sequence
initial begin

    // Initialize signals
    clk = 0;
    rst_n = 0;
    in_bit = 0;

    // Reset
    #10;
    rst_n = 1;

    // Apply input sequence
    #10 in_bit = 1;
    #10 in_bit = 0;
    #10 in_bit = 1;
    #10 in_bit = 1;
    #10 in_bit = 0;
    #10 in_bit = 1;

    #20;

    $finish;

end

// Monitor signals
initial begin
    $monitor("Time=%0t | clk=%b | rst_n=%b | in_bit=%b | Y=%b",
              $time, clk, rst_n, in_bit, Y);
end

// Generate waveform file
initial begin
    $dumpfile("simulation/waveform.vcd");
    $dumpvars(0, testbench);
end

endmodule