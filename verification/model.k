import std;
import proc_env from "..";
import os;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 128 {
        var k: u8[1] = [i as u8];
        var out = str("seed");
        let valid = contains("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ_", k[0]);
        let ok = proc_env::is_valid_key(k);
        var ov: u8[>..] = [];
        let ov_ok = proc_env::format_override(ov, k, "v");
        let post = if valid {
            ov_ok && ov.len == 4 && ov[0] == k[0] && ov[1] == 61 && ov[2] == 118 && ov[3] == 0
        } else {
            !ov_ok && ov.len == 0 && !proc_env::snapshot_env(k, out) && out[..] == "seed"
        };
        law(i, valid, ok, post);
    }
}
