`timescale 1 ns / 1 ps

// Simulate for 800 ns.
module mux8_tb ();

    // Signal declarations
    logic [7:0] d;
    logic [2:0] s;
    wire d7, d6, d5, d4, d3, d2, d1, d0;
    wire s2, s1, s0;
    wire y;
    
    // Generate test vectors.
    initial begin
        $dumpfile("wave_mux8_tb.vcd");
        $dumpvars(0, mux8_tb);
        #0  d = 8'b00000001;
        #50 d = 8'd0;
        #50 d = 8'b00000010;
        #50 d = 8'd0;
        #50 d = 8'b00000100;
        #50 d = 8'd0;
        #50 d = 8'b00001000;
        #50 d = 8'd0;
        #50 d = 8'b00010000;
        #50 d = 8'd0;
        #50 d = 8'b00100000;
        #50 d = 8'd0;
        #50 d = 8'b01000000;
        #50 d = 8'd0;
        #50 d = 8'b10000000;
        #50 d = 8'd0;
    end
    
    initial begin
        #0   s = 3'd0;
        #100 s = 3'd1;
        #100 s = 3'd2;
        #100 s = 3'd3;
        #100 s = 3'd4;
        #100 s = 3'd5;
        #100 s = 3'd6;
        #100 s = 3'd7;
    end
    
    // Unpack test vectors to separate signals.
    assign {d7, d6, d5, d4, d3, d2, d1, d0} = d;
    assign {s2, s1, s0} = s;

    // Connect test signals to mux8 module ports of the same name.
    mux8 dut(.d7(d7), .d6(d6), .d5(d5), .d4(d4), 
             .d3(d3), .d2(d2), .d1(d1), .d0(d0),
             .s2(s2), .s1(s1), .s0(s0), .y(y));

endmodule