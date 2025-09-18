`timescale 1 ns / 1 ps

module prime_tb ();
    
    reg at, bt, ct, dt;
    wire xt;
    
    initial begin
        $dumpfile("output_file.vcd");
        $dumpvars(0, prime_tb);
        #0  {at, bt, ct, dt} = 4'd0;
        #50 {at, bt, ct, dt} = 4'd1;
        #50 {at, bt, ct, dt} = 4'd2;
        #50 {at, bt, ct, dt} = 4'd3;
        #50 {at, bt, ct, dt} = 4'd4;
        #50 {at, bt, ct, dt} = 4'd5;
        #50 {at, bt, ct, dt} = 4'd6;
        #50 {at, bt, ct, dt} = 4'd7;
        #50 {at, bt, ct, dt} = 4'd8;
        #50 {at, bt, ct, dt} = 4'd9;
        #50 {at, bt, ct, dt} = 4'd10;
        #50 {at, bt, ct, dt} = 4'd11;
        #50 {at, bt, ct, dt} = 4'd12;
        #50 {at, bt, ct, dt} = 4'd13;
        #50 {at, bt, ct, dt} = 4'd14;
        #50 {at, bt, ct, dt} = 4'd15;
    end
    
    prime dut(at, bt, ct, dt, xt);

endmodule