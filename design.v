module adaptive_lif_neuron #(
    parameter [15:0] BASE_THRESHOLD = 16'd1000,
    parameter [15:0] LEAK_RATE = 16'd10,
    parameter [15:0] THRESHOLD_INC = 16'd20,
    parameter [15:0] THRESHOLD_RECOVERY = 16'd1
)(
    input wire clk,
    input wire rst,
    input wire enable,
    input wire [7:0] input_current,

    output reg spike,
    output reg [15:0] membrane_potential,
    output reg [15:0] adaptive_threshold
);

wire [16:0] integrated_potential;

assign integrated_potential =
    {1'b0, membrane_potential} +
    {9'd0, input_current};

always @(posedge clk) begin

    if (rst) begin
        membrane_potential <= 16'd0;
        adaptive_threshold <= BASE_THRESHOLD;
        spike <= 1'b0;
    end

    else begin

        spike <= 1'b0;

        if (enable) begin

            // Threshold crossing
            if (integrated_potential >=
                {1'b0, adaptive_threshold}) begin

                spike <= 1'b1;
                membrane_potential <= 16'd0;

                // Adaptive threshold increase
                if (adaptive_threshold <
                    (16'hFFFF - THRESHOLD_INC))
                    adaptive_threshold <=
                        adaptive_threshold + THRESHOLD_INC;
                else
                    adaptive_threshold <= 16'hFFFF;

            end

            else begin

                // Membrane leakage
                if (integrated_potential > LEAK_RATE)
                    membrane_potential <=
                        integrated_potential - LEAK_RATE;
                else
                    membrane_potential <= 16'd0;

                // Threshold recovery
                if (adaptive_threshold > BASE_THRESHOLD) begin

                    if ((adaptive_threshold - BASE_THRESHOLD)
                        > THRESHOLD_RECOVERY)
                        adaptive_threshold <=
                            adaptive_threshold -
                            THRESHOLD_RECOVERY;
                    else
                        adaptive_threshold <= BASE_THRESHOLD;

                end

            end
        end
    end
end

endmodule
