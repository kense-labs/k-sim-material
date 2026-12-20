import std;
import sim_material from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ras: i64[2] = [800, 1200];
    for mode in 0..5 {
        for ri in 0..2 {
            let ra = ras[ri];
            var m = sim_material::MaterialPair { fric_a: 600, fric_b: 400, rest_a: ra, rest_b: 200, mode: mode };
            let res = sim_material::combine_materials(m);
            let exp = (ra <= 1000) && (mode <= 3);
            let post = if exp {
                res.rc == 0 && res.restitution >= 0 && res.restitution <= 1000
            } else {
                res.rc > 0 && res.restitution == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
