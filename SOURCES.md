# Sources and scope

The inventory is a research snapshot assembled on December 20, 2026. The proof register is dated December 21, 2026. A capture date does not establish the legal effective date.

| Collection | Primary reference | Grouping in this project |
|---|---|---|
| Constitution of the Commonwealth | [General Court, Constitution](https://malegislature.gov/Laws/Constitution) | 233 entries, including headings and notes |
| Massachusetts General Laws | [General Court, General Laws](https://malegislature.gov/Laws/GeneralLaws) | 615 chapters with at least one nonempty record |
| Code of Massachusetts Regulations | [Massachusetts regulations](https://www.mass.gov/code-of-massachusetts-regulations-cmr) | 1,488 regulatory chapters |

The base data come from the [Tocqueville Civic Library](https://huggingface.co/datasets/tocqueville-civic-library/tocqueville), with supplements and cross-checks against public records. The early [General Laws snapshot](https://www.tocquevillelibrary.org/law/us-ma/gl) had 26,201 entries. The working inventory has 26,819 after supplementation, including 612 records under chapter 106. The other collections contain 18,286 CMR records and 233 constitutional records. Status labels, headings, and empty entries require separate review.

The [compressed working text](sources.jsonl.gz) has one JSON array per line, ordered as record ID, path, citation, text, SHA-256 of the UTF-8 text. The [inventory](data/inventory.csv) contains source URLs and initial processing status. Coverage labels are single for at least one unit-specific theorem, shared for shared results alone, and pending for an unregistered unit. Match the ID to the [evidence table](data/evidence.csv), then use the filename and line relative to `v5/` to inspect the Lean declaration. The [offline index](data/index.html) embeds the linked texts.

Session laws can help verify amendments. A complete historical session-law series, court decisions, court rules, local ordinances, federal law and individual administrative determinations fall outside this denominator. Some references point to an official landing page. A government website may now show a different edition.

## Prior work

The priority claim is confined to a publicly documented, Massachusetts-specific project combining **all three statewide collections, Lean 4 formalization, and an auditable register connecting individual sources to checked propositions across those collections**. It concerns the research design and its public implementation. It does not claim priority for collecting Massachusetts law, translating legislation into Lean, or analyzing a single provision.

The December 21, 2026 search included [GitHub repositories mentioning Massachusetts and law in Lean](https://github.com/search?q=Massachusetts+law+language%3ALean&type=repositories), the terms `"Massachusetts" "Lean 4" "CMR" in:readme` and `"General Laws" Massachusetts language:Lean in:readme`, and public web searches for Massachusetts statutory and regulatory formalization. We also inspected these related projects.

- [Lexifina's Massachusetts law history](https://github.com/lexifina/united-states-massachusetts-law/tree/41f98ff0e7a9e2dcc943fc6b9d51e756de924183) records the text and provenance of Massachusetts law. It was used for comparison. At that revision, 23,935 distinct General Laws identifiers could be matched to the 26,819-entry working inventory. The difference of 2,884 concerns identifiers, not a finding of 2,884 missing operative laws.
- [Lexifina's Lean US law](https://github.com/lexifina/lean-us-law) develops Lean representations and checks of US law. The reviewed material did not establish an earlier Massachusetts register meeting all three criteria above.
- [Lean Law Core](https://github.com/CarterCole/lean-law-core) provides shared definitions for representing legislation in Lean.

No search establishes absolute priority. Earlier work may be unindexed, private, differently named, or embedded in another project. Please open an issue with dated evidence if you know of an earlier match.

## Version and interpretation checks

- [Environmental deadlines and an attachment mismatch](SOURCES.md#version-and-interpretation-checks). The 314 CMR 16 example used the substantive document, not the two-page review note attached in the original metadata.
- [Witness age and asset exemptions](v5/accrual/Witnesses.lean). Two records retain older disability terminology. The age and dollar thresholds in the example are unaffected by that wording change.
- [Motorcycle test-site slopes and feed labels](v5/transportRegs/Road.lean). The interpretation of alternative units and boundary values matters.

The original PDF archive, execution logs and local databases are excluded. The HTML index, Lean verification and coverage recount can run without them. Source text and third-party materials retain their respective provenance. No official endorsement is implied.
