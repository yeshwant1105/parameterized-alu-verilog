`timescale 1ns/1ps

module alu_tb;

parameter WIDTH = 8;

reg [WIDTH-1:0] A;
reg [WIDTH-1:0] B;
reg [2:0] opcode;

wire [WIDTH-1:0] result;
wire carry;
wire zero;
wire overflow;
wire negative;

integer pass_count;
integer fail_count;

alu #(WIDTH) dut(

    .A(A),
    .B(B),
    .opcode(opcode),
    .result(result),
    .carry(carry),
    .zero(zero),
    .overflow(overflow),
    .negative(negative)

);

task check;

input [WIDTH-1:0] expected;

begin

    #1;

    if(result == expected) begin
        $display("PASS | Opcode=%b A=%d B=%d Result=%d",
                 opcode,A,B,result);
        pass_count = pass_count + 1;
    end
    else begin
        $display("FAIL | Opcode=%b A=%d B=%d Expected=%d Got=%d",
                 opcode,A,B,expected,result);
        fail_count = fail_count + 1;
    end

end

endtask

initial begin

    $dumpfile("alu.vcd");
    $dumpvars(0,alu_tb);

    pass_count = 0;
    fail_count = 0;

    A=15; B=10; opcode=3'b000; check(25);
    A=15; B=10; opcode=3'b001; check(5);
    A=15; B=10; opcode=3'b010; check(10);
    A=15; B=10; opcode=3'b011; check(15);
    A=15; B=10; opcode=3'b100; check(5);
    A=15; B=10; opcode=3'b101; check(240);
    A=15; B=10; opcode=3'b110; check(30);
    A=15; B=10; opcode=3'b111; check(7);

    A=8'hFF; B=1; opcode=3'b000; check(0);

    A=0; B=0; opcode=3'b000; check(0);

    A=8'd20; B=8'd20; opcode=3'b001; check(0);

    $display("--------------------------------");
    $display("PASS = %0d",pass_count);
    $display("FAIL = %0d",fail_count);
    $display("--------------------------------");

    $finish;

end

endmodule