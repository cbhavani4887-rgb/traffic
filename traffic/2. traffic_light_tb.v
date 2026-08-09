`timescale 1ns/1ps

module traffic_light_tb;

    reg clk;
    reg rst;

    wire [2:0] ns_light;
    wire [2:0] ew_light;

    traffic_light_controller dut (
        .clk(clk),
        .rst(rst),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );

    // 10 ns clock
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;

        // Reset
        #10;
        rst = 0;

        // Run controller
        #100;

        $finish;
    end

    always @(posedge clk) begin
        #1;
        $display(
            "Time=%0t | NS=%b | EW=%b | State=%0d | Count=%0d",
            $time,
            ns_light,
            ew_light,
            dut.state,
            dut.count
        );
    end

endmodule