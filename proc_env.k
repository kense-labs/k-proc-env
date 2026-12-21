namespace proc_env;

import std;
import os;

inline fn env_diagnostic(key: const u8[:]) -> const u8[:] {
    if key.len == 0 { return "missing key"; }
    for i in key.len {
        let c = key[i];
        if !(c == 95 || (c >= 65 && c <= 90) || (c >= 97 && c <= 122) || (i > 0 && c >= 48 && c <= 57)) { return "bad name"; } }
    return "";
}
inline fn snapshot_env(key: const u8[:], out: u8[>..]&) -> bool {
    if env_diagnostic(key).len != 0 { return false; }
    var value: u8[>..] = [];
    if !env(key, value) { return false; }
    out.append(value); return true;
}
