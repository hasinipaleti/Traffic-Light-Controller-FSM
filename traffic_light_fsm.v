// ============================================================
// Traffic Light Controller - FSM built from K-map-derived
// flip-flop equations (no case statement anywhere).
//
// State encoding (S1 S0):  RED = 00, GREEN = 01, YELLOW = 10, 11 unused
// Sequence: RED -> GREEN -> YELLOW -> RED -> ...
//
// Next-state truth table (11 = don't care):
//   S1 S0 | D1 D0
//    0  0 |  0  1     (RED    -> GREEN)
//    0  1 |  1  0     (GREEN  -> YELLOW)
//    1  0 |  0  0     (YELLOW -> RED)
//    1  1 |  x  x     (unused)
//
// K-map results:
//   D1 = S0                (1 at 01, don't-care at 11 grouped -> S0)
//   D0 = ~S1 & ~S0         (only 1 at 00; 11 not adjacent, no grouping)
//
// Moore outputs (single minterms):
//   red    = ~S1 & ~S0
//   green  = ~S1 &  S0
//   yellow =  S1 & ~S0
// ============================================================
module traffic_light_fsm (
    input  wire clk,
    input  wire reset,     // synchronous, active high -> RED
    output wire red,
    output wire green,
    output wire yellow
);

    // Plain 2-bit state register
    reg  [1:0] state;      // state[1] = S1, state[0] = S0
    wire       S1 = state[1];
    wire       S0 = state[0];

    // ---- Next-state equations derived from the K-map ----
    wire D1 = S0;
    wire D0 = ~S1 & ~S0;

    // Synchronous reset folded into the D inputs (forces 00 = RED)
    wire D1_in = D1 & ~reset;
    wire D0_in = D0 & ~reset;

    // ---- 2-bit D flip-flop register ----
    always @(posedge clk)
        state <= {D1_in, D0_in};

    // ---- Moore output equations (one minterm each) ----
    assign red    = ~S1 & ~S0;
    assign green  = ~S1 &  S0;
    assign yellow =  S1 & ~S0;

endmodule
