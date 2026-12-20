import std;
import terminal_keys from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for k in 0..24 {
        let m = k % 12;
        let inp: const u8[:] = if m == 0 { "" }
            else if m == 1 { "\x1b" }
            else if m == 2 { "\x1b[" }
            else if m == 3 { "\x1b[Z" }
            else if m == 4 { "\x1bOA" }
            else if m == 5 { "\x1b[A" }
            else if m == 6 { "\x1b[B" }
            else if m == 7 { "\x1b[C" }
            else if m == 8 { "\x1b[D" }
            else if m == 9 { "a" }
            else if m == 10 { "\x03" }
            else { "Z" };
        let exp = m >= 5;
        let r = terminal_keys::decode_key(inp);
        let post = if exp {
            if m >= 5 && m <= 8 {
                r.rc == 0 && r.consumed == 3 && r.key_code == 1001 + (m - 5)
            } else if m == 10 {
                r.rc == 0 && r.consumed == 1 && r.ctrl && r.key_code == 99
            } else {
                r.rc == 0 && r.consumed == 1 && !r.ctrl && r.key_code > 0
            }
        } else {
            r.rc > 0 && r.consumed == 0
        };
        law(idx, exp, r.ok, post);
        idx += 1;
    }
}
