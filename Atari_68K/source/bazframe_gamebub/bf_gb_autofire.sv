// BAZFRAME Game Bub: per-game autofire, standard on every Game Bub core.
// The menu action opens a panel over the game: press A/B/X/Y/R/L to turn autofire on or off,
// d-pad for speed, Start to finish. bf_gb_host keeps the choice in <rom>.cfg.
// Works on the physical buttons, ahead of the core's button mapping.
// The overlay is pipelined three clocks, so ce_pix must be at least 4 clocks apart.
module bf_gb_autofire (
    input  logic        clk, ce_pix,
    input  logic        hblank, vblank,
    input  logic        focus,            // false while the system menu is open
    input  logic        running,          // game started
    input  logic        open_req,         // menu action "Autofire setup"
    input  logic  [5:0] btn,              // physical A, B, X, Y, R, L
    input  logic        left, right, up, down, start,
    input  logic  [5:0] mask,             // which buttons autofire
    input  logic  [2:0] rate,             // 0..6
    output logic  [5:0] toggle,           // one clock: flip that mask bit
    output logic        faster, slower,   // one clock
    output logic  [5:0] fired,            // buttons with autofire applied
    output logic        block,            // keep the pad away from the game
    input  logic  [1:0] upright,          // quarter turns clockwise that make the source picture upright
    input  logic  [7:0] r, g, b,
    output logic  [7:0] out_r, out_g, out_b
);
    // ---- autofire: counted in video frames so the game sees every press ----
    logic [3:0] period;
    always_comb
        case (rate)
            3'd0: period = 4'd12;   // 5 per second
            3'd1: period = 4'd8;   // 7 per second
            3'd2: period = 4'd6;   // 10 per second
            3'd3: period = 4'd5;   // 12 per second
            3'd4: period = 4'd4;   // 15 per second
            3'd5: period = 4'd3;   // 20 per second
            3'd6: period = 4'd2;   // 30 per second
            default: period = 4'd6;
        endcase
    logic [7:0] tens, ones;
    always_comb
        case (rate)
            3'd0: begin tens = " "; ones = "5"; end
            3'd1: begin tens = " "; ones = "7"; end
            3'd2: begin tens = "1"; ones = "0"; end
            3'd3: begin tens = "1"; ones = "2"; end
            3'd4: begin tens = "1"; ones = "5"; end
            3'd5: begin tens = "2"; ones = "0"; end
            3'd6: begin tens = "3"; ones = "0"; end
            default: begin tens = "1"; ones = "0"; end
        endcase

    logic       panel = 0, drain = 0, vb_d = 0, hb_d = 0, run_d = 0, on = 1;
    logic [3:0] cnt = '0;
    logic [7:0] notice = '0;
    wire  [5:0] firing = btn & mask;
    wire        frame = vblank && !vb_d;
    assign fired = btn & (~mask | {6{on}});
    assign block = panel || drain;

    // ---- panel buttons: act on new presses only, and only with the system menu closed ----
    wire [10:0] pad = {start, down, up, right, left, btn};
    logic [10:0] pad_d = '0;
    wire [10:0] press = pad & ~pad_d;

    logic [9:0] x = '0, y = '0, w = 10'd292, h = 10'd240;
    wire        de = !hblank && !vblank;
    always_ff @(posedge clk) begin
        vb_d <= vblank;  run_d <= running;  pad_d <= pad;
        toggle <= '0;  faster <= 1'b0;  slower <= 1'b0;
        if (firing == 0) begin cnt <= '0; on <= 1'b1; end
        else if (frame) begin
            if (cnt >= period - 4'd1) begin cnt <= '0; on <= 1'b1; end
            else begin
                cnt <= cnt + 4'd1;
                if (cnt + 4'd1 == period >> 1) on <= 1'b0;
            end
        end

        if (panel && focus) begin
            toggle <= press[5:0];
            slower <= press[6] || press[9];
            faster <= press[7] || press[8];
            if (press[10]) begin panel <= 1'b0; drain <= 1'b1; end
        end
        if (drain && pad == 0) drain <= 1'b0;          // Start must be let go before the game gets it
        if (open_req) panel <= 1'b1;

        if (running && !run_d && mask != 0) notice <= 8'd240;
        else if (frame && focus && notice != 0) notice <= notice - 8'd1;

        if (ce_pix) begin
            hb_d <= hblank;
            if (vblank) begin
                if (y != 0) h <= y;
                x <= '0; y <= '0;
            end else if (de) x <= x + 10'd1;
            else if (!hb_d && x != 0) begin w <= x; x <= '0; y <= y + 10'd1; end
        end
    end

    // ---- overlay, stage 1: position in the upright picture ----
    logic [9:0] u = '0, v = '0;
    always_ff @(posedge clk)
        case (upright)
            2'd1:    begin u <= h - 10'd1 - y; v <= x; end
            2'd2:    begin u <= w - 10'd1 - x; v <= h - 10'd1 - y; end
            2'd3:    begin u <= y;             v <= w - 10'd1 - x; end
            default: begin u <= x;             v <= y; end
        endcase

    // ---- stage 2: character cell (12 x 16 screen pixels) ----
    wire       live = !panel && notice == 0 && firing != 0;
    wire [9:0] width  = panel ? 10'd232 : live ? 10'd86 : 10'd232;
    wire [9:0] height = panel ? 10'd140 : 10'd28;
    wire       shown  = panel || notice != 0 || (live && on);
    wire [9:0] cu = (u - 10'd10) >> 1, cv = (v - 10'd8) >> 1;
    logic       box = 0, text_area = 0;
    logic [4:0] col = '0;
    logic [2:0] row = '0, gx = '0, gy = '0;
    always_ff @(posedge clk) begin
        box       <= shown && u >= 10'd4 && v >= 10'd4 && u < width && v < height;
        text_area <= u >= 10'd10 && v >= 10'd8 && cu < 10'd108 && cv < (panel ? 10'd64 : 10'd8);
        col <= 5'(cu / 10'd6);  gx <= 3'(cu % 10'd6);
        row <= 3'(cv >> 3);     gy <= cv[2:0];
    end

    // ---- stage 3: which character, then its pixel ----
    wire star = firing == 0 || on;
    logic [7:0] c;
    always_comb begin
        c = " ";
        if (panel)
            case ({row, col})
                {3'd0, 5'd0}: c = "A";
                {3'd0, 5'd1}: c = "U";
                {3'd0, 5'd2}: c = "T";
                {3'd0, 5'd3}: c = "O";
                {3'd0, 5'd4}: c = "F";
                {3'd0, 5'd5}: c = "I";
                {3'd0, 5'd6}: c = "R";
                {3'd0, 5'd7}: c = "E";
                {3'd0, 5'd9}: c = "S";
                {3'd0, 5'd10}: c = "E";
                {3'd0, 5'd11}: c = "T";
                {3'd0, 5'd12}: c = "U";
                {3'd0, 5'd13}: c = "P";
                {3'd1, 5'd0}: c = "O";
                {3'd1, 5'd1}: c = "N";
                {3'd1, 5'd2}: c = ":";
                {3'd2, 5'd0}: c = "S";
                {3'd2, 5'd1}: c = "P";
                {3'd2, 5'd2}: c = "E";
                {3'd2, 5'd3}: c = "E";
                {3'd2, 5'd4}: c = "D";
                {3'd2, 5'd6}: c = "<";
                {3'd2, 5'd10}: c = "/";
                {3'd2, 5'd11}: c = "S";
                {3'd2, 5'd12}: c = "E";
                {3'd2, 5'd13}: c = "C";
                {3'd2, 5'd15}: c = ">";
                {3'd3, 5'd0}: c = "T";
                {3'd3, 5'd1}: c = "E";
                {3'd3, 5'd2}: c = "S";
                {3'd3, 5'd3}: c = "T";
                {3'd5, 5'd0}: c = "B";
                {3'd5, 5'd1}: c = "U";
                {3'd5, 5'd2}: c = "T";
                {3'd5, 5'd3}: c = "T";
                {3'd5, 5'd4}: c = "O";
                {3'd5, 5'd5}: c = "N";
                {3'd5, 5'd6}: c = ":";
                {3'd5, 5'd8}: c = "O";
                {3'd5, 5'd9}: c = "N";
                {3'd5, 5'd10}: c = "/";
                {3'd5, 5'd11}: c = "O";
                {3'd5, 5'd12}: c = "F";
                {3'd5, 5'd13}: c = "F";
                {3'd6, 5'd0}: c = "L";
                {3'd6, 5'd1}: c = "E";
                {3'd6, 5'd2}: c = "F";
                {3'd6, 5'd3}: c = "T";
                {3'd6, 5'd4}: c = "/";
                {3'd6, 5'd5}: c = "R";
                {3'd6, 5'd6}: c = "I";
                {3'd6, 5'd7}: c = "G";
                {3'd6, 5'd8}: c = "H";
                {3'd6, 5'd9}: c = "T";
                {3'd6, 5'd10}: c = ":";
                {3'd6, 5'd12}: c = "S";
                {3'd6, 5'd13}: c = "P";
                {3'd6, 5'd14}: c = "E";
                {3'd6, 5'd15}: c = "E";
                {3'd6, 5'd16}: c = "D";
                {3'd7, 5'd0}: c = "S";
                {3'd7, 5'd1}: c = "T";
                {3'd7, 5'd2}: c = "A";
                {3'd7, 5'd3}: c = "R";
                {3'd7, 5'd4}: c = "T";
                {3'd7, 5'd5}: c = ":";
                {3'd7, 5'd7}: c = "D";
                {3'd7, 5'd8}: c = "O";
                {3'd7, 5'd9}: c = "N";
                {3'd7, 5'd10}: c = "E";
                {3'd1, 5'd4}: c = mask[0] ? "A" : "-";
                {3'd1, 5'd6}: c = mask[1] ? "B" : "-";
                {3'd1, 5'd8}: c = mask[2] ? "X" : "-";
                {3'd1, 5'd10}: c = mask[3] ? "Y" : "-";
                {3'd1, 5'd12}: c = mask[4] ? "R" : "-";
                {3'd1, 5'd14}: c = mask[5] ? "L" : "-";
                {3'd2, 5'd8}: c = tens;
                {3'd2, 5'd9}: c = ones;
                {3'd3, 5'd5}: c = star ? "*" : " ";
                {3'd3, 5'd7}: c = star ? "*" : " ";
                {3'd3, 5'd9}: c = star ? "*" : " ";
                {3'd3, 5'd11}: c = star ? "*" : " ";
                {3'd3, 5'd13}: c = star ? "*" : " ";
                default: ;
            endcase
        else if (notice != 0)
            case (col)
                5'd0: c = "A";
                5'd1: c = "U";
                5'd2: c = "T";
                5'd3: c = "O";
                5'd4: c = ":";
                5'd6: c = mask[0] ? "A" : " ";
                5'd7: c = mask[1] ? "B" : " ";
                5'd8: c = mask[2] ? "X" : " ";
                5'd9: c = mask[3] ? "Y" : " ";
                5'd10: c = mask[4] ? "R" : " ";
                5'd11: c = mask[5] ? "L" : " ";
                5'd13: c = tens;
                5'd14: c = ones;
                5'd15: c = "/";
                5'd16: c = "S";
                default: ;
            endcase
        else
            case (col)
                5'd0: c = (firing[0] && on) ? "A" : " ";
                5'd1: c = (firing[1] && on) ? "B" : " ";
                5'd2: c = (firing[2] && on) ? "X" : " ";
                5'd3: c = (firing[3] && on) ? "Y" : " ";
                5'd4: c = (firing[4] && on) ? "R" : " ";
                5'd5: c = (firing[5] && on) ? "L" : " ";
                default: ;
            endcase
    end

    function automatic logic [34:0] glyph(input logic [7:0] ch);
        case (ch)
            "A": glyph = 35'b01110100011000111111100011000110001;
            "B": glyph = 35'b11110100011000111110100011000111110;
            "C": glyph = 35'b01110100011000010000100001000101110;
            "D": glyph = 35'b11110100011000110001100011000111110;
            "E": glyph = 35'b11111100001000011110100001000011111;
            "F": glyph = 35'b11111100001000011110100001000010000;
            "G": glyph = 35'b01110100011000010111100011000101110;
            "H": glyph = 35'b10001100011000111111100011000110001;
            "I": glyph = 35'b01110001000010000100001000010001110;
            "L": glyph = 35'b10000100001000010000100001000011111;
            "N": glyph = 35'b10001110011010110011100011000110001;
            "O": glyph = 35'b01110100011000110001100011000101110;
            "P": glyph = 35'b11110100011000111110100001000010000;
            "R": glyph = 35'b11110100011000111110101001001010001;
            "S": glyph = 35'b01111100001000001110000010000111110;
            "T": glyph = 35'b11111001000010000100001000010000100;
            "U": glyph = 35'b10001100011000110001100011000101110;
            "X": glyph = 35'b10001100010101000100010101000110001;
            "Y": glyph = 35'b10001100010101000100001000010000100;
            "0": glyph = 35'b01110100011001110101110011000101110;
            "1": glyph = 35'b00100011000010000100001000010001110;
            "2": glyph = 35'b01110100010000100010001000100011111;
            "3": glyph = 35'b11110000010000101110000010000111110;
            "5": glyph = 35'b11111100001111000001000011000101110;
            "7": glyph = 35'b11111000010001000100010000100001000;
            ":": glyph = 35'b00000001000010000000001000010000000;
            "/": glyph = 35'b00001000010001000100010001000010000;
            "<": glyph = 35'b00010001000100010000010000010000010;
            ">": glyph = 35'b01000001000001000001000100010001000;
            "-": glyph = 35'b00000000000000011111000000000000000;
            "*": glyph = 35'b00000101010111011111011101010100000;
            default: glyph = '0;
        endcase
    endfunction
    wire [34:0] bits = glyph(c);
    logic       lit = 0, box_q = 0;
    always_ff @(posedge clk) begin
        box_q <= box;
        lit   <= text_area && gx < 3'd5 && gy < 3'd7 && bits[6'd34 - 6'(gy) * 6'd5 - 6'(gx)];
    end

    assign out_r = !box_q ? r : lit ? 8'hFF : 8'h00;
    assign out_g = !box_q ? g : lit ? 8'hFF : 8'h00;
    assign out_b = !box_q ? b : lit ? 8'hFF : 8'h00;
endmodule
