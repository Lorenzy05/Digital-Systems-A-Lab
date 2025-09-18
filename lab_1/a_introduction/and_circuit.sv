`timescale 1 ns / 1 ps

// Sub-components of AND circuit
module invert (
    input  logic a,
    output wire y // 修改为 wire
);
    assign #5 y = ~a;    
endmodule

module nand_2 (
    input  logic a, b,
    output wire y // 修改为 wire
);
    assign #5 y = ~(a & b);
endmodule

// AND circuit
module and_circuit (
    input  logic a, b,
    output wire y // 修正1: 顶层输出 y 被子模块驱动，应声明为 wire
);
    // 声明一个中间信号 'n' 来连接两个子模块
    wire n; // 修正2: 中间信号 n 被 nand_2 模块的输出驱动，应声明为 wire

    // 实例化 nand_2 模块
    nand_2 u_nand (.a(a), .b(b), .y(n));

    // 实例化 invert 模块
    invert u_invert (.a(n), .y(y));
endmodule