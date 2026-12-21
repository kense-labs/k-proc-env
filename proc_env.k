namespace proc_env;

import std;
import os;

inline fn is_ident_start(c: u8) -> bool {
    return c == 95 || (c >= 65 && c <= 90) || (c >= 97 && c <= 122);
}

inline fn is_ident_cont(c: u8) -> bool {
    return is_ident_start(c) || (c >= 48 && c <= 57);
}

inline fn env_diagnostic(key: const u8[:]) -> const u8[:] {
    if key.len == 0 { return "missing key"; }
    if !is_ident_start(key[0]) { return "bad name"; }
    for i in 1..key.len {
        if !is_ident_cont(key[i]) { return "bad name"; }
    }
    return "";
}

inline fn is_valid_key(key: const u8[:]) -> bool {
    return env_diagnostic(key).len == 0;
}

inline fn snapshot_env(key: const u8[:], out: u8[>..]&) -> bool {
    if !is_valid_key(key) { return false; }
    var value: u8[>..] = [];
    if !env(key, value) { return false; }
    out.append(value);
    return true;
}

inline fn has_env(key: const u8[:]) -> bool {
    if !is_valid_key(key) { return false; }
    var value: u8[>..] = [];
    return env(key, value);
}

inline fn snapshot_or(key: const u8[:], fallback: const u8[:], out: u8[>..]&) -> bool {
    if !is_valid_key(key) { return false; }
    var value: u8[>..] = [];
    if env(key, value) {
        out.append(value);
    } else {
        out.append(fallback);
    }
    return true;
}

inline fn format_override(out: u8[>..]&, key: const u8[:], val: const u8[:]) -> bool {
    if !is_valid_key(key) { return false; }
    for c in val { if c == 0 { return false; } }
    out.append(key);
    out.push(61);
    out.append(val);
    out.push(0);
    return true;
}

inline fn parse_override(entry: const u8[:], key_out: u8[>..]&, val_out: u8[>..]&) -> bool {
    var eq: i64 = -1;
    for i in entry.len {
        let c = entry[i];
        if c == 0 { return false; }
        if c == 61 && eq < 0 { eq = i; }
    }
    if eq <= 0 { return false; }
    let k = entry[..eq];
    if !is_valid_key(k) { return false; }
    key_out.append(k);
    val_out.append(entry[eq + 1..]);
    return true;
}
