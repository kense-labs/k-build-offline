import std;
import build_offline from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for req in 0..8 {
        for ca_i in 0..4 {
            let ca = if ca_i == 0 { 0 } else if ca_i == 1 { 3 } else if ca_i == 2 { 5 } else { 7 };
            var cnt: i64 = 0;
            for b in 0..3 { if ((req >> b) & 1) != 0 { cnt += 1; } }
            let covered = (ca & req) == req;
            let exp = covered && (cnt * 10 <= 20);
            let r = build_offline::pack_sources(req, ca, 10, 20);
            let post = if exp {
                r.rc == 0 && r.packaged_count == cnt && r.total_bytes == cnt * 10
            } else {
                r.rc > 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
