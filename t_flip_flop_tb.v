`timescale 1ns / 1ps

module t_flip_flop_tb;

    reg clk;
    reg reset;
    reg T;

    wire Q;
    wire Qbar;

    t_flip_flop DUT (
        .clk(clk),
        .reset(reset),
        .T(T),
        .Q(Q),
        .Qbar(Qbar)
    );

    // Clock generation: 10 ns period
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    initial begin

        $monitor(
            "Time=%0t | Reset=%b | T=%b | Q=%b | Qbar=%b",
            $time, reset, T, Q, Qbar
        );

        // Initial reset
        reset = 1'b1;
        T = 1'b0;

        #10;

        // Release reset
        reset = 1'b0;

        // T = 0: output should remain unchanged
        T = 1'b0;
        #20;

        // T = 1: output should toggle
        T = 1'b1;
        #40;

        // T = 0: output should hold
        T = 1'b0;
        #20;

        // T = 1: output should toggle again
        T = 1'b1;
        #40;

        $display("----------------------------------");
        $display("T Flip-Flop Simulation Completed");
        $display("----------------------------------");

        $finish;
    end

endmodule