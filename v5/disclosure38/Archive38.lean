import Std
namespace MA.Archive38
-- Custody, evidentiary effect, and disposal are distinct.
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleX/Chapter66
-- A date is an elapsed anniversary unless the comment specifies otherwise.
--@ 26625 26626 | 有安全异地电子存储时，满足闲置期间保存方式并不足以说明履行提供防火设施的义务 | 仅比较普通非教师保管记录，不以第12条替代第11条，未论证其他法规可否豁免
theorem building (facility compliant offsite : Prop) :
    ((facility ∨ compliant ∨ offsite) ∧ ¬facility) ↔
    ¬facility ∧ (compliant ∨ offsite) := by grind

--@ 26627 26628 | 任期终止时全量移交与法定可留例外的差恰为已获授权保留的件数；无权留下的件数才进入无权占有追索假设 | 以一批固定档案计，假定未移交且无授权即属无权占有、继任人有保管权，另有宣誓义务
theorem turnover (all kept retained : Nat) (h : kept ≤ retained ∧ retained ≤ all) :
    all - (all-kept) = kept ∧ (retained-kept = 0 ↔ retained = kept) := by omega

--@ 26628 | 履行任满交接还包括在适格官员前宣誓，已全部交件但未宣誓与宣誓后记录人尚未登记应分开 | 以同一交接时间线为前提，宣誓登记由收誓官员办理，未定责任
theorem oath (delivered sworn registered : Prop) :
    ((delivered ∧ sworn) ∧ ¬(delivered ∧ sworn ∧ registered)) ↔
      delivered ∧ sworn ∧ ¬registered := by grind

--@ 26629 | 官员怠于履职按月二十美元上限与一般罚款五百美元上限相比，累计超过后者至少须二十六个完整月 | 仅比两个金额上限，未判同一行为可否并罚或按月刑责发生，不计监禁
theorem neglect (months : Nat) : 20*months > 500 ↔ months ≥ 26 := by omega

--@ 26630 | 宗教团体停止聚会满两年后的移交义务仍排除控制财产或信托所必需记录 | 已属规定团体，测按字面一次移交，不推定监督人直接取得记录
theorem trust (years : Nat) (essential : Prop) :
    (years ≥ 2 ∧ ¬(years ≥ 2 ∧ ¬essential)) ↔ years ≥ 2 ∧ essential := by grind

def releaseTo (restart incorporation authorized demand certified : Prop) :=
  (restart ∨ incorporation) ∧ authorized ∧ demand ∧ certified
--@ 26630 | 恢复聚会且沿旧名与合法成立组织是替代条件；仅测试恢复聚会会漏掉后者具备书面手续的情形 | 已移交、申请人获授权、书面证明针对相应事由，不判证明真实性
theorem incorporated (r i a d c : Prop) :
    (releaseTo r i a d c ∧ ¬releaseTo r False a d c) ↔
    i ∧ ¬r ∧ a ∧ d ∧ c := by unfold releaseTo; grind

--@ 26636 | 原第九编规则下若地方另定信息答复与证书两项费用，各不超过20美元仍可合计超过20美元，最高40美元 | 历史条款，两个独立服务均已另设费用，排除不适用抵押登记，不判断旧固定费
theorem twoServices (info cert : Nat) (h : info ≤ 20 ∧ cert ≤ 20) :
    info+cert ≤ 40 ∧ (20 < info+cert ↔ info > 20-cert) := by omega

--@ 26636 | 补登截至2001年7月30日，误把截止点定为每份文件递交后三十天会对更早递交者提前关闭窗口，差额恰为递交至6月30日间隔 | 历史过渡，限6月30日已提交尚未入索引的合格旧档，不属抵押登记例外；尽快办理义务另计
theorem indexing (filed cutoff : Nat) (h : filed ≤ cutoff) :
    ((∃ whenIndexed, filed+30 < whenIndexed ∧ whenIndexed ≤ cutoff+30) ↔ filed < cutoff) ∧
      cutoff + 30 - (filed + 30) = cutoff-filed := by
  constructor
  · constructor
    · rintro ⟨z,q,r⟩
      omega
    · intro lt
      exact ⟨cutoff+30,by omega⟩
  · omega

--@ 26643 | 按每三年至少检查一次摄影记录的要求，十年中只检查两次必有超过三年的间隔，复制本的宣誓不能替代巡检 | 起初已检查，按周年整数计，假定持续使用且第9条另有适用，不评价具体检查内容
theorem inspections (x y : Nat) (h : x ≤ y ∧ y ≤ 10) :
    3 < x ∨ 3 < y-x ∨ 3 < 10-y := by omega

--@ 26654 | 对已完成或复制的记录簿，仅经证明而未宣誓不能满足本条赋予原件同等效力的明示手续 | 只测试本条明示路径，未断言其他证据规则排除
theorem equivalentBook (copy sworn attested : Prop) :
    (copy ∧ attested ∧ ¬(copy ∧ attested ∧ sworn)) ↔ copy ∧ attested ∧ ¬sworn := by grind

--@ 26643 26645 | 使用电子方法与摄影方法组合不使制作永久公共记录的摄影设备免于审批，仅核电子方法会遗漏未获批设备 | 同一永久记录，影像设备审批状态已扣除被撤回者，未断言记录无效
theorem mixedMethod (digital photo authorized : Prop) :
    (digital ∧ ¬(photo → authorized)) ↔ digital ∧ photo ∧ ¬authorized := by grind

--@ 26644 | 已录用并且外部推荐还须实际录用的正是受推荐岗位才进入法定公开定义；录用其他岗位改变测试 | 只测本条推荐信入口，未计一般豁免或其他公开法源
theorem wrongPost (hired same internal : Prop) :
    (hired ∧ ¬internal ∧ ¬(hired ∧ same ∧ ¬internal)) ↔
      hired ∧ ¬same ∧ ¬internal := by grind

--@ 26647 26648 | 会议讨论无须逐字记录不排除必须记录全部表决，即使留有实录，表决缺录仍阻碍二者同时齐备 | 假定指定书记的机关也受会议记录内容条款约束，记录条数不超实际表决，无重复错误，无另行逐字要求，旧交叉引用效力另查
theorem transcript (votes entries : Nat) (fullText : Prop) :
    (fullText ∧ ¬(entries = votes ∧ fullText) ∧ entries ≤ votes) ↔
      fullText ∧ votes-entries > 0 := by grind

--@ 26650 | 按2025年11月25日新增段落，已满75年与实际可走查阅路径不同，另受生效日和联邦限制控制 | 只限列明机构和记录，周年是否已届满由输入确定；不主张历史记录其他渠道也不能提供
theorem oldRecords (newText federal elapsed : Prop) :
    (elapsed ∧ ¬(newText ∧ federal ∧ elapsed)) ↔ elapsed ∧ (¬newText ∨ ¬federal) := by grind

--@ 26651 | 普通剩余纸件自最后原始记载后保留七年，若从首次制作误算，过早判作届满的窗口长度恰为两记载间隔 | 无特别期限、无获准处置表，普通剩余纸件非1870年前原纸；届满不等于准许销毁
theorem lastEntry (created last : Nat) (h : created ≤ last) :
    last+7-(created+7) = last-created ∧
    ((∃ year, created+7 ≤ year ∧ year < last+7) ↔ created < last) := by
  constructor
  · omega
  constructor
  · rintro ⟨y,k,l⟩
    omega
  · intro k
    exact ⟨created+7,by omega⟩

--@ 26651 26652 | 登记官扣押相关文件与市镇书记特定索引销毁均涉及20年，后者须有缩微摄影且书面批准，前者起算还可能较晚 | 两种不同档案对照，同年产生，登记官最后原始记载晚若干年。只测同时满足两种路径的最早整周年条件
theorem disposal (age lag : Nat) (micro written : Prop) :
    ((lag+20 ≤ age ∧ age ≥ 20 ∧ micro ∧ written) ↔
      lag+20 ≤ age ∧ micro ∧ written) ∧
    ((age ≥ 20 ∧ ¬ lag+20 ≤ age) ↔ age ≥ 20 ∧ lag > age-20) := by grind
end MA.Archive38
#print axioms MA.Archive38.building
#print axioms MA.Archive38.turnover
#print axioms MA.Archive38.oath
#print axioms MA.Archive38.neglect
#print axioms MA.Archive38.trust
#print axioms MA.Archive38.incorporated
#print axioms MA.Archive38.twoServices
#print axioms MA.Archive38.indexing
#print axioms MA.Archive38.inspections
#print axioms MA.Archive38.equivalentBook
#print axioms MA.Archive38.mixedMethod
#print axioms MA.Archive38.wrongPost
#print axioms MA.Archive38.transcript
#print axioms MA.Archive38.oldRecords
#print axioms MA.Archive38.lastEntry
#print axioms MA.Archive38.disposal
