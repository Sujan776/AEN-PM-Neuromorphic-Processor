
module neuromorphic_core (
    input wire clk,
    input wire rst,
    input wire enable,

    input wire [7:0] vibration_input,
    input wire [7:0] temperature_input,
    input wire [7:0] pressure_input,
    input wire [7:0] acoustic_input,

    output wire [3:0] neuron_spikes,
    output reg [1:0] anomaly_status
);

// Individual neuron spike signals
wire spike_vibration;
wire spike_temperature;
wire spike_pressure;
wire spike_acoustic;

// Temporal aggregation registers
reg [3:0] window_counter;
reg [5:0] event_count;

// Number of spikes detected in the current clock cycle
wire [2:0] current_events;

assign current_events =
    {2'b00, spike_vibration} +
    {2'b00, spike_temperature} +
    {2'b00, spike_pressure} +
    {2'b00, spike_acoustic};

// --------------------------------------------------
// Four parallel adaptive LIF neurons
// --------------------------------------------------

adaptive_lif_neuron N1 (
    .clk(clk),
    .rst(rst),
    .enable(enable),
    .input_current(vibration_input),
    .spike(spike_vibration),
    .membrane_potential(),
    .adaptive_threshold()
);

adaptive_lif_neuron N2 (
    .clk(clk),
    .rst(rst),
    .enable(enable),
    .input_current(temperature_input),
    .spike(spike_temperature),
    .membrane_potential(),
    .adaptive_threshold()
);

adaptive_lif_neuron N3 (
    .clk(clk),
    .rst(rst),
    .enable(enable),
    .input_current(pressure_input),
    .spike(spike_pressure),
    .membrane_potential(),
    .adaptive_threshold()
);

adaptive_lif_neuron N4 (
    .clk(clk),
    .rst(rst),
    .enable(enable),
    .input_current(acoustic_input),
    .spike(spike_acoustic),
    .membrane_potential(),
    .adaptive_threshold()
);

// --------------------------------------------------
// Neuron spike output mapping
// [3] Acoustic
// [2] Pressure
// [1] Temperature
// [0] Vibration
// --------------------------------------------------

assign neuron_spikes = {
    spike_acoustic,
    spike_pressure,
    spike_temperature,
    spike_vibration
};

// --------------------------------------------------
// Temporal event aggregation
// Eight-cycle classification window
// --------------------------------------------------

always @(posedge clk) begin

    if (rst) begin
        window_counter <= 4'd0;
        event_count <= 6'd0;
        anomaly_status <= 2'b00;
    end

    else if (enable) begin

        if (window_counter == 4'd7) begin

            // Include the current cycle's spike events
            if ((event_count + current_events) >= 6'd4)
                anomaly_status <= 2'b10;  // CRITICAL

            else if ((event_count + current_events) >= 6'd2)
                anomaly_status <= 2'b01;  // WARNING

            else
                anomaly_status <= 2'b00;  // NORMAL

            // Start a new aggregation window
            window_counter <= 4'd0;
            event_count <= 6'd0;

        end

        else begin

            window_counter <= window_counter + 1'b1;

            // Accumulate events without overflow
            event_count <= event_count + current_events;

        end
    end
end

endmodule
