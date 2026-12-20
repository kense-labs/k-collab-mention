import std;
import collab_mention from "..";

fn main() {
    let r = collab_mention::resolve_mentions("hi @alice and @bob mail a@b.com");
    assert(r.ok && r.mention_count == 2);

    let bad = collab_mention::resolve_mentions("");
    assert(!bad.ok && bad.rc == 1);
    assert(collab_mention::mention_diagnostic(bad.rc) == "empty_mention_input");
    print("E2E OK");
}
