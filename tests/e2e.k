import std;
import build_offline from "..";

fn main() {
    let ok = build_offline::pack_sources(5, 7, 100, 300); // req={0,2} subset of {0,1,2}, 2*100<=300
    assert(ok.ok && ok.packaged_count == 2 && ok.total_bytes == 200);

    let miss = build_offline::pack_sources(5, 1, 100, 300);
    assert(!miss.ok && miss.rc == 2);
    assert(build_offline::offline_diagnostic(miss.rc) == "missing_cached_dependency");
    print("E2E OK");
}
