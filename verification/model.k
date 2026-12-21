import std;
import proc_command from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 256 {
        var x = i % 64; let alpha: u8[4] = [0, 32, 120, 34]; var a: u8[>..] = []; var b: u8[>..] = [];
        var ok = i / 64 > 0; for j in i / 64 { if x % 4 == 0 { ok = false; } a.push(alpha[x % 4]); x /= 4; }
        let ret = proc_command::argument(b, a);
        var got: u8[>..] = [];
        let post = if ok {
            b.len == a.len + 1 && b[..a.len] == a && b[a.len] == 0
                && proc_command::argv_valid(b) && proc_command::argv_count(b) == 1
                && proc_command::argv_get(b, 0, got) && got == a
        } else {
            b.len == 0 && !proc_command::argv_valid(b) && proc_command::argv_count(b) == 0
        };
        law(i, ok, ret, post);
    }
}
