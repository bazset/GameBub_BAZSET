// BAZFRAME Game Bub adapter: 50 MHz -> system, display and SPI clocks (VCO 1200 MHz).
module bf_gb_clocks #(parameter real SYS_DIVIDE = 25.0, parameter int DISPLAY_DIVIDE = 40) (
    input  wire clk50, slow,
    output wire clk_sys, clk_display, clk_spi, locked
);
`ifdef VERILATOR
    assign clk_sys = clk50, clk_display = clk50, clk_spi = clk50, locked = 1'b1;
`else
    wire fb, sys_u, dsp_u, spi_u, slow_u;
    MMCME2_BASE #(
        .CLKIN1_PERIOD(20.000), .CLKFBOUT_MULT_F(24.000), .DIVCLK_DIVIDE(1),
        .CLKOUT0_DIVIDE_F(SYS_DIVIDE), .CLKOUT1_DIVIDE(DISPLAY_DIVIDE), .CLKOUT2_DIVIDE(6), .CLKOUT3_DIVIDE(33)
    ) mmcm (
        .CLKIN1(clk50), .CLKFBIN(fb), .CLKFBOUT(fb), .CLKOUT0(sys_u), .CLKOUT1(dsp_u), .CLKOUT2(spi_u),
        .LOCKED(locked), .PWRDWN(1'b0), .RST(1'b0),
        .CLKOUT0B(), .CLKOUT1B(), .CLKOUT2B(), .CLKOUT3(slow_u), .CLKOUT3B(), .CLKOUT4(), .CLKOUT5(), .CLKOUT6(), .CLKFBOUTB()
    );
    BUFGMUX_CTRL b0 (.I0(sys_u), .I1(slow_u), .S(slow), .O(clk_sys));
    BUFG b1 (.I(dsp_u), .O(clk_display));
    BUFG b2 (.I(spi_u), .O(clk_spi));
`endif
endmodule
