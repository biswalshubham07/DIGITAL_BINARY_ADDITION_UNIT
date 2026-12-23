(* top *)
module full_adder (
    (* iopad_external_pin *) input  wire a,
    (* iopad_external_pin *) input  wire b,
    (* iopad_external_pin *) input  wire cin,
    (* iopad_external_pin *) output wire sum,
    (* iopad_external_pin *) output wire sum_oe,
    (* iopad_external_pin *) output wire cout,
    (* iopad_external_pin *) output wire cout_oe
);

    // Enable output buffers for the SLG47910 GPIO pads
    assign sum_oe  = 1'b1;
    assign cout_oe = 1'b1;

    // Full Adder combinational logic
    assign sum  = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (a & cin);

endmodule