namespace collab_mention;

import std;
import .internal.collab_mention_core;

struct MentionSummary {
    ok:            bool = false,
    rc:            i64  = 0,
    mention_count: i64  = 0,
}

inline fn mention_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "empty_mention_input";
}

inline fn resolve_mentions(text: const u8[:]) -> MentionSummary {
    if text.len == 0 {
        return MentionSummary { ok: false, rc: 1, .. };
    }
    var cnt: i64 = 0;
    var i:   i64 = 0;
    while i >= 0 && i < text.len {
        if text[i] == 64 && (i == 0 || text[i - 1] == 32) {
            var j = i + 1;
            while j < text.len && collab_mention_core::is_ident(text[j]) { j += 1; }
            if j > i + 1 { cnt += 1; }
            i = j;
        } else {
            i += 1;
        }
    }
    return MentionSummary { ok: true, rc: 0, mention_count: cnt };
}
