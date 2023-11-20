`timescale 1ns / 1ps
module alu_tb;
    reg [3:0] a, b; reg [2:0] opcode;
    wire [3:0] result; wire carry, zero;
    alu uut (.a(a),.b(b),.opcode(opcode),.result(result),.carry(carry),.zero(zero));
    integer i, errors;
    initial begin
        errors = 0;
        a=5; b=3; opcode=3'b000; #10;
        if (result!==8) begin $display("FAIL ADD"); errors=errors+1; end
        a=7; b=2; opcode=3'b001; #10;
        if (result!==5) begin $display("FAIL SUB"); errors=errors+1; end
        a=4'hC; b=4'hA; opcode=3'b010; #10;
        if (result!==4'h8) begin $display("FAIL AND"); errors=errors+1; end
        a=15; b=1; opcode=3'b000; #10;
        if (carry!==1) begin $display("FAIL carry"); errors=errors+1; end
        a=3; b=3; opcode=3'b001; #10;
        if (zero!==1) begin $display("FAIL zero"); errors=errors+1; end
        for (i=0; i<256; i=i+1) begin
            a=i[7:4]; b=i[3:0]; opcode=3'b000; #1;
            if ({carry,result}!==(a+b)) errors=errors+1;
        end
        if (errors==0) $display("ALL TESTS PASSED");
        else $display("%0d FAILURES", errors);
        $finish;
    end
endmodule
