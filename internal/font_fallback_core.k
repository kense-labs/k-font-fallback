namespace font_fallback_core;

fn covers(mask: i64, bit_idx: i64) -> bool {
    if bit_idx < 0 || bit_idx > 7 { return false; }
    var b: i64 = 1;
    for _ in 0..bit_idx { b = b * 2; }
    return ((mask / b) % 2) == 1;
}
