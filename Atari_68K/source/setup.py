# setup.py main|foodf : builds a Game Bub project in .\<which> from the Pocket Atari 68K port. Pocket files are not edited.
import pathlib, shutil, sys, json, re
root = pathlib.Path(__file__).resolve().parent; B = root.parent
S = B/'TECHNOS6809_POCKET/release/repo/Atari68K/source'
sys.path.insert(0, str(S/'pocket')); sys.dont_write_bytecode = True
import setup_core as sc
which = sys.argv[1]
keep = list(sc.BOARDS)                  # one core: Food Fight uses a second, slower system clock
MHZ_DIV = 33.125 if which == 'foodf' else 27.875                              # 1200 / div
HZ = int(1_200_000_000 / MHZ_DIV)
W, H = (256, 224) if which == 'foodf' else (336, 240)
NAME = 'Atari68kFoodFightCore' if which == 'foodf' else 'Atari68kCore'
bitname = 'atari68kff' if which == 'foodf' else 'atari68k'
P = root/which; gen = P/'rtl/gen'; gen.mkdir(parents=True, exist_ok=True)

def sub(t, a, b):
    assert t.count(a) == 1, a
    return t.replace(a, b)
def between(t, a, b, new):
    i = t.index(a); j = t.index(b, i)
    return t[:i] + new + t[j:]

# ---- core
c = sc.core_sv(str(S/'upstream')).replace('\r\n', '\n')
c = between(c, 'module atari68k_core (', 'wire CLK_SYS', '''module atari68k_core (
    input  wire        clk_sys, pll_locked, run, loaded, in_menu,
    input  wire        ld_we,
    input  wire [24:0] ld_a,
    input  wire  [7:0] ld_d,
    output wire        ld_stall,
    input  wire [31:0] k1,
    output wire [12:0] dram_a, output wire [1:0] dram_ba,
    input  wire [15:0] dram_dq_in, output wire [15:0] dram_dq_out, output wire dram_dq_dir,
    output wire  [1:0] dram_dqm, output wire dram_cke, dram_ras_n, dram_cas_n, dram_we_n,
    output wire        ce_pix, video_hs, video_vs, video_hblank, video_vblank,
    output wire  [7:0] video_r, video_g, video_b,
    output wire signed [15:0] audio_l, audio_r,
    output wire        pause_cpu,
    output wire  [7:0] core_var
);
''')
c = between(c, '// ---- ROM loader', 'assign core_reset = reset;', '''// ---- ROM loader: .rom = 96 config/DIP bytes, index-0 image at 128 (also copied to SDRAM in 64-bit words) ----
reg         ioctl_wr = 0;
reg  [24:0] ioctl_addr = 0;
reg   [7:0] ioctl_dout = 0, ioctl_index = 0;
reg         pk_we = 0;
reg  [21:0] pk_a = 0;
reg  [63:0] pk_d = 0;
wire        g_busy, sdram_ready;
reg   [1:0] gap = 0;
wire [24:0] img_a = ld_a - 25'd128;
always @(posedge clk_sys) begin
    ioctl_wr <= 0;
    if (pk_we && !g_busy) pk_we <= 0;
    if (gap != 0) gap <= gap - 2'd1;
    if (ld_we) begin
        gap <= 2'd2;
        ioctl_dout <= ld_d;
        if (ld_a >= 25'd128) begin
            ioctl_wr <= 1; ioctl_index <= 8'd0; ioctl_addr <= img_a;
            pk_d[{img_a[2:0], 3'b000} +: 8] <= ld_d;
            if (img_a[2:0] == 3'd7) begin pk_we <= 1; pk_a <= img_a[24:3]; end
        end else begin
            ioctl_wr <= ld_a < 25'd96; ioctl_index <= 8'd1; ioctl_addr <= ld_a;
        end
    end
end
assign ld_stall = gap != 0 || ioctl_wr || pk_we || !sdram_ready;
wire ioctl_download = !loaded || pk_we;
reg [15:0] boot_cnt = 0;
always @(posedge clk_sys)
    if (ioctl_download) boot_cnt <= 0; else if (!(&boot_cnt)) boot_cnt <= boot_cnt + 16'd1;
reg reset = 1;
always @(posedge clk_sys) reset <= !run || ioctl_download || !(&boot_cnt);
''')
c = sub(c, 'assign core_reset = reset;\n', '')
c = sub(c, 'joy[10] = k[9];', 'joy[10] = k[9];')
c = sub(c, 'wire [15:0] joystick_0 = joy(k1), joystick_1 = joy(k2), joystick_2 = joy(k3), joystick_3 = joy(k4);',
           'wire [15:0] joystick_0 = joy(k1), joystick_1 = 16\'d0, joystick_2 = 16\'d0, joystick_3 = 16\'d0;')
c = sub(c, 'wire bhbl, bvbl;\n', '')
i = c.index('ddram_sdram sdram ('); j = c.index('\n);\n', i)
c = c[:i] + '''bf_gb_sdram #(.BASE_W(29'h07800000)) sdram (
    .clk(clk_sys), .init(!pll_locked), .busy(g_busy),
    .rd(r_rd && !pk_we), .we(pk_we || r_we),
    .addr(pk_we ? 29'h07800000 + {7'd0, pk_a} : r_addr), .din(pk_we ? pk_d : r_din), .be(pk_we ? 8'hFF : r_be),
    .dout(g_dout), .dout_ready(g_dout_ready), .ready(sdram_ready),
    .dram_a(dram_a), .dram_ba(dram_ba), .dram_dq_in(dram_dq_in), .dram_dq_out(dram_dq_out), .dram_dq_dir(dram_dq_dir),
    .dram_dqm(dram_dqm), .dram_cke(dram_cke), .dram_ras_n(dram_ras_n), .dram_cas_n(dram_cas_n), .dram_we_n(dram_we_n)''' + c[j:]
c = sub(c, 'assign bhbl = video_hblank;\nassign bvbl = video_vblank;\n', '')
c = sub(c, 'output wire  [7:0] core_var\n);', 'output wire  [7:0] core_var,\n    output reg         slow = 1\'b0\n);')
c = sub(c, "wire [15:0] joystick_0 = joy(k1), joystick_1", "wire [15:0] joystick_1")
# controls cut: signals the Pocket cut left undeclared, plus per-game button layouts
c = sub(c, "wire [3:0] dir1_raw =", """// Food Fight clock select and twin-stick detect, from the ROM header
reg twin = 1'b0;
always @(posedge clk_sys) begin
    if (ld_we && ld_a == 25'd0) begin slow <= ld_d == 8'd3; twin <= 1'b0; end
    else if (ld_we && ld_a >= 25'd16 && ld_a < 25'd64 && ld_d[6:0] == 7'd40) twin <= 1'b1;
end
wire vblank = video_vblank;
wire osd_dl = game_var == 8'd8 || game_var == 8'd9;
wire [7:0] paddle_0 = 8'd0;
wire [8:0] spinner_0 = 9'd0;
wire [24:0] ps2_mouse = 25'd0;
reg [15:0] joystick_0;
always @* begin
    joystick_0 = joy(k1);
    if (twin) begin            // Vindicators: right tread X up / B down; buttons A, Y, R, L
        joystick_0[4] = k1[4]; joystick_0[5] = k1[7]; joystick_0[6] = k1[9]; joystick_0[7] = k1[8];
        joystick_0[10] = 1'b0; joystick_0[12] = k1[5]; joystick_0[13] = k1[6];
    end
    if (game_var == 8'd6) joystick_0[11] = k1[8];   // Xybots: L = twist left
end
wire [3:0] dir1_raw =""")
(P/'rtl/atari68k_core.sv').write_text(c)

# ---- upstream sources
(P/'rtl/gen/atari68k_dispatcher.sv').write_text(sc.dispatcher(str(S/'upstream'), keep))
for kind, f in sc.rtl_files(str(S/'upstream'), keep):
    p = S/'upstream'/f
    assert kind in ('SYSTEMVERILOG_FILE', 'VERILOG_FILE'), (kind, f)
    if p.name != 'dpram_dc.sv': shutil.copy(p, gen/(p.stem + '.sv'))
for p in (S/'upstream').rglob('*.vh'): shutil.copy(p, gen/p.name)
sg = B/'NAMCOS1_GAMEBUB'; ad = B/'BAZFRAME/adapters/gamebub'
for f in ('bf_gb_clocks.sv', 'bf_gb_host.sv', 'bf_gb_video.sv', 'bf_gb_sdram.sv'): shutil.copy(ad/f, gen)
shutil.copy(sg/'rtl/dpram_xil.sv', P/'rtl')
k = (gen/'bf_gb_clocks.sv').read_text().replace('\r\n', '\n')
k = sub(k, 'input  wire clk50,', 'input  wire clk50, slow,')
k = sub(k, 'assign clk_sys = clk50,', 'assign clk_sys = clk50,')
k = sub(k, 'dsp_u, spi_u;', 'dsp_u, spi_u, slow_u;')
k = sub(k, '.CLKOUT2_DIVIDE(6)', '.CLKOUT2_DIVIDE(6), .CLKOUT3_DIVIDE(33)')
k = sub(k, '.CLKOUT3(), ', '.CLKOUT3(slow_u), ')
k = sub(k, 'BUFG b0 (.I(sys_u), .O(clk_sys));', "BUFGMUX_CTRL b0 (.I0(sys_u), .I1(slow_u), .S(slow), .O(clk_sys));")
(gen/'bf_gb_clocks.sv').write_text(k)
v = (gen/'bf_gb_video.sv').read_text().replace('\r\n', '\n')
v = sub(v, 'MAXPAD = 20', 'MAXPAD = 40')
v = sub(v, 'input  logic [4:0]       pad,', 'input  logic [5:0]       pad,')
v = sub(v, 'wire [5:0]       pad2', 'wire [6:0]       pad2')
(gen/'bf_gb_video.sv').write_text(v)

# ---- top
t = (sg/'top_template.sv').read_text().replace('\r\n', '\n')
t = sub(t, 'module namcos1_gb ', 'module atari68k_gb ')
t = sub(t, '    bf_gb_clocks #', '    wire slow_clk;\n    bf_gb_clocks #')
t = sub(t, '.clk50(clocks_clockIn50M),', '.clk50(clocks_clockIn50M), .slow(slow_clk),')
t = sub(t, '.SYS_DIVIDE(24.375)', f'.SYS_DIVIDE({MHZ_DIV})')
t = between(t, '    // menu settings', '    wire bu = input_buttons_up', '''    // menu settings (metadata/settings.json), host addresses 0x1000_00xx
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

''')
i = t.index('        k1[0]  <='); j = t.index('    wire ce_pix, vs, hbl')
t = t[:i] + '''        k1[0] <= bu; k1[1] <= bd; k1[2] <= bl; k1[3] <= br;
        k1[4] <= btn[map[0]]; k1[5] <= btn[map[1]]; k1[6] <= btn[map[2]]; k1[7] <= btn[map[3]];
        k1[9] <= btn[map[4]]; k1[8] <= btn[map[5]];                       // 2P start, pause
        k1[14] <= input_buttons_select; k1[15] <= input_buttons_start;
    end

''' + t[j:]
i = t.index('    wire ce_pix, vs, hbl'); j = t.index('    assign sdram_cs')
t = t[:i] + '''    wire ce_pix, hs, vs, hbl, vbl, pause_cpu;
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
''' + t[j:]
# wide boards (640 / 672 pixel lines): average each pair of pixels
i = t.index('    bf_gb_video #(.BPC(5)) video ('); j = t.index('    function automatic logic signed [15:0] louder')
pad = "core_var == 8'd3 ? 6'd40 : core_var == 8'd9 ? 6'd8 : 6'd0"
t = t[:i] + f'''    wire wide = core_var == 8'd9 || core_var == 8'd10;
    reg ph = 1'b0;
    reg [7:0] pr = 0, pg = 0, pb = 0;
    always_ff @(posedge clock) if (ce_pix) begin
        ph <= hbl ? ~ph : (ph & ~hbl_q) ^ 1'b1;
        if (!ph) begin pr <= r; pg <= g; pb <= b; end
    end
    reg hbl_q = 1'b0;
    always_ff @(posedge clock) if (ce_pix) hbl_q <= hbl;
    wire [8:0] sr = pr + r, sg = pg + g, sb = pb + b;
    bf_gb_video #(.BPC(5)) video (
        .clk(clock), .ce_pix(ce_pix && (!wide || ph)), .hblank(hbl), .vblank(vbl),
        .r(wide ? sr[8:1] : r), .g(wide ? sg[8:1] : g), .b(wide ? sb[8:1] : b), .pad({pad}),
        .out_r(video_data_r), .out_g(video_data_g), .out_b(video_data_b),
        .out_de(video_dataEnable), .out_hblank(video_hblank), .out_vblank(video_vblank));

''' + t[j:]
# the phase restarts on the first visible pixel of each line
t = sub(t, "ph <= hbl ? ~ph : (ph & ~hbl_q) ^ 1'b1;\n        if (!ph)", "ph <= (hbl_q && !hbl) ? 1'b1 : ~ph;\n        if (!ph || (hbl_q && !hbl))")
t = sub(t, '.ce_pix(ce_pix && (!wide || ph))', ".ce_pix(ce_pix && (!wide || (ph && !(hbl_q && !hbl))))")
(P/'rtl/atari68k_gb.sv').write_text(t)

# ---- chisel, framework, build files
(P/'chisel/src').mkdir(parents=True, exist_ok=True)
s = (sg/'chisel/src/NamcoS1Core.scala').read_text().replace('NamcoS1Core', NAME).replace('namcos1_gb', 'atari68k_gb')
s = re.sub(r'val framePeriod = .*', f'val framePeriod = 456.0 * 262.0 * 6.0 / {HZ}.0', s)
s = re.sub(r'49_230_769(?!\.)', str(HZ), s).replace('videoWidth = 288, videoHeight = 224', f'videoWidth = {W}, videoHeight = {H}')
(P/'chisel/src'/(NAME + '.scala')).write_text(s)
for d in ('framework', 'vivado/fw'): shutil.copytree(sg/d, P/d, dirs_exist_ok=True)
for f in ('mill', 'mill.bat', '.mill-opts', 'vivado/BUILD_VIVADO.bat', 'vivado/local.xdc'):
    if (sg/f).exists(): shutil.copy(sg/f, P/f)
(P/'build.mill').write_text((sg/'build.mill').read_text().replace('NamcoS1Core', NAME))
(P/'vivado/build.tcl').write_text((sg/'vivado/build.tcl').read_text().replace('namcos1', bitname).replace('Namco System 1', 'Atari 68K')
    .replace('set inc [glob -nocomplain $root/rtl/gen/*.svh]', 'set inc [glob -nocomplain $root/rtl/gen/*.svh $root/rtl/gen/*.vh]'))
# pause toggle off where L is a game button
cf = P/'rtl/atari68k_core.sv'; x = cf.read_text()
import re as _r
a = "assign pause_cpu = in_menu || pause_t;"
x = sub(x, a, "reg no_pause = 1'b0;\nassign pause_cpu = in_menu || (pause_t && !no_pause);")
x = sub(x, "wire [3:0] dir1_raw =", "always @(posedge clk_sys) no_pause <= twin || game_var == 8'd6;\nwire [3:0] dir1_raw =")
cf.write_text(x)
xdc = P/'vivado/local.xdc'; y = xdc.read_text()
y += '\nset_clock_groups -physically_exclusive -group [get_clocks sys_u] -group [get_clocks slow_u]\n' + y.replace('sys_u', 'slow_u')
xdc.write_text(y)
print('project ok', which, HZ, W, H)
