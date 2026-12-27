import Std
namespace MA.HousingReg51

def majority (votes total : Nat) := votes≤total ∧ total<2*votes
def twoThirds (votes total : Nat) := votes≤total ∧ 0<total ∧ 2*total≤3*votes
def admitCity (inside applied : Bool) (votes representatives : Nat) :=
 inside=true ∧ applied=true ∧ twoThirds votes representatives
--@ 24786 24785 24774 | 协同规划目的不替代城市议会或镇民大会同意，已设规划区的属地申请还需现成员代表三分之二赞成 | 普通规划区新增成员，申请须经该地法定机关表决，旧成员全体在任，非州机关指定的其他区域
theorem laterMember (v n : Nat) :
 admitCity true true v n ↔ v≤n ∧ 0<n ∧ 2*n≤3*v := by simp [admitCity,twoThirds]
--@ 24786 24785 | 代表数为三的倍数时恰三分之二可进，增一席而票数不变即不过；无申请或界外也不过 | 票数只算既有市镇代表，无空缺或代理争议
theorem enlargement (k : Nat) (h : 0<k) :
 admitCity true true (2*k) (3*k) ∧ ¬admitCity true true (2*k) (3*k+1) ∧
 ¬admitCity false true (2*k) (3*k) ∧ ¬admitCity true false (2*k) (3*k) := by
 simp [admitCity,twoThirds];omega
def executive (assistant : Bool) (general : Nat) :=
 1≤general ∧ general≤7 ∧ (4 + (if assistant then 1 else 0) + general)%2=1
--@ 24789 24788 | 四名例行职务均在，设助理书记员时一般席只可二四六，不设则只可一三五七 | 不兼席，含每年选出的副主席，符合全体三分之二设立要求，候选人数足够
theorem committeeParity (n : Nat) :
 (executive true n ↔ n=2 ∨ n=4 ∨ n=6) ∧
 (executive false n ↔ n=1 ∨ n=3 ∨ n=5 ∨ n=7) := by
 simp [executive];omega
def functionGranted (n formation authorize reconfirm : Nat) :=
 twoThirds formation n ∧ twoThirds authorize n ∧ twoThirds reconfirm n
def endAuthority (n votes days : Nat) := majority votes n ∧ 30≤days
--@ 24789 | 十一人委员会设执行委员会和年度再授权均需八票，终止单项只需六票但需提前三十日 | 原事项已明列，年度再确认届期，未由成立票自动推授权，通知有效送达
theorem sunset :
 functionGranted 11 8 8 8 ∧ ¬functionGranted 11 8 8 7 ∧
 endAuthority 11 6 30 ∧ ¬endAuthority 11 6 29 ∧ ¬endAuthority 11 5 30 := by
 unfold functionGranted endAuthority majority twoThirds;decide
def officeSeal (properDie deemed issued designated : Bool) :=
 properDie && deemed && issued && designated
--@ 24790 24789 | 执委会有权代机构行事不当然使个人获印章授权；机构指定人员所签发文件可用符合式样印章 | 只测工作人员路径，印章为具法定文字年份圆形，是否使用由委员会认定，不推文件效力
theorem sealAuthority :
 functionGranted 12 8 8 8 ∧ officeSeal true true true false=false ∧
 officeSeal true true true true=true ∧ officeSeal true false true true=false := by
 unfold functionGranted twoThirds officeSeal;decide
def officerSeat (withinDistrict offered accepted : Bool) (residents : Nat) :=
 withinDistrict && offered && accepted && decide (residents≥500)
def assessBase (raw inmates base : Nat) (extendPrivilege : Bool) :=
 raw-inmates-(if extendPrivilege then base else 0)
--@ 24791 24796 | 驻地居民刚满五百且获邀获接受可成当然委员，分摊人口排除获赋特权驻地人口 | 占部分区界即可，驻地资格用最新联邦十年普查，本例全数驻地人口在该市，和机构内人员互不重合
theorem installation :
 officerSeat true true true 499=false ∧ officerSeat true true true 500=true ∧
 assessBase 10000 100 500 true = 9400 ∧ assessBase 10000 100 500 false = 9900 := by
 unfold assessBase officerSeat;decide
--@ 24791 24796 | 已邀未接受按发出要约或取得资格计算排除项会差整座驻地人口，不能单凭已邀计入席位 | 用两种口径解释延伸特权，只有邀约尚无接受，尚未进入年度续任，人口不重叠且无跨界
theorem offerGap (pop inmates base : Nat) (h : base+inmates ≤ pop) :
 officerSeat true true false base=false ∧
 assessBase pop inmates base false-assessBase pop inmates base true=base := by
 simp [officerSeat,assessBase];omega
--@ 24791 24789 24786 | 新增一名享有同等权利的当然委员可抬高全体授权票门槛但不自动增加市镇代表数 | 假定该当然席计入全体委员，不属市镇代表，原九市镇各一名，六票不变，席位年度续任另需过半
theorem twoBodies :
 twoThirds 6 9 ∧ ¬twoThirds 6 10 ∧ admitCity true true 6 9 ∧
 majority 6 10 ∧ ¬majority 5 10 := by unfold admitCity majority twoThirds;decide
def plan (publication hearing vote filed votes n : Nat)
 (notice content signed : Bool) :=
 notice=true ∧ content=true ∧ signed=true ∧ publication+10≤hearing ∧
 hearing≤vote ∧ vote≤filed ∧ filed≤vote+30 ∧ majority votes n
--@ 24792 | 同一地区方案或修订须先有公告及听证，再按行动日给三十日备案，不能一律从听证日倒计 | 书面通知已给各机构，报纸实质流通且要素齐，主席签署并向每一成员书记员备案，计划仅建议性，日期单位为日
theorem separateAnchors :
 plan 0 10 15 45 6 10 true true true ∧ ¬plan 1 10 15 45 6 10 true true true ∧
 ¬plan 0 10 15 46 6 10 true true true ∧ ¬plan 0 10 15 45 5 10 true true true := by
 unfold plan majority;decide
def infoDuty (request known control pertains : Bool) := request && known && control && pertains
--@ 24795 24792 | 提供辖区资料的应请求义务不因最终计划只属建议而消失，咨询裁量另存 | 资料属于被请求机关知悉和控制范围，未排除其他限制披露法
theorem requestData :
 infoDuty true true true true=true ∧ infoDuty true true false true=false ∧
 infoDuty true true true false=false ∧ infoDuty false true true true=false := by decide
def development (approved n : Nat) (eligible money : Bool) :=
 twoThirds approved n ∧ eligible=true ∧ money=true
--@ 24794 24786 | 区域经济项目修改只需该区域代表过半，不能替代规划区承担职能或增减地区的区代表三分之二票 | 九地组成规划区，其中五地属经济区，联邦指定资格与经费齐备，四票仅改经济项目
theorem subsetVote :
 majority 4 5 ∧ ¬development 4 9 true true ∧ development 6 9 true true ∧
 ¬development 6 9 true false ∧ ¬development 6 9 false true := by
 unfold development twoThirds majority;decide
def census (allAccept newer : Bool) (count estimate : Nat) :=
 if allAccept && newer then estimate else count
def proportion (share cost people district : Nat) := 0<district ∧ share*district=cost*people
--@ 24793 24796 24791 | 水资源研究区级负担依人口分摊，采用较新年估算须所有地方机关接受 | 已订研究协议并受水委指导，非首年，均为扣除后人口，另一个市镇反向变动保持总人口一万，金额可整分
theorem allAccept :
 proportion 40 100 (census false true 4000 5000) 10000 ∧
 ¬proportion 50 100 (census false true 4000 5000) 10000 ∧
 proportion 50 100 (census true true 4000 5000) 10000 ∧
 proportion 40 100 (census true false 4000 5000) 10000 := by
 unfold proportion census;decide
def note (amount receipts months : Nat) (signed certain rollover : Bool) :=
 amount≤receipts ∧ months≤12 ∧ signed=true ∧ certain=true ∧ rollover=false
--@ 24796 24797 | 可收取外部赠与不将赠与并入收入预借上限，满一年可、十三个月不可 | 经委员会过半，限当年成员市镇应收款，财务签发、主席当书记员面会签核准、书记员正面认证，无第四十四章例外
theorem revenueLoan :
 note 100 100 12 true true false ∧ ¬note (100+10) 100 12 true true false ∧
 ¬note 100 100 13 true true false ∧ ¬note 100 100 6 true false false ∧
 ¬note 100 100 6 true true true := by unfold note;decide


def designated (exactArea commerce exercised : Bool) := exactArea && commerce && exercised
def placement (formed inside approved needConsent : Bool) :=
 formed && inside && (!needConsent || approved)
--@ 24798 24764 24785 | 东南特别区指定后全域成员规则与另需逐地同意读法仅在依法指定、界内、当地未同意时分歧 | 指定范围含原区及明列四镇，联邦商务部长已认定资格，专法优先或一般同意前置未决，不预设未经同意也可有效指定
theorem consentDifference (exactArea commerce exercised inside approved : Bool) :
 let formed := designated exactArea commerce exercised
 (placement formed inside approved false && !placement formed inside approved true) =
 (formed && inside && !approved) := by
 cases inside <;> cases approved <;> simp [placement]
def withdraw (years votes n : Nat) (yearEnd : Bool) := years≥5 ∧ twoThirds votes n ∧ yearEnd=true
--@ 24764 24786 | 城市加入普通区和退出特别区的三分之二票分母不同；退出还须连续五个历年，表决当年末生效 | 城市路径，已满年按法定历年，普通区六名代表、特别区成员市九名议员；不推及镇
theorem exitVote :
 admitCity true true 4 6 ∧ ¬withdraw 5 4 9 true ∧ ¬withdraw 4 6 9 true ∧
 ¬withdraw 5 6 9 false ∧ withdraw 5 6 9 true := by
 unfold admitCity withdraw twoThirds;decide
def interim (designatedDay electionDay : Nat) :=
 designatedDay ≤ 20 ∧ designatedDay ≤ electionDay ∧ electionDay ≤ 35
def successor (overlap old designatedDay voteDay : Nat) (certified : Bool) :=
 majority overlap old ∧ interim designatedDay voteDay ∧ certified=true
--@ 24765 24769 | 过半原市镇纳入与过渡程序需并审，第二十日提名至选举只余十五日 | 从同一通知起算，要求按序，证书包括向州秘书通报等步骤；六月例行选举与首次选举如何衔接另核
theorem transition :
 ¬successor 5 10 20 35 true ∧ successor 6 10 20 35 true ∧
 ¬successor 6 10 20 36 true ∧ ¬successor 6 10 21 32 true ∧ ¬successor 6 10 1 2 false := by
 unfold successor interim majority;decide
def dateCovered (month : Nat) := (decide (month≤3),decide (6≤month))
--@ 24765 24766 24769 | 过渡任期至下一三月三十一日，普通年度任期六月开始，中间四五月无上述日期明文覆盖 | 只测同年任期条文本身。官员留任至继任者合格不推为全体委员留任，五月认证不等于提前到任
theorem termGap (m : Nat) :
 dateCovered m = (false,false) ↔ m=4 ∨ m=5 := by simp [dateCovered];omega
def commissionSize (members added : Nat) := 2*members+added
def rightSize (added : Nat) (purpose : Bool) := added≤6 ∧ (added>0 → purpose=true)
--@ 24766 24768 | 为低收入及少数群体增六席时，满员过半门槛提高三票，七席已不受增额权限支持 | 每市镇各两不同代表，全体委员作多数分母，测试计划采纳，不把咨询委员会算入
theorem extraVotes (n : Nat) (h : n>0) :
 rightSize 6 true ∧ ¬rightSize 7 true ∧ majority (n+1) (commissionSize n 0) ∧
 ¬majority (n+3) (commissionSize n 6) ∧ majority (n+4) (commissionSize n 6) := by
 simp [rightSize,majority,commissionSize];omega
def advisoryRemoval (absence votes : Nat) (regular : Bool) :=
 absence≥3 ∧ majority votes 21 ∧ regular=true
--@ 24767 | 顾问席首批一年二年三年各七席，每组州方三席、委员会四席；连续三次缺席仍需例会多数决定 | 满二十一名且全票在分母，州方任命已获州长同意，非自动免职，继任填余期
theorem advisorySeats :
 3*3+4*3=21 ∧ 3+4=7 ∧ ¬advisoryRemoval 2 11 true ∧
 ¬advisoryRemoval 3 10 true ∧ advisoryRemoval 3 11 true ∧ ¬advisoryRemoval 3 11 false := by
 unfold advisoryRemoval majority;decide
def outside (inside additional : Nat) := 3*additional≤2*inside+2
--@ 24769 | 常设及特别委员会可增外部委员上限按内部人数三分之二向上取整，相当于允许不超过二的交叉乘积余量 | 未把后段任何委员会可增人的一般授权视作取消特别上限；不直接套入技术顾问委员会
theorem ceilingOutsiders (members guests : Nat) :
 outside members guests ↔ guests ≤ (2*members+2)/3 := by unfold outside;omega
--@ 24769 | 四名内部委员可增三名外部，五名内部可增四名，不能以增员后总人数作基数 | 只论数量，任命仍有裁量
theorem roster : outside 4 3 ∧ ¬outside 4 4 ∧ outside 5 4 ∧ ¬outside 5 5 := by
 unfold outside;decide
def assistantSigns (chair approval treasurer assistant absent : Bool) :=
 chair && approval && (treasurer || (assistant && absent))
--@ 24769 24771 | 合同需委员会认可及主席和财务负责人签字，助理代行能力取决于财务负责人缺席 | 助理已选任且将财务全部权能解释为含签约；特别指定签字是否不可替代仍留读法
theorem absentOfficer :
 assistantSigns true true false true false=false ∧ assistantSigns true true false true true=true ∧
 assistantSigns false true true false false=false ∧ assistantSigns true false true false false=false := by decide
def staff (metro director commission committee : Bool) := director && (if metro then committee else commission)
--@ 24770 24783 | 执行主任聘用临时人员时，东南区普通委员会和都会区执行委员会的批准路径不同 | 都会区限技术合格员工，非外聘顾问，工资另核；非由两区互相批准
theorem staffAuthorization :
 staff false true true false=true ∧ staff true true true false=false ∧
 staff false true false true=false ∧ staff true true false true=true := by decide
def initialAssessment (current unmet oldCash : Nat) := current + unmet - oldCash
def annualCap (people : Nat) := max (30*people) 5000000
--@ 24772 | 初次只补本年度前身未有其他资金的开支并先减其未花用市镇款，不应再算已获来源部分 | 证书发出后五十天内作初次估算、收到认证后三十日付款，例按同一金额单位
theorem carryover (present unpaid balance : Nat) (h : balance ≤ present+unpaid) :
 initialAssessment present unpaid balance + balance = present + unpaid := by
 unfold initialAssessment;omega
--@ 24772 | 年度估算上界为每人三十分或五万美元较大值，扣机构人口后在十六万六千六百六十七人首次超过固定额 | 以美分计，采用最近全国十年人口普查，十月估计下一财年
theorem capBoundary (pop : Nat) :
 (annualCap pop>5000000 ↔ pop≥166667) ∧ annualCap 166666=5000000 ∧ annualCap 166667=5000010 := by
 unfold annualCap;omega
def dueNext (population certified : Nat) := certified-20*population
--@ 24772 | 先定税再收到副本按每人二十分暂列，下次补正差额而非再列全额 | 同一市镇和同一普查口径，法条只明定不足部分补列，不推超额必退
theorem shortfall (pop assessed : Nat) :
 20*pop+dueNext pop assessed = max (20*pop) assessed := by unfold dueNext;omega
def metro (consent urban adjacent related : Bool) (n yes : Nat) :=
 consent=true ∧ urban=true ∧ adjacent=true ∧ related=true ∧ majority yes n
--@ 24781 24785 24786 | 都会区新市镇须法定申请及正在城市化、毗邻和规划问题联系；都会委员会多数票和一般规划区代表三分之二不同 | 两个独立入区假例，六十名表决委员或代表，无弃权，未按底本空缺列名推断创设成员
theorem metropolitanEntry :
 metro true true true true 60 31 ∧ ¬admitCity true true 31 60 ∧
 ¬metro true true false true 60 60 ∧ ¬metro false true true true 60 60 := by
 unfold metro admitCity majority twoThirds;decide
def council (municipal : Nat) := municipal+21+12
def executiveMetro (presidentCurrentMember : Bool) :=
 4+5+5+5+5+(if presidentCurrentMember then 1 else 0)
--@ 24779 24780 24783 | 都会区每地一席、州长二十一席及十二个当然席，执行委员会通常二十四席，上任会长仍为委员则另增一席 | 按条文名额互不兼任，候补不另加席，四项职务均由理事会成员担任，城市代表中含波士顿
theorem coterminous (municipal : Nat) :
 council municipal - municipal=33 ∧ executiveMetro true=25 ∧ executiveMetro false=24 := by
 simp [council,executiveMetro];omega
def exchange (need known control : Bool) := need && known && control
def authoritySpend (exchangeDue violates : Bool) := exchangeDue && !violates
--@ 24773 24782 24795 | 双向资料交换的条件与应请求提供有别，都会区公法人不得被要求为交换而违反信托限制支出 | 相同必要资料，地区相关，在知悉控制之内，公法人可免费提供时不由支出限制免全部交换
theorem informationPaths :
 exchange true true true=true ∧ infoDuty false true true true=false ∧
 authoritySpend (exchange true true true) true=false ∧ authoritySpend true false=true := by decide
def raiseAssessment (previous current cap people votes presentVoting : Nat) (fy2015 properlyCalled : Bool) :=
 current ≤ cap*people ∧ (fy2015=true → current≤50*people) ∧
 (previous<current → properlyCalled=true ∧ twoThirds votes presentVoting)
--@ 24784 24779 | 年度调升仅以到会并投票的市镇代表作分母，州长和当然席不得补票，五十分上限有二〇一五财年限定 | 金额为分，人口剔除机构收容者，会议为此依法召集，按每地总额比较，未认定后来年度无其他限制
theorem specialVoters :
 raiseAssessment 5000 5100 60 100 6 9 false true ∧
 ¬raiseAssessment 5000 5100 60 100 6 9 true true ∧
 ¬raiseAssessment 5000 5100 60 100 5 9 false true ∧
 raiseAssessment 5000 5000 60 100 0 0 true false := by
 simp [raiseAssessment,twoThirds]
--@ 24768 24780 24797 | 都会理事会承接第十四条权责，预借收入债仍须委员会按第八条表决，不能直接用执行委员会小组票替代 | 仅测试明示转引的多数和本年应收款上限，书记员与出纳签署在不同组织中的对应关系另核
theorem debtCrossReference :
 majority 13 24 ∧ ¬majority 13 (council 30) ∧ majority 32 (council 30) ∧
 note 500 500 12 true true false := by unfold majority council note;decide
def assistance (member requested : Bool) (_received : Bool) := member && requested
--@ 24787 24774 | 区内成员请求才触发所列技术协助，即便未实际领取也不构成第四十三D章参与的本条障碍 | 以加速许可及场址申请事项为例，其余独立资格另审，不把共同规划目的当强制收受条件
theorem noPrerequisite :
 assistance true true false=true ∧ assistance true false false=false ∧
 assistance false true true=false ∧ assistance true true true=true := by decide


def byRight (residentPrimary compatible otherUse : Bool) :=
 residentPrimary && (!otherUse || compatible)
def extensionSite (eligible adjacent served safe : Bool) :=
 eligible || (adjacent && served && safe)
def branches (votesA sizeA votesB sizeB : Nat) :=
 majority votesA sizeA ∧ majority votesB sizeB
--@ 24972 24978 24979 | 混用发展目标不免相邻扩展区既有设施与安全步行条件，也不能把纯商业取代依权住宅 | 相邻区自身不独立适格，设施含基础设施和公用服务，安全通向至少一个频用目的地，按整区主导用途
theorem extensionOnly :
 extensionSite false true true false=false ∧ extensionSite false true true true=true ∧
 byRight false true true=false ∧ byRight true true true=true := by decide
--@ 24979 | 两院城市逐院全体简单多数必过合并多数，合并多数却会漏掉一院平票 | 全体席位分母，普通采纳，未延及修法撤法程序
theorem branchesNotPooled (a m b n : Nat) (h : branches a m b n) :
 majority (a+b) (m+n) ∧ majority (5+2) (6+4) ∧ ¬branches 5 6 2 4 := by
 unfold branches majority at *;omega
def transitPath (accessHalf comparable adjacentExtension : Bool) (feet : Nat) :=
 accessHalf && (!adjacentExtension || (comparable && decide (4*feet ≤ 3*5280)))
--@ 24978 24979 15729 | 轨道半英里步行基本条件满足时，可比步行的额外连续区到站台入口四分之三英里含等号 | 只测59.04(1)(a)1.b智能增长附加范围，本身不能走普通相邻路径，额外区域连续，长度英尺
theorem transitEdge :
 transitPath true true true 3960=true ∧ transitPath true true true 3961=false ∧
 transitPath false true true 3000=false ∧ transitPath true false true 3960=false := by decide
def developable (feasible already designated unsuitable underused : Bool) (squareFeet : Nat) :=
 feasible && (!already || underused) && !designated && !(unsuitable && decide (21780<squareFeet))
--@ 24978 24982 | 已开发中可再利用部分与指定永久开放空间分开，半英亩不触发超面积排除 | 最终可行性独立判断，测试连续不适区法定面积条件本身，不能由恰半英亩推出可开发
theorem halfAcre :
 developable true false false true false 21780=true ∧
 developable true false false true false 21781=false ∧
 developable false false false true false 21780=false ∧
 developable true true false false true 1000=true ∧
 developable true false true false false 1000=false := by decide
def openSpace (before acres : Nat) :=
 if before<50 then 10*acres≤before else 5*acres≤before
def residentialMinimum (units net rate : Nat) := net*rate ≤ units
--@ 24978 24982 | 指定永久开放地上限随指定前面积满五十英亩而跃升，反使扣除后多户容量下界下降 | 单一用地、未减密，四十九和五十英亩分别留四、十，单位面积二十套，整英亩例
theorem areaJump :
 openSpace 49 4 ∧ ¬openSpace 49 5 ∧ openSpace 50 10 ∧
 ¬residentialMinimum 800 (49-4) 20 ∧ residentialMinimum 800 (50-10) 20 := by
 unfold openSpace residentialMinimum;decide
def districtAreas (total prior proposed : Nat) (singleWaiver jointWaiver : Bool) :=
 (100*proposed≤15*total ∨ singleWaiver=true) ∧
 (100*(prior+proposed)≤25*total ∨ jointWaiver=true)
--@ 24982 | 单区百分之十五和累计百分之二十五需独立审批，超过其一不当然排除另一 | 以第六条明文分别准许扩大，主管部门已作所需目的认定，无边界重叠，累计项与旧规文字另核
theorem combinedArea :
 districtAreas 100 10 15 false false ∧ ¬districtAreas 100 11 15 true false ∧
 districtAreas 100 11 15 false true ∧ ¬districtAreas 100 0 16 false true := by
 unfold districtAreas;decide
def sufficientAcre (multi duplex single : Nat) :=
 20≤multi ∧ 12≤duplex ∧ 8≤single
def mixedCount (base pct units : Nat) :=
 51≤pct ∧ pct≤100 ∧ units=(base*pct+99)/100
--@ 24982 24978 | 三个住宅类别分地块测密度不能只看总和；混合用途规章计算示例四十套乘百分之五十一进为二十一 | 各一英亩的独立子区；另测两英亩混用项目，补证取规章原件59.04(1)(d)1，不将其归入底本误标的定义
theorem aboveAverage :
 sufficientAcre 20 12 8 ∧ ¬sufficientAcre 19 13 8 ∧
 mixedCount 40 51 21 ∧ ¬mixedCount 40 51 20 ∧ mixedCount 40 60 24 := by
 unfold sufficientAcre mixedCount;decide
def affordable (income ami years : Nat) (occupied cost restriction : Bool) :=
 5*income≤4*ami ∧ years≥30 ∧ occupied=true ∧ cost=true ∧ restriction=true
--@ 24978 24982 | 年收入中位数八成及三十年均含等号，低收入或单有租金低廉均不能代替限制和入住 | 按HUD地区口径，法定住房限制有效，无更低地方收入上限，公平住房等另审
theorem affordability :
 affordable 80 100 30 true true true ∧ ¬affordable 81 100 30 true true true ∧
 ¬affordable 79 100 29 true true true ∧ ¬affordable 70 100 35 false true true := by
 unfold affordable;decide
def shareProject (units qualifying : Nat) (special : Bool) :=
 qualifying≤units ∧ (units>12 → units≤5*qualifying) ∧
 (special=true → units≤4*qualifying)
def shareDistrict (built qualifying : Nat) := qualifying≤built ∧ built≤5*qualifying
--@ 24982 | 两个独立十二套普通项目均不触发单项五分之一要求，合区仍至少五套 | 不规避分割、仅两项目均已建成，按比例精确不舍入，其他项目无可借名额
theorem pooledFloor (a b : Nat) (ha : a≤12) (hb : b≤12) :
 shareProject 12 a false ∧ shareProject 12 b false ∧
 (shareDistrict 24 (a+b) ↔ 5≤a+b) := by simp [shareProject,shareDistrict,ha,hb];omega
--@ 24982 | 合区恰达五分之一不补十三套项目的单独不足，特殊用途十二套亦须四分之一 | 两个普通项目十三与十二，前者两套、后者三套；另例为申请人选择的合格专门项目，非强制年龄限制
theorem sharesApart :
 shareDistrict (13+12) (2+3) ∧ ¬shareProject 13 2 false ∧ shareProject 13 3 false ∧
 ¬shareProject 12 2 true ∧ shareProject 12 3 true := by unfold shareProject shareDistrict;decide
--@ 24982 | 每个大项目均达标时合并仍达标，加入一个无保障小项目即可能失守 | 普通住宅、实际建成，分项均超过十二套，示例十五加一
theorem pooledSuffices (x y a b : Nat) (hx : x>12) (hy : y>12)
 (h : shareProject x a false) (k : shareProject y b false) :
 shareDistrict (x+y) (a+b) ∧ shareProject 15 3 false ∧ shareProject 1 0 false ∧ ¬shareDistrict 16 3 := by
 simp [shareProject,shareDistrict,hx,hy] at *;omega
def standard (appearance consistent cost harm : Bool) := appearance && consistent && !cost && !harm
def deny (inconsistent omissions adverse failed : Bool) := inconsistent || omissions || (adverse && failed)
--@ 24973 24974 | 即使形态协调，不合理成本或损害经济可行性均足以阻却设计标准；项目拒绝门槛另算 | 主管部门可拒资格认定，不当然拒单项目。规章原件59.04(1)(f)的显著不利与州法非通常不利仅作假定分叉
theorem projectGrounds :
 standard true true true false=false ∧ standard true true false true=false ∧
 deny false false false true=false ∧ deny false false true true=true ∧
 deny false false true false=false := by decide
--@ 24973 24974 | 只把显著但未达非常的不利列为充分拒批事由会新增一支，恰限无法适当缓解且其他拒批理由均无 | 令非常必属显著，严重度是外部事实，比较仅用规章PDF对应词，无法减缓针对附近财产
theorem adjectiveGap (noncompliance papers significant extraordinary unmitigable : Bool)
 (h : extraordinary=true → significant=true) :
 (deny noncompliance papers significant unmitigable &&
  !deny noncompliance papers extraordinary unmitigable) =
 (!noncompliance && !papers && significant && !extraordinary && unmitigable) := by
 cases noncompliance <;> cases papers <;> cases significant <;> cases extraordinary <;> simp_all [deny]


def withPlan (old plan summary explained projected : Bool) :=
 projected && (if old then plan && explained else summary)
--@ 24981 24984 15728 | 已有一个住房计划时提交摘要不能顶替该计划及目标关系说明，无旧计划者仍须预计新增套数 | 仅有一种已完成已采纳计划或两种均无，和资格信同期递交，其他图件齐备，按法条合读
theorem noSubstitution :
 withPlan true false true true true=false ∧ withPlan true true false false true=false ∧
 withPlan true true false true true=true ∧ withPlan false false true false false=false ∧
 withPlan false false true false true=true := by decide
def eligibleDay (complete approvable : Bool) (wait reviewed : Nat) :=
 complete=true ∧ approvable=true ∧ reviewed+60<wait
--@ 24978 24980 15730 | 自收件起六十日与完整性审查结束后六十日两种默示批准测试的分歧区恰在前钟已满后钟未满 | 月末收到时客观完整可批，整个观察期无动作，日初观察，未书面延长，审查另占r日
theorem contestedClock (d r : Nat) (c a : Bool) :
 (eligibleDay c a d 0 ∧ ¬eligibleDay c a d r) ↔
 c=true ∧ a=true ∧ 60<d ∧ d≤r+60 := by
 cases c <;> cases a <;> simp [eligibleDay] <;> omega
--@ 24980 15730 | 完整性用满三十日则第六十一至九十日发生分歧，只有资料完整而实质不可批的情形两种都不产生批准 | 把文义上收件认定同一天，若以完整性期满才为受理或按法规限缩则分叉可能消失
theorem sixtyNinety :
 eligibleDay true true 61 0 ∧ ¬eligibleDay true true 61 30 ∧
 ¬eligibleDay true true 90 30 ∧ eligibleDay true true 91 30 ∧
 ¬eligibleDay true false 91 0 := by unfold eligibleDay;decide
def adopted (years : Nat) (conditions : Bool) := years≤3 ∧ conditions=true
def preliminaryRequest (priorYears : Nat) (approved uncured : Bool) :=
 priorYears≤3 ∧ approved=true ∧ uncured=false
--@ 15729 15730 24980 | 减密或面积特别许可至申请的三年，与资格信至地方表决的三年须各自满足，不能把六年作为统一上限 | 分别按周年比较，预批在前且未失效，资格附条件均改妥，不涉及单独现有区
theorem separateYears :
 preliminaryRequest 3 true false ∧ adopted 3 true ∧
 ¬preliminaryRequest 4 true false ∧ adopted 2 true ∧
 ¬preliminaryRequest 1 true true ∧ ¬adopted 2 false := by
 unfold preliminaryRequest adopted;decide
def finalLetter (request received issue : Nat) :=
 request≤60 ∧ request≤received ∧ received≤issue ∧ issue≤received+21
--@ 15730 24980 | 已有最终默示批准后，六十日内书面请求出信，二十一日从部门收件另算 | 不自动把初步默示当作最终批准，例按提出即收件，条件不外推至最终批准争议
theorem requestForLetter :
 finalLetter 60 60 81 ∧ ¬finalLetter 61 61 62 ∧ ¬finalLetter 60 60 82 := by
 unfold finalLetter;decide
def smallChange (area count historic goals feasibility : Bool) :=
 !area && !count && !historic && !goals && !feasibility
def presumptions (day : Nat) (minor covered complete priorDenialIsResponse : Bool) :=
 (minor && decide (day>30),covered && complete && !(minor && priorDenialIsResponse) && decide (day>60))
--@ 24982 15730 | 非实质变更三十日默示拒绝与影响已批区的修法六十日默示批准要并现，须同一案双重落入且不把拟制拒绝当作答复 | 仅考察月末收件、完整且持续无实际答复、无延长，日初观察，未从拟制批准推断书面生效
theorem oppositeDefaults (d : Nat) (m c k r : Bool) :
 presumptions d m c k r = (true,true) ↔
 m=true ∧ c=true ∧ k=true ∧ r=false ∧ d>60 := by
 simp [presumptions]
 cases m <;> cases c <;> cases k <;> cases r <;> simp_all <;> omega
--@ 15730 24982 | 只作无数量面积影响的文字修改可构造双适用假例，若将三十日拟制拒绝认作答复则消除 | 市镇书面证明全部负面条件，假设确为影响批准区的条例修订而非单纯设计指引，是否双适用待核
theorem separateRequests :
 smallChange false false false false false=true ∧ smallChange true false false false false=false ∧
 presumptions 31 true true true false=(true,false) ∧
 presumptions 61 true true true false=(true,true) ∧
 presumptions 61 true true true true=(true,false) ∧
 presumptions 61 true false true false=(true,false) := by decide
def directorWaiver (written necessaryByLaw purpose publicInterest granted : Bool) :=
 written && !necessaryByLaw && purpose && publicInterest && granted
--@ 15733 24972 24982 | 满足公共利益与增长目标也不能用一般豁免免掉法条必需的书面同意 | 书面申请和书面决定，目的含公平可预测及住房供给。法中另列的特定批准不等同一般豁免
theorem protectedConditions :
 directorWaiver true true true true true=false ∧ directorWaiver true false true true false=false ∧
 directorWaiver true false true true true=true := by decide
def annual (approvedAtJune appliedFY laterYear : Bool) :=
 (approvedAtJune || appliedFY,approvedAtJune && laterYear)
--@ 15732 24983 | 上财年仅申请者也触发七月底更新，不因此触发下一年十月合规证 | 第二项只测法条在批准年份之后且区仍有效之条件，假设无六月后新批，认证实体条件另审
theorem reportNotCertificate :
 annual false true false=(true,false) ∧ annual true true false=(true,false) ∧
 annual true false true=(true,true) := by decide
def remedy (days : Nat) (cured begun diligent : Bool) :=
 days≤60 ∧ (cured=true ∨ (begun=true ∧ diligent=true))
def revocation (hearing material imposed zoning : Bool) :=
 (hearing && material && imposed,zoning)
--@ 15732 24983 | 不合规信后六十日及时证明已开始并勤勉补救仍可补正，听证认定后撤证本身不令条例失效 | 主管部门对证明满意及合理完工期是前提，法条与规章听证先后关系另审
theorem noAutomaticRepeal :
 remedy 60 false true true ∧ ¬remedy 61 true false false ∧
 ¬remedy 60 false true false ∧ revocation true true true true=(true,true) := by
 unfold remedy revocation;decide
def statusReport (novDay : Nat) (publiclyAvailable prior forecastCurrent forecastNext : Bool) :=
 novDay≤15 ∧ publiclyAvailable=true ∧ prior=true ∧ forecastCurrent=true ∧ forecastNext=true
def schoolReport (municipal eligible reimbursement total perPupil : Bool) :=
 municipal && eligible && reimbursement && total && perPupil
--@ 24975 15732 24989 | 十一月十五日前增长区报告的两期预测与学费补偿报告的每生额各自必需 | 固定十一月及分别履行的年度报告，学费报告还含地方数、分区数和学生分布，未向后者移用截止日
theorem twoReports :
 statusReport 15 true true true true ∧ ¬statusReport 16 true true true true ∧
 ¬statusReport 15 true true true false ∧ schoolReport true true true true false=false ∧
 schoolReport true true true true true=true := by unfold statusReport schoolReport;decide


def incentive (units : Nat) :=
 if units≤20 then 10000 else if units≤100 then 75000 else if units≤200 then 200000
 else if units≤500 then 350000 else 600000
def refund (paid built live substitute : Nat) := paid - incentive (built+live+substitute)
--@ 24985 24977 15731 | 四个阶梯的单套降档返还金额分别为六万五、十二万五、十五万和二十五万美元 | 普通区已全额收款，无追加替代；有效预计数为正且规章激励套数和法条口径一致
theorem fourDrops :
 refund (incentive 21) 0 20 0=65000 ∧ refund (incentive 101) 0 100 0=125000 ∧
 refund (incentive 201) 0 200 0=150000 ∧ refund (incentive 501) 0 500 0=250000 := by decide
--@ 24985 24977 | 跨区替代单位获准计入只会降低或维持应退超额，不会变成负返还 | 另区已采纳、符合资格、未领款，确能替代本次损失且部门已选择计入，余额非零
theorem substituteMonotone (paid built live sub : Nat) :
 refund paid built live sub ≤ refund paid built live 0 := by
 unfold refund incentive
 repeat' first | omega | split
--@ 24977 24985 15730 15731 | 缩小区界的已建数与仍可开发数分别列出，一套获准替代恰能避免一次降档 | 机关已受理，变更无其他内容。以第二十套已建加八十仍可开发为例，确认结清和实际支付分开
theorem replacementEffect :
 refund 200000 20 80 0=125000 ∧ refund 200000 20 80 1=0 ∧
 refund 200000 20 79 1=125000 := by decide
def amendmentGate (written certified : Bool) (owed paid : Nat) :=
 (written && decide (owed≤paid),written && certified && decide (owed≤paid))
--@ 24982 24977 15730 | 已于书面批准后六十日内付足不当然满足规章额外的书面确认步骤 | 仅缩区导致激励套数下降的特别路径，已提前六十日通知并完成附条件批准等其他手续，第一项仅看州法明列两项
theorem proofOfPayment :
 amendmentGate true false 125000 125000=(true,false) ∧
 amendmentGate true true 125000 124999=(false,false) ∧
 amendmentGate false true 0 0=(false,false) ∧ amendmentGate true true 0 0=(true,true) := by decide
def recovery (project infrastructure revokedForDelay : Bool) :=
 (!project, !project && !infrastructure && revokedForDelay)
--@ 24977 15731 15732 | 无核准项目开工时，州法全退测试与规章迟延撤证退款测试异判恰因仅基础设施开工或尚无相应撤证 | 激励款支付满三年无延长期，项目与基础设施区分，二者均须合规开工，州法项目是否包容基础设施另核
theorem repaymentGap (project infrastructure revocationForDelay : Bool) :
 (recovery project infrastructure revocationForDelay=(true,false)) ↔
 project=false ∧ (infrastructure=true ∨ revocationForDelay=false) := by
 cases project <;> cases infrastructure <;> cases revocationForDelay <;> decide
def available (existing : Bool) (n units : Nat) :=
 (if existing then 0 else incentive n,3000*units)
--@ 24976 24985 15728 24978 | 既存分区改获批准可获合格新增套奖金却不另发分区激励款 | 按相应程序均已正式批准，奖金单位已新建且取得许可、提交证明、无暂停，排除底层本可建单位
theorem existingDistrict :
 available true 101 4=(0,12000) ∧ available false 101 4=(200000,12000) := by decide
def evidence56 (eligibleOrganization fundable control allFindings : Bool) (elapsed : Nat) :=
 eligibleOrganization && fundable && control && allFindings && decide (30≤elapsed)
def subsequent (changed board appealCommittee : Bool) :=
 changed && (board || appealCommittee)
--@ 15695 | 资格初认须等足书面通知启动的三十日，土地控制与可获补助不能互代；重开仅限影响前提的重大变化 | 合格申请人三类之一，全部发现含踏勘书面意见，已于第三十日结束才签发，重启由地方委员会负证或申诉中由专委会提出
theorem subsidyEvidence :
 evidence56 true true true true 29=false ∧ evidence56 true true false true 30=false ∧
 evidence56 true true true true 30=true ∧ subsequent false true true=false ∧
 subsequent true false true=true := by decide
def crossCredit (applied issued : Nat) (existing : Bool) := applied<issued ∧ existing=false
--@ 15695 24982 | 另一章项目资格信日期能影响地区整体百分之二十计算，发信与申报同日不自动落入在后支 | 时间单位足以区分先后，项目在区内，外部原件59.04(1)(e)1，既有分区单元例外，非把全部项目住房推为保障住房
theorem letterTiming :
 ¬crossCredit 30 30 false ∧ crossCredit 30 31 false ∧ ¬crossCredit 30 31 true ∧
 evidence56 true true true true 30=true := by unfold crossCredit evidence56;decide
def bonusUnits (allHomes existing : Nat) (permit40B : Bool) :=
 if permit40B then 0 else allHomes-existing
--@ 25039 15819 15822 24985 | 按每栋首套住宅和按净新增奖金单位两种读法金额恰差原本可建套数乘三千美元 | 40Y第六条仅转引40R激励表，非重复领款。假设同地块均已建、无40B许可、其他条件全满足且既有容量不超过实建
theorem bonusShortfall (built old : Nat) (h : old≤built) :
 3000*built - 3000*bonusUnits built old false = 3000*old := by
 simp [bonusUnits];omega
--@ 15819 15822 15695 | 综合许可途径即使有资格信也不算首套分区激励或生产奖金单位 | 已实际按40B提出或开发，单有资格信未提出不能凭此排除，另一例同地块普通途径
theorem noDoubleCount :
 evidence56 true true true true 32=true ∧ bonusUnits 15 3 true=0 ∧
 bonusUnits 15 3 false=12 := by decide
--@ 24985 25039 15822 | 近邻两区同批获准，主管机关选合并发款可能增加也可能减少合计激励 | 各区激励套数独立且合并时直接相加，均满足条件和拨款，不计生产奖金
theorem groupedPrice :
 incentive (10+10) < incentive 10 + incentive 10 ∧
 incentive (10+11) > incentive 10 + incentive 11 ∧
 incentive (51+51)>incentive 51+incentive 51 := by decide
--@ 24985 25039 15822 | 两区均一至二十套时，合并激励超过分开领取恰在总数大于二十 | 同批近邻、机关自由裁量，具体可批容量外定
theorem groupingCut (a b : Nat) (ha : 0<a ∧ a≤20) (hb : 0<b ∧ b≤20) :
 incentive (a+b) > incentive a + incentive b ↔ 20<a+b := by
 simp [incentive,ha.2,hb.2];repeat' first | omega | split

def modest (single accessory : Bool) (heated : Nat) :=
 single && !accessory && decide (heated ≤ 1850)
def extraDwelling (locallyPermitted sameLot : Bool) (heated gross : Nat) :=
 (locallyPermitted && sameLot && decide (gross≤600),locallyPermitted && sameLot && decide (heated≤600))
--@ 25034 25036 15818 15819 | 主要住宅暖居面积一千八百五十平方英尺可达上限，附属单元总面积与暖居面积读法可在六百处异判 | 单一家庭且其他形态条件符合，附属同地块且地方准许，州法面积未明写暖居，第一支假定用总面积
theorem measuredSpace :
 modest true false 1850=true ∧ modest true false 1851=false ∧
 modest true true 600=false ∧ extraDwelling true true 600 601=(false,true) ∧
 extraDwelling true false 600 600=(false,false) ∧ extraDwelling true true 600 600=(true,true) := by decide
def densityPair (usable saved capacity : Nat) :=
 (decide (4*usable≤capacity),decide (4*(usable+saved)≤capacity))
--@ 25034 25036 25037 15818 15820 | 已指定排除与个案保留计入两种分母异判，当且仅当容量落在两个四倍数之间 | 面积整英亩，其余排除先扣，须先判是否属同一空间及同一阶段。分别指定与保留可消解，无推定矛盾
theorem preservationGap (remaining saved capacity : Nat) :
 densityPair remaining saved capacity=(true,false) ↔
 4*remaining≤capacity ∧ capacity<4*remaining+4*saved := by
 simp [densityPair];omega
--@ 25034 25036 25037 | 可用九英亩另保留一英亩时三十六套只过扣除口径，四十套同时过 | 同一待核空间为可开发地且非既有永久公园，按可依权建造的容量检查
theorem parkParcel :
 densityPair 9 1 36=(true,false) ∧ densityPair 9 1 40=(true,true) ∧
 densityPair 9 0 36=(true,true) := by decide
def qualifyingY (income ami years : Nat) (occupied priced : Bool) :=
 occupied && priced && decide (10*income<11*ami ∧ 30≤years)
--@ 25036 15818 15820 | 三十年限制与收入不足中位数的百分之一百一十分别受闭界及开界约束 | 假设已有效登记限制、住房适用核准价格且实际入住，HUD同域同期，其他准入限制另核
theorem incomeThreshold :
 qualifyingY 109999 100000 30 true true=true ∧ qualifyingY 110000 100000 30 true true=false ∧
 qualifyingY 109999 100000 29 true true=false ∧ qualifyingY 109999 100000 30 false true=false := by decide
def tenth (n : Nat) := (n+9)/10
def quotaY (n : Nat) := if 12<n then tenth n else 0
--@ 25036 15820 | 独立六套加七套均未过十二套，作为一项目计入后至少两套，不得以钱抵缺 | 无附属单元，机关已行使合并裁量，不将算例视作违法规避的证据。保障套数为整数
theorem linkedDevelopments :
 quotaY 6+quotaY 7=0 ∧ quotaY (6+7)=2 ∧ quotaY 12=0 ∧ quotaY 20=2 ∧ quotaY 21=3 := by decide
--@ 25036 15820 | 两期各自做到至少一成即可满足同一项目的数量门槛，最低整数和最多多一套 | 已获准并分期开发、总量超过十二、无附属单元，只论计数，另审分布和价格
theorem phasedBounds (i j : Nat) (h : 12<i+j) :
 quotaY (i+j) ≤ tenth i+tenth j ∧ tenth i+tenth j ≤ quotaY (i+j)+1 := by
 unfold quotaY tenth
 split <;> omega
--@ 25036 15820 | 十一套加九套若只备两套保障房，整项达标却无任何分配可同时达两期底线 | 同一二十套项目，分期规则按每期所有单位计，不对不足十三套的独立项目预断
theorem phaseDeficit (first second : Nat) (h : first+second=2) :
 quotaY (11+9)≤first+second ∧ ¬(11≤10*first ∧ 9≤10*second) := by
 have k : quotaY (11+9)=2 := by decide
 omega
def threeBeds (total large : Nat) := large≤total ∧ total≤2*large
def payoutReady (allowSmaller : Bool) (planned target built actual : Nat) :=
 threeBeds planned target ∧ (allowSmaller=true → threeBeds built actual)
--@ 25036 15820 15822 | 全区计划达半与已建达半有别，允许个案低于半数时首批不足阻断分区激励，后批可补回 | 仅看分区激励这一项门槛，卧室至少三间，不计附属，排除零建造，未等同两种英文奖金名称
theorem builtMix :
 threeBeds 20 10 ∧ ¬payoutReady true 20 10 10 4 ∧ payoutReady true 20 10 12 6 ∧
 ¬payoutReady true 21 10 12 6 := by unfold payoutReady threeBeds;decide
--@ 25036 15820 | 既有三卧户不超过已建总数时，只增三卧户的最低补量为已建数减双倍三卧户数的正部 | 纯门槛，假设新增可获准、计划容量足够，其余款项条件未评
theorem makeUpMix (built large n : Nat) (h : large≤built) :
 threeBeds (built+n) (large+n) ↔ built-2*large≤n := by unfold threeBeds;omega
def allowedDistrict (area total : Nat) (granted stricter infeasible moratorium : Bool) :=
 (area*100≤15*total ∨ granted=true) ∧ ¬(stricter=true ∧ infeasible=true) ∧ moratorium=false
--@ 25036 15820 | 跨过全市百分之十五面积线的特批不能放行发证冻结，更严环境要求只有致不可行才触及该项排斥 | 同口径全区面积和，机关已依申请认定批准或不可行，未判断其他禁止条件
theorem areaAlone :
 allowedDistrict 15 100 false true false false ∧ ¬allowedDistrict 16 100 false false false false ∧
 allowedDistrict 16 100 true false false false ∧ ¬allowedDistrict 16 100 true true true false ∧
 ¬allowedDistrict 16 100 true false false true := by unfold allowedDistrict;decide
def preY (complete approvable : Bool) (day extensionDays : Nat) :=
 complete=true ∧ approvable=true ∧ 45+extensionDays<day
--@ 25035 15821 24980 | 同日收齐且可批准的两类初审若均沉默无延长，首套住房单独先过默示线的日期恰为第四十六至六十日 | 日初观察，两份分别适格申请，后者仅按四十R州法钟，非视为发出最终书面批准
theorem silentFortyFive (day : Nat) :
 preY true true day 0 ∧ ¬eligibleDay true true day 0 ↔ 46≤day ∧ day≤60 := by
 simp [preY,eligibleDay];omega
def amendmentY (advance : Nat) (written built expected : Bool) :=
 45≤advance ∧ written=true ∧ built=true ∧ expected=true
--@ 25035 15821 | 修订案表决提前四十五日书面通知还须已建与余量，双院各自过半不能用合计代替 | 地方均按普通程序、无波士顿例外、已批准的分区，上报其他材料及审批另审
theorem amendmentVotes :
 amendmentY 45 true true true ∧ ¬amendmentY 44 true true true ∧
 ¬amendmentY 45 true true false ∧ majority (8+4) (10+10) ∧ ¬branches 8 10 4 10 ∧ branches 8 10 6 10 := by
 unfold amendmentY branches majority;decide
def writtenY (request received issue : Nat) :=
 request≤30 ∧ request≤received ∧ received≤issue ∧ issue≤received+21
--@ 15821 15730 | 已发生最终默示批准，申请书面信的期限分别为三十及六十日。两支异判还须满足相同的收件及出函条件 | 不判最终默示批准本身何时成立，起点为已生效日，机关二十一日期限从实际收件算
theorem letterGap (q r i : Nat) :
 finalLetter q r i ∧ ¬writtenY q r i ↔ 30<q ∧ q≤60 ∧ q≤r ∧ r≤i ∧ i≤r+21 := by
 unfold finalLetter writtenY;omega
def siteApprovalY (due day : Nat) (action filed details : Bool) :=
 (action && filed, !action && decide (due<day),
 !action && details && decide (due<day ∧ day≤due+14))
--@ 25037 15820 | 决定和书面备案均无时可区分默示批准与十四日内书面主张，延期相应平移 | 到期日取书记员收齐后一百二十日或双方书面延长日。仅及时决定但漏备案是否等同不作为留审
theorem fileClaim :
 siteApprovalY 120 134 false false true=(false,true,true) ∧
 siteApprovalY 120 135 false false true=(false,true,false) ∧
 siteApprovalY 140 135 false false true=(false,false,false) ∧
 siteApprovalY 140 154 false false true=(false,true,true) ∧
 siteApprovalY 120 134 true true true=(true,false,false) := by decide
def peerSurplus (deposit interest cost : Nat) := deposit+interest-cost
--@ 25037 | 外聘审查结束后足额本金下应退余额比只返未用本金恰多全部利息 | 独立计息账户，仅含合理合法的同项支出，费用未超过本金
theorem interestRefund (p i c : Nat) (h : c≤p) :
 peerSurplus p i c = p-c+i := by unfold peerSurplus;omega
def annualY (approvedByJune changes pending construction conforms : Bool) (july : Nat) :=
 approvedByJune=true ∧ 1≤july ∧ july≤31 ∧ changes=true ∧ pending=true ∧
 (construction=true → conforms=true)
--@ 25038 15823 | 六月底前已准者七月末报告应述提案变更及待建，已建另述是否合规 | changes和pending指报告有无变化和提案，conforms为报告合规状态。已报有无建成及其他必填项，不代表实际合规。七月后批准的起报另审
theorem updateSummer :
 annualY true true true false false 31 ∧ annualY true true true true true 31 ∧
 ¬annualY true true true true false 31 ∧ ¬annualY true true false false false 31 ∧
 ¬annualY false true true false false 31 := by unfold annualY;decide
def yGround (municipal zoning reduced elapsedFive permitWithin : Bool) :=
 municipal || zoning || reduced || (elapsedFive && !permitWithin)
def yRevoke (ground hearing oral written : Bool) :=
 (ground && (hearing || written),ground && (hearing || oral || written))
--@ 25040 15823 | 仅口头放弃听证的差距恰在已有撤销事由且未听证、无书面放弃 | 首支按州法，次支只测试规章未明文写书面的宽读，依序从严即可调和，不推定一定撤销
theorem waiverGap (ground hearing oral written : Bool) :
 yRevoke ground hearing oral written=(false,true) ↔
 ground=true ∧ hearing=false ∧ oral=true ∧ written=false := by
 cases ground <;> cases hearing <;> cases oral <;> cases written <;> decide
def letterBlock (sent restored : Bool) := sent && !restored
--@ 25040 15823 15822 | 五周年内有首套许可排除迟延事由，但不排除缩量事由；实际不合规函暂停发款至确认补正 | 前两位为地方或分区不合规。另审撤销后退款，不由发函推定撤销或区划失效
theorem fifthYear :
 yGround false false false false false=false ∧ yGround false false false true false=true ∧
 yGround false false false true true=false ∧ yGround false false true true true=true ∧
 letterBlock true false=true ∧ letterBlock true true=false ∧ letterBlock false false=false := by decide
--@ 25041 15818 15824 25040 | 行政实施授权与一般书面豁免不能豁免州法规定的书面放弃听证 | §69.07末句交叉引至未见正文的§69.08，单测法定事项排除，不决定其他程序是否完备
theorem cannotErase (purpose relief exercised : Bool) :
 directorWaiver true true purpose relief exercised=false ∧
 (yRevoke true false true false).1=false := by simp [directorWaiver,yRevoke]
def grossArea (included excluded publicRoad includedRoad publicUse : Nat) :=
 (included+excluded+publicRoad+includedRoad+publicUse)-excluded
def gross15 (capacity gross : Nat) := 15*gross≤capacity
--@ 24752 15834 15836 15839 | 地区分母不扣公私通行权及保留公用部分，纯扣除地增加不改变总密度测试 | included为其余计入地，excluded为其余法定扣除地，publicUse为规定的公有非住宅用途，五类不重叠，面积整英亩
theorem excludedInvariant (units plots e r q u : Nat) :
 gross15 units (grossArea plots e r q u) ↔ 15*(plots+r+q+u)≤units := by
 unfold gross15 grossArea;omega
--@ 24752 15839 15836 | 四十英亩毛面积少一套不合分区密度，错误扣掉通行权则会通过；个案环境限建另看 | 总四十三英亩，已扣三英亩，另含通行权四、公有非住宅一。第二例允许六百实建五百，假定实建受湿地或化粪规范所限
theorem rightsOfWay :
 grossArea 35 3 2 2 1=40 ∧ ¬gross15 599 40 ∧ gross15 599 36 ∧
 gross15 600 40 ∧ ¬gross15 500 40 := by unfold gross15 grossArea;decide
--@ 15839 24752 | 一分区低于每英亩十五套时，另一分区可补足的充要条件是满足自身目标外填平前区缺口 | 两分区恰穷尽全区，均依权且强度合理，排除用无法落地的畸高密度规避
theorem subDistrict (a b x y : Nat) (short : x<15*a) :
 gross15 (x+y) (a+b) ↔ 15*b+(15*a-x)≤y := by unfold gross15;omega
def tableRate (area : Nat) :=
 if area≤100 then 0 else if area≤250 then 20 else if area≤400 then 40 else
 if area≤600 then 50 else if area≤800 then 75 else 90
def stationTest (area minAcres minHomes nearAcres nearHomes : Nat) :=
 tableRate area*minAcres≤100*nearAcres ∧ tableRate area*minHomes≤100*nearHomes
--@ 15841 24752 15834 | 适用文字至少一百英亩与表二正占比首次出现差一英亩，仅在一百时同时文字适用且比率为零 | 站区可开发面积整英亩，分数落在分档之间不推定取整；比例为零与一般选址建议可并存
theorem stationEdge (area : Nat) :
 100≤area ∧ tableRate area=0 ↔ area=100 := by
 unfold tableRate;repeat' first | omega | split
--@ 15841 15845 15838 | Abington表内三百零七英亩对应四成，区内至少二十英亩与四百零九套须同时在站区 | 最低五十英亩和一千零二十二套，按整数精确执行比例，未另行获混合用途抵减，不用实际总量替换最低数
theorem abington (a n : Nat) :
 stationTest 307 50 1022 a n ↔ 20≤a ∧ 409≤n := by
 simp [stationTest,tableRate];omega
--@ 15841 15845 | Acton表内二百四十六英亩对应两成，面积和容量门槛分别可单独失守 | 表列最低五十英亩和一千三百八十三套，近站地按半英里口径加总、消除重合，未认定实际建设
theorem acton :
 stationTest 246 50 1383 10 277 ∧ ¬stationTest 246 50 1383 9 277 ∧
 ¬stationTest 246 50 1383 10 276 := by unfold stationTest tableRate;decide
--@ 15841 15845 | Woburn七成五站区要求与Worcester四成要求在同一近站三十八英亩、两千套假设下异判 | 表列五十英亩，七百零二与二百九十英亩站区，两个独立反事实，非实际申请记录
theorem twoCities :
 stationTest 702 50 2631 38 2000 ∧ ¬stationTest 290 50 12642 38 2000 ∧
 stationTest 290 50 12642 20 5057 := by unfold stationTest tableRate;decide
def minimum100 (stock pct area : Nat) :=
 min (stock*25) (max (stock*pct) (1500*area))
--@ 15838 15839 15845 | 面积底线折算套数被四分之一存量上限压低的充要条件为每最低英亩对应存量不足六十套 | 容量乘百以保持精确，最低整英亩，四类比例均不超二十五，无混合用途抵减，不拟合表中未明取整
theorem capBinds (stock rate area : Nat) :
 minimum100 stock rate area<1500*area ↔ stock<60*area := by
 unfold minimum100;omega
--@ 15838 15839 24752 | 规章的一千套相邻社区示例得最低容量二百五十，并不保证另项分区毛密度合格 | 假设最低五十英亩且全部进入毛密度分母、无抵减，实际规划可容纳超过最低容量的单位。上限约束最低要求而非禁建
theorem capacityVsDensity :
 minimum100 1000 10 50=25000 ∧ ¬gross15 250 50 ∧ gross15 750 50 ∧
 minimum100 1000 10 50≤750*100 := by unfold minimum100 gross15;decide
def contiguousGate (total largest : Nat) (enough : Bool) :=
 largest≤total ∧ 2*largest≥total ∧ (total<5 → largest=total ∧ enough=true)
--@ 15838 15839 | 无最低面积的小镇四英亩仍须全相连，三加一虽过半连续也不够 | 假设容量及毛密度足且无其他分区，精确区分一般半数与不足五英亩例外，未计破碎地块面积贡献
theorem connectedSmall :
 gross15 60 4 ∧ contiguousGate 4 4 true ∧ ¬contiguousGate 4 3 true ∧
 ¬contiguousGate 4 4 false := by unfold gross15 contiguousGate;decide
def inclusion (share cap : Nat) (program study assent old25 : Bool) :=
 (share≤10 ∧ 80≤cap) ∨
 ((program=true ∨ study=true) ∧ assent=true ∧
  (share≤20 ∨ (share=25 ∧ old25=true ∧ program=true)))
--@ 15837 24752 24982 | 四十R已审保障要求可打开高于一成的酌准路径，不能被读为自动批准 | 百分数整数，program指主管机关已另案审准要求，study含独立资质、方法及开发可行证明。仅保障要求与依权标准协调性
theorem deeper :
 inclusion 10 80 false false false false ∧ ¬inclusion 10 79 false false false false ∧
 inclusion 10 79 false true true false ∧ ¬inclusion 20 80 true false false false ∧
 inclusion 20 80 true false true false := by unfold inclusion;decide
def historic25 (approved adopted : Nat) :=
 decide (approved<20220810 ∧ adopted<20220810)
--@ 15837 24982 | 同一百分之二十五要求，四十R核准与通过都在二〇二二年八月十日前才享上界例外 | 日期为有效公历年月日，适格旧区含为符合本编而扩充或修订者，保护限原有该要求，假定另获酌准
theorem grandfather :
 inclusion 25 80 true false true (historic25 20220808 20220809) ∧
 ¬inclusion 25 80 true false true (historic25 20220809 20220810) ∧
 ¬inclusion 25 80 true false true (historic25 20220810 20220809) ∧
 ¬inclusion 21 80 false true true false := by unfold inclusion historic25;decide
def familySafe (age size bedrooms bedroomSize occupants _stateSizeOnly : Bool) :=
 !age && !size && !bedrooms && !bedroomSize && !occupants
--@ 24752 15840 15836 | 州级面积或卧室数限制不改变家庭适用测试，地方限卧室数即失去明示通道 | 标志均指分区要求，年龄含要求部分受限及设最低年龄，州单项仅指另列州法上限，不据此推断全部地方规则效力
theorem children (stateOnly : Bool) :
 familySafe false false false false false stateOnly=true ∧
 familySafe false false true false false stateOnly=false ∧
 familySafe true false false false false stateOnly=false := by cases stateOnly <;> decide
def regularUse (discretion extra : Bool) (reasonablePlan : Bool) :=
 !discretion && !extra && reasonablePlan
--@ 15837 15840 24752 | 仅合理控制进出交通的场地审查可保留依权及家庭两关；另需裁量许可或强制限龄则失一关 | 已核其他尺寸和程序，extra仅含本条禁止的区别条件，场地审查权限不含实质否决
theorem reviewDistinct :
 regularUse false false true=true ∧ regularUse true false true=false ∧
 familySafe false false false false false true=true ∧ familySafe true false false false false true=false := by decide
inductive Grant where
 | enumerated | specified | other
 deriving DecidableEq
def funding (g : Grant) (failure : Bool) :=
 (g==.enumerated && failure, g==.specified, g==.other)
--@ 24752 15842 15834 | 合规失败阻却明列四项资助；列为酌情推荐考虑的基金与其他相关酌情资金须分开 | 经认定不合规，三位为法定阻却、推荐时考虑、其余可参考。四项含HousingWorks，合规不保证获款
theorem awardTest :
 funding .enumerated true=(true,false,false) ∧ funding .specified true=(false,true,false) ∧
 funding .other true=(false,false,true) ∧ funding .enumerated false=(false,false,false) := by decide
def noticeAfter (proposal enacted limit written : Bool) :=
 ((proposal || enacted || limit) && !written,enacted && !written)
--@ 15843 15842 | 已获合规决定后，影响该区的未通知提案和已生效修订都触及通知义务，仅后者明列为漏通知撤回事由 | 仅取第十节第二款乙项，其他实质改变事由排除，不推定机关实际撤回。未通知指尚无任何通知
theorem proposalGap (proposal enacted limit written : Bool) :
 noticeAfter proposal enacted limit written=(true,false) ↔
 (proposal=true ∨ limit=true) ∧ enacted=false ∧ written=false := by
 cases proposal <;> cases enacted <;> cases limit <;> cases written <;> decide
def stationChanges (otherBus silverNewFacility trigger newCategory : Bool) :=
 (!otherBus && silverNewFacility,!otherBus && trigger && newCategory)
--@ 15843 15844 15841 | 普通公交站点增减不改位置要求；银线扩容新站可变位置，另须实际变类才触发该撤回事由 | 互斥事件，银线须高运力扩容及新设施成站，trigger限开站撤站或间歇改永久定班，已合规区，非新增市镇
theorem newFacilities :
 stationChanges true false false false=(false,false) ∧
 stationChanges false true true false=(true,false) ∧
 stationChanges false true true true=(true,true) ∧
 stationChanges false false true true=(false,true) := by decide




end MA.HousingReg51
#print axioms MA.HousingReg51.laterMember
#print axioms MA.HousingReg51.enlargement
#print axioms MA.HousingReg51.committeeParity
#print axioms MA.HousingReg51.sunset
#print axioms MA.HousingReg51.sealAuthority
#print axioms MA.HousingReg51.installation
#print axioms MA.HousingReg51.offerGap
#print axioms MA.HousingReg51.twoBodies
#print axioms MA.HousingReg51.separateAnchors
#print axioms MA.HousingReg51.requestData
#print axioms MA.HousingReg51.subsetVote
#print axioms MA.HousingReg51.allAccept
#print axioms MA.HousingReg51.revenueLoan
#print axioms MA.HousingReg51.consentDifference
#print axioms MA.HousingReg51.exitVote
#print axioms MA.HousingReg51.transition
#print axioms MA.HousingReg51.termGap
#print axioms MA.HousingReg51.extraVotes
#print axioms MA.HousingReg51.advisorySeats
#print axioms MA.HousingReg51.ceilingOutsiders
#print axioms MA.HousingReg51.roster
#print axioms MA.HousingReg51.absentOfficer
#print axioms MA.HousingReg51.staffAuthorization
#print axioms MA.HousingReg51.carryover
#print axioms MA.HousingReg51.capBoundary
#print axioms MA.HousingReg51.shortfall
#print axioms MA.HousingReg51.metropolitanEntry
#print axioms MA.HousingReg51.coterminous
#print axioms MA.HousingReg51.informationPaths
#print axioms MA.HousingReg51.specialVoters
#print axioms MA.HousingReg51.debtCrossReference
#print axioms MA.HousingReg51.noPrerequisite
#print axioms MA.HousingReg51.extensionOnly
#print axioms MA.HousingReg51.branchesNotPooled
#print axioms MA.HousingReg51.transitEdge
#print axioms MA.HousingReg51.halfAcre
#print axioms MA.HousingReg51.areaJump
#print axioms MA.HousingReg51.combinedArea
#print axioms MA.HousingReg51.aboveAverage
#print axioms MA.HousingReg51.affordability
#print axioms MA.HousingReg51.pooledFloor
#print axioms MA.HousingReg51.sharesApart
#print axioms MA.HousingReg51.pooledSuffices
#print axioms MA.HousingReg51.projectGrounds
#print axioms MA.HousingReg51.adjectiveGap
#print axioms MA.HousingReg51.noSubstitution
#print axioms MA.HousingReg51.contestedClock
#print axioms MA.HousingReg51.sixtyNinety
#print axioms MA.HousingReg51.separateYears
#print axioms MA.HousingReg51.requestForLetter
#print axioms MA.HousingReg51.oppositeDefaults
#print axioms MA.HousingReg51.separateRequests
#print axioms MA.HousingReg51.protectedConditions
#print axioms MA.HousingReg51.reportNotCertificate
#print axioms MA.HousingReg51.noAutomaticRepeal
#print axioms MA.HousingReg51.twoReports
#print axioms MA.HousingReg51.fourDrops
#print axioms MA.HousingReg51.substituteMonotone
#print axioms MA.HousingReg51.replacementEffect
#print axioms MA.HousingReg51.proofOfPayment
#print axioms MA.HousingReg51.repaymentGap
#print axioms MA.HousingReg51.existingDistrict
#print axioms MA.HousingReg51.subsidyEvidence
#print axioms MA.HousingReg51.letterTiming
#print axioms MA.HousingReg51.bonusShortfall
#print axioms MA.HousingReg51.noDoubleCount
#print axioms MA.HousingReg51.groupedPrice
#print axioms MA.HousingReg51.groupingCut
#print axioms MA.HousingReg51.measuredSpace
#print axioms MA.HousingReg51.preservationGap
#print axioms MA.HousingReg51.parkParcel
#print axioms MA.HousingReg51.incomeThreshold
#print axioms MA.HousingReg51.linkedDevelopments
#print axioms MA.HousingReg51.phasedBounds
#print axioms MA.HousingReg51.phaseDeficit
#print axioms MA.HousingReg51.builtMix
#print axioms MA.HousingReg51.makeUpMix
#print axioms MA.HousingReg51.areaAlone
#print axioms MA.HousingReg51.silentFortyFive
#print axioms MA.HousingReg51.amendmentVotes
#print axioms MA.HousingReg51.letterGap
#print axioms MA.HousingReg51.fileClaim
#print axioms MA.HousingReg51.interestRefund
#print axioms MA.HousingReg51.updateSummer
#print axioms MA.HousingReg51.waiverGap
#print axioms MA.HousingReg51.fifthYear
#print axioms MA.HousingReg51.cannotErase
#print axioms MA.HousingReg51.excludedInvariant
#print axioms MA.HousingReg51.rightsOfWay
#print axioms MA.HousingReg51.subDistrict
#print axioms MA.HousingReg51.stationEdge
#print axioms MA.HousingReg51.abington
#print axioms MA.HousingReg51.acton
#print axioms MA.HousingReg51.twoCities
#print axioms MA.HousingReg51.capBinds
#print axioms MA.HousingReg51.capacityVsDensity
#print axioms MA.HousingReg51.connectedSmall
#print axioms MA.HousingReg51.deeper
#print axioms MA.HousingReg51.grandfather
#print axioms MA.HousingReg51.children
#print axioms MA.HousingReg51.reviewDistinct
#print axioms MA.HousingReg51.awardTest
#print axioms MA.HousingReg51.proposalGap
#print axioms MA.HousingReg51.newFacilities
