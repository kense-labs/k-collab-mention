namespace collab_mention_core;

import std;

inline fn is_ident(c: u8) -> bool {
    let low = c >= 97 && c <= 122;
    let dig = c >= 48 && c <= 57;
    return low || dig || c == 95;
}
