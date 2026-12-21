# format_base58 API

Import as `format_base58`.

```k
fn base58_diagnostic(rc: i64) -> const u8[:]
fn alphabet() -> const u8[:]
fn encoded_max_len(src_len: i64) -> i64
fn decoded_max_len(b58_len: i64) -> i64
fn encode_base58(src: const u8[:], out: u8[>..]&)
fn decode_base58(s: const u8[:], limit: i64, wrapped: bool, out: u8[>..]&, line: i64&, col: i64&) -> i64
fn is_valid_base58(s: const u8[:], wrapped: bool) -> bool
fn encode_u64(v: u64, out: u8[>..]&)
fn decode_u64(s: const u8[:]) -> u64, bool
```
