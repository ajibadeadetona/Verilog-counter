// tb_counter.v
// Testbench for 4-bit counter
// Exercises reset, enable, and wrap-around behaviour

`timescale 1ns/1ps

module tb_counter;

    // Testbench signals
    reg        clk;
    reg        rst_n;
    reg        en;
    wire [3:0] count;

    // Instantiate the design under test
    counter dut (
        .clk   (clk),
        .rst_n (rst_n),
        .en    (en),
        .count (count)
    );

    // Clock generation: 10ns period -> 100 MHz
    initial clk = 0;
    always #5 clk = ~clk;

    // Test sequence
    initial begin
        // Dump waveforms for GTKWave
        $dumpfile("counter.vcd");
        $dumpvars(0, tb_counter);

        // Initial state
        rst_n = 1'b0;
        en    = 1'b0;

        // Hold reset for a few cycles, then release
        #20;
        rst_n = 1'b1;

        // Enable counting -> should count 0,1,2,3,...
        en = 1'b1;
        #200;

        // Disable counting -> should hold value
        en = 1'b0;
        #50;

        // Re-enable -> should resume counting
        en = 1'b1;
        #100;

        // Apply reset mid-count -> should go back to zero
        rst_n = 1'b0;
        #20;
        rst_n = 1'b1;
        #80;

        $display("Simulation complete");
        $finish;
    end

    // Print every change of inputs or count
    initial begin
        $monitor("Time=%0t  rst_n=%b  en=%b  count=%b (%0d)",
                  $time, rst_n, en, count, count);
    end

endmodule
