# Progress through batch 22

[English overview](README.md) · [中文说明](README.zh-CN.md) · [Detailed Chinese report](PROGRESS.md)

## Changes over time

The table counts only groups with a named proof in the corresponding register. The denominator for every row is 2,336, using the final chapter grouping. Modules and named proofs are cumulative counts for the v5 topic library. Early batches had many models that had not yet been linked to sources in the register.

| Batch | Groups with a proof | Direct source records | Registered theorems | Lean modules | All named proofs |
|---:|---:|---:|---:|---:|---:|
| 17 | 19 | 24 | 18 | 219 | 3,479 |
| 18 | 428 | 478 | 366 | 234 | 3,698 |
| 19 | 743 | 795 | 625 | 245 | 3,965 |
| 20 | 1,057 | 1,111 | 940 | 259 | 4,280 |
| 21 | 1,383 | 1,448 | 1,260 | 275 | 4,603 |
| 22 | **1,395** | **1,461** | **1,274** | **276** | **4,617** |

The first count of 2,331 units treated the ten articles of General Laws chapter 106 as separate chapters and collapsed 29 whole-chapter regulatory records into 15 titles. The [recount script](verify_snapshot.py) groups entries by their complete chapter path. Historical counts above use the corrected keys. [Registers by batch](history/) allow the calculation to be repeated.

Since batch 17, 57 more modules and 1,138 more named proofs have been checked. Of 1,376 additional groups, 1,267 acquired new proofs and 109 were registered by matching earlier work. The 1,274 distinct registered theorems include 1,119 newer proofs and 155 older proofs. The published count excludes 70 mappings that depended only on seven shared predicates. The two repeated source–theorem pairs appear in the [source register](data/evidence.csv) and count only once.

## Remaining work

| Scope | Single-group theorem available | Only shared proofs | No registered proof |
|---|---:|---:|---:|
| General Laws | 194 | 160 | 261 |
| CMR | 717 | 101 | 670 |
| Constitution | 52 | 171 | 10 |
| **Total** | **963** | **432** | **941** |

- Review the pending chapters and prioritize substantive conditions, exceptions and legal consequences. The ten constitutional entries are eight headings and two notes. Keep them visible in the inventory.
- Check each shared proof against the facts and exceptions of every linked provision. Strengthen individual worked examples into more general statements where appropriate.
- Resolve source boundaries, cross-references and versions. Of the 2,352 empty records, 189 have an upstream “in force” label requiring investigation.
- Before marking any provision fully reviewed, check the applicable text and all operative branches, conditions, exceptions, consequences and incorporated rules independently of the model.

## 进度说明

第 17 批开始逐项登记法源与定理。第 18 批曾按旧口径报 437 组，统一按章计算为 428 组。至第 22 批，新增登记的 1,376 组中，1,267 组有新证明，109 组来自早期成果补登记。不能把登记增量都算成新证明。

打开[逐组明细](data/coverage.csv)可以区分单组定理和跨组定理。查看[逐项证据](data/evidence.csv)时，用 id 找原文，用 file 和 line 在 v5 目录下找 Lean 声明，用 claim 和 limit 核对主张及前提。整条验收目前为零。
