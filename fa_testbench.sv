`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.06.2026 01:28:43
// Design Name: 
// Module Name: fa_testbench
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module fa_testbench;

    logic clk;
    
    fa_interface intf1(clk);
    
    full_adder DUT (
    .a          (intf1.a),
    .b          (intf1.b),
    .cin        (intf1.cin),
    .s          (intf1.s),
    .cout       (intf1.cout)
    );
    
    fa_environment env1;
    
    initial clk = 1'b0;
    always #5 clk = ~clk;
    
    initial begin
        env1 = new(intf1);
        env1.run();
        #200 $finish;
    end
    
endmodule