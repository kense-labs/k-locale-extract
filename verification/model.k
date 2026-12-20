import std;
import locale_extract from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for k in 0..24 {
        let m = k % 6;
        let s: const u8[:] = if m == 0 { "" }
            else if m == 1 { "plain" }
            else if m == 2 { "t(\"hi\")" }
            else if m == 3 { "t(\"a\")+t(\"bc\")" }
            else if m == 4 { "t(\"broken" }
            else { "t(\"ok\") t(\"bad" };
        let exp = m <= 3;
        let ek = if m <= 1 { 0 } else if m == 2 { 1 } else if m == 3 { 2 } else { 0 };
        let eb = if m <= 1 { 0 } else if m == 2 { 2 } else if m == 3 { 3 } else { 0 };
        let r = locale_extract::extract_keys(s);
        let post = if exp {
            r.rc == 0 && r.key_count == ek && r.total_key_bytes == eb
        } else {
            r.rc == 1 && r.key_count == 0
        };
        law(idx, exp, r.ok, post);
        idx += 1;
    }
}
