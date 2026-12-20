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
    assert(terminal_keys::keys_diagnostic(0) == "ok");
    assert(terminal_keys::keys_diagnostic(1) == "empty_input");
    assert(terminal_keys::keys_diagnostic(2) == "truncated_escape_sequence");
    assert(terminal_keys::keys_diagnostic(3) == "unknown_csi_sequence");
    assert(terminal_keys::keys_diagnostic(99) == "unknown_error");
    let cov_r_1 = terminal_keys::decode_key("");
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    let cov_bad2 = terminal_keys::decode_key("\x1bXA");
    assert(!cov_bad2.ok && cov_bad2.rc == 3);
    let cov_dn = terminal_keys::decode_key("\x1b[B");
    assert(cov_dn.ok && cov_dn.key_code == 1002);
    let cov_rt = terminal_keys::decode_key("\x1b[C");
    assert(cov_rt.ok && cov_rt.key_code == 1003);
    let cov_lt = terminal_keys::decode_key("\x1b[D");
    assert(cov_lt.ok && cov_lt.key_code == 1004);
    let cov_unk = terminal_keys::decode_key("\x1b[Z");
    assert(!cov_unk.ok && cov_unk.rc == 3);
    let cov_ctrl = terminal_keys::decode_key("\x03");
    assert(cov_ctrl.ok && cov_ctrl.ctrl && cov_ctrl.key_code == 99);
    print("E2E OK");
}
