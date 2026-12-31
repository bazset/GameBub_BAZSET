// BAZFRAME Game Bub: Namco System 1 / 86 top (bound by chisel/src/NamcoS1Core.scala)
module atari68k_gb #(parameter int DISPLAY_DIVIDER = 40) (
    input  logic        clock, reset,
    input  logic        clocks_clockIn50M,
    output logic        clocks_clockOutSystem, clocks_clockOutDisplay, clocks_clockOutSpi, clocks_locked,
    output logic  [4:0] video_data_r, video_data_g, video_data_b,
    output logic        video_dataEnable, video_vblank, video_hblank,
    output logic signed [15:0] audio_left, audio_right,
    output logic  [1:0] videoTransform_rotation,
    input  logic [31:0] host_mem_address,
    input  logic        host_mem_enable, host_mem_write,
    output logic [31:0] host_mem_dataRead,
    input  logic [31:0] host_mem_dataWrite,
    output logic        host_mem_done,
    input  logic        host_commandHost_request,
    output logic        host_commandHost_busy, host_commandHost_done, host_commandHost_error,
    output logic        host_commandCore_request,
    input  logic        host_commandCore_busy, host_commandCore_done, host_commandCore_error,
    input  logic        input_buttons_a, input_buttons_b, input_buttons_x, input_buttons_y,
    input  logic        input_buttons_up, input_buttons_down, input_buttons_left, input_buttons_right,
    input  logic        input_buttons_l, input_buttons_r, input_buttons_start, input_buttons_select,
    output logic        sdram_clock, sdram_cke, sdram_cs, sdram_ras, sdram_cas, sdram_we,
    output logic  [1:0] sdram_dqm, sdram_bank,
    output logic [12:0] sdram_address,
    input  logic [15:0] sdram_dataIn,
    output logic [15:0] sdram_dataOut,
    output logic        sdram_dataDir
);

    wire slow_clk;
    bf_gb_clocks #(.SYS_DIVIDE(27.875), .DISPLAY_DIVIDE(DISPLAY_DIVIDER)) clocks (
        .clk50(clocks_clockIn50M), .slow(slow_clk), .clk_sys(clocks_clockOutSystem), .clk_display(clocks_clockOutDisplay),
        .clk_spi(clocks_clockOutSpi), .locked(clocks_locked));
    assign host_commandCore_request = 1'b0;

    wire        ld_we, loaded, running, focus, ld_stall, reg_we;
    wire [24:0] ld_a;
    wire  [7:0] ld_d, reg_a;
    wire [31:0] reg_d;
    bf_gb_host host (
        .clk(clock), .reset(reset),
        .host_mem_address(host_mem_address), .host_mem_enable(host_mem_enable), .host_mem_write(host_mem_write),
        .host_mem_dataWrite(host_mem_dataWrite), .host_mem_dataRead(host_mem_dataRead), .host_mem_done(host_mem_done),
        .host_commandHost_request(host_commandHost_request), .host_commandHost_busy(host_commandHost_busy),
        .host_commandHost_done(host_commandHost_done), .host_commandHost_error(host_commandHost_error),
        .ld_we(ld_we), .ld_a(ld_a), .ld_d(ld_d), .ld_stall(ld_stall),
        .reg_we(reg_we), .reg_a(reg_a), .reg_d(reg_d),
        .loaded(loaded), .running(running), .focus(focus));


    // menu settings (metadata/settings.json), host addresses 0x1000_00xx
    reg [23:0] t_reset = '0;
    reg  [1:0] gain = 2'd0;
    reg  [2:0] map [0:5] = '{3'd0, 3'd1, 3'd2, 3'd3, 3'd4, 3'd5};   // Button 1-4, 2P start, pause <- A,B,X,Y,R,L
    always_ff @(posedge clock) begin
        if (t_reset != 0) t_reset <= t_reset - 1'd1;
        if (reg_we) case (reg_a)
            8'h00: t_reset <= 24'd4800;
            8'h08: gain    <= reg_d[1:0];
            8'h10: map[0]  <= reg_d[2:0];
            8'h14: map[1]  <= reg_d[2:0];
            8'h18: map[2]  <= reg_d[2:0];
            8'h1C: map[3]  <= reg_d[2:0];
            8'h24: map[4]  <= reg_d[2:0];
            8'h28: map[5]  <= reg_d[2:0];
            default: ;
        endcase
    end
    assign videoTransform_rotation = 2'd0;

    wire bu = input_buttons_up,   bd = input_buttons_down;
    wire bl = input_buttons_left, br = input_buttons_right;
    wire [7:0] btn = {2'b00, input_buttons_l, input_buttons_r, input_buttons_y, input_buttons_x,
                      input_buttons_b, input_buttons_a};
    reg [31:0] k1 = '0;
    always_ff @(posedge clock) begin
        k1 <= '0;
        k1[0] <= bu; k1[1] <= bd; k1[2] <= bl; k1[3] <= br;
        k1[4] <= btn[map[0]]; k1[5] <= btn[map[1]]; k1[6] <= btn[map[2]]; k1[7] <= btn[map[3]];
        k1[9] <= btn[map[4]]; k1[8] <= btn[map[5]];                       // 2P start, pause
        k1[14] <= input_buttons_select; k1[15] <= input_buttons_start;
    end

    wire ce_pix, hs, vs, hbl, vbl, pause_cpu;
    wire [7:0] r, g, b, core_var;
    wire signed [15:0] al, ar;
    atari68k_core core (
        .clk_sys(clock), .pll_locked(clocks_locked && !reset), .run(running && t_reset == 0), .loaded(loaded),
        .in_menu(!focus), .ld_we(ld_we), .ld_a(ld_a), .ld_d(ld_d), .ld_stall(ld_stall), .k1(k1),
        .ce_pix(ce_pix), .video_hs(hs), .video_vs(vs), .video_hblank(hbl), .video_vblank(vbl),
        .video_r(r), .video_g(g), .video_b(b), .audio_l(al), .audio_r(ar),
        .pause_cpu(pause_cpu), .core_var(core_var), .slow(slow_clk),
        .dram_a(sdram_address), .dram_ba(sdram_bank), .dram_dq_in(sdram_dataIn), .dram_dq_out(sdram_dataOut),
        .dram_dq_dir(sdram_dataDir), .dram_dqm(sdram_dqm), .dram_cke(sdram_cke),
        .dram_ras_n(sdram_ras), .dram_cas_n(sdram_cas), .dram_we_n(sdram_we));
    assign sdram_cs = 1'b0;
    ODDR #(.DDR_CLK_EDGE("SAME_EDGE")) sdck (.Q(sdram_clock), .C(clock), .CE(1'b1), .D1(1'b0), .D2(1'b1), .R(1'b0), .S(1'b0));

    wire wide = core_var == 8'd9 || core_var == 8'd10;
    reg ph = 1'b0;
    reg [7:0] pr = 0, pg = 0, pb = 0;
    always_ff @(posedge clock) if (ce_pix) begin
        ph <= (hbl_q && !hbl) ? 1'b1 : ~ph;
        if (!ph || (hbl_q && !hbl)) begin pr <= r; pg <= g; pb <= b; end
    end
    reg hbl_q = 1'b0;
    always_ff @(posedge clock) if (ce_pix) hbl_q <= hbl;
    wire [8:0] sr = pr + r, sg = pg + g, sb = pb + b;
    bf_gb_video #(.BPC(5)) video (
        .clk(clock), .ce_pix(ce_pix && (!wide || (ph && !(hbl_q && !hbl)))), .hblank(hbl), .vblank(vbl),
        .r(wide ? sr[8:1] : r), .g(wide ? sg[8:1] : g), .b(wide ? sb[8:1] : b), .pad(core_var == 8'd3 ? 6'd40 : core_var == 8'd9 ? 6'd8 : 6'd0),
        .out_r(video_data_r), .out_g(video_data_g), .out_b(video_data_b),
        .out_de(video_dataEnable), .out_hblank(video_hblank), .out_vblank(video_vblank));

    function automatic logic signed [15:0] louder(input logic signed [15:0] x, input logic [1:0] n);
        logic signed [17:0] w;
        w = 18'(x) <<< n;
        louder = w > 18'sd32767 ? 16'sh7FFF : w < -18'sd32768 ? 16'sh8000 : w[15:0];
    endfunction
    assign audio_left  = pause_cpu ? 16'sd0 : louder(al, gain);
    assign audio_right = pause_cpu ? 16'sd0 : louder(ar, gain);
endmodule
