import Std
namespace MA.Venues
inductive Lending where | motor | retail | mortgage | cash
def lender (chapter : Lending) (businessCounty filedCounty days : Nat) :=
 decide (days ≤ 30) && (filedCounty == (match chapter with | .cash => businessCounty | _ => 0))
--@ 43643 43705 43717 38034 | 三类许可驳回须去Suffolk，兑现业务按营业地，通知后三十日内恰在营业地不属于Suffolk时出现地点分歧 | Suffolk 编号零；以本章相应申请被拒和通知有效为前提，限法条指定高等法院
theorem refusal (county days : Nat) :
 (lender .cash county county days ∧ ¬ lender .motor county county days ∧
 ¬ lender .retail county county days ∧ ¬ lender .mortgage county county days) ↔
 days ≤ 30 ∧ county ≠ 0 := by simp [lender]; grind
def kennel (commissioner : Bool) (district kennelDistrict days : Nat) (administrative : Bool) :=
 decide (days ≤ 21) && if commissioner then administrative else !administrative && district == kennelDistrict
def license (residence business venue days : Nat) (findings grounds : Bool) :=
 decide (days ≤ 30) && (residence == venue || business == venue) && findings && grounds
--@ 34227 28795 | 犬舍规则下执法者改变使地区法院与行政上诉部门互换；另一许可命令可在居住县或犬舍县提起，第二十二日仅后者仍满足时间条件 | 不假定两个条款同时适用；许可案须陈述认定与理由，地区编号与县编号分别使用
theorem animal (d : Nat) :
 kennel false 2 2 21 false ∧ ¬ kennel true 2 2 21 false ∧ kennel true 2 2 21 true ∧
 ¬ kennel false 2 2 21 true ∧
 ((license 1 2 1 d true true ∧ license 1 2 2 d true true ∧ ¬ kennel false 2 2 d false)
 ↔ 21 < d ∧ d ≤ 30) := by simp [kennel,license]; omega
def benefitVenue (countyA countyB days : Nat) (first second : Option Nat) :=
 if days ≤ 30 then
 match first with
 | some c => if c == countyA || c == countyB then some c else none
 | none => second
 else none
--@ 27519 | 同一地块跨两县时互换首次提诉法院即可改变受理优先顺序 | 假定两地均在土地所在县、均有效且有明确先后；仅同时限内
theorem parcel (a b d : Nat) (h : d ≤ 30) :
 (benefitVenue a b d (some a) (some b) ≠ benefitVenue a b d (some b) (some a)) ↔ a ≠ b := by
 simp [benefitVenue,h]
def fire (sectionFive direct : Bool) (days : Nat) :=
 !sectionFive && direct && decide (days ≤ 10)
def housing (heard correctCounty : Bool) (days : Nat) :=
 heard && correctCounty && decide (days ≤ 10)
--@ 34929 34977 | 消防官救济排除第五条且要求直接危险问题；市政听证后住房法院路径要求违法地所在县，即使都在十日内也不可互换 | 前者从所诉行为起算，后者从收到决定通知起算，比较两类不同途径
theorem hazards (d : Nat) (h : d ≤ 10) :
 fire false true d ∧ ¬ fire true true d ∧ ¬ fire false false d ∧ housing true true d ∧
 ¬ housing true false d ∧ ¬ housing false true d := by simp [fire,housing,h]
def printed (legalErrorSeparate suffolk : Bool) (elapsed : Nat) :=
 legalErrorSeparate && suffolk && decide (elapsed ≤ 20)
def nonacute (d cents : Nat) := decide (d ≤ 20 ∧ cents < 10000000)
--@ 39172 41598 | 非急性医院等费率争议行政入口以十万美元为严格上界；法院行政官决定的司法审查期限相同但要求逐项指明法律错误 | 金额单位美分，行政入口从公示备案、司法审查从收到决定起算，未判断其他法院是否可受理或未决定路径
theorem cents (v d : Nat) (h : d ≤ 20) :
 (nonacute d v ∧ ¬ nonacute d (v+1) ∧ printed true true d ∧ ¬ printed false true d) ↔
 v = 9999999 := by simp [nonacute,printed,h]; omega
def form (hours : Nat) (written noDelay exclusion material : Bool) :=
 written && noDelay && decide (hours ≤ 72) && (!exclusion || material)
def nomination (hours : Nat) (homeCivil fileSuffolk timely : Bool) :=
 timely && decide (hours ≤ 72) && (if homeCivil then !fileSuffolk else fileSuffolk)
--@ 24213 | 军法审理方在72小时内书面通知并证明非拖延，若排除证据则另须证明重大事实的实质证明力 | 仅第2款，其他可上诉条件已满足
theorem evidence (h : Nat) (m : Bool) :
 (form h true true false m ∧ ¬ form h true true true m) ↔ h ≤ 72 ∧ ¬ m := by
 cases m <;> simp [form]
--@ 26532 | 候选人已按时递交并满足复查条件时，居住县未开民事庭才改往Suffolk，起算按提名最终时刻 | 假设居住县非Suffolk，仅二选一，不涉及资格签名计数
theorem nominationCourt (h : Nat) (c : Bool) :
 (nomination h c true true ∧ ¬ nomination h c false true) ↔ h ≤ 72 ∧ ¬ c := by
 cases c <;> simp [nomination]
def hardship (written goodFaith reasonable : Bool) (days : Nat) :=
 written && goodFaith && reasonable && decide (days ≤ 60)
def premium (unreasonable discriminatory : Bool) (days : Nat) :=
 (unreasonable || discriminatory) && decide (days ≤ 60)
--@ 25690 35787 | 退票等罚款减免要求善意与合理理由兼具，保费申诉两项理由择一即可；在各自60日内差异恰在只具一项 | 前者书面从处罚时计，后者从保单生效计；不同事实分别代入，后者非必然胜诉
theorem sixty (a b : Bool) (d : Nat) (h : d ≤ 60) :
 (premium a b d ∧ ¬ hardship true a b d) ↔ a ≠ b := by
 cases a <;> cases b <;> simp [premium,hardship,h]
def way (years residents days : Nat) := decide (25 ≤ years ∧ 25 ≤ residents ∧ days ≤ 30)
def municipal (residents : Nat) (assessed threeMonths : Bool) :=
 if residents < 10 then none else if assessed then
 (if threeMonths then some true else none) else some false
--@ 27764 37578 | 地名更改须沿用满25年且25名居民请愿，市有代税房产估价后十人可申请；在两边各自期限内十至二十四人出现门槛差 | 同镇居民、地名沿用25年，代税市镇拥有且房产坐落当地；市镇不作为另走衡平程序
theorem inhabitants (n : Nat) :
 (municipal n true true = some true ∧ ¬ way 25 n 30) ↔ 10 ≤ n ∧ n < 25 := by
 simp [municipal,way]
def utility (aggrieved : Bool) (notice filed : Nat) := aggrieved && decide (notice ≤ filed ∧ filed ≤ notice+30)
def sewer (aggrieved : Bool) (issued filed : Nat) := aggrieved && decide (issued ≤ filed ∧ filed ≤ issued+30)
--@ 37520 37623 27672 | 两公用事业途径从通知、下水道接入决定从作出起算，通知迟到时过作出日三十日仍可能符合通知期限 | 假定受不利影响者均有资格，各自送达适格机关，未裁定实际通知效力或法院规则
theorem notice (issued notified t : Nat) (h : issued ≤ notified) (k : notified ≤ t) :
 (utility true notified t ∧ ¬ sewer true issued t) ↔ issued+30 < t ∧ t ≤ notified+30 := by
 simp [utility,sewer]; omega
def review (after7 after8 : Bool) (days : Nat) :=
 (after7 || after8) && decide (days ≤ 30)
def agency (eligible given : Bool) (days : Nat) := eligible && given && decide (days ≤ 20)
--@ 42198 31069 | 七条复核或八条重议后一方即可走上诉法院程序，和申请人或持证人依十九条通知后向高院申诉相比多出第21至30日 | 实际差异为第21至30日；各自从命令与有效通知起算，未涵盖救济裁量
theorem agencyReview (a b : Bool) (d : Nat) :
 (review a b d ∧ ¬ agency true true d) ↔ (a ∨ b) ∧ 20 < d ∧ d ≤ 30 := by
 simp [agency,review]; grind


#print axioms MA.Venues.refusal
#print axioms MA.Venues.animal
#print axioms MA.Venues.parcel
#print axioms MA.Venues.hazards
#print axioms MA.Venues.cents
#print axioms MA.Venues.evidence
#print axioms MA.Venues.nominationCourt
#print axioms MA.Venues.sixty
#print axioms MA.Venues.inhabitants
#print axioms MA.Venues.notice
#print axioms MA.Venues.agencyReview
end MA.Venues
