import std;
import education_playground from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let comps: const bool[2] = [false, true];
    let steps: const i64[2]  = [500, 1500];
    let mems:  const i64[4]  = [64, 256, 512, 600];
    for ci in 0..2 {
        for si in 0..2 {
            for mi in 0..4 {
                let exp = comps[ci] && steps[si] <= 1000 && mems[mi] <= 512;
                let r = education_playground::run_example(comps[ci], steps[si], 1000, mems[mi], 512);
                let post = if exp { r.rc == 0 && r.fuel_left == 1000 - steps[si] } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
