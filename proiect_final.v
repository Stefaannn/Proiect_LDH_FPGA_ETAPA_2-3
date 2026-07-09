module proiect_final (
    input        clk_50m,
    input        rst_n,
    output [7:0] hex0, hex1, hex2, hex3, hex4, hex5,
    output       spi_cs_n,
    output       spi_clk,
    output       spi_data_o,
    input        spi_data_i,
    output       spi_oe
);

    wire clk_5m, spi_clk_5m, locked;
    wire sys_rst_n = rst_n & locked;

    spi_pll i_pll (
        .areset (~rst_n),
        .inclk0 (clk_50m),
        .c0     (clk_5m),
        .c1     (spi_clk_5m),
        .locked (locked)
    );

    wire [5:0] addr;
    wire [7:0] wr_data, rd_data, ax, ay;
    wire       req, rw_n, ack, lin;
    wire [2:0] col;

    req_ack_drv i_driver (
        .clk     (clk_5m),
        .rst_n   (sys_rst_n),
        .req     (req),
        .rw_n    (rw_n),
        .addr    (addr),
        .wr_data (wr_data),
        .ack     (ack),
        .rd_data (rd_data),
        .acc_x   (ax),
        .acc_y   (ay)
    );

    spi_phy i_spi (
        .rst_ni     (sys_rst_n),
        .clk_i      (clk_5m),
        .spi_clk_i  (spi_clk_5m),
        .req_i      (req),
        .rw_ni      (rw_n),
        .addr_i     (addr),
        .wr_data_i  (wr_data),
        .ack_o      (ack),
        .rd_data_o  (rd_data),
        .spi_cs_no  (spi_cs_n),
        .spi_clk_o  (spi_clk),
        .spi_data_o (spi_data_o),
        .spi_data_i (spi_data_i),
        .spi_oe_o   (spi_oe)
    );

    nivel_logic i_logic (
        .acc_x (ax),
        .acc_y (ay),
        .lin   (lin),
        .col   (col)
    );

    display_decoder i_view (
        .lin  (lin),
        .col  (col),
        .hex0 (hex0), .hex1 (hex1), .hex2 (hex2),
        .hex3 (hex3), .hex4 (hex4), .hex5 (hex5)
    );

endmodule