import std;
import proc_env from "..";
import os;

fn main() {
    let k = str("K_SNAPSHOT_", getpid()); var b: u8[>..] = [];
    assert(proc_env::is_valid_key(k) && !proc_env::is_valid_key("1BAD") && !proc_env::is_valid_key(""));
    assert(setenv(k, "abc") && proc_env::has_env(k) && proc_env::snapshot_env(k, b) && unsetenv(k));
    assert(!proc_env::has_env(k) && !proc_env::snapshot_env(k, b) && b[..] == "abc");

    var fb: u8[>..] = [];
    assert(proc_env::snapshot_or(k, "def", fb) && fb[..] == "def");
    assert(!proc_env::snapshot_or("1BAD", "def", fb));

    var ov: u8[>..] = [];
    assert(proc_env::format_override(ov, "FOO_1", "bar=baz"));
    assert(ov == "FOO_1=bar=baz\0");
    var pk: u8[>..] = []; var pv: u8[>..] = [];
    assert(proc_env::parse_override("FOO_1=bar=baz", pk, pv) && pk == "FOO_1" && pv == "bar=baz");
    assert(!proc_env::parse_override("=val", pk, pv));

    assert(setenv(k, "") && proc_env::snapshot_env(k, b) && unsetenv(k));
    print("E2E OK");
}
