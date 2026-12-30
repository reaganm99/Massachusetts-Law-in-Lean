import Std
namespace MA.Rights61

--@ 44873 | 已获指定联邦部门按三美元一次检索，收单次价恰能付一次而不足以付追加检索 | §100，限实际获指定的联邦部门、未封存记录，无折扣，在州及地方机关另论
theorem annualAggregation (extra : Nat) :
    3*(extra+1)=3+3*extra ∧ (3*(extra+1)=3 ↔ extra=0) := by
  grind

--@ 44875 | 州内近三年仅有一次机动车罚金时，错误地排除50元恰漏掉已满三年且罚金等于50元者 | §100B，已宣誓、州外声明齐备，无羁押等其他障碍，罚金是唯一可能处罚
theorem juvenileFifty (yrs fine : Nat) :
    ((yrs≥3 ∧ fine≤50) ∧ ¬(yrs≥3 ∧ fine<50)) ↔ yrs≥3 ∧ fine=50 := by
  grind

--@ 44876 | 无罪与撤诉两条路径中，同一份书面反对仅改变前者启动与否；实质正义判断仅控制后者 | §100C，固定二选一，无罪为第一段，nolle prosequi 为第二段，只问条文触发，不替代司法标准
theorem dismissalNotAcquittal (acquitted justice : Bool) :
    let event := fun (oppose : Bool) => (acquitted=true ∧ oppose=false) ∨ (acquitted=false ∧ justice=true)
    ((event false ∧ ¬event true) ↔ acquitted=true) ∧ (event true ↔ acquitted=false ∧ justice=true) := by
  dsimp only
  grind

--@ 44878 44883 | 除智力障碍路径外，因其他残障仅部分依赖亦足以排除普通删除；漏列依赖要素会扩大排除 | §§100E、J(4)(5)，固定侵害同一人，无其余排除，依赖系该残障所致，年龄为整岁
theorem protectedComplainant (age : Nat) (otherDisability dependent : Bool) :
    let actual := 60≤age ∨ (otherDisability=true ∧ dependent=true)
    ((age≥60 ∨ otherDisability=true) ∧ ¬actual) ↔ age<60 ∧ otherDisability=true ∧ dependent=false := by
  dsimp only
  grind

--@ 44879 44880 44881 | 少年裁定及有罪两路异议均限60日，无裁定或定罪一路30日，两类强制听证分岔恰在31至60日 | §§100F–H，固定各类最多两记录、合格申请，检方确已异议，天数自各自收通知起，收件后21日为法院听证期限
theorem answerWindows (offset courtDays : Nat) (juvenile conviction : Bool) :
    let short := juvenile=false ∧ conviction=false
    let due := ((juvenile=true ∨ conviction=true) ∧ offset≤60) ∨ (short ∧ offset≤30)
    (due ∧ courtDays>21 ∧ offset>30 ↔ (juvenile=true ∨ conviction=true) ∧ offset≥31 ∧ offset≤60 ∧ courtDays>21) := by
  dsimp only
  grind

--@ 44879 44880 | 同一事件多罪合一后两笔，检方第60天按时异议与无响应时最迟转送相差五天 | §§100F、G(a)(b)，同类裁定或有罪，固定一笔独立事件加一事件多罪，同时送达，转送时间按响应与65日孰先
theorem transferLag (offenses response : Nat) (hm : offenses>1) :
    (1+1≤2 ∧ ¬(1+offenses≤2)) ∧ (min response 65+5=65 ↔ response=60) := by
  omega

--@ 44882 44883 | 违反209A或258E命令落入禁列时，将其等待期从三年延至七年对普通资格恒无影响；孤立计时器可在三至六年给出相反结果 | §100I末段和§100J(14)(16)，固定§7或§9情形确为违反命令、有单笔处分且其他条件齐备，非令状时仅普通轻罪；不及特殊申请
theorem absorbedFelony (years : Nat) (order : Bool) :
    let old := years≥3
    let revised := years≥(if order then 7 else 3)
    ((order=false ∧ old) ↔ (order=false ∧ revised)) ∧ ((old ∧ ¬revised) ↔ order=true ∧ 3≤years ∧ years<7) := by
  dsimp only
  grind

--@ 44882 | 一重一轻同申请，重罪已过七年，若误按各罪分别计算会在轻罪结束后三至六年提前过关 | §100I(a)(2)(3)，年龄按两次行为较大整岁，年限含拘禁监管等最晚结束，各项余件固定，§120适用范围内
theorem sharedSeven (age heavy minor : Nat) :
    let per := age<21 ∧ heavy≥7 ∧ minor≥3
    let together := age<21 ∧ min heavy minor≥7
    (per ∧ ¬together ↔ age<21 ∧ heavy≥7 ∧ minor≥3 ∧ minor<7) := by
  dsimp only
  omega

--@ 44884 44885 | 易名但构成仍为犯罪阻断一般去罪化事由，另有法定大麻列举时30日专门义务独立；任一方请求即先听证 | §100K(a)(2)(b)、K¼(a)(b)，固定原行为不再以原名犯罪，证据足；专门事由是否成立外给，不推量值、既判效力或两轨事实可同时发生
theorem specialRemoval (elapsed : Nat) (renamed listed applicant prosecutor : Bool) :
    let generalGround := renamed=false
    let overdue := listed=true ∧ elapsed>30
    (overdue ∧ ¬generalGround ∧ (applicant=true ∨ prosecutor=true) ↔ listed=true ∧ 30<elapsed ∧ renamed=true ∧ ¬(applicant=false ∧ prosecutor=false)) := by
  dsimp only
  grind

--@ 44885 44886 44889 | 四分之一条的认证副本列举与删除警务日志、六十日内清理案卷的明列范围比较，两个不对称方向分别是专条和普通K | §§100K¼(c)、L、O，仅看列举文字，common指F/G/H，互斥单一依据，不断言未列者无权利
theorem routeLists (common general cannabis : Bool) (one : ¬(common=true ∧ general=true) ∧ ¬((common=true ∨ general=true) ∧ cannabis=true)) :
    let copies := common=true ∨ cannabis=true
    let records := common=true ∨ general=true
    ((copies ∧ ¬records) ↔ cannabis=true) ∧ ((records ∧ ¬copies) ↔ general=true) := by
  dsimp only
  grind

--@ 44887 44888 | 已按F/G/H/K删除后，私雇主询问既往定罪仍触发文案义务，但公职披露禁令范围不同，单纯不陈述的保护不随雇主身份缩小 | §§100M、N，固定问及相关记录与申请表、申请人仅省略，未主张询问本身合法或积极虚假陈述受保护
theorem omissionAndEmployment (erased publicJob asks : Bool) :
    let protection := erased=true
    let cannotRequire := publicJob=true ∧ erased=true
    let notice := asks=true
    (protection ∧ notice ∧ ¬cannotRequire ↔ erased=true ∧ asks=true ∧ publicJob=false) := by
  dsimp only
  grind

--@ 44889 44890 44891 | 对同一F案直接利害关系仅使旁听身份过关，不使申请案卷公开，删除后另不得供检视 | §§100O–Q，固定申请前后阶段，旁听只看准入必要条件，检视仅指原记录，非机关法定用途
theorem closedProceedings (direct granted : Bool) :
    let attendanceGate := direct=true
    let papersPublic : Prop := False
    let inspectionBar := granted=true
    (attendanceGate ∧ ¬papersPublic ∧ ¬inspectionBar ↔ direct=true ∧ granted=false) := by
  dsimp only
  grind

--@ 44892 44895 | §100R在E至T制规范围内，§100U本身在其外，检方把放弃删除作为交易条件才触发此项公共政策禁令 | §§100R、U，按字母编号5至20，固定法院执行规章议题且只看该项授权，控辩交易不判救济
theorem waiverLimit (index : Nat) (da conditioned : Bool) :
    ((5≤index ∧ index≤20) ∧ index=18 ∧ da=true ∧ conditioned=true ↔ index=18 ∧ da=true ∧ conditioned=true) ∧ ¬(5≤21 ∧ 21≤20) := by
  grind

--@ 44897 44898 | 法院可另要记录并不当然使自制表格合规，补审批仅改变未按统一制发的表格 | §§101A、102，地区法院缓刑办公室，固定已要求补录，独立核表格
theorem extraRegisters (standard approved : Bool) :
    let additionalAuthority := True
    let useOK := standard=true ∨ approved=true
    (additionalAuthority ∧ ¬useOK ↔ standard=false ∧ approved=false) := by
  dsimp only
  grind


--@ 44896 44899 | 缓刑官新任或休假跨年时均须及时通知，延期收到不改上年度报告期间的工作归属 | §§101、103，固定首次任用或休假当日的一笔缓刑工作，年期截至12月31日，假设按工作日而非通知日归集，不强制收录该人明细
theorem reportYear (work received report : Nat) (appointed leave : Bool) (order : work≤received) :
    let notify := appointed=true ∨ leave=true
    (notify ∧ work+1=report ∧ received+1≠report ↔ notify ∧ work+1=report ∧ received≥report) := by
  dsimp only
  grind

--@ 44871 | 律师持有特权关系文件，若无律师涉嫌犯罪的单独依据，仅一般 probable cause 仍差灭失风险要件 | §1末段，已认定特权关系，限申请搜查令且余件具备，两个额外事实分别要求法官所需的相当理由
theorem privilegedWrit (ordinary risk implicated : Bool) :
    let gate := ordinary=true ∧ (implicated=true ∨ risk=true)
    (ordinary=true ∧ ¬gate ↔ ordinary=true ∧ implicated=false ∧ risk=false) := by
  dsimp only
  grind

--@ 44913 44915 | §1A所列档案的专门申请主体加§2夜间搜查指示，两者任缺其一均不满足文本门槛 | §1A及2，固定高院法官、指定场所和具誓理由，限检验历史成文条件，不推c.264定义现可适用或合宪
theorem specialApplication (ag da night directed : Bool) :
    ((ag=true ∨ da=true) ∧ (night=false ∨ directed=true)) ↔ ¬((ag=false ∧ da=false) ∨ (night=true ∧ directed=false)) := by
  grind

--@ 44914 | 通常产出及申请撤销窗口同至第14日，决定期限按申请日起再算14日，双窗口最长恰28日 | §1B(c)，适用外国企业合法送达，无加速或延展，按有序经过日，未推申请撤销暂停提交义务
theorem foreignRecords (motion ruling : Nat) :
    (motion≤14 ∧ ruling≤motion+14 → ruling≤28) ∧ (motion≤14 ∧ ruling≤motion+14 ∧ ruling=28 ↔ motion=14 ∧ ruling=28) := by
  omega

--@ 44915 44946 44947 44948 | 对§2C所列110章令状，实质符合§2A且电子签名和远程出席不补缺失事实的宣誓书或未特定财物 | §§2至2C，固定法定转引适用、场所及其余合式，仅看两个形式缺陷，签发人合法
theorem incorporatedForms (described facts remote electronic : Bool) :
    let mode := (remote=true ∨ remote=false) ∧ (electronic=true ∨ electronic=false)
    let complying := described=true ∧ facts=true ∧ mode
    ¬complying ↔ described=false ∨ facts=false := by
  dsimp only
  grind

--@ 44949 | 独居者65岁与66岁的宣誓差异仅在法官和生命危险门槛已过且无特定迫切风险例外时改变签发门槛 | §2D(a)，固定申请人知年龄、无未成年人、可如实作所需声明，按整岁，未及(c)现场例外或(d)证据排除
theorem overSixtyFive (age : Nat) (judge life imminent : Bool) :
    let gate := judge=true ∧ life=true ∧ (age≤65 ∨ imminent=true)
    let wrong := judge=true ∧ life=true ∧ (age<65 ∨ imminent=true)
    (gate ∧ ¬wrong ↔ judge=true ∧ life=true ∧ age=65 ∧ imminent=false) := by
  dsimp only
  grind

--@ 44947 44963 | 宣誓书三日交存和令状七日交回两时钟不能合并，若同天交回且均满足只按七日检查会漏四天 | §§2B、3A，均自签发经过日，执行后立即交回义务独立检验，不判排证
theorem returnOfWarrant (sent returned : Nat) :
    let ok := sent≤3 ∧ returned≤7
    (sent=returned ∧ returned≤7 ∧ ¬ok ↔ sent=returned ∧ sent≥4 ∧ sent≤7) := by
  dsimp only
  omega

--@ 44871 44950 45004 | 第三类违法持有现金归州库与其他可售实物售款归县分流，不能把两类钱同计县收入 | §§1 Third、3(c)(d)、7，固定终局没收、非c.138及排除特别处置法，现金与出售货物互斥，单位分
theorem moneyDestinations (cash proceeds : Nat) :
    let state := cash
    let county := proceeds
    state+county=cash+proceeds ∧ (county=cash+proceeds ↔ cash=0) := by
  dsimp only
  omega

--@ 44964 44976 44991 | 房内搜出且所有人已指明，及时亲交或留住所仍需建筑张贴；其他充分事由可掩盖张贴差异 | §§4–6，固定通常没收、签章通知等其余项齐备，通知瑕疵只产生可延期依据，不自动延期
theorem noticePostponement (days : Nat) (personal abode other : Bool) :
    let postpone := fun (post : Bool) => ¬(days≥14 ∧ (personal=true ∨ abode=true) ∧ post=true) ∨ other=true
    (postpone false ∧ ¬postpone true ↔ days≥14 ∧ (personal=true ∨ abode=true) ∧ other=false) := by
  dsimp only
  grind

--@ 45015 | 地区法院没收裁定上诉的200美元担保与事实争议交陪审团是两级门槛，满足金额不代替担保人或事实问题 | §8，固定受损者其余上诉要件齐，数字为法定面额，不处理豁免与诉规变化
theorem appealBond (bond : Nat) (surety factual : Bool) :
    let allowance := bond=200 ∧ surety=true
    let jury := allowance ∧ factual=true
    (bond=200 ∧ ¬jury ↔ bond=200 ∧ (surety=false ∨ factual=false)) := by
  dsimp only
  grind

--@ 45035 44872 | 州长赏格上限高于一般地方和袭警特别赏格，合并两名领取者后超过地方特别限额仍可过州金额门槛 | §§9、10，每案合计美元，仅分别比较已满足各案主体、定罪等条件后的法定上限，无自动给付
theorem countyRewards (one two : Nat) :
    let sum := one+two
    (sum≤10000 ∧ ¬(sum≤5000) ∧ ¬(sum≤500) ↔ 5001≤sum ∧ sum≤10000) ∧ (3000+3000>5000 ∧ 3000+3000≤10000) := by
  dsimp only
  omega


--@ 44900 44901 | 互惠、重罪依据、连续紧追三项决定§10A路线，按此逮捕后县内听证得分离为释放与候令两种结果 | §§10A、B，固定外州组织合法、已按本途径行使，合法性裁定外给，其他逮捕依据另计，候令限合理期间
theorem freshReview (equivalent felony fresh lawful : Bool) :
    let route := equivalent=true ∧ felony=true ∧ fresh=true
    let hold := route ∧ lawful=true
    let discharge := route ∧ lawful=false
    (route ↔ hold ∨ discharge) ∧ ¬(hold ∧ discharge) ∧ (¬route ↔ equivalent=false ∨ felony=false ∨ fresh=false) := by
  dsimp only
  grind

--@ 44902 44903 44933 44934 | 两项州际统一法中，可分性声明与统一解释范围不完全相同，紧追差一个末节，移交差Q和R | §§10C、D，20Q、R，按连续次序从10A或11起编号1，州际移交11至20共10项，20A至R另18；只对照指示范围，未裁定条款效力
theorem twoSeverabilityDomains (idx : Nat) (rendition : Bool) :
    let construed := idx≤(if rendition then 28 else 3)
    let preserved := idx≤(if rendition then 26 else 2)
    ((construed ∧ ¬preserved) ↔ (rendition=true ∧ (idx=27 ∨ idx=28)) ∨ (rendition=false ∧ idx=3)) := by
  dsimp only
  grind

--@ 44904 44905 | 依法代理的州长、领地主体与非重罪本身不被排除，误限正式州长且仅各州会漏两种扩张及其交集 | §§11、12，固定在麻州被找到且外地已控普通犯罪、来函主体合格，仅比较列举的身份范围，保留联邦优先与其余程序
theorem territorialDemand (acting authorized territory charged : Bool) :
    let defined := (acting=false ∨ authorized=true) ∧ charged=true
    let strict := acting=false ∧ territory=false ∧ charged=true
    (defined ∧ ¬strict ↔ charged=true ∧ ((acting=true ∧ authorized=true) ∨ (acting=false ∧ territory=true))) := by
  dsimp only
  grind

--@ 44906 44907 | 本州行为故意引发外州犯罪且假设在本州亦可罚，通常可满足文书内容；受保护医疗行为还须书面指明在场和逃离 | §§13、14，固定无联邦强制、有效书面起诉附件、无逃脱或违反担保等别因。变量为指称，非真实事实或必交结论
theorem writtenShield (presence intent punishable protectedCare fled : Bool) :
    let general := presence=true ∨ (intent=true ∧ punishable=true)
    let screened := general ∧ (protectedCare=false ∨ (presence=true ∧ fled=true))
    (general ∧ ¬screened ↔ protectedCare=true ∧ ((presence=true ∧ fled=false) ∨ (presence=false ∧ intent=true ∧ punishable=true))) := by
  dsimp only
  grind

--@ 44906 44917 44918 44919 | 若§13保护排除成立，州内§20A、B、C所列起诉途径均被挡住，刑期由十二个月升为十三个月不改无令门槛；反之恰改变 | 限外州非死刑指控，无联邦强制、无逃犯定罪支，保护医疗且无书面在场逃离时 shield 为真，可信宣誓和合理信息固定、身份另验；仅逐阶段资格
theorem shieldBeforeSurrender (protectedCare alleges bothIdentity : Bool) :
    let blocked := protectedCare=true ∧ alleges=false
    let warrant := ¬blocked
    let withoutWarrant := fun (maximum : Nat) => ¬blocked ∧ 12<maximum
    let custodyGate := ¬blocked ∧ bothIdentity=true
    (blocked → ¬warrant ∧ ¬withoutWarrant 13 ∧ ¬custodyGate) ∧
    ((withoutWarrant 13 ∧ ¬withoutWarrant 12) ↔ protectedCare=false ∨ alleges=true) := by
  dsimp only
  grind

--@ 44908 44909 44910 44911 | 接受移交请求后，获指定的合适非警员与警员一样可在州内执行并求助；只被请来调查不等于持令授权 | §§15–18，固定州长已签盖章有效令，命令受领人限定为适格警员或州长选定者，未推实际交付
theorem delegatedArrest (investigator named officer entrusted inState : Bool) :
    let empowered := named=true ∧ (officer=true ∨ entrusted=true) ∧ inState=true
    let assistance := empowered
    (investigator=true ∧ officer=false ∧ assistance ↔ investigator=true ∧ officer=false ∧ named=true ∧ entrusted=true ∧ inState=true) ∧
    (investigator=true ∧ named=false → ¬assistance) := by
  dsimp only
  grind

--@ 44912 44926 | 无放弃时提出合法性异议须留人身保护申请合理时段，正式放弃路径已有书面到庭仍不能跳过权利告知 | §§19、20J，固定§19其他告知已作，§20J告知指令状与人身保护两项，比较程序合规，不判失效，另有自愿非正式返回
theorem renditionWaiver (written present warrantAdvice writAdvice challenge : Bool) :
    let compliantWaiver := written=true ∧ present=true ∧ warrantAdvice=true ∧ writAdvice=true
    let needTime := written=false ∧ challenge=true
    (written=true ∧ present=true ∧ ¬compliantWaiver ↔ written=true ∧ present=true ∧ (warrantAdvice=false ∨ writAdvice=false)) ∧ ¬(compliantWaiver ∧ needTime) := by
  dsimp only
  grind

--@ 44916 | 外州间过境羁留要求必要性及移交或放弃的满意书证，放弃证明单独可补缺征调文件 | §20第二段，限已在别州获交、立即返程经麻州，书证变量含向看守出示，非州内首次移交
theorem passingThrough (necessary requisition waiver : Bool) :
    let ok := necessary=true ∧ (requisition=true ∨ waiver=true)
    (ok ∧ ¬(necessary=true ∧ requisition=true) ↔ necessary=true ∧ requisition=false ∧ waiver=true) := by
  dsimp only
  grind

--@ 44919 44920 44921 | 身份核实且无保释的初次羁押最多三十日，期满未被州长令捕再押六十天才可合九十；死刑或终身刑还排除本条保释 | §§20C–E，本模型限一次完整六十日再押，固定无合法释放、非本地并案，是否另给保证及是否延押有裁量
theorem interstateNinety (days : Nat) (capital life : Bool) :
    let bailGate := capital=false ∧ life=false
    let latest := days+60
    ((days≤30 ∧ latest=90 ∧ ¬bailGate) ↔ days=30 ∧ (capital=true ∨ life=true)) ∧ (days≤30 → latest≤90) := by
  dsimp only
  grind

--@ 44920 44922 | 依令担保出庭并受捕，违反约定时若已不在州内，没收与立即无令逮捕的本条指示分离 | §§20D、F，固定已获保释，违约变量指未按约定到庭交身且无豁免，限法条直接效果
theorem forfeitLocation (defaulted inState : Bool) :
    let forfeiture := defaulted=true
    let arrest := defaulted=true ∧ inState=true
    (forfeiture ∧ ¬arrest ↔ defaulted=true ∧ inState=false) := by
  dsimp only
  grind

--@ 44923 44924 | 本州有未结起诉容许暂留或交付不改变正式要求后实体审查禁令，只有身份识别所涉部分保留 | §§20G、H，固定§14合式要求已提交，审查仅指外州罪责，本地未结案与否外给
theorem prosecutionPending (pending identity guilt : Bool) :
    let deferGate := pending=true
    let forbidden := guilt=true ∧ identity=false
    ((deferGate ∧ forbidden) ∨ (¬deferGate ∧ forbidden) ↔ guilt=true ∧ identity=false) := by
  dsimp only
  grind

--@ 44925 44910 | 撤回原令再向他人签发时，旧受领人权限不会因新令存在自动恢复 | §§17、20I，固定州内追捕，单人只凭相应有效州长令，另行授权或协助途径排除
theorem replacementWrit (recalled replacement namedAgain : Bool) :
    let usable := recalled=false ∨ (replacement=true ∧ namedAgain=true)
    (recalled=true ∧ ¬usable ↔ recalled=true ∧ (replacement=false ∨ namedAgain=false)) := by
  dsimp only
  grind

--@ 44927 44928 44929 | 本州起诉请求他州送回时，书面申请须宣誓并双份双证，受理与任命代理后才产生本条代理账款支付条件 | §§20K、L(a)(c)、M，固定州长提出要求、合资格申请人及非私人索赔声明等余件，份数≥2按可交足两份，申请形式与后续事实独立
theorem returnToState (forms copies : Nat) (verified complied agent : Bool) :
    let ready := forms≥2 ∧ copies≥2 ∧ verified=true
    let paid := complied=true ∧ agent=true
    (ready ∧ ¬paid ↔ min forms copies≥2 ∧ verified=true ∧ (complied=false ∨ agent=false)) := by
  dsimp only
  grind

--@ 44930 44931 44932 | 经移交或放弃后本州他罪受审权保留，原案获判无罪但尚无合理返程机会时同事实民事送达仍被挡 | §§20N–P，固定送回后另案亦为本州犯罪，裁判只取待决或无罪、定罪；排除特别安排和其他管辖障碍
theorem civilServiceShield (waived sameFacts convicted acquitted chance : Bool) (consistent : ¬ (convicted=true ∧ acquitted=true)) :
    let returned := waived=true ∨ waived=false
    let serviceBar := returned ∧ sameFacts=true ∧ convicted=false ∧ (acquitted=false ∨ chance=false)
    let mayTryOther := returned
    (acquitted=true ∧ serviceBar ∧ mayTryOther ↔ acquitted=true ∧ sameFacts=true ∧ chance=false) := by
  dsimp only
  grind


--@ 44935 44936 44943 | §21列举法官在§22启动传票或令状，依传到庭后另需特别令方能要求保证人，§27仍在授权范围内 | §§21、22、27，固定具誓、书面签署与犯罪初现且依诉规传唤，不认定传票正文有效或必令交保
theorem processAndAppearance (sectionNo : Nat) (summoned appeared special : Bool) :
    let covered := 22≤sectionNo ∧ sectionNo≤82
    let barred := covered ∧ summoned=true ∧ appeared=true ∧ special=false
    (sectionNo=27 → (barred ↔ summoned=true ∧ appeared=true ∧ special=false)) ∧ ¬(22≤83 ∧ 83≤82) := by
  dsimp only
  grind

--@ 44937 44944 | 跨县执令权限不等于手中无令也可拘捕；轻罪仅凭此款须实际知道仍有效令状 | §§23、28末段，固定州内、适格人员，无现行盗窃、保护令等别因，排除失效令，比较两县结果
theorem countyLines (outside possesses knows issued : Bool) :
    let serve := fun (other : Bool) => (other=true ∨ other=false) ∧ issued=true ∧ (possesses=true ∨ knows=true)
    (serve outside ↔ serve false) ∧ (serve outside ∧ possesses=false ↔ possesses=false ∧ knows=true ∧ issued=true) := by
  dsimp only
  grind

--@ 44938 44939 | 签发法院给令状当事人的30日通知与牌照机关通知后30日举证不共用起点，误用签发日会误拒部分按时举证 | §§23A末段、23B(c)(e)，假定拨款实施、WMS令状尚登记、签发后通知、证明已撤回，其余送达合规，起点分别给定
theorem parallelNotices (courtDay licensing proof : Nat) :
    let ok := courtDay≤30 ∧ proof≤licensing+30
    (ok ∧ proof>30 ↔ courtDay≤30 ∧ proof≥31 ∧ proof≤licensing+30) ∧ (30≤30 ∧ 60≤30+30 ∧ 60>30) := by
  dsimp only
  omega

--@ 44939 | 令状导致执照暂停，申请听证虽按时却无本款自动暂缓的区间为第十一至九十日，四十五日裁定期另从听证日算 | §23B(c)，假定实施、首轮未按期举证，次通知送出后天数，未延展，不认定其他救济
theorem licenseReview (request lag : Nat) :
    let hearing := request≤90
    let stay := request≤10
    (hearing ∧ ¬stay ∧ lag>45 ↔ 11≤request ∧ request≤90 ∧ lag≥46) := by
  dsimp only
  omega

--@ 44945 | 因轻罪缺席令被捕，刑期上限101日与100日之间非司法官的释放权限切换，书记员仍可在高档参与保释决定 | §29第三、五、六段，固定欠庭令及有资格书记员、相应法院，按法定可判日数，仅比较角色资格，不推释放
theorem releaseNotDetermination (maxDays : Nat) (justice clerk : Bool) :
    let decideGate := maxDays≤100 ∨ justice=true ∨ clerk=true
    let releaseGate := maxDays≤100 ∨ justice=true
    (decideGate ∧ ¬releaseGate ↔ maxDays≥101 ∧ justice=false ∧ clerk=true) := by
  dsimp only
  grind

--@ 44951 | 违约被捕75美元和一日服务是替代，贫困或重大负担且确无身心能力时两者皆无 | §30第二段，法官已分别认定，另款撤令50元不计，不及其他罚款
theorem alternativeService (indigent hardship unable : Bool) :
    let fee := if indigent || hardship then 0 else 75
    let days := if (indigent || hardship) && !unable then 1 else 0
    ((fee=0 ∧ days=0) ↔ (indigent=true ∨ hardship=true) ∧ unable=true) ∧ ¬(fee=75 ∧ days=1) := by
  dsimp only
  cases indigent <;> cases hardship <;> cases unable <;> decide

--@ 44952 44953 | 仅因未付款的令状，已付足本金和应收附加款且七日内通知仍可能因另案羁押不满足当庭释放条件 | §§31、32，分两程序对照，50美元未重复叠加，各自按免除或应收约定，未推法院必放人
theorem paymentAndCustody (principal paid days : Nat) (waived elsewhere : Bool) :
    let due := principal+(if waived then 0 else 50)
    let paidOK := paid=due
    let releaseGate := paidOK ∧ elsewhere=false
    (paidOK ∧ days≤7 ∧ ¬releaseGate ↔ days≤7 ∧ elsewhere=true ∧ ((waived=true ∧ paid=principal) ∨ (waived=false ∧ paid=principal+50))) := by
  dsimp only
  grind

--@ 44954 44955 | 正式逮捕后首次拘留处检查发现伤情与电话一小时内可用分开；有电话并及时许可不免及时书面伤报 | §§33、33A，固定到达即已告知、合法用途，伤情由检查发现，首次场所至提审前，未把转移解释为重启电话时钟
theorem arrivalDuties (minutes : Nat) (injured report : Bool) :
    let phone := minutes≤60
    let injuryGate := injured=true → report=true
    (phone ∧ ¬injuryGate ↔ minutes≤60 ∧ injured=true ∧ report=false) := by
  dsimp only
  grind

--@ 44955 | 羁束不等于正式逮捕。将仅受控制者也纳入一小时电话检查的额外命中恰为缺逮捕意图或本人理解 | §33A及Escobar，固定到站有电话、计时起点一致，仅做已逮捕者迟延许可筛查，未含权利告知、主观违法或排证判断
theorem formalArrest (minutes : Nat) (seized intent understood : Bool) :
    let arrest := seized=true ∧ intent=true ∧ understood=true
    let violationGate := arrest ∧ minutes>60
    (seized=true ∧ minutes>60 ∧ ¬violationGate ↔ seized=true ∧ minutes≥61 ∧ (intent=false ∨ understood=false)) := by
  dsimp only
  grind

--@ 44957 44972 | 在押且反对延期的重罪被告，每次三十日上限不等于累计上限，主要证人可再受出庭具结要求 | §§35、46，两次分别延期，主要控方证人，排除其他时限，裁量不作强制
theorem adjournedFelony (first second : Nat) (felony principal : Bool) :
    let cap := first≤30 ∧ second≤30
    let witnessGate := felony=true ∧ principal=true
    (cap ∧ witnessGate ∧ first+second≥60 ↔ first=30 ∧ second=30 ∧ felony=true ∧ principal=true) := by
  dsimp only
  grind

--@ 44958 44959 | 未具结后再提讯与已具结后不到庭分流，前者仅原押送员可用口头令，后者未撤销缺席且无提存时进入上送 | §§36、37，固定缺席已登记或未具结拘押且命令载明日期，无提存与否独立，未检其他程序
theorem returnOrders (bound removed deposit same written : Bool) :
    let transmit := bound=true ∧ removed=false ∧ deposit=false
    let bring := bound=false ∧ (same=true ∨ written=true)
    ¬(transmit ∧ bring) ∧ (¬transmit ∧ ¬bring ↔ (bound=true ∧ (removed=true ∨ deposit=true)) ∨ (bound=false ∧ same=false ∧ written=false)) := by
  dsimp only
  grind

--@ 44960 | 指定律师申请中，仅获指定尚缺基层法院收到证明仍须继续延期，其他处理完毕为独立出口 | §37A首两句，固定文本资本案件首次出庭且已申请认证，不推资本刑合法或现行全部程序
theorem counselContinuance (assigned received disposed : Bool) :
    let untilDone := (assigned=true ∧ received=true) ∨ disposed=true
    (assigned=true ∧ ¬untilDone ↔ assigned=true ∧ received=false ∧ disposed=false) := by
  dsimp only
  grind

--@ 44961 44965 | 有辩方证人时应在支持控诉的证言之后受询，法院认为必要时还须书面化，先后正确不弥补漏作笔录 | §§38、40，固定未放弃审查、双方均有证人，编号为最后控证和首次辩证次序，签字另依要求
theorem proofSequence (lastP firstD : Nat) (needed written : Bool) :
    let ok := lastP<firstD ∧ (needed=true → written=true)
    (lastP<firstD ∧ ¬ok ↔ firstD≥lastP+1 ∧ needed=true ∧ written=false) := by
  dsimp only
  grind

--@ 44966 44967 44971 | 无犯罪或无相当理由则释放，否则充分可保释放或收押，两种后果均触发重要控证具结 | §§41、42、45，固定未行使终审权、无125章与家暴等例外，明确二元判断，证人确属重要
theorem causeTrichotomy (crime cause bailable sufficient : Bool) :
    let discharge := crime=false ∨ cause=false
    let bail := crime=true ∧ cause=true ∧ bailable=true ∧ sufficient=true
    let commit := crime=true ∧ cause=true ∧ ¬(bailable=true ∧ sufficient=true)
    let bindWitness := bail ∨ commit
    (bindWitness ↔ ¬discharge) ∧ ¬(bail ∧ commit) ∧ (discharge ∨ bail ∨ commit) := by
  dsimp only
  grind

--@ 44969 44970 | 铁路可达时令状押解经他县与移送高院费用明细各有条件，附齐费用不能补足交通授权 | §§43、44，同一待高院出庭者的押解与文件两项文本检查，非一般跨县权限
theorem mittimusAndFees (rail across allowedFees paidFees : Bool) :
    let travel := across=false ∨ rail=true
    let copies := allowedFees=true ∧ paidFees=true
    (copies ∧ ¬travel ↔ across=true ∧ rail=false ∧ allowedFees=true ∧ paidFees=true) := by
  dsimp only
  grind

--@ 44973 44974 | 未成年重要证人自行具结金额过50即越专条上限，另要保证人仍须有履行风险依据且保留听审权 | §§47、48，固定法院允许本人具结，分别检金额及加保条件，第三人代具结不套50元上限
theorem youngWitness (bond : Nat) (minorSelf risk : Bool) :
    let amount := minorSelf=false ∨ bond≤50
    let extraGate := risk=true
    (extraGate ∧ ¬amount ↔ minorSelf=true ∧ bond≥51 ∧ risk=true) := by
  dsimp only
  grind

--@ 44975 44978 | 确无力提供保证人时非重罪原则自具结释放，重罪已押高院证人尚有检方公共利益报告后裁量出口 | §§49、51，排除§50特例；报告变量限不损公益的肯定报告，比较不同阶段，无自动释放
theorem witnessRelease (felony committed favorable : Bool) :
    let mandatory := felony=false
    let discretionPath := committed=true ∧ favorable=true
    (discretionPath ∧ ¬mandatory ↔ committed=true ∧ favorable=true ∧ felony=true) := by
  dsimp only
  grind

--@ 44979 44980 | 跨县移置时证人须检方同意，待审在押者另有高院法官命令的强制路径；两边均可依检方要求送回 | §§52、52A，只有跨县监所对照，送回以已经移置为前提，不含有重罪服刑史者移往州机构
theorem relocation (approval court requested : Bool) :
    let witness := approval=true
    let prisoner := approval=true ∨ court=true
    (prisoner ∧ requested=true ∧ ¬(witness ∧ requested=true) ↔ requested=true ∧ court=true ∧ approval=false) := by
  dsimp only
  grind

--@ 44981 44982 | 同车往返法院的三万人口严格线仅在男女囚犯款，因未提供担保而被押证人与被控者同车无需该线 | §§53、54，固定城市、主管人员允许、两类分别独立事实，普查人口，20元罚款仅看上限，不作身份归类
theorem vehiclePopulation (pop fine : Nat) (mixed witnessPair : Bool) :
    let s53 := mixed=true ∧ pop>30000
    let s54 := witnessPair=true
    (s54 ∧ ¬s53 ∧ fine≤20 ↔ witnessPair=true ∧ (mixed=false ∨ pop≤30000) ∧ fine≤20) := by
  dsimp only
  grind

--@ 44983 44984 | 可民事追偿轻罪的书面受偿并不自动阻断侵权请求；排除虐待等禁项、法院下令后还要履行归档与交付要求 | §§55、56，固定合适到庭、费用已付，兼有应归档和应交付两类令，禁项外给；只审此款永久阻断前提
theorem accordChannel (excluded written ordered filed delivered : Bool) :
    let gate := excluded=false ∧ written=true
    let bar := gate ∧ ordered=true ∧ filed=true ∧ delivered=true
    (gate ∧ ¬bar ↔ excluded=false ∧ written=true ∧ (ordered=false ∨ filed=false ∨ delivered=false)) := by
  dsimp only
  grind

--@ 44985 44876 44878 | 家暴指称案撤诉并获实质正义判断可触发§100C法院记录封存，却不触发§56A初步声明移出；家暴系统信息亦不在删除定义中 | §§56A、100C、100E，固定刑事案件、已存声明、无罪或法院驳回二选一且无书面反对，未推其他救济
theorem differentFiles (dismissed justice domesticSystem : Bool) :
    let sealCourt := dismissed=false ∨ (dismissed=true ∧ justice=true)
    let removeStatement := dismissed=false
    let inDefinition := domesticSystem=false
    (sealCourt ∧ ¬removeStatement ∧ ¬inDefinition ↔ dismissed=true ∧ justice=true ∧ domesticSystem=true) := by
  dsimp only
  grind


--@ 44968 44986 44987 | 成年列举保护令案中，六小时保释门槛与前三小时提讯动议限制不能共用起点，公开法庭法官例外只放宽前者 | §§42A、57、58，固定共同覆盖的209A §3指控，起算点分别为逮捕和签诉，排除庭外独立禁止，取完整分钟、动议离开边界
theorem twoClockWindow (age arrest complaint : Nat) (openJudge commonwealth : Bool) :
    let blocked := age≥18 ∧ arrest<360 ∧ openJudge=false
    let exclusive := complaint<180 ∧ commonwealth=false
    (blocked ∧ ¬exclusive ↔ age≥18 ∧ arrest<360 ∧ openJudge=false ∧ (complaint≥180 ∨ commonwealth=true)) ∧ (300<360 ∧ ¬(200<180)) := by
  dsimp only
  grind

--@ 44986 44987 | 担保额超出负担须排除两类足以保证出庭的替代方案，预计因贫困长期候审羁押时，理由说明与金额计算另须具备 | §§57、58及Brangan，固定普通出庭保释，无§58A危险认定，替代条件为法院经财力判断，限必要条件
theorem branganScreen (amount affordable : Nat) (nonCash workable longTerm reasons calculation : Bool) :
    let high := amount>affordable ∧ nonCash=false ∧ workable=false
    let documented := longTerm=false ∨ (reasons=true ∧ calculation=true)
    (high ∧ ¬documented ↔ amount>affordable ∧ nonCash=false ∧ workable=false ∧ longTerm=true ∧ (reasons=false ∨ calculation=false)) := by
  dsimp only
  grind

--@ 44987 44988 | 单独§58A危险性程序不得以财务条件导致羁押，普通出庭金额经审查可能仍超负担，两条的适用分离 | 固定非财务和可负担手段均不足以保出庭且已记录理由，§58A独立财务条件条款与普通程序分开比较，不据此授权任何具体金额
theorem differentBailPurposes (amount resources : Nat) (detains ordinaryCap : Bool) :
    let ordinaryGate := amount>resources ∧ ordinaryCap=true
    let dangerGate := detains=false
    (ordinaryGate ∧ ¬dangerGate ↔ resources<amount ∧ ordinaryCap=true ∧ detains=true) := by
  dsimp only
  grind

--@ 44987 44989 | §58的另罪路径不含单独违反非犯罪条件；§58B以明确有说服力证据证成后，安全无解或不可能遵守是第二层择一要件 | §58第三段及58B，固定符合释放来源、已听证，无新罪相当理由，后两判断为独立结论，排除推定争议及其他依据
theorem twoRevocations (crime clearOther unsafeRelease unlikely seriousNecessary : Bool) :
    let s58 := crime=true ∧ seriousNecessary=true
    let s58b := (crime=true ∨ clearOther=true) ∧ (unsafeRelease=true ∨ unlikely=true)
    (crime=false ∧ ¬s58 ∧ s58b ↔ crime=false ∧ clearOther=true ∧ (unsafeRelease=true ∨ unlikely=true)) := by
  dsimp only
  grind

--@ 44987 44988 44989 | 六十、九十、一百二十及一百八十天是不同程序的四条边界，扣除同一可排期后九十与地区法院一百二十天差异带恰三十天 | §58前案撤销单按60日，§§58A(3)、B无正当原因且扣Rule36(b)(2)延误，不累加。各自程序已成立，不由未超期推出应继续羁押
theorem detentionBands (elapsed delay : Nat) :
    let counted := elapsed-delay
    (counted>90 ∧ counted≤120 ↔ delay+91≤elapsed ∧ elapsed≤delay+120) ∧ (counted≤120 → counted≤180) ∧ (elapsed≤60 → counted≤90) ∧ (120-90=30) := by
  dsimp only
  omega

--@ 44988 | §58A复查的两工作日解送及五工作日听审均从申请算，错把第二期限从解送起算会多放最多两工作日 | §58A地区法院至高院复查，固定法定程序且无延展，按同一工作日序号，尽速要求另存
theorem dangerReview (produce hearing : Nat) :
    (produce≤2 ∧ hearing≤produce+5 ∧ hearing>5 ↔ produce≤2 ∧ 6≤hearing ∧ hearing≤5+produce) ∧ (produce≤2 ∧ hearing≤produce+5 → hearing≤7) := by
  omega

--@ 44992 44996 | 萨福克高院定罪后的休庭庭外申请，即使未定金额一般通知条款因检方不在区内不启动，专门24小时书面通知仍单独检查 | §§60、62，固定未定数额、非波士顿市院权限、合格受理人、检方在区与否仅对§62，书面已合法送达，前被拒保证人不得重用
theorem suffolkNotices (hours : Nat) (district rejected : Bool) :
    let s60 := hours≥24 ∧ rejected=false
    let s62notice := district=true
    (¬s62notice ∧ ¬s60 ↔ district=false ∧ (hours<24 ∨ rejected=true)) := by
  dsimp only
  grind

--@ 44993 44995 44997 | 庭外担保人宣誓证书与本人具结加合规存款可替代，均不能使担保人得报酬，受理人另受法定费用上限 | §§61、61B、63，固定非法官受理人、无特殊免到场，受理人收入与担保人报酬另计
theorem suretyCompensation (reward fee ceiling : Nat) (certificate bond deposit : Bool) :
    let documents := certificate=true ∨ (bond=true ∧ deposit=true)
    let compliant := documents ∧ reward=0 ∧ fee≤ceiling
    (documents ∧ ¬compliant ↔ documents ∧ (reward>0 ∨ fee>ceiling)) := by
  dsimp only
  grind

--@ 44998 45018 | 周日可裁量保释的magistrate扩及保释专员和特别司法官，扩展身份不创设被押者保释资格 | §§64、82，固定被刑事羁押，角色变量只在三种类别检验，不推实际批准
theorem sundayCompetence (entitled ordinary commissioner special : Bool) :
    let strict := entitled=true ∧ ordinary=true
    let expanded := entitled=true ∧ (ordinary=true ∨ commissioner=true ∨ special=true)
    (expanded ∧ ¬strict ↔ entitled=true ∧ ordinary=false ∧ (commissioner=true ∨ special=true)) := by
  dsimp only
  grind

--@ 44999 45000 | 依法有效的延期应继续覆盖出庭义务，司法官已在首次开庭前交回文书不影响本人延期义务 | §§65、66，固定检方或书记员已收认证材料、具结未终结，按日期序号，交回不等于获释
theorem continuedAppearance (filed sitting continued : Nat) (surrendered discharged : Bool) :
    let timely := filed≤sitting
    let nextObligation := sitting<continued ∧ surrendered=false ∧ discharged=false
    (timely ∧ nextObligation → filed<continued) ∧ (timely ∧ sitting<continued ∧ ¬nextObligation ↔ timely ∧ sitting<continued ∧ (surrendered=true ∨ discharged=true)) := by
  dsimp only
  grind

--@ 45002 45003 | 担保人交回本人早于违约可走解除及提存返还路径，违约后部分减免须申请且排除串通同意 | §§68、69，固定交回方式合规、已有提存、事件严格排序，违约后只看酌减前提
theorem surrenderCut (surrender defaultAt : Nat) (motion collusion : Bool) (hne : surrender≠defaultAt) :
    let before := surrender<defaultAt
    let after := defaultAt<surrender ∧ motion=true ∧ collusion=false
    (¬before ∧ ¬after ↔ defaultAt<surrender ∧ (motion=false ∨ collusion=true)) := by
  dsimp only
  grind

--@ 45005 | 不可归责且因列举外因不能交回，在最终判决同刻提出动议已不满足判前条件 | §70，固定担保人客观不能交回，先后按事件序号，费用裁量未决
theorem impossibility (motion final : Nat) (external blameless : Bool) :
    let proper := external=true ∧ blameless=true ∧ motion<final
    let inclusive := external=true ∧ blameless=true ∧ motion≤final
    (inclusive ∧ ¬proper ↔ motion=final ∧ external=true ∧ blameless=true) := by
  dsimp only
  grind

--@ 45006 44958 45016 | 欠庭记载未撤销且已有提存时，通常送高院及对担保人发程序两步被排除，法院仍有提存没收裁量 | §§36、71、80，固定刑事被告已违约、无其他解除，提存限具结时金钱、债券、存折；不把义务没收等同已划款
theorem depositProcess (money bonds book : Bool) :
    let deposited := money=true ∨ bonds=true ∨ book=true
    let certify := money=false ∧ bonds=false ∧ book=false
    let issue := ¬deposited
    (deposited ↔ ¬certify ∧ ¬issue) ∧ ¬(certify ∧ deposited) := by
  dsimp only
  grind

--@ 45007 45008 | 违约后获准在裁判前付足本金和指定费用可使担保人免责，另有犯罪所得法定受益人时仍可分配其份额 | §§72、73，固定上诉具结、向适格受款人缴付，法定份额上限给定，不推自动分款
theorem suretyPayment (penalty costs paid share : Nat) (leave entitled : Bool) :
    let discharge := leave=true ∧ paid=penalty+costs
    let award := discharge ∧ entitled=true ∧ share≤paid
    (discharge ∧ ¬award ↔ leave=true ∧ paid=penalty+costs ∧ (entitled=false ∨ penalty+costs<share)) := by
  dsimp only
  grind

--@ 45009 45013 | 减判后仍不得低于新判额清偿；已付额过新判额时法院可令返差额，二者区间互斥 | §§74、78，原判后复审减判，付款与拟清偿数额取同一变量作比较，返款须另有裁定和认证副本
theorem judgmentVersusSettlement (original reduced paid : Nat) :
    reduced<original → ((paid<reduced → ¬(reduced<paid)) ∧ (paid>reduced → paid-reduced+reduced=paid) ∧ (paid≤original ∧ paid>reduced → paid-reduced≤original-reduced)) := by
  omega

--@ 45010 45011 | 具结形式瑕疵但出庭法院及受理权限清楚不阻诉，独立复审仍可由再捕或事后始知充分事由触发 | §§75、76，固定有效复审申请，瑕疵限形式，事由变量含无合理举证机会的分支，不判准予
theorem defectAndReview (venue authority recaptured cause : Bool) :
    let preserved := venue=true ∧ authority=true
    let review := recaptured=true ∨ cause=true
    (preserved ∧ ¬review ↔ venue=true ∧ authority=true ∧ recaptured=false ∧ cause=false) := by
  dsimp only
  grind

--@ 45012 | 第一候选周一距通知不足十四日，第二候选周一仍可及时，分歧恰在两时点各自截止之间 | §77，固定申请后第一月与第二月首个周一，向检方送达通知和副本，日序号连续
theorem mondayChoice (notice early later : Nat) :
    let timely := fun (due : Nat) => notice+14≤due
    (¬timely early ∧ timely later ↔ early<notice+14 ∧ notice+14≤later) ∧ (early<notice+14 ∧ later≥early+28 ∧ notice≤early → timely later) := by
  dsimp only
  omega

--@ 45014 45016 45017 | 以债券替代保证人后违约出售，按扣费净额为实现金额时，按毛额判断超额退款会在面额与面额加费用间误报 | §§79–81，给足具结、债券、交付凭证等，没收出售后提出申请。net是明确的解释假设，未推所有返还义务
theorem bondNet (sale cost face : Nat) :
    let net := sale-cost
    (sale>face ∧ ¬(net>face) ↔ face<sale ∧ sale≤face+cost) ∧ (net>face → net-face+cost+face=sale) := by
  dsimp only
  omega

--@ 45019 | 无正当理由不到庭若另判监禁须与原罪刑期连续，轻罪十二月与重罪州监六十月上限改变合计可行区间 | §82A，固定法定出庭条件及两刑均正月，分别比较两类上限，排除重罪县监分支，不作个案量刑
theorem consecutiveAbsence (base extra : Nat) (positive : base>0 ∧ extra>0) :
    (extra≤60 ∧ ¬(extra≤12) ↔ base+13≤base+extra ∧ base+extra≤base+60) ∧ max base extra<base+extra := by
  omega


--@ 45020 | 初任推荐信在笔试与最低资格均通过后仍须调查面试成功才可纳入考虑，是否公开还看聘用与内部沟通例外 | §83(a)–(f)，固定收到支持推荐，例行联系推荐人非提前采信，录用仅在合格后，未审其他公开法
theorem recommendationEmbargo (passed criteria complete hired internalComm : Bool) :
    let eligible := passed=true ∧ criteria=true ∧ complete=true
    let publicRecord := hired=true ∧ internalComm=false
    (eligible ∧ ¬publicRecord ↔ eligible ∧ (hired=false ∨ internalComm=true)) ∧
    (passed=true ∧ criteria=true ∧ complete=false → ¬eligible) := by
  dsimp only
  grind

--@ 45024 45047 | 主管可定培训时长及场次不改变初任六个月与在职三年两道出席要求，合并为同一三年周期会遗漏第七至三十六月的迟到 | §§85、99(6)，固定已制定并开办指定初训和在职课程，单位历月，距离任用及相邻在职课分别计算
theorem trainingCycle (initial gap : Nat) (basic ongoing : Bool) :
    let full := basic=true ∧ ongoing=true ∧ initial≤6 ∧ gap≤36
    let collapsed := basic=true ∧ ongoing=true ∧ initial≤36 ∧ gap≤36
    (collapsed ∧ ¬full ↔ basic=true ∧ ongoing=true ∧ 7≤initial ∧ initial≤36 ∧ gap≤36) := by
  dsimp only
  grind

--@ 45025 45026 | 有拖欠且确有到庭必要时须传唤付款人，另有合法引证命令方可依此途径强制证人，子女状况调查另依请求 | §§85A、85B，固定家庭法院已有支付令、受扶养未成年子女，无其他强制依据
theorem delinquentSupport (arrears necessary citation requested : Bool) :
    let debtor := arrears=true ∧ necessary=true
    let compel := arrears=true ∧ citation=true
    let investigate := requested=true
    (debtor ∧ ¬compel ∧ investigate ↔ arrears=true ∧ necessary=true ∧ citation=false ∧ requested=true) := by
  dsimp only
  grind

--@ 45029 | 州内无可用认证住所时经法官认可的替代路径接近州外条件，已有认证住所时替代路径是否仍可用出现差别 | §87A，固定监督缓刑、仅比较非认证替代住所转介，accredited与certified同集为明示假设，法官认可康复支持与许可外给
theorem recoveryResidence (accredited suitable allowed : Bool) :
    let ma := accredited=false ∧ suitable=true ∧ allowed=true
    let external := suitable=true ∧ allowed=true
    (external ∧ ¬ma ↔ accredited=true ∧ suitable=true ∧ allowed=true) := by
  dsimp only
  grind

--@ 45030 | 过渡日以前已开始监督者不能挣抵扣，适格者争议待定期间暂停，听证不成立才追补，跨两年两侧各一月合十五日 | §87B及2018 c.72 §20。服刑后监督、无性罪，月首分别已超一年未满两年和明确逾两年，前月均合规，争议跨界，排除其他撤销
theorem creditsDuringChallenge (start effective : Nat) (exonerated : Bool) :
    let before := 0
    let after := if start≥effective ∧ exonerated=true then 5+10 else 0
    (after>before ↔ start≥effective ∧ exonerated=true) ∧ (after>0 → after=15) := by
  dsimp only
  grind

--@ 45030 | 违反成立后撤销并收监会把既有抵扣强制归零；仅裁量撤销时其与强制归零差异限于仍有既得日数且未行使撤销 | §87B(d)，待决月无新抵扣，裁量只取撤销全部或保留两端，余额为既往天数，不判终止日
theorem revokedBalance (earned : Nat) (revoke : Bool) :
    let discretionary := if revoke then 0 else earned
    let incarcerated := 0
    discretionary≠incarcerated ↔ revoke=false ∧ earned>0 := by
  dsimp only
  grind

--@ 45031 45041 | 一般法院文书辅助与高级法院缓刑官出州交人垫款须分别核销，前者凭批准凭单，后者还须退回余额 | §§88、94，固定法院批准非联合办公室服务与已获证明的垫款，返程已交核准宣誓逐项凭单，以实际支出不超垫款为限
theorem expenseBooks (advanced spent clerical : Nat) (voucher : Bool) (withinAmount : spent≤advanced) :
    let refunded := advanced-spent
    let paid := if voucher then clerical else 0
    (advanced+paid-refunded=spent+paid) ∧ (spent+paid=spent+clerical ↔ voucher=true ∨ clerical=0) := by
  dsimp only
  grind

--@ 45032 | 临时替代普通缺席三十日内不扣薪，若适用额外足三十日病假，扣薪天数之差恰为超首三十日部分和三十日的较小者 | §89首段，固定一年替班、额外病假已获认定且可用30日、无结转，暂不处理任期及累积限制
theorem substitutionYear (days : Nat) :
    (days-30)-(days-60)=min (days-30) 30 ∧ (days-30=days-60 ↔ days≤30) := by
  omega

--@ 45033 45034 45020 | 未满十八无酬副员辅导与十八至二十四专职监督年龄互斥，后者另须正式任用与指定，满二十五两项均不及 | §§83(f)、89A、89B，固定§87受托、儿童辅导员已获任用，资格通过不等于获聘，指定含经验及承诺
theorem ageAssignments (age : Nat) (qualified appointed designated : Bool) :
    let child := age<18
    let young := age≥18 ∧ age≤24 ∧ qualified=true ∧ appointed=true ∧ designated=true
    ¬(child ∧ young) ∧ (¬child ∧ ¬young ↔ age≥18 ∧ (age≥25 ∨ qualified=false ∨ appointed=false ∨ designated=false)) := by
  dsimp only
  grind

--@ 45036 45037 45044 | 波士顿少年法院指令送达文书不消除119章指定案件警方查阅须法官同意之限，更不能仅据83–96干预青少年服务部门职责 | §§90、91、97，固定该院任职、镇警、青少年服务冲突另判，查阅仅看此条留置条件
theorem juvenileRecords (sectionNo : Nat) (directed consent interference : Bool) :
    let inspection := sectionNo<52 ∨ sectionNo>59 ∨ consent=true
    let processGate := directed=true ∧ interference=false
    (processGate ∧ ¬inspection ↔ 52≤sectionNo ∧ sectionNo≤59 ∧ consent=false ∧ directed=true ∧ interference=false) := by
  dsimp only
  grind

--@ 45038 45039 | 仅工资、垫付、替代支出及痛苦损失时，剔除痛苦项会提前触发缓刑官足额收款通知测试 | §§92、92A，固定列举定罪、受偿人同意、无重复计算、法院按全部经济损失给付且命缓刑官代收，无变更，误计非经济项仅假设
theorem lossComponents (earnings expense replacement pain paid : Nat) :
    let economic := earnings+expense+replacement
    (paid=economic ∧ paid<economic+pain ↔ paid=earnings+expense+replacement ∧ pain>0) := by
  dsimp only
  omega

--@ 45040 | 无人认领款依再令交财政后五年窗从交付起，误从收款起算会提前终止 | §93，固定超过一年后依法交付，排除279章例外及提前支付，连续年月同日，不处理月末和实际确认权
theorem claimClock (transfer claim : Nat) :
    (transfer>12 ∧ claim≥transfer ∧ claim≤transfer+60 ∧ claim>60 ↔ transfer>12 ∧ max transfer 61≤claim ∧ claim≤transfer+60) ∧ (18>12 ∧ 72≤18+60 ∧ 72>60) := by
  omega

--@ 45042 45043 | 波士顿市院年度两笔救助各不过二千仍可能合计越限，漏交月度清单作为独立失职仅触发另条二百元标准 | §§95、96，固定主任、其余当年为零，失职系另行认定拒绝或疏忽，单一行为，不以超额自动推失职
theorem annualRelief (first second : Nat) (neglect : Bool) :
    let forfeiture := if neglect then 200 else 0
    (first≤2000 ∧ second≤2000 ∧ first+second>2000 ∧ forfeiture=0 ↔ first≤2000 ∧ second≤2000 ∧ first+second≥2001 ∧ neglect=false) := by
  dsimp only
  grind

--@ 45045 45046 | 九人咨询委员会首轮二、四、三人分别一二三年，主管五年任满前最早两席已可走完接续三年，最晚三席尚在接续期 | §§98、98A，设与主管同步就任且同日周年换届、无空缺，下届均由新人接替
theorem staggeredAdvice (short medium long : Nat) :
    short=2 ∧ medium=4 ∧ long=3 → short+medium+long=9 ∧ short+2*medium+3*long=19 ∧ 1+3<5 ∧ 2+3=5 ∧ 3+3>5 := by
  omega

--@ 45049 | 主管升档一到两级差的半开区间与第一副主管上方下一档最低额的数值交集非空有精确条件 | §99B(5)，升组事由已成，给定正级差和助理上档，整数金额可行性，不推真实薪级表含该数或推翻优先款
theorem promotionFloor (prior step floorAmt : Nat) (positive : step>0) :
    (∃ pay : Nat, prior+step≤pay ∧ pay<prior+2*step ∧ floorAmt≤pay) ↔ floorAmt<prior+2*step := by
  constructor
  · rintro ⟨pay,h,h',hf⟩
    omega
  · intro h
    exact ⟨max (prior+step) floorAmt, by omega⟩

--@ 45052 | 三项收入核实协议齐备仍差机动车所有权或无车声明核实，删去无车分支只遗漏无车申报 | §99E，三机关不可互代，检验协议覆盖功能，§211D资格另定
theorem verificationPartners (revenue transitional medical owns registry : Bool) :
    let income := revenue=true ∧ transitional=true ∧ medical=true
    let full := income ∧ registry=true
    let narrow := income ∧ (owns=true → registry=true)
    (narrow ∧ ¬full ↔ income ∧ owns=false ∧ registry=false) := by
  dsimp only
  grind

--@ 45053 45054 | 绩效年报年底公开与审前服务报告仅聚合且不可识别分开；合并发布同一数据时及时且已聚合仍不足 | §§99F(g)、99G(d)，合并发布为假设、可用数据已纳入，日期为同一序号；不把绩效截止日移用为审前报告自身期限
theorem aggregateReports (day decEnd : Nat) (aggregated identifiable : Bool) :
    let onTime := day≤decEnd
    let privateOK := aggregated=true ∧ identifiable=false
    (onTime ∧ aggregated=true ∧ ¬privateOK ↔ day≤decEnd ∧ aggregated=true ∧ identifiable=true) := by
  dsimp only
  grind


--@ 45049 | 主管分级从不到十五到至少十五人，增员引起升类恰在原低于十五且增后达到十五，十四加一亦计晋升 | §99B(1)(5)，固定正式主管及主管辖区口径不变，无减员或其他晋升，薪阶另检
theorem staffCrossing (staff newPosts : Nat) :
    let rank := fun (n : Nat) => if n≥15 then 2 else 1
    (rank (staff+newPosts)>rank staff ↔ staff<15 ∧ newPosts≥15-staff) ∧ rank (14+1)=2 := by
  dsimp only
  grind

--@ 44935 44936 | 高等、最高司法或地区法院法官有§21逮捕程序授权，仍须分别核具誓询问和投诉人签署等§22步骤 | §§21、22，三法院仅正列范围，投诉已书面化，犯罪初现且选令遵诉规，不当作其他司法人员无权
theorem complaintGates (supreme superior district oath subscribed : Bool) :
    let covered := supreme=true ∨ superior=true ∨ district=true
    let completed := covered ∧ oath=true ∧ subscribed=true
    (covered ∧ ¬completed ↔ covered ∧ (oath=false ∨ subscribed=false)) := by
  dsimp only
  grind

--@ 44948 44947 | §2C各特别章节参照§2B时，110章20与25节并非连续范围，误扩后会给21至24加上本条三日交存依据 | §2C列举，固定§2B适用的宣誓书交存检查，仅论该转引本身，不断言旧条现仍存在或排除独立依据
theorem specialCode (sectionNo day : Nat) :
    let actual := (sectionNo=20 ∨ sectionNo=25) ∧ day>3
    let broadened := sectionNo≥20 ∧ sectionNo≤25 ∧ day>3
    (broadened ∧ ¬actual ↔ 21≤sectionNo ∧ sectionNo≤24 ∧ day>3) := by
  dsimp only
  omega

--@ 44924 44907 | 检方书面材料仅有宣誓书而缺据发令状时，未走完§14该套文书，合式递交后罪责询问又仅留身份所涉部分 | §§14、20H，固定向州长提交书面材料、指称与认证齐，只有治安法官前宣誓书一路，讨论后续司法程序而非州长
theorem identityHearing (affidavit warrant identity : Bool) :
    let complete := affidavit=true ∧ warrant=true
    let prohibited := complete ∧ identity=false
    (affidavit=true ∧ ¬prohibited ↔ affidavit=true ∧ (warrant=false ∨ identity=true)) := by
  dsimp only
  grind

--@ 44927 44923 | 两州未结追诉方向不同，本州交出可等终结，接回他州在押者提前移交需双方约定 | §§20G、20K，固定有效请求，比较麻州作为两种角色下的裁量门槛，约定含返程及本州费用，未预断他州决定
theorem pendingHereOrThere (here pending imprisoned agreement : Bool) :
    let deferAsSender := here=true
    let earlyAsReceiver := (pending=true ∨ imprisoned=true) ∧ agreement=true
    (deferAsSender ∧ ¬earlyAsReceiver ↔ here=true ∧ ((pending=false ∧ imprisoned=false) ∨ agreement=false)) := by
  dsimp only
  grind

--@ 44931 44932 | 交出时没有放弃本州审判权；重新取回后§20O明许他罪审理的事实前提另须人已返回 | §§20O、P，限本州另罪，固定原有审判权，无特别约定，仅比较保留与该款触发
theorem trialRetention (outcome returned waiver : Bool) :
    let retained := outcome=true ∨ outcome=false
    let trialClause := returned=true ∨ waiver=true
    (retained ∧ ¬trialClause ↔ returned=false ∧ waiver=false) := by
  dsimp only
  grind

--@ 44915 44946 44949 | 可昼夜执行与免敲门两授权相互独立，已填昼夜令格式仍不能填平免敲门授权缺口 | §§2、2A、2D(b)(c)，固定夜间强制入住处、迫切风险指防止c.6E §1所定迫切伤害，免敲门签发条件已另核，比较缺失的单一授权
theorem twoPermissions (nightClause quietClause announced imminentRisk : Bool) :
    let execution := nightClause=true ∧ (announced=true ∨ quietClause=true ∨ imminentRisk=true)
    (nightClause=true ∧ ¬execution ↔ nightClause=true ∧ announced=false ∧ quietClause=false ∧ imminentRisk=false) := by
  dsimp only
  grind

--@ 44989 | 错误要求另犯罪和违反其他条件同时证成，会漏掉两个充分触发分支的对称差，后段危险或不遵守判断不变 | §58B前两句，已听证并符合释放来源，独立证据判断，比较假设合取与文本析取，未认定法院误用
theorem revocationCounterexample (crime otherCondition danger likelyBreach : Bool) :
    let laterGate := danger=true ∨ likelyBreach=true
    let lawful := (crime=true ∨ otherCondition=true) ∧ laterGate
    let wrong := crime=true ∧ otherCondition=true ∧ laterGate
    (lawful ∧ ¬wrong ↔ crime≠otherCondition ∧ laterGate) ∧ (wrong → lawful) := by
  dsimp only
  grind

--@ 44884 | 满足§100K证据基础后，以一般宽裁量假设允许一概驳回会扩大可驳回集，扩张点恰是没有重大反向顾虑的情形 | §100K(a)(b) 与 K.W. 判决，模型仅看驳回的必要门槛，排除§100K¼等专门路径，不将推定等同无条件给付
theorem presumptionBeyondText (clear factual objection : Bool) :
    let prima := clear=true ∧ factual=true
    let deniedGate := prima ∧ objection=true
    (prima ∧ ¬deniedGate ↔ clear=true ∧ factual=true ∧ objection=false) := by
  dsimp only
  grind

--@ 44879 44880 44882 | 过渡条款下仅因超过一笔少年裁定或定罪被拒可立即重提；超过两笔即使可重提仍未过两笔申请关 | §100F、G、I 与 St.2020 c.253 §120，固定多笔独立事件、同类、确实仅因数量被拒，区分重提和获准，日期序号
theorem refileNotAward (denied effective records : Nat) :
    let mayRefile := denied<effective ∧ records>1
    let countGate := records≤2
    (mayRefile ∧ countGate ↔ denied<effective ∧ records=2) ∧ (mayRefile ∧ ¬countGate ↔ denied<effective ∧ records≥3) := by
  dsimp only
  omega


def publicGround (writing continuing publicNeed : Bool) : Bool :=
  writing && continuing && publicNeed

def eitherGround (publicBasis efficientFinding : Bool) : Bool :=
  publicBasis || efficientFinding

def jointOnly (publicBasis efficientFinding : Bool) : Bool :=
  publicBasis && efficientFinding

def choices (ground decision : Bool) : Prop :=
  decision = true → ground = true

--@ 45081 42857 | 公共必要性和司法效率任一途径可开启延长裁量，误作合取恰漏二者异或，不会误开 | c.277 §1A 与 c.234A §41，Ventresco 409 Mass. 86–87。普通在任大陪审团，书面通知合格、调查在办与公共必要性分别检，效率为已认定，限理由门槛
theorem ventrescoXor (writing continuing publicNeed efficientFinding : Bool) :
    let pub := publicGround writing continuing publicNeed
    (eitherGround pub efficientFinding = true ∧ jointOnly pub efficientFinding = false ↔
      pub ≠ efficientFinding) ∧
    (jointOnly pub efficientFinding = true → eitherGround pub efficientFinding = true) := by
  cases writing <;> cases continuing <;> cases publicNeed <;> cases efficientFinding <;> decide

--@ 45081 42857 | 对同一事项，删去§1A保留效率路径不改变可选择的准驳集合，当且仅当公共路径未成立或效率路径已成立 | 已适用参与县，§1不一致排除不消灭法院认为可调和的授权，两依据外无其他入口，行政负担等不使裁量变为强制，删除是假设
theorem deletePublicBasis (pub efficiency : Bool) :
    (∀ granted : Bool, choices (eitherGround pub efficiency) granted ↔ choices efficiency granted) ↔
      pub=false ∨ efficiency=true := by
  unfold choices
  cases pub <;> cases efficiency <;> decide

--@ 45081 42857 | 观察到一次不延长不能证明授权模型等效，公共一路单独成立就是反例 | 固定合格通知及在办调查、效率未认定，仅为逻辑见证，不给真实案件指派该效率真值
theorem refusalObservation :
    choices (eitherGround true false) false ∧ choices (jointOnly true false) false ∧
    choices (eitherGround true false) true ∧ ¬choices (jointOnly true false) true := by
  unfold choices
  decide

--@ 45081 42857 42820 | 若条款不一致才失效，单以新法已适用就删旧路径的额外漏报需四条件同具 | c.234A §1、§41 和 c.277 §1A。新旧适用为参数，§1A与效率标准是否不一致作为法律判断外给，本案法院认为不冲突
theorem priorityFilter (newApplies inconsistent pub efficient : Bool) :
    let proper := (pub=true ∧ ¬(newApplies=true ∧ inconsistent=true)) ∨
      (newApplies=true ∧ efficient=true)
    let blunt := (pub=true ∧ newApplies=false) ∨ (newApplies=true ∧ efficient=true)
    (proper ∧ ¬blunt ↔ newApplies=true ∧ inconsistent=false ∧ pub=true ∧ efficient=false) := by
  dsimp only
  grind

--@ 45081 | 将延长之后才完成的行为一律视作新事项，会排除调查范围内且调查尚在进行的部分 | §1A，按本案连续行为，事项同一由独立认定，延长及完成日为六月日号，未把判例化为普遍充分条件
theorem ventrescoTiming (finished : Nat) (same live : Bool) :
    let withinScope := same=true ∧ live=true
    let dateFilter := withinScope ∧ finished≤19
    (withinScope ∧ ¬dateFilter ↔ same=true ∧ live=true ∧ 19<finished) ∧
    (finished=19+3 ∧ same=true ∧ live=true → withinScope ∧ ¬dateFilter) := by
  dsimp only
  grind


--@ 45071 45100 | Bristol 未在§1明列例外中。若同一次普通征召同时硬套45与50两个精确人数，候选规模无解，但均取23人 | c.277 §§1、2H 字面交集，假定首场重合且对象相同，未处理特别法与c.234A，不能据此推实务违法
theorem bristolOverlap (pool chosen : Nat) :
    let ordinary := pool=45 ∧ chosen=23
    let bristol := pool=50 ∧ chosen=23
    ¬(ordinary ∧ bristol) ∧ (ordinary ∨ bristol → chosen=23 ∧ (pool-chosen=22 ∨ pool-chosen=27)) := by
  dsimp only
  omega

--@ 45082 45094 45098 42828 | Suffolk与Norfolk的二十八日、Middlesex七十日均小于参与县十二周，若同一时点检验，叠加较短最低要求不改变可行日集 | c.277 §§2、2B、2F 与 c.234A §17，同起算的普通征召，排除特殊大陪审团加速，比较日期投影不等同文书种类
theorem leadTimes (notice : Nat) :
    ((notice≥12*7 ∧ notice≥70 ∧ notice≥28) ↔ notice≥84) ∧ (notice≥70 ∧ ¬(notice≥12*7) ↔ 70≤notice ∧ notice≤83) ∧ (notice≥28 ∧ ¬(notice≥70) ↔ 28≤notice ∧ notice≤69) := by
  omega

--@ 45093 42828 | 经总检察长书面申请和高院首席必要性证明的特殊大陪审团可以少于十二周召集，未选加速时仍留通常时间门槛 | §2A及c.234A §17，固定同一文书阶段、合法提前安排及已适用县，不自动赋予加速，任期另论
theorem specialVenire (days : Nat) (request certificate expedite : Bool) :
    let eligible := request=true ∧ certificate=true
    let ok := eligible ∧ (expedite=true ∨ days≥84)
    (ok ∧ days<84 ↔ request=true ∧ certificate=true ∧ expedite=true ∧ days≤83) := by
  dsimp only
  grind

--@ 45082 | 固定名单39加三个2，若只按数量从45人中取23，波士顿候选最少17人；把提名比例照搬为最终构成得不到整数 | §2，仅按该条原始候选数、悉数到场，无排除，非实际配额，不论参与县后续法
theorem suffolkSeats (boston other : Nat) :
    boston+other=23 ∧ boston≤39 ∧ other≤2+2+2 → boston≥17 ∧ 45*boston≠23*39 := by
  omega

--@ 45095 45096 45097 45099 | Hampden、Plymouth、Essex每轮四十五人，Worcester五十人，三轮各取二十三时两组候选差十五人次，落选合计差亦同 | §§2C、2D、2E、2G，按一五九月原列三轮，无重叠延期与补召，纯文本名额人次，不作现行年度需求
theorem fourMonthPool (hampden plymouth worcester essex : Nat) :
    hampden=3*45 ∧ plymouth=3*45 ∧ worcester=3*50 ∧ essex=3*45 →
      worcester-hampden=15 ∧ worcester-3*23=(plymouth-3*23)+15 ∧
      hampden+plymouth+worcester+essex-4*3*23=279 := by
  omega

--@ 45113 45099 45100 | §3A票箱程序列到§2F，未直接点名§2G与§2H，即使两者仍各要求选23名 | §§2G、2H、3A，将A至H按1至8编码，只问列举，不将遗漏解释为禁止抽签或当然排除§1
theorem enumerationGap (suffix : Nat) :
    let listed := 1≤suffix ∧ suffix≤6
    let pool := if suffix=7 then 45 else 50
    (suffix≥1 ∧ suffix≤8 ∧ ¬listed ↔ suffix=7 ∨ suffix=8) ∧ ((suffix=7 ∨ suffix=8) → pool≥23) := by
  dsimp only
  grind

--@ 45094 45097 42857 42820 | 三月普通任期与c.277四月、六月底期分别差一、三月。若不一致条款在参与县停止生效且未延长，两种具体底期差异归零 | §§2B、2E及c.234A §§1、41，假定同一普通团且确属不一致，只比较基础月数，不及候补、接替、特别团及法院延长
theorem quarterTerms (extension : Nat) (applied incompatible : Bool) :
    let base := fun (m : Nat) => if applied=true ∧ incompatible=true then 3 else m
    ((base 6=base 4) ↔ applied=true ∧ incompatible=true) ∧
    ((3+extension=4 ↔ extension=1) ∧ (3+extension=6 ↔ extension=3)) := by
  dsimp only
  grind

--@ 45101 45114 45094 | Middlesex 三十五名候选中未能使用十三名起低于二十三，需要补足；补召应向陪审专员致函，不能套其他县一般可用的治安官途径 | §§2B、3、4，按文本假定形成短缺前无替换，三十五人均系该批，人数为差额，不决其他补召
theorem shortPanel (lost : Nat) (middlesex : Bool) :
    let shortage := 35-lost<23
    let juryLetter := middlesex=true ∧ shortage
    (juryLetter ↔ middlesex=true ∧ lost≥13) ∧ (lost≤35 → 23-(35-lost)=lost-12) := by
  dsimp only
  grind

--@ 45125 45140 45113 | 若二十三人全部到齐，首二与余二十一分段宣誓，选择良心确认只改变实际宣誓人数，不改变入团总数 | §§3A、5、6，固定无额外阻碍，良心顾虑者均选择确认，前二按字母表选出
theorem affirmation (first later : Nat) :
    first≤2 ∧ later≤21 → 2-first+(21-later)+(first+later)=23 ∧ (2-first+(21-later)=23 ↔ first=0 ∧ later=0) := by
  omega

--@ 45072 45074 | 同庭期解散后可召回的大陪审员，若本团已起诉，不得转任该案审判陪审员 | §§11、14，固定无期休庭前已解散，召回依命令，审判禁仅同案
theorem reconveneNotTrial (sameSitting ordered indicted sameCase : Bool) :
    let returnGate := sameSitting=true ∧ ordered=true
    let trialBar := indicted=true ∧ sameCase=true
    (returnGate ∧ ¬trialBar ↔ sameSitting=true ∧ ordered=true ∧ (indicted=false ∨ sameCase=false)) := by
  dsimp only
  grind

--@ 45075 | 律师可在场不能向大陪审团抗辩，律师不能出席亦非证人拒到理由 | §14A，固定证人合法应召、拒到仅因律师缺席，言行为到场后向陪审团异议或陈词
theorem counselSilence (available refuses objects argues : Bool) :
    let defect := (available=false ∧ refuses=true) ∨ (available=true ∧ (objects=true ∨ argues=true))
    ¬defect ↔ ((available=true ∧ objects=false ∧ argues=false) ∨ (available=false ∧ refuses=false)) := by
  dsimp only
  grind

--@ 45076 | 未起诉者最终决定不诉即日回报与第二庭期届满两条释放路线不同，证人被阻例外只挡后一条 | §15，固定无其他羁押令、不适用次条例外、未起诉，被阻系法院认定的列举理由
theorem twoDischargeRoutes (sittings : Nat) (noBill impediment : Bool) :
    let releaseGate := noBill=true ∨ (sittings≥2 ∧ impediment=false)
    (releaseGate ∧ impediment=true ↔ noBill=true ∧ impediment=true) ∧ (releaseGate ∧ sittings<2 ↔ noBill=true ∧ sittings<2) := by
  dsimp only
  grind


--@ 45166 45167 | 指定既有县团与特设全州团分流，邻县额外抽取只有特设且主持法官裁量时在§4明列 | c.277B §§3、4，固定§3咨询、授权已成，在固定库标示效力期内，只检该条所增入口，未处理县原有选任权
theorem statewideSource (special adjacent allowed : Bool) :
    let fromNeighbor := special=true ∧ adjacent=true ∧ allowed=true
    (adjacent=true ∧ ¬fromNeighbor ↔ adjacent=true ∧ (special=false ∨ allowed=false)) := by
  dsimp only
  grind

--@ 45168 45081 42857 | 特设全州团超过十八月要有完成在办调查的公共必要性，机械复制普通二择一会额外放行仅有效率理由的情形 | c.277B §5 明文必要条件对照 c.277 §1A 及 c.234A §41。固定在期间内已特设、合式书面通知与在办调查，未判两交叉条款是否另需效率认定
theorem statewideBoundary (months : Nat) (necessity efficiency : Bool) :
    let explicitGate := months≤18 ∨ necessity=true
    let imported := months≤18 ∨ necessity=true ∨ efficiency=true
    (imported ∧ ¬explicitGate ↔ months>18 ∧ necessity=false ∧ efficiency=true) := by
  dsimp only
  grind

--@ 45169 45171 | 同一事项另有管辖的机构不因全州团介入而失权，地方检察官到场不替代总检察长或助理每次到场 | c.277B §§6、8，限固定库标示期间，无另法优先，固定地方检察官到场，授权起诉不作强制
theorem statewideParallel (ag assistant jurisdiction outsideOverride : Bool) :
    let parallelGate := jurisdiction=true ∧ outsideOverride=false
    let attendance := ag=true ∨ assistant=true
    (parallelGate ∧ ¬attendance ↔ jurisdiction=true ∧ outsideOverride=false ∧ ag=false ∧ assistant=false) := by
  dsimp only
  grind

--@ 45079 45083 45084 | 可按法律效果略述行为不消除必要时间地点或手段，仅在两者均非要素时方能一并援引省略 | §§18、20、21，固定凭法律效果充分交代其余事实，地点时间合并为任一属必要要素，未代替诉规和宪法通知
theorem essentialOmissions (effect temporal means : Bool) :
    let brief := effect=true
    let omitWhen := temporal=false
    let omitHow := means=false
    (brief ∧ ¬(omitWhen ∧ omitHow) ↔ effect=true ∧ (temporal=true ∨ means=true)) := by
  dsimp only
  grind

--@ 45080 45107 | 被告化名后查明真名应记载，与无关第三人姓名无实质误写不能据以无罪可同时发生 | §§19、35第二句，固定起诉时声明不知真名且仅化名，末项检第三人错误独立，不把两类不利处分混同
theorem erroneousName (discovered entered immaterial : Bool) :
    let incomplete := discovered=true ∧ entered=false
    let noAcquittal := immaterial=true
    (noAcquittal ∧ ¬incomplete ↔ immaterial=true ∧ (discovered=false ∨ entered=true)) := by
  dsimp only
  grind

--@ 45085 45107 | 文书错述的非实质认定需要同一性明确且无损辩护，一般指证不符的禁开释规则另要罪名要素正确 | §§22、35第一句，固定同一变异且两条所涉影响标准一致，仅对照各充分条件，不倒推出应开释
theorem varianceProtection (identity prejudice elements : Bool) :
    let first := identity=true ∧ prejudice=false
    let second := elements=true ∧ prejudice=false
    ((first ∧ ¬second) ∨ (second ∧ ¬first)) ↔ prejudice=false ∧ identity≠elements := by
  dsimp only
  grind

--@ 45086 45087 | 泛称金钱足以容纳任意正数额的合格票据证明，不自动支持超过特定价值门槛，临界等额归不超过一侧 | §§23、24，限法定价额分档且所示金额一致，检验描述与真值，不替代证明责任
theorem moneyThreshold (amount threshold : Nat) :
    let general := amount>0
    let premium := amount>threshold
    (general ∧ ¬premium ↔ amount≥1 ∧ amount≤threshold) ∧ (amount=threshold → ¬premium) := by
  dsimp only
  omega

--@ 45088 45090 | 涉动物的财物损害指控可用俗名省年龄等，若同时省所有人仍要独立识别行为 | §§25、27，固定同一动物财损，行为识别事实另判，两条件分别看明文简化路径
theorem animalDescription (commonName identified : Bool) :
    let noDetails := commonName=true
    let omitOwner := identified=true
    (noDetails ∧ ¬omitOwner ↔ commonName=true ∧ identified=false) := by
  dsimp only
  grind

--@ 45089 45112 | affray 用语包含二人以上公共场所斗殴及使合法在场者恐惧，公共地点可泛称仍不省恐惧要素 | §§26、39，仅解释起诉书词义，假定无更细法定地点定义，非判定罪
theorem affrayMeaning (fighters : Nat) (publicPlace terror : Bool) :
    let locationGate := publicPlace=true
    let affray := fighters≥2 ∧ publicPlace=true ∧ terror=true
    (locationGate ∧ ¬affray ↔ publicPlace=true ∧ (fighters≤1 ∨ terror=false)) := by
  dsimp only
  grind

--@ 45091 45092 45118 | 普通司法程序可只述构成犯罪部分，刑案伪证须额外指出宣誓法院或人员；称被告实施行为已涵责任主张 | §§28、29、43，固定刑案，保留基础犯罪概要，限文字充分性，不判事实责任
theorem substanceAlleged (substance component act forum : Bool) :
    let generic := (substance=true ∨ component=true) ∧ act=true
    let particular := generic ∧ forum=true
    (generic ∧ ¬particular ↔ (substance=true ∨ component=true) ∧ act=true ∧ forum=false) := by
  dsimp only
  grind

--@ 45102 45103 | 诈害意图可泛称且同一项指控容许不同意图备选，误作并列证明只在仅一项有证据时缩窄 | §§30、31，固定同罪两备择意图且任一均足，假设损害或诈骗为要素，不推可判有罪或陪审一致性
theorem alternativeIntent (injure defraud : Bool) :
    let alternatives := injure=true ∨ defraud=true
    let joint := injure=true ∧ defraud=true
    (alternatives ∧ ¬joint ↔ injure≠defraud) ∧ (joint → alternatives) := by
  dsimp only
  grind

--@ 45104 45083 | 起诉前期间概称多次行为可共用此前期间，跨越入罪日时却不能据标题默认整段都在入罪后 | §§20、32，日序号，固定起诉前紧邻区间、无其他时地记载、未超时效，检验默认含义和实际日期的相容性
theorem captionDates (start found criminalized : Nat) (nonempty : start<found) :
    let intervalOK := ∀ day : Nat, start≤day → day<found → criminalized<day
    intervalOK ↔ criminalized<start := by
  dsimp only
  constructor
  · intro h
    exact h start (by omega) nonempty
  · intro hs day hstart _
    omega

--@ 45105 45106 | 明知等方式描述非要素时可省，身份文字错误若不利被告不能单靠§33安全港；可透过明细补足的另项缺漏另检 | §§33、34，方式仅限如 wilfully，身份限职衔住地，明细仅看其他缺失描述，不替代必要要素
theorem unneededWords (element prejudice particulars : Bool) :
    let safe33 := element=false ∧ prejudice=false
    let recoverable34 := particulars=true
    (recoverable34 ∧ ¬safe33 ↔ particulars=true ∧ (element=true ∨ prejudice=true)) := by
  dsimp only
  grind

--@ 45109 45118 45119 | 指称伪证已成的教唆案，刑事案中确认等同宣誓，但仍需法庭与故意教唆的叙述；未称已成则按实质概述 | §§36、43、44，变量含既已陈述的确认或宣誓以及场所，刑案基础罪概要完备，未推审判证明
theorem affirmedPerjury (completed oath affirmation namedCourt wilful : Bool) :
    let proper := completed=false ∨ ((oath=true ∨ affirmation=true) ∧ namedCourt=true ∧ wilful=true)
    ¬proper ↔ completed=true ∧ ((oath=false ∧ affirmation=false) ∨ namedCourt=false ∨ wilful=false) := by
  dsimp only
  grind

--@ 45110 45163 | 法定范本未否定例外可解除所述完整定义顾虑，其他合法格式并未排除，适用投诉和公诉书 | §§37、79，限例外未写入设罪条款或仅交叉引用、且不取第三句独立许可，其他格式限独立获法认可
theorem statutoryPleading (annexed other omitting essential : Bool) :
    let usable := annexed=true ∨ other=true
    let needNegative := essential=true ∧ omitting=false
    (usable ∧ ¬needNegative ↔ (annexed=true ∨ other=true) ∧ (essential=false ∨ omitting=true)) := by
  dsimp only
  grind

--@ 45111 45106 | 94C列举分发案可省受领人和数量，不排被告取得明细的权利，省略可补项目本身不使起诉欠缺 | §§38、34，固定一般分发、无数量加重要件、其余齐，限起诉简式，不及后段辩护举证分配
theorem particularsRight (omitName omitAmount requested supplied : Bool) :
    let simplified := omitName=true ∨ omitAmount=true
    let particularsGap := requested=true ∧ supplied=false
    (simplified ∧ particularsGap ↔ requested=true ∧ supplied=false ∧ ¬(omitName=false ∧ omitAmount=false)) := by
  dsimp only
  grind

--@ 45116 45117 45135 | 财物已被盗或侵占时，对收赃人无需先证明前手获罪，地点可借用基础盗窃或侵占地 | §§41、42、58A，固定明知收受、c.266 §60、基础行为已独立证明，排除善意购买及其他地域，未从起诉描述推出实体罪
theorem stolenGoods (stolen embezzled venue convicted : Bool) :
    let underlying := stolen=true ∨ embezzled=true
    let allowed := underlying ∧ venue=true
    let stricter := allowed ∧ convicted=true
    (allowed ∧ ¬stricter ↔ underlying ∧ venue=true ∧ convicted=false) := by
  dsimp only
  grind

--@ 45120 45163 | §45所指特定罪名，姓名与可指认二者择一满足该简式对象要求，备选法定形式仍存在 | §§45、79，限 c.272 §35 文书历史用语，按是否已述行为分支，不处理实体适用性或私人行为合宪性
theorem formNotGuilt (named referred behavior otherForm : Bool) :
    let concise := (named=true ∨ referred=true) ∧ behavior=true
    let authorized := concise ∨ otherForm=true
    (authorized ∧ ¬concise ↔ ((named=false ∧ referred=false) ∨ behavior=false) ∧ otherForm=true) := by
  dsimp only
  grind


--@ 45122 45123 | 未认罪进入审前步骤，普通起诉瑕疵未依规动议可失权，未控罪或未示管辖不能一并处理 | §§47、47A，资本起诉程序文本，未认罪者，失权认定在审前期限后，正当理由获准救济另给，不推任何刑罚
theorem pleaAndObjection (guilty jurisdiction offense timely relief : Bool) :
    let proceed := guilty=false
    let waived := jurisdiction=false ∧ offense=false ∧ timely=false ∧ relief=false
    (proceed ∧ timely=false ∧ ¬waived ↔ guilty=false ∧ timely=false ∧ (jurisdiction=true ∨ offense=true ∨ relief=true)) := by
  dsimp only
  grind

--@ 45128 45129 | 变更审判地点时移交新县羁管不决定承办检方，原县检方仍可能继续办理 | §§53、54，固定依诉规同时移送和变更地点、在押，两县不同，哪方主审已确定
theorem transferredAuthority (origin destination : Nat) (newProsecutor : Bool) (different : origin≠destination) :
    let prosecutor := if newProsecutor then destination else origin
    let keeper := destination
    (prosecutor=keeper ↔ newProsecutor=true) ∧ (prosecutor=origin ↔ newProsecutor=false) := by
  dsimp only
  grind

--@ 45130 45131 | 谋杀案移审，指定律师报酬按原起诉县，已付且获核准的合理开销归州，新的羁押县不随之接收这两笔 | §§55–56文字，对无力自聘者，固定获准金额、发生并已付、变更地点，不推实际拨付或取代c.211D制度
theorem defenseLedgers (fee expense : Nat) (approved : Bool) :
    let countyCost := fee
    let stateCost := if approved then expense else 0
    let receivingCounty := 0
    (countyCost+stateCost+receivingCounty=fee+expense ↔ approved=true ∨ expense=0) := by
  dsimp only
  grind

--@ 45136 45139 | 电子数据案以行为人与数据物理位置为入口，通信案看起点终点，单一目的地查询不能通用 | §§58A½、59A，分别固定列举案件及某一候选地域，地理单元一致为比较假设，仅看此处地点许可
theorem locationNotEndpoints (actor data sender recipient : Bool) :
    let dataGate := actor=true ∨ data=true
    let communicationGate := sender=true ∨ recipient=true
    (communicationGate ∧ ¬dataGate ↔ (sender=true ∨ recipient=true) ∧ actor=false ∧ data=false) ∧ (recipient=false ∧ communicationGate ↔ recipient=false ∧ sender=true) := by
  dsimp only
  grind

--@ 45137 | 受托侵占案仅查任命法院与行为地会遗漏设立文书登记地或侵占后持有地 | §58B，c.266 §57，固定相关财产、时间地点外给，限本条四种地点
theorem fiduciaryVenue (probate deed later conduct : Bool) :
    let allVenues := probate=true ∨ deed=true ∨ later=true ∨ conduct=true
    let short := probate=true ∨ conduct=true
    (allVenues ∧ ¬short ↔ probate=false ∧ conduct=false ∧ (deed=true ∨ later=true)) := by
  dsimp only
  grind

--@ 45138 45146 | 虚假借贷中仅途经财物与仅发生抵押交割分属不同地点依据，§62C 不能漏交割地或故意虚假文件登记地 | §§59、62C，比较各自适格罪名，固定候选县无其他虚假陈述、行为、产权地及款项控制依据，行为地是否成立另判
theorem fraudVenues (transit closing filed : Bool) :
    let pretence := transit=true
    let mortgage := closing=true ∨ filed=true
    ((pretence ∧ ¬mortgage) ∨ (mortgage ∧ ¬pretence) ↔ (transit=true ∧ closing=false ∧ filed=false) ∨ (transit=false ∧ (closing=true ∨ filed=true))) := by
  dsimp only
  grind

--@ 45144 45145 | 违反保护令可选原令签发地和违法地，跟踪指控须有构成行为；两罪同一地区仅据这些路径均过关须集合相交 | §§62A、B，同一候选地区，固定209A刑事违反与跟踪各自充足，不推合并起诉
theorem parallelCharges (order violation stalkingAct : Bool) :
    let a := order=true ∨ violation=true
    let b := stalkingAct=true
    ((a ∧ b) ↔ (order=true ∧ stalkingAct=true) ∨ (violation=true ∧ stalkingAct=true)) ∧ (a ∧ ¬b ↔ a ∧ stalkingAct=false) := by
  dsimp only
  grind

--@ 45147 | 把未满十六岁或较早报告的延后起算误用于27年佐证门槛，会漏掉发生后逾27年而延后起点起不过27年的案件 | §63 两段及 Buono，固定两段均列的 c.265 §22A，适用修改后佐证要求、无旧时效问题，按年月同日，报告及十六岁日距案发为月数
theorem buonoSeparateClock (file report sixteen : Nat) :
    let anchor := min report sixteen
    let evidenceGate := file>27*12
    let wrong := file>anchor+27*12
    (evidenceGate ∧ ¬wrong ↔ 325≤file ∧ file≤report+324 ∧ file≤sixteen+324) ∧ (wrong → evidenceGate) := by
  dsimp only
  omega

--@ 45147 | 案发后三十年起诉且报告在案发五年后、十六岁在六年后，延后算法只计二十五年；仅专家意见或未交大陪审团不能通过本项佐证检验 | §63及 Buono，日期为另设复现例，非判例原案。独立佐证内容及可采性另判，专家限心理健康专业人员
theorem buonoWitness (independent admissibleEvidence solelyOpinions presented : Bool) :
    let wrongMonths := 360-min 60 72
    let sufficientGate := independent=true ∧ admissibleEvidence=true ∧ solelyOpinions=false ∧ presented=true
    (360>324 ∧ wrongMonths=300 ∧ wrongMonths≤324) ∧ (¬sufficientGate ↔ independent=false ∨ admissibleEvidence=false ∨ solelyOpinions=true ∨ presented=false) := by
  dsimp only
  grind

--@ 45147 45148 | 普通六年期末一份及时的公司金钱罚起诉若因形式撤销，另可在撤销后一年重提而超原六年期限 | §§63、64，适用普通六年、无扣除期、仅形式中止分支、同一事由，经过自然月同日
theorem corporateRefiling (first abated second : Nat) :
    let saved := first≤72 ∧ first≤abated ∧ abated≤second ∧ second≤abated+12
    (saved ∧ second>72 ↔ first≤72 ∧ first≤abated ∧ max abated 73≤second ∧ second≤abated+12) ∧ (72≤72 ∧ 84≤72+12 ∧ 84>72) := by
  dsimp only
  omega

--@ 45149 45150 45151 | 在押谋杀案起诉书即送与重罪被告免费副本不依请求，终身刑案陪审名单及必要证人程序须本人或律师要求 | §§65–67，固定谋杀重罪可判终身，名单仅在押分支，备选具结者不推被押专条，未及死刑
theorem differentDocuments (custody bound prisoner counsel : Bool) :
    let serveNow := custody=true
    let freeCopy := custody=true ∨ bound=true
    let juryList := custody=true ∧ (prisoner=true ∨ counsel=true)
    (serveNow ∧ freeCopy ∧ ¬juryList ↔ custody=true ∧ prisoner=false ∧ counsel=false) ∧ (freeCopy ∧ ¬serveNow ↔ custody=false ∧ bound=true) := by
  dsimp only
  grind

--@ 45152 45155 44975 | 检方签发传票与书记员效力相同不改变非重罪证人单纯无力提供保证人不得因此入狱、应据自具结释放的限制 | c.277 §§68、70及c.276 §49，固定普通刑案、已要求加保且本人愿自具结，无例外，重罪不自动收押
theorem witnessSecurity (ag da clerk unable felony : Bool) :
    let force := ag=true ∨ da=true ∨ clerk=true
    let protectedWitness := unable=true ∧ felony=false
    (force ∧ protectedWitness ∧ clerk=false ↔ (ag=true ∨ da=true) ∧ clerk=false ∧ unable=true ∧ felony=false) := by
  dsimp only
  grind

--@ 45157 45158 | 检方申请搁置需签署的书面理由和前科说明，适格案件改民事由当事人口头提议但检方书面附理由异议可阻断 | §§70B、C，固定提审时适格同案、各自按时动议，搁置无另法，书面理由含已归档，仅检门槛
theorem filingOrCivil (reasons priorRecord objects written grounds : Bool) :
    let fileGate := reasons=true ∧ priorRecord=true
    let civilGate := ¬(objects=true ∧ written=true ∧ grounds=true)
    (fileGate ∧ ¬civilGate ↔ reasons=true ∧ priorRecord=true ∧ objects=true ∧ written=true ∧ grounds=true) := by
  dsimp only
  grind

--@ 45158 | 改按民事违章后，未另定民事罚款的五千美元上限与不得监禁分别检查，另定罚款不能机械受此上限 | §70C，固定非排除案、裁量已行使且认定负责，另有罚款依据时其数额未审查，赔偿另计
theorem decriminalizedConsequences (fine jail : Nat) (otherFine : Bool) :
    let condition := jail=0 ∧ (otherFine=true ∨ fine≤5000)
    ¬condition ↔ jail>0 ∨ (otherFine=false ∧ fine≥5001) := by
  dsimp only
  grind

--@ 45160 | 审前羁押逾六个月后终局无罪或未审释放，若本人或律师同意或请求延迟则不能按本条补偿，计期仅超额部分 | §73，固定起诉后连续完整月、法官已批准其余条件，受雇者取不超24月等长期间，不推具体补偿金额
theorem excessConfinement (months : Nat) (self lawyer : Bool) :
    let covered := if self || lawyer then 0 else months-6
    (covered>0 ↔ months>6 ∧ self=false ∧ lawyer=false) ∧ (months≤30 → covered≤24) := by
  dsimp only
  cases self <;> cases lawyer <;> simp <;> omega

--@ 45162 44983 44984 | 一般刑事程序不阻另诉与完成特定受偿和解手续后永久阻诉，可依本可维持前提协调 | c.277 §78与 c.276 §§55–56，固定原请求无其他瑕疵、符合和解的轻罪、两类命令均需，比较特别阻断与单独程序
theorem otherwiseMaintainable (criminal satisfied ordered filed delivered : Bool) :
    let special := satisfied=true ∧ ordered=true ∧ filed=true ∧ delivered=true
    let ordinary := criminal=true ∧ ¬special
    (ordinary ↔ criminal=true ∧ (satisfied=false ∨ ordered=false ∨ filed=false ∨ delivered=false)) ∧ ¬(ordinary ∧ special) := by
  dsimp only
  grind


--@ 45172 45186 | 高院已列后序案件因未成年被害人或预期证人而应优先，符合儿童最佳利益且无其他优先案时需检查调整顺序 | §§1、16F，仅两案，同一庭期，另一普通案，排序变更仍需法院示因命令，未把最佳利益不符时的例外当作禁止
theorem priorityConflict (ordinary child : Nat) (victim witness againstInterest : Bool) :
    let priority := (victim=true ∨ witness=true) ∧ againstInterest=false
    (priority ∧ ordinary<child ↔ ordinary<child ∧ againstInterest=false ∧ ¬(victim=false ∧ witness=false)) := by
  dsimp only
  grind

--@ 45186 | 若申请延期，检察官说明控方及儿童意见并及影响，并不代替法院裁定前的书面事实认定 | §16F，固定适格儿童案件，按事件先后，陈述含三项，不论延期是否获准
theorem impactFindings (findings orderDay : Nat) (stateView childView impact : Bool) :
    let complete := stateView=true ∧ childView=true ∧ impact=true
    let proper := complete ∧ findings<orderDay
    (complete ∧ ¬proper ↔ complete ∧ orderDay≤findings) := by
  dsimp only
  grind

--@ 45173 | 夜间界于日落一小时后与次日日出一小时前，比日落至日出少两小时，恰少在哪两段可刻画 | §10，当地平太阳时、跨日展开为分钟，两个整点端值不在样本中，日出相距超两小时
theorem nightWindow (setMin riseMin act : Nat) (h : setMin+120<riseMin ∧ act≠setMin+60 ∧ act+60≠riseMin) :
    let night := setMin+60<act ∧ act+60<riseMin
    (setMin<act ∧ act<riseMin ∧ ¬night ↔ (setMin<act ∧ act<setMin+60) ∨ (act+60>riseMin ∧ act<riseMin)) ∧ ((riseMin-60)-(setMin+60)=riseMin-setMin-120) := by
  dsimp only
  omega

--@ 45174 45176 | 先驳定向无罪动议后陪审定罪的更新动议可打开包含罪裁量，部分无罪后余部独立成罪是另一入口 | §§11、12，固定重罪、陪审有罪且先前动议被拒、包含罪可识别，余部须法院认定，未将两种处置混同
theorem residualVerdict (renewed split substantial : Bool) :
    let motionRoute := renewed=true
    let residual := split=true ∧ substantial=true
    ((motionRoute ∧ ¬residual) ∨ (residual ∧ ¬motionRoute) ↔ (renewed=true ∧ (split=false ∨ substantial=false)) ∨ (renewed=false ∧ split=true ∧ substantial=true)) := by
  dsimp only
  grind

--@ 45175 | 累犯加重指控在首阶段遮蔽，原罪认罪或审判有罪后才问前科，否认且未放弃时有另行陪审权 | §11A，固定指控及加重条件成立，证人信用弹劾例外另计，是否保留原陪审团由法院裁量
theorem separatePrior (guiltyPlea guiltyFinding denied waived : Bool) :
    let inquire := guiltyPlea=true ∨ guiltyFinding=true
    let jury := inquire ∧ denied=true ∧ waived=false
    (inquire ∧ ¬jury ↔ inquire ∧ (denied=false ∨ waived=true)) ∧ (jury → inquire) := by
  dsimp only
  grind

--@ 45178 45160 | 裁决无罪免羁押费用，不足半年仍不能走超期补偿；未起诉因而释放亦属免付范围 | c.278 §14及 c.277 §73，固定羁押中终局释放，仅两种原因，无本人或律师要求延期，批准等另验
theorem costsAndCompensation (months : Nat) (acquittal noIndictment : Bool) :
    let noFees := acquittal=true ∨ noIndictment=true
    let excess := acquittal=true ∧ months>6
    (noFees ∧ ¬excess ↔ (acquittal=true ∧ months≤6) ∨ (acquittal=false ∧ noIndictment=true)) := by
  dsimp only
  grind

--@ 45179 44876 | 市镇获任代表在地区法院为条例案撤诉可触发§100C第二段审查，但并无自动封存 | §15和 c.276 §100C，固定已有效行使 nolle prosequi 的刑事市镇案件，未处理一般民事条例
theorem municipalTermination (townCounsel appointee justice : Bool) :
    let power := townCounsel=true ∨ appointee=true
    let sealing := power ∧ justice=true
    (power ∧ ¬sealing ↔ power ∧ justice=false) := by
  dsimp only
  grind

--@ 45180 | 少年机构内案件申请调到重要证人，已有律师时以书面证明为途径，无律师时改由法官判别，不能以后一项普遍替代前一项 | §16，固定在押人受审与证人同机构，重要性变量含正式认定，押送返回另检
theorem inmateWitness (counsel certified judge : Bool) :
    let usable := (counsel=true ∧ certified=true) ∨ (counsel=false ∧ judge=true)
    (judge=true ∧ ¬usable ↔ judge=true ∧ counsel=true ∧ certified=false) := by
  dsimp only
  grind

--@ 45181 45182 45183 | 条文字面普通公众排除与经请求排除全体旁听者要件不同，夫妻案裁量、未满十八受害人与书面放弃分别检查 | §§16A–C，仅对照历史成文触发，固定列举性犯罪，夫妻项限地区法院刑案独立场景，不主张自动闭庭合宪，见Globe
theorem courtroomBranches (age : Nat) (districtSpousal request waiver : Bool) :
    let publicBranch := age<18 ∨ districtSpousal=true
    let allBranch := request=true ∧ waiver=true
    (publicBranch ∧ ¬allBranch ↔ (age<18 ∨ districtSpousal=true) ∧ (request=false ∨ waiver=false)) := by
  dsimp only
  grind

--@ 45184 45181 | 无其他障碍时，十五至十七岁仍落在未满十八措辞但不满足替代作证的未满十五门槛，低龄还须心理创伤风险认定 | §§16A、16D，固定两者共同列举事项且受害人作证、已听证，两个风险按优势证明，文本筛查不替代对质权或公开审判
theorem alternativeTestimony (age : Nat) (openTrauma accusedTrauma : Bool) :
    let alternative := age<15 ∧ (openTrauma=true ∨ accusedTrauma=true)
    (age<18 ∧ ¬alternative ↔ (15≤age ∧ age<18) ∨ (age<15 ∧ openTrauma=false ∧ accusedTrauma=false)) := by
  dsimp only
  grind

--@ 45188 45205 | 不得在不给撤回机会时超过认罪请求，未获律师且无有效放弃者另在量刑前可撤回，即使拟处分不超请求 | §§18、29B，固定有律师权、明确两项均缺且真实认罪，有确定建议，处分为同类可比数，未解释§29B析取的边缘个案
theorem withdrawalOptions (offer proposed : Nat) (before counsel waived : Bool) :
    let exceeded := proposed>offer
    let preSentence := before=true ∧ counsel=false ∧ waived=false
    (preSentence ∧ ¬exceeded ↔ proposed≤offer ∧ before=true ∧ counsel=false ∧ waived=false) := by
  dsimp only
  grind

--@ 45188 | 决定放弃陪审权前已裁的动议并不因尚在二十一日内即能再提，未裁者又有正当理由例外 | §18末段，固定指定基层法院，时钟自记入是否放弃决定起，裁量已依实质正义准许另给
theorem waiverMotionWindow (days : Nat) (decided justice goodCause : Bool) :
    let refiling := (decided=true ∧ justice=true) ∨ (decided=false ∧ (days≤21 ∨ goodCause=true))
    (days≤21 ∧ ¬refiling ↔ days≤21 ∧ decided=true ∧ justice=false) ∧ (days>21 ∧ decided=false ∧ refiling ↔ days>21 ∧ decided=false ∧ goodCause=true) := by
  dsimp only
  grind

--@ 45191 45215 45216 | 高院事实争议合法选择法官审理才离开陪审分支，若仍陪审，两种誓词均因良心异议可改用确认 | §§2、4、5，capital仅誓词分类标签，代码0无法定陪审、1普通、2特殊、3确认，不涉及刑罚
theorem criminalJurorOaths (bench capital scruple : Bool) :
    let code := if bench then 0 else if scruple then 3 else if capital then 2 else 1
    (code=3 ↔ bench=false ∧ scruple=true) ∧ (code=2 ↔ bench=false ∧ scruple=false ∧ capital=true) := by
  dsimp only
  cases bench <;> cases capital <;> cases scruple <;> decide

--@ 45194 44961 | 初步程序有辩方证人仍可本人不作证，后者不得转为检方不利评论依据，另保护放弃审查或未提证据 | §23及c.276 §38，固定指定法院审理，辩方证人已依序询问，界定三项禁用事实，不作一般沉默权结论
theorem silenceAtHearing (testified waiver defenseEvidence : Bool) :
    let protectedFact := testified=false ∨ waiver=true ∨ defenseEvidence=false
    (defenseEvidence=true ∧ waiver=false ∧ protectedFact ↔ defenseEvidence=true ∧ waiver=false ∧ testified=false) := by
  dsimp only
  grind

--@ 45197 45203 | 公诉方针对准许排证的基层案与高院审前案明列路径不同，后者允许双方申请；被告不服终判另论 | §§28、28E，固定适格当事人、审前准排证或被告受不利终判二选一，仅查明文路径，不推可绕过诉规及分案
theorem appealSource (district state finalJudgment : Bool) :
    let ordinary := state=false ∧ finalJudgment=true
    let appeal := state=true ∧ district=true ∧ finalJudgment=false
    let apply := district=false ∧ finalJudgment=false
    ¬(appeal ∧ apply) ∧ (¬ordinary ∧ ¬appeal ∧ ¬apply ↔ (state=true ∧ finalJudgment=true) ∨ (state=false ∧ district=true ∧ finalJudgment=false)) := by
  dsimp only
  grind

--@ 45199 45200 | 十日内申请量刑复审不停止执行，已服期间计入改判，增加刑期须先有陈述机会 | §§28B、28C，固定可审、已改判的等单位刑期，未超新旧刑期，余刑不含其他减免
theorem substitutionCredit (file oldTerm newTerm served : Nat) (opportunity : Bool) (spent : served≤oldTerm ∧ served≤newTerm) :
    let gate := file≤10 ∧ (newTerm≤oldTerm ∨ opportunity=true)
    (gate ∧ newTerm-served>oldTerm-served ↔ file≤10 ∧ newTerm>oldTerm ∧ opportunity=true) := by
  dsimp only
  grind

--@ 45202 | 文书长、两助理和指定文员各按本人基础薪增十分之一，错用同一最高基数会在任一较低时高估 | §28D½，假设文书长薪至少等于同组各人，用十分之一金额单位精确表示四人合计增额，无取整
theorem separateBases (head first second aid : Nat) (top : first≤head ∧ second≤head ∧ aid≤head) :
    head+first+second+aid<4*head ↔ first<head ∨ second<head ∨ aid<head := by
  omega

--@ 45207 | 其他认罪谈话中的移民告知不补本次遗漏，以曾经告知代替逐次告知会漏掉本次未告、后果获证且已动议者 | §29D，固定合格认罪和定罪，列举后果门槛已司法认定，区分实际和记录推定，不把缺记录自动当成撤销
theorem colloquySpecific (thisWarning another motion consequence : Bool) :
    let required := thisWarning=false ∧ motion=true ∧ consequence=true
    let pooled := thisWarning=false ∧ another=false ∧ motion=true ∧ consequence=true
    (required ∧ ¬pooled ↔ thisWarning=false ∧ another=true ∧ motion=true ∧ consequence=true) := by
  dsimp only
  grind

--@ 45211 | 一级谋杀起诉且判一级才属第一类，惯犯指定第三次定罪为独立入口；复审令回发后还须新且重大问题许可 | §33E，固定高院后续动议，许可变量含单法官放行，非死刑适用结论
theorem capitalMeaning (charged convicted third newSubstantial approved : Bool) :
    let covered := (charged=true ∧ convicted=true) ∨ third=true
    let afterRescript := covered ∧ newSubstantial=true ∧ approved=true
    (covered ∧ ¬afterRescript ↔ covered ∧ (newSubstantial=false ∨ approved=false)) ∧ (covered ∧ convicted=false ↔ third=true ∧ convicted=false) := by
  dsimp only
  grind

--@ 45213 45123 | 判前已有未控罪缺陷须随时注意，并不自动越过判后中止判决动议的管辖限定 | §34与c.277 §47A，前提为裁决前原因，未控罪与管辖是否重合另判，动议可否准许不等于法院注意
theorem jurisdictionOnly (jurisdiction failsCharge : Bool) :
    let notice := jurisdiction=true ∨ failsCharge=true
    let barred := jurisdiction=false
    (notice ∧ barred ↔ failsCharge=true ∧ jurisdiction=false) := by
  dsimp only
  grind

--@ 45214 44981 | 共同被控的男女囚犯不触发同席禁令，仍可能满足人口较大城市的同车禁止条件 | §35及c.276 §53，固定地区法院、同一两名男女囚犯，同时同席及来院同车均已发生，按最新普查
theorem jointDock (population : Nat) (joint : Bool) :
    let barredDock := joint=false
    let vehicle := population>30000
    (¬barredDock ∧ vehicle ↔ joint=true ∧ population≥30001) := by
  dsimp only
  grind

--@ 45218 | 266章28A只出现在延期保全证言清单，不能自动套提审时车辆所有人证言路径 | §6A，两表对照，固定其他条件包括检方需要及律师咨询时间或延期时到庭，范围只取两表并集，交叉询问另保留
theorem vehicleTestimony (is28A common need consulted present : Bool) :
    let early := common=true ∧ need=true ∧ consulted=true
    let preserve := (common=true ∨ is28A=true) ∧ present=true
    (need=true ∧ consulted=true ∧ preserve ∧ ¬early ↔ need=true ∧ consulted=true ∧ present=true ∧ is28A=true ∧ common=false) := by
  dsimp only
  grind

--@ 45219 | 若将法条旧式许可推定套到要求控方证明无证的案件，证据空白会被误作未授权 | §7对照Guardado，限该案所涉须由控方证无证的枪支罪名，未获授权与无证据分开，非判罪或举证全规则
theorem licensePresumption (reliance shownByDefense provedAbsence : Bool) :
    let literal := reliance=true ∧ shownByDefense=false
    let judicial := provedAbsence=true
    (literal ∧ ¬judicial ↔ reliance=true ∧ shownByDefense=false ∧ provedAbsence=false) := by
  dsimp only
  grind

--@ 45220 | 刊发文字真实可为抗辩的旧文本另有实际恶意已证例外，单纯争议不等于已证 | 仅§8字面，未断言刑事诽谤可执行或定义宪法上恶意，无其他抗辩判断
theorem libelText (truth alleged proved : Bool) :
    let textDefense := truth=true ∧ proved=false
    (textDefense ∧ alleged=true ↔ truth=true ∧ alleged=true ∧ proved=false) ∧ (proved=true → ¬textDefense) := by
  dsimp only
  grind

--@ 45221 | 同住处免退避不抹去合理严重危险判断与合理手段，保护在内第三人还须合法在场 | §8A，固定居住者位于住所且对方非法在内，危险仅针对第三人，事实已认定，其他抗辩另论
theorem dwellingLimits (lawful reasonableBelief reasonableMeans couldLeave : Bool) :
    let defense := lawful=true ∧ reasonableBelief=true ∧ reasonableMeans=true
    let extra := defense ∧ couldLeave=false
    (defense ∧ ¬extra ↔ defense ∧ couldLeave=true) ∧ (lawful=false → ¬defense) := by
  dsimp only
  grind

--@ 45222 45088 | 损害财物指控识别行为充分可免列所有人，若已列则实际或推定占有、一般或特殊权益任一即可支持该项 | §9及c.277 §25，固定案发时所列者有全部或部分权利，支持举证仅看法定类别，不以省略作物权推定
theorem ownerProof (identified actual constructive general special : Bool) :
    let proof := actual=true ∨ constructive=true ∨ general=true ∨ special=true
    (identified=true ∧ proof ∧ actual=false ↔ identified=true ∧ actual=false ∧ (constructive=true ∨ general=true ∨ special=true)) := by
  dsimp only
  grind


--@ 44853 44863 44864 | 法定三级法院可取治安担保，单有针对人或物的犯罪威胁投诉即须调查，发拘捕令还要查明有正当恐惧理由 | c.275 §§1–3，适格法院及具誓、书面签署手续另计，分别比较启动时点，不把威胁当成犯罪既遂
theorem fearNotCrime (listed person property fear : Bool) :
    let examine := listed=true ∧ (person=true ∨ property=true)
    let warrant := examine ∧ fear=true
    (examine ∧ ¬warrant ↔ listed=true ∧ (person=true ∨ property=true) ∧ fear=false) := by
  dsimp only
  grind

--@ 44858 44856 | 法官当场目睹列举扰乱可免另证要求至多三月具结，拒绝被押后补交担保又可产生释放入口 | §§14、12，固定有权法官面前的法定行为且已因拒绝收押，未推其他命令失效
theorem directDisorder (months : Nat) (present disturbance secured : Bool) :
    let summaryGate := present=true ∧ disturbance=true ∧ months≤3
    let dischargeGate := secured=true
    (summaryGate ∧ ¬dischargeGate ↔ present=true ∧ disturbance=true ∧ months<4 ∧ secured=false) := by
  dsimp only
  grind

--@ 44868 44869 44870 | 给足担保后已放弃陪审的受损者可向陪审庭上诉，费用缴清并非本款担保要件，必要证人仍须出庭具结 | §§7–9，固定所列基层法院具结令、适法放弃、费用已另命，未给其他解除依据，不判欠费拘押合宪
theorem peaceAppeal (security paid necessary : Bool) :
    let mayAppeal := security=true
    let witnessDuty := mayAppeal ∧ necessary=true
    let expenseUnpaid := paid=false
    (witnessDuty ∧ expenseUnpaid ↔ security=true ∧ paid=false ∧ necessary=true) := by
  dsimp only
  grind

--@ 44854 44855 44857 | 不推进上诉时原保证无需确认仍保违约及判给的费用，违约才触发检方在存卷法院提诉 | §§10、11、13，固定未推进上诉，无撤销，费用命令是否发出外给，违约系原有条件
theorem peaceDefault (sectionNo : Nat) (breach costs ordered : Bool) :
    let sue := 4≤sectionNo ∧ sectionNo≤11 ∧ breach=true
    let expenses := costs=true ∧ ordered=true
    (expenses ∧ ¬sue ↔ costs=true ∧ ordered=true ∧ (sectionNo≤3 ∨ sectionNo≥12 ∨ breach=false)) := by
  dsimp only
  grind

--@ 44860 44861 | 交还本人后担保人仅免其后违反行为，先前已没收的数额仍可依申请酌减，时间点不混用 | §§16、17，固定相应诉讼已判没收及被告申请，无同刻，减免数由裁判输入，不认定交还前必负担
theorem futureBreach (act returned penalty remit : Nat) (order : act≠returned) :
    let outstanding := penalty-remit
    (act<returned ∧ outstanding>0 ↔ ¬(returned<act) ∧ remit<penalty) ∧ (remit≤penalty → outstanding+remit=penalty) := by
  dsimp only
  omega

--@ 44862 | 旧终身监督条款后组初犯检方可请求免除，若保留历史默认却遗漏违宪过滤，会在未请求且余件具足时产生伪阳性 | §18文字对照Cole，固定后组所列初犯，撤销前余件外给，不作为有效量刑依据
theorem voidCpsl (legacyReady asksExclusion validScheme : Bool) :
    let literal := legacyReady=true ∧ asksExclusion=false
    let effective := literal ∧ validScheme=true
    (literal ∧ ¬effective ↔ legacyReady=true ∧ asksExclusion=false ∧ validScheme=false) := by
  dsimp only
  grind

--@ 45055 45059 45056 | 一般分流要求基层有终审权限，军旅经历路径文本另按身份列举，误把特殊身份限为退役或现役会漏仅有服役史者 | c.276A §§1、2、10，固定有监禁可能、§1合格项目推荐、无前科和待案障碍、无§4排除，仅核各句明列条件不推超法庭管辖
theorem diversionPopulation (finalJurisdiction veteran active history program : Bool) :
    let general := finalJurisdiction=true ∧ program=true
    let military := program=true ∧ (veteran=true ∨ active=true ∨ history=true)
    let narrow := program=true ∧ (veteran=true ∨ active=true)
    (military ∧ ¬narrow ∧ ¬general ↔ program=true ∧ veteran=false ∧ active=false ∧ history=true ∧ finalJurisdiction=false) := by
  dsimp only
  grind

--@ 45059 45056 | 普通及军旅两路既往记录均排除成年后定罪，无可判监禁的交通违法例外，两路不依现龄倒推 | §§2、10，固定仅一笔既往定罪，无其他不适格项，年龄为定罪时整岁，仅核前科过滤
theorem adultTraffic (ageAtConviction : Nat) (traffic jailPossible : Bool) :
    let blocked := ageAtConviction≥18 ∧ ¬(traffic=true ∧ jailPossible=false)
    (¬blocked ↔ ageAtConviction<18 ∨ (traffic=true ∧ jailPossible=false)) ∧ (ageAtConviction≥18 ∧ ¬blocked → traffic=true) := by
  dsimp only
  grind

--@ 45060 45057 | 一般提审评估十四日，合格退役或现役另列三十日，军旅专条又列十四日。若将两个提议同时作同一次强制精确时长则无解 | §§3、11，仅对照可提出选项，固定同时适格且机构合格，先调查罪情，未把接受后shall与另一条may混为同一命令
theorem assessmentPeriods (duration : Nat) (veteran active history : Bool) :
    let thirty := (veteran=true ∨ active=true) ∧ duration=30
    let fourteen := (veteran=true ∨ active=true ∨ history=true) ∧ duration=14
    ¬(thirty ∧ fourteen) ∧ (history=true ∧ veteran=false ∧ active=false → (fourteen ↔ duration=14) ∧ ¬thirty) := by
  dsimp only
  grind

--@ 45061 45158 | 改民事禁列含265章罪，分流转引这张清单后却对§13A(a)另开例外，故禁改民事并不推出禁分流 | c.276A §4(b)(c)、c.277 §70C第二句，固定适格轻罪、无其他排除，比较§13A(a)及无特殊例外的265章轻罪，非实际获准
theorem crossExclusion (chapter265 specific : Bool) (scope : specific=true → chapter265=true) :
    let noCivil := chapter265=true
    let noDiversion := noCivil ∧ specific=false
    (noCivil ∧ ¬noDiversion ↔ specific=true) ∧ (noDiversion → noCivil) := by
  dsimp only
  grind

--@ 45061 45056 | 军旅酒驾特例额外看既往逮捕或投诉，单有服役史或既往同类逮捕未定罪均可能通过§10却不过§4(c)(ii) | 固定本次§24列举、其他条件齐、无前科待案，诊断含服役联系，旧逮捕或投诉含各列法域，检方意见另须考虑
theorem arrestNotConviction (veteran active history previous diagnosis : Bool) :
    let ordinaryMilitary := veteran=true ∨ active=true ∨ history=true
    let exceptionGate := (veteran=true ∨ active=true) ∧ previous=false ∧ diagnosis=true
    (ordinaryMilitary ∧ ¬exceptionGate ↔ ordinaryMilitary ∧ ((veteran=false ∧ active=false) ∨ previous=true ∨ diagnosis=false)) := by
  dsimp only
  grind

--@ 45055 45058 45060 | 项目代表经主席法官核准才入官方受托定义，筛查合规与否不使警方或检方项目在该章下必须接收 | §§1、3、12，仅检官方受托人筛查或缓刑官本人，固定独立执法项目自决，无另法强制
theorem screenNotAcceptance (officer representative approved voluntary : Bool) :
    let screen := officer=true ∨ (representative=true ∧ approved=true)
    let both := screen ∧ voluntary=true
    (screen ∧ ¬both ↔ (officer=true ∨ (representative=true ∧ approved=true)) ∧ voluntary=false) := by
  dsimp only
  grind

--@ 45063 | 单有新逮捕与单有新指控对主管即时报告与法院终止审查入口的影响不同，另有项目违规时差异消失 | §6，处于暂停期，固定主管已知，分别检即时报告和法官传到前提，终止仍须听取意见、认定及裁量
theorem arrestAndCharge (violation arrest charge : Bool) :
    let report := violation=true ∨ arrest=true
    let process := violation=true ∨ charge=true
    ((report ∧ ¬process) ∨ (process ∧ ¬report) ↔ violation=false ∧ arrest≠charge) := by
  dsimp only
  grind

--@ 45064 45063 | 初次九十日加一次建议延长至多九十日，延长到期最终报告不能取代期间内已知违规的即时报告 | §§6、7，限按建议获准一次、未提前终止，初次加延长在连续日序号上，未断言法官绝无其他处置权
theorem diversionReport (extra learned : Nat) (breach : Bool) :
    let endDay := 90+extra
    let immediate := breach=true ∧ 90<learned ∧ learned<endDay
    (extra≤90 ∧ immediate → learned<180) ∧ (extra≤90 → endDay≤180) := by
  dsimp only
  grind


--@ 45241 | 当下无力支付的二百美元以下含本数罚金，若有可能违约或有损公益的法院认定，本款强制暂缓文字不再直接适用 | c.279 §1，固定罚款附未付收押、排除终身等及其他限制。仅强制暂缓入口，不从入口未开推出可以拘禁
theorem smallFineSuspension (fine : Nat) (unable likelyDefault detrimental : Bool) :
    let mustSuspend := fine≤200 ∧ unable=true ∧ likelyDefault=false ∧ detrimental=false
    (fine≤200 ∧ unable=true ∧ ¬mustSuspend ↔ fine≤200 ∧ unable=true ∧ (likelyDefault=true ∨ detrimental=true)) ∧ (fine=200 ∧ unable=true ∧ likelyDefault=false ∧ detrimental=false → mustSuspend) := by
  dsimp only
  grind

--@ 45252 | 并处监禁与罚款时，持械构成要件或无期刑各自排除暂缓，其他重罪还要既往重罪才落入最后排除项 | §1A，限该款三个排除分支，付清仅影响罚金收押令，不采用作一般缓刑权规则
theorem combinedSuspension (armed life felony prior : Bool) :
    let excluded := armed=true ∨ life=true ∨ (felony=true ∧ prior=true)
    (excluded ∧ armed=false ∧ life=false ↔ felony=true ∧ prior=true ∧ armed=false ∧ life=false) ∧ (felony=false ∧ life=false ∧ armed=false → ¬excluded) := by
  dsimp only
  grind

--@ 45241 45252 45253 | 法院改用统一收付点不合并两种判项，付清罚款后并处的监禁部分仍可独立存在 | §§1、1A、1B，固定法院已许可缴款、无其他拘束或刑期届满，只检付款本身消灭何项，统一点指两办公室共同使用
theorem sameCounter (fine paid : Nat) (joint unified : Bool) :
    let paymentEffect := fun (onePoint : Bool) => if onePoint then paid=fine else paid=fine
    let stillHasCustodyOrder := ¬paymentEffect unified ∨ joint=true
    (paymentEffect unified ↔ paymentEffect false) ∧ (paid=fine ∧ stillHasCustodyOrder ↔ paid=fine ∧ joint=true) := by
  dsimp only
  grind

--@ 45254 45265 | 少年服务机构交付令按刑事执行方式可暂停延续或撤销，须依法官或行使司法官职权者权限，单有经办人不够 | §§2、3，限本章法院应作之命令，取法官、特别法官与其余行使 magistrate 权者，机构仅取青少年服务入口，不判哪一结果应选
theorem suspensionControl (youth justice special magistrate : Bool) :
    let capable := justice=true ∨ special=true ∨ magistrate=true
    let orderGate := youth=true ∧ capable
    (youth=true ∧ ¬orderGate ↔ youth=true ∧ justice=false ∧ special=false ∧ magistrate=false) := by
  dsimp only
  grind

--@ 45265 | 收押者书面请求迅速处置的六个月窗口自法院收到起，转送延误可令从寄出起算的判断分岔 | §3，固定适用缓刑令状、羁押人转送、依法送检，月按同日连续计，及时转寄义务另核
theorem promptDisposition (sent received hearing : Nat) :
    let timely := hearing≤received+6
    (timely ∧ hearing>sent+6 ↔ received>sent ∧ sent+7≤hearing ∧ hearing≤received+6) := by
  dsimp only
  omega

--@ 45277 45278 | 固定无需报送法律问题的普通重罪，检方量刑动议须同时守七日和当庭期休庭前两界，上诉不自动改判刑时点 | §§3A、4，事件按日严格分开，量刑不等于执行，排除重提及法院另命，未涉死刑
theorem sentencingMotion (day adjourn : Nat) (appeal : Bool) :
    let onTime := day≤7 ∧ day<adjourn
    let required := appeal=true ∨ appeal=false
    (required ∧ day≤7 ∧ ¬onTime ↔ day≤7 ∧ adjourn≤day) ∧ (onTime ↔ day<min 8 adjourn) := by
  dsimp only
  grind

--@ 45284 | 重罪、人身犯罪、造成伤害三个独立入口均须被害人已知可达，法院欲援引陈述时被告另有反驳机会 | §4B，限无死刑、被害人可识别且地点已知变量，强制实际通知与反驳时序不推违反即量刑无效
theorem victimVoice (felony personal injury known reliance : Bool) :
    let notify := (felony=true ∨ personal=true ∨ injury=true) ∧ known=true
    let rebut := notify ∧ reliance=true
    (rebut ∧ felony=false ↔ (personal=true ∨ injury=true) ∧ known=true ∧ reliance=true ∧ felony=false) ∧ (known=false → ¬notify) := by
  dsimp only
  grind

--@ 45285 45289 | 通常轻罪有监禁选项时县监与惩教所均在文本选择内，§6还列一方可替另一方的双向入口 | §§5、6，固定非指定处所例外，假定至少有一种适用的普通监禁，排除劳役和特别分配
theorem localCustodyTypes (jail correction misdemeanor : Bool) :
    let j := jail=true ∨ correction=true
    let h := correction=true ∨ jail=true
    (j ↔ h) ∧ (misdemeanor=true ∧ (jail=true ∨ correction=true) → j ∧ h) ∧ (j ∧ jail=false ↔ jail=false ∧ correction=true) := by
  dsimp only
  grind

--@ 45300 | 初次一年以内县监等周末刑，周一为假日时默认周五十八时至周二七时，比普通周末增加二十四小时 | §6A，固定已获特别安排、准点报到且无时区夏令变化，非总刑期自动增加，足额服满另核
theorem holidayHours (months : Nat) (first holiday : Bool) :
    let eligible := first=true ∧ months≤12
    let hours := 24*(if holiday then 4 else 3)+7-18
    (eligible ∧ hours=85 ↔ first=true ∧ months≤12 ∧ holiday=true) ∧ (hours=61 ∨ hours=85) := by
  dsimp only
  grind

--@ 45301 | 主要照顾人是未满十八子女主要住所所在的父母一方，但及时附宣誓书动议已触发身份和替代方案书面认定，不能先假定身份属实才作认定 | §6B，固定无强制监禁、动议已适法收到，身份事实待判，十日自判决登记计，拟监禁前程序，不推必须免刑
theorem caretakerMotion (age days : Nat) (parentResidence affidavit findings : Bool) :
    let status := age<18 ∧ parentResidence=true
    let motion := days≤10 ∧ affidavit=true
    let block := motion ∧ findings=false
    (block ∧ ¬status ↔ days≤10 ∧ affidavit=true ∧ findings=false ∧ (age≥18 ∨ parentResidence=false)) := by
  dsimp only
  grind

--@ 45242 45302 45308 | 有明定缴费期的条件判项不能把及时付清算作违约；多案合法拒缴收押时后项依前项届满，各处所替代与先后次序分开 | §§7、9、10，限法律另已认定可因拒缴县监执行，有选择性罚项且已选择，排除c.127 §146和无力缴款，两案均以同类时限比较
theorem conditionalFine (due paid firstEnd secondStart : Nat) (refusal : Bool) :
    let eligible := paid>due ∧ refusal=true
    let substituteGate := eligible
    let sequential := secondStart=firstEnd
    (substituteGate ∧ ¬sequential ↔ paid≥due+1 ∧ refusal=true ∧ secondStart≠firstEnd) := by
  dsimp only
  grind

--@ 45243 | 并处罚金和监禁的列举罪即使无相似前科，138章30G仍不进本条选单一刑种入口 | §11，固定县监或惩教所适格、无前科事实须获法院采信，未推必减
theorem firstSimilar (excluded shown fineOnly prisonOnly : Bool) :
    let reduction := excluded=false ∧ shown=true ∧ fineOnly≠prisonOnly
    (reduction ∧ fineOnly=false ↔ excluded=false ∧ shown=true ∧ prisonOnly=true ∧ fineOnly=false) ∧ (excluded=true → ¬reduction) := by
  dsimp only
  grind

--@ 45244 45245 45246 | 两年治安具结中，特定婚内攻击条款另列取代刑罚，普通轻罪仅明列附加，后者违反时转治安具结程序 | §§12–14，限两款共同事实且无前置例外，比较明列授权，不推性别分类合宪；§14仅取§13具结
theorem recognizanceScope (months : Nat) (additional breach : Bool) :
    let special := months≤24
    let general := months≤24 ∧ additional=true
    let referral := general ∧ breach=true
    (special ∧ ¬general ↔ months≤24 ∧ additional=false) ∧ (general ∧ ¬referral ↔ months≤24 ∧ additional=true ∧ breach=false) := by
  dsimp only
  grind

--@ 45247 45275 45276 | 外县监所选择与外县途经权限并行，回来缴令仍不得计旅费，收押须留认证副本 | §§15、38、39，固定县监类、适格执行人有令、跨县途中，留件与返令齐备，不推一般州外权限
theorem outOfCounty (travel : Nat) (sheriff deputy constable outside : Bool) :
    let listed := sheriff=true ∨ deputy=true ∨ constable=true
    let parity := outside=true ∧ listed
    let compliant := parity ∧ travel=0
    (parity ∧ ¬compliant ↔ outside=true ∧ listed ∧ travel≥1) := by
  dsimp only
  grind

--@ 45248 45255 45271 | Framingham是特定县监适格女性另列处所且在历史劳役条款可见，§34接收分类转送明确排除该所与Bridgewater | §§16、20、34，固定州立机构、候选女性，分别只比处所列举，排除前条例外，不主张劳役或特定设施实际可执行
theorem receptionExceptions (framingham bridgewater localPenalty historicLabor : Bool) :
    let alternative := localPenalty=true ∧ framingham=true
    let laborPlace := historicLabor=true ∧ framingham=true
    let center := framingham=false ∧ bridgewater=false
    ((alternative ∨ laborPlace) → ¬center) ∧ (¬center ∧ framingham=false ↔ framingham=false ∧ bridgewater=true) := by
  dsimp only
  grind

--@ 45259 45261 | 普通非终身州监案有惩教所备选时与另判州监均受一年下界，法定最高不足一年会使该数值区间空 | §§24、26，分别固定非惯犯且有备选或已在州监服刑，正整数月，仅求数值可行，不判具体法律冲突
theorem minimumTerm (maximum : Nat) :
    (∃ lo hi : Nat, 12≤lo ∧ lo≤hi ∧ hi≤maximum) ↔ maximum≥12 := by
  constructor
  · rintro ⟨lo,hi,h1,h2,h3⟩
    omega
  · intro h
    exact ⟨12,12,by omega⟩

--@ 45260 45211 | 两次既往各服刑判项至少三年不得以合计六年替代，误合并可把一短一长带入§33E特别复审入口 | §25(b)及 c.278 §33E(ii)，固定确属第三次定罪、均列举罪、同一人、不同事件、无无罪赦免，第二次作案在首判后，第三次在二判后另验，无一级谋杀路径
theorem thirdOffenseReview (first second judgment third : Nat) :
    let real := first≥36 ∧ second≥36 ∧ third>judgment
    let pooled := first+second≥72 ∧ third>judgment
    (pooled ∧ ¬real ↔ first+second≥72 ∧ min first second<36 ∧ judgment<third) ∧ (24+48≥72 ∧ 24<36) := by
  dsimp only
  omega

--@ 45262 45279 45306 | 不同监所后刑依前刑届满执行，明定接续时释放可作时间起点，县监服刑再犯重罪的即行执行是另一分支 | §§27、40、8A，分别给定顺序令与即行令，无重叠法律问题，时间轴前刑释放不早于新判，名义届满不早于释放，不推实际假释
theorem nextInstitution (newDate release expires : Nat) (immediate : Bool) (ordered : newDate≤release ∧ release≤expires) :
    let start := if immediate then newDate else release
    (start<expires ↔ (immediate=true ∧ newDate<expires) ∨ (immediate=false ∧ release<expires)) ∧ (release<expires → start<expires) := by
  dsimp only
  grind

--@ 45266 | 重罪服刑判决致公职出缺后，错误令撤判与明示恢复的赦免是两路，仅赦免不当然恢复 | §30，固定宣判时持有州法公职、宣判即出缺，比较其后恢复且符合列举刑，撤判特指 writ of error，其他救济独立
theorem officeRestoration (sentence action : Nat) (reversed pardon express : Bool) :
    let restore := sentence≤action ∧ (reversed=true ∨ (pardon=true ∧ express=true))
    (sentence≤action ∧ (reversed=true ∨ pardon=true) ∧ ¬restore ↔ sentence≤action ∧ reversed=false ∧ pardon=true ∧ express=false) ∧
    (restore → sentence≤action) := by
  dsimp only
  grind

--@ 45272 45274 | 地区法院重罪收押令须有法源引证，控诉书漏引时另附说明不能治愈令状自身欠引 | §§35、37，固定存在适用成文法，有罪后收押且名称及其余材料完备
theorem twoCitations (complaintCode supplement warrantCode : Bool) :
    let record := complaintCode=true ∨ supplement=true
    let packet := record ∧ warrantCode=true
    (record ∧ ¬packet ↔ warrantCode=false ∧ (complaintCode=true ∨ supplement=true)) := by
  dsimp only
  grind

--@ 45280 45281 | 合法送达后公司未答辩的缺席判决可进入执行，利息须另命，不能把车辆登记官滞纳费直接并入 | §§41、42第一段，固定依法未到庭应诉、裁判已作，签发执行令仍裁量，与车辆民事程序分开
theorem corporateProcess (penalty interest : Nat) (served absent awarded : Bool) :
    let prerequisite := served=true ∧ absent=true
    let amount := penalty+(if awarded then interest else 0)
    (prerequisite ∧ amount>penalty ↔ served=true ∧ absent=true ∧ awarded=true ∧ interest>0) := by
  dsimp only
  grind

--@ 45305 45307 | §58释放期间实施犯罪触发与前罪连续执行，同步收押不等于同时服完，两个正项总期严格大于较长一项 | §§8、8B，固定已有早案判项、同类两项、无折抵和释放偏移，未触发时以假设同时服完对照，非§58A等其他路径
theorem onRelease (prior later : Nat) (under58 during : Bool) :
    let gate := under58=true ∧ during=true
    let duration := if gate then prior+later else max prior later
    (duration>max prior later ↔ gate ∧ prior>0 ∧ later>0) := by
  dsimp only
  split <;> grind


--@ 44008 44955 | 依法凭令逮捕后告知电话权不免据实答复与依请求出示拘捕文件，及时许可电话本身也不补遗漏 | c.263 §1、c.276 §33A，固定已有逮捕、已询问理由、到站即告知、电话场所适格，未判断证据后果
theorem independentArrestNotice (minutes : Nat) (truthful requested exhibited : Bool) :
    let documents := truthful=true ∧ (requested=true → exhibited=true)
    (minutes≤60 ∧ ¬documents ↔ minutes≤60 ∧ (truthful=false ∨ (requested=true ∧ exhibited=false))) := by
  dsimp only
  grind

--@ 44011 | 善意履职的非逮捕警员若主动指挥或实质发起，不在被动参与保护内，受请协助者与警员均保留过度用力例外 | §3，固定确有请求、相信涉及犯罪且只依该条分析，保护缺失不推责任成立
theorem participationShield (force directed initiated : Bool) :
    let officer := force=false ∧ directed=false ∧ initiated=false
    let civilian := force=false
    (civilian ∧ ¬officer ↔ force=false ∧ (directed=true ∨ initiated=true)) ∧ (force=true → ¬officer ∧ ¬civilian) := by
  dsimp only
  grind

--@ 44012 44013 44961 | 须公诉书之罪在地区法院选择初查可放弃公诉书权利，但检方仍选起诉或本人另弃初查会改变必须举行初查的判断 | §§4、4A与c.276 §38，非capital、可判州监，固定依Rule 3请求，另行放弃在后，保留竞合且基层留案例外
theorem waiverButHearing (concurrent retained request prosecutor laterWaiver : Bool) :
    let right := ¬(concurrent=true ∧ retained=true)
    let waiver := right ∧ request=true
    let hearing := waiver ∧ laterWaiver=false ∧ prosecutor=false
    (waiver ∧ ¬hearing ↔ (concurrent=false ∨ retained=false) ∧ request=true ∧ (laterWaiver=true ∨ prosecutor=true)) := by
  dsimp only
  grind

--@ 44014 45184 | 取替代作证程序有听证且创伤要件具备，也不能把被告与证人无法面对面自动当作符合一般对质要求 | §5与c.278 §16D，固定文本列举儿童证人，依据 Bergstrom 单列对质必要条件，非全案合宪裁判
theorem confrontationCheck (age : Nat) (hearing trauma face : Bool) :
    let methodGate := age<15 ∧ hearing=true ∧ trauma=true
    let both := methodGate ∧ face=true
    (methodGate ∧ ¬both ↔ age≤14 ∧ hearing=true ∧ trauma=true ∧ face=false) := by
  dsimp only
  grind

--@ 44015 | 酒驾羁押者可见且可接近的法条张贴仅替代递副本，不能替代登记即告知和合理机会 | §5A，固定酒精驾驶指控、羁押，医师自选自费，个别机会依法应提供
theorem noticeAndPosting (conspicuous accessible copy informed opportunity : Bool) :
    let paper := (conspicuous=true ∧ accessible=true) ∨ copy=true
    let allDuties := paper ∧ informed=true ∧ opportunity=true
    (copy=false ∧ paper ∧ ¬allDuties ↔ copy=false ∧ conspicuous=true ∧ accessible=true ∧ (informed=false ∨ opportunity=false)) := by
  dsimp only
  grind

--@ 44016 45191 | 两名关联被告各自都在本人选出陪审团前申请，仍可能一人在另一人已选团后才申请，跨案先后检查可发现该差额 | c.263 §6 与 c.278 §2，非capital，按§6明文作为独立条件，事件序含不同起诉书的拟定选团界点，固定法官同意与书面、知情自愿，未判分案例外
theorem firstPanelCutoff (fileA fileB panelA panelB : Nat) :
    let alone := fileA<panelA ∧ fileB<panelB
    let together := max fileA fileB<min panelA panelB
    (alone ∧ ¬together ↔ alone ∧ (fileA≥panelB ∨ fileB≥panelA)) ∧ (together → alone) ∧ (1<2 ∧ 3<4 ∧ ¬(max 1 3<min 2 4)) := by
  dsimp only
  omega

--@ 44017 44018 44019 | 无罪裁决伴随形式缺陷不同于单因缺陷而非实质裁决。地区法院再投诉已过实体审理即受另款限制 | §§7、8、8A，同案同罪、原审与再诉均地区法院，固定一般形式瑕疵，原因分类互斥，不从文字重审出口推出合宪
theorem meritsVersusForm (merits acquitted causedByForm : Bool) (classification : ¬(merits=true ∧ causedByForm=true)) :
    let bar7 := merits=true ∧ acquitted=true
    let bar8A := merits=true
    let text8 := acquitted=true ∧ causedByForm=true
    (bar7 → bar8A) ∧ ¬(text8 ∧ bar8A) ∧ (bar8A ∧ ¬bar7 ↔ merits=true ∧ acquitted=false) := by
  dsimp only
  grind

--@ 44020 44016 | 陪审裁决已被法庭接受登记仍不代替管辖案件和人的两个必要条件 | §§6、9，公诉书案件只检判决形式及管辖，其余合法性固定，不从条件齐备推具体处罚
theorem punishmentJurisdiction (accepted recorded subject personal : Bool) :
    let verdict := accepted=true ∧ recorded=true
    let gate := verdict ∧ subject=true ∧ personal=true
    (verdict ∧ ¬gate ↔ verdict ∧ (subject=false ∨ personal=false)) := by
  dsimp only
  grind

--@ 45223 45233 45229 | 曾不争辩答辩也在定罪定义内，当前自由受限且主张事实无辜时，协议中明示或默示放弃不能封锁本章动议 | c.278A §§1、2、15，固定本州法院，定罪仅取判罪与不争辩两支，其他法定形式不排除，不判动议获准
theorem pleaAndInnocence (verdict nolo restrained innocent waiver : Bool) :
    let eligible := (verdict=true ∨ nolo=true) ∧ restrained=true ∧ innocent=true
    let wrong := eligible ∧ waiver=false
    (eligible ∧ ¬wrong ↔ eligible ∧ waiver=true) ∧ (nolo=true ∧ restrained=true ∧ innocent=true → eligible) := by
  dsimp only
  grind

--@ 45234 45238 | 沿用原法院标题案号与实体六要素是不同门槛，资料形式无误仍不能替代身份重要性和非拖延认定 | §§3(a)、7(b)，前三项和可采已获优势证明，程序其余已足，只比较必要门槛，未建模技术流程
theorem petitionAndMerits (court caption docket material properPurpose : Bool) :
    let form := court=true ∧ caption=true ∧ docket=true
    let combined := form ∧ material=true ∧ properPurpose=true
    (form ∧ ¬combined ↔ form ∧ (material=false ∨ properPurpose=false)) := by
  dsimp only
  grind

--@ 45236 45224 | 符合贫困定义可指定律师与酌定减额负担并存，不能由具备律师资格推零自付 | §§5、10，假设减额资格属于贫困子项且依专款处理，公平可负担额为法院给定、不超过费用，非所有律师必指定
theorem costVersusCounsel (cost share : Nat) (indigent reduced : Bool) :
    let counselGate := indigent=true
    let selfPay := if reduced then min cost share else 0
    (counselGate ∧ selfPay>0 ↔ indigent=true ∧ reduced=true ∧ cost>0 ∧ share>0) := by
  dsimp only
  grind

--@ 45239 45240 45225 | 准许后须列保护条件并尽快办理，原有监督刑不因动议停止；只看是否及时会漏掉另两类错误 | §§8(a)、9、11，固定已准动议，分别检查既有缓刑和假释、及时性已独立判断，停刑仅指依据本章，不涉及执行手段
theorem orderAndSentence (prompt terms stopped paroleStopped : Bool) :
    let compliant := prompt=true ∧ terms=true ∧ stopped=false ∧ paroleStopped=false
    (prompt=true ∧ ¬compliant ↔ prompt=true ∧ (terms=false ∨ stopped=true ∨ paroleStopped=true)) := by
  dsimp only
  grind

--@ 45226 45228 45223 | 三方结果同时披露与已获准通知的受害人后续迅速通知是分开的。对未成年者的法定代理人亦在受害人定义内 | §§1、12(a)、14(b)，固定未成年直接受害人及其父母、已通知获准，三方为申请人检方和法院，及时标准外给
theorem disclosureClocks (moving prosecution court : Nat) (promptParent : Bool) :
    let joint := moving=prosecution ∧ prosecution=court
    let combined := joint ∧ promptParent=true
    (¬combined ↔ moving≠prosecution ∨ prosecution≠court ∨ promptParent=false) := by
  dsimp only
  grind

--@ 45227 45238 | 结果不明后追加请求仍看§7(b)，先前准许不能代替本次对不拖延等条件的审查 | §13及§7(b)，固定请求已提，其他五要素外给，裁量入口，不主张必须批准
theorem inconclusiveReview (inconclusive proper otherFive : Bool) :
    let gate := inconclusive=true ∧ proper=true ∧ otherFive=true
    (inconclusive=true ∧ ¬gate ↔ inconclusive=true ∧ (proper=false ∨ otherFive=false)) ∧ (gate → proper=true) := by
  dsimp only
  grind

--@ 45230 45231 | 证据保留期内有返还或不可行例外，单有收存责任不足以启动藐视，须另有重大过错并致无法适当鉴定 | §§16(a)、17(b)，固定机关实际持有且与定罪对应，过错含故意、恣意或重大过失，结果含因果链，只检文本责任，不推损害赔偿
theorem retentionNotDamages (supervision giveBack impracticable misconduct prevented : Bool) :
    let duty := supervision=true ∧ giveBack=false ∧ impracticable=false
    let contemptGate := duty ∧ misconduct=true ∧ prevented=true
    (duty ∧ ¬contemptGate ↔ duty ∧ (misconduct=false ∨ prevented=false)) ∧ (giveBack=true → ¬duty) := by
  dsimp only
  grind


--@ 44016 45191 | 关联被告均须及时选择的简化模型中，每人可能的陪审与法官审理种类不变，但独立准许会额外放过两种混合结果 | 限高院二人始终共同受审、无分案与重新审判、均可知情有效选择且法院愿同意一致选择，四种声明组合均可输入。比较逐人独立审核假设，非实际裁判
theorem linkedBenchOutcomes (first second : Bool) :
    let benchA := first=true ∧ second=true
    let benchB := second=true ∧ first=true
    let linked := (benchA ∧ benchB) ∨ (¬benchA ∧ ¬benchB)
    let mixed := (first=true ∧ second=false) ∨ (first=false ∧ second=true)
    linked ∧ (mixed ↔ first≠second) ∧
      (∃ other : Bool, (first=true ∧ other=true ↔ first=true)) ∧
      (∃ other : Bool, (other=true ∧ second=true ↔ second=true)) ∧
      ¬(benchA ∧ ¬benchB) ∧ ¬(benchB ∧ ¬benchA) := by
  dsimp only
  cases first <;> cases second <;> decide

--@ 45253 | 统一收付指令覆盖两办公室，若各仅用一个收款和付款点，逐办公室相同仍不足以保证两者统一 | §1B，固定行政法官已指令同院同庭处合用，点编号仅表地点，资金归属与核算独立
theorem consolidatedPayments (clerkIn clerkOut probationIn probationOut : Nat) :
    let perOffice := clerkIn=clerkOut ∧ probationIn=probationOut
    let onePoint := clerkIn=clerkOut ∧ clerkOut=probationIn ∧ probationIn=probationOut
    (perOffice ∧ ¬onePoint ↔ perOffice ∧ clerkIn≠probationIn) ∧ (onePoint → perOffice) := by
  dsimp only
  grind

--@ 44964 44976 | 占有人、已指名所有人和其他权益主张人均在没收通知对象内，但§5专门向所指所有人留副本的文字不是三类全列 | §§4、5，限同一人兼任角色的文字集合比较，未排除宪法等其他送达，不以公告取代所有人送达
theorem forfeitureAddressees (holder owner claimant : Bool) :
    let commanded := holder=true ∨ owner=true ∨ claimant=true
    let directCopy := owner=true
    (commanded ∧ ¬directCopy ↔ owner=false ∧ (holder=true ∨ claimant=true)) ∧ (directCopy → commanded) := by
  dsimp only
  grind

end MA.Rights61
#print axioms MA.Rights61.annualAggregation
#print axioms MA.Rights61.juvenileFifty
#print axioms MA.Rights61.dismissalNotAcquittal
#print axioms MA.Rights61.protectedComplainant
#print axioms MA.Rights61.answerWindows
#print axioms MA.Rights61.transferLag
#print axioms MA.Rights61.absorbedFelony
#print axioms MA.Rights61.sharedSeven
#print axioms MA.Rights61.specialRemoval
#print axioms MA.Rights61.routeLists
#print axioms MA.Rights61.omissionAndEmployment
#print axioms MA.Rights61.closedProceedings
#print axioms MA.Rights61.waiverLimit
#print axioms MA.Rights61.extraRegisters
#print axioms MA.Rights61.reportYear
#print axioms MA.Rights61.privilegedWrit
#print axioms MA.Rights61.specialApplication
#print axioms MA.Rights61.foreignRecords
#print axioms MA.Rights61.incorporatedForms
#print axioms MA.Rights61.overSixtyFive
#print axioms MA.Rights61.returnOfWarrant
#print axioms MA.Rights61.moneyDestinations
#print axioms MA.Rights61.noticePostponement
#print axioms MA.Rights61.appealBond
#print axioms MA.Rights61.countyRewards
#print axioms MA.Rights61.freshReview
#print axioms MA.Rights61.twoSeverabilityDomains
#print axioms MA.Rights61.territorialDemand
#print axioms MA.Rights61.writtenShield
#print axioms MA.Rights61.shieldBeforeSurrender
#print axioms MA.Rights61.delegatedArrest
#print axioms MA.Rights61.renditionWaiver
#print axioms MA.Rights61.passingThrough
#print axioms MA.Rights61.interstateNinety
#print axioms MA.Rights61.forfeitLocation
#print axioms MA.Rights61.prosecutionPending
#print axioms MA.Rights61.replacementWrit
#print axioms MA.Rights61.returnToState
#print axioms MA.Rights61.civilServiceShield
#print axioms MA.Rights61.processAndAppearance
#print axioms MA.Rights61.countyLines
#print axioms MA.Rights61.parallelNotices
#print axioms MA.Rights61.licenseReview
#print axioms MA.Rights61.releaseNotDetermination
#print axioms MA.Rights61.alternativeService
#print axioms MA.Rights61.paymentAndCustody
#print axioms MA.Rights61.arrivalDuties
#print axioms MA.Rights61.formalArrest
#print axioms MA.Rights61.adjournedFelony
#print axioms MA.Rights61.returnOrders
#print axioms MA.Rights61.counselContinuance
#print axioms MA.Rights61.proofSequence
#print axioms MA.Rights61.causeTrichotomy
#print axioms MA.Rights61.mittimusAndFees
#print axioms MA.Rights61.youngWitness
#print axioms MA.Rights61.witnessRelease
#print axioms MA.Rights61.relocation
#print axioms MA.Rights61.vehiclePopulation
#print axioms MA.Rights61.accordChannel
#print axioms MA.Rights61.differentFiles
#print axioms MA.Rights61.twoClockWindow
#print axioms MA.Rights61.branganScreen
#print axioms MA.Rights61.differentBailPurposes
#print axioms MA.Rights61.twoRevocations
#print axioms MA.Rights61.detentionBands
#print axioms MA.Rights61.dangerReview
#print axioms MA.Rights61.suffolkNotices
#print axioms MA.Rights61.suretyCompensation
#print axioms MA.Rights61.sundayCompetence
#print axioms MA.Rights61.continuedAppearance
#print axioms MA.Rights61.surrenderCut
#print axioms MA.Rights61.impossibility
#print axioms MA.Rights61.depositProcess
#print axioms MA.Rights61.suretyPayment
#print axioms MA.Rights61.judgmentVersusSettlement
#print axioms MA.Rights61.defectAndReview
#print axioms MA.Rights61.mondayChoice
#print axioms MA.Rights61.bondNet
#print axioms MA.Rights61.consecutiveAbsence
#print axioms MA.Rights61.recommendationEmbargo
#print axioms MA.Rights61.trainingCycle
#print axioms MA.Rights61.delinquentSupport
#print axioms MA.Rights61.recoveryResidence
#print axioms MA.Rights61.creditsDuringChallenge
#print axioms MA.Rights61.revokedBalance
#print axioms MA.Rights61.expenseBooks
#print axioms MA.Rights61.substitutionYear
#print axioms MA.Rights61.ageAssignments
#print axioms MA.Rights61.juvenileRecords
#print axioms MA.Rights61.lossComponents
#print axioms MA.Rights61.claimClock
#print axioms MA.Rights61.annualRelief
#print axioms MA.Rights61.staggeredAdvice
#print axioms MA.Rights61.promotionFloor
#print axioms MA.Rights61.verificationPartners
#print axioms MA.Rights61.aggregateReports
#print axioms MA.Rights61.staffCrossing
#print axioms MA.Rights61.complaintGates
#print axioms MA.Rights61.specialCode
#print axioms MA.Rights61.identityHearing
#print axioms MA.Rights61.pendingHereOrThere
#print axioms MA.Rights61.trialRetention
#print axioms MA.Rights61.twoPermissions
#print axioms MA.Rights61.revocationCounterexample
#print axioms MA.Rights61.presumptionBeyondText
#print axioms MA.Rights61.refileNotAward
#print axioms MA.Rights61.ventrescoXor
#print axioms MA.Rights61.deletePublicBasis
#print axioms MA.Rights61.refusalObservation
#print axioms MA.Rights61.priorityFilter
#print axioms MA.Rights61.ventrescoTiming
#print axioms MA.Rights61.bristolOverlap
#print axioms MA.Rights61.leadTimes
#print axioms MA.Rights61.specialVenire
#print axioms MA.Rights61.suffolkSeats
#print axioms MA.Rights61.fourMonthPool
#print axioms MA.Rights61.enumerationGap
#print axioms MA.Rights61.quarterTerms
#print axioms MA.Rights61.shortPanel
#print axioms MA.Rights61.affirmation
#print axioms MA.Rights61.reconveneNotTrial
#print axioms MA.Rights61.counselSilence
#print axioms MA.Rights61.twoDischargeRoutes
#print axioms MA.Rights61.statewideSource
#print axioms MA.Rights61.statewideBoundary
#print axioms MA.Rights61.statewideParallel
#print axioms MA.Rights61.essentialOmissions
#print axioms MA.Rights61.erroneousName
#print axioms MA.Rights61.varianceProtection
#print axioms MA.Rights61.moneyThreshold
#print axioms MA.Rights61.animalDescription
#print axioms MA.Rights61.affrayMeaning
#print axioms MA.Rights61.substanceAlleged
#print axioms MA.Rights61.alternativeIntent
#print axioms MA.Rights61.captionDates
#print axioms MA.Rights61.unneededWords
#print axioms MA.Rights61.affirmedPerjury
#print axioms MA.Rights61.statutoryPleading
#print axioms MA.Rights61.particularsRight
#print axioms MA.Rights61.stolenGoods
#print axioms MA.Rights61.formNotGuilt
#print axioms MA.Rights61.pleaAndObjection
#print axioms MA.Rights61.transferredAuthority
#print axioms MA.Rights61.defenseLedgers
#print axioms MA.Rights61.locationNotEndpoints
#print axioms MA.Rights61.fiduciaryVenue
#print axioms MA.Rights61.fraudVenues
#print axioms MA.Rights61.parallelCharges
#print axioms MA.Rights61.buonoSeparateClock
#print axioms MA.Rights61.buonoWitness
#print axioms MA.Rights61.corporateRefiling
#print axioms MA.Rights61.differentDocuments
#print axioms MA.Rights61.witnessSecurity
#print axioms MA.Rights61.filingOrCivil
#print axioms MA.Rights61.decriminalizedConsequences
#print axioms MA.Rights61.excessConfinement
#print axioms MA.Rights61.otherwiseMaintainable
#print axioms MA.Rights61.priorityConflict
#print axioms MA.Rights61.impactFindings
#print axioms MA.Rights61.nightWindow
#print axioms MA.Rights61.residualVerdict
#print axioms MA.Rights61.separatePrior
#print axioms MA.Rights61.costsAndCompensation
#print axioms MA.Rights61.municipalTermination
#print axioms MA.Rights61.inmateWitness
#print axioms MA.Rights61.courtroomBranches
#print axioms MA.Rights61.alternativeTestimony
#print axioms MA.Rights61.withdrawalOptions
#print axioms MA.Rights61.waiverMotionWindow
#print axioms MA.Rights61.criminalJurorOaths
#print axioms MA.Rights61.silenceAtHearing
#print axioms MA.Rights61.appealSource
#print axioms MA.Rights61.substitutionCredit
#print axioms MA.Rights61.separateBases
#print axioms MA.Rights61.colloquySpecific
#print axioms MA.Rights61.capitalMeaning
#print axioms MA.Rights61.jurisdictionOnly
#print axioms MA.Rights61.jointDock
#print axioms MA.Rights61.vehicleTestimony
#print axioms MA.Rights61.licensePresumption
#print axioms MA.Rights61.libelText
#print axioms MA.Rights61.dwellingLimits
#print axioms MA.Rights61.ownerProof
#print axioms MA.Rights61.fearNotCrime
#print axioms MA.Rights61.directDisorder
#print axioms MA.Rights61.peaceAppeal
#print axioms MA.Rights61.peaceDefault
#print axioms MA.Rights61.futureBreach
#print axioms MA.Rights61.voidCpsl
#print axioms MA.Rights61.diversionPopulation
#print axioms MA.Rights61.adultTraffic
#print axioms MA.Rights61.assessmentPeriods
#print axioms MA.Rights61.crossExclusion
#print axioms MA.Rights61.arrestNotConviction
#print axioms MA.Rights61.screenNotAcceptance
#print axioms MA.Rights61.arrestAndCharge
#print axioms MA.Rights61.diversionReport
#print axioms MA.Rights61.smallFineSuspension
#print axioms MA.Rights61.combinedSuspension
#print axioms MA.Rights61.sameCounter
#print axioms MA.Rights61.suspensionControl
#print axioms MA.Rights61.promptDisposition
#print axioms MA.Rights61.sentencingMotion
#print axioms MA.Rights61.victimVoice
#print axioms MA.Rights61.localCustodyTypes
#print axioms MA.Rights61.holidayHours
#print axioms MA.Rights61.caretakerMotion
#print axioms MA.Rights61.conditionalFine
#print axioms MA.Rights61.firstSimilar
#print axioms MA.Rights61.recognizanceScope
#print axioms MA.Rights61.outOfCounty
#print axioms MA.Rights61.receptionExceptions
#print axioms MA.Rights61.minimumTerm
#print axioms MA.Rights61.thirdOffenseReview
#print axioms MA.Rights61.nextInstitution
#print axioms MA.Rights61.officeRestoration
#print axioms MA.Rights61.twoCitations
#print axioms MA.Rights61.corporateProcess
#print axioms MA.Rights61.onRelease
#print axioms MA.Rights61.independentArrestNotice
#print axioms MA.Rights61.participationShield
#print axioms MA.Rights61.waiverButHearing
#print axioms MA.Rights61.confrontationCheck
#print axioms MA.Rights61.noticeAndPosting
#print axioms MA.Rights61.firstPanelCutoff
#print axioms MA.Rights61.meritsVersusForm
#print axioms MA.Rights61.punishmentJurisdiction
#print axioms MA.Rights61.pleaAndInnocence
#print axioms MA.Rights61.petitionAndMerits
#print axioms MA.Rights61.costVersusCounsel
#print axioms MA.Rights61.orderAndSentence
#print axioms MA.Rights61.disclosureClocks
#print axioms MA.Rights61.inconclusiveReview
#print axioms MA.Rights61.retentionNotDamages
#print axioms MA.Rights61.linkedBenchOutcomes
#print axioms MA.Rights61.consolidatedPayments
#print axioms MA.Rights61.forfeitureAddressees
