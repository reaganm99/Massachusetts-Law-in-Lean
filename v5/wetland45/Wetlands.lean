import Std
namespace MA.Wetland45.Wetlands
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section40

/- Time inputs are statute-specific elapsed counts. Long day deadlines here
   assume a business-day endpoint. No conclusion grants a project permit. -/
def cap (ira : Bool) (need : Nat) := min need (if ira then 60 else 30)

--@ 29000 10906 | 普通政府紧急工程即使获准六十日的应急响应通道，实际期限只有消险需时超过三十日才比一般通道长 | §40和10.06(1)至(3) 已获合法认证，BWSC批准IRA与普通情形对照，无书面延长，排除农业及灾害声明
theorem timeGain (need : Nat) : cap false need < cap true need ↔ 30 < need := by
  simp [cap]; omega

--@ 29000 10906 | BWSC批准的合格工程若消险只需四十日，第四十一日仍在六十日内也超出必要时限 | 同一政府紧急项目，认证不另加更短期限，不推许可
theorem earlyEnd : 41 ≤ 60 ∧ cap true 40 < 41 := by decide

def application (early late : Nat) := early ≤ 24 ∧ late ≤ 24

--@ 10906 | BWSC口头同意前开工与同意后申请两段都合法则总间隔至多四十八小时，反向不成立 | (7) 40.0420(7)(8)分支，通知与口头同意同一时点，连续工作日，无其他障碍
theorem oralWindow (x y : Nat) (h : application x y) :
    x+y ≤ 48 ∧ ¬ application 25 22 := by unfold application at *; omega

--@ 10906 | 风暴农业应急若第二段不另批延期，恰第六十日完工要求开工和施工两段均用足三十日 | (6)(c)(d)两段末日均工作日，其他条件含估计栖息地限制另核
theorem stormWork (x y : Nat) (hx : x ≤ 30) (hy : y ≤ 30) :
    x+y=60 ↔ x=30 ∧ y=30 := by omega

def requestDue (start finish : Nat) := min (start+3) (finish+3)

--@ 10905 10906 | 农业紧急事件结束后才开工，三工作日通知截止可先于开工 | (6)同一工作日索引，分别核当地收件及向部门寄件，不推迟报当然获准
theorem agNotice (start finish : Nat) : requestDue start finish < start ↔ finish+3 < start := by
  unfold requestDue; omega

def votes (office present yes : Nat) := office < 2*present ∧ present < 2*yes

--@ 10905 | 保护委员会满足法定人数并由出席多数表决必超过在职总数四分之一，未必达到签字多数 | (2)出席及赞成有效，签署另须在职多数，排除收件
theorem quorum (n p y : Nat) (h : votes n p y) :
    n < 4*y ∧ votes 7 4 3 ∧ ¬ (7 < 2*3) := by unfold votes at *; omega

def privatePath (w : Nat) := w<30
def accessPath (w : Nat) := w<36
def bufferNOI (minor alters : Prop) := ¬ minor ∧ alters

--@ 10902 | 同宽未铺装步道，保护地公众步道满足小项目宽度而私用步道不满足的区间为三十至不足三十六英寸 | 10.02(2)(b)2.a 仅缓冲区、避开(1)(a)至(e)，减害和稳定措施另满足
theorem pathGap (w : Nat) : accessPath w ∧ ¬ privatePath w ↔ 30≤w ∧ w<36 := by
  unfold accessPath privatePath; omega

--@ 10902 10907 | 非小型缓冲区步道因判断影响保护地须报意向，MEPA湿地面积仍可低于含缓冲区的总作业面积 | 同一项目，缓冲区与受影响受保护部分分列且不重叠，私用宽度英寸，其余例外排除
theorem bufferCount (w protectedArea buffer : Nat) (h : 30≤w) (hb : 0<buffer) :
    bufferNOI (privatePath w) True ∧ protectedArea < protectedArea+buffer := by
  simp [bufferNOI, privatePath]; omega

def mayProhibit (filedBy70 noENF : Prop) := ¬ filedBy70 ∧ ¬ noENF

--@ 10907 | 七十日届满仍未提交与主管办公室判定无需提交可并存，此时不得仅依该项作禁止性替代命令 | (2)部门被请求行动后，限ENF分支
theorem noENFoverride : mayProhibit False False ∧ ¬ mayProhibit False True := by
  simp [mayProhibit]

def wqc (yd : Nat) (outstanding : Prop) := 100 ≤ yd ∨ (outstanding ∧ 0 < yd)
def certificateChain (yd : Nat) (water prior attached follows : Prop) :=
  wqc yd water → prior ∧ attached ∧ follows

--@ 10911 10912 10913 10914 | 同在资源区疏浚沉积物，满一百立方码后无论水级，事前取得、随件附证和实施遵证三项缺一不可 | 适用一般恢复令项目，(6)、(l)、(1)(f)、(t)共同情形，遵证含物料管理
theorem hundred (v : Nat) (h : 100≤v) (o p f c : Prop) :
    certificateChain v o p f c ↔ p ∧ f ∧ c := by simp [certificateChain, wqc, h]

--@ 10911 10912 10913 10914 | 正量不足百立方码、已获证且附证却不遵证，只有杰出资源水域触发这里的施工约束 | 相同资源区恢复项目，排除其他取证事由
theorem waterException (v : Nat) (lo : 0<v) (hi : v<100) (o : Prop) :
    ¬ certificateChain v o True True False ↔ o := by
  simp [certificateChain, wqc, Nat.not_le.mpr hi, lo]

--@ 10912 10913 | 已取得水质证书而漏附，一立方码杰出资源水沉积物也同时缺少申请材料和资格要件 | 仅核同一NOI附证条件，不推最终裁决
theorem missingAttachment : wqc 1 True ∧ ¬ (wqc 1 True → False) ∧ ¬ wqc 0 True := by
  simp [wqc]

--@ 10911 10914 | 同一时点提交公告材料和另一恢复令延期申请，距各自截止事件同样天数时有十六个整日差 | 公告提交至NOI至少十四日，申请至到期至少三十日，仅提前量，均非有限项目
theorem leadTimes (days : Nat) : 14≤days ∧ ¬ (30≤days) ↔ ∃ k : Nat, k<16 ∧ days=14+k := by
  constructor
  · intro h; exact ⟨days-14, by omega, by omega⟩
  · rintro ⟨k,h,e⟩; omega

def openness (hundredths : Nat) (closest : Prop) := 82≤hundredths ∨ closest

--@ 10913 | 恢复过水结构开敞比不足零点八二英尺时该项合格恰取决于尽可能接近的替代条件 | (3)(c)百分之一英尺，最接近可行性为外部判断
theorem closeEnough (x : Nat) (below : x<82) (p : Prop) :
    openness x p ↔ p := by simp [openness, Nat.not_le.mpr below]

--@ 10914 | 恢复令标牌矩形一又二分之一英尺高，按整英寸宽时区间十六至二十四 | (i)只核二至三平方英尺面积，文字与公示另核
theorem sign (w : Nat) : 2*144≤18*w ∧ 18*w≤3*144 ↔ 16≤w ∧ w≤24 := by omega

def bank (length prior add : Nat) :=
  10*(prior+add) ≤ length ∧ prior+add ≤ 50
def bottom (area prior add : Nat) :=
  10*(prior+add) ≤ area ∧ prior+add ≤ 5000

--@ 10934 | 同一地块同侧河岸已有改动仍合线时，新增额度等于显著长度十分之一与五十英尺较小者扣除已用 | 10.54(4)(a)5 1987年11月1日起NOI累计整英尺，仅一般栖息地功能
theorem room (n p x : Nat) (hp : bank n p 0) :
    bank n p x ↔ x≤min (n/10) 50-p := by unfold bank at *; omega

--@ 10934 | 两岸各四十英尺可分别达标，错误合并计算则会超出五十英尺 | 同一河流两侧显著长度各四百英尺，无其他改动，适用累计口径
theorem twoSides : bank 400 0 40 ∧ ¬ bank 800 40 40 := by
  unfold bank; omega

--@ 10936 | 显著水下土地五万平方英尺以下时累计面积满足百分比即可满足绝对上限 | 10.56(4)(a)4 适用1987年11月1日起NOI同地块累计，单位平方英尺
theorem smallBottom (n p x : Nat) (h : n≤50000) :
    bottom n p x ↔ 10*(p+x)≤n := by unfold bottom; omega

--@ 10936 | 分件各自不超百分比和五千限，合并却能超绝对限且仍合百分比 | 同地块六万显著平方英尺，两期各三千，限一般栖息地功能
theorem phased : bottom 60000 0 3000 ∧ ¬ bottom 60000 3000 3000 ∧
    10*(3000+3000)≤60000 := by unfold bottom; omega

--@ 10934 10936 | 若水下面积数值为岸长一百倍，历史和新增扰动也同比例，则两个独立累计门槛等价 | 显著部分分别按平方英尺及英尺计，纯比例情形，不作法定换算
theorem paired (n p x : Nat) :
    bank n p x ↔ bottom (100*n) (100*p) (100*x) := by unfold bank bottom; omega

def geom (channel spanWidth top reference : Nat) :=
  6*channel ≤ 5*spanWidth ∧ top < reference

--@ 10934 10936 | 岸与水下双重过水设施推定的几何条件，浮跨底或埋涵上面与岸顶等高时，再宽也不足 | (4)(a)跨越规定，推定可反驳，其他标准及安装评价豁免另核
theorem flush (w s e : Nat) : ¬ geom w s e e := by simp [geom]

--@ 10934 10936 | 满岸宽为五倍整单位时，跨宽恰六倍且相应标高高一单位满足两项几何门槛，窄一单位则不满足 | 正宽，标高同一基准，限几何条件
theorem exactSpan (k t : Nat) (h : 0<k) :
    geom (5*k) (6*k) t (t+1) ∧ ¬ geom (5*k) (6*k-1) t (t+1) := by
  unfold geom; omega

def ordinary (withinLimit clean : Prop) := withinLimit ∨ clean
def evaluator (qualifiedDegree competent : Prop) (years : Nat) :=
  qualifiedDegree ∨ (competent ∧ 2≤years)

--@ 10934 10936 10940 | 普通岸与水下一并扰动且至少一处超限时，两处同时过一般栖息地功能审查必须对每一超限部分证明无不利影响 | 同一无害结论覆盖两处，排除春池、稀有种、豁免及特殊许可，限本项
theorem combined (l p a q : Nat) (clean : Prop) (h : ¬ bank l 0 p ∨ ¬ bottom a 0 q) :
    ordinary (bank l 0 p) clean ∧ ordinary (bottom a 0 q) clean ↔ clean := by
  unfold ordinary; grind

--@ 10940 | 缺合格专业硕士以上学位者，超限评价需同时胜任且有至少两年栖息地评价经验，学位通道无此年限 | (1)(b)限定认可院校野生生物学或生态科学，其他专业胜任另判
theorem alternateExpert (p : Prop) (y : Nat) :
    evaluator True p y ∧ (evaluator False p y ↔ p ∧ 2≤y) := by simp [evaluator]

def replication (sqft left right : Nat) :=
  sqft < 10*43560 ∧ left<2000 ∧ right<2000

--@ 10940 | 复建路线两岸累计可达三千九百九十八英尺，不能按合计两千封顶 | (3)(e)河流两侧分别计整英尺，仅单类显著水下土地平方英尺，其余替代标准另核
theorem sides (x l r : Nat) (h : replication x l r) :
    l+r≤3998 ∧ replication 435599 1999 1999 := by unfold replication at *; omega

--@ 10936 10940 | 达十英亩的水下土地改动必超一般累计上限，亦无法通过复建规模门槛 | 显著水下土地平方英尺，既有影响非负，不排除其他法定路径
theorem acres (n p x : Nat) (h : 435600≤x) :
    ¬ bottom n p x ∧ ¬ replication x 0 0 := by unfold bottom replication; omega

def replaceArea (lost created native : Nat) :=
  lost ≤ 5000 ∧ created=lost ∧ 3*created≤4*native
def finger (lost : Nat) (linear unavoidable : Prop) := lost<500 ∧ linear ∧ unavoidable
def concern (designated rebutted limited maintenance : Prop) :=
  designated ∧ ¬(rebutted ∨ limited ∨ maintenance)

--@ 10935 | 边缘植被湿地损失五千平方英尺时等面替代要求两生长季内恢复本地湿地植被至少三千七百五十 | (4)(b)裁量授权仅核面积与植被，水力连接、高程、位置、稳土等另须符合
theorem plants (created native : Nat) :
    replaceArea 5000 created native ↔ created=5000 ∧ 3750≤native := by
  unfold replaceArea; omega

--@ 10935 | 指状例外在五百平方英尺本身已失效，等面替代仍有数值可行解，超额造地也不等面 | (4)(b)(c) 指状延伸相邻高地且机关认为无合理改造，未触及其他限制
theorem fingerEdge :
    ¬ finger 500 True True ∧ replaceArea 500 500 375 ∧ ¬ replaceArea 500 501 501 := by
  unfold finger replaceArea; omega

--@ 10935 | 重要环境区内损毁限制同时压过指状和替代两条路径，合法令建特定雨洪设施维护则该限制本身不适用 | (4)(e)显著推定未推翻，不属10.53(3)(l)，无独立许可推论
theorem concernOverride :
    finger 400 True True ∧ replaceArea 400 400 300 ∧
    concern True False False False ∧ ¬ concern True False False True := by
  simp [finger, replaceArea, concern]

def issuanceClock (days : Nat) (negative positive opinion : Prop) :=
  30≤days ∨ negative ∨ (positive ∧ opinion)
def siteReview (clock route rareDamage : Prop) := clock ∧ route ∧ ¬rareDamage

--@ 10930 10939 | 沿海与内陆稀有物种审查中，确认栖息地本身不能提前签令，三十日前仍需书面影响意见 | 10.37及10.59 估计栖息地已及时送件，非EIR，限等待条款
theorem positiveFinding (d : Nat) (h : d<30) (op : Prop) :
    issuanceClock d False True op ↔ op := by simp [issuanceClock, Nat.not_le.mpr h]

--@ 10935 10939 | 第二十日书面意见已到可解除等待，但指状湿地即使满足面积形态仍不得伤害已确认稀有种栖息地 | 不利影响已确认未被反驳，非EIR，10.55(4)(d)
theorem adverseOpinion :
    issuanceClock 20 False True True ∧ finger 490 True True ∧
    ¬siteReview (issuanceClock 20 False True True) (finger 490 True True) True := by
  simp [issuanceClock, finger, siteReview]

def marsh (ordinaryPass shade restoration : Prop) := ordinaryPass ∨ shade ∨ restoration
def pond (ordinaryPass fisheries : Prop) := ordinaryPass ∨ fisheries

--@ 10926 10927 10930 | 同涉盐沼和盐塘的项目两项普通限制均未过，盐沼修复可走例外也仍需盐塘独立渔业例外并无稀有种损害 | 两地显著，合格修复及渔业例外为外部事实，仅核这两条，沿海等待已满
theorem adjacent (fish harm : Prop) :
    siteReview (issuanceClock 30 False False False)
      (marsh False False True ∧ pond False fish) harm ↔ fish ∧ ¬harm := by
  simp [siteReview, issuanceClock, marsh, pond]

--@ 10926 10930 | 盐沼小项目只有部分日照遮挡且其余条件已符，仍不能消除稀有种地点不利影响禁令 | (4)(6)假定另有经核实的稀有种栖息地影响（由遮光导致），非EIR
theorem shadeBar (d : Nat) :
    ¬ siteReview (issuanceClock d False True True) (marsh False True False) True := by
  simp [siteReview]

def nearDepth (depth limit : Nat) := depth≤limit

--@ 10919 | 同等平均低水深处，科德角湾特鲁罗和韦尔弗利特纳入而普罗温斯敦不纳入的深度区间 | (2)假定从岸向海单调增深，等深线计入，单位英尺，纯近岸边界
theorem bayDepth (d : Nat) : nearDepth d 50 ∧ ¬ nearDepth d 40 ↔ 40<d ∧ d≤50 := by
  unfold nearDepth; omega

def minimized (dependent mitigated noHarm : Prop) :=
  (dependent → mitigated) ∧ (¬dependent → noHarm)

--@ 10921 10925 | 潮滩和岩质潮间带同时相关时，即使两处均尽最佳可用措施减害，只要两处仍有相应不利影响，这两项标准同时过关就要求水依赖性 | (6)潮滩渔业栖息地及(4)岩岸水质，各自显著，其他标准另核，排除特殊项目
theorem tidalDependency (dep a b : Prop) (ha : a) (hb : b) :
    minimized dep a False ∧ minimized dep b False ↔ dep := by
  unfold minimized; grind

def accessory (existsAlready engineering minimizedBE : Prop) :=
  existsAlready ∧ ¬ engineering ∧ minimizedBE

--@ 10922 10923 | 屏障海滩组成沙丘的既有建筑附属工程即便已最佳商业减害，海岸工程结构仍不能走附属例外 | 10.29(3)引10.28(4)，显著地段，减害仅指(3)(b)至(e)，排除恢复令
theorem barrierDune (m : Prop) : accessory True True m ↔ False := by simp [accessory]

def vintage (built filed cutoff : Nat) := built<cutoff ∨ filed<cutoff

--@ 10924 10934 | 同一1979年建成且同年依通知建造的建筑，内陆防洪保护满足历史门槛，供沙海岸防风暴则不满足 | 分别与1983年4月1日及1978年8月10日比较，日期序YYYYMMDD，其他必要性、替代方案及减害另核
theorem differentDates :
    vintage 19790801 19790101 19830401 ∧ ¬ vintage 19790801 19790101 19780810 := by
  unfold vintage; omega

--@ 10924 | 海岸建筑恰在生效日依同日NOI建成不属此前建造，但同日依更早NOI建成可过时间条件 | (3)供沙岸，仅时间，假设建造与指定NOI有相应关系
theorem oldFiling (f : Nat) :
    vintage 19780810 f 19780810 ↔ f<19780810 := by simp [vintage]

def shellYear (extended : Bool) (elapsed anniversary : Nat) :=
  if extended then elapsed≤anniversary else elapsed<anniversary

--@ 10928 | 贝类地暂时受损恢复原生产力的周年日，按开工起算严格不足一年与获展期后一年内有别 | (5)不永久摧毁，周年日工作日，分别从开工与展期起算，排除独立(7)路径
theorem shellEdge (x y : Nat) :
    shellYear true x y ∧ ¬ shellYear false x y ↔ x=y := by
  simp [shellYear]; omega

def relocate (critical : Prop) (moved replanted start : Nat) :=
  ¬critical ∧ moved<start ∧ replanted<start

--@ 10928 | 贝类搬移已启动仍须等到补植也开始，且关键环境区不能走本项搬移路线 | (3)(b)和(6)已咨询、获准地点和指导，时间戳精确，要求晚于两起点
theorem shellOrder (x y z : Nat) (c : Prop) :
    relocate c x y z ↔ ¬c ∧ max x y<z := by simp [relocate]; omega

def tidalNew (geometry unrestricted : Prop) := geometry ∧ unrestricted
def tidalRenew (restricted maximumPractical : Prop) := restricted ∧ maximumPractical

--@ 10918 10929 10933 | 原有限潮设施尽可行程度解除限制仍有残余，可满足沿海和内陆更换设施的对应推定条件，却不足以满足新建潮汐鱼道跨越推定 | 替代方案对照，满足主管机关及因素审查，无反证，非推定失败即禁止
theorem residual (g : Prop) : tidalRenew True True ∧ ¬ tidalNew g False := by
  simp [tidalRenew, tidalNew]

--@ 10929 10934 10936 | 鱼道跨越核结构顶部而内陆跨桥核底部，桥顶过岸但桥底等高可以只过前者几何门槛 | 10.35(6)和内陆两项新建横跨几何比较，不推满足跨越标准
theorem topNotBottom : geom 10 12 8 9 ∧ ¬geom 10 12 8 8 := by unfold geom; omega

def restrictedWork (md : Nat) (dmf : Prop) := 315<md ∧ md<615 ∧ ¬dmf

--@ 10929 10911 | 资源区鱼道五月疏浚百立方码，需取水质证的同时，若无DMF特许仍落入鱼道季节限制的内部日期 | 分别测试一般季节限制和恢复申请取证触发，不叠加推论，10.13可排除10.35
theorem mayDredge : wqc 100 False ∧ restrictedWork 501 False ∧ ¬restrictedWork 501 True := by
  simp [wqc, restrictedWork]

--@ 10918 10933 | 非潮汐既有跨越的列明推定条件在沿海另限鱼道，内陆这一项无该限制 | (10)(a)对照(8)(a)，均尽可行程度遵从标准，限援引列明情形
theorem inlandReplacement (fish compliant : Prop) :
    compliant ∧ ¬(fish ∧ compliant) ↔ compliant ∧ ¬fish := by grind

def port (flow quality structural : Prop) := flow ∧ quality ∧ structural

--@ 10920 | 指定港区海底同时对渔业和防洪显著，循环与水质减害俱足仍需邻岸或人工结构支撑减害 | 10.26(3)(4)最佳实际措施，三项分别评估
theorem portSupport (f q s : Prop) (hf : f) (hq : q) : port f q s ↔ s := by
  simp [port, hf, hq]

def exemptEval (filed : Nat) (complete : Prop) := 20141024 ≤ filed ∧ complete

--@ 10910 10912 10913 10934 10936 10940 | 河道复明项目可同时超过两处普通累计线而免做10.60评价，但保留岸和水下两项适用实体标准 | 2014年10月24日当日提交且满足10.12(1)(2)；(4)(a)复明，仅演示程序与标准独立
theorem daylight (shore submerged : Prop) :
    ¬ bank 500 0 51 ∧ ¬ bottom 50000 0 5001 ∧
    exemptEval 20141024 True ∧
    ((exemptEval 20141024 True ∧ shore ∧ submerged) ↔ shore ∧ submerged) := by
  simp [bank, bottom, exemptEval]

--@ 10910 10935 | 符合指状例外且重要环境区保护未被排除，1993年4月23日前的NOI不受该项新限制 | (6)仅以提交日期判定(4)(e)修正适用，不推旧法许可
theorem designationDate (filed : Nat) :
    finger 499 True True ∧
    (¬(19930423 ≤ filed ∧ concern True False False False) ↔ filed<19930423) := by
  simp [finger, concern]

def outsideRequest (actual demonstrated : Prop) := actual ∧ demonstrated

--@ 10902 10903 | 仅预计将改变保护地可触发区内非小项目报告，区外请求人即便证明风险仍未证明实际改变 | (2)(d)完全位于保护区和缓冲区外与缓冲区内对照，实际改变认定后仍属裁量
theorem prediction (shown : Prop) :
    bufferNOI False True ∧ ¬outsideRequest False shown := by
  simp [bufferNOI, outsideRequest]

def enforce (total signed ratified : Nat) (immediate : Prop) :=
  total < 2*signed ∨ (immediate ∧ signed=1 ∧ total < 2*ratified)

--@ 10905 10908 | 七人委员会下次会议四人到三人赞成可过出席表决，却不足以追认一人紧急签令 | 10.08(3)下次预定会议，以在职多数解读追认，假设法定开会
theorem ratify :
    votes 7 4 3 ∧ ¬ enforce 7 1 3 True ∧ enforce 7 1 4 True := by
  simp [votes, enforce]

--@ 10906 10908 | 普通紧急证载三十日且未延期，超过期限纵没有造成受保护利益损害仍触发违反证载条件分支 | 10.08(1)(a)与(b)区分，已在期限后实际作业，排除IRA及声明
theorem lateWork (elapsed : Nat) (h : 30<elapsed) (unfinished : Prop) :
    cap false 40 < elapsed ∧ ¬ (unfinished ∧ False) := by
  simp [cap]; omega

end MA.Wetland45.Wetlands
#print axioms MA.Wetland45.Wetlands.timeGain
#print axioms MA.Wetland45.Wetlands.earlyEnd
#print axioms MA.Wetland45.Wetlands.oralWindow
#print axioms MA.Wetland45.Wetlands.stormWork
#print axioms MA.Wetland45.Wetlands.agNotice
#print axioms MA.Wetland45.Wetlands.quorum
#print axioms MA.Wetland45.Wetlands.pathGap
#print axioms MA.Wetland45.Wetlands.bufferCount
#print axioms MA.Wetland45.Wetlands.noENFoverride
#print axioms MA.Wetland45.Wetlands.hundred
#print axioms MA.Wetland45.Wetlands.waterException
#print axioms MA.Wetland45.Wetlands.missingAttachment
#print axioms MA.Wetland45.Wetlands.leadTimes
#print axioms MA.Wetland45.Wetlands.closeEnough
#print axioms MA.Wetland45.Wetlands.sign
#print axioms MA.Wetland45.Wetlands.room
#print axioms MA.Wetland45.Wetlands.twoSides
#print axioms MA.Wetland45.Wetlands.smallBottom
#print axioms MA.Wetland45.Wetlands.phased
#print axioms MA.Wetland45.Wetlands.paired
#print axioms MA.Wetland45.Wetlands.flush
#print axioms MA.Wetland45.Wetlands.exactSpan
#print axioms MA.Wetland45.Wetlands.combined
#print axioms MA.Wetland45.Wetlands.alternateExpert
#print axioms MA.Wetland45.Wetlands.sides
#print axioms MA.Wetland45.Wetlands.acres
#print axioms MA.Wetland45.Wetlands.plants
#print axioms MA.Wetland45.Wetlands.fingerEdge
#print axioms MA.Wetland45.Wetlands.concernOverride
#print axioms MA.Wetland45.Wetlands.positiveFinding
#print axioms MA.Wetland45.Wetlands.adverseOpinion
#print axioms MA.Wetland45.Wetlands.adjacent
#print axioms MA.Wetland45.Wetlands.shadeBar
#print axioms MA.Wetland45.Wetlands.bayDepth
#print axioms MA.Wetland45.Wetlands.tidalDependency
#print axioms MA.Wetland45.Wetlands.barrierDune
#print axioms MA.Wetland45.Wetlands.differentDates
#print axioms MA.Wetland45.Wetlands.oldFiling
#print axioms MA.Wetland45.Wetlands.shellEdge
#print axioms MA.Wetland45.Wetlands.shellOrder
#print axioms MA.Wetland45.Wetlands.residual
#print axioms MA.Wetland45.Wetlands.topNotBottom
#print axioms MA.Wetland45.Wetlands.mayDredge
#print axioms MA.Wetland45.Wetlands.inlandReplacement
#print axioms MA.Wetland45.Wetlands.portSupport
#print axioms MA.Wetland45.Wetlands.daylight
#print axioms MA.Wetland45.Wetlands.designationDate
#print axioms MA.Wetland45.Wetlands.prediction
#print axioms MA.Wetland45.Wetlands.ratify
#print axioms MA.Wetland45.Wetlands.lateWork
