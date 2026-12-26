module tsc_1_tb;
reg x,clk,clear;
wire [1:0]hwy;
wire[1:0]cntry;
tsc_1 dut (
        .x     (x),
        .clk   (clk),
        .clear (clear),
        .hwy   (hwy),
        .cntry (cntry)
        );
 initial begin
        clk = 0;

        forever #50 clk = ~clk;
    end
    
  initial begin

        // Initial condition
        clear = 1;
        x     = 0;

        // Reset for 200 ns
        #200;

        // Release reset
        clear = 0;

        // Vehicle waiting
        x = 1;

        // Run FSM
        #30000;

        // Vehicle leaves
        x = 0;

        // Observe
        #5000;

        // Vehicle comes again
        x = 1;

        // Run again
        #30000;

        $finish;

    end


    // Monitor
    initial begin

        $monitor("TIME=%0t | clear=%b | x=%b | state=%b | count=%0d | hwy=%b | cntry=%b",
                 $time, clear, x, dut.state, dut.count, hwy, cntry);

    end
endmodule