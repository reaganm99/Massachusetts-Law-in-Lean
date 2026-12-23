import Std
namespace MA.Probate40.Succession
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-101
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-102
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-103
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-105
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-106
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-107
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-108
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-109
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-110
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-113
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-114
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-301
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-302
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-401
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-403
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-404
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-405
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-501
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-502
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-505
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-506
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-507
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-509
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-510
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-511
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-512
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-513
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-514
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-515
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-516
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-601
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-602
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-603
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-604
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-605
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-606
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-607
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-608
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-609
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-610
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-702
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-703
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-704
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-705
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-708
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-709
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-711
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-802
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-901
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-902
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-903
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-904
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section2-905

/- Finite family configurations. Equalities for shares are exact integer-unit
   constraints; no rounding convention is presumed. -/
def intestate (estate devised : Nat) := estate - devised
def parentPool4 (estate : Nat) := estate - 200000
def mixedPool2 (estate : Nat) := estate - 100000

--@ 40382 40383 40384 | 部分遗嘱未处分部分有配偶与双亲、无后代，父母各得扣除二十万后余额八分之一 | 不另排除法定继承人，无预付、整除，先算未处分净额，父母平分配偶分后余额
theorem parentsAfterWill (e w a b : Nat)
    (pool : 4*(a+b)=parentPool4 (intestate e w)) (same : a=b) :
    8*a=e-(w+200000) := by
  unfold parentPool4 intestate at *
  omega

--@ 40383 40384 | 混合家庭尚存一名非共同子女时，遗产大于十万则该独生子女的余额严格大于无后代父母支系的余额 | 比较两个有配偶家庭，等额净遗产，四倍放大
theorem childVsParents (e : Nat) (h : 100000 < e) :
    parentPool4 e < 2*mixedPool2 e := by
  unfold parentPool4 mixedPool2
  omega

def withMother (hasSpouse : Bool) (estate : Nat) :=
  if hasSpouse then parentPool4 estate else 4*estate

def spouse (divorced remarried rightsOrder : Bool) :=
  (!divorced || remarried) && !rightsOrder

--@ 40443 40383 40384 | 只有母亲及前配偶时，重新结婚令母亲份额在净遗产不超过二十万时归零，仍有终结全部婚产权益裁令时则不归零 | §2-802(a)(b)(3) 不含无效离婚分支，裁令独立假设，四倍金额
theorem remarriage (e : Nat) (h : e ≤ 200000) (p : 0 < e) :
    withMother (spouse true true false) e = 0 ∧
    withMother (spouse true true true) e > 0 := by
  simp [withMother, spouse, parentPool4]
  omega

def noTaker (available veteran member : Bool) :=
  if available then (false,false)
  else if veteran && member then (false,true) else (true,false)

--@ 40384 40386 | 尚有符合条件的父母后代可取时，退伍军人之家专项归属不启动，无可取者且死亡时仍为州办之家成员才转入该家专款 | 假定无配偶、父母、后代、其他顺位人，无遗嘱修正，二元组为普通归州及专项
theorem veteransHome (eligible : Bool) :
    noTaker eligible true true = (false,true) ↔ eligible=false := by
  cases eligible <;> decide

/-- One living child, two deceased children with respectively one and two
surviving children. The three grandchildren have no living parent. -/
def pooled (e living grand : Nat) :=
  3*living=e ∧ 3*grand=2*living
def byBranch (e living only oneOfTwo : Nat) :=
  3*living=e ∧ only=living ∧ 2*oneOfTwo=living

--@ 40384 40387 | 一在世子女加两个留有后代的先亡子女，三个孙辈平分两份，精确分配守恒且各得总额九分之二 | §2-103(1)、106(b) 无配偶，只算两代，孙辈均出自先亡支系
theorem poolingConserves (e c g : Nat) (h : pooled e c g) :
    c+3*g=e ∧ 9*g=2*e := by
  unfold pooled at h
  omega

--@ 40387 40438 40439 | 后代类赠与默认适用麻州逐代均分时，先亡独孙支与两孙支的每名孙辈同额，明示按支时前者较高而后者较低 | §2-708与709，分配日同一族谱，一在世子女及两先亡支分别一孙二孙，无配偶
theorem branchReversal (e c g x y : Nat) (p : 0 < e)
    (defaultGift : pooled e c g) (specified : byBranch e c x y) :
    y < g ∧ g < x ∧ x + 2*y = 3*g := by
  unfold pooled byBranch at *
  omega

--@ 40439 | 同一族谱总额十八，按支独孙六、两孙各三，逐代均分三个孙辈各四 | §2-709(b)(c) 指定两种分法，死亡无后代者不计
theorem distributionWitness :
    pooled 18 6 4 ∧ byBranch 18 6 6 3 := by
  unfold pooled byBranch
  decide

--@ 40384 40387 40388 | 无配偶、后代、父母时，同胞及半血缘手足各在世一人，另一先亡手足留二子，两侄甥各得半血缘手足一半 | §2-106(c)、107，三支无其他重叠
theorem collateral (e full half niece : Nat)
    (same : full=half) (base : 3*full=e) (pool : 2*niece=e-(full+half)) :
    2*niece=half ∧ 6*niece=e := by omega

def oneLine (x y : Nat) := max x y

--@ 40394 | 双系候选额同为正时，双计恰好多算较小额 | §2-113 仅就该人候选额，不重算其他人
theorem doubleCounting (x y : Nat) (a : 0<x) (b : 0<y) :
    x+y-oneLine x y=min x y ∧ oneLine x y < x+y := by
  unfold oneLine
  omega

def naturalRoute (adopted step blood : Prop) := ¬adopted ∨ step ∨ blood
def adoptiveClass (adopted donorParent minorAtAdoption : Prop) :=
  adopted ∧ (donorParent ∨ minorAtAdoption)

--@ 40395 40435 | 成年继亲收养仍保留从自然父母继承路线，但第三人以养父母子女为类的赠与有未成年收养限制 | §2-114(b)、705(b) 无相反意思，收养已生效，第三人非收养人
theorem adoptionSplit :
    naturalRoute True True False ∧ ¬adoptiveClass True False False ∧
    adoptiveClass True True False := by
  simp [naturalRoute, adoptiveClass]

--@ 40395 | 对已收养且非继亲收养的子女，血亲收养例外刚好区分此处从自然父母继承的两种结果 | §2-114(b)(c) 不论其他继承障碍，已确立亲子关系
theorem consanguinity (blood : Prop) : naturalRoute True False blood ↔ blood := by
  simp [naturalRoute]

def gestating (elapsed : Nat) := 120 ≤ elapsed

--@ 40389 | 两名均在胎个体，出生后存活时长不同，拟制在世条件分离恰在较短者不足一百二十小时且较长者达标 | §2-108 仅该拟制，小时为完成时长，不推断一般存活规则
theorem afterbornSplit (x y : Nat) (h : x ≤ y) :
    (gestating x ↔ gestating y) ↔ (120 ≤ x ∨ y < 120) := by
  unfold gestating
  omega

def additionalPayment (target advanced : Nat) := target-advanced

--@ 40390 | 预付可抵份额且超额无须返还，使预付加补付等于份额与预付中较大者 | §2-109(c) 预付已按书面和估值规则确认，份额是合并计算后的目标
theorem noClawback (x a : Nat) :
    a+additionalPayment x a=max x a := by
  unfold additionalPayment
  omega

--@ 40390 40391 | 先亡子女留两个代位受领人，预付均摊，单纯欠债不摊，二者在相同目标额下各人的补付差等于半笔预付截到目标额 | §§2-109(d)、110 比较相同计算后目标额，非断言两遗产总额相同
theorem advanceNotDebt (target half : Nat) :
    additionalPayment target 0 - additionalPayment target half = min target half ∧
    2*(target-additionalPayment target half) ≤ 2*half := by
  unfold additionalPayment
  omega

def advancePaper (concurrent acknowledged : Prop) := concurrent ∨ acknowledged
def satisfactionPaper (will concurrent acknowledged : Prop) :=
  will ∨ concurrent ∨ acknowledged

--@ 40390 40429 | 仅遗嘱写明抵扣可满足遗赠抵偿文件门槛，却不自动满足法定继承预付门槛 | §2-109(a)、609(a) 遗嘱并非同期书面，内容各自针对对应抵扣
theorem writingGap (w c a : Prop) :
    satisfactionPaper w c a ∧ ¬advancePaper c a ↔ w ∧ ¬c ∧ ¬a := by
  unfold satisfactionPaper advancePaper
  grind

def priorChildFloor2 (estate protectedGift : Nat) :=
  let pool := estate-protectedGift
  2*pool-mixedPool2 pool

--@ 40383 40397 | 婚前遗嘱有前段婚姻所生非共同子女，扣除受保护赠与后余额在十万以上，余额每多一美元配偶最低额增加半美元 | §2-301(a) 三例外均无，前婚子女在世，金额放大二倍
theorem premaritalSlope (e g : Nat) (h : g+100000 ≤ e) :
    priorChildFloor2 (e+1) g=priorChildFloor2 e g + 1 := by
  simp only [priorChildFloor2, mixedPool2]
  omega

--@ 40397 | 婚前遗嘱已赠配偶的财产先冲抵最低额，赠与足额恰好无需再削减其他可减遗赠 | §2-301(b) 仅算待补差额，不决定具体减额顺序，金额同一尺度
theorem spouseCredit (e g received : Nat) :
    priorChildFloor2 e g-received=0 ↔ priorChildFloor2 e g ≤ received := by omega

--@ 40398 | 遗嘱原赠两个子女九十及三十，后生一遗漏子女按均额得四十，原两人按比例削减后保留六十和二十 | §2-302(a)(2) 无(b)例外，现金，同质现时利益，其他财产不入池
theorem omittedRatably (x a b : Nat) (equal : 3*x=90+30)
    (ratable : 90-a=3*(30-b)) (total : x+a+b=120) :
    x=40 ∧ a=60 ∧ b=20 := by omega

def firstOmission (allToParent survives entitled intentional replacement : Prop) :=
  ¬(allToParent ∧ survives ∧ entitled) ∧ ¬intentional ∧ ¬replacement

--@ 40398 | 立遗嘱时无在世子女且几乎全留另一父母，该人虽在世但不能依遗嘱取得时，父母例外失效 | §2-302(a)(1)(b) 非故意，无替代转让，非不动产
theorem otherParent (entitled : Prop) :
    firstOmission True True entitled False False ↔ ¬entitled := by
  simp [firstOmission]

def selection (gross lien : Nat) := min 10000 (gross-lien)
def topUp (gross lien other allowance : Nat) :=
  min (10000-selection gross lien) (other-allowance)

--@ 40401 | 选定物上担保额每多一美元，净值在零与一万之间时补缺需求多一美元 | §2-403(a) 仅有该物，无其他豁免物，死亡日估值
theorem lienSensitivity (g l : Nat) (lo : l<g) (hi : g≤l+10000) :
    10000-selection g (l+1) = 10000-selection g l+1 := by
  unfold selection
  omega

--@ 40401 40402 | 把不足部分置于家庭津贴之后，豁免实收合计等于一万与选定物净值加可用余额中较小者 | §§2-403、404 当地住所，津贴已确定，从其他资产先支付，其他债权无担保
theorem allowanceFirst (g l o a : Nat) :
    selection g l + topUp g l o a = min 10000 (selection g l + (o-a)) := by
  unfold topUp selection
  omega

def localInstallment (domicile : Prop) (perMonth months : Nat) :=
  domicile ∧ perMonth ≤ 1500 ∧ months ≤ 12

--@ 40399 40402 40403 | 本州住所且遗产不足清偿时，代表按月定额十二期总额不超其一次给付上限，取等须每期一千五百 | §§2-401、404、405 限代表自行确定，未排除法院另定
theorem annualCeiling (localLaw : Prop) (pay : Nat) (h : localInstallment localLaw pay 12) :
    12*pay ≤ 18000 ∧ (12*pay=18000 ↔ pay=1500) := by
  have := h.2.1
  omega

--@ 40401 40402 40403 | 代表津贴按月支付可仍在期限内，而配偶免租六个月已过 | §2-403(b)、404、405 本州住所，管理期间、给付合理、受益人仍在世
theorem seventhMonth : localInstallment True 1500 7 ∧ ¬(7:Nat) ≤ 6 := by
  simp [localInstallment]

--@ 40403 | 六期每期两千总数未超一次性授权，仍越过代表按月权限 | §2-405 假定本州适用，未推断法院能否许可
theorem totalNotEnough : 6*2000 ≤ (18000:Nat) ∧ ¬localInstallment True 2000 6 := by
  simp [localInstallment]

def signing (own present directed : Prop) := own ∨ (present ∧ directed)
def executed (age witnesses : Nat) (sound written signedOK : Prop) :=
  18 ≤ age ∧ sound ∧ written ∧ signedOK ∧ 2 ≤ witnesses
def savedDevise (others : Nat) (proof : Prop) := 2 ≤ others ∨ proof

--@ 40404 40405 40408 | 十八岁有能力本人签字且一位受益见证人加一位无利益见证人符合人数，受益见证人遗赠仍须另证免责事实 | §§2-501、502、505 普通书面遗嘱，合格见证均签字，证明同时涵盖条款加入及签署无该人欺诈或不当影响
theorem witnessGift (proof : Prop) :
    executed 18 2 True True (signing True False False) ∧ (savedDevise 1 proof ↔ proof) := by
  simp [executed, signing, savedDevise]

--@ 40405 40408 | 仅一个受益见证人且无另证时，满足其他无类似受益签字见证人数要求必超普通遗嘱最低人数 | 见证人均合格且实际见证签署或确认
theorem thirdWitness (others : Nat) (h : savedDevise others False) :
    2 < 1+others := by
  simp [savedDevise] at h
  omega

def chosenLaw (written domestic place nexus : Prop) :=
  written ∧ (domestic ∨ place ∨ nexus)

--@ 40405 40409 | 代签虽有指示但欠清醒在场不走本地普通签署路径，仍可走签署地当时法的书面遗嘱路径 | §2-506 仅形式准据，假定签署地法合规，未裁定能力或实体效力
theorem foreignExecution :
    ¬signing False False True ∧ chosenLaw True (signing False False True) True False := by
  simp [signing, chosenLaw]

def revivedByWriting (terms : Prop) := terms

def revoked (complete incompatible : Prop) := complete ∨ incompatible
def revivedByAct (whole evidenceFor evidenceAgainst : Prop) :=
  (whole ∧ evidenceFor) ∨ (¬whole ∧ ¬evidenceAgainst)

--@ 40410 40412 | 后遗嘱无明示撤销且替代推定未被反驳，后又依法行为撤销且无恢复意思证据，冲突部分仅在先前属部分撤销时默认恢复 | §§2-507、509 后遗嘱若不完整则仅有部分冲突，完整处分时全部替代
theorem revivalAsymmetry (complete : Prop) :
    revoked complete True ∧ (revivedByAct complete False False ↔ ¬complete) := by
  simp [revoked, revivedByAct]

--@ 40412 | 部分撤销后，撤销后遗嘱若改用第三份遗嘱且其条款未显示恢复意图，将不同于无反向证据的行为撤销 | §2-509(b)(c) 第三遗嘱恢复门槛由其条款显示的意图给出
theorem methodDifference (termsShowIntent : Prop) :
    (revivedByAct False False False ∧ ¬revivedByWriting termsShowIntent) ↔ ¬termsShowIntent := by
  simp [revivedByWriting, revivedByAct]

def independentEvent (otherWill separatePurpose : Prop) := otherWill ∨ separatePurpose

def incorporated (writtenAt signedAt : Nat) (intent identified : Prop) :=
  writtenAt ≤ signedAt ∧ intent ∧ identified
def listGift (tangible money otherwiseGiven signed clear : Prop) :=
  tangible ∧ ¬money ∧ ¬otherwiseGiven ∧ signed ∧ clear

--@ 40413 40415 40416 | 晚于遗嘱签署才编制且无独立意义的签名清单，不能走既存文书或独立事件路径，但可走特定动产清单路径 | §§2-510、512、513 立遗嘱人签署，物及受领人明确，遗嘱引用，物未另处分
theorem laterList (w d : Nat) (h : w<d) (cash : Prop) :
    ¬independentEvent False False ∧ ¬incorporated d w True True ∧
      (listGift True cash False True True ↔ ¬cash) := by
  simp [independentEvent, incorporated, listGift, h]

def toResidue (failed substitution : Prop) := failed ∧ ¬substitution

def trustRoute (named written otherWill otherDead terminated override : Prop) :=
  named ∧ (written ∨ (otherWill ∧ otherDead)) ∧ (¬terminated ∨ override)

--@ 40414 40415 | 他人在立遗嘱人身后另立的遗嘱事件可以独立有意义，但作为信托条款唯一载体时须该人先于本立遗嘱人死亡 | §§2-511、512 指他人在本立遗嘱人身故后另立遗嘱，信托已识别，无其他条款文书
theorem laterThirdParty (event death : Nat) (h : death<event) :
    independentEvent True False ∧ (event < death ∨ death < event) ∧ ¬trustRoute True False True False False False := by
  simp [independentEvent, trustRoute, h]

--@ 40414 40424 | 信托生前终止且无相反安排时，原非剩余信托遗赠失效并归剩余 | §2-511(c)、604(a) 排除防失效替代，假定其他要件满足，布尔值表示失效后归入
theorem terminatedTrust (override : Prop) :
    toResidue (¬trustRoute True True False False True override) False ↔ ¬override := by
  simp [toResidue, trustRoute]

def testamentaryEvidence (intrinsic extrinsic : Prop) := intrinsic ∨ extrinsic

def contractProof (terms expressRef outside signed : Prop) :=
  terms ∨ (expressRef ∧ outside) ∨ signed

--@ 40405 40417 | 外证可支持遗嘱意思，若只有外证且无合同实质条文或另签书面，继承合同证据路径仍须遗嘱明示引用 | §2-502(b)、514 生效后合同，外证足证条款，共同遗嘱无不撤销合同推定
theorem extrinsicLimits (ref : Prop) :
    testamentaryEvidence False True ∧ (contractProof False ref True False ↔ ref) := by
  simp [testamentaryEvidence, contractProof]

def livingRelease (self authorized : Prop) := self ∨ authorized
def delivery (notice day : Nat) (known recipient court : Prop) :=
  day ≤ notice+30 ∧ ((known ∧ recipient) ∨ (¬known ∧ court))

--@ 40418 40419 | 生前无授权的第三人不得领取法院寄存件，死后普通保管人已知其能办理认证时在通知后三十日交付给他可满足交付条件 | §§2-515、516 对照不同保管场景，不套用同一法院流程
theorem recipientsChange (d : Nat) :
    ¬livingRelease False False ∧ delivery d (d+30) True True False ∧
    ¬delivery d (d+30) True False True := by
  simp [livingRelease, delivery]

--@ 40419 | 死亡到接获通知有延迟时，三十日截止相对死亡日后第三十日顺延同样时长 | §2-516 保管人未知可办理者送适当法院，不推断故意或损害
theorem delayedNotice (death lag : Nat) (h : 0<lag) :
    delivery (death+lag) (death+30+lag) False False True ∧ death+30 < death+30+lag := by
  simp [delivery]
  omega

def noContrary (contrary : Prop) (term : Prop) := ¬contrary ∧ term
def substitute (family predeceased issue : Prop) := family ∧ predeceased ∧ issue

--@ 40421 40423 40424 40432 | 未证存活视作先亡时，祖父母后裔受遗人有存活后代则非剩余遗赠由后代替代，不能直接转入剩余 | §§2-601、603、604、702(d) 假定无相反意图、无存活例外
theorem preventLapse (issue : Prop) :
    noContrary False (toResidue True (substitute True (¬False) issue)) ↔ ¬issue := by
  simp [noContrary, toResidue, substitute]

--@ 40424 | 失效剩余份额分给原来一比三的另两名剩余受领人，若失效额是四的整数倍则较小一方所得增量唯一 | §2-604(b) 无替代，无相反意思
theorem proportionalResidue (n x y : Nat) (all : x+y=4*n) (ratio : y=3*x) :
    x=n ∧ y=3*n := by omega

--@ 40423 40429 | 先亡受遗人已有部分抵偿，两个同亲等后代平分减后金额，抵偿多二则每人少一 | §§2-603、609(c) 家属范围内、无同期反向书面、数额整除且未超遗赠
theorem satisfactionFirst (total paid x y : Nat) (h : paid+2≤total)
    (old : 2*x=total-paid) (new : 2*y=total-(paid+2)) : x=y+1 := by omega

def passes (atDeath later : Prop) := atDeath ∨ later
def securityAddition (corp option merger reinvest : Prop) :=
  (corp ∧ ¬option) ∨ merger ∨ reinvest

--@ 40422 40425 | 行使购买选择权所增股份可在死亡时遗嘱资产内，但不靠一般公司行动增加原证券特定遗赠 | §§2-602、605 无相反意思，原证券签署时已持有，非合并或再投资，另有剩余条款
theorem optionLimit (reinvest : Prop) :
    passes True False ∧ (securityAddition True True False reinvest ↔ reinvest) := by
  simp [passes, securityAddition]

def makeWhole (net unpaid : Nat) := net-unpaid

--@ 40426 | 监护财产管理人出售特定遗赠物，死亡时尚欠价款先归受领人，净价金钱遗赠扣减后两者之和不重复 | §2-606(a)至(d) 无恢复能力一年例外，尚欠不超净价，无其他权利
theorem saleCredit (net unpaid : Nat) (h : unpaid≤net) :
    unpaid + makeWhole net unpaid = net := by
  unfold makeWhole
  omega

--@ 40426 40427 | 管理人合格抵押下，特定遗赠物带贷传递，另给等额未偿贷款的普通金钱遗赠恰补净值差 | §§2-606(b)至(d)、607 无(a)项重复抵扣或恢复能力例外，权益足、贷款不超过物值且足额给付
theorem mortgageStillAttached (value loan : Nat) (h : loan≤value) :
    value-loan+makeWhole loan 0=value := by
  unfold makeWhole
  omega

def powerIntent (general fallback includePower : Prop) :=
  (general ∧ ¬fallback) ∨ includePower

--@ 40428 | 创设文件已有有效缺省受赠时，即使一般指定权也须另见遗嘱纳入意图才过一般剩余条款意图门槛 | §2-608(a) 无特别提及要求，仅必要条件
theorem fallbackGift (manifest : Prop) :
    powerIntent True True manifest ↔ manifest := by
  simp [powerIntent]


--@ 40421 40422 40430 | 有相反安排时，身后取得财产的默认涵盖及年金从死亡起享受的默认规则均可能被排除 | §§2-601、602、610(a) 两项相反安排分别判定，仅检验默认分支
theorem separateDirections (a b : Prop) :
    (noContrary a (passes False True) ∧ ¬noContrary b True) ↔ (¬a ∧ b) := by
  simp [noContrary, passes]

def survivalRule (disaster period duplication : Prop) := ¬(disaster ∨ period ∨ duplication)

--@ 40432 | 未能证明存活也不能忽略明定存活期间或明示不需期间的文书 | §2-702(d)(2) 排除其他例外，不代算文书要求
theorem specifiedPeriod (p : Prop) :
    (survivalRule False p False ∧ ¬False) ↔ ¬p := by simp [survivalRule]

--@ 40432 | 三名附生存者权共有人无法确定最后存活者，三等分的每人额小于假设两人各半的金额 | §2-702(c) 同一正总额的两个配置，整除，无(d)例外
theorem coownerCount (value two three : Nat) (v : 0<value)
    (h : 2*two=value) (k : 3*three=value) :
    three<two ∧ 6*(two-three)=value := by omega

def validInterest (certain : Prop) (start outcome : Nat) :=
  certain ∨ outcome ≤ start+90

--@ 40446 40447 | 有单独转为无条件实益所有人之权时，九十年期间从该权终止算，两个起算方案判断分离的区间精确可定 | §§2-901(a)(2)、902(b) 无存续生命确定性路径，无其他除外；结果发生在终止以后
theorem powerClock (create finish result : Nat) (_h : create ≤ finish) :
    (validInterest False finish result ∧ ¬validInterest False create result) ↔
    (create+90 < result ∧ result ≤ finish+90) := by
  simp only [validInterest, false_or]
  omega

--@ 40446 40447 | 原出资后二十年向既有信托追加，追加后第七十一年才归属，按原始时点已超九十年 | §2-902(c) 无(a)(1)确定性路径和其他例外，整年同月日
theorem laterContribution (start : Nat) :
    ¬validInterest False start (start+20+71) ∧
    validInterest False (start+20) (start+20+71) := by
  simp only [validInterest, false_or]
  omega

def reformation (petition invalid risk due cannotInTime : Prop) :=
  petition ∧ (invalid ∨ (risk ∧ due) ∨ cannotInTime)

--@ 40446 40448 | 类别赠与尚未失效但有失效风险，首名成员份额已到占有时点即可在适格申请下触发重整 | §2-903(2) 另两支排除，重整仍须符合§2-901九十年及最接近分配方案
theorem riskBeforeInvalidity (due : Prop) :
    reformation True False True due False ∧ validInterest False 0 90 ↔ due := by
  simp [reformation, validInterest]

def excluded (nondonative exceptional independent : Prop) :=
  (nondonative ∧ ¬exceptional) ∨ independent

--@ 40449 | 非赠与转让若属婚前协议等列举情形，不再仅凭非赠与排除永续限制，独立除外仍可生效 | §2-904(1) 对比其他独立排除事项
theorem exclusionException (other : Prop) :
    excluded True True other ↔ other := by
  simp [excluded]

--@ 40447 40450 | 可撤回的指定权行使在生效日前作出而在生效日才不可撤回时，按不可撤回日进入新法前瞻分支 | §2-905(a) 对§2-902(a)的一般时点例外，生效日外给，不判断旧法重整
theorem prospectivity (act effective fixed : Nat) (h : act < effective)
    (k : fixed = effective) : effective ≤ fixed ∧ ¬effective ≤ act := by omega

def futureSpouse (living remarried : Bool) := living && !remarried

--@ 40441 40383 40384 | 指定者的配偶在未来继承人类受益时点改嫁且仍在世，其被排除使唯一在世母亲份额增加 | §2-711 假定适用麻州住所法，无后代、无相反条款，改嫁指另嫁他人，金额四倍
theorem futureMother (e : Nat) (p : e>0) :
    withMother (futureSpouse true false) e < withMother (futureSpouse true true) e := by
  simp only [futureSpouse, withMother, Bool.not_false, Bool.not_true, Bool.and_true,
    Bool.and_false, if_true, Bool.false_eq_true, if_false, parentPool4]
  omega

def localChoice (selected elective exempt policy : Prop) :=
  selected ∧ ¬(elective ∨ exempt ∨ policy)

--@ 40409 40433 | 订立地法合规可支持书面遗嘱形式，但选择同州法解释赠与若抵触应适用的本州豁免财产规定，仍不满足准据法路径 | §§2-506、703 仅判断不同准据门槛，冲突事实外给
theorem twoLawQuestions (conflict : Prop) :
    chosenLaw True False True False ∧
    (localChoice True False conflict False ↔ ¬conflict) := by
  simp [chosenLaw, localChoice]

def qtipCharge (instrument statute : Bool) (ordinary qtip : Nat) :=
  if instrument || statute then ordinary + qtip else ordinary

--@ 40434 | 死亡税概括指令对合格可终止权益税款默认排除，若税法明确要求纳入则两种支付范围之差恰为该税额 | §2-704 假定终身合格收益权，文书未另指明，仅算指令范围
theorem qtipDifference (o q : Nat) :
    qtipCharge false true o q - qtipCharge false false o q = q := by
  simp [qtipCharge]

def realtyClaim (timely claimant : Prop) := timely ∧ claimant

--@ 40398 | 其他父母例外未触发仍不能替代一年内申报要求，错过申报将独立阻断遗漏子女不动产份额 | §2-302(a)(1)(e) 无故意遗漏或替代转让，及时指本人或代表在认证登记处死亡后一年内申报
theorem omittedLand (timely : Prop) :
    realtyClaim timely (firstOmission True False False False False) ↔ timely := by
  simp [realtyClaim, firstOmission]

--@ 40401 40402 | 选定动产价值九千但有担保四千，其他可用七千且先付津贴三千，则豁免实得仅九千 | 假定本州适用，除此无可用财产
theorem deficientAfterAllowance :
    selection 9000 4000 + topUp 9000 4000 7000 3000 = 9000 := by
  unfold topUp selection
  decide

end MA.Probate40.Succession
#print axioms MA.Probate40.Succession.parentsAfterWill
#print axioms MA.Probate40.Succession.childVsParents
#print axioms MA.Probate40.Succession.remarriage
#print axioms MA.Probate40.Succession.veteransHome
#print axioms MA.Probate40.Succession.poolingConserves
#print axioms MA.Probate40.Succession.branchReversal
#print axioms MA.Probate40.Succession.distributionWitness
#print axioms MA.Probate40.Succession.collateral
#print axioms MA.Probate40.Succession.doubleCounting
#print axioms MA.Probate40.Succession.adoptionSplit
#print axioms MA.Probate40.Succession.consanguinity
#print axioms MA.Probate40.Succession.afterbornSplit
#print axioms MA.Probate40.Succession.noClawback
#print axioms MA.Probate40.Succession.advanceNotDebt
#print axioms MA.Probate40.Succession.writingGap
#print axioms MA.Probate40.Succession.premaritalSlope
#print axioms MA.Probate40.Succession.spouseCredit
#print axioms MA.Probate40.Succession.omittedRatably
#print axioms MA.Probate40.Succession.otherParent
#print axioms MA.Probate40.Succession.lienSensitivity
#print axioms MA.Probate40.Succession.allowanceFirst
#print axioms MA.Probate40.Succession.annualCeiling
#print axioms MA.Probate40.Succession.seventhMonth
#print axioms MA.Probate40.Succession.totalNotEnough
#print axioms MA.Probate40.Succession.witnessGift
#print axioms MA.Probate40.Succession.thirdWitness
#print axioms MA.Probate40.Succession.foreignExecution
#print axioms MA.Probate40.Succession.revivalAsymmetry
#print axioms MA.Probate40.Succession.methodDifference
#print axioms MA.Probate40.Succession.laterList
#print axioms MA.Probate40.Succession.laterThirdParty
#print axioms MA.Probate40.Succession.terminatedTrust
#print axioms MA.Probate40.Succession.extrinsicLimits
#print axioms MA.Probate40.Succession.recipientsChange
#print axioms MA.Probate40.Succession.delayedNotice
#print axioms MA.Probate40.Succession.preventLapse
#print axioms MA.Probate40.Succession.proportionalResidue
#print axioms MA.Probate40.Succession.satisfactionFirst
#print axioms MA.Probate40.Succession.optionLimit
#print axioms MA.Probate40.Succession.saleCredit
#print axioms MA.Probate40.Succession.mortgageStillAttached
#print axioms MA.Probate40.Succession.fallbackGift
#print axioms MA.Probate40.Succession.separateDirections
#print axioms MA.Probate40.Succession.specifiedPeriod
#print axioms MA.Probate40.Succession.coownerCount
#print axioms MA.Probate40.Succession.powerClock
#print axioms MA.Probate40.Succession.laterContribution
#print axioms MA.Probate40.Succession.riskBeforeInvalidity
#print axioms MA.Probate40.Succession.exclusionException
#print axioms MA.Probate40.Succession.prospectivity
#print axioms MA.Probate40.Succession.futureMother
#print axioms MA.Probate40.Succession.twoLawQuestions
#print axioms MA.Probate40.Succession.qtipDifference
#print axioms MA.Probate40.Succession.omittedLand
#print axioms MA.Probate40.Succession.deficientAfterAllowance
