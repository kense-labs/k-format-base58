namespace format_base58;
import std;
fn base58_diagnostic(rc: i64) -> const u8[:] { if rc == 0 { return "ok"; } if rc == 1 { return "invalid base58 character"; } return "digit budget exceeded"; }
fn alphabet() -> const u8[:] { return "123456789ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz"; }
// Little-endian digits. Preserve one zero digit per leading zero symbol.
fn accumulate(digits: u8[>..]&, factor: i64, base: i64, x: i64) {
    var carry = x;
    for i in digits.len { carry += factor * digits[i]; digits[i] = (carry % base) as u8; carry /= base; }
    while carry != 0 { digits.push((carry % base) as u8); carry /= base; }
}
fn encode_base58(src: const u8[:], out: u8[>..]&) {
    var zeros = 0; var digits = str(""); let chars = alphabet();
    for c in src { if c == 0 && digits.len == 0 { zeros += 1; } else { accumulate(digits, 256, 58, c); } }
    for i in zeros { out.push(49); } for i in digits.len { out.push(chars[digits[digits.len - 1 - i]]); }
}
fn decode_base58(s: const u8[:], limit: i64, wrapped: bool, out: u8[>..]&, line: i64&, col: i64&) -> i64 {
    var lookup: i64[256] = [-1; 256]; for c, i in alphabet() { lookup[c] = i; }
    var zeros = 0; var digits = str(""); line = 1; col = 1; var p = 0; var count = 0; if limit < 0 { return 2; }
    while p < s.len {
        let c = s[p]; p += 1;
        if wrapped && (c == 10 || c == 13) { if c == 13 && p < s.len && s[p] == 10 { p += 1; } line += 1; col = 1; continue; }
        if count >= limit { return 2; } count += 1; let v = lookup[c]; if v < 0 { return 1; }
        if v == 0 && digits.len == 0 { zeros += 1; } else { accumulate(digits, 58, 256, v); } col += 1;
    }
    for i in zeros { out.push(0); } for i in digits.len { out.push(digits[digits.len - 1 - i]); } return 0;
}
