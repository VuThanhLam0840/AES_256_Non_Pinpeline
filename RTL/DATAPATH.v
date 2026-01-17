
module datapath_aes256(
    input wire [255:0] Khoa,
    input wire [127:0] Plain_text,

    output wire [127:0] Roundkey_out,
    input wire[1:0] Word_Control_0,Word_Control_1,Word_Control_2,Word_Control_3,Word_Control_4,Word_Control_5,Word_Control_6,Word_Control_7,
    input [1:0] Round_Number_ctrl,Rcon_ctrl,
    input wire clk, 
    input [2:0] RoundKey_ctrl,Text_ctrl,
    output [3:0] Round_Number_o,
    output wire last_round,
    output [127:0] Ciphertext,
    output [3:0] Rcon_o,
   // output wire done_1round,
    output [31:0] Word_0,Word_1,Word_2,Word_3,Word_4,Word_5,Word_6,Word_7,
 

   // output [128:0] KhoaOut_o,
    output [31:0] Word_in_0,Word_in_1,Word_in_2,Word_in_3, Word_in_4,Word_in_5,Word_in_6,Word_in_7
);
     reg [3:0] Round_Number = 4'd0;
    wire [3:0] Round_Number_in;

    mux4to1_4 a24(
        .a(Round_Number),
        .b(Round_Number + 4'd1),
        .c(4'd0),
        .d(4'd0),
        .sel(Round_Number_ctrl),
        .out(Round_Number_in)
    );

    reg [31:0] Word [0:7];
    reg [3:0] push_Rcon = 4'd0;
    wire [3:0] Rcon_in;
    mux4to1_4 a25(
        .a(push_Rcon),
        .b(push_Rcon + 4'd1),
        .c(4'd0),
        .d(4'd0),
        .sel(Rcon_ctrl),
        .out(Rcon_in)
    );
    
    wire [31:0] afterRotWord = {Word[7][23:0],Word[7][31:24]};
    wire [7:0] afterSubWord_0 ;
    aes256_sbox a12(.index(afterRotWord[7:0]),.out(afterSubWord_0));
    wire [7:0] afterSubWord_1 ;
    aes256_sbox a13(.index(afterRotWord[15:8]) , .out(afterSubWord_1));
    wire [7:0] afterSubWord_2 ;
    aes256_sbox a14(.index(afterRotWord[23:16]), .out(afterSubWord_2 ));
    wire [7:0] afterSubWord_3 ;
    aes256_sbox a15(.index(afterRotWord[31:24]), .out(afterSubWord_3 ));

    wire [31:0] afterSubWord  ={afterSubWord_3,afterSubWord_2,afterSubWord_1,afterSubWord_0};

    wire [31:0] value_Rcon ;
    aes256_rcon a16(.index(push_Rcon), .out(value_Rcon));
    wire [31:0] after_addRCon = value_Rcon ^ afterSubWord ; //trans[w[now-1]];

    wire [31:0] NewWord0 = after_addRCon ^ Word[0];
    mux4to1_32 a0(
        .a(Word[0]),
        .b(NewWord0), 
        .c(Khoa[255:224]),
        .d(32'd0),
        .sel(Word_Control_0),
        .out(Word_in_0)
    );

    wire [31:0] NewWord1 = Word_in_0 ^ Word[1];
    wire [31:0] NewWord2 = Word_in_1 ^ Word[2];

    wire [31:0] newtmp ;
    aes256_sbox a8(.index(Word_in_3[31:24]), .out(newtmp[31:24]));
    aes256_sbox a9(.index(Word_in_3[23:16]), .out(newtmp[23:16]));
    aes256_sbox a10(.index(Word_in_3[15:8]),.out(newtmp [15:8]));
    aes256_sbox a11(.index(Word_in_3[7:0]), .out(newtmp[7:0]));

    wire [31:0] NewWord3 = Word_in_2 ^ Word[3];

    wire [31:0] NewWord4 = newtmp ^ Word[4] ;
    wire [31:0] NewWord5 = Word_in_4^ Word[5];
    wire [31:0] NewWord6 = Word_in_5 ^ Word[6];
    wire [31:0] NewWord7 = Word_in_6 ^ Word[7];


    mux4to1_32 a1(
        .a(Word[1]),
        .b(NewWord1),
        .c(Khoa[223:192]),
        .d(32'd0),
        .sel(Word_Control_1),
        .out(Word_in_1)
    );
    mux4to1_32 a2(
        .a(Word[2]),
        .b(NewWord2),
        .c(Khoa[191:160]),
        .d(32'd0),
        .sel(Word_Control_2),
        .out(Word_in_2)
    );
    
    mux4to1_32 a3(
        .a(Word[3]),
        .b(NewWord3),
        .c(Khoa[159:128]),
        .d(32'd0),
        .sel(Word_Control_3),
        .out(Word_in_3)
    );

    mux4to1_32 a4(
        .a(Word[4]),
        .b(NewWord4),
        .c(Khoa[127:96]),
        .d(32'd0),
        .sel(Word_Control_4),
        .out(Word_in_4)
    );

    mux4to1_32 a5(
        .a(Word[5]),
        .b(NewWord5),
        .c(Khoa[95:64]),
        .d(32'd0),
        .sel(Word_Control_5),
        .out(Word_in_5)
    );

    mux4to1_32 a6(
        .a(Word[6]),
        .b(NewWord6),
        .c(Khoa[63:32]),
        .d(32'd0),
        .sel(Word_Control_6),
        .out(Word_in_6)
    );

    mux4to1_32 a7(
        .a(Word[7]),
        .b(NewWord7),
        .c(Khoa[31:0]),
        .d(32'd0),
        .sel(Word_Control_7),
        .out(Word_in_7)
    );





    reg [127:0] RoundKey;
    wire [127:0] RoundKey_in,RoundKey_new1,RoundKey_new2;
    assign RoundKey_new1 = {Word[0],Word[1],Word[2],Word[3]};
    assign RoundKey_new2 = {Word[4], Word[5], Word[6], Word[7]};

    mux8to1_128 a19(
        .a(RoundKey),
        .b(RoundKey_new1), // state 5
        .c(RoundKey_new2), // state 9
        .d(Khoa[255:128]) , // Round Initial
        .e(Khoa[127:0]), //Round 1
        .f(128'd0),
        .g(128'd0),
        .h(128'd0),
        .sel(RoundKey_ctrl),
        .out(RoundKey_in)
    );

   

     reg [127:0] Text;
    

    //AddRoundKey
    wire [127:0] after_AddRoundKey = Text ^ RoundKey;

    // SubBytes
    wire [127:0] after_SubBytes;

    SubBytes a23(
        .in(Text),
        .out(after_SubBytes)
    );

    // ShiftRows
    wire [127:0] after_ShiftRows;
    ShiftRows a21(
        .in(after_SubBytes),
        .out(after_ShiftRows)
    );


    //MixColumns
    wire [127:0] after_MixColumns;
    MixColumns a22(
        .in(after_ShiftRows),
        .out(after_MixColumns)
    );

    wire [127:0] after_AddRoundKey2 = after_MixColumns ^ RoundKey;
    wire [127:0] after_AddRoundKey3 = after_ShiftRows ^ RoundKey;
    //nap mix colum vo text khi kha thi

    wire [127:0] Text_in;
    mux8to1_128 a20(
        .a(Text),
        .b(Plain_text), // Round 0
        .c(after_AddRoundKey2), // Round 1-13
        .d(after_AddRoundKey3), // Round 14, last
        .e(after_AddRoundKey), //Round initial
        .f(128'd0),
        .g(128'd0),
        .h(128'd0),
        .sel(Text_ctrl),
        .out(Text_in)
    );

  


  



    always  @(posedge clk) begin
        Word[0] <= Word_in_0;
        Word[1] <= Word_in_1;
        Word[2] <= Word_in_2;
        Word[3] <= Word_in_3;
        Word[4] <= Word_in_4;
        Word[5] <= Word_in_5;
        Word[6] <= Word_in_6;
        Word[7] <= Word_in_7;
        RoundKey <= RoundKey_in;
        Text <= Text_in;
        Round_Number <= Round_Number_in;
        push_Rcon <= Rcon_in;
    end

    assign Word_0 = Word[0];
    assign Word_1 = Word[1];
    assign Word_2 = Word[2];
    assign Word_3 = Word[3];
    assign Word_4 = Word[4];
    assign Word_5 = Word[5];
    assign Word_6 = Word[6];
    assign Word_7 = Word[7];

    assign Round_Number_o = Round_Number;
    assign Ciphertext= Text;
    assign last_round = (Round_Number == 4'd13) ? 1: 0;
    assign Roundkey_out = RoundKey;
    assign  Rcon_o = push_Rcon;

endmodule