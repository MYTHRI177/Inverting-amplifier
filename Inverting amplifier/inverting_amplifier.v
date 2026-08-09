//======================================================
// Inverting Amplifier - Behavioral Verilog Model
//======================================================

`timescale 1ns/1ps

module inverting_amplifier #(
    parameter real RIN = 10000.0,
    parameter real RF  = 20000.0
)(
    input  real Vin,
    output real Vout
);

    real Gain;

    initial begin
        Gain = -(RF / RIN);
    end

    always @(*) begin
        Vout = Gain * Vin;
    end

endmodule