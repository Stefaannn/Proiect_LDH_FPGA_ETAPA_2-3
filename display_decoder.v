module display_decoder (
    input            lin  ,
    input      [2:0] col  ,
    output reg [7:0] hex0 ,
    output reg [7:0] hex1 ,
    output reg [7:0] hex2 ,
    output reg [7:0] hex3 ,
    output reg [7:0] hex4 ,
    output reg [7:0] hex5 
);

    localparam [7:0] CERC_MIC_JOS = 8'b1010_0011; 
    localparam [7:0] CERC_MIC_SUS = 8'b1001_1100; 
    localparam [7:0] OFF          = 8'hFF;        

    reg [7:0] forma_curenta;

    always @(*) begin
        forma_curenta = (lin == 1'b0) ? CERC_MIC_JOS : CERC_MIC_SUS;

        hex0 = OFF; hex1 = OFF; hex2 = OFF; 
        hex3 = OFF; hex4 = OFF; hex5 = OFF;

        case(col)
            3'd0: hex0 = forma_curenta;
            3'd1: hex1 = forma_curenta;
            3'd2: hex2 = forma_curenta;
            3'd3: hex3 = forma_curenta;
            3'd4: hex4 = forma_curenta;
            3'd5: hex5 = forma_curenta;
            default: ; 
        endcase
    end

endmodule