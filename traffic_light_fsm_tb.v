// ============================================================
// Testbench: runs the FSM through 3 full RED-GREEN-YELLOW cycles
// and self-checks the output sequence and one-hot property.
// ============================================================
`timescale 1ns/1ps
module tb_traffic_light_fsm;

    reg  clk = 0;
    reg  reset = 1;
    wire red, green, yellow;

    traffic_light_fsm dut (
        .clk(clk), .reset(reset),
        .red(red), .green(green), .yellow(yellow)
    );

    // 10 ns clock period
    always #5 clk = ~clk;

    // Expected sequence after reset: RED, GREEN, YELLOW, RED, ...
    reg [2:0] expected;   // {red, green, yellow}
    integer   i, errors = 0;

    initial begin
        $dumpfile("traffic_light.vcd");
        $dumpvars(0, tb_traffic_light_fsm);

        $display(" time | reset | red green yellow | state");
        $display("------+-------+------------------+------");

        // Hold reset for 2 clocks
        @(posedge clk); #1;
        @(posedge clk); #1;
        reset = 0;

        // Reset leaves us in RED (00). Check 3 full cycles = 9 states.
        for (i = 0; i < 9; i = i + 1) begin
            // expected output for position i in the cycle
            if      (i % 3 == 0) expected = 3'b100;   // RED
            else if (i % 3 == 1) expected = 3'b010;   // GREEN
            else                 expected = 3'b001;   // YELLOW

            $display("%5t |   %b   |  %b    %b     %b    |  %b%b",
                     $time, reset, red, green, yellow,
                     dut.state[1], dut.state[0]);

            if ({red, green, yellow} !== expected) begin
                $display("  ERROR at %0t: got %b%b%b, expected %b",
                         $time, red, green, yellow, expected);
                errors = errors + 1;
            end
            if ((red + green + yellow) != 1) begin
                $display("  ERROR at %0t: outputs not one-hot", $time);
                errors = errors + 1;
            end

            @(posedge clk); #1;
        end

        // Mid-sequence reset: should jump straight to RED
        reset = 1;
        @(posedge clk); #1;
        reset = 0;
        $display("%5t | after reset -> red=%b green=%b yellow=%b",
                 $time, red, green, yellow);
        if ({red, green, yellow} !== 3'b100) begin
            $display("  ERROR: reset did not return to RED");
            errors = errors + 1;
        end

        if (errors == 0)
            $display("\nPASS: 3 full RED-GREEN-YELLOW cycles correct, outputs one-hot, reset OK.");
        else
            $display("\nFAIL: %0d error(s).", errors);
        $finish;
    end
endmodule
