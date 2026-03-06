module semafor #(
    parameter WIDTH = 7)
(
    input                  clk_i,
    input                  rst_ni,
    input                  btn_i,
    output                 pietoni_verde_o,
    output                 pietoni_rosu_o,
    output reg [1:0]       stare_sem_o
);

localparam VERDE  = 2'b00,
           GALBEN = 2'b01,
           ROSU   = 2'b10;

reg[WIDTH-1:0] cnt_o;
reg            btn_mem;

assign pietoni_verde_o = (stare_sem_o == ROSU) ? 1'b1 : 1'b0;
assign pietoni_rosu_o = ~pietoni_verde_o;

always @(posedge clk_i or negedge rst_ni) begin
    if(~rst_ni)
        btn_mem <= 0;
    else if (stare_sem_o == ROSU)
        btn_mem <= 0;
    else if (stare_sem_o == VERDE && btn_i)
        btn_mem <= 1;
end

always @(posedge clk_i or negedge rst_ni) begin
    if(~rst_ni) begin
        stare_sem_o <= VERDE;
        cnt_o <= 0;
    end
    else begin
    case (stare_sem_o)
        VERDE: begin
            if(cnt_o>=59 && btn_mem) begin
                stare_sem_o <= GALBEN;
                cnt_o <= 0;
            end 
            else if (cnt_o < 60)
                cnt_o <= cnt_o + 1; 
        end

        GALBEN: begin
            if(cnt_o>=4) begin
                stare_sem_o <= ROSU;
                cnt_o <= 0;
            end else
                cnt_o <= cnt_o + 1;
        end

        ROSU: begin
            if(cnt_o >= 29) begin
                stare_sem_o <= VERDE;
                cnt_o <= 0;
            end
            else
                cnt_o <= cnt_o + 1;
        end
    endcase
    end
end
endmodule