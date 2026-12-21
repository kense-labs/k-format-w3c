namespace format_w3c_core;

import std;

inline fn _k_sub(b: const u8[:], a: i64, c: i64) -> const u8[:] {
    let lo = if a < 0 { 0 } else if a > b.len { b.len } else { a };
    let hi = if c < lo { lo } else if c > b.len { b.len } else { c };
    return b[lo..hi];
}
inline fn find_byte(s: const u8[:], start: i64, end: i64, target: u8) -> i64 {
    var i = start;
    while i < end {
        if s[i] == target {
            return i;
        }
        i += 1;
    }
    return -1;
}

inline fn trim_span(s: const u8[:], start: i64, end: i64) -> i64, i64 {
    var a = start;
    var b = end;
    while a < b && (s[a] == 32 || s[a] == 9 || s[a] == 13) {
        a += 1;
    }
    while b > a && (s[b - 1] == 32 || s[b - 1] == 9 || s[b - 1] == 13) {
        b -= 1;
    }
    return a, b;
}

inline fn count_space_tokens_span(s: const u8[:], start: i64, end: i64) -> i64 {
    var cnt: i64 = 0;
    var i = start;
    while i < end {
        while i < end && s[i] == 32 {
            i += 1;
        }
        if i < end {
            cnt += 1;
            while i < end && s[i] != 32 {
                i += 1;
            }
        }
    }
    return cnt;
}

inline fn count_space_tokens(line: const u8[:]) -> i64 {
    return count_space_tokens_span(line, 0, line.len);
}
