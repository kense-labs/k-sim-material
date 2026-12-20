import std;
import sim_material from "..";

fn main() {
    var m = sim_material::MaterialPair { fric_a: 600, fric_b: 400, rest_a: 800, rest_b: 200, mode: 0 };
    let r = sim_material::combine_materials(m);
    assert(r.ok && r.friction == 500 && r.restitution == 500);

    var bad = sim_material::MaterialPair { fric_a: 600, fric_b: 400, rest_a: 1200, rest_b: 200, mode: 0 };
    let e = sim_material::combine_materials(bad);
    assert(!e.ok && e.rc == 2);
    assert(sim_material::material_diagnostic(e.rc) == "restitution_out_of_range");
    assert(sim_material::material_diagnostic(0) == "ok");
    assert(sim_material::material_diagnostic(1) == "negative_friction");
    assert(sim_material::material_diagnostic(2) == "restitution_out_of_range");
    assert(sim_material::material_diagnostic(3) == "unsupported_combine_mode");
    assert(sim_material::material_diagnostic(99) == "unknown_error");
    var cov_s_1 = sim_material::MaterialPair { fric_a: -1, fric_b: 400, rest_a: 800, rest_b: 200, mode: 0 };
    let cov_r_1 = sim_material::combine_materials(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_s_2 = sim_material::MaterialPair { fric_a: 600, fric_b: 400, rest_a: 800, rest_b: 200, mode: -1 };
    let cov_r_2 = sim_material::combine_materials(cov_s_2);
    assert(!cov_r_2.ok && cov_r_2.rc == 3);
    var cov_m1 = sim_material::MaterialPair { fric_a: 600, fric_b: 400, rest_a: 800, rest_b: 200, mode: 1 };
    let cov_r1 = sim_material::combine_materials(cov_m1);
    assert(cov_r1.ok && cov_r1.friction == 400 && cov_r1.restitution == 200);
    var cov_m2 = sim_material::MaterialPair { fric_a: 600, fric_b: 400, rest_a: 800, rest_b: 200, mode: 2 };
    let cov_r2 = sim_material::combine_materials(cov_m2);
    assert(cov_r2.ok && cov_r2.friction == 600 && cov_r2.restitution == 800);
    var cov_m3 = sim_material::MaterialPair { fric_a: 600, fric_b: 400, rest_a: 800, rest_b: 200, mode: 3 };
    let cov_r3 = sim_material::combine_materials(cov_m3);
    assert(cov_r3.ok && cov_r3.friction == 240 && cov_r3.restitution == 160);
    print("E2E OK");
}
