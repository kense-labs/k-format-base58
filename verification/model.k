import std;
import format_base58 from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    let expected = ["", "5Q", "LUu", "2UzCt", "7YXVWT", "Vt9aq46", "3CUktK6hP", "AhfWhUt9JQ", "jpUz5g4jdro", "4FzaWwdRVBgrJ", "FPB8wA7m5QAteH", "26Usk23EqYRGewbr", "5qC2xsat5Fg86TzsV", "1", "15Q", "1LUu", "12UzCt", "17YXVWT", "1Vt9aq46", "13CUktK6hP", "1AhfWhUt9JQ", "1jpUz5g4jdro", "14FzaWwdRVBgrJ", "1FPB8wA7m5QAteH", "126Usk23EqYRGewbr", "15qC2xsat5Fg86TzsV", "11", "115Q", "11LUu", "112UzCt", "117YXVWT", "11Vt9aq46", "113CUktK6hP", "11AhfWhUt9JQ", "11jpUz5g4jdro", "114FzaWwdRVBgrJ", "11FPB8wA7m5QAteH", "1126Usk23EqYRGewbr", "115qC2xsat5Fg86TzsV", "111", "1115Q", "111LUu", "1112UzCt", "1117YXVWT", "111Vt9aq46", "1113CUktK6hP", "111AhfWhUt9JQ", "111jpUz5g4jdro", "1114FzaWwdRVBgrJ", "111FPB8wA7m5QAteH", "11126Usk23EqYRGewbr", "1115qC2xsat5Fg86TzsV"]; var k = 0; var j = 0;
    for zeros in 4 { for n in 13 {
        var src = str(""); for i in zeros { src.push(0); } for i in n { src.push((255 - i) as u8); }
        var encoded = str(""); format_base58::encode_base58(src, encoded);
        for mode in 5 {
            var input = str(expected[j]); if mode == 1 { input.append("\r\n0"); } if mode == 2 { input.push(108); } if mode == 3 { input.append("\r\n\n"); }
            let limit = if mode == 4 { encoded.len - 1 } else { input.len }; var out = str("!"); var row = 0; var col = 0;
            let rc = format_base58::decode_base58(input, limit, true, out, row, col);
            let valid = mode == 0 || mode == 3;
            let ok = encoded[..] == expected[j] && (if valid { out[1..] == src[..] } else { out.len == 1 && rc == (if mode == 4 { 2 } else { 1 }) && (mode != 1 || (row == 2 && col == 1)) });
            law(k, valid, rc == 0, ok); k += 1;
        } j += 1;
    } }
    var uenc: u8[>..] = []; format_base58::encode_u64(9876543210, uenc);
    let udec, uok = format_base58::decode_u64(uenc[..]);
    law(k, true, uok, udec == 9876543210 && format_base58::is_valid_base58(uenc[..], false) && format_base58::encoded_max_len(8) >= 11 && format_base58::decoded_max_len(11) >= 8);
}
