namespace pixels_rotate;

import std;
import .internal.pixels_rotate_core;

struct RotateSpec {
    width:         i64  = 16,
    height:        i64  = 8,
    angle_deg:     i64  = 90,
    expand_bounds: bool = true,
}

struct RotateResult {
    ok:    bool = false,
    rc:    i64  = 0,
    out_w: i64  = 0,
    out_h: i64  = 0,
    cos_m: i64  = 0,
    sin_m: i64  = 0,
}

inline fn rotate_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_dimensions"; }
    if rc == 2 { return "angle_out_of_range"; }
    return "unknown_error";
}

inline fn rotate_about(req: RotateSpec&) -> RotateResult {
    if req.width <= 0 || req.height <= 0 || req.width > 16384 || req.height > 16384 {
        return RotateResult { ok: false, rc: 1, .. };
    }
    if req.angle_deg < -360 || req.angle_deg > 360 {
        return RotateResult { ok: false, rc: 2, .. };
    }
    let cm = pixels_rotate_core::cos_milli(req.angle_deg);
    let sm = pixels_rotate_core::sin_milli(req.angle_deg);
    let ac = abs(cm);
    let as_v = abs(sm);
    var ow = req.width;
    var oh = req.height;
    if req.expand_bounds {
        ow = (req.width * ac + req.height * as_v + 999) / 1000;
        oh = (req.width * as_v + req.height * ac + 999) / 1000;
    }
    return RotateResult { ok: true, rc: 0, out_w: ow, out_h: oh, cos_m: cm, sin_m: sm };
}
