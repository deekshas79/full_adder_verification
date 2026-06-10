`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07.06.2026 20:46:15
// Design Name: 
// Module Name: fa_driver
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


class fa_driver;
    
    mailbox gen2driv;
    virtual fa_interface vif;
    fa_transaction fa_trans;
    
    function new(virtual fa_interface vif, mailbox gen2driv);
        this.gen2driv = gen2driv; 
        this.vif = vif;
    endfunction
    
    task run();
        forever begin
        
            gen2driv.get(fa_trans);
            
            vif.a = fa_trans.a;
            vif.b = fa_trans.b;
            vif.cin = fa_trans.cin;
            
            fa_trans.display("Driver");
  
            @ (posedge vif.clk);
            
        end
    endtask
            
endclass
