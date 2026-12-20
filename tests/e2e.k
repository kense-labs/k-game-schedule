import std;
import game_schedule from "..";

fn main() {
    let dag: i64[3] = [2, 0, 1];
    let r = game_schedule::sort_systems(dag[..], 3);
    assert(r.ok && r.scheduled_count == 3 && r.first_system == 1);

    let cyc: i64[3] = [0, 4, 2];
    let e = game_schedule::sort_systems(cyc[..], 3);
    assert(!e.ok && e.rc == 2);
    assert(game_schedule::schedule_diagnostic(e.rc) == "cyclic_system_dependency");
    assert(game_schedule::schedule_diagnostic(0) == "ok");
    assert(game_schedule::schedule_diagnostic(1) == "invalid_system_count");
    assert(game_schedule::schedule_diagnostic(2) == "cyclic_system_dependency");
    assert(game_schedule::schedule_diagnostic(99) == "unknown_error");
    let cov_r_1 = game_schedule::sort_systems(dag[..], 0);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
