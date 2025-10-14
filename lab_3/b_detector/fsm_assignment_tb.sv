`timescale 1 ns / 1 ps

module fsm_assignment_tb ();
    logic clk = 1, rst, x, z;
    
    always begin
        #10 clk = ~clk;
    end
    
    initial begin
        $dumpfile("fsm_assignment.vcd");
        $dumpvars(0, fsm_assignment_tb);
        #0  rst = 1;
        #25 rst = 0;
        #400 $finish;
    end
    
    initial begin
        #0  x = 0;
        #50 x = 1;
        #40 x = 0;
        #20 x = 1;
        #20 x = 0;
        #60 x = 1;
        #20 x = 0;
        #40 x = 1;
        #40 x = 0;
        #40 x = 1;
        #20 x = 0;
    end
    
    fsm_assignment dut(.*);
    
endmodule