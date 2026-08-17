`timescale 1ns/1ps

module priority_encoder_tb;

reg D3, D2, D1, D0;
wire Y1, Y0, V;

priority_encoder uut (
    .D3(D3),
    .D2(D2),
    .D1(D1),
    .D0(D0),
    .Y1(Y1),
    .Y0(Y0),
    .V(V)
);

initial begin

    $monitor("Time=%0t | D3D2D1D0=%b%b%b%b | Y1Y0=%b%b | V=%b",
             $time, D3, D2, D1, D0, Y1, Y0, V);

    D3=0; D2=0; D1=0; D0=0;
    #10;

    D3=0; D2=0; D1=0; D0=1;
    #10;

    D3=0; D2=0; D1=1; D0=0;
    #10;

    D3=0; D2=1; D1=0; D0=0;
    #10;

    D3=1; D2=0; D1=0; D0=0;
    #10;

    // Multiple inputs HIGH
    // D3 has the highest priority
    D3=1; D2=1; D1=1; D0=1;
    #10;

    D3=0; D2=1; D1=1; D0=1;
    #10;

    $finish;
end

endmodule