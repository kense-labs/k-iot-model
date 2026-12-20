namespace core;

import std;

fn valid_rate(hz: i64) -> bool {
    return hz > 0 && hz <= 1000;
}
