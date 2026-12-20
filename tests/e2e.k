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
    print("E2E OK");
}
