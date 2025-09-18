`timescale 1 ns / 1 ps

module spikes_tb ();
    
    // t at the end stands for "test"
    reg at, bt;
    wire wt, xt, yt, zt;
    
    initial begin
        $dumpfile("output_file.vcd"); // 这行告诉仿真器要创建一个叫这个名字的文件
        $dumpvars(0, spikes_tb);
        #0  at = 0; bt = 0; // 0   ns
        #20 at = 1;         // 20  ns
        #50         bt = 1; // 70  ns
        #50 at = 0;         // 120 ns
        #50         bt = 0; // 170 ns
        #50         bt = 1; // 220 ns
        #50 at = 1;         // 270 ns
        #50         bt = 0; // 320 ns
        #50 at = 0;         // 370 ns
    end
    
    spikes dut(.a(at), .b(bt), .w(wt), .x(xt), .y(yt), .z(zt));
    
endmodule