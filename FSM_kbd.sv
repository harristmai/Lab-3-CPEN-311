module FSM_kbd(
    clk,
    rst,
    kbd,
    playpause,
    direction,
    );

    input clk, rst;
    input [7:0] kbd;
    output playpause, direction;

    parameter play = 8'h45; //E to start song
    parameter pause= 8'h44; //D to pause song
    parameter fwd  = 8'h46; //F to play in forward direction
    parameter bck  = 8'h42; //B to play in backwards direction
    //parameter rsrt = 8'h52; //R to restart song
	parameter character_lowercase_b =8'h62;
	parameter character_lowercase_d =8'h64; 
	parameter character_lowercase_e =8'h65;
	parameter character_lowercase_f =8'h66;

    reg[2:0] state;
                //{   ,direction,playpause}
    parameter IDLE     = 3'b100;
    parameter FWD_PLAY = 3'b001; //Playing forwards
    parameter BCK_PLAY = 3'b011; //Playing backwards
    parameter FWD_PAUSE= 3'b000;
    parameter BCK_PAUSE= 3'b010;
    //parameter RSRT_FWD = 3'b101; //Restart song at beginning to end
    //parameter RSRT_BCK = 3'b111; //Restart song end to beginning

    assign playpause = state[0];
    assign direction = state[1];

    always_ff @(posedge clk)begin
        case(state)
            IDLE:
                if(kbd == play || kbd == character_lowercase_e) state <= FWD_PLAY;
                else if (kbd == bck || kbd == character_lowercase_b) state <= BCK_PLAY;
                else if (kbd == fwd || kbd == character_lowercase_f)    state <= FWD_PLAY;
                else state <= IDLE;
            FWD_PLAY:
                if      (kbd == pause || kbd == character_lowercase_d)  state <= FWD_PAUSE;
                else if (kbd == bck || kbd == character_lowercase_b)    state <= BCK_PLAY;
                //else if (kbd == rsrt)   state <= RSRT_FWD;
                else                    state <= FWD_PLAY;
            BCK_PLAY:
                if      (kbd == pause || kbd == character_lowercase_d)  state <= BCK_PAUSE;
                else if (kbd == fwd || kbd == character_lowercase_f)    state <= FWD_PLAY;
                //else if (kbd == rsrt)   state <= RSRT_BCK;
                else                    state <= BCK_PLAY;
            FWD_PAUSE:
                if      (kbd == play || kbd == character_lowercase_e)   state <= FWD_PLAY;
                //else if (kbd == rsrt)   state <= RSRT_FWD;
                else if (kbd == bck || kbd == character_lowercase_b)    state <= BCK_PAUSE;
                else                    state <= FWD_PAUSE; 
            BCK_PAUSE:
                if      (kbd == play || kbd == character_lowercase_e)   state <= BCK_PLAY;
                //else if (kbd == rsrt)   state <= RSRT_BCK;
                else if (kbd == fwd || kbd == character_lowercase_f)    state <= FWD_PAUSE;
                else                    state <= BCK_PAUSE; 
                default: state <= IDLE;
        endcase
    end
endmodule: FSM_kbd