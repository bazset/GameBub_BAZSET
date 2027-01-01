// BAZFRAME Game Bub: Capcom Z80 / 86 top (bound by chisel/src/CapcomZ80Core.scala)
module capcomz80_gb #(parameter int DISPLAY_DIVIDER = 40) (
    input  logic        clock, reset,
    input  logic        clocks_clockIn50M,
    output logic        clocks_clockOutSystem, clocks_clockOutDisplay, clocks_clockOutSpi, clocks_locked,
    output logic  [4:0] video_data_r, video_data_g, video_data_b,
    output logic        video_dataEnable, video_vblank, video_hblank,
    output logic signed [15:0] audio_left, audio_right,
    output logic  [1:0] videoTransform_rotation,
    output logic        videoTransform_quarterCropNarrow,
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

    bf_gb_clocks #(.SYS_DIVIDE(25.0), .DISPLAY_DIVIDE(DISPLAY_DIVIDER)) clocks (
        .clk50(clocks_clockIn50M), .clk_sys(clocks_clockOutSystem), .clk_display(clocks_clockOutDisplay),
        .clk_spi(clocks_clockOutSpi), .locked(clocks_locked));
    assign host_commandCore_request = 1'b0;

    wire        ld_we, loaded, running, focus, ld_stall, reg_we, opt_flip, af_faster, af_slower, af_block;
    wire  [5:0] af_mask, af_toggle, btn_af;
    wire  [2:0] af_rate;
    wire [31:0] k1_af;
    wire  [7:0] ro, go, bo;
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
        .opt_flip(opt_flip), .af_mask(af_mask), .af_rate(af_rate), .af_toggle(af_toggle), .af_faster(af_faster), .af_slower(af_slower), .loaded(loaded), .running(running), .focus(focus));


    // menu settings (metadata/settings.json), host addresses 0x1000_00xx
    reg [23:0] t_reset = '0;
    reg  [1:0] grip = 2'd0, gain = 2'd0;                    // grip: 0 upright, 1 turned left, 2 turned right
    reg  [2:0] map [0:5] = '{3'd0, 3'd1, 3'd2, 3'd3, 3'd5, 3'd4};   // Button 1-5, 2P start <- A,B,X,Y,R,L
    reg        service = 1'b0, diag = 1'b0;      // diagnostics squares: off at power-up
    always_ff @(posedge clock) begin
        if (t_reset != 0) t_reset <= t_reset - 1'd1;
        if (reg_we) case (reg_a)
            8'h00: t_reset <= 24'd4800;
            8'h04: grip    <= reg_d[1:0];
            8'h08: gain    <= reg_d[1:0];
            8'h10: map[0]  <= reg_d[2:0];
            8'h14: map[1]  <= reg_d[2:0];
            8'h18: map[2]  <= reg_d[2:0];
            8'h1C: map[3]  <= reg_d[2:0];
            8'h20: map[4]  <= reg_d[2:0];
            8'h24: map[5]  <= reg_d[2:0];
            8'h2C: service <= reg_d[0];
            8'h3C: diag    <= reg_d[0];
            default: ;
        endcase
    end

    wire vert, cw, wide;
    wire sideways = vert && grip != 2'd0;
    always_ff @(posedge clock)
        videoTransform_rotation <= !vert ? 2'd0 : grip == 2'd0 ? (cw ? 2'd1 : 2'd3) : (grip == 2'd1) ^ cw ? 2'd0 : 2'd2;
    assign videoTransform_quarterCropNarrow = !wide;

    wire bu = input_buttons_up,   bd = input_buttons_down;
    wire bl = input_buttons_left, br = input_buttons_right;
    wire [7:0] btn = {2'b00, input_buttons_l, input_buttons_r, input_buttons_y, input_buttons_x,
                      input_buttons_b, input_buttons_a};
    wire [7:0] btn_o = {2'b00, btn_af};
    reg [31:0] k1 = '0;
    always_ff @(posedge clock) begin
        k1 <= '0;
        k1[0]  <= !sideways ? bu : grip == 2'd1 ? br : bl;
        k1[1]  <= !sideways ? bd : grip == 2'd1 ? bl : br;
        k1[2]  <= !sideways ? bl : grip == 2'd1 ? bu : bd;
        k1[3]  <= !sideways ? br : grip == 2'd1 ? bd : bu;
        k1[4]  <= btn_o[map[0]];  k1[5] <= btn_o[map[1]];  k1[6] <= btn_o[map[2]];
        k1[7]  <= btn_o[map[3]];  k1[9] <= btn_o[map[5]];   // 2P start
        k1[14] <= input_buttons_select; k1[15] <= input_buttons_start;
    end

    wire ce_pix, vs, hbl, vbl, pause_cpu;
    wire [6:0] pad;
    wire [7:0] r, g, b;
    wire signed [15:0] al, ar;
    capcomz80_core core (
        .clk_sys(clock), .pll_locked(clocks_locked && !reset), .run(running && t_reset == 0), .loaded(loaded),
        .in_menu(!focus), .ld_we(ld_we), .ld_a(ld_a), .ld_d(ld_d), .ld_stall(ld_stall),
        .k1(k1_af), .k2(32'd0), .service_on(service), .diag(diag),
        .ce_pix(ce_pix), .video_vs(vs), .video_hblank(hbl), .video_vblank(vbl),
        .video_r(r), .video_g(g), .video_b(b), .audio_l(al), .audio_r(ar),
        .pad(pad), .pause_cpu(pause_cpu), .game_vertical(vert), .game_cw(cw), .game_wide(wide),
        .dram_a(sdram_address), .dram_ba(sdram_bank), .dram_dq_in(sdram_dataIn), .dram_dq_out(sdram_dataOut),
        .dram_dq_dir(sdram_dataDir), .dram_dqm(sdram_dqm), .dram_cke(sdram_cke),
        .dram_ras_n(sdram_ras), .dram_cas_n(sdram_cas), .dram_we_n(sdram_we));
    assign sdram_cs = 1'b0;
    assign k1_af = af_block ? {k1[31:16], 16'd0} : k1;
    bf_gb_autofire autofire (
        .clk(clock), .ce_pix(ce_pix), .hblank(hbl), .vblank(vbl), .focus(focus),
        .running(loaded && running), .open_req(reg_we && reg_a == 8'h38),
        .btn({input_buttons_l, input_buttons_r, input_buttons_y, input_buttons_x, input_buttons_b, input_buttons_a}),
        .left(input_buttons_left), .right(input_buttons_right), .up(input_buttons_up), .down(input_buttons_down),
        .start(input_buttons_start), .mask(af_mask), .rate(af_rate), .toggle(af_toggle),
        .faster(af_faster), .slower(af_slower), .fired(btn_af), .block(af_block),
        .upright((!vert ? 2'd0 : cw ? 2'd1 : 2'd3) + {opt_flip, 1'b0}),
        .r(r), .g(g), .b(b), .out_r(ro), .out_g(go), .out_b(bo));
    ODDR #(.DDR_CLK_EDGE("SAME_EDGE")) sdck (.Q(sdram_clock), .C(clock), .CE(1'b1), .D1(1'b0), .D2(1'b1), .R(1'b0), .S(1'b0));

    bf_gb_video #(.BPC(5)) video (
        .clk(clock), .ce_pix(ce_pix), .hblank(hbl), .vblank(vbl), .r(ro), .g(go), .b(bo), .pad(pad),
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
