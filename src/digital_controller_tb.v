// Task 3: Simulate testbench — self-checking, exhaustive + directed + registered
// DUT: y = (~reset) & enable & input_a & input_b
// Run: iverilog -o sim src/digital_controller.v src/digital_controller_tb.v && vvp sim
`timescale 1ns/1ps
module digital_controller_tb;
    reg reset, enable, input_a, input_b, clk;
    wire y, y_reg;
    integer i, errors, checks;
    reg expected;
    digital_controller dut(.reset(reset),.enable(enable),.input_a(input_a),.input_b(input_b),.y(y));
    digital_controller_reg dut_reg(.clk(clk),.reset(reset),.enable(enable),.input_a(input_a),.input_b(input_b),.y_reg(y_reg));
    task check(input exp, input [127:0] name);
        begin checks=checks+1;
            if (y !== exp) begin errors=errors+1; $display("FAIL %0s y=%b exp=%b",name,y,exp); end
            else $display("PASS %0s y=%b",name,y);
        end
    endtask
    initial begin clk=0; forever #5 clk=~clk; end
    initial begin
        $dumpfile("outputs/digital_controller.vcd");
        $dumpvars(0,digital_controller_tb);
        errors=0; checks=0;
        $display("=== Exhaustive: all 16 combinations ===");
        $display("reset enable input_a input_b | y expected");
        for(i=0;i<16;i=i+1) begin
            {reset,enable,input_a,input_b}=i[3:0]; #10;
            expected=(~reset)&enable&input_a&input_b; checks=checks+1;
            $display("  %b      %b       %b       %b    | %b    %b",reset,enable,input_a,input_b,y,expected);
            if(y!==expected) errors=errors+1;
        end
        $display("=== Directed cases ===");
        {reset,enable,input_a,input_b}=4'b0111; #10; check(1'b1,"normal_assert");
        {reset,enable,input_a,input_b}=4'b1111; #10; check(1'b0,"reset_dominant");
        {reset,enable,input_a,input_b}=4'b0011; #10; check(1'b0,"enable_off");
        {reset,enable,input_a,input_b}=4'b0101; #10; check(1'b0,"input_a_low");
        {reset,enable,input_a,input_b}=4'b0110; #10; check(1'b0,"input_b_low");
        $display("=== Registered wrapper: async reset + 1-cycle latency ===");
        {reset,enable,input_a,input_b}=4'b0111; @(posedge clk); #1;
        checks=checks+1; if(y_reg!==1'b1) errors=errors+1;
        $display("y_reg after clock edge = %b (expected 1)",y_reg);
        reset=1; #1; checks=checks+1; if(y_reg!==1'b0) errors=errors+1;
        $display("y_reg after async reset = %b (expected 0, no clock needed)",y_reg);
        if(errors==0) $display("PASS: all %0d checks match",checks);
        else $display("FAIL: %0d of %0d checks mismatched",errors,checks);
        $finish;
    end
endmodule
