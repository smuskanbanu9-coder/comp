`timescale 1ns/1ps

module comparator_tb;

reg [3:0] A;
reg [3:0] B;

wire A_greater;
wire A_equal;
wire A_less;

comparator uut (
    .A(A),
    .B(B),
    .A_greater(A_greater),
    .A_equal(A_equal),
    .A_less(A_less)
);

initial begin

$display("Time\tA\tB\t>\t=\t<");
$monitor("%0t\t%d\t%d\t%b\t%b\t%b",
$time,A,B,A_greater,A_equal,A_less);

A=4'd3; B=4'd2;
#10;

A=4'd5; B=4'd5;
#10;

A=4'd1; B=4'd8;
#10;

A=4'd15; B=4'd10;
#10;

A=4'd0; B=4'd0;
#10;

$finish;

end

endmodule
