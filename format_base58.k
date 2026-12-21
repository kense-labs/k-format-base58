namespace format_base58;
import std;

let B58_LUT:   i8[256] = [-1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 0, 1, 2, 3, 4, 5, 6, 7, 8, -1, -1, -1, -1, -1, -1, -1, 9, 10, 11, 12, 13, 14, 15, 16, -1, 17, 18, 19, 20, 21, -1, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, -1, -1, -1, -1, -1, -1, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, -1, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1];
let B58_CHARS: u8[58]  = [49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 74, 75, 76, 77, 78, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122];

inline fn base58_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid base58 character"; }
    return "digit budget exceeded";
}

inline fn alphabet() -> const u8[:] {
    return "123456789ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz";
}

inline fn encoded_max_len(src_len: i64) -> i64 {
    if src_len <= 0 { return 0; }
    return (src_len * 138) / 100 + 1;
}

inline fn decoded_max_len(b58_len: i64) -> i64 {
    if b58_len <= 0 { return 0; }
    return (b58_len * 733) / 1000 + 1;
}

inline fn accumulate(digits: u8[>..]&, factor: i64, base: i64, x: i64) {
    var carry = x;
    if base == 256 {
        for i in digits.len { carry += factor * (digits[i] as i64); digits[i] = (carry & 255) as! u8; carry >>= 8; }
        while carry != 0 { digits.push((carry & 255) as! u8); carry >>= 8; }
    } else {
        for i in digits.len { carry += factor * (digits[i] as i64); digits[i] = (carry % base) as! u8; carry /= base; }
        while carry != 0 { digits.push((carry % base) as! u8); carry /= base; }
    }
}

fn encode_base58(src: const u8[:], out: u8[>..]&) {
    var zeros = 0; var digits: u8[>..] = [];
    for c in src { if c == 0 && digits.len == 0 { zeros += 1; } else { accumulate(digits, 256, 58, c as i64); } }
    for i in zeros { out.push(49); }
    let dlen = digits.len;
    for i in dlen {
        let d = digits[dlen - 1 - i] as i64;
        if d >= 0 && d < 58 { out.push(B58_CHARS[d]); }
    }
}

fn decode_base58(s: const u8[:], limit: i64, wrapped: bool, out: u8[>..]&, line: i64&, col: i64&) -> i64 {
    var zeros = 0; var digits: u8[>..] = []; line = 1; col = 1; var p = 0; var count = 0; if limit < 0 { return 2; }
    let n = s.len;
    while p >= 0 && p < n {
        let c = s[p]; p += 1;
        if wrapped && (c == 10 || c == 13) { if c == 13 && p < n && s[p] == 10 { p += 1; } line += 1; col = 1; continue; }
        if count >= limit { return 2; } count += 1;
        let v = B58_LUT[c as i64] as i64; if v < 0 { return 1; }
        if v == 0 && digits.len == 0 { zeros += 1; } else { accumulate(digits, 58, 256, v); } col += 1;
    }
    for i in zeros { out.push(0); }
    let dlen = digits.len;
    for i in dlen { out.push(digits[dlen - 1 - i]); }
    return 0;
}

fn is_valid_base58(s: const u8[:], wrapped: bool) -> bool {
    let n = s.len;
    var p: i64 = 0;
    while p >= 0 && p < n {
        let c = s[p];
        p += 1;
        if wrapped && (c == 10 || c == 13) {
            if c == 13 && p < n && s[p] == 10 { p += 1; }
            continue;
        }
        if B58_LUT[c as i64] < 0 { return false; }
    }
    return true;
}

inline fn encode_u64(v: u64, out: u8[>..]&) {
    if v == 0 { out.push(49); return; }
    var buf: u8[16] = [0; 16];
    var len: i64 = 0;
    var x = v;
    while x > 0 {
        let rem = (x % 58) as i64;
        buf[len & 15] = B58_CHARS[rem];
        len += 1;
        x /= 58;
    }
    for i in len { out.push(buf[(len - 1 - i) & 15]); }
}

inline fn decode_u64(s: const u8[:]) -> u64, bool {
    if s.len == 0 { return 0, false; }
    var acc: u64 = 0;
    let max_div: u64 = 18446744073709551615 / 58;
    for c in s {
        let v = B58_LUT[c as i64] as i64;
        if v < 0 { return 0, false; }
        if acc > max_div { return 0, false; }
        let prod = acc * 58;
        let next = prod + (v as u64);
        if next < prod { return 0, false; }
        acc = next;
    }
    return acc, true;
}
