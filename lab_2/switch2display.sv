module switch2display (
    input  wire sw7, sw6, sw5, sw4, sw3, sw2, sw1, sw0,
    output wire a, b, c, d, e, f, g
);

    wire y2, y1, y0, z;
    wire [6:0] seg_raw;

    encoder8 encode(
        .a7(sw7), .a6(sw6), .a5(sw5), .a4(sw4),
        .a3(sw3), .a2(sw2), .a1(sw1), .a0(sw0),
        .y2(y2), .y1(y1), .y0(y0), .z(z)
    );

    // 段码数据，按顺序 a~g，每一位代表一个数字的段码
    wire [7:0] seg_a = 8'b11101111; // a段
    wire [7:0] seg_b = 8'b10011111; // b段
    wire [7:0] seg_c = 8'b11111011; // c段
    wire [7:0] seg_d = 8'b01101111; // d段
    wire [7:0] seg_e = 8'b01111001; // e段
    wire [7:0] seg_f = 8'b01110011; // f段
    wire [7:0] seg_g = 8'b01111110; // g段

    mux8 mux_a(.d7(seg_a[7]), .d6(seg_a[6]), .d5(seg_a[5]), .d4(seg_a[4]),
               .d3(seg_a[3]), .d2(seg_a[2]), .d1(seg_a[1]), .d0(seg_a[0]),
               .s2(y2), .s1(y1), .s0(y0), .y(seg_raw[0]));
    mux8 mux_b(.d7(seg_b[7]), .d6(seg_b[6]), .d5(seg_b[5]), .d4(seg_b[4]),
               .d3(seg_b[3]), .d2(seg_b[2]), .d1(seg_b[1]), .d0(seg_b[0]),
               .s2(y2), .s1(y1), .s0(y0), .y(seg_raw[1]));
    mux8 mux_c(.d7(seg_c[7]), .d6(seg_c[6]), .d5(seg_c[5]), .d4(seg_c[4]),
               .d3(seg_c[3]), .d2(seg_c[2]), .d1(seg_c[1]), .d0(seg_c[0]),
               .s2(y2), .s1(y1), .s0(y0), .y(seg_raw[2]));
    mux8 mux_d(.d7(seg_d[7]), .d6(seg_d[6]), .d5(seg_d[5]), .d4(seg_d[4]),
               .d3(seg_d[3]), .d2(seg_d[2]), .d1(seg_d[1]), .d0(seg_d[0]),
               .s2(y2), .s1(y1), .s0(y0), .y(seg_raw[3]));
    mux8 mux_e(.d7(seg_e[7]), .d6(seg_e[6]), .d5(seg_e[5]), .d4(seg_e[4]),
               .d3(seg_e[3]), .d2(seg_e[2]), .d1(seg_e[1]), .d0(seg_e[0]),
               .s2(y2), .s1(y1), .s0(y0), .y(seg_raw[4]));
    mux8 mux_f(.d7(seg_f[7]), .d6(seg_f[6]), .d5(seg_f[5]), .d4(seg_f[4]),
               .d3(seg_f[3]), .d2(seg_f[2]), .d1(seg_f[1]), .d0(seg_f[0]),
               .s2(y2), .s1(y1), .s0(y0), .y(seg_raw[5]));
    mux8 mux_g(.d7(seg_g[7]), .d6(seg_g[6]), .d5(seg_g[5]), .d4(seg_g[4]),
               .d3(seg_g[3]), .d2(seg_g[2]), .d1(seg_g[1]), .d0(seg_g[0]),
               .s2(y2), .s1(y1), .s0(y0), .y(seg_raw[6]));

    assign a = ~(z & seg_raw[0]);
    assign b = ~(z & seg_raw[1]);
    assign c = ~(z & seg_raw[2]);
    assign d = ~(z & seg_raw[3]);
    assign e = ~(z & seg_raw[4]);
    assign f = ~(z & seg_raw[5]);
    assign g = ~(z & seg_raw[6]);

endmodule