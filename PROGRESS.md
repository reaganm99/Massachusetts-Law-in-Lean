# Progress through batch 31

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
| 30 | 2,324 | 2,972 | 3,145 | 373 | 6,498 |
| 31 | 2,324 | 2,972 | 3,145 | 384 | 6,638 |

The first count of 2,331 units treated the ten articles of General Laws chapter 106 as separate chapters and collapsed 29 whole-chapter regulatory records into 15 titles. The [recount script](verify_snapshot.py) groups entries by their complete chapter path. Historical counts above use the corrected keys. [Registers by batch](history/) allow the calculation to be repeated.

Relative to batch 22, the register now covers 929 additional groups and 1,511 additional source records. The topic library grew by 108 modules and 2,021 named proofs. 3,949 evidence rows represent 3,947 unique source–theorem pairs.

## Remaining work

| Scope | Single-group theorem available | Only shared proofs | No registered proof |
|---|---:|---:|---:|
| General Laws | 614 | 0 | 1 |
| CMR | 1,487 | 0 | 1 |
| Constitution | 223 | 0 | 10 |
| **Total** | 2,324 | 0 | 12 |

- Review the pending chapters and prioritize substantive conditions, exceptions and legal consequences. The ten constitutional entries are eight headings and two notes. Keep them visible in the inventory.
- Check each shared proof against the facts and exceptions of every linked provision. Strengthen individual worked examples into more general statements where appropriate.
- Resolve source boundaries, cross-references and versions. Of the 2,352 empty records, 189 have an upstream “in force” label requiring investigation.
- Before marking any provision fully reviewed, check the applicable text and all operative branches, conditions, exceptions, consequences and incorporated rules independently of the model.

## 进度说明

第 17 批开始逐项登记法源和定理。历史数字统一按章重算。与第 22 批相比，新增 929 个有证明的分组、1,511 个直接关联原文、2,021 个具名证明。登记了 3,145 个不同定理。整条语义验收仍为零。

[按组核对](data/coverage.csv) · [逐命题证据](data/evidence.csv) · [本地复验](VERIFY.md)

## Additional regulations

**94 supplemental agency files · 140 checked propositions.** The separate source collection has 662 agency items and 13 secondary items. It contains full documents, portions, amendments, older editions and other material. This count records files used in models. It cannot establish the number of current chapters. Links point to the first result for each file. Search the module by key for the rest.

**补充规章索引**。每行按文件去重，左列链接机关来源，右列链接首个命题。可在源码内用文件编号查找其余证明。版本、条件和例外请对照原件复核。这里没有将未建模的附件或二手来源计为证明。

| Agency source / 首条引用 | File key | Proofs | First result |
|---|---|---:|---|
| [209 CMR 18.14](https://www.mass.gov/doc/conduct-of-the-business-of-debt-collectors-student-loan-servicers-and-third-party-loan-servicers/download) | m209-51-77 | 1 | [MA.Banking31.conversationOverridesCount](v5/banking31/Banking31.lean#L9) |
| [209 CMR 20.03(2)(a)1–2](https://www.mass.gov/doc/209-cmr-2000-small-loans-sales-finance-companies-and-insurance-premium-finance-companies-1/download) | m209-52-76 | 1 | [MA.Banking31.differentLicenses](v5/banking31/Banking31.lean#L18) |
| [209 CMR 26.01(1)(b)](https://www.mass.gov/doc/209-cmr-2600-small-loans-regulatory-board-1/download) | m209-53-76 | 2 | [MA.Banking31.signedReceiptRequired](v5/banking31/Banking31.lean#L27) |
| [209 CMR 31.09](https://www.mass.gov/doc/209-cmr-3100-electronic-fund-transfers-and-establishment-and-operation-of-electronic-branches-0/download) | m209-54-76 | 1 | [MA.Banking31.receiptGap](v5/banking31/Banking31.lean#L42) |
| [209 CMR 32.13](https://www.mass.gov/doc/209-cmr-3200-truth-in-lending-1/download) | m209-55-77 | 1 | [MA.Banking31.perItemCap](v5/banking31/Banking31.lean#L50) |
| [209 CMR 33.04(1)(a)](https://www.mass.gov/doc/209-cmr-33-conversion-by-co-operative-banks-and-savings-banks-from-mutual-to-stock-form/download) | m209-56-76 | 1 | [MA.Banking31.absenteeMargin](v5/banking31/Banking31.lean#L59) |
| [209 CMR 40.02 高成本住房贷款(a)1、(b)](https://www.mass.gov/doc/209-cmr-4000-unfair-and-deceptive-acts-and-practices-in-consumer-transactions/download) | m209-57-77 | 1 | [MA.Banking31.lienSpread](v5/banking31/Banking31.lean#L68) |
| [209 CMR 41.03(5)](https://www.mass.gov/doc/209-cmr-4100-the-licensing-of-mortgage-loan-originators-1/download) | m209-58-76 | 1 | [MA.Banking31.payrollException](v5/banking31/Banking31.lean#L77) |
| [209 CMR 42.02A(3)](https://www.mass.gov/doc/209-cmr-4200-the-licensing-of-mortgage-lenders-and-mortgage-brokers-3/download) | m209-59-76 | 1 | [MA.Banking31.combinedCount](v5/banking31/Banking31.lean#L85) |
| [209 CMR 43.05(1)(b)、43.06](https://www.mass.gov/doc/209-cmr-4300-audit-and-security-requirements-for-credit-unions-0/download) | m209-60-76 | 1 | [MA.Banking31.specialAudit](v5/banking31/Banking31.lean#L95) |
| [209 CMR 44.04(2)(a)1](https://www.mass.gov/doc/209-cmr-4400-the-licensing-and-regulation-of-money-transmitters/download) | m209-61-76 | 2 | [MA.Banking31.lastBracket](v5/banking31/Banking31.lean#L105) |
| [209 CMR 45.11(1)(d)](https://www.mass.gov/doc/209-cmr-4500-the-licensing-and-regulation-of-check-cashers-0/download) | m209-62-76 | 2 | [MA.Banking31.twoClocks](v5/banking31/Banking31.lean#L121) |
| [209 CMR 46.26(1)(a)–(b)](https://www.mass.gov/doc/209-cmr-4600-community-reinvestment-0/download) | m209-63-99 | 3 | [MA.Banking31.transitionOverlap](v5/banking31/Banking31.lean#L136) |
| [209 CMR 48.03](https://www.mass.gov/doc/209-cmr-4800-licensee-record-keeping-2/download) | m209-64-78 | 1 | [MA.Banking31.earlierEvent](v5/banking31/Banking31.lean#L163) |
| [209 CMR 49.06(3)](https://www.mass.gov/doc/209-cmr-4900-insurance-sales-for-banks-credit-unions-and-lenders-0/download) | m209-65-79 | 1 | [MA.Banking31.referralIndependence](v5/banking31/Banking31.lean#L173) |
| [209 CMR 50.06(1)–(3)](https://www.mass.gov/doc/209-cmr-5000-parity-with-federal-credit-unions-effective-12192025-1/download) | m209-66-76 | 1 | [MA.Banking31.waivedNotSilent](v5/banking31/Banking31.lean#L183) |
| [209 CMR 53.02、53.03](https://www.mass.gov/doc/209-cmr-5300-determination-and-documentation-of-borrowers-interest/download) | m209-67-76 | 1 | [MA.Banking31.oldHomeLoan](v5/banking31/Banking31.lean#L195) |
| [209 CMR 54.12、54.23(1)](https://www.mass.gov/doc/209-cmr-5400-mortgage-lender-community-investment-0/download) | m209-68-99 | 1 | [MA.Banking31.volumeMismatch](v5/banking31/Banking31.lean#L204) |
| [209 CMR 55.03(1)(b)–(e)、55.04(1)](https://www.mass.gov/doc/209-cmr-5500-reverse-mortgage-loans-0/download) | m209-69-77 | 1 | [MA.Banking31.afterCommitment](v5/banking31/Banking31.lean#L215) |
| [209 CMR 56.02 Certain Mortgage Loan (f)–(g)](https://www.mass.gov/doc/209-cmr-5600-foreclosure-prevention-options/download) | m209-70-76 | 1 | [MA.Banking31.unresolvedBoundary](v5/banking31/Banking31.lean#L225) |
| [209 CMR 57.03(1)–(2)](https://www.mass.gov/doc/209-cmr-5700-flood-insurance-0/download) | m209-71-76 | 1 | [MA.Banking31.reductionNotEnough](v5/banking31/Banking31.lean#L234) |
| [209 CMR 58.04、58.05(1)(a)–(2)](https://www.mass.gov/doc/209-cmr-5800-credit-union-branching/download) | m209-72-76 | 1 | [MA.Banking31.noticeVersusApplication](v5/banking31/Banking31.lean#L246) |
| [264 CMR 2.03](https://www.mass.gov/doc/264-cmr-chapter-2-updated/download) | m264-53 | 1 | [MA.Appraisal31.localYears](v5/licensing31/Appraisal31.lean#L17) |
| [264 CMR 3.01(7)](https://www.mass.gov/doc/264-cmr-chapter-3-updated/download) | m264-54 | 1 | [MA.Appraisal31.resetError](v5/licensing31/Appraisal31.lean#L23) |
| [264 CMR 4.01(3)–(4)](https://www.mass.gov/doc/264-cmr-chapter-4-updated/download) | m264-55 | 2 | [MA.Appraisal31.thresholdDay](v5/licensing31/Appraisal31.lean#L29) |
| [264 CMR 6.01(2)(a)1](https://www.mass.gov/doc/264-cmr-chapter-6-updated/download) | m264-57 | 1 | [MA.Appraisal31.complexity](v5/licensing31/Appraisal31.lean#L41) |
| [264 CMR 7.02(3)–(4)](https://www.mass.gov/doc/264-cmr-chapter-7-updated/download) | m264-58 | 2 | [MA.Appraisal31.earliest](v5/licensing31/Appraisal31.lean#L48) |
| [264 CMR 8.01(1)–(4)](https://www.mass.gov/doc/264-cmr-chapter-8-updated-0/download) | m264-59 | 1 | [MA.Appraisal31.endorsement](v5/licensing31/Appraisal31.lean#L58) |
| [264 CMR 9.04(1)](https://www.mass.gov/doc/264-cmr-chapter-9-updated/download) | m264-60 | 1 | [MA.Appraisal31.qualification](v5/licensing31/Appraisal31.lean#L65) |
| [264 CMR 11.01(6)](https://www.mass.gov/doc/264-cmr-chapter-11-updated/download) | m264-61 | 1 | [MA.Appraisal31.transit](v5/licensing31/Appraisal31.lean#L70) |
| [264 CMR 12.03](https://www.mass.gov/doc/264-cmr-chapter-12-updated/download) | m264-62 | 1 | [MA.Appraisal31.volunteer](v5/licensing31/Appraisal31.lean#L76) |
| [264 CMR 13.01(2)](https://www.mass.gov/doc/264-cmr-13/download) | m264-63 | 2 | [MA.Appraisal31.multiState](v5/licensing31/Appraisal31.lean#L82) |
| [452 CMR 1.04](https://www.mass.gov/regulations/452-CMR-100-adjudicatory-rules-of-the-industrial-accident-board) | m452-50 | 3 | [MA.Labor31.doubleReport](v5/labor31/Labor31.lean#L13) |
| [452 CMR 3.02(1)–(2)](https://www.mass.gov/regulations/452-CMR-300-workers-compensation-trust-fund) | m452-51 | 3 | [MA.Labor31.latentDifference](v5/labor31/Labor31.lean#L36) |
| [452 CMR 4.06](https://www.mass.gov/regulations/452-CMR-400-vocational-rehabilitation) | m452-52 | 2 | [MA.Labor31.separateFailures](v5/labor31/Labor31.lean#L51) |
| [452 CMR 5.02(1),(2)(g)](https://www.mass.gov/regulations/452-CMR-500-self-insurers) | m452-53 | 2 | [MA.Labor31.renewalBand](v5/labor31/Labor31.lean#L63) |
| [452 CMR 6.04(5)(b)](https://www.mass.gov/regulations/452-CMR-600-utilization-review-and-quality-assessment) | m452-54 | 3 | [MA.Review31.leadTransition](v5/labor31/Review31.lean#L13) |
| [452 CMR 7.04(1)–(2)](https://www.mass.gov/regulations/452-CMR-700-practices-by-insurers) | m452-55 | 2 | [MA.Review31.activePriority](v5/labor31/Review31.lean#L39) |
| [452 CMR 8.03–8.05](https://www.mass.gov/regulations/452-CMR-800-office-of-investigations) | m452-56 | 3 | [MA.Review31.orderVsFine](v5/labor31/Review31.lean#L55) |
| [452 CMR 9.02(1)–(3)](https://www.mass.gov/regulations/452-CMR-900-other-agency-administrative-proceedings) | m452-57 | 2 | [MA.Review31.transit](v5/labor31/Review31.lean#L69) |
| [603 CMR 10.02, 10.04(1)(f)](https://www.doe.mass.edu/lawsregs/603cmr10.html) | m603-17 | 1 | [MA.Schools31.invoice](v5/schools31/Schools.lean#L8) |
| [603 CMR 1.12(4)–(5)](https://www.doe.mass.edu/lawsregs/603cmr1.html) | m603-143 | 1 | [MA.Schools31.transit](v5/schools31/Schools.lean#L18) |
| [603 CMR 2.03(3)(b)](https://www.doe.mass.edu/lawsregs/603cmr2.html) | m603-144 | 1 | [MA.Schools31.targeted](v5/schools31/Schools.lean#L26) |
| [603 CMR 4.03(1)(b)](https://www.doe.mass.edu/lawsregs/603cmr4.html) | m603-145 | 1 | [MA.Schools31.pooledPrograms](v5/schools31/Schools.lean#L35) |
| [603 CMR 5.03(1)–(5)](https://www.doe.mass.edu/lawsregs/603cmr5.html) | m603-146 | 1 | [MA.Schools31.omittedGap](v5/schools31/Schools.lean#L45) |
| [603 CMR 7.02 Aggregate Pass Rate](https://www.doe.mass.edu/lawsregs/603cmr7.html) | m603-147 | 1 | [MA.Schools31.attempts](v5/schools31/Schools.lean#L51) |
| [603 CMR 8.01(2), 8.03](https://www.doe.mass.edu/lawsregs/603cmr8.html) | m603-148 | 2 | [MA.Schools31.averageCap](v5/schools31/Schools.lean#L58) |
| [603 CMR 14.04(5)](https://www.doe.mass.edu/lawsregs/603cmr14.html) | m603-150 | 1 | [MA.Schools31.revision](v5/schools31/Schools.lean#L64) |
| [603 CMR 17.01, 17.02(1)](https://www.doe.mass.edu/lawsregs/603cmr17.html) | m603-151 | 1 | [MA.Schools31.censusOverlap](v5/schools31/Schools.lean#L72) |
| [603 CMR 18.03(2), 18.06](https://www.doe.mass.edu/lawsregs/603cmr18.html) | m603-152 | 1 | [MA.Schools31.dualRatio](v5/schools31/Schools.lean#L80) |
| [603 CMR 23.01(2)–(3)](https://www.doe.mass.edu/lawsregs/603cmr23.html) | m603-153 | 1 | [MA.Schools31.inspection](v5/schools31/Schools.lean#L87) |
| [603 CMR 26.03(3)–(5)](https://www.doe.mass.edu/lawsregs/603cmr26.html) | m603-154 | 1 | [MA.Schools31.segment](v5/schools31/Schools.lean#L96) |
| [603 CMR 27.03(2)–(3), 27.06(2)](https://www.doe.mass.edu/lawsregs/603cmr27.html) | m603-155 | 1 | [MA.Schools31.schedule](v5/schools31/Schools.lean#L104) |
| [603 CMR 28.03(3)(c), 28.04(4)](https://www.doe.mass.edu/lawsregs/603cmr28.html) | m603-156 | 1 | [MA.Pupils31.medicalDays](v5/schools31/Pupils.lean#L8) |
| [603 CMR 30.03](https://www.doe.mass.edu/lawsregs/603cmr30.html) | m603-157 | 1 | [MA.Pupils31.mixedCourses](v5/schools31/Pupils.lean#L16) |
| [603 CMR 31.03(1)(b), (2)(b)](https://www.doe.mass.edu/lawsregs/603cmr31.html) | m603-158 | 1 | [MA.Pupils31.artsCondition](v5/schools31/Pupils.lean#L24) |
| [603 CMR 33.03, 33.04(2)](https://www.doe.mass.edu/lawsregs/603cmr33.html) | m603-159 | 1 | [MA.Pupils31.distribution](v5/schools31/Pupils.lean#L31) |
| [603 CMR 35.06(7)(b)–(c)](https://www.doe.mass.edu/lawsregs/603cmr35.html) | m603-160 | 1 | [MA.Pupils31.escalation](v5/schools31/Pupils.lean#L39) |
| [603 CMR 41.04(1)(a)](https://www.doe.mass.edu/lawsregs/603cmr41.html) | m603-161 | 1 | [MA.Pupils31.lead](v5/schools31/Pupils.lean#L46) |
| [603 CMR 44.06(1)–(3)](https://www.doe.mass.edu/lawsregs/603cmr44.html) | m603-162 | 1 | [MA.Pupils31.thresholdLoss](v5/schools31/Pupils.lean#L54) |
| [603 CMR 46.07(3)(c), 46.08](https://www.doe.mass.edu/lawsregs/603cmr46.html) | m603-163 | 1 | [MA.Pupils31.reportRouting](v5/schools31/Pupils.lean#L63) |
| [603 CMR 47.05(3)(a)](https://www.doe.mass.edu/lawsregs/603cmr47.html) | m603-165 | 1 | [MA.Pupils31.teaching](v5/schools31/Pupils.lean#L70) |
| [603 CMR 48.04(4)(a)–(b)](https://www.doe.mass.edu/lawsregs/603cmr48.html) | m603-166 | 1 | [MA.Pupils31.ballot](v5/schools31/Pupils.lean#L76) |
| [603 CMR 49.04(1), 49.05(2)](https://www.doe.mass.edu/lawsregs/603cmr49.html) | m603-167 | 1 | [MA.Pupils31.reportingSplit](v5/schools31/Pupils.lean#L83) |
| [603 CMR 50.07(9)](https://www.doe.mass.edu/lawsregs/603cmr50.html) | m603-168 | 1 | [MA.Plans31.carryover](v5/schools31/Plans.lean#L8) |
| [603 CMR 51.06(3), (5)](https://www.doe.mass.edu/lawsregs/603cmr51.html) | m603-169 | 1 | [MA.Plans31.repeatCost](v5/schools31/Plans.lean#L19) |
| [603 CMR 52.04(4)(a)](https://www.doe.mass.edu/lawsregs/603cmr52.html) | m603-170 | 2 | [MA.Plans31.opening](v5/schools31/Plans.lean#L28) |
| [603 CMR 53.02 In-school Suspension](https://www.doe.mass.edu/lawsregs/603cmr53.html) | m603-171 | 1 | [MA.Plans31.activityDays](v5/schools31/Plans.lean#L36) |
| [603 CMR 54.03(3)(a)–(b)](https://www.doe.mass.edu/lawsregs/603cmr54.html) | m603-172 | 1 | [MA.Plans31.receiptDelay](v5/schools31/Plans.lean#L45) |
| [603 CMR 55.03(2)(c), 55.04](https://www.doe.mass.edu/lawsregs/603cmr55.html) | m603-173 | 1 | [MA.Plans31.localTargets](v5/schools31/Plans.lean#L54) |
| [603 CMR 57.03(3)–(4), 57.06(1)](https://www.doe.mass.edu/lawsregs/603cmr57.html) | m603-175 | 2 | [MA.Plans31.endorsement](v5/schools31/Plans.lean#L65) |
| [605 CMR 2.01–2.02](https://mblc.state.ma.us/about-us/laws-and-regulations/605cmr2.php) | m605-66 | 2 | [MA.Library31.memberRoute](v5/licensing31/Library31.lean#L13) |
| [605 CMR 3.03](https://mblc.state.ma.us/about-us/laws-and-regulations/605cmr3.php) | m605-72 | 1 | [MA.Library31.historicFees](v5/licensing31/Library31.lean#L21) |
| [605 CMR 4.01](https://mblc.state.ma.us/about-us/laws-and-regulations/605cmr4.php) | m605-86 | 3 | [MA.Library31.falsePositive](v5/licensing31/Library31.lean#L33) |
| [605 CMR 6.02](https://mblc.state.ma.us/programs-and-support/construction/files/605cmr6.pdf) | m605-92 | 2 | [MA.Library31.floorLocal](v5/licensing31/Library31.lean#L50) |
| [605 CMR 7.01(1)–(2)](https://mblc.state.ma.us/about-us/laws-and-regulations/files/605cmr7.pdf) | m605-94 | 2 | [MA.Library31.automatic](v5/licensing31/Library31.lean#L61) |
| [610 CMR 2.05(5)](https://www.mass.edu/bhe/documents/610cmr2.pdf) | m610-73 | 1 | [MA.HigherEd31.reportOnly](v5/licensing31/HigherEd31.lean#L17) |
| [610 CMR 3.00](https://www.mass.edu/bhe/documents/Final%20610%20CMR%203.00%20as%20published.pdf) | m610-74 | 2 | [MA.HigherEd31.tenthMonth](v5/licensing31/HigherEd31.lean#L24) |
| [610 CMR 5.03(1)(a)–(b)](https://www.mass.edu/bhe/documents/Final%20610%20CMR%205.00%20as%20published.pdf) | m610-75 | 2 | [MA.HigherEd31.communication](v5/licensing31/HigherEd31.lean#L32) |
| [610 CMR 6.08](https://www.mass.edu/bhe/documents/610cmr6.pdf) | m610-76 | 1 | [MA.HigherEd31.findings](v5/licensing31/HigherEd31.lean#L39) |
| [610 CMR 10.01(1)(a)(b)(d)](https://www.mass.edu/bhe/documents/Final%20610%20CMR%2010.00%20as%20published.pdf) | m610-77 | 2 | [MA.HigherEd31.dangerGate](v5/licensing31/HigherEd31.lean#L46) |
| [610 CMR 11.03(2)(a)](https://www.mass.edu/bhe/documents/Final%20610%20CMR%2011.00%20as%20published.pdf) | m610-78 | 1 | [MA.HigherEd31.appointment](v5/licensing31/HigherEd31.lean#L55) |
| [610 CMR 12.03(1)(f)1](https://www.mass.edu/bhe/documents/610cmr12.pdf) | m610-79 | 2 | [MA.HigherEd31.explanation](v5/licensing31/HigherEd31.lean#L61) |
| [610 CMR 13.04 取消担保](https://www.mass.edu/bhe/documents/jud-lib-610cmr13.pdf) | m610-80 | 2 | [MA.HigherEd31.replacementWindow](v5/licensing31/HigherEd31.lean#L72) |
| [610 CMR 14.03(2)–(3)](https://www.mass.edu/bhe/documents/Final%20610%20CMR%2014.00%20%2826JUL21%29.pdf) | m610-81 | 1 | [MA.HigherEd31.parties](v5/licensing31/HigherEd31.lean#L84) |
| [610 CMR 15.03 学生选择](https://www.mass.edu/bhe/documents/CLEAN%20Final__610%20CMR%2015_MAIPSE%20Regulations__Adopted%204.8.25.pdf) | m610-82 | 2 | [MA.HigherEd31.ageBreak](v5/licensing31/HigherEd31.lean#L90) |
| [610 CMR 16.04](https://www.mass.edu/bhe/documents/610-CMR-16.00-Published-Feb2026.pdf) | m610-83 | 2 | [MA.HigherEd31.limitingRun](v5/licensing31/HigherEd31.lean#L100) |
| [930 CMR 1.02(8)(a),(e),(f)](https://www.mass.gov/regulations/930-CMR-1) | m930-49 | 3 | [MA.Ethics31.longStop](v5/labor31/Ethics31.lean#L10) |
| [930 CMR 2.04(2)–(3)](https://www.mass.gov/regulations/930-CMR-2) | m930-57 | 2 | [MA.Ethics31.positionAfterWindow](v5/labor31/Ethics31.lean#L33) |
| [930 CMR 3.01(2)–(6)](https://www.mass.gov/regulations/930-CMR-3) | m930-71 | 2 | [MA.Ethics31.protectedIdentity](v5/labor31/Ethics31.lean#L47) |
| [930 CMR 4.01(3)–(5)](https://www.mass.gov/regulations/930-CMR-4) | m930-77 | 2 | [MA.Ethics31.postageGap](v5/labor31/Ethics31.lean#L62) |
| [930 CMR 5.05](https://www.mass.gov/regulations/930-CMR-5) | m930-81 | 4 | [MA.Disclosure31.recipientsBound](v5/labor31/Disclosure31.lean#L10) |
| [930 CMR 6.09(2)–(3)](https://www.mass.gov/regulations/930-CMR-6) | m930-107 | 3 | [MA.Disclosure31.wrongRecipient](v5/labor31/Disclosure31.lean#L35) |
| [930 CMR 7.00(b)–(c)](https://www.mass.gov/regulations/930-CMR-7) | m930-163 | 2 | [MA.Disclosure31.directBasis](v5/labor31/Disclosure31.lean#L56) |
