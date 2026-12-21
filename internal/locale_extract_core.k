namespace locale_extract_core;

inline fn is_t_call(src: const u8[:], i: i64) -> bool {
    let i1 = i + 1; let i2 = i + 2; return i >= 0 && i < src.len && i1 >= 0 && i1 < src.len && i2 >= 0 && i2 < src.len && src[i] == 116 && src[i1] == 40 && src[i2] == 34; // t("
}
