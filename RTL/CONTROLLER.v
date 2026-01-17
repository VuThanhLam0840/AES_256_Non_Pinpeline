module CONTROLLER#(   
    parameter           STATE_WIDTH = 4
)
(
    output reg [3:0] State,
    input wire clk,
    input wire start,reset, last_round,
    output reg [2:0] RoundKey_ctrl,Text_ctrl,
    output reg [1:0] Round_Number_ctrl,Rcon_ctrl,
    output reg [1:0] Word_Control_0,Word_Control_1,Word_Control_2,Word_Control_3,Word_Control_4,Word_Control_5,Word_Control_6,Word_Control_7

);

 localparam IDLE = 4'd10,
            InitialRound = 4'd11,
            Round1 = 4'd12,
            S0 = 4'd0,
            S1 = 4'd1,
            S2 = 4'd2,
            S3 = 4'd3,
            S4 = 4'd4,
            S5 = 4'd5,
            S6 = 4'd6,
            S7 = 4'd7,
            S8 = 4'd8,
            S9 = 4'd9;
reg [STATE_WIDTH-1:0] current_state, next_state;


// Cập nhật trạng thái hiện tại
always @(posedge clk or posedge reset) begin
    if(reset)
        current_state <= IDLE;
    else 
        current_state <= next_state;
end


//Next state
    always @(*) begin
        case(current_state)
            IDLE : next_state = (start) ? InitialRound : IDLE;
            InitialRound : next_state = Round1;
            Round1 : next_state = S0;
            S0 : next_state = S1;
            S1 : next_state = S2;
            S2 : next_state = S3;
            S3 : next_state = S4;
            S4 : next_state = S5;
            S5 : next_state = S6;
            S6 : next_state = (last_round)? IDLE :S7;
            S7 : next_state = S8;
            S8 : next_state = S9;
            S9 : next_state = S0;
            default : next_state = IDLE;
        endcase
    end
 

 //Output logic
    always @(*) begin
        State = current_state;  
        Word_Control_0 = 2'd0;
        Word_Control_1 = 2'd0;
        Word_Control_2 = 2'd0;
        Word_Control_3 = 2'd0;
        Word_Control_4 = 2'd0;
        Word_Control_5 = 2'd0;
        Word_Control_6 = 2'd0;
        Word_Control_7 = 2'd0;
     
        RoundKey_ctrl = 3'd0;
        Round_Number_ctrl = 2'd0;
        Text_ctrl = 3'd0;
        Rcon_ctrl =2'd0;
        case (current_state)
            IDLE: begin
                if(start)
                begin
                    Text_ctrl = 3'd1 ;
                RoundKey_ctrl = 3'd3;
                end

            end

            InitialRound: begin
                Text_ctrl = 3'd4;
                RoundKey_ctrl = 3'd4; // Nap Roundkey cho Round1
            end

            Round1: begin
                Text_ctrl = 3'd2;
            //    Round_Number_ctrl = 2'd1;
              
                Word_Control_0 = 2'd2;
                Word_Control_1 = 2'd2;
                Word_Control_2 = 2'd2;
                Word_Control_3 = 2'd2;
                Word_Control_4 = 2'd2;
                Word_Control_5 = 2'd2;
                Word_Control_6 = 2'd2;
                Word_Control_7 = 2'd2;
            end

            S0: begin
                Word_Control_0 = 2'd1;
            end
            S1 : begin
                Word_Control_1 = 2'd1;
            end
            S2 : begin
                Word_Control_2 = 2'd1;
            end
            S3 :  Word_Control_3 = 2'd1;
            S4 : begin
                Word_Control_4 =2'd1;  
                RoundKey_ctrl = 3'd1;
                Round_Number_ctrl = 2'd1;
            end
            S5 : begin
                Word_Control_5 = 2'd1;
                 if(last_round)
                    Text_ctrl = 3'd3;
                else 
                    Text_ctrl = 3'd2;   
                
            end

            S6 : Word_Control_6 =2'd1;
            S7 : Word_Control_7 = 2'd1;
            S8: begin
                RoundKey_ctrl = 3'd2;
            //    Round_Number_ctrl = 2'd1;
            end
            S9 : begin
                Text_ctrl = 3'd2; // nap text
               
                Round_Number_ctrl = 2'd1;
                Rcon_ctrl = 2'd1;
            end
        endcase
    end 



endmodule