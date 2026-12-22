import Std
namespace MA.Oversight34

def byDecision (order day : Nat) := day ≤ order + 14
-- https://www.mass.gov/doc/220-cmr-9900-2/download
--% m220-84 | 220 CMR 99.10(3) | 决定晚两周以上才收到时，若只能收件后书面申请，按决定日起算已无可用日；第14日当日仍可 | 2024年版，非正式复核后向秘书申请，按日期无顺延，不将授权裁罚视作已裁罚
theorem receivedLate (order received : Nat) :
    (¬∃ d, received ≤ d ∧ byDecision order d) ↔ order+14 < received := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro k
    exact h ⟨received,Nat.le_refl _,by unfold byDecision;omega⟩
  · rintro h ⟨d,k,l⟩;unfold byDecision at l;omega

-- The day marks whether a complete installation already existed, not the start of construction.
def ordinaryPerson (engaged corporate restricted : Bool) :=
  engaged && (!restricted || corporate)
def newInstallation (activity corporate restricted : Bool) (relativeDay : Int) :=
  ordinaryPerson activity corporate restricted ∧ 0 < relativeDay
-- https://www.mass.gov/doc/220-cmr-10000-0/download
--% m220-85 | 220 CMR 100.02 | 无特别语境时把主体限于燃气企业会漏掉生效日后从事所列活动的非列名主体；仅按主体扩张也不能追溯既有设施 | 以2024年10月11日为零，限新安装适用入口，corporate指所列机构，未判现存设施未来行为
theorem restrictedScope (day : Int) (business named : Bool) :
    (newInstallation business named false day ∧ ¬newInstallation business named true day) ↔
    business ∧ ¬named ∧ day > 0 := by
  cases business <;> cases named <;> simp [newInstallation,ordinaryPerson]

def stateOral (emergency granted : Bool) (elapsed : Nat) :=
  emergency ∧ granted ∧ elapsed ≤ 7
def federalGate (certified : Bool) (notice effect : Nat) :=
  certified ∧ notice+60 ≤ effect
-- https://www.mass.gov/doc/220-cmr-10100-1/download
--% m220-86 | 220 CMR 101.03(1)–(2) | 州例外口头请求获准后第七日书面确认仍不能代替联邦豁免的60日预告，即使同日已向部长另作预告 | 2024年版，假定紧急情形成立，部长预告日与批准日同为第0日，仅测主管权限下必要期限
theorem separateClocks (start : Nat) :
    (stateOral true true 7 ∧ ¬federalGate true 0 start) ↔ start < 60 := by
  simp [stateOral,federalGate]

def retain (useEnd abandoned : Nat) := max useEnd (abandoned+5)
-- https://www.mass.gov/doc/220-cmr-10500-w-guidelines-link-10-15-21/download
--% m220-87 | 220 CMR 105.04(3) | 仅保存至使用寿命终点会漏掉资料保存期，当且仅当废止后五年周年日较晚，盖章文件和支持材料均受约束 | 适用的燃气公司，期限以共同基准的周年日表示，未获特许，不推定到期即可销毁
theorem documents (life abandoned : Nat) :
    retain life abandoned > life ↔ life < abandoned+5 := by unfold retain;omega

-- Stock identity for a closed annual inventory with no reactivation or transfers.
def annualFigures (opening newly removed : Nat) :=
  (opening+newly-removed, removed)
-- https://www.mass.gov/doc/220-cmr-10700-12-11-20/download
--% m220-88 | 220 CMR 107.06(3) | 上年末未使用数相同不代表上一年废弃数相同，即使期初相同，同时多新增和多废弃一项也能保持年末相同 | 仅核3月15日年报两项计数，封闭台账无重新启用及其他进出，废弃均来自未使用组
theorem stock (opening newly removed : Nat) (_bound : removed ≤ opening+newly) :
    (annualFigures opening newly removed).1 =
      (annualFigures opening (newly+1) (removed+1)).1 ∧
    annualFigures opening newly removed ≠ annualFigures opening (newly+1) (removed+1) := by
  simp [annualFigures]; omega

def historicalExclusion (built : Int) := built < 0
def historicalDeadline (built day : Int) := built < 0 ∧ 180 ≤ day
-- https://www.mass.gov/doc/220-cmr-10900-12-11-20/download
--% m220-89 | 220 CMR 109.04(1)–(2) | 对1999年2月19日前已建成项目，选址设计施工排除与特定存量合规要求到期可并存；把前者扩为全章豁免会遗漏后者 | 仅历史过渡条文，基准日为0，日末观察§109.07、§109.13，未判2024年版100.02下现行效力
theorem oldAssets (built : Int) (h : built < 0) :
    historicalExclusion built ∧ ¬historicalDeadline built 179 ∧
    historicalDeadline built 180 ∧ ¬historicalExclusion 0 := by
  unfold historicalExclusion historicalDeadline; omega

def coveredWay (residential companyOwns easement newWork repair : Bool) :=
  !residential && (companyOwns || easement) && (newWork || repair)
-- https://www.mass.gov/doc/220-cmr-11100-12-11-20/download
--% m220-90 | 220 CMR 111.01–111.02 | 仅有地役权且工程只是维修时仍过道路范围条件，换作住宅车道则排除 | 2020年版，假定符合规定位置与主管线类别，区分范围和实质许可，未判后法适用
theorem easement (drive : Bool) :
    coveredWay drive false true false true ↔ ¬drive := by cases drive <;> decide

end MA.Oversight34
#print axioms MA.Oversight34.receivedLate
#print axioms MA.Oversight34.restrictedScope
#print axioms MA.Oversight34.separateClocks
#print axioms MA.Oversight34.documents
#print axioms MA.Oversight34.stock
#print axioms MA.Oversight34.oldAssets
#print axioms MA.Oversight34.easement
