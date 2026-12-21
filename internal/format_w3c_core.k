namespace format_w3c_core;

import std;

inline fn _k_sub(b: const u8[:], a: i64, c: i64) -> const u8[:] {
    let lo = if a < 0 { 0 } else if a > b.len { b.len } else { a };
    let hi = if c < lo { lo } else if c > b.len { b.len } else { c };
    return b[lo..hi];
}
inline fn count_space_tokens(line: const u8[:]) -> i64 {
    var cnt: i64 = 0;
    for tok in split(line, ' ') {
        if tok.len > 0 {
            cnt += 1;
        }
    }
    return cnt;
}
