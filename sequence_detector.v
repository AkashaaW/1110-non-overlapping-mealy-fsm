module sequence_detector (
    input clk,
    input rst_n,
    input in_bit,
    output wire  Y

);

wire D0,D1;
wire Q0,Q1,w1,w2,w3;

d_ff F0(
.d(D0),
.q(Q0),
.clk(clk),
.rst_n(rst_n)
);

d_ff F1(
.d(D1),
.q(Q1),
.clk(clk),
.rst_n(rst_n)
);

and g1(w1,in_bit,Q1);
and g2(w2,in_bit,~Q0);
or g3(D0,w1,w2);


xor g4(w3,Q0,Q1);
and g5(D1,w3,in_bit);

and g6(Y, ~in_bit, Q1, Q0);

endmodule
