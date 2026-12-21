namespace game_schedule;

import std;
import .internal.game_schedule_core;

struct ScheduleResult {
    ok:              bool = false,
    rc:              i64  = 0,
    scheduled_count: i64  = 0,
    first_system:    i64  = -1,
}

inline fn schedule_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_system_count"; }
    if rc == 2 { return "cyclic_system_dependency"; }
    return "unknown_error";
}

inline fn sort_systems(deps: const i64[:], n: i64) -> ScheduleResult {
    if n <= 0 || n > 8 || deps.len < n {
        return ScheduleResult { ok: false, rc: 1, .. };
    }
    var first: i64 = -1;
    let count = game_schedule_core::kahn_sort(deps, n, first);
    if count != n {
        return ScheduleResult { ok: false, rc: 2, .. };
    }
    return ScheduleResult { ok: true, rc: 0, scheduled_count: count, first_system: first };
}
