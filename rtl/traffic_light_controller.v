//====================================================
// traffic_light_controller.v
// Moore FSM Traffic Light Controller
//====================================================

module traffic_light_controller(

    input clk,
    input reset,

    output reg ns_red,
    output reg ns_yellow,
    output reg ns_green,

    output reg ew_red,
    output reg ew_yellow,
    output reg ew_green

);

wire tick;

clock_divider #(
    .DIVISOR(10)
)
divider_inst
(
    .clk(clk),
    .reset(reset),
    .tick(tick)
);

// FSM States

parameter S0 = 2'b00;
parameter S1 = 2'b01;
parameter S2 = 2'b10;
parameter S3 = 2'b11;

reg [1:0] current_state;
reg [1:0] next_state;

reg [3:0] timer;

localparam GREEN_TIME  = 5;
localparam YELLOW_TIME = 2;

// State Register

always @(posedge clk or posedge reset)
begin
    if(reset)
        current_state <= S0;
    else if(tick)
        current_state <= next_state;
end

// Timer Logic

always @(posedge clk or posedge reset)
begin
    if(reset)
        timer <= 0;
    else if(tick)
    begin
        case(current_state)

            S0:
                if(timer == GREEN_TIME-1)
                    timer <= 0;
                else
                    timer <= timer + 1;

            S1:
                if(timer == YELLOW_TIME-1)
                    timer <= 0;
                else
                    timer <= timer + 1;

            S2:
                if(timer == GREEN_TIME-1)
                    timer <= 0;
                else
                    timer <= timer + 1;

            S3:
                if(timer == YELLOW_TIME-1)
                    timer <= 0;
                else
                    timer <= timer + 1;

        endcase
    end
end

// Next State Logic

always @(*)
begin

    next_state = current_state;

    case(current_state)

        S0:
            if(timer == GREEN_TIME-1)
                next_state = S1;

        S1:
            if(timer == YELLOW_TIME-1)
                next_state = S2;

        S2:
            if(timer == GREEN_TIME-1)
                next_state = S3;

        S3:
            if(timer == YELLOW_TIME-1)
                next_state = S0;

    endcase

end

// Output Logic

always @(*)
begin

    ns_red    = 0;
    ns_yellow = 0;
    ns_green  = 0;

    ew_red    = 0;
    ew_yellow = 0;
    ew_green  = 0;

    case(current_state)

        S0:
        begin
            ns_green = 1;
            ew_red   = 1;
        end

        S1:
        begin
            ns_yellow = 1;
            ew_red    = 1;
        end

        S2:
        begin
            ns_red   = 1;
            ew_green = 1;
        end

        S3:
        begin
            ns_red    = 1;
            ew_yellow = 1;
        end

    endcase

end

endmodule