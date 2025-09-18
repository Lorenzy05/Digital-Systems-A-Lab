`timescale 1 ns / 1 ps

module switch2display_tb ();

    reg [7:0] sw;
    wire a, b, c, d, e, f, g;

    // 端口连接时用 .sw7(sw[7]), .sw6(sw[6]), ... 也可以用展开 .*，但需模块端口名一致
    switch2display dut(
        .sw7(sw[7]), .sw6(sw[6]), .sw5(sw[5]), .sw4(sw[4]),
        .sw3(sw[3]), .sw2(sw[2]), .sw1(sw[1]), .sw0(sw[0]),
        .a(a), .b(b), .c(c), .d(d), .e(e), .f(f), .g(g)
    );

    initial begin
        $dumpfile("wave_switch2display_tb.vcd");
        $dumpvars(0, switch2display_tb);

        sw = 8'b00000000;
        #10 sw = 8'b00000001;
        #10 sw = 8'b00000010;
        #10 sw = 8'b00000100;
        #10 sw = 8'b00001000;
        #10 sw = 8'b00010000;
        #10 sw = 8'b00100000;
        #10 sw = 8'b01000000;
        #10 sw = 8'b10000000;
        #10 $stop;
    end

endmodule