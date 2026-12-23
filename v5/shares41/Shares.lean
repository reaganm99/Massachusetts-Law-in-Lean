import Std
namespace MA.Shares41
/-- Days counted from effectiveness, or from sending if expressly indicated.
    This compares two readings. It does not select a legally controlling one. -/
def schedule (sent form cert : Nat) :=
  sent ≤ 10 ∧ sent+40 ≤ form ∧ form ≤ sent+60 ∧ form ≤ cert
def common (form returned deposit : Nat) := returned ≤ form ∧ deposit ≤ form
def separate (form cert returned deposit : Nat) := returned ≤ form ∧ deposit ≤ cert
--@ 36215 36216 | 证书最迟交存日可在表格日之后，两个截止日读法恰在表格及时且证书交存在两日期之间时分离 | §13.22(b)(2)(i)(ii)与§13.23(a)(c)，只测有纸质证书且通知日期合法，其他条件满足；不认定实际失权
theorem difference (s f c r d : Nat) (h : schedule s f c) :
    (separate f c r d ↔ common f r d) ↔ ¬(r ≤ f ∧ f < d ∧ d ≤ c) := by
  unfold schedule at h
  unfold separate common
  omega
--@ 36215 36216 | 存在遵守通知分别列期却错过表格统一时钟的股东，当且仅当通知允许证书较晚交存 | 两个时钟均按收到或存入而非寄出，已发合法通知
theorem dates (s f c : Nat) (h : schedule s f c) :
    (∃ r d, s ≤ r ∧ s ≤ d ∧ separate f c r d ∧ ¬common f r d) ↔ f < c := by
  unfold schedule at h
  unfold separate common
  constructor
  · rintro ⟨r,d,k⟩
    omega
  · intro k
    exact ⟨f,f+1,by omega⟩
--@ 36215 36216 | 生效当日送通知，分别指定第四十和四十五日，表格第四十日到、证书第四十一日存入，两个读法结果不同 | 忽略非工作日调整，限两时间测试，不判付款资格
theorem day41 :
    schedule 0 40 45 ∧ separate 40 45 40 41 ∧ ¬common 40 40 41 := by
  unfold schedule separate common
  decide
--@ 36215 36216 36217 | 若按分别到期读法且到证书交存日才满足全部给付前提，通知证书日超过表格日三十日时可出现交存早于或等于通知期限却晚于通常付款期限 | 纯时序可行性，非后取得股份，假定须先交存再付，非主张公司能合法制造延迟
theorem payBeforeDeposit (s f c : Nat) (h : schedule s f c) :
    (∃ d, separate f c f d ∧ ¬∃ paid : Nat, d ≤ paid ∧ paid ≤ f+30) ↔
      s+40 ≤ f ∧ f+30 < c := by
  unfold schedule at h
  unfold separate
  constructor
  · rintro ⟨d,h1,h2⟩
    have late : f+30 < d := by
      apply Classical.byContradiction
      intro k
      exact h2 ⟨d, by omega⟩
    omega
  · intro k
    exact ⟨c,by omega,by rintro ⟨p,hp⟩; omega⟩
--@ 36215 36216 | 若通知规定最后撤回日不超表格截止后二十日，较晚证书期限可使股东交存时已过无须公司同意的撤回日 | 按分别到期假设，最宽撤回期限，无公司书面同意，忽略提前通知效力
theorem withdrawal (f c : Nat) :
    (∃ d : Nat, separate f c f d ∧ d > f+20) ↔ f+21 ≤ c := by
  unfold separate
  constructor
  · rintro ⟨d,h⟩
    omega
  · intro h
    exact ⟨c,by omega⟩
--@ 36212 36215 36216 | 即使公司给了更晚证书日，受益股东提交登记股东同意书仍以表格日为限，跟证书一起交会错过的精确区间 | 同类全部股份，表格及时，检验分开时钟，不判失权
theorem beneficial (f c d : Nat) :
    (separate f c f d ∧ ¬d ≤ f) ↔ f+1 ≤ d ∧ d ≤ c := by unfold separate; omega
--@ 36213 36214 36215 | 只检未投赞成会高估会议后估价通知范围，恰在没有事先异议且未赞成时出错 | 会议通知应说明两条件，非简易并购，已具估价权且行动生效，比较同一类别，单纯弃权不替代预告
theorem abstain (intent yes : Prop) :
    ((intent ∧ ¬yes) ↔ ¬yes) ↔ yes ∨ intent := by grind
--@ 36215 36217 36219 36220 | 依次最迟通知、回表截止、现金付款、异议和公司申请估价，最后一个截止至多为生效后第一百九十日 | 各文书当天到达，通常估价付款，争议未决，未延期；逐项取最后允许日
theorem endToEnd (s f c pay demand petition : Nat) (a : schedule s f c)
    (b : pay ≤ f+30) (e : demand ≤ pay+30) (g : petition ≤ demand+60) :
    petition ≤ 190 ∧ (petition = 190 ↔
      s = 10 ∧ f = 70 ∧ pay = 100 ∧ demand = 130 ∧ petition = demand+60) := by
  unfold schedule at a
  omega
--@ 36216 36217 36218 | 缺少所有股份均为先取得的认证并由公司选择暂扣时，通常现金给付转为同一三十日期限内的报价通知 | 仅比较是否进入报价路径，其他交存和表格手续完成，不认为漏认证自动丧失权利
theorem withholding (allBefore elected : Prop) (day due : Nat) :
    (¬allBefore ∧ elected ∧ day ≤ due+30 ∧ ¬(allBefore ∧ day ≤ due+30)) ↔
      ¬allBefore ∧ elected ∧ day ≤ due+30 := by grind
--@ 36218 36219 | 拟制接受的寄出后四十日付款期限会早于收到后第三十日异议期限，当且仅当收件迟于寄出十天 | 假设给受要约人完整异议期，未断言异议期届满前已拟制接受；§13.25(d)按指向(b)(5)理解
theorem mailLag (lag : Nat) :
    (∃ d : Nat, 40 < d ∧ lag ≤ d ∧ d ≤ lag+30) ↔ 10 < lag := by
  constructor
  · rintro ⟨d,h⟩
    omega
  · intro h
    exact ⟨lag+30,by omega⟩
--@ 36218 36219 | 寄出后第十一日收到，第四十一日尚在异议期，若同日明示接受且公司当天收到则十日付款时钟到第五十一日 | 接受和异议是替代情景，绝不叠加两种付款义务
theorem day51 : 40 < (11:Nat)+30 ∧ (11:Nat)+30+10 = 51 := by decide
--@ 36210 36215 36217 36219 | 支付时公允价值估计不得下调，因此股东要求的余额不高于以最初估值计的余额 | 非后取得，股东估价及两种基准均另加同一段利息，差额下限按零，未确定利率
theorem payment (initial revised shareholder interest : Nat) (h : initial ≤ revised) :
    shareholder+interest-(revised+interest) ≤ shareholder-initial ∧
    (shareholder+interest-(revised+interest) < shareholder-initial ↔
      initial < revised ∧ initial < shareholder) := by omega
--@ 36220 36221 | 公司逾六十日未起诉而发生§13.30支付要求，不自动属于§13.31(d)逐项列举的直接诉讼费用分支 | 仅测试§24、25、26与30的列举，假设无前述三项独立欠付，非排除其他费用裁量
theorem costs (day : Nat) (unpaid24 unpaid25 unpaid26 : Prop) :
    ((day > 60 ∨ unpaid24 ∨ unpaid25 ∨ unpaid26) ∧ ¬(unpaid24 ∨ unpaid25 ∨ unpaid26)) ↔
      day ≥ 61 ∧ ¬unpaid24 ∧ ¬unpaid25 ∧ ¬unpaid26 := by grind
--@ 36204 36211 36213 36215 | 母公司两类表决权各达九成时可免子公司批准，但这一路径并不消除估价及十日通知 | 境内母子已合并，章程无限制，所有股东均登记，未触发估价例外，假定合资格；两类分母正
theorem shortForm (a b x y notify : Nat) (h : x*10 ≥ a*9) (k : y*10 ≥ b*9) :
    (10*(x+y) ≥ 9*(a+b)) ∧
    (¬(10*x ≥ 9*a ∧ 10*y ≥ 9*b ∧ notify ≤ 10) ↔ notify ≥ 11) := by omega
--@ 36204 36203 | 总体九成持股仍可能不满足母子合并按类门槛，同时总增发比例两成也不能替代逐类增发门槛 | 两个独立例子，各类原有一百单位表决权或一百股，其他豁免条件假定
theorem aggregation :
    10*((89:Nat)+91) ≥ 9*200 ∧ 10*(89:Nat) < 9*100 ∧
    5*((21:Nat)+19) ≤ 200 ∧ 5*(21:Nat) > 100 := by decide
--@ 36203 36320 | 章程将合并门槛从全体三分之二降至严格过半，新增可通过的赞成票数存在当且仅当股数为五或至少七 | 假定章程合法降低，单一组、一股一票，足法定人数，无额外组或责任同意
theorem lower (n : Nat) :
    (∃ yes : Nat, yes ≤ n ∧ 2*yes > n ∧ 3*yes < 2*n) ↔
      (n = 5 ∨ 7 ≤ n) := by
  constructor
  · rintro ⟨yes,h⟩
    omega
  · intro h
    exact ⟨n/2+1,by omega⟩

def quorum (represented entitled : Nat) := 2*represented > entitled
--@ 36305 36306 36307 | 未排期时满十三个月后可替代年会但尚未到法院年会时限的整月存在条件 | 上次年会零月，财年末偏移非负，同一日序，按超期次月取点，未有其他延误
theorem annual (fiscal : Nat) :
    (∃ m : Nat, 13 < m ∧ m ≤ min (fiscal+6) 15) ↔ 8 ≤ fiscal := by
  constructor
  · rintro ⟨m,h⟩
    omega
  · intro h
    exact ⟨14,by omega⟩
--@ 36306 36307 36309 | 有效特别会议请求后若在三十日内发通知且提前七至六十日，则可行会期是第七日至第九十日 | 请求交付日零可同日发函，无延长、豁免或延期；超窗不推定会议无效
theorem special (m : Nat) :
    (∃ n : Nat, n ≤ 30 ∧ n+7 ≤ m ∧ m ≤ n+60) ↔ 7 ≤ m ∧ m ≤ 90 := by
  constructor
  · rintro ⟨n,h⟩
    omega
  · intro h
    exact ⟨m-60,by omega⟩
--@ 36306 | 股东请求默认比例在非公众与公众公司之间产生区别的票数范围为十分之一向上取整到五分之二向上取整之前 | 无章程变更，单一议题，书面请求符合要求
theorem demand (n yes : Nat) :
    (10*yes ≥ n ∧ ¬5*yes ≥ 2*n) ↔ (n+9)/10 ≤ yes ∧ yes < (2*n+4)/5 := by omega
--@ 36309 36311 | 首次依法通知的前一日作默认登记日，只会提前八至六十一日，不会触及七十日上限 | 无另定或条文特殊日期，非续会
theorem defaultRecord (lead : Nat) (h : 7 ≤ lead) (k : lead ≤ 60) :
    8 ≤ lead+1 ∧ lead+1 ≤ 61 ∧ 70-(lead+1) ≥ 9 := by omega
--@ 36309 36311 36318 | 续会超过一百二十日时，即使已宣布时间地点也须重定名册并通知，原出席不得自动沿用 | 无法院特别命令、不另行选择新日期、原股份并非仅异议出席；仅看自动机制
theorem adjourn (lag : Nat) (announce : Prop) (a : announce) :
    let fresh := 120 < lag
    let notify := ¬announce ∨ fresh
    (notify ∧ ¬(¬fresh)) ↔ lag ≥ 121 ∧ announce := by dsimp; grind
--@ 36308 36318 | 获章程授权后书面多数仍按全员投票计，会上法定人数足而有人弃权时实际票胜出却不足以书面通过 | 普通议题，单一组，无额外要求，total为合资格票，present已扣异议例外
theorem differentVote (total present yes no : Nat) (q : quorum present total)
    (h : yes+no ≤ present) (k : present ≤ total) :
    (yes > no ∧ ¬quorum yes total) ↔
      no < yes ∧ yes ≤ total/2 ∧ yes < present ∧ yes+no ≤ total := by
  unfold quorum at *
  omega
--@ 36308 36309 | 书面同意首次日期后至多六十日交付，若最后交付才发送须给未同意者的通知，若自选六十日内生效则须最迟第五十三日发通知 | 区分文书交付和行动日期，假设需通知且此前未发，六十日内生效是额外目标，七日要求来自§7.04(d)，不移用会议六十日上界
theorem consent (delivery action : Nat) (h : delivery ≤ 60) :
    (delivery+7 ≤ action ∧ action ≤ 60) ↔
      delivery ≤ 53 ∧ 7 ≤ action-delivery ∧ action ≤ 60 := by omega
--@ 36310 36318 | 开会时只为异议出席不会计入法定人数，有别于未及时抗辩者 | 本人不投票亦不另同意视为到场，只有其票能补足时才改变结果，未发书面放弃
theorem objectOnly (total active objecting : Nat) :
    (quorum (active+objecting) total ∧ ¬quorum active total) ↔
      active ≤ total/2 ∧ total/2-active < objecting := by unfold quorum; omega
--@ 36312 36313 | 纯远程会议即使已采身份核验、参与机会及投票留痕，仍要按通知提供电子名册访问条件 | 有远程投票，网络可达，比较参与与查名册两项，不推论决议无效
theorem remote (verify chance log web access : Prop) :
    ((verify ∧ chance ∧ log) ∧ ¬(web ∧ access) ∧ web) ↔
      verify ∧ chance ∧ log ∧ web ∧ ¬access := by grind
--@ 36292 36314 36318 | 偶数全票恰好半数到会时，额外一份出席的半股使法定人数过线，无投票权的零股凭证不能 | 假定普通股一股一票、半股另增发且到会，凭证未特别授权，以半票计
theorem fraction (whole present : Nat) (h : present ≤ whole) :
    (quorum (2*present+1) (2*whole+1) ∧ ¬quorum present whole) ↔
      2*present = whole ∧ 2*whole+1 > present := by unfold quorum; omega
--@ 36314 36318 | 赎回通知与不可撤资金备付同时成立排除未出席的赎回股时，原本不足的出席数可成为多数 | 只扣该批股份，合资格数为原有减赎回，其他股均一票
theorem redemption (n out present : Nat) (h : out ≤ n) :
    (quorum present (n-out) ∧ ¬quorum present n) ↔
      2*present ≤ n ∧ n-2*present < out := by unfold quorum; omega
--@ 36315 36324 | 原投票协议期满，只有签署续期的人被延长约束；若其为唯一关联利益，显著不可撤代理可因利益消灭终止 | 假定有效协议，仅比较新旧协议当事人，两人同一显著声明，其他利益若有则共同享有，表格未到期，无善意转受人
theorem proxy (signedByA signedByB otherInterest : Prop) :
    ((signedByA ∨ otherInterest) ∧ ¬(signedByB ∨ otherInterest)) ↔
    signedByA ∧ ¬signedByB ∧ ¬otherInterest := by grind
--@ 36315 | 有日期委任书自签署起计十一月，若迟交，生效后完整可用月数短于无日期自收件起计的差为滞后与十一的较小者 | 按完整月同日序，不含较短细则或特别约定，效力不早于收到
theorem duration (lag : Nat) :
    11-(11-lag) = min 11 lag := by omega
--@ 36317 36315 | 代理签署人姓名不匹配时，单有已收到的有效委任未必足以满足被要求提供身份权限证明的分支 | 按受托代理人签署，善意审查，已要求证明，无其他接受路径
theorem acceptance (received good requested proof : Prop) :
    (received ∧ good ∧ ¬(received ∧ good ∧ (¬requested ∨ proof))) ↔
      received ∧ good ∧ requested ∧ ¬proof := by grind
--@ 36318 36319 | 两组分别计票时，一组未获通过但合并票会通过，恰在另一组净优势大于落后组缺口时 | 两组均达法定人数，第二组赞成不多于反对，无额外门槛
theorem groupGap (a b c d : Nat) (k : c ≤ d) :
    a+c > b+d ↔ a > b ∧ a-b > d-c := by omega
--@ 36320 36198 | 删除加重表决条款必须同时满足修改规则和被删规则，旧条款门槛更高时出现普通修改已足却不可删的区间 | 细则要求均合法，人数已足，仅比较赞成票门槛，非董事会可自行修改
theorem deletion (ordinary old : Nat) :
    (∃ yes, yes ≥ ordinary ∧ ¬(yes ≥ ordinary ∧ yes ≥ old)) ↔ old > ordinary := by
  constructor
  · rintro ⟨yes,h⟩
    omega
  · intro h
    exact ⟨ordinary,by omega⟩
--@ 36321 36318 | 董事相对多数当选可在未获过半时发生，三个候选人全部投票的最小唯一胜出而未过半票总数为四 | 一席、不累积、每人至少一票，无同票
theorem plurality :
    (∀ a b c : Nat, 0 < b → 0 < c → b < a → c < a → a+b+c ≥ 4) ∧
    (2 > (1:Nat) ∧ ¬quorum 2 4) := by unfold quorum; constructor <;> intros <;> omega

def waitFor (submitted : Nat) := if submitted ≤ 60 then 120 else 90
--@ 36326 36327 36328 | 代名持股的受益人即使代表适当且满足书面请求等待条件，事后普通购买仍不能补足诉讼资格 | 无行为时股东身份，也非由当时股东依法移转，代表适当只是假定
theorem standing (beneficial timely represented thenHeld law : Prop) :
    (beneficial ∧ timely ∧ represented ∧ ¬((thenHeld ∨ law) ∧ represented)) ↔
      beneficial ∧ timely ∧ represented ∧ ¬thenHeld ∧ ¬law := by grind
--@ 36328 36330 | 将排除利害股东的合规表决提交从第六十日移到第六十一日，反会使第九十至一百一十九日的起诉等待条件满足 | 书面请求日零，无提前拒绝通知或不可弥补损害，其他要件已具备，非不合规投票
theorem waiting (submitted day : Nat) :
    (waitFor (submitted+1) ≤ day ∧ ¬waitFor submitted ≤ day) ↔
      submitted = 60 ∧ 90 ≤ day ∧ day < 120 := by
  unfold waitFor
  split <;> split <;> omega
--@ 36328 36330 | 排除利益关联票后，非关联赞成不超过全体一半且均来自合资格股却满足修正分母过半的准确区间 | 不计关联股份且其不贡献赞成，书面请求提交投票前先确定排除范围
theorem exclusion (allVotes tainted yes : Nat) (h : tainted ≤ allVotes) :
    (2*yes > allVotes-tainted ∧ 2*yes ≤ allVotes ∧ yes ≤ allVotes-tainted) ↔
      2*yes ≤ allVotes ∧ allVotes-2*yes < tainted ∧ tainted ≤ allVotes-yes ∧ 0 < yes := by omega
inductive Review where
 | board | committee | holders | panel
 deriving DecidableEq
def explicitGround (r : Review) := r = .board ∨ r = .holders ∨ r = .panel
--@ 36330 | §7.44(b)列出的四类决定路径中，唯独委员会(b)(2)没有在(a)的列举中点名 | 含(f)法院小组，合法组成与调查条件另给；仅比较枚举，不决定(d)等条款能否支持驳回
theorem omitted (r : Review) :
    ¬ explicitGround r ↔ r = .committee := by cases r <;> simp [explicitGround]
--@ 36330 36350 | 普通委员会可为一人，派生诉讼审查委员会的两位独立董事门槛另有限制 | 比较人数下限，组成人员全部独立，另有合法任命，未决定审查结论
theorem committee (n : Nat) : (1 ≤ n ∧ ¬2 ≤ n) ↔ n = 1 := by omega
--@ 36329 36330 | 公司开始调查时法院可暂停程序，不等于已触发驳回动议与书面提交引起的证据开示中止 | 裁决通知尚未发出，无特别准许开示；仅比较触发事实
theorem discovery (inquiry motion filed : Prop) :
    (inquiry ∧ ¬(motion ∧ filed)) ↔ (inquiry ∧ ¬motion) ∨ (inquiry ∧ ¬filed) := by grind
--@ 36333 36329 36331 36332 | 外国公司派生诉讼在列举例外中仍有调查中止、和解批准和终结费用三项，而等待期和驳回不在其中 | 只检适用法引文范围，未断言当地法结论，费用系裁量
theorem foreignScope (n : Nat) :
    (40 ≤ n ∧ n ≤ 47 ∧ ¬(n = 43 ∨ n = 45 ∨ n = 46)) ↔
      n = 40 ∨ n = 41 ∨ n = 42 ∨ n = 44 ∨ n = 47 := by omega
--@ 36331 36332 | 和解获批并终结后，实质受益触发的费用裁量与实质影响股东触发的通知要求可以分离 | 法院两项认定独立给定，无不当目的，不能从可给付推出实际裁判
theorem benefit (approved impact substantial : Prop) :
    ((approved ∧ substantial) ∧ ¬(approved ∧ impact)) ↔
      approved ∧ substantial ∧ ¬impact := by grind

--@ 36259 36260 36262 | 保存范围与简单查阅清单并不相同，三年外会议记录须走其他记录的附加条件路径，拒绝时相应法院程序亦不同 | 假定会议记录可得、五个营业日预告、无其他简单路径，附加条件合并，足够时间后申请
theorem minutes (recent additional : Prop) :
    ((recent ∨ ¬recent ∧ additional) ∧ ¬recent) ↔ ¬recent ∧ additional := by grind
--@ 36313 36260 | 会议股东名册于发通知后第二营业日可供查阅，普通股东记录需五营业日书面预告，两者起算同日时差集为第二至四日 | 会议尚未结束、正常营业、已书面要求，不将会议名册的查阅等同复制
theorem lists (day : Nat) :
    (2 ≤ day ∧ ¬5 ≤ day) ↔ day=2 ∨ day=3 ∨ day=4 := by omega
--@ 36260 36261 | 股东记录可用公司负担费用的名单替代，需求日前编成的名单即使仍准确仍过不了日期门槛 | 已满足§16.02(b)(3)及(c)，代理人同权，无事后更新，日期为营业日
theorem stale (compiled demand inspect : Nat) (lead : demand+5 ≤ inspect) :
    (compiled < demand ∧ compiled ≤ inspect) ↔
      compiled < demand ∧ inspect-compiled ≥ 6 := by omega
--@ 36262 36263 | 股东获查阅令时若公司虽善意但无合理怀疑基础，法定费用例外不成立；董事费用仍属裁量 | §16.02范围的股东案与董事案独立比较，不推断实际金额
theorem expense (good grounds : Prop) (g : good) :
    (¬(good ∧ grounds) ∧ good) ↔ ¬grounds := by grind
--@ 36264 36309 | 连续两次年会通知均退回仍不足以在期间有特会正常送达时免通知，即使原可免除，书面更新地址后也恢复 | 无股息例外，记录地址寄送；期间通知合并判断，非一般免除
theorem undelivered (annual interim update : Prop) :
    (annual ∧ ¬(annual ∧ interim ∧ ¬update)) ↔
      annual ∧ (¬interim ∨ update) := by grind
--@ 36265 36305 36309 | 将年度报表或可用通知与会议通知同发，能同时早于会期和财年底后一百二十日的最迟会期是第一百七十九日 | 年末后首日至第一百十九日发送，无拒绝事由，会议通知提前七至六十日
theorem annualReport (m : Nat) :
    (∃ day : Nat, 0 < day ∧ day < min m 120 ∧ day+7 ≤ m ∧ m ≤ day+60) ↔
      8 ≤ m ∧ m ≤ 179 := by
  constructor
  · rintro ⟨d,h⟩
    omega
  · intro h
    exact ⟨max 1 (m-60),by omega⟩
--@ 36266 36309 36198 | 董事会合法修改一般细则须不晚于下次会议通知报告变动，若只提前六天报告则必晚于合规会议通知 | 变动发生于通知前，排除董事会无权改的股东法定人数细则及通知放弃
theorem change (notice report : Nat) (h : 7 ≤ notice) (k : report ≤ 6) :
    report < notice ∧ 1 ≤ notice-report := by omega
--@ 36336 36339 | 在默认最低董事人数与三组分期且每组至少一人的双重要求下，仅一或两股东公司的最小人数增加 | 非公众公司、章程主动选三组、无人数覆盖，股东至少一人
theorem stagger (n : Nat) (h : 1 ≤ n) :
    (min n 3 < max 3 (min n 3)) ↔ n=1 ∨ n=2 := by omega
--@ 36338 36339 | 仅削减席位数不能提前结束现有任期，但可改变任满后无合格继任者时的留任判断 | 第三组在第三次年会届满，未辞职罢免，削减确及该席，比较同一时点无继任
theorem holdover (meeting : Nat) (qualified : Prop) :
    ((meeting < 3 ∨ ¬qualified) ∧ ¬meeting < 3) ↔ meeting ≥ 3 ∧ ¬qualified := by grind
--@ 36340 36343 | 辞职书指定将来生效，可以先填缺但尚不能就任的通知后整日期间存在条件 | 预填当日不早于通知，按严格晚于送达的整日取点，其他条件满足
theorem vacancy (sent effective : Nat) :
    (∃ x, sent < x ∧ x < effective) ↔ sent+2 ≤ effective := by
  constructor
  · rintro ⟨x,h⟩
    omega
  · intro h
    exact ⟨sent+1,by omega⟩
--@ 36337 36341 36343 | 分组选出的董事被罢免及补缺，原组赞成不多于反对却因加入外组赞成而逆转的界线 | 非累积、仅股东渠道，罢免通知及法定人数已足，补缺只比参与范围
theorem removal (yes no outside : Nat) :
    (yes ≤ no ∧ yes+outside > no) ↔ yes ≤ no ∧ no-yes < outside := by omega
--@ 36345 36312 | 股东远程参与可按近实时阅读路径测试，而董事会议仅文字不能通过同时互听条件 | 只比通讯条件，其他核验留痕授权给定，董事不同步听与不能听合并
theorem textOnly (read hear simultaneous : Prop) (k : simultaneous → hear) :
    ((read ∨ hear) ∧ ¬simultaneous ∧ ¬hear) ↔ read ∧ ¬hear := by grind
--@ 36346 36349 | 足额出席的董事会可由在场过半通过，无会行动要求一致同意，差别恰为过半但非全票 | 全员出席，无特别章程要求，书面同意手续合格
theorem directors (n yes : Nat) (h : yes ≤ n) :
    (quorum yes n ∧ yes ≠ n) ↔ n/2 < yes ∧ yes < n := by unfold quorum; omega
--@ 36347 36348 36310 | 特别董事会通知不足两日，及时提出异议却随后赞成者不能保留董事出席抗辩；股东出席规则未列相同后件 | 两种身份均出席并开场异议，无单独放弃，股东会议亦欠通知，仅比较列明条件
theorem waiver (lead : Nat) (object votesYes : Prop) :
    ((lead < 2 ∧ object) ∧ ¬(object ∧ ¬votesYes)) ↔
      lead < 2 ∧ object ∧ votesYes := by grind
--@ 36341 36349 36350 | 以在场过半代替全体现职过半会放宽任命委员会和董事会有因罢免，差异可在有法定人数时发生 | 固定董事席位满员，章程未提高，非分组选举，只比较票数
theorem creation (n present yes : Nat) (q : quorum present n)
    (h : present ≤ n) (k : yes ≤ present) :
    (quorum yes present ∧ ¬quorum yes n) ↔
      present/2 < yes ∧ yes ≤ n/2 ∧ yes < present ∧ yes ≤ n := by
  unfold quorum at *
  omega
--@ 36349 36343 | 固定席位因空缺不足法定人数，剩余董事可按全体现职多数填缺；最少赞成数与普通会议门槛严格分开 | 非分组选举，默认门槛，无另行禁止，剩余至少一人
theorem fill (n left : Nat) (h : 0 < left) (short : ¬quorum left n) :
    quorum (left/2+1) left ∧ left/2+1 ≤ left ∧ ¬quorum (left/2+1) n := by
  unfold quorum at *
  omega

end MA.Shares41
#print axioms MA.Shares41.difference
#print axioms MA.Shares41.dates
#print axioms MA.Shares41.day41
#print axioms MA.Shares41.payBeforeDeposit
#print axioms MA.Shares41.withdrawal
#print axioms MA.Shares41.beneficial
#print axioms MA.Shares41.abstain
#print axioms MA.Shares41.endToEnd
#print axioms MA.Shares41.withholding
#print axioms MA.Shares41.mailLag
#print axioms MA.Shares41.day51
#print axioms MA.Shares41.payment
#print axioms MA.Shares41.costs
#print axioms MA.Shares41.shortForm
#print axioms MA.Shares41.aggregation
#print axioms MA.Shares41.lower
#print axioms MA.Shares41.annual
#print axioms MA.Shares41.special
#print axioms MA.Shares41.demand
#print axioms MA.Shares41.defaultRecord
#print axioms MA.Shares41.adjourn
#print axioms MA.Shares41.differentVote
#print axioms MA.Shares41.consent
#print axioms MA.Shares41.objectOnly
#print axioms MA.Shares41.remote
#print axioms MA.Shares41.fraction
#print axioms MA.Shares41.redemption
#print axioms MA.Shares41.proxy
#print axioms MA.Shares41.duration
#print axioms MA.Shares41.acceptance
#print axioms MA.Shares41.groupGap
#print axioms MA.Shares41.deletion
#print axioms MA.Shares41.plurality
#print axioms MA.Shares41.standing
#print axioms MA.Shares41.waiting
#print axioms MA.Shares41.exclusion
#print axioms MA.Shares41.omitted
#print axioms MA.Shares41.committee
#print axioms MA.Shares41.discovery
#print axioms MA.Shares41.foreignScope
#print axioms MA.Shares41.benefit
#print axioms MA.Shares41.minutes
#print axioms MA.Shares41.lists
#print axioms MA.Shares41.stale
#print axioms MA.Shares41.expense
#print axioms MA.Shares41.undelivered
#print axioms MA.Shares41.annualReport
#print axioms MA.Shares41.change
#print axioms MA.Shares41.stagger
#print axioms MA.Shares41.holdover
#print axioms MA.Shares41.vacancy
#print axioms MA.Shares41.removal
#print axioms MA.Shares41.textOnly
#print axioms MA.Shares41.directors
#print axioms MA.Shares41.waiver
#print axioms MA.Shares41.creation
#print axioms MA.Shares41.fill
