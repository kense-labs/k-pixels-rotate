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
    assert(pixels_rotate::rotate_diagnostic(0) == "ok");
    assert(pixels_rotate::rotate_diagnostic(1) == "invalid_dimensions");
    assert(pixels_rotate::rotate_diagnostic(2) == "angle_out_of_range");
    assert(pixels_rotate::rotate_diagnostic(99) == "unknown_error");
    var cov_s_1 = pixels_rotate::RotateSpec { width: 0, height: 10, angle_deg: 90, expand_bounds: true };
    let cov_r_1 = pixels_rotate::rotate_about(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_a1 = pixels_rotate::RotateSpec { width: 10, height: 10, angle_deg: 135, expand_bounds: false };
    assert(pixels_rotate::rotate_about(cov_a1).ok);
    var cov_a2 = pixels_rotate::RotateSpec { width: 10, height: 10, angle_deg: 180, expand_bounds: false };
    assert(pixels_rotate::rotate_about(cov_a2).ok);
    var cov_a3 = pixels_rotate::RotateSpec { width: 10, height: 10, angle_deg: 30, expand_bounds: false };
    assert(pixels_rotate::rotate_about(cov_a3).ok);
    var cov_a4 = pixels_rotate::RotateSpec { width: 10, height: 10, angle_deg: 120, expand_bounds: false };
    assert(pixels_rotate::rotate_about(cov_a4).ok);
    var cov_a5 = pixels_rotate::RotateSpec { width: 10, height: 10, angle_deg: 210, expand_bounds: false };
    assert(pixels_rotate::rotate_about(cov_a5).ok);
    var cov_a6 = pixels_rotate::RotateSpec { width: 10, height: 10, angle_deg: 300, expand_bounds: false };
    assert(pixels_rotate::rotate_about(cov_a6).ok);
    print("E2E OK");
}
