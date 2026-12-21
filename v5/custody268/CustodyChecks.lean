import CustodyTerms
namespace MACustody
open T
set_option maxRecDepth 4096
set_option maxHeartbeats 800000
def ex (xs : List F) : Case := fun f => test (xs.contains f)
def po (xs : List D) : Post := fun f => test (xs.contains f)
def blank : Case := fun _ => u
def st (m : Nat) (f : Nat := 0) : Sentence := ⟨.state,m,f,u⟩
def jail (m : Nat) (f : Nat := 0) : Sentence := ⟨.jail,m,f,y⟩
def hc (m : Nat) (f : Nat := 0) : Sentence := ⟨.house,m,f,y⟩
def un (m : Nat) (f : Nat := 0) : Sentence := ⟨.unspecified,m,f,u⟩
def fee (f : Nat) : Sentence := ⟨.none,0,f,u⟩
def e1874 : List F := [.chargedFelony,.coveredPlace,.usefulConveyance,.aidIntent]
theorem row1874 : candidate (ex e1874) (st 120) 1874 = y ∧
    applies (ex e1874.tail) 1874 = n ∧ sanction (ex e1874) (st 121) 1874 = n ∧
    applies blank 1874 = u := by decide
def e1875 : List F := [.sentencedElsewhereListed,.coveredPlace,.assistanceInEndeavor]
theorem row1875 : candidate (ex e1875) (st 84) 1875 = y ∧
    applies (ex e1875.tail) 1875 = n ∧ sanction (ex e1875) (fee 1) 1875 = n ∧
    applies blank 1875 = u := by decide
def e1876 : List F := [.chargedMisdemeanor,.criminalCustody,.rescueOrAttempt,.forceOrFraud]
theorem row1876 : candidate (ex e1876) (jail 24) 1876 = y ∧
    applies (ex e1876.tail) 1876 = n ∧ sanction (ex e1876) (hc 24) 1876 = n ∧
    applies blank 1876 = u := by decide
def e1877 : List F := [.lawfulTownJail,.escape]
theorem row1877 : candidate (ex e1877) (hc 30 500) 1877 = y ∧
    applies (ex e1877.tail) 1877 = n ∧ sanction (ex e1877) (hc 31) 1877 = n ∧
    applies blank 1877 = u := by decide
def e1878 : List F := [.sentenceBegun,.weekend6A,.sentenceUnfinished,.temporarilyReleased,.returnDue,.nonreturn,.unjustified]
theorem row1878 : candidate (ex e1878) (st 120) 1878 = y ∧
    applies (ex e1878.tail) 1878 = n ∧ sanction (ex e1878) (fee 1) 1878 = n ∧
    applies blank 1878 = u := by decide
def e1879 : List F := [.lawfulCustodian,.assistsEscapeOrAttempt]
theorem row1879 : candidate (ex e1879) (un 24) 1879 = y ∧
    applies (ex e1879.tail) 1879 = n ∧ sanction (ex e1879) (un 24 1) 1879 = n ∧
    applies blank 1879 = u := by decide
def e1880 : List F := [.confinedConvict,.penalEmployee,.consentsEscape]
theorem row1880 : candidate (ex e1880) (st 240) 1880 = y ∧
    applies (ex e1880.tail) 1880 = n ∧ sanction (ex e1880) (st 241) 1880 = n ∧
    applies blank 1880 = u := by decide
def e1881 : List F := [.lawfulCommitment,.jailerOrOfficer,.willful,.refusesReceipt,.crimeOrProcess]
theorem row1881 : candidate (ex e1881) (fee 500) 1881 = y ∧
    applies (ex e1881.tail) 1881 = n ∧ sanction (ex e1881) (fee 501) 1881 = n ∧
    applies blank 1881 = u := by decide
def e1882 : List F := [.workNexus,.maInstitution,.contractor,.directControl,.intentionalInappropriateContact,.assertedConsent]
theorem row1882 : candidate (ex e1882) (st 60 10000) 1882 = y ∧
    applies (ex e1882.tail) 1882 = n ∧ sanction (ex e1882) (fee 9999) 1882 = n ∧
    applies blank 1882 = u := by decide
def e1883 : List F := [.resultingEscape,.processOfficer,.lawfulDirectedProcess,.apprehendOrConfine,.chargedOrConvicted,.willful,.corrupt,.omissionOrDelay]
theorem row1883 : candidate (ex e1883) (un 12) 1883 = y ∧
    applies (ex e1883.tail) 1883 = n ∧ sanction (ex e1883) (un 13) 1883 = n ∧
    applies blank 1883 = u := by decide
def e1884 : List F := [.commonwealthRequest,.listedOfficer,.civilEscapeOrRescue,.refuses]
theorem row1884 : candidate (ex e1884) (un 1) 1884 = y ∧
    applies (ex e1884.tail) 1884 = n ∧ sanction (ex e1884) (un 2) 1884 = n ∧
    applies blank 1884 = u := by decide
def e1885 : List F := [.breachSeen,.justiceRequestApprehension,.neglects]
theorem row1885 : candidate (ex e1885) (fee 50) 1885 = y ∧
    applies (ex e1885.tail) 1885 = n ∧ sanction (ex e1885) (fee 51) 1885 = n ∧
    applies blank 1885 = u := by decide
def e1886 : List F := [.inListedCustody,.alcohol138,.transfer]
theorem row1886 : candidate (ex e1886) (un 2) 1886 = y ∧
    applies (ex e1886.tail) 1886 = n ∧ sanction (ex e1886) (un 3) 1886 = n ∧
    applies blank 1886 = u := by decide
def e1887 : List F := [.personalUseIntent,.possessionInPrecincts,.alcohol138]
theorem row1887 : candidate (ex e1887) (fee 50) 1887 = y ∧
    applies (ex e1887.tail) 1887 = n ∧ sanction (ex e1887) (un 1 50) 1887 = n ∧
    applies blank 1887 = u := by decide
def e1888 : List F := [.drugOrArticle,.possessionInPrecincts,.intentToPass]
theorem row1888 : candidate (ex e1888) (st 60) 1888 = y ∧
    applies (ex e1888.tail) 1888 = n ∧ sanction (ex e1888) (jail 25) 1888 = n ∧
    applies blank 1888 = u := by decide
def e1889 : List F := [.listedInstitution30,.inmateCommunication]
theorem row1889 : candidate (ex e1889) (un 3) 1889 = y ∧
    applies (ex e1889.tail) 1889 = n ∧ sanction (ex e1889) (un 4) 1889 = n ∧
    applies blank 1889 = u := by decide
def e1890 : List F := [.violatesRules,.article,.receivesFromInmate,.intentTransferOut]
theorem row1890 : candidate (ex e1890) (jail 30) 1890 = y ∧
    applies (ex e1890.tail) 1890 = n ∧ sanction (ex e1890) (hc 30) 1890 = n ∧
    applies blank 1890 = u := by decide
def e1891 : List F := [.returnsWork,.correctionalInmate,.prohibitedCategory31,.conductOrAttempt31]
theorem row1891 : candidate (ex e1891) (st 84) 1891 = y ∧
    applies (ex e1891.tail) 1891 = n ∧ sanction (ex e1891) (st 83) 1891 = n ∧
    applies blank 1891 = u := by decide
def e1892 : List F := [.withoutCause,.firePurpose,.wanton]
theorem row1892 : candidate (ex e1892) (un 24 500) 1892 = y ∧
    applies (ex e1892.tail) 1892 = n ∧ sanction (ex e1892) (fee 499) 1892 = n ∧
    applies blank 1892 = u := by decide
def e1893 : List F := [.lawfulDuty,.willful,.fightingForce,.interference]
theorem row1893 : candidate (ex e1893) (jail 30 1000) 1893 = y ∧
    applies (ex e1893.tail) 1893 = n ∧ sanction (ex e1893) (st 60 100) 1893 = n ∧
    applies blank 1893 = u := by decide
def e1894 : List F := [.seizure,.arrestPurpose,.understoodByArrestee,.police,.credentialsShown,.regularDuties,.goodFaithJudgment,.knowsPolice,.reasonableArrestNotice,.knowsPreventionOrAttempt,.otherMeans,.substantialRisk,.illegalArrest]
theorem row1894 : candidate (ex e1894) (hc 30 500) 1894 = y ∧
    applies (ex e1894.tail) 1894 = n ∧ sanction (ex e1894) (hc 31) 1894 = n ∧
    applies blank 1894 = u := by decide
def e1895 : List F := [.newLaw,.impersonation,.federal33,.demandsAid]
theorem row1895 : candidate (ex e1895) (un 30) 1895 = y ∧
    applies (ex e1895.tail) 1895 = n ∧ sanction (ex e1895) (un 31) 1895 = n ∧
    applies blank 1895 = u := by decide
def e1896 : List F := [.holdsOutLicensed]
theorem row1896 : candidate (ex e1896) (jail 12 5000) 1896 = y ∧
    applies (ex e1896.tail) 1896 = n ∧ sanction (ex e1896) (hc 12) 1896 = n ∧
    applies blank 1896 = u := by decide
def e1897 : List F := [.protectedRight,.disguise,.intimidationOrHindrance]
theorem row1897 : candidate (ex e1897) (un 12) 1897 = y ∧
    applies (ex e1897.tail) 1897 = n ∧ sanction (ex e1897) (un 12 500) 1897 = n ∧
    applies blank 1897 = u := by decide
def e1898 : List F := [.postArrest,.enforcementRecipient,.knowing,.willful,.falseOtherListed,.dishonestPurpose]
theorem row1898 : candidate (ex e1898) (hc 12 1000) 1898 = y ∧
    applies (ex e1898.tail) 1898 = n ∧ sanction (ex e1898) (jail 12) 1898 = n ∧
    applies blank 1898 = u := by decide
def e1899 : List F := [.deathOrLife,.felonyKnowledge,.acceptsPromise,.expressOrImpliedAgreement,.noEvidence]
theorem row1899 : candidate (ex e1899) (st 60) 1899 = y ∧
    applies (ex e1899.tail) 1899 = n ∧ sanction (ex e1899) (fee 1) 1899 = n ∧
    applies blank 1899 = u := by decide
def e1900 : List F := [.acceptsBenefit,.felonyKnowledge,.expressOrImpliedAgreement,.noProsecution]
theorem row1900 : candidate (ex e1900) (jail 24) 1900 = y ∧
    applies (ex e1900.tail) 1900 = n ∧ sanction (ex e1900) (st 24) 1900 = n ∧
    applies blank 1900 = u := by decide
def e1901 : List F := [.perjuryNotice,.knowing,.falseWritten,.policeOrRegistry,.vehicleTheftOrConversion]
theorem row1901 : candidate (ex e1901) (un 5 250) 1901 = y ∧
    applies (ex e1901.tail) 1901 = n ∧ sanction (ex e1901) (un 4) 1901 = n ∧
    applies blank 1901 = u := by decide
def e1902 : List F := [.repeat39,.perjuryNotice,.knowing,.falseWritten,.policeOrRegistry,.vehicleTheftOrConversion]
theorem row1902 : candidate (ex e1902) (un 60 5000) 1902 = y ∧
    applies (ex e1902.tail) 1902 = n ∧ sanction (ex e1902) (un 11) 1902 = n ∧
    applies blank 1902 = u := by decide

theorem rightZero (b : T) : b ⋏ n = n := by cases b <;> decide
theorem bothTrue (a b : T) : a ⋏ b = y ↔ a = y ∧ b = y := by cases a <;> cases b <;> decide
theorem cannotBoth (a b : T) : ¬ (a ⋏ b = y ∧ a ⋏ neg b = y) := by
  cases a <;> cases b <;> decide
theorem felonySplit (x : Case) : ¬ (applies x 1899 = y ∧ applies x 1900 = y) :=
  cannotBoth (compound x) (x .deathOrLife)
theorem repeatSplit (x : Case) : ¬ (applies x 1901 = y ∧ applies x 1902 = y) :=
  fun h => cannotBoth (report39 x) (x .repeat39) ⟨h.2,h.1⟩
theorem priorAmbiguity (x : Case) (h : x .repeat39 = u) (b : report39 x = y) :
    applies x 1901 = u ∧ applies x 1902 = u := by
  change report39 x ⋏ neg (x .repeat39) = u ∧ report39 x ⋏ x .repeat39 = u
  rw [b,h]
  decide
theorem noOfficerKnowledgeAlone : applies (ex [.knowing,.monitorActOrAttempt]) 1878 = n ∧
    applies (ex [.civil123A,.knowing,.monitorActOrAttempt]) 1878 = y := by decide
theorem overtAct : applies (ex [.heldCourt,.courtOrGrounds,.unauthorized,.attemptIntent]) 1878 = n ∧
    applies (ex [.heldCourt,.courtOrGrounds,.unauthorized,.attemptIntent,.overtAct]) 1878 = y := by decide
theorem accident : applies (ex [.committedByOrder,.institutionOrGrounds,.unauthorized,.left]) 1878 = n := by decide
theorem separateNegligence : applies (ex [.jailerOrOfficer,.criminalCustody,.negligentEscape]) 1881 = y ∧
    applies (ex [.jailerOrOfficer,.criminalCustody,.negligentEscape]) 1880 = n := by decide
theorem purportedConsent : applies (ex e1882) 1882 = applies
    (ex [.workNexus,.maInstitution,.contractor,.directControl,.intentionalInappropriateContact]) 1882 := by decide
def refusal : Case := ex [.processOfficer,.lawfulDirectedProcess,.apprehendOrConfine,.chargedOrConvicted,
  .willful,.corrupt,.refuses]
theorem causeAttachment : section23 refusal false = y ∧ section23 refusal true = n := by decide
theorem crossReference (s : Sentence) (x : Case) : sanction x s 1885 = sanction x s 1884 := by rfl
theorem justiceOffice : barredExcuse25 (ex [.justiceDeclared]) = y ∧
    applies (ex [.justiceDeclared]) 1885 = n := by decide
theorem appointment : applies (ex (.appointedDoctor :: e1886)) 1886 = n ∧
    applies (ex (.authorizedDoctor :: e1887)) 1887 = n ∧ applies (ex e1887) 1886 = n := by decide
def approved : Case := ex [.transfer,.prisonerListed28,.drugOrArticle,.permission28]
theorem permissionScope : transfer28 approved false = y ∧ transfer28 approved true = n := by decide
theorem recipientBranches : applies (ex (.officerPermission :: e1889)) 1889 = n ∧
    applies (ex [.listedInstitution30,.seeksAttention,.officerPermission]) 1889 = y := by decide
theorem knowledgeScope : article31 (ex (.officerKnowledge :: e1890)) true = n ∧
    article31 (ex (.officerKnowledge :: e1890)) false = y := by decide
theorem additional : additional31 (ex e1891) (st 120) y = y ∧
    additional31 (ex e1891) (st 120) n = n ∧ sanction blank (st 121) 1891 = n := by decide
theorem highway : separateHighway (ex [.highwayUnauthorized]) (fee 100) = y ∧
    applies (ex [.highwayUnauthorized]) 1892 = n ∧ sanction blank (fee 100) 1892 = n := by decide
theorem separateDays : sanction blank ⟨.jail,1,0,n⟩ 1893 = n ∧
    sanction blank ⟨.jail,1,0,u⟩ 1893 = u ∧ sanction blank (st 60) 1893 = y := by decide
theorem completed (x : Case) (h : x .complete = y) : resist x = n := by
  have hn : neg (x .complete) = n := by rw [h]; rfl
  have hp : phase x = n := by simp only [phase,hn,rightZero]
  unfold resist
  rw [hp]
  rfl
theorem defense : resist (ex (.excessiveForceEvidence :: e1894)) = n ∧
    resist (ex (.responseExcess :: .excessiveForceEvidence :: e1894)) = y := by decide
theorem noRisk : resist (ex (e1894.erase .substantialRisk)) = n ∧
    resist (ex (e1894.erase .credentialsShown)) = n ∧ resist (ex (e1894.erase .illegalArrest)) = y := by decide
theorem reform : now33 20251124 = n ∧ now33 20251125 = y ∧ version33 n (fee 401) = n ∧
    version33 y (fee 1000) = y ∧ version33 u (fee 401) = u ∧ version33 u (fee 400) = y := by decide
theorem licensed : applies (ex [.licensed,.inspection,.holdsOutLicensed]) 1896 = n := by decide
theorem behaviorBond : bond34 (ex e1897) (un 1) 12 = y ∧ bond34 (ex e1897) (fee 100) 12 = n := by decide
def discrepant : List F :=
  [.postArrest,.enforcementRecipient,.knowing,.willful,.previousDifferentName,.priorNotDisclosed]
theorem clark : priorDifference (ex discrepant) = y ∧ applies (ex discrepant) 1898 = n ∧
    applies (ex (.dishonestPurpose :: .falseName :: discrepant)) 1898 = y := by decide
theorem furtherOrders : follows34A (ex e1898) (hc 5) y n = n ∧
    follows34A (ex e1898) (hc 5) n n = y ∧ restitution34A (ex e1898) y n = n ∧
    restitution34A (ex e1898) y y = y := by decide
theorem fineAlone39 : sanction blank (fee 500) 1902 = y ∧ sanction blank (fee 499) 1902 = n ∧
    sanction blank (un 12) 1902 = y ∧ sanction blank (un 61) 1902 = n := by decide
def grounds : List D := [.convicted,.recommendation,.commissionerApproval,.officerCustody,.emergency]
theorem exceptional : specialRelease (ex e1902) (po grounds) = n ∧
    specialRelease (ex e1902) (po (.unavailableInside :: grounds)) = y ∧
    barsOrdinaryRelease (ex e1902) (po (.unavailableInside :: grounds)) = y := by decide
theorem reduction : forbiddenReduction (ex e1902) (po grounds) 60 11 = y ∧
    forbiddenReduction (ex e1902) (po grounds) 60 12 = n ∧ barsFilingOrCWOF (po [.prosecution]) = y := by decide
theorem commonMonths (m : Nat) :
    ((5 ≤ m ∧ m ≤ 24) ∧ (12 ≤ m ∧ m ≤ 60)) ↔ 12 ≤ m ∧ m ≤ 24 := by omega
end MACustody
#print axioms MACustody.row1874
#print axioms MACustody.row1875
#print axioms MACustody.row1876
#print axioms MACustody.row1877
#print axioms MACustody.row1878
#print axioms MACustody.row1879
#print axioms MACustody.row1880
#print axioms MACustody.row1881
#print axioms MACustody.row1882
#print axioms MACustody.row1883
#print axioms MACustody.row1884
#print axioms MACustody.row1885
#print axioms MACustody.row1886
#print axioms MACustody.row1887
#print axioms MACustody.row1888
#print axioms MACustody.row1889
#print axioms MACustody.row1890
#print axioms MACustody.row1891
#print axioms MACustody.row1892
#print axioms MACustody.row1893
#print axioms MACustody.row1894
#print axioms MACustody.row1895
#print axioms MACustody.row1896
#print axioms MACustody.row1897
#print axioms MACustody.row1898
#print axioms MACustody.row1899
#print axioms MACustody.row1900
#print axioms MACustody.row1901
#print axioms MACustody.row1902
#print axioms MACustody.rightZero
#print axioms MACustody.bothTrue
#print axioms MACustody.cannotBoth
#print axioms MACustody.felonySplit
#print axioms MACustody.repeatSplit
#print axioms MACustody.priorAmbiguity
#print axioms MACustody.noOfficerKnowledgeAlone
#print axioms MACustody.overtAct
#print axioms MACustody.accident
#print axioms MACustody.separateNegligence
#print axioms MACustody.purportedConsent
#print axioms MACustody.causeAttachment
#print axioms MACustody.crossReference
#print axioms MACustody.justiceOffice
#print axioms MACustody.appointment
#print axioms MACustody.permissionScope
#print axioms MACustody.recipientBranches
#print axioms MACustody.knowledgeScope
#print axioms MACustody.additional
#print axioms MACustody.highway
#print axioms MACustody.separateDays
#print axioms MACustody.completed
#print axioms MACustody.defense
#print axioms MACustody.noRisk
#print axioms MACustody.reform
#print axioms MACustody.licensed
#print axioms MACustody.behaviorBond
#print axioms MACustody.clark
#print axioms MACustody.furtherOrders
#print axioms MACustody.fineAlone39
#print axioms MACustody.exceptional
#print axioms MACustody.reduction
#print axioms MACustody.commonMonths
