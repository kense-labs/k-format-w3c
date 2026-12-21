namespace format_w3c;

import std;
import .internal.format_w3c_core;

struct W3cLog {
    field_count: i64 = 0,
    row_count:   i64 = 0,
    error_line:  i64 = 0,
}

inline fn w3c_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "missing_fields_directive"; }
    return "column_count_mismatch";
}

inline fn parse_access(src: const u8[:], out: W3cLog&) -> i64 {
    var field_count: i64 = 0;
    var row_count: i64 = 0;
    var lineno: i64 = 0;
    let n = src.len;
    var pos: i64 = 0;
    while pos < n {
        let eol = format_w3c_core::find_byte(src, pos, n, 10);
        let line_end = if eol < 0 { n } else { eol };
        let next_pos = if eol < 0 { n } else { eol + 1 };
        lineno += 1;
        let a, b = format_w3c_core::trim_span(src, pos, line_end);
        let llen = b - a;
        if llen > 0 {
            if llen >= 8 && src[a..a + 8] == "#Fields:" {
                let fa, fb = format_w3c_core::trim_span(src, a + 8, b);
                let cols = format_w3c_core::count_space_tokens_span(src, fa, fb);
                if cols <= 0 {
                    out.error_line = lineno;
                    return 1;
                }
                field_count = cols;
            } else if src[a] != 35 {
                if field_count == 0 {
                    out.error_line = lineno;
                    return 1;
                }
                let col_cnt = format_w3c_core::count_space_tokens_span(src, a, b);
                if col_cnt != field_count {
                    out.error_line = lineno;
                    return 2;
                }
                row_count += 1;
            }
        }
        pos = next_pos;
    }
    if field_count == 0 {
        return 1;
    }
    out.field_count = field_count;
    out.row_count = row_count;
    out.error_line = 0;
    return 0;
}

inline fn find_field_index(fields_line: const u8[:], field_name: const u8[:]) -> i64 {
    if field_name.len == 0 {
        return -1;
    }
    let a, b = format_w3c_core::trim_span(fields_line, 0, fields_line.len);
    var i = a;
    if b - a >= 8 && fields_line[a..a + 8] == "#Fields:" {
        i = a + 8;
    }
    var idx: i64 = 0;
    while i < b {
        while i < b && fields_line[i] == 32 {
            i += 1;
        }
        if i >= b {
            break;
        }
        let ts = i;
        while i < b && fields_line[i] != 32 {
            i += 1;
        }
        if i - ts == field_name.len && fields_line[ts..i] == field_name {
            return idx;
        }
        idx += 1;
    }
    return -1;
}

inline fn get_column(row: const u8[:], col_idx: i64, out: u8[..127]&) -> bool {
    out = "";
    if col_idx < 0 {
        return false;
    }
    let a, b = format_w3c_core::trim_span(row, 0, row.len);
    var i = a;
    var idx: i64 = 0;
    while i < b {
        while i < b && row[i] == 32 {
            i += 1;
        }
        if i >= b {
            break;
        }
        let ts = i;
        while i < b && row[i] != 32 {
            i += 1;
        }
        if idx == col_idx {
            if i - ts <= 127 {
                out = row[ts..i];
                return true;
            }
            return false;
        }
        idx += 1;
    }
    return false;
}

inline fn is_empty_value(val: const u8[:]) -> bool {
    return val.len == 0 || (val.len == 1 && val[0] == 45);
}
