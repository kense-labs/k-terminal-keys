import std;
import terminal_keys from "..";

fn main() {
    let up = terminal_keys::decode_key("\x1b[A");
    assert(up.ok && up.key_code == 1001 && up.consumed == 3 && !up.ctrl);

    let trunc = terminal_keys::decode_key("\x1b[");
    assert(!trunc.ok && trunc.rc == 2 && trunc.consumed == 0);
    assert(terminal_keys::keys_diagnostic(trunc.rc) == "truncated_escape_sequence");

    let ch = terminal_keys::decode_key("q");
    assert(ch.ok && ch.key_code == 113 && ch.consumed == 1 && !ch.ctrl);
    print("E2E OK");
}
