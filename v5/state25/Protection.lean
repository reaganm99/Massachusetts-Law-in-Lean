import Std
namespace MA.PublicSafeguards
abbrev notice (issueTerms winner : Bool) (day : Nat) :=
 issueTerms ∧ winner ∧ day≤7
--@ 30517 30518 | 电影竞标通知仅告知中标人不写条款即使在第七工作日也不全；第八工作日补齐仍超期，可进入不公平行为认定路径 | 以接受投标为起点，向各投标人书面告知。假定无其他及时通知，未判断救济
theorem auction : notice true true 7 ∧ ¬notice false true 7 ∧ ¬notice true true 8 := by decide
abbrev venue (multiple consent noBusiness resident : Bool) :=
 multiple || consent || noBusiness || resident
--@ 30466 | 被告在州内但与萨福克无住所或主营地联系且各方未同意时，追加另一名被告可改变萨福克县管辖地点选择 | 限总检察长适格诉讼，resident含该县主营地，均为可选法院
theorem suffolk : ¬venue false false false false ∧ venue true false false false ∧
 venue false true false false := by decide
abbrev relief (petition habitual : Bool) := petition && habitual
--@ 30470 30518 29394 30553 | 电影、仓储、学生贷款任一基础违规被归入93A，不足以单靠该次事实取得反复违反禁令时的特别救济 | 总检察长已申请，§4禁令反复违反须另证，不排除普通救济
theorem habitualOnly (film storage loan : Bool) (h : film ∨ storage ∨ loan) :
 (film ∨ storage ∨ loan) ∧ ¬relief true false ∧ relief true true := ⟨h,by decide⟩
abbrev denial (days : Nat) (soleView peaceful : Bool) :=
 5≤days ∧ ¬soleView ∧ peaceful
abbrev control (otherRule agreement sold : Bool) := !(otherRule || agreement || sold)
--@ 29391 29393 | 拖欠五天可拒一般进入而不能拒绝纯核验查看，限制进入不当然改变保管控制权 | 合理和平方式，尚无留置权变卖且无合同或条文另定
theorem contents : denial 5 false true ∧ ¬denial 5 true true ∧ ¬denial 4 false true ∧ control false false false ∧ ¬control false false true := by decide
--@ 29391 | 迟付费按可选较大值公式逐月计，两个月逐月和先合并租金仅取一次20美元下限，低租金时不同 | 固定月租，连续两月逾期，金额放大5倍，不推定强制收取
theorem lateFees (rent : Nat) :
 2 * max 100 rent > max 100 (2*rent) ↔ rent<100 := by omega
abbrev credit (agency : Bool) (months : Nat) (free swap waived : Bool) :=
 (if agency then 42 else 18)≤months ∧ free ∧ ¬swap ∧ ¬waived
--@ 30533 | 免费且无对价互换和放弃诉权时，一般主体够而消费者报告机构不足的完整月数区间是18至41 | 事件须通知且含社保号，有认知或合理事由，受影响居民已识别，第三方合同和资料提供外给
theorem agencyWindow (n : Nat) :
 (credit false n true false false ∧ ¬credit true n true false false) ↔ 18≤n ∧ n≤41 := by
 simp [credit]; omega
--@ 30533 | 服务期延长到任意月数也不能抵销以放弃私人诉权为条件或以互换代付 | 合同其余事实固定，swap指以服务代替付款
theorem nonwaiver (m : Nat) : ¬credit true m true false true ∧ ¬credit false m true true false := by
 simp [credit]
abbrev clean (allowed readable reconstructable : Bool) :=
 allowed && !readable && !reconstructable
--@ 26653 30538 | 第66章要求销毁的含个人资料记录即便采用列举方法，只要实际还能重建就不满足最低标准 | 纸质与非纸质分别判定方法，实际可行性为外部事实
theorem remains : ¬clean true false true ∧ ¬clean true true false ∧ clean true false false := by decide
def ceiling (subjects : Nat) := min (100*subjects) 50000
--@ 30538 | 分成真实独立两次不当处置时，分次罚金上限和严格大于一次合并上限恰在两次均有人且合计超过500人 | 两事件人群不重叠，每人100、每次50000美元，仅算上限，不判断事件划分
theorem twoIncidents (a b : Nat) :
 ceiling a + ceiling b > ceiling (a+b) ↔ a>0 ∧ b>0 ∧ 500<a+b := by unfold ceiling; omega
abbrev statusLetter (rejected written specific : Bool) := rejected → written ∧ specific
--@ 30526 | 供应商认定受让人不合要求时笼统书面拒绝不够，须列具体理由 | 仅(a)一般转让，未据此肯定理由正当
theorem refusal : ¬statusLetter true true false ∧ statusLetter true true true := by decide
abbrev stamps (written knowledge compliance : Bool) := written && knowledge && compliance
--@ 31181 | 首次授权和续期都不能只靠书面知悉声明，欠缺遵守承诺不够 | 仅核必要条件，认可不自动授权
theorem certification : ¬stamps true true false ∧ ¬stamps false true true ∧ stamps true true true := by decide
abbrev restore (immediate serious allowed recorded : Bool) :=
 (immediate ∨ serious) ∧ allowed ∧ recorded
--@ 31907 | 身体伤害威胁严重但非即时也可满足择一条件，采取约束后欠缺书面记录则有独立缺口 | 取or为择一，限定急救人员实际已约束且部门规则许可，非临床建议
theorem written : restore false true true true ∧ ¬restore false true true false ∧
 ¬restore false false true true := by decide
abbrev disclosure (names interests allOthers copyAG : Bool) :=
 names && interests && allOthers && copyAG
--@ 31930 | 两年一次披露仅覆盖申报人自身不能代替全部其他权利人信息，漏送检察长副本也是独立问题 | 书面且按期交部门，未定不同遗漏的处罚次数
theorem interests : ¬disclosure true true false true ∧ ¬disclosure true true true false ∧
 disclosure true true true true := by decide
abbrev program (primary town hospital : Bool) := primary && town && hospital
--@ 32089 | 社区急救项目的当地批准与附属医院医疗主任批准不能互替 | 仅核主要救护服务开发运营及双批准，余下服务目标和部门评审另核
theorem approvals : ¬program true true false ∧ ¬program true false true ∧ program true true true := by decide
abbrev sale (merch bill authority goodFaith : Bool) := (merch || bill) && authority && goodFaith
--@ 29350 | 受托持有指向自己的提单且获出售授权，即使未持有货物也可走善意买卖拟制路径 | 受托代理与善意均已核定，仅为使合同有效，不推定其他所有权
theorem title : sale false true true true ∧ ¬sale true false false true ∧ ¬sale true true true false := by decide
--@ 30249 | 在法定门槛上再加一票即有原本达到法定票数的投票会被排除 | 本章要求的股东表决，门槛为确定人数，章程或细则不得加码
theorem threshold (k : Nat) : ∃ votes, votes≥k ∧ ¬votes≥k+1 := ⟨k,by omega⟩
end MA.PublicSafeguards
#print axioms MA.PublicSafeguards.auction
#print axioms MA.PublicSafeguards.suffolk
#print axioms MA.PublicSafeguards.habitualOnly
#print axioms MA.PublicSafeguards.contents
#print axioms MA.PublicSafeguards.lateFees
#print axioms MA.PublicSafeguards.agencyWindow
#print axioms MA.PublicSafeguards.nonwaiver
#print axioms MA.PublicSafeguards.remains
#print axioms MA.PublicSafeguards.twoIncidents
#print axioms MA.PublicSafeguards.refusal
#print axioms MA.PublicSafeguards.certification
#print axioms MA.PublicSafeguards.written
#print axioms MA.PublicSafeguards.interests
#print axioms MA.PublicSafeguards.approvals
#print axioms MA.PublicSafeguards.title
#print axioms MA.PublicSafeguards.threshold
