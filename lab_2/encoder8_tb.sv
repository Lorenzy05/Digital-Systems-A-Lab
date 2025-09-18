`timescale 1 ns / 1 ps

// Simulate for 900 ns.
module encoder8_tb ();

    // Signal declarations
    logic [7:0] a;
    wire a7, a6, a5, a4, a3, a2, a1, a0;
    wire y2, y1, y0;
    wire z;
    
    // Generate test vector.
    initial begin
        $dumpfile("wave_encoder8_tb.vcd"); // 这行告诉仿真器要创建一个叫这个名字的文件
        $dumpvars(0, encoder8_tb);
        #0   a = 8'b00000000;
        #100 a = 8'b00000001;
        #100 a = 8'b00000010;
        #100 a = 8'b00000100;
        #100 a = 8'b00001000;
        #100 a = 8'b00010000;
        #100 a = 8'b00100000;
        #100 a = 8'b01000000;
        #100 a = 8'b10000000;        
    end
    
    // Unpack test vector to separate signals.
    assign {a7, a6, a5, a4, a3, a2, a1, a0} = a;
    
    // Connect test signals to encoder8 module ports.
    encoder8 dut(.a7(a7), .a6(a6), .a5(a5), .a4(a4), 
                 .a3(a3), .a2(a2), .a1(a1), .a0(a0),
                 .y2(y2), .y1(y1), .y0(y0), .z(z));

endmodule