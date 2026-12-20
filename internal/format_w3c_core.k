namespace format_w3c_core;

import std;

fn count_space_tokens(line: const u8[:]) -> i64 {
    var cnt: i64 = 0;
    for tok in split(line, ' ') {
        if tok.len > 0 {
            cnt += 1;
        }
    }
    return cnt;
}
