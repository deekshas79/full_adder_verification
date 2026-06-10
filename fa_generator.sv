`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.06.2026 21:06:28
// Design Name: 
// Module Name: fa_generator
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


class fa_generator;
    
    //declaring transaction class
    fa_transaction fa_trans;
    
    //declaring mailbox
    mailbox gen2driv;
    
    function new(mailbox gen2driv);
        this.gen2driv = gen2driv;
    endfunction
    
    task run();
        repeat(20) begin
            fa_trans = new(); //new instance of fa_trans
            assert(fa_trans.randomize()) 
            else 
                $fatal("fa_trans randomization failed");
            fa_trans.display("Generator");
            gen2driv.put(fa_trans);
        end
    endtask
    
endclass