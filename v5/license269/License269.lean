import Std


namespace License269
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

-- All amounts in cents. A missing amount is not a zero.
def above (a : Option Nat) (k : Nat) := atLeast a (k+1)
def money (p : Prop) [Decidable p] : T := some (decide p)
def consensus (flag yes no : T) : T :=
  if yes == no then yes else match flag with | some true => yes | some false => no | none => none

def interval (x a b : Nat) := money (a ≤ x ∧ x ≤ b)
def agree (x z : T) := if x == z then x else none



-- Facts are judicial findings, not proxies such as a missing paper document.
-- Dates below are valid YYYYMMDD local offense dates supplied by the caller.
def onOrAfter (date : Option Nat) (start : Nat) := atLeast date start
def amended (date : Option Nat) := onOrAfter date 20241002
def certificationChange (date : Option Nat) := onOrAfter date 20250805
structure Status where
  license131 : T := none
  license131F : T := none
  validCard : T := none
  exemption129C : T := none
  otherException : T := none
  relief12B : T := none
def licensed (s : Status) := alt s.license131 s.license131F
def noLicenseProved (proofBeyondDoubt : T) (s : Status) := both proofBeyondDoubt (neg (licensed s))

-- Two text clauses in (a). "general" and "specific" are alternatives
-- of construction where the enlarged 2024 definition now overlaps.
structure A where
  status : Status
  eligibleObject121 : T
  knownPossession : T
  knownVehicleControl : T
  knewNature : T
  home : T
  business : T
  specialCategory : T
  specificCompliance129C : T
  joint131G : T
  lackProved : T
def aCore (f : A) :=
  every [f.eligibleObject121,alt f.knownPossession f.knownVehicleControl,f.knewNature,
    neg f.home,neg f.business,noLicenseProved f.lackProved f.status,
    neg f.status.otherException,neg f.status.relief12B]
def aGeneral (f : A) :=
  both (aCore f) (neg (both f.status.exemption129C f.joint131G))
def aSpecific (f : A) :=
  every [aCore f,f.specialCategory,neg f.status.validCard,neg f.specificCompliance129C]
def currentA (f : A) :=
  -- We do not silently erase the repealed cross-reference or apply a
  -- general clause to defeat the more specific clause.
  let g := agree (aGeneral f) (both (aCore f) (neg f.status.exemption129C))
  let specificFirst := consensus f.specialCategory (aSpecific f) g
  agree specificFirst (alt g (aSpecific f))
def datedA (d : Option Nat) (current : A) (historicalDetermination : T) :=
  consensus (amended d) (currentA current) historicalDetermination

-- Separate evidentiary sufficiency from a substantive exception's truth.
def defenseCleared (evidenceRaises disprovedBeyondDoubt : T) :=
  alt (neg evidenceRaises) disprovedBeyondDoubt
def sufficientA (coreProof lackLicenseProof homeRaised homeDisproved
    exceptionRaised exceptionDisproved : T) :=
  every [coreProof,lackLicenseProof,defenseCleared homeRaised homeDisproved,
    defenseCleared exceptionRaised exceptionDisproved]

structure B where
  unexcepted : T
  knowingCarryOrControl : T
  enforceableListedType : T
  canjuraOnly : T
  otherDangerousNotAOrListed : T
  armedAtArrest : T
  arrestWarrantForCrime : T
  arrestDuringPeaceBreach : T
def bFirst (b : B) (includeInvalid : T) :=
  every [b.unexcepted,b.knowingCarryOrControl,
    alt b.enforceableListedType (both b.canjuraOnly includeInvalid)]
def bSecond (b : B) :=
  every [b.unexcepted,b.armedAtArrest,b.otherDangerousNotAOrListed,
    alt b.arrestWarrantForCrime b.arrestDuringPeaceBreach]
def rawB (b : B) := alt (bFirst b y) (bSecond b)
def currentB (b : B) := alt (bFirst b n) (bSecond b)

-- One category subject to a statutory permission, other categories
-- under the applicable definition for the offense date.
structure C where
  unexcepted : T
  permissionClass : T
  possessed : T
  permission131 : T
  otherClassAtDate : T
  ownedOrCarriedOrControlled : T
  knowledgeEstablished : T
def offenseC (c : C) :=
  every [c.unexcepted,c.knowledgeEstablished,alt (every [c.permissionClass,c.possessed,neg c.permission131])
    (both c.otherClassAtDate (alt c.possessed c.ownedOrCarriedOrControlled))]

inductive Ground | a | b | c | h1 | h2 | other deriving DecidableEq
def triggersD (g : Ground) := some (g == .a || g == .b || g == .c)
def triggersG (g : Ground) := some (g == .a || g == .c || g == .h1 || g == .h2)
def repeatD (prior current : Ground) (convictedBeforeCurrent currentOffense : T) :=
  every [triggersD prior,triggersD current,convictedBeforeCurrent,currentOffense]
def banD (repeatFound sameOrLike : T) := both repeatFound sameOrLike
def confiscateE (conviction orderedOtherwise : T) := both conviction (neg orderedOtherwise)
def returnF (lostOrStolen lawfulHolder : T) := both lostOrStolen lawfulHolder
def mustDestroyE (confiscated firearm barredSale : T) := every [confiscated,firearm,barredSale]

structure Registration where
  inState : T
  enumeratedTransaction : T
  recordDefault : T
  historicalClass : T
  historicalRuleBreached : T
  currentClass : T
  dutyDueAtDate : T
  dutyUnsatisfied : T
def gConduct (r : Registration) := both r.inState (alt r.enumeratedTransaction r.recordDefault)
def oldG (r : Registration) := every [gConduct r,r.historicalClass,r.historicalRuleBreached]
def newG (r : Registration) := every [gConduct r,r.currentClass,r.dutyDueAtDate,r.dutyUnsatisfied]
def offenseG (date : Option Nat) (r : Registration) := consensus (amended date) (newG r) (oldG r)
-- Only for an individual within the scope of the EOPSS transition;
-- actual applicability and later deadlines are separate facts.
def individualDue (date : Option Nat) (specificDutyMature : T) :=
  both (onOrAfter date 20261028) specificDutyMature

structure H where
  coveredObject : T
  possession : T
  ownership : T
  transfer : T
  knewNatureAndAct : T
  noncompliance129CProved : T
def offenseH1 (h : H) :=
  every [h.coveredObject,anyOf [h.possession,h.ownership,h.transfer],h.knewNatureAndAct,
    h.noncompliance129CProved]
def arrestH1 (authorized probableCause : T) := both authorized probableCause
def offenseH2 (covered unattended intentTransfer licensed129C licensed131 commitPurpose concealPurpose : T) :=
  every [covered,unattended,intentTransfer,neg licensed129C,neg licensed131,alt commitPurpose concealPurpose]
def offenseI (specifiedItem duty129D knowingFailure pendingAppeal : T) :=
  every [specifiedItem,duty129D,knowingFailure,neg pendingAppeal]

structure Officer where
  qualifiedFederal : T
  qualifiedRetired : T
  officer6E : T
  currentCertification : T
  unrestricted : T
  functionsAuthorized : T
def officerExemption (date : Option Nat) (o : Officer) :=
  anyOf [o.qualifiedFederal,o.qualifiedRetired,
    every [certificationChange date,o.officer6E,o.currentCertification,o.unrestricted,o.functionsAuthorized]]
structure J where
  officer : Officer
  carriesOnPerson : T
  specialDefinitionJ : T
  otherDangerous : T
  educationalBuilding : T
  grounds : T
  studentTransport : T
  writtenAuthorization : T
  ordinaryLicense : T
def schoolJ (date : Option Nat) (j : J) :=
  every [j.carriesOnPerson,alt j.specialDefinitionJ j.otherDangerous,
    anyOf [j.educationalBuilding,j.grounds,j.studentTransport],neg j.writtenAuthorization,
    neg (officerExemption date j.officer)]
def reportingJ (coveredStaff violation failsReport : T) := every [coveredStaff,violation,failsReport]
def areaK (publicControl listedPurpose excludedLand municipalOptOut ballotSiteAtTime
    pollingSiteDuringHours legalPerimeterSatisfied : T) :=
  anyOf [every [publicControl,listedPurpose,neg excludedLand,neg municipalOptOut],
    ballotSiteAtTime,pollingSiteDuringHours,legalPerimeterSatisfied]
def defenseK (licensedForObject compliance131C compliance131L statutoryCircumstances : T) :=
  every [licensedForObject,compliance131C,compliance131L,statutoryCircumstances]
def restrictedK (date : Option Nat) (o : Officer)
    (possesses121 coveredLocation actualKnowledge shouldKnow qualifyingOnDutyGuard defense : T) :=
  every [amended date,possesses121,coveredLocation,alt actualKnowledge shouldKnow,
    neg (officerExemption date o),neg qualifyingOnDutyGuard,neg defense]
def applicationL (proceeded119_75 conviction119_83 : T) := both proceeded119_75 conviction119_83

structure M where
  category1 : T
  relatedCategory2 : T
  knowingPossession : T
  knowingControl : T
  knowsSpecialNature : T
  status : Status
  absenceProved : T
  officerOrService : T
  competentAuthorization : T
  scopeOfDuties : T
  qualifyingPublicCollection : T
  licensedProfessional : T
def exceptionM (m : M) :=
  anyOf [m.status.otherException,m.qualifyingPublicCollection,m.licensedProfessional,
    every [m.officerOrService,m.competentAuthorization,m.scopeOfDuties]]
def offenseM (m : M) :=
  every [alt m.category1 m.relatedCategory2,alt m.knowingPossession m.knowingControl,
    m.knowsSpecialNature,noLicenseProved m.absenceProved m.status,neg (exceptionM m)]
def addN (g : Ground) (convicted factO knewFactO : T) :=
  every [some (g == .a || g == .c),convicted,factO,knewFactO]

-- Recidivism. Residual risk alone cannot support the violent crime prong.
structure Violence where
  maximumMonths : Option Nat
  adultCrime : T
  qualifyingJuvenileConduct : T
  forceElement : T
  enumeratedCrime : T
  additionalStatutoryCategory : T
  residualRiskOnly : T
def violent (v : Violence) :=
  every [above v.maximumMonths 12,alt v.adultCrime v.qualifyingJuvenileConduct,
    anyOf [v.forceElement,v.enumeratedCrime,v.additionalStatutoryCategory]]
def drug (federalEnumerated under94C qualifiedConduct : T) (maxMonths : Option Nat) :=
  both (alt federalEnumerated (both under94C qualifiedConduct)) (atLeast maxMonths 120)

structure Prior where
  incident : Nat
  prosecution : Nat
  crime : Nat
  conviction : Nat
  sentence : Nat
  violentCrime : T
  seriousDrug : T
  proven : T
def priorValid (p : Prior) (current : Nat) :=
  every [alt p.violentCrime p.seriousDrug,p.proven,
    money (p.crime ≤ p.conviction ∧ p.conviction ≤ p.sentence ∧ p.sentence < current)]
def follows (p q : Prior) :=
  money (p.incident ≠ q.incident ∧ p.prosecution ≠ q.prosecution ∧ p.sentence < q.crime)
def pair (p q : Prior) (current : Nat) :=
  every [priorValid p current,priorValid q current,follows p q]
def triple (p q r : Prior) (current : Nat) :=
  every [pair p q current,pair q r current,follows p r]
-- Search for a qualifying subsequence, not just the first two or three records.
def existsIn (ps : List Prior) (f : Prior → T) := anyOf (ps.map f)
def tierProved (ps : List Prior) (current tier : Nat) (complete : T) :=
  let e := match tier with
    | 1 => existsIn ps fun p => priorValid p current
    | 2 => existsIn ps fun p => existsIn ps fun q => pair p q current
    | 3 => existsIn ps fun p => existsIn ps fun q => existsIn ps fun r => triple p q r current
    | _ => n
  if complete == y || e == y then e else none
def applicable10G (g : Ground) (offense : T) (ps : List Prior) (current tier : Nat) (complete : T) :=
  every [triggersG g,offense,tierProved ps current tier complete]
def compatible (selectedD selectedG : T) := neg (both selectedD selectedG)

-- Discrete positive months and whole dollars, external general sentencing
-- rules reserved. A point in a range is not an indeterminate term pair.
inductive Site | noCustody | jail | house | state | life | unspecified deriving DecidableEq
structure Sentence where
  site : Site
  months : Nat
  fine : Nat
def point (s : Sentence) (site : Site) (lo hi : Nat) :=
  money (s.site = site ∧ lo ≤ s.months ∧ s.months ≤ hi ∧ s.fine = 0)
def localPoint (s : Sentence) (lo hi : Nat) := alt (point s .house lo hi) (point s .jail lo hi)
def fineOnly (s : Sentence) (cap : Nat) :=
  money (s.site = .noCustody ∧ s.months = 0 ∧ 0 < s.fine ∧ s.fine ≤ cap)
def withFine (s : Sentence) (site : Site) (hi cap : Nat) :=
  alt (fineOnly s cap) (money (s.site = site ∧ 0 < s.months ∧ s.months ≤ hi ∧ s.fine ≤ cap))

def penaltyA (s : Sentence) := alt (point s .state 30 60) (localPoint s 18 30)
def penaltyB (findingNoPrior leniencyChosen : T) (s : Sentence) :=
  consensus (both findingNoPrior leniencyChosen)
    (alt (localPoint s 1 30) (fineOnly s 50))
    (alt (point s .state 30 60) (localPoint s 6 30))
def strictC (s : Sentence) := alt (point s .life 0 0)
  (money (s.site = .state ∧ 30 ≤ s.months ∧ s.fine = 0))
def catalogC (s : Sentence) := alt (strictC s) (localPoint s 18 30)
def penaltyC (s : Sentence) := agree (strictC s) (catalogC s)
def penaltyD (ordinal : Nat) (s : Sentence) :=
  match ordinal with
  | 2 => point s .state 60 84
  | 3 => point s .state 84 120
  | 4 => point s .state 120 180
  | 0 | 1 => n
  | _ => none
def penaltyG (first : T) (s : Sentence) :=
  consensus first (alt (localPoint s 1 30) (fineOnly s 500)) none
def penaltyH1 (subsequent : T) (s : Sentence) :=
  consensus subsequent (withFine s .house 24 1000) (alt (localPoint s 1 24) (fineOnly s 500))
def penaltyH2 (s : Sentence) := alt (point s .house 1 30) (point s .state 1 60)
def penaltyI (s : Sentence) := alt (localPoint s 1 30) (fineOnly s 1000)
def penaltyJ (s : Sentence) := withFine s .unspecified 24 1000
def failureJ (s : Sentence) := fineOnly s 500
def penaltyK (s : Sentence) := withFine s .house 30 1000
def penaltyN (s : Sentence) (startsAfterBaseExpiration : T) :=
  both (point s .house 1 30) startsAfterBaseExpiration

structure TermPair where
  lower : Nat
  upper : Nat
def rangeM (s : TermPair) :=
  money (0 < s.lower ∧ s.lower < s.upper ∧ 30 ≤ s.upper ∧ s.upper ≤ 120)
def yearFloorM (card : T) := neg card
def sentenceM (card : T) (s : TermPair) :=
  both (rangeM s) (alt card (money (12 ≤ s.lower)))
-- Indeterminate pairs for cardholders with low minima call for
-- external sentencing authority. No inference from the non-card cases.
def cautiousM (card : T) (s : TermPair) :=
  both (sentenceM card s) (if s.lower < 30 then consensus card none y else y)
def naiveM (s : TermPair) := money (30 ≤ s.lower ∧ s.lower < s.upper ∧ s.upper ≤ 120)
def floor10G : Nat → Nat
  | 1 => 36 | 2 => 120 | 3 => 180 | _ => 0
def penalty10G (tier : Nat) (s : Sentence) :=
  if tier ∈ [1,2,3] then point s .state (floor10G tier) (if tier = 3 then 240 else 180)
  else n
def barredBeforeFloor (floorMonths served : Nat) := money (served < floorMonths)
def extraordinaryRelease (recommendation grant custody authorizedPurpose : T) :=
  every [recommendation,grant,custody,authorizedPurpose]
def barred87A (age : Option Nat) (adultProceedingOpinion : T) :=
  alt (atLeast age 18) (both (atLeast age 14) adultProceedingOpinion)
def barred87MOrG (age : Option Nat) := atLeast age 18

def forbidsCWOFOrFile (caseA caseM case10G : T) := anyOf [caseA,caseM,case10G]
def belowMandatory (caseA caseM hasCard : T) (tier served : Nat) :=
  anyOf [both caseA (barredBeforeFloor 18 served),
    every [caseM,neg hasCard,barredBeforeFloor 12 served],
    both (some (tier ∈ [1,2,3])) (barredBeforeFloor (floor10G tier) served)]
def current : Option Nat := some 20261221
def noStatus : Status := ⟨n,n,n,n,n,n⟩
def a : A := ⟨noStatus,y,y,n,y,n,n,n,n,none,y⟩
def b : B := ⟨y,y,y,n,n,n,n,n⟩
def c : C := ⟨y,y,y,n,n,n,y⟩
def g : Registration := ⟨y,y,n,y,y,y,individualDue current y,y⟩
def h : H := ⟨y,y,n,n,y,y⟩
def person : Officer := ⟨n,n,n,n,n,n⟩
def officer : Officer := ⟨n,n,y,y,y,y⟩
def j : J := ⟨person,y,y,n,y,n,n,n,y⟩
def m : M := ⟨y,n,y,n,y,noStatus,y,n,n,n,n,n⟩
def mCard : M := {m with status := {noStatus with validCard := y}}
def p : Prior := ⟨1,1,1,2,3,y,n,y⟩
def q : Prior := ⟨2,2,4,5,6,n,y,y⟩
def r : Prior := ⟨3,3,7,8,9,y,n,y⟩
def state (months : Nat) : Sentence := ⟨.state,months,0⟩
def house (months : Nat) : Sentence := ⟨.house,months,0⟩
def fine (dollars : Nat) : Sentence := ⟨.noCustody,0,dollars⟩
def recid (base : Ground) (finding : T) (tier : Nat) :=
  let ps := [p,q,r].take tier
  both (applicable10G base finding ps 11 tier y) (penalty10G tier (state (floor10G tier)))
def drow (base : Ground) (finding : T) (ordinal months : Nat) :=
  both (repeatD base base y finding) (penaltyD ordinal (state months))
def nrow (base : Ground) (finding : T) :=
  both (addN base finding y y) (penaltyN (house 30) y)

def rows : List (Nat × T) :=
  [(1924,both (currentA a) (penaltyA (house 18))),
   (1925,recid .a (currentA a) 1),
   (1926,recid .a (currentA a) 2),
   (1927,recid .a (currentA a) 3),
   (1928,both (currentB b) (penaltyB n n (state 60))),
   (1929,both (currentB b) (penaltyB y y (fine 50))),
   (1930,both (offenseC c) (penaltyC ⟨.life,0,0⟩)),
   (1931,recid .c (offenseC c) 1),
   (1932,recid .c (offenseC c) 2),
   (1933,recid .c (offenseC c) 3),
   (1934,drow .a (currentA a) 2 60),
   (1935,drow .a (currentA a) 3 84),
   (1936,drow .a (currentA a) 4 120),
   (1937,drow .b (currentB b) 2 60),
   (1938,drow .b (currentB b) 3 84),
   (1939,drow .b (currentB b) 4 120),
   (1940,drow .c (offenseC c) 2 60),
   (1941,drow .c (offenseC c) 3 84),
   (1942,drow .c (offenseC c) 4 120),
   (1943,every [offenseG (some 20241001) g,offenseG current g,penaltyG y (fine 500)]),
   (1944,both (offenseH1 h) (penaltyH1 n (house 24))),
   (1945,both (offenseH1 h) (penaltyH1 y ⟨.house,24,1000⟩)),
   (1946,recid .h1 (offenseH1 h) 1),
   (1947,recid .h1 (offenseH1 h) 2),
   (1948,recid .h1 (offenseH1 h) 3),
   (1949,both (offenseH2 y y y n n n y) (penaltyH2 (state 60))),
   (1950,both (offenseI y y y n) (penaltyI (fine 1000))),
   (1951,both (schoolJ current j) (penaltyJ ⟨.unspecified,24,1000⟩)),
   (1952,both (offenseM m) (sentenceM m.status.validCard ⟨12,30⟩)),
   (1953,both (offenseM mCard) (cautiousM mCard.status.validCard ⟨30,120⟩)),
   (1954,nrow .a (currentA a)),
   (1955,nrow .c (offenseC c))]

theorem proofStage : sufficientA y y n none n none = y ∧ sufficientA y y y n n none = n := by decide
theorem licenseIndependent : sufficientA y n n none n none = n := by decide
theorem unresolvedCard : cautiousM y ⟨6,30⟩ = none := by decide
theorem execution : belowMandatory y n n 0 17 = y ∧ belowMandatory y n n 0 18 = n := by decide
theorem executionG : belowMandatory n n n 2 119 = y ∧ belowMandatory n n n 2 120 = n := by decide
theorem conditionalRelease : extraordinaryRelease y y n y = n := by decide
theorem child : barred87A (some 15) n = n ∧ barred87A (some 15) y = y := by decide
theorem guardado : currentA {a with lackProved := n} = n := by decide
theorem unknownLicense : currentA {a with status := {noStatus with license131 := none}} = none := by decide
theorem business : currentA {a with business := y} = n ∧ offenseH1 h = y := by decide
theorem unamendedUnknown : datedA (some 20241001) a none = none := by decide
theorem staleReference : currentA {a with status := {noStatus with exemption129C := y}} = none := by decide
theorem overlap : currentA {a with specialCategory := y, status := {noStatus with validCard := y}} = none := by decide
theorem canjura : let one := {b with enforceableListedType := n, canjuraOnly := y}
                  rawB one = y ∧ currentB one = n := by decide
theorem warrant : bSecond ⟨y,n,n,n,y,y,y,n⟩ = y ∧ bSecond ⟨y,n,n,n,y,y,n,n⟩ = n := by decide
theorem lesser : penaltyB y y (fine 50) = y ∧ penaltyB y n (fine 50) = n := by decide
theorem authorization : offenseC {c with permission131 := y} = n := by decide
theorem venueDispute : strictC (house 18) = n ∧ catalogC (house 18) = y ∧ penaltyC (house 18) = none := by decide
theorem mixed : repeatD .b .a y y = y ∧ triggersG .b = n := by decide
theorem postOnly : repeatD .c .b n y = n ∧ repeatD .h1 .c y y = n := by decide
theorem notExtended : penaltyD 5 (state 180) = none := by decide
theorem statutoryReturn : returnF y y = y ∧ confiscateE y y = n := by decide
theorem legacyFalsePositive : let f := {g with dutyUnsatisfied := n}
                             oldG f = y ∧ newG f = n ∧ offenseG none f = none := by decide
theorem legacyFalseNegative : let f := {g with historicalRuleBreached := n}
                             oldG f = n ∧ newG f = y := by decide
theorem dateBoundary : individualDue (some 20261027) y = n ∧ individualDue (some 20261028) y = y := by decide
theorem hComb : penaltyH1 n ⟨.house,12,100⟩ = n ∧ penaltyH1 y ⟨.house,12,100⟩ = y := by decide
theorem noIntent : offenseH2 y y n n n y n = n ∧ offenseH2 y y y n n n n = n := by decide
theorem appeal : offenseI y y y y = n ∧ offenseI y y y none = none := by decide
theorem dateJ : let v := {j with officer := officer}
                schoolJ (some 20250804) v = y ∧ schoolJ (some 20250805) v = n := by decide
theorem restriction : schoolJ current {j with officer := {officer with unrestricted := n}} = y := by decide
theorem licenseNotEnough : schoolJ current j = y ∧ schoolJ current {j with writtenAuthorization := y} = n := by decide
theorem dateK : restrictedK (some 20241001) person y y y n n n = n ∧
                restrictedK (some 20241002) person y y y n n n = y := by decide
theorem defense : restrictedK current person y y n y n (defenseK y y y y) = n := by decide
theorem cassidy : offenseM {m with knowsSpecialNature := n} = n := by decide
theorem dutyScope : offenseM {m with officerOrService := y,competentAuthorization := y} = y := by decide
theorem cardEffect : offenseM m = y ∧ offenseM mCard = y ∧
    yearFloorM m.status.validCard = y ∧ yearFloorM mCard.status.validCard = n := by decide
theorem psikarakis : sentenceM n ⟨12,29⟩ = n ∧ sentenceM n ⟨12,30⟩ = y ∧ naiveM ⟨12,30⟩ = n := by decide
theorem brown : addN .h1 y y y = n ∧ addN .a y y n = n ∧ addN .c n y y = n := by decide
theorem after : penaltyN (house 30) n = n ∧ penaltyN (house 31) y = n := by decide
theorem beal : violent ⟨some 13,y,n,n,n,n,y⟩ = n := by decide
theorem violenceMinimum : violent ⟨some 12,y,n,y,n,n,n⟩ = n ∧ violent ⟨some 13,y,n,y,n,n,n⟩ = y := by decide
theorem drugMinimum : drug n y y (some 119) = n ∧ drug y n n (some 120) = y := by decide
theorem richardson : compatible y y = n ∧ compatible y n = y := by decide
theorem johnson : both (recid .a (currentA a) 1) (nrow .a (currentA a)) = y := by decide
theorem lewis : let simultaneous := [{p with conviction := 7,sentence := 9},
                    {q with conviction := 8,sentence := 10},r]
                tierProved simultaneous 11 1 y = y ∧ tierProved simultaneous 11 2 y = n := by decide
theorem ordered : tierProved [r,p,q] 11 3 y = y := by decide
theorem incomplete : tierProved [q,p] 11 3 n = none ∧ tierProved [q,p] 11 2 n = y := by decide
theorem noDup : tierProved [p,p,p] 11 2 y = n := by decide
theorem hardFloor (x : Nat) : x < 36 → ¬ (36 ≤ x ∧ x ≤ 180) := by omega
theorem samePointPossible : penalty10G 1 (state 180) = y ∧ penalty10G 2 (state 180) = y ∧
    penalty10G 3 (state 180) = y := by decide
theorem uniqueJoint (x : Nat) : (36 ≤ x ∧ x ≤ 180) ∧ (120 ≤ x ∧ x ≤ 180) ∧
    (180 ≤ x ∧ x ≤ 240) ↔ x = 180 := by omega

def check : IO Unit := do
  for (i,z) in rows do
    unless z == y do throw (IO.userError s!"row {i}")
    IO.println s!"ROW {i}"
  let mut count := 0
  for x in [0:121] do
    for z in [0:121] do
      unless sentenceM n ⟨x,z⟩ == some (decide (12 ≤ x ∧ x < z ∧ 30 ≤ z ∧ z ≤ 120)) do
        throw (IO.userError "sentence")
      count := count + 1
  IO.println s!"PASS {count} pairs"
#eval check
end License269

#print axioms License269.proofStage
#print axioms License269.licenseIndependent
#print axioms License269.unresolvedCard
#print axioms License269.execution
#print axioms License269.executionG
#print axioms License269.conditionalRelease
#print axioms License269.child
#print axioms License269.guardado
#print axioms License269.unknownLicense
#print axioms License269.business
#print axioms License269.unamendedUnknown
#print axioms License269.staleReference
#print axioms License269.overlap
#print axioms License269.canjura
#print axioms License269.warrant
#print axioms License269.lesser
#print axioms License269.authorization
#print axioms License269.venueDispute
#print axioms License269.mixed
#print axioms License269.postOnly
#print axioms License269.notExtended
#print axioms License269.statutoryReturn
#print axioms License269.legacyFalsePositive
#print axioms License269.legacyFalseNegative
#print axioms License269.dateBoundary
#print axioms License269.hComb
#print axioms License269.noIntent
#print axioms License269.appeal
#print axioms License269.dateJ
#print axioms License269.restriction
#print axioms License269.licenseNotEnough
#print axioms License269.dateK
#print axioms License269.defense
#print axioms License269.cassidy
#print axioms License269.dutyScope
#print axioms License269.cardEffect
#print axioms License269.psikarakis
#print axioms License269.brown
#print axioms License269.after
#print axioms License269.beal
#print axioms License269.violenceMinimum
#print axioms License269.drugMinimum
#print axioms License269.richardson
#print axioms License269.johnson
#print axioms License269.lewis
#print axioms License269.ordered
#print axioms License269.incomplete
#print axioms License269.noDup
#print axioms License269.hardFloor
#print axioms License269.samePointPossible
#print axioms License269.uniqueJoint
