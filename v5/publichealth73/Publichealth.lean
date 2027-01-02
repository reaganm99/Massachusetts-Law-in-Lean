import Std
namespace MA.Publichealth73.Publichealth
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section39F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section127A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section70F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111D/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111D/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section92A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section98
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section98A
-- https://www.mass.gov/regulations/105-CMR-13500-use-of-blood-blood-components-and-derivatives-for-the-purpose-of-transfusion
-- https://www.mass.gov/regulations/105-CMR-18000-the-operation-approval-and-licensing-of-clinical-laboratories
-- https://www.mass.gov/regulations/105-CMR-48000-minimum-requirements-for-the-management-of-medical-or-biological-waste-state-sanitary-code-chapter-viii
-- https://www.mass.gov/regulations/105-CMR-59000-state-sanitary-code-chapter-x-minimum-sanitation-standards-for-food-establishments

--@ 3345 3383 3385 31937 | 本人申请直接副本时，普通书面同意与开单人指示分列。HIV特别款若按仅可交医师理解，和按保留.290(E)本人路径理解，恰在两道一般门均通过的特定报告上给出不同的州文书判断 | 限独立持牌机构、非例外、已完成且归属无争议的本人报告副本。开单医师曾书面请求原检查，directed为按§8(8)明确指示提供副本，written为按.290(E)同意。二者证据性质分列，不断言一种文字可否同时满足。无豁免。另核身份披露条款，暂不加联邦规则。
theorem stateCopy :
    ∀ written directed special : Bool,
      let general := written && directed
      let literal := general && !special
      let reconciled := general
      (literal = true → reconciled = true) ∧
      (reconciled = true ∧ literal = false ↔
        written = true ∧ directed = true ∧ special = true) ∧
      ((∀ reading : Bool, (general && (!special || reading)) = general) ↔
        written = false ∨ directed = false ∨ special = false) := by decide

--@ 3356 3383 3385 31937 | 把州文书限制和联邦直接副本义务同时作为绝对前提时，有义务且州门未过恰是无可行选择的情形。在该冲突范围内让联邦义务优先后，所有情景均有可行选择，且对无该义务者不扩大原州门 | federal为45 CFR 164.524适用且已到合规日，HIPAA覆盖主体、已验证本人请求、已完成且在指定记录集、无拒绝理由、指定直接向本人提供可制作的副本且无替代安排，未把CLIA准许当义务。order为§8(8)指示与.290(E)书面同意均足，special为HIV特别款，harmonized为将其解释为保留本人路径。只对所列冲突按79 FR 7304处理，排除豁免及其他独立门。
theorem federalWindow :
    ∀ federal order special harmonized : Bool,
      let state := order && (!special || harmonized)
      let prior := fun copy : Bool =>
        (federal = true → copy = true) ∧ (copy = true → state = true)
      let resolved := fun copy : Bool =>
        (federal = true → copy = true) ∧
        (copy = true → state = true ∨ federal = true)
      ((¬ ∃ copy, prior copy) ↔
         federal = true ∧ (order = false ∨ (special = true ∧ harmonized = false))) ∧
      (∃ copy, resolved copy) ∧
      (∀ copy, prior copy → resolved copy) ∧
      ((∀ copy, prior copy ↔ resolved copy) ↔ federal = false ∨ state = true) ∧
      (federal = true → ∀ copy, resolved copy ↔ copy = true) := by
  intro federal order special harmonized
  cases federal <;> cases order <;> cases special <;> cases harmonized <;>
    simp [Bool.forall_bool]

--@ 3356 3383 3385 | 已持有报告、纯粹查阅请求或第三方收件请求，均不足以自动触发本例中的本人直接副本义务。省略任何一组门槛所多算的文件可用差集定位 | 限2014年10月6日起的文书筛查。covered为HIPAA覆盖，record为完成且在指定记录集，verified为已核实身份，ownCopy为已明确向本人直接提供的适当副本请求，clear为无合法拒绝、无替代安排且形式可提供。block为州文书限制会挡住交付。仅比较此义务，非其他方式一律无权。
theorem personalRequest :
    ∀ covered record verified ownCopy clear block : Bool,
      let ready := covered && record && verified
      let demand := ready && ownCopy && clear
      let collision := demand && block
      (ready = true ∧ demand = false ↔
        ready = true ∧ (ownCopy = false ∨ clear = false)) ∧
      (collision = true ↔ covered = true ∧ record = true ∧ verified = true ∧
        ownCopy = true ∧ clear = true ∧ block = true) ∧
      ((∀ kind : Bool, (ready && kind && clear && block) = (ready && clear && block)) ↔
        ready = false ∨ clear = false ∨ block = false) := by intro covered record verified; cases covered <;> cases record <;> cases verified <;> decide

--@ 3356 3383 31937 | 联邦规则只允许提供与要求提供的两种逻辑后果不同。对于只允许者，州门不通过时仍可不提供。对于联邦要求者，先消除相抵的州门，方能通过两者的剩余要求 | 固定已核实本人、申请直接副本、明示的CLIA许可范围，排除所有其他拒绝事由。mandatory为另满足HIPAA义务及合规时点，state为州一般直接提供门槛。比较能否同时满足义务，不宣称非覆盖主体均无其他义务。
theorem cliaPermission :
    ∀ mandatory state : Bool,
      let possible := fun (requires action : Bool) =>
        (!requires || action) && (!action || state)
      (∃ copy, possible false copy = true) ∧
      (possible false false = true) ∧
      ((¬ ∃ copy, possible mandatory copy = true) ↔
        mandatory = true ∧ state = false) ∧
      ((∀ copy, possible mandatory copy = possible false copy) ↔ mandatory = false) := by decide

--@ 3383 3385 3356 31937 | 按机构只看存在一件可通过的直接副本申请，可能完全看不到个案变化。对任意机构、请求集合，这种隐蔽变化发生的充要条件是每个有联邦义务案件的机构都至少有一件原州门能过，且有一个联邦义务案件过不了原州门 | 同一申请在两规则下保持事实不变。state含州法指示、.290(E)书面同意和.300(B)选定的本人路径解释，federal为另已独立核定的本人直接副本义务，scope为本次观察的已完成报告请求。只比较选定障碍消除与否，不是机构成本、实际提供或州政策变动的统计。
theorem coarseProjection (scope state federal : Nat → Nat → Bool) :
    let old := fun l r => scope l r = true ∧ state l r = true
    let duty := fun l r => scope l r = true ∧ federal l r = true
    let updated := fun l r => old l r ∨ duty l r
    let institution := ∀ l, (∃ r, old l r) ↔ (∃ r, updated l r)
    let hidden := institution ∧ ¬ (∀ l r, old l r ↔ updated l r)
    hidden ↔ (∀ l, (∃ r, duty l r) → ∃ r, old l r) ∧
      ∃ l r, duty l r ∧ state l r = false := by
  classical
  intro old duty updated institution hidden
  constructor
  · rintro ⟨same,diff⟩
    constructor
    · rintro l ⟨r,trigger⟩
      exact (same l).mpr ⟨r,Or.inr trigger⟩
    · by_cases occurs : ∃ l r, duty l r ∧ state l r = false
      · exact occurs
      exfalso
      apply diff
      intro l r
      constructor
      · exact Or.inl
      · rintro (original | required)
        · exact original
        · cases evidence : state l r with
          | true => exact ⟨required.1,evidence⟩
          | false => exact False.elim (occurs ⟨l,r,required,evidence⟩)
  · rintro ⟨noNew,⟨l,r,required,blocked⟩⟩
    constructor
    · intro org
      constructor
      · rintro ⟨file,orig⟩
        exact ⟨file,Or.inl orig⟩
      · rintro ⟨file,orig | additional⟩
        · exact ⟨file,orig⟩
        · exact noNew org ⟨file,additional⟩
    · intro identical
      have ok := (identical l r).mpr (Or.inr required)
      cases blocked.symm.trans ok.2

--@ 3383 3385 31785 | 一件HIV报告有两个方向的文书，开单医师书面同意给本人及病人书面授权给医师本人。反事实若把两者互换，按各自方向看可能结果不变却改变联合结果，恰在允许两份皆有、两份皆无，且只允许一种单签组合时 | 仅比较州文书的必要门，非实际提供决定。限定向病人本人和向开单的病人医师两条路径。本人路径取.300(B)(2)参照.290(E)保留的解释，医师路径以每次独立合格病人授权为准。其余身份、§8(8)指示、文书与时间均独立固定，排除联邦覆盖冲突、法定报告和捐赠例外。情景组合代表同一档案的可行集，不附概率。
theorem twoLetters :
    ∀ neither onlyDoctor onlyPatient both : Bool,
      let evidence := fun (d p : Bool) =>
        if d then (if p then both else onlyDoctor) else (if p then onlyPatient else neither)
      let correct := fun (patientCopy doctorCopy : Bool) => evidence patientCopy doctorCopy
      let swapped := fun (patientCopy doctorCopy : Bool) => evidence doctorCopy patientCopy
      let first := ∀ a, (∃ b, correct a b = true) ↔ (∃ b, swapped a b = true)
      let second := ∀ b, (∃ a, correct a b = true) ↔ (∃ a, swapped a b = true)
      let pair := ∀ a b, correct a b = swapped a b
      (pair ↔ onlyDoctor = onlyPatient) ∧
      (first ∧ second ∧ ¬pair ↔
        neither = true ∧ both = true ∧ onlyDoctor ≠ onlyPatient) := by
  intro neither onlyDoctor onlyPatient both
  cases neither <;> cases onlyDoctor <;> cases onlyPatient <;> cases both <;>
    simp [Bool.forall_bool,Bool.exists_bool]

--@ 3383 3385 31785 31937 | 同一报告送给本人和送给开单医师的文书不能混用。若机械套用一般及时送交要求且未取得必要的病人书面授权，在禁止与一般命令并用的读法下没有可行行为。把一般命令限于依法可以送交则消去该冲突 | 以开单医师也是患者医师、已独立核定适用§70F的情形为限，排除法定报告和其他例外。subjectConsent已含对象、内容、身份及每次独立授权；doctorConsent为向本人送副本的开单者书面同意；direction为另已满足§8(8)。取.300(B)(2)保留本人路径的读法，不把一般及时送交解读成法院裁定的无条件命令。
theorem whichSignature :
    ∀ subjectConsent doctorConsent direction : Bool,
      let patientGate := doctorConsent && direction
      let doctorGate := subjectConsent
      let unqualified := fun deliver : Bool =>
         deliver = true ∧ (deliver = true → doctorGate = true)
      let qualified := fun deliver : Bool =>
         (doctorGate = true → deliver = true) ∧ (deliver = true → doctorGate = true)
      ((¬ ∃ deliver, unqualified deliver) ↔ subjectConsent = false) ∧
      (∃ deliver, qualified deliver) ∧
      (patientGate = true ∧ doctorGate = false ↔
        doctorConsent = true ∧ direction = true ∧ subjectConsent = false) ∧
      (doctorGate = true ∧ patientGate = false ↔
        subjectConsent = true ∧ (doctorConsent = false ∨ direction = false)) := by decide

--@ 3385 31785 | 2012年修法后的口头知情同意、.300(C)所述的事前书面档案制度、向第三方另作的逐次书面授权，分别考察。已有口头同意不保证另有书面档案，二者并存时也不能推出第三方披露获准 | 固定普通成年本人，无捐赠、血液捐献和公共报告情形。v为另获口头知情同意，file是按.300(C)文字核得事前书面同意文件且制度实施，permit是合法第三方披露书面授权。只检验文义并用的后果，不裁断州法修订是否排除旧规文件要求。
theorem consentAndRecord :
    ∀ verbal file permit : Bool,
      let cumulative := verbal && file
      let allThree := cumulative && permit
      (verbal = true ∧ cumulative = false ↔ verbal = true ∧ file = false) ∧
      (file = true ∧ cumulative = false ↔ file = true ∧ verbal = false) ∧
      (cumulative = true ∧ allThree = false ↔
        verbal = true ∧ file = true ∧ permit = false) ∧
      ((∀ stored : Bool, (verbal && stored && permit) = (verbal && permit)) ↔
        verbal = false ∨ permit = false) := by decide

--@ 31785 | 按§70F特别报告条款，合式向卫生部门报告与普通第三方披露的处理不同。报告本身不违反该节和依法负报告义务者就该报告免受民刑事责任两层不能无条件合并。移除报告例外恰会误挡原欠逐次授权的法定报告 | 仅测§70F文字。限定受该节约束主体向本人以外收件人披露报告，排除其他例外及捐赠。statutory为确属111或111D章及其规则下的报告，department为确向卫生部门，compulsory为主体依法须作该报告。written含身份、结果及本次披露必需授权。未判断任何报告是否应报或其他法源豁免。
theorem reportException :
    ∀ department statutory compulsory written : Bool,
      let specified := department && statutory
      let cleared := specified || written
      let immunity := specified && compulsory
      (cleared = true ∧ written = false ↔
        department = true ∧ statutory = true ∧ written = false) ∧
      (specified = true ∧ immunity = false ↔
        department = true ∧ statutory = true ∧ compulsory = false) ∧
      (immunity = true → cleared = true) ∧
      ((∀ form : Bool, (form || specified) = form) ↔
        department = false ∨ statutory = false) := by intro department; cases department <;> decide

--@ 3385 31785 | 两次向第三方披露均需对应授权，且各项表格须载明目的并与其他医疗信息授权区分。把第一份授权当作永久通行，第二次有独立缺口时会多算一份合格档案。其他医疗资料的泛化同意不能代替 | 假定两次系不同请求且收件人均为符合法定角色的同一病人医师。first与second表示对本次身份及结果另有完整授权，purpose及distinct为本例两份表格共同采用的格式，general为另有普通病历授权。排除机关报告、司法程序、捐赠和特殊授权。
theorem releaseByRequest :
    ∀ first second purpose distinct general : Bool,
      let template := purpose && distinct
      let each := template && first && second
      let recurrent := template && first
      let generic := each || general
      (recurrent = true ∧ each = false ↔
        purpose = true ∧ distinct = true ∧ first = true ∧ second = false) ∧
      (generic = true ∧ each = false ↔ general = true ∧
        (purpose = false ∨ distinct = false ∨ first = false ∨ second = false)) ∧
      ((∀ extra : Bool, (template && first && extra) = recurrent) ↔
        template = false ∨ first = false) := by intro first second; cases first <;> cases second <;> decide

--@ 3385 31785 | 血液捐献筛查的特别文字和第113A章捐赠的排除，分别作用于不同条款。.300(E)额外内部审查文件在列明场合才增加，而第113A章排除仅在其自身范围内改变§70F判断。不能从任一项推导整套规定均不适用 | 仅算明确列举文书的适用范围。organized表示医院或诊所经营机构，blood仅指筛查目的，chapter仅指§70F末句明确排除的捐赠类别。格子是逻辑测试，未断言每组事实都能实现在同一档案。各条其余适用前提已另核，未计其他法律。
theorem twoExceptions :
    ∀ organized blood chapter : Bool,
      let internal := organized && !blood
      let statute := !chapter
      (internal = true ∧ statute = false ↔
        organized = true ∧ blood = false ∧ chapter = true) ∧
      (internal = false ∧ statute = true ↔
        chapter = false ∧ (organized = false ∨ blood = true)) ∧
      ((organized && !chapter) ≠ internal ↔ organized = true ∧ blood ≠ chapter) ∧
      (statute ≠ (!blood) ↔ chapter ≠ blood) := by decide

--@ 3345 3346 3383 3385 31937 | 既有书面申请、三项裁量前提齐备、主管实际豁免均分开。即使两项州规限制假设已被有效豁免，§8(8)独立指示仍需核实。省略这一层恰在规章障碍均已解除而缺法定指示时产生误差 | 仅作假设，未认定任何现实申请获准。conditions为过度困难、实质符合宗旨及不影响结果质量均另核，file为已提供所需书面资料，decision为针对相关规章限制的决定已作出，rules为两项规章门均满足，direction为州法指示。排除其他例外及联邦优先。
theorem writtenWaiver :
    ∀ conditions file decision rules direction : Bool,
      let qualified := conditions && file
      let effective := decision && qualified
      let cleared := rules || effective
      let allState := cleared && direction
      (cleared = true ∧ allState = false ↔ direction = false ∧
         (rules = true ∨ (decision = true ∧ conditions = true ∧ file = true))) ∧
      ((direction && (rules || qualified)) = true ∧ allState = false ↔
         direction = true ∧ rules = false ∧ conditions = true ∧
          file = true ∧ decision = false) ∧
      ((∀ grant : Bool, ((rules || (grant && qualified)) && direction) =
          (rules && direction)) ↔
        rules = true ∨ direction = false ∨ qualified = false) := by intro conditions file; cases conditions <;> cases file <;> decide

--@ 3356 3383 3385 31937 | 固定其他联邦条件已齐且州门阻拦，若把最终规则生效日和强制合规日混同，会多标出两日期之间的义务档案。两日期均已过去的申请不受此误标影响 | 按79 FR 7290 的两个日期，日期为有效YYYYMMDD整数。本模型把预占规则生效与合规义务最迟时点分为两个标记；不推定过渡期的个案救济、不复原旧HIPAA或州法版本。blocked为所涉州文书门未过，trigger含本人的适当直接副本请求和其余全部联邦条件。
theorem transitionDates (date : Nat) (trigger blocked : Bool) :
    let reach := trigger = true ∧ 20140407 ≤ date
    let deadline := trigger = true ∧ 20141006 ≤ date
    let earlier := reach ∧ blocked = true
    let later := deadline ∧ blocked = true
    (later → earlier) ∧
    (earlier ∧ ¬later ↔ trigger = true ∧ blocked = true ∧
      20140407 ≤ date ∧ date < 20141006) ∧
    (20141006 ≤ date → (earlier ↔ later)) := by
  dsimp
  cases trigger <;> cases blocked <;> simp <;> omega

--@ 4360 4365 28794 44809 | 餐厅就餐区接受普通公众，假设训练犬未达个别训练完成门、没有其他动物路径且其余条件均满足，狭读食品规范会挡住在场并实际培育或训练服务犬者。按麻州§39F的平等权利义务纳入后，改变恰在州权成立而狭门不成立 | 对读2013 FC 1-201.10、6-501.115(B)(3)，2015补编未改第6章。限马萨诸塞州向公众营业的餐厅、通常开放且不备餐区域。covered为适用场所且所有共同条件均满足，含无污染或健康安全危险、控制得当及无其他正当排除。trained为已完成个别训练，disabled为合格残障使用者，raising或training为法定活动，accompanied为犬在场。只审本案受保护准入路径。
theorem trainerAccess :
    ∀ covered accompanied trained disabled raising training : Bool,
      let food := covered && accompanied && trained && disabled
      let rights := covered && accompanied && (raising || training)
      let admitted := food || rights
      (food = true → admitted = true) ∧
      (admitted = true ∧ food = false ↔
        covered = true ∧ accompanied = true ∧ (raising = true ∨ training = true) ∧
        (trained = false ∨ disabled = false)) ∧
      ((∀ r t : Bool, (food || (covered && accompanied && (r || t))) = food) ↔
        covered = false ∨ accompanied = false ∨ (trained = true ∧ disabled = true)) := by intro covered accompanied trained; cases covered <;> cases accompanied <;> cases trained <;> decide

--@ 4365 28794 44809 44816 44817 | 陪同且在培育或训练，与陪同且既培育又训练，仅在两个活动恰有一项、其余共同条件成立且没有已训练犬独立权利时影响结论。若另有导盲犬使用者本就具备平等权，误译也可能不改变该人的准入 | §39F并列两种活动，未认定每一逻辑组合都对应真实职业。sameConditions为普通开放就餐区的共同要求、食品风险条件和服务犬控制要求均通过。existing为另循§98和§98A、ADA及FC 6-501.115已核独立路径。此例故意构造合取错误，未称州政府如此执行。
theorem raisingOrTraining :
    ∀ sameConditions accompanied existing raising training : Bool,
      let actor := sameConditions && accompanied
      let correct := actor && (existing || raising || training)
      let conjunction := actor && (existing || (raising && training))
      (conjunction = true → correct = true) ∧
      (correct = true ∧ conjunction = false ↔
         sameConditions = true ∧ accompanied = true ∧ existing = false ∧ raising ≠ training) ∧
      ((∀ r t : Bool, (actor && (existing || r || t)) =
            (actor && (existing || (r && t)))) ↔
        sameConditions = false ∨ accompanied = false ∨ existing = true) := by intro sameConditions accompanied; cases sameConditions <;> cases accompanied <;> decide

--@ 4360 4365 44809 44816 44817 | 对已符合条件的导盲犬使用者及无犬顾客，不能多加一项无犬顾客无需满足的限制。仅凭一般禁带动物条款多加该门，会改变满足通常条件却不满足额外门的比较结果。反向也不意味着可免普遍条件 | 限定已核适用的盲人顾客、合格导盲犬、满足FC 6-501.115(B)(3)、无其他抗辩或合理排除。只审公认公共场所的普通就餐。lawful为所有无犬顾客同等适用的合法条件。extra为假定只针对合格导盲犬使用者的额外门，不把它当成法律准许的条件。
theorem guideAndPatron :
    ∀ lawful extra : Bool,
      let patron := lawful
      let restricted := lawful && extra
      let automatic := true
      (patron ≠ restricted ↔ lawful = true ∧ extra = false) ∧
      (automatic ≠ patron ↔ lawful = false) ∧
      ((∀ special : Bool, (lawful && special) = patron) ↔ lawful = false) ∧
      (restricted ≠ automatic ↔ lawful = false ∨ extra = false) := by decide

--@ 4365 28794 44816 44817 | 把食品规范可能容许入内直接当成经营者享有无限拒绝裁量，会在独立的平等准入义务成立时误放拒绝。反向，机械同时执行一般禁令及个案准入命令可能没有可行行为 | 仅审餐厅公开就餐区。food为食品条文狭读已有例外。right为§39F训练者或§98A使用者受上位权利保护、普通条件已满足且没有正当排除。此处按州官方对训练中服务动物的说明处理，未裁决其他冲突。
theorem foodPermission :
    ∀ food right : Bool,
      let literal := fun allow : Bool => (!allow || food) && (!right || allow)
      let corrected := fun allow : Bool => (!allow || food || right) && (!right || allow)
      ((¬ ∃ allow, literal allow = true) ↔ right = true ∧ food = false) ∧
      (∃ allow, corrected allow = true) ∧
      (right = true → ∀ allow, corrected allow = allow) ∧
      ((∀ allow, corrected allow = (!allow || food)) ↔ right = false) := by decide

--@ 4360 4363 | 第4章无州内另修不等于舍弃2015年补编。若只用未补编的2013年底本，原审查通过而补编4-303.11新增的(A)或适用的(B)未过时，整体结果才改变。仅(B)的例外不能消除(A) | 外部文本为FDA 2013 Food Code补编印页21至22，另依.001(A)排除附录。固定两类物品均在适用范围，prior为此前其余核查全部通过，first与second各为在所有营业时间均满足该类法定要求，exception只为(B)明示特例。排除特别许可，不提供技术判断。
theorem supplementInForce :
    ∀ prior first second exceptionApplies : Bool,
      let proper := prior && first && (exceptionApplies || second)
      let blanket := prior && (exceptionApplies || (first && second))
      (prior = true ∧ proper = false ↔
        prior = true ∧ (first = false ∨ (exceptionApplies = false ∧ second = false))) ∧
      (blanket = true ∧ proper = false ↔
        prior = true ∧ exceptionApplies = true ∧ first = false) ∧
      ((∀ waived : Bool, (prior && first && (waived || second)) = prior) ↔
        prior = false ∨ (first = true ∧ second = true)) := by intro prior; cases prior <;> decide

--@ 4360 4363 | 预摆餐具的例外要分别审查。对两次独立就座事件，强求两次使用同一例外路径会漏掉第一次符合移除分支、第二次符合后续条件的组合或反向组合 | 只取2013 FC 4-904.13(B)两个不同用餐事件，各有一套未用且已暴露的预摆餐具。a和b为各事件依(1)核实移除，laterA和laterB为未移除时据(2)核实后续全部条件。已移除的一项后续事实无关。(A)保护主路径在这两次均不满足，补编未改本节。
theorem presetChoices :
    ∀ a b laterA laterB : Bool,
      let rule := (a || laterA) && (b || laterB)
      let uniform := (a && b) || (!a && !b && laterA && laterB)
      (uniform = true → rule = true) ∧
      (rule = true ∧ uniform = false ↔
        (a = true ∧ b = false ∧ laterB = true) ∨
        (a = false ∧ b = true ∧ laterA = true)) ∧
      ((∀ p q : Bool, ((a || p) && (b || q)) =
          ((a && b) || (!a && !b && p && q))) ↔ a = b) := by intro a; cases a <;> decide

--@ 4360 4366 | 第7章零售储备和零售展示是两条独立路径。若要求同时具备，两者仅具其一且无员工健康需要的档案会受影响。员工使用另需.11(B)要求，零售字样不自动免除 | 限2013 FC 7-207.11(A)(B)，2015补编未改第7章。stored与displayed均专指零售目的，necessary为员工健康所需且由独立事实核定，employee为员工使用，separate为(B)两项均已另核。排除其他场所、特殊规定及豁免，不判断药品或医疗事项。
theorem retailException :
    ∀ stored displayed necessary employee separate : Bool,
      let other := !employee || separate
      let proper := (stored || displayed || necessary) && other
      let strict := ((stored && displayed) || necessary) && other
      let expanded := stored || displayed || (necessary && other)
      (strict = true → proper = true) ∧
      (proper = true ∧ strict = false ↔
         stored ≠ displayed ∧ necessary = false ∧ (employee = false ∨ separate = true)) ∧
      (expanded = true ∧ proper = false ↔
         (stored = true ∨ displayed = true) ∧ employee = true ∧ separate = false) ∧
      ((∀ s d : Bool, ((s || d || necessary) && other) =
        (((s && d) || necessary) && other)) ↔ necessary = true ∨ other = false) := by intro stored displayed; cases stored <;> cases displayed <;> decide

--@ 4367 | 第4章所涉有效例外须另核批准。民众取得副本的两个办公地点是替代路径。主管索取副本后，向主管提供又是独立要求，不能由公众在任一处可查替代 | 限定一项确属第4章且依法可批准的变通，受FC 8-103和.008(A)补充条约束。原规则其他部分已履行，grant为已授权且生效，writing为确有书面文件，clerk和board分别为合理时段可查，request和supplied只问主管索取及提供。分开评价文书资格和行政公开，不从公开缺失推出例外当然无效。
theorem boardVariance :
    ∀ grant writing clerk board request supplied : Bool,
      let paper := grant && writing
      let publicCopy := clerk || board
      let report := !request || supplied
      let complete := paper && publicCopy && report
      (complete = true ∧ (clerk && board) = false ↔
        paper = true ∧ report = true ∧ clerk ≠ board) ∧
      ((paper && publicCopy) = true ∧ complete = false ↔
        paper = true ∧ publicCopy = true ∧ request = true ∧ supplied = false) ∧
      ((∀ ask : Bool, (paper && publicCopy && (!ask || supplied)) = (paper && publicCopy)) ↔
        paper = false ∨ publicCopy = false ∨ supplied = true) := by intro grant writing clerk; cases grant <;> cases writing <;> cases clerk <;> decide

--@ 3376 3350 31939 | 年度审阅并注明日期、变更的书面批准是两个独立记录。主管审批手续不能代替年度记录。只收主任签署会漏掉主管人已依法签署的情形，记录有缺陷也不等于已经发出纠正令 | 固定同一依法持牌机构的两份行政档案，年审应已结束。annual为技术主管完成并注明日期，director与supervisor为对本次变更的书面批准。issued指机关对本项缺陷已另作纠正决定。无变更例外，不推断实际违法。
theorem approvalAndReview :
    ∀ annual changed director supervisor issued : Bool,
      let compliant := annual && (!changed || director || supervisor)
      let narrowed := annual && (!changed || director)
      let order := !compliant && issued
      (compliant = true ∧ narrowed = false ↔
         annual = true ∧ changed = true ∧ director = false ∧ supervisor = true) ∧
      (compliant = false ∧ order = false ↔
         issued = false ∧ (annual = false ∨ (changed = true ∧ director = false ∧ supervisor = false))) ∧
      ((∀ chief : Bool, (annual && (!changed || director || chief)) = narrowed) ↔
        annual = false ∨ changed = false ∨ director = true) := by intro annual changed; cases annual <;> cases changed <;> decide

--@ 3399 3383 | 两类报告对签名医师的资质分别列出一个共同专业与一个该款特有专业。把两款资质合并成一张通用名单，误放恰在只有另一款特有专业的人签名且一般报告识别要求满足时出现 | 仅比较.420两处签名资格的文字，不赋予任何人出具报告的实际权利。固定同一医师两类文书分别受审。common为共同认可的专业资质，left和right分别为两款另列资质。signature为本人已签，identifier是.290(A)的机构识别。排除其他要求和例外。
theorem credentials :
    ∀ common left right signature identifier : Bool,
      let filed := signature && identifier
      let first := filed && (common || left)
      let second := filed && (common || right)
      let union := filed && (common || left || right)
      (first ≠ second ↔ signature = true ∧ identifier = true ∧ common = false ∧ left ≠ right) ∧
      (union = true ∧ first = false ↔
        filed = true ∧ common = false ∧ left = false ∧ right = true) ∧
      (union = true ∧ second = false ↔
        filed = true ∧ common = false ∧ left = true ∧ right = false) := by intro common left; cases common <;> cases left <;> decide

--@ 3400 3396 | 两类不同档案分别规定一般可供审查及两类明确查阅者。即使前者内容及可审查性齐备，后者只有工作人员可看或只有主管部门可看，不能用任一可看替代两方可看 | 比较同一机构在两类文书均适用时的行政审计。review为.405(C)所列可供审查的记录存在，details为另列的处置方案记录存在。held为.425文书完整保有，staff和department分别表示明列双方可以调阅。不假设两条针对同一份文件。
theorem accessForBoth :
    ∀ review details held staff department : Bool,
      let first := review && details
      let second := held && staff && department
      let combined := first && second
      let shortcut := review && held && (staff || department)
      (combined = true → shortcut = true) ∧
      (shortcut = true ∧ combined = false ↔
         review = true ∧ held = true ∧ (staff = true ∨ department = true) ∧
           (details = false ∨ staff ≠ department)) ∧
      (first = true → (shortcut ≠ combined ↔ held = true ∧ staff ≠ department)) ∧
      (second = true → (shortcut ≠ combined ↔ review = true ∧ details = false)) := by intro review details; cases review <;> cases details <;> decide

--@ 3401 | 持续二十四小时的值守安排不等于把重复覆盖的小时累加到二十四。两段安排中首段从零点起，若总时数已够而仍有遗漏，恰是两段均在当日结束前终止。反过来整天覆盖必有足够的累计时数 | 仅核.430(F)明列专门业务的整日覆盖安排。假设24小时的普通日、资格均已核、按整点交接且区间左闭右开。不能从累计小时或书面排班推断实际履行，不涉及人员数量标准。未使用(G)(1)残缺句。
theorem hoursOfCoverage (firstEnd nextStart nextEnd : Nat)
    (h1 : firstEnd ≤ 24) (h2 : nextStart ≤ nextEnd) (h3 : nextEnd ≤ 24) :
    let covers := ∀ hour : Nat, hour < 24 →
       hour < firstEnd ∨ (nextStart ≤ hour ∧ hour < nextEnd)
    let total := 24 ≤ firstEnd + (nextEnd - nextStart)
    (covers ↔ firstEnd = 24 ∨ (nextStart ≤ firstEnd ∧ nextEnd = 24)) ∧
    (covers → total) ∧
    (total ∧ ¬covers ↔
       24 + nextStart ≤ firstEnd + nextEnd ∧ firstEnd < 24 ∧ nextEnd < 24) := by
  intro covers total
  have exactness : covers ↔ firstEnd = 24 ∨ (nextStart ≤ firstEnd ∧ nextEnd = 24) := by
    constructor
    · intro full
      by_cases h : firstEnd = 24
      · exact Or.inl h
      have join := full firstEnd (by omega)
      have last := full 23 (by omega)
      omega
    · intro enough hour within
      omega
  rw [exactness]
  unfold total
  omega

--@ 3350 31939 | 对依法持牌机构的书面复议申请，法规一处按收到起算主管行动期，另一处和州法按提交起算视为拒绝。若两时点可异，先届满的默示拒绝与仍在行动期同时出现的时长恰为收件延迟。收件即提交时差异消失 | 仅检验两个起点的文义。filed和received为已审定有效的法定时点，单位为完整经过的法定日，假定无假日顺延以及录入延迟。申请在收到纠正令后十日期限内、签字内容全，机关始终未行动。若依法以收到为提交，仅取两者相等。未断言邮寄日即提交。
theorem twoReviewClocks (filed received : Nat) (chronology : filed ≤ received) :
    let denied := fun date : Nat => filed + 10 ≤ date
    let pending := fun date : Nat => date < received + 10
    ((∃ date, denied date ∧ pending date) ↔ filed < received) ∧
    (received + 10 - (filed + 10) = received - filed) ∧
    ((∀ date, denied date ↔ ¬pending date) ↔ filed = received) := by
  intro denied pending
  dsimp [denied,pending]
  refine ⟨?_,by omega,?_⟩
  · constructor
    · rintro ⟨d,h⟩
      omega
    · intro h
      exact ⟨filed + 10,by omega⟩
  · constructor
    · intro same
      have first := same (filed + 10)
      omega
    · intro h day
      omega

--@ 2443 2439 4304 4315 | 一项.480的独立违规认定是否还能进入.135医院许可或院外批准的审查，取决于受规制机构身份、.230所列环节及具体事项是否仍在.480范围内。统一标成吊销医院许可，会错把受.140(B)规制的院外单位当成医院 | 仅审.135.140(A)(B)两类对象。hospital为医院内机构，otherwise为依法须批准的院外184B机构，二者互斥且不含(C)其他情形。covered为.230明确的两类环节，applies含.480.020对象和混合物排除。finding为检查后已核实的相应缺陷，限正常通知程序。只计算可能启动的行政路径，不推定实际处罚。
theorem twoRegulators :
    ∀ hospital otherwise covered applies finding : Bool,
      let notice := applies && finding
      let cross := notice && covered
      let license := hospital && cross
      let approval := otherwise && cross
      (hospital = true → otherwise = false) →
      (license = true → approval = false) ∧
      ((license || approval) = true ∧ license = false ↔
         otherwise = true ∧ covered = true ∧ applies = true ∧ finding = true) ∧
      (notice = true ∧ (license || approval) = false ↔
        applies = true ∧ finding = true ∧
         (covered = false ∨ (hospital = false ∧ otherwise = false))) := by intro hospital otherwise; cases hospital <;> cases otherwise <;> decide

--@ 3380 3350 31939 4304 4315 | 对同一事项，.275在许可规则中明文纳入.480。若先把被纳入条当成没有约束力的指针，会删掉一条可能的纠正令依据。若已有另一独立缺陷，仅按机构问能否受纠正令，可能看不出遗漏 | 固定依法持牌机构。scope为.275所涉处置且被引规则适用，含.020例外审查，defect为机关另核相应缺陷，other为另有独立纠正依据。假设纳入即构成.035及§9下规章依据。inspected为.600(C)检查通知条件，排紧急例外。仅问主管有无此路径或通知义务，未认定已发令。
theorem incorporatedDuty :
    ∀ scope defect other inspected : Bool,
      let incorporated := scope && defect
      let power := incorporated || other
      let inspectionNotice := incorporated && inspected
      (power ≠ other ↔ scope = true ∧ defect = true ∧ other = false) ∧
      (inspectionNotice = true → power = true) ∧
      (power = true ∧ inspectionNotice = false ↔
        (other = true ∧ (scope = false ∨ defect = false)) ∨
        (scope = true ∧ defect = true ∧ inspected = false)) ∧
      ((∀ fault : Bool, ((scope && fault) || other) = other) ↔
        scope = false ∨ other = true) := by intro scope; cases scope <;> decide

--@ 4302 4304 4305 | 一般适用范围把家庭所涉特定类别纳入，.100(G)又将其使用者来源从该项日历年要求中排除。把该项排除上提为全章排除，会漏掉哪些一般适用对象，可以与原本未纳入的其他居民事项分开 | 只审.004与.100(G)的主体及排除层次，固定无.020(B)混合物等独立排除时的原始分类。privateHome是居民私人住所，listed为法规明列家庭类别，来自该类家庭使用者的事实已单独核定。其他机构限已核定的产生者。排除交叉身份。
theorem homeException :
    ∀ privateHome listed exempt : Bool,
      let scope := !exempt && (!privateHome || listed)
      let annual := scope && !(privateHome && listed)
      (annual = true ↔ exempt = false ∧ privateHome = false) ∧
      (scope = true ∧ annual = false ↔
         exempt = false ∧ privateHome = true ∧ listed = true) ∧
      ((∀ eligible : Bool, (!exempt && (!privateHome || eligible)) = annual) ↔
        exempt = true ∨ privateHome = false) := by decide

--@ 4305 | 两个相邻日历年的合格档案不能合并计作两次就算每年均有。若总数已达二而年度要求未满足，恰是其中一年为零，另一年不少于二 | 固定同一非家庭使用者来源的一项持续适用义务，无豁免。first和second只计各自完整日历年已独立核准的事件数。仅审日历年分组，不计算操作时间、期限中断或个案结果。
theorem annualBoundary (first second : Nat) :
    let perYear := 1 ≤ first ∧ 1 ≤ second
    let aggregate := 2 ≤ first + second
    (perYear → aggregate) ∧
    (aggregate ∧ ¬perYear ↔
       (first = 0 ∧ 2 ≤ second) ∨ (second = 0 ∧ 2 ≤ first)) ∧
    (first + second = 2 → (perYear ↔ first = second)) := by
  dsimp
  omega

--@ 4308 4313 | 结果与承载结果的登记表各有三年留存文字。分别假定法定起点后，同一档案按较晚终点计算时，若仅用登记表终点，恰在表先到期而结果未到期时少算。对所有时点等价，当且仅当表的起点不早于结果起点 | 只问行政记录的期限。假设同一张表承载一份.150(E)(7)记录，.500(B)也适用。resultAt与formAt为外部核定起点，整数周年轴。未断言两者实际上可异，未认定已可销毁，排除其他更长要求。
theorem recordsAndLog (resultAt formAt : Nat) :
    let combined := fun d : Nat => resultAt + 3 ≤ d ∧ formAt + 3 ≤ d
    let simplified := fun d : Nat => formAt + 3 ≤ d
    (∀ d, simplified d ∧ ¬combined d ↔ formAt + 3 ≤ d ∧ d < resultAt + 3) ∧
    ((∀ d, simplified d ↔ combined d) ↔ resultAt ≤ formAt) ∧
    (max (resultAt + 3) (formAt + 3) - (formAt + 3) = resultAt - formAt) := by
  intro combined simplified
  dsimp [combined,simplified]
  refine ⟨by intro d; omega,?_,by omega⟩
  constructor
  · intro eq
    have one := eq (formAt + 3)
    omega
  · intro h d
    omega

--@ 4309 4314 | 州内与州外审批机关按文书对应地点分开。处置场文件与另申请特别批准的场所文件可能分别归属不同辖区。只用第一份的辖区判两份，在第二份只有一方审批且两地不同、第一份过关时改变判断 | 仅比较.200有关款列明的处置场审批及.550(D)另一路场所审批。假设一机构两份独立档案，各活动、地点、法定条件和机关资格已另核，第二份须适用(D)。place与otherPlace为各自州外标志。只审文书归属，不表明任何实际处置合法。
theorem twoApprovalFiles :
    ∀ place otherPlace stateOne outOne stateTwo outTwo : Bool,
      let first := if place then outOne else stateOne
      let second := if otherPlace then outTwo else stateTwo
      let copied := if place then outTwo else stateTwo
      ((first && second) ≠ (first && copied) ↔
        first = true ∧ place ≠ otherPlace ∧ stateTwo ≠ outTwo) ∧
      ((∀ localAuth remoteAuth : Bool,
          (first && (if otherPlace then remoteAuth else localAuth)) =
          (first && (if place then remoteAuth else localAuth))) ↔
        first = false ∨ place = otherPlace) := by intro place otherPlace stateOne; cases place <;> cases otherPlace <;> cases stateOne <;> decide

--@ 4315 31367 | 非.200的普通罚款条按日给上下限，州法普通授权以每次违法为上限。若D日合计且认定K次违法，两个金额区间在D不超过5K时才有交集。只有D不超过K时，上限完全不改变原逐日金额集合 | 按.600(D)及第111章127A节比较整数美元。假设普通违法已经定罪，先把每天100至500美元加总，再用K次各500美元的合计上限。未定哪些日期计作独立违法，排除不当处置、另法处罚及豁免。没有主张真实量罚存在冲突。
theorem daysAndOffenses (days counts : Nat) :
    let daily := fun amount : Nat => 100 * days ≤ amount ∧ amount ≤ 500 * days
    let limited := fun amount : Nat => daily amount ∧ amount ≤ 500 * counts
    ((∃ amount, limited amount) ↔ days ≤ 5 * counts) ∧
    ((∀ amount, daily amount ↔ limited amount) ↔ days ≤ counts) ∧
    (counts = 1 → ((¬∃ amount, limited amount) ↔ 6 ≤ days)) := by
  intro daily limited
  have yes : (∃ amount, limited amount) ↔ days ≤ 5 * counts := by
    dsimp [limited,daily]
    constructor
    · rintro ⟨n,bounds⟩
      omega
    · intro range
      exact ⟨100 * days,by omega⟩
  refine ⟨yes,?_,by rw [yes]; omega⟩
  dsimp [limited,daily]
  constructor
  · intro same
    have top := same (500 * days)
    omega
  · intro h amount
    omega

--@ 4309 4315 31367 | 在.200所涉特定场所审批文书上，按地点认错审批机关会双向改变是否存在该项缺陷。若另已具备定罪与法定特别处罚要件，错认才传到所选处罚分支。单凭缺陷不能推断有定罪 | 限.200原文指明须有相应机关批准的同一种场所。确认无其他授权、无豁免。convicted为外部定罪事实，statute为另已核定落入§127A不当处置类别。仅比较固定给定证据下的文书筛查，不重判定罪、刑罚或实际处置。
theorem jurisdictionPenalty :
    ∀ outside localApproval foreignApproval convicted statute : Bool,
      let correct := if outside then foreignApproval else localApproval
      let broad := localApproval || foreignApproval
      let narrow := localApproval && foreignApproval
      let exactReview := !correct && convicted && statute
      let broadReview := !broad && convicted && statute
      let narrowReview := !narrow && convicted && statute
      (exactReview ≠ broadReview ↔
        convicted = true ∧ statute = true ∧
          ((outside = true ∧ localApproval = true ∧ foreignApproval = false) ∨
           (outside = false ∧ localApproval = false ∧ foreignApproval = true))) ∧
      (exactReview ≠ narrowReview ↔
        convicted = true ∧ statute = true ∧
          ((outside = true ∧ localApproval = false ∧ foreignApproval = true) ∨
           (outside = false ∧ localApproval = true ∧ foreignApproval = false))) ∧
      (broadReview ≠ narrowReview ↔
        convicted = true ∧ statute = true ∧ localApproval ≠ foreignApproval) := by intro outside localApproval foreignApproval convicted statute; cases outside <;> cases localApproval <;> cases foreignApproval <;> cases convicted <;> cases statute <;> decide

--@ 31785 | 2012年§70F第1项改变同意形式，第2项仍按本次披露审查。固定一个披露结果时，新旧联合结果相同当且仅当仅有口头与仅有书面两类情景的可行性相同，或者两者皆无及两者都有均可行。合计后满足此条件而在某个披露结果下不满足，恰好使单项比较漏掉联合变化 | 限同一医生与同一成年当事人，一个拟办事项和另一份已存结果向具体第三人的披露。两版均适用，无报告、雇主要求、豁免或身份争议。只比较第1、2项同意形式，排除.300(C)另项文书及其余门槛。W与V为分别独立满足两版的书面及口头知情同意，R为另一份结果的本次合格书面授权。未假设签字自动构成口头同意。情景集可为空。旧文用2012年汇编的7月26日前文本。
theorem change2012 (support : Bool → Bool → Bool → Bool) :
    let old := fun w r => support w false r || support w true r
    let updated := fun v r => support false v r || support true v r
    let pooled := fun w v => support w v false || support w v true
    let stable := fun a b c d : Bool => b = c ∨ (a = true ∧ d = true)
    let byRelease := fun r => stable (support false false r) (support false true r)
      (support true false r) (support true true r)
    let overall := stable (pooled false false) (pooled false true)
      (pooled true false) (pooled true true)
    let one := ∀ i, (∃ r, old i r = true) ↔ (∃ r, updated i r = true)
    let two := ∀ r, (∃ i, old i r = true) ↔ (∃ i, updated i r = true)
    let joint := ∀ r i, old i r = updated i r
    (joint ↔ ∀ r, byRelease r) ∧ two ∧ (one ↔ overall) ∧
      (one ∧ two ∧ ¬joint ↔ overall ∧ ∃ r, ¬byRelease r) := by
  intro old updated pooled stable byRelease overall one two joint
  have cells : ∀ a b c d : Bool,
      ((a || b) = (a || c) ∧ (c || d) = (b || d)) ↔ stable a b c d := by
    dsimp [stable]
    decide
  have join : joint ↔ ∀ r, byRelease r := by
    apply forall_congr'
    intro r
    exact (Bool.forall_bool).trans (cells _ _ _ _)
  have eqTwo : two := by
    intro r
    simp only [old, updated, Bool.exists_bool, Bool.or_eq_true]
    grind
  have eqOne : one ↔ overall := by
    dsimp [overall]
    rw [← cells]
    have rearrange : ∀ a b c d : Bool,
        (((a || b) = true ∨ (c || d) = true) ↔ ((a || c) || (b || d)) = true) := by decide
    have truth : ∀ a b : Bool, (a = true ↔ b = true) ↔ a = b := by decide
    simp only [one, old, updated, pooled, Bool.forall_bool, Bool.exists_bool,
      rearrange, truth]
  refine ⟨join, eqTwo, eqOne, ?_⟩
  rw [eqOne, join]
  simp only [eqTwo, true_and, Bool.forall_bool, Bool.exists_bool]
  grind

--@ 31785 | 把候选共同文书严格限于000、011、111的子集时，要使新旧两项各自的结果集合不变而联合结果改变，三种情景缺一不可。在全体三种情景中，只从旧集合删去01。新制度不再产生01，因为原有的011在新制下与111合并。 | 顺序为拟办事项旧版书面知情同意、新版口头知情同意、独立既存结果本次向第三人披露的书面授权。000、011、111是模型选取的情景，无频率含义。输出第一位表示第1项同意要求通过，第二位表示第2项授权通过。身份披露如须许可一概另行取得。其余限定同change2012。
theorem threeFiles :
    ∀ none oral both : Bool,
      let files := fun (w v r : Bool) =>
        (none && !w && !v && !r) || (oral && !w && v && r) || (both && w && v && r)
      let old := fun w r => files w false r || files w true r
      let updated := fun v r => files false v r || files true v r
      let single := (∀ x, (∃ r, old x r = true) ↔ (∃ r, updated x r = true)) ∧
        (∀ r, (∃ x, old x r = true) ↔ (∃ x, updated x r = true))
      let joint := ∀ x r, old x r = updated x r
      (single ∧ ¬joint ↔ none = true ∧ oral = true ∧ both = true) ∧
      (none = true → oral = true → both = true → ∀ x r,
        (old x r = true ↔ x = false ∨ r = true) ∧
        (updated x r = true ↔ x = r)) := by
  intro none oral both
  cases none <;> cases oral <;> cases both <;>
    simp [Bool.forall_bool, Bool.exists_bool]

--@ 3385 31785 | 若在上述两版同意形式外始终另审一项足以证明旧版书面同意的必要文件，则新制在此层不会比旧制多放过任何一件。仅当某件文件本已充分却未取得口头同意时，新旧档案筛查结果才有差异。三情景例中不会出现这类文件。 | 限有权医师及文件义务同时适用的假设。file指.300(C)文字列明的文件且足以证明旧版所需书面同意，written和verbal按§70F各自版本。两版在该文书条件外其余门固定。没有断定旧规在修法后继续有效，也未把文件与口头同意自动等同。
theorem writtenOverlay :
    ∀ written verbal file : Bool,
      let full := file && written
      let formerly := full && written
      let revised := full && verbal
      (revised = true → formerly = true) ∧
      (formerly ≠ revised ↔ file = true ∧ written = true ∧ verbal = false) ∧
      ((∀ evidence : Bool, (evidence && written && verbal) = (evidence && written)) ↔
        written = false ∨ verbal = true) := by decide

--@ 31785 | 第1项同意与第2项授权都不能使雇主增设的录用条件合法。若只按§70F整体是否触发第93A章第2节的转接进行比较，另有独立违反事项时，删掉雇主禁令会被掩盖。逐行为人比较则仍能发现。 | 比较一名雇主及不同的一位医生，各自行为适用同条。condition为已把该项要求作为录用条件，tested和released为医生已分别作出受约束的行为，consent与permit为其各项所需同意。排除法定报告、身份另案、豁免及其他独立行为。只审法定转接，不推断民事诉权、赔偿或实际责任判决。
theorem employmentGate :
    ∀ condition tested consent released permit : Bool,
      let clinician := (tested && !consent) || (released && !permit)
      let anyViolation := condition || clinician
      let collapsed := clinician
      let correctlyAssigned := (condition, clinician)
      let skipped := (false, clinician)
      (anyViolation = collapsed ∧ correctlyAssigned ≠ skipped ↔
        condition = true ∧ ((tested = true ∧ consent = false) ∨
          (released = true ∧ permit = false))) ∧
      (anyViolation ≠ collapsed ↔
        condition = true ∧ (tested = false ∨ consent = true) ∧
          (released = false ∨ permit = true)) := by intro condition tested; cases condition <;> cases tested <;> decide

--@ 3356 3383 3385 | 把联邦优先错误扩大到其他人的独立告知责任，会在本人依法取得直接副本而另一人仍须另行告知且未履行时，错误判定两者均合规。只审副本交付本身，两种编码则永远看不出差别。 | 固定同一文书及两类行为人。duty按federalWindow且限已到合规日，state为相关州门已过，separate为另经外部核准的其他主体适用告知义务，done为已履行。按79 FR 7304只对相抵限制取优先。未将.300(C)(4)关于咨询可得性的说明读成实际事后咨询义务。
theorem companionDuty :
    ∀ duty state separate copy done : Bool,
      let provided := (!duty || copy) && (!copy || state || duty)
      let complete := provided && (!separate || done)
      let blanket := provided && (duty || !separate || done)
      (complete = true → blanket = true) ∧
      (blanket = true ∧ complete = false ↔
        duty = true ∧ copy = true ∧ separate = true ∧ done = false) ∧
      (∀ chosen, (∃ satisfied, (((!duty || chosen) && (!chosen || state || duty)) &&
        (!separate || satisfied)) = true) ↔
        ((!duty || chosen) && (!chosen || state || duty)) = true) := by intro duty state; cases duty <;> cases state <;> decide

--@ 3345 3348 3385 | 同为特别申请，医院或诊所控制的机构须提交批准证申请，其他独立机构走许可申请。只核申请类别而不核.300(D)要求的随附制度副本，会在类别正确但漏件时多放过一份。附有副本也不能弥补类别错误。 | 以.030(A)和.300(D)直接规定的两类普通申请为限。不含筛查项目、转交站、豁免、等效认定或双重主体。host为持牌医院或诊所控制，certificate为所申请的类别且二选一，file为随申请向主管机关提交(A)至(C)全套制度副本，其内容另核。只判断此两项文书，不判发证。
theorem approvalPacket :
    ∀ host certificate file : Bool,
      let rightForm := host == certificate
      let complete := rightForm && file
      let independentOnly := !certificate && file
      (rightForm = true ∧ complete = false ↔
        host = certificate ∧ file = false) ∧
      (complete ≠ independentOnly ↔ host = true ∧ file = true) ∧
      (file = true ∧ complete = false ↔ file = true ∧ host ≠ certificate) := by decide

--@ 3345 3385 | 机构仅在.300(F)规定的转交身份下被追问(B)至(E)的文书义务。只考察对方是否受本章调整会漏掉明文要求的本地义务。已有本地独立义务时，按机构汇总会掩盖漏项。 | 固定持牌机构。station指在本件兼具转交站角色，outside为对方机构不在.180范围，local为该持牌机构另有本地事项独立适用(B)至(E)文书要求。只比较应审档案，不推断(E)内部条件均满足或(A)被(F)纳入。
theorem collectionFiles :
    ∀ station outside localFile : Bool,
      let referred := station && outside
      let institution := localFile || referred
      (institution ≠ localFile ↔
        localFile = false ∧ station = true ∧ outside = true) ∧
      (institution = localFile ∧ referred = true ↔
        localFile = true ∧ station = true ∧ outside = true) ∧
      ((∀ o, (localFile || (station && o)) = localFile) ↔
        localFile = true ∨ station = false) := by decide

--@ 3383 31937 | 已发生普通转办时，对开单人通知与另选直接报告不可混同。若已获开单人请求及转办方许可，只有实际直接报告才要求另送转办方副本。仅以请求加许可触发副本，会在哪些完整档案上误报可以精确定位。 | 固定非.300类别，原请求由一位法定医师书面提出，转办及对方资质另核。sent为直接回到该名开单医师，notice包括名称、地址及有关识别，allowed为转办方已作许可决定，duplicate为已另送转办方。无直接报告时普通路径其余条件均满足，其他必要授权均具备。
theorem noticeAndCopy :
    ∀ notice requested allowed sent duplicate : Bool,
      let enabled := requested && allowed
      let rest := notice && (!sent || enabled)
      let correct := rest && (!sent || duplicate)
      let accelerated := rest && (!enabled || duplicate)
      (accelerated = true → correct = true) ∧
      (correct = true ∧ accelerated = false ↔
        notice = true ∧ requested = true ∧ allowed = true ∧
        sent = false ∧ duplicate = false) ∧
      (sent = true → (correct = true ↔
        notice = true ∧ requested = true ∧ allowed = true ∧ duplicate = true)) := by intro notice requested; cases notice <;> cases requested <;> decide
end MA.Publichealth73.Publichealth
#print axioms MA.Publichealth73.Publichealth.stateCopy
#print axioms MA.Publichealth73.Publichealth.federalWindow
#print axioms MA.Publichealth73.Publichealth.personalRequest
#print axioms MA.Publichealth73.Publichealth.cliaPermission
#print axioms MA.Publichealth73.Publichealth.coarseProjection
#print axioms MA.Publichealth73.Publichealth.twoLetters
#print axioms MA.Publichealth73.Publichealth.whichSignature
#print axioms MA.Publichealth73.Publichealth.consentAndRecord
#print axioms MA.Publichealth73.Publichealth.reportException
#print axioms MA.Publichealth73.Publichealth.releaseByRequest
#print axioms MA.Publichealth73.Publichealth.twoExceptions
#print axioms MA.Publichealth73.Publichealth.writtenWaiver
#print axioms MA.Publichealth73.Publichealth.transitionDates
#print axioms MA.Publichealth73.Publichealth.trainerAccess
#print axioms MA.Publichealth73.Publichealth.raisingOrTraining
#print axioms MA.Publichealth73.Publichealth.guideAndPatron
#print axioms MA.Publichealth73.Publichealth.foodPermission
#print axioms MA.Publichealth73.Publichealth.supplementInForce
#print axioms MA.Publichealth73.Publichealth.presetChoices
#print axioms MA.Publichealth73.Publichealth.retailException
#print axioms MA.Publichealth73.Publichealth.boardVariance
#print axioms MA.Publichealth73.Publichealth.approvalAndReview
#print axioms MA.Publichealth73.Publichealth.credentials
#print axioms MA.Publichealth73.Publichealth.accessForBoth
#print axioms MA.Publichealth73.Publichealth.hoursOfCoverage
#print axioms MA.Publichealth73.Publichealth.twoReviewClocks
#print axioms MA.Publichealth73.Publichealth.twoRegulators
#print axioms MA.Publichealth73.Publichealth.incorporatedDuty
#print axioms MA.Publichealth73.Publichealth.homeException
#print axioms MA.Publichealth73.Publichealth.annualBoundary
#print axioms MA.Publichealth73.Publichealth.recordsAndLog
#print axioms MA.Publichealth73.Publichealth.twoApprovalFiles
#print axioms MA.Publichealth73.Publichealth.daysAndOffenses
#print axioms MA.Publichealth73.Publichealth.jurisdictionPenalty
#print axioms MA.Publichealth73.Publichealth.change2012
#print axioms MA.Publichealth73.Publichealth.threeFiles
#print axioms MA.Publichealth73.Publichealth.writtenOverlay
#print axioms MA.Publichealth73.Publichealth.employmentGate
#print axioms MA.Publichealth73.Publichealth.companionDuty
#print axioms MA.Publichealth73.Publichealth.approvalPacket
#print axioms MA.Publichealth73.Publichealth.collectionFiles
#print axioms MA.Publichealth73.Publichealth.noticeAndCopy
