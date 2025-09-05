module FSM_address(
    clk,
    rst,
    clk_pulse,
    playpause,
    read_en,
    data_out_flag,
    direction,
    flash_data,
    address,
    read,
    audio_data,
    gen_interrupt);

    input clk,rst;
    input clk_pulse; // enable sent from clock synchronizer (edge detector)
    input playpause;
    input data_out_flag;
    input direction;
    input [31:0] flash_data;

    output [7:0] audio_data;                
    output [22:0] address;
    output read_en; 
    output read;
    output gen_interrupt;

    reg [4:0] state;

            //{data_out_en,read_en,addr_en}
    parameter[4:0] WAIT     = 5'b00000;
    parameter[4:0] READ_FLASH  = 5'b00001;
    parameter[4:0] STORE_EVEN_DATA = 5'b00010;
    parameter[4:0] READ_EVEN_DATA= 5'b10110;
    parameter[4:0] STORE_ODD_DATA = 5'b01000;
    parameter[4:0] READ_ODD_DATA = 5'b11010;
    parameter[4:0] NEXT_ADDRESS = 5'b01100;
    parameter[4:0] DONE = 5'b01110;

    assign read = state[0];
    assign read_en = state[0];
    assign gen_interrupt = state[4];


    always_ff @(posedge clk)begin

        if(~rst) state <= WAIT;

        else begin
            case(state)
                WAIT:           if(playpause) state <= READ_FLASH;

                READ_FLASH:     if(data_out_flag) state <= STORE_EVEN_DATA;

                STORE_EVEN_DATA: if(clk_pulse) state <= READ_EVEN_DATA;

                READ_EVEN_DATA: if(~direction) begin //playing forward first audio sample will be lower half bits
                                    audio_data <= flash_data[15:8];
                                    state <= STORE_ODD_DATA;
                                end
                                else begin
                                    audio_data <= flash_data[31:24]; // playing backward so first audio sample will be upper half
                                    state <= STORE_ODD_DATA;
                                end
                
                STORE_ODD_DATA: if(clk_pulse) state <= READ_ODD_DATA;

                READ_ODD_DATA: if(~direction) begin //playing forward second audio sample will be upper half bits
                                    audio_data <= flash_data[31:24];
                                    state <= NEXT_ADDRESS;
                                end
                                else begin
                                    audio_data <= flash_data[15:8]; // playing backward so second audio sample will be lower half
                                    state <= NEXT_ADDRESS;
                                end
                NEXT_ADDRESS:
                                if (direction) begin // if direction = 1 then playing backwards
                                    if(address == 0)begin
                                        address <= 20'h7FFFF;
                                        state <= DONE;
                                    end
                                    else begin
                                        address <= (address - 23'd1);
                                        state <= DONE;
                                    end
                                end

                                else begin
                                    if (address >= 20'h7FFFF)begin
                                        address <= 0;
                                        state <= DONE;
                                    end
                                    else begin
                                        address <= (address + 23'd1);
                                        state <= DONE;
                                    end
                                end
                DONE: state <= WAIT;
                default: state <= WAIT;
            endcase
        end
    end

endmodule:FSM_address

