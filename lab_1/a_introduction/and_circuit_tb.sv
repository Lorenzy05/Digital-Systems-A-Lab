`timescale 1 ns / 1 ps

module and_circuit_tb ();
    
    logic at, bt;
    wire yt;
    
    initial begin   
        $dumpfile("and_circuit_wave.vcd"); // 这行告诉仿真器要创建一个叫这个名字的文件
        $dumpvars(0, and_circuit_tb); 
        #0  at = 0; bt = 0;
        #50 at = 1;
        #50 at = 0; bt = 1;
        #50 at = 1;
        #50 at = 0; bt = 0;
    end

    and_circuit dut(.a(at), .b(bt), .y(yt));

endmodule