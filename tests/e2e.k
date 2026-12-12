import std;
import proc_command from "..";

fn main() {
    var a:   u8[>..] = []; for s in ["k", "run", "tests/child.k", "--", "two words"] { assert(proc_command::argument(a, s)); }
    var out: u8[>..] = []; var err: u8[>..] = []; let id = proc_command::start(a, ""); assert(proc_command::collect(id, out, err, 15000) == 0); assert(trim(out) == "two words"); assert(!proc_command::argument(a, ""));
    print("E2E OK");
}
