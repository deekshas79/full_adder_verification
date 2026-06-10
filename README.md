Verification of full adder using SystemVerilog.
The classes and modules involved are:
- Design: The RTL of a full adder
- Transaction: A data object holding one set of full adder inputs (a, b, cin) and outputs (s, cout) to be passed between components
- Generator: Randomly generates 20 transactions and sends them to the driver via the gen2driv mailbox
- Interface: A named bundle of wires (a, b, cin, s, cout, clk) that connects the testbench to the full adder DUT
- Driver: Receives transactions from the generator and drives a, b, cin onto the interface at every clock edge
- Monitor: Samples all five signals from the interface after every clock edge and sends the captured transaction to the scoreboard
- Scoreboard: Receives transactions from the monitor, computes expected s and cout, and prints PASS or FAIL
- Environment: Creates and connects all components and mailboxes, and runs them in parallel via fork...join
- Testbench: Top level module that instantiates the DUT, interface, and environment, generates the clock, and starts the simulation
