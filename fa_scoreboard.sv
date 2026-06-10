`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.06.2026 19:40:08
// Design Name: 
// Module Name: fa_scoreboard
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


class fa_scoreboard;
    
    fa_transaction fa_trans;
    mailbox mon2scb;
    
    function new(mailbox mon2scb);
        this.mon2scb = mon2scb;
    endfunction
    
    task run();
        forever begin
            
            bit exp_s;
            bit exp_cout;
        
            //fa_trans = new();
            
            mon2scb.get(fa_trans);
            
            exp_s = fa_trans.a ^ fa_trans.b ^ fa_trans.cin;
            exp_cout =  (fa_trans.a & fa_trans.b) | 
                        (fa_trans.a & fa_trans.cin) | 
                        (fa_trans.b & fa_trans.cin);
            
            
            fa_trans.display("Scoreboard");
                        
            if (exp_s == fa_trans.s && exp_cout == fa_trans.cout)
                $display("PASS");
            else
                $display("FAIL: a=%0b, b=%0b, cin=%0b | Expected: s=%0b, cout=%0b | Obtained: s=%0b, cout=%0b", 
                         fa_trans.a, fa_trans.b, fa_trans.cin,
                         exp_s, exp_cout, fa_trans.s, fa_trans.cout);
    
        end
   endtask
    
endclass
