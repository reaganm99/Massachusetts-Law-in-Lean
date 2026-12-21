import EnterpriseTerms
namespace MAEnterprise
open T
set_option maxRecDepth 4096
def blank : Case := {}
def ex (xs : List F) : Case := {facts := fun f => test (xs.contains f), history := some []}
def prior (xs : List F) : Case := {ex xs with history := some [⟨.s7,y⟩]}
def worker : Worker := ⟨true,y,n⟩
def unnamed : Worker := ⟨false,y,n⟩
def staff (xs : List F) := {ex xs with managed := some [worker,worker,worker,unnamed]}
def defaulted : Loan := ⟨10000,1,1,1700,0,301,0,n,n⟩
def credit (xs : List F) := {ex xs with loan := some defaulted}
def three (xs : List F) := {ex xs with incidents := some 3}
def post (xs : List R) : Remedy := fun r => test (xs.contains r)
def st (k : Nat) (f : Nat := 0) : Sentence := ⟨.state,years k,f,n⟩
def hc (k : Nat) (f : Nat := 0) : Sentence := ⟨.house,.calendarHalfYears k,f,n⟩
def yr (k : Nat) (f : Nat := 0) : Sentence := ⟨.unspecified,years k,f,n⟩
def day (d : Nat) (f : Nat := 0) : Sentence := ⟨.unspecified,.days d,f,n⟩
def fee (f : Nat) : Sentence := ⟨.none,.days 0,f,n⟩
def l2027 : List F := [.outsideState,.moneyLottery,.printAid]
def c2027 := ex l2027
theorem row2027 : candidate c2027 (fee 2000) 2027 = y ∧
    applies (ex l2027.tail) 2027 = n ∧ sanction (fee 2001) 2027 = n ∧
    applies blank 2027 = u := by decide
def l2028 : List F := [.organizingRole,.moneyLottery,.outsideState]
def c2028 := prior l2028
theorem row2028 : candidate c2028 (day 90 2000) 2028 = y ∧
    applies (prior l2028.tail) 2028 = n ∧ sanction (day 89 2000) 2028 = n ∧
    applies blank 2028 = u := by decide
def l2029 : List F := [.ticketOrShare,.moneyLottery,.outsideState,.saleOrOffer]
def c2029 := ex l2029
theorem row2029 : candidate c2029 (yr 1) 2029 = y ∧
    applies (ex l2029.tail) 2029 = n ∧ sanction (yr 1 1) 2029 = n ∧
    applies blank 2029 = u := by decide
def l2030 : List F := [.negotiationIntent,.moneyLottery,.outsideState,.ticketOrShare,.possesses]
def c2030 := prior l2030
theorem row2030 : candidate c2030 (yr 1 1) 2030 = y ∧
    applies (prior l2030.tail) 2030 = n ∧ sanction (yr 1) 2030 = n ∧
    applies blank 2030 = u := by decide
def l2031 : List F := [.knowingly,.organizes,.illegalBetsOrPools]
def c2031 := staff l2031
theorem row2031 : candidate c2031 (st 15 10000) 2031 = y ∧
    applies (staff l2031.tail) 2031 = n ∧ sanction (st 16) 2031 = n ∧
    applies blank 2031 = u := by decide
def l2032 : List F := [.engagedBusiness,.present,.covered17]
def c2032 := ex l2032
theorem row2032 : candidate c2032 (st 3) 2032 = y ∧
    applies (ex l2032.tail) 2032 = n ∧ sanction (st 3 100) 2032 = n ∧
    applies blank 2032 = u := by decide
def l2033 : List F := [.compensatedDepositary,.covered17]
def c2033 := prior l2033
theorem row2033 : candidate c2033 (yr 1 3000) 2033 = y ∧
    applies (prior l2033.tail) 2033 = n ∧ sanction (yr 1 3001) 2033 = n ∧
    applies blank 2033 = u := by decide
def l2034 : List F := [.knowinglyPermits,.subscriber,.purpose17A]
def c2034 := ex l2034
theorem row2034 : candidate c2034 (fee 2000) 2034 = y ∧
    applies (ex l2034.tail) 2034 = n ∧ sanction (fee 2001) 2034 = n ∧
    applies blank 2034 = u := by decide
def l2035 : List F := [.purpose17A,.useOfCommunication]
def c2035 := prior l2035
theorem row2035 : candidate c2035 (day 90 2000) 2035 = y ∧
    applies (prior l2035.tail) 2035 = n ∧ sanction (fee 500) 2035 = n ∧
    applies blank 2035 = u := by decide
def l2036 : List F := [.dispositionPurpose,.possesses]
def c2036 := ex l2036
theorem row2036 : candidate c2036 (yr 1) 2036 = y ∧
    applies (ex l2036.tail) 2036 = n ∧ sanction (fee 501) 2036 = n ∧
    applies blank 2036 = u := by decide
def l2037 : List F := [.secondObstructionWithinYear,.competentOfficer,.reasonableCause,.coveredObstruction,.firstOrder,.personal,.removed,.servedSecond,.furtherWithinTwoOfSecondNotice,.ownerAtFurther,.servedFurther]
def c2037 := ex l2037
theorem row2037 : candidate c2037 (yr 1) 2037 = y ∧
    applies (ex l2037.tail) 2037 = n ∧ sanction (day 364) 2037 = n ∧
    applies blank 2037 = u := by decide
def l2038 : List F := [.competesOrAssists,.equineStakeMA]
def c2038 := ex l2038
theorem row2038 : candidate c2038 (yr 1 1000) 2038 = y ∧
    applies (ex l2038.tail) 2038 = n ∧ sanction (yr 2) 2038 = n ∧
    applies blank 2038 = u := by decide
def l2039 : List F := [.knowsUnlawfulUse,.racingMeeting,.sendsResults]
def c2039 := ex l2039
theorem row2039 : candidate c2039 (hc 5 5000) 2039 = y ∧
    applies (ex l2039.tail) 2039 = n ∧ sanction (hc 6) 2039 = n ∧
    applies blank 2039 = u := by decide
def l2040 : List F := [.deliberately,.knowingly,.entersOrDrives,.competingForPrize,.wrongClass]
def c2040 := ex l2040
theorem row2040 : candidate c2040 (day 180) 2040 = y ∧
    applies (ex l2040.tail) 2040 = n ∧ sanction (day 181) 2040 = n ∧
    applies blank 2040 = u := by decide
def l2041 : List F := [.controlsUsesOrAids,.raceGround]
def c2041 := ex l2041
theorem row2041 : candidate c2041 (yr 1 1000) 2041 = y ∧
    applies (ex l2041.tail) 2041 = n ∧ sanction (fee 1001) 2041 = n ∧
    applies blank 2041 = u := by decide
def l2042 : List F := [.creditOrMargin,.securityOrCommodity,.quotationSettlement,.noBonaFideTrade,.makesOrOffers]
def c2042 := ex l2042
theorem row2042 : candidate c2042 (yr 1) 2042 = y ∧
    applies (ex l2042.tail) 2042 = n ∧ sanction (yr 5) 2042 = n ∧
    applies blank 2042 = u := by decide
def l2043 : List F := [.continuesAfterFirst,.firstConviction,.shopAtWhichContractOffered,.keeperOrAssists]
def c2043 := ex l2043
theorem row2043 : candidate c2043 (yr 5) 2043 = y ∧
    applies (ex l2043.tail) 2043 = n ∧ sanction (fee 1) 2043 = n ∧
    applies blank 2043 = u := by decide
def l2044 : List F := [.intentAidProhibitedContract,.securityOrCommodity,.quotationCommunication]
def c2044 := ex l2044
theorem row2044 : candidate c2044 (fee 1000) 2044 = y ∧
    applies (ex l2044.tail) 2044 = n ∧ sanction (yr 2) 2044 = n ∧
    applies blank 2044 = u := by decide
def l2045 : List F := [.secondConviction,.securityOrCommodity,.quotationCommunication,.intentProhibitedContract]
def c2045 := ex l2045
theorem row2045 : candidate c2045 (yr 5) 2045 = y ∧
    applies (ex l2045.tail) 2045 = n ∧ sanction (yr 6) 2045 = n ∧
    applies blank 2045 = u := by decide
def l2046 : List F := [.influenceIntent,.agentOfAnother,.businessAffairs,.valuableBenefit,.offersGivesAgrees]
def c2046 := ex l2046
theorem row2046 : candidate c2046 (st 5 10000) 2046 = y ∧
    applies (ex l2046.tail) 2046 = n ∧ sanction (fee 10001) 2046 = n ∧
    applies blank 2046 = u := by decide
def l2047 : List F := [.compelAgainstWill,.oralWrittenPrinted,.opportunityThreat,.valueDisposition]
def c2047 := ex l2047
theorem row2047 : candidate c2047 (hc 4 5000) 2047 = y ∧
    applies (ex l2047.tail) 2047 = n ∧ sanction (hc 5) 2047 = n ∧
    applies blank 2047 = u := by decide
def l2048 : List F := [.limitVictory,.coveredTarget,.promisesOffersGives,.valuableBenefit,.sportsConnection]
def c2048 := ex l2048
theorem row2048 : candidate c2048 (yr 2 1000) 2048 = y ∧
    applies (ex l2048.tail) 2048 = n ∧ sanction (yr 3) 2048 = n ∧
    applies blank 2048 = u := by decide
def l2049 : List F := [.boxingOrSparring,.wagerOrPools]
def c2049 := ex l2049
theorem row2049 : candidate c2049 (day 90 50) 2049 = y ∧
    applies (ex l2049.tail) 2049 = n ∧ sanction (day 89 50) 2049 = n ∧
    applies blank 2049 = u := by decide
def l2050 : List F := [.knowingly,.moneyOrProperty,.contractsChargesOrReceives]
def c2050 := credit l2050
theorem row2050 : candidate c2050 (st 10 10000) 2050 = y ∧
    applies (credit l2050.tail) 2050 = n ∧ sanction (st 11) 2050 = n ∧
    applies blank 2050 = u := by decide
def l2051 : List F := [.knowsContents,.possesses,.recordOfSameLoan,.knowingly,.moneyOrProperty,.contractsChargesOrReceives]
def c2051 := credit l2051
theorem row2051 : candidate c2051 (hc 5 5000) 2051 = y ∧
    applies (credit l2051.tail) 2051 = n ∧ sanction (st 1) 2051 = n ∧
    applies blank 2051 = u := by decide
def l2052 : List F := [.noAttribution,.sellsArrangesOrAssists,.coveredPaper,.reasonToKnow,.otherUsesForCredit,.representedAsOriginal,.educationalInstitution]
def c2052 := ex l2052
theorem row2052 : candidate c2052 (day 180 100) 2052 = y ∧
    applies (ex l2052.tail) 2052 = n ∧ sanction (day 181) 2052 = n ∧
    applies blank 2052 = u := by decide
def l2053 : List F := [.lastWithinFiveOfAnother,.related,.notIsolated,.atLeastOneAfterEffective,.knowingly,.enterprise,.ancillaryNexus,.acquiresOrRetains]
def c2053 := three l2053
theorem row2053 : candidate c2053 (st 15 25000) 2053 = y ∧
    applies (three l2053.tail) 2053 = n ∧ sanction (st 16) 2053 = n ∧
    applies blank 2053 = u := by decide

theorem imprisonmentMonths (k : Nat) : months k = .days (30*k) := rfl
theorem unitBoundary : months 12 ≠ years 1 ∧ months 3 = .days 90 ∧
    sanction (day 360) 2037 = n ∧ sanction (day 365) 2037 = u ∧
    sanction (yr 1) 2037 = y ∧ sanction (day 366) 2027 = u := by decide
theorem listedDifferent : applies (prior l2027) 2028 = y ∧
    repeat10 (some [⟨.unlisted,y⟩]) = n ∧ repeat10 (some [⟨.s17A,n⟩]) = n ∧
    repeat10 (some [⟨.s17A,u⟩]) = u ∧ repeat10 (some [⟨.s17A,u⟩,⟨.s8,y⟩]) = y := by decide
theorem noSuspension : sanction {day 90 1 with suspended := y} 2033 = n ∧
    sanction {day 90 1 with suspended := u} 2033 = u ∧ sanction (day 90 1) 2033 = y := by decide
theorem commonRule (s : Sentence) : sanction s 2028 = sanction s 2030 ∧
    sanction s 2030 = sanction s 2035 := ⟨rfl,rfl⟩
theorem inheritance : section16 (ex (.authorized128A5 :: l2029)) true = n ∧
    section16 (ex (.authorized128A5 :: l2029)) false = y ∧
    applies (ex (.licensed10 :: .beanoOrCoveredSale :: l2029)) 2029 = n := by decide
theorem vitello : four (some [worker,worker,worker,unnamed]) = y ∧
  four (some [worker,worker,worker,⟨true,y,y⟩]) = n ∧
  four (some [worker,worker,worker,⟨true,u,n⟩]) = u := by decide
theorem separatePayers : group16A {ex [.knowingly,.illegalLottery,.receivesReturns] with
    payers := some [worker,worker,worker,unnamed]} = y ∧ group16A (staff (.merelyBettor :: l2031)) = n := by decide
theorem noMerePresence : section17 (ex [.present,.covered17]) = n ∧
    section17 (ex (.compliantOrganizer23K :: l2032)) = n ∧
    section17A (ex (.placementAuthorized5C :: l2034)) = n ∧
    section17A (ex (.authorized23N :: l2034)) = n := by decide
theorem primaFacie : evidence19 (ex [.issuanceOrDelivery]) = y ∧
    applies (ex [.issuanceOrDelivery]) 2036 = n ∧
    evidence21 (ex [.placeInProceeding,.markings21]) = y ∧
    applies (ex [.placeInProceeding,.markings21]) 2032 = n := by decide
theorem noticeDisagreement : further26 c2037 true = n ∧ further26 c2037 false = y ∧
    further26 (ex (.moreThanTwoSinceThird :: l2037)) false = n ∧
    lien26 c2037 (fee 500) = y ∧ lien26 c2037 (yr 1) = n := by decide
theorem secondOrder : obstructionSecond (ex (.ownerAtSecond :: l2037)) (fee 250) = y ∧
    obstructionSecond (ex (.ownerAtSecond :: l2037)) (fee 501) = n ∧
    lien25 (ex (.neglectSevenDays :: l2037)) (post [.removalCostIncurred]) = y := by decide
theorem raceLimits : race31 (ex (.agriculturalTrial :: l2038)) = n ∧
    section31A (ex (.newspaperNews :: l2039)) = n ∧
    section31A (ex [.newspaperNews,.racingMeeting,.knowsUnlawfulUse,.sendsProgressWhileRunning]) = y ∧
    applies (ex (.localConsentAndLocation :: l2041)) 2041 = n := by decide
theorem quotationTerms (s : Sentence) : sanction s 2042 = sanction s 2044 ∧
    sanction s 2043 = sanction s 2045 := ⟨rfl,rfl⟩
def evidenceOnly := ex [.actualTransaction38,.customerDemand,.noStatementIn24Hours]
theorem noInferenceShortcut : evidence38 evidenceOnly = y ∧ section36 evidenceOnly = n ∧
    section37 evidenceOnly = n ∧ applies c2043 2042 = n := by decide
def corp := post [.domestic,.corporateSecondConviction,.AGInformationInEquity,.relationDOR]
theorem company : possibleDissolution corp = y ∧ possibleRestraint corp = n ∧
    possibleRestraint (post [.foreign,.corporateSecondConviction]) = n := by decide
def recipient : List F := [.businessAffairs,.valuableBenefit,.agentOrFiduciary,.solicitsAcceptsAgrees,
    F.influenceUnderstanding]
theorem recipientConditions : bribe (ex recipient) = n ∧ bribe (ex (.sourceNotExcluded :: recipient)) = y ∧
    threat (ex (.laborDispute150A :: l2047)) = n ∧ applies (ex (.authorized23N :: l2049)) 2049 = n := by decide
theorem defaultBoundary : above20 (some {defaulted with includedDefault := 300}) = n ∧
    above20 (some defaulted) = y ∧
    above20 (some {defaulted with den := 2, interest := 1000, includedDefault := 0}) = n := by decide
def conditional : Loan := {defaulted with includedDefault := 0,thirdParty := 301,discoverable := u}
theorem thirdParty : above20 (some conditional) = u ∧
    above20 (some {conditional with discoverable := y}) = y ∧
    above20 (some {conditional with discoverable := n}) = n ∧ above20 (some {conditional with principal := 0}) = u := by decide
theorem cutoff (p interest fees : Nat) (hp : 0 < p) :
    (p < 5 * (interest + fees)) ↔ (20*p < 100*(interest+fees)) ∧ p ≠ 0 := by omega
def notice := [F.priorAGNotice,.accurateNameAddress,.validTwoYears]
theorem noticeAlone : usury (credit (notice ++ l2050)) = y ∧
    usury (credit (.maintainsCompleteRecords :: notice ++ l2050)) = n ∧
    records (credit (.regulatedLender :: l2051)) = n ∧
    records (credit (.holderExemptD :: l2051)) = n := by decide
theorem relief : discretionaryEquity c2050 = n ∧
    discretionaryEquity (credit (.borrowerPetition :: .equityCourt :: l2050)) = y ∧
    recordUse49 (post [.relevantCriminalProceeding,.districtAttorney]) = n := by decide
def publicNotice := ex [.lender,.publicizesNotice]
theorem fixedNotMaximum : misusedNotice publicNotice (fee 1000) = y ∧
    misusedNotice publicNotice (fee 999) = n ∧ noticeFormReading publicNotice (fee 999) = y := by decide
theorem location : academic (ex [.examForAnother,.educationalInstitution]) = n ∧
    academic (ex [.examForAnother,.educationalInstitution,.inMA]) = y ∧ academic c2052 = y := by decide
def invest : Case := {three (.openMarketPurchase :: .investmentPurpose :: l2053) with
    holdings := some [⟨3,5,1,1000⟩]}
theorem shareBoundary : crime271A invest = n ∧
    crime271A {invest with holdings := some [⟨3,5,1,1000⟩,⟨3,5,2,1000⟩]} = y ∧
    crime271A {invest with holdings := none} = u := by decide
theorem shareThreshold (a b c : Nat) :
    (100 * (a+b+c) < 1000) ↔ a+b+c ≤ 9 := by omega
theorem powerAlone : crime271A {invest with facts := (ex [.powerActual,.knowingly,.openMarketPurchase,
    .investmentPurpose,.attempt123]).facts} = y := by decide
theorem patternLimit : crime271A {c2053 with incidents := some 2} = n ∧
    crime271A (three (.notIsolated :: l2053.tail)) = n ∧
    crime271A (ex [.knowingly,.attemptConspiracy123]) = y := by decide
def debt := ex [.knowingly,.illegalGamingDebt,.collection,.receivesProceeds,.reinvestsProceeds,.realPropertyForGaming]
theorem proceeds : crime271A debt = y ∧ pattern271A debt = n ∧
    forfeitable271A (post [.actualViolation]) = n ∧
    inProceeding271A (post [.actualViolation,.directProceedsOrProperty,.proceedings94C]) = y := by decide
end MAEnterprise
#print axioms MAEnterprise.row2027
#print axioms MAEnterprise.row2028
#print axioms MAEnterprise.row2029
#print axioms MAEnterprise.row2030
#print axioms MAEnterprise.row2031
#print axioms MAEnterprise.row2032
#print axioms MAEnterprise.row2033
#print axioms MAEnterprise.row2034
#print axioms MAEnterprise.row2035
#print axioms MAEnterprise.row2036
#print axioms MAEnterprise.row2037
#print axioms MAEnterprise.row2038
#print axioms MAEnterprise.row2039
#print axioms MAEnterprise.row2040
#print axioms MAEnterprise.row2041
#print axioms MAEnterprise.row2042
#print axioms MAEnterprise.row2043
#print axioms MAEnterprise.row2044
#print axioms MAEnterprise.row2045
#print axioms MAEnterprise.row2046
#print axioms MAEnterprise.row2047
#print axioms MAEnterprise.row2048
#print axioms MAEnterprise.row2049
#print axioms MAEnterprise.row2050
#print axioms MAEnterprise.row2051
#print axioms MAEnterprise.row2052
#print axioms MAEnterprise.row2053
#print axioms MAEnterprise.imprisonmentMonths
#print axioms MAEnterprise.unitBoundary
#print axioms MAEnterprise.listedDifferent
#print axioms MAEnterprise.noSuspension
#print axioms MAEnterprise.commonRule
#print axioms MAEnterprise.inheritance
#print axioms MAEnterprise.vitello
#print axioms MAEnterprise.separatePayers
#print axioms MAEnterprise.noMerePresence
#print axioms MAEnterprise.primaFacie
#print axioms MAEnterprise.noticeDisagreement
#print axioms MAEnterprise.secondOrder
#print axioms MAEnterprise.raceLimits
#print axioms MAEnterprise.quotationTerms
#print axioms MAEnterprise.noInferenceShortcut
#print axioms MAEnterprise.company
#print axioms MAEnterprise.recipientConditions
#print axioms MAEnterprise.defaultBoundary
#print axioms MAEnterprise.thirdParty
#print axioms MAEnterprise.cutoff
#print axioms MAEnterprise.noticeAlone
#print axioms MAEnterprise.relief
#print axioms MAEnterprise.fixedNotMaximum
#print axioms MAEnterprise.location
#print axioms MAEnterprise.shareBoundary
#print axioms MAEnterprise.shareThreshold
#print axioms MAEnterprise.powerAlone
#print axioms MAEnterprise.patternLimit
#print axioms MAEnterprise.proceeds
