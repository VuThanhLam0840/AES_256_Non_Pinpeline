module SubBytes(
    input wire [127:0] in,
    output wire [127:0] out
);
     wire [7:0] after_SBox [0:15];
    aes256_sbox a0(
        .index(in[127:120]),
        .out(after_SBox[0])
    );

    aes256_sbox a1(
        .index(in[119: 112]),
        .out(after_SBox[1])
    );
    aes256_sbox a2(
    .index(in[111:104]),
    .out(after_SBox[2])
    );

    aes256_sbox a3(
        .index(in[103:96]),
        .out(after_SBox[3])
    );

    aes256_sbox a4(
        .index(in[95:88]),
        .out(after_SBox[4])
    );

    aes256_sbox a5(
        .index(in[87:80]),
        .out(after_SBox[5])
    );

    aes256_sbox a6(
        .index(in[79:72]),
        .out(after_SBox[6])
    );

    aes256_sbox a7(
        .index(in[71:64]),
        .out(after_SBox[7])
    );

    aes256_sbox a8(
        .index(in[63:56]),
        .out(after_SBox[8])
    );

    aes256_sbox a9(
        .index(in[55:48]),
        .out(after_SBox[9])
    );

    aes256_sbox a10(
        .index(in[47:40]),
        .out(after_SBox[10])
    );

    aes256_sbox a11(
        .index(in[39:32]),
        .out(after_SBox[11])
    );

    aes256_sbox a12(
        .index(in[31:24]),
        .out(after_SBox[12])
    );

    aes256_sbox a13(
        .index(in[23:16]),
        .out(after_SBox[13])
    );

    aes256_sbox a14(
        .index(in[15:8]),
        .out(after_SBox[14])
    );

    aes256_sbox a15(
        .index(in[7:0]),
        .out(after_SBox[15])
    );

    assign out = {after_SBox[0],after_SBox[1],after_SBox[2], after_SBox[3],after_SBox[4],after_SBox[5],after_SBox[6],after_SBox[7],
    after_SBox[8],after_SBox[9],after_SBox[10],after_SBox[11],after_SBox[12],after_SBox[13],after_SBox[14],after_SBox[15]};
    
endmodule