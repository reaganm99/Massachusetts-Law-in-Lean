import Std
namespace MA.Rights59

/- The first comparison fixes valid, timely receipt and return of the notice.
   "missed" means an actual missed hearing, not the absence of a scheduled hearing. -/
def responded (paid requested : Bool) := paid || requested
def flatFinding (paid requested missed : Bool) := !paid || !requested || missed
def stagedFinding (paid requested missed : Bool) := !responded paid requested || missed
def reminder (paid requested : Bool) := !paid && !requested

--@ 25003 25007 | 按期归还后仅足额付款或仅申请且无缺席，双失败并列读法与按阶段违约读法的拟制信号恰在此两格不同 | c.40U §§12、16，已采纳且实际收到有效通知，固定适格付款和书面申请，比较文本信号，不判断责任实体、放弃异议或司法解释
theorem failureDisjunction (paid requested missed : Bool) :
    ((flatFinding paid requested missed != stagedFinding paid requested missed) =
      ((paid != requested) && !missed)) ∧
    (stagedFinding paid requested missed = true → flatFinding paid requested missed = true) ∧
    (responded paid requested = !reminder paid requested) := by
  cases paid <;> cases requested <;> cases missed <;> decide

--@ 25003 25005 25007 | 第十九日只书面申请、四十日如期出席，催缴函不触发，按期排期与直读责任信号并存 | c.40U §§12、14、16，同日开票收票，已返还，听证地点时段等另核，未把排期等同法定终局期限
theorem heardExample :
    ∃ request date : Nat, request=19 ∧ date=40 ∧ request≤21 ∧
      request<date ∧ date≤request+45 ∧ responded false true=true ∧
      reminder false true=false ∧ flatFinding false true false=true ∧
      stagedFinding false true false=false := by
  exact ⟨19,40,by decide⟩

--@ 25003 25007 | 任意案件池中将两项失败析取改为合取，信号全不变当且仅当每一未缺席案的两项按期状态相同 | §§12、16，未安排听证记为未缺席，只比较初始阶段自动信号，不把足额付款等于免责
theorem failureInert (paid requested missed : Nat → Bool) :
    (∀ i, flatFinding (paid i) (requested i) (missed i) =
      stagedFinding (paid i) (requested i) (missed i)) ↔
      (∀ i, missed i = false → paid i = requested i) := by
  have point (q r s : Bool) :
      (flatFinding q r s = stagedFinding q r s ↔ (s=false → q=r)) := by
    cases q <;> cases r <;> cases s <;> decide
  exact forall_congr' fun i => point _ _ _

--@ 25003 25007 | 只看每一响应渠道两种状态都能实现时，仍不能断定改写使拟制信号发生变化 | §§12、16，固定无缺席，比较两个假想输入池的付款和申请投影，不推同时付款和申请在某地可行
theorem invisiblePairs :
    let pool := fun (diagonal paid requested : Bool) => (paid == requested) = diagonal
    (∀ diagonal p, ∃ r, pool diagonal p r) ∧
    (∀ diagonal r, ∃ p, pool diagonal p r) ∧
    (∀ p r, pool true p r → flatFinding p r false = stagedFinding p r false) ∧
    (∀ p r, pool false p r → flatFinding p r false ≠ stagedFinding p r false) := by
  decide

--@ 25007 25006 | 无正当理由缺席直接失进一步上诉权，不等于有理由缺席即无责任，出席者收不利通知后十日另核 | §§15、16，原始程序适格，已收听证官不利决定，缺席有理由的实体资格不由此推断
theorem goodCause (absent good : Bool) (days : Nat) :
    let loss := absent && !good
    let dateGate := days≤10
    (absent=true → good=true → flatFinding false true absent=true ∧ loss=false) ∧
    (loss=true ∧ dateGate ↔ absent=true ∧ good=false ∧ days≤10) ∧
    (days=11 → ¬dateGate) := by
  simp [flatFinding]
  grind

--@ 25003 | 逾首二十一日后催缴，第二通知十四日内申请并书面宣誓未收原通知才进付款例外，三十日与手续费另核 | §12，未付且首轮无请求，收第二通知起算，申请与宣誓同日，不推迟交立即产生留置权
theorem secondNotice (day fee : Nat) (request sworn : Bool) :
    let exception := day≤14 ∧ request=true ∧ sworn=true
    (15≤day → day≤30 → request=true → sworn=true → ¬exception ∧ day≤30) ∧
      (exception ∧ fee>10 → day≤14 ∧ ¬fee≤10) ∧
      (day=14 → (exception ↔ request=true ∧ sworn=true)) := by
  dsimp only
  grind

--@ 25004 25005 | 邮寄审查不当然免除听证或司法审查，先收材料二十一日、另收听证申请四十五日，两期限重合要求材料晚二十四日 | §§13、14，分别有效、可累行，按安排截止而非终局裁决，未假设邮寄自动中止其他期限
theorem mailedReview (docs request : Nat) :
    let review := docs+21
    let schedule := request+45
    (review=schedule ↔ docs=request+24) ∧
      (docs≤request → review+24≤schedule) ∧ (docs=request+25 → review>schedule) := by
  dsimp only
  omega

--@ 25004 | 仅附照片不补签字及票号，邮寄异议不利才须在通知说明理由 | §13，其他姓名、地址、日期及材料均合格，签字异议路径，未断言机关可拒收
theorem mailReason (signed ticket lost reasons : Bool) :
    let packet := signed && ticket
    let response := !lost || reasons
    (packet=true ∧ response=false ↔ signed=true ∧ ticket=true ∧ lost=true ∧ reasons=false) ∧
      (ticket=false → packet=false) := by
  dsimp only
  grind

--@ 25011 25012 25009 | 采纳未撤销时地方相抵规则受替代与支付程序获多数通过可分离 | §§3、4、18，固定有效采纳、一般表决人数外给，撤销后仅不援用本章，未判旧规则自动复活
theorem adoption (revoked conflicts : Bool) (yes voters : Nat) (h : yes≤voters) :
    let superseded := !revoked && conflicts
    let paidProcedure := revoked=false ∧ 2*yes>voters
    (superseded=true ∧ ¬paidProcedure ↔
      revoked=false ∧ conflicts=true ∧ yes≤voters-yes) ∧
      (revoked=true → superseded=false ∧ ¬paidProcedure) := by
  dsimp only
  grind

--@ 25013 25002 24580 | 同区同种人行道除雪罚款须统一且逐件至多二百，只套一般三百上界会漏检 | c.40U §§5、11与c.40 §21D，业主相邻适用区域、本地已明确时间与范围，不含迟延费，固定无更低上限
theorem uniformFine (first second : Nat) :
    let localRule := first=second ∧ first≤200 ∧ second≤200
    let general := first≤300 ∧ second≤300
    (localRule → general) ∧
      (general ∧ ¬localRule ↔ first≤300 ∧ second≤300 ∧
        (first≠second ∨ first>200)) ∧
      (first=200 → second=199 → general ∧ ¬localRule) := by
  dsimp only
  omega

--@ 25000 25016 | 二〇一八短租扩定义不会自动改写第八条明列范围，只有纯短租未付款才新增定义而不入明列标签 | §§1、8，比较2010 c.26及2018 c.337 §3，普通类指住房、卫生或除雪，不推执法权或税收范围
theorem shortRental (unpaid general rental : Bool) :
    let old := unpaid && general
    let expanded := unpaid && (general || rental)
    let tag := general
    ((old != expanded) = (unpaid && rental && !tag)) ∧
      ((expanded && tag) = old) := by
  cases unpaid <;> cases general <;> cases rental <;> decide

--@ 25016 25017 25001 25005 | 人工票需三份并留一转一，自动票例外不取消预编号、送达地点和建档 | §§8–10、14，固定双轨适用且通知内容充分，人工转送最迟第三工作日后下一工作日开始，自动票不推免告知或免建档
theorem paperTicket (auto numbered building office docket : Bool) (copies shift : Nat) :
    let publicGate := numbered=true ∧ (building=true ∨ office=true) ∧ docket=true
    let format := publicGate ∧ (auto=true ∨ (copies=3 ∧ shift≤3))
    (format ∧ copies=1 ↔ publicGate ∧ auto=true ∧ copies=1) ∧
      (auto=false → format → shift+1≤4) ∧
      (office=false → building=false → ¬format) := by
  dsimp only
  grind

--@ 25014 25005 34976 | 兼任两章听证官仍须分别获任命且不得隶属本案开票部门，年度培训与每月两晚听证不可互代 | c.40U §§6、14及c.148A §1，限兼任及本章许可必要条件，晚数按不同晚计
theorem independentOfficer (appointed fireAppointment issuer annual : Bool) (evenings : Nat) :
    let common := appointed && fireAppointment
    let eligible := common=true ∧ issuer=false ∧ annual=true ∧ evenings≥2
    (eligible → appointed=true ∧ fireAppointment=true ∧ evenings>1) ∧
      (common=true → issuer=true → ¬eligible) ∧
      (annual=false → evenings≥2 → ¬eligible) := by
  dsimp only
  grind

--@ 25015 25005 24580 | 采用非刑事路径后市镇听证取代一般法院首审，交通规则仍不进该路径 | c.40U §§7、14与c.40 §21D，固定已采纳市镇、争议条例通知，本路径及适格书面请求，未推其他通知
theorem forumChoice (traffic authorized usesChapter : Bool) :
    let general := !traffic && authorized
    let municipal := general && usesChapter
    let court := general && !usesChapter
    (municipal && court)=false ∧ ((municipal || court)=general) ∧
      (traffic=true → municipal=false ∧ court=false) := by
  cases traffic <;> cases authorized <;> cases usesChapter <;> decide

--@ 34977 34978 | 同类建筑规范违反地方法晚发现与州法只写违反日起十五日，延迟差仅落在两个截止之间 | c.148A §§2(a)、3(a)，当场不可能交付，地方以发现为备选起点，州固定违反日起，排除特殊送达
theorem lateDiscovery (found mailed : Nat) (h : found≤mailed) :
    let localOK := mailed≤15 ∨ mailed≤found+15
    let stateOK := mailed≤15
    (localOK ∧ ¬stateOK ↔ mailed>15 ∧ mailed-found≤15) ∧
      (found=0 → (localOK ↔ stateOK)) := by
  dsimp only
  omega

--@ 34976 34978 34977 | 同为二十一日选项，州案请求听证直接到法院书记官、地方案先到市镇，州案法院定义又含无住房法院的回退 | c.148A §§1、2(c)、3(c)，非警告，固定同日收票及合格请求，假设有地域管辖区院，未认定现实县分布
theorem stateRoute (state housing : Bool) (days : Nat) :
    let town := state=false ∧ days≤21
    let district := state=true ∧ housing=false ∧ days≤21
    let housingCourt := state=true ∧ housing=true ∧ days≤21
    ((town ∨ district ∨ housingCourt) ↔ days≤21) ∧
    ¬(town ∧ district) ∧ ¬(district ∧ housingCourt) := by
  dsimp only
  grind

--@ 34978 25007 | 州票与市镇费用的持续违反后许可程序证据中，州明列发票人宣誓书，市镇款无同样明文 | c.148A §3(e)、c.40U §16，限同一涉事建筑的市镇许可，已有效认定且待改，证据可用非必采
theorem affidavit (continues sworn : Bool) :
    let stateGate := continues && sworn
    let localGate := continues
    ((stateGate != localGate) = (continues && !sworn)) ∧
      (stateGate=true → localGate=true) := by
  cases continues <;> cases sworn <;> decide

--@ 34976 34979 | 统一表格收费不超实际制表成本，个案表列额不超该项法定上限，合计不超无助于逐项核验 | c.148A §§1、4，地方执法表格，费用主体不同，不作总收款判断
theorem formCost (cost fee fine cap : Nat) :
    let valid := fee≤cost ∧ fine≤cap
    (valid → fee+fine≤cost+cap) ∧
    (fee+fine=cost+cap → (valid ↔ fee=cost ∧ fine=cap)) ∧
      (fee=cost+1 → fine+1=cap → fee+fine=cost+cap ∧ ¬valid) := by
  dsimp only
  omega

--@ 25008 34980 | 两章地方款均入普通基金但建筑执法专用及听证官年津贴二千五百下限另存，州票不并入 | c.40U §17、c.148A §5，地方双轨金额各给，仅比较本两条资金入口和专款，短缺不推豁免或可任意挪用
theorem earmark (municipal building state stipend : Nat) :
    let general := municipal + building
    (general + state = general ↔ state=0) ∧
    (stipend≥2500 → building<2500 → building<stipend) ∧
      (general≥2500 → building<2500 → municipal>0) := by
  dsimp only
  omega


abbrev majority (votes total : Nat) := total < 2*votes
abbrev supermajority (votes total : Nat) := 2*total ≤ 3*votes

--@ 24544 24573 24571 24572 | 一般乡镇法人诉权延伸至市，功能特区即使名称不同同受诉讼条件，专属损害费用评摊不可外推 | §§1、1A、1B、2，排除另有明文，功能为法定列举之一，限对成员评摊并假定c.258适格损害
theorem legalEntity (city town functionDistrict conditions charge : Bool)
    (h : functionDistrict=true → city=false ∧ town=false) :
    let canSue := (city || town || functionDistrict) && conditions
    let districtCost := functionDistrict && charge
    (canSue=true ∧ city=false ∧ town=false ↔
      functionDistrict=true ∧ conditions=true) ∧
      (districtCost=true → city=false ∧ town=false) := by
  dsimp only
  grind

--@ 24626 24676 | 镇民大会批准合同与拨款分别核，目的或条款违反法律时两项票决不能补正 | §§4、5，仅有镇民大会的镇，法人权限内，无章程特别授权，未推独立债务有效性
theorem spendingPower (deal funds lawful : Bool) :
    let contract := deal && lawful
    let budget := funds && lawful
    ((contract != budget) = (lawful && (deal != funds))) ∧
      (lawful=false → contract=false ∧ budget=false) := by
  cases deal <;> cases funds <;> cases lawful <;> decide

--@ 24545 | 未自设市场的小镇仍有百分之五联署指定场地门，万人线只影响主动设场的镇 | §10，真实有效签名、正选民数、无已维持市场，农业部门批准及文书另核
theorem market (pop registered signed : Nat) (city : Bool)
    (h : registered>0 ∧ signed≤registered) :
    let voluntary := city=true ∨ pop≥10000
    let petition := 20*signed≥registered
    (petition ∧ ¬voluntary ↔ city=false ∧ pop<10000 ∧ 20*signed≥registered) ∧
      (petition → signed>0) ∧ (registered=101 → (petition ↔ signed≥6)) := by
  dsimp only
  grind

--@ 24546 | 森林防火估值千分之一与补贴上限叠加，首购可达五百但符合换置时最多百元 | §11，限低估值镇，审批推荐均有，州年度总额尚足，费用以二元整数倍，同价换置且同年无其他
theorem forestAid (valuation half : Nat)
    (h : valuation≤1750000 ∧ 2000*half≤valuation) :
    let first := min half 500
    let replacement := min half 100
    (first≠replacement ↔ half>100) ∧
      (first=500 → valuation≥1000000) ∧ half≤875 := by
  dsimp only
  omega

--@ 24547 24550 | 若第十一A条旧目的转引有实例且允许单市成区，与通常两相邻市镇门只在跨区条件缺失时分离 | §§11A、12B，仅作条件解读，现§5不含(25A)，未认定单市有权，设相邻与人数为必要门
theorem beachReference (municipalities : Nat) (city purpose contiguous : Bool) :
    let special := municipalities=1 ∧ city=true ∧ purpose=true
    let usual := municipalities≥2 ∧ contiguous=true
    ((special ∨ usual) ∧ ¬usual ↔ municipalities=1 ∧ city=true ∧ purpose=true) ∧
      (purpose=false → (special ∨ usual ↔ usual)) := by
  dsimp only
  grind

--@ 24548 24550 | 镇办浴场须年会三分之二，加入相邻公共海滩区的年会投票没有同样明列比例，联合委员会按市制扩充 | §§12、12B，排除旧采纳，镇已在年会有效表决，普通市二人、两院市三人、镇一人，按角色计
theorem beachVotes (yes total towns cities twoBoards : Nat)
    (h : twoBoards≤cities ∧ towns≥1 ∧ towns+cities≥2) :
    let joint := towns+2*cities+twoBoards
    (majority yes total ∧ ¬supermajority yes total ↔ total<2*yes ∧ 3*yes<2*total) ∧
      (towns+cities ≤ joint ∧ joint ≤ 3*(towns+cities)-2) ∧
      (joint=towns+cities ↔ cities=0) := by
  dsimp only
  unfold majority supermajority
  omega

--@ 24551 24555 | 海滩区停车经营特许权须听证后最高适格报价，价高不负责者不能挤掉次高，罚款及规则张贴另受约束 | §§12C、12G，已决定授予、两名不同报价、低者适格、固定规则合理且平等开放
theorem concession (low high copies fine : Nat) (hearing responsible : Bool) (h : low<high) :
    let selected := if hearing then (if responsible then high else low) else 0
    let ruleGate := copies≥1 ∧ fine≤20
    (hearing=true → (selected=low ↔ responsible=false)) ∧
      (hearing=true → responsible=true → fine=21 → selected=high ∧ ¬ruleGate) ∧
      (copies=0 → ¬ruleGate) := by
  dsimp only
  grind

--@ 24552 24553 | 区征收浴场建设分摊时成员借款未超上限不代替指定区司库保证与按令付款 | §§12D、12E，仅成员已获建设分摊，成员司库已指定、其他条款已满足，c.44限额外给
theorem districtTreasurer (existing newDebt cap : Nat) (bond warrant : Bool) :
    let room := existing+newDebt≤cap
    let release := bond && warrant
    (room ∧ release=false ↔ existing≤cap ∧ newDebt≤cap-existing ∧
      (bond=false ∨ warrant=false)) ∧
    (existing=cap → room → newDebt=0) := by
  dsimp only
  grind

--@ 24554 | 两成员区内职工跨镇工作不改变法定雇主，按工地归属仅在跨镇时改变身份 | §12F，直接雇用、仅一处区内住所，非外包，保留退休公务权益，不推区外居民规则
theorem beachStaff (residence work : Bool) :
    let employer := if residence then 1 else 2
    let atSite := if work then 1 else 2
    employer≠0 ∧ (employer≠atSite ↔ residence≠work) := by
  cases residence <;> cases work <;> decide

--@ 24556 24557 24692 | 建筑、工伤与失业基金同以余额百分之一为停拨门，失业年度额度千分之一是前两者的两倍 | §§13、13A、5E，适格市镇均已采纳，等额估值和期初余额、年度正拨款，不把期初门改写为期末限制
theorem insuranceFunds (value balance addition : Nat) (h : addition>0) :
    let property := 100*balance<value ∧ 2000*addition≤value
    let workers := 100*balance<value ∧ 2000*addition≤value
    let unemployment := 100*balance<value ∧ 1000*addition≤value
    (property ↔ workers) ∧ (workers → unemployment ∧ value≥2000) ∧
    (unemployment ∧ ¬property ↔
      100*balance<value ∧ 1000*addition≤value ∧ value<2000*addition) ∧
      (value=2000 → balance=19 → addition=2 → unemployment ∧ 100*(balance+addition)>value) := by
  dsimp only
  omega

--@ 24556 24557 24559 | 建筑基金支付保险费的连续五年条件不能移入工伤保险，另轨自保余额仅付清该年后按需转年 | §§13、13A、13C，各自已成立且有可用余款，五年未拨不因满额，自保与保险分设市镇
theorem transferReserve (lapse : Nat) (claimsDone need : Bool) :
    let property := lapse≥5
    let workers := true
    let later := claimsDone && need
    (lapse=4 → ¬property ∧ workers=true) ∧
      (later=false ∧ property ↔ lapse≥5 ∧ (claimsDone=false ∨ need=false)) ∧
      (claimsDone=false → later=false) := by
  dsimp only
  grind

--@ 24558 | 三千人以下含本数的镇校医免租房经费上界五百，两道边界分别检验 | §13B，已依法采纳且用途合格，金额整元，非当然补贴
theorem physicianHouse (residents grant : Nat) :
    let eligible := residents≤3000 ∧ grant≤500
    (eligible ∧ ¬(residents+1≤3000 ∧ grant+1≤500) ↔
      eligible ∧ (residents=3000 ∨ grant=500)) ∧
    (residents=3001 → grant=0 → ¬eligible) := by
  dsimp only
  omega

--@ 24560 24561 | 区域学区终止任职带薪缺勤储备追加限年度预算，专项教育余额两分及后续支出表决不同 | §§13D、13E，两个已建基金，无利息，合格未来用途，成员过半数已按相应机关表决，未用分子代替全体投票
theorem schoolReserves (balance spending yes members : Nat) (budget committee : Bool)
    (h : yes≤members) :
    let absenceAddition := budget
    let educationRelease := 50*balance≤spending ∧ committee=true ∧ majority yes members
    (educationRelease ∧ absenceAddition=false ↔
      50*balance≤spending ∧ committee=true ∧ yes>members-yes ∧ budget=false) ∧
    (spending=1000 → educationRelease → balance≤20) := by
  unfold majority
  dsimp only
  grind

def regional (a b c : Nat) := (decide (majority a 3) && decide (majority b 3)) ||
  (decide (majority a 3) && decide (majority c 3)) ||
  (decide (majority b 3) && decide (majority c 3))

--@ 24561 | 三成员市各三票，同样四张赞成可因分布获准或未获，五张赞成也可能未过双层多数 | §13E，学委已多数、三个三人市议会各无缺席弃权，支出用途及余额已合格
theorem nestedMajority :
    (2+2+0:Nat)=3+1+0 ∧ regional 2 2 0=true ∧ regional 3 1 0=false ∧
    regional 3 1 1=false ∧ majority (3+1+1) 9 := by
  decide

--@ 24561 | 将双层多数误扁平为九票直接多数时两方向都可能出错，但只发生于总数四或五票 | §13E，同上完整表决，仅比较成员表决层
theorem pooledError (a b c : Nat) (h : a≤3 ∧ b≤3 ∧ c≤3) :
    (regional a b c=true ∧ ¬majority (a+b+c) 9 → a+b+c=4) ∧
      (regional a b c=false ∧ majority (a+b+c) 9 → a+b+c=5) := by
  unfold regional majority
  simp
  grind

--@ 24562 | 非波士顿市购地三年平均估值加四分之一上限无须先取整，拨款另需三分之二 | §14，市内尚非公用、特殊购置权不存在、已先授权，限买地非征收或镇
theorem purchaseLand (sum3 price yes size : Nat) :
    let valid := 12*price≤5*sum3 ∧ supermajority yes size
    (valid → 4*price≤5*sum3) ∧
    (sum3=242 → price=101 → ¬valid) ∧
      (sum3=243 → price=101 → (valid ↔ 3*yes≥2*size)) := by
  unfold supermajority
  dsimp only
  omega

--@ 24563 24565 | 跨境征收地向所在地先行报价后，六月拒未接受再有三月处置窗，供水路径另需部门批准 | §§15、15B，普通处置已满足三分之二及底价，供水地不再需要且建议已获，均按相应报价，所列月份是届满整月点
theorem hostOffer (elapsed : Nat) (accepted approval : Bool) :
    let ordinary := accepted=false ∧ elapsed>6 ∧ elapsed≤6+3
    let water := ordinary ∧ approval=true
    (ordinary ∧ ¬water ↔ accepted=false ∧ 7≤elapsed ∧ elapsed≤9 ∧ approval=false) ∧
      (elapsed=10 → ¬water ∧ ¬ordinary) := by
  dsimp only
  grind

--@ 24564 | 低中收入住房内部移管若采纳简单多数仅改变过半未达三分之二者，公园与产权限制仍阻却 | §15A，固定先前无需原用途、已通知、城市主管同意，所有人投票，排除其他限制，操场不自动按公园处理
theorem internalHousing (size yes : Nat) (accepted housing park title : Bool) :
    let valid := park=false ∧ title=true
    let usual := valid ∧ supermajority yes size
    let special := valid ∧ (if accepted && housing then majority yes size else supermajority yes size)
    (special ∧ ¬usual ↔ valid ∧ accepted=true ∧ housing=true ∧
       size<2*yes ∧ 3*yes<2*size) := by
  dsimp only
  unfold majority supermajority
  grind

--@ 24564 | 五席首次有门槛差，但六席又完全相同，七席以上总能构造差异 | §15A，假定全员投票且每种赞成数可实现，仅比较投票覆盖，不主张特定规模市议会实存
theorem housingInert (n : Nat) (h : n>0) :
    (∀ y : Nat, y≤n → (majority y n ↔ supermajority y n)) ↔ n≤4 ∨ n=6 := by
  unfold majority supermajority
  constructor
  · intro agree
    have hh := agree (n/2+1) (by omega)
    omega
  · intro h' y hy
    omega

--@ 24566 | 编号路全在市内且州未拥有也未维护才进例外，指定后清石墙同意须另有两次公告和七日间隔 | §15C，固定推荐、有效指定票，非州公路、非并案树木听证，公告次数固定至多二，书面同意仍需在先
theorem scenic (inside owned maintained consent : Bool) (ads lead : Nat) :
    let eligible := inside && !owned && !maintained
    let wall := eligible=true ∧ consent=true ∧ ads=2 ∧ lead≥7
    (wall → owned=false ∧ maintained=false) ∧
      (eligible=true → consent=true → lead≥7 → (wall ↔ ads=2)) := by
  dsimp only
  grind

--@ 24567 24568 24569 | 城市按临街长度摊派洒水费，免普通税仍出单，减免另需原认证者建议 | §§16–18，固定全额或部分已决定、同费率二地一倍和两倍临街，非推实际获减免
theorem frontage (base rebate : Nat) (adopt exempt recommendation : Bool) :
    let first := if adopt then base else 0
    let second := if adopt then base+base else 0
    let regular := if exempt then 0 else first
    let separate := if exempt then first else 0
    let passes := rebate≤first ∧ (rebate>0 → recommendation=true)
    (first+second=if adopt then 3*base else 0) ∧ (regular+separate=first) ∧
      (passes ∧ rebate>0 ↔ adopt=true ∧ recommendation=true ∧ 0<rebate ∧ rebate≤base) := by
  dsimp only
  grind

--@ 24570 24574 | 救急债券最迟两年与交付即现金清偿相互独立，尚欠债时收款不得挪为他用 | §§19、20，已处适格紧急时期且成本补偿可行，按语境将原文by applied读作be applied
theorem distress (term delay : Nat) (diversion owed cash : Bool) :
    let bond := term≤24
    let receipt := cash=true ∧ delay=0 ∧ ¬(owed=true ∧ diversion=true)
    (bond ∧ ¬receipt ↔ term≤24 ∧
      (cash=false ∨ delay>0 ∨ (owed=true ∧ diversion=true))) ∧
      (term=24 → delay=1 → bond ∧ ¬receipt) := by
  dsimp only
  grind


/- Commission on Disability. Entry i counts first appointments expiring after i years.
   Other conditions, including identity qualifications, are held fixed. -/
def exactThirds (n a b c : Nat) : Prop :=
  a+b+c=n ∧ 3*a=n ∧ 3*b=n ∧ 3*c=n
def nearThirds (n a b c : Nat) : Prop :=
  a+b+c=n ∧ (a≤b+1 ∧ b≤a+1) ∧ (a≤c+1 ∧ c≤a+1) ∧ (b≤c+1 ∧ c≤b+1)

--@ 24734 | 五至十三席均可构造相差最多一人的初任表，精确三分之一仅六、九、十二席可行 | c.40 §8J，满编每人恰一初任期，近似为待检验解释，任职资格和采纳另给
theorem exactSizes (n : Nat) (h : 5≤n ∧ n≤13) :
    ((∃ a b c, exactThirds n a b c) ↔ n=6 ∨ n=9 ∨ n=12) ∧
      (∃ a b c, nearThirds n a b c) := by
  constructor
  · constructor
    · rintro ⟨a,b,c,ha⟩
      unfold exactThirds at ha
      omega
    · intro legal
      exact ⟨n/3,n/3,n/3,by unfold exactThirds; omega⟩
  · exact ⟨n/3,(n+1)/3,(n+2)/3,by unfold nearThirds; omega⟩

--@ 24734 | 若初任总席数为三的倍数，把精确轮替改为人数尽量均衡不会改变任一排班的判断，反向亦然 | §8J，完整初任样本空间，排班只记每组人数，不要求现实所有表都被提案
theorem termRuleInert (n : Nat) :
    (∀ a b c, exactThirds n a b c ↔ nearThirds n a b c) ↔ n%3=0 := by
  constructor
  · intro h
    have ex := (h (n/3) ((n+1)/3) ((n+2)/3)).mpr (by unfold nearThirds; omega)
    unfold exactThirds at ex
    omega
  · intro h a b c
    unfold exactThirds nearThirds
    omega

--@ 24734 | 七人初任的最均衡安排恰有三张人数表，州样本二二三是其中一张且精确解不存在 | §8J与Westborough通过的七席动议，忽略身份排列，未认定该镇实际采用州样本
theorem sevenTable (a b c : Nat) :
    ¬exactThirds 7 a b c ∧
      (nearThirds 7 a b c ↔ (a=2 ∧ b=2 ∧ c=3) ∨
        (a=2 ∧ b=3 ∧ c=2) ∨ (a=3 ∧ b=2 ∧ c=2)) := by
  unfold exactThirds nearThirds
  omega

def sampleFits (a b c : Nat) := a≤2 ∧ b≤2 ∧ c≤3
def balancedFits (a b c : Nat) :=
  ∃ x y z, nearThirds 7 x y z ∧ a≤x ∧ b≤y ∧ c≤z

--@ 24734 | 七席中任意两名的任何任期组合都能同时扩充到样本与均衡表，但三人同获一年或同获两年只在均衡表可行 | §8J两种近似约定，身份约束独立于初任长度，余人可自由分配，非真实修法
theorem sampleBoundary (a b c : Nat) (h : a+b+c≤3) :
    balancedFits a b c ∧
      ((balancedFits a b c ∧ ¬sampleFits a b c) ↔
        (a=3 ∧ b=0 ∧ c=0) ∨ (a=0 ∧ b=3 ∧ c=0)) := by
  have extendable : balancedFits a b c := by
    by_cases ha : a=3
    · exact ⟨3,2,2,by unfold nearThirds; omega⟩
    by_cases hb : b=3
    · exact ⟨2,3,2,by unfold nearThirds; omega⟩
    exact ⟨2,2,3,by unfold nearThirds; omega⟩
  refine ⟨extendable, ?_⟩
  simp only [extendable, true_and, sampleFits]
  omega

--@ 24734 | 七席每年人数与理想三分之一的最大偏差至少三分之二人，二二三恰达下界 | §8J，以偏差乘三作整数比较，完整七席制，未把最小偏差当法定取整规则
theorem roundingCost (a b c k : Nat) (h : a+b+c=7) :
    let close := fun m : Nat => 3*m≤7+k ∧ 7≤3*m+k
    (close a ∧ close b ∧ close c → k≥2) ∧
      (k=2 → (close a ∧ close b ∧ close c ↔ nearThirds 7 a b c)) := by
  dsimp only
  unfold nearThirds
  omega

--@ 24734 | 州挂样本家属成员若按可选处理，与法条必备只在其他条件齐备且无家属时分离 | §8J，七席、人数及官员条件已核，家属按至少一人，允许资格重合，样本非独立法源
theorem relatives (disabled : Nat) (official family : Bool) (h : disabled≤7) :
    let strict := majority disabled 7 ∧ official=true ∧ family=true
    let optional := majority disabled 7 ∧ official=true
    (optional ∧ ¬strict ↔ 4≤disabled ∧ disabled≤7 ∧ official=true ∧ family=false) ∧
      (disabled=3 → ¬optional) := by
  dsimp only
  unfold majority
  grind

--@ 24734 24591 | 十次会议不等于残障停车专户已可列支，推荐、市长和议会批准及专门用途仍需齐备 | §§8J、22G，已采纳且罚收入专户，限市，会议次数只作独立履职指标，利息同样受限
theorem parkingAccount (meetings : Nat) (recommend mayor council benefit : Bool) :
    let release := recommend && mayor && council && benefit
    ((meetings≥10 ∧ release=false) ↔ meetings≥10 ∧
      (recommend=false ∨ mayor=false ∨ council=false ∨ benefit=false)) ∧
      (meetings=9 → release=true → meetings<10 ∧ benefit=true) := by
  dsimp only
  grind

--@ 24728 24734 | 历史委员会可配不超过正员数的候补，若合并任期，七正员最少加二候补才可整三等分 | §§8D、8J，历史条本身含约字，仅把精确分组作为较严比较，不把候补移植给残障委员会
theorem alternates (alt : Nat) (h : alt≤7) :
    ((∃ a b c, exactThirds (7+alt) a b c) ↔ alt=2 ∨ alt=5) ∧
      (nearThirds 7 2 2 3 ∧ ¬exactThirds 7 2 2 3) := by
  unfold exactThirds nearThirds
  constructor
  · constructor
    · rintro ⟨a,b,c,ha⟩
      omega
    · intro ha
      exact ⟨(7+alt)/3,(7+alt)/3,(7+alt)/3,by omega⟩
  · omega

--@ 24725 24729 24733 | 三类委员会同取合格人数时最多七席，产业按约五分之一、青年与能源按约三分之一，若硬译等分无共同解 | §§8A、8E、8I，前者五至十五，后二者三至二十一及三至七，假设同人数非要求同人，反证硬译
theorem staggered (n : Nat) (h : 5≤n ∧ n≤15 ∧ 3≤n ∧ n≤21 ∧ 3≤n ∧ n≤7) :
    n≤7 ∧ (n%5=0 → n%3≠0) ∧ (n%3=0 → n=6) ∧ (n%5=0 → n=5) := by omega

--@ 24735 24734 | 同一经理制普通镇，制图委员会与残障委员会都经经理提名及镇务委员会批准，人数交集五至七 | §§8K、8J，排除镇议会制，章程无变体，其他资格另判，未推同一成员任职
theorem mapSize (n : Nat) (approval : Bool) :
    let mapGate := 3≤n ∧ n≤7 ∧ approval=true
    let accessGate := 5≤n ∧ n≤13 ∧ approval=true
    (mapGate ∧ accessGate ↔ 5≤n ∧ n≤7 ∧ approval=true) ∧
      (approval=false → ¬mapGate ∧ ¬accessGate) := by
  dsimp only
  grind

--@ 24726 24730 | 老龄与消费者机构年报各送不同机关，老龄持有人身识别信息未因申报转为公开记录 | §§8B、8F，年报已报当地，两项副本分别给老龄部门与消费者理事会，假定信息仍在老龄理事会
theorem reports (sentAging sentConsumer identifies benefit compliant : Bool) :
    let both := sentAging && sentConsumer
    let privacy := identifies
    let useBreach := identifies && benefit && !compliant
    (both=true ∧ useBreach=true ↔ sentAging=true ∧ sentConsumer=true ∧
      identifies=true ∧ benefit=true ∧ compliant=false) ∧
      (useBreach=true → privacy=true) := by
  dsimp only
  grind

--@ 24731 | 合法警务互助在途仍保既有补偿权，提供协助时保留原有权限不能据此扩权 | §8G，固定有效协议及辖域，不推实施行为或新增权限
theorem travelAid (outbound serving returning employment prior : Bool) :
    let benefits := (outbound || serving || returning) && employment && prior
    let operational := serving
    (benefits=true ∧ operational=false ↔ (outbound=true ∨ returning=true) ∧
       employment=true ∧ prior=true ∧ serving=false) := by
  dsimp only
  grind

--@ 24732 | 联合回收须全体同意并先咨询，普通多数与前置咨询互不能代替 | §8H，固定各地立法批准按同意数计，仅文字权限，非实际设立
theorem jointRecycling (yes total : Nat) (consulted : Bool) (h : yes≤total ∧ total>0) :
    let valid := yes=total ∧ consulted=true
    (valid → majority yes total) ∧
    (majority yes total ∧ ¬valid ↔ total<2*yes ∧
      (yes<total ∨ consulted=false)) := by
  dsimp only
  unfold majority
  grind


--@ 24575 24596 | 镇规污水接入特别上限五十，代履行费用即使高于处罚也只在罚额内按合同追索 | §§21(6)、31，镇规明令义务、指名代履行、非其他专法，无须把罚款与全部费用相加
theorem substitute (fee cost : Nat) (h : fee≤50) :
    let recovered := min cost fee
    recovered≤50 ∧ recovered≤300 ∧ (cost>50 → cost-recovered≥cost-50) ∧
      (cost≥50 → recovered=fee) := by
  dsimp only
  omega

--@ 24576 24577 | 工时和带薪假各有旧法上下限，学校委员会任命人员同时排除，人员申诉还须排除变更条款及其他上诉管辖 | §§21A、B，固定市已合宪章设立且不超经费，合同内行政裁量，旧法以一九五二元日为准
theorem employee (work hours leave floor : Nat) (school change appeal : Bool) :
    let schedule := school=false ∧ work≤hours ∧ leave≥floor
    let grievance := !school && !change && !appeal
    (schedule ∧ grievance=false ↔ school=false ∧ work≤hours ∧ leave≥floor ∧
      (change=true ∨ appeal=true)) ∧ (school=true → ¬schedule ∧ grievance=false) := by
  dsimp only
  grind

--@ 24578 24579 | 工会候补代表的带薪出席酌权与军人纪念活动休假不同，安全关键岗位例外只见后者 | §§21C、21C½，已采纳两款，适格退伍人员或团体成员，固定两类活动，军人假是否带薪另由市镇定
theorem unionLeave (alternate veteran essential pay : Bool) :
    let convention := alternate
    let memorial := veteran && !essential
    (convention=true ∧ memorial=false ↔
      alternate=true ∧ (veteran=false ∨ essential=true)) ∧
      (memorial=true → ((memorial && pay) = pay)) := by
  dsimp only
  grind

--@ 24581 | 地方账单只有过期未付才入约定利率且上限随税单可收利率，单改上限未必改变合法性 | §21E，有权机关已生效设定，逾期未付，按相同单位比较，不定c.59 §57外部数值
theorem rateChange (rate low high : Nat) (past : Bool) (h : low≤high) :
    let valid := fun cap => past=true ∧ rate≤cap
    (¬(valid low ↔ valid high) ↔ past=true ∧ low<rate ∧ rate≤high) := by
  dsimp only
  grind

--@ 24582 24583 | 残障停车超时不罚与计时免收费分开，外州和加拿大省承认证件可同时进入两款 | §§22、22A，适格驾驶人且无妨碍，省外证件明确，马州特殊牌或载客标牌按对应要件，未推私人场所
theorem parkingTime (imported ownedPlate carriedPlacard meter : Bool) :
    let marker := imported || ownedPlate || carriedPlacard
    let overtime := marker
    let free := meter && marker
    (imported=true → overtime=true ∧ free=meter) ∧
      ((overtime != free) = (marker && !meter)) := by
  dsimp only
  grind

--@ 24583 24588 | 无障碍预留车位最少八英尺不含通道，施工遇最近普通位应替代，阻占拖移另核波士顿及标明公车例外 | §§22A、22D，已采纳与有权拖移规则均给定，预留位被不适格车辆占用，不外推其他拖车权限
theorem ramp (width aisle : Nat) (event nearest boston official : Bool) :
    let alternative := event && nearest
    let removable := !boston && !official
    (width+aisle≥8 → width<8 → aisle≥1) ∧
      (alternative=true ∧ removable=false ↔
        event=true ∧ nearest=true ∧ (boston=true ∨ official=true)) := by
  dsimp only
  grind

--@ 24585 24583 | 退伍军人市政厅专位所有、驾驶及车牌缺一不可，违反罚一百与无障碍罚区间交于一百，零排放上限只五十 | §§22A¾、22A，分别指定合法，工作时段，非收费叠加，均不推自动移车
theorem veteranBay (owns drives plate : Bool) (fine : Nat) :
    let free := owns && drives && plate
    let veteran := free=false ∧ fine=100
    let disabled := 100≤fine ∧ fine≤300
    let zero := fine≤50
    (veteran → disabled ∧ ¬zero) ∧
      (drives=true → plate=true → owns=false → fine=100 → veteran) := by
  dsimp only
  grind

--@ 24583 24584 24587 | 街上计时器与自行车投币锁均可引出场外设备，专户区须区内来源且专用，场外款须另采纳才走接驳用途 | §§22A、22A½、22C，限市有场外地，已划区并指定区内专款，接驳至公共交通
theorem parkingDistrict (meter cycle localSource inside adopted : Bool) :
    let original := meter || cycle
    let dedicated := original && localSource && inside
    let shuttle := original && adopted
    (shuttle=true ∧ dedicated=false ↔ (meter=true ∨ cycle=true) ∧
      adopted=true ∧ (localSource=false ∨ inside=false)) ∧
      (original=false → dedicated=false ∧ shuttle=false) := by
  dsimp only
  grind

--@ 24586 | 公共海滩六百英尺与合格工商业楼及楼距表群六百英尺是替代门，五年租期不随之放宽 | §22B，已采纳安装，楼至表距离按but后主语楼读，至少三十表且公路部门核准，均整英尺
theorem offstreet (beach shop group meters term : Nat) :
    let inland := shop≤600 ∧ group≤600 ∧ meters≥30
    let lease := term≤5 ∧ (inland ∨ beach≤600)
    (meters=29 → (lease ↔ term≤5 ∧ beach≤600)) ∧
      (beach=601 → term=5 → (lease ↔ inland)) ∧
      (lease → term≤5) := by
  dsimp only
  omega

--@ 24589 | 市有设施上空九十九年租期、连续三周公告及距首刊三个月开标缺一不可 | §22E，非公园等排除，密封有图纸且认定最有利、所需主管和表决手续另核，周与历月不换算
theorem airspace (years weeks months : Nat) :
    let eligible := years≤99 ∧ weeks≥3 ∧ months≥3
    (weeks=3 → months=2 → ¬eligible) ∧
      (years=99 → (eligible ↔ min weeks months≥3)) := by
  dsimp only
  omega

--@ 24590 | 重定服务费一般取代旧限额，选举与公开记录的排除不同于酒牌等不取代，新费未定仍沿旧额 | §22F，已采纳，合理性已核，服务类型依条列，排除另有变更
theorem serviceFee (old proposed : Nat) (record election listed appointed approved setFee : Bool) :
    let available := !record && !election && (!appointed || approved)
    let replace := available && !listed && setFee
    let charged := if replace then proposed else old
    (charged≠old ↔ proposed≠old ∧ record=false ∧ election=false ∧
      (appointed=false ∨ approved=true) ∧ listed=false ∧ setFee=true) ∧
      (setFee=false → charged=old) := by
  dsimp only
  grind

--@ 24592 24593 | 市建筑突出物与售冰罚金均上限二十，前者另有报刊后六十日等待，不能推给后者 | §§23、24，已合法公布，后款只核罚金上界，不判冰规生效日
theorem projections (days amount : Nat) :
    let roof := days≥60 ∧ amount≤20
    let ice := amount≤20
    (ice ∧ ¬roof ↔ amount≤20 ∧ days<60) ∧
      (days=60 → (ice ↔ roof)) := by
  dsimp only
  omega

--@ 24597 | 镇规公示公告栏须至少五处且每区均有，报纸两次末间七日或每户交付可另行满足 | §32，取一般镇规、两刊或更少，固定其他内容程序，按已占用住房全交付
theorem townPosting (sites precincts served publications gap : Nat) (delivery : Bool)
    (h : served≤sites ∧ served≤precincts) :
    let localGate := sites≥5 ∧ served=precincts
    let publicized := localGate ∨ (publications=2 ∧ gap≥7) ∨ delivery=true
    (localGate → sites≥max precincts 5) ∧
    (precincts=6 → sites=5 → gap=6 → (publicized ↔ delivery=true)) := by
  dsimp only
  grind

--@ 24597 | 总检察长就规划听证缺陷中止后恢复至少留十日，异议期二十一日与可免缺陷门不可混 | §32特殊路径，受理后已用天数，书记员依法张贴及登报、无书面展期，居民有资格且合式提交，不剥夺另诉
theorem suspended (used objection : Nat) (h : used≤90) :
    let remaining := max (90-used) 10
    let timely := objection≤21
    (remaining>90-used ↔ used>80) ∧
      (remaining+used = max 90 (used+10)) ∧
      (used=89 → objection=21 → timely ∧ remaining=10) := by
  dsimp only
  omega

--@ 24597 24598 | 长于八页城市条例有章程公告简化但规划摘要仍须两次，镇规报纸路径另要间隔一周 | §§32、32A，接受条款城市与镇分别比较，只检长篇规划条例摘要次数与镇报纸路径，无另选张贴
theorem citySummary (pages publications gap : Nat) :
    let city := pages>8 ∧ publications≥2
    let town := publications=2 ∧ gap≥7
    (publications=2 → (city ∧ ¬town ↔ pages≥9 ∧ gap≤6)) ∧
      (pages=8 → ¬city) := by
  dsimp only
  omega

--@ 24599 24600 | 规划汇编售额不得超过估计编印发行成本，镇机关罚则规章生效后十日备案为另项 | §§32B、33，固定同时收录的适格土地使用规章，汇编认证不能替代备案
theorem publicationCost (price print distribute sale days : Nat) :
    let ok := price≤print+distribute+sale
    (ok ∧ days>10 ↔ price≤print+distribute+sale ∧ days≥11) ∧
      (days=10 → price>print+distribute → ok → sale>0) := by
  dsimp only
  omega

--@ 24601 24602 | 镇强制拘留所人口严格过五千，未维护镇罚与选任怠慢逐委员个人罚各计每月十元 | §§34、35，未维护含未供处方药或营养餐，固定镇及任命义务，非市个人三月门
theorem lockup (population months members : Nat) (med meals : Bool)
    (h : months>0 ∧ members≥2) :
    let town := if population>5000 ∧ (med=false ∨ meals=false) then 10*months else 0
    let personal := if population>5000 then 10*months else 0
    (town>0 ↔ population>5000 ∧ (med=false ∨ meals=false)) ∧
      (personal>0 → personal+personal>town) ∧
      (population=5000 → town=0 ∧ personal=0 ∧ members≥2) := by
  dsimp only
  grind

--@ 24602 24603 24607 | 守所人应三日接受，实际拘押日不足一天也可计五十，拒绝适当执法访问的处罚另限五至二十 | §§35–37，任命有宣誓，适格令状及实际拘押回报，固定合法访问及拒绝，不推实收
theorem custodian (acceptance whole fine : Nat) (fraction : Bool) :
    let days := whole + (if fraction then 1 else 0)
    let penalty := 5≤fine ∧ fine≤20
    (whole=0 → fraction=true → 50*days=50) ∧
    (penalty → days≥1 → fine<50*days) ∧
      (acceptance=3 → whole=0 → fraction=true → penalty → acceptance≤3 ∧ fine<50*days) := by
  dsimp only
  grind

--@ 24608 | 宵禁书面公告后至少两小时生效，七十二小时从生效起，新条件又须提前两小时通知 | §37A，满足动乱或危险及公共安全必要、合理应急例外，取最早生效，无提前终止和续发，非一般条例
theorem curfew (hour announce : Nat) :
    let active := 2≤hour ∧ hour<2+72
    let changed := active ∧ announce+2≤hour
    (changed → announce≤71) ∧
      (hour=73 → (changed ↔ announce≤71)) ∧
      (hour=74 → ¬active) := by
  dsimp only
  omega

--@ 24608 | 宵禁实知或应知即入知情项，但二十四小时拘押时钟排除星期日和假日 | §37A，仅已核违法的程序限时提示，排除时间按并集无重叠，未推无令逮捕权合宪或必须拘留
theorem custodyClock (actual constructive : Bool) (elapsed excluded : Nat)
    (h : excluded≤elapsed) :
    let timeOK := elapsed-excluded≤24
    let knowledge := actual || constructive
    (timeOK ∧ elapsed>24 ↔ 24<elapsed ∧ elapsed≤excluded+24) ∧
      (actual=false → knowledge=constructive) := by
  dsimp only
  grind


/- Accepted municipal personnel and compensation provisions. -/
--@ 25044 25103 | 警消与急救员拒绝或满六月未办都从申请起两年内可审，急救员当地采纳另核 | c.41 §§100、111N，分别适格申请，部分拒绝同样处理，整月节点，未处理实体判准及法院是否命重审
theorem reviewClock (elapsed : Nat) (denied silent adopted : Bool) :
    let review := elapsed≤24 ∧ (denied=true ∨ (silent=true ∧ elapsed>6))
    let medic := adopted=true ∧ review
    (denied=false → (medic ↔ adopted=true ∧ silent=true ∧ 7≤elapsed ∧ elapsed≤24)) ∧
      (denied=true → elapsed=4 → review) ∧ (elapsed>24 → ¬review) := by
  dsimp only
  grind

--@ 25046 | 退休早于采纳并不阻却退休后支出，费用仍须采纳后且申请前六月内、三人组多数证明 | §100B，意外伤残退休、非一人专法，合格书面申请，因果等五项完整证明，仅必要条件，按整月计
theorem disabledRetirement (retired accepted paid filed panel : Nat)
    (h : retired≤paid ∧ paid≤filed ∧ panel≤3) :
    let gate := retired<paid ∧ accepted<paid ∧ filed-paid≤6 ∧ majority panel 3
    (gate → panel≥2) ∧
      (retired<accepted → (gate ↔ accepted<paid ∧ filed≤paid+6 ∧ panel≥2)) := by
  unfold majority
  dsimp only
  omega

def burial (old revised evidence : Bool) (expense : Nat) :=
  if revised then (if evidence then min expense 15000 else 0)
  else if old then min expense 2000 else 0

--@ 25048 25050 | 新款采纳即排除旧款，凭据充足时仅超过两千的费用获益，缺凭据不能跌回旧额 | §§100G、100G¼，同一市镇先采旧款、适格因公死亡及合理已发生费用，凭据专指新款门，未推别法可领
theorem burialSwitch (cost : Nat) :
    (burial true true true cost ≠ burial true false true cost ↔ cost>2000) ∧
    (burial true true true cost = burial false true true cost) ∧
    burial true true false cost=0 ∧
      (cost≥15000 → burial true true true cost - burial true false true cost=13000) := by
  simp [burial]
  omega

--@ 25049 24578 | 特区警员例会免勤按成员镇多数且在正常班，市镇工会大会代表有另途授权 | §100G½及c.40 §21C，区与镇分设，固定列举协会执委例会及正式代表大会，均仅酌权
theorem policeMeeting (towns yes : Nat) (during unionAccepted : Bool) (h : yes≤towns) :
    let district := majority yes towns ∧ during=true
    (district ∧ unionAccepted=false ↔ yes>towns-yes ∧ during=true ∧ unionAccepted=false) ∧
    (towns=2 → district → yes=2) := by
  dsimp only
  unfold majority
  grind

--@ 25051 | 执法犬职务损害诉讼的代理限制只适用于市镇雇员，私聘律师不当然满足 | §100H，政治分支雇用、履职照管、已发生费用，取市镇与其他分支比较
theorem counsel (city appointed retained : Bool) :
    let defense := !city || appointed || retained
    (defense=false ↔ city=true ∧ appointed=false ∧ retained=false) ∧
      (city=false → defense=true) := by
  dsimp only
  grind

--@ 25065 25066 25068 24597 | 民选职位薪资修订须同财政年税率定前特别镇会三分之二，分类方案排民选，分类与合并人事规章另免一般审批 | §§108、108A、108C与c.40 §32，固定镇、排除学校职位及其他特别法，§108A文字排§32全条，§108C仅免审批，合并方案在此只核审批
theorem personnel (yes total : Nat) (preTax elected classPlan merged : Bool) :
    let revise := elected=true ∧ preTax=true ∧ supermajority yes total
    let classify := classPlan && !elected
    let approval := !(classPlan || merged)
    (revise → classify=false) ∧
      (classify=true → approval=false) ∧
      (classPlan=false → (approval=true ↔ merged=false)) := by
  dsimp only
  grind

--@ 25067 25082 | 特区依法另列征收人员认证加给，按年薪十分之一限千元，双证不叠，证失效即停 | §§108B、108P，已采纳、足十二个月且提交证明的认证征收人员，年薪以十元为单位，不假定全额可跨区重复领
theorem certificate (annualTens base amount : Nat) (active dual : Bool) :
    let add := if active then min annualTens 1000 else 0
    let district := base+add≤amount
    (active=true → annualTens≥1000 → dual=true → (district ↔ base+1000≤amount)) ∧
    (active=false → (district ↔ base≤amount)) ∧ add≤1000 := by
  dsimp only
  grind

def policeLegacy (y : Nat) := if y=1 then 4880 else if y=2 then 5030 else 5500
def stepped (y : Nat) := if y=1 then 5500 else if y=2 then 6000 else 6300

--@ 25069 25070 25071 25072 | 消防与警员分级底线同为三档，叠加各自较低条款不改变底线，消防首年同额警员首年仍提高 | §§108D–G，适格常任警消，分别假定有效采纳、无§61消防排除，仅比较法定门槛，不称现行实际年薪
theorem salaryFloor (year : Nat) (h : year≥1) :
    max (stepped year) (policeLegacy year) = stepped year ∧
    max (stepped year) 5500 = stepped year ∧
      (stepped year=5500 ↔ year≤1) ∧ stepped year > policeLegacy year := by
  unfold stepped policeLegacy
  grind

--@ 25073 25074 | 摄影满一年持续指派两职均加六百，单做指纹识别的警员与消防摄影条有别 | §§108H、I，两款已采纳，同持续月数，排除终止指派，用单类任务
theorem photoAssignment (months : Nat) (assigned photo prints : Bool) :
    let common := months≥12 ∧ assigned=true
    let fire := if common ∧ photo=true then 600 else 0
    let police := if common ∧ (photo=true ∨ prints=true) then 600 else 0
    (police≠fire ↔ common ∧ photo=false ∧ prints=true) ∧ fire≤police := by
  dsimp only
  grind

--@ 25075 25076 | 分类公职平等待遇的采纳和工作培训判断与正式警员同职级同资历规则不是同一触发 | §§108J、K，限定一女一男正式警员同时处于分类公务同级，work为人事主管完整判断，只看触发
theorem rank (accepted work sameRank seniority : Bool) :
    let classified := accepted && work
    let police := sameRank && seniority
    (police=true ∧ classified=false ↔
      sameRank=true ∧ seniority=true ∧ (accepted=false ∨ work=false)) ∧
    (accepted=true → work=true → seniority=false → classified=true ∧ police=false) := by
  dsimp only
  grind

--@ 25077 | 警务学程外部评估至少两学者，竞争与利益联系另排除，年度报告二份不能补足评估人 | §108L，限院校审查，已认定需评，非工资资格或州补偿，利益联系按法定标准
theorem evaluators (academics copies : Nat) (competes connection : Bool) :
    let panel := academics≥2 ∧ competes=false ∧ connection=false
    (copies=2 → academics=1 → ¬panel) ∧
      (academics=2 → (¬panel ↔ competes=true ∨ connection=true)) := by
  dsimp only
  grind

--@ 25078 | 警员受助就学课堂至少十六与正常勤务二十四小时不能按合计替代，毕业后承诺与受助年数相配 | §108M，适格项目学位、两项批准、成绩和假期勤务均符，二十四按原文点值，承诺按至少相同年数
theorem policeStudy (course duty aid promise : Nat) :
    let full := course≥16 ∧ duty=24 ∧ promise≥aid
    (full → course+duty≥40) ∧
      (course+duty=40 → (full ↔ duty=24 ∧ promise≥aid)) ∧
      (duty=25 → ¬full) := by
  dsimp only
  omega

--@ 25079 25080 25081 | 管理官与任命财务官合约服从章程且优先于人事规章，民选财务官排除，警消首长另受公务法冲突优先 | §§108N、108N½、108O，三个岗位独立，同一人事冲突，均固定有权签约，不生成任期保障
theorem staffContracts (charter elected civilConflict : Bool) :
    let manager := charter
    let treasury := charter && !elected
    let chief := !civilConflict
    ((manager != treasury) = (charter && elected)) ∧
      (treasury=true ∧ chief=false ↔ charter=true ∧ elected=false ∧ civilConflict=true) := by
  dsimp only
  grind

--@ 25081 | 无约在任有固定期的警消首长决定不续任须至少一年书面通知，合同失效时检查才改变 | §108O，合法任期及主管决定均固定，仅本句通知门
theorem renewalNotice (months : Nat) (contract written : Bool) :
    let defect := contract=false ∧ ¬(written=true ∧ months≥12)
    (defect ↔ contract=false ∧ (written=false ∨ months≤11)) ∧
      (months=12 → written=true → ¬defect) := by
  dsimp only
  grind

--@ 25084 24553 | 海滩特区司库的授权保证公司与向区出具担保要求不因区支付保费而免除 | §109A与c.40 §12E，限确属109A所称特区且须提供诚信保函，非其他私人担保
theorem fidelity (surety delivered employerPaid : Bool) :
    let furnished := surety && delivered
    ((furnished && employerPaid) != employerPaid) =
      (employerPaid && (!surety || !delivered)) := by
  cases surety <;> cases delivered <;> cases employerPaid <;> decide

--@ 25086 25087 | 镇周半日带薪休假须书面推荐且排除另款已采纳者，镇会周六闭门则另及假日时限 | §§110、110A，固定部门适格与镇会通过，周六闭门不推每人半日假
theorem closedSaturday (other written close : Bool) :
    let holiday := close
    let halfday := !other && written
    (holiday=true ∧ halfday=false ↔ close=true ∧ (other=true ∨ written=false)) ∧
      (other=true → halfday=false) := by
  dsimp only
  grind

--@ 25088 25089 | 一般雇员六月前十二月内三十周与警消元旦六月任职门分开，特条采纳后未满者等到周年 | §§111、111A，警消永久且原可入一般条，排除其他权源，只取元旦是否进入两周门
theorem firstJanuary (weeks months : Nat) (adopted : Bool) :
    let general := weeks≥30
    let current := if adopted then months≥6 else general
    (¬(general ↔ current) ↔ adopted=true ∧
      ((weeks<30 ∧ months≥6) ∨ (weeks≥30 ∧ months<6))) := by
  cases adopted <;> simp <;> omega

--@ 25088 | 年假公投入票用登记总数百分之一与提前六十日，通过只计实际投票，次市政年适用 | §111，尚未适用，合式请愿，固定正人数与无效票已剔除
theorem ballot (registered signed lead voted yes : Nat)
    (h : yes≤voted ∧ voted≤registered) :
    let petition := 100*signed≥registered ∧ lead≥60
    let accepts := petition ∧ majority yes voted
    (accepts → yes>voted-yes) ∧
      (registered=1000 → signed=10 → lead=60 → voted=99 → (accepts ↔ yes≥50)) := by
  dsimp only
  unfold majority
  omega

--@ 25090 | 累积病假前当年十五日扣除周日假日，超过十五的部分须被例外完全覆盖 | §111B，已采纳有资格的市镇劳工，无历年结转，假日并集
theorem sickLeave (span skipped : Nat)
    (h : skipped≤span) :
    let within := span-skipped≤15
    (within ∧ span>15 ↔ skipped≥span-15 ∧ span≥16) ∧
      (span=17 → (within ↔ skipped≥2)) := by
  dsimp only
  grind

--@ 25091 25099 | 退伍军人参加葬礼与大会代表带薪假分别取市长或镇务委员会及免职机关授权 | §§111C、111J，固定受雇退伍军人、适格葬礼、适格组织与大会，仅比较授权主体
theorem serviceLeave (executive remover delegate : Bool) :
    let funeral := executive
    let convention := remover && delegate
    (funeral=true ∧ convention=false ↔ executive=true ∧ (remover=false ∨ delegate=false)) ∧
      (delegate=true → (convention != funeral) = (remover != executive)) := by
  dsimp only
  grind

--@ 25092 25101 25100 | 常任消防员二十年后五周需两条均采纳，夏季法定窗外还须双方同意 | §§111D、K、L，超过二十按完整二十一年度点，D与K适用，D满十年四周，L为酌权，未判个人应得
theorem longService (years : Nat) (extra employee agency : Bool) (h : years≥10) :
    let weeks := if years>20 ∧ extra=true then 5 else 4
    let outside := employee && agency
    (weeks=5 ∧ outside=true ↔ years≥21 ∧ extra=true ∧ employee=true ∧ agency=true) ∧
      (weeks=4 → years≥10) := by
  dsimp only
  grind

def annualWeeks (years : Nat) := if years≥10 then 4 else if years≥5 then 3 else 2

--@ 25095 25096 25088 | 连续改累计工龄仅跨过五或十年时提高年假档 | §§111、111G、111G½，分别适用，三十周等基础资格已核，取一般两周最低，不推同时累计
theorem serviceBreak (continuous aggregate : Nat) (h : continuous≤aggregate) :
    (annualWeeks continuous < annualWeeks aggregate ↔
      (continuous<5 ∧ 5≤aggregate) ∨ (continuous<10 ∧ 10≤aggregate)) ∧
      annualWeeks continuous≤annualWeeks aggregate := by
  unfold annualWeeks
  grind

--@ 25093 25098 | 享有未休年假死亡时未获折抵才给付，遗产无书面请求且无遗嘱程序实知逾一月可酌付指定人 | §§111E、111I，固定适格法定年假、已指定受益人，时间按月周年后，不推遗产无债
theorem beneficiary (credited demand probate named : Bool) (months : Nat) :
    let owed := !credited
    let shortcut := owed=true ∧ demand=false ∧ probate=false ∧ months>1
    (shortcut ∧ named=true ↔ credited=false ∧ demand=false ∧ probate=false ∧
      months≥2 ∧ named=true) ∧ (months=1 → ¬shortcut) := by
  dsimp only
  grind

--@ 25094 25102 | 警消与急救员无过错因公伤病假均切于退休或指定医师认定恢复，后者本句另以市镇采纳为门 | §§111F、111M，固定在职时受伤且实际不能执勤，分别比较适格人员，无特职或工伤补偿冲突
theorem injuryLeave (retired cleared accepted : Bool) :
    let police := !retired && !cleared
    let medic := accepted && !retired && !cleared
    ((police != medic) = (!accepted && !retired && !cleared)) ∧
      (cleared=true → police=false ∧ medic=false) := by
  cases retired <;> cases cleared <;> cases accepted <;> decide

--@ 25097 | 法定日期额外勤务按平均周工时计正常时薪，误用实际较长周会少计 | §111H，已采纳、警员选举日加班，固定平均四十小时、实际五十，周薪为二百元整数倍，每小时不推他法倍率
theorem electionDuty (units : Nat) (h : units>0) :
    let weekly := 200*units
    weekly/40 - weekly/50=units ∧ weekly/40>weekly/50 := by
  dsimp only
  omega

--@ 25104 | 区域学区一般劳务退伍优待与清洁看守另需采纳相区分，公务制是否适用按岗位另核 | §112，假定合格退伍人员，比较两款明列触发，不推绝对录用
theorem custodialJob (laborCivil janitorCivil accepted : Bool) :
    let general := !laborCivil
    let janitor := !janitorCivil && accepted
    (general=true ∧ janitor=false ↔ laborCivil=false ∧
      (janitorCivil=true ∨ accepted=false)) := by
  dsimp only
  grind

--@ 25105 | 非分类退伍雇员五年后裁员时，同级有非受保护者即受阻，全部受保护才按原任命逆序 | §112A，已采纳，非民选及固定期等排除职位，固定缺资裁员、另有同职级，无同日并列
theorem layoff (years : Nat) (allVeterans latest : Bool) :
    let protectedJob := years≥5
    let blocked := protectedJob ∧ (allVeterans=false ∨ latest=false)
    ((protectedJob ∧ ¬blocked) ↔ years≥5 ∧ allVeterans=true ∧ latest=true) ∧
      (years=4 → ¬blocked) := by
  dsimp only
  grind


--@ 25106 25107 25108 | 停正式选票的专项会议须提前三十日及三分之二，未退出时提名签章仍有前一周六五时门 | §§113–115，限定非年会停用，假定周六正常办公及书面提名，未处理假期或另法展延
theorem districtVote (lead yes total minutes : Nat) :
    let exits := lead≥30 ∧ supermajority yes total
    let late := ¬exits ∧ minutes>17*60
    (lead=29 → (late ↔ minutes>1020)) ∧
      (lead=30 → late → 3*yes<2*total) ∧
      (minutes=1020 → ¬late) := by
  dsimp only
  unfold supermajority
  omega

--@ 25108 25109 25110 25111 | 多镇区的提名签名认证才与区管委所代镇务职责同归，投票箱由举办镇供给，区负费用，空白表由镇书记请求 | §§115–118，正式选票，对比单镇和跨镇，职能按授权类别，不推区书记当然可替镇请求
theorem sharedElection (multi hasCommittee townRequest venueProvided : Bool) (cost reimbursed : Nat) :
    let registrar := if multi then (if hasCommittee then 1 else 2) else 0
    let duties := if hasCommittee then 1 else 2
    let forms := townRequest
    let equipment := venueProvided=true ∧ reimbursed=cost
    (registrar=duties ↔ multi=true) ∧
      (forms=true ∧ ¬equipment ↔ townRequest=true ∧ (venueProvided=false ∨ reimbursed≠cost)) := by
  dsimp only
  grind

--@ 25112 | 特区特别会议的五十或十分之一列案与百人或五分之一召集有包含关系，只有五百名选民是两组转换共同点 | §119，居区登记选民、有效书面请求，同一镇，无其他特别法，人数比例直接交叉相乘
theorem agenda (sign total : Nat) (h : sign≤total) :
    let insert := 50≤sign ∨ total≤10*sign
    let callMeeting := 100≤sign ∨ total≤5*sign
    (callMeeting → insert) ∧
      (total=500 → (insert ∧ ¬callMeeting ↔ 50≤sign ∧ sign<100)) ∧
      (total<500 → (callMeeting ↔ total≤5*sign)) ∧
      (total>500 → (insert ↔ sign≥50)) ∧ (callMeeting → total>0 → sign≥1) := by
  dsimp only
  omega

--@ 25112 | 应请召开特别会议七日预告与三十日举行界限合并，最迟第二十三日发出才可能 | §119，应召集且无特别法，收到请求当日为零，会议提前量依完整日，排除另有程序性限制
theorem districtDate (posted : Nat) :
    (∃ meeting : Nat, meeting≥posted+7 ∧ meeting≤30) ↔ posted≤23 := by
  constructor
  · rintro ⟨m,h⟩
    omega
  · intro h
    exact ⟨30,by omega⟩

--@ 25114 25115 25180 | 区财政年度七月一日起，七月十日前补记旧年与司库选任后十日保证不是同一截止 | §§120、121、35，七月一日选出，整日差，旧年已发生账目，§35保证适用，取七月十日以前或当日可补记
theorem july (day : Nat) (h : 1≤day ∧ day≤31) :
    let carry := day≤10
    let bond := day-1≤10
    (carry → bond) ∧ (bond ∧ ¬carry ↔ day=11) := by
  dsimp only
  omega

--@ 25116 25117 25118 | 临时司库与临时书记十日宣誓担保分别核，任一合法临职只阻同职助理代办 | §§122、123、123A，两正职均缺席，临职已合法撤或有效在任按两项完成日归类，助理公民住所担保等另核
theorem actingOffices (toath tbond coath cbond : Nat) :
    let treasurer := toath≤10 ∧ tbond≤10
    let clerk := coath≤10 ∧ cbond≤10
    (¬treasurer ∧ clerk ↔ max toath tbond>10 ∧ max coath cbond≤10) ∧
      (treasurer ∧ ¬clerk ↔ max toath tbond≤10 ∧ max coath cbond>10) := by
  dsimp only
  omega

--@ 25120 24570 | 灾害失居协调计划义务不能被紧急举债期限替代，D或E制由经理，市长仅管其他市 | §125、c.40 §19，限非波士顿市、火灾已构成紧急情形，有住房机关参与，假设另拟发行债券
theorem temporaryShelter (managerMode manager : Bool) (term : Nat) :
    let officer := managerMode=manager
    let bond := term≤24
    (officer ∧ ¬bond ↔ managerMode=manager ∧ term≥25) ∧
      (managerMode=true → manager=false → term=24 → bond ∧ ¬officer) := by
  dsimp only
  grind

--@ 25121 25122 25126 | 镇区职务合算阻却重复任期申请，书记与司库例外须双任命，满五年亦不救排除职位 | §§126、127、130，区完全位于一镇，按等同职称，已有一职任期保障，第二职连续，未含其他例外
theorem secondOffice (years : Nat) (clerkPair appointive excluded : Bool) :
    let candidate := appointive=true ∧ excluded=false ∧ years≥5
    let second := candidate ∧ clerkPair=true
    (candidate ∧ ¬second ↔ years≥5 ∧ appointive=true ∧ excluded=false ∧ clerkPair=false) ∧
      (appointive=false → ¬second) := by
  dsimp only
  grind

--@ 25128 25122 | 民选转任命仅在本人继任可把民选年计入，恰跨五年时改变申请资历，住所条件不消失 | §§132(c)(e)、127，按准予计年比较，不主张退休年龄或当然任期保障
theorem convertedOffice (elected appointed : Nat) (residency succeeds : Bool) :
    let baseline := appointed≥5 ∧ residency=true
    let credit := (if succeeds then elected else 0)+appointed≥5 ∧ residency=true
    (credit ∧ ¬baseline ↔ appointed<5 ∧ elected+appointed≥5 ∧
      succeeds=true ∧ residency=true) := by
  dsimp only
  grind

--@ 25123 25127 | 城市个人及部门申请均须张贴三十日与刊毕七日齐备，最后一次刊登落在第二十三日才对齐 | §§128、131，分别完成必要送达，连续三周每周一次，按日零起，未等同于批准
theorem newspaper (lastIssue vote : Nat) :
    let ready := vote≥30 ∧ vote≥lastIssue+7
    (ready ↔ vote≥max 30 (lastIssue+7)) ∧
      (30=lastIssue+7 ↔ lastIssue=23) ∧
      (lastIssue=24 → vote=30 → ¬ready) := by
  dsimp only
  omega

--@ 25124 25127 | 镇个人与部门任期申请须选前至少百二十日张贴，少于多数若误作少于半数会丢平票分支 | §§129、131，已获镇务书面批准且进入同一选举，否决按未获过半理解，不裁定平票效力
theorem townTenure (lead yes votes : Nat) (h : yes≤votes) :
    let rejected := lead≥120 ∧ ¬majority yes votes
    let minority := lead≥120 ∧ 2*yes<votes
    (rejected ∧ ¬minority ↔ lead≥120 ∧ yes=votes-yes) ∧ (lead=119 → ¬rejected) := by
  dsimp only
  unfold majority
  omega

--@ 25129 | 非公务制全职警员初任一年试用与续任不续聘的合约救济分开，合同中有解聘标准才触发拟制 | §133，固定实职并完成初任后的非续任，未推排除宪法或其他法救济
theorem nonrenewal (initial contract standards : Bool) :
    let removal := !initial && contract && standards
    ((removal != !initial) = (!initial && (!contract || !standards))) ∧
      (initial=true → removal=false) := by
  cases initial <;> cases contract <;> cases standards <;> decide


--@ 25053 | 镇警消合并制由首长定薪须经准且合计不超拨款，逐组检验在两边各自合格而合计超额时失效 | §101，已采合并制，分警消两组完整统计
theorem safetyChief (police fire funds : Nat) (approved : Bool) :
    (approved=true ∧ police≤funds ∧ fire≤funds) ∧ ¬(approved=true ∧ police+fire≤funds) ↔
    approved=true ∧ police≤funds ∧ fire≤funds ∧ funds<police+fire := by grind

--@ 25055 25056 25057 25062 | 三千人镇校医兼卫生检查员须镇务委员会兼卫生会，兼镇医则不要求，五千人强制全职又排除联合区 | §§102–B、106A，三项已采纳，仅比较明示入口，未推三千至五千之间一律不能任用
theorem townPhysician (n : Nat) (selectmen district : Bool) :
    let school := n≤3000 ∧ selectmen=true
    let physician := n≤3000
    let full := n≥5000 ∧ district=false
    (physician ∧ ¬school ↔ physician ∧ selectmen=false) ∧
      (full → ¬physician) ∧ (selectmen=true → district=false →
       (¬school ∧ ¬full ↔ 3001≤n ∧ n≤4999)) := by
  dsimp only
  grind

--@ 25058 25059 | 市民按实际投票过半采纳，常规采购正一千与超一千的竞争项有别，价格记录仍公开 | §§103、104，市长和议会同意提交、成立部门且购买日常物资，其他采购法独立审查
theorem purchasing (yes votes amount : Nat) (openRecord competed : Bool) :
    let adopted := 2*yes>votes
    let defect := adopted ∧ (openRecord=false ∨ (amount>1000 ∧ competed=false))
    (amount=1000 → (defect ↔ adopted ∧ openRecord=false)) ∧
      (amount=1001 → adopted → competed=false → defect) := by
  dsimp only
  grind

--@ 25060 | 纪念设施市受托人任命五席三退伍二非退伍，是否计入市长将改变总计数 | §105，固定适格纪念项目、任命已准，只审市的初任身份，市长身份独立
theorem memorial (vets others : Nat) (mayor : Bool) (h : vets=3 ∧ others=2) :
    let total := vets + others + 1
    let count := vets + if mayor then 1 else 0
    total=6 ∧ (2*count>total ↔ mayor=true) := by
  dsimp only
  grind

--@ 25061 | 镇任命树务官任期三年不分大小，超过一万人另有训练经验许可门 | §106，限定镇已改任命制，仅本条增项，未涉及农药操作
theorem warden (n term : Nat) (trained licensed : Bool) :
    let valid := term=3 ∧ (n>10000 → trained=true ∧ licensed=true)
    (term=3 → (¬valid ↔ n≥10001 ∧ (trained=false ∨ licensed=false))) ∧
      (n=10000 → (valid ↔ term=3)) := by
  dsimp only
  grind

--@ 25063 25161 | 资本计划建议纳入年报须有镇规授权，已完成部门调查的报告则须送书记并印入年报 | §§106B、23B，委员会已设，建议另可入年度预算，调查为镇务委员会所作
theorem reportsTown (authorized included filed printed : Bool) :
    let capital := !included || authorized
    let investigation := filed && printed
    (capital=true ∧ investigation=false ↔
      (included=false ∨ authorized=true) ∧ (filed=false ∨ printed=false)) ∧
      (included=false → printed=false → capital=true ∧ investigation=false) := by
  dsimp only
  grind

--@ 25064 25141 | 镇书记起履职不早于当选后七日，普通法定职位为翌日，送州证明不得提前写成已履职 | §§107、19A，按日零起，假定宣誓为末项资格且无特别法，送州证明附履职声明
theorem sworn (qualified date : Nat) :
    let clerk := max 7 qualified
    let other := max 1 qualified
    (clerk=other ↔ qualified≥7) ∧
      (other≤date ∧ date<clerk ↔ qualified≤date ∧ 1≤date ∧ date≤6) := by
  dsimp only
  omega

--@ 25113 | 市秘书有特别任期，十二月必选市延至下一市政年起三年，补缺不另起三年 | §12，仅已接受1901年章，按完整月数起算，不计任满候任
theorem cityClerk (lag remain : Nat) (vacant december : Bool) (h : remain<36 ∧ lag>0) :
    let endAt := if vacant then remain else if december then 36+lag else 36
    (endAt<36 ↔ vacant=true) ∧ (endAt>36 ↔ vacant=false ∧ december=true) := by
  dsimp only
  grind

--@ 25131 25137 | 市书记代许可机关仅在授权续证范围，助理的证明同效不等于取得独立发新证权 | §§13B、18，市议会是许可机关，续证法源有效，助理有条例授权作认证
theorem delegation (renewal delegated authorized : Bool) :
    let clerk := renewal && delegated
    let attestation := authorized
    (attestation=true ∧ clerk=false ↔ authorized=true ∧ (renewal=false ∨ delegated=false)) ∧
      (renewal=false → clerk=false) := by
  dsimp only
  grind

--@ 25134 25152 | 职能特区和镇无会计才以司库兜底，市则三方均通知 | §§1A、15A，非列举名称但有列举职能的区，拨款已生效，市有审计，固定各角色不同人
theorem appropriationReport (city hasAccountant : Bool) :
    let treasurer := city || !hasAccountant
    let notices := if city then 3 else 2
    (treasurer=false ↔ city=false ∧ hasAccountant=true) ∧
      (notices=3 → treasurer=true) := by
  dsimp only
  grind

--@ 25137 25138 25139 | 市助理书记手签整卷可及卷内全部，影印签名同效条只取原件登记事实 | §§18–18B，固定合法任命有权签证，只比较两款明示充分路径，不推其他认证无效
theorem attest (book original hand facsimile : Bool) :
    let volume := book && hand
    let instrument := original && (hand || facsimile)
    (hand=false → (instrument=true ∧ volume=false ↔ original=true ∧ facsimile=true)) ∧
      (book=true → original=false → hand=true → volume=true ∧ instrument=false) := by
  dsimp only
  grind

--@ 25140 | 镇助理书记无临时替手方可代，代选民登记机关书记还不得破坏两党对等，五千人公务制排除另算 | §19，书记缺席、正职兼任、书面任命及宣誓登记齐全
theorem assistant (temp equality : Bool) (population : Nat) :
    let acting := !temp
    let registrar := acting && equality
    let exempt := population≥5000
    (acting≠registrar ↔ temp=false ∧ equality=false) ∧
      (exempt ∧ acting=true ∧ registrar=false ↔ 4999<population ∧ temp=false ∧ equality=false) := by
  dsimp only
  grind

--@ 25142 25143 25145 | 书记保障联署取五千或百分之五较少者，距选举须严格逾六十日，继任另满五年再申 | §§19B、C、E，未满七十非临时，登记核签合格，固定继任没有自动承继，年龄文本未作优先法判断
theorem tenurePetition (sign voters gap service : Nat) :
    let submit := (sign≥5000 ∨ 20*sign≥voters) ∧ gap>60 ∧ service≥5
    (voters≥100000 → (submit ↔ sign≥5000 ∧ gap≥61 ∧ service≥5)) ∧
      (voters≤100000 → (submit ↔ 20*sign≥voters ∧ gap≥61 ∧ service≥5)) := by
  dsimp only
  omega

--@ 25143 | 书记任满再当选时，多数同意是否也修饰该分支仅在任满再当选但保障议题未过半时改变 | §19C末句两读，职位选举与保障议题分开，未裁断再当选可取代批准
theorem termParse (continuing reelected approved : Bool) :
    let common := approved && (continuing || (!continuing && reelected))
    let splitGate := (approved && continuing) || (!continuing && reelected)
    ((common != splitGate)=(!continuing && reelected && !approved)) ∧
      (common=true → splitGate=true) := by
  dsimp only
  cases continuing <;> cases reelected <;> cases approved <;> decide

--@ 25144 | 书面处分听证预告扣周日节假日须五日，听证后三日通知不顺延决定日起三十日申请 | §19D，已接受任期制度，听证当日决议、通知当日收到，以一般整日比较，不计其他顺延
theorem clerkRelief (span skip received filed : Nat) (h : skip≤span ∧ received≤3 ∧ received≤filed) :
    (span-skip≥5 ↔ span≥skip+5) ∧
      (filed≤received+30 ∧ filed>30 → received≥1 ∧ filed≤33) ∧
      (received=3 → filed=31 → filed-received<30 ∧ filed>30) := by
  omega

--@ 25146 25149 25163 | 依法兼市议会书记附加报酬一千至四千，另可兼数据协调员但报酬还须另定 | §§19F、19I、23D，市已采纳且有法定议会书记职责，协调员已成立合法任命，仅比较授权
theorem secondPosition (pay : Nat) (authorized : Bool) :
    let council := 1000≤pay ∧ pay≤4000
    (council ∧ authorized=false ↔ 1000≤pay ∧ pay<4001 ∧ authorized=false) ∧
      (pay=4001 → authorized=true → ¬council) := by
  dsimp only
  grind

--@ 25147 25148 25150 | 书记兼登记员每千人五十上限从千五至二千，三十档之内不变，另采纳J项最高百元每档四千封顶 | §§19G、H、J，以千人整档排除尾数，J款只取最高选择且假定封顶优先，无其他授权
theorem voterBonus (blocks : Nat) (h : blocks≥1) :
    let basic := min (50*blocks) 1500
    let raised := min (50*blocks) 2000
    let optional := min (100*blocks) 4000
    (basic=raised ↔ blocks≤30) ∧ optional=2*raised ∧ optional>basic := by
  dsimp only
  omega

--@ 25151 | 镇书记认证奖励先按全年百分之十封顶再折算半年与先折算工资再封顶的差恰跨一万元 | §19K，已采纳且证书证明有效，年薪按二十元整倍，半年按比例线性读法，非核定发薪顺序
theorem certifiedClerk (twenties : Nat) :
    let prorated := min (2*twenties) 1000 / 2
    let salaryFirst := min twenties 1000
    (prorated≠salaryFirst ↔ twenties>500) ∧ prorated≤500 ∧
      (twenties≥1000 → salaryFirst=1000) := by
  dsimp only
  omega


--@ 25054 | 正点后任命才引发本条两道禁烟门槛，初任合格仍可在职触发戒烟机会程序 | §101A，以1988年1月1日为0，正数表其后，普通首违，机会只作解职必要条件
theorem cessation (days : Nat) (initial later offered : Bool) :
    let barred := 0<days ∧ initial=true
    let lacksStep := 0<days ∧ later=true ∧ offered=false
    (¬barred ∧ lacksStep ↔ days≥1 ∧ initial=false ∧ later=true ∧ offered=false) ∧
      (days=0 → ¬barred ∧ ¬lacksStep) := by
  dsimp only
  grind

--@ 24729 | 新设青年委员会人数若恰好三等分，每届最多七人，反向每届一至七人均满足人数界 | §8E，已接受，无另项章程限制，严格等分仅作假设
theorem youthSize (k : Nat) :
    3≤k+k+k ∧ k+k+k≤21 ↔ 1≤k ∧ k≤7 := by
  omega


--@ 25200 | 采纳须严格低于五千，过五千才退出。若已在合格时采纳且只考察一次续留，误用初始门槛恰在达到五千时造成差异 | §45A，人口为法定人数，未发生其他中断，峰值含考察日，不推人口回落自动重入
theorem trustTrajectory (start peak : Nat) (vote : Bool) (h : start≤peak) :
    let retained := vote=true ∧ start<5000 ∧ peak≤5000
    let symmetric := vote=true ∧ peak<5000
    (¬(retained ↔ symmetric) ↔ vote=true ∧ start<5000 ∧ peak=5000) ∧
      (peak>5000 → ¬retained) := by
  dsimp only
  grind

--@ 25200 | 同日五千且采纳时同为四千九百九十九，中间曾超五千与否决定原授权能否连续维持 | §45A，无新表决，只问第一次采纳一直存续，当日及首次均包含在峰值中
theorem trustHistory (interim : Nat) :
    (4999<5000 ∧ max 4999 (max interim 5000) ≤ 5000 ↔ interim≤5000) ∧
      ¬(5000<5000 ∧ 5000≤5000) := by
  omega

--@ 25199 25201 25202 | 信托收入的默认管理链要求捐赠人无相反安排且符合信托条件，支出另需委员指令，年终收支报告不替代指令 | §§45–47，非波士顿、镇已设三人制，固定收入全部按合规用途分配，财务官已担保，排除其他权限
theorem trustDistribution (overrideTerms allowed directed reported : Bool) :
    let manage := overrideTerms=false ∧ allowed=true
    let canSpend := manage ∧ directed=true
    (manage ∧ reported=true ∧ ¬canSpend ↔ overrideTerms=false ∧ allowed=true ∧ reported=true ∧ directed=false) ∧
      (canSpend → overrideTerms=false ∧ allowed=true) := by
  dsimp only
  grind

--@ 25198 | 镇财务官既不得兼任偿债基金委员，也可由委员选任为基金财务官并沿用原担保 | §44，现任委员接受财务官职务触发委员空缺，另选基金财务官假设履行担保
theorem sinkingTreasurer (tookOffice namedFund : Bool) :
    let keep := !tookOffice
    let extend := tookOffice && namedFund
    (keep=true → extend=false) ∧ (keep=false ∧ extend=false ↔ tookOffice=true ∧ namedFund=false) := by
  dsimp only
  grind

--@ 25042 25207 25189 | 普通镇到期选镇务委员或评估员必须用表核名，未选出一类者面临县令百至五百，核过名不保证人数合格 | §§1、4、5，排除章程等另规，全部职位本次重选，零名算未选，未推不足三名与未选同罚
theorem choiceList (selectmen assessors amount : Nat) (checked : Bool) :
    let counts := 3≤selectmen ∧ 1≤assessors
    let forfeiture := (selectmen=0 ∨ assessors=0) ∧ 100≤amount ∧ amount≤500
    (counts → ¬forfeiture) ∧
      (checked=true ∧ ¬counts ∧ selectmen>0 ∧ assessors>0 ↔ checked=true ∧ (selectmen=1 ∨ selectmen=2) ∧ assessors≥1) ∧
      (selectmen=0 → (forfeiture ↔ 99<amount ∧ amount<501)) := by
  dsimp only
  grind

--@ 25206 | 委员会任命本成员兼任的授权虽经年会，无规定任期时仍以一年为限，有法定任期则适用该期 | §4A，镇或区，非市，无特别冲突，薪酬另由表决定，按整月
theorem additionalOffice (statutory months : Nat) (approved : Bool) :
    let term := approved=true ∧ (if statutory=0 then months≤12 else months=statutory)
    term ∧ 12<months ↔ approved=true ∧ statutory=months ∧ 12<statutory := by
  dsimp only
  grind

--@ 25249 25295 | 非官方选票展开当面交付不允许闭票前读姓名，同票选齐六职的封装须待清点记录后 | §§8、9，单张可辨、现场递交，时序为收票小于闭票、清点和记录完成后再封装，公开办理与认证另核
theorem ballotCustody (deposit closePolls recorded readNames packed : Nat) (h : deposit<closePolls ∧ closePolls≤recorded) :
    (closePolls≤readNames ∧ recorded≤packed → deposit<readNames ∧ deposit<packed) ∧
      (readNames=deposit → ¬(closePolls≤readNames ∧ recorded≤packed)) := by
  omega

--@ 25174 | 具特殊目的故意高估和低估都落入估价分支，金额和监禁上限同时约束，即便仅超一项 | §30，适格估价人，不含违法减免分支，处罚为美元与月，零表示不用该种罚
theorem overvalue (quoted fair fine jail : Nat) (intent : Bool) :
    let gate := intent=true ∧ (quoted<fair ∨ quoted>fair)
    let caps := fine≤1000 ∧ jail≤6
    gate ∧ ¬caps ↔ intent=true ∧ quoted≠fair ∧ (1001≤fine ∨ 7≤jail) := by
  dsimp only
  grind

--@ 25175 25204 | 评估员与审计员空缺时其他成员保有职能，审计员全缺才触发镇务委员会必须补任 | §§30A、49，两职各缺一，其他成员数量分别计，不推法定人数豁免
theorem vacancyAuthority (assess auditors : Nat) :
    let leftA := 0<assess
    let leftB := 0<auditors
    let fill := auditors=0
    (¬(leftA ↔ leftB) ↔ (assess=0 ∧ auditors>0) ∨ (assess>0 ∧ fill)) ∧ (fill ↔ ¬leftB) := by
  dsimp only
  omega

--@ 25176 | 跨市镇联合估价的签约门槛与生效门槛不同，恰满二地二十五年不免收入主管书面批准 | §30B(a)(d)，各方均按法定机关授权，协议内容齐，非加入既有协议
theorem sharedAssessment (members years : Nat) (signed : Bool) :
    let signable := members≥2 ∧ years≤25
    let takesEffect := signable ∧ signed=true
    (signable ∧ ¬takesEffect ↔ members≥2 ∧ years≤25 ∧ signed=false) ∧
      (members=2 ∧ years=25 → (takesEffect ↔ signed=true)) := by
  dsimp only
  grind

--@ 25179 25184 | 评估员和征税员对外识别夫妻时两名均须明示，换发文机构不影响遗漏一人的结果 | §§34B、38A，固定对外文书识别夫妻，未给真名的一项以法律简称替代
theorem jointNames (assessor husband wife : Bool) :
    let actorFailure := (assessor=true ∧ ¬(husband=true ∧ wife=true)) ∨
                          (assessor=false ∧ (husband=false ∨ wife=false))
    actorFailure ↔ husband=false ∨ wife=false := by
  dsimp only
  grind

--@ 25181 | 城镇公共建筑侵入追诉的通常属地或产权联系允许镇方追诉，县财务官并行分支限共同产权 | §36，无特别规定，仅建模本节两种财务官的明示授权
theorem trespass (withinTown townOwner countyOwner : Bool) :
    let town := withinTown=true ∨ townOwner=true
    let county := townOwner=true ∧ countyOwner=true
    (county → town) ∧ (town ∧ ¬county ↔ (withinTown=true ∧ townOwner=false) ∨ (townOwner=true ∧ countyOwner=false)) := by
  dsimp only
  grind

--@ 25183 25184 25185 | 镇无人当选或受任者拒任时警员替代征收，授权税收手段不当然扩展到非税账款，更不能越过信托投资利息排除 | §§38至39，单一职位，无其他任职人，两项授权分别核，固定任一替代条件成立时依法任职
theorem collector (vacant refuses taxVote accountVote interest : Bool) :
    let fallback := vacant=true ∨ refuses=true
    let taxTools := fallback ∧ taxVote=true
    let accounts := fallback ∧ accountVote=true ∧ interest=false
    taxTools ∧ ¬accounts ↔ (vacant=true ∨ refuses=true) ∧ taxVote=true ∧ (accountVote=false ∨ interest=true) := by
  dsimp only
  grind

--@ 25186 25188 25205 | 三类助理在正职缺席且无临时任命时可代理，征税助理不得代签征收取得文书 | §§39A、39C、49A，有效任命、担保宣誓已满足，临时任命按职分别输入，共同缺席
theorem assistants (treas col audit : Bool) :
    let actsT := !treas
    let actsC := !col
    let actsA := !audit
    let canSignTaking := actsC && false
    ((actsT && actsC && actsA)=true ↔ (treas || col || audit)=false) ∧
      (actsC=true ∧ canSignTaking=false ↔ col=false) := by
  dsimp only
  grind

--@ 25190 | 镇的临时财务官经多数签署备案后，宣誓担保两者较晚者逾十日即须撤换 | §40，镇内空缺，任命已备案，按任命后经过日计，两项均有确定日期
theorem temporaryBond (all signed sworn bonded : Nat) (city : Bool) :
    let valid := city=false ∧ all<2*signed
    let replace := valid ∧ 10<max sworn bonded
    replace ↔ city=false ∧ all<2*signed ∧ (sworn≥11 ∨ bonded≥11) := by
  dsimp only
  grind

--@ 25191 25192 | D或E型城市批准人切换可同时影响代誓与部门领支票，两者同用一批准时额外差异来自缺席与指定 | §§41、41A，仅城市，公务薪酬、固定部门负责人或直接责任人不能履职须代誓，指定与否外给，两个审批决定取同值仅作对照
theorem salaryRouting (planDE mayor manager designated absent : Bool) :
    let approved := if planDE then manager else mayor
    let delivery := approved=true
    let oath := absent=true ∧ designated=true ∧ approved=true
    (delivery ∧ ¬oath ↔ approved=true ∧ (absent=false ∨ designated=false)) ∧
      ((planDE=true ∧ manager=false) → ¬delivery) := by
  dsimp only
  grind

--@ 25193 | 专门授权未必足够，先集中入一机构开设的账户另需立即直接转账协议，分流假设不触发该附加项 | §41B，已接受、适格机构，特定存款授权外给，协议条件含财务官满意
theorem directDeposit (employee initialOne agreement : Bool) :
    let pass := employee=true ∧ (initialOne=true → agreement=true)
    (¬(pass ↔ employee=true) ↔ employee=true ∧ initialOne=true ∧ agreement=false) := by
  dsimp only
  grind

--@ 25194 | 退休人员书面指定扣款属可行使权，实际扣后不得少汇给指定信用社 | §41C，有效书面请求，取完全未扣或全额扣两种，扣款后比较同笔转汇额
theorem retirementUnion (request sent : Nat) (deduct : Bool) :
    let taken := if deduct then request else 0
    let correct := sent=taken
    (correct ∧ sent<request ↔ deduct=false ∧ sent=0 ∧ request>0) := by
  dsimp only
  grind

--@ 25197 | 在法定查封与禁令并存时，完成证明手续可依法解查封而禁令仍待动议及法院命令 | §43A，适格赔偿诉、善意无疏失及公共利益信念已认定，申请已准，证明含所需登记或送达
theorem attachment (filed motion order : Bool) :
    let dissolved := filed=true
    let injunction := filed=true ∧ motion=true ∧ order=true
    (dissolved ∧ ¬injunction ↔ filed=true ∧ (motion=false ∨ order=false)) ∧ (injunction → dissolved) := by
  dsimp only
  grind

--@ 25203 | 采纳市审计员书面合同至多五年，补缺按余期，平常三年不可直接套给两者 | §48，接受1905年法，整月，固定余期少于三年，排除提前免职与候任
theorem auditorDuration (contract vacancy : Bool) (term remainder : Nat) (h : term≤60 ∧ remainder<36) :
    let duration := if vacancy then remainder else if contract then term else 36
    (duration>36 ↔ vacancy=false ∧ contract=true ∧ term>36) ∧ duration≤60 := by
  dsimp only
  grind

--@ 25212 | 向镇财务官支付公款时书面通知与付款须同时，并按有无审计员分派收件人 | §54，合格付款人，镇有会计，已载金额日期目的，仅比较送达时点与单一收件人
theorem noticePayment (paid notice : Nat) (hasAuditor toAuditor : Bool) :
    let proper := (hasAuditor=true ∧ toAuditor=true) ∨ (hasAuditor=false ∧ toAuditor=false)
    (¬(proper ∧ notice=paid) ↔ hasAuditor≠toAuditor ∨ notice<paid ∨ paid<notice) := by
  dsimp only
  grind


--@ 25227 25230 | 既有道路官职时，改任街道主管要先表决，旧职终止等到就任，转兼给排水主管还要相应机关表决 | §§66、69，只比较原有道路官的镇按§21切换，固定本路线已书面任命且适任
theorem roadsAppointment (streetVote qualified waterVote : Bool) :
    let ends := streetVote=true ∧ qualified=true
    let dual := ends ∧ waterVote=true
    (ends ∧ ¬dual ↔ streetVote=true ∧ qualified=true ∧ waterVote=false) ∧
      (streetVote=true ∧ ¬ends ↔ streetVote=true ∧ qualified=false) := by
  dsimp only
  grind

--@ 25228 25229 | 联合街道主管虽共用，某镇另定排水维修时两镇默认维修权可异而人行道职责同在 | §§67、68，至少两镇，已一致通过，主管机关批准另计，比较其中两镇
theorem sharedRoads (towns : Nat) (approved otherA otherB : Bool) :
    let walks := towns≥2 ∧ approved=true
    let drainA := walks ∧ otherA=false
    let drainB := walks ∧ otherB=false
    ¬(drainA ↔ drainB) ↔ walks ∧ otherA≠otherB := by
  dsimp only
  grind

--@ 25232 | 年度收入先偿当期运营及债务再补还镇款，获准项目完结仍有剩余才触发同比调价 | §69B，适格供水系统，三个金额为应计总额、历史应偿和本年实际拨付的合格项目，未计算降幅
theorem waterIncome (income current owed project : Nat) :
    let gross := income-current
    let reimbursement := min gross owed
    let residual := gross-reimbursement-project
    (residual>0 ↔ income>current+owed+project) ∧
      (income≤current+owed → reimbursement=gross) := by
  dsimp only
  omega

--@ 25233 25236 | 否决后采纳提问与首次撤销共享十分之一及六十日前门槛，撤销另须三年期满 | §§69C、69F，排除提前九十日镇会表决路线，人数按至少十分之一解释，撤销只问可表决
theorem worksPetition (voters signatures lead : Nat) (elapsed : Bool) :
    let ballot := 10*signatures≥voters ∧ lead≥60
    let revoke := ballot ∧ elapsed=true
    (ballot ∧ ¬revoke ↔ 10*signatures≥voters ∧ lead≥60 ∧ elapsed=false) ∧
      (voters=101 ∧ lead=60 → (ballot ↔ signatures≥11)) := by
  dsimp only
  grind

--@ 25233 25234 25235 | 通过采纳、下一次年度选举、三人全部当选合格、主管受指定是逐级条件，仅前两步不移转职权 | §§69C至69E，单一路线无其他授权，法列职权，主管已有效任命，投票按实际答票，原合同不因移转丧失
theorem worksTransition (yes answers filled : Nat) (nextElection designated : Bool) :
    let elected := answers<2*yes ∧ nextElection=true
    let transferred := elected ∧ filled=3
    let delegated := transferred ∧ designated=true
    (elected ∧ ¬delegated ↔ elected ∧ (filled≠3 ∨ designated=false)) ∧
      (delegated → transferred ∧ answers<2*yes) := by
  dsimp only
  grind

--@ 25237 | 经理制市镇皆由经理任三年主任，无经理的市和镇任命主体才分开 | §69G，已设机构，资格与执照均齐，主体编码经理0、市长1、镇务委员会2
theorem naturalDirector (years : Nat) (manager city : Bool) :
    let actor := if manager then 0 else if city then 1 else 2
    ((actor=1 ∨ actor=2) ∧ years=3 ↔ manager=false ∧ years=3) ∧
      (actor=2 ↔ city=false ∧ manager=false) := by
  dsimp only
  grind

--@ 25240 25256 | 新式规划委员会年报另有同时交副本的明文，迟交副本即使最终归档也不满足该时点 | §§71、81C，对比明载条件，假定同一份副本可完成两种归档，秘书与行政办公室的实际流程不作判断
theorem planningReport (localDay filedDay : Nat) (filed : Bool) :
    let general := filed=true
    let synchronized := filed=true ∧ filedDay=localDay
    (general ∧ ¬synchronized ↔ filed=true ∧ (filedDay<localDay ∨ localDay<filedDay)) ∧
      (synchronized → general) := by
  dsimp only
  grind

--@ 25241 25256 | 旧式与新式镇规划委员会代行公园委员均需表决，年会同一有效授权下更换设立依据不改结果 | §§72、81C，旧式按§70及对应旧法，新式按§81A，两者取一，假定同一镇会表决有效
theorem parkAssignment (modern vote : Bool) :
    ((modern=true ∧ vote=true) ∨ (modern=false ∧ vote=true)) ↔ vote=true := by
  grind

--@ 25242 | 老测量委员会漏过1954年声明期后仅补送而未入册仍暂停，1936年截止后不得依本条新设 | §73，限法定路线，存续、未转制、未采分割法且期限已过，年份为设立年
theorem surveySuspension (year : Nat) (timely resent entered : Bool) :
    let historic := year≤1936
    let operative := historic ∧ (timely=true ∨ resent=true ∧ entered=true)
    (historic ∧ timely=false ∧ ¬operative ↔ year≤1936 ∧ timely=false ∧ (resent=false ∨ entered=false)) ∧
     (1937≤year → ¬operative) := by
  dsimp only
  grind

--@ 25243 25244 25245 | 公测制图前后两次听证均须最后公告至少提前两日，已备案图后续变更又独立受该间隔约束 | §§74至76，三次均已连续两周各公告一次，图制成后另满足一个月供查，时差非负
theorem surveyHearings (pre post amendment : Nat) :
    let original := 2≤pre ∧ 2≤post
    let updated := original ∧ 2≤amendment
    (updated ↔ 2≤min pre (min post amendment)) ∧
     (original ∧ ¬updated ↔ 2≤min pre post ∧ amendment≤1) := by
  dsimp only
  omega

--@ 25246 25247 | 未经书面预先批准的开放私路，工程必需且服务别区的干管可例外，不能代替登记图纸所需的合规背书 | §§77、78，镇有测量会，路已向公众开放，图示拟建路，背书有效性外给，只问各本条障碍
theorem privateWay (main necessity beyond certificate : Bool) :
    let carve := main=true ∧ necessity=true ∧ beyond=true
    let blocked := certificate=false
    (carve ∧ blocked ↔ main=true ∧ necessity=true ∧ beyond=true ∧ certificate=false) ∧
      (necessity=true ∧ ¬carve ↔ necessity=true ∧ (main=false ∨ beyond=false)) := by
  dsimp only
  grind

--@ 25248 25251 | 必要勘测获准进入与因该行为财产受损产生赔偿路径可并存，许可本身不排赔 | §§79、81，仅测量会勘测，因果关系已证，不含征收，不推赔偿额或程序已完
theorem surveyInjury (necessary damage causal : Bool) :
    let enter := necessary=true
    let claim := damage=true ∧ causal=true
    (enter ∧ ¬claim ↔ necessary=true ∧ (damage=false ∨ causal=false)) ∧
      (necessary=true ∧ damage=true ∧ causal=true → enter ∧ claim) := by
  dsimp only
  grind

--@ 25250 25268 25251 | 旧镇测量线与新规划线均保留合条件既存建筑，明示财损路径在撤线处不同 | §§80、81、81J，两个各自成立的镇制度切片，分开比较建筑保留与后续财损，新制无明文不推出无其他救济
theorem exteriorLines (existing conforms discontinued damaged : Bool) :
    let prohibited := ¬(existing=true ∧ conforms=true)
    let surveyPath := damaged=true
    let planPath := damaged=true ∧ discontinued=false
    (prohibited ↔ existing=false ∨ conforms=false) ∧
     (¬(surveyPath ↔ planPath) ↔ damaged=true ∧ discontinued=true) := by
  dsimp only
  grind

--@ 25257 25269 | 分割管制名称涵盖适当对应旧条，必要入地勘测若误限现行编号便会漏掉仅属旧条的工作 | §§81CC、81K，仅适格规划机关人员，旧法对应性单独判断，未推可无条件入宅
theorem planningEntry (present earlier apt necessary : Bool) :
    let purpose := present=true ∨ earlier=true ∧ apt=true
    let broad := necessary=true ∧ purpose
    let strict := necessary=true ∧ present=true
    broad ∧ ¬strict ↔ necessary=true ∧ present=false ∧ earlier=true ∧ apt=true := by
  dsimp only
  grind

--@ 25258 | 既有总规并申请州补助的地方，已有合格附件仅免重编，页数和三类目标不能互代 | §81D，工业或商业择一、可负担住房、公园与开放空间三组，固定无其他法源，合格件定义为已归档且满足本款条件
theorem supplement (pages : Nat) (onFile industrial commercial housing parks : Bool) :
    let adequate := onFile=true ∧ pages≥1 ∧ (industrial=true ∨ commercial=true) ∧ housing=true ∧ parks=true
    onFile=true ∧ ¬adequate ↔ onFile=true ∧
      (pages=0 ∨ (industrial=false ∧ commercial=false) ∨ housing=false ∨ parks=false) := by
  dsimp only
  grind

--@ 25260 | 普通初图共有私路至少三名业主，图外建房及公用工程限制遇已批准分割地例外 | §81E，有官图、既有共用私路为唯一通道，无其他入图方式，固定为该路建设，救济另审
theorem officialMap (owners : Nat) (approved : Bool) :
    let onMap := owners>2
    let blocked := approved=false ∧ ¬onMap
    (blocked ↔ owners≤2 ∧ approved=false) ∧ (owners=3 → ¬blocked) ∧
     (approved=true → ¬blocked) := by
  dsimp only
  grind

--@ 25266 25268 | 官图已存在时，公园关闭最终行为与规划外线撤销均直接更新图，存在官图是两种记载共同前提 | §§81H、81J，两事件独立，外线已依本条建立并标注，关闭指全部或部分
theorem mapChange (mapExists finalClosing discontinued : Bool) :
    let note := mapExists=true ∧ finalClosing=true
    let remove := mapExists=true ∧ discontinued=true
    ¬(note ↔ remove) ↔ mapExists=true ∧ finalClosing≠discontinued := by
  dsimp only
  grind

--@ 25271 | 规划机关放宽自身规则后，文本列明的批准意旨仍以卫生委员会建议相符为条件 | §81M，仅意旨段的充分条件，假设唯一不合事项已依§81R合法全部豁免，非实际批准判决
theorem planWaiver (health compliant waived : Bool) :
    let originally := health=true ∧ compliant=true
    let amended := health=true ∧ (compliant=true ∨ waived=true)
    (amended ∧ ¬originally ↔ health=true ∧ compliant=false ∧ waived=true) ∧
     (health=false → ¬amended) := by
  dsimp only
  grind

--@ 25285 25286 | 经有效接受且无章程特别规定时，初设艺术委员会由三机关各提两人，任一机关逾六十日即失全体按期条件 | §§82、83，镇年会同意，三机关合格、书面提名无重人，只审初次程序
theorem artBoard (a b c : Nat) (charterOverride : Bool) :
    let route := charterOverride=false
    let timely := route ∧ a≤60 ∧ b≤60 ∧ c≤60
    (route ∧ ¬timely ↔ charterOverride=false ∧ max a (max b c)>60) ∧
     (3*2=6 ∧ 6>3) := by
  dsimp only
  grind

--@ 25287 | 公共饮水设施若本身为艺术品仍需走审批，逾三十日未书面否决与即时书面同意是不同出口 | §84，采纳镇，公共道路非墓地饮水设施，固定无改案，三十整日已满，罚额另计
theorem artSilence (art approval rejectedInTime : Bool) :
    let free := art=false ∨ approval=true ∨ rejectedInTime=false
    let simplified := art=false ∨ approval=true
    (free ∧ ¬simplified ↔ art=true ∧ approval=false ∧ rejectedInTime=false) ∧
     (¬free ↔ art=true ∧ approval=false ∧ rejectedInTime=true) := by
  dsimp only
  grind

--@ 25288 25289 | 称量员至少一人独立适用于全组，非本地居住及性别不排任职，故意错误报告另有百元上限 | §§85、86，普通单品类有效书面申请后，计参与交易人数与总人数，性别及居所不入判断，任后罚额另核
theorem generalWeighers (traders total fine : Nat) (willful error : Bool) :
    let independent := total-traders
    let enough := 1≤independent
    let within := willful=true ∧ error=true ∧ fine≤100
    (enough ∧ within ↔ traders<total ∧ willful=true ∧ error=true ∧ fine<101) ∧
      (traders=total → ¬enough) := by
  dsimp only
  grind

--@ 25290 25291 | 特定车辆称量任命不被普通一年期替代，警权持续且未书面请求撤回时可跨年 | §§87、87A，适格警员依书面请求获任并宣誓，按整月，判断持续任职无中间断点
theorem vehicleTenure (months : Nat) (police revoked : Bool) :
    let live := police=true ∧ revoked=false
    let falseLimit := live ∧ months<12
    live ∧ ¬falseLimit ↔ police=true ∧ revoked=false ∧ 12≤months := by
  dsimp only
  grind

--@ 25293 25294 | 一名鱼类称量官及多名副手各交法定担保，总额可反推副手数，但总额不能证明逐人合规 | §§88、89，咸水鱼卸岸地，副手均已批准，无交易利益，金额美元，反例只有一名副手
theorem fishBonds (n m : Nat) :
    (5000+1000*n=5000+1000*m ↔ n=m) ∧
     (5000+1000*1=4500+1500 ∧ 4500≠5000 ∧ 1500≠1000) := by
  omega

--@ 25296 25297 | 鱼类称量违誓与阻挠履职罚额共有二十五至五十区间，违誓另失职 | §§90、90A，分属两种行为人的情境，不叠加，整美元，仅比罚额文本
theorem fishSanctions (fine : Nat) :
    let oath := 25≤fine ∧ fine≤100
    let obstruct := fine≤50
    (oath ∧ obstruct ↔ 25≤fine ∧ fine≤50) ∧
     (oath ∧ ¬obstruct ↔ 51≤fine ∧ fine≤100) := by
  dsimp only
  omega


--@ 24688 | 城市特别储备上限由百分之三升至五，准许改变恰限于旧界外新界内且税率未定 | §5A，特别或不可预见开支，金额同一最小单位，仅比较上限而非拨款决定
theorem reserveAmendment (levy reserve : Nat) (before : Bool) :
    let old := before=true ∧ 100*reserve≤3*levy
    let amended := before=true ∧ 100*reserve≤5*levy
    (old → amended) ∧ (¬(old ↔ amended) ↔ before=true ∧ 3*levy<100*reserve ∧ 100*reserve≤5*levy) := by
  dsimp only
  grind

--@ 24688 | 税率未定时，若金额按非负整数单位可任选，比较新旧全部允许金额集合恰在计税基数不足二十单位或三十四至三十九单位时恒同 | §5A，计税基数和拟拨款单位相同，离散域数学结论，非实际市镇规模或计价规范
theorem reserveWholeSet (base : Nat) :
    (∀ amount : Nat, (100*amount≤3*base ↔ 100*amount≤5*base)) ↔ (base<20 ∨ 34≤base ∧ base≤39) := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro h'
    specialize h (base/20)
    omega
  · intro h amount
    omega

--@ 24688 24690 24696 | 市镇与特区均为百分之五，上一年税额和税费服务收入基数不同会改变上限，分两笔须合计 | §§5A、5C、6，假设市镇征额相同、市在税率前一次列合计，镇和特区合法开会，金额非负
theorem reserveBases (levy receipts first last : Nat) :
    let city := 100*(first+last)≤5*levy
    let town := 20*(first+last)≤levy
    let district := 100*(first+last)≤5*receipts
    (city ↔ town) ∧ (district ∧ ¬town ↔ levy<20*(first+last) ∧ 20*(first+last)≤receipts) := by
  dsimp only
  omega

--@ 24689 | 稳定基金专项提款过半，普通提款三分之二。指定非保留收入另需至少四分之一且三财政年 | §5B，已接受专项划入，非列举排除，章程无异，排除§21C(g)，事前表决，无弃权，两种表决用同一票型作对照
theorem stabilization (members yes percent years : Nat) :
    let general := 2*members≤3*yes
    let special := members<2*yes
    let dedication := general ∧ 25≤percent ∧ percent≤100 ∧ 3≤years
    (special ∧ ¬general → ¬dedication) ∧
      (general ∧ ¬dedication ↔ general ∧ (percent<25 ∨ percent>100 ∨ years<3)) := by
  dsimp only
  omega

--@ 24691 | 退休储备年度拨款百分之五与存量百分之十须同时满足，利息入账可单独使第二关失败 | §5D，市镇路径，前一年度房地产与有形动产税，利息为本次最终入账额，未另支出
theorem pensionReserve (revenue value balance grant interest : Nat) :
    let annual := 20*grant≤revenue
    let noInterest := 10*(balance+grant)≤value
    let funded := annual ∧ 10*(balance+grant+interest)≤value
    annual ∧ noInterest ∧ ¬funded ↔ annual ∧ 10*(balance+grant)≤value ∧ value<10*(balance+grant+interest) := by
  dsimp only
  omega

--@ 24693 | 市镇高尔夫果岭费不得给信用卡加价，误写为强制等价会额外排除所有低价情形 | §5F，只问本句单向上限，同类人可比，不推其他法允许优惠
theorem golfCard (card other : Nat) :
    (card≤other ∧ card≠other ↔ card<other) ∧ (other<card → ¬card≤other) := by
  omega

--@ 24695 | 庆典年度前五年可逐年拨入，支出在前后一年及当年，仅前一年两窗相交 | §5H，固定合格百年庆或2000、2001年，手续授权充足，未提前清算
theorem centennial (year event : Nat) :
    let deposit := year<event ∧ event≤year+5
    let spend := year≤event+1 ∧ event≤year+1
    deposit ∧ spend ↔ event=year+1 := by
  dsimp only
  omega

--@ 24709 24663 | 两市镇联合宣传须有共同资源等，若另用政府间协议且授权期限更短则受较短期限限制 | §§6A、4A，限两镇均采纳且依法授权，非教育，不将协议路线强加给一切联合宣传
theorem jointPromotion (term capA capB : Nat) (common : Bool) :
    let gate := common=true ∧ term≤capA ∧ term≤capB ∧ term≤25
    (gate ↔ common=true ∧ term≤min 25 (min capA capB)) ∧
     (gate → term<26) := by
  dsimp only
  grind

--@ 24668 | 政府单位委托州方代办后，直接向施工方付款还需指示，账单标识义务独立 | §4D，服务已获本级授权，适格协议，按合法间隔，仅比较支付路径
theorem contractorPayment (direct instructed marked : Bool) :
    let routing := direct=true → instructed=true
    let pass := routing ∧ marked=true
    (marked=true ∧ ¬pass ↔ marked=true ∧ direct=true ∧ instructed=false) ∧
     (routing ∧ ¬pass ↔ routing ∧ marked=false) := by
  dsimp only
  grind

--@ 24710 24670 | 侦探或被要求穿便衣者的补贴受年度上限，制服采购的工会标签声明不免厂商和承包方识别 | §§6B、4F，均采纳且已有制服拨款，对比同一项目的现金补贴与采购支线，声明有效，无其他工资争点
theorem policeUniform (benefit cap : Nat) (detective plain manufacturer contractors : Bool) :
    let allowance := (detective=true ∨ plain=true) ∧ benefit≤cap
    let sourceKnown := manufacturer=true ∧ contractors=true
    allowance ∧ ¬sourceKnown ↔ benefit≤cap ∧ (detective=true ∨ plain=true) ∧
      (manufacturer=false ∨ contractors=false) := by
  dsimp only
  grind

--@ 24714 24715 24716 | 卫生委员会护士购买制服和一般工作服租赁分属不同采纳条，购入专门条与一般条并存时边际效果可消失 | §§6J、6K、6L，假定该护士制服也属员工工作服，仅问三个列举授权，无其他规范
theorem workClothes (general nurse rental : Bool) :
    let purchase := general=true ∨ nurse=true
    let lease := rental=true
    (¬(purchase ↔ general=true) ↔ general=false ∧ nurse=true) ∧
     (lease ∧ ¬purchase ↔ rental=true ∧ general=false ∧ nurse=false) := by
  dsimp only
  grind

--@ 24711 24712 | 镇私路除雪提案二百人或五分之一，两门槛误取且的损失由一千人整转向，后续仍需答票过半 | §§6C、6D，镇年度选举，按至少解释，公共开放且已指定，其他程序合格，未推拨款必须发生
theorem snowThreshold (registered signatures answers yes : Nat) :
    let petition := 200≤signatures ∨ registered≤5*signatures
    let stricter := 200≤signatures ∧ registered≤5*signatures
    let voterPass := answers<2*yes
    (petition ∧ voterPass ∧ ¬(stricter ∧ voterPass) ↔
      voterPass ∧ ((registered≤5*signatures ∧ signatures<200 ∧ registered<1000) ∨
      (200≤signatures ∧ 5*signatures<registered ∧ 1000<registered))) := by
  dsimp only
  omega

--@ 24711 24718 | 临时维修条例需决定是否收现金及是否含排水等，明确不收与未作决定有别，除雪不因此成为指定条文下的维修 | §§6N、6C，其余六项已定，限§84章§25的除雪拟制，不外推所有维修法
theorem temporaryRepairs (cashSet requireCash drainSet snowOnly : Bool) :
    let contents := cashSet=true ∧ drainSet=true
    let strict := contents ∧ requireCash=true
    let losesRepair := snowOnly=true
    (contents ∧ ¬strict ∧ losesRepair ↔ cashSet=true ∧ drainSet=true ∧ requireCash=false ∧ snowOnly=true) := by
  dsimp only
  grind

--@ 24719 | 加班单独跨二千并不提高保额，新年度基础报酬跨越且保单周年到达才使旧千元上限上调 | §6O，固定永久雇员原年度计薪不足二千，原千元，排除减薪，设实际选择足额，按计划工时算基础
theorem premiumAnniversary (regular overtime : Nat) (anniversary : Bool) :
    let revised := if regular≥2000 ∧ anniversary=true then 2000 else 1000
    let erroneous := if regular+overtime≥2000 ∧ anniversary=true then 2000 else 1000
    revised≠erroneous ↔ anniversary=true ∧ regular<2000 ∧ 2000≤regular+overtime := by
  dsimp only
  grind

--@ 24720 24711 | 城市可适用已采纳的开放私路除雪授权，但人行道条只及镇，一处两种候选法源时两者差异可定位 | §§7、6C，仅查两明示授权，假定同一地段兼具两属性且符合c.85 §6，私路已指定，非开支义务
theorem snowScope (city adoptedWalk adoptedWay : Bool) :
    let walk := city=false ∧ adoptedWalk=true
    let way := adoptedWay=true
    (way ∧ ¬walk ↔ adoptedWay=true ∧ (city=true ∨ adoptedWalk=false)) ∧
     (walk → city=false) := by
  dsimp only
  grind

--@ 24723 24709 | 市长单独领导汽车事故预防计划足合指出的主管，宣传地方优势的开支还指市议会，镇则两者同归镇务会 | §§7A、6A，比较主管条件，活动分别适格，宣传条已采纳
theorem campaign (city mayor council selectmen : Bool) :
    let safety := if city then mayor else selectmen
    let promotion := if city then mayor && council else selectmen
    safety≠promotion ↔ city=true ∧ mayor=true ∧ council=false := by
  dsimp only
  grind

--@ 24724 | 城市与采纳本法或旧法的镇可拨款执行公务员制度，漏掉旧法仅影响特定镇 | §8，仅明示拨款权限，旧法须为对应规定
theorem civilService (city accepted earlier : Bool) :
    let broad := city=true ∨ accepted=true ∨ earlier=true
    let narrow := city=true ∨ accepted=true
    broad ∧ ¬narrow ↔ city=false ∧ accepted=false ∧ earlier=true := by
  dsimp only
  grind

--@ 24625 | 市不动产文书善意信赖路线的签署主体随章程切换，特别授权代理人可使差异消失 | §3A，合格可登记市文书，非工业融资，按D/E经理替代通常市长理解，不判断其他效力
theorem instrumentReliance (good agent mayor manager : Bool) :
    let ordinary := good=true ∧ (mayor=true ∨ agent=true)
    let alternative := good=true ∧ (manager=true ∨ agent=true)
    ¬(ordinary ↔ alternative) ↔ good=true ∧ agent=false ∧ mayor≠manager := by
  dsimp only
  grind

--@ 24658 | 镇具结可经命令或投票授权，无须担保，误强制担保将排除所有已获授权却无担保的情形 | §45，镇本有具结要求，以镇名出具，不推自愿担保无效
theorem recognizance (order vote surety : Bool) :
    let authorized := order=true ∨ vote=true
    authorized ∧ ¬(authorized ∧ surety=true) ↔ surety=false ∧ (order=true ∨ vote=true) := by
  dsimp only
  grind

--@ 24659 | 事前宣誓核账须履行完毕且无人已收、获许或期待回扣，仅查已收会漏后两类 | §46，核准人已先要求宣誓，适格材料请求，三种利益包括全部列举形式
theorem noKickbacks (complete received promised expected : Bool) :
    let trueOath := complete=true ∧ received=false ∧ promised=false ∧ expected=false
    complete=true ∧ received=false ∧ ¬trueOath ↔
      complete=true ∧ received=false ∧ (promised=true ∨ expected=true) := by
  dsimp only
  grind

--@ 24660 24661 | 镇印章归书记保管，州送书报可投票另指定，改保管人不改变保管场所失责月罚 | §§47、48，镇，投票涵盖该批书，失责按完整月，分别考察保管与场所
theorem recordsCustody (months : Nat) (other : Bool) :
    let sameKeeper := other=false
    let penalty := months*10
    (¬sameKeeper ∧ penalty≥50 ↔ other=true ∧ months≥5) ∧ (penalty=0 ↔ months=0) := by
  dsimp only
  grind

--@ 24662 24677 | 年报最晚五月底送州图书馆，另依规印行的财政年报须十一月前，同日寄送时先到期者控制 | §§49、50，同年两类各至少一份，按月份比较，日期合法，已完成镇会前备阅与财政年结后九十天内印行
theorem libraryCopies (month : Nat) :
    let regular := month≤5
    let fiscal := month<11
    ((regular ∧ fiscal) ↔ month≤5) ∧ (fiscal ∧ ¬regular ↔ 6≤month ∧ month≤10) := by
  dsimp only
  omega

--@ 24678 | 受助名录不得公开，慈善法人对指定个人的应请求答复不等于交出全表 | §51，非政府非代理人，仅问c.115在镇受助者，慈善分支答复仅有无
theorem benefitPrivacy (charity requested identified bulk : Bool) :
    let exception := charity=true ∧ requested=true ∧ identified=true ∧ bulk=false
    let overbroad := charity=true ∧ requested=true
    overbroad ∧ ¬exception ↔ charity=true ∧ requested=true ∧ (identified=false ∨ bulk=true) := by
  dsimp only
  grind

--@ 24679 | 镇官公函在可行时纸宽八又二分之一长十一，两项不可互换 | §52，半英寸整数单位，只核尺寸条件
theorem officialPaper (width length : Nat) (practicable : Bool) :
    let pass := practicable=true → width=17 ∧ length=22
    let rotated := practicable=true → width=22 ∧ length=17
    pass ∧ ¬rotated ↔ practicable=true ∧ width=17 ∧ length=22 := by
  dsimp only
  grind

--@ 24680 | 区域学区如按同一成员镇十名应税居民读，跨镇合计的误判区只在总数十至十八之间 | §53，两镇，拟违法筹支，人数为不重复适格人员，比较两读法，不预断法院认定或禁令
theorem taxpayerPooling (left right : Nat) :
    let same := 10≤left ∨ 10≤right
    let pooled := 10≤left+right
    (pooled ∧ ¬same → 10≤left+right ∧ left+right≤18) ∧
     (same → pooled) ∧ (left=9 ∧ right=9 → pooled ∧ ¬same) := by
  dsimp only
  omega

--@ 24681 24682 | 购买旧铁路用地建需水房屋同时受供水与交通书面许可两关，1976年截止仅约束本款赔偿 | §§54、54A，确属旧铁路用地，三水源归并为可靠供水，不适用决定与拒绝互斥，非其他求偿权
theorem railWater (water consent inapplicable after : Bool) :
    let issue := water=true ∧ (consent=true ∨ inapplicable=true)
    let recourse := consent=false ∧ inapplicable=false ∧ after=false
    (¬issue ∧ water=true ∧ ¬recourse ↔ water=true ∧ consent=false ∧ inapplicable=false ∧ after=true) ∧
     (recourse → ¬issue) := by
  dsimp only
  grind

--@ 24685 | 许可清单须排善意待决减免或税务申诉，列名后听证至少等十四日且排除明列或地方豁免 | §57(a)(b)，已采纳及制定，申请人欠款直接路径，排除场地主人支线、另行豁免与分期，双方已书面通知，程序必要条件
theorem taxHold (days : Nat) (abatement taxAppeal statutory ordinance : Bool) :
    let listed := abatement=false ∧ taxAppeal=false
    let gate := listed ∧ statutory=false ∧ ordinance=false ∧ days≥14
    (listed ∧ ¬gate ↔ listed ∧ (statutory=true ∨ ordinance=true ∨ days≤13)) ∧
      (gate → abatement=false ∧ taxAppeal=false) := by
  dsimp only
  grind

--@ 24686 | 分种表决与登记完成才有地方收费留置，造册时仍未付的免税地应直接按税提交 | §58，地方收费逾期、适格本地地产，已行使设权裁量，登记合格，未付以造册时为准
theorem feesTax (voted recorded unpaid exempt : Bool) :
    let attached := voted=true ∧ recorded=true
    let add := attached ∧ unpaid=true ∧ exempt=false
    let asTax := attached ∧ unpaid=true ∧ exempt=true
    ((add ∨ asTax) ↔ attached ∧ unpaid=true) ∧ ¬(add ∧ asTax) ∧
     (attached ∧ ¬add ∧ ¬asTax ↔ attached ∧ unpaid=false) := by
  dsimp only
  grind


--@ 24609 24611 | 已有部分用户由适格供水者直接服务时普通设网权受限，§38采购例外另有镇务会及镇会多数要求 | §§38、39A，镇，核名已做、唯一例外为向市镇公司采购，无特殊法，排除MWRA限制，固定同一答票
theorem townSupply (cast yes : Nat) (already selectmen purchase : Bool) :
    let ordinary := cast<2*yes ∧ already=false
    let exceptional := cast<2*yes ∧ selectmen=true ∧ purchase=true
    ((ordinary ∨ exceptional) ∧ already=true ↔
      cast<2*yes ∧ already=true ∧ selectmen=true ∧ purchase=true) := by
  dsimp only
  grind

--@ 24610 24631 | 穿越别镇指定公路铺管仍须赔偿所致损害，道路授权不代替向设市政水厂镇内他人供水的同意 | §§39、42，铺管已按所定条件获准，损害因果已核，仅问此路线明示限制
theorem crossTownPipe (damage works consent : Bool) :
    let liable := damage=true
    let supplyBar := works=true ∧ consent=false
    (liable ∧ ¬supplyBar ↔ damage=true ∧ (works=false ∨ consent=true)) ∧
      (supplyBar ∧ ¬liable ↔ works=true ∧ consent=false ∧ damage=false) := by
  dsimp only
  grind

--@ 24612 24613 24615 | 新水源须未占用且事先批准，水库选址布置与建设批准分开，建成后经授权镇务委员会可代管 | §§39B、39C、39E，限镇内按§39A合法新设水库，土地取得与适格主管已定，审批输入不预设要几份文件
theorem reservoirChain (used source location works acting : Bool) :
    let acquisition := used=false ∧ source=true
    let project := acquisition ∧ location=true ∧ works=true
    let selectmen := project ∧ acting=true
    (acquisition ∧ ¬project ↔ acquisition ∧ (location=false ∨ works=false)) ∧
     (project ∧ ¬selectmen ↔ project ∧ acting=false) := by
  dsimp only
  grind

--@ 24614 24616 | 试坑勘察允许入地不免所致财产损害的请求，临时占有还要必要性 | §§39D、39F，合法供水目的，财产损害由该勘察造成，只核请求路径，无占地征收推断
theorem testPits (survey needed damage : Bool) :
    let access := survey=true
    let occupy := needed=true
    let recovery := access ∧ damage=true
    (recovery ∧ ¬occupy ↔ survey=true ∧ needed=false ∧ damage=true) ∧
     (access ∧ ¬recovery ↔ survey=true ∧ damage=false) := by
  dsimp only
  grind

--@ 24617 | 故意或恣意引走受保护水体的三倍侵权赔款会在基损一千六百六十七美元起超过刑罚罚金上限 | §39G，仅比较数额，整数美元，非刑事定罪或实际判罚，监禁另计
theorem divertWater (damage : Nat) (willful wanton : Bool) :
    let tort := if willful=true ∨ wanton=true then 3*damage else 0
    tort>5000 ↔ damage≥1667 ∧ (willful=true ∨ wanton=true) := by
  dsimp only
  grind

--@ 24618 | 给水互助合同期限至多二十年，无合同即时援助不因超过该年数触犯合同期限句 | §39H，市镇经合法授权，固定已在执行援助，非免除补偿责任
theorem aidTerms (years : Nat) (contract : Bool) :
    let passes := contract=true → years≤20
    (¬passes ↔ contract=true ∧ years≥21) ∧
     (passes ∧ years>20 ↔ contract=false ∧ 20<years) := by
  dsimp only
  grind

--@ 24619 | 书面及时验表发现超出百分之二且多收时，已付退还、未付冲抵恰分两支，偏差恰二不入超阈值 | §39I，实量正，按实量为分母且边界包含在容差内，固定多算方向及确实多收，非实质准确判定
theorem meterRefund (actual measured : Nat) (paid : Bool) :
    let inaccurate := 100*measured>102*actual
    let refund := inaccurate ∧ paid=true
    let credit := inaccurate ∧ paid=false
    ((refund ∨ credit) ↔ 50*measured>51*actual) ∧ ¬(refund ∧ credit) ∧
      (100*measured=102*actual → ¬refund ∧ ¬credit) := by
  dsimp only
  grind

--@ 24620 24623 | 成本纳入与禁止递减单价分别核，在汉普登县内外差异集中于同一递减方案 | §§39J、39L，已采纳，直接市镇供水无外部供应，两档费率，其他成本已入，未推县内可合法递减
theorem rateStructure (first second : Nat) (meter planning hampden : Bool) :
    let costOK := meter=true ∧ planning=true
    let complete := costOK ∧ (hampden=true ∨ first≤second)
    costOK ∧ ¬complete ↔ meter=true ∧ planning=true ∧ hampden=false ∧ second<first := by
  dsimp only
  grind

--@ 24622 | 共享资源保护区至少二地每地两席，而按表收费的保护费另受年费十分之一限制 | §39K(a)，各地已依法表决，普通计量供水，非私营固定费，人数不计空缺
theorem protectionDistrict (towns seats service fee : Nat) :
    let formed := 2≤towns ∧ seats=2*towns
    (formed → 4≤seats ∧ seats%2=0) ∧
     (formed ∧ ¬(10*fee≤service) ↔ 2≤towns ∧ seats=2*towns ∧ service<10*fee) := by
  dsimp only
  omega

--@ 24624 24689 | 供水基建附加费即使数额合格仍不得按稳定基金专门划入机制列为收入，列举免税人无附加费 | §§39M(a)(b)、5B，已采纳，无其他减免，仅本种附加费，与普通可划入收入相比，已满足其他手续
theorem surchargeExcluded (levy surcharge redirect : Nat) (exempt : Bool) :
    let eligibleAmount := exempt=false ∧ 0<surcharge ∧ 100*surcharge≤3*levy
    let nominal := eligibleAmount ∧ 25≤redirect ∧ redirect≤100
    let dedicated := nominal ∧ False
    (nominal ∧ ¬dedicated ↔ eligibleAmount ∧ redirect≥25 ∧ redirect≤100) ∧
     (exempt=true → ¬eligibleAmount) := by
  dsimp only
  grind

--@ 24628 25119 | 兼供水消防特区可拨款分担合格研究，不替代取地时通知、听证及环境主管同意 | c.40 §41、c.41 §124，假设兼具两类资格且研究已按c.21授权，目的为流域必要土地保护，不推研究为取地前置
theorem waterStudy (authorized notice hearing consent : Bool) :
    let budget := authorized=true
    let land := notice=true ∧ hearing=true ∧ consent=true
    budget ∧ ¬land ↔ authorized=true ∧ (notice=false ∨ hearing=false ∨ consent=false) := by
  dsimp only
  grind

--@ 24629 | 灾害本身不替代环境部门紧急判断与通知，水表或路边截断均受两门槛 | §41A，适格主管，灾害已发生，无其他紧急授权，不审个案必要性
theorem emergencyShutoff (notice opinion meter : Bool) :
    let atMeter := meter=true ∧ notice=true ∧ opinion=true
    let atCurb := meter=false ∧ notice=true ∧ opinion=true
    (¬(atMeter ∨ atCurb) ↔ notice=false ∨ opinion=false) ∧ ¬(atMeter ∧ atCurb) := by
  dsimp only
  grind

--@ 24632 24633 | 经采纳登记的水费到期未付，法定留置从次日开始，非责任继受人于终止后受断水追偿限制 | §§42A、42B，业主或租客请求，至少半年结，固定始终未付未减，无转税，截止为到期年后第三年十月一日，未推终止前可任意断水
theorem waterLien (due day endDay : Nat) (accepted filed successor liable : Bool) :
    let lien := accepted=true ∧ filed=true ∧ due+1≤day ∧ day<endDay
    let bar := accepted=true ∧ filed=true ∧ endDay≤day ∧ successor=true ∧ liable=false
    (lien → due<day ∧ ¬bar) ∧
      (bar → ¬lien) ∧ (day=due → ¬lien) := by
  dsimp only
  grind

--@ 24634 24635 | 造册时未转税的有效欠费留置应认证，地产免税改变提交名义但不排税息规则 | §§42C、42D，固定认证后依法提交，无另规，欠款未清，税息只论适用
theorem waterAsTax (active committed exempt : Bool) :
    let certify := active=true ∧ committed=false
    let add := certify ∧ exempt=false
    let separate := certify ∧ exempt=true
    ((add ∨ separate) ↔ certify) ∧
     (separate → ¬add) ∧ (exempt=true → (separate ↔ certify)) := by
  dsimp only
  grind

--@ 24636 | 水费减免发现超额须合理减免，部分拒绝仍可走税务上诉，误限全拒会漏掉部分减免 | §42E，业主及时申请，满足上诉条件，按请求额与实际获准额计算拒绝，合理性另判
theorem abatementReview (requested obtained : Nat) :
    let appeal := obtained<requested
    let fullDenial := requested>0 ∧ obtained=0
    appeal ∧ ¬fullDenial ↔ 0<obtained ∧ obtained<requested := by
  dsimp only
  omega

--@ 24637 | 代负担人为防止或解除水费留置支付的业主，可诉费用含附带成本，先付防止也在内 | §42F，实付正额，负担人为他人，合格附带成本，未推实际获偿
theorem ownerRecovery (paid costs : Nat) (prevent discharge : Bool) :
    let remedy := if prevent=true ∨ discharge=true then paid+costs else 0
    (remedy>paid ↔ (prevent=true ∨ discharge=true) ∧ costs>0) ∧
     (prevent=true ∧ discharge=false → remedy=paid+costs) := by
  dsimp only
  grind

--@ 24638 24639 24640 | 远端受益地块可按估值计，超过受益额须减免，非临街地块留置须在登记声明内有描述 | §§42G至I，已接受，固定远端供水受益，按§42H统一估值率算出非负拟征额，其他登记要件均已满足
theorem pipeAssessment (benefit proposed : Nat) (recorded described : Bool) :
    let lienRoute := recorded=true ∧ described=true
    let mustAbate := benefit<proposed
    (lienRoute ∧ mustAbate ↔ recorded=true ∧ described=true ∧ proposed>benefit) ∧
     (min benefit proposed=proposed ↔ ¬mustAbate) := by
  dsimp only
  grind

--@ 24641 | 首次资格成立后持续享有指定免税则无需续请，失去免税不能靠原资格维持 | §42J，已采纳，固定同一业主和物业，年度计费，未发生中间失格
theorem deferralRenewal (qualified exemption reapplied : Bool) :
    let proper := exemption=true ∧ (qualified=true ∨ reapplied=true)
    let repeatNeeded := exemption=true ∧ reapplied=true
    (proper ∧ ¬repeatNeeded ↔ exemption=true ∧ qualified=true ∧ reapplied=false) ∧
      (exemption=false → ¬proper) := by
  dsimp only
  grind

--@ 24642 | 统一单位法分母含评估时分区规划下潜在单位，单户现有一户加两潜在时三等分 | §42K，净共同成本已扣贡献并分配特殊设施，成本为三的倍数，等值单元外给
theorem waterUnits (unit : Nat) :
    let net := 3*unit
    let charge := net/(1+2)
    charge=unit ∧ (charge<net ↔ unit>0) := by
  dsimp only
  omega

--@ 24643 | 蒸汽或热水管变更与拆除的程序不同，越权使用终止维持权不等于已有拆除命令程序 | §43，市镇有权机关，公路下私用，通知与听证为命令前提
theorem steamOrder (misuse notice hearing : Bool) :
    let removalStep := notice=true ∧ hearing=true
    let terminated := misuse=true
    (terminated ∧ ¬removalStep ↔ misuse=true ∧ (notice=false ∨ hearing=false)) ∧
     (removalStep ∧ ¬terminated ↔ notice=true ∧ hearing=true ∧ misuse=false) := by
  dsimp only
  grind

--@ 24644 | 输油管及附随挖路许可均须排除特定公路，主管规则合格不抵排除 | §43A，公路，主管机关条件满足，挖掘仅随本条授予管线权，未推其他法源
theorem petroleumCrossing (excepted rules grant excavation : Bool) :
    let pipe := excepted=false ∧ rules=true ∧ grant=true
    let dig := pipe ∧ excavation=true
    (rules=true ∧ grant=true ∧ excavation=true → (dig ↔ excepted=false)) ∧
     (pipe ∧ ¬dig ↔ pipe ∧ excavation=false) := by
  dsimp only
  grind


--@ 24645 | 千人以上始可授权组织合格村或区，书记和管理委员会必设，财务官可选 | §44，镇会授权并划定范围，列举目的与名称获批，未推其他特区也适用
theorem villages (population : Nat) (clerk committee treasurer : Bool) :
    let required := population≥1000 ∧ clerk=true ∧ committee=true
    let extra := required ∧ treasurer=true
    required ∧ ¬extra ↔ population>999 ∧ clerk=true ∧ committee=true ∧ treasurer=false := by
  dsimp only
  grind

--@ 24646 24647 | 两地各设三名无薪筹备委员，地方拨款上限逐地一万，联邦赠款不受地方单独拨款门槛 | §§44A、44B，两个已依法同意的镇，联邦金额计入可用总额，不计其他来源
theorem refusePlanning (seatsA seatsB first second federal : Nat) :
    let formed := seatsA=3 ∧ seatsB=3
    let valid := first≤10000 ∧ second≤10000
    (formed ∧ valid → seatsA+seatsB=6 ∧ first+second+federal≤20000+federal) ∧
     (first+second≤20000 ∧ ¬valid ↔ first+second≤20000 ∧ (10000<first ∨ 10000<second)) := by
  dsimp only
  omega

--@ 24648 24649 24650 | 只有赞成筹建者组成拟约机构，建议设区即随报告附约，城市收件后六十日内提交市议会 | §§44C至44E，已具足够赞成者，跟踪一个城市，期限自收到肯定建议，不推逾期是否使表决无效
theorem refuseProposal (days : Nat) (favored recommends attached : Bool) :
    let author := favored=true
    let transmit := recommends=true → attached=true
    let forward := recommends=true → days≤60
    (author ∧ transmit ∧ ¬forward ↔ favored=true ∧ recommends=true ∧ attached=true ∧ 60<days) ∧
      (recommends=false → transmit ∧ forward) := by
  dsimp only
  grind

--@ 24650 | 三地各三人全投，设区须每地过半，六票或七票仍不能仅按合计决定 | §44E，同一分母完整，无弃权，三市，三镇的表决分母不作解释
theorem refuseMajorities (a b c : Nat) (h : a≤3 ∧ b≤3 ∧ c≤3) :
    let formed := 2*a>3 ∧ 2*b>3 ∧ 2*c>3
    (formed → a+b+c≥6) ∧ (8≤a+b+c → formed) ∧
     (a=3 ∧ b=3 ∧ c=1 → ¬formed) ∧ (a=3 ∧ b=2 ∧ c=2 → formed) := by
  dsimp only
  omega

--@ 24651 | 设施举债七日通知与三十日等候同从授权算，按通知日起再等三十日会误拒部分已过等待期的方案 | §44F(d)，二十年以内，全体通知，日为已过去整日，无提前反对，限本时钟
theorem refuseDebt (notice elapsed term : Nat) (veto : Bool) :
    let allowed := notice≤7 ∧ term≤20 ∧ elapsed≥30 ∧ veto=false
    let lateClock := notice≤7 ∧ term≤20 ∧ elapsed≥notice+30 ∧ veto=false
    (lateClock → allowed) ∧ (allowed ∧ ¬lateClock → 30≤elapsed ∧ elapsed≤36 ∧ notice>0) ∧
     (veto=true → ¬allowed) := by
  dsimp only
  grind

--@ 24652 24653 | 委员会核准账单由区财务官支付，分摊款由成员地向区支付，年度证明须早于十二月三十一日 | §§44G、44H，按十二月有效日期，成员款额依协议，账单与两地缴纳款项净流合算
theorem districtAccounts (day first second bill : Nat) (approved : Bool) :
    let outflow := if approved then bill else 0
    let timely := day<31
    (timely ∧ first+second<outflow ↔ day≤30 ∧ approved=true ∧ bill>first+second) ∧
     (day=31 → ¬timely) := by
  dsimp only
  grind

--@ 24654 24648 | 年度审计费用按协议基础分摊，同一总成本采用二比一和均分只在零成本完全重合 | §§44I、44C，假设两组协议的适用基础分别为二比一及均分，按六的倍数，非法定比例
theorem auditShares (unit : Nat) :
    (4*unit=3*unit ∧ 2*unit=3*unit ↔ unit=0) ∧
      (4*unit+2*unit=3*unit+3*unit) := by
  omega

--@ 24595 24655 | 单用一般公建出租年限会误放二十一至三十年的首期，又可能误拒经区选延总长三十一至四十年的租期 | §3、§44J，镇持合格非在用校舍建筑，区协议明确授权、区已行使一次选择权，比较纯年限
theorem wasteLease (first extensionYears : Nat) :
    let regional := first≤20 ∧ extensionYears≤20
    ((first≤30 ∧ 20<first) → ¬regional) ∧
     (regional ∧ 30<first+extensionYears → first+extensionYears≤40 ∧ 10<min first extensionYears) ∧
     (first=20 ∧ extensionYears=20 → regional ∧ 30<first+extensionYears) := by
  dsimp only
  omega

--@ 24656 24653 | 分摊额不并入成员一般债限，区自身债务亦不受所指市镇债限，合并计会误报超额 | §§44K、44H，基数为原计入额，其余两项假设均正，示例只查所指限额
theorem debtLimit (base share debt cap : Nat) :
    let wrong := base+share+debt
    (base≤cap ∧ cap<wrong ↔ base≤cap ∧ cap-base<share+debt) ∧
     (base=cap ∧ 0<share+debt → cap<wrong) := by
  dsimp only
  omega

--@ 24657 25613 | 区依转引由区委员会充任行政首长，预支票据在项目历时超过三十个月时才越过三年通常到期界 | §44L、c.44 §28C，债务已依法授权，首次票据，项目完工不早于发行，月按对应日，忽略其他更严限制
theorem districtNotes (finish maturity : Nat) (committee : Bool) :
    let gate := committee=true ∧ maturity≤max 36 (finish+6)
    gate ∧ 36<maturity ↔ committee=true ∧ 30<finish ∧ 36<maturity ∧ maturity≤finish+6 := by
  dsimp only
  grind

--@ 24700 24701 | 储水设施合同地方立法机关三分之二通过，水资源管理局排除在外，资本摊销仍不得越寿命 | §§61、62，其他各候选单位法定适格，合同符合采购法，分母为有效表决基数，采用(a)第一种年付方式
theorem storageAuthority (total votes years useful : Nat) (authority : Bool) :
    let approved := authority=false ∧ 2*total≤3*votes
    let lawful := approved ∧ years≤useful
    (approved ∧ ¬lawful ↔ authority=false ∧ 2*total≤3*votes ∧ years>useful) ∧
      (authority=true → ¬lawful) := by
  dsimp only
  grind

--@ 24702 | 初期十五年与一次续期五年不能压成总期二十年，行使续期另需原征求书通知 | §63(a)，按整年，首次和续期均为正，机关已选择续期，固定原条款，不论终止
theorem tankOption (term extensionYears : Nat) (notified : Bool) :
    let pass := term≤15 ∧ extensionYears≤5 ∧ notified=true
    (pass → term+extensionYears≤20) ∧
     (term+extensionYears=20 → (pass ↔ term=15 ∧ extensionYears=5 ∧ notified=true)) := by
  dsimp only
  grind

--@ 24703 24708 | 储水设施征求书中独立工程师书面说明和详细服务范围，不能由提前三十日公告替代 | §§64、69，中央登记已发布，按完整间隔日，其他采购条件另核
theorem tankNotice (lead : Nat) (engineer detail : Bool) :
    let adequate := lead≥30 ∧ engineer=true ∧ detail=true
    (lead=30 ∧ ¬adequate ↔ lead=30 ∧ (engineer=false ∨ detail=false)) ∧
      (lead<30 → ¬adequate) := by
  dsimp only
  grind

--@ 24704 | 中标价不是最低才须公布理由，经双方同意延长接受期不改变该触发条件 | §65，适格最有利方案，接受期及延期按日，无同意按原期限，最低价已知
theorem tankBid (price minimum day limit extensionDays : Nat) (bothAgree : Bool) :
    let timely := day≤limit+(if bothAgree then extensionDays else 0)
    let explain := price>minimum
    timely ∧ day>limit ∧ explain ↔ bothAgree=true ∧ limit<day ∧ day≤limit+extensionDays ∧ price>minimum := by
  dsimp only
  grind

--@ 24705 24707 | 履约担保、付款担保或其他担保之外还须保险，已判定实质违法时无效不得付款，形式小疵另论 | §§66、68，担保按列举择一读取，满意性已核，重大性外给，不推任一缺件必属重大
theorem tankSecurity (performance payment other insurance material : Bool) :
    let valid := (performance=true ∨ payment=true ∨ other=true) ∧ insurance=true
    let void := ¬valid ∧ material=true
    (insurance=false ∧ material=true → void) ∧
      (insurance=true ∧ void ↔ insurance=true ∧ material=true ∧ performance=false ∧ payment=false ∧ other=false) := by
  dsimp only
  grind


--@ 24721 | 若把优先住房上限与轮候触发的分母均取项目可负担套数，现占比不足一成、下一套若计入则超限，恰在非整十时占到整商 | §70(a)(b)，初始期后、有效最高比例协议、符合资格且轮候、有一套可用，上限持续及每次实际获配都增加分子仅作待检假设
theorem veteransThreshold (units occupied : Nat) :
    (10*occupied<units ∧ units<10*(occupied+1)) ↔
      units%10≠0 ∧ occupied=units/10 := by
  omega

--@ 24721 | 对所有占用数，当前占比不足一成与新增一套后不超一成的判断完全相同，当且仅当套数整十 | §70，仅比较占用数检查器，不等同法定优先必获配，零套数学边界无申请意义
theorem veteransInert (units : Nat) :
    (∀ n : Nat, 10*n<units ↔ 10*(n+1)≤units) ↔ units%10=0 := by
  constructor
  · intro h
    specialize h (units/10)
    omega
  · intro h n
    omega

--@ 24721 | 十九套空出两套、当前优先占用零时，各候选单独申请可使一套计入，同时计入两套超过精确比例上限 | §70，候选均合格，未预设录取概率，比较独立核验与合并占用数，不宣称真实误配
theorem veteransPair (first second : Bool) :
    let a := if first then 1 else 0
    let b := if second then 1 else 0
    (10*a≤19 ∧ 10*b≤19) ∧ (19<10*(a+b) ↔ first=true ∧ second=true) := by
  dsimp only
  grind

--@ 24721 | 有协议、初推期第九十天申请与第九十一天余房转考虑公众的边界不可并为同日 | §70(b)，第一天计一，低中收入适格退伍军人，仍有指定空房，只考察起始阶段，不排另行轮候
theorem veteransWindow (day : Nat) :
    let initial := 1≤day ∧ day≤90
    let general := day>90
    (¬(initial ∨ general) ↔ day=0) ∧ ¬(initial ∧ general) ∧
     (initial ∧ 90≤day ↔ day=90) := by
  dsimp only
  omega

--@ 24737 | 一般联邦特许退伍军人分会须已运营三年，租总部期限另不得超过五年，两项不相互抵销 | §9，限非另列的联邦特许分会，合法用途，年数取整年，其他经费条件外给
theorem veteransHall (operation leaseYears : Nat) :
    let proper := operation≥3 ∧ leaseYears≤5
    (proper ∧ operation<leaseYears → 3≤operation ∧ operation≤4 ∧ 4≤leaseYears ∧ leaseYears≤5) ∧
     (operation=3 ∧ leaseYears=5 → proper) := by
  dsimp only
  omega

--@ 24664 | 共同权力协议要求各地共有职权，退伍军人服务即使两地都有职权也被排除 | §4A½，两镇已依法同意、地域明确，只论本条路线，不判c.115另行安排
theorem jointPowers (townA townB veterans : Bool) :
    let shared := townA=true ∧ townB=true ∧ veterans=false
    let mistaken := townA=true ∨ townB=true
    mistaken ∧ ¬shared ↔ townA≠townB ∨ (townA=true ∧ townB=true ∧ veterans=true) := by
  dsimp only
  grind

--@ 24669 | 教育合作组织董事会每年至少六次会议与各成员任后六十日培训独立，年度中有一位逾期即不足全体按期 | §4E，记录两位成员，其他人已按期，季度公开通报另审
theorem schoolMeetings (meetings first second : Nat) :
    let pass := meetings≥6 ∧ first≤60 ∧ second≤60
    (meetings≥6 ∧ ¬pass ↔ meetings≥6 ∧ 60<max first second) ∧
     (pass → meetings>5) := by
  dsimp only
  omega

--@ 24673 | 两个市镇各派同数且不少于三名，后来加入者所需现任代表过半赞成恰比每地席数多至少一 | §4I，仅两地原始成员，代表满编，地方表决完毕
theorem regionalGrowth (each yes : Nat) :
    ((3≤each ∧ each+each<2*yes) ↔ 3≤each ∧ each+1≤yes) ∧
     (3≤each → 6≤each+each) := by
  omega

--@ 24674 24675 | 安全互助与公共工程互助分别向州机构和咨询委员会通知，加入等三十日、退出等十日，同日寄发仍取决于各自签收 | §§4J、4K，两个镇级手续均已获所需同意，同为加入或同为退出，输入各自签收日，比较生效信号
theorem mutualAid (agency advisory day : Nat) (joining : Bool) :
    let lag := if joining then 30 else 10
    let a := agency+lag≤day
    let b := advisory+lag≤day
    ¬(a ↔ b) ↔ min agency advisory+lag≤day ∧ day<max agency advisory+lag := by
  dsimp only
  cases joining <;> simp <;> omega

--@ 24683 | 市镇医院年金等保费要把托管账户缴款一并计入，漏算时错误通过区间等于剩余空间不足部分 | §55，适格医院雇员书面协议，税法可计薪酬外给，按同年薪表上限，无实际薪资
theorem hospitalAccounts (premiums custodial includible cap : Nat) :
    let partialSum := premiums+includible
    let allIn := partialSum+custodial
    partialSum≤cap ∧ ¬allIn≤cap ↔ partialSum≤cap ∧ cap-partialSum<custodial := by
  dsimp only
  omega

--@ 24684 | 认证当年及随后四年内，市长否决可被当选全体三分之二推翻，误用到会者会放宽 | §56，常规认证，无续证，本次否决，年距自认证年起零，人数按当选未出缺计
theorem levyClasses (elapsed elected present yes : Nat) :
    let statutory := elapsed≤4 ∧ 2*elected≤3*yes
    let loose := elapsed≤4 ∧ 2*present≤3*yes
    loose ∧ ¬statutory ↔ elapsed<5 ∧ 2*present≤3*yes ∧ 3*yes<2*elected := by
  dsimp only
  omega

--@ 24687 24697 24698 24699 | 普通、城市中心住房、制造培训三类减免上限二十年，劳动力住房特别评税上限五年，跨市后三套分区另需连片 | §§59、60、60A、60B，四类独立假想项目，均具协议，制造设施至少二年，普通项目仅核期限，另三类设多市，未推任一减免自动有效
theorem incentiveTerms (years : Nat) (contiguous : Bool) :
    let basic := years≤20
    let urban := contiguous=true ∧ years≤20
    let factory := years≤20 ∧ contiguous=true
    let workforce := contiguous=true ∧ years≤5
    (basic ∧ urban ∧ factory ∧ ¬workforce ↔ contiguous=true ∧ 6≤years ∧ years≤20) ∧
     (workforce → basic ∧ urban ∧ factory) := by
  dsimp only
  grind

end MA.Rights59
#print axioms MA.Rights59.failureDisjunction
#print axioms MA.Rights59.heardExample
#print axioms MA.Rights59.failureInert
#print axioms MA.Rights59.invisiblePairs
#print axioms MA.Rights59.goodCause
#print axioms MA.Rights59.secondNotice
#print axioms MA.Rights59.mailedReview
#print axioms MA.Rights59.mailReason
#print axioms MA.Rights59.adoption
#print axioms MA.Rights59.uniformFine
#print axioms MA.Rights59.shortRental
#print axioms MA.Rights59.paperTicket
#print axioms MA.Rights59.independentOfficer
#print axioms MA.Rights59.forumChoice
#print axioms MA.Rights59.lateDiscovery
#print axioms MA.Rights59.stateRoute
#print axioms MA.Rights59.affidavit
#print axioms MA.Rights59.formCost
#print axioms MA.Rights59.earmark
#print axioms MA.Rights59.legalEntity
#print axioms MA.Rights59.spendingPower
#print axioms MA.Rights59.market
#print axioms MA.Rights59.forestAid
#print axioms MA.Rights59.beachReference
#print axioms MA.Rights59.beachVotes
#print axioms MA.Rights59.concession
#print axioms MA.Rights59.districtTreasurer
#print axioms MA.Rights59.beachStaff
#print axioms MA.Rights59.insuranceFunds
#print axioms MA.Rights59.transferReserve
#print axioms MA.Rights59.physicianHouse
#print axioms MA.Rights59.schoolReserves
#print axioms MA.Rights59.nestedMajority
#print axioms MA.Rights59.pooledError
#print axioms MA.Rights59.purchaseLand
#print axioms MA.Rights59.hostOffer
#print axioms MA.Rights59.internalHousing
#print axioms MA.Rights59.housingInert
#print axioms MA.Rights59.scenic
#print axioms MA.Rights59.frontage
#print axioms MA.Rights59.distress
#print axioms MA.Rights59.exactSizes
#print axioms MA.Rights59.termRuleInert
#print axioms MA.Rights59.sevenTable
#print axioms MA.Rights59.sampleBoundary
#print axioms MA.Rights59.roundingCost
#print axioms MA.Rights59.relatives
#print axioms MA.Rights59.parkingAccount
#print axioms MA.Rights59.alternates
#print axioms MA.Rights59.staggered
#print axioms MA.Rights59.mapSize
#print axioms MA.Rights59.reports
#print axioms MA.Rights59.travelAid
#print axioms MA.Rights59.jointRecycling
#print axioms MA.Rights59.substitute
#print axioms MA.Rights59.employee
#print axioms MA.Rights59.unionLeave
#print axioms MA.Rights59.rateChange
#print axioms MA.Rights59.parkingTime
#print axioms MA.Rights59.ramp
#print axioms MA.Rights59.veteranBay
#print axioms MA.Rights59.parkingDistrict
#print axioms MA.Rights59.offstreet
#print axioms MA.Rights59.airspace
#print axioms MA.Rights59.serviceFee
#print axioms MA.Rights59.projections
#print axioms MA.Rights59.townPosting
#print axioms MA.Rights59.suspended
#print axioms MA.Rights59.citySummary
#print axioms MA.Rights59.publicationCost
#print axioms MA.Rights59.lockup
#print axioms MA.Rights59.custodian
#print axioms MA.Rights59.curfew
#print axioms MA.Rights59.custodyClock
#print axioms MA.Rights59.reviewClock
#print axioms MA.Rights59.disabledRetirement
#print axioms MA.Rights59.burialSwitch
#print axioms MA.Rights59.policeMeeting
#print axioms MA.Rights59.counsel
#print axioms MA.Rights59.personnel
#print axioms MA.Rights59.certificate
#print axioms MA.Rights59.salaryFloor
#print axioms MA.Rights59.photoAssignment
#print axioms MA.Rights59.rank
#print axioms MA.Rights59.evaluators
#print axioms MA.Rights59.policeStudy
#print axioms MA.Rights59.staffContracts
#print axioms MA.Rights59.renewalNotice
#print axioms MA.Rights59.fidelity
#print axioms MA.Rights59.closedSaturday
#print axioms MA.Rights59.firstJanuary
#print axioms MA.Rights59.ballot
#print axioms MA.Rights59.sickLeave
#print axioms MA.Rights59.serviceLeave
#print axioms MA.Rights59.longService
#print axioms MA.Rights59.serviceBreak
#print axioms MA.Rights59.beneficiary
#print axioms MA.Rights59.injuryLeave
#print axioms MA.Rights59.electionDuty
#print axioms MA.Rights59.custodialJob
#print axioms MA.Rights59.layoff
#print axioms MA.Rights59.districtVote
#print axioms MA.Rights59.sharedElection
#print axioms MA.Rights59.agenda
#print axioms MA.Rights59.districtDate
#print axioms MA.Rights59.july
#print axioms MA.Rights59.actingOffices
#print axioms MA.Rights59.temporaryShelter
#print axioms MA.Rights59.secondOffice
#print axioms MA.Rights59.convertedOffice
#print axioms MA.Rights59.newspaper
#print axioms MA.Rights59.townTenure
#print axioms MA.Rights59.nonrenewal
#print axioms MA.Rights59.safetyChief
#print axioms MA.Rights59.townPhysician
#print axioms MA.Rights59.purchasing
#print axioms MA.Rights59.memorial
#print axioms MA.Rights59.warden
#print axioms MA.Rights59.reportsTown
#print axioms MA.Rights59.sworn
#print axioms MA.Rights59.cityClerk
#print axioms MA.Rights59.delegation
#print axioms MA.Rights59.appropriationReport
#print axioms MA.Rights59.attest
#print axioms MA.Rights59.assistant
#print axioms MA.Rights59.tenurePetition
#print axioms MA.Rights59.termParse
#print axioms MA.Rights59.clerkRelief
#print axioms MA.Rights59.secondPosition
#print axioms MA.Rights59.voterBonus
#print axioms MA.Rights59.certifiedClerk
#print axioms MA.Rights59.cessation
#print axioms MA.Rights59.youthSize
#print axioms MA.Rights59.trustTrajectory
#print axioms MA.Rights59.trustHistory
#print axioms MA.Rights59.trustDistribution
#print axioms MA.Rights59.sinkingTreasurer
#print axioms MA.Rights59.choiceList
#print axioms MA.Rights59.additionalOffice
#print axioms MA.Rights59.ballotCustody
#print axioms MA.Rights59.overvalue
#print axioms MA.Rights59.vacancyAuthority
#print axioms MA.Rights59.sharedAssessment
#print axioms MA.Rights59.jointNames
#print axioms MA.Rights59.trespass
#print axioms MA.Rights59.collector
#print axioms MA.Rights59.assistants
#print axioms MA.Rights59.temporaryBond
#print axioms MA.Rights59.salaryRouting
#print axioms MA.Rights59.directDeposit
#print axioms MA.Rights59.retirementUnion
#print axioms MA.Rights59.attachment
#print axioms MA.Rights59.auditorDuration
#print axioms MA.Rights59.noticePayment
#print axioms MA.Rights59.roadsAppointment
#print axioms MA.Rights59.sharedRoads
#print axioms MA.Rights59.waterIncome
#print axioms MA.Rights59.worksPetition
#print axioms MA.Rights59.worksTransition
#print axioms MA.Rights59.naturalDirector
#print axioms MA.Rights59.planningReport
#print axioms MA.Rights59.parkAssignment
#print axioms MA.Rights59.surveySuspension
#print axioms MA.Rights59.surveyHearings
#print axioms MA.Rights59.privateWay
#print axioms MA.Rights59.surveyInjury
#print axioms MA.Rights59.exteriorLines
#print axioms MA.Rights59.planningEntry
#print axioms MA.Rights59.supplement
#print axioms MA.Rights59.officialMap
#print axioms MA.Rights59.mapChange
#print axioms MA.Rights59.planWaiver
#print axioms MA.Rights59.artBoard
#print axioms MA.Rights59.artSilence
#print axioms MA.Rights59.generalWeighers
#print axioms MA.Rights59.vehicleTenure
#print axioms MA.Rights59.fishBonds
#print axioms MA.Rights59.fishSanctions
#print axioms MA.Rights59.reserveAmendment
#print axioms MA.Rights59.reserveWholeSet
#print axioms MA.Rights59.reserveBases
#print axioms MA.Rights59.stabilization
#print axioms MA.Rights59.pensionReserve
#print axioms MA.Rights59.golfCard
#print axioms MA.Rights59.centennial
#print axioms MA.Rights59.jointPromotion
#print axioms MA.Rights59.contractorPayment
#print axioms MA.Rights59.policeUniform
#print axioms MA.Rights59.workClothes
#print axioms MA.Rights59.snowThreshold
#print axioms MA.Rights59.temporaryRepairs
#print axioms MA.Rights59.premiumAnniversary
#print axioms MA.Rights59.snowScope
#print axioms MA.Rights59.campaign
#print axioms MA.Rights59.civilService
#print axioms MA.Rights59.instrumentReliance
#print axioms MA.Rights59.recognizance
#print axioms MA.Rights59.noKickbacks
#print axioms MA.Rights59.recordsCustody
#print axioms MA.Rights59.libraryCopies
#print axioms MA.Rights59.benefitPrivacy
#print axioms MA.Rights59.officialPaper
#print axioms MA.Rights59.taxpayerPooling
#print axioms MA.Rights59.railWater
#print axioms MA.Rights59.taxHold
#print axioms MA.Rights59.feesTax
#print axioms MA.Rights59.townSupply
#print axioms MA.Rights59.crossTownPipe
#print axioms MA.Rights59.reservoirChain
#print axioms MA.Rights59.testPits
#print axioms MA.Rights59.divertWater
#print axioms MA.Rights59.aidTerms
#print axioms MA.Rights59.meterRefund
#print axioms MA.Rights59.rateStructure
#print axioms MA.Rights59.protectionDistrict
#print axioms MA.Rights59.surchargeExcluded
#print axioms MA.Rights59.waterStudy
#print axioms MA.Rights59.emergencyShutoff
#print axioms MA.Rights59.waterLien
#print axioms MA.Rights59.waterAsTax
#print axioms MA.Rights59.abatementReview
#print axioms MA.Rights59.ownerRecovery
#print axioms MA.Rights59.pipeAssessment
#print axioms MA.Rights59.deferralRenewal
#print axioms MA.Rights59.waterUnits
#print axioms MA.Rights59.steamOrder
#print axioms MA.Rights59.petroleumCrossing
#print axioms MA.Rights59.villages
#print axioms MA.Rights59.refusePlanning
#print axioms MA.Rights59.refuseProposal
#print axioms MA.Rights59.refuseMajorities
#print axioms MA.Rights59.refuseDebt
#print axioms MA.Rights59.districtAccounts
#print axioms MA.Rights59.auditShares
#print axioms MA.Rights59.wasteLease
#print axioms MA.Rights59.debtLimit
#print axioms MA.Rights59.districtNotes
#print axioms MA.Rights59.storageAuthority
#print axioms MA.Rights59.tankOption
#print axioms MA.Rights59.tankNotice
#print axioms MA.Rights59.tankBid
#print axioms MA.Rights59.tankSecurity
#print axioms MA.Rights59.veteransThreshold
#print axioms MA.Rights59.veteransInert
#print axioms MA.Rights59.veteransPair
#print axioms MA.Rights59.veteransWindow
#print axioms MA.Rights59.veteransHall
#print axioms MA.Rights59.jointPowers
#print axioms MA.Rights59.schoolMeetings
#print axioms MA.Rights59.regionalGrowth
#print axioms MA.Rights59.mutualAid
#print axioms MA.Rights59.hospitalAccounts
#print axioms MA.Rights59.levyClasses
#print axioms MA.Rights59.incentiveTerms
