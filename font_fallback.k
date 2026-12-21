namespace font_fallback;

import std;
import .internal.font_fallback_core;

struct FontMatch {
    ok:        bool = false,
    rc:        i64  = 0,
    font_tier: i64  = 0,
}

inline fn fallback_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_script_id"; }
    if rc == 2 { return "glyph_missing_in_fallback_chain"; }
    return "unknown_error";
}

// tier: 1=primary, 2=cjk_fallback, 3=symbol_fallback
inline fn select_font(script_bit: i64, primary_mask: i64, cjk_mask: i64, sym_mask: i64) -> FontMatch {
    if script_bit < 0 || script_bit > 7 {
        return FontMatch { ok: false, rc: 1, .. };
    }
    if font_fallback_core::covers(primary_mask, script_bit) {
        return FontMatch { ok: true, rc: 0, font_tier: 1 };
    }
    if font_fallback_core::covers(cjk_mask, script_bit) {
        return FontMatch { ok: true, rc: 0, font_tier: 2 };
    }
    if font_fallback_core::covers(sym_mask, script_bit) {
        return FontMatch { ok: true, rc: 0, font_tier: 3 };
    }
    return FontMatch { ok: false, rc: 2, .. };
}
