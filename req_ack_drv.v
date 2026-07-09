module req_ack_drv (
    input            clk,
    input            rst_n,
    output reg       req,
    output reg       rw_n,
    output reg [5:0] addr,
    output reg [7:0] wr_data,
    input            ack,
    input      [7:0] rd_data,
    output reg [7:0] acc_x,
    output reg [7:0] acc_y
);

    reg [3:0] state;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= 0; req <= 0; acc_x <= 0; acc_y <= 0;
        end else begin
            case (state)
                0: begin
                    req <= 1; rw_n <= 0; addr <= 6'h31; wr_data <= 8'h44;
                    state <= 1;
                end
                1: if (ack) begin req <= 0; state <= 2; end
                
                2: begin
                    req <= 1; rw_n <= 0; addr <= 6'h2D; wr_data <= 8'h08;
                    state <= 3;
                end
                3: if (ack) begin req <= 0; state <= 4; end

                4: begin
                    req <= 1; rw_n <= 1; addr <= 6'h33;
                    state <= 5;
                end
                5: if (ack) begin acc_x <= rd_data; req <= 0; state <= 6; end

                6: begin
                    req <= 1; rw_n <= 1; addr <= 6'h35;
                    state <= 7;
                end
                7: if (ack) begin acc_y <= rd_data; req <= 0; state <= 4; end
            endcase
        end
    end
endmodule