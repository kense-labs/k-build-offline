namespace build_offline;

import std;
import .internal.build_offline_core;

struct BundleResult {
    ok:             bool = false,
    rc:             i64  = 0,
    packaged_count: i64  = 0,
    total_bytes:    i64  = 0,
}

inline fn offline_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_bundle_parameters"; }
    if rc == 2 { return "missing_cached_dependency"; }
    if rc == 3 { return "offline_bundle_size_exceeded"; }
    return "unknown_error";
}

inline fn pack_sources(required_mask: i64, cached_mask: i64, bytes_per_pkg: i64, max_bytes: i64) -> BundleResult {
    if required_mask < 0 || cached_mask < 0 || bytes_per_pkg <= 0 || max_bytes <= 0 {
        return BundleResult { ok: false, rc: 1, .. };
    }
    if (cached_mask & required_mask) != required_mask {
        return BundleResult { ok: false, rc: 2, .. };
    }
    let cnt = build_offline_core::count_bits8(required_mask);
    let total = cnt * bytes_per_pkg;
    if total > max_bytes {
        return BundleResult { ok: false, rc: 3, packaged_count: cnt, total_bytes: total };
    }
    return BundleResult { ok: true, rc: 0, packaged_count: cnt, total_bytes: total };
}
