import std;
import collab_mention from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let docs: const u8[:][16] = [
        "@alice",
        "hi @bob",
        "@a @b @c",
        "email user@host.com",
        "no mentions here",
        "@ alone",
        "hi @roy_1",
        "a@b @c",
        "",
        "@x1 @y2",
        "foo@bar.io baz@qux.io",
        "@_ok",
        "hello @team!",
        "test @123",
        "@",
        "",
    ];
    let exps: const bool[16] = [
        true, true, true, true, true, true, true, true,
        false, true, true, true, true, true, true, false,
    ];
    let wcnt: const i64[16] = [
        1, 1, 3, 0, 0, 0, 1, 1,
        0, 2, 0, 1, 1, 1, 0, 0,
    ];
    for i in 0..16 {
        let r = collab_mention::resolve_mentions(docs[i]);
        let post = if exps[i] { r.rc == 0 && r.mention_count == wcnt[i] } else { r.rc == 1 };
        law(i, exps[i], r.ok, post);
    }
}
