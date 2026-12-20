import std;
import build_offline from "..";

fn main() {
    let ok = build_offline::pack_sources(5, 7, 100, 300); // req={0,2} subset of {0,1,2}, 2*100<=300
    assert(ok.ok && ok.packaged_count == 2 && ok.total_bytes == 200);

    let miss = build_offline::pack_sources(5, 1, 100, 300);
    assert(!miss.ok && miss.rc == 2);
    assert(build_offline::offline_diagnostic(miss.rc) == "missing_cached_dependency");
    assert(build_offline::offline_diagnostic(3) == "offline_bundle_size_exceeded");
    assert(build_offline::offline_diagnostic(99) == "unknown_error");
    let e1 = build_offline::pack_sources(-1, 7, 100, 300);
    assert(!e1.ok && e1.rc == 1);
    let e3 = build_offline::pack_sources(7, 7, 200, 300);
    assert(!e3.ok && e3.rc == 3);
    print("E2E OK");
}
