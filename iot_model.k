namespace iot_model;

import std;
import .internal.iot_model_core;

struct ModelCatalog {
    count:   i64     = 0,
    vendors: i64[16] = [0; 16],
    models:  i64[16] = [0; 16],
    max_hz:  i64[16] = [0; 16],
}

struct ModelSpec {
    ok:     bool = false,
    rc:     i64  = 0,
    max_hz: i64  = 0,
}

inline fn model_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_vendor_or_model_id"; }
    return "device_model_not_found";
}

inline fn add_model(cat: ModelCatalog&, vendor_id: i64, model_id: i64, max_hz: i64) -> bool {
    if vendor_id <= 0 || model_id <= 0 || !iot_model_core::valid_rate(max_hz) || cat.count >= 16 { return false; }
    let i = cat.count;
    let ii = i & 15;
    cat.vendors[ii] = vendor_id; cat.models[ii] = model_id; cat.max_hz[ii] = max_hz;
    cat.count = i + 1;
    return true;
}

inline fn resolve_model(cat: ModelCatalog&, vendor_id: i64, model_id: i64) -> ModelSpec {
    if vendor_id <= 0 || model_id <= 0 {
        return ModelSpec { ok: false, rc: 1, .. };
    }
    for i in 0..16 {
        if i >= cat.count { break; }
        if cat.vendors[i] == vendor_id && cat.models[i] == model_id {
            return ModelSpec { ok: true, rc: 0, max_hz: cat.max_hz[i] };
        }
    }
    return ModelSpec { ok: false, rc: 2, .. };
}
