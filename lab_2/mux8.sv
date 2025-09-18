module mux8 (input  logic d7, d6, d5, d4, d3, d2, d1, d0,
             input  logic s2, s1, s0,
             output wire y);

    // Complete module description here.
    assign y = (s2 ? (s1 ? (s0 ? d7 : d6) : (s0 ? d5 : d4))
                   : (s1 ? (s0 ? d3 : d2) : (s0 ? d1 : d0)));

endmodule