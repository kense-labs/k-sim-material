namespace sim_material;

import std;
import .internal.sim_material_core;

struct MaterialPair {
    fric_a: i64 = 500,
    fric_b: i64 = 300,
    rest_a: i64 = 800,
    rest_b: i64 = 200,
    mode:   i64 = 0,
}

struct CombinedMaterial {
    ok:          bool = false,
    rc:          i64  = 0,
    friction:    i64  = 0,
    restitution: i64  = 0,
}

inline fn material_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "negative_friction"; }
    if rc == 2 { return "restitution_out_of_range"; }
    if rc == 3 { return "unsupported_combine_mode"; }
    return "unknown_error";
}

inline fn combine_materials(req: MaterialPair&) -> CombinedMaterial {
    if req.fric_a < 0 || req.fric_b < 0 {
        return CombinedMaterial { ok: false, rc: 1, .. };
    }
    if req.rest_a < 0 || req.rest_a > 1000 || req.rest_b < 0 || req.rest_b > 1000 {
        return CombinedMaterial { ok: false, rc: 2, .. };
    }
    if req.mode < 0 || req.mode > 3 {
        return CombinedMaterial { ok: false, rc: 3, .. };
    }
    return CombinedMaterial {
        ok:          true,
        rc:          0,
        friction:    sim_material_core::combine_val(req.fric_a, req.fric_b, req.mode),
        restitution: sim_material_core::combine_val(req.rest_a, req.rest_b, req.mode),
    };
}
