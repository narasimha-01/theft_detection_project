module theft_detection (
    input clk,
    input rst,
    input [7:0] line_current,
    input [7:0] load_current,
    output reg theft_flag,
    output reg [1:0] state
);

// State encoding
localparam IDLE    = 2'b00;
localparam MONITOR = 2'b01;
localparam NORMAL  = 2'b10;
localparam ALERT   = 2'b11;

localparam THRESHOLD = 8'd2;

reg [1:0] next_state;
reg [7:0] diff;

// Absolute difference calculation
always @(*) begin
    if (line_current > load_current)
        diff = line_current - load_current;
    else
        diff = load_current - line_current;
end

// Next state logic
always @(*) begin
    case (state)
        IDLE:    next_state = MONITOR;

        MONITOR: begin
            if (diff > THRESHOLD)
                next_state = ALERT;
            else
                next_state = NORMAL;
        end

        NORMAL:  next_state = MONITOR;
        ALERT:   next_state = MONITOR;

        default: next_state = IDLE;
    endcase
end

// State register
always @(posedge clk or posedge rst) begin
    if (rst)
        state <= IDLE;
    else
        state <= next_state;
end

// Output logic
always @(posedge clk or posedge rst) begin
    if (rst)
        theft_flag <= 0;
    else if (state == ALERT)
        theft_flag <= 1;
    else
        theft_flag <= 0;
end

endmodule
