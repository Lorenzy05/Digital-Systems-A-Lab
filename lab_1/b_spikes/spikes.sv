`timescale 1 ns / 1 ps

module nand_2 (input  wire a1, a2,
               output wire z);

    assign #10 z = ~(a1 & a2);

endmodule

module spikes (input wire a, b,
               output wire w, x, y, z);

    wire w1, x1, y1;
    
    nand_2 lbl1(.a1(a), .a2(b), .z(w1));
    nand_2 lbl2(.a1(a), .a2(w1), .z(x1));
    nand_2 lbl3(.a1(w1), .a2(b), .z(y1));
    nand_2 lbl4(.a1(x1), .a2(y1), .z(z));

    assign w = w1;
    assign x = x1;
    assign y = y1;

endmodule