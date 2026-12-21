import Std


namespace Civil
abbrev T := Option Bool
def y : T := some true
def n : T := some false
def both : T → T → T
  | some false, _ | _, some false => n
  | some true, some true => y
  | _, _ => none
def alt : T → T → T
  | some true, _ | _, some true => y
  | some false, some false => n
  | _, _ => none
def every (xs : List T) := xs.foldr both y
def anyOf (xs : List T) := xs.foldr alt n
def neg (v : T) := v.map Bool.not
def atLeast (a : Option Nat) (k : Nat) := a.map fun x => decide (k ≤ x)

-- Where amounts occur they are in like units of account.
def above (a : Option Nat) (k : Nat) := atLeast a (k+1)
def money (p : Prop) [Decidable p] : T := some (decide p)
def consensus (flag yes no : T) : T :=
  if yes == no then yes else match flag with | some true => yes | some false => no | none => none

def interval (x a b : Nat) := money (a ≤ x ∧ x ≤ b)
def agree (x z : T) := if x == z then x else none





-- Calendar dates are comparable keys. Callers supply lawful anniversaries, not multiples of days.
def byDate (a b : Option Nat) : T := do
  let x ← a
  let z ← b
  return decide (x ≤ z)
def same {α : Type} [DecidableEq α] (a b : α) := money (a = b)

-- 110G §§2–5,7,9,11. Evaluate each governing rule separately under §3(c).
structure Scope where
  parties : Option Nat := some 2
  businessCommercialGovernment : T := y
  partiesEachAgreed : T := y
  onOrAfterEffective : T := y
  succession : T := n
  ucc : T := n
  uccCarveBack : T := n
  family : T := n
  judicial : T := n
  utilityTermination : T := n
  primaryHomeNotice : T := n
  healthTermination : T := n
  lifeTerminationExceptAnnuity : T := n
  dangerousRecallOrFailure : T := n
  hazardDocument : T := n
  otherGoverningExtent : T := n
def scope (a : Scope) :=
  let excluded := anyOf [a.succession, both a.ucc (neg a.uccCarveBack), a.family,
    a.judicial,a.utilityTermination,a.primaryHomeNotice,a.healthTermination,
    a.lifeTerminationExceptAnnuity,a.dangerousRecallOrFailure,a.hazardDocument]
  every [atLeast a.parties 2,a.businessCommercialGovernment,a.partiesEachAgreed,
    a.onOrAfterEffective,alt (neg excluded) a.otherGoverningExtent]
structure Authentication where
  lawRequiresSignatureOrRecord : T := y
  notarize : T := y
  acknowledge : T := n
  verify : T := n
  oath : T := n
  authorizedForAct : T := y
  electronicSoundSymbolProcess : T := y
  adoptedOrExecutedByActor : T := y
  intentToSign : T := y
  allRequiredInformation : T := y
  attached : T := y
  logicallyAssociated : T := n
  variedByValidAgreement : T := n
def auth11 (s : Scope) (a : Authentication) :=
  let kind := anyOf [a.notarize,a.acknowledge,a.verify,a.oath]
  let sig := every [a.electronicSoundSymbolProcess,a.adoptedOrExecutedByActor,a.intentToSign]
  every [scope s,a.lawRequiresSignatureOrRecord,kind,a.authorizedForAct,sig,
    a.allRequiredInformation,alt a.attached a.logicallyAssociated,neg a.variedByValidAgreement]
def refusedElectronicOnly (s : Scope) (soleGroundElectronic : T) :=
  both (scope s) soleGroundElectronic

-- 111 §72U. An exact type distinguishes covered provisions from 72AA, 72V etc.
inductive ReceiverSection | n72 | o72 | p72 | q72 | r72 | s72 | t72 | outside
  deriving DecidableEq
def rulemaking (actorDepartment ruleOrRegulation necessary : T) (targets : List ReceiverSection) :=
  let covers := money (targets ≠ [] ∧ .outside ∉ targets)
  let applies := every [actorDepartment,ruleOrRegulation,necessary,covers]
  (applies,applies) -- power, affirmative directive
def receiverS (appointed72N suing leave grossNegligence intentional : T) :=
  let personal := alt grossNegligence intentional
  (every [appointed72N,suing,neg leave],both appointed72N personal,both appointed72N (neg personal))
def receiverT (order72N during violation promptlyCorrected : T) :=
  let licensed := both order72N during
  (licensed,every [licensed,violation,neg promptlyCorrected])

-- 118E §§39–46. 'both' means routes coexist, not cumulative payment.
structure Routes where
  internal : T
  separate : T
  coexist : T
  deriving DecidableEq,Repr
def cumulative (inner other : T) : Routes := ⟨inner,other,both inner other⟩
def add46 (secNum : Nat) (available otherAvailable : T) :=
  cumulative (both (interval secNum 39 45) available) otherAvailable
def civil44 (violation ag da : T) (filed sixthAnniversary : Option Nat) :=
  every [violation,alt ag da,byDate filed sixthAnniversary]
def amount44 (damage costs amount : Nat) :=
  (money (amount = 3*(damage+costs)),money (amount = 3*damage+costs))
def suffolk45 (chapterAction district superior suffolk : T) :=
  every [chapterAction,alt district superior,suffolk]
def excess42 (coveredService knowing willful : T) (rate charged : Nat) :=
  every [coveredService,knowing,willful,money (rate < charged)]

-- Policy only. 149 §143A does not itself prohibit a product.
def welfare143A (factoryCompetition workerHealth industrialHomework livingStandards : T) :=
  (alt factoryCompetition workerHealth,both industrialHomework (alt workerHealth livingStandards))
def prohibition144 (industrialHomework listedNonGarment garment hosiery womensMillinery
    commissionerFinding investigationAndHearing _permit : T) :=
  both industrialHomework (anyOf [listedNonGarment,every [garment,neg hosiery,neg womensMillinery],
    both commissionerFinding investigationAndHearing])
-- 150B §§1–3. Distinguish policy from procedural authority.
inductive Service | food | fuel | water | electricity | gas | hospital | medical | other
  deriving DecidableEq
def essential (k : Service) := money (k ≠ .other)
structure Dispute where
  subject : Service := .water
  industrial : T := y
  wagesHoursOrTerms : T := y
  production : T := n
  distribution : T := y
  threatens : T := y
  immediate : T := y
  substantial : T := y
  dangerousCurtailment : T := y
  peacefullySettled : T := n
def policy150 (a : Dispute) :=
  let common := every [essential a.subject,alt a.production a.distribution,a.industrial]
  let publicInterest := every [common,a.distribution,a.threatens,a.substantial]
  let primary := both common a.wagesHoursOrTerms
  let procedures := both primary (neg a.peacefullySettled)
  let intervention := every [common,neg a.peacefullySettled,a.threatens,a.immediate,
    a.substantial,a.dangerousCurtailment]
  (publicInterest,primary,procedures,intervention)
def intervention3 (secretaryFindsUnsettledImminentSubstantialEssential certified investigated
    hearingAllOrImpracticable governorProclaimsDanger governorProclaimsInterestPolicy : T) :=
  let duty := secretaryFindsUnsettledImminentSubstantialEssential
  (duty,every [duty,certified,investigated,hearingAllOrImpracticable,
    governorProclaimsDanger,governorProclaimsInterestPolicy])

-- 151E §§2–6. Each predicate denotes the full facts of the named transaction.
def prohibited2 (maBusiness arrangementLocal contractExecutedMA refusalLocal employmentLocal
    prohibitedBasis knowingWillfulAid federalAuthority foreignPreference intergovernmentPreference
    internationalTransit : T) :=
  let direct := both prohibitedBasis (anyOf [arrangementLocal,contractExecutedMA,refusalLocal,employmentLocal])
  every [maBusiness,alt direct knowingWillfulAid,
    neg (anyOf [federalAuthority,foreignPreference,intergovernmentPreference,internationalTransit])]
def relief151 (violation injured ag willful noticeAll hearing merits granted : T)
    (filing fourthAnniversary : Option Nat) :=
  let timely := byDate filing fourthAnniversary
  let privateRight := every [timely,violation,injured]
  let agRight := every [timely,ag,violation]
  let injunction := alt agRight privateRight
  (cumulative privateRight injunction, both privateRight willful,
   every [injunction,noticeAll,hearing,merits,granted])
def cap151 (eligible : T) (actual requested : Nat) :=
  both eligible (money (requested ≤ 3*actual))
def void151 (violates complianceWouldViolate : T) := alt violates complianceWouldViolate
def preserve151 (antitrust antiDiscrimination previouslyApplies : T) :=
  both previouslyApplies (alt antitrust antiDiscrimination)

-- 156C §§2,24–25,38–39. Roles and asset titles are distinct.
def membership (admitted terminated : T) := both admitted (neg terminated)
def manager25 (designatedUnderAgreement stillInOffice _member : T) :=
  both designatedUnderAgreement stillInOffice
def authority24 (manager member hasManager variation agreementPermission : T) :=
  consensus variation agreementPermission (consensus hasManager manager member)
def property38 (llcShare member propertyOfCompany : T) :=
  (llcShare,both member propertyOfCompany) -- personal property, direct title denied qua member
def assignment39 (holdsInterest restricted actualAssignment allOthersApprove writtenProcedureMet
    assignedAll varyingCessation : T) :=
  let assignable := both holdsInterest (neg restricted)
  let transferred := both assignable actualAssignment
  (assignable,both transferred (alt allOthersApprove writtenProcedureMet),
    every [transferred,assignedAll,neg varyingCessation])

-- 156D §§1.25,1.27,1.30,1.40,1.42.
def filing125 (approved feePaid : T) := both approved feePaid
def refusal125 (annualReport written reasons : T) (days : Option Nat) :=
  every [written,reasons,neg (consensus annualReport (above days 90) (above days 5))]
inductive Proposition127 | originalOnFile | contentTrue | legalExistence | other
  deriving DecidableEq
def conclusive (copy certified filedBySecretary : T) (claim : Proposition127) :=
  every [copy,certified,filedBySecretary,money (claim = .originalOnFile)]
inductive Instrument130 | regulation | form | fee | policy | other
  deriving DecidableEq
def power130 (kind : Instrument130) (secretary chapterDuty reasonablyNecessary : T) :=
  let power := every [secretary,chapterDuty,reasonablyNecessary]
  (power,both power (money (kind ≠ .other))) -- general and enumerated
structure Record where
  current : T := y
  nominee : T := n
  distinctBeneficiaries : Option Nat := none
  coOwners : Option Nat := some 1
  entity : T := n
  fiduciaries : T := n
  singleTrustEstateAccount : T := n
def registeredCount (a : Record) : Option Nat :=
  let grouped := every [atLeast a.coOwners 1,neg (above a.coOwners 3)]
  let countsOne := anyOf [grouped,a.entity,both a.fiduciaries a.singleTrustEstateAccount]
  let ordinary := if countsOne == y then some 1 else none
  if a.current != y then none else match a.nominee with
    | some true => a.distinctBeneficiaries
    | some false => ordinary
    | none => if ordinary == a.distinctBeneficiaries then ordinary else none
def similar142 (registered substantiallySimilar reasonableSame : T) :=
  every [registered,substantiallySimilar,reasonableSame]
-- Sum only disjoint, deduplicated record classes. No automatic (b)/(c) override.
def total142 (disjointAfterMerging : T) (records : List Record) : Option Nat :=
  if disjointAfterMerging != y then none
  else records.foldl (fun acc x => do return (← acc) + (← registeredCount x)) (some 0)
def shareholder140 (registered beneficial certificateOnFile grantsRight : T) :=
  alt registered (every [beneficial,certificateOnFile,grantsRight])

-- 175 §2: promised contingent performance. No actual catastrophe is required.
def insurance (agreement consideration promise cash equivalent valuableAct
    conditionedOnDestruction loss injury otherPartyInterest : T) :=
  every [agreement,consideration,promise,anyOf [cash,equivalent,valuableAct],
    anyOf [conditionedOnDestruction,loss,injury],otherPartyInterest]
-- 175H §§6–8.
def civil6 (benefitOrPayment knowsNotEntitled presentsOrCauses knows fraudulentIntent falseStatement : T) :=
  alt (both benefitOrPayment knowsNotEntitled) (every [presentsOrCauses,knows,fraudulentIntent,falseStatement])
def health8 (civil convicted2 convicted3 separateLaw : T) :=
  let restitution := alt convicted2 convicted3
  (cumulative civil restitution,cumulative (alt civil restitution) separateLaw)
def sumHealth (paid reasonableFees costsIncludingInvestigation : Nat) :=
  paid+reasonableFees+costsIncludingInvestigation

-- 183B §§2,6,36,37,40,41.
def goodFaith6 (governed contract duty performance enforcement : T) :=
  every [governed,alt contract duty,alt performance enforcement]
def developer (disposesOrOffers notPreviouslyDisposed successor22 : T) :=
  alt (both disposesOrOffers notPreviouslyDisposed) successor22
def purchaser (developerParty voluntary legalOrEquitable securityOnly : T) :=
  every [neg developerParty,voluntary,legalOrEquitable,neg securityOnly]
structure Sale where
  free : T := n
  court : T := n
  government : T := n
  foreclosureOrDeed : T := n
  cancelAnytimeAnyReasonNoPenalty : T := n
  unitWhollyOutside : T := n
  signingWhollyOutside : T := n
  offeredInState : T := n
  developerOffering : T := y
  concurrentUnits : Option Nat := some 2
  propertyOrAllToOne : T := n
def exempt36 (a : Sale) :=
  anyOf [a.free,a.court,a.government,a.foreclosureOrDeed,a.cancelAnytimeAnyReasonNoPenalty,
    every [a.unitWhollyOutside,a.signingWhollyOutside,neg a.offeredInState],
    both a.developerOffering (neg (above a.concurrentUnits 1)),a.propertyOrAllToOne]
def prep37 (a : Sale) (covered developerParty publicOffering responsibilityTransferred : T) :=
  every [covered,neg (exempt36 a),developerParty,publicOffering,neg responsibilityTransferred]
def satisfies40 (coveredTimeShare developerParty registeredNow deliveredToPurchaser copyOfSECFiling : T) :=
  every [coveredTimeShare,developerParty,registeredNow,deliveredToPurchaser,copyOfSECFiling]
def delivery41 (required beforeTransfer byContract fullStatementPackage resaleDisclosures : T)
    (businessDaysBefore : Option Nat) (received : T) (elapsedAfterReceipt : Option Nat) :=
  let materials := every [received,fullStatementPackage,resaleDisclosures]
  let met := every [materials,beforeTransfer,byContract]
  let avoidable := both required (consensus materials
    (both (neg (above businessDaysBefore 3)) (neg (above elapsedAfterReceipt 3))) y)
  (both required met,avoidable)

-- 184A §§5,8,9. A result of y means invalidation by this route, not validity otherwise.
inductive Interest | option | refusal | lease | easement | other
  deriving DecidableEq,Repr
structure Tenure where
  kind : Interest := .option
  landOrMineral : T := y
  inGross : T := y
  deferredLease : T := y
  originallyNonvested : T := y
  legal : T := y
  equitable : T := n
  validUnderPre1955 : T := n
  otherSaving : T := n
  created : Option Nat := some 19910101
  government : T := n
  agency : T := n
  subdivision : T := n
  publicInstrumentality : T := n
  publicAuthority : T := n
  quasiPublic : T := n
  created40F : T := n
  closed30Creation : T := y
  closed30Execution : T := y
  closed50Creation : T := y
  exercised30 : T := n
  possessed30 : T := n
  vested30 : T := n
  exercised50 : T := n
  vested50 : T := n
def afterTransition (d : Option Nat) :=
  if d == some 19900630 then none else above d 19900630
def covered5 (a : Tenure) :=
  every [alt a.legal a.equitable,neg a.validUnderPre1955,neg a.otherSaving,afterTransition a.created]
def publicHolder (a : Tenure) :=
  anyOf [a.government,a.agency,a.subdivision,a.publicInstrumentality,a.publicAuthority,
    a.quasiPublic,a.created40F]
def target5 (a : Tenure) (special : Bool) :=
  match a.kind with
  | .option | .refusal => both a.inGross a.landOrMineral
  | .lease => if special then y else a.deferredLease
  | .easement => both a.inGross a.originallyNonvested
  | .other => n
def ordinary5 (a : Tenure) :=
  every [covered5 a,target5 a false,
    match a.kind with
    | .option | .refusal => both a.closed30Creation (neg a.exercised30)
    | .lease => both a.closed30Execution (neg a.possessed30)
    | .easement => both a.closed30Creation (neg a.vested30)
    | .other => n]
inductive Parsing | sharedNegation | separateNegation | literal
def breach50 (p : Parsing) (exercise vest : T) :=
  match p with
  | .sharedNegation => neg (alt exercise vest)
  | .separateNegation => alt (neg exercise) (neg vest)
  | .literal => alt (neg exercise) vest
def special5 (a : Tenure) (p : Parsing) :=
  every [covered5 a,target5 a true,a.closed50Creation,breach50 p a.exercised50 a.vested50]
def reading5 (a : Tenure) (p : Parsing) (specialOverrides : Bool) :=
  let ordinary := ordinary5 a
  let special := special5 a p
  consensus (publicHolder a) (if specialOverrides then special else alt ordinary special) ordinary
def robust5 (a : Tenure) :=
  let r := fun p => agree (reading5 a p true) (reading5 a p false)
  agree (r .sharedNegation) (agree (r .separateNegation) (r .literal))

def samplePublic : Tenure := {publicAuthority := y}
def currentNominee : Record := {nominee := y, entity := y, distinctBeneficiaries := some 4}
def exampleCivil := civil44 (excess42 y y y 500 501) y n (some 20260701) (some 20260701)
def exampleInsurance := insurance y y y n n y n n y y
def exampleTime := satisfies40 y (developer n n y) y (purchaser n y y n) y
def exampleClaim := civil6 n n y y y y
def example151 := prohibited2 y n y n n y n n n n n


theorem logicalLink : auth11 {} {notarize := n, oath := y, attached := n, logicallyAssociated := y} = y := by decide
theorem receiverBound : rulemaking y y y [.n72,.t72] = (y,y) := by decide
theorem cumulative46 : add46 44 exampleCivil y = ⟨y,y,y⟩ := by decide
theorem policyHealth : welfare143A n y y n = (y,y) := by decide
theorem policyDanger : policy150 {distribution := n, production := y} = (n,y,y,y) := by decide
theorem cumulative151 : relief151 example151 y n y y y y y (some 20260101) (some 20260101) = (⟨y,y,y⟩,y,y) := by decide
theorem nonmember : manager25 y y (membership n n) = y := by decide
theorem propertySplit : property38 y y y = (y,y) := by decide
theorem certifiedOnly : conclusive y y (filing125 y y) .originalOnFile = y := by decide
theorem powersOpen : power130 .other y y y = (y,n) := by decide
theorem nomineeOverride : registeredCount currentNominee = some 4 := by decide
theorem noncash : exampleInsurance = y := by decide
theorem coexist175 : health8 exampleClaim n y y = (⟨y,y,y⟩,⟨y,y,y⟩) := by decide
theorem secFiling : exampleTime = y := by decide
theorem enforcementOnly : goodFaith6 y n y n y = y := by decide
theorem publicClock : robust5 {samplePublic with closed50Creation := n} = none := by decide
theorem scopeFamily : auth11 {family := y} {} = n := by decide
theorem separateExtent : auth11 {family := y, otherGoverningExtent := y} {} = y := by decide
theorem noAssent : auth11 {partiesEachAgreed := n} {} = n := by decide
theorem uccScope : auth11 {ucc := y,uccCarveBack := y} {} = y := by decide
theorem uccDefault : auth11 {ucc := y} {} = n := by decide
theorem tooEarly : auth11 {onOrAfterEffective := n} {} = n := by decide
theorem missingInfo : auth11 {} {allRequiredInformation := n} = n := by decide
theorem noIntent : auth11 {} {intentToSign := n} = n := by decide
theorem unprovedAuthority : auth11 {} {authorizedForAct := none} = none := by decide
theorem onlyElectronic : refusedElectronicOnly {} y = y := by decide
theorem notAnyRule : rulemaking y y y [.outside] = (n,n) := by decide
theorem notAnyActor : rulemaking n y y [.s72] = (n,n) := by decide
theorem necessaryOnly : rulemaking y y n [.t72] = (n,n) := by decide
theorem grossLiability : receiverS y y n y n = (y,y,n) := by decide
theorem leaveSeparate : receiverS y y y n n = (n,n,y) := by decide
theorem timelyCorrection : receiverT y y y y = (y,n) := by decide
theorem reportViolation : receiverT y y y n = (y,y) := by decide
theorem dayLater : civil44 y y n (some 20260702) (some 20260701) = n := by decide
theorem distinguishCosts : amount44 100 20 320 = (n,y) := by decide
theorem rateEqual : excess42 y y y 500 500 = n := by decide
theorem venueNotMerits : suffolk45 y y n y = y ∧ add46 45 n y = ⟨n,y,n⟩ := by decide
theorem preserveExternal : add46 46 y y = ⟨n,y,n⟩ := by decide
theorem permitInsufficient : prohibition144 y y n n n n n y = y := by decide
theorem hosieryException : prohibition144 y n y y n n n n = n := by decide
theorem priorFinding : prohibition144 y n y y n y y n = y := by decide
theorem substantialOnly : policy150 {immediate := n} = (y,y,y,n) := by decide
theorem settled : policy150 {peacefullySettled := y} = (y,y,n,n) := by decide
theorem otherSector : policy150 {subject := .other} = (n,n,n,n) := by decide
theorem authorityNotAutomatic : intervention3 y y y y y n = (y,n) := by decide
theorem federalException : prohibited2 y y y y y y y y n n n = n := by decide
theorem nonmerits : (relief151 y y n y y y n y (some 8) (some 9)).2.2 = n := by decide
theorem continuingLatest : (relief151 y y n y y y y y (some 20260102) (some 20260101)).1 = ⟨n,n,n⟩ := by decide
theorem tripleCap : cap151 y 101 303 = y ∧ cap151 y 101 304 = n := by decide
theorem voidClause : void151 n y = y := by decide
theorem preservedRules : preserve151 n y y = y := by decide
theorem notManager : manager25 n y y = n := by decide
theorem memberOnly : authority24 n y y n y = n := by decide
theorem operatingAgreement : authority24 n y y y y = y := by decide
theorem assigneeTitle : assignment39 y n y n n y n = (y,n,y) := by decide
theorem assigneeConsent : assignment39 y n y y n n n = (y,y,n) := by decide
theorem notContent : conclusive y y y .contentTrue = n := by decide
theorem feeUnpaid : conclusive y y (filing125 y n) .originalOnFile = n := by decide
theorem annualDay : refusal125 y y y (some 90) = y ∧ refusal125 n y y (some 6) = n := by decide
theorem feeNotBlanket : power130 .fee y y n = (n,n) := by decide
theorem policyEnumerated : power130 .policy y y y = (y,y) := by decide
theorem threeCoowners : registeredCount {coOwners := some 3} = some 1 := by decide
theorem fourCoowners : registeredCount {coOwners := some 4} = none := by decide
theorem singleAccount : registeredCount {fiduciaries := y,coOwners := none,singleTrustEstateAccount := y} = some 1 := by decide
theorem notCurrent : registeredCount {currentNominee with current := n} = none := by decide
theorem unclearNominee : registeredCount {currentNominee with nominee := none} = none := by decide
theorem similarityOnly : similar142 y y n = n := by decide
theorem certificateLimits : shareholder140 n y y n = n := by decide
theorem sumDisjoint : total142 y [{},currentNominee] = some 5 := by decide
theorem overlapUnresolved : total142 none [{},currentNominee] = none := by decide
theorem noInterest : insurance y y y y n n y n n n = n := by decide
theorem noConsideration : insurance y n y y n n n y n y = n := by decide
theorem equivalent : insurance y y y n y n n y n y = y := by decide
theorem noActualPayment : civil6 n n y y y y = y := by decide
theorem receiptAlone : civil6 y n n y y y = n := by decide
theorem restitutionOnly : health8 n y n n = (⟨n,y,n⟩,⟨y,n,n⟩) := by decide
theorem investigationOnce : sumHealth 10000 150 20 = 10170 := by decide
theorem registrationExpired : satisfies40 y y n y y = n := by decide
theorem developerPurchaser : purchaser y y y n = n := by decide
theorem outsideOffered : exempt36 {unitWhollyOutside := y, signingWhollyOutside := y, offeredInState := y} = n := by decide
theorem singleUnit : prep37 {concurrentUnits := some 1} y y y n = n := by decide
theorem twoUnits : prep37 {} y y y n = y := by decide
theorem exhibitMissing : delivery41 y y y n y (some 5) y (some 8) = (n,y) := by decide
theorem dayThree : delivery41 y y y y y (some 3) y (some 3) = (y,y) := by decide
theorem dayFour : delivery41 y y y y y (some 4) y (some 4) = (y,n) := by decide
theorem outsideChapter : goodFaith6 n y y y y = n := by decide
theorem unregulatedStage : goodFaith6 y y n n n = n := by decide
theorem privateExpired : robust5 {} = y := by decide
theorem firstRefusal : robust5 {kind := .refusal, exercised30 := y} = n := by decide
theorem leaseExecution : robust5 {kind := .lease, closed30Creation := n} = y := by decide
theorem leasePossessed : robust5 {kind := .lease, possessed30 := y} = n := by decide
theorem leaseImmediate : robust5 {kind := .lease, deferredLease := n} = n := by decide
theorem vestedEasement : robust5 {kind := .easement, vested30 := y} = n := by decide
theorem notGross : robust5 {kind := .easement, inGross := n} = n := by decide
theorem equitableOnly : robust5 {legal := n, equitable := y} = y := by decide
theorem priorSaved : robust5 {validUnderPre1955 := y} = n := by decide
theorem historical : robust5 {created := some 19890101} = n := by decide
theorem transitionDay : robust5 {created := some 19900630} = none := by decide
theorem publicExpired : robust5 samplePublic = y := by decide
theorem publicAmbiguity : robust5 {samplePublic with exercised50 := y, vested50 := y} = none := by decide
theorem unknown40F : robust5 {created40F := none, closed50Creation := n} = none := by decide
theorem literalSplit : breach50 .literal y y = y ∧ breach50 .sharedNegation y y = n := by decide
theorem negationScope : breach50 .separateNegation y n = y ∧ breach50 .sharedNegation y n = n := by decide
theorem clockSplit : reading5 {samplePublic with closed50Creation := n} .sharedNegation true = n ∧ reading5 {samplePublic with closed50Creation := n} .sharedNegation false = y := by decide
theorem managerIndependent (d s m v : T) : manager25 d s m = manager25 d s v := rfl
theorem otherSurvives (i : Nat) (has other : T) : (add46 i has other).separate = other := rfl
theorem actualCap (x z : Nat) (h : x+x+x < z) : cap151 y x z = n := by
  have h' : ¬ z ≤ 3*x := by omega
  simp [cap151, money, h', y, n, both]
theorem tripleDifference (d c : Nat) :
    3*(d+c) = 3*d+c ↔ c = 0 := by omega
theorem noDouble (paid fee cost : Nat) :
    sumHealth paid fee cost = 2 * (paid+fee+cost) ↔ paid+fee+cost = 0 := by
  unfold sumHealth
  omega
def bit (m j : Nat) := some (m.testBit j)
def digit (x : T) := match x with | some true => "1" | some false => "0" | none => "?"
def matrix : IO Unit := do
  let mut s := ""
  for m in [:512] do
    let a : Tenure := { government := bit m 0, validUnderPre1955 := bit m 1, closed30Creation := bit m 2, closed50Creation := bit m 3, exercised30 := bit m 4, exercised50 := bit m 5, vested50 := bit m 6, inGross := bit m 7, landOrMineral := bit m 8 }
    s := s ++ digit (robust5 a)
  IO.println ("TENURE " ++ s)
  let mut q := ""
  for m in [:256] do
    let a : Authentication := { attached := bit m 0, logicallyAssociated := bit m 1, intentToSign := bit m 2, allRequiredInformation := bit m 3, authorizedForAct := bit m 4 }
    let scopeTest : Scope := { partiesEachAgreed := bit m 5, ucc := bit m 6, uccCarveBack := bit m 7 }
    q := q ++ digit (auth11 scopeTest a)
  IO.println ("SIGNATURE " ++ q)
#eval matrix

def linked : List (Nat × T) := [
  (30252,same (auth11 {} {notarize := n, oath := y, attached := n, logicallyAssociated := y}) (y)),
  (31823,same (rulemaking y y y [.n72,.t72]) ((y,y))),
  (33051,same (add46 44 exampleCivil y) (⟨y,y,y⟩)),
  (35051,same (welfare143A n y y n) ((y,y))),
  (35381,same (policy150 {distribution := n, production := y}) ((n,y,y,y))),
  (35636,same (relief151 example151 y n y y y y y (some 20260101) (some 20260101)) ((⟨y,y,y⟩,y,y))),
  (36116,same (manager25 y y (membership n n)) (y)),
  (36130,same (property38 y y y) ((y,y))),
  (36181,same (conclusive y y (filing125 y y) .originalOnFile) (y)),
  (36184,same (power130 .other y y y) ((y,n))),
  (36187,same (registeredCount currentNominee) (some 4)),
  (38647,same (exampleInsurance) (y)),
  (39003,same (health8 exampleClaim n y y) ((⟨y,y,y⟩,⟨y,y,y⟩))),
  (40039,same (exampleTime) (y)),
  (40058,same (goodFaith6 y n y n y) (y)),
  (40130,same (robust5 {samplePublic with closed50Creation := n}) (none))]
def check : IO Unit := do
  for (i,z) in linked do
    unless z == y do throw (IO.userError s!"row {i}")
    if i == 35051 || i == 35381 then IO.println s!"POLICY {i}"
    else IO.println s!"LAW {i}"
#eval check
end Civil

#print axioms Civil.logicalLink
#print axioms Civil.receiverBound
#print axioms Civil.cumulative46
#print axioms Civil.policyHealth
#print axioms Civil.policyDanger
#print axioms Civil.cumulative151
#print axioms Civil.nonmember
#print axioms Civil.propertySplit
#print axioms Civil.certifiedOnly
#print axioms Civil.powersOpen
#print axioms Civil.nomineeOverride
#print axioms Civil.noncash
#print axioms Civil.coexist175
#print axioms Civil.secFiling
#print axioms Civil.enforcementOnly
#print axioms Civil.publicClock
#print axioms Civil.scopeFamily
#print axioms Civil.separateExtent
#print axioms Civil.noAssent
#print axioms Civil.uccScope
#print axioms Civil.uccDefault
#print axioms Civil.tooEarly
#print axioms Civil.missingInfo
#print axioms Civil.noIntent
#print axioms Civil.unprovedAuthority
#print axioms Civil.onlyElectronic
#print axioms Civil.notAnyRule
#print axioms Civil.notAnyActor
#print axioms Civil.necessaryOnly
#print axioms Civil.grossLiability
#print axioms Civil.leaveSeparate
#print axioms Civil.timelyCorrection
#print axioms Civil.reportViolation
#print axioms Civil.dayLater
#print axioms Civil.distinguishCosts
#print axioms Civil.rateEqual
#print axioms Civil.venueNotMerits
#print axioms Civil.preserveExternal
#print axioms Civil.permitInsufficient
#print axioms Civil.hosieryException
#print axioms Civil.priorFinding
#print axioms Civil.substantialOnly
#print axioms Civil.settled
#print axioms Civil.otherSector
#print axioms Civil.authorityNotAutomatic
#print axioms Civil.federalException
#print axioms Civil.nonmerits
#print axioms Civil.continuingLatest
#print axioms Civil.tripleCap
#print axioms Civil.voidClause
#print axioms Civil.preservedRules
#print axioms Civil.notManager
#print axioms Civil.memberOnly
#print axioms Civil.operatingAgreement
#print axioms Civil.assigneeTitle
#print axioms Civil.assigneeConsent
#print axioms Civil.notContent
#print axioms Civil.feeUnpaid
#print axioms Civil.annualDay
#print axioms Civil.feeNotBlanket
#print axioms Civil.policyEnumerated
#print axioms Civil.threeCoowners
#print axioms Civil.fourCoowners
#print axioms Civil.singleAccount
#print axioms Civil.notCurrent
#print axioms Civil.unclearNominee
#print axioms Civil.similarityOnly
#print axioms Civil.certificateLimits
#print axioms Civil.sumDisjoint
#print axioms Civil.overlapUnresolved
#print axioms Civil.noInterest
#print axioms Civil.noConsideration
#print axioms Civil.equivalent
#print axioms Civil.noActualPayment
#print axioms Civil.receiptAlone
#print axioms Civil.restitutionOnly
#print axioms Civil.investigationOnce
#print axioms Civil.registrationExpired
#print axioms Civil.developerPurchaser
#print axioms Civil.outsideOffered
#print axioms Civil.singleUnit
#print axioms Civil.twoUnits
#print axioms Civil.exhibitMissing
#print axioms Civil.dayThree
#print axioms Civil.dayFour
#print axioms Civil.outsideChapter
#print axioms Civil.unregulatedStage
#print axioms Civil.privateExpired
#print axioms Civil.firstRefusal
#print axioms Civil.leaseExecution
#print axioms Civil.leasePossessed
#print axioms Civil.leaseImmediate
#print axioms Civil.vestedEasement
#print axioms Civil.notGross
#print axioms Civil.equitableOnly
#print axioms Civil.priorSaved
#print axioms Civil.historical
#print axioms Civil.transitionDay
#print axioms Civil.publicExpired
#print axioms Civil.publicAmbiguity
#print axioms Civil.unknown40F
#print axioms Civil.literalSplit
#print axioms Civil.negationScope
#print axioms Civil.clockSplit
#print axioms Civil.managerIndependent
#print axioms Civil.otherSurvives
#print axioms Civil.actualCap
#print axioms Civil.tripleDifference
#print axioms Civil.noDouble
