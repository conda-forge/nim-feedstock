# Bundled dependency licenses (Nim 2.4.2)

Nim's release archive omits these dependency license files. The `.txt`
files in this directory are unmodified copies from the pinned upstream
revisions below. Refresh them when updating Nim or its bundled dependencies.

The compiler's checksums revision comes from `koch.nim`. Nimble's dependency
revisions come from the gitlinks at its pinned commit
`5798d2385808f6593afe77e4c36250c6ec63e53c` (also in `koch.nim`).

| Local file | Repository | Revision | Upstream file |
| --- | --- | --- | --- |
| checksums.txt | nim-lang/checksums | 5c132cd332cce5d64a0da9ac3e4c9664313dccb4 | LICENSE |
| zippy.txt | guzba/zippy | bcb8c1e1be6abb0a0e35a3c6040cdd9391cc993f | LICENSE |
| sat.txt | nim-lang/sat | e63eaea8baf00bed8bcd5a29ffd8823abb265b39 | LICENSE |
| chronos.txt | status-im/nim-chronos | 7acb4b7e6ffb7fb84d864df1b1dba5bf1a5bc875 | LICENSE-MIT |
| results.txt | arnetheduck/nim-results | b319652e98a198fa881ca70a76754c2dd6f09804 | LICENSE-MIT |
| stew.txt | status-im/nim-stew | 83eb1157963b7f49351dbdd858355fa990bbe23c | LICENSE-MIT |
| httputils.txt | status-im/nim-http-utils | f142cb2e8bd812dd002a6493b6082827bb248592 | LICENSE |
| nim-bearssl.txt | status-im/nim-bearssl | 38a5622be728fb083f6fe55c124502995b2f4e3d | LICENSE-MIT |

Download URLs have the form:
`https://raw.githubusercontent.com/<repository>/<revision>/<upstream-file>`.

Nimble's checksums revision `f8f6bd34bfa3fe12c64b919059ad856a96efcba0`
has a byte-identical LICENSE to `checksums.txt`, so one copy covers both.
For dual MIT/Apache-2.0 components, this package uses the MIT option.
Although httputils.nimble says Apache-2.0, its source headers explicitly
allow MIT and its upstream LICENSE is MIT; the original text is preserved.

Nim, Nimble, Nimony and the BearSSL C implementation have license files in
the source archive, which the recipe includes directly. The BearSSL C
license is separate from the Nim binding's license.

PubGrub's manifest declares BSD-3-Clause and its source headers contain
copyright notices, but the referenced `license.txt` is absent even from
the pinned Nimble repository. The recipe includes its manifest and main
module to preserve the existing declaration and notice. A definitive
standalone license text needs clarification upstream; none is invented here.
