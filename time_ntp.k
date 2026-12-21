namespace time_ntp;
import std;
import .internal.time_ntp_core;

struct NtpSample {
    leap:    i64 = 0,
    mode:    i64 = 4,
    stratum: i64 = 2,
    t1_ms:   i64 = 0,
    t2_ms:   i64 = 0,
    t3_ms:   i64 = 0,
    t4_ms:   i64 = 0,
}

struct NtpResult {
    offset_ms: i64 = 0,
    delay_ms:  i64 = 0,
    stratum:   i64 = 0,
}

inline fn ntp_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsynchronized or invalid ntp header"; }
    return "invalid timestamp ordering";
}

inline fn query_time(s: NtpSample, out: NtpResult&) -> i64 {
    out = NtpResult { .. };
    if s.leap < 0 || s.leap >= 3 || s.mode != 4 {
        return 1;
    }
    if s.stratum < 1 || s.stratum > 15 {
        return 1;
    }
    if s.t4_ms < s.t1_ms || s.t3_ms < s.t2_ms {
        return 2;
    }
    let delay = time_ntp_core::calc_delay(s.t1_ms, s.t2_ms, s.t3_ms, s.t4_ms);
    if delay < 0 {
        return 2;
    }
    out = NtpResult {
        offset_ms: time_ntp_core::calc_offset(s.t1_ms, s.t2_ms, s.t3_ms, s.t4_ms),
        delay_ms:  delay,
        stratum:   s.stratum,
    };
    return 0;
}
