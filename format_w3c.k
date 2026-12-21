namespace format_w3c;

import std;
import .internal.format_w3c_core;

struct W3cLog {
    field_count: i64 = 0,
    row_count:   i64 = 0,
    error_line:  i64 = 0,
}

fn w3c_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "missing_fields_directive"; }
    return "column_count_mismatch";
}

fn parse_access(src: const u8[:], out: W3cLog&) -> i64 {
    var next = W3cLog { .. };
    var lineno: i64 = 0;
    for raw in split(src, '\n') {
        lineno += 1;
        var line = trim(raw);
        if line.len == 0 {
            continue;
        }
        if starts_with(line, "#Fields:") {
            let cols = format_w3c_core::count_space_tokens(trim(format_w3c_core::_k_sub(line[..], 8, line.len)));
            if cols <= 0 {
                out.error_line = lineno;
                return 1;
            }
            next.field_count = cols;
            continue;
        }
        if line[0] == 35 {
            continue;
        }
        if next.field_count == 0 {
            out.error_line = lineno;
            return 1;
        }
        let col_cnt = format_w3c_core::count_space_tokens(line);
        if col_cnt != next.field_count {
            out.error_line = lineno;
            return 2;
        }
        next.row_count += 1;
    }
    if next.field_count == 0 {
        return 1;
    }
    out = next;
    return 0;
}
