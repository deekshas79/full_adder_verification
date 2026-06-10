`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.06.2026 20:57:27
// Design Name: 
// Module Name: fa_transaction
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


class fa_transaction;
    
    rand bit a;
    rand bit b;
    rand bit cin;
    
    bit s;
    bit cout;
    
    function display(string class_name);
    $display("%s a = %0b b = %0b cin = %0b s = %0b cout = %0b", 
             class_name, a, b, cin, s, cout);
    endfunction       
    
endclass
