`timescale 1ns/1ps

module semafor_tb;

    parameter WIDTH = 7;
    localparam CLK_PERIOD = 10;

    reg        clk_i;
    reg        rst_ni;
    reg        btn_i;
    wire       pietoni_verde_o;
    wire       pietoni_rosu_o;
    wire [1:0] stare_sem_o;

    semafor #(
        .WIDTH(WIDTH)
    ) dut (
        .clk_i           (clk_i),
        .rst_ni          (rst_ni),
        .btn_i           (btn_i),
        .pietoni_verde_o (pietoni_verde_o),
        .pietoni_rosu_o  (pietoni_rosu_o),
        .stare_sem_o     (stare_sem_o)
    );

    initial begin
        clk_i = 0;
        forever #(CLK_PERIOD/2) clk_i = ~clk_i;
    end

    initial begin
        btn_i = 0;
        rst_ni = 0;
        #(CLK_PERIOD * 2);
        rst_ni = 1;

        #(CLK_PERIOD * 10);
        btn_i = 1;
        #(CLK_PERIOD);
        btn_i = 0;

        #(CLK_PERIOD * 120);

        btn_i = 1;
        #(CLK_PERIOD);
        btn_i = 0;

        #(CLK_PERIOD * 100);
        $stop;
    end

    initial begin
        $dumpfile("semafor.vcd");
        $dumpvars(0, semafor_tb);
        $timeformat(-9, 2, " ns", 10);
    end

endmodule