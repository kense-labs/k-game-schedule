import std;
import game_schedule from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let dag: i64[3] = [0, 1, 2];
    let cyc: i64[3] = [0, 4, 2];
    for n in 0..4 {
        for kind in 0..2 {
            let res = if kind == 0 {
                game_schedule::sort_systems(dag[..], n)
            } else {
                game_schedule::sort_systems(cyc[..], n)
            };
            let exp = (n > 0) && (kind == 0 || n < 3);
            let post = if exp {
                res.rc == 0 && res.scheduled_count == n
            } else {
                res.rc > 0 && res.scheduled_count == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
