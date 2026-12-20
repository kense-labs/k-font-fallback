import std;
import font_fallback from "..";

fn main() {
    // primary covers bit 0 (latin), cjk covers bit 1 (han), sym covers bit 2 (emoji)
    let r = font_fallback::select_font(1, 1, 2, 4);
    assert(r.ok && r.font_tier == 2);

    let miss = font_fallback::select_font(3, 1, 2, 4);
    assert(!miss.ok && miss.rc == 2);
    assert(font_fallback::fallback_diagnostic(miss.rc) == "glyph_missing_in_fallback_chain");

    let s = font_fallback::select_font(2, 1, 2, 4);
    assert(s.ok && s.font_tier == 3);
    assert(font_fallback::fallback_diagnostic(0) == "ok");
    assert(font_fallback::fallback_diagnostic(1) == "invalid_script_id");
    assert(font_fallback::fallback_diagnostic(2) == "glyph_missing_in_fallback_chain");
    assert(font_fallback::fallback_diagnostic(99) == "unknown_error");
    let cov_r_1 = font_fallback::select_font(-1, 1, 2, 4);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    let cov_pri = font_fallback::select_font(0, 1, 2, 4);
    assert(cov_pri.ok && cov_pri.font_tier == 1);
    print("E2E OK");
}
