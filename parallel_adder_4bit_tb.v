`include "parallel_adder_4bit.v"
module tb;
reg [3:0]A;
reg  [3:0]B;
reg Cin;
wire  [3:0]S;
wire [3:0]Cout;


parallel_adder dut (A, B, Cin, S, Cout);

initial begin
	 $display("Start Simulation");
    $monitor("A=%b B=%b Cin=%b | S=%b Cout=%b", A, B, Cin, S, Cout);
	repeat(10) begin
      {A, B, Cin}=$random ;
      #10;
end
end

endmodule
