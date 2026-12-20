namespace locale_extract_core;

fn is_t_call(src: const u8[:], i: i64) -> bool {
    return i + 2 < src.len && src[i] == 116 && src[i + 1] == 40 && src[i + 2] == 34; // t("
}
