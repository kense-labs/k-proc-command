namespace proc_command;

import std;
import os;

inline fn argument(argv: u8[>..]&, s: const u8[:]) -> bool {
    if s.len == 0 { return false; }
    for c in s { if c == 0 { return false; } }
    argv.append(s); argv.push(0); return true;
}

inline fn argv_valid(argv: const u8[:]) -> bool {
    if argv.len < 2 || argv[0] == 0 || argv[argv.len - 1] != 0 { return false; }
    var prev_nul = false;
    for c in argv {
        if c == 0 {
            if prev_nul { return false; }
            prev_nul = true;
        } else {
            prev_nul = false;
        }
    }
    return true;
}

inline fn argv_count(argv: const u8[:]) -> i64 {
    if argv.len == 0 { return 0; }
    if !argv_valid(argv) { return -1; }
    var count: i64 = 0;
    for c in argv { if c == 0 { count += 1; } }
    return count;
}

inline fn argv_get(argv: const u8[:], index: i64, out: u8[>..]&) -> bool {
    if index < 0 || !argv_valid(argv) { return false; }
    var cur: i64 = 0;
    var start: i64 = 0;
    for i in argv.len {
        if argv[i] == 0 {
            if cur == index {
                out.append(argv[start..i]);
                return true;
            }
            cur += 1;
            start = i + 1;
        }
    }
    return false;
}

inline fn start_in_dir(argv: const u8[:], cwd: const u8[:], overrides: const u8[:]) -> i64 {
    if !argv_valid(argv) { return -1; }
    var data = str(argv); data.push(0);
    return proc_spawn_ex(data, cwd, overrides, true, "", true, true);
}

inline fn start(argv: const u8[:], overrides: const u8[:]) -> i64 {
    return start_in_dir(argv, "", overrides);
}

inline fn collect(id: i64, out: u8[>..]&, err: u8[>..]&, timeout_ms: i64) -> i32 {
    if id <= 0 { return -1; }
    defer proc_close(id);
    let begin = clock_ns();
    loop {
        let flags = proc_poll(id, 10);
        for j in 8 { let a = proc_read_out(id, out, 8192); let b = proc_read_err(id, err, 8192); if a <= 0 && b <= 0 { break; } }
        if (flags & 4) != 0 { break; }
        if flags < 0 || (clock_ns() - begin) / 1000000 >= timeout_ms { proc_kill(id, 9); proc_wait(id); return -2; }
    }
    while proc_read_out(id, out, 8192) > 0 {}
    while proc_read_err(id, err, 8192) > 0 {}
    return proc_wait(id);
}

inline fn run(argv: const u8[:], overrides: const u8[:], out: u8[>..]&, err: u8[>..]&, timeout_ms: i64) -> i32 {
    let id = start(argv, overrides);
    if id <= 0 { return -1; }
    return collect(id, out, err, timeout_ms);
}
