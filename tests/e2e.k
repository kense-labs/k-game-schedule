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
    print("E2E OK");
}
