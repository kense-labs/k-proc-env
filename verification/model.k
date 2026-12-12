import std;
import proc_env from "..";
import os;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 128 { var k: u8[1] = [i as u8]; var out = str("seed");
        let valid = contains("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ_", k[0]);
        let ok = proc_env::env_diagnostic(k).len == 0;
        let post = if valid { true } else { !proc_env::snapshot_env(k, out) && out[..] == "seed" };
        law(i, valid, ok, post); }
}
