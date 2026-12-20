import std;
import embedded_zephyr from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let z = embedded_zephyr::ZephyrTree { .. };
    let qids = [0, 10, 20, 30, 40];
    for rep in 0..4 {
        for qi in 0..5 {
            let id = qids[qi];
            let exp = id == 10 || id == 30;
            let want_a = if id == 10 { 1024 } else if id == 30 { 4096 } else { 0 };
            let r = embedded_zephyr::find_device(z, id);
            let post = if exp { r.rc == 0 && r.base_addr == want_a } else { r.rc > 0 && r.base_addr == 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
