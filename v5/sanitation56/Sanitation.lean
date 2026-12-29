import Std
namespace MA.Sanitation56.Sanitation
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40/Section36B
-- https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
-- https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
-- https://www.mass.gov/regulations/105-CMR-43000-minimum-standards-for-recreational-camps-for-children-state-sanitary-code-chapter-iv
-- https://www.mass.gov/regulations/105-CMR-46000-lead-poisoning-prevention-and-control
-- https://www.mass.gov/regulations/105-CMR-47000-maintenance-and-construction-of-lock-up-facilities

-- 105 CMR 420.000. Floor areas in square feet, opening dimensions in inches.
def farmCamp (housing employment separate : Bool) (actual intended : Nat) :=
  housing && employment && separate && decide (2 ≤ actual ∨ 2 ≤ intended)
def habitat (covered compliant : Bool) := (covered && !compliant,covered)
--@ 3719 3720 | 雇工与经营者分户且已有两人或拟住两人均入农工营定义；不合规不得选址经营，但不因不合规改套住宅最低标准 | 住宿按农业雇佣提供，人数含相应家属，第二位仅排除410.000，未断言场外不适用其他住房法
theorem prospectiveOccupancy (actual intended : Nat) (ok : Bool) :
    (habitat (farmCamp true true true actual intended) ok).2 = true ↔ 2 ≤ actual ∨ 2 ≤ intended := by
  simp [habitat,farmCamp]

--@ 3719 3720 | 未住满但预留床位和同住经营者家庭在适用及排除上给出不同结果 | 固定农业就业联系和拟住两人，habitat第一位为违反本条经营条件
theorem scopeCounterexample :
    habitat (farmCamp true true true 0 2) false = (true,true) ∧
    habitat (farmCamp true true false 2 2) false = (false,false) ∧
    habitat (farmCamp true true true 2 0) true = (false,true) := by decide

def location (water disposal drainage traffic sharedBarn excessiveNoise clearGround : Bool) :=
  (water && disposal && drainage && traffic && !sharedBarn && !excessiveNoise,clearGround)
--@ 3721 3722 | 同址牲畜建筑或有害过噪任一阻断选址，即使清地建议已满足；清地建议未达不自动改写六项选址门槛 | 后位是should建议，固定杂草未独立造成前项危险，供水排污已审批，排水交通按无危险计
theorem grounds :
    location true true true true true false true = (false,true) ∧
    location true true true true false true true = (false,true) ∧
    location true true true true false false false = (true,false) := by decide

def shelter (safe sufficient washable dry cellar : Bool) (woodHeight : Nat) :=
  safe && sufficient && washable && dry && (cellar || decide (12 ≤ woodHeight))
def mobileUse (localOK other structuralOK : Bool) := localOK && other && structuralOK
--@ 3723 3724 3726 | 可移动住所须地方准许且同时满足本规章，地窖例外只解除木地板十二英寸要求而不免防水 | 木地板紧密平滑无潮、下方干净另足，dry同时指屋顶与侧壁防水，含搭建物
theorem mobileHomes :
    shelter true true true true false 12 = true ∧ shelter true true true true false 11 = false ∧
    shelter true true true true true 11 = true ∧ shelter true true true false true 11 = false ∧
    mobileUse false true true = false ∧ mobileUse true true false = false ∧ mobileUse true true true = true := by decide

def natural (area glass openable : Nat) (exposed : Bool) :=
  8*area ≤ 100*glass ∧ 4*area ≤ 100*(if exposed then 0 else openable)
def lighting (distance : Nat) (fixture plug toilet lanterns : Bool) :=
  (fixture && (toilet || plug),decide (1000 < distance) && !lanterns)
--@ 3727 3728 | 百平方面积采光八与可开启四分别达标，唯一天窗开启淋雨则后项失败；厕所插座例外不免灯具，一千英尺之外另查安全灯 | 取正面积房间，光源距离为最近可接电线，第二位仅为缺安全灯，不判偏远分支免除何项电气义务
theorem lightOpenings :
    natural 100 8 4 false ∧ ¬natural 100 7 4 false ∧ ¬natural 100 8 4 true ∧
    lighting 1000 true false true false = (true,false) ∧ lighting 1000 true false false false = (false,false) ∧
    lighting 1001 false false true false = (false,true) := by
  unfold natural
  decide

def deckOK (tiers gap headroom : Nat) :=
  ((tiers = 1 ∧ 36 ≤ gap) ∨ (tiers = 2 ∧ 54 ≤ gap)) ∧ 27 ≤ headroom
def sleepingFloor (older area : Nat) := 50 * older ≤ area
def sharingOK (married doubleBed : Bool) (beds : Nat) := decide (2 ≤ beds) || (married && doubleBed)
--@ 3729 3730 | 两岁不进入每人五十面积计数仍需个人床，双层四英尺半且上方二十七英寸，夫妻双人床是另一例外 | older仅数严格超过两岁者，床数按足够且分配得当，tiers限同型床、间距净高以英寸计
theorem bedConditions :
    sleepingFloor 1 50 ∧ ¬sleepingFloor 2 50 ∧ sharingOK false true 1 = false ∧ sharingOK true true 1 = true ∧
    deckOK 1 36 27 ∧ deckOK 2 54 27 ∧ ¬deckOK 2 53 27 ∧ ¬deckOK 2 54 26 ∧ ¬deckOK 3 80 40 := by
  unfold sleepingFloor deckOK
  decide

def sleepingPair (family soundPartition differentBuilding separateEntrance : Bool) :=
  differentBuilding || separateEntrance || (family && soundPartition)
def storage (separate adequate locking : Bool) := separate && adequate && locking
--@ 3731 3732 | 不同性别分住原则下家庭同楼例外仍须隔开其他住户；每人合适的独立储物位置另须锁具 | 固定同楼混住对照，separateEntrance含法定隔断，soundPartition按结构牢固、未解释成特定隔音标准
theorem familyPrivacy :
    sleepingPair true true false false = true ∧ sleepingPair true false false false = false ∧
    sleepingPair false true false false = false ∧ sleepingPair false false false true = true ∧
    storage true true false = false ∧ storage false true true = false := by decide

def linen (people sheets : Nat) (paid other : Bool) := paid && other && decide (2*people ≤ sheets)
def maintenance (days blanketMonths bagMonths : Nat) (fillingChanged cleanedBefore : Bool) :=
  (decide (days ≤ 7 ∧ blanketMonths ≤ 3 ∧ bagMonths ≤ 6) && fillingChanged,cleanedBefore)
--@ 3720 3733 3734 3735 | 提供包括付款，每人两单；即使周、三月、六月周期均满足，交付前清洁仍独立 | 固定逐人分足其他卧具，days为同一周周期、月份取完整相邻周年月，换填料按袋同步，交付指本次再发
theorem linenSeparately :
    linen 2 4 false true = false ∧ linen 2 3 true true = false ∧ linen 2 4 true true = true ∧
    maintenance 7 3 6 true false = (true,false) ∧ maintenance 8 3 6 true true = (false,true) ∧
    maintenance 7 4 6 true true = (false,true) ∧ maintenance 7 3 6 false true = (false,true) := by decide

def windowExit (width height sill outside : Nat) (ladder screen clear : Bool) :=
  28 ≤ width ∧ 32 ≤ height ∧ sill ≤ 36 ∧ (outside ≤ 72 ∨ ladder = true) ∧ screen = true ∧ clear = true
def exitFloor (sleep eat upper bothOutside : Bool) (people exits : Nat) :=
  (!(sleep || eat) || decide (2 ≤ exits)) && (!(sleep && upper && decide (10 ≤ people)) || bothOutside)
--@ 3736 3737 3738 3739 3740 | 二楼十人起两出口均须直通外面；第二出口窗内缘至多三尺而外高超过六尺还须固定梯，网窗易开和无阻独立 | 固定可轻易开启非替代墙洞，内外以英寸计，楼层只有一间卧室或餐室，exits为合格出口数，梯含楼梯
theorem exitWindows :
    windowExit 28 32 36 72 false true true ∧ ¬windowExit 28 32 36 73 false true true ∧
    windowExit 28 32 36 73 true true true ∧ ¬windowExit 28 32 37 73 true true true ∧
    ¬windowExit 28 32 36 73 true false true ∧ ¬windowExit 28 32 36 73 true true false ∧
    exitFloor true false true false 9 2 = true ∧ exitFloor true false true false 10 2 = false ∧
    exitFloor false true false false 0 1 = false := by
  unfold windowExit
  decide

def kitchen (unit common mess : Bool) := unit || common || mess
def foodRoom (cleanable lightColor fireResistant lit ventilated : Bool) :=
  cleanable && lightColor && fireResistant && lit && ventilated
def cupboard (degrees shelf : Nat) (counter easyClean : Bool) :=
  decide (degrees ≤ 45 ∧ 18 ≤ shelf) && counter && easyClean
--@ 3741 3742 3743 3744 3745 | 可在自住单元做饭或供应中央食堂均触发设施要求；浅色与照明有别，制冷最高四十五与食物离地至少十八各自独立 | 固定华氏与英寸，设备为机械、柜台架板均须易洁，fireResistant限邻墙，另需良好维修清洁
theorem kitchenGates :
    kitchen true false false = true ∧ kitchen false true false = true ∧ kitchen false false true = true ∧
    foodRoom true false true true true = false ∧ foodRoom true true false true true = false ∧
    foodRoom true true true true false = false ∧ cupboard 45 18 true true = true ∧ cupboard 46 18 true true = false ∧
    cupboard 45 17 true true = false := by decide

def dish (durable cracked chipped protectedPlace washed hotCold : Bool) :=
  durable && !cracked && !chipped && protectedPlace && washed && hotCold
def dishSinkAdvice (singleFamily twoBasins : Bool) := !singleFamily && !twoBasins
--@ 3746 3747 3751 | 碗盘有裂纹或缺口任一不合格，保护存放和每次清洗另查；多家庭双槽是建议 | 固定易清洁、冷热水量压都够，多家庭未配双槽仅记建议未达，不把建议升为义务
theorem dishStandards :
    dish true true false true true true = false ∧ dish true false true true true true = false ∧
    dish true false false false true true = false ∧ dish true false false true false true = false ∧
    dish true false false true true true = true ∧ dishSinkAdvice true false = false ∧ dishSinkAdvice false false = true := by decide

def kitchenCapacity (people area stoves : Nat) (adequate code seats isolated toiletDirect : Bool) :=
  (adequate && code && seats && isolated && !toiletDirect && decide (15 * people ≤ area),decide (people ≤ 10 * stoves))
--@ 3748 3749 3750 | 炉具按十人建议不能替代实际需要、座位、寝区分隔与每人十五净面积；餐区直通厕所单独失败 | 非家庭人数分支，炉具双眼，实际需要含工作台，座位含容量和桌面标准，第二位为建议
theorem capacityAdvice :
    kitchenCapacity 11 165 1 true true true true false = (true,false) ∧
    kitchenCapacity 11 164 2 true true true true false = (false,true) ∧
    kitchenCapacity 11 165 2 false true true true false = (false,true) ∧
    kitchenCapacity 11 165 2 true true true true true = (false,true) := by decide

def foodZone (sleep animal equipment : Bool) := !sleep && !animal && equipment
def foodSupply (furnished offered safeguarded wholesome : Bool) :=
  (!(furnished || offered) || safeguarded) && wholesome
--@ 3752 3753 3754 3755 3756 | 仅备餐、储存或供应区也禁睡眠与动物并须设备良好；免费供应与出售均须持续保护，食品本身适食另查 | 固定营内及其他法定例外不存在，不作残障协助动物适用判断
theorem foodSafeguards :
    foodZone true false true = false ∧ foodZone false true true = false ∧ foodZone false false false = false ∧
    foodSupply true false false true = false ∧ foodSupply false true false true = false ∧
    foodSupply true true true false = false := by decide

def handling (informed mealHandwash hired known suspected referred : Bool) :=
  (mealHandwash && !(hired && known),informed && (!(known || suspected) || referred))
def outbreak (suspected unusual symptoms : Bool) := suspected || (unusual && symptoms)
--@ 3757 3758 3759 | 集体备餐者每餐前法定义务与经营者提醒建议分开，明知聘用禁令和怀疑转介建议分开；疑食物中毒不须其他病异常流行 | known为已知活动性传染病，另有异常加列举突出症状才进第二通报，须立即向任一法定机关依列举渠道报告
theorem foodWarnings :
    handling false true true false true false = (true,false) ∧ handling true true true true false true = (false,true) ∧
    handling true false false false false true = (false,true) ∧ outbreak true false false = true ∧
    outbreak false true false = false ∧ outbreak false true true = true := by decide

def pestRules (prevent entry : Bool) (mesh : Nat) (fits good selfClosing : Bool) :=
  (prevent && entry,decide (16 ≤ mesh) && fits && good && selfClosing)
--@ 3760 3761 | 防虫害须兼顾预防滋生与阻入，纱门即使每英寸十六目仍须贴合完好自闭 | 固定居住建筑外部开口，按措施有效性另行判断
theorem insectScreens :
    pestRules true false 16 true true true = (false,true) ∧ pestRules true true 15 true true true = (true,false) ∧
    pestRules true true 16 true true false = (true,false) := by decide


def sourceChoice (available usingPublic approved enough : Bool) :=
  enough && (if available then usingPublic else approved)
def pump (codes maintained drainage clean : Bool) := codes && maintained && drainage && clean
def restrictedSupply (flush tap crossConnection : Bool) := flush && !tap && !crossConnection
--@ 3763 3764 3765 3766 | 冲厕例外未解除未批准来源不得设龙头及与批准管道交叉连接的禁令，另验供水选择和设备维护 | 固定有公水时优先公水读法，无时替代源须部门批准；冲厕限未批准水源、专用且无混接，排水及卫生另核
theorem flushException (tap cross : Bool) :
    (restrictedSupply true tap cross = true ↔ tap = false ∧ cross = false) ∧
    restrictedSupply false false false = false ∧ sourceChoice false false true true = true ∧
    sourceChoice false false false true = false ∧ pump true true false true = false ∧
    pump true false true true = false := by decide +revert

def privateTest (privateSource required before departmentTime : Bool) :=
  (!privateSource || required,!privateSource || before || departmentTime)
def drinkingUse (common sanitary : Bool) := !common && sanitary
--@ 3767 3768 | 私源要求检查为强制而季前一次或部门另定时间为建议，合格饮水器也不许共杯 | 固定已供饮水器，required为部门要求抽检分析，before即季前至少一次，另定时间含频次
theorem drinkingSchedule :
    privateTest true true false false = (true,false) ∧ privateTest true false true false = (false,true) ∧
    privateTest true true false true = (true,true) ∧ drinkingUse true true = false ∧ drinkingUse false false = false := by decide

def containerDuty (running shed field covered : Bool) := running || (shed && field && covered)
def barrel (filling secured overhead touchesGround : Bool) (inches : Nat) :=
  (filling || secured) && overhead && !touchesGround && decide (inches ≤ 4)
--@ 3769 3770 | 无批准流动水时棚内与田间均须有盖容器，注水期间仅解除固定塞条件，限深四英寸且管不可触地 | 只测容器与装置合规，饮水本身质量及季节卫生另行满足，触地包括长度可及
theorem fieldWater :
    containerDuty false true false true = false ∧ containerDuty false true true true = true ∧
    barrel true false true false 4 = true ∧ barrel false false true false 4 = false ∧
    barrel true false true false 5 = false ∧ barrel true false true true 4 = false := by decide

def washUnits (people basins showers laundry : Nat) :=
  (decide (people ≤ 12*basins),decide (1 ≤ showers ∧ people+3 ≤ 15*showers),decide (people ≤ 20*laundry))
def washStatus (utilities soap drying clean : Bool) := utilities && soap && drying && clean
--@ 3771 3772 3773 3776 | 四十二人时四个洗脸盆、三个浴位、三个洗衣位分别达标，头十二加每十五的浴位不可照搬每十二人规则；数量不替代水压肥皂晾晒与维修 | 按容量向上取整解释，人数正，42对浴位无余数，水件冷热数量及压力均含，洗衣含盆或机
theorem washingCapacity :
    washUnits 42 4 3 3 = (true,true,true) ∧ washUnits 42 3 3 3 = (false,true,true) ∧
    washUnits 42 4 2 3 = (true,false,true) ∧ washUnits 42 4 3 2 = (true,true,false) ∧
    washStatus true false true true = false ∧ washStatus true true false true = false ∧
    washStatus false true true true = false := by decide

--@ 3772 3773 | 将洗脸盆比例误套浴位时，给定相同数量，漏过的合格区间恰在十二倍以上且不高于十五倍减三 | 固定设施数至少一、容量解释、人数及单位为自然数，其他法定要求满足，非断言有真实错码
theorem washMisclassification (people units : Nat) (pos : 0 < units) :
    ((washUnits people units units units).1 ≠ (washUnits people units units units).2.1) ↔
      12*units < people ∧ people+3 ≤ 15*units := by
  by_cases h : people ≤ 12 * units
  · have j : people + 3 ≤ 15 * units := by omega
    simp [washUnits,h,j]
    omega
  · have j : 12 * units < people := by omega
    have k : 1 ≤ units := pos
    simp [washUnits,h,j,k]

def bath (unit separate aired common towelCare : Bool) (mesh spacing : Nat) :=
  ((unit || separate) && aired && !common && towelCare && decide (16 ≤ mesh),decide (3 ≤ spacing))
--@ 3773 3774 3775 | 家庭单元可免分性别浴室，但不可共巾且仍需通外与十六目；喷头三尺间距依建议另列 | 固定有外窗及多喷头，towelCare为一般清洁达标，间距以英尺计，其他防滑与日清要求另足
theorem bathroomUse :
    bath true false true false true 16 2 = (true,false) ∧ bath true false true true true 16 3 = (false,true) ∧
    bath false false true false true 16 3 = (false,true) ∧ bath true false false false true 16 3 = (false,true) := by decide

def menFacilities (total own seats substitutes : Nat) :=
  let required := (total - own + 9)/10
  required ≤ seats + substitutes ∧ 3 * substitutes ≤ required
def signs (twoFamilies sexSeparate english nativeLang : Bool) :=
  (twoFamilies || sexSeparate) && english && nativeLang
--@ 3777 3780 | 家庭已有专厕先扣人数；三十男性可替代一位，二十人时不可；至多两家庭分设例外另于标识 | 固定替代数是实际计入数，按.530用独立小便器，不将槽的30延英尺改写，标识对指定性别设施核双语
theorem fewerUsers :
    menFacilities 30 0 2 1 ∧ ¬menFacilities 30 10 1 1 ∧ menFacilities 30 10 2 0 ∧
    signs true false true true = true ∧ signs false false true true = false ∧ signs false true true false = false := by
  unfold menFacilities
  decide

def privyLocation (permit throughOthers : Bool) (nearest door : Nat) :=
  permit = true ∧ throughOthers = false ∧ 100 < nearest ∧ door ≤ 200
def fieldToilet (main workers units localDistance : Nat) (transport separated : Bool) :=
  let trigger := decide (750 < main) && !transport
  (trigger,!trigger || (separated && decide (workers ≤ 100*units ∧ localDistance ≤ 750)))
--@ 3778 3779 3781 | 获书面许可旱厕仍须避开指定房间且距寝室门至多二百，不穿他人寝室；田间另以超过七百五十且无便车触发增设 | 不测试恰一百歧义，nearest为所列最近房间，田间严格超过750，数量按同一性别组，separated另足
theorem locationDistances :
    privyLocation true false 101 200 ∧ ¬privyLocation false false 150 155 ∧ ¬privyLocation true true 101 180 ∧
    ¬privyLocation true false 99 180 ∧ ¬privyLocation true false 120 201 ∧
    fieldToilet 750 100 0 800 false false = (false,true) ∧ fieldToilet 751 100 0 800 true false = (false,true) ∧
    fieldToilet 751 100 1 750 false true = (true,true) ∧ fieldToilet 751 101 1 750 false true = (true,false) := by
  unfold privyLocation
  decide

def toiletStatus (mesh : Nat) (air supplies repair hygiene : Bool) :=
  decide (16 ≤ mesh) && air && supplies && repair && hygiene
def drainage (connected distance ground titleV : Bool) := connected || ((distance || ground) && titleV)
--@ 3782 3783 3784 | 有厕纸仍须通外防虫且设施完好，排水接公管不可行可因距离或地况，但地下替代仍须符310 CMR 15 | 固定有外开口，distance或ground各表示确实导致不可行，titleV包括完整合规而非仅申请
theorem drainageRoutes (distance ground : Bool) :
    drainage false distance ground true = (distance || ground) ∧ drainage false true true false = false ∧
    toiletStatus 15 true true true true = false ∧ toiletStatus 16 true false true true = false ∧
    toiletStatus 16 true true true true = true := by decide +revert

def refuseBins (garbage durable tight covered waterproof enough noOdor : Bool) :=
  durable && enough && noOdor && (!garbage || (tight && covered && waterproof))
def collection (weekly : Nat) (approved everyEmpty : Bool) :=
  (decide (2 ≤ weekly) && approved,everyEmpty)
--@ 3720 3785 3786 3787 3788 | 厨余比其他垃圾另需防蝇有盖防水，即使每周两次送批准设施仍须每次清空彻洗厨余桶 | 固定容量够且无异味进入住处，分类依定义，次数为该周最终处置次数，清空与最终处置非同一事件
theorem rubbishDistinction :
    refuseBins false true false false false true true = true ∧ refuseBins true true false true true true true = false ∧
    refuseBins true true true true true false true = false ∧ collection 2 true false = (true,false) ∧
    collection 1 true true = (false,true) ∧ collection 2 false true = (false,true) := by decide

def heatPeriod (date temp : Nat) (installed : Bool) :=
  !(decide (915 ≤ date ∨ date ≤ 515)) || (installed && decide (68 ≤ temp))
def heater (kerosene electric vented codes safe : Bool) := !kerosene && (electric || vented) && codes && safe
--@ 3789 3790 3791 3792 | 供暖期跨年两端均计且须六十八度，季外不当然解禁煤油取暖器，电热排气例外不免一般安全 | 合法MMDD及华氏度，取居室或浴室；设备测试固定取暖器，safe含火灾及烟气风险，发热设备另守法典
theorem seasonalHeating :
    heatPeriod 515 67 true = false ∧ heatPeriod 516 50 false = true ∧ heatPeriod 914 50 false = true ∧
    heatPeriod 915 68 true = true ∧ heatPeriod 101 68 false = false ∧
    heater true false true true true = false ∧ heater false true false true false = false ∧
    heater false true false true true = true ∧ heater false false false true true = false := by decide

def fireLaw (building electric plumbing required instructed postedEN postedOther : Bool) :=
  (building && electric && plumbing,required && instructed && postedEN && postedOther)
def chemical (agricultural volatileMaterial housing adjacent current handled trained : Bool) :=
  ((agricultural && housing) || (volatileMaterial && adjacent && !current),agricultural && handled && !trained)
--@ 3793 3794 3795 3796 | 睡住建筑须三套规范并守，消防部门所需措施不替代双语告示及指导；家庭即用例外不能覆盖兼属有毒化学品的存放禁令 | 固定.650列明用途，posted均醒目，农药或有毒物与易挥发品可交叠，adjacent含房内，第二位为未经指导即准处理
theorem hazardsOverlap :
    fireLaw true false true true true true true = (false,true) ∧ fireLaw true true true true true true false = (true,false) ∧
    chemical true true true true true false false = (true,false) ∧
    chemical false true true true true false false = (false,false) ∧ chemical true false false false false true false = (false,true) := by decide

def kit (standard equivalent stocked available responsible ready : Bool) :=
  ((standard || equivalent) && stocked && available,responsible && ready)
def curtail (temporary necessary work emergency approved : Bool) :=
  temporary && necessary && (work || (emergency && approved))
--@ 3797 3798 3799 | 二十四单元或等效急救包须有货可用，专人照管和随时准备是建议；占用建筑所需设备临时中断的紧急支线另须批准 | 急救设备与一般中断许可分别检验，维修限实际修理或改造，按批准修饰紧急分支的读法，未主张可据此撤急救包
theorem equipmentAccess :
    kit false true true true false true = (true,false) ∧ kit true false false true true true = (false,true) ∧
    curtail true true true false false = true ∧ curtail true true false true false = false ∧
    curtail false true false true true = false ∧ curtail true true false true true = true := by decide


-- Separate time origins for orders, hearing requests and the daily-failure condition.
def applicationClocks (lead : Nat) (cropThreat written immediate grant : Bool) :=
  let request := cropThreat && written && immediate
  (decide (21 ≤ lead) || (request && grant),request,decide (90 ≤ lead))
--@ 3802 3925 | 农工营正常申请提前二十一日，儿童营提前九十日；作物面临紧急损失可书面申请豁免并请立即检查，不等于获准 | 对应完整申请及各自主管机关，grant为实际被豁免的假定，儿童营不借用农工例外
theorem campLead (lead : Nat) :
    ((applicationClocks lead false true true false).1 ≠ (applicationClocks lead false true true false).2.2 ↔
      21 ≤ lead ∧ lead < 90) ∧
    applicationClocks 1 true true true false = (false,true,false) ∧
    applicationClocks 1 true true true true = (true,true,false) := by
  by_cases h : 21 ≤ lead <;> simp [applicationClocks,h] <;> omega

def certificateUse (approved issued posted revoked : Bool) (year nowYear : Nat) :=
  approved && issued && posted && !revoked && decide (year = nowYear)
def farmGrounds (found inspected residence danger impairment : Bool) :=
  (found,found && inspected,found && inspected && residence && (danger || impairment))
--@ 3801 3802 3803 3804 3807 3808 | 获批并签发仍须张贴且不得跨年沿用，查获违规一般可撤与整改命令、危害住所检查撤证分别判断 | 年度固定发证在十二月前，核验日在发证后且非12月31日，found为部门确认违规，.812与.831分列可为条件，不推后者必限缩前者
theorem revocationGrounds :
    certificateUse true true false false 2025 2025 = false ∧ certificateUse true true true false 2025 2026 = false ∧
    certificateUse true true true false 2026 2026 = true ∧ certificateUse true true true true 2026 2026 = false ∧
    farmGrounds true false true true false = (true,false,false) ∧
    farmGrounds true true true false false = (true,true,false) ∧ farmGrounds true true true false true = (true,true,true) := by decide

def licenseDisplay (maxOccupants actual : Nat) (posted dep dph : Bool) :=
  (posted && decide (actual ≤ maxOccupants),dep && dph)
def priorInspection (day renewal sameOwner sameDirector priorOK noRisk discretionary : Bool) :=
  day && renewal && sameOwner && sameDirector && priorOK && noRisk && discretionary
--@ 3926 3927 3928 | 日营及时续证先检例外要求所有人与主管均未变、前季满意及判断无风险，仍有裁量；许可证人数与张贴另查，签发另通知两部门 | 只取当季先发许可路径，实际仍须当季后检；§32B/C续证、停撤、环保即时通知另行满足，dep和dph含规定格式与年度信息
theorem renewalWithoutAdvanceInspection (owner director : Bool) :
    priorInspection true true owner director true true true = (owner && director) ∧
    priorInspection true true true true true true false = false ∧ priorInspection false true true true true true true = false ∧
    licenseDisplay 50 50 true true false = (true,false) ∧ licenseDisplay 50 51 true true true = (false,true) ∧
    licenseDisplay 50 49 false true true = (false,true) := by decide +revert

def delegatedReview (inspected report : Nat) (form : Bool) := decide (inspected + report ≤ 30) && form
def complaint (signedDoc forwarded suspicion anyRequest anyComplaint : Bool) :=
  (signedDoc, signedDoc && !forwarded,suspicion || anyRequest || anyComplaint)
def inspectionReport (days : Nat) (description citation mailed delivered : Bool) :=
  description && citation && (mailed || delivered) && decide (days ≤ 7)
--@ 3805 3806 3928 3929 | 农工营委托后检查与上报共用三十日；当地收到署名书面投诉须立即转送，儿童营任何投诉或请求即须检查，报告七日内送寄 | 农工营年检固定已委托，天数为委托通知后分段；农工投诉首位为州三十日调查触发，未阻断其他调查，儿童营报告有违规、其他内容足
theorem oversightClocks :
    delegatedReview 29 2 true = false ∧ delegatedReview 29 1 true = true ∧ delegatedReview 20 1 false = false ∧
    complaint false false false false true = (false,false,true) ∧ complaint true false false true false = (true,true,true) ∧
    inspectionReport 7 true true false true = true ∧ inspectionReport 8 true true true false = false ∧
    inspectionReport 7 true false true true = false := by decide

def legalResponses (violation grave appropriate : Bool) :=
  (violation,violation && grave && appropriate,violation && grave)
def requiredNotice (written defects time hearing citation rights : Bool) :=
  let core := written && defects && time && hearing
  (core,core && citation && rights)
--@ 3807 3809 3930 3931 3932 | 发现违规农工营可责令、儿童营一般须责令；严重情形另有适当封楼疏散或停营选择，普通命令儿童营另须条号与程序权利 | 固定合规检查、非紧急，legalResponses第一位仅表一般条款适用，后两位为儿童营选项，不推严重时叠加命令；hearing含两类各自请求信息
theorem enforcementOptions :
    legalResponses true false true = (true,false,false) ∧ legalResponses true true false = (true,false,true) ∧
    legalResponses true true true = (true,true,true) ∧ requiredNotice true true true true false true = (true,false) ∧
    requiredNotice true true true true true false = (true,false) ∧ requiredNotice false true true true true true = (false,false) := by decide

def childService (personal abode authorized mail receipt inside unknownOrOutside posted : Bool) :=
  ((personal || abode) && authorized) || (mail && receipt && inside) || (unknownOrOutside && posted)
def publicationFallback (unknownOrOutside posted : Bool) (days : Nat) :=
  unknownOrOutside && posted && decide (3 ≤ days)
def routeUncertain (speciallyProvided usable useGeneral : Bool) :=
  (speciallyProvided && !usable,!speciallyProvided && useGeneral)
--@ 3800 3810 3758 3933 | 农工送达转引.400仅列用工防病，若认无有效特别规定才有一般补充读法；儿童营外州张贴路径与一般另须登报不同 | 仅模拟两种转引解释，不自行勘误；一般400.400(B)(4)五日窗内登报日数仅作对照，儿童命令限.700和.701，邮件为法定挂号或认证且要求回执
theorem serviceMismatch :
    routeUncertain true false true = (true,false) ∧ routeUncertain false false true = (false,true) ∧
    childService false false false false false false true true = true ∧ publicationFallback true true 2 = false ∧
    publicationFallback true true 3 = true ∧ childService false false false true false true false false = false ∧
    childService false true true false false true false false = true := by decide

def servedTimely (wait : Nat) : Prop := wait ≤ 7
def issuedLate (lag wait : Nat) : Prop := 7 < lag + wait
def mismatch (lag wait : Nat) : Prop := servedTimely wait ∧ issuedLate lag wait
--@ 3812 3816 3934 3939 | 同一非紧急命令签发至送达存在正日差，当且仅当可找到按送达七日及时却按签发七日已过的申请日 | lag为两事件日差，wait为送达至实际书面申请日差，分开两类主管机关，排除顺延、未合法送达及听证后维持，非判处罚
theorem timingSeparation (lag : Nat) :
    (∃ wait, mismatch lag wait) ↔ 0 < lag := by
  unfold mismatch servedTimely issuedLate
  constructor
  · rintro ⟨n, h⟩
    omega
  · intro h
    exact ⟨7, by omega⟩

def harmonizedLate (wait : Nat) : Prop := 7 < wait
--@ 3812 3816 3934 3939 3800 | 若按一般400.500(E)把后项也从送达算，仅在申请尚及时且签发已超七日时改变该迟报判断；两日后送达再六日即例 | 假想统一规则，不断言一般规定当然优先，.854与.735另有部分维持支线，未推申请使令自动停止
theorem exactDelayWindow (lag wait : Nat) :
    ((issuedLate lag wait ↔ harmonizedLate wait) ↔ ¬mismatch lag wait) ∧
    mismatch 2 6 ∧ ¬mismatch 2 5 ∧ ¬mismatch 2 8 := by
  unfold mismatch servedTimely issuedLate harmonizedLate
  omega

def dailyBranch (lag wait : Nat) (sustained : Bool) : Prop := issuedLate lag wait ∨ sustained = true
def dailyHarmonized (wait : Nat) (sustained : Bool) : Prop := harmonizedLate wait ∨ sustained = true
--@ 3816 3939 3941 | 一旦已部分维持，两起算点对每日条款前件不再有影响；若前件分歧，不等于儿童营另列逐日违反规则消失 | 固定需要履行且确在某日未履行，.751另独立测，未推重复处罚
theorem sustainedBlocks (lag wait : Nat) (sustained : Bool) :
    (dailyBranch lag wait sustained ∧ ¬dailyHarmonized wait sustained) ↔
      mismatch lag wait ∧ sustained = false := by
  unfold dailyBranch dailyHarmonized mismatch servedTimely issuedLate harmonizedLate
  cases sustained <;> simp <;> omega

def hearingSchedule (elapsed : Nat) (requested justified granted reasonable notified opportunity : Bool) :=
  (decide (elapsed ≤ 10) || (requested && justified && granted && reasonable)) && notified && opportunity
def hearingDisposition (written sustained modified : Bool) (elapsed : Nat) :=
  (written,written && decide (elapsed ≤ 7),sustained || modified)
--@ 3812 3813 3814 3935 3936 | 两类听证均从申请十日起限、正当理由尚需获准合理延后和书面通知及陈述；儿童营另须听证终结七日内书面告知 | 固定有效请求，答复第一位仅测农工营.852书面本身，第三位为按原或变更期限执行，未推农工营无限期
theorem hearingPeriods :
    hearingSchedule 11 true true false true true true = false ∧ hearingSchedule 11 true true true true true true = true ∧
    hearingSchedule 10 false false false false true false = false ∧
    hearingDisposition true false false 7 = (true,true,false) ∧ hearingDisposition true false true 8 = (true,false,true) := by decide

def hearingArchive (commissioner clerk board : Bool) := (commissioner,clerk || board)
def appealRoute (aggrieved final enumerated : Bool) := (aggrieved && final && enumerated,aggrieved)
--@ 3815 3817 3937 3938 | 农工营听证材料入州局长处，儿童营可入当地书记官或卫生局，司法救济文字中前者限列明最终决定 | 固定相关听证记录、相应机关决定，aggrieved为受不利者，儿童仅测明列门槛，仍受法院权限与一般诉讼法限制
theorem hearingFiles :
    hearingArchive false true false = (false,true) ∧ hearingArchive false false true = (false,true) ∧
    hearingArchive true false false = (true,false) ∧ appealRoute true false true = (false,true) ∧
    appealRoute false true true = (false,false) := by decide

def variance (unjust spirit equalProtection insured confirmation : Bool) :=
  (unjust && spirit,unjust && equalProtection && (!insured || confirmation))
def severable (challenged otherInvalid : Bool) := (!challenged,!otherInvalid)
--@ 3811 3943 | 农工营显失公平且合乎规章精神可酌变；儿童营还明列同等保护及有保险时书面全保确认 | 各主管及申请文件另足，比较明列条件，未断言必须批准；公开存放及通知另计
theorem variations (used proof : Bool) :
    ((variance true true true used proof).1 ≠ (variance true true true used proof).2 ↔ used = true ∧ proof = false) ∧
    variance true false true false false = (false,true) ∧ variance true true false false false = (true,false) := by decide +revert

--@ 3818 3944 | 假设一项程序规定整体被认定无效，不因该项失效自行消除其余独立条款 | 分别以整节为单位，农工营另及短语；其他独立瑕疵外给，不主张法院已宣告
theorem remainingRules (x : Bool) :
    (severable true x).2 = (severable false x).2 ∧ severable true false = (false,true) := by simp [severable]

def childFine (convicted : Bool) (count : Nat) := if convicted then (10*count,100*count) else (0,0)
--@ 3940 3941 3942 | 儿童营无证经营与一般单次违规均按定罪十至一百，未遵命三日分别定罪合计上下限三倍 | 分开三种情景，不叠罚，§32E只取营地无证非制造住房日罚，另无定罪不计本款罚款
theorem childPenalties :
    childFine true 1 = (10,100) ∧ childFine true 3 = (30,300) ∧ childFine false 3 = (0,0) := by decide


def filedAt (farm written commissioner board : Bool) :=
  written && (if farm then commissioner else board)
def reviewSignals (farm written commissioner board : Bool) (lag wait : Nat)
    (upheld missedDay convicted : Bool) :=
  let filed := filedAt farm written commissioner board
  (filed && decide (wait ≤ 7),!filed || decide (7 < lag + wait),
    (!filed || decide (7 < lag + wait) || upheld) && missedDay,
    !farm && missedDay && convicted)
--@ 3812 3816 3934 3939 3941 | 送达滞后二日再六日申请，须投各自机关；请求期内、签发期未投、该日未遵及儿童营定罪罚款是四个不同输出 | 仅对照非紧急的合规送达及已过签发七日的截面，upheld含部分维持，missedDay假定已有到期义务而漏履，末位仅问.751，不算叠罚
theorem reviewAuthority :
    reviewSignals true true true false 2 6 false false false = (true,true,false,false) ∧
    reviewSignals true true false true 2 6 false true false = (false,true,true,false) ∧
    reviewSignals false true false true 2 6 false true false = (true,true,true,false) ∧
    reviewSignals false true false true 2 5 false true true = (true,false,false,true) ∧
    reviewSignals false true false true 2 5 true true true = (true,false,true,true) ∧
    reviewSignals false false false true 2 6 false false false = (false,true,false,false) := by decide


-- Children's camps. Ages are at the start of the camp session (430.020).
def dropIn (onlyDrop advertised : Bool) := onlyDrop && !advertised
def campLicense (defined advertised : Bool) := defined || advertised
def eec (space highRisk approval complied : Bool) := space && (!highRisk || (approval && complied))
--@ 3833 3835 | 仅临到参与的非定义项目一旦宣传为营，即失(C)明文豁免并触发开办前许可路径 | 固定非EEC、非另受法定排除、纯drop-in，对同一项目更改宣传；定义外亦受.050第二句
theorem advertisement (promoted : Bool) :
    (dropIn true promoted,campLicense false promoted) = (!promoted,promoted) := by simp [dropIn,campLicense]

--@ 3833 3835 3842 | EEC许可空间暑营的高风险活动既要书面批准又守相关条件，宣传情形可同时命中一般许可文字 | 固定州内EEC持证且本空间经营，.103适用活动合规外给，输出为两段文字信号，不作优先裁判
theorem summerExemption :
    eec true true true false = false ∧ eec true true false true = false ∧ eec true true true true = true ∧
    (eec true false false false,campLicense false true) = (true,true) := by decide

def references (returning : Bool) (seasonsGap checks history : Nat) (onFile : Bool) :=
  decide (5 ≤ history) && (decide (3 ≤ checks) || (returning && decide (seasonsGap = 0) && onFile))
def startStaff (background reviewed eligible trained annual beforeArrival : Bool) :=
  (background && reviewed && eligible,background && reviewed && eligible && trained && annual && beforeArrival)
def retention (years : Nat) (secure cori destroyedLawfully : Bool) :=
  decide (3 ≤ years) && secure && (!cori || destroyedLawfully)
--@ 3836 3837 3839 3844 | 返岗中断一营季即不得沿用旧推荐，背景决定独立于辅导员到营前培训和年度头伤课程；档案留足三年销毁仍有保密及CORI要求 | 固定普通员工非志愿者、五年史、三份无亲属正面推荐，背景另足法定调查，不涉c149 §52C特殊留存
theorem counselorClearance :
    references true 0 0 5 true = true ∧ references true 1 0 5 true = false ∧ references true 1 3 5 true = true ∧
    startStaff true true true true false true = (true,false) ∧ startStaff true false true true true true = (false,false) ∧
    retention 3 true true false = false ∧ retention 2 true false true = false := by decide

def reportAbuse (direct director toldAgency notifiedDPH notifiedBoard forwarded investigationDone alone : Bool) :=
  ((direct || director) && toldAgency,notifiedDPH && notifiedBoard && !forwarded,investigationDone || !alone)
--@ 3838 | 工作人员可先报营长，营长知悉仍须即报儿童家庭部门；另须书面通知两机关但不得转呈原报告，调查未完不得单独接触 | 固定营内疑似事件及已按§51A提交、营长知情，通知不替代原始报告，完成调查仅解除本条等待限制
theorem childProtection :
    reportAbuse false true false true true false false false = (false,true,true) ∧
    reportAbuse false true true true true true false false = (true,false,true) ∧
    reportAbuse true false true true false false false true = (true,false,false) := by decide

def counselorAge (day junior graduate : Bool) (age child : Nat) :=
  decide (child+3 ≤ age) &&
   (if day then decide ((if junior then 15 else 16) ≤ age)
    else if junior then decide (16 ≤ age) else graduate || decide (18 ≤ age))
def experience (juniorWeeks supervisorWeeks : Nat) (groupCamp : Bool) :=
  decide (4 ≤ juniorWeeks) || groupCamp || decide (4 ≤ supervisorWeeks)
--@ 3839 | 住宿营高中毕业可替代十八岁但不替代三年年龄差，日营初级十五岁不免年龄差；四周两路径或结构化团营任一 | 年龄以开营日计，非日营仅取所列住宿营，经验为正式辅导员，所有培训另足
theorem ageAndExperience :
    counselorAge false false true 17 14 = true ∧ counselorAge false false true 17 15 = false ∧
    counselorAge false true true 15 10 = false ∧ counselorAge true true false 15 12 = true ∧
    counselorAge true true false 15 13 = false ∧ experience 3 3 false = false ∧
    experience 0 0 true = true ∧ experience 0 4 false = true := by decide

def staffOnSite (young : Bool) (campers total juniors : Nat) (near direct : Bool) :=
  decide (campers ≤ (if young then 5 else 10)*total ∧ juniors * 2 ≤ total) && near && direct
def travelGroup (people leaders eldest : Nat) := decide (people ≤ 10 * leaders ∧ 2 ≤ leaders ∧ 21 ≤ eldest)
--@ 3840 | 同为十人，七岁起与更小组比例不同；旅行营另取至少两名且其一满二十一，初级上限不能替代直接督导 | 固定同龄组，total为恰用于满足最低数的人员，near含视野内或近旁，direct指初级人员均受直接监督，特别需要照护计划另足
theorem distinctRatios :
    staffOnSite false 10 1 0 true true = true ∧ staffOnSite true 10 1 0 true true = false ∧
    staffOnSite true 10 2 1 true false = false ∧ staffOnSite true 10 2 1 true true = true ∧
    travelGroup 10 1 25 = false ∧ travelGroup 10 2 20 = false ∧ travelGroup 10 2 21 = true := by decide

def juniorCount (p q : Bool) := 1 + (if p then 1 else 0) + (if q then 1 else 0)
def twoPositions (p q : Bool) :=
  let left := juniorCount p q
  let right := juniorCount (!p) (!q)
  (staffOnSite false 40 4 left true true && staffOnSite false 40 4 right true true,
   staffOnSite false 80 8 (left+right) true true)
--@ 3839 3840 | 两个四十人单元每组先排一正式一初级，另两对各含一正式一初级逐对分送；全营合计总过而逐组仅两次分派方向相反时过 | 固定两组均十岁，正式二十一岁初级十六岁均合格、直接督导视线和位置另足，无额外人员，第二位是假想错误汇总
theorem unitJoint (p q : Bool) :
    (twoPositions p q).2 = true ∧ ((twoPositions p q).1 = true ↔ p ≠ q) ∧
    counselorAge false true false 16 10 = true ∧ counselorAge false false false 21 10 = true := by decide +revert

--@ 3840 | 逐组限制与误合计对任一单对分派的可达投影完全相同，但两对同向时误放 | 仅为可能组合比较，非概率、真实政策变更或已发生误配，恰四人满足每组最低数
theorem unitProjection (b : Bool) :
    ((∃ q, (twoPositions b q).1 = true) ↔ ∃ q, (twoPositions b q).2 = true) ∧
    ((∃ p, (twoPositions p b).1 = true) ↔ ∃ p, (twoPositions p b).2 = true) ∧
    twoPositions b b = (false,true) ∧ twoPositions b (!b) = (true,true) := by decide +revert

def campDirector (day course : Bool) (age seasons : Nat) :=
  decide ((if day then 21 else 25) ≤ age) && (course || decide (2 ≤ seasons))
def substitute (absent appointed present qualified notice : Bool) :=
  notice && (!absent || (appointed && present && qualified))
--@ 3841 | 日营二十一与住宿二十五门槛不能由两季经验替代，缺席指定人须在场同等资格且全员知当班负责人 | 仅日营、住宿营，两季为营行政经历，课程为合格课程，排除旅行营另定资格
theorem directorAbsence :
    campDirector true false 21 2 = true ∧ campDirector false false 24 2 = false ∧ campDirector false true 25 0 = true ∧
    substitute true true true false true = false ∧ substitute true true true true false = false ∧
    substitute true true true true true = true := by decide

def waterActivity (inWater nearby : Nat) (assigned onDuty qualified present : Bool) :=
  (assigned && (decide (inWater+nearby < 50) || onDuty),qualified && present)
--@ 3842 | 营内水上活动均须设主管，水中和水边合计五十起主管须在场直接督导，另有专业活动合格辅导员到场要求 | 两组人员不重叠计数，onDuty为主管实际在场直接监督，兼救生员并不解除义务，qualified含训练证明
theorem poolside :
    waterActivity 49 1 true false true true = (false,true) ∧ waterActivity 49 0 true false true true = (true,true) ∧
    waterActivity 49 0 false false true true = (false,true) ∧ waterActivity 49 1 true true true false = (true,false) := by decide

def recordsByRole (camper staff adult volunteer : Bool) := (camper || (staff && !adult),(adult && staff) || volunteer)
def recordsAccess (health ready requested authorized supplied confidential : Bool) :=
  ((!health || ready) && (!(requested && authorized) || supplied),confidential)
--@ 3845 3851 | 员工成年后仍须有急救书面授权，未成年人另有健康档案；主管可即时查阅，授权部门应请取得后仍须保密 | 第一函数第二位仅记录成人员工与志愿者的单独要求，未成年档案内另要监护人授权，志愿者示例成年
theorem fileAccess :
    recordsByRole false true false false = (true,false) ∧ recordsByRole false true true false = (false,true) ∧
    recordsByRole false false true true = (false,true) ∧ recordsAccess true true true true true false = (true,false) ∧
    recordsAccess true false false false false true = (false,true) ∧ recordsAccess true true true true false true = (false,true) := by decide

def examination (day adultStaff guardian provider selfSigned : Bool) (months : Nat) :=
  if day then guardian || provider || (adultStaff && selfSigned) else provider && decide (months ≤ 18)
def immunity (history physician examined danger outbreakHere susceptible : Bool) :=
  (!(history && physician && examined && danger),outbreakHere && susceptible)
--@ 3845 3846 3847 3848 | 日营成年员工可自行签健康史，住宿营十八月体检另核；某项免疫医生证明豁免不排除易感儿童在营内出现病例时仍可能受排除 | 仅一项医疗例外，其他记录及当期清单另足，无宗教主张；第二位是转300.000核对，不自动逐出或给医疗建议
theorem healthExemptions :
    examination true true false false true 19 = true ∧ examination true false false false true 1 = false ∧
    examination false true false true false 19 = false ∧ examination false false false true false 17 = true ∧
    immunity true true true true true true = (false,true) ∧ immunity true true false true true true = (true,true) := by decide

def mistakeLog (errorOccurred violatedPrescription violatedRule injury : Bool) :=
  (errorOccurred,violatedPrescription || violatedRule,injury)
def incidentNotices (board dph : Bool) (days : Nat) := board && dph && decide (days ≤ 7)
def wasteStatus (covered maintained disposed : Bool) := !covered || (maintained && disposed)
--@ 3843 3849 3850 | 给药差错无伤仍入日志，与处方不符或违反法规任一另报两机关且七日历日内；所生医疗废弃物保管和处置均转480 | 固定处方给药与适格报告者，日志第三位为受伤事实，其他重伤报告与废物定义外给，不述医疗操作
theorem errorWithoutHarm :
    mistakeLog true true false false = (true,true,false) ∧ mistakeLog true false true false = (true,true,false) ∧
    incidentNotices true true 7 = true ∧ incidentNotices true false 7 = false ∧ incidentNotices true true 8 = false ∧
    wasteStatus true true false = false ∧ wasteStatus true false true = false := by decide

def campReport (farmType board department : Bool) :=
  if farmType then board || department else board && department
def policy (annual consultant board change changeApproved notified request furnished : Bool) :=
  (annual && consultant && board && (!change || changeApproved),notified && (!request || furnished))
--@ 3759 3852 3853 | 疑食物中毒电话立即报两类营的机关集合不同，恰在只报一方时分歧；儿童营健康政策更改与家长索取另查 | 限共同事实，电话由适格人依要求会商，部门为DPH；年度更新含顾问复核，notified含入营前指定材料与申请时权利告知
theorem recipients (board dept : Bool) :
    (campReport true board dept ≠ campReport false board dept ↔ board ≠ dept) ∧
    policy true true true true false true true true = (false,true) ∧ policy true true true false false true true false = (true,false) := by
  decide +revert

def medicineLabel (original otc pharmacy full directions : Bool) :=
  original && (if otc then directions else pharmacy && full)
def firstAidAccess (residential designated day night : Bool) :=
  designated && (!residential || (day && night))
--@ 3854 3855 | 非处方原标签含用法与处方原药房签内容不同，住宿营指定医务室夜间可达独立于标识 | 固定营员用药，full含全部法定信息，日营仅核识别设施的本款门槛，未判断其他时段可及
theorem medicalProgram :
    medicineLabel true true false false true = true ∧ medicineLabel true false true false true = false ∧
    medicineLabel false true false false true = false ∧ firstAidAccess true true true false = false ∧
    firstAidAccess false true true false = true := by decide

def hygiene (residential : Bool) (days factor : Nat) (written consent : Bool) :=
  (residential && decide (14 < days),decide (25 ≤ factor) && written && consent)
def substances (operating nicotine cessation alcohol recreational : Bool) :=
  operating && ((nicotine && !cessation) || alcohol || recreational)
--@ 3856 3857 | 住宿超过连续十四日才触发额外洗衣安排；防晒鼓励指标不替代书面及监护授权程序 | 天数按连续日历日，第二位只测试鼓励内容及程序包含授权，非强制使用；一般卫生时间空间另足
theorem campHygiene :
    hygiene true 14 25 true true = (false,true) ∧ hygiene true 15 25 true false = (true,false) ∧
    hygiene false 17 24 true true = (false,false) := by decide

--@ 3858 3859 | 营业时段获FDA认可的戒烟产品仅排除烟草项，酒精或娱乐性大麻另独立触发 | 固定营内使用，未营业只判断这两款，非一般合法化
theorem campSubstances :
    substances true true true false false = false ∧ substances true true true true false = true ∧
    substances true false false false true = true ∧ substances false true false true true = false := by decide


def handover (parent listed designated written boardAlternative parentAlternative : Bool) :=
  (parent || (listed && designated) || boardAlternative,parent || (designated && written) || parentAlternative)
--@ 3860 3880 | 交还营员的替代安排批准人不同：日常营方由卫生局书面准，司机按家长或监护人书面准，非同一路径 | 固定无名单、无一般指定的替代交接例，boardAlternative含成文安排，未推司机不受营方其他义务
theorem pickupAuthority (board family : Bool) :
    handover false false false false board family = (board,family) ∧
    handover true false false false false false = (true,true) := by simp [handover]

def mealDiscipline (discipline denied written forced : Bool) :=
  (!(discipline && denied),(!denied || written) && !forced)
def guidance (written prohibitions approved : Bool) := written && prohibitions && approved
--@ 3861 3893 | 书面医疗指示仅影响不供膳路径，不能据以强迫进食；纪律措施不得剥夺食物且成文方案须含全部禁项 | 不把非惩戒的医嘱推成惩罚授权，其他保障另足，approved为AAP或另认可依据
theorem noCoercion (written : Bool) :
    (mealDiscipline false false written true).2 = false ∧
    mealDiscipline true true false false = (false,false) ∧ mealDiscipline false true true false = (true,true) ∧
    guidance true false true = false := by decide +revert

def secureActivities (personal permission locked verified separate : Bool) :=
  (!personal || permission,locked && verified && separate,locked && verified)
--@ 3862 3863 3864 | 私人设备进入需书面许可，停用锁存适用于营方与私人，射击项目另要求弹药分处锁存 | 分列带入许可、两类活动停用存放，verified为器材完好，未论实作、监督资格或活动本身许可
theorem activityStorage :
    secureActivities true false true true true = (false,true,true) ∧
    secureActivities false false true true false = (true,false,true) ∧ secureActivities true true false true true = (true,false,false) := by decide

def aquaticUse (offBase operator director dark lit shallow : Bool) :=
  (!offBase || (operator && director)) && (!dark || (lit && shallow))
def artificialPool (artificial record classified withinSkills : Bool) :=
  (!artificial,record && classified && withinSkills)
--@ 3865 3911 | 非固定水域需事先双同意，夜间另须光照且浅水；人工泳池虽排除.204(B)最低转引，场外仍须许可存档、首次能力认定与分区 | 固定州内营员泳池且自有水上主管，第一函数非许可穷尽，第二位仅核.430(B)与审批副本，另有围护等要求
theorem poolException :
    aquaticUse true true false false true true = false ∧ aquaticUse true true true true true false = false ∧
    aquaticUse true true true true true true = true ∧ artificialPool true true true true = (false,true) ∧
    artificialPool true false true true = (false,false) ∧ artificialPool true true true false = (false,false) := by decide

def beachPermission (sanitary visible : Bool) := sanitary && visible
def diveDepth (threeMeter : Bool) (depth : Nat) := decide ((if threeMeter then 12 else 10) ≤ depth)
--@ 3912 | 麻州洗浴海滩卫生达标仍可因可视性不足禁用，跳板一米与三米规定的最低水深不同 | visible由规定条件外给，第二函数仅文字英尺阈值，不认定任何具体场所安全
theorem beachRules :
    beachPermission true false = false ∧ beachPermission false true = false ∧
    diveDepth false 10 = true ∧ diveDepth true 10 = false ∧ diveDepth true 12 = true := by decide

def equipment (crafts installed anchored hardSurface : Bool) :=
  (crafts && installed,anchored && !hardSurface)
def powerCompliance (guard locked directed : Bool) := guard && locked && directed
def trailRide (riders instructors staff : Nat) (licensed : Bool) :=
  decide (riders ≤ 10*instructors ∧ 2 ≤ staff) && licensed
--@ 3866 3867 3868 3869 | 工艺器材须妥装，游乐器材固定不免硬地禁令；动力工具锁存与指导均需，骑行每十人教师及最低两名员工另计 | 固定适用各项活动，crafts含设计维修预防，hardSurface仅沥青或混凝土，骑行含合格教师及法定持证马厩
theorem activityProgram :
    equipment true false true false = (false,true) ∧ equipment true true true true = (true,false) ∧
    powerCompliance true true false = false ∧ powerCompliance true false true = false ∧
    trailRide 10 1 1 true = false ∧ trailRide 11 1 2 true = false ∧ trailRide 10 1 2 false = false ∧
    trailRide 10 1 2 true = true := by decide

def communication (immediate posted accessible instructions allAlert fixedResponse : Bool) :=
  (immediate && (posted || accessible) && instructions,allAlert && fixedResponse)
def fireDrill (time : Nat) (plan trained approved : Bool) := decide (time ≤ 24) && plan && trained && approved
def dayCases (registeredAbsent missedPickup unregistered : Bool) := registeredAbsent && missedPickup && unregistered
--@ 3870 3871 3872 3874 | 日营各电话联系册可另便捷取用，警报仍须覆盖全员且反应预定；每期二十四小时消防演练与三项特殊预案独立 | 只验列明应急职责，immediate为可靠电话即时可用，unregistered为对未注册且未预告儿童的程序已制定遵行
theorem preparedness :
    communication true false true true true false = (true,false) ∧ communication true false false true true true = (false,true) ∧
    fireDrill 24 true true true = true ∧ fireDrill 25 true true true = false ∧ fireDrill 12 true true false = false ∧
    dayCases true true false = false ∧ dayCases true false true = false := by decide

def fieldTrip (copy feasible changed told supervisor special contacts : Bool) :=
  copy && (!(feasible && changed) || told) && supervisor && (!special || contacts)
--@ 3873 | 行程变动可行时须预告，不可行不免出发前原件副本或指定医护负责人，旅行等营另须逐点紧急联系 | 固定书面行程及其他随行物，special含原始营旅行营远足营，主管至少一人
theorem beforeDeparture :
    fieldTrip true false true false true true true = true ∧ fieldTrip true true true false true true true = false ∧
    fieldTrip false false true false true true true = false ∧ fieldTrip true false false false true true false = false := by decide

def chemicalStorage (marked locked empty separated foodAway access : Bool) :=
  (marked && locked && empty && separated && !access,marked && locked && foodAway && !access)
def fireReview (provided written available : Bool) := provided && written && available
--@ 3875 3876 | 易燃品与其他危化品的隔存对象不同，儿童均不得进入，消防措施另须书面确认可供发证局审阅 | 固定各自储存形式，empty指无营员或员工在内居住，provided含消防机关建议配置
theorem fireCompliance :
    chemicalStorage true true true true false false = (true,false) ∧ chemicalStorage true true false true true false = (false,true) ∧
    chemicalStorage true true true true true true = (false,false) ∧ fireReview true false true = false ∧ fireReview true true false = false := by decide

def tentExemption (capacity perimeter opening : Nat) (escape : Bool) :=
  decide (capacity < 8) && (decide (perimeter < 6*opening) || escape)
def fireMark (area : Nat) (identified flame : Bool) := (!decide (area < 400) || identified) && !flame
--@ 3877 3878 | 小于八人临时帐篷开侧恰周长六分之一未超，有内置逃生另可满足；四百平方英尺只影响厂家标识不影响禁明火 | 按人数限制统摄两项例外读法，固定可移动帐篷，非断言有逃生的大帐篷必不获例外，另合消防法规
theorem tentBoundary :
    tentExemption 7 60 10 false = false ∧ tentExemption 7 60 11 false = true ∧
    tentExemption 7 60 10 true = true ∧ tentExemption 8 60 11 false = false ∧
    fireMark 399 false false = false ∧ fireMark 400 false false = true ∧ fireMark 400 true true = false := by decide

def vehicle (law inspection : Bool) (seats riders mass maxMass : Nat) :=
  law && inspection && decide (riders ≤ seats ∧ mass ≤ maxMass)
def travelTime (age minutes : Nat) := decide (7 ≤ age ∨ minutes ≤ 60)
def driver (age years : Nat) (licensed certified second : Bool) :=
  decide (18 ≤ age ∧ 2 ≤ years) && licensed && (certified || second)
def autoInsurance (person accident property : Nat) := decide (100000 ≤ person ∧ 300000 ≤ accident ∧ 5000 ≤ property)
--@ 3879 3880 3881 3882 | 营车人数与总重分别受限，七岁以下连续一小时上限；第二员工急救证明不免司机驾龄或驾照，保险三项独立 | 限营方或员工车辆、总重含装备拖车，law含90章与540规章、证件州认可且车型相符，未处理.251(D)并列歧义
theorem safeTransport :
    vehicle true true 8 8 3010 3000 = false ∧ vehicle true false 8 8 2900 3000 = false ∧
    travelTime 6 61 = false ∧ travelTime 7 61 = true ∧ driver 18 2 true false true = true ∧
    driver 18 1 true false true = false ∧ driver 18 2 false true true = false ∧
    autoInsurance 100000 300000 4999 = false ∧ autoInsurance 100000 300000 5000 = true := by decide

def attendantSeparate (young disabled : Nat) :=
  (decide (8 < young ∨ 2 < disabled), decide (8 < young ∧ 2 < disabled))
--@ 3880 | 两个when若分别触发或必须同时具备，额外随车人结论异值恰在两个人数门槛异值 | 仅.251(D)文字歧义，幼儿指未满五岁，两群可重叠；不判断哪种解释优先，(E)巴士面包车另有监护义务
theorem transportReadings (young disabled : Nat) :
    ((attendantSeparate young disabled).1 ≠ (attendantSeparate young disabled).2) ↔
      (8 < young ∧ disabled ≤ 2) ∨ (young ≤ 8 ∧ 2 < disabled) := by
  unfold attendantSeparate
  by_cases h : 8 < young <;> by_cases k : 2 < disabled <;> simp [h,k] <;> omega

def sourceBranch (persons days : Nat) :=
  (decide (25 ≤ persons ∧ 60 ≤ days),decide (persons < 25 ∨ days < 60))
def smallWater (before filedYears : Nat) (certified approved : Bool) :=
  decide (before ≤ 45 ∧ 10 ≤ filedYears) && certified && approved
--@ 3883 | 私源服务人数二十五及年度六十天共同划分两路径，少任一即转小营，开营前四十五天与十年留档另核 | 限同一人员规模及服务天数场景，年度取同口径，固定检测结果及其他要求，certified指认证实验室，approved指地方局认可
theorem waterPartition (persons days : Nat) :
    ((sourceBranch persons days).1 = !(sourceBranch persons days).2) ∧
    sourceBranch 25 60 = (true,false) ∧ sourceBranch 24 60 = (false,true) ∧ sourceBranch 25 59 = (false,true) ∧
    smallWater 45 10 true true = true ∧ smallWater 46 10 true true = false ∧ smallWater 40 9 true true = false := by
  by_cases h : 25 ≤ persons <;> by_cases k : 60 ≤ days <;> simp [sourceBranch,smallWater,h,k] <;> omega

def plumbing (code maintained cross permitted written shared sanitary : Bool) :=
  code && maintained && (!cross || (permitted && written)) && !shared && sanitary
--@ 3884 3885 3886 | 管线符248标准与维护不替代交叉连接的310合规和书面批准双条件，也不免共用饮具禁令 | 固定.302所列连接，written为环保部门书面准，另有卫生饮水器
theorem fixtures :
    plumbing true true true true false false true = false ∧ plumbing true true true false true false true = false ∧
    plumbing true true true true true false true = true ∧ plumbing true true false false false true true = false ∧
    plumbing true false false false false false true = false := by decide

def menus (permit posted usda evidence : Bool) (days : Nat) (current retained : Bool) :=
  (permit && posted && (!usda || evidence),decide (14 ≤ days) && current && retained)
def tripMilk (minutes : Nat) (consumed discarded : Bool) := (consumed && decide (minutes ≤ 60)) || (!consumed && discarded)
--@ 3887 3888 3889 | 联邦暑期供餐文证不代替许可证醒示，菜单至少提前两周且张贴留档，旅行复原奶品过一小时不食须弃 | 固定备餐供餐营、USDA指定项目及590另足，奶品只测一小时届满状态，商业包装
theorem campMenu :
    menus true true true false 14 true true = (false,true) ∧ menus true false true true 13 true true = (false,false) ∧
    menus true true false false 14 true false = (true,false) ∧ tripMilk 61 true false = false ∧
    tripMilk 61 false true = true ∧ tripMilk 60 true false = true := by decide

def foodMinimum (meals : Nat) (guidelines written : Bool) :=
  (decide (3 ≤ meals) && (guidelines || written),!(decide (meals = 1 ∨ meals = 2)) || guidelines)
def prescribedDiet (months : Nat) (doctor precise dietitian possible follows : Bool) :=
  decide (months ≤ 2) && doctor && precise && dietitian && (!possible || follows)
def supportMeals (disability people equipment storagePlan alternative : Bool) :=
  (!disability || (people && equipment),storagePlan && alternative)
--@ 3890 3891 3892 3893 3894 | 住宿整日至少三餐，日营一两餐也有指南标准；治疗餐须近两月有签处方、具体且营养师参与，另验残障支持与缺便餐安排 | 对照不同营，住宿书面医嘱例外只放宽指南，本组未断言日营无其他例外。月数按周年给定，后两项测方法
theorem diets :
    foodMinimum 2 true false = (false,true) ∧ foodMinimum 2 false true = (false,false) ∧
    foodMinimum 3 false true = (true,true) ∧ prescribedDiet 2 true true true false false = true ∧
    prescribedDiet 3 true true true false false = false ∧ prescribedDiet 1 true true false true true = false ∧
    supportMeals true true false true true = (false,true) ∧ supportMeals true true true true false = (true,false) := by decide

def wasteBag (liner enclosure collectionDay localBan hazard : Bool) :=
  (liner || enclosure,collectionDay && !localBan && !hazard)
def finalMethod (municipal approved grinder safe board dep : Bool) :=
  municipal || approved || grinder || (safe && board && dep)
def otherDisposal (sewer impractical board title5 dep compliant : Bool) :=
  sewer || (impractical && ((board && title5) || (dep && compliant)))
--@ 3895 3896 3897 | 有袋存放例外不免收集日地方禁令，其他固废法需安全且双书面批准，污水替代路径则二选一 | 固定混合垃圾，liner与enclosure均合格，hazard含局方判断，其他收运和研磨路径已含全部条件，污水依适用310/314转引
theorem collectionRoutes :
    wasteBag true false true true false = (true,false) ∧ wasteBag false true true false true = (true,false) ∧
    finalMethod false false false true true false = false ∧ finalMethod false false false true true true = true ∧
    otherDisposal false true true true false false = true ∧ otherDisposal false true false false true true = true ∧
    otherDisposal false false true true true true = false := by decide


def toiletCount (day : Bool) (group : Nat) :=
  if day then 2 + (group - 60 + 29)/30 else 2 + (group - 20 + 9)/10
def substitution33 (required substitutes : Nat) := 100*substitutes ≤ 33*required
def third (required substitutes : Nat) := 3*substitutes ≤ required
--@ 3898 3899 3777 | 每性别厕位两座起加，儿童营男性按百分之三十三与农营三分之一在所需三座时不同 | 严格按比例不另向上舍入替代额，非日营首二十及日营首六十后不足整组进一，替代只计入而非设施所有量
theorem firstSubstitution :
    toiletCount false 20 = 2 ∧ toiletCount false 21 = 3 ∧ toiletCount true 60 = 2 ∧
    toiletCount true 61 = 3 ∧ ¬substitution33 3 1 ∧ third 3 1 ∧ substitution33 4 1 := by
  unfold substitution33 third
  decide

--@ 3899 3777 | 所需厕位少于一百时，刚好三分之一的正整数替代是误把百分之三十三写作三分之一的唯一额外允许情形 | 假定不用四舍五入，两类规章主体有别，此处比较数学边界非指有误码
theorem oneThirdGap (required count : Nat) (bound : required < 100) :
    (third required count ∧ ¬substitution33 required count) ↔ 0 < count ∧ 3*count = required := by
  unfold third substitution33
  omega

def childSinks (day : Bool) (people units : Nat) (near : Bool) :=
  near && decide (people ≤ (if day then 30 else 10)*units)
def substituteSupplies (baseline extra noPlumbing : Bool) := baseline && extra && noPlumbing
def amenities (tissue soap towel dryer covered : Bool) := tissue && soap && (towel || dryer) && covered
--@ 3900 3901 | 洗手位日营三十人、住宿十人，纸巾与干手机二选一；消毒用品替代仅限已足最低数后无标准管道的额外厕所 | 固定其他管道条件，covered限厕所内有盖桶，不把额外用品许可解释为取消基本设施
theorem sinkAlternatives :
    childSinks true 30 1 true = true ∧ childSinks false 30 1 true = false ∧ childSinks true 30 1 false = false ∧
    substituteSupplies true true true = true ∧ substituteSupplies false true true = false ∧
    substituteSupplies true false true = false ∧ amenities true true false true true = true ∧
    amenities true true true false false = false := by decide

def bathing (people plain combination : Nat) (daily noWood aired repaired : Bool) :=
  (decide (people ≤ 20 * (plain+combination)) && daily && noWood,aired && repaired)
def hotFixture (bathOnly : Bool) (degrees : Nat) := 110 ≤ degrees ∧ degrees ≤ if bathOnly then 120 else 130
--@ 3902 3903 3904 3905 | 住宿营浴缸淋浴组合只算一，室内外泳池浴室须通风及完好清洁；热水数值的两种上限仅在一二一至一三〇异值 | 限提供热水、压力另足，按原文110EF与120EF、130EF数值作华氏分支，不作两套单位换算等价主张；浴室按日清洁无木踏板
theorem fixtureDifference (temp : Nat) :
    ((hotFixture false temp ∧ ¬hotFixture true temp) ↔ 120 < temp ∧ temp ≤ 130) ∧
    bathing 21 0 1 true true true true = (false,true) ∧ bathing 40 1 1 true true false true = (true,false) := by
  simp [hotFixture,bathing]
  omega

def needsSupport (privacy adapted reach use aids : Bool) := (privacy && adapted,reach && use,aids)
--@ 3906 3907 3908 | 特殊如厕需要须同时保障隐私与适配，盥洗易到达且易用、淋浴辅助另测 | 各自适用条件另足，不将示例中的某种具体辅助设备定为唯一方案
theorem disabilityNeeds :
    needsSupport false true true true true = (false,true,true) ∧ needsSupport true true true false true = (true,false,true) ∧
    needsSupport true true true true false = (true,true,false) := by decide

def pestControl (occupied intended free compliant cover noxious : Bool) :=
  ((!(occupied || intended) || free) && compliant,cover && noxious)
--@ 3909 3910 | 尚未入住但拟居住建筑也须免虫鼠，中央区减少孳息和防有害植物均须 | 限住宿或日营，compliant为333规制措施合规，后项是中央区域的独立控制要求
theorem vacantBuilding :
    pestControl false true false true true true = (false,true) ∧ pestControl true true true false true true = (false,true) ∧
    pestControl true false true true true false = (true,false) := by decide

def locateCamp (accessible drainage approved planned actual traffic : Bool) :=
  accessible && drainage && approved && planned && actual && traffic
def dayShelter (usable big current clean roof : Bool) := usable && big && current && clean && roof
--@ 3913 3914 3919 | 选址有获准供水排污计划仍须实际提供；日营异地避护处仍转引建筑现证、易洁与防水要求 | usable含全季承载活动，取有集会用途的场外建筑，current指本地建筑检查人签发且当前有效
theorem dayStructures :
    locateCamp true true true true false true = false ∧ locateCamp false true true true true true = false ∧
    dayShelter true true false true true = false ∧ dayShelter true true true true false = false ∧
    dayShelter true true true true true = true := by decide

def screenDoor (mesh : Nat) (screenPossible installed outward automatic fallback : Bool) :=
  decide (16 ≤ mesh) && (if screenPossible then installed && outward && automatic else fallback)
def paths (lit repaired fit buildingCode clear : Bool) := lit && repaired && fit && buildingCode && clear
--@ 3915 3916 3917 3918 | 固定睡房外开口十六目、纱门向外自闭，不能装纱门则建筑门自闭；楼梯照明、结构维修适用和逃生无阻不可互替 | 假定楼梯亦为出口，.454只取语意清楚的完好适用片段，不补齐疑似残句
theorem safePaths :
    screenDoor 16 false false false false true = true ∧ screenDoor 16 false false false false false = false ∧
    screenDoor 16 true true false true true = false ∧ paths false true true true true = false ∧
    paths true true false true true = false ∧ paths true true true true false = false := by decide

def floorMeasure (single bunk mobility total excluded : Nat) :=
  40*single + 35*bunk + 50*mobility + excluded ≤ total
def accessibleExit (ground grade : Bool) (rise run : Nat) :=
  ground && (grade || decide (12*rise ≤ run))
--@ 3920 3921 | 移动辅助需求者五十平方英尺不可照用双层床三十五，计床占地不计衣柜浴室；需地面层且直达或坡度不陡于一比十二 | 固定永久建筑，三类互斥计人，移动辅助者同时有行动问题，坡道水平长为正
theorem mobilityFloor :
    floorMeasure 1 1 1 135 10 ∧ ¬floorMeasure 1 1 1 134 10 ∧ floorMeasure 1 2 0 134 10 ∧
    accessibleExit true false 1 12 = true ∧ accessibleExit true false 1 11 = false ∧
    accessibleExit false true 1 12 = false := by
  unfold floorMeasure
  decide

def residentialBed (excepted individual doubleDeck triple : Bool) (between heads : Nat) :=
  excepted || (individual && !triple && decide ((if doubleDeck then 54 else 36) ≤ between ∧ 72 ≤ heads))
def kitchenSleep (kitchen service : Bool) := kitchen || service
def bedding (operator before common : Bool) (days airing : Nat) :=
  (!operator || before) && !common && decide (days ≤ 7 ∧ airing ≤ 5)
--@ 3922 3923 3924 | 住宿营双层间距不替代头部六尺，原始或旅行等营床位例外不免厨房禁睡，营员自备品仍受周洗与睡袋五日通风要求 | 取英寸、同型床，.470例外仅排该条，days固定每周周期，另有禁共巾
theorem residentialPrivacy :
    residentialBed false true true false 54 71 = false ∧ residentialBed false true true false 54 72 = true ∧
    residentialBed true false false true 0 0 = true ∧ kitchenSleep true false = true ∧
    bedding false false false 7 5 = true ∧ bedding false false false 8 5 = false ∧
    bedding true false false 7 5 = false ∧ bedding true true false 7 6 = false := by decide


def shortRental (days earlier : Nat) (vacation young inspected intact notice : Bool) :=
  vacation && young && inspected && intact && notice && decide (days ≤ 31 ∧ earlier + days ≤ 31)
def tenantDisclosure (year date area : Nat) (rooming young short : Bool) :=
  decide (19950901 ≤ date ∧ year < 1978) && !short && !((decide (area < 250) || rooming) && !young)
def supplied (copies : Nat) (known letters assessed latest : Bool) :=
  decide (2 ≤ copies) && known && letters && (!assessed || latest)
def refusalBox (delivered refused : Bool) := delivered && refused
--@ 4202 4233 | 临签租赁告知的短租豁免须同租户同房十二个月累计不超31日及另行通知等，小房例外需无幼儿 | 固定度假幼儿同住时适用(D)并满足其余条件，面积为可居住空间，日期取真实年月日，其他法源独立
theorem vacationHistory (previous days : Nat) :
    tenantDisclosure 1970 20261115 249 false true
      (shortRental days previous true true true true true) = true ↔ 31 < previous + days := by
  simp [tenantDisclosure, shortRental]
  omega
--@ 4233 | 普通无幼儿住宅250尺边界，租客拒签本身不支持勾选，已检查却未交最近报告时仍缺件 | 设即将签约、未获变更方式批准，known含已知位置含覆盖部分，letters含全部适用证明，签名及存留另检
theorem unsignedTenant :
    tenantDisclosure 1970 19950831 800 false false false = false ∧
    tenantDisclosure 1970 19950901 250 false false false = true ∧
    tenantDisclosure 1970 19950901 249 false false false = false ∧
    tenantDisclosure 1978 20260101 800 false false false = false ∧
    refusalBox (supplied 1 true true false false) true = false ∧
    refusalBox (supplied 2 true true true false) true = false ∧
    refusalBox (supplied 2 true true true true) true = true := by decide

def sale (foreclosure written specificNotice wants : Bool) (window : Nat) :=
  specificNotice && (if foreclosure then written else !wants || decide (10 ≤ window))
def shields (bank both timelyCompliance transfer : Bool) (day : Nat) :=
  (!bank || both) && decide (day ≤ 90) && (timelyCompliance || (bank && transfer))
--@ 4202 4214 4232 | 拍卖转让须书面确认无检查机会；普通卖方给满十日与银行九十日内依法转让的责任屏障分开 | 固定1970年住宅幼儿居住，银行同日得产权并占有，转让余项全足、无另约长期间，普通业主亦无其他证书，补偿例外仅指90日内
theorem closingPaths :
    sale true false true true 10 = false ∧ sale true true true true 0 = true ∧
    sale false false true true 9 = false ∧ sale false false true true 10 = true ∧
    shields true true false (sale true true true true 0) 90 = true ∧
    shields false false false true 90 = false ∧ shields true true false true 91 = false := by decide

def complianceRoute (poison waiver finance : Bool) :=
  if poison && !waiver && !finance then (30,60,90) else (60,90,120)
def absentPoisonProceed (contract inside letter working : Nat) :=
  let trigger := decide (60 < contract ∨ 90 < inside ∨ 120 < letter)
  (trigger, !trigger || decide (working ≤ 7))
--@ 4202 4238 4241 | 中毒儿童的临控获豁免转(C)时表，无中毒案即使内装如期，缺证书仍启动七工作日诉讼门槛 | 固定纠正令已收，依次为合同、室内主要和外部期限；融资证明另限30日，不将无中毒分支诉讼条件移植到豁免
theorem enforcementCalendar :
    complianceRoute true false false = (30,60,90) ∧ complianceRoute true true false = (60,90,120) ∧
    complianceRoute true false true = (60,90,120) ∧ complianceRoute false false false = (60,90,120) ∧
    absentPoisonProceed 60 90 120 8 = (false,true) ∧ absentPoisonProceed 60 90 121 7 = (true,true) ∧
    absentPoisonProceed 60 90 121 8 = (true,false) := by decide

def leadHearing (request complied otherProcedure : Bool) (held issued : Nat) :=
  (request && complied && !otherProcedure && decide (held ≤ 10), decide (issued ≤ 7))
def authority (director board emergency : Bool) :=
  (director || board, emergency && (director || board))
def leadQuarter (work : Nat) (signed status fixed history : Bool) := decide (work ≤ 5) && signed && status && fixed && history
--@ 4229 4240 4242 | §197紧急事件州地并权、优先；依本章遵令后听证十日、书面决定另七日，季报另按工作日需列程序史 | 固定有效请求且实际听证，首值专指本程序的申请受理与及时举行，报告由地方机构首长签名，未认定停令
theorem leadHearings :
    authority true false true = (true,true) ∧ authority false true true = (true,true) ∧
    leadHearing true true true 9 7 = (false,true) ∧ leadHearing true true false 10 8 = (true,false) ∧
    leadHearing true true false 11 7 = (false,true) ∧ leadQuarter 5 true true true true = true ∧
    leadQuarter 5 true true true false = false ∧ leadQuarter 6 true true true true = false := by decide
def postDecision (struckElsewhere struckHere : Bool) (day : Nat) :=
  (!struckHere && !(leadHearing true true false 10 day).2,
   !struckHere && !struckElsewhere && !(leadHearing true true false 10 day).2)
--@ 4243 4242 | 假使另一项独立条款被判无效，不得仅凭此取消已触发的听证后书面决定期限 | 保留条独立有效，仅检验假想全章失效算法，不主张实际无效
theorem otherProvision (day : Nat) (struckElsewhere : Bool) :
    (postDecision struckElsewhere false day = (true,false) ↔ struckElsewhere = true ∧ day > 7) := by
  cases struckElsewhere <;> simp [postDecision, leadHearing] <;> omega


def episode (reported : Bool) (work calendar : Nat) (waiver electronic : Bool) :=
  (reported || decide (work ≤ 3), decide (calendar ≤ 7) && (waiver || electronic))
def study (dept irb priorAuth : Bool) := priorAuth || (dept && irb)
--@ 4198 4201 | 既报病例不重复报但不豁免所有结果的一周期限，获低量电子豁免不扩大研究者取得可识别资料权限 | 固定兼报两路的实验室和同一州居民发作，豁免仅格式，研究者无其他资格且非公开记录，书面授权另计
theorem reporting :
    episode true 4 8 true false = (true,false) ∧ episode false 4 7 true false = (false,true) ∧
    episode false 3 7 false false = (true,false) ∧
    study true false false = false ∧ study false true false = false ∧
    study true true false = true ∧ study false false true = true := by decide

def entryEvidence (screened newScreen proof : Bool) := (screened || newScreen) && proof
def screeningCoverage (riskTown : Bool) (assess bloodslip drawn postage : Bool) :=
  (riskTown, assess && bloodslip && drawn && postage)
--@ 4199 4200 | 四岁儿童仅因入托有旧筛查无需重做但须证据，高危城市常规筛查独立，法定筛查服务含包装邮费 | 固定涵盖合同、.050(B)合格采样和其余服务，首项为(C)四岁额外筛查触发，次项为实际筛查列项齐全，非诊疗建议
theorem screeningObligations :
    entryEvidence true false true = true ∧ entryEvidence true false false = false ∧
    entryEvidence false false true = false ∧ screeningCoverage true true true true false = (true,false) ∧
    screeningCoverage true true true true true = (true,true) ∧ screeningCoverage false true true true true = (false,true) := by decide

def priority (age venous : Nat) :=
  (decide (age < 6 ∧ 5 ≤ venous ∧ venous < 10), decide (age < 6 ∧ 10 ≤ venous))
def inspectionOptions (poison concern signed official : Bool) :=
  (poison || concern || signed || official, poison || concern, !poison)
--@ 4197 4230 4231 | 静脉值5至不足10与10起均可进优先队列，仅后者阻断替代程序，签名申请亦可独立触发 | 固定未满六岁儿童居住的旧住宅、整微克每分升，签名为住户家长书面申请，official为卫生检查，第三项仅指本条替代路径资格
theorem inspectionPriority :
    priority 5 5 = (true,false) ∧ priority 5 9 = (true,false) ∧ priority 5 10 = (false,true) ∧
    inspectionOptions (priority 5 9).2 (priority 5 9).1 false false = (true,true,true) ∧
    inspectionOptions (priority 5 10).2 (priority 5 10).1 false false = (true,true,false) ∧
    inspectionOptions false false true false = (true,false,true) ∧
    inspectionOptions false false false true = (true,false,true) := by decide

def glazeExempt (age : Nat) (exposure serving label education : Bool) :=
  decide (18 ≤ age) && !exposure && !serving && label && education
def salePenalty (glaze exempt deliberate : Bool) (n : Nat) :=
  if glaze && exempt then (0,0,0) else ((if glaze then 200 else 100)*n, 500*n,
    if deliberate then (if glaze then 6 else 3) else 0)
--@ 4216 4217 4218 4221 | 釉料出售豁免受年龄及使用环境等并限，容器与已涂玩具逐件最低罚不同，故意监禁上限亦异 | 无混合行为，n独立容器或玩具数，输出总罚区间美元、故意时每项月数上限，釉料其他法定条件已足，不合并刑期
theorem saleUnits :
    glazeExempt 17 false false true true = false ∧ glazeExempt 18 true false true true = false ∧
    salePenalty true (glazeExempt 18 false false true true) true 2 = (0,0,0) ∧
    salePenalty true false true 2 = (400,1000,6) ∧ salePenalty false true true 2 = (200,1000,3) ∧
    salePenalty false false false 2 = (200,1000,0) := by decide

def additionalRemedies (article container owner caused : Bool) :=
  (article && owner && caused, article || container)
--@ 4219 4220 | 住宅业主因(a)造成损害附赔，(b)单独违法可触禁运权限却不触该赔偿 | 非否定其他求偿，禁运方式另依第94章189A，非自动扣押
theorem enforcementSplit (article container owner cause : Bool) :
    additionalRemedies article container owner cause = (false,true) ↔
      (article = true ∨ container = true) ∧ (article = false ∨ owner = false ∨ cause = false) := by
  decide +revert

def labAuthority (nllap elpat : Bool) := (nllap || elpat, nllap || elpat)
def reportPath (inspector atomic approved listed : Bool) :=
  listed && (!inspector || !atomic || approved)
def evidencePath (publicLab trained authorized certified : Bool) :=
  certified && (publicLab || (trained && authorized))
--@ 4225 4226 4227 4228 | 实验室参加适当ELPAT亦能出具指定报告且职员可测试，检查员特别方法另需事先许可，初证资格不随之产生 | 仅尘漆列明样本，合规检验中原子吸收特则，证据限州实验室或受训授权地方机构及档案员真本认证
theorem primaFacie :
    labAuthority false true = (true,true) ∧ labAuthority false false = (false,false) ∧
    reportPath true true false true = false ∧ reportPath true true true true = true ∧
    evidencePath false false false true = false ∧ evidencePath false true true true = true ∧
    evidencePath true false false false = false := by decide

def orderedReport (violation young pastPoison sanitary : Bool) :=
  let order := violation && (young || pastPoison)
  (order, if sanitary then 7 else if order then 3 else 10)
def initialLetter (clean unauthorized : Bool) := clean && !unauthorized
--@ 4234 4237 | 初查无危害尚须无擅自除铅迹象方发初查证；幼儿已迁出但曾中毒十二个月内居住仍可触纠正令，卫生同步检查改报告限期 | 固定执法初查，第二输出仅限已发现违规的报告工作日，不推论复查自引款的期限
theorem orderReport :
    initialLetter true true = false ∧ initialLetter true false = true ∧
    orderedReport true false true false = (true,3) ∧ orderedReport true false true true = (true,7) ∧
    orderedReport true false false false = (false,10) := by decide

def postAssessment (visual newTest report : Bool) (frequency required : Nat) (recorded : Bool) :=
  visual && newTest && report && recorded && decide (1 ≤ frequency ∧ required ≤ frequency)
--@ 4235 4236 | 合规后评估既看原不可达面也测新面；使用X射线仪按日校验且服从更高厂标，校验读数全记 | 固定存在两类表面、当日启用，其他培训与仪器规则已足
theorem postRecords :
    postAssessment true false true 2 2 true = false ∧ postAssessment false true true 2 2 true = false ∧
    postAssessment true true true 1 2 true = false ∧ postAssessment true true true 2 2 false = false ∧
    postAssessment true true true 2 2 true = true := by decide


def dust (floor sill well : Nat) :=
  decide (floor < 40 ∧ sill < 250 ∧ well < 400)
def dustCheck (qualified doors allClear : Bool) (floor sill well : Nat) :=
  (qualified && dust floor sill well, doors && allClear && dust floor sill well)
--@ 4203 4212 4239 | 临控复核与重新入住均用严格低于的尘铅三限，临控资格、门复位等独立 | 仅2017规章内门槛，依英文全称取微克每平方英尺，合格机构完整检验，无其他豁免，未判断联邦标准
theorem dustCutoff :
    dustCheck true true true 39 249 399 = (true,true) ∧ dustCheck true true true 40 249 399 = (false,false) ∧
    dustCheck true true true 39 250 399 = (false,false) ∧ dustCheck true true true 39 249 400 = (false,false) ∧
    dustCheck false true true 39 249 399 = (false,true) ∧ dustCheck true false true 39 249 399 = (true,false) := by decide

def impact (sash interior ventilator removed covered : Bool) :=
  removed || (covered && !(sash && (interior || ventilator)))
def covering (fit durable exterior resistant : Bool) := fit && durable && (!exterior || resistant)
def dryScrape (approvedPerson : Bool) := (approvedPerson, false)
--@ 4204 4206 4207 | 非金属活动撞击面特定窗扇不能单靠覆盖，室外覆盖另需耐候；干刮一般不推荐不等于方法被禁止 | 固定无其他特殊面要求及具资质人员，所列方法不表示工程达标，覆盖物已获批且合培训要求
theorem surfaceExceptions :
    impact true true false false true = false ∧ impact true false true false true = false ∧
    impact true false false false true = true ∧ impact false false false false false = false ∧
    covering true true true false = false ∧ covering true true false false = true ∧ dryScrape true = (true,false) := by decide

def encapsulation (astm training maker first additional lowOnly otherFinished reinspection : Bool) :=
  astm && training && maker && first && additional && (reinspection || (lowOnly && otherFinished))
--@ 4205 4208 4213 | 列举ASTM产品及说明、初查与施作人另评估不可替代；仅低风险且其余结束方走无需入住复检先行的时序分支 | 合格面、授权培训、初检等另足，astm指适用标准；只检查所列顺序路径
theorem assessmentTwice :
    encapsulation true true true true false true true false = false ∧
    encapsulation true true true true true true true false = true ∧
    encapsulation true true true true true false true false = false ∧
    encapsulation true true false true true true true true = false ∧
    encapsulation false true true true true true true true = false := by decide

def noticeWork (rented historic : Bool) (advance museum : Nat) :=
  (!rented || decide (10 ≤ advance)) && (!historic || decide (30 ≤ museum))
def protect (common exit2 removed secured : Bool) :=
  (common && !exit2, !removed || secured)
--@ 4209 4210 4211 | 有住户租赁重复开工提前十日，有登记历史住宅无令另提前三十日；公共区仅一出口当日离开与拆门即封独立 | 固定再次开始且已向全部对象交表，非出租限授权业主自住独栋；仅内部公共区作业、无个案例外，不推永久搬迁
theorem workNotice :
    noticeWork true true 10 29 = false ∧ noticeWork true true 9 30 = false ∧
    noticeWork true true 10 30 = true ∧ noticeWork false false 0 0 = true ∧
    protect true false true false = (true,false) ∧ protect true true true false = (false,false) ∧
    protect true false true true = (true,true) := by decide

def courseFiles (years days : Nat) (listSent inspectorApproval conditions : Bool) :=
  (decide (6 ≤ years ∧ days ≤ 30) && listSent, inspectorApproval && conditions)
def cease (violation danger : Bool) := (violation, violation && danger)
--@ 4222 4223 4224 | 课程档保存六年、毕业名单与出勤三十日报；检查档销毁另需批准和条件；许可违法有罚风险却不当然授权立即停工 | 固定认证授课与检查双身份，停工另限授权人员危及列明对象，名单按课程结束，未认定自动处罚
theorem oversight :
    courseFiles 6 30 true false true = (true,false) ∧ courseFiles 5 30 true true true = (false,true) ∧
    courseFiles 6 31 true true false = (false,false) ∧ cease true false = (true,false) ∧ cease true true = (true,true) := by decide


def lockup (police correction county youth : Bool) := police && !correction && !county && !youth
def stationAudio (naturalL naturalR setL setR : Bool) := naturalL || naturalR || setL || setR
def blockAudio (naturalL naturalR setL setR : Bool) := (naturalL && naturalR) || (setL && setR)
def mixedAudio (naturalL naturalR setL setR : Bool) := (naturalL || setL) && (naturalR || setR)
--@ 4247 24605 4284 | 州警或地方警局拘留所，州法设施级音频条件由逐区整体读法蕴含，反向不成立；两区各一室自然可听时无需系统 | 排除惩教和青少年署设施；固定两个非空拘留区，安装含不可触及和有效听距，仅对照音频部分，规章末句按全设施免除读
theorem audioScope (n m p q : Bool) :
    lockup true false false false = true ∧ lockup true false false true = false ∧
    lockup true true false false = false ∧ lockup true false true false = false ∧
    (blockAudio n m p q = true → stationAudio n m p q = true) ∧
    stationAudio false false true false = true ∧ blockAudio false false true false = false ∧
    blockAudio true true false false = true := by decide +revert
--@ 4284 | 逐区分别援引自然可听例外比整体例外多放行的恰是一边仅自然可听、另一边仅设备可听 | 解释对照而非认定可混合，两个可能读法在完全不可自然听场景同值
theorem mixedOnly (n m p q : Bool) :
    (mixedAudio n m p q = true ∧ blockAudio n m p q = false) ↔
      (n = true ∧ m = false ∧ p = false ∧ q = true) ∨
      (n = false ∧ m = true ∧ p = true ∧ q = false) := by decide +revert

def exactlyTwo (a b c d : Bool) := decide (a.toNat + b.toNat + c.toNat + d.toNat = 2)
def installed (perBlock a b c d : Bool) :=
  exactlyTwo a b c d &&
  (if perBlock then blockAudio false false (a || b) (c || d) else stationAudio false false (a || b) (c || d))
def coordinate (blockR second a b c d : Bool) :=
  if blockR then (if second then d else c) else (if second then b else a)
--@ 24605 4284 | 两区各两室，恰装两套时按任一室观察装和不装都可实现，加入逐区条件并不改变单室投影 | 无自然可听，假定设备一室一套至多一套，可自由选择任意两室，数量是比较约束并非法定数
theorem allFourProjections (perBlock blockR second outcome : Bool) :
    ∃ a b c d : Bool, installed perBlock a b c d = true ∧
      coordinate blockR second a b c d = outcome := by
  let first := if second then !outcome else outcome
  refine ⟨first, !first, first, !first, ?_⟩
  unfold first
  decide +revert
--@ 24605 4284 | 同一设置，州法音频局部核查通过而逐区核查排除恰为两套同区的两种配置 | 仅比较法源约束集，不指曾经仅执行州法、真实改革或相反命令
theorem bothInOne (a b c d : Bool) :
    (installed false a b c d = true ∧ installed true a b c d = false) ↔
      ((a,b,c,d) = (true,true,false,false) ∨ (a,b,c,d) = (false,false,true,true)) := by
  decide +revert

def audioInvariant (left right total : Nat) :=
  ∀ l r : Nat, l ≤ left → r ≤ right → l + r = total →
    (0 < l + r ↔ 0 < l ∧ 0 < r)
--@ 24605 4284 | 推广至任意两区容量，固定正且可行设备数，两层音频核查同值当且仅当数目大于每个单区容量 | 无自然可听、一室至多一套，所有布置可行，左右为室数，total为恰安装的覆盖室数
theorem enoughDevices (left right total : Nat) (hp : 0 < total) (hf : total ≤ left + right) :
    (∃ l r, l ≤ left ∧ r ≤ right ∧ l + r = total) ∧
    (audioInvariant left right total ↔ max left right < total) := by
  refine ⟨⟨min total left, total - left, by omega⟩, ?_⟩
  constructor
  · intro h
    by_cases hl : total ≤ left
    · have impossible := h total 0 hl (Nat.zero_le _) rfl
      omega
    by_cases hr : total ≤ right
    · have impossible := h 0 total (Nat.zero_le _) hr (Nat.zero_add total)
      omega
    omega
  · intro h l r _ _ _
    omega

def checkWalk (block1 block2 walked dated : Bool) :=
  ((block1 || block2) && dated, block1 && block2 && walked)
--@ 24605 4285 | 巡查设备按设施可记录每次日期时间与每区设备限定走过所有在押室才可记录是两项条件 | 固定两区均在押，州法项含每次检查实录，规章项仅独立检安装及布置，不取代实际照护
theorem walkAndRecord :
    checkWalk true false true true = (true,false) ∧ checkWalk true true false true = (true,false) ∧
    checkWalk true true true false = (false,true) ∧ checkWalk true true true true = (true,true) := by decide


def beddingLock (holding : Bool) (capacity present bench beds width span rise : Nat) (anchored : Bool) :=
  anchored && (if holding then decide (24*capacity ≤ bench)
    else decide (present ≤ beds ∧ 31 ≤ width ∧ 72 ≤ span ∧ 12 ≤ rise))
def cellFloor (holding : Bool) (capacity area height : Nat) :=
  decide (90 ≤ height) && if holding then decide (70 + 30*(capacity-2) ≤ area)
    else decide (capacity ≤ 2 ∧ (if capacity = 1 then 48 else 80) ≤ area)
--@ 4249 4250 4279 | 新建普通拘留室按实际在押给高床而限两人，临时拘留室按设计人数给长凳，第三人需面积增量 | 依.020已定类别，容量正，英寸和平方英尺，单间六十为建议，固定安全锚固设计
theorem designCapacity :
    beddingLock true 3 1 24 0 0 0 0 true = false ∧ beddingLock true 3 1 72 0 0 0 0 true = true ∧
    beddingLock false 2 1 0 1 31 72 11 true = false ∧ beddingLock false 2 1 0 1 31 72 12 true = true ∧
    cellFloor true 3 99 90 = false ∧ cellFloor true 3 100 90 = true ∧
    cellFloor false 3 100 90 = false ∧ cellFloor false 1 48 90 = true := by decide

def personal (request blanketRisk itemRisk supervised hazardous : Bool) :=
  (request && !(blanketRisk && !supervised), blanketRisk && !supervised, itemRisk && !supervised && hazardous)
def mattress (provided retardant nonToxic : Bool) := !provided || (retardant && nonToxic)
--@ 4251 4252 4290 | 请求保暖毯和可扣毯、须移除特定危险物三种后果分列；持续亲自监管阻断后两项，选择给床垫仍须阻燃无毒 | 两条风险列举不完全相同，分别输入，固定床垫以外物品与毯子其余条件
theorem supervision :
    personal true true true false true = (false,true,true) ∧
    personal true true true true true = (true,false,false) ∧
    personal true true false false true = (false,true,false) ∧
    mattress false false false = true ∧ mattress true true false = false := by decide

def solitary (shared disposable safe : Bool) := !shared && disposable && safe
def dishes (paper implements single discarded : Bool) := paper && (!implements || single) && discarded
--@ 4253 4254 4255 | 提供杯具不能只查不共用，还须一次性且防污染；食具可不供，但纸餐具用后须弃 | 固定有杯有纸盘供餐，paper含一次性，食具指另给的工具
theorem mealsSingle :
    solitary false false true = false ∧ solitary true true true = false ∧ solitary false true false = false ∧
    dishes true false false true = true ∧ dishes true true false true = false ∧ dishes true false false false = false := by decide
def escortRule (toilet sink request escorted nearbyBoth pot : Bool) :=
  !pot && (!request || (toilet && sink) || (escorted && nearbyBoth))
--@ 4256 4257 4258 4259 | 拘留室缺便器或洗手盆任一，经请求须护送至附近两设施使用，便壶不可替代；手巾不得共用且须一次安全存放 | 固定缺件可通行，输入towel含实际提供，未触发请求不改变基本设备义务
theorem nearbyFacilities :
    escortRule true false true false true false = false ∧ escortRule false true true true false false = false ∧
    escortRule false false true true true false = true ∧ escortRule false false true true true true = false ∧
    escortRule false false false false false false = true ∧ solitary true true true = false ∧
    solitary false false true = false ∧ solitary false true false = false := by decide

def fixture (date : Nat) (flush seat squat sink running push sinkPush inside : Bool) (heat : Nat) :=
  (!squat && (decide (date ≤ 19790101) || (flush && seat && sink && running && sinkPush &&
    decide (110 ≤ heat ∧ heat ≤ 130))) && (!inside || push))
--@ 4260 4261 4262 4263 | 普通拘留室1979元旦之后需冲水一体座及冷热洗手池，室内冲水控制和所有盆按键分列 | 固定新室实例，室外控制仅排除冲水按键，卫生设计另足，不使用.305后混入的污水条
theorem cellFixtures :
    fixture 19790102 true true false true true false true false 110 = true ∧
    fixture 19790102 true true false true true false true true 130 = false ∧
    fixture 19790102 true true false true true true true true 131 = false ∧
    fixture 19790102 true true false false false true false true 110 = false ∧
    fixture 19790102 false false true true true true true true 110 = false := by decide

def lockDrain (used today outside slope separate : Bool) := ((!used || today) && outside && slope, separate)
def lockPlumbing (code valve exclusive enough pressure publicSource approved : Bool) :=
  code && valve && exclusive && enough && pressure && (publicSource || approved)
--@ 4265 4266 4267 4268 | 新所用中日清、室外地漏和坡向强制，分管建议；紧急阀须职员专达，非公水源须另获批 | 固定生效后建，outside指拘留室外，today含两设施及周边合规清洁，阀可及
theorem lockWater :
    lockDrain true false true true true = (false,true) ∧ lockDrain false false true true false = (true,false) ∧
    lockDrain true true false true true = (false,true) ∧
    lockPlumbing true true false true true true false = false ∧ lockPlumbing true true true true true false false = false ∧
    lockPlumbing true true true true true false true = true := by decide

def air (code outside off reduce grilles : Bool) := code && outside && (off || reduce) && grilles
def occupiedHeat (date temp : Nat) := decide ((date ≤ 531 ∨ 1001 ≤ date) → 65 ≤ temp ∧ temp ≤ 78)
--@ 4269 4270 4271 4272 | 新所外排与格栅安全独立，空置关闭或减量即可；占用采暖季两端均含 | MMDD合法日期和华氏度，普通室按规定位点，非采暖季仅表示此款不排除
theorem seasonalLockup :
    air true true false true true = true ∧ air true true false false true = false ∧
    air true false true true true = false ∧ air true true true false false = false ∧
    occupiedHeat 531 64 = false ∧ occupiedHeat 601 64 = true ∧ occupiedHeat 1001 78 = true ∧
    occupiedHeat 1001 79 = false := by decide

def directLamp (foot : Nat) (direct focused newBuild tamperProof remote : Bool) :=
  decide (20 ≤ foot) && (direct || focused) && (!(newBuild && direct) || (tamperProof && remote))
--@ 4273 4274 4275 | 离地三十英寸二十英尺烛光，外源须聚向室内，新建采用直射须防拆且不可触 | 将.377理解为直射路径附加要求，未断言新建可仅用外源
theorem lampBranches :
    directLamp 20 false true false false false = true ∧ directLamp 20 false false false true true = false ∧
    directLamp 20 true true true false true = false ∧ directLamp 20 true false true true true = true ∧
    directLamp 19 true false true true true = false := by decide

def separateRooms (near segregated apart sight : Bool) := (segregated && apart && sight, near)
--@ 4276 4277 4278 | 靠近入口属建议，与公共区、成年在押人、男性拘留室的视线分隔等分别检查 | 固定女性未成年人和成年男性均在所，apart指与成年人分开，sight仅指女性与男室隔视
theorem juvenilePrivacy :
    separateRooms false true true true = (true,false) ∧ separateRooms true true true false = (false,true) ∧
    separateRooms true true false true = (false,true) ∧ separateRooms true false true true = (false,true) := by decide

def lockFinishes (fire space painted noLead flameResistant floor wet : Bool) :=
  fire && space && (!painted || (noLead && flameResistant)) && floor && wet
def bars (newBuild has reachable covered : Bool) := (!newBuild || !has) && (!reachable || covered)
--@ 4280 4281 4282 4283 | 新所耐火建材、墙顶浅色易洁、涂料无铅阻燃和地面湿防滑；旧室可及栏须保护，新室即有覆层也不得设栏 | 固定普通室、floor含易洁不吸收，不推其他建规许可
theorem barsAndFinishes :
    lockFinishes true true false false false true true = true ∧ lockFinishes true true true false true true true = false ∧
    lockFinishes false true true true true true true = false ∧ lockFinishes true true true true true true false = false ∧
    bars false true true true = true ∧ bars true true true true = false ∧ bars false true true false = false := by decide

def firePlan (asbestos combustible toxic detector plan route housing : Bool) :=
  (!combustible && !toxic && detector, !asbestos, plan && route && housing)
--@ 4286 4287 4288 4289 | 牢区禁存易燃或有毒物和法定自动烟感属强制条，松脆石棉与书面撤离安置计划取建议义 | 限本组语气，housing含后续处置，不推其他法无更严要求
theorem fireModes :
    firePlan true false false true true true false = (true,false,false) ∧
    firePlan false false true true true true true = (false,true,true) ∧
    firePlan false true false true true true true = (false,true,true) ∧
    firePlan false false false false true true true = (false,true,true) := by decide


def yearlyReview (count : Nat) (chief secretary police legislative : Bool) :=
  (decide (1 ≤ count), chief && secretary && police && legislative)
def plan (day : Nat) (action already estimate adequate : Bool) :=
  (decide (day ≤ 21) && action && (already || estimate), decide (21 < day) || !adequate)
--@ 4291 4292 4293 4294 | 每年检查、首长报告及三类副本分列；整改21日内未完成须估期，计划缺陷与迟到两路可举行公听 | day为收通知到交计划，已收到计划时内容不充分由局长另判，不把缺估期直接当关闭令
theorem lockupReview :
    yearlyReview 1 true true true false = (true,false) ∧ yearlyReview 0 true true true true = (false,true) ∧
    plan 21 true true false true = (true,false) ∧ plan 21 true false false true = (false,false) ∧
    plan 21 true false true false = (true,true) ∧ plan 22 true true false true = (false,true) := by decide

def closing (notice decision : Nat) (written compliant confirmation aggrieved final competent : Bool) :=
  (decide (notice ≤ 21 ∧ decision ≤ 14) && written, compliant && confirmation, aggrieved && final && competent)
def renovation (plans specs : Nat) (certified written inspected : Bool) :=
  (decide (2 ≤ plans ∧ 1 ≤ specs) && certified, written, written && inspected)
--@ 4294 4295 4296 | 通知和听证后书面决定各有期限，最终关闭可诉，达标需获书面通知；图纸审批案解除另须检查 | 假定一般关闭已令，通知日差自应收未收计划起，图纸按已盖章整套及通风书面证明，不推自动解封
theorem closureRoutes :
    closing 21 14 true true false true true true = (true,false,true) ∧
    closing 21 15 true true true true false true = (false,true,false) ∧
    renovation 1 1 true false false = (false,false,false) ∧ renovation 2 1 true true false = (true,true,false) ∧
    renovation 2 1 true true true = (true,true,true) := by decide

def varianceFile (injustice spirit granted written current invalidHere : Bool) :=
  (injustice && spirit, granted && written && current && !invalidHere)
--@ 4297 4298 | 显失公平还须不悖规则精神，生效书面变通应备公开查阅；无关条文失效不能取消该义务 | 限合法获准、未暂停撤销期满，invalidHere仅指公开义务本身被判无效；公开时段为合理办公时间
theorem publicVariance (otherInvalid : Bool) :
    varianceFile true false false false false false = (false,false) ∧
    varianceFile true true true true false false = (true,false) ∧
    ((varianceFile true true true true true false).2 = true ∧
      (!(otherInvalid || false) && (varianceFile true true true true true false).2) = false ↔ otherInvalid = true) := by
  decide +revert


def maxBeds (date : Nat) (cmsAffected : Bool) :=
  if date < 20220430 ∧ cmsAffected = false then 4 else 2
def bedLimit (date : Nat) (cmsAffected : Bool) (beds : Nat) :=
  decide (beds ≤ maxBeds date cmsAffected)
def chosenRooms (date : Nat) (cmsAffected x y : Bool) :=
  bedLimit date cmsAffected (1 + x.toNat + y.toNat) &&
  bedLimit date cmsAffected (1 + (!x).toNat) &&
  bedLimit date cmsAffected (1 + (!y).toNat)
--@ 2766 | 任意日期按2022年4月30日分界。与前一日比较，恰在此日起且非新建重建受影响卧室的三、四床方案失去资格 | 只比较.320(A)(3)与(B)(1)相同床数的两项时间规则，年月日合法，限规则涵盖时段，无特批，不推实际执法
theorem changedBeds (date n : Nat) (affected : Bool) :
    (bedLimit 20220429 affected n = true ∧ bedLimit date affected n = false) ↔
    20220430 ≤ date ∧ affected = false ∧ 3 ≤ n ∧ n ≤ 4 := by
  cases affected <;> by_cases hd : date < 20220430 <;> simp [bedLimit, maxBeds, hd] <;> omega
--@ 2766 | 三室各有一床。X可去A或B，Y可去A或C。两日任一待分配床的两个去向均各自可行 | 既有非重建普通二级护理院，全部方案空间、配置及其他许可假定独立满足，仅问空床安排，非人员调动
theorem bedsProjected (second outcome : Bool) :
    ∃ x y : Bool, (if second then y else x) = outcome ∧
      chosenRooms 20220429 false x y = true ∧ chosenRooms 20220430 false x y = true := by
  refine ⟨(!second && outcome), (second && outcome), ?_⟩
  decide +revert
--@ 2766 | 同一事实中，旧四种均过，新规则仅排双入A，B和C床数也独立检查 | true为进A，false为各自另选；不同可选集和设备是演示假设
theorem bedsJoint (x y : Bool) :
    chosenRooms 20220429 false x y = true ∧
    (chosenRooms 20220430 false x y = true ↔ ¬(x = true ∧ y = true)) := by decide +revert
--@ 2766 | 对任意固定候选集，4月29日与30日两次床数检查的可行集全同当且仅当不含双入A | 仅比较同一候选域内合规性，两期其余约束同值，允许候选集为空，不推概率和选定方案
theorem bedroomInvariant (candidate : Bool → Bool → Prop) :
    (∀ x y, candidate x y → chosenRooms 20220429 false x y = chosenRooms 20220430 false x y) ↔
      ¬ candidate true true := by
  constructor
  · intro h yes
    have absurd := h true true yes
    contradiction
  · intro excluded x y present
    cases x <;> cases y
    · rfl
    · rfl
    · rfl
    · exact False.elim (excluded present)
--@ 2766 | 若同是CMS界定的新建重建受影响卧室，上限本来就是二床，日期变化对任意床数无影响 | 只问数量，.320(B)(2)对面积、床距和净空另有要求
theorem rebuiltBeds (date beds : Nat) :
    bedLimit 20220429 true beds = bedLimit date true beds := by
  simp [bedLimit,maxBeds]

def originalCapacity (single double triple quad cap : Nat) :=
  single * min 1 cap + double * min 2 cap + triple * min 3 cap + quad * min 4 cap
--@ 2766 | Serenity Hill 报告的原房型依次1、2、5、5间，不改变每房原上限且只限每房两床时，原房留床上限从40到25 | 州备忘录项目NONE-23040210-AM第2页；15是受减密约束的床位，不推实际迁出、伤害或最终核床
theorem serenityCapacity :
    originalCapacity 1 2 5 5 (maxBeds 20220429 false) = 40 ∧
    originalCapacity 1 2 5 5 (maxBeds 20220430 false) = 25 ∧
    40 - originalCapacity 1 2 5 5 (maxBeds 20220430 false) = 15 := by decide

def legacyBedroom (date beds : Nat) (nursing : Bool) :=
  (decide (beds ≤ 4), !nursing || decide (date < 20220430 ∨ beds ≤ 2))
def restBedroom (n sideBySide : Nat) := decide (n ≤ 4 ∧ sideBySide ≤ 3)
--@ 2738 2766 2776 | 老院四床用建议语，护理级别2022界日受两床硬限；四级的.420四床另限并排三床，不同于.320 | .017(B)指1968年3月19日及以前建，排除书面例外，legacy首值建议次值仅新强制支，四级另取.420适用场景
theorem distinctBedRegimes :
    legacyBedroom 20220429 5 true = (false,true) ∧ legacyBedroom 20220430 3 true = (true,false) ∧
    bedLimit 20220429 false 5 = false ∧ restBedroom 4 3 = true ∧ restBedroom 4 4 = false := by decide

def waiverConsideration (hardship safe capacity compensation project writtenApproval documented : Bool) :=
  hardship && safe && capacity && (compensation || (project && writtenApproval)) && documented
def complianceRecord (beds : Nat) (demonstrated : Bool) :=
  (bedLimit 20220430 false beds, bedLimit 20220430 false beds || demonstrated)
--@ 2766 | 截止日未达两床时善意努力举证不改变床数，另案豁免的困难、安全、能力、补偿或认可项目、书证仍须分别判断 | 固定无自身过失且无法按期达标，第二输出仅证明要求，特殊项目含另获卫生厅认可及事先书面批准；依另核153.041(B)满足考量条件不等于已获豁免
theorem noAutomaticWaiver :
    complianceRecord 3 true = (false,true) ∧ complianceRecord 3 false = (false,false) ∧
    waiverConsideration true true true true false false true = true ∧
    waiverConsideration true true true false true false true = false ∧
    waiverConsideration true true true false true true true = true ∧
    waiverConsideration true false true true true true true = false ∧
    waiverConsideration true true true true true true false = false := by decide


def waiverScreen (built occupied30 total30 criteria : Nat) (applied approved : Bool) :=
  decide (built < 20220430 ∧ 0 < total30 ∧ 85*total30 ≤ 100*occupied30 ∧ 5 ≤ criteria ∧ criteria ≤ 8) &&
  applied && approved
def namedRoom (waiver : Bool) (beds : Nat) :=
  bedLimit 20261115 false beds || (waiver && decide (beds ≤ 4))
def pauseEntry (lost metAgain fresh approved hold : Bool) (present : Nat) :=
  lost && !(metAgain && fresh && approved) && !hold && decide (2 ≤ present)
--@ 2766 | 2026年5月22日通函专门路径，85%与八项中五项不替代批准；失格通知后满两人的房间暂停新增，不挡保留床位者返回 | 固定2026年11月旧楼、申请材料齐且指名房、无别项豁免；整数是固定分母三十日累计房日，lost表示已收到通知，非推定暂停
theorem approvedRoom :
    namedRoom (waiverScreen 20010101 510 600 5 true false) 3 = false ∧
    namedRoom (waiverScreen 20010101 510 600 5 true true) 4 = true ∧
    namedRoom (waiverScreen 20010101 509 600 8 true true) 3 = false ∧
    namedRoom (waiverScreen 20010101 510 600 4 true true) 3 = false ∧
    namedRoom (waiverScreen 20220430 510 600 8 true true) 3 = false ∧
    namedRoom true 5 = false ∧ pauseEntry true true true false false 2 = true ∧
    pauseEntry true true true true false 2 = false ∧ pauseEntry true false false false true 2 = false := by decide
--@ 2766 | 同一三室在通函路径下检验，若存在共同候选双入A，恢复原四种安排只取决于A是否有效获准四床 | 固定已审核各房许可、不套用到2022当日，仅论床数，不把改变房型后的占用率当不变量推定
theorem approvedJoint (a b c x y : Bool) :
    (namedRoom a (1+x.toNat+y.toNat) && namedRoom b (1+(!x).toNat) && namedRoom c (1+(!y).toNat)) =
      (a || !(x && y)) := by decide +revert


def ibException (level3Upgrade allBuilt hospital : Bool) (lastInpatient : Nat) :=
  level3Upgrade && allBuilt || hospital && decide (19880401 ≤ lastInpatient)
def prebuild (needs determination plan office filed : Bool) :=
  (!needs || determination) && plan && office && filed
def otherConversion (specific compliant law : Bool) := specific && compliant && law
def hospitalSpace (distinct contiguous barrier through : Bool) := distinct && contiguous && barrier && !through
--@ 2738 2753 2755 2756 2757 2758 | 医院原持照住院单元1988年4月1日边界仅免IB，不免两处批图、申请和院区隔离；异类建筑改设仍须特批且合规 | lastInpatient为最后运营日，未运营取0，第三类升级须所有部分原系长护，law含适用州地要求，按另列两种改设情形
theorem conversionScope :
    ibException false false true 19880331 = false ∧ ibException false false true 19880401 = true ∧
    ibException true false false 0 = false ∧ prebuild false false true false true = false ∧
    prebuild false false true true true = true ∧ prebuild true false true true true = false ∧
    otherConversion true false true = false ∧ otherConversion false true true = false ∧
    otherConversion true true false = false ∧ hospitalSpace true true true true = false ∧
    hospitalSpace true false true false = false := by decide

def groundsCare (site noNuisance separate walkLevel gradient : Bool) (width : Nat) :=
  site && noNuisance && separate && walkLevel && gradient && decide (4 ≤ width)
def parkingCare (beds stalls marked outdoor parking : Nat) :=
  (decide (beds ≤ 4*stalls ∧ 2 ≤ marked ∧ marked ≤ stalls), decide (25*beds + parking ≤ outdoor))
--@ 2759 2760 2761 2762 2763 | 获批场地须避滋扰，人车分道，公共步道无障碍四尺，车位比例与残障专位并行，户外面积扣停车场 | 床数为许可数，专位近门、标识和521均合，步道含停车至主门连续连接，另足地方区划
theorem accessibleAcreage :
    groundsCare true false true true true 5 = false ∧ groundsCare true true false true true 5 = false ∧
    groundsCare true true true true true 3 = false ∧ groundsCare true true true true true 4 = true ∧
    parkingCare 8 2 1 300 100 = (false,true) ∧ parkingCare 8 2 2 299 100 = (true,false) ∧
    parkingCare 9 2 2 325 100 = (false,true) := by decide

def unitBeds (level beds : Nat) (oneFloor : Bool) :=
  oneFloor && decide (beds ≤ if level ≤ 2 then 41 else 60)
def hospitalTotal (beds : Nat) := decide (20 ≤ beds ∧ beds ≤ 41)
--@ 2764 2774 2776 | 三级与四级单元的60床同上限和单层要求不同于一二级41，医院附设另有限整院20至41 | 层级输入1至4，HB项仅限其长护机构床总数，单元与机构总量分开
theorem floorsAndBeds :
    unitBeds 2 42 true = false ∧ unitBeds 3 60 true = true ∧ unitBeds 4 60 true = true ∧
    unitBeds 4 61 true = false ∧ unitBeds 4 60 false = false ∧
    unitBeds 2 19 true = true ∧ hospitalTotal 19 = false ∧ hospitalTotal 41 = true := by decide

def stationTravel (four privateRooms : Bool) (feet : Nat) := decide (feet ≤ if four || privateRooms then 150 else 100)
def isolation (singles available near exclusive separateBath : Bool) := singles || (available && near && exclusive && separateBath)
--@ 2767 2768 2777 2778 | 混合房型须备单独隔离房和独立卫浴；护士站与四级值班站距离检查不同，全部私室才可同用150尺 | 固定私室均单人、至少一个多人房时非全私室，距离取最远房门，特殊房不可直达另一卧室，未混同重症用途
theorem attendants (feet : Nat) :
    ((stationTravel true false feet = true ∧ stationTravel false false feet = false) ↔
      100 < feet ∧ feet ≤ 150) ∧ stationTravel false true feet = stationTravel true false feet ∧
    isolation true false false false false = true ∧ isolation false true true true false = false ∧
    isolation false true true false true = false := by
  simp [stationTravel,isolation]
  omega

def dispensing (levelIV central closet walkLocked cleanDirty adjacent narcotics cooled : Bool) :=
  central && adjacent && narcotics && cooled && (if levelIV then closet else walkLocked && cleanDirty)
--@ 2765 2769 2775 2779 | 四级中央药柜不等于一至三级上锁步入室及净污间，二者均需邻站、危险药另锁、专用冰箱 | 固定其他支持设施齐备，独立检中央列项与具体配备，不排除其他条要求净污分流
theorem medicineAccess :
    dispensing true true true false false true true true = true ∧
    dispensing false true true false false true true true = false ∧
    dispensing false true false true true true true true = true ∧
    dispensing true false true false false true true true = false ∧
    dispensing true true true false false true false true = false ∧
    dispensing false true true true true false true true = false := by decide

def commonBath (iv tub : Bool) (residents fixtures : Nat) :=
  (iv || tub) && decide (residents ≤ 15 * fixtures)
def commonRoom (outside : Bool) (beds area : Nat) := outside && decide (9*beds ≤ area)
--@ 2770 2780 2771 2781 | 两类日间室均按单元授权床九平方尺且直接朝外，沐浴按实际住户十五人一位，四级单元无需独立浴缸 | 仅考通常专属级别长护设施，tub含合格独立浴缸且看全设施，另足无障碍与温控
theorem residentDenominator :
    commonRoom true 16 135 = false ∧ commonRoom true 16 144 = true ∧ commonRoom false 16 144 = false ∧
    commonBath true false 15 1 = true ∧ commonBath false false 15 1 = false ∧
    commonBath false true 15 1 = true ∧ commonBath true true 16 1 = false := by decide

def smaller (hb singleOnly approval : Bool) (rooms : Nat) :=
  approval && (hb || (singleOnly && decide (rooms ≤ 20)))
def supply (four waiver perUnit perFloor : Bool) (storage : Nat) :=
  perUnit && perFloor && (decide (50 ≤ storage) || (!four && waiver))
def utilities (waiver separate doors : Bool) (minArea minWidth : Nat) :=
  separate && doors && (waiver || decide (70 ≤ minArea ∧ 6 ≤ minWidth))
--@ 2772 2773 2782 | .380和.390对小型全单间或医院附设的缩尺须获批，不消除净污分门；.480没有同款缩尺 | 固定每单元房数一致，批准分别覆盖所验尺寸，清洁间每层和每单元另查，储物面积与净污间面积不相抵
theorem smallUnits :
    smaller false true true 20 = true ∧ smaller false true true 21 = false ∧ smaller true false false 21 = false ∧
    supply false true true true 49 = true ∧ supply true true true true 49 = false ∧
    supply true false true false 50 = false ∧ utilities true false true 68 6 = false ∧
    utilities false true true 70 5 = false ∧ utilities false true true 70 6 = true := by decide

def buildingQuota (beds storage activity dining : Nat) (staffDining : Bool) :=
  (decide (10*beds ≤ storage), decide (8*beds ≤ activity), decide (10*beds ≤ dining) && staffDining)
def beauty (salon : Bool) (area : Nat) := !salon || decide (120 ≤ area)
--@ 2783 2784 2790 | 全院一般储藏、活动、用餐按全部授权床数分别十、八、十尺，员工餐室必备，美容室选设后另限 | 平方英尺，固定附属衣柜和沙龙设备已足，不取未入住床折扣
theorem programSpace :
    buildingQuota 20 199 160 200 true = (false,true,true) ∧ buildingQuota 20 200 159 200 true = (true,false,true) ∧
    buildingQuota 20 200 160 200 false = (true,true,false) ∧ beauty false 0 = true ∧ beauty true 119 = false := by decide

def clinicalRooms (level area width : Nat) (therapy outpatient entrance toilets lockers : Bool) :=
  decide (10 ≤ width) &&
    if therapy then decide (level ≤ 2 ∧ 200 ≤ area) && (!outpatient || (entrance && toilets && lockers))
    else decide (level ≤ 3 ∧ 125 ≤ area)
def offices (freeIV : Bool) (admin chief : Nat) := decide (80 ≤ admin) && (freeIV || decide (80 ≤ chief))
--@ 2785 2786 2787 | 三级治疗室125尺不能替代一二级物疗200尺；门诊另需无障碍直达、独立厕所及更衣柜；独立四级例外限护士主任办公室 | 仅评估治疗室必设一至三级和物疗室许可级别，宽为最短边，门诊其他设施与额外面积均足
theorem clinicalFloor :
    clinicalRooms 3 125 10 false false false false false = true ∧
    clinicalRooms 3 200 10 true false false false false = false ∧
    clinicalRooms 2 200 10 true true true false true = false ∧
    clinicalRooms 2 200 10 true true true true true = true ∧
    offices true 80 0 = true ∧ offices false 80 79 = false ∧ offices true 79 80 = false := by decide

def servicePaths (accessible visitorKitchen direct dirty mobile : Bool) (width : Nat) :=
  (accessible && !visitorKitchen && !direct, !dirty && decide ((if mobile then 60 else 42) ≤ width))
def dietary (hb shared kitchen separateStorage eachFloor eachUnit : Bool) :=
  (((hb && shared) || (kitchen && separateStorage)), eachFloor && (!hb || eachUnit))
--@ 2783 2788 2789 2791 | 厨厕禁访客、不得直通备餐，污餐车不经备餐，移动设备走道60寸；医院共享免分设中央厨房及食品库，单元补餐仍须设 | 至少一无障碍公共厕，普通走道42，厨房无论共享仍合标准，区分每层和每单元
theorem kitchenAccess :
    servicePaths true true false false true 60 = (false,true) ∧
    servicePaths true false true false false 42 = (false,true) ∧
    servicePaths true false false true true 60 = (true,false) ∧
    servicePaths true false false false true 59 = (true,false) ∧
    dietary true true false false true false = (true,false) ∧ dietary false true false false true false = (false,true) := by decide

def laundry (full shared washer adjacent : Bool) (area : Nat) :=
  shared || (if full then adjacent else washer && decide (70 ≤ area))
def pantry (shared : Bool) (area : Nat) := shared || decide (150 ≤ area)
--@ 2792 2783 | 附设机构洗衣与膳食共享分别查，普通非全洗仍需七十尺含设备，全部自洗污布间相邻 | shared各为合格医院共享，首项只取是否须分设中央洗衣及所列附属要求，不排除独立布草义务；无另获缩尺
theorem sharedLaundry :
    laundry false true false false 0 = true ∧ pantry false 149 = false ∧
    laundry false false true false 69 = false ∧ laundry false false true false 70 = true ∧
    laundry true false true false 70 = false ∧ pantry true 0 = true := by decide


def corridorWidth (existingHB : Bool) (feet : Nat) := decide ((if existingHB then 4 else 8) ≤ feet)
def rampCare (outside rail nonSlip : Bool) (feet percent : Nat) :=
  rail && nonSlip && decide (percent ≤ 8) && if outside then decide (4 ≤ feet) else corridorWidth false feet
def stairsCare (safe rail rounded : Bool) (riser : Nat) := (safe && rail && rounded, decide (riser ≤ 7))
--@ 2793 2794 2795 | 普通居住区室内坡道沿走廊八尺，附设原走廊保留不直接扩张，外坡四尺，坡度至多8%；梯级七寸为可行时建议 | 路宽英尺踏高英寸，固定扶手两侧满足转引项，楼梯倒斜等另足，七寸建议在可行前提
theorem linkedRoutes :
    corridorWidth true 4 = true ∧ corridorWidth false 4 = false ∧
    rampCare false true true 4 8 = false ∧ rampCare true true true 4 8 = true ∧
    rampCare false true true 8 9 = false ∧ stairsCare true true true 8 = (true,false) ∧
    stairsCare true false true 7 = (false,true) := by decide

def openings (toilet inward pivots release lockFree : Bool) (halves : Nat) :=
  lockFree && decide ((if toilet then 64 else 83) ≤ halves) && (!(toilet && inward) || (pivots && release))
def glazed (operable exception guard : Bool) (area glass sill mesh : Nat) :=
  (operable || exception) && (!operable || decide (16 ≤ mesh)) && (guard || decide (30 ≤ sill)) &&
    decide (area ≤ 10*glass)
--@ 2796 2797 | 厕所摆门内开另须枢轴与手动解锁，其他居民摆门净宽41.5寸；卧室窗低于30寸须防护，可开启窗须十六目 | 门以半英寸，不含出口楼梯、滑门、厨房；lockFree含两侧免钥匙工具，空调例外须已获认可，glass按整房面积
theorem residentialAccess :
    openings false false false false true 82 = false ∧ openings false false false false true 83 = true ∧
    openings true true true false true 64 = false ∧ openings true true true true true 64 = true ∧
    glazed true false false 100 10 30 16 = true ∧ glazed true false false 100 10 29 16 = false ∧
    glazed false true true 101 10 29 0 = false ∧ glazed true true true 100 10 30 15 = false := by decide

def residentBathFinish (carpet impervious : Bool) (wall ceiling : Nat) :=
  !carpet && impervious && decide (72 ≤ wall ∧ 8 ≤ ceiling)
def dryFloor (carpet full : Bool) := !carpet || full
--@ 2798 2799 2800 | 居民浴室属湿区禁地毯，地面不渗、墙不渗延伸72英寸及顶高八尺并行；干区若铺须满铺 | 对普通居民使用浴室与另一普通干区分别测试，不移植专用淋浴墙要求
theorem wallAndFloor :
    residentBathFinish false true 72 8 = true ∧ residentBathFinish true true 72 8 = false ∧
    residentBathFinish false true 71 8 = false ∧ residentBathFinish false true 72 7 = false ∧
    dryFloor false false = true ∧ dryFloor true false = false := by decide

def seasonCare (newProject manual auto : Bool) (winter summer : Nat) :=
  (manual || auto) && decide (75 ≤ winter) && (!newProject || decide (summer ≤ 75))
def bathExhaust (mechanical separate : Bool) (changes : Nat) := mechanical && separate && decide (10 ≤ changes)
--@ 2801 2802 | 冬季供暖设计下限75度，夏季设计上限75度限公布后获批新建重大改造影响区，浴厕机械排气每时十换且独立 | 华氏，控温手动或逐房自动，独立指出口不连其他管系，非以自然通风代替，不推实测刚好75
theorem coolingScope :
    seasonCare false true false 75 76 = true ∧ seasonCare true true false 75 76 = false ∧
    seasonCare true false true 74 75 = false ∧ seasonCare true false true 75 75 = true ∧
    bathExhaust false true 12 = false ∧ bathExhaust true false 10 = false ∧ bathExhaust true true 10 = true := by decide

def utilitySupply (approvedWater municipalAvailable connected independent : Bool) (psi : Nat) :=
  (approvedWater && decide (15 ≤ psi), if municipalAvailable then connected else independent)
--@ 2803 2804 | 供水源批准且峰期最远点至少15磅，污水有市政必接，无市政才走自建获批；一条独立失效不改变另一条检查 | 仅各自前件，备案审批不取代容量，非推定市政用水和排污可得性相同
theorem serviceAvailability :
    utilitySupply true true false true 15 = (true,false) ∧ utilitySupply true false false true 15 = (true,true) ∧
    utilitySupply true true true false 14 = (false,true) ∧ utilitySupply false false false true 15 = (false,true) := by decide
--@ 2754 2803 2804 | 假定独立污水条被宣无效，错误整章取消检查会漏掉仍有效供水条中的全部水压不达标 | 固定供水源批准，其他供水条件满足，假设法院只宣告另一条无效
theorem serviceSeverability (psi : Nat) (voidSewer : Bool) :
    ((utilitySupply true false false true psi).1 = false ∧
     (voidSewer || (utilitySupply true false false true psi).1) = true) ↔
    voidSewer = true ∧ psi < 15 := by
  cases voidSewer <;> simp [utilitySupply] <;> omega

def elevators (notStreet ancillary : Bool) (capacity total hospital : Nat) :=
  (!(notStreet || ancillary || decide (82 < capacity)) || decide (1 ≤ hospital ∧ hospital ≤ total)) &&
    decide (82 < capacity → 2 ≤ total)
def emergencyLift (has powered : Bool) := !has || powered
--@ 2805 2810 | 非街面住人或单层院地下辅助服务需医院型梯，街面以上容量超82需两梯，紧急电路清单另列一梯 | ancillary仅指单层地下项，固定已有梯，非断言两梯均须应急供电
theorem liftTriggers :
    elevators false true 0 0 0 = false ∧ elevators true false 82 1 1 = true ∧ elevators true false 83 1 1 = false ∧
    elevators true false 83 2 1 = true ∧ elevators true false 83 2 0 = false ∧ emergencyLift true false = false := by decide

def coolingStock (beds cold frozen : Nat) (perishable ice : Int) :=
  decide (3*beds ≤ cold ∧ beds ≤ frozen ∧ perishable ≤ 45 ∧ ice ≤ -10)
def reservePower (electric independent powered : Bool) (factor seconds : Nat) :=
  (!electric || independent || powered) && decide (80 ≤ factor ∧ seconds ≤ 10)
--@ 2806 2810 | 冷藏冷冻按授权床分别需1.5与0.5立方英尺，冻温负十度上限；双独立馈线仅影响纯电供暖应急分支 | 输入容量每单位半立方英尺，华氏，固定冷藏冷冻应急接线合格，独立指两条各自来源，功率因数百分数
theorem reserveAndStorage :
    coolingStock 20 60 20 45 (-10) = true ∧ coolingStock 20 60 20 45 (-9) = false ∧
    coolingStock 20 59 21 45 (-11) = false ∧ reservePower true false false 80 10 = false ∧
    reservePower true true false 80 10 = true ∧ reservePower true true true 80 11 = false := by decide

def roomLighting (uniform exterior control easy overhead : Bool) (toiletW toiletH readingH : Nat) :=
  (uniform && exterior, control && decide (15 ≤ toiletW ∧ 12 ≤ toiletH), easy && overhead && decide (64 ≤ readingH))
--@ 2807 2808 2809 | 室内均匀与室外照明并查，住户厕所夜灯15瓦离地12寸且控点合格，床头壁灯64寸并可卧姿操作 | 固定壁装阅读灯，床正上，夜灯开关位于房门或护士站，其他最低照度另足
theorem lightingTypes :
    roomLighting true false true true true 15 12 64 = (false,true,true) ∧
    roomLighting true true true true true 14 12 64 = (true,false,true) ∧
    roomLighting true true true false true 15 12 64 = (true,true,false) ∧
    roomLighting true true true true true 15 12 63 = (true,true,false) := by decide

def bedroomWiring (beds duplex emergency : Nat) (otherWall : Bool) :=
  (otherWall && decide (beds ≤ duplex), decide (beds ≤ emergency))
def patientCall (reachable corridor station radio ul connected : Bool) :=
  reachable && corridor && station && (!radio || ul) && !connected
--@ 2810 2811 2812 | 每床普通与应急双联插座不免异墙附加插座；附设院无线呼叫须UL1069、双处显示、厕淋地面可及，禁例行接院网 | 紧急双联取普通双联的子集，异墙另处；固定各处均有应急呼叫且接应急电路，connected指常规连接
theorem bedsidePower :
    bedroomWiring 2 2 2 false = (false,true) ∧ bedroomWiring 2 2 1 true = (true,false) ∧
    patientCall true true true true true false = true ∧ patientCall true true true true false false = false ∧
    patientCall true true true false false true = false ∧ patientCall false true true false false false = false := by decide


def dementiaProgram (level : Nat) (advertises image direct activity supervisor : Bool) :=
  let covered := decide (1 ≤ level ∧ level ≤ 3)
  (covered && (advertises || image), covered && (direct || activity || supervisor))
def orientationD (gap hours : Nat) (priorCert interactive passed : Bool) :=
  (decide (gap < 24) && priorCert) || (decide (8 ≤ hours) && interactive && passed)
def ongoingD (initialThisYear : Bool) (hours : Nat) := initialThisYear || decide (4 ≤ hours)
--@ 2743 2744 2745 2746 | 失智培训不只适用专护单元；外院换职须前证且连续断工未满24月或重训，八小时仍须互动和通过考核，同年可免另四小时 | 固定照护人员；先证包括他院培训及通过证明，初训在结束带教前，其他培训另足，image为专护暗示
theorem priorTraining :
    dementiaProgram 3 false false true false false = (false,true) ∧
    dementiaProgram 2 false true false false true = (true,true) ∧
    dementiaProgram 4 true true true true true = (false,false) ∧
    orientationD 23 0 true false false = true ∧ orientationD 24 0 true false false = false ∧
    orientationD 23 8 false true false = false ∧ orientationD 24 8 true false true = false ∧
    orientationD 24 8 true true true = true ∧ ongoingD true 0 = true ∧ ongoingD false 3 = false := by decide

def consultation (certified therapist : Bool) := !certified || !therapist
def narrowConsult (certified therapist : Bool) := !certified && !therapist
--@ 2747 | 主任已符(A)后按(C)两个否定项以或连接，误作双缺才会诊，漏判恰在认可认证和合资格职业治疗师身份仅有其一 | 按字面读法，therapist不含助理，认证包含两种指定证书；不主张机构曾错译，未判能否自我咨询
theorem consultDifference (certified therapist : Bool) :
    (consultation certified therapist = true ∧ narrowConsult certified therapist = false) ↔
      certified ≠ therapist := by decide +revert

def activityHead (experience fullYear : Nat) (assistant cert ot simultaneous entire : Bool) :=
  (assistant || cert || ot || decide (2 ≤ experience ∧ 1 ≤ fullYear), !simultaneous || entire, consultation cert ot)
def withinUnit (hours scheduled : Nat) (space fullUnit homelike : Bool) :=
  (space && fullUnit && decide (8 ≤ hours ∧ 6 ≤ scheduled ∧ scheduled ≤ hours), homelike)
--@ 2747 2748 2750 | 专护涵盖整个护理单元仍不等于涵盖全院，只有后者可兼主任；活动每日八小时内含六小时排定且空间在单元内，居家气氛为鼓励 | 固定适格活动专业人员，经验为五年内且全职在医疗场所住民活动，按某日核，不以周均替代；.029只引可定位首段
theorem wholeUnitNotFacility :
    activityHead 2 1 false false false true false = (true,false,true) ∧
    activityHead 0 0 true false false true true = (true,true,true) ∧
    activityHead 0 0 false true false false false = (true,true,true) ∧
    activityHead 0 0 false false true false false = (true,true,true) ∧
    withinUnit 8 6 true true false = (true,false) ∧ withinUnit 8 5 true true true = (false,true) ∧
    withinUnit 8 6 true false true = (false,true) ∧ withinUnit 7 7 true true true = (false,true) := by decide

def currentNotice (publicClaim marchAnnual changed complete waived details : Bool) :=
  (publicClaim && (!marchAnnual || !complete || (waived && !details)), publicClaim && changed && !marchAnnual)
--@ 2749 2744 | 对外暗示专护的合规院所，假定披露形式内容齐备，若仅在资料变更才年度更新，漏检恰在未变且未按年办理 | 固定进入年度阶段，3月1日，complete含全页可见；.024至.029豁免须逐项列示，不用旧库首年日期推现行
theorem renewalNotChange (image annual changed : Bool) :
    (currentNotice (dementiaProgram 2 false image false false false).1 annual changed true true true =
      (true,false) ↔ image = true ∧ annual = false ∧ changed = false) ∧
    currentNotice true true false true true false = (true,false) := by decide +revert

def management (level units : Nat) :=
  (decide (level = 1 ∨ (level = 2 ∧ 1 < units) ∨ (3 ≤ level ∧ 2 < units)),
   decide ((level = 2 ∧ units = 1) ∨ (3 ≤ level ∧ units < 2)))
--@ 2723 | 全职与按需工时两款的字面分类在三四级恰好两单元时都不触发 | 只取.002(B)(1)(2)正单元单级设施，两类之外仍须指定合格管理人，新版其他在岗与执照条件另足，非免职主张
theorem twoUnits (level units : Nat) (lo : 1 ≤ level) (hi : level ≤ 4) (hu : 1 ≤ units) :
    management level units = (false,false) ↔ (level = 3 ∨ level = 4) ∧ units = 2 := by
  simp [management]
  omega

def residentGovernance (diagnostic nursing disaster director vacation : Bool) (supervision : Nat) :=
  (diagnostic && nursing && disaster, director && decide (4 ≤ supervision), vacation)
def reviewSample (all sample stays services : Bool) := (all || sample) && stays && services
--@ 2725 2726 2728 2735 | 二级院诊断护理应灾政策、医疗主管、每月四小时监督及休假期全天值班并行；利用审查可抽样也要审住期和专业服务 | 固定四小时由医疗主管本人到院，其他清单项齐，vacation为假期七天全天合格值班，不取旧版委员会构成
theorem governanceSample :
    residentGovernance true false true true true 4 = (false,true,true) ∧
    residentGovernance true true true true false 4 = (true,true,false) ∧
    residentGovernance true true true true true 3 = (true,false,true) ∧
    reviewSample false true true true = true ∧ reviewSample true false false true = false := by decide

def dentalRecord (aware resident guardian chart : Bool) := aware && (resident || guardian) && chart
def pharmacyChoice (exclusiveContract labeled dispensed : Bool) := (!exclusiveContract, labeled && dispensed)
def clinicalRecords (legal resident guardian temporary volunteers : Bool) :=
  (legal || resident || guardian, temporary && volunteers)
--@ 2727 2729 2734 | 牙科须主诊知悉且本人或监护同意并入记录；药房选择受配发标签限制且院方不得独家；病历提供与临时和志愿者培训另查 | 固定适格主体，病历仅其他提供者的法定或授权路径，培训含胜任审查，另足隐私法规
theorem consentRoutes :
    dentalRecord true false true true = true ∧ dentalRecord false true true true = false ∧
    dentalRecord true true false false = false ∧ pharmacyChoice true true true = (false,true) ∧
    pharmacyChoice false false true = (true,false) ∧ clinicalRecords false false true true false = (true,false) ∧
    clinicalRecords false false false true true = (false,true) := by decide

def socialCare (staff written integrated rehabPolicy arranged : Bool) :=
  ((staff || written) && integrated, rehabPolicy, arranged)
def accessActivities (disability language group individual independent privacy dignity : Bool) :=
  (disability && language && group && individual && independent, privacy && dignity)
--@ 2731 2732 2733 2736 | 三级康复书面政策义务与按需安排建议分列，社服可书约外给但须整合；活动照顾残障和非英语母语需求不取代隐私尊严 | 固定需要康复的非专门儿童院，社服承接者适格，活动含团体、个人、自主，隐私指合理程度
theorem socialRights :
    socialCare false true true true false = (true,true,false) ∧ socialCare false true false true true = (false,true,true) ∧
    socialCare true false true false true = (true,false,true) ∧
    accessActivities false true true true true true true = (false,true) ∧
    accessActivities true false true true true true true = (false,true) ∧
    accessActivities true true true true true false true = (true,false) := by decide

def supported (newResident prompt joint mental described : Bool) (day : Nat) :=
  prompt && joint && mental && described && (!newResident || decide (day ≤ 14))
def schoolPlan (eligible atEntry approved integrated activities : Bool) :=
  (!eligible || atEntry) && approved && integrated && activities
--@ 2740 2742 | 儿童专院学龄者入住即获参与机会且教育融入照护；四级支持计划新住户两周内仍须尽快并共同制定，既住者取尽快 | 分别处理两类不同机构的入住服务时点，教育批准机关按当版，支持方另完成全部会商且含精神健康计划需求
theorem entryTiming :
    schoolPlan true false true true true = false ∧ schoolPlan true true true false true = false ∧
    schoolPlan true true true true true = true ∧ supported true true true true true 14 = true ∧
    supported true true true true true 15 = false ∧ supported false true true true true 15 = true ∧
    supported true false true true true 12 = false ∧ supported true true false true true 14 = false := by decide

def ancillary (serviceWritten equipmentWritten : Bool) := (serviceWritten, equipmentWritten)
def refuse (mechanical rodent leak fire watertight lids : Bool) :=
  mechanical || (rodent && leak && fire && watertight && lids)
--@ 2737 2739 2789 | 医院附设膳食与取得设备分别凭书面安排，共享中央厨房不豁免就地未机械处理垃圾容器要求 | 固定已实际共享服务，设备另行取得，普通垃圾排除医疗废物，mech只排该容器款，卫生不吸水另足
theorem dietarySharing :
    ancillary true false = (true,false) ∧ ancillary false true = (false,true) ∧
    dietary true (ancillary true false).1 false false true true = (true,true) ∧
    refuse false true true true true false = false ∧ refuse false false true true true true = false ∧
    refuse false true true true true true = true := by decide

def footClearance (single : Bool) (inches : Nat) :=
  let base := decide (48 ≤ inches)
  let targeted := decide ((if single then 36 else 48) ≤ inches)
  (base && targeted, targeted)
--@ 2766 | 新建重建受影响房间足端通道同时累积(A)(4)与(B)(2)(a)或仅取后款，差别恰在单间36至不足48英寸 | 2022年4月30日以后，固定一至三级非附设，双人间两款同四英尺；不认定取代、禁止三尺或许可豁免
theorem footOverlap (single : Bool) (inch : Nat) :
    footClearance single inch = (false,true) ↔ single = true ∧ 36 ≤ inch ∧ inch < 48 := by
  cases single <;> simp [footClearance] <;> omega

def affectedArea (old single : Bool) (net : Nat) :=
  decide ((if single then if old then 110 else 125 else 216) ≤ net)
--@ 2738 2766 | 两组新建重建受影响房间的面积检查在双人间一致，单间110至不足125平方英尺才有差别 | 只比.017(B)(3)(b)与.320(B)(2)的净面积文字门槛，不将二者假定同时适用，双人间每床108
theorem oldConstructionArea (single : Bool) (net : Nat) :
    (affectedArea true single net = true ∧ affectedArea false single net = false) ↔
      single = true ∧ 110 ≤ net ∧ net < 125 := by
  cases single <;> simp [affectedArea] <;> omega
end MA.Sanitation56.Sanitation
#print axioms MA.Sanitation56.Sanitation.prospectiveOccupancy
#print axioms MA.Sanitation56.Sanitation.scopeCounterexample
#print axioms MA.Sanitation56.Sanitation.grounds
#print axioms MA.Sanitation56.Sanitation.mobileHomes
#print axioms MA.Sanitation56.Sanitation.lightOpenings
#print axioms MA.Sanitation56.Sanitation.bedConditions
#print axioms MA.Sanitation56.Sanitation.familyPrivacy
#print axioms MA.Sanitation56.Sanitation.linenSeparately
#print axioms MA.Sanitation56.Sanitation.exitWindows
#print axioms MA.Sanitation56.Sanitation.kitchenGates
#print axioms MA.Sanitation56.Sanitation.dishStandards
#print axioms MA.Sanitation56.Sanitation.capacityAdvice
#print axioms MA.Sanitation56.Sanitation.foodSafeguards
#print axioms MA.Sanitation56.Sanitation.foodWarnings
#print axioms MA.Sanitation56.Sanitation.insectScreens
#print axioms MA.Sanitation56.Sanitation.flushException
#print axioms MA.Sanitation56.Sanitation.drinkingSchedule
#print axioms MA.Sanitation56.Sanitation.fieldWater
#print axioms MA.Sanitation56.Sanitation.washingCapacity
#print axioms MA.Sanitation56.Sanitation.washMisclassification
#print axioms MA.Sanitation56.Sanitation.bathroomUse
#print axioms MA.Sanitation56.Sanitation.fewerUsers
#print axioms MA.Sanitation56.Sanitation.locationDistances
#print axioms MA.Sanitation56.Sanitation.drainageRoutes
#print axioms MA.Sanitation56.Sanitation.rubbishDistinction
#print axioms MA.Sanitation56.Sanitation.seasonalHeating
#print axioms MA.Sanitation56.Sanitation.hazardsOverlap
#print axioms MA.Sanitation56.Sanitation.equipmentAccess
#print axioms MA.Sanitation56.Sanitation.campLead
#print axioms MA.Sanitation56.Sanitation.revocationGrounds
#print axioms MA.Sanitation56.Sanitation.renewalWithoutAdvanceInspection
#print axioms MA.Sanitation56.Sanitation.oversightClocks
#print axioms MA.Sanitation56.Sanitation.enforcementOptions
#print axioms MA.Sanitation56.Sanitation.serviceMismatch
#print axioms MA.Sanitation56.Sanitation.timingSeparation
#print axioms MA.Sanitation56.Sanitation.exactDelayWindow
#print axioms MA.Sanitation56.Sanitation.sustainedBlocks
#print axioms MA.Sanitation56.Sanitation.hearingPeriods
#print axioms MA.Sanitation56.Sanitation.hearingFiles
#print axioms MA.Sanitation56.Sanitation.variations
#print axioms MA.Sanitation56.Sanitation.remainingRules
#print axioms MA.Sanitation56.Sanitation.childPenalties
#print axioms MA.Sanitation56.Sanitation.reviewAuthority
#print axioms MA.Sanitation56.Sanitation.advertisement
#print axioms MA.Sanitation56.Sanitation.summerExemption
#print axioms MA.Sanitation56.Sanitation.counselorClearance
#print axioms MA.Sanitation56.Sanitation.childProtection
#print axioms MA.Sanitation56.Sanitation.ageAndExperience
#print axioms MA.Sanitation56.Sanitation.distinctRatios
#print axioms MA.Sanitation56.Sanitation.unitJoint
#print axioms MA.Sanitation56.Sanitation.unitProjection
#print axioms MA.Sanitation56.Sanitation.directorAbsence
#print axioms MA.Sanitation56.Sanitation.poolside
#print axioms MA.Sanitation56.Sanitation.fileAccess
#print axioms MA.Sanitation56.Sanitation.healthExemptions
#print axioms MA.Sanitation56.Sanitation.errorWithoutHarm
#print axioms MA.Sanitation56.Sanitation.recipients
#print axioms MA.Sanitation56.Sanitation.medicalProgram
#print axioms MA.Sanitation56.Sanitation.campHygiene
#print axioms MA.Sanitation56.Sanitation.campSubstances
#print axioms MA.Sanitation56.Sanitation.pickupAuthority
#print axioms MA.Sanitation56.Sanitation.noCoercion
#print axioms MA.Sanitation56.Sanitation.activityStorage
#print axioms MA.Sanitation56.Sanitation.poolException
#print axioms MA.Sanitation56.Sanitation.beachRules
#print axioms MA.Sanitation56.Sanitation.activityProgram
#print axioms MA.Sanitation56.Sanitation.preparedness
#print axioms MA.Sanitation56.Sanitation.beforeDeparture
#print axioms MA.Sanitation56.Sanitation.fireCompliance
#print axioms MA.Sanitation56.Sanitation.tentBoundary
#print axioms MA.Sanitation56.Sanitation.safeTransport
#print axioms MA.Sanitation56.Sanitation.transportReadings
#print axioms MA.Sanitation56.Sanitation.waterPartition
#print axioms MA.Sanitation56.Sanitation.fixtures
#print axioms MA.Sanitation56.Sanitation.campMenu
#print axioms MA.Sanitation56.Sanitation.diets
#print axioms MA.Sanitation56.Sanitation.collectionRoutes
#print axioms MA.Sanitation56.Sanitation.firstSubstitution
#print axioms MA.Sanitation56.Sanitation.oneThirdGap
#print axioms MA.Sanitation56.Sanitation.sinkAlternatives
#print axioms MA.Sanitation56.Sanitation.fixtureDifference
#print axioms MA.Sanitation56.Sanitation.disabilityNeeds
#print axioms MA.Sanitation56.Sanitation.vacantBuilding
#print axioms MA.Sanitation56.Sanitation.dayStructures
#print axioms MA.Sanitation56.Sanitation.safePaths
#print axioms MA.Sanitation56.Sanitation.mobilityFloor
#print axioms MA.Sanitation56.Sanitation.residentialPrivacy
#print axioms MA.Sanitation56.Sanitation.vacationHistory
#print axioms MA.Sanitation56.Sanitation.unsignedTenant
#print axioms MA.Sanitation56.Sanitation.closingPaths
#print axioms MA.Sanitation56.Sanitation.enforcementCalendar
#print axioms MA.Sanitation56.Sanitation.leadHearings
#print axioms MA.Sanitation56.Sanitation.otherProvision
#print axioms MA.Sanitation56.Sanitation.reporting
#print axioms MA.Sanitation56.Sanitation.screeningObligations
#print axioms MA.Sanitation56.Sanitation.inspectionPriority
#print axioms MA.Sanitation56.Sanitation.saleUnits
#print axioms MA.Sanitation56.Sanitation.enforcementSplit
#print axioms MA.Sanitation56.Sanitation.primaFacie
#print axioms MA.Sanitation56.Sanitation.orderReport
#print axioms MA.Sanitation56.Sanitation.postRecords
#print axioms MA.Sanitation56.Sanitation.dustCutoff
#print axioms MA.Sanitation56.Sanitation.surfaceExceptions
#print axioms MA.Sanitation56.Sanitation.assessmentTwice
#print axioms MA.Sanitation56.Sanitation.workNotice
#print axioms MA.Sanitation56.Sanitation.oversight
#print axioms MA.Sanitation56.Sanitation.audioScope
#print axioms MA.Sanitation56.Sanitation.mixedOnly
#print axioms MA.Sanitation56.Sanitation.allFourProjections
#print axioms MA.Sanitation56.Sanitation.bothInOne
#print axioms MA.Sanitation56.Sanitation.enoughDevices
#print axioms MA.Sanitation56.Sanitation.walkAndRecord
#print axioms MA.Sanitation56.Sanitation.designCapacity
#print axioms MA.Sanitation56.Sanitation.supervision
#print axioms MA.Sanitation56.Sanitation.mealsSingle
#print axioms MA.Sanitation56.Sanitation.nearbyFacilities
#print axioms MA.Sanitation56.Sanitation.cellFixtures
#print axioms MA.Sanitation56.Sanitation.lockWater
#print axioms MA.Sanitation56.Sanitation.seasonalLockup
#print axioms MA.Sanitation56.Sanitation.lampBranches
#print axioms MA.Sanitation56.Sanitation.juvenilePrivacy
#print axioms MA.Sanitation56.Sanitation.barsAndFinishes
#print axioms MA.Sanitation56.Sanitation.fireModes
#print axioms MA.Sanitation56.Sanitation.lockupReview
#print axioms MA.Sanitation56.Sanitation.closureRoutes
#print axioms MA.Sanitation56.Sanitation.publicVariance
#print axioms MA.Sanitation56.Sanitation.changedBeds
#print axioms MA.Sanitation56.Sanitation.bedsProjected
#print axioms MA.Sanitation56.Sanitation.bedsJoint
#print axioms MA.Sanitation56.Sanitation.bedroomInvariant
#print axioms MA.Sanitation56.Sanitation.rebuiltBeds
#print axioms MA.Sanitation56.Sanitation.serenityCapacity
#print axioms MA.Sanitation56.Sanitation.distinctBedRegimes
#print axioms MA.Sanitation56.Sanitation.noAutomaticWaiver
#print axioms MA.Sanitation56.Sanitation.approvedRoom
#print axioms MA.Sanitation56.Sanitation.approvedJoint
#print axioms MA.Sanitation56.Sanitation.conversionScope
#print axioms MA.Sanitation56.Sanitation.accessibleAcreage
#print axioms MA.Sanitation56.Sanitation.floorsAndBeds
#print axioms MA.Sanitation56.Sanitation.attendants
#print axioms MA.Sanitation56.Sanitation.medicineAccess
#print axioms MA.Sanitation56.Sanitation.residentDenominator
#print axioms MA.Sanitation56.Sanitation.smallUnits
#print axioms MA.Sanitation56.Sanitation.programSpace
#print axioms MA.Sanitation56.Sanitation.clinicalFloor
#print axioms MA.Sanitation56.Sanitation.kitchenAccess
#print axioms MA.Sanitation56.Sanitation.sharedLaundry
#print axioms MA.Sanitation56.Sanitation.linkedRoutes
#print axioms MA.Sanitation56.Sanitation.residentialAccess
#print axioms MA.Sanitation56.Sanitation.wallAndFloor
#print axioms MA.Sanitation56.Sanitation.coolingScope
#print axioms MA.Sanitation56.Sanitation.serviceAvailability
#print axioms MA.Sanitation56.Sanitation.serviceSeverability
#print axioms MA.Sanitation56.Sanitation.liftTriggers
#print axioms MA.Sanitation56.Sanitation.reserveAndStorage
#print axioms MA.Sanitation56.Sanitation.lightingTypes
#print axioms MA.Sanitation56.Sanitation.bedsidePower
#print axioms MA.Sanitation56.Sanitation.priorTraining
#print axioms MA.Sanitation56.Sanitation.consultDifference
#print axioms MA.Sanitation56.Sanitation.wholeUnitNotFacility
#print axioms MA.Sanitation56.Sanitation.renewalNotChange
#print axioms MA.Sanitation56.Sanitation.twoUnits
#print axioms MA.Sanitation56.Sanitation.governanceSample
#print axioms MA.Sanitation56.Sanitation.consentRoutes
#print axioms MA.Sanitation56.Sanitation.socialRights
#print axioms MA.Sanitation56.Sanitation.entryTiming
#print axioms MA.Sanitation56.Sanitation.dietarySharing
#print axioms MA.Sanitation56.Sanitation.footOverlap
#print axioms MA.Sanitation56.Sanitation.oldConstructionArea
