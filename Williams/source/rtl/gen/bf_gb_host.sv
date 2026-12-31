// BAZFRAME Game Bub adapter: host commands + file download as a byte stream.
// Host words are little-endian (first file byte in [7:0]). host_mem_done is held off until the
// four bytes are consumed, so no load FIFO is needed.
module bf_gb_host (
    input  logic        clk, reset,
    input  logic [31:0] host_mem_address,
    input  logic        host_mem_enable, host_mem_write,
    input  logic [31:0] host_mem_dataWrite,
    output logic [31:0] host_mem_dataRead,
    output logic        host_mem_done,
    input  logic        host_commandHost_request,
    output logic        host_commandHost_busy, host_commandHost_done, host_commandHost_error,
    output logic        ld_we,
    output logic [24:0] ld_a,
    output logic  [7:0] ld_d,
    input  logic        ld_stall,        // hold the next byte (slow memory write in progress)
    output logic        reg_we,          // menu setting written (host address 0x1000_00xx)
    output logic  [7:0] reg_a,
    output logic [31:0] reg_d,
    output logic        opt_flip,        // per-game Flip screen, kept in <rom>.cfg
    output logic  [5:0] af_mask,         // per-game autofire buttons (A,B,X,Y,R,L), in <rom>.cfg
    output logic  [2:0] af_rate,         // per-game autofire rate (0..6)
    input  logic  [5:0] af_toggle,       // from the autofire panel
    input  logic        af_faster, af_slower,
    output logic        loaded,          // the ROM file has fully arrived
    output logic        running,         // CoreRun
    output logic        focus            // false while the system menu is open
);
    localparam logic [31:0] CMD_P0 = 32'hF000_0000, CMD_P1 = 32'hF000_0004;
    localparam logic [31:0] OPT_MAGIC = 32'h5049_4C46;   // "FLIP": flip-only file from older builds
    localparam logic [15:0] OPT_TAG = 16'hBF02;           // options word: tag, 0, {flip, rate, mask}
    localparam logic [15:0] OPT_TAG1 = 16'hBF01;          // older layout: only Flip (bit 6) is kept

    logic [31:0] p0 = '0, p1 = '0, word = '0;
    logic [24:0] base = '0;
    logic  [2:0] bytes = '0;             // 4..1 = bytes left in word
    logic        setup_done = 0, served = 0, err = 0;

    assign host_commandHost_busy  = 1'b0;
    assign host_commandHost_done  = served && !err;
    assign host_commandHost_error = served && err;

    always_ff @(posedge clk) begin
        ld_we <= 1'b0;
        host_mem_done <= 1'b0;
        reg_we <= 1'b0;
        if (reg_we && reg_a == 8'h34) opt_flip <= ~opt_flip;
        af_mask <= af_mask ^ af_toggle;
        if (af_faster && af_rate < 3'd6) af_rate <= af_rate + 3'd1;
        if (af_slower && af_rate > 3'd0) af_rate <= af_rate - 3'd1;

        if (bytes != 0) begin
            if (!ld_stall && !ld_we) begin
                ld_we <= 1'b1;
                ld_a  <= base + 25'(3'd4 - bytes);
                ld_d  <= word[7:0];
                word  <= {8'h00, word[31:8]};
                bytes <= bytes - 3'd1;
                if (bytes == 3'd1) host_mem_done <= 1'b1;
            end
        end else if (host_mem_enable && !host_mem_done) begin
            if (host_mem_write && host_mem_address[31:28] == 4'h0) begin
                base  <= host_mem_address[24:0];
                word  <= host_mem_dataWrite;
                bytes <= 3'd4;
            end else begin
                host_mem_done <= 1'b1;
                if (host_mem_write) begin
                    if (host_mem_address[31:28] == 4'h1) begin
                        reg_we <= 1'b1; reg_a <= host_mem_address[7:0]; reg_d <= host_mem_dataWrite;
                    end
                    if (host_mem_address == 32'h2000_0000) begin          // options file (0xFF filled when new)
                        opt_flip  <= host_mem_dataWrite == OPT_MAGIC;
                        af_mask <= 6'd0; af_rate <= 3'd2;
                        if (host_mem_dataWrite[31:16] == OPT_TAG1) opt_flip <= host_mem_dataWrite[6];
                        if (host_mem_dataWrite[31:16] == OPT_TAG)
                            {opt_flip, af_rate, af_mask} <= host_mem_dataWrite[9:0];
                    end
                    if (host_mem_address == CMD_P0) p0 <= host_mem_dataWrite;
                    if (host_mem_address == CMD_P1) p1 <= host_mem_dataWrite;
                end else begin
                    host_mem_dataRead <= host_mem_address == CMD_P0 ? p0 :
                                         host_mem_address == CMD_P1 ? p1 :
                                         host_mem_address == 32'h2000_0000 ? {OPT_TAG, 6'd0, opt_flip, af_rate, af_mask} : 32'd0;
                end
            end
        end

        if (!host_commandHost_request) begin
            served <= 1'b0;
        end else if (!served) begin
            served <= 1'b1;
            err    <= 1'b0;
            case (p0[15:0])
                16'h0000: p0 <= !setup_done ? 32'd2 : running ? 32'd4 : 32'd3;  // GetStatus
                16'h0100: running <= 1'b1;
                16'h0101: running <= 1'b0;
                16'h0102: setup_done <= 1'b1;
                16'h0200: focus <= p1[0];
                16'h0300: loaded <= 1'b0;
                16'h0301: loaded <= 1'b1;
                16'h0302: p0 <= 32'd4;                                      // FileReadStart answers with the size (options file)
                16'h0303: ;
                default:  err <= 1'b1;
            endcase
        end

        if (reset) begin
            p0 <= '0; p1 <= '0; bytes <= '0; setup_done <= 0; served <= 0; err <= 0;
            loaded <= 0; running <= 0; focus <= 1; opt_flip <= 0;
            af_mask <= 0; af_rate <= 3'd2;
        end
    end
endmodule
