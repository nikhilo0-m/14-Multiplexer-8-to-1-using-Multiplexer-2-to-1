`timescale 1ns / 1ps

module mux_tb();
    
    reg i0, i1, i2, i3, i4, i5, i6, i7;
    reg s0, s1, s2;
    wire y;
    
    mux_8to1 dut (i0, i1, i2, i3, i4, i5, i6, i7, s0, s1, s2, y);
                               
     initial begin
     
     $monitor ("s2=%b s1=%b s0=%b -> y=%b ", s2, s1, s0, y);
       
       // Input pattern
       i0=0; i1=1; i2=0; i3=1;
       i4=0; i5=1; i6=0; i7=1;   
       
        // Test all select combinations
        {s2, s1, s0} = 3'b000; #10;
        {s2, s1, s0} = 3'b001; #10;
        {s2, s1, s0} = 3'b010; #10;
        {s2, s1, s0} = 3'b011; #10;
        {s2, s1, s0} = 3'b100; #10;
        {s2, s1, s0} = 3'b101; #10;
        {s2, s1, s0} = 3'b110; #10;
        {s2, s1, s0} = 3'b111; #10;
     
     $finish;
   end
endmodule
