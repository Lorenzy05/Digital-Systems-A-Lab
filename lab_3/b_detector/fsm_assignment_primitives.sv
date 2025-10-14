// D-Flipflop with synchronous reset
module d_ff (input  logic clk, rst, d,
             output logic q);

    always_ff @(posedge clk) begin
        if(rst == 1)
            q <= 0;
        else
            q <= d;
    end

endmodule

// Inverter (NOT gate)
module inv (input  logic a,
            output logic z);
    assign z = ~a;
endmodule

// 2-input NAND
module nand2 (input  logic a, b,
              output logic z);
    assign z = ~(a & b);
endmodule

// 4-input NAND
module nand4 (input  logic a, b, c, d,
              output logic z);
    assign z = ~(&{a, b, c, d});
endmodule

// 2-input NOR
module nor2 (input  a, b,
             output z);
    assign z = ~(a | b);
endmodule

// 4-input NOR
module nor4 (input  logic a, b, c, d,
             output logic z);
    assign z = ~(|{a, b, c, d});
endmodule

// 2x3-input AOI gate (2 inputs for each of 3 AND gates)
module aoi2x3 (input  logic a1, a2, b1, b2, c1, c2,
               output logic z);
    assign z = ~(|{a1 & a2, b1 & b2, c1 & c2});
endmodule

// 2x3-input OAI gate (2 inputs for each of 3 OR gates)
module oai2x3 (input  logic a1, a2, b1, b2, c1, c2,
               output logic z);
    assign z = ~(&{a1 | a2, b1 | b2, c1 | c2});
endmodule
