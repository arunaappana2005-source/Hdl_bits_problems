module top_module(
    input a,
    input b,
    input c,
    output out  ); 
    assign out=(~b&~c)|(~a&~d)|(b&c&d)|(a&c&d);;
endmodule
