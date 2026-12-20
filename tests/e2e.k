import std;
import pixels_rotate from "..";

fn main() {
    var s = pixels_rotate::RotateSpec { width: 20, height: 10, angle_deg: 90, expand_bounds: true };
    let r = pixels_rotate::rotate_about(s);
    assert(r.ok && r.rc == 0 && r.out_w == 10 && r.out_h == 20 && r.cos_m == 0 && r.sin_m == 1000);

    var bad = pixels_rotate::RotateSpec { width: 20, height: 10, angle_deg: 500, expand_bounds: true };
    let e = pixels_rotate::rotate_about(bad);
    assert(!e.ok && e.rc == 2);
    assert(pixels_rotate::rotate_diagnostic(e.rc) == "angle_out_of_range");

    var s2 = pixels_rotate::RotateSpec { width: 10, height: 10, angle_deg: 45, expand_bounds: true };
    let r2 = pixels_rotate::rotate_about(s2);
    assert(r2.ok && r2.out_w == 15 && r2.out_h == 15);
    print("E2E OK");
}
