//====================================================
// clock_divider.v
// Generates a slow tick for FSM timing
//====================================================

module clock_divider #(
    parameter DIVISOR = 10
)(
    input clk,
    input reset,
    output reg tick
);

reg [31:0] counter;

always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        counter <= 0;
        tick <= 0;
    end
    else
    begin
        if(counter == DIVISOR-1)
        begin
            counter <= 0;
            tick <= 1'b1;
        end
        else
        begin
            counter <= counter + 1;
            tick <= 1'b0;
        end
    end
end

endmodule