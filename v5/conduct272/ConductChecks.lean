import ConductTerms
namespace MAConduct
open T
set_option maxRecDepth 4096
def blank : Case := {}
def ex (xs : List F) : Case := {fact := fun f => test (xs.contains f)}
def two (xs : List F) := {ex xs with priorInYear := some 2}
def nearby (xs : List F) := {ex xs with distanceInches := some 5999}
def minor (xs : List F) := {ex xs with targetAge := some 17}
def proc (xs : List P) (age : Nat := 16) : Procedure :=
  ⟨fun p => test (xs.contains p),some age⟩
def st (k : Nat) (f : Nat := 0) : Sentence := ⟨.state,years k,f,n⟩
def hc (k : Nat) (f : Nat := 0) : Sentence := ⟨.house,.calendarHalfYears k,f,n⟩
def jail (d : Nat) (f : Nat := 0) : Sentence := ⟨.jail,.days d,f,n⟩
def day (d : Nat) (f : Nat := 0) : Sentence := ⟨.unspecified,.days d,f,n⟩
def fee (f : Nat) : Sentence := ⟨.none,.days 0,f,n⟩
def limitDay : Clock := ⟨0,2191,2191,0,y,y,y⟩
def l2095 : List F := [.lawfulAssembly,.interruption,.willful]
def c2095 := ex l2095
theorem row2095 : combined c2095 (day 30) limitDay 2095 = y ∧
    applies (ex l2095.tail) 2095 = n ∧ sanction (day 30 50) 2095 = n ∧
    applies blank 2095 = u := by decide
def l2096 : List F := [.willful,.interruption,.lawfulAssembly]
def c2096 := two l2096
theorem row2096 : legacyCandidate c2096 (day 30) 2096 = y ∧ legacyTerm (day 29) = n ∧
    legacyRepeat (two l2096.tail) 2096 = n ∧ currentBase c2096 2096 = y ∧
    applies c2096 2096 = n ∧ legacyRepeat blank 2096 = u := by decide
def l2097 : List F := [.publicControl,.schoolUse,.alcoholic,.sellsOrPossesses]
def c2097 := ex l2097
theorem row2097 : combined c2097 (day 30 100) limitDay 2097 = y ∧
    applies (ex l2097.tail) 2097 = n ∧ sanction (day 31) 2097 = n ∧
    applies blank 2097 = u := by decide
def l2098 : List F := [.openToPublic,.connectedReadingRoom,.assembled,.willful,.disturbance]
def c2098 := ex l2098
theorem row2098 : combined c2098 (fee 100) limitDay 2098 = y ∧
    applies (ex l2098.tail) 2098 = n ∧ sanction (fee 101) 2098 = n ∧
    applies blank 2098 = u := by decide
def l2099 : List F := [.procession,.disturbance]
def c2099 := ex l2099
theorem row2099 : combined c2099 (fee 50) limitDay 2099 = y ∧
    applies (ex l2099.tail) 2099 = n ∧ sanction (fee 51) 2099 = n ∧
    applies blank 2099 = u := by decide
def l2100 : List F := [.willful,.funeralAssembly,.interruption]
def c2100 := two l2100
theorem row2100 : legacyCandidate c2100 (day 30) 2100 = y ∧ legacyTerm (fee 50) = n ∧
    legacyRepeat (two l2100.tail) 2100 = n ∧ currentBase c2100 2100 = y ∧
    applies c2100 2100 = n ∧ legacyRepeat blank 2100 = u := by decide
def l2101 : List F := [.serviceInProgress,.listedBuilding,.disturbance]
def c2101 := nearby l2101
theorem row2101 : combined c2101 (hc 2 1000) limitDay 2101 = y ∧
    applies (nearby l2101.tail) 2101 = n ∧ sanction (hc 3) 2101 = n ∧
    applies blank 2101 = u := by decide
def l2102 : List F := [.willful,.military,.burial,.serviceInProgress,.disturbance]
def c2102 := nearby l2102
theorem row2102 : combined c2102 (hc 4 2000) limitDay 2102 = y ∧
    applies (nearby l2102.tail) 2102 = n ∧ sanction (hc 5) 2102 = n ∧
    applies blank 2102 = u := by decide
def l2103 : List F := [.annoysOrDisturbsTravelers,.conveyance,.listedBehavior]
def c2103 := ex l2103
theorem row2103 : combined c2103 (day 30) limitDay 2103 = y ∧
    applies (ex l2103.tail) 2103 = n ∧ sanction (day 31) 2103 = n ∧
    applies blank 2103 = u := by decide
def l2104 : List F := [.conveyance,.disorderlyTransit]
def c2104 := two l2104
theorem row2104 : legacyCandidate c2104 (day 30) 2104 = y ∧ legacyTerm (day 31) = n ∧
    legacyRepeat (two l2104.tail) 2104 = n ∧ currentBase c2104 2104 = y ∧
    applies c2104 2104 = n ∧ legacyRepeat blank 2104 = u := by decide
def l2105 : List F := [.mbtaFacility,.smoking]
def c2105 := ex l2105
theorem row2105 : combined c2105 (day 10 100) limitDay 2105 = y ∧
    applies (ex l2105.tail) 2105 = n ∧ sanction (day 11) 2105 = n ∧
    applies blank 2105 = u := by decide
def l2106 : List F := [.attemptedSolicitation,.inStreet,.atNight]
def c2106 := ex l2106
theorem row2106 : combined c2106 (jail 180 200) limitDay 2106 = y ∧
    applies (ex l2106.tail) 2106 = n ∧ sanction (jail 181) 2106 = n ∧
    applies blank 2106 = u := by decide
def l2107 : List F := [.habitual,.inStreet,.attemptedSolicitation]
def c2107 := ex l2107
theorem row2107 : combined c2107 (fee 200) limitDay 2107 = y ∧
    applies (ex l2107.tail) 2107 = n ∧ sanction (fee 201) 2107 = n ∧
    applies blank 2107 = u := by decide
def l2108 : List F := [.directed,.aware,.realDispleasure,.reasonableOffenseAndDisorder,.knowing,.contraryStandards,.explicitOrImplicit,.fightingOrThreatening]
def c2108 := ex l2108
theorem row2108 : combined c2108 (jail 180) limitDay 2108 = y ∧
    applies (ex l2108.tail) 2108 = n ∧ sanction (fee 201) 2108 = n ∧
    applies blank 2108 = u := by decide
def l2109 : List F := [.recklessVisibility,.personalPurpose,.statutoryContact,.classifiedAct]
def c2109 := ex l2109
theorem row2109 : combined c2109 (jail 180 200) limitDay 2109 = y ∧
    applies (ex l2109.tail) 2109 = n ∧ sanction (jail 181) 2109 = n ∧
    applies blank 2109 = u := by decide
def l2110 : List F := [.noisy,.keepsHouse,.knowing,.disorderlyHouse]
def c2110 := ex l2110
theorem row2110 : combined c2110 (fee 200) limitDay 2110 = y ∧
    applies (ex l2110.tail) 2110 = n ∧ sanction (jail 181) 2110 = n ∧
    applies blank 2110 = u := by decide
def l2111 : List F := [.actuallyOffended,.intentional,.toOther,.classifiedExposure]
def c2111 := ex l2111
theorem row2111 : combined c2111 (jail 180) limitDay 2111 = y ∧
    applies (ex l2111.tail) 2111 = n ∧ sanction (jail 180 201) 2111 = n ∧
    applies blank 2111 = u := by decide
def l2112 : List F := [.likelyPublicEffect,.subsequent,.hazardous,.recklessPublicRisk]
def c2112 := ex l2112
theorem row2112 : combined c2112 (jail 180) limitDay 2112 = y ∧
    applies (ex l2112.tail) 2112 = n ∧ sanction (fee 201) 2112 = n ∧
    applies blank 2112 = u := by decide
def l2113 : List F := [.actualDisturbance,.subsequent,.intentional,.unreasonableDisruption]
def c2113 := ex l2113
theorem row2113 : combined c2113 (jail 180) limitDay 2113 = y ∧
    applies (ex l2113.tail) 2113 = n ∧ sanction (jail 181) 2113 = n ∧
    applies blank 2113 = u := by decide
def l2114 : List F := [.inReturnForFee,.offeredService]
def c2114 := ex l2114
theorem row2114 : combined c2114 (hc 2 500) limitDay 2114 = y ∧
    applies (ex l2114.tail) 2114 = n ∧ sanction (hc 3) 2114 = n ∧
    applies blank 2114 = u := by decide
def l2115 : List F := [.paymentObject,.agreedPayment]
def c2115 := ex l2115
theorem row2115 : combined c2115 (hc 5 1000) limitDay 2115 = y ∧
    applies (ex l2115.tail) 2115 = n ∧ sanction (fee 999) 2115 = n ∧
    applies blank 2115 = u := by decide
def l2116 : List F := [.otherTargetIntent,.aidForCompensation,.agreedThirdPartyPayment]
def c2116 := minor l2116
theorem row2116 : combined c2116 (st 10 3000) limitDay 2116 = y ∧
    applies (minor l2116.tail) 2116 = n ∧ sanction (hc 5 2999) 2116 = n ∧
    applies blank 2116 = u := by decide

def funds (i : Nat) (collected : T) := test (i == 2115 || i == 2116) ⋏ collected
theorem oldIsNotCurrent (x : Case) : applies x 2096 = n ∧ applies x 2100 = n ∧
    applies x 2104 = n := ⟨rfl,rfl,rfl⟩
theorem crossRef (s : Sentence) : sanction s 2099 = sanction s 2095 ∧
    sanction s 2103 = sanction s 2095 ∧ sanction s 2098 = sanction s 2097 := ⟨rfl,rfl,rfl⟩
theorem catalogContrast : legacyTerm {day 30 with suspended := y} = n ∧
    sanction (day 30 100) 2098 = y ∧ sanction (day 30 100) 2095 = n ∧
    months 12 ≠ years 1 ∧ months 1 = .days 30 := by decide
def student := ex [.schoolStudent,.relatedEvent,.willful,.interruption,.lawfulAssembly]
theorem retroactivity : applies student 2095 = y ∧
    ashe student (proc [.schoolPendingAtReform]) 20180201 = y ∧
    ashe student (proc []) 20180201 = n ∧ ashe student (proc []) 20180413 = y := by decide
theorem schoolLimits : schoolBar student 2112 = y ∧ schoolBar student 2113 = y ∧
    schoolBar student 2110 = n ∧ schoolBar student 2099 = n ∧
    delinquencyScreen student (proc [.priorBeyondReasonableDoubt]) 2095 = n := by decide
theorem firstHearing : delinquencyScreen c2111 (proc [.probableCauseOnly]) 2111 = n ∧
    delinquencyScreen c2111 (proc [.priorBeyondReasonableDoubt]) 2111 = y ∧
    delinquencyScreen c2111 (proc [.priorBeyondReasonableDoubt] 11) 2111 = n := by decide
def permitted : List F := [.publicSchoolBuilding,.committeeAuthorization,.afterHours,.usePermission,.alcoholic]
theorem authorization : alcohol (ex (.nonprofit :: .sellsOrPossesses :: permitted)) false = y ∧
  alcohol (ex (.nonprofit :: .license138 :: .sellsOrPossesses :: permitted)) false = n ∧
  alcohol (ex (.publicOrganization :: .sellsOrPossesses :: permitted)) false = n ∧
  alcohol (ex (.publicOrganization :: .sellsOrPossesses :: permitted)) true = y ∧
  alcohol (ex (.medicinal :: l2097)) false = n := by decide
theorem modifier : procession c2099 true = n ∧ procession c2099 false = y := by decide
theorem radiusEdge : radius {c2101 with distanceInches := some 6000} true = y ∧
    radius {c2101 with distanceInches := some 6000} false = n ∧
    funeral {c2101 with distanceInches := some 6001} false true = n := by decide
def speech := nearby [.picketing,.serviceInProgress,.listedBuilding,.protectedBasis]
theorem rights : applies speech 2101 = y ∧ screened speech 2101 = n ∧
    screened (ex (.protectedBasis :: l2103)) 2103 = n := by decide
theorem site : applies (ex [.conveyance,.flameOrListedArticle]) 2105 = y ∧
    applies (ex [.smoking]) 2105 = n := by decide
def historicalWalk := ex [.atNight,.inStreet,.habitual,.purposeOnly]
theorem thomes : oldForm historicalWalk true = y ∧ night historicalWalk = n ∧
  night c2106 = y ∧ oldForm c2106 true = n ∧
  screened (ex (.selectiveShowing :: l2106)) 2106 = n := by decide
theorem repeatProof : may62 {c2106 with priorProved := some 2} (hc 5) y = y ∧
    may62 {c2106 with priorProved := some 1} (hc 5) y = n ∧
    street (ex l2107.tail) false = y := by decide
theorem repealCondition : accostAt c2108 20150323 = n ∧ accostAt c2108 20150324 = y := by decide
def spoken := F.pureSpeech :: F.threatExpression :: l2108
theorem pureWords : accost (ex spoken) = n ∧
    accost (ex (.consciouslyDisregardsThreatRisk :: spoken)) = y ∧
    accost (ex (.fightingWords :: spoken)) = y := by decide
theorem privacy : lewd (ex (.privacySought :: .reasonablePrecautions :: l2109)) = n ∧
    exposure c2111 = y ∧ c2111 .actualAlarm = n := by decide
theorem juvenileSpeech : publicDisorder (ex (.protectedBasis :: l2112)) = n ∧
    publicDisorder (ex (.legitimate :: l2112)) = n ∧
    publicDisorder (ex (.violentOrTumultuous :: .legitimate :: l2112)) = y ∧
    peace (ex (.protectedBasis :: l2113)) = n := by decide
def first := ex (l2113.erase .subsequent)
theorem basicPeace : first53B first (fee 150) 2113 = y ∧
    first53B first (fee 151) 2113 = n ∧ first53B first (jail 1) 2113 = n ∧
    applies first 2113 = n := by decide
theorem noCompletion : applies c2114 2114 = y ∧ applies c2115 2115 = y ∧
    c2114 .conductCompleted = n ∧ c2115 .conductCompleted = n := by decide
theorem age : applies {c2116 with targetAge := some 18} 2116 = n ∧
    applies {c2116 with targetAge := none} 2116 = u ∧
    applies (minor [.targetIntent,.offeredPayment]) 2116 = y := by decide
theorem grammar : cTerms (st 1) .mandatory = n ∧ cTerms (st 1) .localOnly = y ∧
    sanction (st 1) 2116 = u ∧ sanction (fee 3000) 2116 = u ∧
    sanction (st 11 5000) 2116 = n ∧ sanction (hc 5 10000) 2116 = y := by decide
theorem collections : funds 2114 y = n ∧ funds 2115 y = y ∧ funds 2116 n = n := by decide
def protection : List P := [.caseAlleged,.exploitedChild,.motion,.juvenileAlleged,.protectionFinding]
theorem possibleClash : protectionPresumption (proc protection) 2114 = y ∧
    protectionPresumption (proc protection) 2115 = n ∧
    possibleConflict (proc protection) 2114 true = y ∧
    possibleConflict (proc protection) 2114 false = n ∧ noFileConsensus 2114 = u ∧
    noFileConsensus 2116 = y := by decide
theorem postArraignment : stayAndFile (proc (.arraigned :: protection)) 2114 = n ∧
    probation39L (proc (.arraigned :: protection)) 2114 = y ∧
    intervention (proc (.hasObjection :: protection)) 2114 = n ∧
    mayRestore (proc (.noncompliance :: protection)) 2114 = y := by decide
def adultDocs := proc [.disposition,.traffickingDocs,.defendantMotion] 18
def minorProof := proc [.disposition,.juvenileAdjudication,.qualifyingAllegations] 17
theorem presumptions : presumption59 adultDocs 2114 = y ∧ vacate adultDocs 2114 = n ∧
    presumption59 minorProof 2106 = y ∧ presumption59 minorProof 2112 = n ∧
    vacate (proc [.disposition,.defendantMotion,.courtFindsCausalProbability] 20) 2114 = y := by decide
theorem victimDefense : defense59 (proc [.coerced,.victim]) 2114 = y ∧
    defense59 (proc [.victim]) 2114 = n ∧ defense59 (proc [.victim,.coerced]) 2115 = n := by decide
theorem filing : timely 2116 {limitDay with filed := 2192} = n ∧
    timely 2116 {limitDay with filed := 2192, excludedDays := 1} = y ∧
    timely 2106 {limitDay with knownAnchor := u} = u ∧
    timely 2096 limitDay = u ∧ timely 2095 {limitDay with excludedDays := 2300} = u := by decide
theorem exclusionMonotone (filed base smaller larger : Nat)
    (h : filed ≤ base + smaller) (k : smaller ≤ larger) : filed ≤ base + larger := by omega
theorem letterBoundary (inches : Nat) : (inches ≤ 6000 ∧ ¬ inches < 6000) ↔ inches = 6000 := by omega
end MAConduct
#print axioms MAConduct.row2095
#print axioms MAConduct.row2096
#print axioms MAConduct.row2097
#print axioms MAConduct.row2098
#print axioms MAConduct.row2099
#print axioms MAConduct.row2100
#print axioms MAConduct.row2101
#print axioms MAConduct.row2102
#print axioms MAConduct.row2103
#print axioms MAConduct.row2104
#print axioms MAConduct.row2105
#print axioms MAConduct.row2106
#print axioms MAConduct.row2107
#print axioms MAConduct.row2108
#print axioms MAConduct.row2109
#print axioms MAConduct.row2110
#print axioms MAConduct.row2111
#print axioms MAConduct.row2112
#print axioms MAConduct.row2113
#print axioms MAConduct.row2114
#print axioms MAConduct.row2115
#print axioms MAConduct.row2116
#print axioms MAConduct.oldIsNotCurrent
#print axioms MAConduct.crossRef
#print axioms MAConduct.catalogContrast
#print axioms MAConduct.retroactivity
#print axioms MAConduct.schoolLimits
#print axioms MAConduct.firstHearing
#print axioms MAConduct.authorization
#print axioms MAConduct.modifier
#print axioms MAConduct.radiusEdge
#print axioms MAConduct.rights
#print axioms MAConduct.site
#print axioms MAConduct.thomes
#print axioms MAConduct.repeatProof
#print axioms MAConduct.repealCondition
#print axioms MAConduct.pureWords
#print axioms MAConduct.privacy
#print axioms MAConduct.juvenileSpeech
#print axioms MAConduct.basicPeace
#print axioms MAConduct.noCompletion
#print axioms MAConduct.age
#print axioms MAConduct.grammar
#print axioms MAConduct.collections
#print axioms MAConduct.possibleClash
#print axioms MAConduct.postArraignment
#print axioms MAConduct.presumptions
#print axioms MAConduct.victimDefense
#print axioms MAConduct.filing
#print axioms MAConduct.exclusionMonotone
#print axioms MAConduct.letterBoundary
