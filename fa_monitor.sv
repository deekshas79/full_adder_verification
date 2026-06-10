`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07.06.2026 21:20:42
// Design Name: 
// Module Name: fa_monitor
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


class fa_monitor;

    fa_transaction fa_trans;
    virtual fa_interface vif;
    mailbox mon2scb;
    
    function new(virtual fa_interface vif, mailbox mon2scb);
        this.vif = vif;
        this.mon2scb = mon2scb;
    endfunction
    
    task run();
        forever begin
        
            @ (posedge vif.clk);
            fa_trans = new();
            
            fa_trans.a      = vif.a;
            fa_trans.b      = vif.b;
            fa_trans.cin    = vif.cin;
            fa_trans.s      = vif.s;
            fa_trans.cout   = vif.cout;
            
            mon2scb.put(fa_trans);
            
            fa_trans.display("Monitor");
         end
     endtask
        
endclass