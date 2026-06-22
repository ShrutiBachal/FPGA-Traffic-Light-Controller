`timescale 1ns/1ps

module traffic_light_tb;

reg clk;
reg reset;

wire ns_red;
wire ns_yellow;
wire ns_green;

wire ew_red;
wire ew_yellow;
wire ew_green;

// DUT

traffic_light_controller dut
(
    .clk(clk),
    .reset(reset),

    .ns_red(ns_red),
    .ns_yellow(ns_yellow),
    .ns_green(ns_green),

    .ew_red(ew_red),
    .ew_yellow(ew_yellow),
    .ew_green(ew_green)
);

// Clock

initial
begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Reset

initial
begin

    reset = 1;

    #20;

    reset = 0;

    #2500;

    $finish;

end

// Console Monitor

initial
begin

    $display("---------------------------------------------");
    $display("Time   NS(RYG)   EW(RYG)");
    $display("---------------------------------------------");

    $monitor("%0t   %b%b%b   %b%b%b",
             $time,
             ns_red,
             ns_yellow,
             ns_green,
             ew_red,
             ew_yellow,
             ew_green);

end

// GTKWave Dump

initial
begin

    $dumpfile("simulation/waveform.vcd");

    $dumpvars(0, traffic_light_tb);

end

endmodule