import std;
import format_w3c from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for has_hdr in 2 {
        for hdr_cols in 2..4 {
            for row_cols in 2..4 {
                for nrows in 1..3 {
                    var s = str("");
                    if has_hdr == 1 {
                        s.append(if hdr_cols == 2 { "#Fields: c1 c2\n" } else { "#Fields: c1 c2 c3\n" });
                    }
                    for r in nrows {
                        s.append(if row_cols == 2 { "v1 -\n" } else { "v1 v2 v3\n" });
                    }
                    let expected = has_hdr == 1 && hdr_cols == row_cols;
                    var log = format_w3c::W3cLog { .. };
                    let rc = format_w3c::parse_access(s[..], log);
                    let actual = rc == 0;
                    let post = if expected {
                        log.field_count == hdr_cols && log.row_count == nrows
                    } else {
                        log.row_count == 0 && rc != 0
                    };
                    law(idx, expected, actual, post);
                    idx += 1;
                }
            }
        }
    }

    let ci = format_w3c::find_field_index("#Fields: date cs-uri sc-status", "cs-uri");
    var col: u8[..127] = "";
    let ok_c = format_w3c::get_column("2026-01-01 - 200", ci, col);
    law(idx, true, ci == 1 && ok_c, format_w3c::is_empty_value(col[..]));
}
