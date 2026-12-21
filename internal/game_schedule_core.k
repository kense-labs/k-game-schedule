namespace game_schedule_core;

import std;

inline fn kahn_sort(deps: const i64[:], n: i64, first_out: i64&) -> i64 {
    var done:  i64[8] = [0; 8];
    var count: i64    = 0;
    first_out = -1;
    for _ in 0..n {
        var pick: i64 = -1;
        for i in 0..n {
            if done[i] == 0 {
                var ok = true;
                for j in 0..n {
                    if ((deps[i] >> j) & 1) == 1 && done[j] == 0 {
                        ok = false;
                        break;
                    }
                }
                if ok {
                    pick = i;
                    break;
                }
            }
        }
        if pick < 0 { break; }
        if count == 0 { first_out = pick; }
        done[pick & 7] = 1;
        count += 1;
    }
    return count;
}
