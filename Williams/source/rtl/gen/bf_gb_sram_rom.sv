// BAZFRAME Game Bub adapter: program ROM in the 256K x 16 asynchronous SRAM.
// Loaded byte by byte (even byte in [7:0]), read as a byte port with a miss flag.
// Timing assumes clk <= 50 MHz.
module bf_gb_sram_rom (
    input  logic        clk,
    input  logic        wr,              // one byte, addresses ascending
    input  logic [18:0] wr_a,
    input  logic  [7:0] wr_d,
    output logic        stall,
    input  logic [18:0] rd_a,
    output logic  [7:0] rd_q,
    output logic        rd_miss,
    output logic        sram_ceN, sram_weN, sram_oeN,
    output logic  [1:0] sram_writeMaskN,
    output logic [17:0] sram_address,
    input  logic [15:0] sram_dataIn,
    output logic [15:0] sram_dataOut,
    output logic        sram_dataDir
);
    logic  [1:0] ws = '0;                // write phase
    logic  [7:0] low = '0;
    logic  [1:0] age = '0;
    logic [15:0] line = '0;
    logic [17:0] tag = '0;
    logic        q_ok = 0;
    logic [18:0] q_a = '0;

    wire start = wr && wr_a[0] && ws == 0;
    assign stall = start || ws != 0;
    assign sram_ceN = 1'b0;
    assign sram_writeMaskN = 2'b00;

    always_ff @(posedge clk) begin
        if (wr && !wr_a[0]) low <= wr_d;

        if (start) begin                 // phase 1: address and data out, WE still high
            ws <= 2'd1;
            sram_address <= wr_a[18:1];
            sram_dataOut <= {wr_d, low};
            sram_dataDir <= 1'b1;
            sram_oeN <= 1'b1;
            sram_weN <= 1'b1;
            age <= 0;
        end else if (ws == 2'd1) begin
            ws <= 2'd2; sram_weN <= 1'b0;
        end else if (ws == 2'd2) begin
            ws <= 2'd3; sram_weN <= 1'b1;  // data held one more cycle
        end else if (ws == 2'd3) begin
            ws <= 2'd0; sram_dataDir <= 1'b0; sram_oeN <= 1'b0; age <= 0;
        end else begin
            sram_weN <= 1'b1; sram_dataDir <= 1'b0; sram_oeN <= 1'b0;
            if (sram_address != rd_a[18:1] || sram_oeN) begin
                sram_address <= rd_a[18:1]; age <= 0;
            end else if (age != 2'd2) begin
                age <= age + 2'd1;
                if (age == 2'd1) begin line <= sram_dataIn; tag <= sram_address; end
            end
        end

        rd_q <= rd_a[0] ? line[15:8] : line[7:0];
        q_ok <= age == 2'd2 && tag == rd_a[18:1] && ws == 0;
        q_a  <= rd_a;
    end
    assign rd_miss = !(q_ok && q_a == rd_a);
endmodule
