import std;
import education_playground from "..";

fn main() {
    let r = education_playground::run_example(true, 400, 1000, 128, 512);
    assert(r.ok && r.fuel_left == 600);

    let oom = education_playground::run_example(true, 400, 1000, 600, 512);
    assert(!oom.ok && oom.rc == 3);
    assert(education_playground::playground_diagnostic(oom.rc) == "sandbox_fuel_or_memory_exceeded");

    let e1 = education_playground::run_example(true, 10, 0, 10, 512);
    assert(!e1.ok && e1.rc == 1);
    let e2 = education_playground::run_example(false, 10, 100, 10, 512);
    assert(!e2.ok && e2.rc == 2);
    assert(education_playground::playground_diagnostic(0) == "ok");
    assert(education_playground::playground_diagnostic(1) == "invalid_sandbox_limits");
    assert(education_playground::playground_diagnostic(2) == "example_compile_failed");
    print("E2E OK");
}
