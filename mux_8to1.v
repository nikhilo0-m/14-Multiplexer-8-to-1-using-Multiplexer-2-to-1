`timescale 1ns / 1ps

module mux_8to1(
    input i0, i1, i2, i3, i4, i5, i6, i7,
    input s0, s1, s2,
    output y
    );
    
    wire w1, w2, w3, w4;
    wire w5, w6;
    
    mux_2to1 M0 (i0, i1, s0, w1);
    mux_2to1 M1 (i2, i3, s0, w2);
    mux_2to1 M2 (i4, i5, s0, w3);
    mux_2to1 M3 (i6, i7, s0, w4);
    
    mux_2to1 M4 (w1, w2, s1, w5);
    mux_2to1 M5 (w3, w4, s1, w6);
    
    mux_2to1 M6 (w5, w6, s2, y);

endmodule
