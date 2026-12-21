namespace font_fallback_core;

inline fn covers(mask: i64, bit_idx: i64) -> bool {
    if bit_idx < 0 || bit_idx > 7 { return false; }
    return ((mask >> bit_idx) & 1) == 1;
}
