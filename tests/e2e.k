import std;
import locale_extract from "..";

fn main() {
    let r = locale_extract::extract_keys("print(t(\"ok\"), t(\"bye\"))");
    assert(r.ok && r.key_count == 2 && r.total_key_bytes == 5);

    let bad = locale_extract::extract_keys("t(\"unclosed)");
    assert(!bad.ok && bad.rc == 1);
    assert(locale_extract::extract_diagnostic(bad.rc) == "unterminated_translation_literal");

    let none = locale_extract::extract_keys("let x = 1;");
    assert(none.ok && none.key_count == 0);
    print("E2E OK");
}
