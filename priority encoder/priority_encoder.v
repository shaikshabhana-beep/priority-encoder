module priority_encoder (
    input  D3,
    input  D2,
    input  D1,
    input  D0,
    output reg Y1,
    output reg Y0,
    output reg V
);

always @(*) begin
    if (D3) begin
        Y1 = 1'b1;
        Y0 = 1'b1;
        V  = 1'b1;
    end
    else if (D2) begin
        Y1 = 1'b1;
        Y0 = 1'b0;
        V  = 1'b1;
    end
    else if (D1) begin
        Y1 = 1'b0;
        Y0 = 1'b1;
        V  = 1'b1;
    end
    else if (D0) begin
        Y1 = 1'b0;
        Y0 = 1'b0;
        V  = 1'b1;
    end
    else begin
        Y1 = 1'b0;
        Y0 = 1'b0;
        V  = 1'b0;
    end
end

endmodule