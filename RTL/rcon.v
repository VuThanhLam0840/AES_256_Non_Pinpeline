module aes256_rcon(
    input  wire [3:0]  index,    // Round selection (0-13)
    output wire [31:0] out     // Round constant output
);

    wire [31:0] rcon_data [0:6];
    
    // Round constants for AES-256
    // Each round constant is multiplied by 2 in GF(2^8)
    // When overflow occurs, XOR with 0x1B
    assign rcon_data[0]  = 32'h0100_0000;  // 2^0
    assign rcon_data[1]  = 32'h0200_0000;  // 2^1
    assign rcon_data[2]  = 32'h0400_0000;  // 2^2
    assign rcon_data[3]  = 32'h0800_0000;  // 2^3
    assign rcon_data[4]  = 32'h1000_0000;  // 2^4
    assign rcon_data[5]  = 32'h2000_0000;  // 2^5
    assign rcon_data[6]  = 32'h4000_0000;  // 2^6
  /* assign rcon_data[7]  = 32'h8000_0000;  // 2^7
    assign rcon_data[8]  = 32'h1b00_0000;  // 2^8 XOR 0x1B (overflow)
    assign rcon_data[9]  = 32'h3600_0000;  // (0x1B * 2) = 0x36
    assign rcon_data[10] = 32'h6c00_0000;  // (0x36 * 2) = 0x6C
    assign rcon_data[11] = 32'hd800_0000;  // (0x6C * 2) = 0xD8
    assign rcon_data[12] = 32'hab00_0000;  // (0xD8 * 2) XOR 0x1B = 0xAB
    assign rcon_data[13] = 32'h4e00_0000;  // (0xAB * 2) XOR 0x1B = 0x4E (Round 14) */
    
    // Select output based on input
    assign out = (index < 4'd14) ? rcon_data[index] : rcon_data[6];

endmodule