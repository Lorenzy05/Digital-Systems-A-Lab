`timescale 1 ns / 1 ps

module invert (input  logic a,
               output wire y);
    
    assign y = ~a;
    
endmodule

module nand_2 (input  logic a, b,
               output wire y);

    assign y = ~(a & b);

endmodule

module nand_3 (input logic a, b, c,
               output wire y);
        assign y = ~(a & b & c);

endmodule

module nand_4 (input  logic a, b, c, d,
               output wire y);

    assign y = ~(&{a, b, c, d});

endmodule

// Y = a'cd + bc'd + b'cd
// Y = ( (a'cd)' (bc'd)' (b'cd)' )'
// Y = ( (cd(a' + b'))' (d(c exor d))' )'
module prime (input  logic a, b, c, d,
              output wire x);
    
    // declare internal signals that are used
    wire o1;
    wire o2;
    wire o3;

    wire not_a;
    wire not_b;
    wire not_c;

    // complete the structural description here
    invert i1(a, not_a);
    invert i2(b, not_b);
    invert i3(c, not_c);

    nand_3 i4(not_a, c, d, o1);
    nand_3 i5(b, not_c, d, o2);
    nand_3 i6(not_b, c, d, o3);

    nand_3 i7(o1, o2, o3, x);

endmodule