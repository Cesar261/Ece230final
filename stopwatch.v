`timescale 1ns / 1ps

// StopWatch: Modulo-60 Counter
module stopwatch (
    input clk,
    input rst,
    input en,
    output [5:0] state     // 6-bits to represent the highest number 59
);
    wire [5:0] next_count;
    wire [5:0] d;

    // Wrap from 59 back to 0; otherwise increment by 1
    assign next_count = (state >= 6'd59) ? 6'd0 : (state + 6'd1);

    // Hold current state when en = 0, advance when en = 1
    assign d = en ? next_count : state;

    // 6-bit state register using D-FFs with asynchronous reset
    dff dff0 (.d(d[0]), .clk(clk), .rst(rst), .q(state[0]));
    dff dff1 (.d(d[1]), .clk(clk), .rst(rst), .q(state[1]));
    dff dff2 (.d(d[2]), .clk(clk), .rst(rst), .q(state[2]));
    dff dff3 (.d(d[3]), .clk(clk), .rst(rst), .q(state[3]));
    dff dff4 (.d(d[4]), .clk(clk), .rst(rst), .q(state[4]));
    dff dff5 (.d(d[5]), .clk(clk), .rst(rst), .q(state[5]));

endmodule