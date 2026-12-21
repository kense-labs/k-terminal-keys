namespace terminal_keys;

import std;
import .internal.terminal_keys_core;

struct KeyEvent {
    ok:       bool = false,
    rc:       i64  = 0,
    key_code: i64  = 0,
    consumed: i64  = 0,
    ctrl:     bool = false,
}

inline fn keys_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_input"; }
    if rc == 2 { return "truncated_escape_sequence"; }
    if rc == 3 { return "unknown_csi_sequence"; }
    return "unknown_error";
}

inline fn decode_key(raw: const u8[:]) -> KeyEvent {
    if raw.len == 0 {
        return KeyEvent { ok: false, rc: 1, .. };
    }
    let b0 = raw[0];
    if b0 == 27 {
        if raw.len < 3 {
            return KeyEvent { ok: false, rc: 2, .. };
        }
        if raw[1] != 91 {
            return KeyEvent { ok: false, rc: 3, .. };
        }
        let code = terminal_keys_core::decode_csi_arrow(raw[2]);
        if code == 0 {
            return KeyEvent { ok: false, rc: 3, .. };
        }
        return KeyEvent { ok: true, rc: 0, key_code: code, consumed: 3, ctrl: false };
    }
    if b0 >= 1 && b0 <= 26 {
        return KeyEvent { ok: true, rc: 0, key_code: (b0 as i64) + 96, consumed: 1, ctrl: true };
    }
    return KeyEvent { ok: true, rc: 0, key_code: b0 as i64, consumed: 1, ctrl: false };
}
