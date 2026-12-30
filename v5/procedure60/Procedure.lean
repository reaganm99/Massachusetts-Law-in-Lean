import Std
namespace MA.Procedure60

--@ 42388 42392 42393 | 州外成立的商业实体仍属法定主体，主营业地在本州可触发一般管辖；仅本州交易则还须本案由此产生 | c.223A §§1、2、3(a)，非本州住所，排除其他联系与其他授权，交易和因果联系按判例另给，仅法条门槛
theorem corporateReach (commercial legalEntity main commerce connection : Bool) :
    let coveredEntity := commercial=true ∨ legalEntity=true
    let general := coveredEntity ∧ main=true
    let specific := coveredEntity ∧ commerce=true ∧ connection=true
    let legal := general ∨ specific
    (legal ∧ ¬specific ↔ coveredEntity ∧ main=true ∧ (commerce=false ∨ connection=false)) ∧
     (commercial=true ∧ main=false ∧ commerce=true → (legal ↔ connection=true)) := by
  dsimp only
  grind

--@ 42393 | 伤害发生本州而行为在外州时，还要满足经常营业招徕、持续行为或实质收入之一；若行为也在本州则该额外条件消失 | §3(c)(d)，同一具有因果关系的侵权伤害，行为地二选一，三个联系均指本州，排除其他授权
theorem outsideTort (actHere harmHere regular persistent revenue : Bool) :
    let extra := regular=true ∨ persistent=true ∨ revenue=true
    let viaC := actHere=true
    let viaD := actHere=false ∧ harmHere=true ∧ extra
    (harmHere=true ∧ ¬(viaC ∨ viaD) ↔ harmHere=true ∧ actHere=false ∧
     regular=false ∧ persistent=false ∧ revenue=false) ∧
     (actHere=true → viaC ∧ ¬viaD) := by
  dsimp only
  grind

--@ 42393 | 保险标的所在地看订约时，误按起诉时筛选在标的跨州迁移且诉因来自该保险时才改变判断 | §3(f)，仅此授权，固定同一风险，标的地明确，迁移仅比较两时点
theorem insuranceLocation (contract lawsuit arises : Bool) :
    let statutory := contract=true ∧ arises=true
    let changed := lawsuit=true ∧ arises=true
    (¬(statutory ↔ changed) ↔ arises=true ∧ contract≠lawsuit) ∧
     (statutory ∧ ¬changed ↔ arises=true ∧ contract=true ∧ lawsuit=false) := by
  dsimp only
  grind

--@ 42393 | 原法院对人管辖后作成的指定家事命令，迁出不自动阻止执行，变更则另查申请人现居本州 | §3(h)，同一有效命令，申请人居住和住所不可混用，执行分支不再要求二者，未处理其他专属家事规范
theorem modifyOrEnforce (order modify enforce resides : Bool) :
    let eligible := order=true ∧ ((modify=true ∧ resides=true) ∨ enforce=true)
    let blanket := order=true ∧ (modify=true ∨ enforce=true) ∧ resides=true
    (eligible ∧ ¬blanket ↔ order=true ∧ enforce=true ∧ resides=false) ∧
     (modify=true ∧ enforce=false → (eligible ↔ order=true ∧ resides=true)) := by
  dsimp only
  grind

--@ 42392 42394 42395 | 本州组织法上的对人管辖可与另有更适当法庭的认定并存，外州送达授权和中止或驳回的裁量不能互相抵销 | §§2、4、5，单一授权源，正当程序条件已独立满足，有关实质公正另认定，仅论具备裁量空间
theorem stayDespiteReach (organized elsewhere stay dismiss : Bool) :
    let service := organized=true
    let canDefer := service ∧ elsewhere=true
    let used := canDefer ∧ (stay=true ∨ dismiss=true)
    (service ∧ canDefer ∧ ¬used ↔ organized=true ∧ elsewhere=true ∧ stay=false ∧ dismiss=false) ∧
     (used → service) := by
  dsimp only
  grind

--@ 42396 42397 42394 | 具备外州送达授权时，送达人有本州或当地权限或法院指定三项之一即可，仍须合理足以通知 | §§4、6(a)、7，本章唯一授权来源，合法方式已具，无条约等其他约束，未推实际阅读
theorem serviceMessenger (jurisdiction calculated forum abroad designated : Bool) :
    let actor := forum=true ∨ abroad=true ∨ designated=true
    let gate := jurisdiction=true ∧ calculated=true ∧ actor
    (jurisdiction=true ∧ actor ∧ ¬gate ↔ jurisdiction=true ∧ actor ∧ calculated=false) ∧
     (gate ∧ forum=false ↔ jurisdiction=true ∧ calculated=true ∧ forum=false ∧
     (abroad=true ∨ designated=true)) := by
  dsimp only
  grind

--@ 42396 | 邮件方式需寄件时要求签收，证明时容许收件人签署回执或法院认可的本人收妥证据，二者不能倒用 | §6(a)(3)、(b)，以收件人为地址且已满足合理通知及一般证明形式，替代证明已被法院认可，无其他方式
theorem receiptEvidence (requiresReceipt signed otherProof : Bool) :
    let proof := signed=true ∨ otherProof=true
    let both := requiresReceipt=true ∧ proof
    (both ∧ signed=false ↔ requiresReceipt=true ∧ otherProof=true ∧ signed=false) ∧
     (proof ∧ ¬both ↔ proof ∧ requiresReceipt=false) := by
  dsimp only
  grind

--@ 42399 | 外部案件文件有无本州法院命令均可能在本州送达，单凭送达不新增承认义务；请求法院命令另有限定 | §9，命令路径要求州内住所或在州内找到且有利害申请或请求书，方式已指定，假定无命令途径本身合规，承认义务另给
theorem processIsNotRecognition (located petition rogatory byOrder independent : Bool) :
    let authorizedOrder := located=true ∧ (petition=true ∨ rogatory=true)
    let served := byOrder=false ∨ authorizedOrder
    let mistaken := independent=true ∨ served
    (¬(mistaken ↔ independent=true) ↔ served ∧ independent=false) ∧
     (¬authorizedOrder → (served ↔ byOrder=false)) := by
  dsimp only
  grind

--@ 42389 | 境外取证可在适当情形同时签发委任和请求书，其他方法可行并不单独排除并行签发 | §10(b)，本州未结案，适当条款已具，合并签发适当性由法院外给，其他路径不可行性不作法定要件，再假设外国回件只欠宣誓，比较两次过严筛选的合计误差，未推当然采纳
theorem bothCommission (notice application proper impractical missingOath : Bool) :
    let possible := notice=true ∧ application=true ∧ proper=true
    let strict := possible ∧ impractical=true
    let twoChecks := strict ∧ missingOath=false
    (possible ∧ ¬strict ↔ notice=true ∧ application=true ∧ proper=true ∧ impractical=false) ∧
     (possible ∧ ¬twoChecks ↔ possible ∧ (impractical=false ∨ missingOath=true)) ∧
     (proper=false → ¬possible) := by
  dsimp only
  grind

--@ 42389 | 境外通常书面通知录证已知身份需姓名地址，未知时可用充分群体描述，协议指定则另有宣誓授权 | §10(a)(1)(4)，通常通知其余内容及合理性齐，协议途径单独有效，未列委任和请求书
theorem unknownDeposition (known named described oath stipulated : Bool) :
    let idOk := (known=true ∧ named=true) ∨ (known=false ∧ described=true)
    let normal := idOk ∧ oath=true
    let available := normal ∨ stipulated=true
    (available ∧ ¬normal ↔ stipulated=true ∧ (¬idOk ∨ oath=false)) ∧
     (known=true ∧ named=false → (available ↔ stipulated=true)) := by
  dsimp only
  grind

--@ 42390 | 外地程序请求本州取证，受保护医疗限制恰在原本具备命令条件、涉保护活动且无法定联邦强制时改变结果 | §11，对象在州内或有州内住所，申请或请求书途径，保护活动按c.12 §11I½独立认定；只检验限制，联邦强制不当然补足第一段要件
theorem outgoingEvidence (localTie applicant letter protectedCare federal : Bool) :
    let base := localTie=true ∧ (applicant=true ∨ letter=true)
    let survives := base ∧ (protectedCare=false ∨ federal=true)
    (¬(base ↔ survives) ↔ base ∧ protectedCare=true ∧ federal=false) ∧
     (federal=true → (survives ↔ base)) := by
  dsimp only
  grind


--@ 42246 42305 42258 | 房租诉讼为随人诉讼，遗产代表可沿用死亡时法院地；若原当事人死亡时均不住本州，旧地选择覆盖全部县 | c.223 §§1、3、11，死亡时起租赁债务，固定自然人代表之民事案，非让与、地区法院或特别地点
theorem executorRent (resident home ordinary nowAllowed : Bool) :
    let former := resident=false ∨ home=true ∨ ordinary=true
    let estate := nowAllowed=true ∨ former
    (estate ∧ nowAllowed=false ↔ nowAllowed=false ∧ (resident=false ∨ home=true ∨ ordinary=true)) ∧
     (resident=false → estate) := by
  dsimp only
  grind

--@ 42246 | 普通诉因受让人本可选择的县仍被让与人原地点限制，可转让票据案件不加此限制 | §1，至少一人居州内，其他地点依据排除，比较同一候选县
theorem assignorRestriction (defaultPlace assigned negotiable original : Bool) :
    let permitted := defaultPlace=true ∧ (assigned=false ∨ negotiable=true ∨ original=true)
    (defaultPlace=true ∧ ¬permitted ↔ defaultPlace=true ∧ assigned=true ∧ negotiable=false ∧ original=false) ∧
     (negotiable=true → (permitted ↔ defaultPlace=true)) := by
  dsimp only
  grind

--@ 42295 42305 | 租赁使用收益的随人诉讼在地区法院寻求第三人程序批准时，地点增加恰为仅由该第三人所在地或邻区覆盖者 | §§2、3，启动时申请，排除小额、波士顿市法院、外地被告另行入口，各地点含通常营业地
theorem trusteeExpansion (party adjacent trustee neighbor seeks : Bool) :
    let usual := party=true ∨ adjacent=true
    let expanded := usual ∨ seeks=true ∧ (trustee=true ∨ neighbor=true)
    (expanded ∧ ¬usual ↔ party=false ∧ adjacent=false ∧ seeks=true ∧
     (trustee=true ∨ neighbor=true)) ∧
     (usual → expanded) := by
  dsimp only
  grind

--@ 42302 42304 | 同一部门多分区关联案件移送期限届满并已通知动议后，未处理前不得排期，处理后准予移送另触发视同原始登记 | §§2A、2C，关联合格、已作合规动议通知，批准表示已实际移送，排除单分区和其他程序
theorem consolidationHold (divisions : Nat) (expired disposed transferred : Bool) :
    let eligible := 2≤divisions ∧ expired=true
    let hold := eligible ∧ disposed=false
    let entered := eligible ∧ disposed=true ∧ transferred=true
    (¬(hold ∧ entered)) ∧
     (eligible ∧ ¬hold ∧ ¬entered ↔ eligible ∧ disposed=true ∧ transferred=false) := by
  dsimp only
  grind

--@ 42303 42304 | 高等法院和地区法院各有在审关联案时，转入地区法院多出主要当事人全体同意门槛；两方向均免登记费且改按受移送法院原始登记处理 | §§2B、2C，向高等法院动议完备，指定已有案件的地区法院，实际移送作为条件，不把可裁量当必然
theorem intercourtConsent (principal consenting fee : Nat) (down moved asOriginal : Bool) (h : consenting≤principal) :
    let available := down=false ∨ consenting=principal
    let compliant := available ∧ moved=true ∧ fee=0 ∧ asOriginal=true
    (¬available ↔ down=true ∧ consenting<principal) ∧
     (available ∧ moved=true ∧ ¬compliant ↔ available ∧ moved=true ∧ (fee>0 ∨ asOriginal=false)) := by
  dsimp only
  grind

--@ 42318 42246 | 动产返还案适用扣留地专门地点，误按普通随人诉讼算法会在当事人均在州外时额外放行全部非扣留县 | §§4、1，固定第247章诉讼一批货物同县扣留，普通算法只作误用对照，不主张原为随人诉讼
theorem replevinCounty (county held : Nat) (resident localParty : Bool) :
    let general := resident=false ∨ localParty=true
    let special := county=held
    (general ∧ ¬special ↔ county≠held ∧ (resident=false ∨ localParty=true)) ∧
     (resident=false → ((general ↔ special) ↔ county=held)) := by
  dsimp only
  grind

--@ 42332 42290 | 没收民事诉讼以违法县为默认，州为原告或为州追回款项则分流，Suffolk即使不是违法县也满足州方路径 | §§5、14，没收法无特别规定，Suffolk与被告居住或营业县分开，排除其他路径
theorem forfeitureVenue (state recovery offense suffolk defendant : Bool) :
    let publicCase := state=true ∨ recovery=true
    let gate := (publicCase ∧ (suffolk=true ∨ defendant=true)) ∨ (¬publicCase ∧ offense=true)
    (gate ∧ offense=false ↔ publicCase ∧ offense=false ∧ (suffolk=true ∨ defendant=true)) ∧
     (suffolk=true ∧ offense=false → (gate ↔ publicCase)) := by
  dsimp only
  grind

--@ 42343 | 县起诉同县居民只能去邻县，反向起诉该县则县本身可选，同事实交换原被告改变的恰是本县 | §6，同县居住私人与一县互诉，县界邻接为外给，反向将邻县解释为该县邻县，同县设定消除指代歧义
theorem countyDirection (home adjacent : Bool) (h : ¬(home=true ∧ adjacent=true)) :
    let byCounty := adjacent=true
    let against := home=true ∨ adjacent=true
    (against ∧ ¬byCounty ↔ home=true) ∧ (byCounty → against) := by
  dsimp only
  grind

--@ 42353 42377 | 对波士顿道路缺陷损害，原告不住Suffolk时不能只因市为被告就套一般市诉讼的Suffolk入口 | §§7、9，限不能在地区法院提起案件，候选县限Suffolk、Middlesex、Norfolk或原告县，比较道路特例列举的Middlesex、Norfolk或原告县，非征收案，未列其他依据
theorem bostonException (defect home suffolk norfolk middlesex : Bool) :
    let special := home=true ∨ norfolk=true ∨ middlesex=true
    let ordinary := special ∨ suffolk=true
    let screened := if defect then special else ordinary
    (ordinary ∧ ¬screened ↔ defect=true ∧ home=false ∧ norfolk=false ∧ middlesex=false ∧ suffolk=true) ∧
     (home=true → screened) := by
  dsimp only
  grind

--@ 42364 42376 | 许可的互保交换订户按公司路径，和另一普通公司诉讼只核营业地会遗漏末次年会地及通常会址 | §§8(2)、8A，非§7案，限该转引授权，三个地点均指任一方，订户具法定定义，许可真假另给
theorem exchangeMeetings (authorized business annual usual : Bool) :
    let full := authorized=true ∧ (business=true ∨ annual=true ∨ usual=true)
    let short := authorized=true ∧ business=true
    (full ∧ ¬short ↔ authorized=true ∧ business=false ∧ (annual=true ∨ usual=true)) ∧
     (authorized=false → ¬full) := by
  dsimp only
  grind

--@ 42247 42377 | 波士顿在Suffolk作为原告的普通诉讼，书面动议期限三十日，移送改由市律师在另三县选，原地点合法不排除移送 | §§9、10，市本人原告，最高司法或高等法院，排除§7等例外，第1日为应诉次日，非征收官特例
theorem bostonRemoval (elapsed : Nat) (written essex middlesex norfolk : Bool) :
    let removal := written=true ∧ elapsed≤30
    let destination := essex=true ∨ middlesex=true ∨ norfolk=true
    let compliant := removal ∧ destination
    (removal ∧ ¬compliant ↔ written=true ∧ elapsed≤30 ∧ essex=false ∧ middlesex=false ∧ norfolk=false) ∧
     (elapsed=31 → ¬removal) := by
  dsimp only
  grind

--@ 42273 | 土地跨县可选其中一县并不允许仅诉该县部分，县数至少二且诉状必须覆盖整块 | §12，无县、波士顿市或§8列名法人参加，按覆盖的完整县域分片建模，每县一片，不推其他土地诉讼管辖
theorem wholeTract (count included : Nat) (inTract : Bool) (h : included≤count) :
    let venue := count≥2 ∧ inTract=true
    let packet := venue ∧ included=count
    (venue ∧ ¬packet ↔ 2≤count ∧ inTract=true ∧ included<count) ∧
     (included=1 → ¬packet) := by
  dsimp only
  grind

--@ 42285 42291 | 同一法院的异地移送，不能公正审理与地点错误是两条可独立满足的裁量路径；纠错移送保全先前合法步骤 | §§13、15，最高司法或高等法院民事案，移送动议由任一方提出，认定外给，已纠错移送假设只在该权限下成立
theorem independentRemoval (motion unfair wrong corrected regular : Bool) :
    let impartial := motion=true ∧ unfair=true
    let correction := motion=true ∧ wrong=true
    let retained := correction ∧ corrected=true ∧ regular=true
    (¬(impartial ↔ correction) ↔ motion=true ∧ unfair≠wrong) ∧
     (retained ∧ ¬impartial ↔ motion=true ∧ unfair=false ∧ wrong=true ∧ corrected=true ∧ regular=true) := by
  dsimp only
  grind

--@ 42246 42291 | 及时异议实际导致驳回才有双倍费用，改作纠错移送继续诉讼时不触发该项费用 | §§1、15，普通随人诉讼，二选一处置，未驳回不推普通费用，数额用正整数费用单位
theorem doubleCosts (cost : Nat) (timely dismissed moved : Bool) (h : 0<cost ∧ ¬(dismissed=true ∧ moved=true)) :
    let award := if timely && dismissed then 2*cost else 0
    (moved=true → award=0) ∧
     (cost<award ↔ timely=true ∧ dismissed=true) := by
  dsimp only
  grind

--@ 42293 42296 | 不知被告真名可在传票及起诉状用化名，充分送达排除仅据化名驳回，书记官签署和非当事法官名义仍分别检查 | §§19、20，最高司法或高等法院民事案，确不知名，化名一致，送达事实独立输入，仅比较两道门槛
theorem unknownDefendant (delivered hand electronic properJustice : Bool) :
    let process := (hand=true ∨ electronic=true) ∧ properJustice=true
    let both := process ∧ delivered=true
    (delivered=true ∧ ¬both ↔ delivered=true ∧ ((hand=false ∧ electronic=false) ∨ properJustice=false)) ∧
     (process ∧ ¬both ↔ process ∧ delivered=false) := by
  dsimp only
  grind


--@ 42306 42311 | 地区法院住所送达，回证即使尽量写明地点，仍须立即用一等邮件寄副本并载明日期和地址，街号在可得时须列 | c.223 §§31、35，执行人员在最后通常住所送达，其他地点细节已按实际可行程度载明，日期地址统一作一对字段
theorem abodeReturn (possible number mailed dated addressed : Bool) :
    let place := possible=false ∨ number=true
    let record := place ∧ mailed=true ∧ dated=true ∧ addressed=true
    (place ∧ ¬record ↔ place ∧ (mailed=false ∨ dated=false ∨ addressed=false)) ∧
     (possible=true ∧ record → number=true) := by
  dsimp only
  grind

--@ 42307 42293 | 真实姓名未明的被告只能依唯一一次当面传票送达时，若恰在其行使投票权时送达，该送达无效，不能靠化名保护补足充分送达 | §§31A、19，同一民事传票、仅此一次当面送达，除投票外要件具备与否另给；缺保护不等于必驳回，行使投票权由外给事实确定
theorem votingService (otherwiseValid exercising electionDate : Bool) :
    let served := otherwiseValid=true ∧ exercising=false
    let wrong := otherwiseValid=true ∧ electionDate=false
    let protectedName := served
    (protectedName ∧ ¬wrong ↔ otherwiseValid=true ∧ exercising=false ∧ electionDate=true) ∧
     (exercising=true → ¬protectedName) ∧
     (otherwiseValid=true → (¬(protectedName ↔ wrong) ↔ exercising≠electionDate)) := by
  dsimp only
  grind

--@ 42307 42310 | 外州被告或地址不明者在投票时接受的无效当面送达，仍可能因另行有效向指定代理人送达而不触发附加通知 | §§31A、34，括号按州外或住所不明且均无人身送达理解，代理人按c.227 §5认定，只有这两次可能尝试，未证实代理即否
theorem additionalNotice (outside unknown voting agent : Bool) :
    let personallyServed := voting=false
    let extra := (outside=true ∨ unknown=true) ∧ ¬personallyServed ∧ agent=false
    (extra ↔ (outside=true ∨ unknown=true) ∧ voting=true ∧ agent=false) ∧
     (outside=true ∧ voting=true → (¬extra ↔ agent=true)) := by
  dsimp only
  grind

--@ 42313 42314 | 外州非保险公司临时招徕业务也可用本州公司路径，县内有合格负责人时仍不得只凭普通成员身份走后备分支 | §§37、38，排除保险与特殊公共团体，候选受送达人仅普通成员，营业或招徕包括临时，未论其他法源有效性
theorem foreignBusiness (office trade solicit officer member : Bool) :
    let reach := office=true ∨ trade=true ∨ solicit=true
    let fallback := reach ∧ officer=false ∧ member=true
    (fallback ∧ office=false ↔ office=false ∧ (trade=true ∨ solicit=true) ∧ officer=false ∧ member=true) ∧
     (officer=true → ¬fallback) := by
  dsimp only
  grind

--@ 42315 42316 | 合格多家保险人保单下，按要求送达一家外州保险人可覆盖所有被列名者，不能自动加进未列名保险人 | §§39、39A，c.175 §111A 指定保单连带责任诉讼，至少一家被列名，主张已发案涉保单且有许可和承保权限的代理，另一路为本县居住或营业且管辖下级者，排除其他路径
theorem namedInsurers (named total : Nat) (issuer county supervisor : Bool) (h : 0<named ∧ named≤total) :
    let effective := issuer=true ∨ (county=true ∧ supervisor=true)
    let reached := if effective then named else 0
    (reached=total ↔ effective ∧ named=total) ∧
     (reached>0 ∧ reached<total ↔ effective ∧ named<total) := by
  dsimp only
  grind

--@ 42317 42376 | 互保交换在州获准营业可走公司地点转引，但受权人替代送达另须本州交换，地点合格并不能推出送达合格 | §§8A、39B，法定订户被诉，法定公司类地点及受权人资格分别给定，排除其他送达途径
theorem exchangeSplit (authorized companyPlace domestic representative : Bool) :
    let venue := authorized=true ∧ companyPlace=true
    let service := authorized=true ∧ domestic=true ∧ representative=true
    (venue ∧ ¬service ↔ venue ∧ (domestic=false ∨ representative=false)) ∧
     (service ∧ ¬venue ↔ service ∧ companyPlace=false) := by
  dsimp only
  grind

--@ 42319 42313 | 法定自愿团体在州经营即可向任一受托人或同类人员送达，不该挪用普通本州公司成员须先找不到负责人的限制 | §§40、37，比较不同实体的两条路径，受托人或同类职位已核实，假设额外搜索条件仅用于检错
theorem trustRecipient (covered business trustee similar hasOfficer : Bool) :
    let direct := covered=true ∧ business=true ∧ (trustee=true ∨ similar=true)
    let copied := direct ∧ hasOfficer=false
    (direct ∧ ¬copied ↔ covered=true ∧ business=true ∧ (trustee=true ∨ similar=true) ∧ hasOfficer=true) ∧
     (trustee=false ∧ similar=true → (direct ↔ covered=true ∧ business=true)) := by
  dsimp only
  grind

--@ 42321 42322 | 地区法院回执的土地保全，固定可算请求必须严格超过二十美元，且保全额不得超过请求加合理利息及费用 | §§42、42A，按美分，已经可执行且有合规保全令，无其他豁免；利息及预估应税费用为合理增量，另查民诉规则4.1
theorem landCap (claim extra attached : Nat) :
    let threshold := claim>2000
    let cap := attached≤claim+extra
    let compliant := threshold ∧ cap
    (claim=2000 → ¬compliant) ∧
     (threshold ∧ ¬compliant ↔ claim≥2001 ∧ attached>claim+extra) ∧
     (claim=2001 ∧ extra=99 → (compliant ↔ attached≤2100)) := by
  dsimp only
  omega

--@ 42323 | 定期汽船例外必须严格早于启航四十八小时；例外是否同时免去回证记载，将影响无记载时的预测 | §43，对定期汽船仅比第一句及末句两种读法，未断定认证例外，无涉海事优先或船舶其他要求
theorem steamerException (hours : Nat) (demand refusal certification : Bool) :
    let ordinary := demand=true ∧ refusal=true
    let broad := hours>48 ∨ (ordinary ∧ certification=true)
    let strict := (hours>48 ∨ ordinary) ∧ certification=true
    (¬(broad ↔ strict) ↔ hours≥49 ∧ certification=false) ∧
     (hours=48 → (broad ↔ ordinary ∧ certification=true)) := by
  dsimp only
  grind

--@ 42324 | 船舶保全预计回收额按不含成本至少三分之一，误把成本计入放行区间可以完整刻画 | §44，正整数分，无涉联邦海事管辖，良好请求、具结及法官证明附卷均完成，仅比较金额
theorem shipRecovery (demand recovery costs : Nat) :
    let actual := demand≤3*recovery
    let gross := demand≤3*(recovery+costs)
    (gross ∧ ¬actual ↔ 3*recovery<demand ∧ demand≤3*recovery+3*costs) ∧
     (demand=100 ∧ recovery=33 ∧ costs=1 → gross ∧ ¬actual) := by
  dsimp only
  omega

--@ 42325 42321 | 本州登记汽车合同案，已获书面签署同意仍不能越过执行豁免，非豁免车辆则另查令状上书面同意 | §§42、44A，只有c.235 §34第十六项豁免可变，法院、令状及其他要件完备，费用裁量另行
theorem registeredVehicle (exempt written endorsed signed : Bool) :
    let consent := written=true ∧ endorsed=true ∧ signed=true
    let passed := exempt=false ∧ consent
    (consent ∧ ¬passed ↔ consent ∧ exempt=true) ∧
     (exempt=false ∧ ¬passed ↔ exempt=false ∧ (written=false ∨ endorsed=false ∨ signed=false)) := by
  dsimp only
  grind

--@ 42326 | 报纸发刊前四十八小时内的保全需至少提前二十四小时请求替代财产，完成后效力追溯使中间担保排序发生变化 | §45，明确距离发行不足四十八小时，合法请求已遭拒且回证已如实记载，时点严格不等，不判与其他担保法冲突
theorem pressPriority (demand lien seizure issue : Nat) (h : seizure<issue ∧ issue<seizure+48 ∧ lien≠seizure) :
    let qualified := demand+24≤seizure
    let ahead := qualified ∧ demand<lien
    let last := qualified ∧ seizure<lien
    (ahead ∧ ¬last ↔ qualified ∧ demand<lien ∧ lien<seizure) ∧
     (qualified → demand+24<issue) := by
  dsimp only
  omega

--@ 42327 | 所有权或可保全性有合理疑问，书面要求后合理期间未得充分保障，未保全可拒绝、已保全可解除，两者互斥 | §45A，疑问合理性与时间经过外给，指对原告免责的特定途径，不将可为视作必为
theorem securityRelease (title doubt written overdue attached : Bool) :
    let limit := (title=true ∨ doubt=true) ∧ written=true ∧ overdue=true
    let refuse := limit ∧ attached=false
    let release := limit ∧ attached=true
    (¬(refuse ∧ release)) ∧ ((refuse ∨ release) ↔ limit) ∧
     (release ∧ title=false ↔ title=false ∧ doubt=true ∧ written=true ∧ overdue=true ∧ attached=true) := by
  dsimp only
  grind

--@ 42329 | 原执达员无权执行新令状而合格人员进一步保全后必须移交，占有移交证明另取决于先前令状是否已返回法院 | §47，原为constable，后为有权人员，动产，假定已有效继续执行，证明限原保全令
theorem officerHandover (qualified second returned possession certificate : Bool) :
    let transfer := qualified=false ∧ second=true
    let complete := ¬transfer ∨ (possession=true ∧ (returned=false ∨ certificate=true))
    (transfer ∧ ¬complete ↔ transfer ∧ (possession=false ∨ (returned=true ∧ certificate=false))) ∧
     (transfer ∧ possession=true ∧ returned=true → (complete ↔ certificate=true)) := by
  dsimp only
  grind

--@ 42330 42331 | 同一被告书面要求移走财物或看守，又要求财物原地保留以便交保，合理机会尚未届满时只能移走看守并留物 | §§48、49，已依法任命看守且财物在被告处，两份书面要求均有效，立即执行已不致不合理，未给合理交保机会可变
theorem keeperWithoutRemoval (removeRequest remainRequest opportunity removedGoods removedKeeper : Bool) :
    let first := removeRequest=false ∨ removedGoods=true ∨ removedKeeper=true
    let other := remainRequest=false ∨ opportunity=true ∨ removedGoods=false
    (removeRequest=true ∧ remainRequest=true ∧ opportunity=false →
     ((first ∧ other) ↔ removedGoods=false ∧ removedKeeper=true)) ∧
     (removedGoods=false ∧ removedKeeper=true → first ∧ other) := by
  dsimp only
  grind

--@ 42333 | 不能立即移走的动产保全，三日内存入州务卿或属固定装置时存入当地不动产登记处均可产生占有效力 | §50，两种认证副本齐备，州务卿处为适格第9编备案地，地方登记地正确，仅核该替代占有路径
theorem fixturesAlternative (elapsed : Nat) (state fixture registry : Bool) :
    let first := elapsed≤3 ∧ state=true
    let second := elapsed≤3 ∧ fixture=true ∧ registry=true
    ((first ∨ second) ∧ ¬first ↔ elapsed≤3 ∧ state=false ∧ fixture=true ∧ registry=true) ∧
     (elapsed≥4 → ¬(first ∨ second)) := by
  dsimp only
  grind


--@ 42335 | 卖价仍在执达员手中时可再保全，支付时留足所有保全额，既有余款最多因新保全额降至零 | c.223 §52，当事人同意或经法定估价出售，所有金额为同单位，后项有效且尚未付余款，数字为可付上限非必付额
theorem surplusAndIntervenor (gross existing later : Nat) :
    let former := gross-existing
    let after := gross-(existing+later)
    (former-after = min former later) ∧
     (after=former ↔ later=0 ∨ gross≤existing) := by
  dsimp only
  omega

--@ 42336 42337 42340 | 动产已被返还诉讼原告持有仍视作可继续保全，后保全不能因此缩减全物返还责任，法外方式受新权源例外影响 | §§53、54、57，合法连续保全之一在返还诉讼取物后，返还判决已生效与否另给；仅讨论原被告财产和指定程序，不以新权源作绝对准许
theorem repleviedControl (value : Nat) (newTitle listed judgment : Bool) (h : value>0) :
    let barred := newTitle=false ∧ listed=false
    let eligibleContinuation := listed=true ∧ newTitle=false
    let recovery := if eligibleContinuation ∧ judgment=true then value else 0
    (newTitle=false → (¬barred ↔ listed=true)) ∧
     (recovery=value ↔ listed=true ∧ newTitle=false ∧ judgment=true) := by
  dsimp only
  grind

--@ 42338 42339 42341 | 执达员死亡不把财物变为遗产，另行保全以合规副本交付时间而非签发时间起计；免职同样可触发后保全 | §§55、56、58，既有保全继续有效，动产未取走，书面证明及法定受领人已核，时间按事件序号，限定死亡与免职两类
theorem deathAndReattachment (made delivered now : Nat) (death removed : Bool) (h : made≤delivered) :
    let next := (death=true ∨ removed=true) ∧ delivered≤now
    let early := (death=true ∨ removed=true) ∧ made≤now
    let excluded := death=true
    (early ∧ ¬next ↔ (death=true ∨ removed=true) ∧ made≤now ∧ now<delivered) ∧
     (excluded ∧ ¬next ↔ death=true ∧ now<delivered) ∧
     (next → early) := by
  dsimp only
  grind

--@ 42342 | 执行令日期起三十日，保全县与判决县恰一在Nantucket才延至六十日；两县都在该地不延长 | §59，判决有利原告或反诉胜诉被告，未先解除，比较经过完整日，末日计入，不含执行中另行延续
theorem nantucketXor (days : Nat) (landN judgmentN : Bool) :
    let span := if landN≠judgmentN then 60 else 30
    let survives := days≤span
    (survives ∧ 30<days ↔ landN≠judgmentN ∧ 31≤days ∧ days≤60) ∧
     (landN=judgmentN → (survives ↔ days≤30)) := by
  dsimp only
  grind

--@ 42345 42346 42347 | 租赁权益保全可不进入土地，令状须列全部被告姓名与最后住址、回证须概述租赁物，且须向正确登记处存入认证材料 | §§62至64，限与后保全人对抗之必要条件，材料指认证令状副本和相关回证，完整名单为子集，未计时间优先
theorem leaseRecord (defendants identified : Nat) (description deposited enteredLand : Bool) :
    let papers := defendants=identified ∧ description=true
    let eligible := papers ∧ deposited=true
    let extra := eligible ∧ enteredLand=true
    (papers ∧ ¬eligible ↔ defendants=identified ∧ description=true ∧ deposited=false) ∧
     (eligible ∧ ¬extra ↔ eligible ∧ enteredLand=false) ∧
     (identified<defendants → ¬eligible) := by
  dsimp only
  grind

--@ 42348 42351 42352 | 特殊保全记录除当事人外另列登记权利人；同一土地若经联邦法院案件登记，登记机关仍负同样附加义务 | §§65、68、69，§67情形及报告完整，第三方姓名与当事人不重合，基础项包括被告、原告、法院与收件日期时分。非登记过失对效力的裁判
theorem titleIndex (holders added : Nat) (federal basic timeStamp : Bool) (h : added≤holders) :
    let duties := basic=true ∧ timeStamp=true ∧ added=holders
    let viaFederal := federal=true ∧ duties
    let viaState := federal=false ∧ duties
    ((viaFederal ∨ viaState) ↔ duties) ∧
     (basic=true ∧ timeStamp=true ∧ ¬duties ↔ basic=true ∧ timeStamp=true ∧ added<holders) := by
  dsimp only
  grind

--@ 42349 42346 | 三日内交存通常可追溯，但非被告善意有偿买受人对土地或原期超七年租赁不受交存前效力约束 | §§63、66，原权利人名称完整、最终正确交存，比较保全和交存之间取得权益的买受人与普通时间规则，天数与事件顺序分开
theorem purchaserDelay (days years : Nat) (land intervening : Bool) :
    let relation := days≤3 ∧ intervening=true
    let protectedBuyer := land=true ∨ 7<years
    let applies := relation ∧ ¬protectedBuyer
    (relation ∧ ¬applies ↔ days≤3 ∧ intervening=true ∧ (land=true ∨ 8≤years)) ∧
     (land=false ∧ years=7 → (applies ↔ relation)) := by
  dsimp only
  grind

--@ 42349 | 令状漏登记取得权利所用姓名，及时修正仍只从更正副本交存起算，原件日期到更正日期之间不被追补 | §66，土地、非被告善意有偿买受人，修正及时性独立认定，序号为取得和两次实际交存时刻，处理严格先后
theorem wrongOwner (initial amended acquired : Nat) (seasonable : Bool) (h : initial≤amended) :
    let naive := initial≤acquired
    let corrected := seasonable=true ∧ amended≤acquired
    (naive ∧ ¬corrected ↔ initial≤acquired ∧ (seasonable=false ∨ acquired<amended)) ∧
     (corrected → naive) := by
  dsimp only
  grind

--@ 42350 42351 | 取得契据记载债务人为受托人已独立触发特别回证，实际信托无效不足以免略述土地和列明权利人，登记簿还须相应列名 | §§67、68，排除其他特别事由，已满足普通回证及登记，仅查对后保全人或善意有偿买受人的额外回证和登记簿义务
theorem trusteeName (deed trustValid description names indexed : Bool) :
    let returnNeeded := deed=true
    let incomplete := returnNeeded ∧ (description=false ∨ names=false)
    let missed := deed=true ∧ description=true ∧ names=true ∧ indexed=false
    let loose := deed=true ∧ trustValid=true
    (returnNeeded ∧ ¬loose ↔ deed=true ∧ trustValid=false) ∧
     (incomplete ∨ missed ↔ deed=true ∧ (description=false ∨ names=false ∨ indexed=false)) := by
  dsimp only
  grind

--@ 42354 | 解除在先负担须早于执行，由保全时未解除推定执行仍有负担会漏掉区间内清偿 | §70，保全时抵押未清、已知实际解除时点，未满足本条不排除其他清偿效力
theorem redeemedAtLevy (attached redeemed levy : Nat) (h : attached<redeemed) :
    let discharged := redeemed<levy
    let premature := redeemed<attached
    (discharged ∧ ¬premature ↔ attached≤redeemed ∧ redeemed<levy) ∧
     (redeemed=levy → ¬discharged) := by
  dsimp only
  omega

--@ 42355 42321 | 股票即使通过一般可执行性门槛，纯金钱损害赔偿民事诉讼仍不可保全 | §§42、71，固定其他豁免与适格令状，仅测试这两层，兼请求其他救济未推必可保全
theorem stockRestriction (executable damages otherRelief : Bool) :
    let barred := damages=true ∧ otherRelief=false
    let survived := executable=true ∧ ¬barred
    (executable=true ∧ ¬survived ↔ executable=true ∧ damages=true ∧ otherRelief=false) ∧
     (otherRelief=true → (survived ↔ executable=true)) := by
  dsimp only
  grind

--@ 42356 42357 | 可转让货权单证下禁止流通可解除保全障碍但未必允许强制交货；不可转让单据转让并通知则另保受让人 | §§72、73，适格交货、承运人仍占有、前手被诉，强交只检验特别障碍，非对交货发令授权
theorem baileeSplit (negotiable surrendered enjoined impounded transferredNotified : Bool) :
    let attach := negotiable=false ∨ surrendered=true ∨ enjoined=true
    let deliver := negotiable=false ∨ surrendered=true ∨ impounded=true
    let preserves := negotiable=false ∧ transferredNotified=true
    (attach ∧ ¬deliver ↔ negotiable=true ∧ surrendered=false ∧ enjoined=true ∧ impounded=false) ∧
     (preserves → attach ∧ deliver) := by
  dsimp only
  grind

--@ 42358 42359 42369 | 有效送达完整账目后十日内支付或足额提出均可，误以保全日为起点提前截断；明定排除类别不入此程序 | §§74、75、83A，已给合理期间内的合法要求，到期未支付也未有效提出者解除，排除类别为外部判断，未按旧转引猜测范围
theorem redeemTen (demand tender : Nat) (excluded full : Bool) (h : demand≤tender) :
    let eligible := excluded=false
    let keeps := eligible ∧ full=true ∧ tender≤demand+10
    let premature := eligible ∧ full=true ∧ tender≤10
    let dissolves := eligible ∧ (full=false ∨ demand+10<tender)
    (keeps ∧ ¬premature ↔ eligible ∧ full=true ∧ 10<tender ∧ tender≤demand+10) ∧
     (dissolves ↔ eligible ∧ ¬keeps) ∧
     (demand>10 → ¬premature) ∧
     (excluded=true → ¬keeps ∧ ¬dissolves) := by
  dsimp only
  grind

--@ 42359 | 已登记抵押或已提交融资声明，合理期间从保全书面通知起算，误从保全起算的误差精确取决于两时点差 | §75，排除§83A，设两次起算都适用同一外给合理期间上限，非制定固定日数，书面通知在保全后，账目和送达已核
theorem demandWindow (notice demand span : Nat) (recorded filed : Bool) (h : notice≤demand) :
    let start := if recorded || filed then notice else 0
    let window := start≤demand ∧ demand≤start+span
    (window ∧ span<demand ↔ (recorded=true ∨ filed=true) ∧ span<demand ∧ demand≤notice+span) ∧
     (notice=0 → (window ↔ demand≤span)) := by
  dsimp only
  grind

--@ 42360 | 要求并收取超过应收额，按超额部分另加年息百分之十二，一整年后按全额计息的误差恰是应收本金的百分之十二 | §76，非§83A，整年无复利取整问题，金额以百分之一货币单位再乘百表达，实际超收成立
theorem excessInterest (owed received : Nat) (h : owed<received) :
    let correct := 112*(received-owed)
    let wrong := 100*(received-owed)+12*received
    (wrong=correct+12*owed) ∧
     (wrong=correct ↔ owed=0) := by
  dsimp only
  omega

--@ 42361 42367 | 赎后变卖先扣费再优先返本息，按法院命令支付路径以可分配净款为输入，二者还本息后的余额相同 | §§77、82，均非§83A，两种程序各自成立，固定同一净额和本息，第二条仅余额抵债，不把§77扣费另植入§82
theorem redemptionWaterfall (proceeds cost due : Nat) :
    let net := proceeds-cost
    let first := min net due
    let residual := net-first
    (first+residual=net) ∧ (residual=proceeds-(cost+due)) ∧
     (residual>0 ↔ cost+due<proceeds) := by
  dsimp only
  omega

--@ 42362 42368 | 未胜诉仍得留物，若依法应还额上限比实际赎付低，两条留物路径在较低与较高本金之间才分离 | §§78、83，分别假设普通赎付和依命令支付，非§83A，利息统一外给，仅比授权门槛；§78按应负额封顶的读法，未主张同一事实必出现不同合法付款
theorem failedClaimRetention (paid liable interest repaid : Nat) :
    let direct := repaid<min paid liable+interest
    let ordered := repaid<paid+interest
    (direct → ordered) ∧
     (ordered ∧ ¬direct ↔ liable+interest≤repaid ∧ repaid<paid+interest) ∧
     (paid≤liable → (direct ↔ ordered)) := by
  dsimp only
  omega

--@ 42363 42365 42366 | 担保权人可被传唤查问，债权人否认有效性并请求方触发陪审义务；有效结论支持费用，付款命令仍可裁量 | §§79至81，已主张法定担保且传问，非§83A，审查或陪审二途分别假定已经妥善裁定，裁定有效后金额已查明，未依命令支付包括未及时提出
theorem lienTrial (denies motion valid orders nonpay : Bool) :
    let jury := denies=true ∧ motion=true
    let byExam := ¬jury ∧ valid=true
    let byVerdict := jury ∧ valid=true
    let costs := byExam ∨ byVerdict
    let voided := costs ∧ orders=true ∧ nonpay=true
    (costs ↔ valid=true) ∧
     (costs ∧ ¬voided ↔ valid=true ∧ (orders=false ∨ nonpay=false)) ∧
     (byVerdict ↔ denies=true ∧ motion=true ∧ valid=true) := by
  dsimp only
  grind

--@ 42370 42293 | 化名不妨碍送达不足异议，法院可撤销旧程序并准许新送达，与无偏见驳回是分开的补救路径 | §§19、84，确不知名，被告提出送达不足动议，是否采纳及选哪一路另给，模拟同一处置两选项，未排除其他程序
theorem defectRemedy (sufficient motion accept cure : Bool) :
    let relief := sufficient=false ∧ motion=true ∧ accept=true
    let retry := relief ∧ cure=true
    let dismiss := relief ∧ cure=false
    ((retry ∨ dismiss) ↔ relief) ∧
     (sufficient=true → ¬retry ∧ ¬dismiss) ∧
     (retry → ¬dismiss) := by
  dsimp only
  grind


--@ 29925 | 担保人间协议禁止转让或约定转让构成违约，不会仅凭该约定阻止债务人对担保物权利的转让生效 | c.106 §9-401(a)(b)，除明列特殊条款，州外法冲突另核，其他适用法律是否允许外给，不判断是否产生违约后果或可备案性
theorem prohibitedTransfer (otherwise prohibited defaultTrigger : Bool) :
    let effective := otherwise=true
    let mistaken := effective ∧ prohibited=false ∧ defaultTrigger=false
    (¬(effective ↔ mistaken) ↔ otherwise=true ∧ (prohibited=true ∨ defaultTrigger=true)) ∧
     (otherwise=false → ¬effective ∧ ¬mistaken) := by
  dsimp only
  grind

--@ 42369 | 旧款号无法自行计算可登记性，分别赋予两种分类，只有其余门槛已齐的个案在两种假设下程序入口相异 | §83A，第74至83条程序的范围检查，不擅将旧§9-401(1)(b)改写成新款号，分类不同不是两种判决并存
theorem unresolvedExclusion (prerequisites oldClass proposedClass : Bool) :
    let first := prerequisites=true ∧ oldClass=false
    let other := prerequisites=true ∧ proposedClass=false
    (¬(first ↔ other) ↔ prerequisites=true ∧ oldClass≠proposedClass) ∧
     (first ∧ ¬other ↔ prerequisites=true ∧ oldClass=false ∧ proposedClass=true) := by
  dsimp only
  grind

--@ 42372 | 胜诉后可在上诉期限内或上诉待决期间申请及物保全，准予后提出足额合规保证书并备案则停止该程序及撤销相关禁令 | §86A，限高等法院、原告已动议，财产属可及类别；保证书含可发执行令之日后三十日内付款及经准许保证人，无涉残缺法院列举
theorem appealSecurity (beforeDeadline appeal granted proper filed : Bool) :
    let timing := beforeDeadline=true ∨ appeal=true
    let endRelief := timing ∧ granted=true ∧ proper=true ∧ filed=true
    (timing ∧ granted=true ∧ ¬endRelief ↔ timing ∧ granted=true ∧ (proper=false ∨ filed=false)) ∧
     (beforeDeadline=false ∧ endRelief → appeal=true) := by
  dsimp only
  grind

--@ 42373 42374 | 债务人及全部保全债权人书面同意可进入自愿出售，少一人同意时易损动产经申请转估价程序 | §§87、88，适格易损动产及利害关系人，已排除担保权例外，人数按互异书面答复，未推必然卖出
theorem perishableConsent (total signatures : Nat) (debtor applies : Bool) (h : signatures≤total) :
    let consent := signatures=total ∧ debtor=true
    let appraisal := ¬consent ∧ applies=true
    (appraisal ↔ applies=true ∧ (signatures<total ∨ debtor=false)) ∧
     (consent ∨ appraisal ↔ consent ∨ applies=true) ∧
     (signatures+1=total ∧ applies=true → appraisal) := by
  dsimp only
  grind

--@ 42375 42378 | 估值通知须送其余全部当事人，州外被告无州内律师且无州内住所时须改用扣留时占有人的法定送达方式 | §§89、90，一名符合州外分支者，通知为书面，其他人含合格律师，无错误受领
theorem appraisalNotice (others served : Nat) (home homeCopy possessor : Bool) :
    let defendant := (home=true ∧ homeCopy=true) ∨ (home=false ∧ possessor=true)
    let complete := others=served ∧ defendant
    (home=false → (complete ↔ others=served ∧ possessor=true)) ∧
     (home=true ∧ homeCopy=false → ¬complete) ∧
     (served<others → ¬complete) := by
  dsimp only
  grind

--@ 42375 42379 42250 | 债权人、债务人各缺选时由执达员补足，一般估价始终三人；非合伙共有人申请则由该共有人替债务人占一席 | §§89、91、102，估价人员均无利害、有专业能力并宣誓。共有人已依要求选定，未解其拒不选定的情况
theorem threeAppraisers (creditor debtor coowner partnership : Bool) :
    let c := if creditor then 1 else 0
    let b := if debtor then 1 else 0
    let official := 1+(1-c)+(1-b)
    let special := coowner=true ∧ partnership=false
    let ownerSeat := if special then 1 else b
    let admin := if special then 1+(1-c) else official
    (c+b+official=3) ∧ (c+ownerSeat+admin=3) ∧
     (special ∧ debtor=false → admin+1=official) := by
  dsimp only
  grind

--@ 42380 42381 42373 | 易损性获估价人肯定后，债务人请求并交估价现款或附双保证人的合格保证书即可取回，否则变卖，扣费用后款项仍受保全 | §§92、93、87，普通债务人，担保权不阻碍，判决请求时限已列入保证条款，出售额不小于费用
theorem saleOrReturn (sureties price charges : Nat) (request deposit bond : Bool) (h : charges≤price) :
    let take := request=true ∧ (deposit=true ∨ bond=true ∧ 2≤sureties)
    let held := if take then 0 else price-charges
    (¬take ↔ request=false ∨ (deposit=false ∧ (bond=false ∨ sureties<2))) ∧
     (held>0 ↔ ¬take ∧ charges<price) := by
  dsimp only
  grind

--@ 42382 42383 | 保全债权人均可因保证书违约起诉，败诉费用执行仅针对实际起诉者，非参加者不因享有诉权被列入 | §§94、95，已经退缴首件保全令所附保证书，违约已发生，一名原保全债权人，未另行介入
theorem bondLitigants (forfeited attaching joined defenseWins : Bool) :
    let canSue := forfeited=true ∧ attaching=true
    let owes := canSue ∧ joined=true ∧ defenseWins=true
    (canSue ∧ defenseWins=true ∧ ¬owes ↔ canSue ∧ defenseWins=true ∧ joined=false) ∧
     (joined=false → ¬owes) := by
  dsimp only
  grind

--@ 42385 42386 42249 | 售得或估值金额必须给在先保全留足余款，保证之诉拆为两张执行令时逐张只核上限仍可合计超支 | §§97、98、101，金额不重叠，已听审，其他受偿资格均具备，比较售款或保证额的共同保留数值条件，不预测裁量分配
theorem priorReserve (pool priority first second : Nat) :
    let joint := priority+first+second≤pool
    let one := priority+first≤pool
    let two := priority+second≤pool
    (joint → one ∧ two) ∧
     (one ∧ two ∧ ¬joint ↔ priority+max first second≤pool ∧ pool<priority+first+second) ∧
     (pool=100 ∧ priority=40 ∧ first=40 ∧ second=40 → one ∧ two ∧ ¬joint) := by
  dsimp only
  omega

--@ 42387 42248 | 未共同起诉的受益债权人即便在终局前申请介入，也可能因本人诉因距起诉超过一年而不能获判或执行 | §§99、100，年界按真实周年时点外给，申请及其他条件齐，分开程序与受偿，不处理日期顺延
theorem interventionClock (anniversary commenced moved finality : Nat) :
    let intervention := moved<finality
    let eligible := intervention ∧ commenced≤anniversary
    (intervention ∧ ¬eligible ↔ moved<finality ∧ anniversary<commenced) ∧
     (commenced=anniversary → (intervention ↔ eligible)) ∧
     (moved=finality → ¬intervention) := by
  dsimp only
  grind

--@ 42251 42252 42253 | 请求估价共有人以双保保证取得标的，支付被告份额估价款任何正数触发质押，未赎回才走出售，解除则另查返还 | §§103至105，足额且条款合规，已经交付而未处置，出售仅考察保全持续分支，未解付款后又解除的优先冲突
theorem ownerPledge (sureties paid : Nat) (bond redeemed dissolved : Bool) :
    let delivered := bond=true ∧ 2≤sureties
    let restore := delivered ∧ dissolved=true
    let canSell := delivered ∧ dissolved=false ∧ paid>0 ∧ redeemed=false
    (¬(canSell ∧ restore)) ∧
     (delivered ∧ ¬restore ∧ ¬canSell ↔ delivered ∧ dissolved=false ∧ (paid=0 ∨ redeemed=true)) := by
  dsimp only
  grind

--@ 42254 42255 | 后位权利人必须非原案当事人并在终局前申请，另须宣誓和有担保的保证书或具结，不足其中一个就有程序缺口 | §§106、107，已主张真实应付或起诉时届期方面的法定争点，申明内容完整，担保合格
theorem juniorPetition (petition judgment : Nat) (party sworn bond recognizance : Bool) :
    let standing := party=false ∧ petition<judgment
    let complete := standing ∧ sworn=true ∧ (bond=true ∨ recognizance=true)
    (standing ∧ ¬complete ↔ standing ∧ (sworn=false ∨ (bond=false ∧ recognizance=false))) ∧
     (petition=judgment → ¬complete) := by
  dsimp only
  grind

--@ 42256 42257 42259 | 原债务在起诉时未届期或不正当才触发该条部分或全部解除；仅有时效或书面形式抗辩且其余正当应付时，不因该抗辩解除 | §§108至110，后位人申请程序，实体应付和届期认定独立于原被告抗辩或原案裁判，排除其他解除依据
theorem technicalDefense (unjust premature technical priorLoss : Bool) :
    let relief := unjust=true ∨ premature=true
    let maintained := unjust=false ∧ premature=false
    let wrong := relief ∨ technical=true ∨ priorLoss=true
    (wrong ∧ ¬relief ↔ maintained ∧ (technical=true ∨ priorLoss=true)) ∧
     (maintained ∧ technical=true → ¬relief) := by
  dsimp only
  grind

--@ 42260 42262 | 对保全的审查不论撤销或维持都阻却申请人再诉该项欺诈，而酌定保全人损害赔偿限维持时 | §§111、113，限终结裁判两种结果，同一保全申请人与实施保全方，仅对该欺诈或欺骗，双方合理费用另论
theorem inquiryJudgment (valid vacated sameFraud : Bool) (h : ¬(valid=true ∧ vacated=true)) :
    let bar := (valid=true ∨ vacated=true) ∧ sameFraud=true
    let damages := valid=true
    (bar ∧ ¬damages ↔ vacated=true ∧ sameFraud=true) ∧
     (damages ∧ sameFraud=true → bar) := by
  dsimp only
  grind

--@ 42261 42256 | 原案转移时审查随移，移至高等法院或最高司法法院后若有事实争点动议即须陪审 | §§112、108，审查仍待决，门槛以审理审查的法院为准，原院无此特别授权不排除其他法源
theorem inquiryTransfer (transfer originalHigh newHigh fact motion : Bool) :
    let forum := if transfer then newHigh else originalHigh
    let jury := forum=true ∧ fact=true ∧ motion=true
    let fixed := originalHigh=true ∧ fact=true ∧ motion=true
    (¬(jury ↔ fixed) ↔ transfer=true ∧ originalHigh≠newHigh ∧ fact=true ∧ motion=true) ∧
     (transfer=false → (jury ↔ fixed)) := by
  dsimp only
  grind

--@ 42264 42322 | 可算金额超请求加合理利息费用上限，与听审后必须缩减、解除或释放部分财产的门槛相同；不可算金额转看过度或不合理认定 | §§42A、114，适格书面动议、送达各方及简易听审均齐，金额类别互斥完备，令状其他条件另查
theorem amountReview (claim additional attachment : Nat) (calculable excessive : Bool) :
    let barred := calculable=true ∧ claim+additional<attachment
    let remedy := barred ∨ (calculable=false ∧ excessive=true)
    (remedy ∧ ¬barred ↔ calculable=false ∧ excessive=true) ∧
     (calculable=true ∧ attachment=claim+additional → ¬remedy) := by
  dsimp only
  grind

--@ 42263 42265 | 土地保全续记从实际续记时重新起六年，提前续记不将未用期间另行累加，届满可依法自动失效 | §§113A、114A，假设申请合格且登记官实际在期内续记一次，无另一解除或续记，数字为整周年界，期满即不再计有效
theorem sixYearReset (renew now : Nat) (h : renew<6) :
    let realLimit := renew+6
    let stacked := 12
    (now<stacked ∧ ¬now<realLimit ↔ renew+6≤now ∧ now<12) ∧
     (realLimit<stacked) ∧
     (renew=5 ∧ now=11 → now<stacked ∧ ¬now<realLimit) := by
  dsimp only
  omega

--@ 42266 42342 | 被告反诉获胜适用执行令日期后保全期间，原告对反诉获胜则须上诉救济穷尽且维持才依败诉路径解除 | §§115、59，反诉项下已保全，同一反诉结果互斥，普通县与执行令分支已具备，无其他提前解除
theorem counterclaimResult (elapsed : Nat) (counterWins exhausted upheld : Bool) :
    let stillHeld := counterWins=true ∧ elapsed≤30
    let defeated := counterWins=false ∧ exhausted=true ∧ upheld=true
    ¬(stillHeld ∧ defeated) ∧
     (¬stillHeld ∧ ¬defeated ↔ (counterWins=true ∧ 30<elapsed) ∨
     (counterWins=false ∧ (exhausted=false ∨ upheld=false))) := by
  dsimp only
  grind

--@ 42267 | 被告不动产保全未送达时，记录内有按令通知且落在法院延展期间才会改变统一六十日算法的结论 | §115A，期限均已届满后回看，法院准许的额外日数已知，起诉日为零，通知方式是否符令另给
theorem noticeExtension (elapsed extra : Nat) (served recorded proper : Bool) :
    let rigid := served=false ∧ ¬(recorded=true ∧ proper=true ∧ elapsed≤60)
    let actual := served=false ∧ ¬(recorded=true ∧ proper=true ∧ elapsed≤60+extra)
    (actual → rigid) ∧
     (rigid ∧ ¬actual ↔ served=false ∧ recorded=true ∧ proper=true ∧ 60<elapsed ∧ elapsed≤60+extra) := by
  dsimp only
  grind


--@ 42269 | 债务人于执行扣取前死亡，及时申请且获州内遗产管理时解除保全，生前已让与部分仍例外 | c.223 §116，一周年界由日历外给，申请发生在身故后，期限约束申请日而非授权日，分割金额代表对应财产份额
theorem debtorDeath (total conveyed applied anniversary granted : Nat) (beforeExecution : Bool) (h : conveyed≤total ∧ applied≤granted) :
    let gate := beforeExecution=true ∧ applied≤anniversary
    let released := if gate then total-conveyed else 0
    let delayed := if gate ∧ granted≤anniversary then total-conveyed else 0
    (released>delayed ↔ gate ∧ anniversary<granted ∧ conveyed<total) ∧
     (gate → released+conveyed=total) ∧ (delayed>0 → applied≤anniversary) := by
  dsimp only
  grind

--@ 42270 42271 42272 | 遗产代理要求以前已售财产，净款留在执行人员还是已付给胜诉债权人决定追索对象，总净款不变；被诉者均不得据对遗产请求反诉 | §§117至119，符合§116的遗产代表，动产已先售，已付时假设全额转付净额，依法费用，反诉仅限被列的请求
theorem proceedsRouting (price costs : Nat) (paid estateClaim : Bool) :
    let net := price-costs
    let officer := if paid then 0 else net
    let creditor := if paid then net else 0
    let counterBar := estateClaim=true ∧ (paid=false ∨ paid=true)
    (officer+creditor=net) ∧
     (creditor>0 ↔ paid=true ∧ costs<price) ∧
     (counterBar ↔ estateClaim=true) := by
  dsimp only
  grind

--@ 42275 42289 | 保证书由他人代签须审查不由当事人自签的正当理由，普通保证人须列资力，不动产另列镇名，适格保证公司可免后两项 | §§121、133，申请为书面且姓名住址已列，区分代签人与拟任保证人，正当理由由审批人认定，不推出必准
theorem bondDelegation (outsider reason company assets townIfLand : Bool) :
    let signer := outsider=false ∨ reason=true
    let details := company=true ∨ (assets=true ∧ townIfLand=true)
    let form := signer ∧ details
    (signer ∧ ¬form ↔ signer ∧ company=false ∧ (assets=false ∨ townIfLand=false)) ∧
     (company=true ∧ outsider=true → (form ↔ reason=true)) := by
  dsimp only
  grind

--@ 42276 42277 | 合格保证书获批十日内备案才完成这项按期解除手续，被告最终胜诉才触发保证公司保费与审批费用计入诉讼费 | §§122、123，保证公司出具，其他解除条件已满足，保费和审批费用已支付，仅论按期备案路径，未裁定迟报能否补救
theorem filingBeforeCosts (filing premium fees : Nat) (filed won : Bool) :
    let timely := filed=true ∧ filing≤10
    let taxable := if timely ∧ won=true then premium+fees else 0
    (taxable>0 ↔ filed=true ∧ filing≤10 ∧ won=true ∧ 0<premium+fees) ∧
     (filed=false → taxable=0) := by
  dsimp only
  grind

--@ 42278 42277 | 按期备案解除后才启动且落在自保全起四个月内的无力清偿程序，相关方提示可触发等待，担保人免责还须债务人实际免责 | §§123、124，假设该州法程序可用且债权可被解除，未对联邦破产适用性下结论，实际四月界外给，利害人已提示
theorem insolvencySequence (filed started deadline : Nat) (discharge : Bool) :
    let waitRequired := filed<started ∧ started≤deadline
    let released := waitRequired ∧ discharge=true
    (waitRequired ∧ ¬released ↔ filed<started ∧ started≤deadline ∧ discharge=false) ∧
     (started=filed ∨ deadline<started → ¬released) := by
  dsimp only
  grind

--@ 42279 42280 | 对担保金额的认可可免估价但不自动批准保证人，需估价时先由申请人付费，终局胜诉还须核费证明备案才可计费 | §§125、126，假设同意金额时实际免估价，免估价则无估价支出，金额认可与选任适格独立，费用含审批人与估价人
theorem appraisalCosts (magistrate appraisers : Nat) (valueAgreed sureties won certified : Bool) :
    let canSkip := valueAgreed=true
    let approved := canSkip ∧ sureties=true
    let actual := magistrate+(if canSkip then 0 else appraisers)
    let taxable := if won && certified then actual else 0
    (canSkip ∧ ¬approved ↔ valueAgreed=true ∧ sureties=false) ∧
     (won=true ∧ taxable<actual ↔ won=true ∧ certified=false ∧ 0<actual) ∧
     (taxable>magistrate ↔ won=true ∧ certified=true ∧ valueAgreed=false ∧ 0<appraisers) := by
  dsimp only
  grind

--@ 42279 | 被告在执行令签发前申请释放特定财产，申请通知最低二十四小时，法官命令更早时以较长者为准，县外原告另通知执行人员 | §125，非连续保全，无书面放弃、先行同意，复制件内容已足，小时整数
theorem hearingHours (hours directed : Nat) (inCounty creditor officer : Bool) :
    let recipient := if inCounty then creditor else officer
    let valid := recipient=true ∧ 24≤hours ∧ directed≤hours
    (valid ↔ recipient=true ∧ max 24 directed≤hours) ∧
     (recipient=true ∧ 24≤hours ∧ ¬valid ↔ recipient=true ∧ 24≤hours ∧ hours<directed) ∧
     (inCounty=false ∧ officer=false → ¬valid) := by
  dsimp only
  grind

--@ 42281 42277 42279 | 登记权利人终判前循担保估价程序解除，保证书限值与可满足判额中较小者；终判后一年内另诉确权与解除时点分开 | §§127、123、125，§§67、68土地，另查审批后十日内备案要求，保证值已固定，确权胜诉时才测支付，不含占有执行
theorem recordOwnerAction (delay filed finality action anniversary : Nat) :
    let dissolved := delay≤10 ∧ filed<finality
    let timely := finality≤action ∧ action≤anniversary
    (dissolved ∧ ¬timely ↔ delay≤10 ∧ filed<finality ∧
      (action<finality ∨ anniversary<action)) ∧
     (delay=11 ∧ filed<finality → ¬dissolved) ∧
     (∀ value award : Nat, min value award≤value ∧
       (value≤award → min value award=value)) := by
  dsimp only
  refine ⟨by omega, by omega, ?_⟩
  intro value award
  omega

--@ 42282 42283 | 多被告案中个人财产被保全者可按保全额以上交现款替代；若改用保证书，只有针对本人单独或连带的判决可触发 | §§128、129，仅本人全部财产保全的金额门槛和保证书责任范围，现金与保证为两种替代安排
theorem depositForOne (amount deposit : Nat) (alone joint others : Bool) :
    let cash := amount≤deposit
    let triggered := alone=true ∨ joint=true
    let loose := triggered ∨ others=true
    (cash ∧ ¬triggered ∧ loose ↔ amount≤deposit ∧ alone=false ∧ joint=false ∧ others=true) ∧
     (deposit=amount → cash) := by
  dsimp only
  grind

--@ 42284 42277 | 执达员收到书记官证明即可进入动产释放免责路径，证明仅述已备案一份意在解除的保证书，不能由此推导十日内合规备案 | §§129A、123，确已放行动产，证明来源及表述合格，保证书实际已交，审批及交付时差独立输入，不裁定迟交效果
theorem certificateReliance (days : Nat) (certified approved : Bool) :
    let defense := certified=true
    let timely := approved=true ∧ days≤10
    (defense ∧ ¬timely ↔ certified=true ∧ (approved=false ∨ 10<days)) ∧
     (days=11 ∧ certified=true → defense ∧ ¬timely) := by
  dsimp only
  grind

--@ 42286 42287 | 申请书于四个月内递交后法院任命接管人，未裁定延续才解除；此后未清偿、未分完且无替代保证不得撤案解任 | §§130、131，州内有权法院任命接管该财产，四月界外给，保证指先经通知听审核定并在撤案前交存
theorem receiverSafeguard (complaint cutoff appointed : Nat) (continued distributed paid deposit : Bool) (h : complaint≤appointed) :
    let dissolved := complaint≤cutoff ∧ continued=false
    let block := dissolved ∧ distributed=false ∧ paid=false ∧ deposit=false
    (dissolved ∧ cutoff<appointed ↔ complaint≤cutoff ∧ continued=false ∧ cutoff<appointed) ∧
     (dissolved ∧ ¬block ↔ dissolved ∧ (distributed=true ∨ paid=true ∨ deposit=true)) ∧
     (appointed≤cutoff ∧ continued=false → dissolved) := by
  dsimp only
  grind

--@ 42288 42346 | 两个原被保全地块，部分解除文书只识别其一时另一仍未由此解除；须在原回证登记县区登记 | §§132、63，同一区内两地块，适格签署及确认，无书记官证书或其他解除事由，比较登记手续齐备的覆盖范围
theorem partialRelease (registered first second : Bool) :
    let one := registered=true ∧ first=true
    let two := registered=true ∧ second=true
    (¬(one ↔ two) ↔ registered=true ∧ first≠second) ∧
     (one ∧ ¬two ↔ registered=true ∧ first=true ∧ second=false) := by
  dsimp only
  grind


--@ 42073 | 考试委员会五席至少覆盖四县，补齐最后一席时，前三种县数的结果可准确区分 | c.221 §35，其余四人各居一县，已有不同县数为一至四，只检验地域组成，空缺任命权限分开
theorem countyDiversity (counties : Nat) (newCounty : Bool) :
    let finalCount := counties + if newCounty then 1 else 0
    (4≤finalCount ↔ 4≤counties ∨ counties=3 ∧ newCounty=true) ∧
     (counties≤2 → finalCount<4) ∧ (counties=4 → 4≤finalCount) := by
  dsimp only
  grind

--@ 42074 42075 | 普通教育考试豁免与二战服役免大学修习要求相互独立，不可把服役本身编码成免专业考试 | §§36、36A，纯法条两项豁免，其他教育条件及最高司法法院规则另查，学年为合格高中课程已完成年数
theorem generalEducation (years : Nat) (graduate entrance veteran : Bool) :
    let general := graduate=true ∨ entrance=true ∨ years≥2
    let college := veteran=true
    (college ∧ ¬general ↔ veteran=true ∧ graduate=false ∧ entrance=false ∧ years<2) ∧
     (general ∧ ¬college ↔ veteran=false ∧ (graduate=true ∨ entrance=true ∨ years≥2)) := by
  dsimp only
  grind

--@ 42074 42076 | 无应试次数上限不等于重报免交费，每增加一项应试申请增八百美元，分数外送每次另二十五美元 | §§36、37，纯法条费项，不含附加费与电脑，假设每次重考均另立申请，无减免
theorem examRepetition (attempts transfers : Nat) :
    let base := 800*attempts+25*transfers
    (800*(attempts+1)+25*transfers=base+800) ∧
     (800*attempts+25*(transfers+1)=base+25) ∧
     (800*attempts+25*(transfers+32)=800*(attempts+1)+25*transfers) := by
  dsimp only
  omega

--@ 42076 43982 | 首次考试申请八百加通常民事附费十五，电脑使用另七十五，专因法定残障获准者不收该项；误免十五会低估 | §37、c.262 §4C，已另立案号、非小额、无一般费用减免；仅核法院所收三项，残障方式资格独立认定，非供应商费用
theorem computerFee (computer accommodation : Bool) :
    let price := 800+15+(if computer && !accommodation then 75 else 0)
    (price=890 ↔ computer=true ∧ accommodation=false) ∧
     (price=815 ↔ computer=false ∨ accommodation=true) ∧
     (computer=true ∧ accommodation=true → price>800) := by
  dsimp only
  grind

--@ 42076 42078 | 固定合法居留且其余条件齐备，纯文义将公民或已作法定声明且无战争豁免者送入考试，移除国籍专属门槛改变的正是其余非公民 | §§37、38A，申请时年龄明显超过十八，仅比两个明列入口与 Griffiths 原则下的无国籍门槛对照，未断定现可办旧式声明或法院实际适用
theorem residentPetition (citizen declaration exempt other : Bool) :
    let literal := other=true ∧ (citizen=true ∨ (declaration=true ∧ exempt=false))
    let neutral := other=true
    (¬(literal ↔ neutral) ↔ other=true ∧ citizen=false ∧
     (declaration=false ∨ exempt=true)) ∧
     (declaration=true ∧ exempt=false → (neutral ↔ literal)) := by
  dsimp only
  grind

--@ 42076 42078 42077 | 已进入考试的合法居留非公民若尚未入籍，纯文义推荐门槛可与无国籍对照发生分离；法院另作否决会掩盖最终程序差异 | §§37、38A、38，考后品格及资历合格，固定无其他荐任障碍，独立比较法条模板下推荐、法院不另作决定和随后宣誓三层，非实际准入裁判
theorem recommendationBarrier (passed naturalized override sworn : Bool) :
    let recommended := passed=true ∧ naturalized=true
    let oldCourt := recommended ∧ override=false
    let neutralCourt := passed=true ∧ override=false
    let oathComplete := neutralCourt ∧ sworn=true
    (¬(oldCourt ↔ neutralCourt) ↔ passed=true ∧ naturalized=false ∧ override=false) ∧
     (passed=true ∧ naturalized=false ∧ override=true → ¬recommended ∧ (oldCourt ↔ neutralCourt)) ∧
     (oathComplete ∧ ¬oldCourt ↔ passed=true ∧ naturalized=false ∧ override=false ∧ sworn=true) := by
  dsimp only
  grind

--@ 42079 42076 | 外州执业者免试申请的千元收费与充分品格和专业证明后的准许裁量相分离，收费不保证满足门槛 | §§39、37，限公民及州最高司法机关执业且曾为当地居民，另向本州法院正式申请，纯法条核算，其他准入规则及附费另行
theorem motionFee (fees : Nat) (character qualifications allows : Bool) :
    let proper := character=true ∧ qualifications=true
    let accepted := proper ∧ allows=true
    (fees=1000 ∧ ¬accepted ↔ fees=1000 ∧ (character=false ∨ qualifications=false ∨ allows=false)) ∧
     (proper ∧ ¬accepted ↔ proper ∧ allows=false) := by
  dsimp only
  grind

--@ 42081 42082 42083 | 严重不当可触发除名但不等于已除名，除名后服务收费的特别分支与一个月内报告记录各看不同时间 | §§40至42，只看已被合法除名者的后续收费分支，服务和收款分别取时点，不含继续执业、招徕或冒名其他分支，除名即有记录
theorem removalSequence (removal service receipt reported monthEnd : Nat)
    (h : service≤receipt) :
    let post := removal<service ∧ service≤receipt
    let report := reported≤monthEnd
    (removal<receipt ∧ ¬post ↔ removal<receipt ∧ service≤removal) ∧
     (post ∧ ¬report ↔ removal<service ∧ monthEnd<reported) := by
  dsimp only
  omega

--@ 42081 | 有欺骗或专业失当等事由并不自动除名，受害人的损害责任与是否实际行使除名裁量分别处理 | §40，纯法条分支，伤害含因果联系，其他纪律程序和民事诉因要件另查
theorem misconductInjury (deceit malpractice gross injury remove : Bool) :
    let grounds := deceit=true ∨ malpractice=true ∨ gross=true
    let civil := grounds ∧ injury=true
    let removed := grounds ∧ remove=true
    (¬(civil ↔ removed) ↔ grounds ∧ injury≠remove) ∧
     (civil ∧ ¬removed ↔ grounds ∧ injury=true ∧ remove=false) := by
  dsimp only
  grind

--@ 42082 | 冒名执业初犯与再犯的罚金及监禁上限不同，条文二选一，不能推两者并科 | §41，定罪后正额单项罚金或监禁，美元及整月，未涵盖量刑其他法源
theorem subsequentSanctions (fine months : Nat) :
    let first := (fine≤100 ∧ months=0) ∨ (fine=0 ∧ months≤6)
    let later := (fine≤500 ∧ months=0) ∨ (fine=0 ∧ months≤12)
    (first → later) ∧
     (later ∧ ¬first ↔ (100<fine ∧ fine≤500 ∧ months=0) ∨
     (fine=0 ∧ 6<months ∧ months≤12)) ∧
     (fine>0 ∧ months>0 → ¬later) := by
  dsimp only
  omega

--@ 42085 42086 | 雇用拉客人招揽或提供雇用利益可引发本人不得出庭，已经出庭后法院认定并行使裁量才实际取消资格 | §§43、44，同一损害赔偿案件，律师本人构成所述行为，非一般广告；已登记出庭，法院另查救济
theorem runnerBar (employed solicits reward found discretion : Bool) :
    let prohibited := (employed=true ∧ solicits=true) ∨ reward=true
    let disqualified := prohibited ∧ found=true ∧ discretion=true
    (prohibited ∧ ¬disqualified ↔ prohibited ∧ (found=false ∨ discretion=false)) ∧
     (reward=true ∧ found=false → prohibited ∧ ¬disqualified) := by
  dsimp only
  grind

--@ 42087 42088 | 医院人员为律师招揽转递患者信息或试谈赔偿和负责人未持续醒目张贴属不同问题，张贴不消除前者 | §§44A、44B，医疗机构限医院雇员，患者索赔，同一单位不同义务主体，罚金仅负责人违反张贴义务的五百上限
theorem hospitalPosting (fine : Nat) (communicates purpose negotiates posted : Bool) :
    let staff := (communicates=true ∧ purpose=true) ∨ negotiates=true
    let fineGate := posted=false ∧ fine≤500
    (staff ∧ posted=true → ¬fineGate) ∧
     (fineGate ∧ ¬staff ↔ posted=false ∧ fine≤500 ∧ negotiates=false ∧
     (communicates=false ∨ purpose=false)) := by
  dsimp only
  grind

--@ 42089 | 执达人员为一方出庭或代拟程序文件不另需牟利意图，单纯建议起诉分支则须具备法定目的 | §45，适格警长、副警长或执达员，意图包括受雇追收或牟利，五十美元为条文定额
theorem officerCounsel (appearance papers advises intent : Bool) :
    let breach := appearance=true ∨ papers=true ∨ (advises=true ∧ intent=true)
    let strict := (appearance=true ∨ papers=true ∨ advises=true) ∧ intent=true
    let amount := if breach then 50 else 0
    (breach ∧ ¬strict ↔ (appearance=true ∨ papers=true) ∧ intent=false) ∧
     (amount=50 ↔ breach) := by
  dsimp only
  grind


--@ 42090 42094 | 公司对外代理与聘请律师处理自身事务须区分，专业执业例外及依法设立信用咨询公司的排除各自有效 | §§46、46D，只查替他人执业一项，专业资格已依法核，信用咨询限c.180为该目的设立，未断言公司可自行出庭
theorem corporateActivities (appears retains professional counseling : Bool) :
    let violation := appears=true ∧ professional=false ∧ counseling=false
    let confused := (appears=true ∨ retains=true) ∧ professional=false ∧ counseling=false
    (confused ∧ ¬violation ↔ appears=false ∧ retains=true ∧ professional=false ∧ counseling=false) ∧
     (professional=true ∨ counseling=true → ¬violation) := by
  dsimp only
  grind

--@ 42091 42104 | 外州律师单案获许可还须良好执业资格与互惠，若本人此前作为法官裁断同一程序，另受出庭禁止 | §§46A、52，非本州律师，境内特定待决案件，法条交集，不覆盖法院规则的其他要求
theorem formerJudge (standing permission reciprocal decided : Bool) :
    let visiting := standing=true ∧ permission=true ∧ reciprocal=true
    let passes := visiting ∧ decided=false
    (visiting ∧ ¬passes ↔ standing=true ∧ permission=true ∧ reciprocal=true ∧ decided=true) ∧
     (permission=true ∧ reciprocal=false → ¬passes) := by
  dsimp only
  grind

--@ 42092 42093 42094 | 非律师提供或要约提供法定债务统筹服务，信用咨询机构代理排除优先；私人律师申请禁令须至少三人，但州检察长可另行申请 | §§46B至D，特定个人，已满足债务人存款按比例清偿定义，排除律师协会和地区检察官等其他路径，禁令仅指申请管辖，不推实际签发
theorem poolInjunction (members : Nat) (provide offer exempt attorneyGeneral : Bool) :
    let conduct := (provide=true ∨ offer=true) ∧ exempt=false
    let standing := members≥3 ∨ attorneyGeneral=true
    let action := conduct ∧ standing
    (conduct ∧ ¬action ↔ conduct ∧ members≤2 ∧ attorneyGeneral=false) ∧
     (action ∧ members<3 ↔ conduct ∧ members<3 ∧ attorneyGeneral=true) ∧
     (exempt=true → ¬action) := by
  dsimp only
  grind

--@ 42095 | 使用通信技术的一至四户住宅交割，单靠住房净值授信不足以豁免，还须无贷款人产权保单且贷款人留存不转售 | §46E(a)，授信含贷款或额度且以该类住宅抵押，独占对价另给，其他交割要素已具，留存同时意味着不转售
theorem remoteClosing (families : Nat) (sole titlePolicy retain : Bool) :
    let dwelling := 1≤families ∧ families≤4
    let covered := dwelling ∧ ¬(sole=true ∧ titlePolicy=false ∧ retain=true)
    let crude := dwelling ∧ sole=false
    (covered ∧ ¬crude ↔ dwelling ∧ sole=true ∧ (titlePolicy=true ∨ retain=false)) ∧
     (5≤families → ¬covered) := by
  dsimp only
  grind

--@ 42095 | 非律师可受指导核查签署确认手续，不能据此管理交割或代拟转让契据；持续违规与私人受损风险开启不同救济路径 | §46E(b)(c)，属定义内交割，比较三项行为，指导或监督由合法执业律师提供。检察长持续性包括模式或惯例，私人有受影响权利
theorem supervisingClosing (supervised directs drafts pattern adverse : Bool) :
    let breach := supervised=false ∨ directs=true ∨ drafts=true
    let publicSuit := breach ∧ pattern=true
    let privateSuit := breach ∧ adverse=true
    (supervised=true → (breach ↔ directs=true ∨ drafts=true)) ∧
     (¬(publicSuit ↔ privateSuit) ↔ breach ∧ pattern≠adverse) := by
  dsimp only
  grind

--@ 42100 42101 | 律师有效留置权存在时，州或地方政府向委托人结清通常免责，付款前财务主管已收书面主张时例外；不把政府免责误作留置权从未成立 | §§50、50A，律师在已授权启动程序中出庭，合理费用、同一请求，支付为全部或和解，非处理其他抗辩
theorem publicSettlement (authorized appearance payment notice : Bool) :
    let lien := authorized=true ∧ appearance=true
    let discharge := lien ∧ payment=true ∧ notice=false
    (lien ∧ payment=true ∧ ¬discharge ↔ lien ∧ payment=true ∧ notice=true) ∧
     (discharge → lien) := by
  dsimp only
  grind

--@ 42100 42102 | 律师或委托人可请求确定留置权，法定另定费用计算方式时退出本路径，简易程序不能削减已有宪法陪审权 | §§50、50B，已建立留置权且有权法院审理，假设§50B适用于此项请求，宪法权利存在与否另核
theorem summaryJury (client lawyer special jury rightPreserved : Bool) :
    let route := (client=true ∨ lawyer=true) ∧ special=false
    let valid := route ∧ (jury=false ∨ rightPreserved=true)
    (route ∧ ¬valid ↔ route ∧ jury=true ∧ rightPreserved=false) ∧
     (special=true → ¬route) := by
  dsimp only
  grind

--@ 42103 | 律师无理拖欠代收款，自要求起按法定利息五倍而非本金五倍；把要求前期间也纳入会多算其利息五倍 | §51，委托人已要求且拖欠无理，利息额由合法外部算法给出并可按前后期相加，同一单位，不设年率
theorem interestBase (prior accrued : Nat) :
    let right := 5*accrued
    let wrong := 5*(prior+accrued)
    (wrong-right=5*prior) ∧ (wrong=right ↔ prior=0) := by
  dsimp only
  omega

--@ 42175 42176 | 刑案自费记录限无法院指定速记员且非大陪审，民案专员审理则另需具名申请，法院已有速记员并非两条共同排除条件 | §§91B、91C，分别为适格被告和审计官或专员前民事当事人，法院选定和宣誓另查，未论证据可采
theorem privateRecord (official grand motion named : Bool) :
    let criminal := official=false ∧ grand=false
    let civil := motion=true ∧ named=true
    (civil ∧ ¬criminal ↔ motion=true ∧ named=true ∧ (official=true ∨ grand=true)) ∧
     (criminal ∧ ¬civil ↔ criminal ∧ (motion=false ∨ named=false)) := by
  dsimp only
  grind

--@ 42177 | 法庭记录服务的非单案合同对列名交易对手设禁，法院或政府合同另排除；受损人才有此审查救济 | §91D，记录人员或主代理关系及交易对方适格，单案同价合理谈判另获保留，不推其他合同合法
theorem reportingContract (specific government relevant harmed : Bool) :
    let prohibited := specific=false ∧ government=false ∧ relevant=true
    let relief := prohibited ∧ harmed=true
    (prohibited ∧ ¬relief ↔ prohibited ∧ harmed=false) ∧
     (relevant=true ∧ harmed=true → (¬relief ↔ specific=true ∨ government=true)) := by
  dsimp only
  grind

--@ 42178 | 官方传译员不得收案件酬赠，庭外时段附加报酬须地区检察官请求及法院裁量同意；官员不可用仍可另聘 | §92，高等法院传译员，庭外指法院未开庭，费用由指定公共来源，非私人赠费合法化
theorem afterHours (outside request approves available gratuity : Bool) :
    let supplement := outside=true ∧ request=true ∧ approves=true
    let alternative := available=false
    let acceptable := supplement ∧ gratuity=false
    (supplement ∧ ¬acceptable ↔ supplement ∧ gratuity=true) ∧
     (alternative ∧ ¬supplement ↔ available=false ∧ (outside=false ∨ request=false ∨ approves=false)) := by
  dsimp only
  grind

--@ 42179 | 聋人或听障当事人及证人未请求不等于放弃，书面知情自愿明智放弃在有律师时还须其书面批准 | §92A第一段，法院程序且适格对象，个人签署与实质同意分别核，拒绝自动放弃算法
theorem noSilentWaiver (asked written informed represented approval : Bool) :
    let waiver := written=true ∧ informed=true ∧ (represented=false ∨ approval=true)
    let required := ¬waiver
    let mistaken := required ∧ asked=true
    (required ∧ ¬mistaken ↔ asked=false ∧
     (written=false ∨ informed=false ∨ (represented=true ∧ approval=false))) ∧
     (represented=true ∧ approval=false → required) := by
  dsimp only
  grind

--@ 42179 | 少年程序父母任一听障也有传译入口，即使其未作为当事人或证人，单核后两类恰漏此组合 | §92A第一段，限法院，听障事实外给，未有效放弃，家长主动提出与否不限，不另推聘几人
theorem juvenileParent (party witness juvenile parentA parentB : Bool) :
    let narrow := party=true ∨ witness=true
    let covered := narrow ∨ (juvenile=true ∧ (parentA=true ∨ parentB=true))
    (covered ∧ ¬narrow ↔ party=false ∧ witness=false ∧ juvenile=true ∧
     (parentA=true ∨ parentB=true)) ∧
     (juvenile=false → (covered ↔ narrow)) := by
  dsimp only
  grind

--@ 42179 | 对听障者执法询问答复，合格传译介入并自愿明智，或放弃且有法院特别认定两路径分立，单靠放弃不足 | §92A第二段，职务询问后在刑事程序不利使用，放弃有效性及法院特别认定另给，不把可过本门槛视为最终可用
theorem interrogationUse (assisted informed waived finding : Bool) :
    let ordinary := assisted=true ∧ informed=true
    let special := waived=true ∧ finding=true
    let allowed := ordinary ∨ special
    (waived=true ∧ ¬ordinary → (allowed ↔ finding=true)) ∧
     (¬(allowed ↔ ordinary ∧ special) ↔ (ordinary ∧ ¬special) ∨ (special ∧ ¬ordinary)) := by
  dsimp only
  grind

--@ 42179 | 已配传译团队不替代本案沟通能力认定，即使四人且位置和宣誓符合要求，缺适案认定仍不能通过取证门槛 | §92A第三段，Lozada 的四名辅助人员与缺失认定为事实锚点，其余取最有利假设，认定须依据传译员与听障者证言，不推自动重审
theorem lozadaGate (count : Nat) (location oath bothHeard finding : Bool) :
    let presence := 0<count
    let gate := presence ∧ location=true ∧ oath=true ∧ bothHeard=true ∧ finding=true
    (presence ∧ ¬gate ↔ 1≤count ∧
     (location=false ∨ oath=false ∨ bothHeard=false ∨ finding=false)) ∧
     (count=4 ∧ location=true ∧ oath=true ∧ finding=false → presence ∧ ¬gate) := by
  dsimp only
  grind

--@ 42179 | 认定传译不再有效时必须另配合格或中介传译，先前适案认定不能免除后续更换 | §92A第四段，更换者须符合条文资格和新程序要求，只查新任命类型
theorem newInterpreter (initial lost replacement intermediary : Bool) :
    let compliance := lost=false ∨ replacement=true ∨ intermediary=true
    let waivedByPrior := initial=true ∨ compliance
    (waivedByPrior ∧ ¬compliance ↔ initial=true ∧ lost=true ∧ replacement=false ∧ intermediary=false) ∧
     (lost=true → (compliance ↔ replacement=true ∨ intermediary=true)) := by
  dsimp only
  grind

--@ 42179 | 认证手语传译促成的沟通，只要客户有合理保密期待或不外传意图即可进入该特权；误按两者同时要求会遗漏两种单因情形 | §92A保密段，接受服务的客户、对指定接受者之外的披露，未涉及放弃或其他保密权限
theorem signConfidential (certified facilitated expectation intent : Bool) :
    let base := certified=true ∧ facilitated=true
    let actual := base ∧ (expectation=true ∨ intent=true)
    let strict := base ∧ expectation=true ∧ intent=true
    (actual ∧ ¬strict ↔ base ∧ expectation≠intent) ∧
     (strict → actual) := by
  dsimp only
  grind


--@ 42035 42062 42080 | 同年年内任命州级书记官与助理、县首席助理和当选县书记官，法定期满年依起算点分出第三、四、五、七年 | §§1、3、4，日期都在一月后，翌年一月一日与首个星期三只在年内差异；不含提前撤换及继任未就位延任
theorem termStarts (year : Nat) :
    let stateEnd := year+5
    let assistant := year+1+3
    let first := year+3
    let countyEnd := year+1+6
    (first<assistant ∧ assistant<stateEnd ∧ stateEnd<countyEnd) ∧
     (countyEnd-first=4) ∧ (assistant-first=1) := by
  dsimp only
  omega

--@ 42062 42099 42046 | Suffolk高等法院民刑两套助理编制分列，刑事统一庭专职在既有助理中指定一名，不使二十二加二十六的合计增加 | §§3、5、16A，按法定列数全配、指定已获许可，未推算实际人数。数字仅两组§5助理，不含最高司法法院
theorem suffolkSeats (criminal civil dedicated : Nat) :
    let valid := criminal=22 ∧ civil=26 ∧ dedicated≤1
    (valid → criminal+ civil=48 ∧ (criminal-dedicated)+civil+dedicated=48) ∧
     (criminal=23 ∧ civil=25 → criminal+civil=48 ∧ ¬valid) := by
  dsimp only
  omega

--@ 42080 42099 42112 | 首席与增设助理均须办公时间专任且不得间接执业，仅核办公期间会漏掉下班后执业 | §§4、5、5A，比较Essex一名首席及十一名§5助理，均已依法任命，仅这两类，合规人数按组内子集
theorem assistantPractice (first others active : Nat) :
    let appointed := first=1 ∧ others=11
    let compliance := appointed ∧ active=0
    (appointed ∧ ¬compliance ↔ first=1 ∧ others=11 ∧ 0<active) ∧
     (appointed → first+others=12) := by
  dsimp only
  omega

--@ 42129 42135 42099 | Middlesex从二十六名增设助理指定不同两人办衡平及刑事，两项附加合为书记官薪酬百分之十五，指定不增员 | §§5、6A、6G，已分别有效指定且两人不同，均在三年内，金额按百分数分子，不对基本工资转引作解释
theorem middlesexAssignments (salary other : Nat) :
    let equity := 5*salary
    let criminal := 10*salary
    (other+2=26 ↔ other=24) ∧ (criminal=2*equity) ∧
     (equity+criminal=15*salary) := by
  dsimp only
  omega

--@ 42130 42131 | Essex两个三年指定分别起算，刑事后来指定时两项津贴同时存在恰在刑事任期开始且衡平未届满期间 | §§6B、6C，同一书记官薪基为正，时间用指定周年同月同日，分别五和十个百分点，未提前终止
theorem essexDurations (equity crime now salary : Nat) (h : equity≤crime ∧ salary>0) :
    let e := if equity≤now ∧ now<equity+3 then 5*salary else 0
    let c := if crime≤now ∧ now<crime+3 then 10*salary else 0
    (e+c=15*salary ↔ crime≤now ∧ now<equity+3) ∧
     (equity+3≤crime → e+c<15*salary) := by
  dsimp only
  grind

--@ 42132 42141 | Norfolk与Bristol刑事助理由书记官指定，法院或书记官任一可解除；若两县各有一人，任一县撤职不会消除另一县津贴 | §§6D、6M，假设同额正薪基且原指定均在任，各县撤职事件独立，百分数分子，仅法条名义给付
theorem clerkRemoval (salary : Nat) (norCourt norClerk briCourt briClerk : Bool) (h : 0<salary) :
    let n := norCourt=true ∨ norClerk=true
    let b := briCourt=true ∨ briClerk=true
    let total := (if n then 0 else 10*salary)+(if b then 0 else 10*salary)
    (total=10*salary ↔ (n ∧ ¬b) ∨ (b ∧ ¬n)) ∧
     (total=0 ↔ n ∧ b) := by
  dsimp only
  grind

--@ 42141 42142 42143 | Bristol民事和衡平各五个百分点由州支付，两者同时指定才等于刑事十个百分点的名义县付额 | §§6M至6O，刑事指定存在，另两项各自指定独立，非推一人兼领或实际财政分担，薪额分子
theorem bristolPayers (salary : Nat) (civil equity : Bool) (h : 0<salary) :
    let statePaid := (if civil then 5*salary else 0)+(if equity then 5*salary else 0)
    let countyPaid := 10*salary
    (statePaid=countyPaid ↔ civil=true ∧ equity=true) ∧
     (statePaid≤countyPaid) := by
  dsimp only
  grind

--@ 42133 42134 42139 42140 42099 | Worcester十一与Hampden十二名额下若各留两名兼办其他指定事项，剩余人数相差一，两县的衡平刑事四项附加合计为两薪基之和的百分之十五 | §§5、6E、6F、6K、6L，法定全配且每县两人不同，其他职责由书记官指定，未另加薪，非占用全部工时，薪额按百分数分子
theorem extraAssignmentBudget (wageW wageH freeW freeH : Nat) :
    let w := 5*wageW+10*wageW
    let h := 5*wageH+10*wageH
    (freeW+2=11 ∧ freeH+2=12 → freeH=freeW+1 ∧ freeW+freeH=19) ∧
     (w+h=15*(wageW+wageH)) ∧
     (w<h ↔ wageW<wageH) := by
  dsimp only
  omega

--@ 42137 42138 | Plymouth衡平指定仅明写助理，刑事指定另明写依第五节任命；若限于明示文字，两种筛选的差额是非第五节助理 | §§6I、6J，同一县且符合其余条件，仅比较文义，不推其他职位必可任命，津贴按薪基分子
theorem plymouthRoutes (base : Nat) (assistant fifth : Bool) (h : 0<base) :
    let equity := assistant=true
    let criminal := assistant=true ∧ fifth=true
    let extra := (if equity then 5*base else 0)+(if criminal then 10*base else 0)
    (equity ∧ ¬criminal ↔ assistant=true ∧ fifth=false) ∧
     (extra=5*base ↔ assistant=true ∧ fifth=false) := by
  dsimp only
  grind

--@ 42144 42043 42048 | 副助理经指定有与助理相同监誓权，受指定可办县委员会事项，不能由此直接推普遍代理助理的书面权限 | §§7、14、18，本法院待决事项所需宣誓书，另受书记官指示办理的委员会具体事项外给
theorem deputyAuthority (designated directed written : Bool) :
    let oath := designated=true
    let commission := designated=true ∧ directed=true
    let general := designated=true ∧ written=true
    (oath ∧ ¬general ↔ designated=true ∧ written=false) ∧
     (¬(commission ↔ general) ↔ designated=true ∧ directed≠written) := by
  dsimp only
  grind

--@ 42160 42170 42036 | 两名正式人员都缺席时单次开庭临时书记官任期止于最早复职、另行任命或散庭；单独临时助理只看到助理复职 | §§8至10，均获合法任命，新书记官未就任，统一事件时间，强制终点分别给定
theorem returnClocks (clerk assistant regular endSession now : Nat) :
    let courtTerm := now<min (min clerk assistant) (min regular endSession)
    let vacancy := now<min clerk assistant
    let tempAssistant := now<assistant
    (courtTerm → vacancy ∧ tempAssistant) ∧
     (vacancy ∧ ¬courtTerm ↔ vacancy ∧ (regular≤now ∨ endSession≤now)) ∧
     (tempAssistant ∧ ¬vacancy ↔ clerk≤now ∧ now<assistant) := by
  dsimp only
  omega

--@ 42040 42041 42042 | 州最高司法法院助理补缺的空缺及任期报告、宣誓后回报、到任前二千元保证三个手续不能相互替代 | §§11至13，固定适格公司保证、收款人及条件，报告含姓名住所和期满，宣誓已在法官前完成，分清法官与书记官责任
theorem appointmentDocuments (sum : Nat) (reported oathReturned before : Bool) :
    let paperwork := reported=true ∧ oathReturned=true
    let bond := sum=2000 ∧ before=true
    (paperwork ∧ ¬bond ↔ paperwork ∧ (sum≠2000 ∨ before=false)) ∧
     (bond ∧ ¬paperwork ↔ bond ∧ (reported=false ∨ oathReturned=false)) := by
  dsimp only
  grind

--@ 42050 42044 42062 | 州级书记官出席最高司法法院全部庭次，Suffolk该院书记官全席审理时除外，错误合并两职恰多算全席庭次数 | §§2、3、15，限定县内同一组庭次，以人次统计明示出席义务，非禁止到场，未计代行
theorem fullBenchAttendance (sessions full : Nat) (h : full≤sessions) :
    let state := sessions
    let county := sessions-full
    let merged := 2*sessions
    (merged-(state+county)=full) ∧ (merged=state+county ↔ full=0) := by
  dsimp only
  omega

--@ 42045 42046 | 在波士顿审外县案的书记官替代指定，与刑事统一庭专任助理的批准条件分开 | §§16、16A，高等法院，前者由法官指定助理，后者需刑事书记官指定且审判法院首席批准，非管辖分配判断
theorem bostonRoles (otherCounty judges unified crime chief : Bool) :
    let outside := otherCounty=true ∧ judges=true
    let special := unified=true ∧ crime=true ∧ chief=true
    (outside ∧ ¬special ↔ outside ∧ (unified=false ∨ crime=false ∨ chief=false)) ∧
     (special ∧ ¬outside ↔ special ∧ (otherCounty=false ∨ judges=false)) := by
  dsimp only
  grind


--@ 42049 42051 42050 | 最高司法法院出具指令须发地方书记官及报告官，备案后须另通知各方律师；刑案中检察长收上诉件不能抵替 | §§2、19、20，刑案检察长代表州，已有应印送上诉通知和后续指令，各方均有律师，及时性合格，通知对象按当事方非重复计
theorem rescriptDistribution (parties notified : Nat) (county reporter appeal : Bool) (h : notified≤parties) :
    let offices := county=true ∧ reporter=true ∧ appeal=true
    let complete := offices ∧ notified=parties
    (offices ∧ ¬complete ↔ offices ∧ notified<parties) ∧
     (notified=parties ∧ ¬complete ↔ notified=parties ∧
     (county=false ∨ reporter=false ∨ appeal=false)) := by
  dsimp only
  grind

--@ 42053 | 书记官可签法院有权发出的民事通知令，不排除法院或法官再要求附加通知 | §22，原通知合法且已执行，另令依其要求核，非对当事人救济判定
theorem additionalOrder (courtPower clerkOrder additional given : Bool) :
    let authority := courtPower=true ∧ clerkOrder=true
    let complete := authority ∧ (additional=false ∨ given=true)
    (authority ∧ ¬complete ↔ courtPower=true ∧ clerkOrder=true ∧ additional=true ∧ given=false) ∧
     (courtPower=false → ¬complete) := by
  dsimp only
  grind

--@ 42054 | 多名原被告均需逐名索引含卷页，仅录两方各一人在双方均单人时才足额 | §23，双方不重复且各至少一人，已按字母顺序，完整卷页引用单位为每人一项
theorem partyIndex (plaintiffs defendants : Nat) (h : 1≤plaintiffs ∧ 1≤defendants) :
    let entries := plaintiffs+defendants
    (entries=2 ↔ plaintiffs=1 ∧ defendants=1) ∧
     (2<entries ↔ 2≤plaintiffs ∨ 2≤defendants) := by
  dsimp only
  omega

--@ 42057 | 登记医师报告义务含不争抗辩与认定充分事实后暂不定罪，仅读取有罪裁判会漏报，完整报告须在一周内含案卷副本 | §26，已注册医师，conviction含认罪或有权法院有罪认定，继续审理分支须具充分事实。一周以七日计
theorem physicianReport (days : Nat) (conviction nolo continued copy : Bool) :
    let required := conviction=true ∨ nolo=true ∨ continued=true
    let complied := days≤7 ∧ copy=true
    (required ∧ conviction=false ↔ conviction=false ∧ (nolo=true ∨ continued=true)) ∧
     (required ∧ ¬complied ↔ required ∧ (8≤days ∨ copy=false)) := by
  dsimp only
  grind

--@ 42058 42059 | 规则认定终档不自动许可销毁，通常要求终结超过十年，获例外的指定违规至少五年；十八世纪原件另受禁毁 | §§27、27A，废旧无用案卷原件非证言笔记，最终记录方式及合理公众通知作为独立手续检查，已获授权监督，例外假设取允许的最低五年。时点取恰逢周年，年份为落款或已知归档较早者
theorem retentionThresholds (years dated : Nat) (orderSatisfied exceptionRule notice : Bool) :
    let elapsed := if exceptionRule then 5≤years else 10<years
    let eligible := orderSatisfied=true ∧ notice=true ∧ elapsed ∧ 1800≤dated
    (eligible ∧ years≤10 ↔ orderSatisfied=true ∧ notice=true ∧ exceptionRule=true ∧
      5≤years ∧ years≤10 ∧ 1800≤dated) ∧
     (dated<1800 → ¬eligible) ∧
     (10<years ∧ 1800≤dated ∧ notice=true → (eligible ↔ orderSatisfied=true)) := by
  dsimp only
  grind

--@ 42060 42061 42063 42064 | 年度第一次呈册纠错不取代连续逾六月的保证责任；疾病事故可阻此项没收，不能仅据此屏蔽其他违约责任 | §§28至31，检验年度首次开庭呈册发现缺项与其他时点，以整月周年点比，持续时长独立给定。其他违约另已成立，没收后依法通知财务主管并起诉
theorem inspectionLiability (months : Nat) (defect illness casualty separateBreach firstAnnual : Bool) :
    let correction := defect=true ∧ firstAnnual=true
    let forfeited := defect=true ∧ months>6 ∧ illness=false ∧ casualty=false
    let routes := forfeited ∨ separateBreach=true
    (correction ∧ ¬forfeited ↔ correction ∧ (months≤6 ∨ illness=true ∨ casualty=true)) ∧
     (routes ∧ ¬forfeited ↔ separateBreach=true ∧ ¬forfeited) ∧
     (forfeited ∧ ¬correction ↔ forfeited ∧ firstAnnual=false) := by
  dsimp only
  grind

--@ 42063 | 保证金实际追偿先用于补全记录，超额才入财务主管账户，预算不足时不得另有盈余 | §30，按同一货币单位，仅衡量实际追偿可覆盖部分，不推弥补其他损失
theorem deficientRecords (fund repair : Nat) :
    let spend := min fund repair
    let excess := fund-repair
    (spend+excess=fund) ∧
     (excess>0 ↔ repair<fund) ∧
     (fund<repair → spend=fund ∧ excess=0) := by
  dsimp only
  omega

--@ 42065 42066 | 助理日常转交书记官的费用计入上月账，州收款扣除联邦依法应收部分，次月十日前含当日须附宣誓账 | §§32、33，正常在职、无书记官离任情形，限普通县，上缴联邦金额不超过总收款，上缴日按月内日序
theorem assistantCollections (clerk assistant federal day paid : Nat) (sworn : Bool) (h : federal≤clerk+assistant) :
    let net := clerk+assistant-federal
    let comply := day≤10 ∧ sworn=true ∧ paid=net
    (comply → paid+federal=clerk+assistant) ∧
     (paid=net ∧ sworn=true → (¬comply ↔ 11≤day)) ∧
     (assistant>0 ∧ clerk≥federal → clerk-federal<net) := by
  dsimp only
  grind

--@ 42068 42069 42070 | 每部门一名另加两司法席、至多四律师席，律师任期最多四年；席位达上限不改变十二月一日报告和秘书定薪 | §§34A至C，席次不重合，固定至少一名州长任命律师且行政会议同意，以最长任期计，限成员另兼秘书与普通成员的比较，日序1指十二月一日，批准费用另计
theorem judicialCouncil (departments bar longest day : Nat) (secretary : Bool) :
    let proper := bar≤4 ∧ longest≤4
    let total := departments+2+bar
    let deadline := day≤1
    let salary := if secretary then 10000 else 0
    (proper → total≤departments+6) ∧
     (total=departments+6 ∧ proper → bar=4 ∧ longest≤4) ∧
     (proper ∧ ¬deadline ↔ bar≤4 ∧ longest≤4 ∧ day≥2) ∧
     (salary>0 ↔ secretary=true ∧ salary=10000) := by
  dsimp only
  grind

--@ 42072 | 贫困精神健康机构居民可由朋友代请律师，法院按自身所在或相邻精神健康区选择名册律师，志愿者查阅记录的批准不能代替法定选任 | §34E，合格地区或市法院，申请由朋友提出，法院与机构所在区域可能不同，另核委员会批准志愿查阅和正式指派顾问查阅
theorem advisorRegion (listed same adjacent volunteer approval : Bool) :
    let eligible := listed=true ∧ (same=true ∨ adjacent=true)
    let access := volunteer=true ∧ approval=true
    (eligible ∧ same=false ↔ listed=true ∧ same=false ∧ adjacent=true) ∧
     (access ∧ ¬eligible ↔ access ∧ (listed=false ∨ (same=false ∧ adjacent=false))) := by
  dsimp only
  grind

--@ 42072 | 精神健康法律顾问委员会初任四类任期按三三四四分布，补任满任后均改四年，首四年末累计完成一轮十四席 | §34E，指一年至四年按顺序三三四四，假定同时起算无空缺，不是实际任免历史
theorem staggeredTerms (years : Nat) :
    let expired := (if 1≤years then 3 else 0)+(if 2≤years then 3 else 0)+
     (if 3≤years then 4 else 0)+(if 4≤years then 4 else 0)
    (expired=14 ↔ years≥4) ∧ (expired≥7 ↔ years≥3) ∧
     (years=2 → expired=6) := by
  dsimp only
  grind

--@ 42120 42121 42125 | 最高司法法院任命的报告官无首席豁免时应出席，不能到庭且法院未指定替代者则须派合格人员记录 | §§63、64、67，已获任命且仍任职，限法律庭，排除豁免且缺席的解释争点，替代者持续至复职或继任
theorem reporterCoverage (now resumed successor : Nat) (prevented appointed delegate : Bool) :
    let acting := appointed=true ∧ now<resumed ∧ now<successor
    let gap := prevented=true ∧ ¬acting ∧ delegate=false
    (gap ↔ prevented=true ∧ delegate=false ∧
     (appointed=false ∨ resumed≤now ∨ successor≤now)) ∧
     (acting → now<min resumed successor) := by
  dsimp only
  grind

--@ 42121 42123 42124 | 九月一日前已辩已决案的刊发期限与出版前保管分开，及时出版也须法定书名且不得加报告官姓名 | §§64至66，取九月一日后九十日为期限读法，假定尚未出版时波士顿指定地点保管，普通最高司法法院卷，未测电子元数据
theorem opinionCustody (publication now : Nat) (correctTitle addsName custody : Bool) :
    let release := publication≤90 ∧ correctTitle=true ∧ addsName=false
    let safe := publication≤now ∨ custody=true
    (release ∧ ¬safe ↔ release ∧ now<publication ∧ custody=false) ∧
     (publication≤90 ∧ ¬release ↔ publication≤90 ∧ (correctTitle=false ∨ addsName=true)) := by
  dsimp only
  grind

--@ 42122 | 判例出版合同分开授予时两份各至少一万美元保证，合为一组时法定最低额低一万美元；总额合格不能替代逐份检查 | §64A，比较两个独立获授与同一组授予，仅最低保证，具体金额由报告官定，担保形式适格
theorem contractSecurity (one two : Nat) :
    let separate := 10000≤one ∧ 10000≤two
    let grouped := 10000≤one+two
    (separate → grouped ∧ 20000≤one+two) ∧
     (20000≤one+two ∧ ¬separate ↔ 20000≤one+two ∧ min one two<10000) ∧
     (one=9000 ∧ two=11000 → grouped ∧ ¬separate) := by
  dsimp only
  omega

--@ 42126 42050 | 报告官的副本收费按季度附详单上缴；州最高司法法院书记官年内星期三截止点只给其本人，不能代替前三季结算 | §§68、2，各季收款可为零，假设集中年末缴清，季度末为核查点，日序7为十二月最后星期三
theorem feeCycles (q1 q2 q3 q4 day : Nat) (detailed : Bool) :
    let annual := q1+q2+q3+q4
    let delayed := annual-q4
    let timelyClerk := day<7
    let firstThreeNoShortfall := delayed=0 ∧ detailed=true
    (delayed=q1+q2+q3) ∧
     (timelyClerk ∧ ¬firstThreeNoShortfall ↔
      day<7 ∧ (q1>0 ∨ q2>0 ∨ q3>0 ∨ detailed=false)) ∧
     (day=7 → ¬timelyClerk) := by
  dsimp only
  grind

--@ 42180 42181 | 州与Suffolk最高司法法院书记官同取首席薪额百分之八十一点五七；高等法院则改用部门首席，首席助理与普通助理间差额系数也不同 | §§93、94，拨款齐备，按两层万分率分子算，不取整，未计特别津贴。比较相同首席薪额时的差额
theorem clerkSalaryChain (chief department : Nat) :
    let state := 8157*chief
    let superior := 8157*department
    let supremeGap := 8925*state-8250*state
    let superiorGap := 8350*superior-7700*superior
    (supremeGap=675*state) ∧ (superiorGap=650*superior) ∧
     (chief=department → supremeGap=superiorGap+25*state) := by
  dsimp only
  omega

--@ 42184 42038 42039 | 公务薪酬通常全包，州另付经准逐项差旅运输与获准年度文书协助款，不把协助拨款当书记官个人报酬 | §§99、101、102，普通县，必要外地开庭和办公文件实际运输，经明细核定的数额，普通公务无其他特别报酬
theorem clericalExpenses (salary travel transport help : Nat) (approved authorized : Bool) :
    let reimbursed := if approved then travel+transport else 0
    let aid := if authorized then help else 0
    let outlay := salary+reimbursed+aid
    (outlay=salary ↔ (approved=false ∨ travel+transport=0) ∧ (authorized=false ∨ help=0)) ∧
     (outlay-(salary+reimbursed)=aid) := by
  dsimp only
  grind

--@ 42037 42170 | 助理不能履职期间临时助理由州等额支付，原助理工资同步扣除，合计不增加；临时书记官则由被代人员另付 | §§9、100，替任有效，无超期，临时助理按相同期间工资，另一组书记官补偿由法院确定，金额非负
theorem temporaryPay (entitlement substitute official clerkComp : Nat) (h : substitute≤entitlement ∧ clerkComp≤official) :
    let retained := entitlement-substitute
    let other := official-clerkComp
    (retained+substitute=entitlement) ∧
     (other+clerkComp=official) ∧
     (retained<entitlement ↔ substitute>0) := by
  dsimp only
  omega


--@ 42105 42106 | 衡平专员五年委任到期，原在审或已在其指挥下启动的未完成事项仍可办结；一般新案不靠延续分支进入 | §§53、54，依法任命宣誓且无提前终止，起算与比较均整周年，未主张续任，未完成事项限定本已属其权限
theorem chanceryExpiration (elapsed : Nat) (pending directed unfinished : Bool) :
    let expired := 5≤elapsed
    let survives := unfinished=true ∧ (pending=true ∨ directed=true)
    let authority := ¬expired ∨ survives
    (authority ∧ expired ↔ 5≤elapsed ∧ unfinished=true ∧ (pending=true ∨ directed=true)) ∧
     (elapsed=5 ∧ pending=false ∧ directed=false → ¬authority) := by
  dsimp only
  grind

--@ 42105 | 七个指定县固定五十九席，其他每县至多五席，总上限取等时任一其他县都须满额 | §53，法条配置，假定至少另有一县，单独抽一县后其余合计按上限，非实际任用统计
theorem chanceryAllocation (remaining others singled : Nat) (h : others≤5*remaining ∧ singled≤5) :
    let fixed := 12+11+11+7+6+6+6
    let total := fixed+others+singled
    (total≤59+5*(remaining+1)) ∧
     (total=59+5*(remaining+1) ↔ others=5*remaining ∧ singled=5) ∧
     (singled≤4 → total<59+5*(remaining+1)) := by
  dsimp only
  omega

--@ 42107 42115 | 指定法院指挥下的专员报酬与实际差旅另算，差旅须有宣誓明细且合理获准；法院任命仲裁人另限裁决已入判决 | §§55、61，固定高等法院，专员已实作，另比较第251章仲裁人；法院核定合理报酬，非确定金额权利
theorem courtCompensation (pay trip : Nat) (account approved entered : Bool) :
    let specialist := pay+(if account && approved then trip else 0)
    let arbitrator := if entered then pay else 0
    (specialist>pay ↔ account=true ∧ approved=true ∧ 0<trip) ∧
     (specialist>arbitrator ↔ (entered=false ∧ 0<pay) ∨ (account=true ∧ approved=true ∧ 0<trip)) := by
  dsimp only
  grind

--@ 42109 42110 | 适用专员路径时须全员审听，多数即可作报告；把审听也降为多数将在三人仅两人到场时误放 | §§57、58，遗嘱家庭法院民事争点，排除c.221B及民诉规则和家事扩展，已指定，限明示交办事项，签署人是到场者子集
theorem masterQuorum (total attend signed : Nat) (excluded referred : Bool) (h : signed≤attend ∧ attend≤total) :
    let base := excluded=false ∧ referred=true
    let actual := base ∧ attend=total ∧ total<2*signed
    let weak := base ∧ total<2*attend ∧ total<2*signed
    (weak ∧ ¬actual ↔ base ∧ total<2*signed ∧ attend<total) ∧
     (base ∧ total=3 ∧ attend=2 ∧ signed=2 → weak ∧ ¬actual) := by
  dsimp only
  grind

--@ 42110 | 无正当理由缺席或拒不善意提出所据证言可导致不利建议，实际提交建议后十日期满还受法院另令限制 | §58，专员选择结案并提出相应建议与否另给，整数日按首十完整日全部过去后，另有正当理由命令单列
theorem adverseReport (days : Nat) (absent justified refusal recommends override : Bool) :
    let ground := (absent=true ∧ justified=false) ∨ refusal=true
    let judgment := ground ∧ recommends=true ∧ days>10 ∧ override=false
    (ground ∧ recommends=true ∧ ¬judgment ↔ ground ∧ recommends=true ∧ (days≤10 ∨ override=true)) ∧
     (refusal=true ∧ days>10 ∧ recommends=true ∧ override=false → judgment) := by
  dsimp only
  grind

--@ 42111 | 有因撤换审计员与将报告交同一或他人复核是不同权限，指定同一人复核不推出已撤换 | §59，按审计员原文，未直接扩展至所有专员，固定具备正当原因，只比较实际可选组合
theorem auditorDifference (discharged same different : Bool) :
    let consistent := (same=false ∨ discharged=false) ∧ ¬(same=true ∧ different=true)
    (consistent ∧ same=true ↔ same=true ∧ discharged=false ∧ different=false) ∧
     (discharged=true ∧ different=true ∧ same=false → consistent) := by
  dsimp only
  grind

--@ 42116 42117 | 专员终报通常九十日另可获法院变更，未交而失能或死亡须已实作且记录备存才保留合理报酬裁量 | §§62、62A，遗嘱家庭法院，deadline按法院实际给定，例外限从未交终报者，记录含合格副本，非逾期必给
theorem masterDefault (days deadline : Nat) (filed incapacitated services lodged : Bool) :
    let ordinary := filed=true ∧ days≤deadline
    let exceptionRoute := filed=false ∧ incapacitated=true ∧ services=true ∧ lodged=true
    ¬(ordinary ∧ exceptionRoute) ∧
     (filed=true ∧ deadline=90 ∧ 90<days → ¬ordinary ∧ ¬exceptionRoute) ∧
     (filed=false ∧ ¬exceptionRoute ↔ filed=false ∧ (incapacitated=false ∨ services=false ∨ lodged=false)) := by
  dsimp only
  grind

--@ 42118 42119 | 助理书记官获书记官专门授权与适格司法主管批准后，还须法院规则许可、通常开庭日且法官不可用才能循本条设保释 | §§62B、62C(h)，提讯，授权未另受限，规则含行政法官颁布及最高司法法院批准，非推实际保释决定
theorem assistantBail (delegated approved rule daytime unavailable : Bool) :
    let title := delegated=true ∧ approved=true
    let authority := title ∧ rule=true ∧ daytime=true ∧ unavailable=true
    (title ∧ ¬authority ↔ title ∧ (rule=false ∨ daytime=false ∨ unavailable=false)) ∧
     (authority → delegated=true ∧ unavailable=true) := by
  dsimp only
  grind

--@ 42119 | 同意延期要求全体同意，与无争议非证据性动议可受理的门槛不同，少数反对不能靠多数绕过 | §62C(a)(b)，已获授权且规则均允许，人数为不重复同意者，无争议和非证据事项另核
theorem agreedContinuance (parties agrees : Nat) (uncontested evidence : Bool) (h : agrees≤parties) :
    let continueOK := agrees=parties
    let motion := uncontested=true ∧ evidence=false
    (motion ∧ ¬continueOK ↔ motion ∧ agrees<parties) ∧
     (parties=3 ∧ agrees=2 → parties<2*agrees ∧ ¬continueOK) := by
  dsimp only
  grind

--@ 42127 | 民刑合庭通常有偿出席上限四人，纯刑事六人；主持法官独自书面请求仅能越过前者，地区检察官两者均可 | §69，两条共同人员类别，书面请求均足额并送适格机关，只核数量限制例外，不把例外当给付
theorem criminalAttendance (count : Nat) (judge prosecutor : Bool) :
    let mixed := count≤4 ∨ judge=true ∨ prosecutor=true
    let criminal := count≤6 ∨ prosecutor=true
    (mixed ∧ ¬criminal ↔ count>6 ∧ judge=true ∧ prosecutor=false) ∧
     (criminal ∧ ¬mixed ↔ 5≤count ∧ count≤6 ∧ judge=false ∧ prosecutor=false) := by
  dsimp only
  grind

--@ 42128 42145 42146 | John Adams法院楼内非两上诉法院永久区域仍需管理员保障，若进驻审判法院又有专门指派要求，警察权不随安保指派自动产生 | §§69A(c)、70、70A，限定新增审判区域，比较共同区域指派与专门指派，指定警察权人适格，场所为分派范围内
theorem courtSecurity (trial common specific designated inArea : Bool) :
    let staffed := common=true ∧ (trial=false ∨ specific=true)
    let police := designated=true ∧ inArea=true
    (staffed ∧ ¬police ↔ staffed ∧ (designated=false ∨ inArea=false)) ∧
     (common=true ∧ ¬staffed ↔ common=true ∧ trial=true ∧ specific=false) := by
  dsimp only
  grind

--@ 42147 42148 | Suffolk高等法院出席的首席副警长为须指定职务，三位助理主管则是另可指定，不能以后一组三人填补前者 | §§71、71A，按法定职务分别核，若行使助理主管指定则按三人一组选，未主张岗位不得兼任
theorem supervisoryPosts (assistants : Nat) (deputy elects : Bool) :
    let assistantGate := if elects then assistants=3 else assistants=0
    let proper := deputy=true ∧ assistantGate
    (assistantGate ∧ ¬proper ↔ assistantGate ∧ deputy=false) ∧
     (proper → assistants=0 ∨ assistants=3) ∧
     (assistants=3 ∧ deputy=false → ¬proper) := by
  dsimp only
  grind

--@ 42149 42128 | 最高司法及上诉法院人员因故撤免看相应首席法官，高等法院看法院管理员，统一交管理员会同时误收与漏收 | §§72、69A(a)(b)，只比较法定有权者与事由，未核纪律程序，high指前两种且相应首席已匹配
theorem removalActor (high chief administrator cause : Bool) :
    let proper := cause=true ∧ ((high=true ∧ chief=true) ∨ (high=false ∧ administrator=true))
    let common := cause=true ∧ administrator=true
    (¬(proper ↔ common) ↔ cause=true ∧ high=true ∧ chief≠administrator) ∧
     (cause=false → ¬proper) := by
  dsimp only
  grind

--@ 42150 42152 | Suffolk土地、最高司法和上诉三院各自法官定全额薪资，三项合计不变不能排除跨院错配 | §§73、73B，每院各一人，已分别核定且由州支付，比较土地与上诉院互换而最高司法不变，不涉及遗嘱法院支付来源
theorem fullSalary (land supreme appeals : Nat) :
    let appropriation := land+supreme+appeals
    let switched := appeals+supreme+land
    (appropriation=switched) ∧
     (appropriation=switched ∧ ¬(land=appeals ∧ appeals=land) ↔ land≠appeals) := by
  dsimp only
  omega


--@ 42154 42162 | 无固定薪酬副警长同日出席多庭或同院多场也只可计一次，法院出席由州支付，县委员会出席按县另列 | §§75、81，只核同日法院出席，另日县委员会场次另列，不把县委员会推为法院。非领县薪人员，款额单位固定作演示
theorem onePaidSitting (first second county : Nat) :
    let statutory := min 1 (first+second)
    let distinctCourts := min 1 first+min 1 second
    let state := statutory
    (state+county=county+1 ↔ first+second>0) ∧
     (statutory<distinctCourts ↔ 0<first ∧ 0<second) ∧
     (first>1 → statutory<first) := by
  dsimp only
  omega

--@ 42155 42156 | Suffolk高等法院传达员兼文书助理，法院另任助理传达员才增一职位，不能将前一兼职重复列薪 | §§76、76A，传达员已任、薪额由法官定，另职假定另人，限州付明示岗位，额外重复列薪为错误对照
theorem messengerPosts (salary added : Nat) (assistant : Bool) :
    let headcount := if assistant then 2 else 1
    let actual := salary+(if assistant then added else 0)
    let doubleBooked := actual+salary
    (headcount=2 ↔ assistant=true) ∧
     (doubleBooked>actual ↔ salary>0) ∧
     (actual>salary ↔ assistant=true ∧ 0<added) := by
  dsimp only
  grind

--@ 42157 42161 | Bristol等五县在三种列名法院以外的法院人员亦有保证费州付路径，制服义务另限三种法院当值，不能把两类范围等同 | §§77、80，固定Bristol或同列四县有固定薪的court officer及所需保证，区分最高司法、上诉、高等三院与其余院，非Suffolk
theorem uniformAndPremium (listedCourt onDuty namedCounty : Bool) :
    let premium := namedCounty=true
    let uniform := namedCounty=true ∧ listedCourt=true ∧ onDuty=true
    (premium ∧ ¬uniform ↔ namedCounty=true ∧ (listedCourt=false ∨ onDuty=false)) ∧
     (uniform → premium) := by
  dsimp only
  grind

--@ 42158 | Suffolk最高司法法院出席人员受指定送达前还须足额一千五百元保证，不能把高于定额或事后补交直接当作满足原句 | §78，固定依法适格者和充分保证人，仅按定额文义，不替换其§73交叉引用，不排除法院接受其他保证的依据
theorem venireBond (sum bondAt service : Nat) (designated : Bool) :
    let literal := designated=true ∧ sum=1500 ∧ bondAt<service
    let crude := designated=true ∧ 1500≤sum ∧ bondAt≤service
    (crude ∧ ¬literal ↔ crude ∧ (sum>1500 ∨ bondAt=service)) ∧
     (literal → crude) := by
  dsimp only
  grind

--@ 42159 | 为州召证，Suffolk限刑庭而Worcester含民刑庭，另付不得超出实际发生并支付的费用 | §79，两县仅择一，两种庭务仅择一，固定该法院适格人员，未核其他给付权限
theorem stateWitness (expense extra : Nat) (suffolk crime paid : Bool) :
    let tasked := suffolk=false ∨ crime=true
    let within := extra≤(if paid then expense else 0)
    (¬tasked ↔ suffolk=true ∧ crime=false) ∧
     (tasked ∧ ¬within ↔ tasked ∧ ((paid=true ∧ expense<extra) ∨ (paid=false ∧ extra>0))) := by
  dsimp only
  grind

--@ 42163 42167 42172 42173 | 高等法院可依法指派外县速记，跨县正式领薪速记员按特别条须核实际合理费用及结束时书记官证明，普通酌准分支不能直接删除前者 | §§82、87、90A、91，固定单县任命与合法指派并依法制定规则，费用含交通膳宿，由州付款，分别比明示条件，不裁定与一般酌准冲突
theorem travelMandate (expense : Nat) (outside authorized allowed attested : Bool) :
    let special := outside=true ∧ authorized=true
    let ordinary := authorized=true ∧ allowed=true
    let missed := special ∧ attested=false
    ((if special then expense else 0)>(if ordinary then expense else 0) ↔
     special ∧ allowed=false ∧ 0<expense) ∧
     (missed ↔ outside=true ∧ authorized=true ∧ attested=false) := by
  dsimp only
  grind

--@ 42164 42168 | 两当事人共同申请临时官方速记员须均分到庭费，而其中一方单独索取普通原本及同时追加一份则另负四美元每页 | §§83、88，审判法院无可用官方人员，指名及认证动议完备，两方非贫困且实际指定，金额以美分，出席费取偶数，不含最终诉讼费转移
theorem jointReporters (half pages : Nat) :
    let attendance := 2*half
    let requester := half+300*pages+100*pages
    let other := half
    (requester+other=attendance+400*pages) ∧
     (requester=other ↔ pages=0) ∧ (requester-other=400*pages) := by
  dsimp only
  omega

--@ 42168 | 贫困申请人追加纸本普通和逐日费率均为每页十美分，电子副本五美元仅为上限；普通附加纸本与该上限在第五十页相交 | §88，同一请求比较贫困人或其代理人及普通人，额外一份，金额以美分，不含原本，电子实际价可更低
theorem indigentCopies (pages price : Nat) (daily : Bool) (h : price≤500) :
    let ordinaryCharge := if daily then 150*pages else 100*pages
    let special := 10*pages
    (ordinaryCharge-special = if daily then 140*pages else 90*pages) ∧
     (special≤500 ↔ pages≤50) ∧ (50<pages → price<special) ∧
     (price=500 ∧ pages=50 → price=special) := by
  dsimp only
  grind

--@ 42166 42168 | 大陪审取证速记由地区检察官请求或原依州检察长书面请求召集再由其请求，均不授权记录陪审员陈述；刑案检方核准付费另核 | §§86、88，高等法院已考虑任命，法官指定证言，仅地区检察官索取笔录分支核州支出，不把检察长索要自动并入
theorem grandJuryTranscript (district attorney convened juror voucher : Bool) :
    let requested := district=true ∨ (attorney=true ∧ convened=true)
    let authorized := requested ∧ juror=false
    let funded := authorized ∧ district=true ∧ voucher=true
    (authorized ∧ district=false ↔ district=false ∧ attorney=true ∧ convened=true ∧ juror=false) ∧
     (funded → juror=false ∧ voucher=true) ∧
     (juror=true → ¬authorized) := by
  dsimp only
  grind

--@ 42169 | 文书助理薪酬可由县与州分担，核定总额固定时两支出不能独立选取，任一方全额即另一方为零 | §89，高等法院已任用且核薪，法官决定比例，整数单位；不主张任意比例都获批
theorem assistantSharing (total state county : Nat) :
    let lawful := state+county=total
    (lawful → (state=total ↔ county=0)) ∧
     (0<total → ¬(total+total=total)) ∧
     (state≤total → (∃ c : Nat, state+c=total)) := by
  dsimp only
  refine ⟨by omega, by omega, ?_⟩
  intro h
  exact ⟨total-state, by omega⟩


--@ 42197 42199 | 联邦豁免状态变化与州IV-D机关收到指定通知应区分，未收到前不得仅依第二节把达到年限视为可认证 | c.221B §§1、2，指定事项限不准、终止、撤销或拒绝延长豁免之一，其他资格已足，时点与机关收文独立，不假设已经生效
theorem conditionalOfficers (years minimum : Nat) (listed received barred : Bool) :
    let trigger := listed=true ∧ received=true
    let criteria := minimum≤years ∧ barred=false
    let route := trigger ∧ criteria
    (criteria ∧ ¬route ↔ criteria ∧ (listed=false ∨ received=false)) ∧
     (listed=true ∧ received=false → ¬route) := by
  dsimp only
  grind

--@ 42200 | 若过渡援助部门就是IV-D指定机关则不另设该代表席位，首届缩短任期的一年三席、两年两席不随该切换增减 | §3，限§1已触发，四司法席及任命人员均不同，按应设席次非实际人事
theorem supportCommittee (combined : Bool) :
    let full := if combined then 1 else 2
    let appointed := 3+2+full
    let body := 4+appointed
    (body=10 ↔ combined=true) ∧
     (body=11 ↔ combined=false) ∧
     (appointed-full=5) := by
  dsimp only
  grind

--@ 42201 | 配偶扶养事项须另有合格子女，混合动议其他争点另交法官，法定除外终局判令不并入快速程序 | §4，§1已触发，其余特别扩张均排除，一份兼有非扶养争点的动议或诉状，终局除外指指定法院及章次
theorem supportPortions (child spousal eligible judgment other : Bool) :
    let portion := (child=true ∨ spousal=true ∧ eligible=true) ∧ judgment=false
    let allMotion := portion ∧ other=false
    (portion ∧ ¬allMotion ↔ portion ∧ other=true) ∧
     (child=false ∧ spousal=true → (portion ↔ eligible=true ∧ judgment=false)) ∧
     (judgment=true → ¬portion) := by
  dsimp only
  grind

--@ 42202 42203 42204 | 当事人缺席不免通知和陈述举证机会，适当通知后缺席可直接发拘传令；扶养命令即使缺席仍须法官审查批准 | §§5至7，§1已触发，法定争点，拘传权仅看签发前，后续复核另见§7A，不推实际采取措施
theorem absenceApproval (notice opportunity absent reviewed approved : Bool) :
    let capias := notice=true ∧ absent=true
    let regular := notice=true ∧ opportunity=true
    let support := regular ∧ reviewed=true ∧ approved=true
    (capias ∧ ¬support ↔ capias ∧ (opportunity=false ∨ reviewed=false ∨ approved=false)) ∧
     (regular ∧ absent=true → (support ↔ reviewed=true ∧ approved=true)) := by
  dsimp only
  grind

--@ 42197 42203 42204 42205 | 第7A节明指第六节，若擅换成第七节，两套二十四小时提交逾期标记恰在已触发本章、超过时限且只属一类时不同 | §§1、6、7、7A，外给分类仅指若构成各节的命令或裁判，区分事前许可与事后提交。比较两种读法，不改写法源，未确认本章已生效
theorem crossReferenceWindow (hours : Nat) (effective fromSix fromSeven : Bool) :
    let literal := effective=true ∧ fromSix=true ∧ 24<hours
    let edited := effective=true ∧ fromSeven=true ∧ 24<hours
    (¬(literal ↔ edited) ↔ effective=true ∧ 25≤hours ∧ fromSix≠fromSeven) ∧
     (hours=24 ∨ effective=false → ¬literal ∧ ¬edited) ∧
     (hours=25 ∧ effective=true ∧ fromSix=false ∧ fromSeven=true → ¬literal ∧ edited) := by
  dsimp only
  grind

--@ 42205 42206 | 初审签字除外要有书面列举认定，初审批准不剥夺三营业日内复议，申请复议和法官改判所需书面认定不同 | §§7A、8，§1已触发，假定所涉裁判进入两种审查；初次认定限法律错误、缺实质证据、滥权之一，复议还须申请人说明原因
theorem reconsiderationSurvives (businessDays : Nat) (initialWritten enumerated approved burden changeWritten : Bool) :
    let signException := initialWritten=true ∧ enumerated=true
    let right := businessDays≤3
    let mistaken := right ∧ approved=false
    let change := right ∧ burden=true ∧ changeWritten=true
    (right ∧ ¬mistaken ↔ businessDays≤3 ∧ approved=true) ∧
     (change → right ∧ changeWritten=true) ∧
     (approved=true ∧ ¬signException ∧ businessDays=3 → right ∧ ¬mistaken) := by
  dsimp only
  grind

--@ 42208 42214 | 依法完成州传译培训取得认证仍不等于本章较高资格，还要通过联邦法院考试并由麻州联邦地区法院确认 | c.221C §§1、7(e)，已为本章传译员，州课程、考试、认证状态独立核，限法典用语，不与听障传译资质换用
theorem qualifications (trained stateCert federalExam district : Bool) :
    let certified := trained=true ∧ stateCert=true
    let qualified := certified ∧ federalExam=true ∧ district=true
    (certified ∧ ¬qualified ↔ certified ∧ (federalExam=false ∨ district=false)) ∧
     (qualified → trained=true ∧ federalExam=true) := by
  dsimp only
  grind

--@ 42213 42214 | 报酬表标准须公告拟稿并分发，听审不得早于六十日，审议后公布；合规采用后据表报酬另付实支 | §§6、7(d)，已任用，公告分发同日，听审和审议已实际完成，拟议标准与最终表对应，未判断程序瑕疵使服务报酬归零
theorem compensationHearing (elapsed rate expense : Nat) (published distributed finalNotice : Bool) :
    let process := published=true ∧ distributed=true ∧ elapsed≥60 ∧ finalNotice=true
    let gross := rate+expense
    (process ∧ gross>rate ↔ process ∧ expense>0) ∧
     (elapsed=59 → ¬process) ∧
     (published=true ∧ distributed=true ∧ finalNotice=true → (process ↔ 60≤elapsed)) := by
  dsimp only
  grind

--@ 42208 | 主要用其他口语者说或听懂英语任一有困难即可落入本章定义，误查完全不能会漏掉仍有能力却困难者 | §1，困难标记覆盖完全不能，语言原因外给，未把定义本身视为指派令
theorem languageDifficulty (because speakDifficulty understandDifficulty cannotSpeak cannotUnderstand : Bool) (h : (cannotSpeak=true → speakDifficulty=true) ∧ (cannotUnderstand=true → understandDifficulty=true)) :
    let scope := because=true ∧ (speakDifficulty=true ∨ understandDifficulty=true)
    let narrow := because=true ∧ (cannotSpeak=true ∨ cannotUnderstand=true)
    (narrow → scope) ∧
     (scope ∧ ¬narrow ↔ scope ∧ cannotSpeak=false ∧ cannotUnderstand=false) := by
  dsimp only
  grind


--@ 42120 42125 | 法院临时代职任命不取代正式报告官随法院意愿任职的规则，另任正式报告官早于原人复职时会截短代职 | §§63、67，报告官确不能出席，法院已选择临时任命而非由报告官委派，正式继任另经最高司法法院法官任命，时序严格
theorem reporterAppointment (now resume appoint : Nat) (appointed replacement : Bool) :
    let original := appointed=true ∧ now<resume
    let deputy := original ∧ (replacement=false ∨ now<appoint)
    (original ∧ ¬deputy ↔ appointed=true ∧ replacement=true ∧ appoint≤now ∧ now<resume) ∧
     (resume≤appoint → (deputy ↔ original)) := by
  dsimp only
  grind

--@ 42167 42163 42169 | 高等法院速记人员和文书助理各自的任务制规均以不违反法律为界，具体跨县速记指派还须适格授权 | §§82、87、89，固定本院已任命、规章确属任务分配权限，区分两类独立规章与具体指派，不推无规章便绝无其他授权
theorem consistentDirections (lawfulReporter lawfulClerk assigned oath : Bool) :
    let service := lawfulReporter=true ∧ assigned=true ∧ oath=true
    let other := lawfulClerk=true
    (other ∧ ¬service ↔ other ∧ (lawfulReporter=false ∨ assigned=false ∨ oath=false)) ∧
     (service ∧ ¬other ↔ service ∧ lawfulClerk=false) := by
  dsimp only
  grind

--@ 42058 42059 | 终档形成规则指定了部分收录或存原件，并不当然授权销毁旧卷；销毁规则另设内容证明方式时才有本条的优先适用 | §§27、27A，已有合规终档，限两种建档方式，另有销毁权限且手续合法，假定与其他证明法冲突，未据方式反推可销毁
theorem recordOrders (part original disposal proof : Bool) :
    let mode := part=true ∨ original=true
    let alternate := disposal=true ∧ proof=true
    (mode ∧ ¬alternate ↔ mode ∧ (disposal=false ∨ proof=false)) ∧
     (disposal=false → ¬alternate) := by
  dsimp only
  grind

--@ 42272 | 执行人员或胜诉债权人被诉，针对遗产管理人本人或遗产的反诉均受阻，转付改变被告时也不消除这一限制 | c.223 §119，限定前三节成立且反诉对象明确，未判定另诉和不属列名对象的请求
theorem estateCounterclaim (officer creditor personal estate : Bool) :
    let route := officer=true ∨ creditor=true
    let blocked := route ∧ (personal=true ∨ estate=true)
    let tooNarrow := route ∧ estate=true
    (blocked ∧ ¬tooNarrow ↔ route ∧ personal=true ∧ estate=false) ∧
     (officer=false ∧ creditor=true → (blocked ↔ personal=true ∨ estate=true)) := by
  dsimp only
  grind

end MA.Procedure60
#print axioms MA.Procedure60.corporateReach
#print axioms MA.Procedure60.outsideTort
#print axioms MA.Procedure60.insuranceLocation
#print axioms MA.Procedure60.modifyOrEnforce
#print axioms MA.Procedure60.stayDespiteReach
#print axioms MA.Procedure60.serviceMessenger
#print axioms MA.Procedure60.receiptEvidence
#print axioms MA.Procedure60.processIsNotRecognition
#print axioms MA.Procedure60.bothCommission
#print axioms MA.Procedure60.unknownDeposition
#print axioms MA.Procedure60.outgoingEvidence
#print axioms MA.Procedure60.executorRent
#print axioms MA.Procedure60.assignorRestriction
#print axioms MA.Procedure60.trusteeExpansion
#print axioms MA.Procedure60.consolidationHold
#print axioms MA.Procedure60.intercourtConsent
#print axioms MA.Procedure60.replevinCounty
#print axioms MA.Procedure60.forfeitureVenue
#print axioms MA.Procedure60.countyDirection
#print axioms MA.Procedure60.bostonException
#print axioms MA.Procedure60.exchangeMeetings
#print axioms MA.Procedure60.bostonRemoval
#print axioms MA.Procedure60.wholeTract
#print axioms MA.Procedure60.independentRemoval
#print axioms MA.Procedure60.doubleCosts
#print axioms MA.Procedure60.unknownDefendant
#print axioms MA.Procedure60.abodeReturn
#print axioms MA.Procedure60.votingService
#print axioms MA.Procedure60.additionalNotice
#print axioms MA.Procedure60.foreignBusiness
#print axioms MA.Procedure60.namedInsurers
#print axioms MA.Procedure60.exchangeSplit
#print axioms MA.Procedure60.trustRecipient
#print axioms MA.Procedure60.landCap
#print axioms MA.Procedure60.steamerException
#print axioms MA.Procedure60.shipRecovery
#print axioms MA.Procedure60.registeredVehicle
#print axioms MA.Procedure60.pressPriority
#print axioms MA.Procedure60.securityRelease
#print axioms MA.Procedure60.officerHandover
#print axioms MA.Procedure60.keeperWithoutRemoval
#print axioms MA.Procedure60.fixturesAlternative
#print axioms MA.Procedure60.surplusAndIntervenor
#print axioms MA.Procedure60.repleviedControl
#print axioms MA.Procedure60.deathAndReattachment
#print axioms MA.Procedure60.nantucketXor
#print axioms MA.Procedure60.leaseRecord
#print axioms MA.Procedure60.titleIndex
#print axioms MA.Procedure60.purchaserDelay
#print axioms MA.Procedure60.wrongOwner
#print axioms MA.Procedure60.trusteeName
#print axioms MA.Procedure60.redeemedAtLevy
#print axioms MA.Procedure60.stockRestriction
#print axioms MA.Procedure60.baileeSplit
#print axioms MA.Procedure60.redeemTen
#print axioms MA.Procedure60.demandWindow
#print axioms MA.Procedure60.excessInterest
#print axioms MA.Procedure60.redemptionWaterfall
#print axioms MA.Procedure60.failedClaimRetention
#print axioms MA.Procedure60.lienTrial
#print axioms MA.Procedure60.defectRemedy
#print axioms MA.Procedure60.prohibitedTransfer
#print axioms MA.Procedure60.unresolvedExclusion
#print axioms MA.Procedure60.appealSecurity
#print axioms MA.Procedure60.perishableConsent
#print axioms MA.Procedure60.appraisalNotice
#print axioms MA.Procedure60.threeAppraisers
#print axioms MA.Procedure60.saleOrReturn
#print axioms MA.Procedure60.bondLitigants
#print axioms MA.Procedure60.priorReserve
#print axioms MA.Procedure60.interventionClock
#print axioms MA.Procedure60.ownerPledge
#print axioms MA.Procedure60.juniorPetition
#print axioms MA.Procedure60.technicalDefense
#print axioms MA.Procedure60.inquiryJudgment
#print axioms MA.Procedure60.inquiryTransfer
#print axioms MA.Procedure60.amountReview
#print axioms MA.Procedure60.sixYearReset
#print axioms MA.Procedure60.counterclaimResult
#print axioms MA.Procedure60.noticeExtension
#print axioms MA.Procedure60.debtorDeath
#print axioms MA.Procedure60.proceedsRouting
#print axioms MA.Procedure60.bondDelegation
#print axioms MA.Procedure60.filingBeforeCosts
#print axioms MA.Procedure60.insolvencySequence
#print axioms MA.Procedure60.appraisalCosts
#print axioms MA.Procedure60.hearingHours
#print axioms MA.Procedure60.recordOwnerAction
#print axioms MA.Procedure60.depositForOne
#print axioms MA.Procedure60.certificateReliance
#print axioms MA.Procedure60.receiverSafeguard
#print axioms MA.Procedure60.partialRelease
#print axioms MA.Procedure60.countyDiversity
#print axioms MA.Procedure60.generalEducation
#print axioms MA.Procedure60.examRepetition
#print axioms MA.Procedure60.computerFee
#print axioms MA.Procedure60.residentPetition
#print axioms MA.Procedure60.recommendationBarrier
#print axioms MA.Procedure60.motionFee
#print axioms MA.Procedure60.removalSequence
#print axioms MA.Procedure60.misconductInjury
#print axioms MA.Procedure60.subsequentSanctions
#print axioms MA.Procedure60.runnerBar
#print axioms MA.Procedure60.hospitalPosting
#print axioms MA.Procedure60.officerCounsel
#print axioms MA.Procedure60.corporateActivities
#print axioms MA.Procedure60.formerJudge
#print axioms MA.Procedure60.poolInjunction
#print axioms MA.Procedure60.remoteClosing
#print axioms MA.Procedure60.supervisingClosing
#print axioms MA.Procedure60.publicSettlement
#print axioms MA.Procedure60.summaryJury
#print axioms MA.Procedure60.interestBase
#print axioms MA.Procedure60.privateRecord
#print axioms MA.Procedure60.reportingContract
#print axioms MA.Procedure60.afterHours
#print axioms MA.Procedure60.noSilentWaiver
#print axioms MA.Procedure60.juvenileParent
#print axioms MA.Procedure60.interrogationUse
#print axioms MA.Procedure60.lozadaGate
#print axioms MA.Procedure60.newInterpreter
#print axioms MA.Procedure60.signConfidential
#print axioms MA.Procedure60.termStarts
#print axioms MA.Procedure60.suffolkSeats
#print axioms MA.Procedure60.assistantPractice
#print axioms MA.Procedure60.middlesexAssignments
#print axioms MA.Procedure60.essexDurations
#print axioms MA.Procedure60.clerkRemoval
#print axioms MA.Procedure60.bristolPayers
#print axioms MA.Procedure60.extraAssignmentBudget
#print axioms MA.Procedure60.plymouthRoutes
#print axioms MA.Procedure60.deputyAuthority
#print axioms MA.Procedure60.returnClocks
#print axioms MA.Procedure60.appointmentDocuments
#print axioms MA.Procedure60.fullBenchAttendance
#print axioms MA.Procedure60.bostonRoles
#print axioms MA.Procedure60.rescriptDistribution
#print axioms MA.Procedure60.additionalOrder
#print axioms MA.Procedure60.partyIndex
#print axioms MA.Procedure60.physicianReport
#print axioms MA.Procedure60.retentionThresholds
#print axioms MA.Procedure60.inspectionLiability
#print axioms MA.Procedure60.deficientRecords
#print axioms MA.Procedure60.assistantCollections
#print axioms MA.Procedure60.judicialCouncil
#print axioms MA.Procedure60.advisorRegion
#print axioms MA.Procedure60.staggeredTerms
#print axioms MA.Procedure60.reporterCoverage
#print axioms MA.Procedure60.opinionCustody
#print axioms MA.Procedure60.contractSecurity
#print axioms MA.Procedure60.feeCycles
#print axioms MA.Procedure60.clerkSalaryChain
#print axioms MA.Procedure60.clericalExpenses
#print axioms MA.Procedure60.temporaryPay
#print axioms MA.Procedure60.chanceryExpiration
#print axioms MA.Procedure60.chanceryAllocation
#print axioms MA.Procedure60.courtCompensation
#print axioms MA.Procedure60.masterQuorum
#print axioms MA.Procedure60.adverseReport
#print axioms MA.Procedure60.auditorDifference
#print axioms MA.Procedure60.masterDefault
#print axioms MA.Procedure60.assistantBail
#print axioms MA.Procedure60.agreedContinuance
#print axioms MA.Procedure60.criminalAttendance
#print axioms MA.Procedure60.courtSecurity
#print axioms MA.Procedure60.supervisoryPosts
#print axioms MA.Procedure60.removalActor
#print axioms MA.Procedure60.fullSalary
#print axioms MA.Procedure60.onePaidSitting
#print axioms MA.Procedure60.messengerPosts
#print axioms MA.Procedure60.uniformAndPremium
#print axioms MA.Procedure60.venireBond
#print axioms MA.Procedure60.stateWitness
#print axioms MA.Procedure60.travelMandate
#print axioms MA.Procedure60.jointReporters
#print axioms MA.Procedure60.indigentCopies
#print axioms MA.Procedure60.grandJuryTranscript
#print axioms MA.Procedure60.assistantSharing
#print axioms MA.Procedure60.conditionalOfficers
#print axioms MA.Procedure60.supportCommittee
#print axioms MA.Procedure60.supportPortions
#print axioms MA.Procedure60.absenceApproval
#print axioms MA.Procedure60.crossReferenceWindow
#print axioms MA.Procedure60.reconsiderationSurvives
#print axioms MA.Procedure60.qualifications
#print axioms MA.Procedure60.compensationHearing
#print axioms MA.Procedure60.languageDifficulty
#print axioms MA.Procedure60.reporterAppointment
#print axioms MA.Procedure60.consistentDirections
#print axioms MA.Procedure60.recordOrders
#print axioms MA.Procedure60.estateCounterclaim
