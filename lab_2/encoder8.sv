module encoder8 (input  logic a7, a6, a5, a4, a3, a2, a1, a0,
                 output wire y2, y1, y0,
                 output wire z);

    // Complete module description here.
    assign y2 = a4 | a5 | a6 | a7;
    assign y1 = a2 | a3 | a6 | a7;
    assign y0 = a1 | a3 | a5 | a7;
    assign z = a0 | a1 | a2 | a3 | a4 | a5 | a6 | a7;

endmodule