module audio_speed(
    clk,
    clk_div_count,
    speedup,
    speeddown,
    speedreset);

    input clk, speedup, speeddown, speedreset;

    output[31:0] clk_div_count;
    reg [31:0] count = 32'h266;
    assign clk_div_count = count;

    always_ff @(posedge clk) begin            
        case({speedreset,speeddown,speedup}) // {KEY2,KEY1,KEY0}
            3'b100: count <= 32'h266; // 27 000 000 Hz/ 614 ~ 44 000 Hz
            3'b010: count <= (count - 32'd10);
            3'b001: count <= (count + 32'd10);
            default: count <= count;
        endcase
    end
        
endmodule: audio_speed