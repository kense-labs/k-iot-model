namespace iot_model_core;

import std;

inline fn valid_rate(hz: i64) -> bool {
    return hz > 0 && hz <= 1000;
}
