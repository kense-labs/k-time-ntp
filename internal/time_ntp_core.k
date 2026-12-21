namespace time_ntp_core;
import std;

inline fn calc_offset(t1: i64, t2: i64, t3: i64, t4: i64) -> i64 {
    return ((t2 - t1) + (t3 - t4)) / 2;
}

inline fn calc_delay(t1: i64, t2: i64, t3: i64, t4: i64) -> i64 {
    return (t4 - t1) - (t3 - t2);
}
