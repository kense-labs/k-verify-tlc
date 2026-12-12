namespace verify_tlc;

import std;
import os;

fn execute(args: const u8[:][:], timeout: i64, log: u8[>..]&) -> i64 {
    if timeout <= 0 { return -1; }
    var argv: u8[>..] = []; for arg in args { if arg.len == 0 || contains(arg, 0) { return -1; } argv.append(arg); argv.push(0); } argv.push(0);
    let path = str("check-", random_seed(), ".log"); if file_exists(path) { return -1; }
    let id = spawn(argv, path, "", timeout); if id <= 0 { return -1; }
    let status = wait(id as u64); child_close(id as u64);
    let ok = read_file(path, log); delete_file(path); return if ok { status as i64 } else { -1 };
}

fn classify(code: i64, text: const u8[:]) -> i64 {
    if find(text, "Invariant ") >= 0 && find(text, " is violated.") >= 0 { return -1; }
    if code != 0 || find(text, "Model checking completed. No error has been found.") < 0 { return 0; }
    for row in split(text, '\n') {
        let n, rest, ok = split_once(row, " states generated, ");
        if ok { let states, valid = parse_int(trim(n)); if valid && states > 0 && find(rest, "0 states left on queue.") >= 0 { return 1; } } }
    return 0;
}
fn run_model(java: const u8[:], jar: const u8[:], spec: const u8[:], cfg: const u8[:], ms: i64, log: u8[>..]&) -> i64 {
    if log.len > 0 { return 0; }
    let code = execute([java, "-cp", jar, "tlc2.TLC", "-workers", "1", "-config", cfg, spec], ms, log);
    return classify(code, log);
}
