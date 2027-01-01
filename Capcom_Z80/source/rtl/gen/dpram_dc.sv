// BAZFRAME Game Bub adapter: Xilinx-inferrable replacement for the MiSTer dpram_dc.
// True dual port, two clocks, new data on same-port read during write. No byte enables
// (no instance in the Williams sources uses them). Unconnected inputs are tied low by the tools.
module dpram_dc #(
    parameter init_file     = " ",
    parameter widthad_a     = 8,
    parameter width_a       = 8,
    parameter outdata_reg_a = "UNREGISTERED",
    parameter outdata_reg_b = "UNREGISTERED"
) (
    input  wire [widthad_a-1:0] address_a, address_b,
    input  wire                 clock_a, clock_b,
    input  wire [width_a-1:0]   data_a, data_b,
    input  wire                 wren_a, wren_b,
    input  wire [((width_a < 8) ? 1 : (width_a/8))-1:0] byteena_a, byteena_b,
    output wire [width_a-1:0]   q_a, q_b
);
    (* ram_style = "block" *) reg [width_a-1:0] mem [0:2**widthad_a-1];
    reg [width_a-1:0] qa_r, qb_r, qa_o, qb_o;

    initial if (init_file != " ") $readmemh(init_file, mem);

    always @(posedge clock_a) begin
        if (wren_a) begin
            if (width_a < 8) mem[address_a] <= data_a;
            else for (int i = 0; i < width_a/8; i++) if (byteena_a[i]) mem[address_a][i*8 +: 8] <= data_a[i*8 +: 8];
        end
        qa_r <= (width_a < 8 && wren_a) ? data_a : mem[address_a];
    end
    always @(posedge clock_b) begin
        if (wren_b) begin mem[address_b] <= data_b; qb_r <= data_b; end
        else qb_r <= mem[address_b];
    end

    generate
        if (outdata_reg_a == "CLOCK1") begin : oa1 always @(posedge clock_b) qa_o <= qa_r; end
        else begin : oa0 always @(posedge clock_a) qa_o <= qa_r; end
        if (outdata_reg_b == "CLOCK1") begin : ob1 always @(posedge clock_b) qb_o <= qb_r; end
        else begin : ob0 always @(posedge clock_a) qb_o <= qb_r; end
    endgenerate

    assign q_a = (outdata_reg_a != "UNREGISTERED") ? qa_o : qa_r;
    assign q_b = (outdata_reg_b != "UNREGISTERED") ? qb_o : qb_r;
endmodule
