`include "full_adder.v"
module parallel_adder(A,B,Cin,S,Cout);
input [3:0]A;
input  [3:0]B;
input Cin;
output [3:0]S;
output [3:0]Cout;

full_adder fa0(.A(A[0]),.B(B[0]),.Cin(Cin),.Sum(S[0]),.Cout(Cout[0]));
full_adder fa1(.A(A[1]),.B(B[1]),.Cin(Cout[0]),.Sum(S[1]),.Cout(Cout[1]));
full_adder fa2(.A(A[2]),.B(B[2]),.Cin(Cout[1]),.Sum(S[2]),.Cout(Cout[2]));
full_adder fa3(.A(A[3]),.B(B[3]),.Cin(Cout[2]),.Sum(S[3]),.Cout(Cout[3]));

endmodule
