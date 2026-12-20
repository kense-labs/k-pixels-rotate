import std;
import pixels_rotate from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let angs: i64[5] = [-400, 0, 90, 180, 400];
    for wi in 0..2 {
        for ai in 0..5 {
            for exp_b in 0..2 {
                let w: i64 = if wi == 0 { 0 } else { 12 };
                let h: i64 = 6;
                let ang = angs[ai];
                var s = pixels_rotate::RotateSpec { width: w, height: h, angle_deg: ang, expand_bounds: exp_b == 1 };
                let res = pixels_rotate::rotate_about(s);
                let exp = (w > 0) && (ang >= -360 && ang <= 360);
                let exp_w = if exp_b == 1 && ang == 90 { h } else { w };
                let post = if exp {
                    res.rc == 0 && res.out_w == exp_w
                } else {
                    res.rc > 0 && res.out_w == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
