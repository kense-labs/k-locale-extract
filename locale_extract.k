namespace locale_extract;

import std;
import .internal.locale_extract_core;

struct ExtractResult {
    ok:              bool = false,
    rc:              i64  = 0,
    key_count:       i64  = 0,
    total_key_bytes: i64  = 0,
}

inline fn extract_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unterminated_translation_literal"; }
    return "unknown_error";
}

inline fn extract_keys(src: const u8[:]) -> ExtractResult {
    var keys:  i64 = 0;
    var bytes: i64 = 0;
    var i:     i64 = 0;
    while i < src.len {
        if locale_extract_core::is_t_call(src, i) {
            var j = i + 3;
            while j >= 0 && j < src.len && src[j] != 34 {
                j += 1;
            }
            if j >= src.len {
                return ExtractResult { ok: false, rc: 1, .. };
            }
            keys += 1;
            bytes += j - (i + 3);
            i = j + 1;
        } else {
            i += 1;
        }
    }
    return ExtractResult { ok: true, rc: 0, key_count: keys, total_key_bytes: bytes };
}
