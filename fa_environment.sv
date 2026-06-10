`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.06.2026 01:17:48
// Design Name: 
// Module Name: fa_environment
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


class fa_environment;

    virtual fa_interface vif;
    fa_generator gen1;
    fa_driver driv1;
    fa_monitor mon1;
    fa_scoreboard scb1;
    
    mailbox gen2driv;
    mailbox mon2scb;
    
    function new(virtual fa_interface vif);
    
        gen2driv = new();
        mon2scb  = new();
        
        gen1 = new(gen2driv);
        driv1 = new(vif, gen2driv);
        mon1  = new(vif, mon2scb);
        scb1  = new(mon2scb);
        
        this.vif = vif;
        
    endfunction
    
    task run();
        fork
            gen1.run();
            driv1.run();
            mon1.run();
            scb1.run();
        join
    endtask
     
endclass
