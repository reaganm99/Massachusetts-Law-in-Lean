import Std
namespace MAPayment

-- For eligible programs, unadjusted listed amount compared to the applicable
-- charge / accepted amount for that SAME unit, all in cents.
def cap (charge listed : Nat) := min charge listed
-- @ 403 408 413 418 428 433 438 443 448 453 458 463 468 473 478 483 488 493 498 503 508 524 529|各列明项目适用的报收基数或他方已接受金额低于同单位标准时，批准额受该较低基数约束|固定适用基数，无特别调价，未定两项报价并存的证据取舍
theorem lowerOf (charge listed : Nat) :
    (cap charge listed = charge ↔ charge ≤ listed) ∧ cap charge listed ≤ listed := by
  unfold cap
  omega

def clubhouse (island : Bool) (ada : Nat) :=
  if island then 10314 else if ada ≤ 29 then 8216 else if ada ≤ 70 then 7898 else 5889
-- @ 428|Clubhouse按日均出勤分档，29到30、70到71降价，若取岛县单独一行则不随人数变化|假设日均为整数，Nantucket或Dukes适用地理专行是明示建模选择
theorem adaBoundary (n : Nat) :
    clubhouse false 29 > clubhouse false 30 ∧ clubhouse false 70 > clubhouse false 71 ∧
    clubhouse true n = 10314 := by exact ⟨by decide,by decide,rfl⟩

def haven (beds : Nat) : Option Nat :=
  if 7 ≤ beds ∧ beds ≤ 9 then some 24879 else if 10 ≤ beds ∧ beds ≤ 12 then some 22487 else none
def emergencyRoomDay (lowCost : Bool) := if lowCost then 26417 else 28767
-- @ 408 453|紧急住所按房日分通常与低成本两档，Safe Haven按登记日随9到10床发生跳变|无表内对应床数返回空，未将房日与人日相加
theorem shelterUnits :
    haven 9 = some 24879 ∧ haven 10 = some 22487 ∧ haven 13 = none ∧
    cap 27000 (emergencyRoomDay false) = 27000 ∧ cap 27000 (emergencyRoomDay true) = 26417 := by decide

def childPerDiem (intensiveOne : Bool) :=
  if intensiveOne then (8864,7540,16403) else (1151,3774,4925)
-- @ 403|Intensive Foster Care One两栏和比印刷总额多一分，Sibling则相符|仅文本数值校验，不裁决付款应采用哪列，保留原表差异
theorem dailyAnomaly :
    let (a,b,t) := childPerDiem true
    let (x,y,u) := childPerDiem false
    a + b = t + 1 ∧ x + y = u := by decide

def ongoing (levelB hourly : Bool) : Option Nat :=
  if levelB && hourly then some 6078 else none
def supported (group ongoingJob : Bool) :=
  if group then (2644,661) else if ongoingJob then (6012,1503) else (8024,2006)
-- @ 398 443|持续与过渡支持仅B级小时栏有价，个别、持续个别与团体支持就业三行四个季度小时与小时表价相同|分开不同项目，NA不作零价，等级由采购方决定
theorem employment :
    ongoing true false = none ∧ ongoing true true = some 6078 ∧
    [supported false false,supported false true,supported true false].all
      (fun p => p.1 == 4 * p.2) := by decide

def companion : Nat → Option Nat
 | 1 => some 1070 | 2 => some 535 | 3 => some 357 | _ => none
def levelAB (daySupport levelA : Bool) :=
  if daySupport then (if levelA then 1649 else 944) else (if levelA then 1254 else 1435)
-- @ 418 423 463|415社区日间支持与423的AB等级价序相反，414陪伴三人档乘三与单人档差一分|均为15分钟，模拟乘法不推定允许多人累计请款
theorem quarterHour :
    levelAB true true > levelAB true false ∧ levelAB false true < levelAB false false ∧
    (companion 3).map (fun c => 3*c) = (companion 1).map Nat.succ := by decide

def integrated (gle : Bool) := if gle then 4042 else 5937
def pact (small : Bool) := if small then 7241 else 6321
-- @ 478 498|Integrated Team配合GLE或SIE与PACT 50及80各自的登记日价，任何外部资格前提仍独立|仅比较101表价，不推断130临床条件
theorem enrollment (qualified : Bool) :
    cap 6500 (pact true) = 6500 ∧ cap 6500 (pact false) = 6321 ∧
    integrated true < integrated false ∧ (qualified && decide (0 < pact true)) = qualified := by
  exact ⟨by decide,by decide,by decide,by cases qualified <;> decide⟩

def perClient (ecop : Bool) := if ecop then 102512 else 45741
def payee (high : Bool) := if high then 22662 else 7129
-- @ 433 468|ECOP、Home Care直接服务和机构代收人基本与高强度的每客户月价在相同采购基数下可折叠为相同批准额|仅普通月价，不含个案调整
theorem monthlyCollapse (charge : Nat) (h : charge ≤ 7129) :
    [perClient true,perClient false,payee true,payee false].map (cap charge) =
    [charge,charge,charge,charge] := by
  simp [cap,perClient,payee]
  omega

def regional (regionOne : Bool) := if regionOne then 5466000 else 4943700
def dvFTE (child : Bool) := if child then 259100 else 246200
-- @ 488 493|听障独立生活地区1和2月价随地区变化，家庭暴力项目同为0.25直接照护FTE但儿童暴露项目较高|仅地区基础表及社区项目，无手语增项
theorem differingMonthly :
    regional true - regional false = 522300 ∧ dvFTE true - dvFTE false = 12900 := by decide

def abModel (respite a : Bool) :=
  if respite then (if a then 8495100 else 11727000) else (if a then 1398100 else 2411700)
def leadTier : Nat → Option Nat
  | 1 => some 3333300 | 2 => some 4036600 | 3 => some 4701200
  | 4 => some 5166200 | 5 => some 7240700 | 6 => some 9576600 | _ => none
-- @ 483 503 508|Alternative to Lock-up与Respite同名A/B月额不可互换，Lead Agency六档之外不外推|排除IC及增项，表价仅对应相应项目
theorem monthlyModel :
    cap 3000000 (abModel true true) = 3000000 ∧ cap 3000000 (abModel false true) = 1398100 ∧
    leadTier 6 = some 9576600 ∧ leadTier 7 = none := by decide

def mobility : Nat → Option Nat
  | 1 => some 10584 | 2 => some 11972 | 3 => some 13360 | _ => none
def stable (peer : Bool) := if peer then 8239 else 8193
-- @ 458 529|定向行动服务前三档小时额等差，Safe and Stable一般与同伴专家小时差额可因较低基数归零|排除按日支持服务
theorem hourly :
    (mobility 1).map (· + 1388) = mobility 2 ∧ (mobility 2).map (· + 1388) = mobility 3 ∧
    cap 8100 (stable true) = cap 8100 (stable false) ∧ stable false < stable true := by decide

def completed (placement : Bool) := if placement then 500500 else 487100
def site3 (intermediate : Bool) := if intermediate then 84244 else 83580
-- @ 448 473|单容量3 FTE基础与中间日额相差664分，登记完成与安置成果完成价差134美元|限所列分支，不能由价格推断何时完成
theorem unitsDistinct :
    site3 true - site3 false = 664 ∧ completed true - completed false = 13400 := by decide

def g2067First (date usual : Nat) : Option Nat :=
  if 20250328 ≤ date ∧ date ≤ 20250630 then some (cap usual 19082) else none
-- @ 514|G2067首期每周上限受一般公众通常费限制，7月1日不再落入首期|只含Medicare登记OTP首期，日期输入为有效YYYYMMDD
theorem otpWindow :
    g2067First 20250328 18500 = some 18500 ∧ g2067First 20250630 22000 = some 19082 ∧
    g2067First 20250701 22000 = none := by decide

-- @ 413 325|H0019-HF青少年不含食宿日额与H0010亚急性及H0011急性住院表价三者的低价限制反例|只在各自分类及单位成立时独立比较，不合并项目
theorem residential (c : Nat) (lo : 43200 < c) (hi : c ≤ 50062) :
    cap c 43200 < cap c 50062 ∧ cap c 50062 = cap c 62528 := by unfold cap; omega

-- @ 438 524|Direct Care III两个半小时单价合计高于小时价一分，G0156及UD与99509三行基本与附加合计均相符|仅算术，不把不同时长费率或项目混用
theorem staffing :
    2 * 1925 = (3849 : Nat) + 1 ∧ 740 + 89 = (829 : Nat) := by decide

def latePenalty (late imposes : Bool) (assessedDays : Nat) :=
  if late && imposes then assessedDays*100 else 0
-- @ 537 544 551|EOHHS对相应设施逾期报告或资料、医院及管理式组织逾期资料有每日100美元裁量，逾期不自动征收|分别按512.05(3)、514.05(3)、515.06(2)及相应书面期限预判逾期；计罚日数外给
theorem discretion (days : Nat) :
    latePenalty true false days = 0 ∧ latePenalty true true days = days*100 ∧
    latePenalty false true days = 0 := by simp [latePenalty]

def surcharge (payer : Bool) (fiscalDollars : Nat) := payer && decide (fiscalDollars ≥ 1000000)
-- @ 555|可计付款恰满百万美元仍需属于附加费付款人，少一美元不通过|上州财政年或最近有数据年度，排除代付例外争议
theorem million :
    surcharge true 999999 = false ∧ surcharge true 1000000 = true ∧ surcharge false 1000000 = false := by decide
end MAPayment

#print axioms MAPayment.lowerOf
#print axioms MAPayment.adaBoundary
#print axioms MAPayment.shelterUnits
#print axioms MAPayment.dailyAnomaly
#print axioms MAPayment.employment
#print axioms MAPayment.quarterHour
#print axioms MAPayment.enrollment
#print axioms MAPayment.monthlyCollapse
#print axioms MAPayment.differingMonthly
#print axioms MAPayment.monthlyModel
#print axioms MAPayment.hourly
#print axioms MAPayment.unitsDistinct
#print axioms MAPayment.otpWindow
#print axioms MAPayment.residential
#print axioms MAPayment.staffing
#print axioms MAPayment.discretion
#print axioms MAPayment.million
