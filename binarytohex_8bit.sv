module binarytohex_8bit(input [7:0]binary, output [7:0]hex);

logic[3:0] first_half;
logic[3:0] second_half;

assign {hex} = {second_half,first_half};
always_comb begin
    case({binary[3],binary[2],binary[1],binary[0]})
        4'b0000: first_half = 4'h0;
        4'b0001: first_half = 4'h1;
        4'b0010: first_half = 4'h2;
        4'b0011: first_half = 4'h3;
        4'b0100: first_half = 4'h4;
        4'b0101: first_half = 4'h5;
        4'b0110: first_half = 4'h6;
        4'b0111: first_half = 4'h7;
        4'b1000: first_half = 4'h8;
        4'b1001: first_half = 4'h9;
        4'b1010: first_half = 4'hA;
        4'b1011: first_half = 4'hB;
        4'b1100: first_half = 4'hC;
        4'b1101: first_half = 4'hD;
        4'b1110: first_half = 4'hE;
        4'b1111: first_half = 4'hF;
    endcase
end

always_comb begin
    case({binary[7],binary[6],binary[5],binary[4]})
        4'b0000: second_half = 4'h0;
        4'b0001: second_half = 4'h1;
        4'b0010: second_half = 4'h2;
        4'b0011: second_half = 4'h3;
        4'b0100: second_half = 4'h4;
        4'b0101: second_half = 4'h5;
        4'b0110: second_half = 4'h6;
        4'b0111: second_half = 4'h7;
        4'b1000: second_half = 4'h8;
        4'b1001: second_half = 4'h9;
        4'b1010: second_half = 4'hA;
        4'b1011: second_half = 4'hB;
        4'b1100: second_half = 4'hC;
        4'b1101: second_half = 4'hD;
        4'b1110: second_half = 4'hE;
        4'b1111: second_half = 4'hF;
    endcase
end

endmodule: binarytohex_8bit