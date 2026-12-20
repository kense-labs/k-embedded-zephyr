import std;
import embedded_zephyr from "..";

fn main() {
    let z = embedded_zephyr::ZephyrTree { .. };
    let r = embedded_zephyr::find_device(z, 10);
    assert(r.ok && r.base_addr == 1024);

    let not_ready = embedded_zephyr::find_device(z, 20);
    assert(!not_ready.ok && not_ready.rc == 2);
    assert(embedded_zephyr::zephyr_diagnostic(not_ready.rc) == "Zephyr device not found or not ready");
    let e1 = embedded_zephyr::find_device(z, 0);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
