import Std
namespace MA.Health49.Health
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section127B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section127B%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section127C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section127D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section127F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section127G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section127I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section127J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section127K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section127L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section127N
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii

/- Each example uses its own clock. Day counts, business days, hours and
   calendar months are distinct. No conversion from years to days. -/
def noticeOpportunity (served hearing : Nat) (emergency : Prop) :=
  emergency ∨ served+5≤hearing
def statutoryVacate (written : Prop) (finding order : Nat) :=
  written ∧ finding<order
def regulatoryVacate (written : Prop) (finding order : Nat) :=
  written ∧ finding≤order

--@ 31369 3697 | 普通有人居住房屋的不适居认定，法条收件和规则送达同日起算，第四日不足第五日可过时间项 | §127B与410.650(B)(D)，书面通知业主与住户，听证先于认定且无紧急情形，限日序
theorem fiveDays (s : Nat) :
    ¬noticeOpportunity s (s+4) False ∧ noticeOpportunity s (s+5) False := by
  simp [noticeOpportunity]

--@ 31369 3697 | 将法条先前认定作严格时间先后理解，规则准同时命令，二者时间条件差集恰为同一时刻 | §127B与410.650(F)(1)，仅测试书面不适居认定与住户腾退令，非同日简化，法律解释待核
theorem simultaneous (f o : Nat) :
    regulatoryVacate True f o ∧ ¬statutoryVacate True f o ↔ f=o := by
  simp [regulatoryVacate,statutoryVacate]; omega

--@ 31369 3697 | 即时危险书面决定可跳过普通事前听证时限，但不能仅靠危险决定而略去另项书面不适居认定 | 紧急危险书面理由充分，后续通知与听证权另核；书面认定变量特指不适居
theorem emergency (d : Nat) :
    noticeOpportunity d d True ∧ ¬regulatoryVacate False d d ∧ ¬statutoryVacate False d (d+1) := by
  simp [noticeOpportunity,regulatoryVacate,statutoryVacate]

def statutoryCopy (personal firstClass : Prop) (elapsed : Nat) :=
  (personal ∨ firstClass) ∧ elapsed≤7
def regulationCopy (personal firstClass common owner posted : Prop) (units : Nat) :=
  personal ∨ firstClass ∨ (common ∧ owner ∧ posted ∧ 3<units)

--@ 31369 3694 3700 | 业主负责的公共区违规，四户可接触且仅张贴命令副本时，规则副本路径成立而法条列明的住户送交路径未满足 | 通知对象同为住户，§127B七日与410.620(B)(2)、680(C)，不含向责任人本人的送达，保留法源协调问题
theorem postingOnly (n : Nat) :
    regulationCopy False False True True True n ∧ ¬statutoryCopy False False 1 ↔ 4≤n := by
  simp [regulationCopy,statutoryCopy]; omega

def statutoryMail (registered : Prop) := registered
def mortgageCopy (registered certified courier : Prop) :=
  registered ∨ certified ∨ courier

--@ 31369 3697 3700 | 同属§127B和410.650的不适居类命令，挂号回执可覆盖两文，单用快递签名仅符合规章列举 | §127B与410.680(E)对在册担保权人，registered与certified分开建模，未处理一般送达等同规则
theorem mortgageMail (registered certified courier : Prop) :
    (mortgageCopy registered certified courier ∧ ¬statutoryMail registered) ↔
    ¬registered ∧ (certified ∨ courier) := by unfold mortgageCopy statutoryMail; grind

--@ 31369 3697 3710 | 一般拆除等待期若实际封闭晚于封闭命令，满命令一周年并非必已满实际封闭一周年 | 月序同历日，持续未整改，排除书面认证九十日紧急分支，业主及在册抵押权人送达与听证另核
theorem closure (order closed : Nat) (h : order<closed) :
    order+12<closed+12 ∧ max (closed+12) (order+12)=closed+12 := by omega

def reuse (fit written removed : Prop) := fit ∧ written ∧ removed

--@ 31369 3697 3710 | 已封闭并张贴禁住告示的住宅，书面认定适居且书面准入后仍须由卫生委员会移除告示 | 410.650(F)(3)、900(B)(C)与§127B，非住户自行移除
theorem placard (p : Prop) : reuse True True p ↔ p := by simp [reuse]

def relocation (term fit voluntary : Nat) := min term (min fit voluntary)

--@ 3710 | 提供可比适宜替代住房的终点，租期未尽且尚未恢复适居时由找到永久替代并自愿终租的较早时点决定 | 410.900(E)已认定并张贴，住户非业主，voluntary为两条件均达之时
theorem endHousing (term fit v : Nat) :
    relocation term fit v < min term fit ↔ v<term ∧ v<fit := by
  unfold relocation; omega

def noInspection (hours : Nat) (inspected likely substantialCause : Prop) :=
  24≤hours ∧ ¬inspected ∧ likely ∧ ¬substantialCause
def withinInspection (listed : Bool) (business : Nat) :=
  business≤if listed then 1 else 5

--@ 31371 3652 3692 3695 | 周末可已满未检二十四小时而仍未超过列明事项的一工作日检查期 | §127C受影响租户，周五请求周六同刻，合理指称危害且非本人重大致因，410.002(D)保留司法救济，非认定机关违约
theorem weekend :
    noInspection 24 False True False ∧ withinInspection true 0 ∧
    ¬noInspection 23 False True False := by simp [noInspection,withinInspection]

--@ 31369 31371 3692 3703 | 已经检查但未认定违规时，二十四小时未检申请路线关闭，仍有针对未认定的行政听证窗口 | 假定受影响人及时书面申请，从收检查报告计三十日，其他司法路径另核
theorem inspected (h : Nat) (days : Nat) :
    ¬noInspection h True True False ∧ days≤30 ↔ days≤30 := by simp [noInspection]

def appearance (served hearing : Nat) := served+7≤hearing ∧ hearing≤14

--@ 31371 31372 | §127C通知令发出后，合法返庭日期存在当且仅当最迟第七日完成送达 | §127D从签发日起，返庭和出庭同日，不另延，我们仅核时间
theorem serviceDay (s : Nat) : (∃ h : Nat, appearance s h) ↔ s≤7 := by
  constructor
  · rintro ⟨h,hs⟩; unfold appearance at hs; omega
  · intro h; exact ⟨14,by unfold appearance; omega⟩

def listedNotice (service sent hearing : Nat) :=
  service≤sent ∧ sent+14≤hearing

--@ 31372 31377 | 如首次返庭就是接管人听证且取得名单后才寄通知，普通十四日提前量与返庭上限迫使签发当日完成送达和寄件 | §127D与I同案，名单即日取得，另次听证、预先掌握名单或法院缩短通知均另论
theorem compressed (s n h : Nat) (a : appearance s h) (b : listedNotice s n h) :
    s=0 ∧ n=0 ∧ h=14 := by unfold appearance at a; unfold listedNotice at b; omega

--@ 31372 31377 | 业主用满三日才交名单且当日寄件，同次十四日内返庭最多可给十一日接管听证提前量 | 假定通知令签发同日即送达业主、名单此前未知，法院可依动议缩短，非断言必须合并听证
theorem listGap (h lead : Nat) (a : appearance 0 h) (k : 3+lead≤h) :
    lead≤11 ∧ ¬listedNotice 0 3 h := by unfold appearance at a; unfold listedNotice; omega

def depositAllowed (rent counter : Nat) (willing : Prop) :=
  rent≤counter ∨ willing

--@ 31374 | 欠租善意争议中反请求恰抵租额无需依愿意缴欠款分支，差一单位时须另满足该分支 | §127F扣减租金后、双方善意且无其他抗辩，危害与必要性及法院书面令另核
theorem rentBoundary (r : Nat) (pay : Prop) :
    depositAllowed r r False ∧ (depositAllowed (r+1) r pay ↔ pay) := by
  simp [depositAllowed]; omega

def transfer (days paid : Nat) (order : Prop) := order ∧ 30<days ∧ paid=5

--@ 31372 31374 31375 | 地区法院命令向法院交租后三十日整与三十一日不同，原申请两美元不能抵转庭另收的五美元 | §127G任一方申请，按完整日序读after，§127D与F，明确两项费用分开
theorem transferFee :
    ¬transfer 30 5 True ∧ transfer 31 5 True ∧ ¬transfer 31 3 True ∧ 2+5=7 := by
  simp [transfer]

def toLienor (rents first taxes : Nat) := (rents-first)-taxes

--@ 31377 | 接管租金先付必要修缮营运再付税费，登记债权人有正余额当且仅当 两级支出合计低于收入 | §127I按实际可用总收入计，假设尚有到期债权，不置换留置权优先规则
theorem receiverBalance (r f tax : Nat) :
    0<toLienor r f tax ↔ f+tax<r := by unfold toLienor; omega

def hearingSale (days income median : Nat) (stay : Prop) :=
  30≤days ∧ 5*income≤6*median ∧ ¬stay

--@ 31377 | 空置住宅转给非营利机构即使听证已等三十日且未来首购者收入正达百分之一百二十，仍可能须暂停听证 | §127I假定其余申请、公允价格、资力与修缮承诺已足，法院认定他方有意愿和能力时暂停
theorem saleStay (k : Nat) (stay : Prop) :
    hearingSale 30 (6*k) (5*k) stay ↔ ¬stay := by simp [hearingSale]; omega

--@ 31377 31378 | 州补助余额债务通知登记须在到期后九十日内，不能从接管任命日误起算 | §127J已向登记业主出账而到期，§127I接管人自有留置权另核登记，未套同一期限
theorem aidLien (appointed due : Nat) (h : appointed<due) :
    appointed+90<due+90 ∧ due+91>due+90 := by omega

def repair (start contract complete : Nat) (caused blocked : Prop) :=
  5<min start contract ∧ 14<complete ∧ ¬caused ∧ ¬blocked

--@ 31380 | 租户自行维修双重逾期分支，五日内已书面签约则即使十五日未完成也不满足此双失败测试 | §127L仅取未及时开工或签约且未及时实质完工的合取读法，已书面通知、认证，无更短命令
theorem cure (s c : Nat) : ¬repair s 5 c False False := by unfold repair; omega

def deduction (prior extra peak : Nat) := prior+extra≤4*peak

--@ 31380 | 修缮抵租按较短占用或十二个月期的最高月租四倍计，历史未用额不得结转 | §127L符合资格，单户同一期间，合理必要性另核
theorem rentCap (p x peak : Nat) (h : p≤4*peak) :
    deduction p x peak ↔ x≤4*peak-p := by unfold deduction; omega

--@ 31380 | 公共区域修缮的多户总额不过线，不能反推每户都未越个人线 | 两户固定月租各一千，均受影响，同一适用期间，每户单独核
theorem commonRepair :
    deduction 0 8000 2000 ∧ ¬deduction 0 4500 1000 ∧ deduction 0 3500 1000 := by
  unfold deduction; omega

def specialLease (months : Nat) (specified lower : Prop) :=
  months=24 ∧ specified ∧ lower

--@ 31379 31380 | 两年低租且指定维修约款的特殊处理不涵盖§127C至I给付的放弃，一年加续期也不算本例两年 | §127K、L，实质低租，按两年整计，续期不计入，限分段比较
theorem noCarry (original renewal : Nat) (h : original+renewal=24) :
    specialLease original True True ↔ renewal=0 := by
  simp [specialLease]; omega

def nonOwnerLiability (families : Nat) (occupied : Prop) :=
  ¬(occupied ∧ (families=2 ∨ families=3))

--@ 31382 | 已依法追加决策者时，自住两户或三户的非业主责任例外不延至四户 | §127N开庭前申请且具决定权，排除纯受信人无私人权益例外；仅测责任条款适用
theorem familySize (n : Nat) (h : 2≤n) : nonOwnerLiability n True ↔ 4≤n := by
  simp [nonOwnerLiability]; omega

def lienUnit (listed benefited : Prop) (due now : Nat) :=
  listed ∧ benefited ∧ due<now

--@ 31370 | 公寓共用化粪系统改良以受益业主多数通过，留置仅及在册且受益单元，从到期次日生效 | §127B1/2住宅共用系统，九名受益者、含认证文件并已登记，未清偿
theorem condo (yes due : Nat) :
    (9<2*yes ∧ lienUnit True True due (due+1)) ↔ 5≤yes := by
  simp [lienUnit]; omega

def waterTemp (bath : Bool) (f : Nat) := 110≤f ∧ f≤if bath then 120 else 130

--@ 3660 | 同一供水温度能满足普通器具但不能满足浴缸淋浴的区间为华氏一百二十一至一百三十整度 | 410.150(B)(C)只按华氏原文，不换算四舍五入摄氏，供压等另核
theorem hotWater (f : Nat) :
    waterTemp false f ∧ ¬waterTemp true f ↔ 121≤f ∧ f≤130 := by
  simp [waterTemp]; omega

def waterRisk (hours : Nat) (inadequate unsafeWater shutoff : Prop) :=
  (inadequate ∧ 24≤hours) ∨ unsafeWater ∨ shutoff

--@ 3658 3659 3660 3695 | 单纯水温不足二十四小时触发列举项，不安全饮水和断水另有独立路径 | 410.630(A)(1)(3)(5)器具接法合规，温度缺陷假设已影响正常需要，排除(B)裁量认定
theorem earlyWater (h : Nat) (short : h<24) :
    ¬waterRisk h True False False ∧ waterRisk h False True False ∧
    waterRisk h False False True := by simp [waterRisk,Nat.not_le.mpr short]

--@ 3658 3695 3692 3701 | 分户水费未付不准断水，实际断水属于明列危害，住户相应投诉适用一工作日检查路径 | 410.130(D)、630(A)(3)、600(C)、700(A)；普通适用住宅，水费条款不得本地豁免
theorem shutoff : waterRisk 0 False False True ∧
    ¬withinInspection true 2 ∧ withinInspection false 2 := by
  simp [waterRisk,withinInspection]

def heatFloor (minute : Nat) :=
  if 420≤minute ∧ minute≤1380 then 68 else 64

--@ 3661 3663 3695 | 暖季法定房间晚十一点与十一点零一分温度下限相差四度，夜间达标仍可白天触发列举缺热 | 华氏整度，分钟从午夜算，合规测点，测热设备、其他房间与七十八度上限另核
theorem heatSwitch (temp : Nat) :
    heatFloor 1381 ≤ temp ∧ temp<heatFloor 1380 ↔ 64≤temp ∧ temp≤67 := by
  simp [heatFloor]; omega

def heatSeason (date mayEnd septemberStart : Nat) :=
  date≤mayEnd ∨ septemberStart≤date
def screenSeason (date : Nat) := 401≤date ∧ date≤1031

--@ 3663 3688 | 即使依法把供暖季缩至五月十五日结束和九月三十日起，两季仍有春秋重叠 | 月日数值MMDD，假设两项调整均已全辖区网上公告，普通适用住宅
theorem concurrent (day : Nat) :
    heatSeason day 515 930 ∧ screenSeason day ↔
    (401≤day ∧ day≤515) ∨ (930≤day ∧ day≤1031) := by
  unfold heatSeason screenSeason; omega

--@ 3663 3694 | 缩短供暖期后检查规章明写的九月十五日至五月三十一日期间并未同步改字，两个日期谓词可不同 | 410.620(B)(3)与180仅比文字，不推非供暖期仍构成缺热违法
theorem seasonText : heatSeason 920 531 915 ∧ ¬heatSeason 920 531 930 := by
  unfold heatSeason; omega

def tankProhibited (inches : Nat) (barometric : Prop) := barometric ∧ inches<42
def ventRule (unvented approved : Prop) := ¬unvented ∨ approved

--@ 3661 3662 3695 | 特定便携设备燃料罐恰四十二英寸不落入距离禁项，仍不能据此推导不排气合规 | 410.160(C)(1)、170(A)和630(A)(2)，无合法不排气例外；仅测试两个独立条件
theorem separation : ¬tankProhibited 42 True ∧ tankProhibited 41 True ∧ ¬ventRule True False := by
  simp [tankProhibited,ventRule]

def appliances (oven fridge : Nat) (ownO ownF : Prop) :=
  (ownO → 17≤oven) ∧ (ownF → 110≤fridge)

--@ 3655 3695 | 租户书面承接烤箱不免业主仍负担的冷藏冷冻合计容量要求 | 410.100(A)、630(A)(7)普通单元，单位十分之一立方英尺，另核安装空间与设备维护
theorem kitchen (o f : Nat) : appliances o f False True ↔ 110≤f := by simp [appliances]

--@ 3655 3656 | 共用厨房食品接触面与共用卫浴器具的消毒间隔均过线等价于较长一次间隔不超二十四小时 | 没有需更频繁消毒的情况，不替代清洁状态要求
theorem shared (k b : Nat) : k≤24 ∧ b≤24 ↔ max k b≤24 := by omega

def maleFixture (groups urinals stalls : Nat) :=
  2*urinals≤groups ∧ groups≤urinals+stalls

--@ 3656 3682 | 二十四名男住客共用一间卫生间，按三组八人需求，小便器最多替代一个便器 | 非收容所寄宿住宅，无房内独卫，专供男性，洗手池及淋浴另核
theorem halfFixtures (u s : Nat) (h : maleFixture 3 u s) :
    u≤1 ∧ 2≤s ∧ maleFixture 3 1 2 := by unfold maleFixture at *; omega

def ventilation (floor opening : Nat) (fan insufficient : Prop) :=
  (floor≤25*opening ∨ fan) ∧ (insufficient → fan)
def glazing (floor area : Nat) := 2*floor≤25*area

--@ 3666 3680 | 可居住房非厨房，有效可开口与有效玻璃面积数值相等时，满足百分之八采光足以达百分之四通风面积，反向不成立 | 无机械设备、无自然通风不足认定，排除遮挡，面积单位平方英尺
theorem daylight (floor pane : Nat) (h : glazing floor pane) :
    ventilation floor pane False False ∧ ventilation 100 4 False False ∧ ¬glazing 100 4 := by
  unfold glazing at h; simp [glazing,ventilation]; omega

--@ 3666 3694 | 面积合格仍须在卫生委员会认定自然排湿不足时配机械排气，发现潮湿另启源头调查 | 410.220(B)、620(E)已发现潮湿且已作排湿判断，检测不作唯一依据
theorem excessMoisture (mechanical : Prop) :
    ventilation 100 4 mechanical True ↔ mechanical := by simp [ventilation]

def ceiling (floor low : Nat) := 4*low≤3*floor
def floorSpace (extra usable : Nat) := 150+100*extra≤usable

--@ 3679 | 四分之三低于七英尺恰好未触发整间排除，低于五英尺部分仍须扣除，可使首人面积不足 | 200平方英尺，150低于七英尺，其中51低于五英尺，假定这是全户唯一可能计入面积
theorem lowCeiling : ceiling 200 150 ∧ ¬floorSpace 0 (200-51) ∧ floorSpace 0 (200-50) := by
  unfold ceiling floorSpace; omega

--@ 3679 | 双人睡房一百平方英尺满足该房睡眠面积，但双人整套仍需另有一百五十平方英尺 | 普通住宅单元，均为合格可居住面积，无收容所例外
theorem bedroom (other : Nat) :
    50*2≤100 ∧ floorSpace 1 (100+other) ↔ 150≤other := by unfold floorSpace; omega

--@ 3652 3679 3682 3688 | 普通收容所例外区别于专用临时过夜处整体排除，门纱例外本身不扩至窗纱 | 仅非临时过夜、受管收容所，无其他豁免，四至十月，面积例外另保留可行时床距要求
theorem screens (d : Nat) (excluded shelter : Prop) :
    (screenSeason d ∧ ¬excluded) ∧ ¬(screenSeason d ∧ ¬excluded ∧ ¬shelter) ↔
    screenSeason d ∧ ¬excluded ∧ shelter := by grind

def exitLight (units distance : Nat) := 10≤units ∧ distance≤600

--@ 3674 3675 | 十单元住宅恰六百英尺仍在此电力设施条款内，多一英尺则不同 | 410.310、320(C)限本章供电设施，最近线路可供电，另核143章§21D独立要求
theorem remote : exitLight 10 600 ∧ ¬exitLight 9 600 ∧ ¬exitLight 10 601 := by
  unfold exitLight; omega

def stair (old : Bool) (height gap : Nat) :=
  (if old then 30 else 34)≤height ∧ gap≤(if old then 6 else 4)

--@ 3686 3695 | 同一开放楼梯护栏，旧制高度间距过线而新制不合的情形可由高度或间距单独导致 | 1997年8月28日之前与之后新建对照，排除当日与替换疑义，英寸，410.630(A)(16)不测其他危险
theorem railing (h g : Nat) :
    stair true h g ∧ ¬stair false h g ↔
    30≤h ∧ g≤6 ∧ (h<34 ∨ 4<g) := by simp [stair]; omega

def mustTranslate (population speakers : Nat) := population<100*speakers

--@ 3699 | 非英语为主要语言的社区比例恰百分之一不触发指定提示语翻译，多一人即可 | 410.670(B)(5)，非紧急，社区人数整百倍，仅法定提示语
theorem languageEdge (k : Nat) :
    ¬mustTranslate (100*k) k ∧ mustTranslate (100*k) (k+1) := by unfold mustTranslate; omega

--@ 3695 3696 | 所列危险违规检查后十二小时内下令，送达后二十四小时内应善意尽力整改；从检查至后一期限不能忽略送达耗时 | 假设下令后另经delay小时送达，非要求保证修完
theorem urgentClock (issue delay effort : Nat) (h : issue≤12) (k : effort≤24) :
    issue+delay+effort≤36+delay ∧
    (issue+delay+effort=36+delay ↔ issue=12 ∧ effort=24) := by omega

def repeatCheck (issue correction inspection : Nat) (newDefect : Prop) :=
  issue+correction<inspection ∧ newDefect

--@ 3695 3696 3698 | 未列举违规到复检时已过整改期限可转为列举危害，复检同时新发现违规另开新令 | 原违规持续、无听证变更，检查后七日内发令即送、最多三十日，复检时钟转引歧义另核
theorem escalation (issue correction checkDay : Nat) (h : issue≤7) (k : correction≤30)
    (after : 37<checkDay) (newDefect : Prop) :
    repeatCheck issue correction checkDay newDefect ↔ newDefect := by
  unfold repeatCheck; exact and_iff_right (by omega)

def petition (start filed period : Nat) := start≤filed ∧ filed≤start+period

--@ 3703 3704 3705 | 通常命令送达后第七日申请且即收件，按时听证最迟落在第二十一日，迟开听证不当然使令失效 | 410.800(A)普通可申请命令，无650例外；书面及时递交，时间均日历日
theorem hearingSpan (p h : Nat) (file : petition 0 p 7) (held : petition p h 14) :
    h≤21 ∧ (h=21 ↔ p=7 ∧ h=p+14) := by unfold petition at *; omega

--@ 3703 3704 | 同日送达且收到命令，针对命令本身的七日已逾而不执行救济四十五日仍可及时的区间 | 仅比较两类适格书面听证程序，假设各自触发，不推其他司法救济丧失
theorem enforcementWindow (day : Nat) :
    ¬petition 0 day 7 ∧ petition 0 day 45 ↔ 8≤day ∧ day≤45 := by unfold petition; omega

--@ 3701 3703 | 变通获准后三天才告知申请人，质疑批准程序的三十日仍从批准日算，非自告知起 | 普通可变通条款，日历日，410.700(B)(7)、800(B)(6)期限独立
theorem varianceClock (day : Nat) :
    3≤day ∧ petition 0 day 30 ↔ 3≤day ∧ day-3≤27 := by unfold petition; omega

--@ 3712 3713 3714 | 连续不遵令每日分别定罪时，卫生机关另收代修费不替代按日罚款，亦不据此重复套无其他罚则的兜底 | 410.920、930、940假设每天罚额同值且分别定罪，三日，美元，不推法院裁量
theorem threeDays (fine charge : Nat) (h : 10≤fine) (k : fine≤500) :
    charge+30≤charge+3*fine ∧ charge+3*fine≤charge+1500 := by omega

end MA.Health49.Health
#print axioms MA.Health49.Health.fiveDays
#print axioms MA.Health49.Health.simultaneous
#print axioms MA.Health49.Health.emergency
#print axioms MA.Health49.Health.postingOnly
#print axioms MA.Health49.Health.mortgageMail
#print axioms MA.Health49.Health.closure
#print axioms MA.Health49.Health.placard
#print axioms MA.Health49.Health.endHousing
#print axioms MA.Health49.Health.weekend
#print axioms MA.Health49.Health.inspected
#print axioms MA.Health49.Health.serviceDay
#print axioms MA.Health49.Health.compressed
#print axioms MA.Health49.Health.listGap
#print axioms MA.Health49.Health.rentBoundary
#print axioms MA.Health49.Health.transferFee
#print axioms MA.Health49.Health.receiverBalance
#print axioms MA.Health49.Health.saleStay
#print axioms MA.Health49.Health.aidLien
#print axioms MA.Health49.Health.cure
#print axioms MA.Health49.Health.rentCap
#print axioms MA.Health49.Health.commonRepair
#print axioms MA.Health49.Health.noCarry
#print axioms MA.Health49.Health.familySize
#print axioms MA.Health49.Health.condo
#print axioms MA.Health49.Health.hotWater
#print axioms MA.Health49.Health.earlyWater
#print axioms MA.Health49.Health.shutoff
#print axioms MA.Health49.Health.heatSwitch
#print axioms MA.Health49.Health.concurrent
#print axioms MA.Health49.Health.seasonText
#print axioms MA.Health49.Health.separation
#print axioms MA.Health49.Health.kitchen
#print axioms MA.Health49.Health.shared
#print axioms MA.Health49.Health.halfFixtures
#print axioms MA.Health49.Health.daylight
#print axioms MA.Health49.Health.excessMoisture
#print axioms MA.Health49.Health.lowCeiling
#print axioms MA.Health49.Health.bedroom
#print axioms MA.Health49.Health.screens
#print axioms MA.Health49.Health.remote
#print axioms MA.Health49.Health.railing
#print axioms MA.Health49.Health.languageEdge
#print axioms MA.Health49.Health.urgentClock
#print axioms MA.Health49.Health.escalation
#print axioms MA.Health49.Health.hearingSpan
#print axioms MA.Health49.Health.enforcementWindow
#print axioms MA.Health49.Health.varianceClock
#print axioms MA.Health49.Health.threeDays
