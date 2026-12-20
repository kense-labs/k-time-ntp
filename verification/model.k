import std;
import time_ntp from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    let strata:   i64[5] = [0, 1, 8, 15, 16];
    let leaps:    i64[2] = [0, 3];
    let modes:    i64[2] = [3, 4];
    let dwell_ok: i64[2] = [0, 1];
    for si in 5 {
        for li in 2 {
            for mi in 2 {
                for di in 2 {
                    let st = strata[si];
                    let lp = leaps[li];
                    let md = modes[mi];
                    let t4 = if dwell_ok[di] == 1 { 1040 } else { 990 };
                    let smp = time_ntp::NtpSample { leap: lp, mode: md, stratum: st, t1_ms: 1000, t2_ms: 1050, t3_ms: 1060, t4_ms: t4 };
                    let want = st >= 1 && st <= 15 && lp < 3 && md == 4 && t4 >= 1000;
                    var res = time_ntp::NtpResult { .. };
                    let rc = time_ntp::query_time(smp, res);
                    var ok = true;
                    if want {
                        if rc != 0 || res.offset_ms != 35 || res.delay_ms != 30 || res.stratum != st { ok = false; }
                    } else {
                        if rc == 0 || res.stratum != 0 { ok = false; }
                    }
                    law(k, want, rc == 0, ok);
                    k += 1;
                }
            }
        }
    }
}
