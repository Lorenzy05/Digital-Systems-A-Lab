`timescale 1 ns / 1 ps

module d_flipflop (input  logic clk,
                   input  logic reset,
                   input  logic d,
                   output logic q,
                   output logic q_n);

    always_ff @(posedge clk) begin
        if (reset == 1) begin
            q   <= 0;
            q_n <= 0;
        end
        else begin
            q   <= d;
            q_n <= ~d;
        end
    end

endmodule

module invert (input  logic a,
               output logic y);
    assign #5 y = ~a;
endmodule

module nand_2 (input  logic a, b,
               output logic y);
    assign #5 y = ~(a & b);
endmodule

module nand_3 (input  logic a, b, c,
               output logic y);
    assign #8 y = ~(a & b & c);
endmodule

module nand_4 (input  logic a, b, c, d,
               output logic y);
    assign #10 y = ~(a & b & c & d);
endmodule

module xor_2 (input  logic a, b,
              output logic y);
    
    always @(a, b) begin
        if(a == b)
            #6 y <= 0;
        else
            #8 y <= 1;
    end
    
endmodule

module counter (
    input  logic clk,
    input  logic reset,
    input  logic enable,
    output logic [1:0] count
);

    // Next state logic
    logic [1:0] next_count;
    // Inverted signals
    logic inv_enable, inv_count0, inv_count1;
    // Intermediate signals for combinational logic
    logic n1, n2, n3;

    // D flip-flops for count bits
    d_flipflop ff0(clk, reset, next_count[0], count[0], inv_count0);
    d_flipflop ff1(clk, reset, next_count[1], count[1], inv_count1);

    // Invert enable signal
    invert inv0(enable, inv_enable);

    // Next state logic for count[0]
    xor_2 xor0(enable, count[0], next_count[0]);

    // Next state logic for count[1]
    nand_2 nand0(count[1], inv_count0, n1);
    nand_2 nand1(count[1], inv_enable, n2);
    nand_4 nand2(inv_count1, count[0], enable, enable, n3);
    nand_4 nand3(n1, n2, n3, n3, next_count[1]);

endmodule

