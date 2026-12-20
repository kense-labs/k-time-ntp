import std;
import time_ntp from "..";

fn main() {
    // 01: symmetric network delay 20ms, server ahead by +100ms
    let s1 = time_ntp::NtpSample { leap: 0, mode: 4, stratum: 2, t1_ms: 1000, t2_ms: 1110, t3_ms: 1114, t4_ms: 1024 };
    var res = time_ntp::NtpResult { .. };
    assert(time_ntp::query_time(s1, res) == 0 && res.offset_ms == 100 && res.delay_ms == 20);

    // 02: kiss-o'-death stratum 0 and unsync leap=3 rejected
    let s_kod = time_ntp::NtpSample { leap: 0, mode: 4, stratum: 0, t1_ms: 10, t2_ms: 15, t3_ms: 15, t4_ms: 20 };
    let rc_kod = time_ntp::query_time(s_kod, res);
    assert(rc_kod == 1 && time_ntp::ntp_diagnostic(rc_kod) == "unsynchronized or invalid ntp header");

    // 03: server ahead behind client (negative offset)
    let s2 = time_ntp::NtpSample { leap: 0, mode: 4, stratum: 1, t1_ms: 2000, t2_ms: 1960, t3_ms: 1960, t4_ms: 2020 };
    assert(time_ntp::query_time(s2, res) == 0 && res.offset_ms == -50 && res.delay_ms == 20);

    // 04: unsync leap, inverted timestamps, and negative delay diagnostics
    let s_unsync = time_ntp::NtpSample { leap: 3, mode: 4, stratum: 2, t1_ms: 10, t2_ms: 15, t3_ms: 15, t4_ms: 20 };
    assert(time_ntp::query_time(s_unsync, res) == 1);
    let s_ord = time_ntp::NtpSample { leap: 0, mode: 4, stratum: 2, t1_ms: 20, t2_ms: 15, t3_ms: 15, t4_ms: 10 };
    let rc_ord = time_ntp::query_time(s_ord, res);
    assert(rc_ord == 2 && time_ntp::ntp_diagnostic(rc_ord) == "invalid timestamp ordering");
    let s_negd = time_ntp::NtpSample { leap: 0, mode: 4, stratum: 2, t1_ms: 100, t2_ms: 100, t3_ms: 150, t4_ms: 120 };
    assert(time_ntp::query_time(s_negd, res) == 2);
    assert(time_ntp::ntp_diagnostic(0) == "ok");
    print("E2E OK");
}
