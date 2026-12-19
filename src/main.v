module main (
    input wire switch1,
    input wire switch2,

    output wire red_led,
    output wire green_led,

    output wire red_led_oe,
    output wire green_led_oe
);

    // XOR output: Red LED
    assign red_led = switch1 ^ switch2;

    // XNOR output: Green LED
    assign green_led = ~(switch1 ^ switch2);

    // Enable both LED outputs
    assign red_led_oe = 1'b1;
    assign green_led_oe = 1'b1;

endmodule