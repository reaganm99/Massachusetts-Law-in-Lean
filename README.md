# Massachusetts Law in Lean

[中文介绍](README.zh-CN.md) · [Coverage by chapter](data/coverage.csv) · [Proof evidence](data/evidence.csv) · [Reproduce the results](VERIFY.md) · [Sources and scope](SOURCES.md)

**A statewide Lean 4 formalization of Massachusetts law, in progress.** The project covers the Massachusetts Constitution, the General Laws and the Code of Massachusetts Regulations (CMR). For each registered result you can trace a legal question to its source text, modeling assumptions, Lean theorem, and remaining interpretive issues.

To our knowledge, this is the **first public Massachusetts-focused Lean project** to combine a statewide inventory of all three sources with a reproducible, provision-to-theorem register across them. [Our search and the scope of this claim](SOURCES.md#prior-work) are documented separately.

## What has been proved?

**Snapshot of December 21, 2026 · Batch 22 · Lean 4.24.0**

| Source | Units with a proof | Coverage | Pending | Text records linked to proofs |
|---|---:|---:|---:|---:|
| Constitution | 223 / 233 | 95.71% | 10 | 223 / 233 |
| General Laws | 354 / 615 | 57.56% | 261 | 400 / 24,620 |
| Regulations | 818 / 1,488 | 54.97% | 670 | 838 / 18,133 |
| **All three** | **1,395 / 2,336** | **59.72%** | **941** | **1,461 / 42,986** |

A unit is a statutory chapter, a regulatory chapter, or one constitutional entry in the snapshot. A unit counts once when at least one substantive proposition or worked example is linked to its text and checked in Lean. Of the 1,395 units, [963 have a theorem linked only to that unit and 432 rely exclusively on shared theorems](data/coverage.csv).

**3.40% of nonempty text records have a direct proof link.** Whole-provision semantic review is a separate milestone. No provision has yet passed that review. The inventory includes historical material, headings and notes. The project makes no claim that every current Massachusetts law has been collected or verified.

## A counterexample you can check

Suppose the commissioner requests review on day zero and receives a recommendation on day 29. Can a determination meet both deadlines?

[310 CMR 40.0932(5)(c)6–8, p. 195](https://www.mass.gov/doc/310-cmr-40-massachusetts-contingency-plan/download#page=195) requires at least 60 days between the request and determination and a decision no later than 30 days after receipt. The arithmetic gives a last day of 59. But [310 CMR 40.0008(1), p. 39](https://www.mass.gov/doc/310-cmr-40-massachusetts-contingency-plan/download#page=39) can move a deadline to the next business day.

| Request | Day 59 | Latest day after adjustment | Feasible decision |
|---|---|---:|---|
| Monday | Thursday | 59 | None |
| Thursday | Sunday | 60 | Monday, day 60 |

The [Lean proof](v5/filing/Deadlines.lean#L67-L92) shows that a feasible decision date exists exactly when the receipt day plus the allowed extension is at least 30. The Thursday example refutes the claim that receipt on day 29 **always** makes compliance impossible. This assumes the same determination, only weekend closures, an open Monday and no special order or draft procedure. A special order or a draft procedure could change the analysis.

```sh
lean v5/filing/Deadlines.lean
```

Other examples include [the age of caregiver authorization witnesses](v5/accrual/Witnesses.lean#L14-L43) and [metric and imperial slope limits](v5/transportRegs/Road.lean#L10-L13).

## How to read the numbers

| Stage | Result | What was checked |
|---|---:|---|
| [Inventory](data/inventory.csv) | 45,338 records | 42,986 have text. 2,352 are empty, including status entries. |
| [Initial translation](v3/stats.json) | 42,100 records with candidates | The other nonempty records comprise 784 text-only and 102 quarantined records. |
| [Generated Lean](v3/checked.csv) | 364 modules, 500,079 segments | 315,479 segments contain candidate rules. Generated tests use synthetic facts. |
| [Topic proofs](PROGRESS.md) | 1,274 distinct registered theorems | 1,655 distinct source–theorem pairs, with assumptions and scope. |
| [Technical verification](VERIFY.md) | 276 modules, 4,617 named proofs | Includes auxiliary results. Local and DGX Spark rebuilds agree on 85 checksums. |

For a searchable offline view, download the repository, extract it and open [the HTML index](data/index.html). It contains the linked source texts and Lean declarations. Many explanatory notes are in Chinese. For a machine-readable breakdown see [the progress report](PROGRESS.md).

The next priorities are the 261 statutory and 670 regulatory chapters without registered results, independent review of shared proofs, and whole-provision validation. Eight constitutional headings and two notes remain in the denominator. No exhaustive all-pairs conflict search has been performed.

This research snapshot is unofficial. Check the applicable official version and the assumptions of each model before drawing legal conclusions.
