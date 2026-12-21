import std;
import proc_command from "..";

fn main() {
    var a: u8[>..] = [];
    for s in ["k", "run", "tests/child.k", "--", "two words"] { assert(proc_command::argument(a, s)); }
    assert(proc_command::argv_valid(a));
    assert(proc_command::argv_count(a) == 5);
    var arg4: u8[>..] = [];
    assert(proc_command::argv_get(a, 4, arg4));
    assert(arg4 == "two words");
    assert(!proc_command::argv_get(a, 5, arg4));
    assert(!proc_command::argv_valid(""));
    assert(proc_command::argv_count("") == 0);

    var out: u8[>..] = []; var err: u8[>..] = [];
    let id = proc_command::start(a, "");
    assert(proc_command::collect(id, out, err, 15000) == 0);
    assert(trim(out) == "two words");
    assert(!proc_command::argument(a, ""));

    var out2: u8[>..] = []; var err2: u8[>..] = [];
    assert(proc_command::run(a, "", out2, err2, 15000) == 0);
    assert(trim(out2) == "two words");

    var out3: u8[>..] = []; var err3: u8[>..] = [];
    let id3 = proc_command::start_in_dir(a, ".", "");
    assert(proc_command::collect(id3, out3, err3, 15000) == 0);
    assert(trim(out3) == "two words");
    print("E2E OK");
}
