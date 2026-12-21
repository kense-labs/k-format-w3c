import std;
import format_w3c from "..";

fn main() {
    var log = format_w3c::W3cLog { .. };
    let txt = "#Version: 1.0\n#Fields: date time cs-method cs-uri sc-status\n2026-12-20 01:02:03 GET /api 200\n2026-12-20 01:02:04 POST - 201\n";
    assert(format_w3c::parse_access(txt, log) == 0 && log.field_count == 5 && log.row_count == 2);

    let bad = "#Fields: a b c\n1 2\n";
    let rc_b = format_w3c::parse_access(bad, log);
    assert(rc_b == 2 && log.error_line == 2 && format_w3c::w3c_diagnostic(rc_b) == "column_count_mismatch");

    // Empty #Fields, data before #Fields, header-only without #Fields
    assert(format_w3c::parse_access("#Fields:   \n", log) == 1);
    assert(format_w3c::parse_access("1 2 3\n", log) == 1);
    assert(format_w3c::parse_access("#Version: 1.0\n", log) == 1);

    // find_field_index, get_column, is_empty_value
    let hdr = "#Fields: date time cs-method cs-uri sc-status";
    assert(format_w3c::find_field_index(hdr, "cs-uri") == 3);
    assert(format_w3c::find_field_index(hdr, "missing") == -1);
    var col: u8[..127] = "";
    assert(format_w3c::get_column("2026-12-20 01:02:04 POST - 201", 3, col) && format_w3c::is_empty_value(col[..]));
    assert(format_w3c::get_column("2026-12-20 01:02:04 POST - 201", 4, col) && col[..] == "201" && !format_w3c::is_empty_value(col[..]));

    print("E2E OK");
}
