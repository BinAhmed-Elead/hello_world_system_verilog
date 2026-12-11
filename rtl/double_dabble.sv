module double_dabble #(
    parameter int BIN_WIDTH = 16,
    parameter int DIGITS    = 8
)(
    input  logic [BIN_WIDTH-1:0] binary_in,
    output logic [DIGITS*4-1:0] bcd_out
);

    logic [DIGITS*4-1:0] stage [0:BIN_WIDTH];

    assign stage[0] = '0;

    genvar i, j;

    generate
        for (i = 0; i < BIN_WIDTH; i++) begin : gen_stage
            logic [DIGITS*4-1:0] adjusted;

            for (j = 0; j < DIGITS; j++) begin : gen_digit
                assign adjusted[j*4 +: 4] =
                    (stage[i][j*4 +: 4] > 4)
                    ? stage[i][j*4 +: 4] + 4'd3
                    : stage[i][j*4 +: 4];
            end

            assign stage[i+1] =
                {adjusted[DIGITS*4-2:0], binary_in[BIN_WIDTH-1-i]};
        end
    endgenerate

    assign bcd_out = stage[BIN_WIDTH];

endmodule