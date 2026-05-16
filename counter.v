// counter.v
// 4-bit synchronous counter with active-low reset and enable
// Counts 0 to 15, then wraps around to 0

module counter (
    input  wire        clk,    // clock signal
    input  wire        rst_n,  // active-low synchronous reset
    input  wire        en,     // enable signal
    output reg  [3:0]  count   // 4-bit count output
);

    // Synchronous reset and counter logic
    // Triggered on rising edge of clk
    always @(posedge clk) begin
        if (!rst_n)
            count <= 4'b0000;        // reset to zero
        else if (en)
            count <= count + 1'b1;   // increment when enabled
        // else: hold current value
    end

endmodule
