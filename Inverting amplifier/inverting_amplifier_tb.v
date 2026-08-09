//======================================================
// Testbench for Inverting Amplifier
//======================================================

`timescale 1ns/1ps

module inverting_amplifier_tb;

    real Vin;
    wire real Vout;

    // Instantiate Inverting Amplifier
    inverting_amplifier #(
        .RIN(10000.0),
        .RF(20000.0)
    ) uut (
        .Vin(Vin),
        .Vout(Vout)
    );

    initial begin

        $display("==============================================");
        $display("       INVERTING AMPLIFIER SIMULATION");
        $display("==============================================");
        $display("Rin = 10 kOhm");
        $display("Rf  = 20 kOhm");
        $display("Gain = -Rf/Rin = -2");
        $display("----------------------------------------------");

        // Test Case 1
        Vin = 0.0;
        #10;
        $display("Time=%0t | Vin=%0.2f V | Vout=%0.2f V",
                 $time, Vin, Vout);

        // Test Case 2
        Vin = 0.5;
        #10;
        $display("Time=%0t | Vin=%0.2f V | Vout=%0.2f V",
                 $time, Vin, Vout);

        // Test Case 3
        Vin = 1.0;
        #10;
        $display("Time=%0t | Vin=%0.2f V | Vout=%0.2f V",
                 $time, Vin, Vout);

        // Test Case 4
        Vin = -1.0;
        #10;
        $display("Time=%0t | Vin=%0.2f V | Vout=%0.2f V",
                 $time, Vin, Vout);

        // Test Case 5
        Vin = 2.0;
        #10;
        $display("Time=%0t | Vin=%0.2f V | Vout=%0.2f V",
                 $time, Vin, Vout);

        $display("----------------------------------------------");
        $display("Simulation Completed Successfully");
        $display("==============================================");

        $finish;
    end

endmodule