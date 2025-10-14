`timescale 1 ns / 1 ps

module counter_tb ();

    logic clk = 0, reset, enable;
    logic [1:0] count;
    
    always begin
        # 100 clk <= ~clk;
    end
    
    initial begin
        $dumpfile("counter.vcd");
        $dumpvars(0, counter_tb);
        #0    reset = 1; enable = 1;
        #400  reset = 0;
        #1600 enable = 0;

        // finish after 3000 time units
        #3000 $finish;
    end
    
    counter dut(clk, reset, enable, count);

endmodule