import os, re, shutil, json, glob
here = os.path.dirname(os.path.abspath(__file__)); root = os.path.dirname(here)
j = os.path.join
pk, up = j(root,'SCRAMBLE_POCKET','pocket'), j(root,'SCRAMBLE_POCKET','upstream')
wm, ad = j(root,'WILLIAMS_GAMEBUB'), j(root,'BAZFRAME','adapters','gamebub')
rd = lambda p: open(p, encoding='utf-8', errors='replace').read().replace('\r\n','\n')
def wr(p, s):
    os.makedirs(os.path.dirname(p), exist_ok=True); open(p,'w',encoding='utf-8',newline='\n').write(s)
shutil.copytree(j(wm,'framework'), j(here,'framework'), dirs_exist_ok=True)
shutil.copytree(j(wm,'vivado','fw'), j(here,'vivado','fw'), dirs_exist_ok=True)
for f in ('mill','.mill-opts','build.mill'):
    shutil.copy(j(wm,f), here)
wr(j(here,'build.mill'), rd(j(here,'build.mill')).replace('WilliamsCore','ScrambleCore'))
wr(j(here,'vivado','BUILD_VIVADO.bat'), rd(j(wm,'vivado','BUILD_VIVADO.bat')))
t = rd(j(wm,'vivado','build.tcl')).replace('williams','scramble').replace('Williams','Scramble')
t = t.replace('set inc [glob', 'add_files [glob $root/rtl/gen/*.vhd]\nset inc [glob')
wr(j(here,'vivado','build.tcl'), t)

gen = j(here,'rtl','gen'); shutil.rmtree(gen, ignore_errors=True); os.makedirs(gen)
for f in ('bf_gb_clocks.sv','bf_gb_host.sv','bf_gb_video.sv'):
    shutil.copy(j(ad,f), gen)
qip = rd(j(up,'files.qip')) + rd(j(up,'rtl','T80','T80.qip'))
for line in qip.split('\n'):
    if not re.search(r'(VHDL|SYSTEMVERILOG|VERILOG)_FILE', line): continue
    n = re.findall(r'([\w\-]+\.(?:vhd|sv|v))\b', line)[-1]
    if re.search(r'Arcade-|pause|hiscore|sdram|MULT18X18|pll', n): continue
    shutil.copy(glob.glob(j(up,'**',n), recursive=True)[0], gen)
m = rd(j(up,'rtl','MULT18X18.vhd'))
m = 'LIBRARY ieee;\nUSE ieee.std_logic_1164.all;\nUSE ieee.numeric_std.all;\n' + m[m.index('ENTITY'):m.index('ARCHITECTURE')]
wr(j(gen,'MULT18X18.vhd'), m + 'ARCHITECTURE SYN OF MULT18X18 IS\nBEGIN\n  P <= std_logic_vector(signed(A) * signed(B));\nEND SYN;\n')

s = rd(j(pk,'scr_game.sv'))
def cut(a, b, new):
    global s
    x, y = s.index(a), s.index(b); s = s[:x] + new + s[y:]
cut('module scr_game', '// ---- clock enables', '''module scr_game
(
    input  wire        clk, run, in_menu,
    input  wire        ld_we,
    input  wire [24:0] ld_a,
    input  wire  [7:0] ld_d,
    input  wire [15:0] k1, k2,
    output wire        ce_pix, hblank, vblank,
    output wire  [7:0] r, g, b,
    output wire signed [15:0] audio_l, audio_r,
    output wire        paused, vertical
);
reg        dl_wr = 0;
reg  [15:0] dl_addr = 0;
reg   [7:0] dl_data = 0;
reg   [7:0] mod = 0;
reg   [7:0] sw[8] = '{default: 8'h00};
wire [24:0] img_a = ld_a - 25'd128;
always @(posedge clk) begin
    dl_wr <= 0;
    if (ld_we) begin
        if (ld_a >= 25'd128) begin
            dl_wr <= img_a[24:16] == 0; dl_addr <= img_a[15:0]; dl_data <= ld_d;
        end
        else if (ld_a == 0) mod <= ld_d;
        else if (ld_a >= 25'd96 && ld_a < 25'd104) sw[ld_a[2:0]] <= ld_d;
    end
end
reg [15:0] boot_cnt = 0;
always @(posedge clk) if (!run) boot_cnt <= 0; else if (!(&boot_cnt)) boot_cnt <= boot_cnt + 16'd1;
reg reset = 1;
always @(posedge clk) reset <= !(&boot_cnt);

''')
s = s.replace('wire pause_cpu = s_menu[2];', 'wire pause_cpu = in_menu;')
s = s.replace('wire hblank, vblank, hs;\nwire [7:0] r, g, b;', 'wire hs;')
cut('// ---- video ----', 'module scr_dcblock', 'assign ce_pix = ce_6p;\nassign vertical = !landscape;\nendmodule\n\n')
wr(j(gen,'scr_game.sv'), s.replace('clk_sys', 'clk'))

w = rd(j(wm,'rtl','williams_gb.sv'))
w = w.replace('module williams_gb', 'module scramble_gb')
a = w.index("    output logic        sram_ceN"); b = w.index(');\n    bf_gb_clocks')
w = w[:a].rstrip().rstrip(',') + '\n' + w[b:]
w = w.replace('.SYS_DIVIDE(25.0)', '.SYS_DIVIDE(48.875)')
a = w.index('    wire [18:0] main_pa;'); b = w.index('    // ---- menu settings')
w = w[:a] + w[b:]
w = w.replace('12_000_000;', '6_000_000;')
w = w.replace('wire sideways = game_vertical', "assign game_cw = 1'b1;\n    wire sideways = game_vertical")
a = w.index('    wire ce_pix, hs, vs'); b = w.index('    // volume setting')
w = w[:a] + '''    wire ce_pix, hbl, vbl, pause_cpu;
    wire [7:0] r, g, b;
    wire signed [15:0] al, ar;
    scr_game core (
        .clk(clock), .run(!reset && clocks_locked && loaded && running && t_reset == 0), .in_menu(!focus),
        .ld_we(ld_we), .ld_a(ld_a), .ld_d(ld_d), .k1(k1[15:0]), .k2(16'd0),
        .ce_pix(ce_pix), .hblank(hbl), .vblank(vbl), .r(r), .g(g), .b(b), .audio_l(al), .audio_r(ar),
        .paused(pause_cpu), .vertical(game_vertical));

    bf_gb_video #(.BPC(4)) video (
        .clk(clock), .ce_pix(ce_pix), .hblank(hbl), .vblank(vbl), .r(r), .g(g), .b(b), .pad(5'd0),
        .out_r(video_data_r), .out_g(video_data_g), .out_b(video_data_b),
        .out_de(video_dataEnable), .out_hblank(video_hblank), .out_vblank(video_vblank));

''' + w[b:]
w = w.replace('[2:0] video_data_r', '[3:0] video_data_r').replace('.ld_stall(ld_stall),', ".ld_stall(1'b0),").replace('focus, ld_stall;', 'focus;')
wr(j(here,'rtl','scramble_gb.sv'), w)

c = rd(j(wm,'chisel','src','WilliamsCore.scala')).replace('WilliamsCore','ScrambleCore').replace('williams_gb','scramble_gb')
c = c.replace('384.0 * 260.0 / 6_000_000.0', '384.0 * 264.0 / 6_144_000.0').replace('48_000_000','24_552_430')
c = c.replace('.floor.toInt', '.floor.toInt - 1')  # 60.6 Hz needs a faster panel clock
c = c.replace('videoWidth = 316','videoWidth = 256').replace('videoHeight = 240','videoHeight = 224')
c = re.sub(r'(colorDepth[RGB]) = 3', r'\1 = 4', c)
c = re.sub(r'\n\s*val sram = new SramV0\(\)', '', c)
wr(j(here,'chisel','src','ScrambleCore.scala'), c)

core = j(here,'testpack','cores','bazset.Scramble')
md = json.loads(rd(j(wm,'metadata','core.json')))
md['metadata'].update(id='bazset.Scramble', name='Konami Scramble Multicore')
md['bitstreams'][0]['filename'] = 'scramble-rev4.bit'
wr(j(core,'core.json'), json.dumps(md, indent=2))
fj = json.loads(rd(j(wm,'metadata','files.json'))); del fj['files'][0]['exact_size']
wr(j(core,'files.json'), json.dumps(fj, indent=2))
st = json.loads(rd(j(wm,'metadata','settings.json')))
st['settings'] = [x for x in st['settings'] if x['id'] <= 6]
wr(j(core,'settings.json'), json.dumps(st, indent=2))
shutil.copytree(j(pk,'roms'), j(here,'testpack','roms','scramble'), dirs_exist_ok=True)
print('ok', len(os.listdir(gen)), 'rtl files')

# Vivado wants an explicit entity for the T80 instance
for f in ('T80s.vhd','T80pa.vhd'):
    p = j(gen,f); wr(p, re.sub(r'(?i)(\bu0\s*:\s*)work\.T80\b', r'\1entity work.T80', rd(p)))

# Vivado needs 'entity' on direct instantiations; Quartus does not
for f in glob.glob(j(gen,'*.vhd')):
    wr(f, re.sub(r'(?i)(:\s*)work\.', r'\1entity work.', rd(f)))

# Vivado needs MC_STARS analysed before its use: give it its own file
p = j(gen,'scramble_video.vhd'); s = rd(p)
i = s.lower().index('entity mc_stars'); k = [m.start() for m in re.finditer(r'(?im)^\s*library\s+ieee', s[:i])][-1]
wr(p, s[:k]); wr(j(gen,'mc_stars.vhd'), s[k:])

# VHDL-2008 length rule: ioq is 9 bits; keep the low three, as intended
p = j(gen,'T80.vhd'); s = rd(p); assert s.count('(ioq and x"7")') == 1
wr(p, s.replace('(ioq and x"7")', '(ioq and "000000111")'))
