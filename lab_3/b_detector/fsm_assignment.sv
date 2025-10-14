module fsm_assignment (input  logic clk,
                       input  logic rst,
                       input  logic x,
                       output logic z);

    // 状态寄存器和中间信号
    logic [2:0] y_cur;      // 当前状态
    logic [2:0] y_inv;      // 当前状态取反
    logic [2:0] y_next;     // 下一状态
    logic x_inv, n0, n1;

    // 状态寄存器 D触发器
    d_ff dff0 (clk, rst, y_next[0], y_cur[0]);
    d_ff dff1 (clk, rst, y_next[1], y_cur[1]);
    d_ff dff2 (clk, rst, y_next[2], y_cur[2]);

    // 状态取反
    inv inv0 (y_cur[0], y_inv[0]);
    inv inv1 (y_cur[1], y_inv[1]);
    inv inv2 (y_cur[2], y_inv[2]);
    inv inv3 (x, x_inv);

    // 下一状态逻辑
    // y_next[0] 由 OAI 门生成
    oai2x3 oai0(y_cur[0], x_inv, y_cur[0], y_inv[1], x_inv, y_cur[2], y_next[0]);

    // y_next[1] 由 NAND 门生成
    nand2 nand0(y_inv[0], x, n0);
    nand2 nand1(y_cur[0], y_inv[2], n1);
    nand2 nand2(n0, n1, y_next[1]);

    // y_next[2] 由 AOI 门生成
    aoi2x3 aoi0(x, y_inv[0], y_cur[0], y_inv[2], x_inv, y_inv[1], y_next[2]);

    // 输出逻辑
    nor2 nor0(y_inv[2], y_cur[0], z);


endmodule