namespace terminal_keys_core;

// key_code: 1..127 ascii, 1001=Up, 1002=Down, 1003=Right, 1004=Left
inline fn decode_csi_arrow(b: u8) -> i64 {
    if b == 65 { return 1001; }
    if b == 66 { return 1002; }
    if b == 67 { return 1003; }
    if b == 68 { return 1004; }
    return 0;
}
