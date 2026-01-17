
module tb_aes256_top_simple;
    // Inputs
    reg clk;
    reg reset;
    reg start;
    reg [255:0] key;
    reg [127:0] plaintext;
    
    // Outputs
    wire [127:0] Roundkey_out;
        wire [127:0] ciphertext;
    wire done;
    wire [3:0] current_state;
    wire [3:0] round_number;
    wire [3:0]  Rcon_o;
    // Datapath outputs - KHAI BÁO ĐẦY ĐỦ
 
    wire [31:0] word_0, word_1, word_2, word_3;
    wire [31:0] word_4, word_5, word_6, word_7;
    wire [31:0] word_in_0, word_in_1, word_in_2, word_in_3;
    wire [31:0] word_in_4, word_in_5, word_in_6, word_in_7;
    wire last_round_flag;
    wire [2:0] round_key_ctrl, text_ctrl;
    // Control signals - KHAI BÁO ĐẦY ĐỦ
    wire [1:0] round_number_ctrl;
    wire [1:0] word_ctrl_0, word_ctrl_1, word_ctrl_2, word_ctrl_3;
    wire [1:0] word_ctrl_4, word_ctrl_5, word_ctrl_6, word_ctrl_7;
    
    // Clock generation
    always #5 clk = ~clk;
    
    // Instantiate UUT - KẾT NỐI ĐẦY ĐỦ TẤT CẢ OUTPUT
    aes256_top uut (
        .clk(clk),
        .reset(reset),
        .start(start),
        .key(key),
        .plaintext(plaintext),
        .ciphertext(ciphertext),
        .done(done),
        .current_state(current_state),
        .round_number(round_number),
        .Roundkey_out(Roundkey_out),
        // Kết nối ĐẦY ĐỦ tất cả output
      
        .word_0(word_0),
        .word_1(word_1),
        .word_2(word_2),
        .word_3(word_3),
        .word_4(word_4),
        .word_5(word_5),
        .word_6(word_6),
        .word_7(word_7),
        .word_in_0(word_in_0),
        .word_in_1(word_in_1),
        .word_in_2(word_in_2),
        .word_in_3(word_in_3),
        .word_in_4(word_in_4),
        .word_in_5(word_in_5),
        .word_in_6(word_in_6),
        .word_in_7(word_in_7),
        .last_round_flag(last_round_flag),
       . Rcon_o( Rcon_o),
        .round_key_ctrl(round_key_ctrl),
        .text_ctrl(text_ctrl),
        .round_number_ctrl(round_number_ctrl),
        .word_ctrl_0(word_ctrl_0),
        .word_ctrl_1(word_ctrl_1),
        .word_ctrl_2(word_ctrl_2),
        .word_ctrl_3(word_ctrl_3),
        .word_ctrl_4(word_ctrl_4),
        .word_ctrl_5(word_ctrl_5),
        .word_ctrl_6(word_ctrl_6),
        .word_ctrl_7(word_ctrl_7)
    );
    initial begin
        // Initialize
        clk = 0;
        reset = 1;
        start = 0;
        key = 256'h000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f;
        plaintext = 128'h00112233445566778899aabbccddeeff;
        
        $display("Starting AES-256 Test...");
        
        // Release reset
        #20 reset = 0;
        #20;
        
        // Start encryption
        $display("Starting encryption...");
        start = 1;
        #10 start = 0;
        
        // Wait for completion
        wait(done);
        
        $display("Encryption completed!");
        $display("Ciphertext: %h", ciphertext);
        
        #100;
        $finish;
    end
    
endmodule