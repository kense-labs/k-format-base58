import std;
import format_base58 from "..";
fn main() {
    var out = str(""); var line = 0; var col = 0;
    assert(format_base58::decode_base58("JxF12TrwUP45BMd", 15, false, out, line, col) == 0 && out[..] == "Hello World");
    assert(format_base58::base58_diagnostic(format_base58::decode_base58("11\r\n2O", 9, true, out, line, col)) == "invalid base58 character" && line == 2 && col == 2 && out.len == 11);
    assert(format_base58::is_valid_base58("JxF12TrwUP45BMd", false) && format_base58::is_valid_base58("11\r\n22", true));
    assert(!format_base58::is_valid_base58("11\r\n2O", true));
    assert(format_base58::encoded_max_len(11) >= 15 && format_base58::decoded_max_len(15) >= 11);
    var uenc: u8[>..] = []; format_base58::encode_u64(123456789012345, uenc);
    let udec, uok = format_base58::decode_u64(uenc[..]); assert(uok && udec == 123456789012345);
    var zenc: u8[>..] = []; format_base58::encode_u64(0, zenc); assert(zenc[..] == "1");
    let zdec, zok = format_base58::decode_u64("1"); assert(zok && zdec == 0);
    let _, ubad = format_base58::decode_u64("0OIl"); assert(!ubad);
    var encoded = str(""); let raw = "\x00\x00a,\n|\r\n"; format_base58::encode_base58(raw, encoded);
    assert(format_base58::decode_base58(encoded, encoded.len, false, out, line, col) == 0 && out[11..] == raw);
    print("E2E OK");
}
