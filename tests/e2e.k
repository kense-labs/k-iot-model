import std;
import iot_model from "..";

fn main() {
    var cat = iot_model::ModelCatalog { .. };
    assert(iot_model::add_model(cat, 1, 10, 50));
    assert(iot_model::add_model(cat, 1, 20, 100));
    let r = iot_model::resolve_model(cat, 1, 20);
    assert(r.ok && r.max_hz == 100);

    let miss = iot_model::resolve_model(cat, 1, 99);
    assert(!miss.ok && miss.rc == 2);
    assert(iot_model::model_diagnostic(miss.rc) == "device_model_not_found");
    print("E2E OK");
}
