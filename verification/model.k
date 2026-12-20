import std;
import font_fallback from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for sc in 0..5 {
        for pm in 0..2 {
            for cm in 0..2 {
                for sm in 0..2 {
                    let pmask = if pm == 1 { 1 } else { 0 };
                    let cmask = if cm == 1 { 2 } else { 0 };
                    let smask = if sm == 1 { 4 } else { 0 };
                    let hit1 = sc == 0 && pm == 1;
                    let hit2 = sc == 1 && cm == 1;
                    let hit3 = sc == 2 && sm == 1;
                    let exp = hit1 || hit2 || hit3;
                    let r = font_fallback::select_font(sc, pmask, cmask, smask);
                    let et = if hit1 { 1 } else if hit2 { 2 } else if hit3 { 3 } else { 0 };
                    let post = if exp {
                        r.rc == 0 && r.font_tier == et
                    } else {
                        r.rc > 0 && r.font_tier == 0
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
