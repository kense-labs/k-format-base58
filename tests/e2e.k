import std;
import format_base58 from "..";
fn main() {
    var out = str(""); var line = 0; var col = 0;
    assert(format_base58::decode_base58("JxF12TrwUP45BMd", 15, false, out, line, col) == 0 && out[..] == "Hello World");
    assert(format_base58::base58_diagnostic(format_base58::decode_base58("11\r\n2O", 9, true, out, line, col)) == "invalid base58 character" && line == 2 && col == 2 && out.len == 11);
    var encoded = str(""); let raw = "\x00\x00a,\n|\r\n"; format_base58::encode_base58(raw, encoded);
    assert(format_base58::decode_base58(encoded, encoded.len, false, out, line, col) == 0 && out[11..] == raw);
    print("E2E OK");
}
