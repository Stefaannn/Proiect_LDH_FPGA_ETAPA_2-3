module nivel_logic (
    input  [7:0] acc_x,
    input  [7:0] acc_y,
    output reg   lin,
    output reg [2:0] col	
);

    always @(*) begin
        if ($signed(acc_x) < -30)      col = 3'd0;
        else if ($signed(acc_x) < -15) col = 3'd1;
        else if ($signed(acc_x) < 5)   col = 3'd2;
        else if ($signed(acc_x) < 20)  col = 3'd3;
        else if ($signed(acc_x) < 35)  col = 3'd4;
        else                           col = 3'd5;

        lin = ($signed(acc_y) > 8) ? 1'b0 : 1'b1;
    end
endmodule