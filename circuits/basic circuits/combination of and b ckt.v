module top_module (
    input  x,
    input  y,
    output z
);
    wire z1, z2, z3, z4;

    // Instantiate subcircuits A and B twice each
    A IA1 (.x(x), .y(y), .z(z1));
    B IB1 (.x(x), .y(y), .z(z2));
    A IA2 (.x(x), .y(y), .z(z3));
    B IB2 (.x(x), .y(y), .z(z4));

    // Combine outputs: (IA1 | IB1) ^ (IA2 & IB2)
    assign z = (z1 | z2) ^ (z3 & z4);

endmodule

// Submodule A (from mt2015_q4a)
module A (
    input  x,
    input  y,
    output z
);
    assign z = (x ^ y) & x;
endmodule

// Submodule B (from mt2015_q4b)
module B (
    input  x,
    input  y,
    output z
);
    assign z = ~(x ^ y);
endmodule
