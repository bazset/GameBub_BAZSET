// BAZFRAME Game Bub adapter: core video -> framework video.
// The framework stores one pixel per clock with dataEnable high. Lines narrower than the
// declared width are centred by padding `pad` black pixels on each side.
module bf_gb_video #(parameter int BPC = 4, parameter int MAXPAD = 64) (
    input  logic             clk, ce_pix,
    input  logic             hblank, vblank,
    input  logic [7:0]       r, g, b,
    input  logic [6:0]       pad,
    output logic [BPC-1:0]   out_r, out_g, out_b,
    output logic             out_de, out_hblank, out_vblank
);
    localparam int N = 2 * MAXPAD;
    logic [N:1]        h_de = '0, h_vb = '0;
    logic [3*BPC-1:0]  h_px [1:MAXPAD];

    wire             de_in = !hblank && !vblank;
    wire [N:0]       de_t  = {h_de, de_in};
    wire [N:0]       vb_t  = {h_vb, vblank};
    wire [7:0]       pad2  = {pad, 1'b0};
    wire             window = de_in || de_t[pad2];
    wire [3*BPC-1:0] px_in = {r[7 -: BPC], g[7 -: BPC], b[7 -: BPC]};
    wire [3*BPC-1:0] px    = !de_t[pad] ? '0 : pad == 0 ? px_in : h_px[pad];

    always_ff @(posedge clk) begin
        out_de <= 1'b0;
        if (ce_pix) begin
            h_de <= {h_de[N-1:1], de_in};
            h_vb <= {h_vb[N-1:1], vblank};
            h_px[1] <= px_in;
            for (int i = 2; i <= MAXPAD; i++) h_px[i] <= h_px[i-1];
            {out_r, out_g, out_b} <= px;
            out_de     <= window;
            out_hblank <= !window;
            out_vblank <= vblank && vb_t[pad2];
        end
    end
endmodule
