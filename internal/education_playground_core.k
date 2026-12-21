namespace education_playground_core;

import std;

inline fn valid_limits(max_steps: i64, max_mem: i64) -> bool {
    return max_steps > 0 && max_mem > 0;
}
