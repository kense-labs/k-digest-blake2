import std;
import digest_blake2 from "..";
fn main() {
    var out = str("");
    assert(digest_blake2::keyed_hash("BLAKE2s", "", "abc", 32, out) == 0 && out[..] == "\x50\x8c\x5e\x8c\x32\x7c\x14\xe2\xe1\xa7\x2b\xa3\x4e\xeb\x45\x2f\x37\x45\x8b\x20\x9e\xd6\x3a\x29\x4d\x99\x9b\x4c\x86\x67\x59\x82");
    out.clear(); assert(digest_blake2::keyed_hash("BLAKE2b", "", "abc", 64, out) == 0 && out[..] == "\xba\x80\xa5\x3f\x98\x1c\x4d\x0d\x6a\x27\x97\xb6\x9f\x12\xf6\xe9\x4c\x21\x2f\x14\x68\x5a\xc4\xb7\x4b\x12\xbb\x6f\xdb\xff\xa2\xd1\x7d\x87\xc5\x39\x2a\xab\x79\x2d\xc2\x52\xd5\xde\x45\x33\xcc\x95\x18\xd3\x8a\xa8\xdb\xf1\x92\x5a\xb9\x23\x86\xed\xd4\x00\x99\x23");
    var st = digest_blake2::State { .. }; assert(digest_blake2::init(st, "BLAKE2b", "key", 17) == 0);
    let data: u8[257] = [7; 257]; assert(digest_blake2::update(st, data[0..128]) == 0);
    assert(digest_blake2::blake2_diagnostic(digest_blake2::init(st, "BLAKE2", "key", 17)) == "unsupported algorithm");
    assert(digest_blake2::update(st, data[128..]) == 0 && digest_blake2::finish(st, out) == 0 && out[64..] == "\x3f\x90\x61\x39\x7a\x44\x59\x93\xc4\xa0\x2d\x74\x1c\x1d\xae\xa0\xa9");
    assert(digest_blake2::finish(st, out) == 3 && out.len == 81);
    print("E2E OK");
}
