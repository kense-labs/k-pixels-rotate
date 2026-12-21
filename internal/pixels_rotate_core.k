namespace pixels_rotate_core;

import std;

inline fn cos_milli(deg: i64) -> i64 {
    var a = deg % 360;
    if a < 0 { a += 360; }
    if a == 0 { return 1000; }
    if a == 45 || a == 315 { return 707; }
    if a == 90 || a == 270 { return 0; }
    if a == 135 || a == 225 { return -707; }
    if a == 180 { return -1000; }
    let q = a % 90;
    let approx = 1000 - (q * q * 12) / 100;
    if a < 90 { return approx; }
    if a < 180 { return -approx; }
    if a < 270 { return -approx; }
    return approx;
}

inline fn sin_milli(deg: i64) -> i64 {
    return cos_milli(deg - 90);
}
