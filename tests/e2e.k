import std;
import proc_env from "..";
import os;

fn main() {
    let k = str("K_SNAPSHOT_", getpid()); var b: u8[>..] = [];
    assert(setenv(k, "abc") && proc_env::snapshot_env(k, b) && unsetenv(k));
    assert(!proc_env::snapshot_env(k, b) && b[..] == "abc");
    assert(setenv(k, "") && proc_env::snapshot_env(k, b) && unsetenv(k));
    print("E2E OK");
}
