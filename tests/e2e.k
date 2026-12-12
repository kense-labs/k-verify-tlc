import std;
import verify_tlc from "..";
import os;

fn main() {
    var jar: u8[>..] = []; var java: u8[>..] = [];
    assert(verify_tlc::classify(124, "Model checking completed. No error has been found.") == 0);
    if env("TLA2TOOLS_JAR", jar) && env("JAVA", java) {
        let name = str("Sample", random_seed()); let spec = str(name, ".tla"); let cfg = str(name, ".cfg");
        assert(write_file(cfg, "INIT Init\nNEXT Next\nINVARIANT Safe\n"));
        for i in 2 { let module = str("---- MODULE ", name, " ----\nEXTENDS Naturals\nVARIABLE x\nInit == x = 0\nNext == x' = 1\nSafe == x <= ", 1 - i, "\n====\n");
            assert(write_file(spec, module)); var log: u8[>..] = []; let result = verify_tlc::run_model(java, jar, spec, cfg, 20000, log);
            if result != (if i == 0 { 1 } else { -1 }) { print(log); }
            assert(result == (if i == 0 { 1 } else { -1 })); }
        assert(delete_file(spec) && delete_file(cfg)); }
    print("E2E OK");
}
