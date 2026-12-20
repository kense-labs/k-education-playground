import std;
import education_playground from "..";

fn main() {
    let r = education_playground::run_example(true, 400, 1000, 128, 512);
    assert(r.ok && r.fuel_left == 600);

    let oom = education_playground::run_example(true, 400, 1000, 600, 512);
    assert(!oom.ok && oom.rc == 3);
    assert(education_playground::playground_diagnostic(oom.rc) == "sandbox_fuel_or_memory_exceeded");
    print("E2E OK");
}
