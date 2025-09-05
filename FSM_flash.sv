module FSM_flash(
    clk,
    rst,
    read_en,
    read,
    wait_request,
    readdata_valid,
    data_out_flag);

    input clk,rst,read_en,read,wait_request,readdata_valid;

    output data_out_flag;

    reg [3:0] state;

    parameter[3:0] WAIT     = 3'b0000;
    parameter[3:0] ADDR_EN  = 3'b0010;
    parameter[3:0] READ_DATA= 3'b0110;
    parameter[3:0] BUFFER   = 4'b1110;
    parameter[3:0] DATA_OUT = 3'b0001;

    assign data_out_flag = state[0];

    always_ff @(posedge clk)begin

        if(~rst) state <= WAIT;

        else begin
            case(state)
                WAIT:begin
                    if(read_en)     state <= ADDR_EN;
                    else            state <= WAIT;
                end
                ADDR_EN:begin
                    if(read)        state <= READ_DATA;
                    else            state <= ADDR_EN;
                end
                /*BUFFER:begin
                    if(!wait_request) state <= READ_DATA;
                    else            state <= BUFFER;
                end*/
                READ_DATA:begin
                    if(!readdata_valid) state <= DATA_OUT;
                    else            state <= READ_DATA;
                end
                DATA_OUT:           state <= WAIT;
                default:            state <= WAIT;
            endcase
        end
    end



endmodule: FSM_flash

