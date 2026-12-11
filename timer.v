`timescale 1ns / 1ps

// Timer: Mod-60 downcounter with synchronous load
module timer (
    input clk,
    input rst,
    input en,               // Enables or Disables clock
    input load,             // If load=1, load the counter with "load_value"
    input [5:0] load_value, // Value to load into counter register
    output [5:0] state      // 6-bits to represent the highest number 59
);
    wire [5:0] dec_state;
    wire [5:0] next_count;
    wire [5:0] en_mux_out;
    wire [5:0] d;

    // Bit-toggle combinational decrement logic (state - 1)
    assign dec_state[0] = ~state[0];
    assign dec_state[1] = state[1] ^ ~state[0];
    assign dec_state[2] = state[2] ^ (~state[0] & ~state[1]);
    assign dec_state[3] = state[3] ^ (~state[0] & ~state[1] & ~state[2]);
    assign dec_state[4] = state[4] ^ (~state[0] & ~state[1] & ~state[2] & ~state[3]);
    assign dec_state[5] = state[5] ^ (~state[0] & ~state[1] & ~state[2] & ~state[3] & ~state[4]);

    // Stop at 0 once countdown finishes (no wrap-around)
    assign next_count = (state == 6'd0) ? 6'd0 : dec_state;

    // First mux (en): decrement when en = 1, hold when en = 0
    assign en_mux_out = en ? next_count : state;

    // Second mux (load): synchronous load overrides en when load = 1
    assign d = load ? load_value : en_mux_out;

    // 6-bit state register using D-FFs with asynchronous reset
    dff dff0 (.d(d[0]), .clk(clk), .rst(rst), .q(state[0]));
    dff dff1 (.d(d[1]), .clk(clk), .rst(rst), .q(state[1]));
    dff dff2 (.d(d[2]), .clk(clk), .rst(rst), .q(state[2]));
    dff dff3 (.d(d[3]), .clk(clk), .rst(rst), .q(state[3]));
    dff dff4 (.d(d[4]), .clk(clk), .rst(rst), .q(state[4]));
    dff dff5 (.d(d[5]), .clk(clk), .rst(rst), .q(state[5]));

endmodule