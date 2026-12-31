# Massachusetts Law in Lean

[中文介绍](README.zh-CN.md) · [Coverage by chapter](data/coverage.csv) · [Proof evidence](data/evidence.csv) · [Reproduce the results](VERIFY.md) · [Sources and scope](SOURCES.md)

**A statewide Lean 4 formalization of Massachusetts law, in progress.** The project covers the Massachusetts Constitution, the General Laws and the Code of Massachusetts Regulations (CMR). For each registered result you can trace a legal question to its source text, modeling assumptions, Lean theorem, and remaining interpretive issues.

To our knowledge, this is the **first public Massachusetts-focused Lean project** to combine a statewide inventory of all three sources with a reproducible, provision-to-theorem register across them. [Our search and the scope of this claim](SOURCES.md#prior-work) are documented separately.

## What has been proved?

**Snapshot of December 31, 2026 · Batch 66 · Lean 4.24.0**

| Source | Units with a proof | Coverage | Pending | Text records linked to proofs |
|---|---:|---:|---:|---:|
| Constitution | 223 / 233 | 95.71% | 10 | 223 / 233 |
| General Laws | 614 / 615 | 99.84% | 1 | 24,019 / 24,620 |
| Regulations | 1,487 / 1,488 | 99.93% | 1 | 12,078 / 18,133 |
| **All three** | **2,324 / 2,336** | **99.49%** | **12** | **36,320 / 42,986** |

A unit is a statutory chapter, a regulatory chapter, or one constitutional entry in the snapshot. A unit counts once when at least one substantive proposition or worked example is linked to its text and checked in Lean. [Each of these 2,324 units](data/coverage.csv) has at least one theorem linked only to that unit. Other theorems connect multiple units.

**84.49% of nonempty text records have a direct proof link.** Whole-provision semantic review is a separate milestone. No provision has yet passed that review. The inventory includes historical material, headings and notes. The project makes no claim that every current Massachusetts law has been collected or verified.

**Additional regulations.** A separate collection contains 675 files or extracts, including alternative editions and supporting materials. We linked 609 agency files to 874 additional checked propositions. [Browse these results](PROGRESS.md#additional-regulations). The chapter percentages and text links above use the original snapshot. The build total includes both collections.

## What does Lean actually check?

Consider a student who asks for an appeal on day 5 under [chapter 71, §37H½](https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter71/Section37H1~2). The two paragraphs give the same time to request an appeal. One measures the hearing deadline from the request, the other from the expulsion.

1. **Translate.** Write `r` for the request day and `h` for the hearing day. Assume the action takes effect on day zero and a hearing cannot precede its request. Both models require `r ≤ 5` and `r ≤ h`. The suspension paragraph gives `h ≤ r + 3`. The expulsion paragraph gives `h ≤ 3`.
2. **Prove.** [Lean checks every integer request day](v5/school43/School43.lean#L5-L46). On days 4 and 5, and only those days, a timely request permits a schedule under the suspension paragraph but none under the literal expulsion model. The model also checks the five-day decision period.
3. **Review.** Check the starting events, the order of events, and the separate grounds for each action against the source. A proof cannot decide what remedy follows, whether an alternative reading controls, or whether a real request is valid.

The [progress report](PROGRESS.md) includes a case where changing the notice dates reverses a timing comparison.

## Does exactly 1.5% count?

For affordable housing, [G.L. c. 40B, §20](https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40B/Section20) includes land shares of **1.5% or more**. [760 CMR 56.03(3)(b)](https://www.mass.gov/regulations/760-CMR-5600-comprehensive-permit-low-or-moderate-income-housing) introduces its calculation with **more than 1.5%**. The [state calculation guide](https://www.mass.gov/doc/guidelines-for-calculating-general-land-area-minimum-0/download#page=1) reproduces the latter wording.

| Eligible land | Net land | Exact share | Statutory wording | Regulatory wording |
|---:|---:|---:|---|---|
| 30 acres | 2,000 acres | 1.5% | Meets threshold | Below required share |
| 30.01 acres | 2,000 acres | 1.5005% | Meets threshold | Meets threshold |

[The Lean model](v5/zoning37/Housing.lean#L212-L233) holds the acreage definitions constant and tests how each comparison affects the same [§23](https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40B/Section23) decision rule. Assume 900 eligible units out of 10,000, one acre of qualifying annual construction, an unreasonable denial and no independent basis for consistency with local needs. Only the first row changes the modeled result. A display rounded to 1.50% cannot distinguish these cases. This isolates a wording difference without deciding how a court would reconcile the texts.

## Can a new legal argument justify a second hearing?

Suppose a taxpayer has already had a pre-assessment conference. At the abatement stage, the taxpayer asks to raise a legal issue that was never discussed. All the facts and precedents were available at the first conference. Assume a timely application, a possible adverse decision and no other procedural obstacle.

Two adjacent paragraphs of [G.L. c. 62C, §37](https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section37) describe a hearing on request. The second adds conditions after a prior hearing and names new facts or legal precedent. The [Department of Revenue's explanation of the amendment](https://www.mass.gov/technical-information-release/tir-03-18-changes-to-gl-c-62c-contained-in-the-fiscal-year-2004-budget) describes this as a prerequisite. [830 CMR 62C.37.1(7)](https://www.mass.gov/regulations/830-CMR-62c371-abatements) and [AP 627](https://www.mass.gov/administrative-procedure/ap-627-applications-for-abatement) also mention a new issue that was never considered.

[One proof](v5/advance37/Review37.lean) shows what happens if each statutory paragraph is treated as sufficient on its own. The broader one then controls every result. [A second proof](v5/hearings37/Hearing37.lean) compares the narrower paragraph with the regulation. Their lists of grounds differ exactly when the new issue stands alone after a prior hearing. Whether a particular argument qualifies as a new issue remains a question of interpretation. Failure to meet a sufficient condition does not establish a prohibition.

## What if seven of 125 gas meters fail?

In the [Massachusetts sampling table, page 7](https://www.mass.gov/doc/220-cmr-3600-12-11-20/download#page=7), a lot of 1,201 to 3,200 new meters calls for a sample of 125. Six defective meters is the maximum for acceptance. Eight is the minimum that requires rejection under the table. **Seven exceeds the first threshold and falls short of the second.**

[Lean checks all eleven rows](v5/defects36/MeterPlan.lean) and identifies exactly one such combination of row and count. The note counts defective meters, so a meter with two defects still counts once. The gap concerns the two numerical tests alone. Section 36.05 addresses lots that are not accepted, and §36.08(6)(c) separately addresses critical defects. Seven does not authorize acceptance.

## How many months enter a penalty comparison?

An [expired February 2026 amendment](https://www.mass.gov/regulations/830-CMR-62c16b1-advance-payments-of-sales-and-use-tax-and-room-occupancy-excise-emergency-regulation-expired) compares assessed penalties with a hypothetical twelve months of zero advance payments. Under the [ordinary formula in §(6)(a)–(c)](https://www.mass.gov/regulations/830-CMR-62c16b1-advance-payments-of-sales-and-use-tax-and-room-occupancy-excise), increasing a timely advance cannot increase the penalty when tax obligations are fixed. [Lean proves](v5/hardship36/Hardship36.lean) that the strict comparison cannot succeed if both sides use the same twelve months and there are no other adjustments.

Using a longer assessment period changes the answer. In a hypothetical ledger, thirteen months yield $1,200 against a twelve-month benchmark of $600. If $900 of the penalties has been paid, the $600 difference exceeds the $300 outstanding balance. The example tests whether the difference and the cap can both apply literally. It leaves the agency's interpretation, separate evidence of hardship and discretion over relief open.

## Can a fuel surcharge formula give a negative number?

Yes, in the [December 2023 towing regulation, 220 CMR 272.05](https://www.mass.gov/doc/220-cmr-27200-rates-for-the-towing-of-motor-vehicles-effective-december-13-2023/download#page=3). Suppose the first three Monday diesel prices are each $3.200 per gallon. The average exceeds the $3.196 trigger. Yet the [formula on page 4](https://www.mass.gov/doc/220-cmr-27200-rates-for-the-towing-of-motor-vehicles-effective-december-13-2023/download#page=4) gives a factor of about **−0.03454%**.

The [Lean proof](v5/utility34/Towing34.lean#L4-L38) identifies every such case when each price is quoted to three decimals. The sum of the three prices must fall between $9.589 and $9.652 inclusive. The formula subtracts 6.8%, slightly more than the embedded $8.92 divided by $132. Subtracting that exact ratio instead would align the sign change with the trigger. This last calculation tests a hypothetical edit.

The regulation makes use of the surcharge voluntary. The model assumes no intermediate rounding or zero floor. It establishes neither an actual negative charge nor a right to a refund. The [later rulemaking proposal, pp. 19–20](https://www.mass.gov/doc/dpu-26-70-order-opening-rulemaking/download#page=20) is separate.

## One payroll, two amounts

In [830 CMR 63.38.2(3)(b)4, Example 2](https://www.mass.gov/regulations/830-CMR-63382-apportionment-of-income-of-airlines), the Massachusetts Department of Revenue gives two answers for the same share of $20 million in flight payroll. The prose assigns **$12,088,000** to Massachusetts. The calculation uses **$12,084,000**. The $4,000 difference concerns a worked example, not a tax bill.

The [three Lean proofs](v5/taxB33/Apportion.lean#L14-L44) start with the aircraft values and departure counts in Example 1. The weighted share is exactly (90/240) × (1,000/2,000) + (150/240) × (800/1,200) = 29/48. Rounding to the nearest basis point gives 60.42%, which reproduces the calculation. The prose uses 60.44%. Without intermediate rounding the allocated amount lies between $12,083,333 and $12,083,334. We test a rounding convention without assuming it is required.

**Why checking only the final answer misses the discrepancy.** Add $10 million of Massachusetts nonflight payroll and divide by $45 million of total payroll. Both figures give **0.4908** to four decimal places. In fact, [every whole-dollar amount from $12,083,750 through $12,088,249](v5/flight36/Flight36.lean) gives that result when ties round up. The two figures separate at five places, 0.49076 and 0.49084. Keeping 29/48 exact until the last step gives 53/108, which rounds to **0.4907** at four places.

## Which two numbers go into a readability score?

[211 CMR 143.03, page 2](https://www.mass.gov/doc/211-cmr-14300-credit-insurance-disclosure-requirements/download#page=2) requires a Flesch score of at least 50 for the written credit insurance disclosures it covers. Paragraph (2)(d) asks for a sum of (a) and (b). But (a) determines which text to analyze. The two numerical terms appear in (b) and (c).

The [Lean model](v5/carriers32/Filings.lean#L82-L94) keeps the missing input unresolved. It then tests the two numerical terms specified in [chapter 175, §2B](https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section2B), which the regulation cites. For a complete text of 100 words in five sentences, 161 syllables yield 50.329 and 162 yield 49.483. One syllable changes the unrounded threshold result. This test leaves the wording, any official correction and the separate layout requirements open.

## What happens at exactly $4,000?

[211 CMR 133.07, page 3](https://www.mass.gov/doc/211-cmr-13300-standards-for-the-repair-of-damaged-motor-vehicles/download#page=3) sets minimum intensified appraisal rates for three types of motor vehicle claims. The two brackets cover estimated repairs below $4,000 and above $4,000. The [proof](v5/carriers32/Filings.lean#L41-L49) isolates the missing equality case. It also shows why pooling can undercount. Five vehicles in each bracket require at least two and four appraisals respectively. Adding the fractional requirements before rounding gives just five. The gap alone establishes no exemption.

## Can a class number survive a change of edition?

[950 CMR 65.00](https://www.mass.gov/regulations/950-CMR-6500-classification-of-goods-and-services) referred to the Nice classification for the former chapter 110B. Compare three services in [WIPO’s eighth edition, PDF p. 32](https://www.wipo.int/export/sites/www/classifications/nice/en/pdf/8_alphabetical_list.pdf#page=32) and [ninth edition, PDF p. 34](https://www.wipo.int/documents/d/classification-nice/docs-en-9engp1.pdf#page=34). Legal services moved from class 42 to 45. Software development stayed in 42 and protective security stayed in 45. [Lean shows why no conversion based solely on the old number can work](v5/nice30/Nice.lean#L4-L77). The model tests two edition inputs. [The 2006 act](https://malegislature.gov/Laws/SessionLaws/Acts/2006/Chapter195) repealed chapter 110B and protected pending matters.

For a separate fee test, keep the [Massachusetts filing rate](https://www.mass.gov/doc/950-cmr-62-trademark-administration-general-provisions-and-definitions/download#page=4) at $50 per class. Replace only the [state table](https://www.sec.state.ma.us/divisions/corporations/filing-by-subject/trademarks/corporations-about-trademarks.htm) with the ninth edition. For a single mark used for legal services and software development, the modeled fee rises from $50 to $100. For legal and protective security services, it falls from $100 to $50. [The proof](v5/nice30/Nice.lean#L80-L157) also shows when the fee stays the same despite a changed class. [Chapter 110H, §10](https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110H/Section10) qualifies conformity to the federal classification by practicability. The substitution is hypothetical.

## How many members sit on an area board?

[Chapter 18B, §13](https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter18B/Section13) sets the size of a children and families area board at **23**. [110 CMR 15.01 and 15.02(1)](https://www.mass.gov/doc/110-cmr-15-area-boards-and-statewide-advisory-council/download#page=1) cite that section and specify **21**. The regulation distinguishes these boards from the statewide advisory council.

[Lean rules out a common headcount](v5/public26/Public26.lean#L28-L51) for the same fully constituted board if both requirements apply at once. The result depends on those assumptions. Section 15.03(6) allows temporary suspension of some membership requirements. Its reach and any actual authorization need checking. [Section 14](https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter18B/Section14) separately calls for 21 appointments from a timely list. Whether those exhaust all seats is a different question.

[The 2008 act, §§37–38](https://malegislature.gov/Laws/SessionLaws/Acts/2008/Chapter176) replaced §13 and updated cross-references in §14. [The appointment model](v5/council29/Council.lean#L74-L105) distinguishes a late or missing list from a timely list. Replacing rejected names one for one still leaves two seats to explain.

### Who counts in the majority?

Seven members attend an area board meeting to adopt a written rule. Three vote in favor, two vote against and two abstain. The proposal has a majority of the five voting members under [110 CMR 15.04, p. 2](https://www.mass.gov/doc/110-cmr-15-area-boards-and-statewide-advisory-council/download#page=2). It lacks a majority of the seven present under [15.08, p. 3](https://www.mass.gov/doc/110-cmr-15-area-boards-and-statewide-advisory-council/download#page=3).

[Lean characterizes every such split](v5/council29/Meetings.lean#L5-L79). With a quorum, the margin of support must be positive and no larger than the abstention count. Section 15.08 states a sufficient condition for passage. Inferring rejection from its failure requires an extra premise. The model separates those readings and leaves the approval process open.

The **statewide council** raises another question. [Section 16](https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter18B/Section16) provides for one elected member per area board. [Regulation 15.16, p. 5](https://www.mass.gov/doc/110-cmr-15-area-boards-and-statewide-advisory-council/download#page=5) specifies 45 members including five appointees. [The count works with 40 elected and five additional appointees](v5/council29/Council.lean#L4-L47) if §16 allows additional members. An exhaustive reading precludes the five extra seats. This tests a reading of the texts without assuming an actual roster.

## Can a reinstatement applicant meet both conditions?

[249 CMR 3.04(3)(c), page 3](https://www.mass.gov/doc/249-cmr-3-application-and-licensure/download#page=3) concerns podiatry licenses that lapsed more than five years ago. The opening clause excludes applicants who meet (b). Item 1 requires them to meet all of (b). With identical scope and timing the branch is unreachable.

[Lean proofs and witnesses](v5/practice25/Practice25.lean#L232-L285) distinguish two readings. If item 1 imports just the documentation requirements, a competent applicant with complete paperwork but insufficient out-of-state practice can qualify in the model. If intake and decision occur at different times, an applicant missing only a certificate can supply it later. Which reading the board uses remains open.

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

### Can a provisional transfer always be credited against debt?

[Chapter 62D, §5](https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62D/Section5) describes escrow. [Section 2](https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62D/Section2) specifies the final threshold. With a $50 refund and a $50 certified debt, a one-cent reduction at the hearing matters **if the threshold is reapplied to the adjusted amount**. The [model](v5/civilTerms/Offset.lean) separates those stages, a judicial stay, and the available balance. This is an explicit interpretation to test.

## How to read the numbers

| Stage | Result | What was checked |
|---|---:|---|
| [Inventory](data/inventory.csv) | 45,338 records | 42,986 have text. 2,352 are empty, including status entries. |
| [Initial translation](v3/stats.json) | 42,100 records with candidates | The other nonempty records comprise 784 text-only and 102 quarantined records. |
| [Generated Lean](v3/checked.csv) | 364 modules, 500,079 segments | 315,479 segments contain candidate rules. Generated tests use synthetic facts. |
| [Topic proofs](PROGRESS.md) | 23,426 distinct registered theorems | 50,683 distinct source–theorem pairs, with assumptions and scope. |
| [Technical verification](VERIFY.md) | 605 modules, 27,653 named proofs | Includes auxiliary results. Each module has been checked locally and on DGX Spark. |

For a searchable offline view, download the repository, extract it and open [the HTML index](data/index.html). It contains source links, SHA-256 digests and Lean declarations. To include the full texts locally, run `python3 -B v5/browse_topics.py` in the extracted repository. Many explanatory notes are in Chinese. For a machine-readable breakdown see [the progress report](PROGRESS.md).

The open items include a repeal index in chapter 282 and a preamble in 252 CMR 1. Eight constitutional headings and two notes remain in the denominator. No exhaustive all-pairs conflict search has been performed.

This research snapshot is unofficial. Check the applicable official version and the assumptions of each model before drawing legal conclusions.

The snapshot includes historical results for chapters 113 and 169. The chapter 175D index appears incomplete. Its §3 entry (38955) resembles [175H §3](https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175H/Section3). Do not rely on that attribution. It is excluded from the proof register.
