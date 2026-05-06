`timescale 1ns / 1ps

module tb_theft_detection;

reg clk;
reg rst;
reg [7:0] line_current;
reg [7:0] load_current;

wire theft_flag;
wire [1:0] state;

// Instantiate DUT
theft_detection uut (
    .clk(clk),
    .rst(rst),
    .line_current(line_current),
    .load_current(load_current),
    .theft_flag(theft_flag),
    .state(state)
);

// Clock generation (100 MHz)
always #5 clk = ~clk;

initial begin
    clk = 0;
    rst = 1;
    line_current = 0;
    load_current = 0;

    #10 rst = 0;

    // NORMAL
    line_current = 8'd5;
    load_current = 8'd5;
    #20;

    // THEFT
    line_current = 8'd8;
    load_current = 8'd5;
    #20;

    // BYPASS
    line_current = 8'd6;
    load_current = 8'd0;
    #20;
end

initial begin
    $monitor("Time=%0t line=%d load=%d state=%b theft=%b",
              $time,line_current,load_current,state,theft_flag);
end

endmodule
