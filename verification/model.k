import std;
import iot_model from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var cat = iot_model::ModelCatalog { .. };
    iot_model::add_model(cat, 1, 10, 50);
    iot_model::add_model(cat, 2, 20, 100);
    var idx: i64 = 0;
    let vs: const i64[4] = [0, 1, 2, 3];
    let ms: const i64[4] = [0, 10, 20, 30];
    for vi in 0..4 {
        for mi in 0..4 {
            let exp = (vs[vi] == 1 && ms[mi] == 10) || (vs[vi] == 2 && ms[mi] == 20);
            let r = iot_model::resolve_model(cat, vs[vi], ms[mi]);
            let whz = if vs[vi] == 1 { 50 } else { 100 };
            let post = if exp { r.rc == 0 && r.max_hz == whz } else { r.rc > 0 && r.max_hz == 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
