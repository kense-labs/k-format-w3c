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
    print("E2E OK");
}
