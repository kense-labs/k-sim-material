namespace sim_material_core;

import std;

inline fn combine_val(a: i64, b: i64, mode: i64) -> i64 {
    if mode == 0 { return (a + b) / 2; }
    if mode == 1 { return min(a, b); }
    if mode == 2 { return max(a, b); }
    return (a * b) / 1000;
}
