# Progress through batch 29

[English overview](README.md) · [中文说明](README.zh-CN.md)

## Changes over time

The table counts only groups with a named proof in the corresponding register. The denominator for every row is 2,336, using the final chapter grouping. Modules and named proofs are cumulative counts for the v5 topic library. Early batches had many models that had not yet been linked to sources in the register.

| Batch | Groups with a proof | Direct source records | Registered theorems | Lean modules | All named proofs |
|---:|---:|---:|---:|---:|---:|
| 17 | 19 | 24 | 18 | 219 | 3,479 |
| 18 | 428 | 478 | 366 | 234 | 3,698 |
| 19 | 743 | 795 | 625 | 245 | 3,965 |
| 20 | 1,057 | 1,111 | 940 | 259 | 4,280 |
| 21 | 1,383 | 1,448 | 1,260 | 275 | 4,603 |
| 22 | 1,395 | 1,461 | 1,274 | 276 | 4,617 |
| 23 | 1,697 | 1,776 | 1,604 | 289 | 4,947 |
| 24 | 1,970 | 2,072 | 1,903 | 304 | 5,247 |
| 25 | 2,209 | 2,342 | 2,188 | 318 | 5,541 |
| 26 | 2,323 | 2,546 | 2,395 | 331 | 5,748 |
| 27 | 2,323 | 2,805 | 2,701 | 347 | 6,054 |
| 28 | 2,323 | 2,918 | 2,910 | 360 | 6,263 |
| 29 | 2,323 | 2,929 | 3,030 | 369 | 6,383 |

The first count of 2,331 units treated the ten articles of General Laws chapter 106 as separate chapters and collapsed 29 whole-chapter regulatory records into 15 titles. The [recount script](verify_snapshot.py) groups entries by their complete chapter path. Historical counts above use the corrected keys. [Registers by batch](history/) allow the calculation to be repeated.

Relative to batch 22, the register now covers 928 additional groups and 1,468 additional source records. The topic library grew by 93 modules and 1,766 named proofs. 3,716 evidence rows represent 3,714 unique source–theorem pairs.

## Remaining work

| Scope | Single-group theorem available | Only shared proofs | No registered proof |
|---|---:|---:|---:|
| General Laws | 614 | 0 | 1 |
| CMR | 1,486 | 0 | 2 |
| Constitution | 223 | 0 | 10 |
| **Total** | 2,323 | 0 | 13 |

- Review the pending chapters and prioritize substantive conditions, exceptions and legal consequences. The ten constitutional entries are eight headings and two notes. Keep them visible in the inventory.
- Check each shared proof against the facts and exceptions of every linked provision. Strengthen individual worked examples into more general statements where appropriate.
- Resolve source boundaries, cross-references and versions. Of the 2,352 empty records, 189 have an upstream “in force” label requiring investigation.
- Before marking any provision fully reviewed, check the applicable text and all operative branches, conditions, exceptions, consequences and incorporated rules independently of the model.

## 进度说明

第 17 批开始逐项登记法源和定理。历史数字统一按章重算。与第 22 批相比，新增 928 个有证明的分组、1,468 个直接关联原文、1,766 个具名证明。登记了 3,030 个不同定理。整条语义验收仍为零。

[按组核对](data/coverage.csv) · [逐命题证据](data/evidence.csv) · [本地复验](VERIFY.md)
