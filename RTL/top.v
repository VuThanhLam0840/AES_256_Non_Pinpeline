module aes256_top(
    input wire reset,clk,
    input wire start,
    input wire [255:0] key,
    input wire [127:0] plaintext,
    output wire [127:0] ciphertext,
    output wire done,
    output wire [3:0] current_state,
    output wire [3:0] round_number,
    output wire [127:0] Roundkey_out,
    // Tất cả output từ datapath
    output wire last_round_flag,
    output wire [3:0]  Rcon_o,
    // Words output
    output wire [31:0] word_0, word_1, word_2, word_3,
    output wire [31:0] word_4, word_5, word_6, word_7,
    output wire [31:0] word_in_0, word_in_1, word_in_2, word_in_3,
    output wire [31:0] word_in_4, word_in_5, word_in_6, word_in_7,
    
    // Control signals for debug
    output wire [2:0] round_key_ctrl, text_ctrl,
    output wire [1:0] round_number_ctrl,Rcon_ctrl,
    output wire [1:0] word_ctrl_0, word_ctrl_1, word_ctrl_2, word_ctrl_3,
    output wire [1:0] word_ctrl_4, word_ctrl_5, word_ctrl_6, word_ctrl_7
);

    wire [3:0] round_num_out;

    // Controller instance
    CONTROLLER #(
        .STATE_WIDTH(4)
    ) controller_inst (
        .clk(clk),
        .reset(reset),
        .start(start),
        .last_round(last_round_flag),
        .State(current_state),
      
        .RoundKey_ctrl(round_key_ctrl),
        .Text_ctrl(text_ctrl),
        .Round_Number_ctrl(round_number_ctrl),
        .Word_Control_0(word_ctrl_0),
        .Word_Control_1(word_ctrl_1),
        .Word_Control_2(word_ctrl_2),
        .Word_Control_3(word_ctrl_3),
        .Word_Control_4(word_ctrl_4),
        .Word_Control_5(word_ctrl_5),
        .Word_Control_6(word_ctrl_6),
        .Word_Control_7(word_ctrl_7),
        .Rcon_ctrl(Rcon_ctrl)
    );

    // Datapath instance
    datapath_aes256 datapath_inst (
        .clk(clk),
        .Khoa(key),
        .Rcon_ctrl(Rcon_ctrl),
        .Roundkey_out(Roundkey_out),
        .Plain_text(plaintext),
        .Word_Control_0(word_ctrl_0),
        .Word_Control_1(word_ctrl_1),
        .Word_Control_2(word_ctrl_2),
        .Word_Control_3(word_ctrl_3),
        .Word_Control_4(word_ctrl_4),
        .Word_Control_5(word_ctrl_5),
        .Word_Control_6(word_ctrl_6),
        .Word_Control_7(word_ctrl_7),
        . Rcon_o( Rcon_o),
       
        .RoundKey_ctrl(round_key_ctrl),
        .Text_ctrl(text_ctrl),
        .Round_Number_ctrl(round_number_ctrl),
        
        .Round_Number_o(round_num_out),
        .last_round(last_round_flag),
        .Word_0(word_0),
        .Word_1(word_1),
        .Word_2(word_2),
        .Word_3(word_3),
        .Word_4(word_4),
        .Word_5(word_5),
        .Word_6(word_6),
        .Word_7(word_7),
        .Word_in_0(word_in_0),
        .Word_in_1(word_in_1),
        .Word_in_2(word_in_2),
        .Word_in_3(word_in_3),
        .Word_in_4(word_in_4),
        .Word_in_5(word_in_5),
        .Word_in_6(word_in_6),
        .Word_in_7(word_in_7),
        .Ciphertext(ciphertext)
    );

    assign round_number = round_num_out;
    assign done = (current_state == 4'd0) && (round_num_out == 4'd14);

endmodule