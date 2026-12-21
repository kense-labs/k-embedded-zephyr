namespace embedded_zephyr;

import std;
import .internal.embedded_zephyr_core;

struct ZephyrTree {
    count:      i64    = 3,
    ids:        i64[8] = [10, 20, 30, 0, 0, 0, 0, 0],
    ready:      i64[8] = [1, 0, 1, 0, 0, 0, 0, 0],
    base_addrs: i64[8] = [1024, 2048, 4096, 0, 0, 0, 0, 0],
}

struct DeviceBinding {
    ok:        bool = false,
    rc:        i64  = 0,
    base_addr: i64  = 0,
}

fn zephyr_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid Zephyr device id"; }
    return "Zephyr device not found or not ready";
}

fn find_device(z: const ZephyrTree&, dev_id: i64) -> DeviceBinding {
    if !embedded_zephyr_core::id_positive(dev_id) {
        return DeviceBinding { ok: false, rc: 1, base_addr: 0 };
    }
    for i in 0..z.count {
        if z.ids[i] == dev_id && z.ready[i] == 1 {
            return DeviceBinding { ok: true, rc: 0, base_addr: z.base_addrs[(i) & 7] };
        }
    }
    return DeviceBinding { ok: false, rc: 2, base_addr: 0 };
}
