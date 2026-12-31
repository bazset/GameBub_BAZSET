// Vivado version of the Pocket dpram_dc (byte enables, new data on same-port write).
module dpram_dc #(
    parameter init_file = " ", parameter widthad_a = 8, parameter width_a = 8,
    parameter outdata_reg_a = "UNREGISTERED", parameter outdata_reg_b = "UNREGISTERED"
) (
    input  wire [widthad_a-1:0] address_a = '0, address_b = '0,
    input  wire clock_a, clock_b,
    input  wire [width_a-1:0]   data_a = '0, data_b = '0,
    input  wire wren_a = 1'b0, wren_b = 1'b0,
    input  wire [((width_a < 8) ? 1 : (width_a/8))-1:0] byteena_a = '1, byteena_b = '1,
    output wire [width_a-1:0]   q_a, q_b
);
    localparam int BEW = (width_a < 8 || width_a % 8 != 0) ? 1 : width_a / 8;
    localparam int BS  = width_a / BEW;
    (* ram_style = "block" *) reg [width_a-1:0] mem [0:2**widthad_a-1];
    reg [width_a-1:0] qa_r, qb_r, qa_o, qb_o;
    initial if (init_file != " ") $readmemh(init_file, mem);
    wire [BEW-1:0] wa = {BEW{wren_a}} & ((width_a < 8) ? {BEW{1'b1}} : byteena_a[BEW-1:0]);
    wire [BEW-1:0] wb = {BEW{wren_b}} & ((width_a < 8) ? {BEW{1'b1}} : byteena_b[BEW-1:0]);
    integer i, k;
    always @(posedge clock_a)
        for (i = 0; i < BEW; i = i + 1)
            if (wa[i]) begin mem[address_a][i*BS +: BS] <= data_a[i*BS +: BS]; qa_r[i*BS +: BS] <= data_a[i*BS +: BS]; end
            else qa_r[i*BS +: BS] <= mem[address_a][i*BS +: BS];
    always @(posedge clock_b)
        for (k = 0; k < BEW; k = k + 1)
            if (wb[k]) begin mem[address_b][k*BS +: BS] <= data_b[k*BS +: BS]; qb_r[k*BS +: BS] <= data_b[k*BS +: BS]; end
            else qb_r[k*BS +: BS] <= mem[address_b][k*BS +: BS];
    generate
        if (outdata_reg_a == "CLOCK1") begin : oa1 always @(posedge clock_b) qa_o <= qa_r; end
        else begin : oa0 always @(posedge clock_a) qa_o <= qa_r; end
        if (outdata_reg_b == "CLOCK1") begin : ob1 always @(posedge clock_b) qb_o <= qb_r; end
        else begin : ob0 always @(posedge clock_a) qb_o <= qb_r; end
    endgenerate
    assign q_a = (outdata_reg_a != "UNREGISTERED") ? qa_o : qa_r;
    assign q_b = (outdata_reg_b != "UNREGISTERED") ? qb_o : qb_r;
endmodule
