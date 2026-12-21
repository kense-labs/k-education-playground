namespace education_playground;

import std;
import .internal.education_playground_core;

struct SandboxRun {
    ok:        bool = false,
    rc:        i64  = 0,
    fuel_left: i64  = 0,
}

inline fn playground_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_sandbox_limits"; }
    if rc == 2 { return "example_compile_failed"; }
    return "sandbox_fuel_or_memory_exceeded";
}

inline fn run_example(compiled: bool, steps: i64, max_steps: i64, mem_kb: i64, max_mem_kb: i64) -> SandboxRun {
    if !education_playground_core::valid_limits(max_steps, max_mem_kb) || steps < 0 || mem_kb < 0 {
        return SandboxRun { ok: false, rc: 1, .. };
    }
    if !compiled {
        return SandboxRun { ok: false, rc: 2, .. };
    }
    if steps > max_steps || mem_kb > max_mem_kb {
        return SandboxRun { ok: false, rc: 3, fuel_left: 0 };
    }
    return SandboxRun { ok: true, rc: 0, fuel_left: max_steps - steps };
}
