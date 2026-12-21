import Bench
open MADepth
namespace MADepth.Library
set_option maxRecDepth 8000
set_option maxHeartbeats 5000000

-- 103 CMR 410.11 https://www.mass.gov/regulations/103-CMR-41000-sentence-computation
def art750p0 : Array Rule := #[
  -- Inmates eligible for statutory good conduct credit (SGT) pursuant to M.G.L. c. 127, § 129 may be subject to forfeitures of such credit in accordance with M.G.L. c. 127, §§ 49, 83C and 129 upon the finding of guilt of a disciplinary infraction.
  ⟨.permission, "Inmates eligible for statutory good conduct credit (SGT) pursuant to M.G.L. c. 127, § 129", (.fact "subject to forfeitures of such credit in accordance with M.G.L. c. 127, §§ 49, 83C and 129 upon the finding of guilt of a disciplinary infraction"), .no, "be", [], (.fact "be"), .review, 14803⟩,
  -- In such circumstances, the disciplinary hearing officer recommends the forfeiture of SGT, and this recommendation is reviewed by the Superintendent, Deputy Commissioner of Clinical Services and Reentry and Commissioner in sequential order, with a denial at any of these levels terminating the process.
  ⟨.statement, "", .yes, .no, "In such circumstances, the disciplinary hearing officer recommends the forfeiture of SGT, and this recommendation is reviewed by the Superintendent, Deputy Commissioner of Clinical Services and Reentry and Commissioner in sequential order, with a denial at any of these levels terminating the process.", [], (.fact "In such circumstances, the disciplinary hearing officer recommends the forfeiture of SGT, and this recommendation is reviewed by the Superintendent, Deputy Commissioner of Clinical Services and Reentry and Commissioner in sequential order, with a denial at any of these levels terminating the process."), .nonoperative, 14804⟩,
  -- The Commissioner decides whether SGT is to be forfeited, or whether previously-forfeited SGT may be restored (based on a recommendation of the Superintendent).
  ⟨.permission, "The Commissioner decides whether SGT is to be forfeited, or whether previously-forfeited SGT", .yes, .no, "be restored (based on a recommendation of the Superintendent)", [], (.fact "be restored (based on a recommendation of the Superintendent)"), .review, 14805⟩,
  -- Commissioner decisions regarding forfeiture or restoration shall be forwarded to the inmate and implemented by CDCU.
  ⟨.duty, "Commissioner decisions regarding forfeiture or restoration", .yes, .no, "be forwarded to the inmate and implemented by CDCU", [], (.fact "be forwarded to the inmate and implemented by CDCU"), .review, 14806⟩
]
def art750 : Article := ⟨750,"103 CMR 410.11",art750p0⟩

-- 103 CMR 410.12 https://www.mass.gov/regulations/103-CMR-41000-sentence-computation
def art751p0 : Array Rule := #[
  -- CDCU shall issue monthly an upcoming release list to each institution for inmates who are releasing within 150 days.
  ⟨.duty, "CDCU", .yes, .no, "issue monthly an upcoming release list to each institution for inmates who are releasing within 150 days", [⟨"within 150 days",.le,150,1,"day"⟩], (.both (.fact "issue monthly an upcoming release list to each institution for inmates who are releasing") (.quantity "elapsed | within 150 days" ⟨"within 150 days",.le,150,1,"day"⟩)), .review, 14807⟩,
  -- The institutional Records Manager or designee shall add the inmates to their Master Facility Upcoming Release List, as well as perform any duties as specified on the CDCU monthly release list.
  ⟨.duty, "The institutional Records Manager or designee", .yes, .no, "add the inmates to their Master Facility Upcoming Release List, as well as perform any duties as specified on the CDCU monthly release list", [], (.fact "add the inmates to their Master Facility Upcoming Release List, as well as perform any duties as specified on the CDCU monthly release list"), .draft, 14808⟩,
  -- CDCU will monitor all inmates on the institution upcoming release list and award earned good time (EGT).
  ⟨.procedure, "CDCU", .yes, .no, "monitor all inmates on the institution upcoming release list and award earned good time (EGT)", [], (.fact "monitor all inmates on the institution upcoming release list and award earned good time (EGT)"), .review, 14809⟩,
  -- CDCU shall process all inmate Certificates of Discharge/Release.
  ⟨.duty, "CDCU", .yes, .no, "process all inmate Certificates of Discharge/Release", [], (.fact "process all inmate Certificates of Discharge/Release"), .draft, 14810⟩,
  -- CDCU shall complete a Certificate of Discharge/Release and forward the signed Certificate of Discharge/Release to the respective Superintendent or his or her designee.
  ⟨.duty, "CDCU", .yes, .no, "complete a Certificate of Discharge/Release and forward the signed Certificate of Discharge/Release to the respective Superintendent or his or her designee", [], (.fact "complete a Certificate of Discharge/Release and forward the signed Certificate of Discharge/Release to the respective Superintendent or his or her designee"), .review, 14811⟩,
  -- The Superintendent or designee shall sign the Certificate of Discharge/Release.
  ⟨.duty, "The Superintendent or designee", .yes, .no, "sign the Certificate of Discharge/Release", [], (.fact "sign the Certificate of Discharge/Release"), .draft, 14812⟩,
  -- The physical release of an inmate from the DOC's custody shall be in accordance with applicable DOC procedure by the Release Coordinator.
  ⟨.duty, "The physical release of an inmate from the DOC's custody", .yes, .no, "be in accordance with applicable DOC procedure by the Release Coordinator", [], (.fact "be in accordance with applicable DOC procedure by the Release Coordinator"), .review, 14813⟩
]
def art751 : Article := ⟨751,"103 CMR 410.12",art751p0⟩

-- 103 CMR 410.13 https://www.mass.gov/regulations/103-CMR-41000-sentence-computation
def art752p0 : Array Rule := #[
  -- CDCU shall provide training on date computation and records functions for DOC staff as needed, and provide ongoing training to CDCU staff in accordance with 103 DOC 216: Training and Staff Development.
  ⟨.duty, "CDCU", .yes, .no, "provide training on date computation and records functions for DOC staff as needed, and provide ongoing training to CDCU staff in accordance with 103 DOC 216: Training and Staff Development", [], (.fact "provide training on date computation and records functions for DOC staff as needed, and provide ongoing training to CDCU staff in accordance with 103 DOC 216: Training and Staff Development"), .review, 14814⟩,
  -- Institution Records Managers shall train Shift Commanders in the role of Release Coordinator.
  ⟨.duty, "Institution Records Managers", .yes, .no, "train Shift Commanders in the role of Release Coordinator", [], (.fact "train Shift Commanders in the role of Release Coordinator"), .draft, 14815⟩,
  -- Shift Commanders shall be responsible for inmate releases during non-business hours or in the absence of the Records Manager/Designee.
  ⟨.duty, "Shift Commanders", .yes, .no, "be responsible for inmate releases during non-business hours or in the absence of the Records Manager/Designee", [], (.fact "be responsible for inmate releases during non-business hours or in the absence of the Records Manager/Designee"), .review, 14816⟩
]
def art752 : Article := ⟨752,"103 CMR 410.13",art752p0⟩

-- 103 CMR 410.14 https://www.mass.gov/regulations/103-CMR-41000-sentence-computation
def art753p0 : Array Rule := #[
  -- A manual of operations for sentence computation shall be maintained by the CDCU and made available for reference by the DOC.
  ⟨.duty, "A manual of operations for sentence computation", .yes, .no, "be maintained by the CDCU and made available for reference by the DOC", [], (.fact "be maintained by the CDCU and made available for reference by the DOC"), .review, 14817⟩
]
def art753 : Article := ⟨753,"103 CMR 410.14",art753p0⟩

-- 103 CMR 410.15 https://www.mass.gov/regulations/103-CMR-41000-sentence-computation
def art754p0 : Array Rule := #[
  -- Whenever in the opinion of the Commissioner, Deputy Commissioner or the Superintendent of a state correctional institution, an emergency exists that requires suspension of all or part of 103 CMR 410.00, such suspension may be authorized, provided that any such suspension, exceeding 48 hours must be authorized by the Commissioner.
  ⟨.permission, "Deputy Commissioner or the Superintendent of a state correctional institution, an emergency exists", (.both (.fact "Whenever in the opinion of the Commissioner") (.both (.fact "provided that any such suspension, exceeding 48 hours must be authorized by the Commissioner") (.fact "that requires suspension of all or part of 103 CMR 410.00, such suspension"))), .no, "be authorized", [⟨"exceeding 48 hours",.gt,48,1,"hour"⟩], (.fact "be authorized"), .review, 14818⟩
]
def art754 : Article := ⟨754,"103 CMR 410.15",art754p0⟩

-- 103 CMR 410.16 https://www.mass.gov/regulations/103-CMR-41000-sentence-computation
def art755p0 : Array Rule := #[
  -- (1) The Commissioner or designee shall be responsible for implementing and monitoring 103 CMR 410.00 throughout the DOC.
  ⟨.duty, "The Commissioner or designee", .yes, .no, "be responsible for implementing and monitoring 103 CMR 410.00 throughout the DOC", [], (.fact "be responsible for implementing and monitoring 103 CMR 410.00 throughout the DOC"), .review, 14819⟩,
  -- (2) Each Superintendent or designee shall be responsible for the implementation of 103 CMR 410.00 and for the development of any and all necessary and appropriate institutional procedures.
  ⟨.duty, "Each Superintendent or designee", .yes, .no, "be responsible for the implementation of 103 CMR 410.00 and for the development of any and all necessary and appropriate institutional procedures", [], (.fact "be responsible for the implementation of 103 CMR 410.00 and for the development of any and all necessary and appropriate institutional procedures"), .review, 14820⟩
]
def art755 : Article := ⟨755,"103 CMR 410.16",art755p0⟩

-- 103 CMR 410.17 https://www.mass.gov/regulations/103-CMR-41000-sentence-computation
def art756p0 : Array Rule := #[
  -- 103 CMR 410.00 shall be reviewed at least annually by the Commissioner or designee.
  ⟨.duty, "103 CMR 410.00", .yes, .no, "be reviewed at least annually by the Commissioner or designee", [], (.fact "be reviewed at least annually by the Commissioner or designee"), .review, 14821⟩,
  -- The party or parties conducting the review shall develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner's written approval and shall become effective pursuant to applicable law.
  ⟨.duty, "The party or parties conducting the review", .yes, .no, "develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner's written approval and shall become effective pursuant to applicable law", [], (.fact "develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner's written approval and shall become effective pursuant to applicable law"), .review, 14822⟩
]
def art756 : Article := ⟨756,"103 CMR 410.17",art756p0⟩

-- 103 CMR 410.18 https://www.mass.gov/regulations/103-CMR-41000-sentence-computation
def art757p0 : Array Rule := #[
  -- If an article, section, subsection, sentence, clause or phrase of 103 CMR 410.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decision shall not affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 410.00.
  ⟨.ban, "section, subsection, sentence, clause or phrase of 103 CMR 410.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decision", (.fact "If an article"), .no, "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 410.00", [], (.fact "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 410.00"), .review, 14823⟩,
  -- REGULATORY AUTHORITY 103 CMR 410.00: M.G.L. c. 124, § 1 (c), (g) and (j);
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 410.00: M.G.L. c. 124, § 1 (c), (g) and (j);", [], (.fact "REGULATORY AUTHORITY 103 CMR 410.00: M.G.L. c. 124, § 1 (c), (g) and (j);"), .nonoperative, 14824⟩,
  -- c. 125, §§ 12 and 14; c.127, §§ 129, 129B, 129C, 129D;
  ⟨.statement, "", .yes, .no, "c. 125, §§ 12 and 14; c.127, §§ 129, 129B, 129C, 129D;", [], (.fact "c. 125, §§ 12 and 14; c.127, §§ 129, 129B, 129C, 129D;"), .nonoperative, 14825⟩,
  -- and c. 279, § 33A and St. 1993, c. 432.
  ⟨.statement, "", .yes, .no, "and c. 279, § 33A and St. 1993, c. 432.", [], (.fact "and c. 279, § 33A and St. 1993, c. 432."), .nonoperative, 14826⟩
]
def art757 : Article := ⟨757,"103 CMR 410.18",art757p0⟩

-- 103 CMR 411.01 https://www.mass.gov/regulations/103-CMR-41100-deduction-from-sentence-policy
def art758p0 : Array Rule := #[
  -- The granting of deductions from the sentence of an inmate canprovide incentives for participation in programs or activities.
  ⟨.statement, "", .yes, .no, "The granting of deductions from the sentence of an inmate canprovide incentives for participation in programs or activities.", [], (.fact "The granting of deductions from the sentence of an inmate canprovide incentives for participation in programs or activities."), .nonoperative, 14827⟩,
  -- 103 CMR 411.00 sets forth standards under which an inmate may receive deductions froma sentence forsatisfactoryparticipationin an approved program or activity, and further sets forth procedures for the computation of these deductions.
  ⟨.permission, "103 CMR 411.00 sets forth standards under", (.fact "which an inmate"), .no, "receive deductions froma sentence forsatisfactoryparticipationin an approved program or activity, and further sets forth procedures for the computation of these deductions", [], (.fact "receive deductions froma sentence forsatisfactoryparticipationin an approved program or activity, and further sets forth procedures for the computation of these deductions"), .review, 14828⟩
]
def art758 : Article := ⟨758,"103 CMR 411.01",art758p0⟩

-- 103 CMR 411.02 https://www.mass.gov/regulations/103-CMR-41100-deduction-from-sentence-policy
def art759p0 : Array Rule := #[
  -- 103 CMR 411.00 is issued pursuant to M.G.L. c.127, §§ 129, 129C and 129D and c. 124, §§ l(j) and (q).
  ⟨.statement, "", .yes, .no, "103 CMR 411.00 is issued pursuant to M.G.L. c.127, §§ 129, 129C and 129D and c. 124, §§ l(j) and (q).", [], (.fact "103 CMR 411.00 is issued pursuant to M.G.L. c.127, §§ 129, 129C and 129D and c. 124, §§ l(j) and (q)."), .nonoperative, 14829⟩
]
def art759 : Article := ⟨759,"103 CMR 411.02",art759p0⟩

-- 103 CMR 411.03 https://www.mass.gov/regulations/103-CMR-41100-deduction-from-sentence-policy
def art760p0 : Array Rule := #[
  -- 103 CMR 411.00 cancels all previous Commissioner's and/or AssociateCommissioner’s bulletins or other departmental or institutional rules, policies, memoranda and regulations regarding the granting of deductions from sentence relating to the conduct, performance or completion of a program or activity by an inmate in accordance with M.G.L. c. 127, §§ 129C and 129D to the extent that they are inconsistent with 103 CMR 411.00.
  ⟨.repeal, "103 CMR 411.00", .yes, .no, "all previous Commissioner's and/or AssociateCommissioner’s bulletins or other departmental or institutional rules, policies, memoranda and regulations regarding the granting of deductions from sentence relating to the conduct, performance or completion of a program or activity by an inmate in accordance with M.G.L. c. 127, §§ 129C and 129D to the extent that they are inconsistent with 103 CMR 411.00", [], (.fact "all previous Commissioner's and/or AssociateCommissioner’s bulletins or other departmental or institutional rules, policies, memoranda and regulations regarding the granting of deductions from sentence relating to the conduct, performance or completion of a program or activity by an inmate in accordance with M.G.L. c. 127, §§ 129C and 129D to the extent that they are inconsistent with 103 CMR 411.00"), .review, 14830⟩
]
def art760 : Article := ⟨760,"103 CMR 411.03",art760p0⟩

-- 103 CMR 411.04 https://www.mass.gov/regulations/103-CMR-41100-deduction-from-sentence-policy
def art761p0 : Array Rule := #[
  -- 103 CMR 411.00 is applicable to all state inmates in state correctional facilities, county correctional facilities, and correctional facilities operated by the federal government or other states where inmates committed to the custody of the department are confined.
  ⟨.scope, "103 CMR 411.00", (.fact "where inmates committed to the custody of the department are confined"), .no, "to all state inmates in state correctional facilities, county correctional facilities, and correctional facilities operated by the federal government or other states", [], (.fact "to all state inmates in state correctional facilities, county correctional facilities, and correctional facilities operated by the federal government or other states"), .review, 14831⟩,
  -- 103 CMR 411.00 may also be applicable to inmates committed to a county correctional facility but confined in a state correctional facility and to inmates, while still under sentence, committed to the Bridgewater State Hospital or a facility of the Department of Mental Health in accordance withM.G.L. c. 123, or the Treatment Center for Sexually Dangerous Persons in accordance with M.G.L. c. 123A.
  ⟨.permission, "103 CMR 411.00", .yes, .no, "also be applicable to inmates committed to a county correctional facility but confined in a state correctional facility and to inmates, while still under sentence, committed to the Bridgewater State Hospital or a facility of the Department of Mental Health in accordance withM.G.L. c. 123, or the Treatment Center for Sexually Dangerous Persons in accordance with M.G.L. c. 123A", [], (.fact "also be applicable to inmates committed to a county correctional facility but confined in a state correctional facility and to inmates, while still under sentence, committed to the Bridgewater State Hospital or a facility of the Department of Mental Health in accordance withM.G.L. c. 123, or the Treatment Center for Sexually Dangerous Persons in accordance with M.G.L. c. 123A"), .review, 14832⟩
]
def art761 : Article := ⟨761,"103 CMR 411.04",art761p0⟩

-- 103 CMR 411.05 https://www.mass.gov/regulations/103-CMR-41100-deduction-from-sentence-policy
def art762p0 : Array Rule := #[
  -- 103 CMR 411.00 shall be maintained within the Central Policy File of the Department and will be accessible to all department employees.
  ⟨.duty, "103 CMR 411.00", .yes, .no, "be maintained within the Central Policy File of the Department and will be accessible to all department employees", [], (.fact "be maintained within the Central Policy File of the Department and will be accessible to all department employees"), .review, 14833⟩,
  -- A copy of 103 CMR 411.00 shall also be maintained in each superintendent's central policy file and at each inmate library.
  ⟨.duty, "A copy of 103 CMR 411.00", .yes, .no, "also be maintained in each superintendent's central policy file and at each inmate library", [], (.fact "also be maintained in each superintendent's central policy file and at each inmate library"), .review, 14834⟩
]
def art762 : Article := ⟨762,"103 CMR 411.05",art762p0⟩

-- 103 CMR 411.06 https://www.mass.gov/regulations/103-CMR-41100-deduction-from-sentence-policy
def art763p0 : Array Rule := #[
  -- Associate Commissioner of Re-entry and Reintegration - the senior staff person whose duties include, but are not limited to, themanagementofclassification, programs, education, re-entry and reintegration.
  ⟨.inclusion, "Associate Commissioner of Re-entry and Reintegration - the senior staff person", (.fact "whose duties"), .no, "but are not limited to, themanagementofclassification, programs, education, re-entry and reintegration", [], (.fact "but are not limited to, themanagementofclassification, programs, education, re-entry and reintegration"), .review, 14835⟩,
  -- Commissioner - the chief executive officer of the Department of Correction.
  ⟨.statement, "", .yes, .no, "Commissioner - the chief executive officer of the Department of Correction.", [], (.fact "Commissioner - the chief executive officer of the Department of Correction."), .nonoperative, 14836⟩,
  -- CommittingInstitution - the institution to which the inmate was originally committed, i.e., MCI-Cedar Junction at Walpole, MCI-Concord and MCI-Framingham.
  ⟨.statement, "", .yes, .no, "CommittingInstitution - the institution to which the inmate was originally committed, i.e., MCI-Cedar Junction at Walpole, MCI-Concord and MCI-Framingham.", [], (.fact "CommittingInstitution - the institution to which the inmate was originally committed, i.e., MCI-Cedar Junction at Walpole, MCI-Concord and MCI-Framingham."), .nonoperative, 14837⟩,
  -- Computerized Earned Time Report – the mechanism used to report earned good time credited to an inmate.
  ⟨.statement, "", .yes, .no, "Computerized Earned Time Report – the mechanism used to report earned good time credited to an inmate.", [], (.fact "Computerized Earned Time Report – the mechanism used to report earned good time credited to an inmate."), .nonoperative, 14838⟩,
  -- County, Interstate and Federal Manager – the designated staff person whose duties include, but are not limited to, issues relating to inmates housed in county, interstate and federal facilities.
  ⟨.inclusion, "County, Interstate and Federal Manager – the designated staff person", (.fact "whose duties"), .no, "but are not limited to, issues relating to inmates housed in county, interstate and federal facilities", [], (.fact "but are not limited to, issues relating to inmates housed in county, interstate and federal facilities"), .review, 14839⟩,
  -- Criminal Offender Record Information (CORI) - records and data compiled by a criminal justice agency which concerns an identifiable individual pursuant to M.G.L. c. 6, §§ 167 through 178B.
  ⟨.statement, "", .yes, .no, "Criminal Offender Record Information (CORI) - records and data compiled by a criminal justice agency which concerns an identifiable individual pursuant to M.G.L. c. 6, §§ 167 through 178B.", [], (.fact "Criminal Offender Record Information (CORI) - records and data compiled by a criminal justice agency which concerns an identifiable individual pursuant to M.G.L. c. 6, §§ 167 through 178B."), .nonoperative, 14840⟩,
  -- Deduction - a deduction from sentence.
  ⟨.statement, "", .yes, .no, "Deduction - a deduction from sentence.", [], (.fact "Deduction - a deduction from sentence."), .nonoperative, 14841⟩,
  -- DeductionsFromSentence Master Card - card used to record inmates’ work, education and program participation, earned through December, 1990.
  ⟨.statement, "", .yes, .no, "DeductionsFromSentence Master Card - card used to record inmates’ work, education and program participation, earned through December, 1990.", [], (.fact "DeductionsFromSentence Master Card - card used to record inmates’ work, education and program participation, earned through December, 1990."), .nonoperative, 14842⟩,
  -- Education Program - an academic program which is approved and subsequently entered into the IMS, indicating the approval.
  ⟨.statement, "", .yes, .no, "Education Program - an academic program which is approved and subsequently entered into the IMS, indicating the approval.", [], (.fact "Education Program - an academic program which is approved and subsequently entered into the IMS, indicating the approval."), .nonoperative, 14843⟩,
  -- Facility - a state correctional facility, a county correctional facility, a correctional facility outside the Commonwealth, the Bridgewater State Hospital, the Department of Mental Health and the Treatment Center for Sexually Dangerous Persons at which state inmates are incarcerated.
  ⟨.statement, "", .yes, .no, "Facility - a state correctional facility, a county correctional facility, a correctional facility outside the Commonwealth, the Bridgewater State Hospital, the Department of Mental Health and the Treatment Center for Sexually Dangerous Persons at which state inmates are incarcerated.", [], (.fact "Facility - a state correctional facility, a county correctional facility, a correctional facility outside the Commonwealth, the Bridgewater State Hospital, the Department of Mental Health and the Treatment Center for Sexually Dangerous Persons at which state inmates are incarcerated."), .nonoperative, 14844⟩,
  -- Incomplete – not completing all requirements, duties, and responsibilities that attach to a program or activity.
  ⟨.statement, "", .yes, .no, "Incomplete – not completing all requirements, duties, and responsibilities that attach to a program or activity.", [], (.fact "Incomplete – not completing all requirements, duties, and responsibilities that attach to a program or activity."), .nonoperative, 14845⟩,
  -- Inmate Management System (IMS) - The Department ofCorrection’s automated informationsystem that provides processing, storage and retrieval of inmate-related information needed by Department personnel and other authorized users within the criminal justice system.
  ⟨.statement, "", .yes, .no, "Inmate Management System (IMS) - The Department ofCorrection’s automated informationsystem that provides processing, storage and retrieval of inmate-related information needed by Department personnel and other authorized users within the criminal justice system.", [], (.fact "Inmate Management System (IMS) - The Department ofCorrection’s automated informationsystem that provides processing, storage and retrieval of inmate-related information needed by Department personnel and other authorized users within the criminal justice system."), .nonoperative, 14846⟩,
  -- Month - a calendar month. Prison Camp - a camp designated by the Commissioner pursuant to M.G.L. c. 127, §§ 83A or 83E, i.e., MCI-Plymouth.
  ⟨.statement, "", .yes, .no, "Month - a calendar month. Prison Camp - a camp designated by the Commissioner pursuant to M.G.L. c. 127, §§ 83A or 83E, i.e., MCI-Plymouth.", [], (.fact "Month - a calendar month. Prison Camp - a camp designated by the Commissioner pursuant to M.G.L. c. 127, §§ 83A or 83E, i.e., MCI-Plymouth."), .nonoperative, 14847⟩,
  -- Prison Industry - a program established under M.G.L. c. 127, § 51.
  ⟨.statement, "", .yes, .no, "Prison Industry - a program established under M.G.L. c. 127, § 51.", [], (.fact "Prison Industry - a program established under M.G.L. c. 127, § 51."), .nonoperative, 14848⟩,
  -- Satisfactory Conduct - the observance of all rules and regulations governing the behavior of an inmate.
  ⟨.statement, "", .yes, .no, "Satisfactory Conduct - the observance of all rules and regulations governing the behavior of an inmate.", [], (.fact "Satisfactory Conduct - the observance of all rules and regulations governing the behavior of an inmate."), .nonoperative, 14849⟩,
  -- Satisfactory Performance - the fulfillment of all requirements, duties and responsibilities that attach to a program or activity.
  ⟨.statement, "", .yes, .no, "Satisfactory Performance - the fulfillment of all requirements, duties and responsibilities that attach to a program or activity.", [], (.fact "Satisfactory Performance - the fulfillment of all requirements, duties and responsibilities that attach to a program or activity."), .nonoperative, 14850⟩,
  -- Superintendent - the chief administrative officer of a correctional institution, a director of a contract facility or the administrator of a county correctional facility.
  ⟨.statement, "", .yes, .no, "Superintendent - the chief administrative officer of a correctional institution, a director of a contract facility or the administrator of a county correctional facility.", [], (.fact "Superintendent - the chief administrative officer of a correctional institution, a director of a contract facility or the administrator of a county correctional facility."), .nonoperative, 14851⟩,
  -- Unsatisfactory Conduct – non-observance of any rules and regulations governing the behavior of an inmate.
  ⟨.statement, "", .yes, .no, "Unsatisfactory Conduct – non-observance of any rules and regulations governing the behavior of an inmate.", [], (.fact "Unsatisfactory Conduct – non-observance of any rules and regulations governing the behavior of an inmate."), .nonoperative, 14852⟩,
  -- Vocational Training Program - a vocational program which is approved and subsequently entered into the IMS, indicating the approval.
  ⟨.statement, "", .yes, .no, "Vocational Training Program - a vocational program which is approved and subsequently entered into the IMS, indicating the approval.", [], (.fact "Vocational Training Program - a vocational program which is approved and subsequently entered into the IMS, indicating the approval."), .nonoperative, 14853⟩
]
def art763 : Article := ⟨763,"103 CMR 411.06",art763p0⟩

-- 103 CMR 411.07 https://www.mass.gov/regulations/103-CMR-41100-deduction-from-sentence-policy
def art764p0 : Array Rule := #[
  -- Each state inmate may receive a deduction from his sentence in accordance with103 CMR411.00 unless the law under which an inmate is committed specifically prohibits the awarding of deductions.
  ⟨.permission, "Each state inmate", .yes, (.fact "unless the law under which an inmate is committed specifically prohibits the awarding of deductions"), "receive a deduction from his sentence in accordance with103 CMR411.00", [], (.fact "receive a deduction from his sentence in accordance with103 CMR411.00"), .draft, 14854⟩,
  -- An inmate serving a life sentence may be granted such deductions except that such deductions shall not take effect upon the sentence computation unless the sentence is commuted or otherwise revised to a term of years.
  ⟨.permission, "An inmate serving a life sentence", .yes, (.fact "except that such deductions shall not take effect upon the sentence computation unless the sentence is commuted or otherwise revised to a term of years"), "be granted such deductions", [], (.fact "be granted such deductions"), .review, 14855⟩
]
def art764 : Article := ⟨764,"103 CMR 411.07",art764p0⟩

-- 103 CMR 411.08 https://www.mass.gov/regulations/103-CMR-41100-deduction-from-sentence-policy
def art765p0 : Array Rule := #[
  -- (1) General Standards, Categories of Programs and Activities.
  ⟨.statement, "", .yes, .no, "(1) General Standards, Categories of Programs and Activities.", [], (.fact "(1) General Standards, Categories of Programs and Activities."), .nonoperative, 14856⟩,
  -- The followingare general standards and categories of programs and activities under 103 CMR 411.00:
  ⟨.statement, "", .yes, .no, "The followingare general standards and categories of programs and activities under 103 CMR 411.00:", [], (.fact "The followingare general standards and categories of programs and activities under 103 CMR 411.00:"), .nonoperative, 14857⟩,
  -- (a) Satisfactory performance of an inmate in a work assignment approved via the institution work assignment plan as outlined in 103 DOC 450: Institution Work Assignments.
  ⟨.statement, "", .yes, .no, "(a) Satisfactory performance of an inmate in a work assignment approved via the institution work assignment plan as outlined in 103 DOC 450: Institution Work Assignments.", [], (.fact "(a) Satisfactory performance of an inmate in a work assignment approved via the institution work assignment plan as outlined in 103 DOC 450: Institution Work Assignments."), .nonoperative, 14858⟩,
  -- (b) Satisfactory performance of an inmate in an educational/vocational program.
  ⟨.statement, "", .yes, .no, "(b) Satisfactory performance of an inmate in an educational/vocational program.", [], (.fact "(b) Satisfactory performance of an inmate in an educational/vocational program."), .nonoperative, 14859⟩,
  -- Approved educational/vocational programs are listed in IMS.
  ⟨.statement, "", .yes, .no, "Approved educational/vocational programs are listed in IMS.", [], (.fact "Approved educational/vocational programs are listed in IMS."), .nonoperative, 14860⟩,
  -- (c) Satisfactory performance of an inmate in any other program or activity which has been submitted by the superintendent and approved by the Associate Commissioner of Re-entry and Reintegration.
  ⟨.statement, "", .yes, .no, "(c) Satisfactory performance of an inmate in any other program or activity which has been submitted by the superintendent and approved by the Associate Commissioner of Re-entry and Reintegration.", [], (.fact "(c) Satisfactory performance of an inmate in any other program or activity which has been submitted by the superintendent and approved by the Associate Commissioner of Re-entry and Reintegration."), .nonoperative, 14861⟩,
  -- Approved programs are listed in IMS.
  ⟨.statement, "", .yes, .no, "Approved programs are listed in IMS.", [], (.fact "Approved programs are listed in IMS."), .nonoperative, 14862⟩,
  -- (2) The Superintendent of each state correctional facility and county correctional facility or a designee shall, subject to the approval of the Commissioner or a designee, post a list of approved programs for their institution.
  ⟨.duty, "The Superintendent of each state correctional facility and county correctional facility or a designee", (.fact "subject to the approval of the Commissioner or a designee"), .no, "post a list of approved programs for their institution", [], (.fact "post a list of approved programs for their institution"), .review, 14863⟩,
  -- Except for inmates subject to the provisions of 103 CMR 411.12, an inmate may receive deductions from sentence only for participation in those approved programs and activities specifically set forth on such lists.
  ⟨.permission, "an inmate", .yes, (.fact "Except for inmates subject to the provisions of 103 CMR 411.12"), "receive deductions from sentence only for participation in those approved programs and activities specifically set forth on such lists", [], (.fact "receive deductions from sentence only for participation in those approved programs and activities specifically set forth on such lists"), .review, 14864⟩,
  -- Programs and Activities Lists, forDepartmentofCorrection facilities, shall be reviewed at least annually and may be revised and updated annually for submission to the Commissioner or a designee, for review and approval.
  ⟨.duty, "Programs and Activities Lists, forDepartmentofCorrection facilities", .yes, .no, "be reviewed at least annually and may be revised and updated annually for submission to the Commissioner or a designee, for review and approval", [], (.fact "be reviewed at least annually and may be revised and updated annually for submission to the Commissioner or a designee, for review and approval"), .review, 14865⟩,
  -- (3) No state inmate confined in a state or county facility shall receive any deductions from sentence unless the inmate has participated satisfactorily.
  ⟨.ban, "state inmate confined in a state or county facility", .yes, (.fact "unless the inmate has participated satisfactorily"), "receive any deductions from sentence", [], (.fact "receive any deductions from sentence"), .draft, 14866⟩
]
def art765 : Article := ⟨765,"103 CMR 411.08",art765p0⟩

-- 103 CMR 411.09 https://www.mass.gov/regulations/103-CMR-41100-deduction-from-sentence-policy
def art766p0 : Array Rule := #[
  -- (1) M.G.L. c.127, §129D (Earned Good Time).
  ⟨.statement, "", .yes, .no, "(1) M.G.L. c.127, §129D (Earned Good Time).", [], (.fact "(1) M.G.L. c.127, §129D (Earned Good Time)."), .nonoperative, 14867⟩,
  -- (a) An inmate may receive a maximum of 7.5 days a month deduction from sentence for his/her satisfactoryperformance in an approved employment, educational or vocational training program or activity.
  ⟨.permission, "An inmate", .yes, .no, "receive a maximum of 7.5 days a month deduction from sentence for his/her satisfactoryperformance in an approved employment, educational or vocational training program or activity", [], (.fact "receive a maximum of 7.5 days a month deduction from sentence for his/her satisfactoryperformance in an approved employment, educational or vocational training program or activity"), .review, 14868⟩,
  -- (Note: To earn credit for a month’s participation, inmates should normally be participating for 15 continuous days or more in a calendar month.) Such deductions shall be granted in the following manner: 1.
  ⟨.duty, "(Note: To earn credit for a month’s participation, inmates should normally be participating for 15 continuous days or more in a calendar month.) Such deductions", .yes, .no, "be granted in the following manner: 1", [], (.fact "be granted in the following manner: 1"), .review, 14869⟩,
  -- Employment Programs. Deductions totaling not more than 2½ days a month may be granted to an inmate who is involved in one or more work program(s).
  ⟨.permission, "Employment Programs. Deductions totaling not more than 2½ days a month", .yes, .no, "be granted to an inmate who is involved in one or more work program(s)", [], (.fact "be granted to an inmate who is involved in one or more work program(s)"), .review, 14870⟩,
  -- 2. Education and Vocation Training Programs.
  ⟨.statement, "", .yes, .no, "2. Education and Vocation Training Programs.", [], (.fact "2. Education and Vocation Training Programs."), .nonoperative, 14871⟩,
  -- Deductions totaling not more than 2½ days a month may be granted to an inmate who is involved in one or more educational/vocational training program(s).
  ⟨.permission, "Deductions totaling not more than 2½ days a month", .yes, .no, "be granted to an inmate who is involved in one or more educational/vocational training program(s)", [], (.fact "be granted to an inmate who is involved in one or more educational/vocational training program(s)"), .review, 14872⟩,
  -- 3. Activities. Deductions totaling not more than 2½ days a month may be granted to an inmate who is involved in one or more approved activities.
  ⟨.permission, "3. Activities. Deductions totaling not more than 2½ days a month", .yes, .no, "be granted to an inmate who is involved in one or more approved activities", [], (.fact "be granted to an inmate who is involved in one or more approved activities"), .review, 14873⟩,
  -- (b) Any deductions from sentence earned pursuant to M.G.L. c.127, § 129D, once granted, cannot be forfeited for disciplinary infractions.
  ⟨.ban, "Any deductions from sentence earned pursuant to M.G.L. c.127, § 129D, once granted", .yes, .no, "be forfeited for disciplinary infractions", [], (.fact "be forfeited for disciplinary infractions"), .review, 14874⟩,
  -- (2) M.G.L. c.127, §129C (Camp Time).
  ⟨.statement, "", .yes, .no, "(2) M.G.L. c.127, §129C (Camp Time).", [], (.fact "(2) M.G.L. c.127, §129C (Camp Time)."), .nonoperative, 14875⟩,
  -- (a) For the satisfactory conduct of an inmate confined in a prison camp, the Commissioner or designee maygrant a deduction from sentence of not more than 2½ days for each 30 day period spent in confinement in a prison camp.
  ⟨.statement, "", .yes, .no, "(a) For the satisfactory conduct of an inmate confined in a prison camp, the Commissioner or designee maygrant a deduction from sentence of not more than 2½ days for each 30 day period spent in confinement in a prison camp.", [], (.fact "(a) For the satisfactory conduct of an inmate confined in a prison camp, the Commissioner or designee maygrant a deduction from sentence of not more than 2½ days for each 30 day period spent in confinement in a prison camp."), .nonoperative, 14876⟩,
  -- (b) Any deductions from sentence granted pursuant to M.G.L. c. 127, § 129C once granted, cannot be forfeited for disciplinary infractions or escape from a prison camp.
  ⟨.ban, "Any deductions from sentence granted pursuant to M.G.L. c. 127, § 129C once granted", .yes, .no, "be forfeited for disciplinary infractions or escape from a prison camp", [], (.fact "be forfeited for disciplinary infractions or escape from a prison camp"), .review, 14877⟩
]
def art766 : Article := ⟨766,"103 CMR 411.09",art766p0⟩

-- 103 CMR 411.10 https://www.mass.gov/regulations/103-CMR-41100-deduction-from-sentence-policy
def art767p0 : Array Rule := #[
  -- Earned good time will be updated onallstate inmates and state inmates housed in county facilities in accordance with the schedule outlined in 103 CMR 411.00.
  ⟨.procedure, "Earned good time", .yes, .no, "be updated onallstate inmates and state inmates housed in county facilities in accordance with the schedule outlined in 103 CMR 411.00", [], (.fact "be updated onallstate inmates and state inmates housed in county facilities in accordance with the schedule outlined in 103 CMR 411.00"), .review, 14878⟩,
  -- At sites where IMS has been fully implemented, an inmate is enrolled in programs through the Programs Enrollment screen or in work through the Review and Assign Inmate screen.
  ⟨.statement, "", .yes, .no, "At sites where IMS has been fully implemented, an inmate is enrolled in programs through the Programs Enrollment screen or in work through the Review and Assign Inmate screen.", [], (.fact "At sites where IMS has been fully implemented, an inmate is enrolled in programs through the Programs Enrollment screen or in work through the Review and Assign Inmate screen."), .nonoperative, 14879⟩,
  -- Program facilitators and work supervisors must enter attendance at the completion of each program or work session.
  ⟨.duty, "Program facilitators and work supervisors", .yes, .no, "enter attendance at the completion of each program or work session", [], (.fact "enter attendance at the completion of each program or work session"), .review, 14880⟩,
  -- Performance is rated and entered into IMS monthly by the program facilitators and work supervisors through the Performance Rating screen.
  ⟨.statement, "", .yes, .no, "Performance is rated and entered into IMS monthly by the program facilitators and work supervisors through the Performance Rating screen.", [], (.fact "Performance is rated and entered into IMS monthly by the program facilitators and work supervisors through the Performance Rating screen."), .nonoperative, 14881⟩,
  -- Program supervisors, Industries Supervisors, and the work assignment officer must complete the credit approval screen for the prior month by the 6th of the month.
  ⟨.duty, "Program supervisors, Industries Supervisors, and the work assignment officer", .yes, .no, "complete the credit approval screen for the prior month by the 6th of the month", [], (.fact "complete the credit approval screen for the prior month by the 6th of the month"), .draft, 14882⟩,
  -- Additionally, for applicable programs, program supervisors shall complete the Good Time for Program Completion screen after the program facilitator has entered the inmate in the Program Discharge screen as successfully completing the program.
  ⟨.duty, "Additionally, for applicable programs, program supervisors", .yes, .no, "complete the Good Time for Program Completion screen after the program facilitator has entered the inmate in the Program Discharge screen as successfully completing the program", [], (.fact "complete the Good Time for Program Completion screen after the program facilitator has entered the inmate in the Program Discharge screen as successfully completing the program"), .draft, 14883⟩,
  -- For any earned good time awarded in error, deletion requests shall be forwarded to Technology Services through the Director of Treatment for Programs/Education and Work Assignments.
  ⟨.duty, "For any earned good time awarded in error, deletion requests", .yes, .no, "be forwarded to Technology Services through the Director of Treatment for Programs/Education and Work Assignments", [], (.fact "be forwarded to Technology Services through the Director of Treatment for Programs/Education and Work Assignments"), .review, 14884⟩,
  -- For sites where IMS has not been fully implemented, the following procedures shall be followed:
  ⟨.duty, "For sites the following procedures", (.fact "where IMS has not been fully implemented"), .no, "be followed", [], (.fact "be followed"), .review, 14885⟩,
  -- (1) Supervisors of programs, industrial instructors, or other personnel involved in supervising an inmate in an approved program or activity shall, at the end of each month, prepare a monthly program roster, listing all inmates who participated in thatprogramor activity for that month, rating performance as either satisfactory, unsatisfactory or incomplete.
  ⟨.duty, "Supervisors of programs, industrial instructors, or other personnel involved in supervising an inmate in an approved program or activity", .yes, .no, "at the end of each month, prepare a monthly program roster, listing all inmates who participated in thatprogramor activity for that month, rating performance as either satisfactory, unsatisfactory or incomplete", [], (.fact "at the end of each month, prepare a monthly program roster, listing all inmates who participated in thatprogramor activity for that month, rating performance as either satisfactory, unsatisfactory or incomplete"), .review, 14886⟩,
  -- Program rosters must be submitted to the institutional record supervisor by the 15th day of the following month and entered into the Earned Good Time Screen and authorized by the end of that month.
  ⟨.duty, "Program rosters", .yes, .no, "be submitted to the institutional record supervisor by the 15th day of the following month and entered into the Earned Good Time Screen and authorized by the end of that month", [], (.fact "be submitted to the institutional record supervisor by the 15th day of the following month and entered into the Earned Good Time Screen and authorized by the end of that month"), .review, 14887⟩,
  -- For earned time prior to December 1990, reference the Deduction From Sentence Master Card.
  ⟨.statement, "", .yes, .no, "For earned time prior to December 1990, reference the Deduction From Sentence Master Card.", [], (.fact "For earned time prior to December 1990, reference the Deduction From Sentence Master Card."), .nonoperative, 14888⟩,
  -- (2) The institutional records supervisor or designated staff shall provide an accurate Deductionfrom Sentence report for each inmate at least annually.
  ⟨.duty, "The institutional records supervisor or designated staff", .yes, .no, "provide an accurate Deductionfrom Sentence report for each inmate at least annually", [], (.fact "provide an accurate Deductionfrom Sentence report for each inmate at least annually"), .draft, 14889⟩,
  -- This information may be provided at more frequent intervals at the discretion of the superintendent or his/her designee.
  ⟨.permission, "This information", .yes, .no, "be provided at more frequent intervals at the discretion of the superintendent or his/her designee", [], (.fact "be provided at more frequent intervals at the discretion of the superintendent or his/her designee"), .review, 14890⟩,
  -- Each time an inmate is given an updated Deduction from Sentence report, or other accurate date computation printout, it shall be documented in the Deduction from Sentence tracking Log screen.
  ⟨.duty, "Each time an inmate is given an updated Deduction from Sentence report, or other accurate date computation printout, it", .yes, .no, "be documented in the Deduction from Sentence tracking Log screen", [], (.fact "be documented in the Deduction from Sentence tracking Log screen"), .review, 14891⟩,
  -- (3) Whenever an inmate transfers to a county correctional facility, an earned time report must be issued, accompany the transfer and will list all outstanding deductions for programs and activities in which the inmate has participated satisfactorily.
  ⟨.duty, "an earned time report", (.fact "Whenever an inmate transfers to a county correctional facility"), .no, "be issued, accompany the transfer and will list all outstanding deductions for programs and activities in which the inmate has participated satisfactorily", [], (.fact "be issued, accompany the transfer and will list all outstanding deductions for programs and activities in which the inmate has participated satisfactorily"), .review, 14892⟩,
  -- (4) Subsequent earned time awarded to state inmates in county facilities shall be awarded in accordancewith 103 CMR 411.00, submitted to the county, interstate and federal manager intheform of an approved roster and entered into the computer system.
  ⟨.duty, "Subsequent earned time awarded to state inmates in county facilities", .yes, .no, "be awarded in accordancewith 103 CMR 411.00, submitted to the county, interstate and federal manager intheform of an approved roster and entered into the computer system", [], (.fact "be awarded in accordancewith 103 CMR 411.00, submitted to the county, interstate and federal manager intheform of an approved roster and entered into the computer system"), .review, 14893⟩,
  -- On at least an annual basis the county facility will be issued a computerized Deduction from Sentence report for each inmate.
  ⟨.procedure, "On at least an annual basis the county facility", .yes, .no, "a computerized Deduction from Sentence report for each inmate", [], (.fact "a computerized Deduction from Sentence report for each inmate"), .review, 14894⟩,
  -- Each time an inmate is given an updated Deduction from Sentence report, or other accurate date computation printout, it shall be documented in the Deduction from Sentence Tracking Log screen.
  ⟨.duty, "Each time an inmate is given an updated Deduction from Sentence report, or other accurate date computation printout, it", .yes, .no, "be documented in the Deduction from Sentence Tracking Log screen", [], (.fact "be documented in the Deduction from Sentence Tracking Log screen"), .review, 14895⟩,
  -- (5) The institutional records supervisor or designee, shall at least 60 days prior to the projected discharge date of the inmate submit to the superintendent or a designee a projected discharge date which includes deductions for programs and activities in which the inmate participated satisfactorily while confined.
  ⟨.duty, "The institutional records supervisor or designee", .yes, .no, "at least 60 days prior to the projected discharge date of the inmate submit to the superintendent or a designee a projected discharge date which includes deductions for programs and activities in which the inmate participated satisfactorily while confined", [⟨"at least 60 days",.ge,60,1,"day"⟩], (.fact "at least 60 days prior to the projected discharge date of the inmate submit to the superintendent or a designee a projected discharge date which includes deductions for programs and activities in which the inmate participated satisfactorily while confined"), .review, 14896⟩,
  -- For purposes of 103 CMR 411.00 the projected discharge date shall be computed by determining either the maximum date of discharge with adjustments for M.G.L. c. 127, § 129C (camp time) and § 129D (earned) deductions or the good conduct discharge date with adjustments for M.G.L. c. 127, § 129(statutorygoodtime),c.127, § 129C (camp time), § 129D (earned) deductions, and forfeitures under M.G.L. c. 127, § 129.
  ⟨.duty, "For purposes of 103 CMR 411.00 the projected discharge date", .yes, .no, "be computed by determining either the maximum date of discharge with adjustments for M.G.L. c. 127, § 129C (camp time) and § 129D (earned) deductions or the good conduct discharge date with adjustments for M.G.L. c. 127, § 129(statutorygoodtime),c.127, § 129C (camp time), § 129D (earned) deductions, and forfeitures under M.G.L. c. 127, § 129", [], (.fact "be computed by determining either the maximum date of discharge with adjustments for M.G.L. c. 127, § 129C (camp time) and § 129D (earned) deductions or the good conduct discharge date with adjustments for M.G.L. c. 127, § 129(statutorygoodtime),c.127, § 129C (camp time), § 129D (earned) deductions, and forfeitures under M.G.L. c. 127, § 129"), .review, 14897⟩,
  -- (6) An inmate may earn good time for the final month of incarceration not to reduce the final discharge date below the 15th day of the month of discharge, presuming that the inmate will continue satisfactory participation in present activities and programs.
  ⟨.permission, "An inmate", .yes, .no, "earn good time for the final month of incarceration not to reduce the final discharge date below the 15th day of the month of discharge, presuming that the inmate will continue satisfactory participation in present activities and programs", [], (.fact "earn good time for the final month of incarceration not to reduce the final discharge date below the 15th day of the month of discharge, presuming that the inmate will continue satisfactory participation in present activities and programs"), .review, 14898⟩,
  -- Although processed, thesecreditswill only be applied to the inmate's sentence upon confirmation of satisfactory participation in the activity or program.
  ⟨.statement, "", .yes, .no, "Although processed, thesecreditswill only be applied to the inmate's sentence upon confirmation of satisfactory participation in the activity or program.", [], (.fact "Although processed, thesecreditswill only be applied to the inmate's sentence upon confirmation of satisfactory participation in the activity or program."), .nonoperative, 14899⟩,
  -- These credits shallbe noted in the Process Order screen - Discharge Information tab inthe “other” field.
  ⟨.statement, "", .yes, .no, "These credits shallbe noted in the Process Order screen - Discharge Information tab inthe “other” field.", [], (.fact "These credits shallbe noted in the Process Order screen - Discharge Information tab inthe “other” field."), .nonoperative, 14900⟩,
  -- This should be considered the inmate’s projected discharge date in the Preliminary List Query screen.
  ⟨.procedure, "This", .yes, .no, "be considered the inmate’s projected discharge date in the Preliminary List Query screen", [], (.fact "be considered the inmate’s projected discharge date in the Preliminary List Query screen"), .review, 14901⟩
]
def art767p1 : Array Rule := #[
  -- (7) In the event that an inmate challenges any deductions from sentence as recorded on the Deduction from Sentence or other date computation report the inmate may submit a written request for reconsideration.
  ⟨.permission, "", (.fact "In the event that an inmate challenges any deductions from sentence as recorded on the Deduction from Sentence or other date computation report the inmate"), .no, "submit a written request for reconsideration", [], (.fact "submit a written request for reconsideration"), .review, 14902⟩,
  -- The request for reconsideration must be submitted within ten business days from the date or receipt of the Deduction from Sentence or other date computation report.
  ⟨.duty, "The request for reconsideration", .yes, .no, "be submitted within ten business days from the date or receipt of the Deduction from Sentence or other date computation report", [⟨"within ten business days",.le,10,1,"business day"⟩], (.fact "be submitted within ten business days from the date or receipt of the Deduction from Sentence or other date computation report"), .review, 14903⟩,
  -- Any request for reconsideration must be submitted to the records supervisor at the institution where the earned time is claimed to have been earned.
  ⟨.duty, "Any request for reconsideration", (.fact "where the earned time is claimed to have been earned"), .no, "be submitted to the records supervisor at the institution", [], (.fact "be submitted to the records supervisor at the institution"), .review, 14904⟩,
  -- (8) Notwithstanding the fact that an inmate serving a life sentence shall not be granted deductions from his sentence unless the sentence is commuted or otherwise revised to a term of years, 103 CMR 411.10(1) through 411.10 (7) shall apply.
  ⟨.ban, "", (.fact "Notwithstanding the fact that an inmate serving a life sentence"), (.fact "unless the sentence is commuted or otherwise revised to a term of years, 103 CMR 411.10(1) through 411.10 (7) shall apply"), "be granted deductions from his sentence", [], (.fact "be granted deductions from his sentence"), .review, 14905⟩,
  -- Any deductions granted shall be kept in the inmate’s file and may only be credited if such sentence is commuted or otherwise revised to a term of years.
  ⟨.duty, "Any deductions granted", (.fact "if such sentence is commuted or otherwise revised to a term of years"), .no, "be kept in the inmate’s file and may only be credited", [], (.fact "be kept in the inmate’s file and may only be credited"), .review, 14906⟩
]
def art767 : Article := ⟨767,"103 CMR 411.10",(art767p0 ++ art767p1)⟩

-- 103 CMR 411.11 https://www.mass.gov/regulations/103-CMR-41100-deduction-from-sentence-policy
def art768p0 : Array Rule := #[
  -- (1) Deductions fromsentence granted under 103 CMR 411.00 shall reduce the maximum sentence of the inmate and where the inmate is also serving a minimum sentence, such minimum sentence, unless prohibited by Massachusetts General Laws.
  ⟨.duty, "Deductions fromsentence granted under 103 CMR 411.00", (.fact "where the inmate is also serving a minimum sentence, such minimum sentence, unless prohibited by Massachusetts General Laws"), .no, "reduce the maximum sentence of the inmate and", [], (.fact "reduce the maximum sentence of the inmate and"), .review, 14907⟩,
  -- (2) Deductions from sentence under M.G.L. c. 127, §§ 129C and 129D, once earned, shall not be forfeited.
  ⟨.ban, "Deductions from sentence under M.G.L. c. 127, §§ 129C and 129D, once earned", .yes, .no, "be forfeited", [], (.fact "be forfeited"), .review, 14908⟩
]
def art768 : Article := ⟨768,"103 CMR 411.11",art768p0⟩

-- 103 CMR 411.12 https://www.mass.gov/regulations/103-CMR-41100-deduction-from-sentence-policy
def art769p0 : Array Rule := #[
  -- An inmate of a state correctional facilitywho hasbeen transferred to a correctional facility operated bythe federalgovernment or another state may be granted deductions from sentence as listed below:
  ⟨.permission, "An inmate of a state correctional facilitywho hasbeen transferred to a correctional facility operated bythe federalgovernment or another state", .yes, .no, "be granted deductions from sentence as listed below", [], (.fact "be granted deductions from sentence as listed below"), .review, 14909⟩,
  -- (1) Inmates may receive deductions for work, education, or vocation programs provided that participation is documented by the receiving state on a progress report.
  ⟨.permission, "Inmates", (.fact "provided that participation is documented by the receiving state on a progress report"), .no, "receive deductions for work, education, or vocation programs", [], (.fact "receive deductions for work, education, or vocation programs"), .review, 14910⟩,
  -- (2) Inmates may receive deductions for programs in the receiving state only if the program is staff monitored, staff coordinated, and attendance is taken.
  ⟨.permission, "Inmates", (.fact "only if the program is staff monitored, staff coordinated, and attendance is taken"), .no, "receive deductions for programs in the receiving state", [], (.fact "receive deductions for programs in the receiving state"), .review, 14911⟩,
  -- Further, the program cannot be predominately social in nature and the program should be assessed as to its service to inmates or the community.
  ⟨.ban, "Further, the program", .yes, .no, "be predominately social in nature and the program should be assessed as to its service to inmates or the community", [], (.fact "be predominately social in nature and the program should be assessed as to its service to inmates or the community"), .review, 14912⟩,
  -- (3) The responsible staff person shall request that the administrator of the other correctional facility operated by the federal government or another state recommend, where such administrator deems appropriate, that a deduction from sentence be granted via progress report.
  ⟨.duty, "The responsible staff person", (.fact "where such administrator deems appropriate, that a deduction from sentence be granted via progress report"), .no, "request that the administrator of the other correctional facility operated by the federal government or another state recommend", [], (.fact "request that the administrator of the other correctional facility operated by the federal government or another state recommend"), .review, 14913⟩,
  -- A written program summary may be required prior to awarding deductions from sentence.
  ⟨.permission, "A written program summary", .yes, .no, "be required prior to awarding deductions from sentence", [], (.fact "be required prior to awarding deductions from sentence"), .review, 14914⟩,
  -- (4) The responsible staff person shall record the number of sentence deductions of the inmate into the IMS.
  ⟨.duty, "The responsible staff person", .yes, .no, "record the number of sentence deductions of the inmate into the IMS", [], (.fact "record the number of sentence deductions of the inmate into the IMS"), .draft, 14915⟩,
  -- (Note: County, Federal and Interstate Unit is responsible for inmates transferred via the Federal Agreement, New England, or Interstate Corrections Agreement;
  ⟨.statement, "", .yes, .no, "(Note: County, Federal and Interstate Unit is responsible for inmates transferred via the Federal Agreement, New England, or Interstate Corrections Agreement;", [], (.fact "(Note: County, Federal and Interstate Unit is responsible for inmates transferred via the Federal Agreement, New England, or Interstate Corrections Agreement;"), .nonoperative, 14916⟩,
  -- the sending site is responsible for inmatestransferred via Interstate Agreement on Detainers;
  ⟨.statement, "", .yes, .no, "the sending site is responsible for inmatestransferred via Interstate Agreement on Detainers;", [], (.fact "the sending site is responsible for inmatestransferred via Interstate Agreement on Detainers;"), .nonoperative, 14917⟩,
  -- the committingsite isresponsible forinmates serving concurrent Massachusetts sentences.)
  ⟨.statement, "", .yes, .no, "the committingsite isresponsible forinmates serving concurrent Massachusetts sentences.)", [], (.fact "the committingsite isresponsible forinmates serving concurrent Massachusetts sentences.)"), .nonoperative, 14918⟩
]
def art769 : Article := ⟨769,"103 CMR 411.12",art769p0⟩

-- 103 CMR 411.13 https://www.mass.gov/regulations/103-CMR-41100-deduction-from-sentence-policy
def art770p0 : Array Rule := #[
  -- Whenever in the opinion of the Commissioner, Deputy Commissioner, or the Superintendent of a state correctional institution, an emergency exists which requires suspension of all or part of 103 CMR 411.00, the suspension may be authorized, provided that anysuch suspension over 48 hours must be authorized by the Commissioner.
  ⟨.permission, "Deputy Commissioner, or the Superintendent of a state correctional institution, an emergency exists", (.both (.fact "Whenever in the opinion of the Commissioner") (.both (.fact "provided that anysuch suspension over 48 hours must be authorized by the Commissioner") (.fact "which requires suspension of all or part of 103 CMR 411.00, the suspension"))), .no, "be authorized", [], (.fact "be authorized"), .review, 14919⟩
]
def art770 : Article := ⟨770,"103 CMR 411.13",art770p0⟩

-- 103 CMR 411.14 https://www.mass.gov/regulations/103-CMR-41100-deduction-from-sentence-policy
def art771p0 : Array Rule := #[
  -- (1) The Commissioner shall be responsible for implementing and monitoring 103 CMR 411.00 throughout the Department.
  ⟨.duty, "The Commissioner", .yes, .no, "be responsible for implementing and monitoring 103 CMR 411.00 throughout the Department", [], (.fact "be responsible for implementing and monitoring 103 CMR 411.00 throughout the Department"), .review, 14920⟩,
  -- (2) Each superintendent or designee shall be responsible for the implementation of 103 CMR 411.00 and for the development of any and all necessary and appropriate institutional policies and procedures.
  ⟨.duty, "Each superintendent or designee", .yes, .no, "be responsible for the implementation of 103 CMR 411.00 and for the development of any and all necessary and appropriate institutional policies and procedures", [], (.fact "be responsible for the implementation of 103 CMR 411.00 and for the development of any and all necessary and appropriate institutional policies and procedures"), .review, 14921⟩
]
def art771 : Article := ⟨771,"103 CMR 411.14",art771p0⟩

-- 103 CMR 411.15 https://www.mass.gov/regulations/103-CMR-41100-deduction-from-sentence-policy
def art772p0 : Array Rule := #[
  -- 103 CMR 411.00 shall be reviewed at least annually by the Commissioner or a designee.
  ⟨.duty, "103 CMR 411.00", .yes, .no, "be reviewed at least annually by the Commissioner or a designee", [], (.fact "be reviewed at least annually by the Commissioner or a designee"), .review, 14922⟩,
  -- The party or parties conducting the review shall develop a memorandum to the Commissioner with a copy to the Central Policy File indicating that the review has been completed.
  ⟨.duty, "The party or parties conducting the review", .yes, .no, "develop a memorandum to the Commissioner with a copy to the Central Policy File indicating that the review has been completed", [], (.fact "develop a memorandum to the Commissioner with a copy to the Central Policy File indicating that the review has been completed"), .draft, 14923⟩,
  -- Recommendations for revisions, additions or deletions shall be included.
  ⟨.duty, "Recommendations for revisions, additions or deletions", .yes, .no, "be included", [], (.fact "be included"), .review, 14924⟩
]
def art772 : Article := ⟨772,"103 CMR 411.15",art772p0⟩

-- 103 CMR 411.16 https://www.mass.gov/regulations/103-CMR-41100-deduction-from-sentence-policy
def art773p0 : Array Rule := #[
  -- If any article, section, subsection, sentence, clause or phraseof103 CMR 411.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner, or otherwise inoperative, such decision shall not affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 411.00.
  ⟨.ban, "section, subsection, sentence, clause or phraseof103 CMR 411.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner, or otherwise inoperative, such decision", (.fact "If any article"), .no, "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 411.00", [], (.fact "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 411.00"), .review, 14925⟩,
  -- REGULATORY AUTHORITY 103 CMR 411.00: M.G.L. c.127, §§ 129, 129C and 129D and c. 124, §§ l(j) and (q).
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 411.00: M.G.L. c.127, §§ 129, 129C and 129D and c. 124, §§ l(j) and (q).", [], (.fact "REGULATORY AUTHORITY 103 CMR 411.00: M.G.L. c.127, §§ 129, 129C and 129D and c. 124, §§ l(j) and (q)."), .nonoperative, 14926⟩,
  -- (PAGES 97 THROUGH 104 ARE RESERVED FOR FUTURE USE.)
  ⟨.statement, "", .yes, .no, "(PAGES 97 THROUGH 104 ARE RESERVED FOR FUTURE USE.)", [], (.fact "(PAGES 97 THROUGH 104 ARE RESERVED FOR FUTURE USE.)"), .nonoperative, 14927⟩
]
def art773 : Article := ⟨773,"103 CMR 411.16",art773p0⟩

-- 103 CMR 420.01 https://www.mass.gov/regulations/103-CMR-42000-classification
def art774p0 : Array Rule := #[
  -- The purpose of 103 CMR 420.00 is to establish rules and procedures which govern the Department of Correction (DOC or Department) inmate classification system.
  ⟨.purpose, "The", .yes, .no, "103 CMR 420.00 is to establish rules and procedures which govern the Department of Correction (DOC or Department) inmate classification system", [], (.fact "103 CMR 420.00 is to establish rules and procedures which govern the Department of Correction (DOC or Department) inmate classification system"), .review, 14928⟩,
  -- 103 CMR 420.00 is not intended to confer any procedural or substantive rights or any private cause of action not otherwise granted by state or federal law.
  ⟨.statement, "", .yes, .no, "103 CMR 420.00 is not intended to confer any procedural or substantive rights or any private cause of action not otherwise granted by state or federal law.", [], (.fact "103 CMR 420.00 is not intended to confer any procedural or substantive rights or any private cause of action not otherwise granted by state or federal law."), .nonoperative, 14929⟩
]
def art774 : Article := ⟨774,"103 CMR 420.01",art774p0⟩

-- 103 CMR 420.02 https://www.mass.gov/regulations/103-CMR-42000-classification
def art775p0 : Array Rule := #[
  -- 103 CMR 420.00 cancels all previous DOC policy statements, bulletins, directives, orders, notices, rules or regulations regarding inmate classification.
  ⟨.repeal, "103 CMR 420.00", .yes, .no, "all previous DOC policy statements, bulletins, directives, orders, notices, rules or regulations regarding inmate classification", [], (.fact "all previous DOC policy statements, bulletins, directives, orders, notices, rules or regulations regarding inmate classification"), .review, 14930⟩
]
def art775 : Article := ⟨775,"103 CMR 420.02",art775p0⟩

-- 103 CMR 420.03 https://www.mass.gov/regulations/103-CMR-42000-classification
def art776p0 : Array Rule := #[
  -- 103 CMR 420.00 is applicable to all DOC employees and to all criminally sentenced inmates housed within the Massachusetts DOC unless/or otherwise noted.
  ⟨.scope, "103 CMR 420.00", .yes, (.fact "unless/or otherwise noted"), "to all DOC employees and to all criminally sentenced inmates housed within the Massachusetts DOC", [], (.fact "to all DOC employees and to all criminally sentenced inmates housed within the Massachusetts DOC"), .review, 14931⟩
]
def art776 : Article := ⟨776,"103 CMR 420.03",art776p0⟩

-- 103 CMR 420.04 https://www.mass.gov/regulations/103-CMR-42000-classification
def art777p0 : Array Rule := #[
  -- 103 CMR 420.00 shall be maintained within the Central Policy File of the DOC and will be accessible to all DOC employees.
  ⟨.duty, "103 CMR 420.00", .yes, .no, "be maintained within the Central Policy File of the DOC and will be accessible to all DOC employees", [], (.fact "be maintained within the Central Policy File of the DOC and will be accessible to all DOC employees"), .review, 14932⟩,
  -- A copy of 103 CMR 420.00 shall also be maintained in each Superintendent’s Central Policy File and at each inmate library.
  ⟨.duty, "A copy of 103 CMR 420.00", .yes, .no, "also be maintained in each Superintendent’s Central Policy File and at each inmate library", [], (.fact "also be maintained in each Superintendent’s Central Policy File and at each inmate library"), .review, 14933⟩,
  -- Internet access for 103 CMR 420.00 can be obtained at: http://www.mass.gov/eopps/law-enforce-and-cj/prisons/doc-policies.
  ⟨.statement, "", .yes, .no, "Internet access for 103 CMR 420.00 can be obtained at: http://www.mass.gov/eopps/law-enforce-and-cj/prisons/doc-policies.", [], (.fact "Internet access for 103 CMR 420.00 can be obtained at: http://www.mass.gov/eopps/law-enforce-and-cj/prisons/doc-policies."), .nonoperative, 14934⟩
]
def art777 : Article := ⟨777,"103 CMR 420.04",art777p0⟩

-- 103 CMR 420.05 https://www.mass.gov/regulations/103-CMR-42000-classification
def art778p0 : Array Rule := #[
  -- Assistant Deputy Commissioner of Reentry.
  ⟨.statement, "", .yes, .no, "Assistant Deputy Commissioner of Reentry.", [], (.fact "Assistant Deputy Commissioner of Reentry."), .nonoperative, 14935⟩,
  -- A senior level manager who reports to the Deputy Commissioner of Reentry, and is responsible for ensuring policy compliance and standardization of procedures in such areas as classification, date computation, victim services, inmate records, inmate programs and reentry, and inmate training and education.
  ⟨.statement, "", .yes, .no, "A senior level manager who reports to the Deputy Commissioner of Reentry, and is responsible for ensuring policy compliance and standardization of procedures in such areas as classification, date computation, victim services, inmate records, inmate programs and reentry, and inmate training and education.", [], (.fact "A senior level manager who reports to the Deputy Commissioner of Reentry, and is responsible for ensuring policy compliance and standardization of procedures in such areas as classification, date computation, victim services, inmate records, inmate programs and reentry, and inmate training and education."), .nonoperative, 14936⟩,
  -- Business Day. Any day except Saturday, Sunday, or a Massachusetts legal holiday.
  ⟨.definition, "Business Day", .yes, (.fact "except Saturday, Sunday, or a Massachusetts legal holiday"), "Any day", [], (.fact "Any day"), .review, 14937⟩,
  -- CJIS/LEAPS. Nation-wide computer details of any outstanding warrant entered by the agency holding the warrant.
  ⟨.statement, "", .yes, .no, "CJIS/LEAPS. Nation-wide computer details of any outstanding warrant entered by the agency holding the warrant.", [], (.fact "CJIS/LEAPS. Nation-wide computer details of any outstanding warrant entered by the agency holding the warrant."), .nonoperative, 14938⟩,
  -- Classification Board. A committee of three DOC employees which makes recommendations concerning an inmate’s custody level and program participation.
  ⟨.definition, "Classification Board", .yes, .no, "A committee of three DOC employees which makes recommendations concerning an inmate’s custody level and program participation", [], (.fact "A committee of three DOC employees which makes recommendations concerning an inmate’s custody level and program participation"), .review, 14939⟩,
  -- Commissioner. The chief executive officer of the DOC.
  ⟨.definition, "Commissioner", .yes, .no, "The chief executive officer of the DOC", [], (.fact "The chief executive officer of the DOC"), .review, 14940⟩,
  -- (MA REG. # 1353, Dated 12-1-17) Commissioner’s Designee.
  ⟨.statement, "", .yes, .no, "(MA REG. # 1353, Dated 12-1-17) Commissioner’s Designee.", [], (.fact "(MA REG. # 1353, Dated 12-1-17) Commissioner’s Designee."), .nonoperative, 14941⟩,
  -- A DOC manager who is authorized by the Commissioner to review classification board recommendations and to render final decisions for the Commissioner as the Commissioner’s designee.
  ⟨.statement, "", .yes, .no, "A DOC manager who is authorized by the Commissioner to review classification board recommendations and to render final decisions for the Commissioner as the Commissioner’s designee.", [], (.fact "A DOC manager who is authorized by the Commissioner to review classification board recommendations and to render final decisions for the Commissioner as the Commissioner’s designee."), .nonoperative, 14942⟩,
  -- Correctional Program Officer (CPO).
  ⟨.statement, "", .yes, .no, "Correctional Program Officer (CPO).", [], (.fact "Correctional Program Officer (CPO)."), .nonoperative, 14943⟩,
  -- The staff person at an institution who, when assigned classification duties, collects information obtained through inmate interviews and available casework records, and who prepares a summary of this information for classification.
  ⟨.statement, "", .yes, .no, "The staff person at an institution who, when assigned classification duties, collects information obtained through inmate interviews and available casework records, and who prepares a summary of this information for classification.", [], (.fact "The staff person at an institution who, when assigned classification duties, collects information obtained through inmate interviews and available casework records, and who prepares a summary of this information for classification."), .nonoperative, 14944⟩,
  -- A CPO is also responsible for monitoring an inmate’s participation and compliance with a personalized program plan or program recommendations and facilitates reentry preparation.
  ⟨.statement, "", .yes, .no, "A CPO is also responsible for monitoring an inmate’s participation and compliance with a personalized program plan or program recommendations and facilitates reentry preparation.", [], (.fact "A CPO is also responsible for monitoring an inmate’s participation and compliance with a personalized program plan or program recommendations and facilitates reentry preparation."), .nonoperative, 14945⟩,
  -- Custody Level. The level of risk posed by an inmate to the safety and security of the institution and the public as determined by the Objective Classification Score and any applicable restriction(s) or override(s).
  ⟨.definition, "Custody Level", .yes, .no, "The level of risk posed by an inmate to the safety and security of the institution and the public as determined by the Objective Classification Score and any applicable restriction(s) or override(s)", [], (.fact "The level of risk posed by an inmate to the safety and security of the institution and the public as determined by the Objective Classification Score and any applicable restriction(s) or override(s)"), .review, 14946⟩,
  -- Departmental Disciplinary Unit (DDU).
  ⟨.statement, "", .yes, .no, "Departmental Disciplinary Unit (DDU).", [], (.fact "Departmental Disciplinary Unit (DDU)."), .nonoperative, 14947⟩,
  -- A restricted area or areas designated by the Commissioner to which an inmate has been sentenced by a special hearing officer.
  ⟨.statement, "", .yes, .no, "A restricted area or areas designated by the Commissioner to which an inmate has been sentenced by a special hearing officer.", [], (.fact "A restricted area or areas designated by the Commissioner to which an inmate has been sentenced by a special hearing officer."), .nonoperative, 14948⟩,
  -- Departmental Review Board. A classification board appointed by the Commissioner or designee to review an inmate’s case history and program needs and to make recommendations to the Commissioner or designee regarding the inmate’s classification in unusual or complex situations.
  ⟨.definition, "Departmental Review Board", .yes, .no, "A classification board appointed by the Commissioner or designee to review an inmate’s case history and program needs and to make recommendations to the Commissioner or designee regarding the inmate’s classification in unusual or complex situations", [], (.fact "A classification board appointed by the Commissioner or designee to review an inmate’s case history and program needs and to make recommendations to the Commissioner or designee regarding the inmate’s classification in unusual or complex situations"), .review, 14949⟩,
  -- Deputy Commissioner of Clinical Services and Reentry.
  ⟨.statement, "", .yes, .no, "Deputy Commissioner of Clinical Services and Reentry.", [], (.fact "Deputy Commissioner of Clinical Services and Reentry."), .nonoperative, 14950⟩,
  -- A Department Deputy Commissioner whose duties include, but are not limited to, the management of the Classification Division, Inmate Education and Training Division, Reentry and Program Services Division, and the Health Services Division.
  ⟨.inclusion, "A Department Deputy Commissioner", (.fact "whose duties"), .no, "but are not limited to, the management of the Classification Division, Inmate Education and Training Division, Reentry and Program Services Division, and the Health Services Division", [], (.fact "but are not limited to, the management of the Classification Division, Inmate Education and Training Division, Reentry and Program Services Division, and the Health Services Division"), .review, 14951⟩,
  -- Emergency. A threat to the safety, security or orderly administration of an institution or to the safety or security of staff, inmates, or other persons.
  ⟨.definition, "Emergency", .yes, .no, "A threat to the safety, security or orderly administration of an institution or to the safety or security of staff, inmates, or other persons", [], (.fact "A threat to the safety, security or orderly administration of an institution or to the safety or security of staff, inmates, or other persons"), .review, 14952⟩,
  -- Higher Security Transfer. The transfer of an inmate to an institution that is more secure than the institution from which the inmate is being transferred.
  ⟨.definition, "Higher Security Transfer", .yes, .no, "The transfer of an inmate to an institution that is more secure than the institution from which the inmate is being transferred", [], (.fact "The transfer of an inmate to an institution that is more secure than the institution from which the inmate is being transferred"), .review, 14953⟩,
  -- A transfer to an out of state or federal facility shall be considered a higher security transfer.
  ⟨.construction, "A transfer to an out of state or federal facility", .yes, .no, "be considered a higher security transfer", [], (.fact "be considered a higher security transfer"), .review, 14954⟩,
  -- Inmate Management System (IMS). The DOC’s automated information system that provides processing, storage and retrieval of inmate-related information needed by DOC personnel and other authorized users within the criminal justice system.
  ⟨.definition, "Inmate Management System (IMS)", .yes, .no, "The DOC’s automated information system that provides processing, storage and retrieval of inmate-related information needed by DOC personnel and other authorized users within the criminal justice system", [], (.fact "The DOC’s automated information system that provides processing, storage and retrieval of inmate-related information needed by DOC personnel and other authorized users within the criminal justice system"), .review, 14955⟩,
  -- Institution. Any facility within which a Massachusetts state-sentenced inmate may be incarcerated, including, but not limited to, a state or county correctional facility, a federal or other state’s correctional facility, the Bridgewater State Hospital, and the Massachusetts Treatment Center.
  ⟨.permission, "Institution. Any facility within", (.fact "which a Massachusetts state-sentenced inmate"), .no, "be incarcerated, including, but not limited to, a state or county correctional facility, a federal or other state’s correctional facility, the Bridgewater State Hospital, and the Massachusetts Treatment Center", [], (.fact "be incarcerated, including, but not limited to, a state or county correctional facility, a federal or other state’s correctional facility, the Bridgewater State Hospital, and the Massachusetts Treatment Center"), .review, 14956⟩,
  -- Institutional Director of Classification.
  ⟨.statement, "", .yes, .no, "Institutional Director of Classification.", [], (.fact "Institutional Director of Classification."), .nonoperative, 14957⟩,
  -- The staff person at an institution who has been designated to oversee the classification process and implementation of 103 CMR 420.00 at the institution level.
  ⟨.statement, "", .yes, .no, "The staff person at an institution who has been designated to oversee the classification process and implementation of 103 CMR 420.00 at the institution level.", [], (.fact "The staff person at an institution who has been designated to oversee the classification process and implementation of 103 CMR 420.00 at the institution level."), .nonoperative, 14958⟩
]
def art778p1 : Array Rule := #[
  -- Internal Classification Status Review.
  ⟨.statement, "", .yes, .no, "Internal Classification Status Review.", [], (.fact "Internal Classification Status Review."), .nonoperative, 14959⟩,
  -- A periodic review conducted by a CPO and subject to review by the Institutional Director of Classification.
  ⟨.statement, "", .yes, .no, "A periodic review conducted by a CPO and subject to review by the Institutional Director of Classification.", [], (.fact "A periodic review conducted by a CPO and subject to review by the Institutional Director of Classification."), .nonoperative, 14960⟩,
  -- Needs Assessment. The identification, evaluation, and estimation of criminogenic needs of an inmate and the identification of appropriate programming and placement to address those criminogencic needs areas.
  ⟨.definition, "Needs Assessment", .yes, .no, "The identification, evaluation, and estimation of criminogenic needs of an inmate and the identification of appropriate programming and placement to address those criminogencic needs areas", [], (.fact "The identification, evaluation, and estimation of criminogenic needs of an inmate and the identification of appropriate programming and placement to address those criminogencic needs areas"), .review, 14961⟩,
  -- Objective Point Base Classification Operational Manual.
  ⟨.statement, "", .yes, .no, "Objective Point Base Classification Operational Manual.", [], (.fact "Objective Point Base Classification Operational Manual."), .nonoperative, 14962⟩,
  -- A training manual with operational definitions and instructions.
  ⟨.statement, "", .yes, .no, "A training manual with operational definitions and instructions.", [], (.fact "A training manual with operational definitions and instructions."), .nonoperative, 14963⟩,
  -- The Operational Manual is used to assist staff in applying the classification criteria and appropriately scoring the variables and any applicable overrides and/or restrictions.
  ⟨.statement, "", .yes, .no, "The Operational Manual is used to assist staff in applying the classification criteria and appropriately scoring the variables and any applicable overrides and/or restrictions.", [], (.fact "The Operational Manual is used to assist staff in applying the classification criteria and appropriately scoring the variables and any applicable overrides and/or restrictions."), .nonoperative, 14964⟩,
  -- Objective Point Base Classification System.
  ⟨.statement, "", .yes, .no, "Objective Point Base Classification System.", [], (.fact "Objective Point Base Classification System."), .nonoperative, 14965⟩,
  -- The standardized evaluation and custody assignment of an inmate based on objectively defined criteria.
  ⟨.statement, "", .yes, .no, "The standardized evaluation and custody assignment of an inmate based on objectively defined criteria.", [], (.fact "The standardized evaluation and custody assignment of an inmate based on objectively defined criteria."), .nonoperative, 14966⟩,
  -- The criteria are weighed, scored, and organized into a valid and reliable classification instrument accompanied by an operational manual for applying the instrument to inmates in a systematic manner.
  ⟨.statement, "", .yes, .no, "The criteria are weighed, scored, and organized into a valid and reliable classification instrument accompanied by an operational manual for applying the instrument to inmates in a systematic manner.", [], (.fact "The criteria are weighed, scored, and organized into a valid and reliable classification instrument accompanied by an operational manual for applying the instrument to inmates in a systematic manner."), .nonoperative, 14967⟩,
  -- Official Version (OV). A statement of the facts upon which the inmate’s sentence was based.
  ⟨.definition, "Official Version (OV)", (.fact "upon which the inmate’s sentence was based"), .no, "A statement of the facts", [], (.fact "A statement of the facts"), .review, 14968⟩,
  -- Override. A departure from a scored custody level, based on the professional judgment of trained staff.
  ⟨.definition, "Override", .yes, .no, "A departure from a scored custody level, based on the professional judgment of trained staff", [], (.fact "A departure from a scored custody level, based on the professional judgment of trained staff"), .review, 14969⟩,
  -- Overrides are contained in the Male and Female Objective Point Base Classification Manuals.
  ⟨.statement, "", .yes, .no, "Overrides are contained in the Male and Female Objective Point Base Classification Manuals.", [], (.fact "Overrides are contained in the Male and Female Objective Point Base Classification Manuals."), .nonoperative, 14970⟩,
  -- Personalized Program Plan. A plan that charts the course of action for the inmate, the CPO, and the service providers on addressing the criminogenic needs of the inmate, progress made, and compliance issues.
  ⟨.definition, "Personalized Program Plan", .yes, .no, "A plan that charts the course of action for the inmate, the CPO, and the service providers on addressing the criminogenic needs of the inmate, progress made, and compliance issues", [], (.fact "A plan that charts the course of action for the inmate, the CPO, and the service providers on addressing the criminogenic needs of the inmate, progress made, and compliance issues"), .review, 14971⟩,
  -- The plan begins at intake and is continuously updated based on the inmate’s risk, needs assessment, if applicable, and record review including but not limited to any secondary assessment.
  ⟨.statement, "", .yes, .no, "The plan begins at intake and is continuously updated based on the inmate’s risk, needs assessment, if applicable, and record review including but not limited to any secondary assessment.", [], (.fact "The plan begins at intake and is continuously updated based on the inmate’s risk, needs assessment, if applicable, and record review including but not limited to any secondary assessment."), .nonoperative, 14972⟩,
  -- Receiving Institution. The institution to which an inmate will be transferred upon approval by the Commissioner or designee.
  ⟨.definition, "Receiving Institution", (.fact "upon approval by the Commissioner or designee"), .no, "The institution to which an inmate will be transferred", [], (.fact "The institution to which an inmate will be transferred"), .review, 14973⟩,
  -- Reception Center. The institution to which the inmate is initially committed.
  ⟨.definition, "Reception Center", .yes, .no, "The institution to which the inmate is initially committed", [], (.fact "The institution to which the inmate is initially committed"), .review, 14974⟩,
  -- Reclassification. Any and all classification processes that occur after initial classification.
  ⟨.definition, "Reclassification", .yes, .no, "Any and all classification processes that occur after initial classification", [], (.fact "Any and all classification processes that occur after initial classification"), .review, 14975⟩,
  -- Restriction. A departure from a scored custody level, based on DOC’s practices of restricting or limiting the custody level of certain inmates.
  ⟨.definition, "Restriction", .yes, .no, "A departure from a scored custody level, based on DOC’s practices of restricting or limiting the custody level of certain inmates", [], (.fact "A departure from a scored custody level, based on DOC’s practices of restricting or limiting the custody level of certain inmates"), .review, 14976⟩,
  -- Staff do not have the authority to disregard restrictions.
  ⟨.permission, "Staff do not", .yes, .no, "disregard restrictions", [], (.fact "disregard restrictions"), .review, 14977⟩,
  -- Restrictions are contained in the Male and Female Objective Point Base Classification Manuals.
  ⟨.statement, "", .yes, .no, "Restrictions are contained in the Male and Female Objective Point Base Classification Manuals.", [], (.fact "Restrictions are contained in the Male and Female Objective Point Base Classification Manuals."), .nonoperative, 14978⟩,
  -- Risk Assessment. The identification, evaluation, and estimation of the levels of criminogenic risk factors which are characteristic of an inmate or his or her situation which then assist in predicting future criminal behavior.
  ⟨.definition, "Risk Assessment", .yes, .no, "The identification, evaluation, and estimation of the levels of criminogenic risk factors which are characteristic of an inmate or his or her situation which then assist in predicting future criminal behavior", [], (.fact "The identification, evaluation, and estimation of the levels of criminogenic risk factors which are characteristic of an inmate or his or her situation which then assist in predicting future criminal behavior"), .review, 14979⟩,
  -- Security Level. The degree of security afforded by the architectural and staffing attributes of the institution and housing units within that institution.
  ⟨.definition, "Security Level", .yes, .no, "The degree of security afforded by the architectural and staffing attributes of the institution and housing units within that institution", [], (.fact "The degree of security afforded by the architectural and staffing attributes of the institution and housing units within that institution"), .review, 14980⟩,
  -- Sending Institution. The institution from which an inmate will be transferred upon approval by the Commissioner or designee.
  ⟨.definition, "Sending Institution", (.fact "upon approval by the Commissioner or designee"), .no, "The institution from which an inmate will be transferred", [], (.fact "The institution from which an inmate will be transferred"), .review, 14981⟩,
  -- Secure Treatment Unit. A maximum security residential treatment program designed to provide an alternative to Segregation for inmates diagnosed with SMI who cannot be housed in general population due to safety and/or security concerns.
  ⟨.ban, "Secure Treatment Unit. A maximum security residential treatment program designed to provide an alternative to Segregation for inmates diagnosed with SMI", (.fact "who"), .no, "be housed in general population due to safety and/or security concerns", [], (.fact "be housed in general population due to safety and/or security concerns"), .review, 14982⟩
]
def art778p2 : Array Rule := #[
  -- The Department currently operates two STUs: the Secure Treatment Program (STP) and the Behavioral Management Unit (BMU).
  ⟨.statement, "", .yes, .no, "The Department currently operates two STUs: the Secure Treatment Program (STP) and the Behavioral Management Unit (BMU).", [], (.fact "The Department currently operates two STUs: the Secure Treatment Program (STP) and the Behavioral Management Unit (BMU)."), .nonoperative, 14983⟩,
  -- The Department also operates RTUs which are not deemed STUs because the Department operates them as general population units.
  ⟨.construction, "The Department also operates RTUs", (.fact "which"), .no, "STUs because the Department operates them as general population units", [], (.fact "STUs because the Department operates them as general population units"), .review, 14984⟩,
  -- Superintendent. The chief administrative officer of an institution or a county correctional institution.
  ⟨.definition, "Superintendent", .yes, .no, "The chief administrative officer of an institution or a county correctional institution", [], (.fact "The chief administrative officer of an institution or a county correctional institution"), .review, 14985⟩,
  -- Telephone Interpreter Service. A service contracted by the DOC to provide over-the-phone interpretation services to non-English speaking inmates.
  ⟨.definition, "Telephone Interpreter Service", .yes, .no, "A service contracted by the DOC to provide over-the-phone interpretation services to non-English speaking inmates", [], (.fact "A service contracted by the DOC to provide over-the-phone interpretation services to non-English speaking inmates"), .review, 14986⟩,
  -- Transfer. The act of moving an inmate from one institution or security level to another institution or security level upon approval by the Commissioner or designee.
  ⟨.definition, "Transfer", (.fact "upon approval by the Commissioner or designee"), .no, "The act of moving an inmate from one institution or security level to another institution or security level", [], (.fact "The act of moving an inmate from one institution or security level to another institution or security level"), .review, 14987⟩,
  -- An inmate’s movement to an out of state or federal facility shall be considered a transfer for purposes of 103 CMR 420.00.
  ⟨.construction, "An inmate’s movement to an out of state or federal facility", .yes, .no, "be considered a transfer for purposes of 103 CMR 420.00", [], (.fact "be considered a transfer for purposes of 103 CMR 420.00"), .review, 14988⟩
]
def art778 : Article := ⟨778,"103 CMR 420.05",(art778p0 ++ (art778p1 ++ art778p2))⟩

-- 103 CMR 420.06 https://www.mass.gov/regulations/103-CMR-42000-classification
def art779p0 : Array Rule := #[
  -- The primary goals of the Massachusetts DOC classification process are to promote public safety and the responsible reintegration of inmates.
  ⟨.statement, "", .yes, .no, "The primary goals of the Massachusetts DOC classification process are to promote public safety and the responsible reintegration of inmates.", [], (.fact "The primary goals of the Massachusetts DOC classification process are to promote public safety and the responsible reintegration of inmates."), .nonoperative, 14989⟩,
  -- To achieve these goals, the classification process shall objectively assess the inmate’s custody requirements and programmatic needs and match those to the appropriate security level in a manner that minimizes the potential for escape, prison violence, and inmate misconduct.
  ⟨.duty, "To achieve these goals, the classification process", .yes, .no, "objectively assess the inmate’s custody requirements and programmatic needs and match those to the appropriate security level in a manner that minimizes the potential for escape, prison violence, and inmate misconduct", [], (.fact "objectively assess the inmate’s custody requirements and programmatic needs and match those to the appropriate security level in a manner that minimizes the potential for escape, prison violence, and inmate misconduct"), .review, 14990⟩,
  -- In doing so, the DOC will incorporate the following objectives:
  ⟨.procedure, "In doing so, the DOC", .yes, .no, "incorporate the following objectives", [], (.fact "incorporate the following objectives"), .review, 14991⟩,
  -- (a) Rationally use a reliable, validated set of variables to support classification decisions.
  ⟨.statement, "", .yes, .no, "(a) Rationally use a reliable, validated set of variables to support classification decisions.", [], (.fact "(a) Rationally use a reliable, validated set of variables to support classification decisions."), .nonoperative, 14992⟩,
  -- (b) Place inmates in the level of security required to ensure protection of the public, correctional staff, themselves, and other inmates.
  ⟨.statement, "", .yes, .no, "(b) Place inmates in the level of security required to ensure protection of the public, correctional staff, themselves, and other inmates.", [], (.fact "(b) Place inmates in the level of security required to ensure protection of the public, correctional staff, themselves, and other inmates."), .nonoperative, 14993⟩,
  -- (c) Promote, successful reintegration to a law abiding and productive community life.
  ⟨.statement, "", .yes, .no, "(c) Promote, successful reintegration to a law abiding and productive community life.", [], (.fact "(c) Promote, successful reintegration to a law abiding and productive community life."), .nonoperative, 14994⟩,
  -- (d) Involve inmates in determining individualized appropriate goals.
  ⟨.statement, "", .yes, .no, "(d) Involve inmates in determining individualized appropriate goals.", [], (.fact "(d) Involve inmates in determining individualized appropriate goals."), .nonoperative, 14995⟩,
  -- (e) Establish a fair and equitable mechanism for inmates to appeal classification recommendations.
  ⟨.statement, "", .yes, .no, "(e) Establish a fair and equitable mechanism for inmates to appeal classification recommendations.", [], (.fact "(e) Establish a fair and equitable mechanism for inmates to appeal classification recommendations."), .nonoperative, 14996⟩,
  -- (f) Maximize the use of factual and quantifiable data to make decisions and to facilitate research.
  ⟨.statement, "", .yes, .no, "(f) Maximize the use of factual and quantifiable data to make decisions and to facilitate research.", [], (.fact "(f) Maximize the use of factual and quantifiable data to make decisions and to facilitate research."), .nonoperative, 14997⟩,
  -- (g) Share information with other criminal justice agencies for the purpose of enhancing public safety.
  ⟨.purpose, "Share information with other criminal justice agencies for the", .yes, .no, "enhancing public safety", [], (.fact "enhancing public safety"), .review, 14998⟩,
  -- (h) Establish both centralized and decentralized quality control, monitoring and evaluation of the classification process to ensure that it continues to meet its primary goals and these stated objectives.
  ⟨.statement, "", .yes, .no, "(h) Establish both centralized and decentralized quality control, monitoring and evaluation of the classification process to ensure that it continues to meet its primary goals and these stated objectives.", [], (.fact "(h) Establish both centralized and decentralized quality control, monitoring and evaluation of the classification process to ensure that it continues to meet its primary goals and these stated objectives."), .nonoperative, 14999⟩
]
def art779 : Article := ⟨779,"103 CMR 420.06",art779p0⟩

-- 103 CMR 420.07 https://www.mass.gov/regulations/103-CMR-42000-classification
def art780p0 : Array Rule := #[
  -- (1) Upon commitment to the DOC, each inmate shall be admitted to a Reception Center or assigned by the Commissioner or designee to an institution where the inmate shall undergo an initial classification process.
  ⟨.duty, "each inmate", (.both (.fact "Upon commitment to the DOC") (.fact "where the inmate shall undergo an initial classification process")), .no, "be admitted to a Reception Center or assigned by the Commissioner or designee to an institution", [], (.fact "be admitted to a Reception Center or assigned by the Commissioner or designee to an institution"), .review, 15000⟩,
  -- The process shall provide an opportunity for the Reception Center staff members to become acquainted with each inmate through individual assessment, testing, and structured interviews.
  ⟨.duty, "The process", .yes, .no, "provide an opportunity for the Reception Center staff members to become acquainted with each inmate through individual assessment, testing, and structured interviews", [], (.fact "provide an opportunity for the Reception Center staff members to become acquainted with each inmate through individual assessment, testing, and structured interviews"), .review, 15001⟩,
  -- In instances where language barriers exist, the Telephone Interpreter Service shall be used, and its use documented.
  ⟨.duty, "In instances the Telephone Interpreter Service", (.fact "where language barriers exist"), .no, "be used, and its use documented", [], (.fact "be used, and its use documented"), .review, 15002⟩,
  -- Moreover, hearing impaired inmates may request a hearing impaired interpreter pursuant to the procedures set forth in 103 DOC 408: Reasonable Accommodations for Inmates, available at: http://www.mass.gov/eopss/law-enforcement-and-cj/prisons/doc-policies.
  ⟨.permission, "Moreover, hearing impaired inmates", .yes, .no, "request a hearing impaired interpreter pursuant to the procedures set forth in 103 DOC 408: Reasonable Accommodations for Inmates, available at: http://www.mass.gov/eopss/law-enforcement-and-cj/prisons/doc-policies", [], (.fact "request a hearing impaired interpreter pursuant to the procedures set forth in 103 DOC 408: Reasonable Accommodations for Inmates, available at: http://www.mass.gov/eopss/law-enforcement-and-cj/prisons/doc-policies"), .review, 15003⟩,
  -- The initial classifica-tion process shall normally be completed within four weeks of admission except in unusual circumstances which may include, but are not limited to:
  ⟨.duty, "The initial classifica-tion process", .yes, (.fact "except in unusual circumstances which may include, but are not limited to"), "normally be completed within four weeks of admission", [⟨"within four weeks",.le,4,1,"week"⟩], (.fact "normally be completed within four weeks of admission"), .review, 15004⟩,
  -- (a) Lack of data necessary to conduct the hearing (i.e. problems with mittimus, inmate sentence listing with date calculation, OV, CJIS checks, and adjustment information on prior incarcerations/awaiting trial);
  ⟨.statement, "", .yes, .no, "(a) Lack of data necessary to conduct the hearing (i.e. problems with mittimus, inmate sentence listing with date calculation, OV, CJIS checks, and adjustment information on prior incarcerations/awaiting trial);", [], (.fact "(a) Lack of data necessary to conduct the hearing (i.e. problems with mittimus, inmate sentence listing with date calculation, OV, CJIS checks, and adjustment information on prior incarcerations/awaiting trial);"), .nonoperative, 15005⟩,
  -- (b) Intervening medical/mental health placement;
  ⟨.statement, "", .yes, .no, "(b) Intervening medical/mental health placement;", [], (.fact "(b) Intervening medical/mental health placement;"), .nonoperative, 15006⟩,
  -- (c) Female inmates waiting to complete the First Step Program at MCI-Framingham.
  ⟨.statement, "", .yes, .no, "(c) Female inmates waiting to complete the First Step Program at MCI-Framingham.", [], (.fact "(c) Female inmates waiting to complete the First Step Program at MCI-Framingham."), .nonoperative, 15007⟩,
  -- In cases where the initial classification has been delayed, a board shall be scheduled as soon as possible, but no later than 90 days from admission when the board shall proceed on the basis of all available information.
  ⟨.duty, "In cases a board", (.both (.fact "where the initial classification has been delayed") (.fact "when the board shall proceed on the basis of all available information")), .no, "be scheduled as soon as possible, but no later than 90 days from admission", [⟨"no later than 90 days",.le,90,1,"day"⟩], (.fact "be scheduled as soon as possible, but no later than 90 days from admission"), .review, 15008⟩,
  -- (2) Case Preparation. The CPO shall review all classification information compiled in the IMS database, consult with key staff members, when appropriate, and review other records as necessary, including the six-part folder, pre-sentence summary reports, the OV, and prior incarceration records, to compile the information required for initial classification.
  ⟨.duty, "Case Preparation. The CPO", (.fact "when appropriate, and review other records as necessary, including the six-part folder, pre-sentence summary reports, the OV, and prior incarceration records, to compile the information required for initial classification"), .no, "review all classification information compiled in the IMS database, consult with key staff members", [], (.fact "review all classification information compiled in the IMS database, consult with key staff members"), .review, 15009⟩,
  -- Information used for classification shall be reviewed, entered or updated as necessary.
  ⟨.duty, "Information used for classification", .yes, .no, "be reviewed, entered or updated as necessary", [], (.fact "be reviewed, entered or updated as necessary"), .review, 15010⟩,
  -- The CPO shall complete the appropriate Objective Point Base Classification Form, which involves the scoring of classification variables and the identification of potential overrides or restrictions.
  ⟨.duty, "The CPO", .yes, .no, "complete the appropriate Objective Point Base Classification Form, which involves the scoring of classification variables and the identification of potential overrides or restrictions", [], (.fact "complete the appropriate Objective Point Base Classification Form, which involves the scoring of classification variables and the identification of potential overrides or restrictions"), .review, 15011⟩,
  -- A risk assessment shall be completed by designated staff for male inmates serving a sentence of more than one year and female inmates serving a sentence of more than 90 days as part of the initial classification process.
  ⟨.duty, "A risk assessment", .yes, .no, "be completed by designated staff for male inmates serving a sentence of more than one year and female inmates serving a sentence of more than 90 days as part of the initial classification process", [⟨"more than one year",.gt,1,1,"year"⟩, ⟨"more than 90 days",.gt,90,1,"day"⟩], (.fact "be completed by designated staff for male inmates serving a sentence of more than one year and female inmates serving a sentence of more than 90 days as part of the initial classification process"), .review, 15012⟩,
  -- Designated staff need only complete the criminal history section of the risk assessment for inmates serving a nonparoleable life sentence.
  ⟨.statement, "", .yes, .no, "Designated staff need only complete the criminal history section of the risk assessment for inmates serving a nonparoleable life sentence.", [], (.fact "Designated staff need only complete the criminal history section of the risk assessment for inmates serving a nonparoleable life sentence."), .nonoperative, 15013⟩,
  -- A new assessment shall not be required for parole violators released from custody for less than a six month period.
  ⟨.ban, "A new assessment", .yes, .no, "be required for parole violators released from custody for less than a six month period", [], (.fact "be required for parole violators released from custody for less than a six month period"), .review, 15014⟩,
  -- (3) Initial Classification Hearing.
  ⟨.statement, "", .yes, .no, "(3) Initial Classification Hearing.", [], (.fact "(3) Initial Classification Hearing."), .nonoperative, 15015⟩,
  -- An inmate shall be scheduled for an initial classification hearing by the institutional Director of Classification or designee.
  ⟨.duty, "An inmate", .yes, .no, "be scheduled for an initial classification hearing by the institutional Director of Classification or designee", [], (.fact "be scheduled for an initial classification hearing by the institutional Director of Classification or designee"), .review, 15016⟩,
  -- Prior to the hearing, the inmate shall be interviewed by the assigned CPO to discuss pertinent aspects of the inmate’s case.
  ⟨.duty, "Prior to the hearing, the inmate", .yes, .no, "be interviewed by the assigned CPO to discuss pertinent aspects of the inmate’s case", [], (.fact "be interviewed by the assigned CPO to discuss pertinent aspects of the inmate’s case"), .review, 15017⟩,
  -- The discussion shall include, but not be limited to, the inmate’s custody status, the inmate’s version of the crime, the objective classification score including possible restrictions or overrides, and the classification appeal process.
  ⟨.inclusion, "The discussion", .yes, .no, "but not be limited to, the inmate’s custody status, the inmate’s version of the crime, the objective classification score including possible restrictions or overrides, and the classification appeal process", [], (.fact "but not be limited to, the inmate’s custody status, the inmate’s version of the crime, the objective classification score including possible restrictions or overrides, and the classification appeal process"), .review, 15018⟩,
  -- A classification board shall be convened to make recommendations to the Commissioner or designee concerning an inmate’s placement.
  ⟨.duty, "A classification board", .yes, .no, "be convened to make recommendations to the Commissioner or designee concerning an inmate’s placement", [], (.fact "be convened to make recommendations to the Commissioner or designee concerning an inmate’s placement"), .review, 15019⟩,
  -- The following standards shall be adhered to regarding the initial classification process:
  ⟨.duty, "The following standards", .yes, .no, "be adhered to regarding the initial classification process", [], (.fact "be adhered to regarding the initial classification process"), .review, 15020⟩,
  -- (a) Board Membership. All classification boards shall be comprised of three DOC staff members appointed by the Superintendent or designee.
  ⟨.duty, "Board Membership. All classification boards", .yes, .no, "be comprised of three DOC staff members appointed by the Superintendent or designee", [], (.fact "be comprised of three DOC staff members appointed by the Superintendent or designee"), .review, 15021⟩,
  -- One board member shall be selected by the Superintendent to act as Chairperson, and shall be responsible for the overall quality of the review process and for ensuring compliance with existing classification policies and procedures, in accordance with M.G.L. c. 127, § 20.
  ⟨.duty, "One board member", .yes, .no, "be selected by the Superintendent to act as Chairperson, and shall be responsible for the overall quality of the review process and for ensuring compliance with existing classification policies and procedures, in accordance with M.G.L. c. 127, § 20", [], (.both (.fact "be selected by the Superintendent to act as Chairperson,") (.fact "be responsible for the overall quality of the review process and for ensuring compliance with existing classification policies and procedures, in accordance with M.G.L. c. 127, § 20")), .review, 15022⟩,
  -- Chairpersons shall normally be in a supervisory position.
  ⟨.duty, "Chairpersons", .yes, .no, "normally be in a supervisory position", [], (.fact "normally be in a supervisory position"), .draft, 15023⟩
]
def art780p1 : Array Rule := #[
  -- All chairpersons must complete a specialized training program prior to being assigned chairperson responsibilities.
  ⟨.duty, "All chairpersons", .yes, .no, "complete a specialized training program prior to being assigned chairperson responsibilities", [], (.fact "complete a specialized training program prior to being assigned chairperson responsibilities"), .draft, 15024⟩,
  -- In an institution designated by the Commissioner as maximum or medium custody, one member shall be a Correction Officer.
  ⟨.construction, "In an institution designated by the Commissioner as maximum or medium custody, one member", .yes, .no, "be a Correction Officer", [], (.fact "be a Correction Officer"), .review, 15025⟩,
  -- In an institution designated by the Commissioner as minimum or pre-release custody, one member shall be an employee whose primary role includes security responsibilities.
  ⟨.construction, "In an institution designated by the Commissioner as minimum or pre-release custody, one member", .yes, .no, "be an employee whose primary role includes security responsibilities", [], (.fact "be an employee whose primary role includes security responsibilities"), .review, 15026⟩,
  -- Members of a Department Review Board (as described in 103 CMR 420.09) shall be appointed by the Commissioner or a designee.
  ⟨.duty, "Members of a Department Review Board (as described in 103 CMR 420.09)", .yes, .no, "be appointed by the Commissioner or a designee", [], (.fact "be appointed by the Commissioner or a designee"), .review, 15027⟩,
  -- (b) Legal Representation. Whenever an inmate could be considered for an increased custody level, except at initial classification, the inmate may be represented by an attorney or law student at that hearing.
  ⟨.permission, "Legal Representation. the inmate", (.fact "Whenever an inmate could be considered for an increased custody level"), (.fact "except at initial classification"), "be represented by an attorney or law student at that hearing", [], (.fact "be represented by an attorney or law student at that hearing"), .review, 15028⟩,
  -- A legal representative shall be allowed a request to reschedule so long as the request does not cause undue delay or is otherwise unreasonable.
  ⟨.duty, "A legal representative", .yes, .no, "be allowed a request to reschedule so long as the request does not cause undue delay or is otherwise unreasonable", [], (.fact "be allowed a request to reschedule so long as the request does not cause undue delay or is otherwise unreasonable"), .review, 15029⟩,
  -- The legal representative may only make a statement on behalf of the inmate.
  ⟨.permission, "The legal representative", .yes, .no, "only make a statement on behalf of the inmate", [], (.fact "only make a statement on behalf of the inmate"), .review, 15030⟩,
  -- The legal representative shall be directed by the chairperson to leave the hearing room with the inmate when the board deliberates and votes on the case.
  ⟨.duty, "The legal representative", (.fact "when the board deliberates and votes on the case"), .no, "be directed by the chairperson to leave the hearing room with the inmate", [], (.fact "be directed by the chairperson to leave the hearing room with the inmate"), .review, 15031⟩,
  -- (c) Notice of Hearing. The inmate shall be provided with at least 48 hours advance written notice of the scheduled classification hearing.
  ⟨.duty, "Notice of Hearing. The inmate", .yes, .no, "be provided with at least 48 hours advance written notice of the scheduled classification hearing", [⟨"at least 48 hours",.ge,48,1,"hour"⟩], (.fact "be provided with at least 48 hours advance written notice of the scheduled classification hearing"), .review, 15032⟩,
  -- Notice shall be documented and may be waived by the inmate in writing.
  ⟨.duty, "Notice", .yes, .no, "be documented and may be waived by the inmate in writing", [], (.fact "be documented and may be waived by the inmate in writing"), .review, 15033⟩,
  -- (d) Case Presentation. The inmate’s assigned CPO shall make a comprehensive oral presentation to the classification board, utilizing information compiled during the case preparation while focusing on the inmate’s objective classification score and any applicable restriction(s) or override(s), as outlined in the Objective Classification Operational Manual.
  ⟨.duty, "Case Presentation. The inmate’s assigned CPO", .yes, .no, "make a comprehensive oral presentation to the classification board, utilizing information compiled during the case preparation while focusing on the inmate’s objective classification score and any applicable restriction(s) or override(s), as outlined in the Objective Classification Operational Manual", [], (.fact "make a comprehensive oral presentation to the classification board, utilizing information compiled during the case preparation while focusing on the inmate’s objective classification score and any applicable restriction(s) or override(s), as outlined in the Objective Classification Operational Manual"), .review, 15034⟩,
  -- (e) Inmate Presentation. Following the CPO’s presentation, the inmate shall appear before the classification board.
  ⟨.duty, "Inmate Presentation. Following the CPO’s presentation, the inmate", .yes, .no, "appear before the classification board", [], (.fact "appear before the classification board"), .review, 15035⟩,
  -- In an effort to promote responsible reintegration and aid in the reentry process, inmates are expected to attend and participate in every classification hearing.
  ⟨.statement, "", .yes, .no, "In an effort to promote responsible reintegration and aid in the reentry process, inmates are expected to attend and participate in every classification hearing.", [], (.fact "In an effort to promote responsible reintegration and aid in the reentry process, inmates are expected to attend and participate in every classification hearing."), .nonoperative, 15036⟩,
  -- The classification hearing allows for discussions regarding the objective point base classification score and applicable restrictions or overrides, adjustment issues, program goals and institution requests.
  ⟨.statement, "", .yes, .no, "The classification hearing allows for discussions regarding the objective point base classification score and applicable restrictions or overrides, adjustment issues, program goals and institution requests.", [], (.fact "The classification hearing allows for discussions regarding the objective point base classification score and applicable restrictions or overrides, adjustment issues, program goals and institution requests."), .nonoperative, 15037⟩,
  -- In the event that the inmate is unable or unwilling to attend the classification board hearing, the Chairperson of the board shall, in the absence of justifiable reasons for the inmate’s failure to attend, proceed with the hearing.
  ⟨.duty, "the Chairperson of the board", (.fact "In the event that the inmate is unable or unwilling to attend the classification board hearing"), .no, "in the absence of justifiable reasons for the inmate’s failure to attend, proceed with the hearing", [], (.fact "in the absence of justifiable reasons for the inmate’s failure to attend, proceed with the hearing"), .review, 15038⟩,
  -- Hearings held in absentia shall be documented in IMS as such.
  ⟨.duty, "Hearings held in absentia", .yes, .no, "be documented in IMS as such", [], (.fact "be documented in IMS as such"), .review, 15039⟩,
  -- (f) Classification Board Recommendation.
  ⟨.statement, "", .yes, .no, "(f) Classification Board Recommendation.", [], (.fact "(f) Classification Board Recommendation."), .nonoperative, 15040⟩,
  -- Once all relevant information is presented to the classification board, the Chairperson shall direct the inmate to leave the hearing room so that the board may deliberate.
  ⟨.duty, "Once all relevant information is presented to the classification board, the Chairperson", .yes, .no, "direct the inmate to leave the hearing room so that the board may deliberate", [], (.fact "direct the inmate to leave the hearing room so that the board may deliberate"), .review, 15041⟩,
  -- The board shall utilize the scored custody level and any applicable restriction or override in its final recommendation to the Commissioner or designee concerning the inmate’s placement and programming within the correctional system.
  ⟨.duty, "The board", .yes, .no, "utilize the scored custody level and any applicable restriction or override in its final recommendation to the Commissioner or designee concerning the inmate’s placement and programming within the correctional system", [], (.fact "utilize the scored custody level and any applicable restriction or override in its final recommendation to the Commissioner or designee concerning the inmate’s placement and programming within the correctional system"), .review, 15042⟩,
  -- The final recommendation shall be determined by a majority vote.
  ⟨.duty, "The final recommendation", .yes, .no, "be determined by a majority vote", [], (.fact "be determined by a majority vote"), .review, 15043⟩,
  -- Each board member, including the Chairperson, shall have one equal vote.
  ⟨.duty, "Each board member, including the Chairperson", .yes, .no, "have one equal vote", [], (.fact "have one equal vote"), .draft, 15044⟩,
  -- The board’s recommendation and rationale, as well as reasons, if any, for a minority vote shall be recorded.
  ⟨.duty, "The board’s recommendation and rationale, as well as reasons, for a minority vote", (.fact "if any"), .no, "be recorded", [], (.fact "be recorded"), .review, 15045⟩,
  -- Further, any use of a restriction or override must be noted and a rationale provided for any override.
  ⟨.duty, "Further, any use of a restriction or override", .yes, .no, "be noted and a rationale provided for any override", [], (.fact "be noted and a rationale provided for any override"), .review, 15046⟩,
  -- The inmate shall normally be called back into the hearing room and verbally notified of the board’s recommendation and thereafter in writing by receiving a copy of the decision page of the Classification Report.
  ⟨.duty, "The inmate", .yes, .no, "normally be called back into the hearing room and verbally notified of the board’s recommendation and thereafter in writing by receiving a copy of the decision page of the Classification Report", [], (.fact "normally be called back into the hearing room and verbally notified of the board’s recommendation and thereafter in writing by receiving a copy of the decision page of the Classification Report"), .review, 15047⟩
]
def art780p2 : Array Rule := #[
  -- The recommendation will include the date of reclassification.
  ⟨.procedure, "The recommendation", .yes, .no, "include the date of reclassification", [], (.fact "include the date of reclassification"), .review, 15048⟩,
  -- The reclassification date will be one year after the date of the hearing unless an override was used in which case the reclassification date will be six months after the date of the hearing.
  ⟨.procedure, "The reclassification date", .yes, (.fact "unless an override was used in which case the reclassification date will be six months after the date of the hearing"), "be one year after the date of the hearing", [], (.fact "be one year after the date of the hearing"), .review, 15049⟩,
  -- This will be the inmate’s next scheduled classification unless an earlier classification is deemed appropriate by the classification board or institutional Director of Classification.
  ⟨.procedure, "This", .yes, (.fact "unless an earlier classification is deemed appropriate by the classification board or institutional Director of Classification"), "be the inmate’s next scheduled classification", [], (.fact "be the inmate’s next scheduled classification"), .review, 15050⟩,
  -- The recommendation and related materials should be submitted for quality assurance to the institutional Director of Classification or designee and then to the Commissioner or designee normally within ten business days after the hearing.
  ⟨.procedure, "The recommendation and related materials", .yes, .no, "be submitted for quality assurance to the institutional Director of Classification or designee and then to the Commissioner or designee normally within ten business days after the hearing", [⟨"within ten business days",.le,10,1,"business day"⟩], (.fact "be submitted for quality assurance to the institutional Director of Classification or designee and then to the Commissioner or designee normally within ten business days after the hearing"), .review, 15051⟩,
  -- (g) Quality Assurance. All classification board recommendations shall undergo a quality assurance process which involves a review by the Institutional Director of Classification or designee (the designee must not have been a member of that classification board) who shall review the report for completeness and accuracy.
  ⟨.duty, "Quality Assurance. All classification board recommendations", .yes, .no, "undergo a quality assurance process which involves a review by the Institutional Director of Classification or designee (the designee must not have been a member of that classification board) who shall review the report for completeness and accuracy", [], (.fact "undergo a quality assurance process which involves a review by the Institutional Director of Classification or designee (the designee must not have been a member of that classification board) who shall review the report for completeness and accuracy"), .review, 15052⟩,
  -- In the event that any data is found to be incomplete or inaccurate, the report shall be returned to the assigned CPO for correction.
  ⟨.duty, "the report", (.fact "In the event that any data is found to be incomplete or inaccurate"), .no, "be returned to the assigned CPO for correction", [], (.fact "be returned to the assigned CPO for correction"), .review, 15053⟩,
  -- Further, any incomplete or inaccurate data in any source screen that contributes information to the classification report must be promptly reported and corrected.
  ⟨.duty, "Further, any incomplete or inaccurate data in any source screen", (.fact "that contributes information to the classification report"), .no, "be promptly reported and corrected", [], (.fact "be promptly reported and corrected"), .review, 15054⟩,
  -- Once the quality assurance has been completed, the report will be forwarded to the Commissioner or designee.
  ⟨.procedure, "Once the quality assurance has been completed, the report", .yes, .no, "be forwarded to the Commissioner or designee", [], (.fact "be forwarded to the Commissioner or designee"), .review, 15055⟩,
  -- (h) Inmate Appeal. Where an inmate disagrees with the classification board recommendation;
  ⟨.statement, "", .yes, .no, "(h) Inmate Appeal. Where an inmate disagrees with the classification board recommendation;", [], (.fact "(h) Inmate Appeal. Where an inmate disagrees with the classification board recommendation;"), .nonoperative, 15056⟩,
  -- supports a recommendation made or waives the appeal process, the inmate or a legal representative shall submit an Inmate Placement Request/Appeal Form within five business days of written notification of the board’s recommendation.
  ⟨.duty, "supports a recommendation made or waives the appeal process, the inmate or a legal representative", .yes, .no, "submit an Inmate Placement Request/Appeal Form within five business days of written notification of the board’s recommendation", [⟨"within five business days",.le,5,1,"business day"⟩], (.both (.fact "submit an Inmate Placement Request/Appeal Form") (.quantity "elapsed | within five business days of written notification of the board’s recommendation" ⟨"within five business days",.le,5,1,"business day"⟩)), .review, 15057⟩,
  -- The Inmate Placement Request/Appeal Form shall be provided to inmates at the conclusion of every classification hearing or review.
  ⟨.duty, "The Inmate Placement Request/Appeal Form", .yes, .no, "be provided to inmates at the conclusion of every classification hearing or review", [], (.fact "be provided to inmates at the conclusion of every classification hearing or review"), .review, 15058⟩,
  -- The Inmate Placement Request/Appeal Form will not be accepted after five business days have elapsed unless otherwise approved by the Institutional Director of Classification or designee.
  ⟨.ban, "The Inmate Placement Request/Appeal Form", .yes, (.fact "unless otherwise approved by the Institutional Director of Classification or designee"), "be accepted after five business days have elapsed", [], (.fact "be accepted after five business days have elapsed"), .review, 15059⟩,
  -- Upon receipt of the Inmate Placement Request/ Appeal Form, the CPO shall enter the information into IMS.
  ⟨.duty, "the CPO", (.fact "Upon receipt of the Inmate Placement Request/ Appeal Form"), .no, "enter the information into IMS", [], (.fact "enter the information into IMS"), .draft, 15060⟩,
  -- (i) Commissioner or Designee Review.
  ⟨.statement, "", .yes, .no, "(i) Commissioner or Designee Review.", [], (.fact "(i) Commissioner or Designee Review."), .nonoperative, 15061⟩,
  -- The Commissioner’s designee shall review the classification information to include the objective point base classification score and applicable restrictions or overrides, and any Inmate Placement Request/Appeal submitted.
  ⟨.duty, "The Commissioner’s designee", .yes, .no, "review the classification information to include the objective point base classification score and applicable restrictions or overrides, and any Inmate Placement Request/Appeal submitted", [], (.fact "review the classification information to include the objective point base classification score and applicable restrictions or overrides, and any Inmate Placement Request/Appeal submitted"), .review, 15062⟩,
  -- The Commissioner or designee shall utilize the scored custody level and any applicable restrictions or overrides to render a final placement decision, but is not limited to consideration of same.
  ⟨.duty, "The Commissioner or designee", .yes, .no, "utilize the scored custody level and any applicable restrictions or overrides to render a final placement decision, but is not limited to consideration of same", [], (.fact "utilize the scored custody level and any applicable restrictions or overrides to render a final placement decision, but is not limited to consideration of same"), .review, 15063⟩,
  -- The goal in each case is to render a decision within 20 business days.
  ⟨.statement, "", .yes, .no, "The goal in each case is to render a decision within 20 business days.", [], (.fact "The goal in each case is to render a decision within 20 business days."), .nonoperative, 15064⟩,
  -- Institutional personnel shall notify the inmate of the final decision by providing a copy of the decision page to the inmate.
  ⟨.duty, "Institutional personnel", .yes, .no, "notify the inmate of the final decision by providing a copy of the decision page to the inmate", [], (.fact "notify the inmate of the final decision by providing a copy of the decision page to the inmate"), .draft, 15065⟩,
  -- The decision of the Commissioner or designee is final and cannot be appealed.
  ⟨.ban, "The decision of the Commissioner or designee is final and", .yes, .no, "be appealed", [], (.fact "be appealed"), .review, 15066⟩,
  -- (j) Staff Signatures. Staff signatures are documented via electronic signatures.
  ⟨.statement, "", .yes, .no, "(j) Staff Signatures. Staff signatures are documented via electronic signatures.", [], (.fact "(j) Staff Signatures. Staff signatures are documented via electronic signatures."), .nonoperative, 15067⟩,
  -- (k) Decision Modifications. Classification hearing transfer decisions may be modified by the Commissioner or designee only in the following instances: 1.
  ⟨.permission, "Decision Modifications. Classification hearing transfer decisions", .yes, .no, "be modified by the Commissioner or designee only in the following instances: 1", [], (.fact "be modified by the Commissioner or designee only in the following instances: 1"), .review, 15068⟩,
  -- The inmate’s medical/mental health cannot be met at the receiving facility;
  ⟨.ban, "The inmate’s medical/mental health", .yes, .no, "be met at the receiving facility", [], (.fact "be met at the receiving facility"), .review, 15069⟩,
  -- 2. The existence of an inmate or staff conflict;
  ⟨.statement, "", .yes, .no, "2. The existence of an inmate or staff conflict;", [], (.fact "2. The existence of an inmate or staff conflict;"), .nonoperative, 15070⟩,
  -- 3. The inmate’s refusal to transfer;
  ⟨.statement, "", .yes, .no, "3. The inmate’s refusal to transfer;", [], (.fact "3. The inmate’s refusal to transfer;"), .nonoperative, 15071⟩
]
def art780p3 : Array Rule := #[
  -- 4. Where a modification would result in an equal or lesser custody level.
  ⟨.statement, "", .yes, .no, "4. Where a modification would result in an equal or lesser custody level.", [], (.fact "4. Where a modification would result in an equal or lesser custody level."), .nonoperative, 15072⟩,
  -- Modifications must be made as soon as the need for modification is known, but no later than 60 business days after an inmate’s transfer.
  ⟨.duty, "Modifications", .yes, .no, "be made as soon as the need for modification is known, but no later than 60 business days after an inmate’s transfer", [⟨"no later than 60 business days",.le,60,1,"business day"⟩], (.both (.fact "be made as soon as the need for modification is known, but") (.quantity "elapsed | no later than 60 business days after an inmate’s transfer" ⟨"no later than 60 business days",.le,60,1,"business day"⟩)), .review, 15073⟩,
  -- Institutional personnel shall notify the inmate of the modification by providing a copy of the decision page to the inmate.
  ⟨.duty, "Institutional personnel", .yes, .no, "notify the inmate of the modification by providing a copy of the decision page to the inmate", [], (.fact "notify the inmate of the modification by providing a copy of the decision page to the inmate"), .draft, 15074⟩
]
def art780 : Article := ⟨780,"103 CMR 420.07",((art780p0 ++ art780p1) ++ (art780p2 ++ art780p3))⟩

-- 103 CMR 420.08 https://www.mass.gov/regulations/103-CMR-42000-classification
def art781p0 : Array Rule := #[
  -- (1) Frequency. (a) The reclassification process begins with an Internal Classification Status Review, which shall be completed at least annually for each inmate by a CPO.
  ⟨.duty, "Frequency. (a) The reclassification process begins with an Internal Classification Status Review", (.fact "which"), .no, "be completed at least annually for each inmate by a CPO", [], (.fact "be completed at least annually for each inmate by a CPO"), .review, 15075⟩,
  -- (b) Inmates housed in the DDU, or a secure treatment unit while serving their DDU sanction, shall receive an Internal Classification Status Review within 14 days of admission and approximately 60 days prior to their projected discharge in addition to the annual Internal Classification Status Review.
  ⟨.duty, "Inmates housed in the DDU, or a secure treatment unit while serving their DDU sanction", .yes, .no, "receive an Internal Classification Status Review within 14 days of admission and approximately 60 days prior to their projected discharge in addition to the annual Internal Classification Status Review", [⟨"within 14 days",.le,14,1,"day"⟩], (.fact "receive an Internal Classification Status Review within 14 days of admission and approximately 60 days prior to their projected discharge in addition to the annual Internal Classification Status Review"), .review, 15076⟩,
  -- (c) Classification Schedule for Minimum and Pre-release.
  ⟨.statement, "", .yes, .no, "(c) Classification Schedule for Minimum and Pre-release.", [], (.fact "(c) Classification Schedule for Minimum and Pre-release."), .nonoperative, 15077⟩,
  -- All inmates transferred to minimum or pre-release security shall have an Internal Classification Status Review completed within 14 days of admission.
  ⟨.duty, "All inmates transferred to minimum or pre-release security", .yes, .no, "have an Internal Classification Status Review completed within 14 days of admission", [⟨"within 14 days",.le,14,1,"day"⟩], (.both (.fact "have an Internal Classification Status Review completed") (.quantity "elapsed | within 14 days of admission" ⟨"within 14 days",.le,14,1,"day"⟩)), .review, 15078⟩,
  -- (d) Inmates with Parole Reserve Dates.
  ⟨.statement, "", .yes, .no, "(d) Inmates with Parole Reserve Dates.", [], (.fact "(d) Inmates with Parole Reserve Dates."), .nonoperative, 15079⟩,
  -- Any inmate who receives a parole reserve date contingent upon completing a specified time in a lower level of security shall be reviewed in accordance with 103 CMR 420.07(1) and (4)(a) through (k) within 30 days of receipt of the Parole Board’s decision.
  ⟨.duty, "Any inmate", (.both (.fact "upon completing a specified time in a lower level of security") (.fact "who receives a parole reserve date contingent")), .no, "be reviewed in accordance with 103 CMR 420.07(1) and (4)(a) through (k) within 30 days of receipt of the Parole Board’s decision", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "be reviewed in accordance with 103 CMR 420.07(1) and (4)(a) through (k) within 30 days of receipt of the Parole Board’s decision"), .review, 15080⟩,
  -- (e) Inmates diagnosed with Gender Dysphoria shall be classified in accordance with 103 DOC 652: Identification, Treatment and Correctional Management of Inmates Diagnosed with Gender Dysphoria.
  ⟨.duty, "Inmates diagnosed with Gender Dysphoria", .yes, .no, "be classified in accordance with 103 DOC 652: Identification, Treatment and Correctional Management of Inmates Diagnosed with Gender Dysphoria", [], (.fact "be classified in accordance with 103 DOC 652: Identification, Treatment and Correctional Management of Inmates Diagnosed with Gender Dysphoria"), .review, 15081⟩,
  -- (f) Request for an Early Reclassification Review Date.
  ⟨.statement, "", .yes, .no, "(f) Request for an Early Reclassification Review Date.", [], (.fact "(f) Request for an Early Reclassification Review Date."), .nonoperative, 15082⟩,
  -- An inmate may request a hearing or review earlier than scheduled by submitting a written request to the Institutional Director of Classification or designee at the institution in which the inmate is housed.
  ⟨.permission, "An inmate", .yes, .no, "request a hearing or review earlier than scheduled by submitting a written request to the Institutional Director of Classification or designee at the institution in which the inmate is housed", [], (.fact "request a hearing or review earlier than scheduled by submitting a written request to the Institutional Director of Classification or designee at the institution in which the inmate is housed"), .review, 15083⟩,
  -- This request should include the reason for the request and any other pertinent information.
  ⟨.procedure, "This request", .yes, .no, "include the reason for the request and any other pertinent information", [], (.fact "include the reason for the request and any other pertinent information"), .review, 15084⟩,
  -- Upon receipt of such a request, the Institutional Director of Classification or designee shall review pertinent information, and make a recommendation to the Superintendent or designee whether or not an earlier reclassification hearing is warranted.
  ⟨.duty, "the Institutional Director of Classification or designee", (.fact "Upon receipt of such a request"), .no, "review pertinent information, and make a recommendation to the Superintendent or designee whether or not an earlier reclassification hearing is warranted", [], (.fact "review pertinent information, and make a recommendation to the Superintendent or designee whether or not an earlier reclassification hearing is warranted"), .review, 15085⟩,
  -- The inmate shall be informed of the Superintendent or designee’s decision in writing by institutional personnel.
  ⟨.duty, "The inmate", .yes, .no, "be informed of the Superintendent or designee’s decision in writing by institutional personnel", [], (.fact "be informed of the Superintendent or designee’s decision in writing by institutional personnel"), .review, 15086⟩,
  -- (2) Process. The CPO periodically reviews the inmate’s custody level and compliance with the personalized program plan through the Internal Classification Status Review process, as described in 103 CMR 420.08(2)(a) through (c):
  ⟨.statement, "", .yes, .no, "(2) Process. The CPO periodically reviews the inmate’s custody level and compliance with the personalized program plan through the Internal Classification Status Review process, as described in 103 CMR 420.08(2)(a) through (c):", [], (.fact "(2) Process. The CPO periodically reviews the inmate’s custody level and compliance with the personalized program plan through the Internal Classification Status Review process, as described in 103 CMR 420.08(2)(a) through (c):"), .nonoperative, 15087⟩,
  -- (a) The CPO shall do the following as part of an Internal Classification Status Review: 1.
  ⟨.duty, "The CPO", .yes, .no, "do the following as part of an Internal Classification Status Review: 1", [], (.fact "do the following as part of an Internal Classification Status Review: 1"), .review, 15088⟩,
  -- Update the inmate’s Objective Point Base Notification Form;
  ⟨.statement, "", .yes, .no, "Update the inmate’s Objective Point Base Notification Form;", [], (.fact "Update the inmate’s Objective Point Base Notification Form;"), .nonoperative, 15089⟩,
  -- 2. Verify the receipt of all documents per 103 DOC 417: Criminal History Records Information, OV, and adjustment information on present and, when applicable, prior incarcerations/awaiting trial;
  ⟨.statement, "", .yes, .no, "2. Verify the receipt of all documents per 103 DOC 417: Criminal History Records Information, OV, and adjustment information on present and, when applicable, prior incarcerations/awaiting trial;", [], (.fact "2. Verify the receipt of all documents per 103 DOC 417: Criminal History Records Information, OV, and adjustment information on present and, when applicable, prior incarcerations/awaiting trial;"), .nonoperative, 15090⟩,
  -- 3. Review the inmate’s criminal history as updated by Criminal History Records Information staff in accordance with the 103 DOC 417.00: Criminal History Records Information, available at: http://www.mass.gov/eopss/law-enforcement-and-cj/prisons/doc-policies;
  ⟨.statement, "", .yes, .no, "3. Review the inmate’s criminal history as updated by Criminal History Records Information staff in accordance with the 103 DOC 417.00: Criminal History Records Information, available at: http://www.mass.gov/eopss/law-enforcement-and-cj/prisons/doc-policies;", [], (.fact "3. Review the inmate’s criminal history as updated by Criminal History Records Information staff in accordance with the 103 DOC 417.00: Criminal History Records Information, available at: http://www.mass.gov/eopss/law-enforcement-and-cj/prisons/doc-policies;"), .nonoperative, 15091⟩,
  -- 4. Review work and housing evaluations, disciplinary history, and segregation placements;
  ⟨.statement, "", .yes, .no, "4. Review work and housing evaluations, disciplinary history, and segregation placements;", [], (.fact "4. Review work and housing evaluations, disciplinary history, and segregation placements;"), .nonoperative, 15092⟩,
  -- 5. The assigned CPO shall complete a risk/needs assessment for each inmate who scores moderate or high in either the Risk of Violence or Risk of Recidivism scale.
  ⟨.duty, "5. The assigned CPO", .yes, .no, "complete a risk/needs assessment for each inmate who scores moderate or high in either the Risk of Violence or Risk of Recidivism scale", [], (.fact "complete a risk/needs assessment for each inmate who scores moderate or high in either the Risk of Violence or Risk of Recidivism scale"), .review, 15093⟩,
  -- The risk/needs assessment shall be completed upon transfer from the reception center during orientation at the receiving facility.
  ⟨.duty, "The risk/needs assessment", (.fact "upon transfer from the reception center during orientation at the receiving facility"), .no, "be completed", [], (.fact "be completed"), .review, 15094⟩,
  -- 6 Review and update (if applicable) the inmate’s personalized program plan and the inmate’s compliance with same.
  ⟨.statement, "", .yes, .no, "6 Review and update (if applicable) the inmate’s personalized program plan and the inmate’s compliance with same.", [], (.fact "6 Review and update (if applicable) the inmate’s personalized program plan and the inmate’s compliance with same."), .nonoperative, 15095⟩,
  -- An inmate’s personalized program plan shall be reviewed within 14 days of admission at Minimum and Pre-release and every six months thereafter.
  ⟨.duty, "An inmate’s personalized program plan", .yes, .no, "be reviewed within 14 days of admission at Minimum and Pre-release and every six months thereafter", [⟨"within 14 days",.le,14,1,"day"⟩], (.fact "be reviewed within 14 days of admission at Minimum and Pre-release and every six months thereafter"), .review, 15096⟩,
  -- A review of the personalized program plan shall also occur 60 days prior to an inmate’s release.
  ⟨.duty, "A review of the personalized program plan", .yes, .no, "also occur 60 days prior to an inmate’s release", [], (.fact "also occur 60 days prior to an inmate’s release"), .review, 15097⟩,
  -- (b) Scheduling Reclassification Board Hearings.
  ⟨.statement, "", .yes, .no, "(b) Scheduling Reclassification Board Hearings.", [], (.fact "(b) Scheduling Reclassification Board Hearings."), .nonoperative, 15098⟩
]
def art781p1 : Array Rule := #[
  -- If a review of the inmate’s objective classification form and factors noted in 103 CMR 420.08(1) and (2), indicates the need for a transfer (higher, lower or lateral), the Institutional Director of Classification or designee shall schedule a classification hearing by a three person board in accordance with 103 CMR 420.07(1) and (3)(a) through (k).
  ⟨.duty, "indicates the need for a transfer (higher, lower or lateral), the Institutional Director of Classification or designee", (.fact "If a review of the inmate’s objective classification form and factors noted in 103 CMR 420.08(1) and (2)"), .no, "schedule a classification hearing by a three person board in accordance with 103 CMR 420.07(1) and (3)(a) through (k)", [], (.fact "schedule a classification hearing by a three person board in accordance with 103 CMR 420.07(1) and (3)(a) through (k)"), .review, 15099⟩,
  -- Once this classification hearing by a three person board has been scheduled, the reclassification process shall follow the process in accordance with 103 CMR 420.07.
  ⟨.duty, "Once this classification hearing by a three person board has been scheduled, the reclassification process", .yes, .no, "follow the process in accordance with 103 CMR 420.07", [], (.fact "follow the process in accordance with 103 CMR 420.07"), .review, 15100⟩,
  -- (c) Recommendations and Reclassification Dates.
  ⟨.statement, "", .yes, .no, "(c) Recommendations and Reclassification Dates.", [], (.fact "(c) Recommendations and Reclassification Dates."), .nonoperative, 15101⟩,
  -- The CPO shall make recommendations and enter the results of the Internal Classification Status Review into IMS.
  ⟨.duty, "The CPO", .yes, .no, "make recommendations and enter the results of the Internal Classification Status Review into IMS", [], (.fact "make recommendations and enter the results of the Internal Classification Status Review into IMS"), .review, 15102⟩,
  -- The Institutional Director of Classification or designee shall approve, modify or deny recommendations made by the CPO and the next reclassification date will be established which shall not exceed six months where a discretionary override was used, and one year in all other cases.
  ⟨.duty, "The Institutional Director of Classification or designee", (.fact "where a discretionary override was used, and one year in all other cases"), .no, "approve, modify or deny recommendations made by the CPO and the next reclassification date will be established which shall not exceed six months", [⟨"shall not exceed six months",.le,6,1,"month"⟩], (.fact "approve, modify or deny recommendations made by the CPO and the next reclassification date will be established which shall not exceed six months"), .review, 15103⟩,
  -- Shorter reclassification dates should be established for inmates when it is anticipated that their status may change;
  ⟨.permission, "Shorter reclassification dates should be established for inmates", (.fact "when it is anticipated that their status"), .no, "change", [], (.fact "change"), .review, 15104⟩,
  -- and for those inmates approaching parole and/or release.
  ⟨.statement, "", .yes, .no, "and for those inmates approaching parole and/or release.", [], (.fact "and for those inmates approaching parole and/or release."), .nonoperative, 15105⟩,
  -- The inmate shall be notified verbally of the Internal Classification Status Review results and thereafter in writing by receiving a copy of the decision page.
  ⟨.duty, "The inmate", .yes, .no, "be notified verbally of the Internal Classification Status Review results and thereafter in writing by receiving a copy of the decision page", [], (.fact "be notified verbally of the Internal Classification Status Review results and thereafter in writing by receiving a copy of the decision page"), .review, 15106⟩,
  -- (3) Inmate Appeal. Where an inmate disagrees with the CPO Recommendation, supports a CPO Recommendation made, or waives the appeal process, the inmate or legal representative shall complete the Inmate Placement Request/Appeal Form, and shall submit the completed Form to the inmate’s assigned CPO within five business days of written notification of the review results.
  ⟨.duty, "Inmate Appeal. supports a CPO Recommendation made, or waives the appeal process, the inmate or legal representative", (.fact "Where an inmate disagrees with the CPO Recommendation"), .no, "complete the Inmate Placement Request/Appeal Form, and shall submit the completed Form to the inmate’s assigned CPO within five business days of written notification of the review results", [⟨"within five business days",.le,5,1,"business day"⟩], (.both (.fact "complete the Inmate Placement Request/Appeal Form,") (.fact "submit the completed Form to the inmate’s assigned CPO within five business days of written notification of the review results")), .review, 15107⟩,
  -- The Inmate Placement Request/Appeal Form shall not be accepted after five business days have elapsed unless otherwise approved by the Institutional Director of Classification or designee.
  ⟨.ban, "The Inmate Placement Request/Appeal Form", .yes, (.fact "unless otherwise approved by the Institutional Director of Classification or designee"), "be accepted after five business days have elapsed", [], (.fact "be accepted after five business days have elapsed"), .review, 15108⟩,
  -- Upon receipt of the Inmate Placement Request/Appeal Form, the CPO shall enter the information into IMS.
  ⟨.duty, "the CPO", (.fact "Upon receipt of the Inmate Placement Request/Appeal Form"), .no, "enter the information into IMS", [], (.fact "enter the information into IMS"), .draft, 15109⟩,
  -- The Superintendent or designee (the designee shall not be the Institutional Director of Classification) shall be the reviewing authority for appeals of Internal Classification Status Reviews.
  ⟨.construction, "The Superintendent or designee (the designee", .yes, .no, "be the Institutional Director of Classification) shall be the reviewing authority for appeals of Internal Classification Status Reviews", [], (.fact "be the Institutional Director of Classification) shall be the reviewing authority for appeals of Internal Classification Status Reviews"), .review, 15110⟩,
  -- His or her decision is final and cannot be appealed.
  ⟨.ban, "His or her decision is final and", .yes, .no, "be appealed", [], (.fact "be appealed"), .review, 15111⟩,
  -- (4) Pre-classification Transfer. An initial or reclassification hearing shall normally occur before an inmate’s transfer.
  ⟨.duty, "Pre-classification Transfer. An initial or reclassification hearing", .yes, .no, "normally occur before an inmate’s transfer", [], (.fact "normally occur before an inmate’s transfer"), .review, 15112⟩,
  -- Inmates may be transferred prior to a classification hearing whenever:
  ⟨.permission, "Inmates", (.fact "whenever"), .no, "be transferred prior to a classification hearing", [], (.fact "be transferred prior to a classification hearing"), .review, 15113⟩,
  -- (a) an inmate is being investigated for possible disciplinary offenses;
  ⟨.statement, "", .yes, .no, "(a) an inmate is being investigated for possible disciplinary offenses;", [], (.fact "(a) an inmate is being investigated for possible disciplinary offenses;"), .nonoperative, 15114⟩,
  -- (b) an inmate is charged with a disciplinary offense;
  ⟨.statement, "", .yes, .no, "(b) an inmate is charged with a disciplinary offense;", [], (.fact "(b) an inmate is charged with a disciplinary offense;"), .nonoperative, 15115⟩,
  -- (c) an inmate is found guilty of a disciplinary offense;
  ⟨.statement, "", .yes, .no, "(c) an inmate is found guilty of a disciplinary offense;", [], (.fact "(c) an inmate is found guilty of a disciplinary offense;"), .nonoperative, 15116⟩,
  -- (d) security issues exist; (e) an inmate fails to meet preconditions of the current placement;
  ⟨.statement, "", .yes, .no, "(d) security issues exist; (e) an inmate fails to meet preconditions of the current placement;", [], (.fact "(d) security issues exist; (e) an inmate fails to meet preconditions of the current placement;"), .nonoperative, 15117⟩,
  -- (f) an inmate has a change in medical or mental health status;
  ⟨.statement, "", .yes, .no, "(f) an inmate has a change in medical or mental health status;", [], (.fact "(f) an inmate has a change in medical or mental health status;"), .nonoperative, 15118⟩,
  -- or (g) otherwise as deemed necessary or appropriate by the Commissioner or designee.
  ⟨.statement, "", .yes, .no, "or (g) otherwise as deemed necessary or appropriate by the Commissioner or designee.", [], (.fact "or (g) otherwise as deemed necessary or appropriate by the Commissioner or designee."), .nonoperative, 15119⟩,
  -- Pre-classification transfers shall be approved by the Commissioner or designee prior to their occurrence.
  ⟨.duty, "Pre-classification transfers", .yes, .no, "be approved by the Commissioner or designee prior to their occurrence", [], (.fact "be approved by the Commissioner or designee prior to their occurrence"), .review, 15120⟩,
  -- The receiving institution shall be responsible for conducting a hearing in accordance with 103 CMR 420.07(1) and (2), which shall normally be held within 20 business days of such a transfer.
  ⟨.duty, "The receiving institution", .yes, .no, "be responsible for conducting a hearing in accordance with 103 CMR 420.07(1) and (2), which shall normally be held within 20 business days of such a transfer", [⟨"within 20 business days",.le,20,1,"business day"⟩], (.fact "be responsible for conducting a hearing in accordance with 103 CMR 420.07(1) and (2), which shall normally be held within 20 business days of such a transfer"), .review, 15121⟩,
  -- However, where an investigation is pending or necessary information is otherwise unavailable due to ongoing administrative processes, the hearing may be postponed until completion of the pending matter.
  ⟨.permission, "However, the hearing", (.fact "where an investigation is pending or necessary information is otherwise unavailable due to ongoing administrative processes"), .no, "be postponed until completion of the pending matter", [], (.fact "be postponed until completion of the pending matter"), .review, 15122⟩
]
def art781p2 : Array Rule := #[
  -- In cases where the hearing has been delayed, a hearing will be scheduled as soon as possible, but no later than 90 days from transfer when the board shall proceed on the basis of all available information.
  ⟨.duty, "In cases a hearing will be scheduled as soon as possible, but no later than 90 days from transfer", (.both (.fact "where the hearing has been delayed") (.fact "when the board")), .no, "proceed on the basis of all available information", [⟨"no later than 90 days",.le,90,1,"day"⟩], (.fact "proceed on the basis of all available information"), .review, 15123⟩
]
def art781 : Article := ⟨781,"103 CMR 420.08",(art781p0 ++ (art781p1 ++ art781p2))⟩

-- 103 CMR 420.09 https://www.mass.gov/regulations/103-CMR-42000-classification
def art782p0 : Array Rule := #[
  -- All Department Review Boards shall be held in accordance with 103 CMR 420.07 and 420.08.
  ⟨.duty, "All Department Review Boards", .yes, .no, "be held in accordance with 103 CMR 420.07 and 420.08", [], (.fact "be held in accordance with 103 CMR 420.07 and 420.08"), .review, 15124⟩
]
def art782 : Article := ⟨782,"103 CMR 420.09",art782p0⟩

-- 103 CMR 420.10 https://www.mass.gov/regulations/103-CMR-42000-classification
def art783p0 : Array Rule := #[
  -- (1) All procedural time limits set forth in 103 CMR 420.00 are directory and may be waived by the Superintendent or the Commissioner or their designees.
  ⟨.permission, "All procedural time limits set forth in 103 CMR 420.00 are directory and", .yes, .no, "be waived by the Superintendent or the Commissioner or their designees", [], (.fact "be waived by the Superintendent or the Commissioner or their designees"), .review, 15125⟩,
  -- (2) Initial classification and reclassification may be delayed when:
  ⟨.permission, "Initial classification and reclassification", (.fact "when"), .no, "be delayed", [], (.fact "be delayed"), .review, 15126⟩,
  -- (a) an inmate is on remand status;
  ⟨.statement, "", .yes, .no, "(a) an inmate is on remand status;", [], (.fact "(a) an inmate is on remand status;"), .nonoperative, 15127⟩,
  -- (b) an inmate is being held on an Interstate Agreement on Detainers (IAD);
  ⟨.statement, "", .yes, .no, "(b) an inmate is being held on an Interstate Agreement on Detainers (IAD);", [], (.fact "(b) an inmate is being held on an Interstate Agreement on Detainers (IAD);"), .nonoperative, 15128⟩,
  -- (c) an inmate is admitted to an infirmary or hospital;
  ⟨.statement, "", .yes, .no, "(c) an inmate is admitted to an infirmary or hospital;", [], (.fact "(c) an inmate is admitted to an infirmary or hospital;"), .nonoperative, 15129⟩,
  -- (d) an inmate is awaiting medical clearance;
  ⟨.statement, "", .yes, .no, "(d) an inmate is awaiting medical clearance;", [], (.fact "(d) an inmate is awaiting medical clearance;"), .nonoperative, 15130⟩,
  -- (e) an inmate is admitted to a state hospital or the Massachusetts Treatment Center;
  ⟨.statement, "", .yes, .no, "(e) an inmate is admitted to a state hospital or the Massachusetts Treatment Center;", [], (.fact "(e) an inmate is admitted to a state hospital or the Massachusetts Treatment Center;"), .nonoperative, 15131⟩,
  -- or (f) an inmate is awaiting action on SMU status.
  ⟨.statement, "", .yes, .no, "or (f) an inmate is awaiting action on SMU status.", [], (.fact "or (f) an inmate is awaiting action on SMU status."), .nonoperative, 15132⟩,
  -- (3) The CPO must review the inmate as soon as the above conditions no longer apply or interfere with classification.
  ⟨.duty, "The CPO", .yes, .no, "review the inmate as soon as the above conditions no longer apply or interfere with classification", [], (.fact "review the inmate as soon as the above conditions no longer apply or interfere with classification"), .review, 15133⟩,
  -- IMS should be used to track and monitor inmate review dates.
  ⟨.procedure, "IMS", .yes, .no, "be used to track and monitor inmate review dates", [], (.fact "be used to track and monitor inmate review dates"), .review, 15134⟩
]
def art783 : Article := ⟨783,"103 CMR 420.10",art783p0⟩

-- 103 CMR 420.11 https://www.mass.gov/regulations/103-CMR-42000-classification
def art784p0 : Array Rule := #[
  -- Whenever an inmate has been approved for transfer through the appropriate classification process, the inmate shall be transferred in accordance with 103 DOC 461: Inmate Transfer, available at: http://www.mass.gov/eopss/law-enforcement-and-cj/prisons/doc-policies.
  ⟨.duty, "the inmate", (.fact "Whenever an inmate has been approved for transfer through the appropriate classification process"), .no, "be transferred in accordance with 103 DOC 461: Inmate Transfer, available at: http://www.mass.gov/eopss/law-enforcement-and-cj/prisons/doc-policies", [], (.fact "be transferred in accordance with 103 DOC 461: Inmate Transfer, available at: http://www.mass.gov/eopss/law-enforcement-and-cj/prisons/doc-policies"), .review, 15135⟩,
  -- Nothing in 103 CMR 420.00 is intended to limit, in any way, the discretion of the Commissioner to transfer an inmate pursuant to M.G.L. c. 127, § 97A.
  ⟨.statement, "", .yes, .no, "Nothing in 103 CMR 420.00 is intended to limit, in any way, the discretion of the Commissioner to transfer an inmate pursuant to M.G.L. c. 127, § 97A.", [], (.fact "Nothing in 103 CMR 420.00 is intended to limit, in any way, the discretion of the Commissioner to transfer an inmate pursuant to M.G.L. c. 127, § 97A."), .nonoperative, 15136⟩
]
def art784 : Article := ⟨784,"103 CMR 420.11",art784p0⟩

-- 103 CMR 420.12 https://www.mass.gov/regulations/103-CMR-42000-classification
def art785p0 : Array Rule := #[
  -- The Assistant Deputy Commissioner of Reentry or designee will be responsible for conducting regular audits of the classification system.
  ⟨.procedure, "The Assistant Deputy Commissioner of Reentry or designee", .yes, .no, "be responsible for conducting regular audits of the classification system", [], (.fact "be responsible for conducting regular audits of the classification system"), .review, 15137⟩,
  -- These audits shall include, at a minimum, the override rate, accuracy of IMS generated review dates, appeals and personalized program plan.
  ⟨.inclusion, "These audits", .yes, .no, "at a minimum, the override rate, accuracy of IMS generated review dates, appeals and personalized program plan", [], (.fact "at a minimum, the override rate, accuracy of IMS generated review dates, appeals and personalized program plan"), .review, 15138⟩
]
def art785 : Article := ⟨785,"103 CMR 420.12",art785p0⟩

-- 103 CMR 420.13 https://www.mass.gov/regulations/103-CMR-42000-classification
def art786p0 : Array Rule := #[
  -- (1) State inmates being held in out of state or federal facilities shall be reviewed in accordance with the classification procedures and guidelines of the jurisdictions in which they are being held.
  ⟨.duty, "State inmates being held in out of state or federal facilities", .yes, .no, "be reviewed in accordance with the classification procedures and guidelines of the jurisdictions in which they are being held", [], (.fact "be reviewed in accordance with the classification procedures and guidelines of the jurisdictions in which they are being held"), .review, 15139⟩,
  -- (2) State inmates held in county facilities in Massachusetts may be reviewed in accordance with the classification procedure and guidelines of the jurisdiction in which they are being held or shall be reviewed in accordance with 103 CMR 420.00 to the extent possible given available technology and resources.
  ⟨.permission, "State inmates held in county facilities in Massachusetts", .yes, .no, "be reviewed in accordance with the classification procedure and guidelines of the jurisdiction in which they are being held or shall be reviewed in accordance with 103 CMR 420.00 to the extent possible given available technology and resources", [], (.fact "be reviewed in accordance with the classification procedure and guidelines of the jurisdiction in which they are being held or shall be reviewed in accordance with 103 CMR 420.00 to the extent possible given available technology and resources"), .review, 15140⟩
]
def art786 : Article := ⟨786,"103 CMR 420.13",art786p0⟩

-- 103 CMR 420.14 https://www.mass.gov/regulations/103-CMR-42000-classification
def art787p0 : Array Rule := #[
  -- Whenever, in the opinion of the Commissioner or designee, or the Superintendent of a state correctional facility, an emergency exists which requires suspension of all or part of 103 CMR 420.00, the Commissioner or designee or the Superintendent may authorize such suspension, provided that any suspension lasting more than 48 hours must be approved by the Commissioner.
  ⟨.permission, "in the opinion of the Commissioner or designee, or the Superintendent of a state correctional facility, an emergency exists", (.both (.fact "Whenever") (.both (.fact "provided that any suspension lasting more than 48 hours must be approved by the Commissioner") (.fact "which requires suspension of all or part of 103 CMR 420.00, the Commissioner or designee or the Superintendent"))), .no, "authorize such suspension", [⟨"more than 48 hours",.gt,48,1,"hour"⟩], (.fact "authorize such suspension"), .review, 15141⟩
]
def art787 : Article := ⟨787,"103 CMR 420.14",art787p0⟩

-- 103 CMR 420.15 https://www.mass.gov/regulations/103-CMR-42000-classification
def art788p0 : Array Rule := #[
  -- The Deputy Commissioner of Clinical Services and Reentry shall be responsible for implementing and monitoring 103 CMR 420.00 throughout the Department.
  ⟨.duty, "The Deputy Commissioner of Clinical Services and Reentry", .yes, .no, "be responsible for implementing and monitoring 103 CMR 420.00 throughout the Department", [], (.fact "be responsible for implementing and monitoring 103 CMR 420.00 throughout the Department"), .review, 15142⟩,
  -- The Superintendent of each correctional institution shall be responsible for implementing and monitoring compliance with 103 CMR 420.00 within the institution.
  ⟨.duty, "The Superintendent of each correctional institution", .yes, .no, "be responsible for implementing and monitoring compliance with 103 CMR 420.00 within the institution", [], (.fact "be responsible for implementing and monitoring compliance with 103 CMR 420.00 within the institution"), .review, 15143⟩
]
def art788 : Article := ⟨788,"103 CMR 420.15",art788p0⟩

-- 103 CMR 420.16 https://www.mass.gov/regulations/103-CMR-42000-classification
def art789p0 : Array Rule := #[
  -- 103 CMR 420.00 shall be reviewed at least annually by the Commissioner or a designee.
  ⟨.duty, "103 CMR 420.00", .yes, .no, "be reviewed at least annually by the Commissioner or a designee", [], (.fact "be reviewed at least annually by the Commissioner or a designee"), .review, 15144⟩,
  -- The party or parties conducting the review shall develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner’s written approval and shall become effective pursuant to applicable law.
  ⟨.duty, "The party or parties conducting the review", .yes, .no, "develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner’s written approval and shall become effective pursuant to applicable law", [], (.fact "develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner’s written approval and shall become effective pursuant to applicable law"), .review, 15145⟩
]
def art789 : Article := ⟨789,"103 CMR 420.16",art789p0⟩

-- 103 CMR 420.17 https://www.mass.gov/regulations/103-CMR-42000-classification
def art790p0 : Array Rule := #[
  -- If an article, section, subsection, sentence, clause or phrase of 103 CMR 420.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner, or otherwise inoperative, such decision shall not affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 420.00.
  ⟨.ban, "section, subsection, sentence, clause or phrase of 103 CMR 420.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner, or otherwise inoperative, such decision", (.fact "If an article"), .no, "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 420.00", [], (.fact "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 420.00"), .review, 15146⟩,
  -- REGULATORY AUTHORITY 103 CMR 420.00: M.G.L. c. 124, §§ 1(c), (f), (g), (q);
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 420.00: M.G.L. c. 124, §§ 1(c), (f), (g), (q);", [], (.fact "REGULATORY AUTHORITY 103 CMR 420.00: M.G.L. c. 124, §§ 1(c), (f), (g), (q);"), .nonoperative, 15147⟩,
  -- c. 127, §§ 20, 49a, 97 and 97A.
  ⟨.statement, "", .yes, .no, "c. 127, §§ 20, 49a, 97 and 97A.", [], (.fact "c. 127, §§ 20, 49a, 97 and 97A."), .nonoperative, 15148⟩
]
def art790 : Article := ⟨790,"103 CMR 420.17",art790p0⟩

-- 103 CMR 421.01 https://www.mass.gov/regulations/103-CMR-42100-department-segregation-units
def art791p0 : Array Rule := #[
  -- The purpose of 130 CMR 421.000 is to establish rules whereby an inmate may be confined to a DepartmentalSegregationUnit because his continued presence in a general institutionpopulationwould be detrimental to the program of the institution.
  ⟨.permission, "The purpose of 130 CMR 421.000 is to establish rules whereby an inmate", .yes, .no, "be confined to a DepartmentalSegregationUnit because his continued presence in a general institutionpopulationwould be detrimental to the program of the institution", [], (.fact "be confined to a DepartmentalSegregationUnit because his continued presence in a general institutionpopulationwould be detrimental to the program of the institution"), .review, 15149⟩
]
def art791 : Article := ⟨791,"103 CMR 421.01",art791p0⟩

-- 103 CMR 421.02 https://www.mass.gov/regulations/103-CMR-42100-department-segregation-units
def art792p0 : Array Rule := #[
  -- 103 CMR 421.000 is issued pursuant to M.G.L. c. 124, §§ 1(b) and (q) and M.G.L. c. 127, § 39.
  ⟨.statement, "", .yes, .no, "103 CMR 421.000 is issued pursuant to M.G.L. c. 124, §§ 1(b) and (q) and M.G.L. c. 127, § 39.", [], (.fact "103 CMR 421.000 is issued pursuant to M.G.L. c. 124, §§ 1(b) and (q) and M.G.L. c. 127, § 39."), .nonoperative, 15150⟩
]
def art792 : Article := ⟨792,"103 CMR 421.02",art792p0⟩

-- 103 CMR 421.03 https://www.mass.gov/regulations/103-CMR-42100-department-segregation-units
def art793p0 : Array Rule := #[
  -- Except for 103 CMR 420.00, this order cancels all previous Commissioner's bulletins or other departmental or institutional references regarding transfer and release of inmates from departmental segregation units and procedures for the operation of such units.
  ⟨.repeal, "this order", .yes, (.fact "Except for 103 CMR 420.00"), "all previous Commissioner's bulletins or other departmental or institutional references regarding transfer and release of inmates from departmental segregation units and procedures for the operation of such units", [], (.fact "all previous Commissioner's bulletins or other departmental or institutional references regarding transfer and release of inmates from departmental segregation units and procedures for the operation of such units"), .review, 15151⟩
]
def art793 : Article := ⟨793,"103 CMR 421.03",art793p0⟩

-- 103 CMR 421.04 https://www.mass.gov/regulations/103-CMR-42100-department-segregation-units
def art794p0 : Array Rule := #[
  -- 103 CMR 421.000 shall be applicable to all state correctional facilities.
  ⟨.duty, "103 CMR 421.000", .yes, .no, "be applicable to all state correctional facilities", [], (.fact "be applicable to all state correctional facilities"), .review, 15152⟩
]
def art794 : Article := ⟨794,"103 CMR 421.04",art794p0⟩

-- 103 CMR 421.05 https://www.mass.gov/regulations/103-CMR-42100-department-segregation-units
def art795p0 : Array Rule := #[
  -- This policy shall be maintained within the Central Policy File of the Department and shall be accessible to all Department Employees.
  ⟨.duty, "This policy", .yes, .no, "be maintained within the Central Policy File of the Department and shall be accessible to all Department Employees", [], (.both (.fact "be maintained within the Central Policy File of the Department") (.fact "be accessible to all Department Employees")), .review, 15153⟩,
  -- A copy of this policy shall also be maintained in each Superintendent's Central Policy File, and at each inmate library.
  ⟨.duty, "A copy of this policy", .yes, .no, "also be maintained in each Superintendent's Central Policy File, and at each inmate library", [], (.fact "also be maintained in each Superintendent's Central Policy File, and at each inmate library"), .review, 15154⟩
]
def art795 : Article := ⟨795,"103 CMR 421.05",art795p0⟩

-- 103 CMR 421.06 https://www.mass.gov/regulations/103-CMR-42100-department-segregation-units
def art796p0 : Array Rule := #[
  -- Awaiting Action in Restrictive Confinement - A restricted area or areasdesignated by a superintendent or by the Commissioner in which an inmate who has been referred to the DSU Board or is awaiting a final transfer decision by theCommissioner regarding placement in DSU may be confined.
  ⟨.permission, "Awaiting Action in Restrictive Confinement - A restricted area or areasdesignated by a superintendent or by the Commissioner in", (.fact "which an inmate who has been referred to the DSU Board or is awaiting a final transfer decision by theCommissioner regarding placement in DSU"), .no, "be confined", [], (.fact "be confined"), .review, 15155⟩,
  -- An inmate who has been classified to a DSU but is awaiting placement in a DSU may also be temporarily housed in this area.
  ⟨.permission, "An inmate", (.fact "who has been classified to a DSU but is awaiting placement in a DSU"), .no, "also be temporarily housed in this area", [], (.fact "also be temporarily housed in this area"), .review, 15156⟩,
  -- An awaiting action area shall not be used as a substitute for a DSU.
  ⟨.ban, "An awaiting action area", .yes, .no, "be used as a substitute for a DSU", [], (.fact "be used as a substitute for a DSU"), .review, 15157⟩,
  -- Correction Counselor - A non-clinical case manager assigned to a unit or otherwise distinct population of the Department of Correction.
  ⟨.statement, "", .yes, .no, "Correction Counselor - A non-clinical case manager assigned to a unit or otherwise distinct population of the Department of Correction.", [], (.fact "Correction Counselor - A non-clinical case manager assigned to a unit or otherwise distinct population of the Department of Correction."), .nonoperative, 15158⟩,
  -- Commissioner - The Commissioner of Correction.
  ⟨.statement, "", .yes, .no, "Commissioner - The Commissioner of Correction.", [], (.fact "Commissioner - The Commissioner of Correction."), .nonoperative, 15159⟩,
  -- Departmental Segregation Unit [DSU] - An area or areas ina state correctionalfacility designated by the Commissioner for any inmate segregated pursuant to 103 CMR 421.09 through 421.17.
  ⟨.statement, "", .yes, .no, "Departmental Segregation Unit [DSU] - An area or areas ina state correctionalfacility designated by the Commissioner for any inmate segregated pursuant to 103 CMR 421.09 through 421.17.", [], (.fact "Departmental Segregation Unit [DSU] - An area or areas ina state correctionalfacility designated by the Commissioner for any inmate segregated pursuant to 103 CMR 421.09 through 421.17."), .nonoperative, 15160⟩,
  -- DSU Board - A board appointed by the Commissioner for a definite or indefinite term and consisting of three members, one of whom he shall designate as chairperson.
  ⟨.duty, "DSU Board - A board appointed by the Commissioner for a definite or indefinite term and consisting of three members, one of whom he", .yes, .no, "designate as chairperson", [], (.fact "designate as chairperson"), .draft, 15161⟩,
  -- Once appointed, the board is empoweredtorecommend an inmate for placement in a DSU or another Massachusetts or out-of-state institution regardless of his location.
  ⟨.statement, "", .yes, .no, "Once appointed, the board is empoweredtorecommend an inmate for placement in a DSU or another Massachusetts or out-of-state institution regardless of his location.", [], (.fact "Once appointed, the board is empoweredtorecommend an inmate for placement in a DSU or another Massachusetts or out-of-state institution regardless of his location."), .nonoperative, 15162⟩,
  -- Substantial Evidence - Evidence on which reasonable persons are accustomed to rely in the conduct of serious affairs.
  ⟨.statement, "", .yes, .no, "Substantial Evidence - Evidence on which reasonable persons are accustomed to rely in the conduct of serious affairs.", [], (.fact "Substantial Evidence - Evidence on which reasonable persons are accustomed to rely in the conduct of serious affairs."), .nonoperative, 15163⟩,
  -- Superintendent - The chief administrative officer of a state correctional institution.
  ⟨.statement, "", .yes, .no, "Superintendent - The chief administrative officer of a state correctional institution.", [], (.fact "Superintendent - The chief administrative officer of a state correctional institution."), .nonoperative, 15164⟩,
  -- Weekday - Monday through Friday, excluding holidays.
  ⟨.statement, "", .yes, .no, "Weekday - Monday through Friday, excluding holidays.", [], (.fact "Weekday - Monday through Friday, excluding holidays."), .nonoperative, 15165⟩
]
def art796 : Article := ⟨796,"103 CMR 421.06",art796p0⟩

-- 103 CMR 421.07 https://www.mass.gov/regulations/103-CMR-42100-department-segregation-units
def art797p0 : Array Rule := #[
  -- (1) An inmate may be referred to a DSU Board for possible transfer to a DSU by the Commissioner or his designee if there is a reasonable basis to believe that the inmate satisfies the criteria set forth in 103 CMR 421.09.
  ⟨.permission, "An inmate", (.fact "if there is a reasonable basis to believe that the inmate satisfies the criteria set forth in 103 CMR 421.09"), .no, "be referred to a DSU Board for possible transfer to a DSU by the Commissioner or his designee", [], (.fact "be referred to a DSU Board for possible transfer to a DSU by the Commissioner or his designee"), .review, 15166⟩,
  -- A referral to, or placement in, a DSU is not permitted for disciplinary reasons.
  ⟨.ban, "A referral to, or placement in, a DSU", .yes, .no, "for disciplinary reasons", [], (.fact "for disciplinary reasons"), .review, 15167⟩,
  -- (2) Notwithstanding any rule or regulation of the Department to the contrary, an inmate shall not be referred to a DSU board for committing a specific punishable offense unless a disciplinary board has found him guilty of such offense and has imposed a sanction pursuant to 103 CMR 430.00: Disciplinary Proceedings.
  ⟨.ban, "an inmate", (.fact "Notwithstanding any rule or regulation of the Department to the contrary"), (.fact "unless a disciplinary board has found him guilty of such offense and has imposed a sanction pursuant to 103 CMR 430.00: Disciplinary Proceedings"), "be referred to a DSU board for committing a specific punishable offense", [], (.fact "be referred to a DSU board for committing a specific punishable offense"), .review, 15168⟩
]
def art797 : Article := ⟨797,"103 CMR 421.07",art797p0⟩

-- 103 CMR 421.08 https://www.mass.gov/regulations/103-CMR-42100-department-segregation-units
def art798p0 : Array Rule := #[
  -- (1) At the discretion of the Superintendent or his designee, an inmate who has been referred to a DSU board pursuant to 103 CMR 421.07 or is awaiting a final transfer decision by the Commissioner regarding placement in a DSU may be placed on awaiting action in restrictive confinement at the institution where he is then confined, or transferred to another Massachusetts institution or an out-of-state institution prior to his DSU hearing.
  ⟨.permission, "At the discretion of the Superintendent or his designee, an inmate", (.both (.fact "where he is then confined, or transferred to another Massachusetts institution or an out-of-state institution prior to his DSU hearing") (.fact "who has been referred to a DSU board pursuant to 103 CMR 421.07 or is awaiting a final transfer decision by the Commissioner regarding placement in a DSU")), .no, "be placed on awaiting action in restrictive confinement at the institution", [], (.fact "be placed on awaiting action in restrictive confinement at the institution"), .review, 15169⟩,
  -- (2) Placement on awaiting action in restrictive confinement may never be a substitute for placement in a DSU.
  ⟨.permission, "Placement on awaiting action in restrictive confinement", .yes, .no, "never be a substitute for placement in a DSU", [], (.fact "never be a substitute for placement in a DSU"), .draft, 15170⟩,
  -- (3) An inmate must be afforded a segregation unit hearing or released within 15 days after placement in awaiting action in restrictive confinement.
  ⟨.duty, "An inmate", .yes, .no, "be afforded a segregation unit hearing or released within 15 days after placement in awaiting action in restrictive confinement", [⟨"within 15 days",.le,15,1,"day"⟩], (.fact "be afforded a segregation unit hearing or released within 15 days after placement in awaiting action in restrictive confinement"), .review, 15171⟩,
  -- However, when a prisoner who is in awaiting action is under investigation for a possible disciplinary offense or has been charged with a disciplinary offense, this period may be extended to 30 days.
  ⟨.permission, "However, this period", (.fact "when a prisoner who is in awaiting action is under investigation for a possible disciplinary offense or has been charged with a disciplinary offense"), .no, "be extended to 30 days", [], (.fact "be extended to 30 days"), .review, 15172⟩,
  -- The foregoing time limits of this paragraph may be exceeded only in extraordinary circumstances, and for no longer than necessary.
  ⟨.permission, "The foregoing time limits of this paragraph", .yes, .no, "be exceeded only in extraordinary circumstances, and for no longer than necessary", [], (.fact "be exceeded only in extraordinary circumstances, and for no longer than necessary"), .review, 15173⟩,
  -- Whenever an inmate has spent 15 days on awaiting action inrestrictive confinement, he shall be immediately reviewed, and every 15 days thereafter.
  ⟨.duty, "he", (.fact "Whenever an inmate has spent 15 days on awaiting action inrestrictive confinement"), .no, "be immediately reviewed, and every 15 days thereafter", [], (.fact "be immediately reviewed, and every 15 days thereafter"), .review, 15174⟩,
  -- If his retention in awaiting action is approved by the Commissioner or his designee, the decision shall be in writing and anexplanationofthe decision shall be served on the inmate, which shall include an estimate of how much longer he will remain in awaiting action in restrictive confinement and the reason(s) why.
  ⟨.duty, "the decision", (.fact "If his retention in awaiting action is approved by the Commissioner or his designee"), .no, "be in writing and anexplanationofthe decision shall be served on the inmate, which shall include an estimate of how much longer he will remain in awaiting action in restrictive confinement and the reason(s) why", [], (.fact "be in writing and anexplanationofthe decision shall be served on the inmate, which shall include an estimate of how much longer he will remain in awaiting action in restrictive confinement and the reason(s) why"), .review, 15175⟩,
  -- Any time spent in awaiting action beyond the above-stated 15 or 30 day time limits shall be credited to the period of the inmate's DSU confinement.
  ⟨.duty, "Any time spent in awaiting action beyond the above-stated 15 or 30 day time limits", .yes, .no, "be credited to the period of the inmate's DSU confinement", [], (.fact "be credited to the period of the inmate's DSU confinement"), .review, 15176⟩
]
def art798 : Article := ⟨798,"103 CMR 421.08",art798p0⟩

-- 103 CMR 421.09 https://www.mass.gov/regulations/103-CMR-42100-department-segregation-units
def art799p0 : Array Rule := #[
  -- An inmate may be placed or retained in a DSU only after a finding by the Commissioner based on substantial evidence that, if confined in the general population of any state correctional facility:
  ⟨.permission, "An inmate", (.fact "if confined in the general population of any state correctional facility"), .no, "be placed or retained in a DSU only after a finding by the Commissioner based on substantial evidence that", [], (.fact "be placed or retained in a DSU only after a finding by the Commissioner based on substantial evidence that"), .review, 15177⟩,
  -- (1) The inmate poses a substantial threat to the safety of others;
  ⟨.statement, "", .yes, .no, "(1) The inmate poses a substantial threat to the safety of others;", [], (.fact "(1) The inmate poses a substantial threat to the safety of others;"), .nonoperative, 15178⟩,
  -- or (2) The inmate poses a substantial threat of damaging or destroying property;
  ⟨.statement, "", .yes, .no, "or (2) The inmate poses a substantial threat of damaging or destroying property;", [], (.fact "or (2) The inmate poses a substantial threat of damaging or destroying property;"), .nonoperative, 15179⟩,
  -- or (3) The inmate poses a substantial threat to the operation of a state correctional facility.
  ⟨.statement, "", .yes, .no, "or (3) The inmate poses a substantial threat to the operation of a state correctional facility.", [], (.fact "or (3) The inmate poses a substantial threat to the operation of a state correctional facility."), .nonoperative, 15180⟩,
  -- An inmate may be placed or retained in a segregation unit only for administrative, and not for disciplinary, reasons.
  ⟨.permission, "An inmate", .yes, .no, "be placed or retained in a segregation unit only for administrative, and not for disciplinary, reasons", [], (.fact "be placed or retained in a segregation unit only for administrative, and not for disciplinary, reasons"), .review, 15181⟩
]
def art799 : Article := ⟨799,"103 CMR 421.09",art799p0⟩

-- 103 CMR 421.10 https://www.mass.gov/regulations/103-CMR-42100-department-segregation-units
def art800p0 : Array Rule := #[
  -- (1) Within five weekdays of the referral of an inmate to a DSU board, the inmate's correction counselor shall prepare, provide the board, and serve on the inmate a written referral summary which shall include the following:
  ⟨.duty, "the inmate's correction counselor", (.fact "Within five weekdays of the referral of an inmate to a DSU board"), .no, "prepare, provide the board, and serve on the inmate a written referral summary which shall include the following", [], (.fact "prepare, provide the board, and serve on the inmate a written referral summary which shall include the following"), .review, 15182⟩,
  -- (a) the specific aspects of the inmate's record or other information which the board may consider.
  ⟨.permission, "the specific aspects of the inmate's record or other information", (.fact "which the board"), .no, "consider", [], (.fact "consider"), .review, 15183⟩,
  -- These may include the inmate's disciplinary record, past criminalrecord, prisonrecords frompast institutionalization, psychological makeup, involvement in criminal activity while incarcerated, attitude toward authority, institutional record on work assignments, adjustment to institutional programs, willingness and ability to live with other inmates, record ofviolent reactions to stressful situations, habitual conduct or language of a type likely to cause difficult management problems, outstanding criminal investigations.
  ⟨.permission, "These", .yes, .no, "include the inmate's disciplinary record, past criminalrecord, prisonrecords frompast institutionalization, psychological makeup, involvement in criminal activity while incarcerated, attitude toward authority, institutional record on work assignments, adjustment to institutional programs, willingness and ability to live with other inmates, record ofviolent reactions to stressful situations, habitual conduct or language of a type likely to cause difficult management problems, outstanding criminal investigations", [], (.fact "include the inmate's disciplinary record, past criminalrecord, prisonrecords frompast institutionalization, psychological makeup, involvement in criminal activity while incarcerated, attitude toward authority, institutional record on work assignments, adjustment to institutional programs, willingness and ability to live with other inmates, record ofviolent reactions to stressful situations, habitual conduct or language of a type likely to cause difficult management problems, outstanding criminal investigations"), .review, 15184⟩,
  -- (b) the names of any witnesses whom the presenting officer may call to testify;
  ⟨.permission, "the names of any witnesses whom the presenting officer", .yes, .no, "call to testify", [], (.fact "call to testify"), .review, 15185⟩,
  -- and (c) copies of any documents which will be introduced.
  ⟨.procedure, "and (c) copies of any documents", (.fact "which"), .no, "be introduced", [], (.fact "be introduced"), .review, 15186⟩,
  -- (2) The inmate shall be served with a Notice of Referral in the form set forth in Appendix A.
  ⟨.duty, "The inmate", .yes, .no, "be served with a Notice of Referral in the form set forth in Appendix A", [], (.fact "be served with a Notice of Referral in the form set forth in Appendix A"), .review, 15187⟩,
  -- The Notice of Referral shall be accompanied by the following: a Referral Summary and its supporting documents;
  ⟨.duty, "The Notice of Referral", .yes, .no, "be accompanied by the following: a Referral Summary and its supporting documents", [], (.fact "be accompanied by the following: a Referral Summary and its supporting documents"), .review, 15188⟩,
  -- the Powers of the Board and Procedures To Be Followed;
  ⟨.statement, "", .yes, .no, "the Powers of the Board and Procedures To Be Followed;", [], (.fact "the Powers of the Board and Procedures To Be Followed;"), .nonoperative, 15189⟩,
  -- a Request for Representation and/or Witnesses form;
  ⟨.statement, "", .yes, .no, "a Request for Representation and/or Witnesses form;", [], (.fact "a Request for Representation and/or Witnesses form;"), .nonoperative, 15190⟩,
  -- and, a Waiver of 72 Hour Notice and/or Waiver of Appearance form.
  ⟨.statement, "", .yes, .no, "and, a Waiver of 72 Hour Notice and/or Waiver of Appearance form.", [], (.fact "and, a Waiver of 72 Hour Notice and/or Waiver of Appearance form."), .nonoperative, 15191⟩,
  -- (3) Written notice ofthe hearingmust be givento the inmate, and upon request to his representative, at least 72 hours before the hearing.
  ⟨.statement, "", .yes, .no, "(3) Written notice ofthe hearingmust be givento the inmate, and upon request to his representative, at least 72 hours before the hearing.", [⟨"at least 72 hours",.ge,72,1,"hour"⟩], (.fact "(3) Written notice ofthe hearingmust be givento the inmate, and upon request to his representative, at least 72 hours before the hearing."), .nonoperative, 15192⟩,
  -- (4) The hearing shall be held within a reasonable time.
  ⟨.duty, "The hearing", .yes, .no, "be held within a reasonable time", [], (.fact "be held within a reasonable time"), .review, 15193⟩,
  -- The board may continue the hearing at its discretionwithnotice to the inmate.
  ⟨.permission, "The board", .yes, .no, "continue the hearing at its discretionwithnotice to the inmate", [], (.fact "continue the hearing at its discretionwithnotice to the inmate"), .draft, 15194⟩,
  -- The inmate shall be entitled to one continuance for good cause if made in writing and submitted to a staffperson at least 24 hours in advance of the scheduled hearing.
  ⟨.right, "The inmate", (.fact "if made in writing and submitted to a staffperson at least 24 hours in advance of the scheduled hearing"), .no, "one continuance for good cause", [⟨"at least 24 hours",.ge,24,1,"hour"⟩], (.fact "one continuance for good cause"), .review, 15195⟩,
  -- (5) The inmate may waive his right to 72 hours notice of the hearing and/or his right to appear before the board.
  ⟨.permission, "The inmate", .yes, .no, "waive his right to 72 hours notice of the hearing and/or his right to appear before the board", [], (.fact "waive his right to 72 hours notice of the hearing and/or his right to appear before the board"), .review, 15196⟩,
  -- Any such waiver shall be documented, and the hearing may proceed accordingly.
  ⟨.duty, "Any such waiver", .yes, .no, "be documented, and the hearing may proceed accordingly", [], (.fact "be documented, and the hearing may proceed accordingly"), .review, 15197⟩,
  -- (6) If the inmate wishes to be represented by an attorney or law student or have certain witnesses testify, he shall complete the appropriate request form and submit it to a staffperson within 24 hours of receiving it.
  ⟨.duty, "he", (.fact "If the inmate wishes to be represented by an attorney or law student or have certain witnesses testify"), .no, "complete the appropriate request form and submit it to a staffperson within 24 hours of receiving it", [⟨"within 24 hours",.le,24,1,"hour"⟩], (.fact "complete the appropriate request form and submit it to a staffperson within 24 hours of receiving it"), .review, 15198⟩,
  -- The staffperson who receives such a completed request shall deliver it to the correctional counselor before the close of his tour of duty.
  ⟨.duty, "The staffperson", (.fact "who receives such a completed request"), .no, "deliver it to the correctional counselor before the close of his tour of duty", [], (.fact "deliver it to the correctional counselor before the close of his tour of duty"), .review, 15199⟩,
  -- The failure of an inmate to submit the completed request form may, in the discretion of the board chairperson, constitute a waiver of the inmate's rights to call witnesses and/or to be represented at the hearing.
  ⟨.permission, "The failure of an inmate to submit the completed request form", .yes, .no, "in the discretion of the board chairperson, constitute a waiver of the inmate's rights to call witnesses and/or to be represented at the hearing", [], (.fact "in the discretion of the board chairperson, constitute a waiver of the inmate's rights to call witnesses and/or to be represented at the hearing"), .review, 15200⟩
]
def art800 : Article := ⟨800,"103 CMR 421.10",art800p0⟩

-- 103 CMR 421.11 https://www.mass.gov/regulations/103-CMR-42100-department-segregation-units
def art801p0 : Array Rule := #[
  -- (1) Prior to the hearing, the inmate's correctional counselor shall be available to discuss all aspects of the written referral summary, and all matters which may be relevant to the DSU hearing.
  ⟨.duty, "Prior to the hearing, the inmate's correctional counselor", .yes, .no, "be available to discuss all aspects of the written referral summary, and all matters which may be relevant to the DSU hearing", [], (.fact "be available to discuss all aspects of the written referral summary, and all matters which may be relevant to the DSU hearing"), .review, 15201⟩,
  -- The correctional counselor shall also provide upon request those portions of the inmate's file which may be disclosed consistent with 103 CMR 157.00: Access to and Dissemination of Evaluative Information.
  ⟨.duty, "The correctional counselor", (.fact "upon request those portions of the inmate's file which may be disclosed consistent with 103 CMR 157.00: Access to and Dissemination of Evaluative Information"), .no, "also provide", [], (.fact "also provide"), .review, 15202⟩,
  -- (2) The inmate may be represented by an attorney or a law student at the hearing.
  ⟨.permission, "The inmate", .yes, .no, "be represented by an attorney or a law student at the hearing", [], (.fact "be represented by an attorney or a law student at the hearing"), .review, 15203⟩,
  -- It shall be the inmate's responsibility to secure such representation and he shall be allowed to make, or have made on his behalf, any telephone call(s) necessary for that purpose.
  ⟨.construction, "It", .yes, .no, "be the inmate's responsibility to secure such representation and he shall be allowed to make, or have made on his behalf, any telephone call(s) necessary for that purpose", [], (.fact "be the inmate's responsibility to secure such representation and he shall be allowed to make, or have made on his behalf, any telephone call(s) necessary for that purpose"), .review, 15204⟩,
  -- An inmate's representative may thereafter request a continuance.
  ⟨.permission, "An inmate's representative", .yes, .no, "thereafter request a continuance", [], (.fact "thereafter request a continuance"), .draft, 15205⟩,
  -- The correctional counselor shall make a reasonable effort, but shall not be obligated, to schedule a hearing in accordance with the scheduling requirements of the representative.
  ⟨.duty, "The correctional counselor", .yes, .no, "make a reasonable effort, but shall not be obligated, to schedule a hearing in accordance with the scheduling requirements of the representative", [], (.fact "make a reasonable effort, but shall not be obligated, to schedule a hearing in accordance with the scheduling requirements of the representative"), .review, 15206⟩,
  -- The inmate's representative shall be entitled to make an amended request for the presence of witnesses, provided that in ordinary circumstances such an amended request is communicated to the correctional counselor one weekday prior to the scheduled time for the hearing.
  ⟨.right, "The inmate's representative", (.fact "provided that in ordinary circumstances such an amended request is communicated to the correctional counselor one weekday prior to the scheduled time for the hearing"), .no, "make an amended request for the presence of witnesses", [], (.fact "make an amended request for the presence of witnesses"), .review, 15207⟩,
  -- (3) When an inmate is illiterate or non-English speaking, or when the issues presented are complex, the correctional counselor shall recommend, and the Superintendent shall appoint, a staff member to assist the inmate in preparing and presenting the inmate's position at the hearing if the inmate is unable to secure legal representation.
  ⟨.duty, "or the correctional counselor", (.both (.fact "When an inmate is illiterate or non-English speaking") (.both (.fact "when the issues presented are complex") (.fact "if the inmate is unable to secure legal representation"))), .no, "recommend, and the Superintendent shall appoint, a staff member to assist the inmate in preparing and presenting the inmate's position at the hearing", [], (.fact "recommend, and the Superintendent shall appoint, a staff member to assist the inmate in preparing and presenting the inmate's position at the hearing"), .review, 15208⟩,
  -- (4) An inmate shall be permitted to request that the board record the hearing and the board shall then do so.
  ⟨.duty, "An inmate", .yes, .no, "be permitted to request that the board record the hearing and the board shall then do so", [], (.fact "be permitted to request that the board record the hearing and the board shall then do so"), .review, 15209⟩,
  -- At the close of the hearing, the tape shall be delivered to the Superintendent or his designee for safekeeping.
  ⟨.duty, "At the close of the hearing, the tape", .yes, .no, "be delivered to the Superintendent or his designee for safekeeping", [], (.fact "be delivered to the Superintendent or his designee for safekeeping"), .review, 15210⟩,
  -- The inmate or his representative shall have access to the tape for reference, and upon request shall be provided with a duplicate tape at the inmate's expense, or if the inmate is indigent at no charge.
  ⟨.duty, "The inmate or his representative", (.either (.fact "upon request shall be provided with a duplicate tape at the inmate's expense,") (.fact "if the inmate is indigent at no charge")), .no, "have access to the tape for reference, and", [], (.fact "have access to the tape for reference, and"), .review, 15211⟩,
  -- The duplicate tape may be made either at the hearing or thereafter from the original tape.
  ⟨.permission, "The duplicate tape", .yes, .no, "be made either at the hearing or thereafter from the original tape", [], (.fact "be made either at the hearing or thereafter from the original tape"), .review, 15212⟩,
  -- Tapes shall be held in safekeeping for one year or until a duplicate has beenprovided to the inmate or his representative, whichever is shorter.
  ⟨.duty, "Tapes", .yes, .no, "be held in safekeeping for one year or until a duplicate has beenprovided to the inmate or his representative, whichever is shorter", [], (.fact "be held in safekeeping for one year or until a duplicate has beenprovided to the inmate or his representative, whichever is shorter"), .review, 15213⟩,
  -- In no event shall tapes be held for a period shorter than required by the Records Conservation Board, M.G.L. c. 66.
  ⟨.duty, "In no event", .yes, .no, "tapes be held for a period shorter than required by the Records Conservation Board, M.G.L. c. 66", [], (.fact "tapes be held for a period shorter than required by the Records Conservation Board, M.G.L. c. 66"), .draft, 15214⟩
]
def art801 : Article := ⟨801,"103 CMR 421.11",art801p0⟩

-- 103 CMR 421.12 https://www.mass.gov/regulations/103-CMR-42100-department-segregation-units
def art802p0 : Array Rule := #[
  -- (1) The chairperson of the DSU board shall govern the conduct of every phase of a hearing before the board including, but not limited to, the application of 103 CMR 421.000 and the conduct of all parties before the board.
  ⟨.duty, "The chairperson of the DSU board", .yes, .no, "govern the conduct of every phase of a hearing before the board including, but not limited to, the application of 103 CMR 421.000 and the conduct of all parties before the board", [], (.fact "govern the conduct of every phase of a hearing before the board including, but not limited to, the application of 103 CMR 421.000 and the conduct of all parties before the board"), .review, 15215⟩,
  -- (2) The members of the DSU board shall be impartial.
  ⟨.duty, "The members of the DSU board", .yes, .no, "be impartial", [], (.fact "be impartial"), .review, 15216⟩,
  -- The inmate may challenge the impartiality of any member of the board at the beginning of the hearing.
  ⟨.permission, "The inmate", .yes, .no, "challenge the impartiality of any member of the board at the beginning of the hearing", [], (.fact "challenge the impartiality of any member of the board at the beginning of the hearing"), .draft, 15217⟩,
  -- The inmate shall address his objection to the chairperson and shall state his reasons for believing the board member not to be impartial.
  ⟨.duty, "The inmate", .yes, .no, "address his objection to the chairperson and shall state his reasons for believing the board member not to be impartial", [], (.both (.fact "address his objection to the chairperson") (.fact "state his reasons for believing the board member not to be impartial")), .review, 15218⟩,
  -- The chairperson shall determine if the inmate has stated substantial reasons to support his claimunless the inmate challenges the impartialityof the chairperson, in which case the other, unchallenged member or members of the board shall determine if the inmate has stated a substantial reason to support the claim.
  ⟨.duty, "The chairperson", (.fact "if the inmate has stated substantial reasons to support his claimunless the inmate challenges the impartialityof the chairperson, in which case the other, unchallenged member or members of the board shall determine if the inmate has stated a substantial reason to support the claim"), .no, "determine", [], (.fact "determine"), .review, 15219⟩,
  -- A substantial reason would be, for example, where a member ofthe board has witnessed an event in issue.
  ⟨.statement, "", .yes, .no, "A substantial reason would be, for example, where a member ofthe board has witnessed an event in issue.", [], (.fact "A substantial reason would be, for example, where a member ofthe board has witnessed an event in issue."), .nonoperative, 15220⟩,
  -- If a member has been removed from the board, theCommissioner or hisdesignee shall designate a replacement as soon as practicable.
  ⟨.duty, "theCommissioner or hisdesignee", (.fact "If a member has been removed from the board"), .no, "designate a replacement as soon as practicable", [], (.fact "designate a replacement as soon as practicable"), .draft, 15221⟩,
  -- (3) The DSU board shall not be bound by the rules of evidence observed by the courts of the Commonwealth.
  ⟨.ban, "The DSU board", .yes, .no, "be bound by the rules of evidence observed by the courts of the Commonwealth", [], (.fact "be bound by the rules of evidence observed by the courts of the Commonwealth"), .review, 15222⟩,
  -- (4) All parties, counsel, witnesses and other persons present at a hearingshallconduct themselves in a professional manner consistent with the standards of decorum commonly observed in the courts of the Commonwealth.
  ⟨.statement, "", .yes, .no, "(4) All parties, counsel, witnesses and other persons present at a hearingshallconduct themselves in a professional manner consistent with the standards of decorum commonly observed in the courts of the Commonwealth.", [], (.fact "(4) All parties, counsel, witnesses and other persons present at a hearingshallconduct themselves in a professional manner consistent with the standards of decorum commonly observed in the courts of the Commonwealth."), .nonoperative, 15223⟩,
  -- The chairperson may take whatever actions are appropriate and necessary to insure the proper conduct of any participant.
  ⟨.permission, "The chairperson", .yes, .no, "take whatever actions are appropriate and necessary to insure the proper conduct of any participant", [], (.fact "take whatever actions are appropriate and necessary to insure the proper conduct of any participant"), .review, 15224⟩,
  -- (5) All findings of fact and any decision shall be made upon a majority vote of the board.
  ⟨.duty, "All findings of fact and any decision", (.fact "upon a majority vote of the board"), .no, "be made", [], (.fact "be made"), .review, 15225⟩,
  -- (6) Only members of the DSU board shall be present during the deliberations and other executive sessions of the board, except as provided for in 103 CMR 421.14.
  ⟨.duty, "Only members of the DSU board", .yes, (.fact "except as provided for in 103 CMR 421.14"), "be present during the deliberations and other executive sessions of the board", [], (.fact "be present during the deliberations and other executive sessions of the board"), .review, 15226⟩
]
def art802 : Article := ⟨802,"103 CMR 421.12",art802p0⟩

-- 103 CMR 421.13 https://www.mass.gov/regulations/103-CMR-42100-department-segregation-units
def art803p0 : Array Rule := #[
  -- (1) The chairperson shall conduct a fact finding hearing at whichtime the correctionalcounselor may testify and submit, personally or through other witnesses, written, oral or physical evidence.
  ⟨.duty, "The chairperson", .yes, .no, "conduct a fact finding hearing at whichtime the correctionalcounselor may testify and submit, personally or through other witnesses, written, oral or physical evidence", [], (.fact "conduct a fact finding hearing at whichtime the correctionalcounselor may testify and submit, personally or through other witnesses, written, oral or physical evidence"), .review, 15227⟩,
  -- At the discretion of the chairperson, the hearing may be continued in order to call additional witnesses who will be disclosed to the inmate at the time of the continuance.
  ⟨.permission, "At the discretion of the chairperson, the hearing", .yes, .no, "be continued in order to call additional witnesses who will be disclosed to the inmate at the time of the continuance", [], (.fact "be continued in order to call additional witnesses who will be disclosed to the inmate at the time of the continuance"), .review, 15228⟩,
  -- All evidence considered by the board shall be introduced in the presence of the inmate except informant information, which shall be introduced in accordance with the provisions of 103 CMR 421.14.
  ⟨.duty, "All evidence considered by the board", .yes, (.fact "except informant information, which shall be introduced in accordance with the provisions of 103 CMR 421.14"), "be introduced in the presence of the inmate", [], (.fact "be introduced in the presence of the inmate"), .review, 15229⟩,
  -- (2) The inmate shall be allowed to confront and cross-examine the correctional counselor or any witness presented, with the exception of informants as provided in 103 CMR 421.14.
  ⟨.duty, "The inmate", .yes, .no, "be allowed to confront and cross-examine the correctional counselor or any witness presented, with the exception of informants as provided in 103 CMR 421.14", [], (.fact "be allowed to confront and cross-examine the correctional counselor or any witness presented, with the exception of informants as provided in 103 CMR 421.14"), .review, 15230⟩,
  -- Specific inquiry may be limited, however, as to matters which the chairperson deems:
  ⟨.permission, "Specific inquiry", .yes, .no, "be limited, however, as to matters which the chairperson deems", [], (.fact "be limited, however, as to matters which the chairperson deems"), .review, 15231⟩,
  -- (a) Hazardous to personal safety or institutional security;
  ⟨.statement, "", .yes, .no, "(a) Hazardous to personal safety or institutional security;", [], (.fact "(a) Hazardous to personal safety or institutional security;"), .nonoperative, 15232⟩,
  -- (b) Irrelevant to placement or retention of the inmate in the DSU;
  ⟨.statement, "", .yes, .no, "(b) Irrelevant to placement or retention of the inmate in the DSU;", [], (.fact "(b) Irrelevant to placement or retention of the inmate in the DSU;"), .nonoperative, 15233⟩,
  -- (c) Cumulative or repetitive. In the discretion of the chairperson, testimony may be deemed cumulative or repetitive if contained in the record of a prior DSU hearing or disciplinary hearing, or if capable of having been introduced at a disciplinary hearing.
  ⟨.permission, "Cumulative or repetitive. In the discretion of the chairperson, testimony", (.either (.fact "if contained in the record of a prior DSU hearing or disciplinary hearing,") (.fact "if capable of having been introduced at a disciplinary hearing")), .no, "be deemed cumulative or repetitive", [], (.fact "be deemed cumulative or repetitive"), .review, 15234⟩,
  -- Testimony shall be accepted as relevant ifit relates to the inmate's recent good conduct, or to any circumstances which tend to explain or mitigate conduct which the board is considering.
  ⟨.duty, "Testimony", .yes, .no, "be accepted as relevant ifit relates to the inmate's recent good conduct, or to any circumstances which tend to explain or mitigate conduct which the board is considering", [], (.fact "be accepted as relevant ifit relates to the inmate's recent good conduct, or to any circumstances which tend to explain or mitigate conduct which the board is considering"), .review, 15235⟩,
  -- (3) The inmate shall be allowed to testify and submit, personally or through other witnesses, written, oral, or physical evidence, subjectto the limitations set forth in 103 CMR 421.13(2)(a) through (c) and the availability of the requested witness(es).
  ⟨.duty, "The inmate", .yes, .no, "be allowed to testify and submit, personally or through other witnesses, written, oral, or physical evidence, subjectto the limitations set forth in 103 CMR 421.13(2)(a) through (c) and the availability of the requested witness(es)", [], (.fact "be allowed to testify and submit, personally or through other witnesses, written, oral, or physical evidence, subjectto the limitations set forth in 103 CMR 421.13(2)(a) through (c) and the availability of the requested witness(es)"), .review, 15236⟩,
  -- A witness shall be deemed available unless absent for a prolonged period of time due to illness, vacation, authorized absence, or other good cause.
  ⟨.construction, "A witness", .yes, (.fact "unless absent for a prolonged period of time due to illness, vacation, authorized absence, or other good cause"), "shall be deemed available", [], (.fact "shall be deemed available"), .review, 15237⟩,
  -- In the event an inmate's witness(es) or line of inquiry is excluded, the inmate shall be permitted to state the substance of the expected testimony.
  ⟨.duty, "In the event an inmate's witness(es) or line of inquiry is excluded, the inmate", .yes, .no, "be permitted to state the substance of the expected testimony", [], (.fact "be permitted to state the substance of the expected testimony"), .review, 15238⟩,
  -- The board shall incorporate in its written report a summary of the expected testimony and the board's reasons for the exclusion orlimitation.
  ⟨.duty, "The board", .yes, .no, "incorporate in its written report a summary of the expected testimony and the board's reasons for the exclusion orlimitation", [], (.fact "incorporate in its written report a summary of the expected testimony and the board's reasons for the exclusion orlimitation"), .review, 15239⟩,
  -- Whenevera Superintendent or other staff member has submitted to the board a recommendation as to DSU confinement, the inmate is entitled to call that person(s) to the hearing for questioning before the board.
  ⟨.right, "Whenevera Superintendent or other staff member has submitted to the board a recommendation as to DSU confinement, the inmate", .yes, .no, "call that person(s) to the hearing for questioning before the board", [], (.fact "call that person(s) to the hearing for questioning before the board"), .review, 15240⟩,
  -- (4) The inmate may present an oral and/or written statement as to why he should be permitted to remain in, or return to, the general institutional population.
  ⟨.permission, "The inmate", .yes, .no, "present an oral and/or written statement as to why he should be permitted to remain in, or return to, the general institutional population", [], (.fact "present an oral and/or written statement as to why he should be permitted to remain in, or return to, the general institutional population"), .review, 15241⟩,
  -- (5) Where a request for an inmate or other witness(es) has been refused pursuant to 103 CMR 421.13(2)(a), the inmate shall be provided assistance with obtaining an affidavit from the requested witness(es).
  ⟨.duty, "the inmate", (.fact "Where a request for an inmate or other witness(es) has been refused pursuant to 103 CMR 421.13(2)(a)"), .no, "be provided assistance with obtaining an affidavit from the requested witness(es)", [], (.fact "be provided assistance with obtaining an affidavit from the requested witness(es)"), .review, 15242⟩
]
def art803 : Article := ⟨803,"103 CMR 421.13",art803p0⟩

-- 103 CMR 421.14 https://www.mass.gov/regulations/103-CMR-42100-department-segregation-units
def art804p0 : Array Rule := #[
  -- The DSU board may consider documentary evidence or testimony involving informant information which is not introduced in the presence ofthe inmate or his representative.
  ⟨.permission, "The DSU board", .yes, .no, "consider documentary evidence or testimony involving informant information which is not introduced in the presence ofthe inmate or his representative", [], (.fact "consider documentary evidence or testimony involving informant information which is not introduced in the presence ofthe inmate or his representative"), .review, 15243⟩,
  -- The board is not required to interview the informant in person, and may receive the informant's evidence as oral or written hearsay.
  ⟨.permission, "The board is not required to interview the informant in person, and", .yes, .no, "receive the informant's evidence as oral or written hearsay", [], (.fact "receive the informant's evidence as oral or written hearsay"), .review, 15244⟩,
  -- Such evidence may be considered only if the board has:
  ⟨.permission, "Such evidence", (.fact "only if the board has"), .no, "be considered", [], (.fact "be considered"), .review, 15245⟩,
  -- (1) Made a finding that the informant is reliable and that the information is credible.
  ⟨.statement, "", .yes, .no, "(1) Made a finding that the informant is reliable and that the information is credible.", [], (.fact "(1) Made a finding that the informant is reliable and that the information is credible."), .nonoperative, 15246⟩,
  -- This finding shall be included in the record and shall contain the following information:
  ⟨.duty, "This finding", .yes, .no, "be included in the record and shall contain the following information", [], (.both (.fact "be included in the record") (.fact "contain the following information")), .review, 15247⟩,
  -- (a) the facts upon which the board based its conclusion that the informant was reliable and that the information was credible;
  ⟨.statement, "", .yes, .no, "(a) the facts upon which the board based its conclusion that the informant was reliable and that the information was credible;", [], (.fact "(a) the facts upon which the board based its conclusion that the informant was reliable and that the information was credible;"), .nonoperative, 15248⟩,
  -- (b) any evidence tending to impeach the informant's credibility;
  ⟨.statement, "", .yes, .no, "(b) any evidence tending to impeach the informant's credibility;", [], (.fact "(b) any evidence tending to impeach the informant's credibility;"), .nonoperative, 15249⟩,
  -- and (c) a statement of the information provided by the informant which is as specific as possible.
  ⟨.statement, "", .yes, .no, "and (c) a statement of the information provided by the informant which is as specific as possible.", [], (.fact "and (c) a statement of the information provided by the informant which is as specific as possible."), .nonoperative, 15250⟩,
  -- No information need be provided which would create a substantial risk of disclosing the identity of the informant.
  ⟨.statement, "", .yes, .no, "No information need be provided which would create a substantial risk of disclosing the identity of the informant.", [], (.fact "No information need be provided which would create a substantial risk of disclosing the identity of the informant."), .nonoperative, 15251⟩,
  -- The statement shall demonstrate that the informant had personal knowledge of the information provided.
  ⟨.duty, "The statement", .yes, .no, "demonstrate that the informant had personal knowledge of the information provided", [], (.fact "demonstrate that the informant had personal knowledge of the information provided"), .draft, 15252⟩,
  -- (2) Made a finding that the disclosure of the documentary evidence or testimony provided by the informant to the inmate or his representative would create a substantial risk of harm to the informant, to any other person, or to the security of the institution.
  ⟨.statement, "", .yes, .no, "(2) Made a finding that the disclosure of the documentary evidence or testimony provided by the informant to the inmate or his representative would create a substantial risk of harm to the informant, to any other person, or to the security of the institution.", [], (.fact "(2) Made a finding that the disclosure of the documentary evidence or testimony provided by the informant to the inmate or his representative would create a substantial risk of harm to the informant, to any other person, or to the security of the institution."), .nonoperative, 15253⟩,
  -- This finding shall be included in the record.
  ⟨.duty, "This finding", .yes, .no, "be included in the record", [], (.fact "be included in the record"), .review, 15254⟩
]
def art804 : Article := ⟨804,"103 CMR 421.14",art804p0⟩

-- 103 CMR 421.15 https://www.mass.gov/regulations/103-CMR-42100-department-segregation-units
def art805p0 : Array Rule := #[
  -- (1) After the close of the presentation of the evidence, the DSU board shall meet in executive session to decide whether to recommend that the Commissioner remove the inmate from the general institutional populationand placehiminanotherMassachusetts or out-of-state facility, or place or retain the inmate in the DSU.
  ⟨.duty, "the DSU board", (.fact "After the close of the presentation of the evidence"), .no, "meet in executive session to decide whether to recommend that the Commissioner remove the inmate from the general institutional populationand placehiminanotherMassachusetts or out-of-state facility, or place or retain the inmate in the DSU", [], (.fact "meet in executive session to decide whether to recommend that the Commissioner remove the inmate from the general institutional populationand placehiminanotherMassachusetts or out-of-state facility, or place or retain the inmate in the DSU"), .review, 15255⟩,
  -- A recommendation to place or retainthe inmate inthe DSU shallbe based on substantial evidence that, if confined in the general population of any state correctional facility, the inmate would pose a substantialthreat as set forth in 103 CMR 421.09(1)(a) through (c).
  ⟨.statement, "", .yes, .no, "A recommendation to place or retainthe inmate inthe DSU shallbe based on substantial evidence that, if confined in the general population of any state correctional facility, the inmate would pose a substantialthreat as set forth in 103 CMR 421.09(1)(a) through (c).", [], (.fact "A recommendation to place or retainthe inmate inthe DSU shallbe based on substantial evidence that, if confined in the general population of any state correctional facility, the inmate would pose a substantialthreat as set forth in 103 CMR 421.09(1)(a) through (c)."), .nonoperative, 15256⟩,
  -- The board shall thereafter return and orally notify the inmate of its decision.
  ⟨.duty, "The board", .yes, .no, "thereafter return and orally notify the inmate of its decision", [], (.fact "thereafter return and orally notify the inmate of its decision"), .review, 15257⟩,
  -- (2) Within two weekdays after the hearing, the board shall serve a written decision on the inmate.
  ⟨.duty, "the board", (.fact "Within two weekdays after the hearing"), .no, "serve a written decision on the inmate", [], (.fact "serve a written decision on the inmate"), .review, 15258⟩,
  -- The written decision shall contain the following:
  ⟨.duty, "The written decision", .yes, .no, "contain the following", [], (.fact "contain the following"), .review, 15259⟩,
  -- (a) A description of the specific evidence relied upon;
  ⟨.statement, "", .yes, .no, "(a) A description of the specific evidence relied upon;", [], (.fact "(a) A description of the specific evidence relied upon;"), .nonoperative, 15260⟩,
  -- (b) A particularized statement of the reason(s) for the decision.
  ⟨.statement, "", .yes, .no, "(b) A particularized statement of the reason(s) for the decision.", [], (.fact "(b) A particularized statement of the reason(s) for the decision."), .nonoperative, 15261⟩,
  -- The statement shall explainwhy the placement or retention of the inmate in a DSU is for administrative and not disciplinary reasons;
  ⟨.duty, "The statement", .yes, .no, "explainwhy the placement or retention of the inmate in a DSU is for administrative and not disciplinary reasons", [], (.fact "explainwhy the placement or retention of the inmate in a DSU is for administrative and not disciplinary reasons"), .review, 15262⟩,
  -- (c) If placement or retention in a DSU is contemplated: 1. a conditional release date based on the specific aspects of the inmate's record and other information on which the recommendation is based, including any mitigating information.
  ⟨.statement, "", .yes, .no, "(c) If placement or retention in a DSU is contemplated: 1. a conditional release date based on the specific aspects of the inmate's record and other information on which the recommendation is based, including any mitigating information.", [], (.fact "(c) If placement or retention in a DSU is contemplated: 1. a conditional release date based on the specific aspects of the inmate's record and other information on which the recommendation is based, including any mitigating information."), .nonoperative, 15263⟩,
  -- Conditional release dates shall not exceed six months except in the most extraordinary circumstances.
  ⟨.ban, "Conditional release dates", .yes, (.fact "except in the most extraordinary circumstances"), "exceed six months", [⟨"shall not exceed six months",.le,6,1,"month"⟩], (.fact "exceed six months"), .draft, 15264⟩,
  -- The information may include the factors set forth in 103 CMR 421.10(1)(a);
  ⟨.permission, "The information", .yes, .no, "include the factors set forth in 103 CMR 421.10(1)(a)", [], (.fact "include the factors set forth in 103 CMR 421.10(1)(a)"), .review, 15265⟩,
  -- and 2. conditions that are specifically related to the administrative reasons for the placement or retention.
  ⟨.statement, "", .yes, .no, "and 2. conditions that are specifically related to the administrative reasons for the placement or retention.", [], (.fact "and 2. conditions that are specifically related to the administrative reasons for the placement or retention."), .nonoperative, 15266⟩,
  -- If the inmate meets these conditions he shall be released from the DSU unless a new DSU referral has been made.
  ⟨.duty, "", (.fact "If the inmate meets these conditions he"), (.fact "unless a new DSU referral has been made"), "be released from the DSU", [], (.fact "be released from the DSU"), .review, 15267⟩,
  -- Conditions may include the inmate's successful participation in specified counseling or evaluation programs, his completion of work assignments, remaining free of disciplinary reports, cooperation with correctional personnel, and maintenance of cell and sanitation standards;
  ⟨.permission, "Conditions", .yes, .no, "include the inmate's successful participation in specified counseling or evaluation programs, his completion of work assignments, remaining free of disciplinary reports, cooperation with correctional personnel, and maintenance of cell and sanitation standards", [], (.fact "include the inmate's successful participation in specified counseling or evaluation programs, his completion of work assignments, remaining free of disciplinary reports, cooperation with correctional personnel, and maintenance of cell and sanitation standards"), .review, 15268⟩,
  -- (d) Where the board has considered informant information, the findings required by 103 CMR 421.14;
  ⟨.statement, "", .yes, .no, "(d) Where the board has considered informant information, the findings required by 103 CMR 421.14;", [], (.fact "(d) Where the board has considered informant information, the findings required by 103 CMR 421.14;"), .nonoperative, 15269⟩,
  -- and (e) A notice of the inmate's right to appeal and to submit written objections within five days of the inmate's receipt of the board's written decision.
  ⟨.statement, "", .yes, .no, "and (e) A notice of the inmate's right to appeal and to submit written objections within five days of the inmate's receipt of the board's written decision.", [], (.fact "and (e) A notice of the inmate's right to appeal and to submit written objections within five days of the inmate's receipt of the board's written decision."), .nonoperative, 15270⟩,
  -- Any appeal and objections should be addressed to the Associate Commissioner of Programs, Treatment and Classification, and submitted by the inmate or his representative to a staffperson.
  ⟨.procedure, "Any appeal and objections", .yes, .no, "be addressed to the Associate Commissioner of Programs, Treatment and Classification, and submitted by the inmate or his representative to a staffperson", [], (.fact "be addressed to the Associate Commissioner of Programs, Treatment and Classification, and submitted by the inmate or his representative to a staffperson"), .review, 15271⟩,
  -- The staffperson shall deliver them to the correctional counselor before the close of his tour of duty.
  ⟨.duty, "The staffperson", .yes, .no, "deliver them to the correctional counselor before the close of his tour of duty", [], (.fact "deliver them to the correctional counselor before the close of his tour of duty"), .draft, 15272⟩,
  -- The correctional counselor shall promptly submit the name of any inmate who has filed an appeal to the Associate Commissioner of Programs, Treatment and Classification.
  ⟨.duty, "The correctional counselor", .yes, .no, "promptly submit the name of any inmate who has filed an appeal to the Associate Commissioner of Programs, Treatment and Classification", [], (.fact "promptly submit the name of any inmate who has filed an appeal to the Associate Commissioner of Programs, Treatment and Classification"), .review, 15273⟩
]
def art805 : Article := ⟨805,"103 CMR 421.15",art805p0⟩

-- 103 CMR 421.16 https://www.mass.gov/regulations/103-CMR-42100-department-segregation-units
def art806p0 : Array Rule := #[
  -- No less than five and no more than ten weekdays after the inmate's receipt of the board's recommendation, the Associate Commissioner shall approve the recommendation of the board, or make his own recommendations concerning the placement of the inmate in a DSU and any conditional release date.
  ⟨.ban, "less than five and no more than ten weekdays after the inmate's receipt of the board's recommendation, the Associate Commissioner", .yes, .no, "approve the recommendation of the board, or make his own recommendations concerning the placement of the inmate in a DSU and any conditional release date", [], (.fact "approve the recommendation of the board, or make his own recommendations concerning the placement of the inmate in a DSU and any conditional release date"), .review, 15274⟩,
  -- Any written statement or objections timely filed by the inmate pursuant to 103 CMR 421.15(2)(e) shall be attached to this recommendation.
  ⟨.duty, "Any written statement or objections timely filed by the inmate pursuant to 103 CMR 421.15(2)(e)", .yes, .no, "be attached to this recommendation", [], (.fact "be attached to this recommendation"), .review, 15275⟩
]
def art806 : Article := ⟨806,"103 CMR 421.16",art806p0⟩

-- 103 CMR 421.17 https://www.mass.gov/regulations/103-CMR-42100-department-segregation-units
def art807p0 : Array Rule := #[
  -- Whether or not an appeal has been taken, the Commissioner or his designee shall review and act upon the recommendation of the board within five weekdays after review by the Associate Commissioner of Programs, Treatment, and Classification.
  ⟨.duty, "Whether or not an appeal has been taken, the Commissioner or his designee", (.fact "upon the recommendation of the board within five weekdays after review by the Associate Commissioner of Programs, Treatment, and Classification"), .no, "review and act", [], (.fact "review and act"), .review, 15276⟩,
  -- The Commissioner's action shall be based upon substantial evidence in the record of the hearing.
  ⟨.duty, "The Commissioner's action", (.fact "upon substantial evidence in the record of the hearing"), .no, "be based", [], (.fact "be based"), .review, 15277⟩,
  -- In the event that the Commissioner makes a finding pursuant to 103 CMR 421.09, the Commissioner shall serve upon the inmate a written decision which shall contain the information required by 103 CMR 421.15(2)(a) through (c).
  ⟨.duty, "the Commissioner", (.both (.fact "In the event that the Commissioner makes a finding pursuant to 103 CMR 421.09") (.fact "upon the inmate a written decision which shall contain the information required by 103 CMR 421.15(2)(a) through (c)")), .no, "serve", [], (.fact "serve"), .review, 15278⟩,
  -- The Commissioner may sustain and adopt the recommendation in its entirety, shorten, modify or lengthen the conditional release date, order a rehearing, or entirely reject a recommendation of placement in a DSU or another Massachusetts or out-of-state facility.
  ⟨.permission, "The Commissioner", .yes, .no, "sustain and adopt the recommendation in its entirety, shorten, modify or lengthen the conditional release date, order a rehearing, or entirely reject a recommendation of placement in a DSU or another Massachusetts or out-of-state facility", [], (.fact "sustain and adopt the recommendation in its entirety, shorten, modify or lengthen the conditional release date, order a rehearing, or entirely reject a recommendation of placement in a DSU or another Massachusetts or out-of-state facility"), .review, 15279⟩,
  -- The Commissioner shall specify and explain any aspects of his decision and reasoning which are different from those of the DSU Board.
  ⟨.duty, "The Commissioner", .yes, .no, "specify and explain any aspects of his decision and reasoning which are different from those of the DSU Board", [], (.fact "specify and explain any aspects of his decision and reasoning which are different from those of the DSU Board"), .review, 15280⟩,
  -- If the Commissioner decides that, contrary to the DSU board's recommendation, out-of-state or federal placement is warranted, the Commissioner shall allow the inmate five days from receipt of the Commissioner's written decision in which to file a writtenstatementorobjections pursuant to 103 CMR 421.15(2)(e).
  ⟨.duty, "contrary to the DSU board's recommendation, out-of-state or federal placement is warranted, the Commissioner", (.fact "If the Commissioner decides that"), .no, "allow the inmate five days from receipt of the Commissioner's written decision in which to file a writtenstatementorobjections pursuant to 103 CMR 421.15(2)(e)", [], (.fact "allow the inmate five days from receipt of the Commissioner's written decision in which to file a writtenstatementorobjections pursuant to 103 CMR 421.15(2)(e)"), .review, 15281⟩
]
def art807 : Article := ⟨807,"103 CMR 421.17",art807p0⟩

-- 103 CMR 421.18 https://www.mass.gov/regulations/103-CMR-42100-department-segregation-units
def art808p0 : Array Rule := #[
  -- Every inmate in a DSU shall be reviewed at 90 day intervals in accordance with the standards and procedures set forth in 103 CMR 421.09 through 421.17.
  ⟨.duty, "Every inmate in a DSU", .yes, .no, "be reviewed at 90 day intervals in accordance with the standards and procedures set forth in 103 CMR 421.09 through 421.17", [], (.fact "be reviewed at 90 day intervals in accordance with the standards and procedures set forth in 103 CMR 421.09 through 421.17"), .review, 15282⟩
]
def art808 : Article := ⟨808,"103 CMR 421.18",art808p0⟩

-- 103 CMR 421.19 https://www.mass.gov/regulations/103-CMR-42100-department-segregation-units
def art809p0 : Array Rule := #[
  -- (1) Admission Process. (a) The DSU administrator shall enter into a log book all admissions to the DSU.
  ⟨.duty, "Admission Process. (a) The DSU administrator", .yes, .no, "enter into a log book all admissions to the DSU", [], (.fact "enter into a log book all admissions to the DSU"), .draft, 15283⟩,
  -- Entries shall include the name of each inmate so admitted, his DSU number, the date admitted, and the date of the initial 90 day review as required by 103 CMR 421.18.
  ⟨.inclusion, "Entries", .yes, .no, "the name of each inmate so admitted, his DSU number, the date admitted, and the date of the initial 90 day review as required by 103 CMR 421.18", [], (.fact "the name of each inmate so admitted, his DSU number, the date admitted, and the date of the initial 90 day review as required by 103 CMR 421.18"), .review, 15284⟩,
  -- (b) The DSU administrator or his designee shall open and maintain a file on each inmate who is transferred to a DSU.
  ⟨.duty, "The DSU administrator or his designee", .yes, .no, "open and maintain a file on each inmate who is transferred to a DSU", [], (.fact "open and maintain a file on each inmate who is transferred to a DSU"), .review, 15285⟩,
  -- This file shall contain anymonthlyreviewreports, disciplinary reports, and any other material relating to the inmate during his confinement in the DSU.
  ⟨.duty, "This file", .yes, .no, "contain anymonthlyreviewreports, disciplinary reports, and any other material relating to the inmate during his confinement in the DSU", [], (.fact "contain anymonthlyreviewreports, disciplinary reports, and any other material relating to the inmate during his confinement in the DSU"), .review, 15286⟩,
  -- (2) Monthly Evaluation and Review.
  ⟨.statement, "", .yes, .no, "(2) Monthly Evaluation and Review.", [], (.fact "(2) Monthly Evaluation and Review."), .nonoperative, 15287⟩,
  -- A committee composed of the DSU administrator or his designee, a correctionofficer designated bythe DSU administrator, and the correctional counselor of a particular inmate shall meet with the inmate each month to review his case.
  ⟨.duty, "A committee composed of the DSU administrator or his designee, a correctionofficer designated bythe DSU administrator, and the correctional counselor of a particular inmate", .yes, .no, "meet with the inmate each month to review his case", [], (.fact "meet with the inmate each month to review his case"), .review, 15288⟩,
  -- (a) The committee shall prepare a report after eachmeetingwhichshallinclude a summaryofthe current behavior of the inmate includingdisciplinaryreports, a summary of the program involvement of the inmate, including, for example, education, counseling and recreation activities, and an evaluation of the behavior and attitude of the inmate, and recommendations, if any, for releasing the inmate from the DSU.
  ⟨.duty, "The committee", (.fact "if any, for releasing the inmate from the DSU"), .no, "prepare a report after eachmeetingwhichshallinclude a summaryofthe current behavior of the inmate includingdisciplinaryreports, a summary of the program involvement of the inmate, including, for example, education, counseling and recreation activities, and an evaluation of the behavior and attitude of the inmate, and recommendations", [], (.fact "prepare a report after eachmeetingwhichshallinclude a summaryofthe current behavior of the inmate includingdisciplinaryreports, a summary of the program involvement of the inmate, including, for example, education, counseling and recreation activities, and an evaluation of the behavior and attitude of the inmate, and recommendations"), .review, 15289⟩,
  -- (b) In the event an inmate refuses to attend his monthly review meeting, the committee shall proceed with the evaluation and prepare a written report.
  ⟨.duty, "In the event an inmate refuses to attend his monthly review meeting, the committee", .yes, .no, "proceed with the evaluation and prepare a written report", [], (.fact "proceed with the evaluation and prepare a written report"), .review, 15290⟩,
  -- (c) Upon oral or written request to the DSU administrator, each inmate shall be permitted to review the monthly report of the committee and to take notes or copy information from the report.
  ⟨.duty, "each inmate", (.fact "Upon oral or written request to the DSU administrator"), .no, "be permitted to review the monthly report of the committee and to take notes or copy information from the report", [], (.fact "be permitted to review the monthly report of the committee and to take notes or copy information from the report"), .review, 15291⟩
]
def art809 : Article := ⟨809,"103 CMR 421.19",art809p0⟩

-- 103 CMR 421.20 https://www.mass.gov/regulations/103-CMR-42100-department-segregation-units
def art810p0 : Array Rule := #[
  -- The DSU administrator shall, subject to the approval of the Commissioner, establish procedures for the operation of the DSU within 30 days of the date that the Commissioner designates an area as a DSU.
  ⟨.duty, "The DSU administrator", (.fact "subject to the approval of the Commissioner"), .no, "establish procedures for the operation of the DSU within 30 days of the date that the Commissioner designates an area as a DSU", [⟨"within 30 days",.le,30,1,"day"⟩], (.both (.fact "establish procedures for the operation of the DSU") (.quantity "elapsed | within 30 days of the date that the Commissioner designates an area as a DSU" ⟨"within 30 days",.le,30,1,"day"⟩)), .review, 15292⟩,
  -- Copies of 103 CMR 421.20 through 421.21 relating to operating procedures and programs shall be given to each inmate transferred to a DSU.
  ⟨.duty, "Copies of 103 CMR 421.20 through 421.21 relating to operating procedures and programs", .yes, .no, "be given to each inmate transferred to a DSU", [], (.fact "be given to each inmate transferred to a DSU"), .review, 15293⟩,
  -- The procedures shall cover the following areas:
  ⟨.duty, "The procedures", .yes, .no, "cover the following areas", [], (.fact "cover the following areas"), .review, 15294⟩,
  -- (1) Security and Control. (a) Movement Within the Departmental Segregation Unit.
  ⟨.statement, "", .yes, .no, "(1) Security and Control. (a) Movement Within the Departmental Segregation Unit.", [], (.fact "(1) Security and Control. (a) Movement Within the Departmental Segregation Unit."), .nonoperative, 15295⟩,
  -- Procedures shall provide for when inmates may be released from their cells and how they are to be supervised, the number of inmates to be permitted out of their cells at any one time, and for visitation of inmates.
  ⟨.duty, "Procedures", (.fact "when inmates may be released from their cells and how they are to be supervised, the number of inmates to be permitted out of their cells at any one time, and for visitation of inmates"), .no, "provide for", [], (.fact "provide for"), .review, 15296⟩,
  -- (b) Searches and Seizures. Procedures shall provide for searching an inmate or his cell, times for conducting a search, searching of clothing, laundry or other property, and for the inventory and storage of any property of the inmate which is held or confiscated as a result of a search.
  ⟨.duty, "Searches and Seizures. Procedures", .yes, .no, "provide for searching an inmate or his cell, times for conducting a search, searching of clothing, laundry or other property, and for the inventory and storage of any property of the inmate which is held or confiscated as a result of a search", [], (.fact "provide for searching an inmate or his cell, times for conducting a search, searching of clothing, laundry or other property, and for the inventory and storage of any property of the inmate which is held or confiscated as a result of a search"), .review, 15297⟩,
  -- (c) Inspections. Procedures shall provide for daily tours of inspection by the unit administrator and other officers, and the logging of times of inspections and any observations.
  ⟨.duty, "Inspections. Procedures", .yes, .no, "provide for daily tours of inspection by the unit administrator and other officers, and the logging of times of inspections and any observations", [], (.fact "provide for daily tours of inspection by the unit administrator and other officers, and the logging of times of inspections and any observations"), .review, 15298⟩,
  -- (d) Log Books. Log books shall be maintained which include: the names of employees on duty during each shift, all special orders of the DSU administrator, the names of all persons entering and leaving the unit, as well as a summary of any events of significance to officers on the subsequent shifts.
  ⟨.duty, "Log Books. Log books", .yes, .no, "be maintained which include: the names of employees on duty during each shift, all special orders of the DSU administrator, the names of all persons entering and leaving the unit, as well as a summary of any events of significance to officers on the subsequent shifts", [], (.fact "be maintained which include: the names of employees on duty during each shift, all special orders of the DSU administrator, the names of all persons entering and leaving the unit, as well as a summary of any events of significance to officers on the subsequent shifts"), .review, 15299⟩,
  -- There shall be special log books for recording the activities of each inmate.
  ⟨.duty, "There", .yes, .no, "be special log books for recording the activities of each inmate", [], (.fact "be special log books for recording the activities of each inmate"), .review, 15300⟩,
  -- Employees shall familiarize themselves with entries in log books each day.
  ⟨.duty, "Employees", .yes, .no, "familiarize themselves with entries in log books each day", [], (.fact "familiarize themselves with entries in log books each day"), .draft, 15301⟩,
  -- (e) Disciplinary Offenses. Where an inmate is charged with a punishable offense by the DSU administrator or other employee of the unit, such person shall promptly prepare and submit disciplinary reports to the disciplinary officer of the state correctional facility pursuant to 103 CMR 430.00 et seq.
  ⟨.duty, "Disciplinary Offenses. such person", (.fact "Where an inmate is charged with a punishable offense by the DSU administrator or other employee of the unit"), .no, "promptly prepare and submit disciplinary reports to the disciplinary officer of the state correctional facility pursuant to 103 CMR 430.00 et seq", [], (.fact "promptly prepare and submit disciplinary reports to the disciplinary officer of the state correctional facility pursuant to 103 CMR 430.00 et seq"), .review, 15302⟩,
  -- Appropriate security measures may be taken prior to the preparation of such reports.
  ⟨.permission, "Appropriate security measures", .yes, .no, "be taken prior to the preparation of such reports", [], (.fact "be taken prior to the preparation of such reports"), .review, 15303⟩,
  -- (f) Maintenance. Procedures shall provide for repairs to be made by maintenance employees, especially repairs which will keep cells well-lighted, well-heated and ventilated, and will keep sinks and toilets operable, and for the inventorying and accounting of all tools and materials that are brought into or taken out of the unit.
  ⟨.duty, "Maintenance. Procedures", .yes, .no, "provide for repairs to be made by maintenance employees, especially repairs which will keep cells well-lighted, well-heated and ventilated, and will keep sinks and toilets operable, and for the inventorying and accounting of all tools and materials that are brought into or taken out of the unit", [], (.fact "provide for repairs to be made by maintenance employees, especially repairs which will keep cells well-lighted, well-heated and ventilated, and will keep sinks and toilets operable, and for the inventorying and accounting of all tools and materials that are brought into or taken out of the unit"), .review, 15304⟩,
  -- (2) Health, Sanitation and Safety.
  ⟨.statement, "", .yes, .no, "(2) Health, Sanitation and Safety.", [], (.fact "(2) Health, Sanitation and Safety."), .nonoperative, 15305⟩,
  -- (a) Medical and Psychiatric Services.
  ⟨.statement, "", .yes, .no, "(a) Medical and Psychiatric Services.", [], (.fact "(a) Medical and Psychiatric Services."), .nonoperative, 15306⟩,
  -- A complete physical examination shall be scheduled for each inmate upon transfer to a DSU.
  ⟨.duty, "A complete physical examination", (.fact "upon transfer to a DSU"), .no, "be scheduled for each inmate", [], (.fact "be scheduled for each inmate"), .review, 15307⟩,
  -- Medical and psychiatric services shall be provided, and observation and treatment shall be provided for inmates who attempt suicide or appear to have emotional difficulties.
  ⟨.duty, "Medical and psychiatric services", .yes, .no, "be provided, and observation and treatment shall be provided for inmates who attempt suicide or appear to have emotional difficulties", [], (.fact "be provided, and observation and treatment shall be provided for inmates who attempt suicide or appear to have emotional difficulties"), .review, 15308⟩,
  -- (b) Bathing and Laundry Services. Each inmate shall receive at least three showers each week and the same bedding supplies and laundry services as are available to inmates in the general population.
  ⟨.duty, "Bathing and Laundry Services. Each inmate", .yes, .no, "receive at least three showers each week and the same bedding supplies and laundry services as are available to inmates in the general population", [], (.fact "receive at least three showers each week and the same bedding supplies and laundry services as are available to inmates in the general population"), .review, 15309⟩,
  -- (c) Exercise and Recreation. Inmates shall have a daily exercise and recreation period of at least one hour a day at least five days per week, outside if weather permits.
  ⟨.duty, "Exercise and Recreation. Inmates", (.fact "if weather permits"), .no, "have a daily exercise and recreation period of at least one hour a day at least five days per week, outside", [⟨"at least one hour",.ge,1,1,"hour"⟩, ⟨"at least five days",.ge,5,1,"day"⟩], (.fact "have a daily exercise and recreation period of at least one hour a day at least five days per week, outside"), .review, 15310⟩,
  -- Procedures shall provide for curtailment of the exercise and recreation period in exceptional circumstancesduetoinadequate officer coverage or disruption in the DSU.
  ⟨.duty, "Procedures", .yes, .no, "provide for curtailment of the exercise and recreation period in exceptional circumstancesduetoinadequate officer coverage or disruption in the DSU", [], (.fact "provide for curtailment of the exercise and recreation period in exceptional circumstancesduetoinadequate officer coverage or disruption in the DSU"), .review, 15311⟩,
  -- Alternative plans for the exercise and recreation period are to be made by the DSU administrator whenever a prolonged curtailment is anticipated.
  ⟨.statement, "", .yes, .no, "Alternative plans for the exercise and recreation period are to be made by the DSU administrator whenever a prolonged curtailment is anticipated.", [], (.fact "Alternative plans for the exercise and recreation period are to be made by the DSU administrator whenever a prolonged curtailment is anticipated."), .nonoperative, 15312⟩,
  -- (d) Sanitation. Procedures shall provide for an inmate cleaning his cell.
  ⟨.duty, "Sanitation. Procedures", .yes, .no, "provide for an inmate cleaning his cell", [], (.fact "provide for an inmate cleaning his cell"), .review, 15313⟩,
  -- (e) Safety. Procedures for the purposes of fire prevention shall provide for the removal, inventory and storage of excessive accumulations of property in the cell of each inmate.
  ⟨.duty, "Safety. Procedures for the purposes of fire prevention", .yes, .no, "provide for the removal, inventory and storage of excessive accumulations of property in the cell of each inmate", [], (.fact "provide for the removal, inventory and storage of excessive accumulations of property in the cell of each inmate"), .review, 15314⟩,
  -- (3) Meals. Inmates shallreceive three nutritionallysound meals each day.
  ⟨.statement, "", .yes, .no, "(3) Meals. Inmates shallreceive three nutritionallysound meals each day.", [], (.fact "(3) Meals. Inmates shallreceive three nutritionallysound meals each day."), .nonoperative, 15315⟩
]
def art810p1 : Array Rule := #[
  -- Procedures shall provide for the manner in which meals are to be served, and anaccountingofallutensils that are used by each inmate before and after each meal.
  ⟨.duty, "Procedures", .yes, .no, "provide for the manner in which meals are to be served, and anaccountingofallutensils that are used by each inmate before and after each meal", [], (.fact "provide for the manner in which meals are to be served, and anaccountingofallutensils that are used by each inmate before and after each meal"), .review, 15316⟩,
  -- The meals shall be the same as are provided to inmates in the general population except that, when the inmate has used food as a weapon or to create a health or sanitation hazard, an alternate nutritionally sound meal may be substituted.
  ⟨.construction, "The meals", .yes, (.fact "except that, when the inmate has used food as a weapon or to create a health or sanitation hazard, an alternate nutritionally sound meal may be substituted"), "be the same as are provided to inmates in the general population", [], (.fact "be the same as are provided to inmates in the general population"), .review, 15317⟩,
  -- (4) Haircuts and Shaving. Inmates shall receive haircuts, and shall be permitted to shave each day.
  ⟨.duty, "Haircuts and Shaving. Inmates", .yes, .no, "receive haircuts, and shall be permitted to shave each day", [], (.both (.fact "receive haircuts,") (.fact "be permitted to shave each day")), .review, 15318⟩,
  -- (5) Cell Furnishings and Fixtures.
  ⟨.statement, "", .yes, .no, "(5) Cell Furnishings and Fixtures.", [], (.fact "(5) Cell Furnishings and Fixtures."), .nonoperative, 15319⟩,
  -- Each cell shall be furnished with a bed, table, chair, one blanket, two sheets, one pillow, and one pillow case.
  ⟨.duty, "Each cell", .yes, .no, "be furnished with a bed, table, chair, one blanket, two sheets, one pillow, and one pillow case", [], (.fact "be furnished with a bed, table, chair, one blanket, two sheets, one pillow, and one pillow case"), .review, 15320⟩,
  -- Other furnishings may include, for example, a radio, television and reading lamp and shall be subject to procedures for their removal and return.
  ⟨.permission, "Other furnishings", (.fact "subject to procedures for their removal and return"), .no, "include, for example, a radio, television and reading lamp and shall be", [], (.fact "include, for example, a radio, television and reading lamp and shall be"), .review, 15321⟩,
  -- (6) Clothing. Procedures shall provide for each inmate to receive state issued and other clothing except as inconsistent with the security needs of the DSU.
  ⟨.duty, "Clothing. Procedures", .yes, (.fact "except as inconsistent with the security needs of the DSU"), "provide for each inmate to receive state issued and other clothing", [], (.fact "provide for each inmate to receive state issued and other clothing"), .review, 15322⟩,
  -- (7) Visits. Procedures shall provide for visitation of inmates in areas located within the DSU or at such other areas designated by the superintendent of the state correctional facility.
  ⟨.duty, "Visits. Procedures", .yes, .no, "provide for visitation of inmates in areas located within the DSU or at such other areas designated by the superintendent of the state correctional facility", [], (.fact "provide for visitation of inmates in areas located within the DSU or at such other areas designated by the superintendent of the state correctional facility"), .review, 15323⟩,
  -- Inmates in segregation shall be afforded visiting privileges which are, as much as practicable, the same as those available to inmates in the general population.
  ⟨.duty, "Inmates in segregation", .yes, .no, "be afforded visiting privileges which are, as much as practicable, the same as those available to inmates in the general population", [], (.fact "be afforded visiting privileges which are, as much as practicable, the same as those available to inmates in the general population"), .review, 15324⟩,
  -- (8) Correspondence. Procedures shall be the same as those for the general population of the state correctional facility.
  ⟨.construction, "Correspondence. Procedures", .yes, .no, "be the same as those for the general population of the state correctional facility", [], (.fact "be the same as those for the general population of the state correctional facility"), .review, 15325⟩,
  -- (9) Reading Material. The availability of reading materials shall be the same as for the general population of the state correctional facility.
  ⟨.construction, "Reading Material. The availability of reading materials", .yes, .no, "be the same as for the general population of the state correctional facility", [], (.fact "be the same as for the general population of the state correctional facility"), .review, 15326⟩,
  -- Procedures shall provide for requesting, receiving and returning reading material from the library of the state correctional facility.
  ⟨.duty, "Procedures", .yes, .no, "provide for requesting, receiving and returning reading material from the library of the state correctional facility", [], (.fact "provide for requesting, receiving and returning reading material from the library of the state correctional facility"), .review, 15327⟩,
  -- (10) Canteen. Availability of canteen shall be the same as for the general population of the state correctional facility, except as inconsistent with the security needs of the DSU.
  ⟨.construction, "Canteen. Availability of canteen", .yes, (.fact "except as inconsistent with the security needs of the DSU"), "be the same as for the general population of the state correctional facility", [], (.fact "be the same as for the general population of the state correctional facility"), .review, 15328⟩,
  -- Procedures shall provide for requesting and receiving items from the canteen in the state correctional facility.
  ⟨.duty, "Procedures", .yes, .no, "provide for requesting and receiving items from the canteen in the state correctional facility", [], (.fact "provide for requesting and receiving items from the canteen in the state correctional facility"), .review, 15329⟩,
  -- (11) Religion. Procedures shall provide for access to religious counseling or discussions, and the attendance of an inmate at religious services or other ceremonies within the DSU or at such other places designated by the superintendent of the state correctional facility.
  ⟨.duty, "Religion. Procedures", .yes, .no, "provide for access to religious counseling or discussions, and the attendance of an inmate at religious services or other ceremonies within the DSU or at such other places designated by the superintendent of the state correctional facility", [], (.fact "provide for access to religious counseling or discussions, and the attendance of an inmate at religious services or other ceremonies within the DSU or at such other places designated by the superintendent of the state correctional facility"), .review, 15330⟩
]
def art810 : Article := ⟨810,"103 CMR 421.20",(art810p0 ++ art810p1)⟩

-- 103 CMR 421.21 https://www.mass.gov/regulations/103-CMR-42100-department-segregation-units
def art811p0 : Array Rule := #[
  -- Programs shall be the same as are provided to inmates in the general population, except as inconsistent with the security needs of the DSU.
  ⟨.construction, "Programs", .yes, (.fact "except as inconsistent with the security needs of the DSU"), "be the same as are provided to inmates in the general population", [], (.fact "be the same as are provided to inmates in the general population"), .review, 15331⟩,
  -- An emphasis shall be placed upon making individualized rehabilitative programming available which has as its goal the return of inmates to the generalpopulation.
  ⟨.duty, "An emphasis", (.fact "upon making individualized rehabilitative programming available which has as its goal the return of inmates to the generalpopulation"), .no, "be placed", [], (.fact "be placed"), .review, 15332⟩,
  -- Such opportunities shall be provided whenever feasible, and may be used toassess whether an inmate is appropriate for less restrictive confinement.
  ⟨.duty, "Such opportunities", (.fact "whenever feasible, and may be used toassess whether an inmate is appropriate for less restrictive confinement"), .no, "be provided", [], (.fact "be provided"), .review, 15333⟩,
  -- (1) Counseling Programs. Counseling sessions shall be arranged upon the request of an inmate confined in a DSU.
  ⟨.duty, "Counseling Programs. Counseling sessions", (.fact "upon the request of an inmate confined in a DSU"), .no, "be arranged", [], (.fact "be arranged"), .review, 15334⟩,
  -- Counseling shall be coordinated between a correctional counselor assigned to the inmate and a staff member of the Psychological Services of the Department of Correction who shall supervise the counseling of such inmate.
  ⟨.duty, "Counseling", .yes, .no, "be coordinated between a correctional counselor assigned to the inmate and a staff member of the Psychological Services of the Department of Correction who shall supervise the counseling of such inmate", [], (.fact "be coordinated between a correctional counselor assigned to the inmate and a staff member of the Psychological Services of the Department of Correction who shall supervise the counseling of such inmate"), .review, 15335⟩,
  -- (2) Education Programs. Education programs may include individual tutoring, correspondence courses, and wherever appropriate, participation ineducation programs at such other places designated by the superintendent of the state correctional facility.
  ⟨.permission, "Education Programs. Education programs", .yes, .no, "include individual tutoring, correspondence courses, and wherever appropriate, participation ineducation programs at such other places designated by the superintendent of the state correctional facility", [], (.fact "include individual tutoring, correspondence courses, and wherever appropriate, participation ineducation programs at such other places designated by the superintendent of the state correctional facility"), .review, 15336⟩,
  -- (3) Employment Programs. Employment programs may include working within the DSU, and wherever appropriate, working in such other places designated by the superintendent of the state correctional facility.
  ⟨.permission, "Employment Programs. Employment programs", .yes, .no, "include working within the DSU, and wherever appropriate, working in such other places designated by the superintendent of the state correctional facility", [], (.fact "include working within the DSU, and wherever appropriate, working in such other places designated by the superintendent of the state correctional facility"), .review, 15337⟩,
  -- The DSU administrator, after considering space and security requirements, may permit an inmate to pursue an avocational interest.
  ⟨.permission, "The DSU administrator, after considering space and security requirements", .yes, .no, "permit an inmate to pursue an avocational interest", [], (.fact "permit an inmate to pursue an avocational interest"), .draft, 15338⟩,
  -- (4) Furloughs. An inmate may apply for a furlough and the fact of his confinement in the departmental segregation unit shall not automatically preclude him from receiving a furlough.
  ⟨.permission, "Furloughs. An inmate", .yes, .no, "apply for a furlough and the fact of his confinement in the departmental segregation unit shall not automatically preclude him from receiving a furlough", [], (.fact "apply for a furlough and the fact of his confinement in the departmental segregation unit shall not automatically preclude him from receiving a furlough"), .review, 15339⟩,
  -- An inmate may apply to the DSU administrator for consideration in accordance with 103 CMR 463.00: Furloughs.
  ⟨.permission, "An inmate", .yes, .no, "apply to the DSU administrator for consideration in accordance with 103 CMR 463.00: Furloughs", [], (.fact "apply to the DSU administrator for consideration in accordance with 103 CMR 463.00: Furloughs"), .review, 15340⟩
]
def art811 : Article := ⟨811,"103 CMR 421.21",art811p0⟩

-- 103 CMR 421.22 https://www.mass.gov/regulations/103-CMR-42100-department-segregation-units
def art812p0 : Array Rule := #[
  -- The DSU administrator shall prepare a monthly report on the operation of the departmental segregation unit.
  ⟨.duty, "The DSU administrator", .yes, .no, "prepare a monthly report on the operation of the departmental segregation unit", [], (.fact "prepare a monthly report on the operation of the departmental segregation unit"), .draft, 15341⟩,
  -- This report shall be submitted by the 15th day of the following month to the Commissioner of Correction with a copy to the Deputy Commissioner and the superintendent of the state correctional facility.
  ⟨.duty, "This report", .yes, .no, "be submitted by the 15th day of the following month to the Commissioner of Correction with a copy to the Deputy Commissioner and the superintendent of the state correctional facility", [], (.fact "be submitted by the 15th day of the following month to the Commissioner of Correction with a copy to the Deputy Commissioner and the superintendent of the state correctional facility"), .review, 15342⟩
]
def art812 : Article := ⟨812,"103 CMR 421.22",art812p0⟩

-- 103 CMR 421.23 https://www.mass.gov/regulations/103-CMR-42100-department-segregation-units
def art813p0 : Array Rule := #[
  -- All time limits set forth in 130 CMR 421.000 are directory.
  ⟨.statement, "", .yes, .no, "All time limits set forth in 130 CMR 421.000 are directory.", [], (.fact "All time limits set forth in 130 CMR 421.000 are directory."), .nonoperative, 15343⟩
]
def art813 : Article := ⟨813,"103 CMR 421.23",art813p0⟩

-- 103 CMR 421.24 https://www.mass.gov/regulations/103-CMR-42100-department-segregation-units
def art814p0 : Array Rule := #[
  -- If an emergency requires, the Commissioner may temporarily suspend part or all of 103 CMR 421.000.
  ⟨.permission, "the Commissioner", (.fact "If an emergency requires"), .no, "temporarily suspend part or all of 103 CMR 421.000", [], (.fact "temporarily suspend part or all of 103 CMR 421.000"), .review, 15344⟩
]
def art814 : Article := ⟨814,"103 CMR 421.24",art814p0⟩

-- 103 CMR 421.25 https://www.mass.gov/regulations/103-CMR-42100-department-segregation-units
def art815p0 : Array Rule := #[
  -- This policy shall be reviewed at least annually from the effective date by the Commissioner or his designee.
  ⟨.duty, "This policy", .yes, .no, "be reviewed at least annually from the effective date by the Commissioner or his designee", [], (.fact "be reviewed at least annually from the effective date by the Commissioner or his designee"), .review, 15345⟩,
  -- The party or parties conducting the review shall develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions, or deletions.
  ⟨.duty, "The party or parties conducting the review", .yes, .no, "develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions, or deletions", [], (.fact "develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions, or deletions"), .review, 15346⟩
]
def art815 : Article := ⟨815,"103 CMR 421.25",art815p0⟩

-- 103 CMR 421.26 https://www.mass.gov/regulations/103-CMR-42100-department-segregation-units
def art816p0 : Array Rule := #[
  -- If any article, section, subsection, sentence, clause or phrase of 103 CMR 421.000 is for any reason held by a court of competent jurisdiction to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decision shall not affect the validity of any other article, section, subsection, sentence, clause or phrase of this policy.
  ⟨.ban, "section, subsection, sentence, clause or phrase of 103 CMR 421.000 is for any reason held by a court of competent jurisdiction to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decision", (.fact "If any article"), .no, "affect the validity of any other article, section, subsection, sentence, clause or phrase of this policy", [], (.fact "affect the validity of any other article, section, subsection, sentence, clause or phrase of this policy"), .review, 15347⟩,
  -- REGULATORY AUTHORITY 103 CMR 421.000: M.G.L. c. 124, §§ 1(b), 1(q);
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 421.000: M.G.L. c. 124, §§ 1(b), 1(q);", [], (.fact "REGULATORY AUTHORITY 103 CMR 421.000: M.G.L. c. 124, §§ 1(b), 1(q);"), .nonoperative, 15348⟩,
  -- c. 127, § 39.
  ⟨.statement, "", .yes, .no, "c. 127, § 39.", [], (.fact "c. 127, § 39."), .nonoperative, 15349⟩
]
def art816 : Article := ⟨816,"103 CMR 421.26",art816p0⟩

-- 103 CMR 423.01 https://www.mass.gov/regulations/103-CMR-42300-restrictive-housing
def art817p0 : Array Rule := #[
  -- The purpose of 103 CMR 423.00 is to establish rules governing Restrictive Housing.
  ⟨.purpose, "The", .yes, .no, "103 CMR 423.00 is to establish rules governing Restrictive Housing", [], (.fact "103 CMR 423.00 is to establish rules governing Restrictive Housing"), .review, 15350⟩
]
def art817 : Article := ⟨817,"103 CMR 423.01",art817p0⟩

-- 103 CMR 423.02 https://www.mass.gov/regulations/103-CMR-42300-restrictive-housing
def art818p0 : Array Rule := #[
  -- 103 CMR 423.00 is issued pursuant to M.G.L. c. 124, § 1(c) and (q);
  ⟨.statement, "", .yes, .no, "103 CMR 423.00 is issued pursuant to M.G.L. c. 124, § 1(c) and (q);", [], (.fact "103 CMR 423.00 is issued pursuant to M.G.L. c. 124, § 1(c) and (q);"), .nonoperative, 15351⟩,
  -- M.G.L. c. 127, §§ 39, 39A, 39B, 39C, 39E, 39F and 39H.
  ⟨.statement, "", .yes, .no, "M.G.L. c. 127, §§ 39, 39A, 39B, 39C, 39E, 39F and 39H.", [], (.fact "M.G.L. c. 127, §§ 39, 39A, 39B, 39C, 39E, 39F and 39H."), .nonoperative, 15352⟩,
  -- 103 CMR 423.00 is not intended to confer any procedural or substantive rights not otherwise granted by state or federal law, or any private cause of action.
  ⟨.statement, "", .yes, .no, "103 CMR 423.00 is not intended to confer any procedural or substantive rights not otherwise granted by state or federal law, or any private cause of action.", [], (.fact "103 CMR 423.00 is not intended to confer any procedural or substantive rights not otherwise granted by state or federal law, or any private cause of action."), .nonoperative, 15353⟩
]
def art818 : Article := ⟨818,"103 CMR 423.02",art818p0⟩

-- 103 CMR 423.03 https://www.mass.gov/regulations/103-CMR-42300-restrictive-housing
def art819p0 : Array Rule := #[
  -- 103 CMR 423.00 cancels all previous versions of 103 CMR 423.00, including all standard operating procedures appended thereto.
  ⟨.repeal, "103 CMR 423.00", .yes, .no, "all previous versions of 103 CMR 423.00, including all standard operating procedures appended thereto", [], (.fact "all previous versions of 103 CMR 423.00, including all standard operating procedures appended thereto"), .review, 15354⟩
]
def art819 : Article := ⟨819,"103 CMR 423.03",art819p0⟩

-- 103 CMR 423.04 https://www.mass.gov/regulations/103-CMR-42300-restrictive-housing
def art820p0 : Array Rule := #[
  -- 103 CMR 423.00 governs non-disciplinary Restrictive Housing.
  ⟨.scope, "103 CMR 423.00", .yes, .no, "non-disciplinary Restrictive Housing", [], (.fact "non-disciplinary Restrictive Housing"), .review, 15355⟩,
  -- 103 CMR 423.00 does not apply to:
  ⟨.exceptionRule, "103 CMR 423.00", .yes, .no, "103 CMR 423.00 does not apply to:", [], (.fact "103 CMR 423.00 does not apply to:"), .review, 15356⟩,
  -- (a) the placement of inmates in the Department Disciplinary Unit (DDU);
  ⟨.statement, "", .yes, .no, "(a) the placement of inmates in the Department Disciplinary Unit (DDU);", [], (.fact "(a) the placement of inmates in the Department Disciplinary Unit (DDU);"), .nonoperative, 15357⟩,
  -- (b) the placement of inmates on disciplinary detention;
  ⟨.statement, "", .yes, .no, "(b) the placement of inmates on disciplinary detention;", [], (.fact "(b) the placement of inmates on disciplinary detention;"), .nonoperative, 15358⟩,
  -- (c) the placement of inmates in non-Restrictive Housing;
  ⟨.statement, "", .yes, .no, "(c) the placement of inmates in non-Restrictive Housing;", [], (.fact "(c) the placement of inmates in non-Restrictive Housing;"), .nonoperative, 15359⟩,
  -- and (d) Bridgewater State Hospital and the Bridgewater State Hospital state sentenced patient units at the Old Colony Correctional Center;
  ⟨.statement, "", .yes, .no, "and (d) Bridgewater State Hospital and the Bridgewater State Hospital state sentenced patient units at the Old Colony Correctional Center;", [], (.fact "and (d) Bridgewater State Hospital and the Bridgewater State Hospital state sentenced patient units at the Old Colony Correctional Center;"), .nonoperative, 15360⟩,
  -- and civilly committed persons at the Massachusetts Alcohol and Substance Abuse Treatment Center (MASAC).
  ⟨.statement, "", .yes, .no, "and civilly committed persons at the Massachusetts Alcohol and Substance Abuse Treatment Center (MASAC).", [], (.fact "and civilly committed persons at the Massachusetts Alcohol and Substance Abuse Treatment Center (MASAC)."), .nonoperative, 15361⟩,
  -- The placement of inmates in the DDU and the placement of inmates on disciplinary detention shall be governed by 103 CMR 430.00: Inmate Discipline.
  ⟨.duty, "The placement of inmates in the DDU and the placement of inmates on disciplinary detention", .yes, .no, "be governed by 103 CMR 430.00: Inmate Discipline", [], (.fact "be governed by 103 CMR 430.00: Inmate Discipline"), .review, 15362⟩,
  -- Placement Reviews of inmates serving DDU and/or Disciplinary Detention sanctions shall be governed by 103 CMR 430.00.
  ⟨.duty, "Placement Reviews of inmates serving DDU and/or Disciplinary Detention sanctions", .yes, .no, "be governed by 103 CMR 430.00", [], (.fact "be governed by 103 CMR 430.00"), .review, 15363⟩
]
def art820 : Article := ⟨820,"103 CMR 423.04",art820p0⟩

-- 103 CMR 423.05 https://www.mass.gov/regulations/103-CMR-42300-restrictive-housing
def art821p0 : Array Rule := #[
  -- 103 CMR 423.00 shall be maintained within the Department of Correction's central policy file, in each institution's central policy file, in each institution's inmate law library, and shall be made available to the public.
  ⟨.duty, "103 CMR 423.00", .yes, .no, "be maintained within the Department of Correction's central policy file, in each institution's central policy file, in each institution's inmate law library, and shall be made available to the public", [], (.both (.fact "be maintained within the Department of Correction's central policy file, in each institution's central policy file, in each institution's inmate law library,") (.fact "be made available to the public")), .review, 15364⟩,
  -- (Mass. Register #1387 3/22/19)
  ⟨.statement, "", .yes, .no, "(Mass. Register #1387 3/22/19)", [], (.fact "(Mass. Register #1387 3/22/19)"), .nonoperative, 15365⟩
]
def art821 : Article := ⟨821,"103 CMR 423.05",art821p0⟩

-- 103 CMR 423.06 https://www.mass.gov/regulations/103-CMR-42300-restrictive-housing
def art822p0 : Array Rule := #[
  -- Correctional Program Officer (CPO).
  ⟨.statement, "", .yes, .no, "Correctional Program Officer (CPO).", [], (.fact "Correctional Program Officer (CPO)."), .nonoperative, 15366⟩,
  -- The staff person at an institution who, when assigned duties required in 103 CMR 423.00, collects information obtained through inmate interviews and available casework records, and prepares a summary of this information for classification.
  ⟨.statement, "", .yes, .no, "The staff person at an institution who, when assigned duties required in 103 CMR 423.00, collects information obtained through inmate interviews and available casework records, and prepares a summary of this information for classification.", [], (.fact "The staff person at an institution who, when assigned duties required in 103 CMR 423.00, collects information obtained through inmate interviews and available casework records, and prepares a summary of this information for classification."), .nonoperative, 15367⟩,
  -- A CPO is also responsible for monitoring an inmate's participation and compliance with a personalized program plan or program recommendations and facilitates reentry preparation.
  ⟨.statement, "", .yes, .no, "A CPO is also responsible for monitoring an inmate's participation and compliance with a personalized program plan or program recommendations and facilitates reentry preparation.", [], (.fact "A CPO is also responsible for monitoring an inmate's participation and compliance with a personalized program plan or program recommendations and facilitates reentry preparation."), .nonoperative, 15368⟩,
  -- Department Disciplinary Unit (DDU).
  ⟨.statement, "", .yes, .no, "Department Disciplinary Unit (DDU).", [], (.fact "Department Disciplinary Unit (DDU)."), .nonoperative, 15369⟩,
  -- A restricted area or areas designated by the Commissioner to which an inmate has received a recommended sanction by a Special Hearing Officer.
  ⟨.statement, "", .yes, .no, "A restricted area or areas designated by the Commissioner to which an inmate has received a recommended sanction by a Special Hearing Officer.", [], (.fact "A restricted area or areas designated by the Commissioner to which an inmate has received a recommended sanction by a Special Hearing Officer."), .nonoperative, 15370⟩,
  -- For purposes of 103 CMR 423.00, the DDU is not a Restrictive Housing Unit.
  ⟨.statement, "", .yes, .no, "For purposes of 103 CMR 423.00, the DDU is not a Restrictive Housing Unit.", [], (.fact "For purposes of 103 CMR 423.00, the DDU is not a Restrictive Housing Unit."), .nonoperative, 15371⟩,
  -- The DDU is disciplinary Restrictive Housing and is governed by 103 CMR 430.00: Inmate Discipline.
  ⟨.scope, "The DDU is disciplinary Restrictive Housing and", .yes, .no, "103 CMR 430.00: Inmate Discipline", [], (.fact "103 CMR 430.00: Inmate Discipline"), .review, 15372⟩,
  -- Director of Security. The individual responsible for the overall security within a correctional institution through formulation and enforcement of rules and regulations and by overseeing the performance of security staff.
  ⟨.definition, "Director of Security", .yes, .no, "The individual responsible for the overall security within a correctional institution through formulation and enforcement of rules and regulations and by overseeing the performance of security staff", [], (.fact "The individual responsible for the overall security within a correctional institution through formulation and enforcement of rules and regulations and by overseeing the performance of security staff"), .review, 15373⟩,
  -- Disciplinary Detention. The Restrictive Housing of an inmate who has been found guilty of a serious violation of 103 CMR 423.00.
  ⟨.definition, "Disciplinary Detention", .yes, .no, "The Restrictive Housing of an inmate who has been found guilty of a serious violation of 103 CMR 423.00", [], (.fact "The Restrictive Housing of an inmate who has been found guilty of a serious violation of 103 CMR 423.00"), .review, 15374⟩,
  -- Such sanction shall not exceed 15 days for one offense and no more than 30 days for all violations arising out of the same or substantially connected incident(s), unless specifically authorized by the Commissioner.
  ⟨.ban, "Such sanction", .yes, (.fact "unless specifically authorized by the Commissioner"), "exceed 15 days for one offense and no more than 30 days for all violations arising out of the same or substantially connected incident(s)", [⟨"shall not exceed 15 days",.le,15,1,"day"⟩, ⟨"no more than 30 days",.le,30,1,"day"⟩], (.fact "exceed 15 days for one offense and no more than 30 days for all violations arising out of the same or substantially connected incident(s)"), .review, 15375⟩,
  -- This status may be imposed only after complying with all provisions of 103 CMR 430.00: Inmate Discipline.
  ⟨.permission, "This status", .yes, .no, "be imposed only after complying with all provisions of 103 CMR 430.00: Inmate Discipline", [], (.fact "be imposed only after complying with all provisions of 103 CMR 430.00: Inmate Discipline"), .review, 15376⟩,
  -- Disciplinary detention does not refer to inmates sentenced to a DDU.
  ⟨.statement, "", .yes, .no, "Disciplinary detention does not refer to inmates sentenced to a DDU.", [], (.fact "Disciplinary detention does not refer to inmates sentenced to a DDU."), .nonoperative, 15377⟩,
  -- Disciplinary Restrictive Housing. A placement in Restrictive Housing in a state correctional facility for disciplinary purposes after a finding has been made that the inmate has committed a breach of discipline.
  ⟨.definition, "Disciplinary Restrictive Housing", .yes, .no, "A placement in Restrictive Housing in a state correctional facility for disciplinary purposes after a finding has been made that the inmate has committed a breach of discipline", [], (.fact "A placement in Restrictive Housing in a state correctional facility for disciplinary purposes after a finding has been made that the inmate has committed a breach of discipline"), .review, 15378⟩,
  -- Exigent Circumstances. Circumstances that create an unacceptable risk to the safety of any person.
  ⟨.statement, "", .yes, .no, "Exigent Circumstances. Circumstances that create an unacceptable risk to the safety of any person.", [], (.fact "Exigent Circumstances. Circumstances that create an unacceptable risk to the safety of any person."), .nonoperative, 15379⟩,
  -- General Population. For purposes of 103 CMR 423.00, general population is defined as any housing area, other than a Restrictive Housing Unit (RHU), a Health Services Unit (HSU), a Department Segregation Unit (DSU), a DDU, a Secure Treatment Unit (STU), a Secure Adjustment Unit (SAU), or the Intensive Treatment Unit (ITU) at MCI-Framingham.
  ⟨.definition, "General Population. For purposes of 103 CMR 423.00, general population", .yes, (.fact "other than a Restrictive Housing Unit (RHU), a Health Services Unit (HSU), a Department Segregation Unit (DSU), a DDU, a Secure Treatment Unit (STU), a Secure Adjustment Unit (SAU), or the Intensive Treatment Unit (ITU) at MCI-Framingham"), "any housing area", [], (.fact "any housing area"), .review, 15380⟩,
  -- Inmate Management System (IMS). The Department of Correction's automated information system that provides processing, storage, and retrieval of inmate-related information needed by the Department.
  ⟨.definition, "Inmate Management System (IMS)", .yes, .no, "The Department of Correction's automated information system that provides processing, storage, and retrieval of inmate-related information needed by the Department", [], (.fact "The Department of Correction's automated information system that provides processing, storage, and retrieval of inmate-related information needed by the Department"), .review, 15381⟩,
  -- Institution Duty Officer. A rotating staff person assigned specific institutional duties by the Superintendent.
  ⟨.definition, "Institution Duty Officer", .yes, .no, "A rotating staff person assigned specific institutional duties by the Superintendent", [], (.fact "A rotating staff person assigned specific institutional duties by the Superintendent"), .review, 15382⟩,
  -- Placement Review Committee. A multidisciplinary examination to determine whether Restrictive Housing continues to be necessary to reasonably manage risks of harm, notwithstanding any previous finding of a disciplinary breach, exigent circumstances, or other circumstances supporting a placement in Restrictive Housing.
  ⟨.definition, "Placement Review Committee", (.fact "notwithstanding any previous finding of a disciplinary breach, exigent circumstances, or other circumstances supporting a placement in Restrictive Housing"), .no, "A multidisciplinary examination to determine whether Restrictive Housing continues to be necessary to reasonably manage risks of harm", [], (.fact "A multidisciplinary examination to determine whether Restrictive Housing continues to be necessary to reasonably manage risks of harm"), .review, 15383⟩,
  -- Placement Review Group which shall include, but not be limited to, one member of the security staff, one member of the programming staff and one member of the mental health staff.
  ⟨.inclusion, "Placement Review Group", (.fact "which"), .no, "but not be limited to, one member of the security staff, one member of the programming staff and one member of the mental health staff", [], (.fact "but not be limited to, one member of the security staff, one member of the programming staff and one member of the mental health staff"), .review, 15384⟩,
  -- This Committee may include the Superintendent, Deputy Superintendents, Director of Security, Director of Classification, Restrictive Housing Unit Captain, or their respective designees, and such other staff as deemed necessary to determine whether Restrictive Housing continues to be necessary to reasonably manage risks of harm, notwithstanding any previous finding of a disciplinary breach, exigent circumstances or other circumstances supporting a placement in Restrictive Housing.
  ⟨.permission, "This Committee", (.fact "notwithstanding any previous finding of a disciplinary breach, exigent circumstances or other circumstances supporting a placement in Restrictive Housing"), .no, "include the Superintendent, Deputy Superintendents, Director of Security, Director of Classification, Restrictive Housing Unit Captain, or their respective designees, and such other staff as deemed necessary to determine whether Restrictive Housing continues to be necessary to reasonably manage risks of harm", [], (.fact "include the Superintendent, Deputy Superintendents, Director of Security, Director of Classification, Restrictive Housing Unit Captain, or their respective designees, and such other staff as deemed necessary to determine whether Restrictive Housing continues to be necessary to reasonably manage risks of harm"), .review, 15385⟩,
  -- Protective Custody/Special Housing Units.
  ⟨.statement, "", .yes, .no, "Protective Custody/Special Housing Units.", [], (.fact "Protective Custody/Special Housing Units."), .nonoperative, 15386⟩,
  -- A form of separation from the general population for inmates requesting or requiring protection from other inmates for reasons of health or safety.
  ⟨.statement, "", .yes, .no, "A form of separation from the general population for inmates requesting or requiring protection from other inmates for reasons of health or safety.", [], (.fact "A form of separation from the general population for inmates requesting or requiring protection from other inmates for reasons of health or safety."), .nonoperative, 15387⟩,
  -- The inmate's status is reviewed periodically in accordance with 103 DOC 422.00: Department Protective Custody Units, by the classification committee or designated group with the goal of terminating the separate housing assignment as soon as possible.
  ⟨.statement, "", .yes, .no, "The inmate's status is reviewed periodically in accordance with 103 DOC 422.00: Department Protective Custody Units, by the classification committee or designated group with the goal of terminating the separate housing assignment as soon as possible.", [], (.fact "The inmate's status is reviewed periodically in accordance with 103 DOC 422.00: Department Protective Custody Units, by the classification committee or designated group with the goal of terminating the separate housing assignment as soon as possible."), .nonoperative, 15388⟩,
  -- Qualified Mental Health Professionals.
  ⟨.statement, "", .yes, .no, "Qualified Mental Health Professionals.", [], (.fact "Qualified Mental Health Professionals."), .nonoperative, 15389⟩
]
def art822p1 : Array Rule := #[
  -- Treatment providers who are psychiatrists, psychologists, psychiatric social workers, psychiatric nurses, and others who by virtue of their education, credentials and experience are permitted by law to evaluate and care for the mental health needs of patients.
  ⟨.statement, "", .yes, .no, "Treatment providers who are psychiatrists, psychologists, psychiatric social workers, psychiatric nurses, and others who by virtue of their education, credentials and experience are permitted by law to evaluate and care for the mental health needs of patients.", [], (.fact "Treatment providers who are psychiatrists, psychologists, psychiatric social workers, psychiatric nurses, and others who by virtue of their education, credentials and experience are permitted by law to evaluate and care for the mental health needs of patients."), .nonoperative, 15390⟩,
  -- Restrictive Housing. A placement that requires an inmate to be confined to a cell for at least 22 hours per day for the safe and secure operation of the facility.
  ⟨.definition, "Restrictive Housing", .yes, .no, "A placement that requires an inmate to be confined to a cell for at least 22 hours per day for the safe and secure operation of the facility", [⟨"at least 22 hours",.ge,22,1,"hour"⟩], (.fact "A placement that requires an inmate to be confined to a cell for at least 22 hours per day for the safe and secure operation of the facility"), .review, 15391⟩,
  -- For purposes of 103 CMR 423.00, Restrictive Housing shall not include the following: any placement in a DDU as the result of a sanction imposed in accordance with 103 CMR 430.00: Inmate Discipline;
  ⟨.ban, "For purposes of 103 CMR 423.00, Restrictive Housing", .yes, .no, "include the following: any placement in a DDU as the result of a sanction imposed in accordance with 103 CMR 430.00: Inmate Discipline", [], (.fact "include the following: any placement in a DDU as the result of a sanction imposed in accordance with 103 CMR 430.00: Inmate Discipline"), .review, 15392⟩,
  -- any placement of an inmate on disciplinary detention as the result of a sanction imposed in accordance with 103 CMR 430.00;
  ⟨.statement, "", .yes, .no, "any placement of an inmate on disciplinary detention as the result of a sanction imposed in accordance with 103 CMR 430.00;", [], (.fact "any placement of an inmate on disciplinary detention as the result of a sanction imposed in accordance with 103 CMR 430.00;"), .nonoperative, 15393⟩,
  -- any placement ordered by a medical or mental health provider including, but not limited to, the placement of an inmate in a Health Services Unit;
  ⟨.statement, "", .yes, .no, "any placement ordered by a medical or mental health provider including, but not limited to, the placement of an inmate in a Health Services Unit;", [], (.fact "any placement ordered by a medical or mental health provider including, but not limited to, the placement of an inmate in a Health Services Unit;"), .nonoperative, 15394⟩,
  -- the placement of an inmate in a hospital;
  ⟨.statement, "", .yes, .no, "the placement of an inmate in a hospital;", [], (.fact "the placement of an inmate in a hospital;"), .nonoperative, 15395⟩,
  -- the placement of an inmate in a medical setting where treatment is being provided;
  ⟨.statement, "", .yes, .no, "the placement of an inmate in a medical setting where treatment is being provided;", [], (.fact "the placement of an inmate in a medical setting where treatment is being provided;"), .nonoperative, 15396⟩,
  -- or the placement of an inmate on a mental health watch.
  ⟨.statement, "", .yes, .no, "or the placement of an inmate on a mental health watch.", [], (.fact "or the placement of an inmate on a mental health watch."), .nonoperative, 15397⟩,
  -- Restrictive Housing Unit (RHU). A separate housing area from general population within institutions in which inmates may be confined to a cell for more than 22 hours per day where:
  ⟨.permission, "Restrictive Housing Unit (RHU). A separate housing area from general population within institutions in", (.both (.fact "where") (.fact "which inmates")), .no, "be confined to a cell for more than 22 hours per day", [⟨"more than 22 hours",.gt,22,1,"hour"⟩], (.fact "be confined to a cell for more than 22 hours per day"), .review, 15398⟩,
  -- (a) it has been determined that the inmate poses an unacceptable risk to the safety of others, of damage or destruction or property, or to the operation of a correctional facility;
  ⟨.statement, "", .yes, .no, "(a) it has been determined that the inmate poses an unacceptable risk to the safety of others, of damage or destruction or property, or to the operation of a correctional facility;", [], (.fact "(a) it has been determined that the inmate poses an unacceptable risk to the safety of others, of damage or destruction or property, or to the operation of a correctional facility;"), .nonoperative, 15399⟩,
  -- (b) the inmate requires protection from harm by others;
  ⟨.statement, "", .yes, .no, "(b) the inmate requires protection from harm by others;", [], (.fact "(b) the inmate requires protection from harm by others;"), .nonoperative, 15400⟩,
  -- and/or (c) the inmate is serving a disciplinary detention sanction.
  ⟨.statement, "", .yes, .no, "and/or (c) the inmate is serving a disciplinary detention sanction.", [], (.fact "and/or (c) the inmate is serving a disciplinary detention sanction."), .nonoperative, 15401⟩,
  -- Secure Adjustment Unit (SAU). A highly structured unit that is not Restrictive Housing and that provides access to cognitive behavioral treatment, education, programs, structured recreation, leisure time activities and mental health services for those inmates diverted from or released from Restrictive Housing.
  ⟨.definition, "Secure Adjustment Unit (SAU)", .yes, .no, "A highly structured unit that is not Restrictive Housing and that provides access to cognitive behavioral treatment, education, programs, structured recreation, leisure time activities and mental health services for those inmates diverted from or released from Restrictive Housing", [], (.fact "A highly structured unit that is not Restrictive Housing and that provides access to cognitive behavioral treatment, education, programs, structured recreation, leisure time activities and mental health services for those inmates diverted from or released from Restrictive Housing"), .review, 15402⟩,
  -- Secure Treatment Unit (STU). A maximum security residential treatment program that is not Restrictive Housing and that is designed to provide an alternative to Restrictive Housing for inmates diagnosed with serious mental illness in accordance with clinical standards adopted by the Department of Correction.
  ⟨.definition, "Secure Treatment Unit (STU)", .yes, .no, "A maximum security residential treatment program that is not Restrictive Housing and that is designed to provide an alternative to Restrictive Housing for inmates diagnosed with serious mental illness in accordance with clinical standards adopted by the Department of Correction", [], (.fact "A maximum security residential treatment program that is not Restrictive Housing and that is designed to provide an alternative to Restrictive Housing for inmates diagnosed with serious mental illness in accordance with clinical standards adopted by the Department of Correction"), .review, 15403⟩,
  -- Serious Mental Illness (SMI). A current or recent diagnosis by a Qualified Mental Health th Professional of one or more of the following disorders described in the 5 edition of the Diagnostic and Statistical Manual of Mental Disorders:
  ⟨.definition, "Serious Mental Illness (SMI)", .yes, .no, "A current or recent diagnosis by a Qualified Mental Health th Professional of one or more of the following disorders described in the 5 edition of the Diagnostic and Statistical Manual of Mental Disorders", [], (.fact "A current or recent diagnosis by a Qualified Mental Health th Professional of one or more of the following disorders described in the 5 edition of the Diagnostic and Statistical Manual of Mental Disorders"), .review, 15404⟩,
  -- (a) schizophrenia and other psychotic disorders;
  ⟨.statement, "", .yes, .no, "(a) schizophrenia and other psychotic disorders;", [], (.fact "(a) schizophrenia and other psychotic disorders;"), .nonoperative, 15405⟩,
  -- (b) major depressive disorders; (c) all types of bipolar disorders;
  ⟨.statement, "", .yes, .no, "(b) major depressive disorders; (c) all types of bipolar disorders;", [], (.fact "(b) major depressive disorders; (c) all types of bipolar disorders;"), .nonoperative, 15406⟩,
  -- (d) a neurodevelopmental disorder, dementia or other cognitive disorder;
  ⟨.statement, "", .yes, .no, "(d) a neurodevelopmental disorder, dementia or other cognitive disorder;", [], (.fact "(d) a neurodevelopmental disorder, dementia or other cognitive disorder;"), .nonoperative, 15407⟩,
  -- (e) any disorder commonly characterized by breaks with reality or perceptions of reality;
  ⟨.statement, "", .yes, .no, "(e) any disorder commonly characterized by breaks with reality or perceptions of reality;", [], (.fact "(e) any disorder commonly characterized by breaks with reality or perceptions of reality;"), .nonoperative, 15408⟩,
  -- (f) all types of anxiety disorders;
  ⟨.statement, "", .yes, .no, "(f) all types of anxiety disorders;", [], (.fact "(f) all types of anxiety disorders;"), .nonoperative, 15409⟩,
  -- (g) trauma and stressor related disorders;
  ⟨.statement, "", .yes, .no, "(g) trauma and stressor related disorders;", [], (.fact "(g) trauma and stressor related disorders;"), .nonoperative, 15410⟩,
  -- or (h) severe personality disorders;
  ⟨.statement, "", .yes, .no, "or (h) severe personality disorders;", [], (.fact "or (h) severe personality disorders;"), .nonoperative, 15411⟩,
  -- or a finding by a Qualified Mental Health Professional that the inmate is at serious risk of substantially deteriorating mentally or emotionally while confined in Restrictive Housing, or already has so deteriorated while confined in Restrictive Housing, such that diversion or removal is deemed to be clinically appropriate by a Qualified Mental Health Professional.
  ⟨.construction, "or a finding by a Qualified Mental Health Professional", (.fact "that the inmate is at serious risk of substantially deteriorating mentally or emotionally while confined in Restrictive Housing, or already has so deteriorated while confined in Restrictive Housing, such that diversion or removal"), .no, "to be clinically appropriate by a Qualified Mental Health Professional", [], (.fact "to be clinically appropriate by a Qualified Mental Health Professional"), .review, 15412⟩,
  -- Shift Commander. The officer designated by the Superintendent to be responsible for the supervision of all subordinate custodial staff and the care and custody of inmates during an assigned tour of duty.
  ⟨.definition, "Shift Commander", .yes, .no, "The officer designated by the Superintendent to be responsible for the supervision of all subordinate custodial staff and the care and custody of inmates during an assigned tour of duty", [], (.fact "The officer designated by the Superintendent to be responsible for the supervision of all subordinate custodial staff and the care and custody of inmates during an assigned tour of duty"), .review, 15413⟩
]
def art822p2 : Array Rule := #[
  -- Superintendent. The chief administrative officer of a correctional institution.
  ⟨.definition, "Superintendent", .yes, .no, "The chief administrative officer of a correctional institution", [], (.fact "The chief administrative officer of a correctional institution"), .review, 15414⟩
]
def art822 : Article := ⟨822,"103 CMR 423.06",(art822p0 ++ (art822p1 ++ art822p2))⟩

-- 103 CMR 423.07 https://www.mass.gov/regulations/103-CMR-42300-restrictive-housing
def art823p0 : Array Rule := #[
  -- The Commissioner may designate an area or areas within maximum and medium security correctional institutions for Restrictive Housing consistent with the purposes set forth in 103 CMR 423.00.
  ⟨.permission, "The Commissioner", .yes, .no, "designate an area or areas within maximum and medium security correctional institutions for Restrictive Housing consistent with the purposes set forth in 103 CMR 423.00", [], (.fact "designate an area or areas within maximum and medium security correctional institutions for Restrictive Housing consistent with the purposes set forth in 103 CMR 423.00"), .review, 15415⟩
]
def art823 : Article := ⟨823,"103 CMR 423.07",art823p0⟩

-- 103 CMR 423.08 https://www.mass.gov/regulations/103-CMR-42300-restrictive-housing
def art824p0 : Array Rule := #[
  -- The Superintendent of a state correctional facility or designee may authorize the confinement of an inmate in Restrictive Housing if the inmate's retention in general population poses an unacceptable risk:
  ⟨.permission, "The Superintendent of a state correctional facility or designee", (.fact "if the inmate's retention in general population poses an unacceptable risk"), .no, "authorize the confinement of an inmate in Restrictive Housing", [], (.fact "authorize the confinement of an inmate in Restrictive Housing"), .review, 15416⟩,
  -- (a) to the safety of others; (b) of damage or destruction of property;
  ⟨.statement, "", .yes, .no, "(a) to the safety of others; (b) of damage or destruction of property;", [], (.fact "(a) to the safety of others; (b) of damage or destruction of property;"), .nonoperative, 15417⟩,
  -- or (c) to the operation of a correctional facility.
  ⟨.statement, "", .yes, .no, "or (c) to the operation of a correctional facility.", [], (.fact "or (c) to the operation of a correctional facility."), .nonoperative, 15418⟩,
  -- Before placement in Restrictive Housing, an inmate shall be screened by a Qualified Mental Health Professional to determine if the inmate has a serious mental illness (SMI) or to determine if Restrictive Housing is otherwise clinically contraindicated based on clinical standards adopted by the Department of Correction, with said standards adopted in consultation with the Department of Mental Health, and the Qualified Mental Health Professional's clinical judgment.
  ⟨.duty, "an inmate", (.both (.fact "Before placement in Restrictive Housing") (.fact "if the inmate has a serious mental illness (SMI) or to determine if Restrictive Housing is otherwise clinically contraindicated based on clinical standards adopted by the Department of Correction, with said standards adopted in consultation with the Department of Mental Health, and the Qualified Mental Health Professional's clinical judgment")), .no, "be screened by a Qualified Mental Health Professional to determine", [], (.fact "be screened by a Qualified Mental Health Professional to determine"), .review, 15419⟩,
  -- Additional mental health procedures and treatment attendant to Restrictive Housing placement shall comport with the requirements set forth in 103 DOC 650: Mental Health Services.
  ⟨.duty, "Additional mental health procedures and treatment attendant to Restrictive Housing placement", .yes, .no, "comport with the requirements set forth in 103 DOC 650: Mental Health Services", [], (.fact "comport with the requirements set forth in 103 DOC 650: Mental Health Services"), .draft, 15420⟩,
  -- Additionally, prior to or immediately upon placement in Restrictive Housing, the inmate shall be screened by medical staff.
  ⟨.duty, "Additionally, prior to or immediately the inmate", (.fact "upon placement in Restrictive Housing"), .no, "be screened by medical staff", [], (.fact "be screened by medical staff"), .review, 15421⟩,
  -- Screening by medical staff shall include a determination of any medical contraindications to Restrictive Housing, including the existence of a permanent physical disability that precludes placement in Restrictive Housing, in which the inmate shall not be placed in Restrictive Housing.
  ⟨.inclusion, "Screening by medical staff", .yes, .no, "a determination of any medical contraindications to Restrictive Housing, including the existence of a permanent physical disability that precludes placement in Restrictive Housing, in which the inmate shall not be placed in Restrictive Housing", [], (.fact "a determination of any medical contraindications to Restrictive Housing, including the existence of a permanent physical disability that precludes placement in Restrictive Housing, in which the inmate shall not be placed in Restrictive Housing"), .review, 15422⟩,
  -- This screening shall be documented and placed in the inmate's medical record.
  ⟨.duty, "This screening", .yes, .no, "be documented and placed in the inmate's medical record", [], (.fact "be documented and placed in the inmate's medical record"), .review, 15423⟩,
  -- This shall be documented on the RHU Inmate Information screen.
  ⟨.duty, "This", .yes, .no, "be documented on the RHU Inmate Information screen", [], (.fact "be documented on the RHU Inmate Information screen"), .review, 15424⟩
]
def art824 : Article := ⟨824,"103 CMR 423.08",art824p0⟩

-- 103 CMR 423.09 https://www.mass.gov/regulations/103-CMR-42300-restrictive-housing
def art825p0 : Array Rule := #[
  -- The fact that an inmate is lesbian, gay, bisexual, transgender, queer or intersex or has a gender identity or expression or sexual orientation uncommon in general population shall not be grounds for placement in Restrictive Housing.
  ⟨.ban, "The fact", (.fact "that an inmate is lesbian, gay, bisexual, transgender, queer or intersex or has a gender identity or expression or sexual orientation uncommon in general population"), .no, "be grounds for placement in Restrictive Housing", [], (.fact "be grounds for placement in Restrictive Housing"), .review, 15425⟩,
  -- A pregnant inmate shall not be placed in Restrictive Housing.
  ⟨.ban, "A pregnant inmate", .yes, .no, "be placed in Restrictive Housing", [], (.fact "be placed in Restrictive Housing"), .review, 15426⟩,
  -- In accordance with 103 DOC 422.05: Transfer to Awaiting Action Status, an inmate who is classified to a Department protective custody unit/Special Housing Unit may be placed in Restrictive Housing for reasons unrelated to protective custody needs for a period that shall not exceed 45 days, unless the Commissioner personally approves a further period or periods of not more than 15 days.
  ⟨.permission, "In accordance with 103 DOC 422.05: Transfer to Awaiting Action Status, an inmate", (.fact "who is classified to a Department protective custody unit/Special Housing Unit"), (.fact "unless the Commissioner personally approves a further period or periods of not more than 15 days"), "be placed in Restrictive Housing for reasons unrelated to protective custody needs for a period that shall not exceed 45 days", [], (.fact "be placed in Restrictive Housing for reasons unrelated to protective custody needs for a period that shall not exceed 45 days"), .review, 15427⟩,
  -- In no event shall the total amount of time on Restrictive Housing status for such inmate exceed 90 days.
  ⟨.duty, "In no event", .yes, .no, "the total amount of time on Restrictive Housing status for such inmate exceed 90 days", [], (.fact "the total amount of time on Restrictive Housing status for such inmate exceed 90 days"), .review, 15428⟩,
  -- An inmate with an anticipated release date (release from the custody of the Department) of less than 120 days shall not be held in Restrictive Housing unless:
  ⟨.ban, "An inmate with an anticipated release date (release from the custody of the Department) of less than 120 days", .yes, (.fact "unless"), "be held in Restrictive Housing", [⟨"less than 120 days",.lt,120,1,"day"⟩], (.fact "be held in Restrictive Housing"), .review, 15429⟩,
  -- (a) the placement in Restrictive Housing is limited to not more than five days;
  ⟨.statement, "", .yes, .no, "(a) the placement in Restrictive Housing is limited to not more than five days;", [⟨"not more than five days",.le,5,1,"day"⟩], (.fact "(a) the placement in Restrictive Housing is limited to not more than five days;"), .nonoperative, 15430⟩,
  -- or (b) the inmate poses a substantial and immediate threat.
  ⟨.statement, "", .yes, .no, "or (b) the inmate poses a substantial and immediate threat.", [], (.fact "or (b) the inmate poses a substantial and immediate threat."), .nonoperative, 15431⟩,
  -- When an inmate in Restrictive Housing is expected to be released to the community within 40 days, any continued retention of the inmate in Restrictive Housing must be authorized by the Deputy Commissioner of Prisons or designee.
  ⟨.duty, "any continued retention of the inmate in Restrictive Housing", (.fact "When an inmate in Restrictive Housing is expected to be released to the community within 40 days"), .no, "be authorized by the Deputy Commissioner of Prisons or designee", [⟨"within 40 days",.le,40,1,"day"⟩], (.fact "be authorized by the Deputy Commissioner of Prisons or designee"), .review, 15432⟩,
  -- When the inmate is released to the community directly from Restrictive Housing, the release shall be documented in an incident report indicating the approving authority for the continued placement in Restrictive Housing, the detailed release plan, and the required notifications provided in accordance with 103 DOC 493: Reentry Policy, 103 DOC 407: Victim Service Unit, and 103 DOC 404: Inmate Release Policy.
  ⟨.duty, "the release", (.fact "When the inmate is released to the community directly from Restrictive Housing"), .no, "be documented in an incident report indicating the approving authority for the continued placement in Restrictive Housing, the detailed release plan, and the required notifications provided in accordance with 103 DOC 493: Reentry Policy, 103 DOC 407: Victim Service Unit, and 103 DOC 404: Inmate Release Policy", [], (.fact "be documented in an incident report indicating the approving authority for the continued placement in Restrictive Housing, the detailed release plan, and the required notifications provided in accordance with 103 DOC 493: Reentry Policy, 103 DOC 407: Victim Service Unit, and 103 DOC 404: Inmate Release Policy"), .review, 15433⟩,
  -- The requirements of this paragraph do not apply to immediate court-ordered releases.
  ⟨.exceptionRule, "The requirements of this paragraph", .yes, .no, "immediate court-ordered releases", [], (.fact "immediate court-ordered releases"), .review, 15434⟩,
  -- (1) All Inmates in Restrictive Housing.
  ⟨.statement, "", .yes, .no, "(1) All Inmates in Restrictive Housing.", [], (.fact "(1) All Inmates in Restrictive Housing."), .nonoperative, 15435⟩,
  -- During normal business hours, the Shift Commander may order the immediate removal of an inmate from general population to Restrictive Housing.
  ⟨.permission, "the Shift Commander", (.fact "During normal business hours"), .no, "order the immediate removal of an inmate from general population to Restrictive Housing", [], (.fact "order the immediate removal of an inmate from general population to Restrictive Housing"), .review, 15436⟩,
  -- This action will be approved, denied, or modified within 24 hours by the Superintendent or designee.
  ⟨.procedure, "This action", .yes, .no, "be approved, denied, or modified within 24 hours by the Superintendent or designee", [⟨"within 24 hours",.le,24,1,"hour"⟩], (.fact "be approved, denied, or modified within 24 hours by the Superintendent or designee"), .review, 15437⟩,
  -- During non-business hours, the Shift Commander may order the removal of an inmate from general population to Restrictive Housing and the institution duty officer shall be the reviewing authority.
  ⟨.permission, "the Shift Commander", (.fact "During non-business hours"), .no, "order the removal of an inmate from general population to Restrictive Housing and the institution duty officer shall be the reviewing authority", [], (.fact "order the removal of an inmate from general population to Restrictive Housing and the institution duty officer shall be the reviewing authority"), .review, 15438⟩,
  -- (a) Once an inmate is placed in Restrictive Housing, the inmate's status shall be reviewed by the Placement Review Committee every Monday, Wednesday and Friday.
  ⟨.duty, "Once an inmate is placed in Restrictive Housing, the inmate's status", .yes, .no, "be reviewed by the Placement Review Committee every Monday, Wednesday and Friday", [], (.fact "be reviewed by the Placement Review Committee every Monday, Wednesday and Friday"), .review, 15439⟩,
  -- At each Placement Review, the Placement Review Committee shall determine whether: 1. the inmate's placement in Restrictive Housing is reasonably expected to last more than 60 days;
  ⟨.duty, "At each Placement Review, the Placement Review Committee", .yes, .no, "determine whether: 1. the inmate's placement in Restrictive Housing is reasonably expected to last more than 60 days", [], (.fact "determine whether: 1. the inmate's placement in Restrictive Housing is reasonably expected to last more than 60 days"), .review, 15440⟩,
  -- 2. continued placement in Restrictive Housing is appropriate;
  ⟨.statement, "", .yes, .no, "2. continued placement in Restrictive Housing is appropriate;", [], (.fact "2. continued placement in Restrictive Housing is appropriate;"), .nonoperative, 15441⟩,
  -- 3. transfer to a Secure Adjustment Unit is appropriate;
  ⟨.statement, "", .yes, .no, "3. transfer to a Secure Adjustment Unit is appropriate;", [], (.fact "3. transfer to a Secure Adjustment Unit is appropriate;"), .nonoperative, 15442⟩,
  -- or 4. release from Restrictive Housing is appropriate.
  ⟨.statement, "", .yes, .no, "or 4. release from Restrictive Housing is appropriate.", [], (.fact "or 4. release from Restrictive Housing is appropriate."), .nonoperative, 15443⟩,
  -- (b) At each Placement Review, the Placement Review Committee shall review the reason(s) for placement, threat to institutional security, pending disciplinary issues, disciplinary sanctions, classification issues, enemy situations, mental health issues, attitude toward authority, willingness and ability to live with others, and any other pertinent information.
  ⟨.duty, "At each Placement Review, the Placement Review Committee", .yes, .no, "review the reason(s) for placement, threat to institutional security, pending disciplinary issues, disciplinary sanctions, classification issues, enemy situations, mental health issues, attitude toward authority, willingness and ability to live with others, and any other pertinent information", [], (.fact "review the reason(s) for placement, threat to institutional security, pending disciplinary issues, disciplinary sanctions, classification issues, enemy situations, mental health issues, attitude toward authority, willingness and ability to live with others, and any other pertinent information"), .review, 15444⟩,
  -- These reviews shall be documented in the Restrictive Housing review screen in IMS.
  ⟨.duty, "These reviews", .yes, .no, "be documented in the Restrictive Housing review screen in IMS", [], (.fact "be documented in the Restrictive Housing review screen in IMS"), .review, 15445⟩,
  -- (c) After each Placement Review, the inmate shall be retained in Restrictive Housing only if the Superintendent or designee determines that the inmate poses an unacceptable risk: 1. to the safety of others;
  ⟨.duty, "the inmate", (.both (.fact "After each Placement Review") (.fact "only if the Superintendent or designee determines that the inmate poses an unacceptable risk: 1. to the safety of others")), .no, "be retained in Restrictive Housing", [], (.fact "be retained in Restrictive Housing"), .review, 15446⟩,
  -- 2. of damage or destruction or property;
  ⟨.statement, "", .yes, .no, "2. of damage or destruction or property;", [], (.fact "2. of damage or destruction or property;"), .nonoperative, 15447⟩,
  -- or 3. to the operation of a correctional facility.
  ⟨.statement, "", .yes, .no, "or 3. to the operation of a correctional facility.", [], (.fact "or 3. to the operation of a correctional facility."), .nonoperative, 15448⟩
]
def art825p1 : Array Rule := #[
  -- In the case of inmates held in Restrictive Housing for personal safety needs, a certification by the Commissioner or designee shall be completed after each Placement Review.
  ⟨.duty, "a certification by the Commissioner or designee", (.fact "In the case of inmates held in Restrictive Housing for personal safety needs"), .no, "be completed after each Placement Review", [], (.fact "be completed after each Placement Review"), .review, 15449⟩,
  -- (d) Upon a determination by the Placement Review Committee that the inmate's placement in Restrictive Housing is reasonably expected to last more than 60 days, within 15 days of such determination: 1. the inmate shall be served with written behavior standards and program participation goals that will increase the inmate's chances of a less restrictive placement upon next Placement Review;
  ⟨.duty, "within 15 days of such determination: 1. the inmate", (.both (.fact "Upon a determination by the Placement Review Committee that the inmate's placement in Restrictive Housing is reasonably expected to last more than 60 days") (.fact "upon next Placement Review")), .no, "be served with written behavior standards and program participation goals that will increase the inmate's chances of a less restrictive placement", [⟨"more than 60 days",.gt,60,1,"day"⟩, ⟨"within 15 days",.le,15,1,"day"⟩], (.fact "be served with written behavior standards and program participation goals that will increase the inmate's chances of a less restrictive placement"), .review, 15450⟩,
  -- and 2. the inmate shall thereafter receive the reviews set forth in 103 CMR 423.09(3).
  ⟨.duty, "and 2. the inmate", .yes, .no, "thereafter receive the reviews set forth in 103 CMR 423.09(3)", [], (.fact "thereafter receive the reviews set forth in 103 CMR 423.09(3)"), .review, 15451⟩,
  -- An inmate's failure to meet some or all of the standards and goals shall not preclude an inmate's release from Restrictive Housing.
  ⟨.ban, "An inmate's failure to meet some or all of the standards and goals", .yes, .no, "preclude an inmate's release from Restrictive Housing", [], (.fact "preclude an inmate's release from Restrictive Housing"), .draft, 15452⟩,
  -- (e) The inmate shall receive periodic verbal notification as to his or her status or change in status.
  ⟨.duty, "The inmate", .yes, .no, "receive periodic verbal notification as to his or her status or change in status", [], (.fact "receive periodic verbal notification as to his or her status or change in status"), .review, 15453⟩,
  -- Said periodic verbal notification may be provided during rounds by the CPO or Deputy Superintendent of Reentry or designee.
  ⟨.permission, "Said periodic verbal notification", .yes, .no, "be provided during rounds by the CPO or Deputy Superintendent of Reentry or designee", [], (.fact "be provided during rounds by the CPO or Deputy Superintendent of Reentry or designee"), .review, 15454⟩,
  -- (2) Inmates in Restrictive Housing Less than 30 Days.
  ⟨.statement, "", .yes, .no, "(2) Inmates in Restrictive Housing Less than 30 Days.", [⟨"Less than 30 Days",.lt,30,1,"day"⟩], (.fact "(2) Inmates in Restrictive Housing Less than 30 Days."), .nonoperative, 15455⟩,
  -- (a) SMI Inmates. An inmate shall not be held in Restrictive Housing if the inmate has been determined to have a serious mental illness (SMI) or a finding has been made by a Qualified Mental Health Professional that Restrictive Housing is clinically contraindicated unless, no later than 72 hours after the Restrictive Housing placement or finding, the Commissioner or a designee certifies in writing: 1. the reason why the inmate may not be safely held in the general population;
  ⟨.ban, "SMI Inmates. An inmate", (.fact "if the inmate has been determined to have a serious mental illness (SMI) or a finding has been made by a Qualified Mental Health Professional that Restrictive Housing is clinically contraindicated unless, no later than 72 hours after the Restrictive Housing placement or finding, the Commissioner or a designee certifies in writing: 1. the reason why the inmate may not be safely held in the general population"), .no, "be held in Restrictive Housing", [⟨"no later than 72 hours",.le,72,1,"hour"⟩], (.fact "be held in Restrictive Housing"), .review, 15456⟩,
  -- 2. that there is no available placement in an STU or SAU;
  ⟨.statement, "", .yes, .no, "2. that there is no available placement in an STU or SAU;", [], (.fact "2. that there is no available placement in an STU or SAU;"), .nonoperative, 15457⟩,
  -- 3. that efforts are being undertaken to find appropriate housing and the status of the efforts;
  ⟨.statement, "", .yes, .no, "3. that efforts are being undertaken to find appropriate housing and the status of the efforts;", [], (.fact "3. that efforts are being undertaken to find appropriate housing and the status of the efforts;"), .nonoperative, 15458⟩,
  -- and 4. the anticipated time frame for resolution.
  ⟨.statement, "", .yes, .no, "and 4. the anticipated time frame for resolution.", [], (.fact "and 4. the anticipated time frame for resolution."), .nonoperative, 15459⟩,
  -- A copy of the written certification shall be provided to the inmate.
  ⟨.duty, "A copy of the written certification", .yes, .no, "be provided to the inmate", [], (.fact "be provided to the inmate"), .review, 15460⟩,
  -- Such inmates shall be reviewed thereafter by the Placement Review Committee at least every Monday, Wednesday and Friday.
  ⟨.duty, "Such inmates", .yes, .no, "be reviewed thereafter by the Placement Review Committee at least every Monday, Wednesday and Friday", [], (.fact "be reviewed thereafter by the Placement Review Committee at least every Monday, Wednesday and Friday"), .review, 15461⟩,
  -- (b) Inmates with Safety Needs. Upon verification that an inmate requires separation from general population to protect the inmate from harm by others, the inmate shall not be placed in Restrictive Housing, but shall be placed in a housing unit that provides approximately the same conditions, privileges, amenities and opportunities as in general population;
  ⟨.ban, "Inmates with Safety Needs. the inmate", (.fact "Upon verification that an inmate requires separation from general population to protect the inmate from harm by others"), .no, "be placed in Restrictive Housing, but shall be placed in a housing unit that provides approximately the same conditions, privileges, amenities and opportunities as in general population", [], (.fact "be placed in Restrictive Housing, but shall be placed in a housing unit that provides approximately the same conditions, privileges, amenities and opportunities as in general population"), .review, 15462⟩,
  -- provided however, that the inmate may be placed in Restrictive Housing for no more than 72 hours while suitable housing is located.
  ⟨.permission, "provided however", (.fact "that the inmate"), .no, "be placed in Restrictive Housing for no more than 72 hours while suitable housing is located", [⟨"no more than 72 hours",.le,72,1,"hour"⟩], (.fact "be placed in Restrictive Housing for no more than 72 hours while suitable housing is located"), .review, 15463⟩,
  -- An inmate shall not be held in Restrictive Housing to protect the inmate from harm by others for more than 72 hours, unless the Commissioner or a designee certifies in writing: 1. the reason why the inmate may not be safely held in the general population;
  ⟨.ban, "An inmate", .yes, (.fact "unless the Commissioner or a designee certifies in writing: 1. the reason why the inmate may not be safely held in the general population"), "be held in Restrictive Housing to protect the inmate from harm by others for more than 72 hours", [⟨"more than 72 hours",.gt,72,1,"hour"⟩], (.fact "be held in Restrictive Housing to protect the inmate from harm by others for more than 72 hours"), .review, 15464⟩,
  -- 2. that there is no available placement in a unit comparable to general population;
  ⟨.statement, "", .yes, .no, "2. that there is no available placement in a unit comparable to general population;", [], (.fact "2. that there is no available placement in a unit comparable to general population;"), .nonoperative, 15465⟩,
  -- 3. that efforts are being undertaken to find appropriate housing and the status of the efforts;
  ⟨.statement, "", .yes, .no, "3. that efforts are being undertaken to find appropriate housing and the status of the efforts;", [], (.fact "3. that efforts are being undertaken to find appropriate housing and the status of the efforts;"), .nonoperative, 15466⟩,
  -- and 4. the anticipated time frame for resolution.
  ⟨.statement, "", .yes, .no, "and 4. the anticipated time frame for resolution.", [], (.fact "and 4. the anticipated time frame for resolution."), .nonoperative, 15467⟩,
  -- A copy of the written certification shall be provided to the inmate.
  ⟨.duty, "A copy of the written certification", .yes, .no, "be provided to the inmate", [], (.fact "be provided to the inmate"), .review, 15468⟩,
  -- Such inmates shall be reviewed thereafter by the Placement Review Committee every Monday, Wednesday and Friday.
  ⟨.duty, "Such inmates", .yes, .no, "be reviewed thereafter by the Placement Review Committee every Monday, Wednesday and Friday", [], (.fact "be reviewed thereafter by the Placement Review Committee every Monday, Wednesday and Friday"), .review, 15469⟩,
  -- The written certification by the Commissioner or designee, as described above, shall be completed after each Placement Review.
  ⟨.duty, "The written certification by the Commissioner or designee, as described above", .yes, .no, "be completed after each Placement Review", [], (.fact "be completed after each Placement Review"), .review, 15470⟩,
  -- (c) Inmates Awaiting Adjudication of Disciplinary Charges.
  ⟨.statement, "", .yes, .no, "(c) Inmates Awaiting Adjudication of Disciplinary Charges.", [], (.fact "(c) Inmates Awaiting Adjudication of Disciplinary Charges."), .nonoperative, 15471⟩,
  -- Inmates in Restrictive Housing who are awaiting the adjudication of disciplinary charges shall be reviewed by the Placement Review Committee every Monday, Wednesday and Friday.
  ⟨.duty, "Inmates in Restrictive Housing", (.fact "who are awaiting the adjudication of disciplinary charges"), .no, "be reviewed by the Placement Review Committee every Monday, Wednesday and Friday", [], (.fact "be reviewed by the Placement Review Committee every Monday, Wednesday and Friday"), .review, 15472⟩
]
def art825p2 : Array Rule := #[
  -- (d) Inmates in Restrictive Housing for Other Reasons.
  ⟨.statement, "", .yes, .no, "(d) Inmates in Restrictive Housing for Other Reasons.", [], (.fact "(d) Inmates in Restrictive Housing for Other Reasons."), .nonoperative, 15473⟩,
  -- Inmates e.g., pending investigation, pending classification, pending transfer, or refusing housing placement.
  ⟨.statement, "", .yes, .no, "Inmates e.g., pending investigation, pending classification, pending transfer, or refusing housing placement.", [], (.fact "Inmates e.g., pending investigation, pending classification, pending transfer, or refusing housing placement."), .nonoperative, 15474⟩,
  -- Inmates in Restrictive Housing for any other reason shall be reviewed by the Placement Review Committee every Monday, Wednesday and Friday.
  ⟨.duty, "Inmates in Restrictive Housing for any other reason", .yes, .no, "be reviewed by the Placement Review Committee every Monday, Wednesday and Friday", [], (.fact "be reviewed by the Placement Review Committee every Monday, Wednesday and Friday"), .review, 15475⟩,
  -- (3) Inmates in Restrictive Housing 30 Days or More.
  ⟨.statement, "", .yes, .no, "(3) Inmates in Restrictive Housing 30 Days or More.", [⟨"30 Days or More",.ge,30,1,"day"⟩], (.fact "(3) Inmates in Restrictive Housing 30 Days or More."), .nonoperative, 15476⟩,
  -- (a) 30-Day CPO Review. Every inmate in Restrictive Housing for 30 days or more shall be provided with the following review within 30 days of his or her Restrictive Housing placement.
  ⟨.duty, "30-Day CPO Review. Every inmate in Restrictive Housing for 30 days or more", .yes, .no, "be provided with the following review within 30 days of his or her Restrictive Housing placement", [⟨"30 days or more",.ge,30,1,"day"⟩, ⟨"within 30 days",.le,30,1,"day"⟩], (.fact "be provided with the following review within 30 days of his or her Restrictive Housing placement"), .review, 15477⟩,
  -- Each such inmate shall be provided: 1.
  ⟨.duty, "Each such inmate", .yes, .no, "be provided: 1", [], (.fact "be provided: 1"), .review, 15478⟩,
  -- 48 hours written notice prior to the review;
  ⟨.statement, "", .yes, .no, "48 hours written notice prior to the review;", [], (.fact "48 hours written notice prior to the review;"), .nonoperative, 15479⟩,
  -- 2. the opportunity to participate in the review in person;
  ⟨.statement, "", .yes, .no, "2. the opportunity to participate in the review in person;", [], (.fact "2. the opportunity to participate in the review in person;"), .nonoperative, 15480⟩,
  -- 3. a written statement as to the evidence relied on and the reasons for the placement decision if no placement change is ordered;
  ⟨.statement, "", .yes, .no, "3. a written statement as to the evidence relied on and the reasons for the placement decision if no placement change is ordered;", [], (.fact "3. a written statement as to the evidence relied on and the reasons for the placement decision if no placement change is ordered;"), .nonoperative, 15481⟩,
  -- and 4. written behavior standards and program participation goals that will increase the inmate's chances of a less restrictive placement upon the next Placement Review if no placement change was ordered.
  ⟨.procedure, "and 4. written behavior standards and program participation goals", (.both (.fact "upon the next Placement Review if no placement change was ordered") (.fact "that")), .no, "increase the inmate's chances of a less restrictive placement", [], (.fact "increase the inmate's chances of a less restrictive placement"), .review, 15482⟩,
  -- Notice: The CPO shall provide the inmate with at least 48 hours advance written notice of the review.
  ⟨.duty, "Notice: The CPO", .yes, .no, "provide the inmate with at least 48 hours advance written notice of the review", [⟨"at least 48 hours",.ge,48,1,"hour"⟩], (.fact "provide the inmate with at least 48 hours advance written notice of the review"), .review, 15483⟩,
  -- The notice shall state the basis upon which the inmate is housed in Restrictive Housing.
  ⟨.duty, "The notice", (.fact "upon which the inmate is housed in Restrictive Housing"), .no, "state the basis", [], (.fact "state the basis"), .draft, 15484⟩,
  -- The notice shall also state the nature of the threat requiring the Restrictive Housing placement.
  ⟨.duty, "The notice", .yes, .no, "also state the nature of the threat requiring the Restrictive Housing placement", [], (.fact "also state the nature of the threat requiring the Restrictive Housing placement"), .draft, 15485⟩,
  -- Notice shall be documented and may be waived by the inmate in writing.
  ⟨.duty, "Notice", .yes, .no, "be documented and may be waived by the inmate in writing", [], (.fact "be documented and may be waived by the inmate in writing"), .review, 15486⟩,
  -- CPO Review: The CPO shall conduct the review.
  ⟨.duty, "CPO Review: The CPO", .yes, .no, "conduct the review", [], (.fact "conduct the review"), .review, 15487⟩,
  -- The inmate shall be offered the opportunity to participate in the review in person.
  ⟨.duty, "The inmate", .yes, .no, "be offered the opportunity to participate in the review in person", [], (.fact "be offered the opportunity to participate in the review in person"), .review, 15488⟩,
  -- The review shall not be conducted at cell front.
  ⟨.ban, "The review", .yes, .no, "be conducted at cell front", [], (.fact "be conducted at cell front"), .review, 15489⟩,
  -- The inmate's failure to appear at the scheduled review shall be deemed a refusal to appear but shall not be held against the inmate.
  ⟨.construction, "The inmate's failure to appear at the scheduled review", .yes, .no, "shall be deemed a refusal to appear but shall not be held against the inmate", [], (.fact "shall be deemed a refusal to appear but shall not be held against the inmate"), .review, 15490⟩,
  -- The inmate's refusal to attend the review shall be documented in IMS.
  ⟨.duty, "The inmate's refusal to attend the review", .yes, .no, "be documented in IMS", [], (.fact "be documented in IMS"), .review, 15491⟩,
  -- At the review, the inmate may offer a verbal and/or written statement and/or submit documentation to contest the rationale for his or her placement in Restrictive Housing.
  ⟨.permission, "At the review, the inmate", .yes, .no, "offer a verbal and/or written statement and/or submit documentation to contest the rationale for his or her placement in Restrictive Housing", [], (.fact "offer a verbal and/or written statement and/or submit documentation to contest the rationale for his or her placement in Restrictive Housing"), .review, 15492⟩,
  -- The inmate shall not be entitled to call witnesses or to representation by counsel.
  ⟨.construction, "The inmate", .yes, .no, "be entitled to call witnesses or to representation by counsel", [], (.fact "be entitled to call witnesses or to representation by counsel"), .review, 15493⟩,
  -- At the conclusion of the review, the CPO shall inform the inmate orally of the recommendation as to whether there is a need for the inmate's continued placement in Restrictive Housing.
  ⟨.duty, "At the conclusion of the review, the CPO", .yes, .no, "inform the inmate orally of the recommendation as to whether there is a need for the inmate's continued placement in Restrictive Housing", [], (.fact "inform the inmate orally of the recommendation as to whether there is a need for the inmate's continued placement in Restrictive Housing"), .draft, 15494⟩,
  -- Recommendation: Within two calendar days of the review, the CPO shall enter a recommendation in IMS as to whether the inmate should continue to be housed in Restrictive Housing.
  ⟨.duty, "Recommendation: Within two calendar days of the review, the CPO", .yes, .no, "enter a recommendation in IMS as to whether the inmate should continue to be housed in Restrictive Housing", [⟨"Within two calendar days",.le,2,1,"calendar day"⟩], (.fact "enter a recommendation in IMS as to whether the inmate should continue to be housed in Restrictive Housing"), .review, 15495⟩,
  -- A copy of this recommendation shall be served on the inmate.
  ⟨.duty, "A copy of this recommendation", .yes, .no, "be served on the inmate", [], (.fact "be served on the inmate"), .review, 15496⟩
]
def art825p3 : Array Rule := #[
  -- The recommendation shall include, but not be limited to, a description of the underlying basis that led to the Restrictive Housing placement (e.g., pending disciplinary hearing), and a determination whether the inmate's return to general population would pose an unacceptable risk to life, property, staff or other inmates, or to the security or orderly running of the institution.
  ⟨.inclusion, "The recommendation", .yes, .no, "but not be limited to, a description of the underlying basis that led to the Restrictive Housing placement (e.g., pending disciplinary hearing), and a determination whether the inmate's return to general population would pose an unacceptable risk to life, property, staff or other inmates, or to the security or orderly running of the institution", [], (.fact "but not be limited to, a description of the underlying basis that led to the Restrictive Housing placement (e.g., pending disciplinary hearing), and a determination whether the inmate's return to general population would pose an unacceptable risk to life, property, staff or other inmates, or to the security or orderly running of the institution"), .review, 15497⟩,
  -- Unless an investigation or safety or security concerns could be compromised, the written recommendation shall generally describe the factual basis or bases of the recommendation, including a brief description of any evidence relied upon by the CPO.
  ⟨.duty, "the written recommendation", (.fact "upon by the CPO"), (.fact "Unless an investigation or safety or security concerns could be compromised"), "generally describe the factual basis or bases of the recommendation, including a brief description of any evidence relied", [], (.fact "generally describe the factual basis or bases of the recommendation, including a brief description of any evidence relied"), .review, 15498⟩,
  -- The written recommendation shall also document whether the inmate made or submitted any statement or documents, and, when appropriate, that any such statement and/or documents were considered.
  ⟨.duty, "The written recommendation", (.fact "when appropriate, that any such statement and/or documents were considered"), .no, "also document whether the inmate made or submitted any statement or documents, and", [], (.fact "also document whether the inmate made or submitted any statement or documents, and"), .review, 15499⟩,
  -- Standards/Goals: Within two calendar days of the review, the inmate shall also be served with written notice of the behavioral standards and program participation goals that will increase the inmate's chances of a less restrictive placement upon next Placement Review.
  ⟨.duty, "Standards/Goals: Within two calendar days of the review, the inmate", (.fact "upon next Placement Review"), .no, "also be served with written notice of the behavioral standards and program participation goals that will increase the inmate's chances of a less restrictive placement", [⟨"Within two calendar days",.le,2,1,"calendar day"⟩], (.fact "also be served with written notice of the behavioral standards and program participation goals that will increase the inmate's chances of a less restrictive placement"), .review, 15500⟩,
  -- The written notice shall include a list of the specific programs being recommended for the inmate while in Restrictive Housing at that facility.
  ⟨.inclusion, "The written notice", .yes, .no, "a list of the specific programs being recommended for the inmate while in Restrictive Housing at that facility", [], (.fact "a list of the specific programs being recommended for the inmate while in Restrictive Housing at that facility"), .draft, 15501⟩,
  -- Inmate Appeal: If the inmate disagrees with the written recommendation of the CPO, the inmate may submit a written appeal within five business days of service of the written recommendation.
  ⟨.permission, "Inmate Appeal: the inmate", (.fact "If the inmate disagrees with the written recommendation of the CPO"), .no, "submit a written appeal within five business days of service of the written recommendation", [⟨"within five business days",.le,5,1,"business day"⟩], (.fact "submit a written appeal within five business days of service of the written recommendation"), .review, 15502⟩,
  -- Final Decision: Within five calendar days after the close of the appeal period, i.e., the last date upon which the inmate would be entitled to submit an appeal, the Superintendent or designee shall render the final decision in IMS and provide the inmate with such decision in writing.
  ⟨.duty, "Final Decision: Within five calendar days after the close of the appeal period, i.e., the last date the Superintendent or designee", (.fact "upon which the inmate would be entitled to submit an appeal"), .no, "render the final decision in IMS and provide the inmate with such decision in writing", [⟨"Within five calendar days",.le,5,1,"calendar day"⟩], (.fact "render the final decision in IMS and provide the inmate with such decision in writing"), .review, 15503⟩,
  -- If it is determined that the inmate shall remain in Restrictive Housing, the written decision shall explain the reasons for the inmate's continued placement/status including, but not limited to, a description of the underlying basis that led to the Restrictive Housing placement (e.g., pending disciplinary hearing) and an explanation why the inmate's return to general population would pose an unacceptable risk to life, property, staff or other inmates, or to the security or orderly running of the institution.
  ⟨.duty, "", (.fact "If it is determined that the inmate"), .no, "remain in Restrictive Housing, the written decision shall explain the reasons for the inmate's continued placement/status including, but not limited to, a description of the underlying basis that led to the Restrictive Housing placement (e.g., pending disciplinary hearing) and an explanation why the inmate's return to general population would pose an unacceptable risk to life, property, staff or other inmates, or to the security or orderly running of the institution", [], (.fact "remain in Restrictive Housing, the written decision shall explain the reasons for the inmate's continued placement/status including, but not limited to, a description of the underlying basis that led to the Restrictive Housing placement (e.g., pending disciplinary hearing) and an explanation why the inmate's return to general population would pose an unacceptable risk to life, property, staff or other inmates, or to the security or orderly running of the institution"), .review, 15504⟩,
  -- Assistance: An inmate, either verbally or in writing, may seek an accommodation pursuant to 103 DOC 408: Reasonable Accommodations for Inmates, for the review and appeal.
  ⟨.permission, "Assistance: An inmate, either verbally or in writing", .yes, .no, "seek an accommodation pursuant to 103 DOC 408: Reasonable Accommodations for Inmates, for the review and appeal", [], (.fact "seek an accommodation pursuant to 103 DOC 408: Reasonable Accommodations for Inmates, for the review and appeal"), .review, 15505⟩,
  -- It shall be the inmate's responsibility to request such assistance within a reasonable time prior to the scheduled hearing or appeal.
  ⟨.construction, "It", .yes, .no, "be the inmate's responsibility to request such assistance within a reasonable time prior to the scheduled hearing or appeal", [], (.fact "be the inmate's responsibility to request such assistance within a reasonable time prior to the scheduled hearing or appeal"), .review, 15506⟩,
  -- Whenever said request is made, the Institution's Americans with Disabilities Act (ADA) Coordinator shall determine what accommodations, if any, are reasonable pursuant to the procedures set forth in 103 DOC 408.
  ⟨.duty, "the Institution's Americans with Disabilities Act (ADA) Coordinator", (.both (.fact "Whenever said request is made") (.fact "if any, are reasonable pursuant to the procedures set forth in 103 DOC 408")), .no, "determine what accommodations", [], (.fact "determine what accommodations"), .draft, 15507⟩,
  -- (b) Placement Reviews. 1. SMI Inmates.
  ⟨.statement, "", .yes, .no, "(b) Placement Reviews. 1. SMI Inmates.", [], (.fact "(b) Placement Reviews. 1. SMI Inmates."), .nonoperative, 15508⟩,
  -- An inmate diagnosed with an SMI shall not be held in Restrictive Housing for more than 30 days unless the Placement Review Committee determines that the inmate poses an immediate and present danger to others or the safety of the institution.
  ⟨.ban, "An inmate diagnosed with an SMI", .yes, (.fact "unless the Placement Review Committee determines that the inmate poses an immediate and present danger to others or the safety of the institution"), "be held in Restrictive Housing for more than 30 days", [⟨"more than 30 days",.gt,30,1,"day"⟩], (.fact "be held in Restrictive Housing for more than 30 days"), .review, 15509⟩,
  -- Such inmates who are diagnosed with an SMI shall continue to be reviewed by the Placement Review Committee every Monday, Wednesday and Friday.
  ⟨.duty, "Such inmates", (.fact "who are diagnosed with an SMI"), .no, "continue to be reviewed by the Placement Review Committee every Monday, Wednesday and Friday", [], (.fact "continue to be reviewed by the Placement Review Committee every Monday, Wednesday and Friday"), .review, 15510⟩,
  -- At each Placement Review, the inmate shall be: a. provided with 24 hours written notice prior to each Placement Review;
  ⟨.duty, "At each Placement Review, the inmate", .yes, .no, "be: a. provided with 24 hours written notice prior to each Placement Review", [], (.fact "be: a. provided with 24 hours written notice prior to each Placement Review"), .review, 15511⟩,
  -- b. provided with the opportunity to participate in each review in writing;
  ⟨.statement, "", .yes, .no, "b. provided with the opportunity to participate in each review in writing;", [], (.fact "b. provided with the opportunity to participate in each review in writing;"), .nonoperative, 15512⟩,
  -- c. provided with a written statement as to the evidence relied on and the reasons for the placement decision if no placement change is ordered;
  ⟨.statement, "", .yes, .no, "c. provided with a written statement as to the evidence relied on and the reasons for the placement decision if no placement change is ordered;", [], (.fact "c. provided with a written statement as to the evidence relied on and the reasons for the placement decision if no placement change is ordered;"), .nonoperative, 15513⟩,
  -- and d. advised, in writing, as to behavior standards and program participation goals that will increase the inmate's chances of a less restrictive placement upon next Placement Review if no placement change was ordered.
  ⟨.procedure, "and d. advised, in writing, as to behavior standards and program participation goals", (.both (.fact "upon next Placement Review if no placement change was ordered") (.fact "that")), .no, "increase the inmate's chances of a less restrictive placement", [], (.fact "increase the inmate's chances of a less restrictive placement"), .review, 15514⟩,
  -- These requirements apply regardless of the underlying reason for the Restrictive Housing placement (e.g., if an inmate diagnosed with an SMI is awaiting adjudication of disciplinary charges, the aforementioned additional requirements shall be afforded for each Monday, Wednesday and Friday review, not for each 15-day review as would otherwise be required if the inmate were not SMI).
  ⟨.duty, "These requirements apply regardless of the underlying reason for the Restrictive Housing placement (e.g., the aforementioned additional requirements", (.both (.fact "if an inmate diagnosed with an SMI is awaiting adjudication of disciplinary charges") (.fact "if the inmate were not SMI)")), .no, "be afforded for each Monday, Wednesday and Friday review, not for each 15-day review as would otherwise be required", [], (.fact "be afforded for each Monday, Wednesday and Friday review, not for each 15-day review as would otherwise be required"), .review, 15515⟩,
  -- For each Placement Review scheduled to occur every 90 days after placement, the procedures set forth in 103 CMR 423.09(3)(c) shall be followed.
  ⟨.duty, "For each Placement Review scheduled to occur every 90 days after placement, the procedures set forth in 103 CMR 423.09(3)(c)", .yes, .no, "be followed", [], (.fact "be followed"), .review, 15516⟩,
  -- 2. Inmates with Safety Needs. Upon verification that an inmate requires separation from general population to protect the inmate from harm by others, the inmate shall not be placed in Restrictive Housing, but shall be placed in a housing unit that provides approximately the same conditions, privileges, amenities and opportunities as in general population;
  ⟨.ban, "2. Inmates with Safety Needs. the inmate", (.fact "Upon verification that an inmate requires separation from general population to protect the inmate from harm by others"), .no, "be placed in Restrictive Housing, but shall be placed in a housing unit that provides approximately the same conditions, privileges, amenities and opportunities as in general population", [], (.fact "be placed in Restrictive Housing, but shall be placed in a housing unit that provides approximately the same conditions, privileges, amenities and opportunities as in general population"), .review, 15517⟩,
  -- provided, however, that the inmate may be placed in Restrictive Housing for no more than 72 hours while suitable housing is located.
  ⟨.permission, "", (.fact "provided, however, that the inmate"), .no, "be placed in Restrictive Housing for no more than 72 hours while suitable housing is located", [⟨"no more than 72 hours",.le,72,1,"hour"⟩], (.fact "be placed in Restrictive Housing for no more than 72 hours while suitable housing is located"), .review, 15518⟩,
  -- Such inmate shall not be held in Restrictive Housing to protect the inmate from harm by others for more than 72 hours unless the Commissioner or a designee certifies in writing: a. the reason why the inmate may not be safely held in the general population;
  ⟨.ban, "Such inmate", .yes, (.fact "unless the Commissioner or a designee certifies in writing: a. the reason why the inmate may not be safely held in the general population"), "be held in Restrictive Housing to protect the inmate from harm by others for more than 72 hours", [⟨"more than 72 hours",.gt,72,1,"hour"⟩], (.fact "be held in Restrictive Housing to protect the inmate from harm by others for more than 72 hours"), .review, 15519⟩,
  -- b. that there is no available placement in a unit comparable to general population;
  ⟨.statement, "", .yes, .no, "b. that there is no available placement in a unit comparable to general population;", [], (.fact "b. that there is no available placement in a unit comparable to general population;"), .nonoperative, 15520⟩
]
def art825p4 : Array Rule := #[
  -- c. that efforts are being undertaken to find appropriate housing and the status of the efforts;
  ⟨.statement, "", .yes, .no, "c. that efforts are being undertaken to find appropriate housing and the status of the efforts;", [], (.fact "c. that efforts are being undertaken to find appropriate housing and the status of the efforts;"), .nonoperative, 15521⟩,
  -- and d. the anticipated time frame for resolution.
  ⟨.statement, "", .yes, .no, "and d. the anticipated time frame for resolution.", [], (.fact "and d. the anticipated time frame for resolution."), .nonoperative, 15522⟩,
  -- A copy of the written certification shall be provided to the inmate.
  ⟨.duty, "A copy of the written certification", .yes, .no, "be provided to the inmate", [], (.fact "be provided to the inmate"), .review, 15523⟩,
  -- Such inmates shall be reviewed thereafter by the Placement Review Committee every Monday, Wednesday and Friday.
  ⟨.duty, "Such inmates", .yes, .no, "be reviewed thereafter by the Placement Review Committee every Monday, Wednesday and Friday", [], (.fact "be reviewed thereafter by the Placement Review Committee every Monday, Wednesday and Friday"), .review, 15524⟩,
  -- The written certification by the Commissioner or designee, as described in 103 CMR 423.09(3)(b)2.a. through d., shall be completed after each Placement Review.
  ⟨.duty, "The written certification by the Commissioner or designee, as described in 103 CMR 423.09(3)(b)2.a. through d", .yes, .no, "be completed after each Placement Review", [], (.fact "be completed after each Placement Review"), .review, 15525⟩,
  -- Except as set forth in 103 CMR 423.09(3)(c), setting forth Placement Reviews that must occur within every 90 days of placement, for each Placement Review the inmate shall be: i. provided with 24 hours written notice prior to each Placement Review;
  ⟨.duty, "setting forth Placement Reviews", (.fact "that"), (.fact "Except as set forth in 103 CMR 423.09(3)(c)"), "occur within every 90 days of placement, for each Placement Review the inmate shall be: i. provided with 24 hours written notice prior to each Placement Review", [], (.fact "occur within every 90 days of placement, for each Placement Review the inmate shall be: i. provided with 24 hours written notice prior to each Placement Review"), .review, 15526⟩,
  -- ii. provided the opportunity to participate in each review in writing;
  ⟨.statement, "", .yes, .no, "ii. provided the opportunity to participate in each review in writing;", [], (.fact "ii. provided the opportunity to participate in each review in writing;"), .nonoperative, 15527⟩,
  -- iii. provided a written statement as to the evidence relied on and the reasons for the placement decision if no placement change is ordered;
  ⟨.statement, "", .yes, .no, "iii. provided a written statement as to the evidence relied on and the reasons for the placement decision if no placement change is ordered;", [], (.fact "iii. provided a written statement as to the evidence relied on and the reasons for the placement decision if no placement change is ordered;"), .nonoperative, 15528⟩,
  -- and iv. advised, in writing, as to behavior standards and program participation goals that will increase the inmate's chances of a less restrictive placement upon next Placement Review if no placement change was ordered.
  ⟨.procedure, "and iv. advised, in writing, as to behavior standards and program participation goals", (.both (.fact "upon next Placement Review if no placement change was ordered") (.fact "that")), .no, "increase the inmate's chances of a less restrictive placement", [], (.fact "increase the inmate's chances of a less restrictive placement"), .review, 15529⟩,
  -- Placement Reviews as provided by 103 CMR 423.09(3)(b)2.d.i. through iv. shall not be conducted upon the receipt of a written waiver from the inmate.
  ⟨.ban, "Placement Reviews as provided by 103 CMR 423.09(3)(b)2.d.i. through iv", (.fact "upon the receipt of a written waiver from the inmate"), .no, "be conducted", [], (.fact "be conducted"), .review, 15530⟩,
  -- 3. Inmates Awaiting Adjudication of Disciplinary Charges.
  ⟨.statement, "", .yes, .no, "3. Inmates Awaiting Adjudication of Disciplinary Charges.", [], (.fact "3. Inmates Awaiting Adjudication of Disciplinary Charges."), .nonoperative, 15531⟩,
  -- Inmates in Restrictive Housing who are awaiting the adjudication of disciplinary charges shall be reviewed by the Placement Review Committee every Monday, Wednesday and Friday.
  ⟨.duty, "Inmates in Restrictive Housing", (.fact "who are awaiting the adjudication of disciplinary charges"), .no, "be reviewed by the Placement Review Committee every Monday, Wednesday and Friday", [], (.fact "be reviewed by the Placement Review Committee every Monday, Wednesday and Friday"), .review, 15532⟩,
  -- Except as set forth in 103 CMR 423.09(3)(c), setting forth Placement Reviews that must occur within every 90 days of placement, for the Placement Reviews held every 15 days, the inmate shall be: a. provided with 24 hours written notice prior to the Placement Review;
  ⟨.duty, "setting forth Placement Reviews", (.fact "that"), (.fact "Except as set forth in 103 CMR 423.09(3)(c)"), "occur within every 90 days of placement, for the Placement Reviews held every 15 days, the inmate shall be: a. provided with 24 hours written notice prior to the Placement Review", [], (.fact "occur within every 90 days of placement, for the Placement Reviews held every 15 days, the inmate shall be: a. provided with 24 hours written notice prior to the Placement Review"), .review, 15533⟩,
  -- b. provided the opportunity to participate in the Placement Review in writing;
  ⟨.statement, "", .yes, .no, "b. provided the opportunity to participate in the Placement Review in writing;", [], (.fact "b. provided the opportunity to participate in the Placement Review in writing;"), .nonoperative, 15534⟩,
  -- c. provided a written statement as to the evidence relied on and the reasons for the placement decision if no placement change is ordered;
  ⟨.statement, "", .yes, .no, "c. provided a written statement as to the evidence relied on and the reasons for the placement decision if no placement change is ordered;", [], (.fact "c. provided a written statement as to the evidence relied on and the reasons for the placement decision if no placement change is ordered;"), .nonoperative, 15535⟩,
  -- and d. advised, in writing, as to behavior standards and program participation goals that will increase the inmate's chances of a less restrictive placement upon next Placement Review if no placement change was ordered.
  ⟨.procedure, "and d. advised, in writing, as to behavior standards and program participation goals", (.both (.fact "upon next Placement Review if no placement change was ordered") (.fact "that")), .no, "increase the inmate's chances of a less restrictive placement", [], (.fact "increase the inmate's chances of a less restrictive placement"), .review, 15536⟩,
  -- Placement Reviews as provided by 103 CMR 423.09(3)(b)3.a. through d. shall not be conducted upon the receipt of a written waiver from the inmate.
  ⟨.ban, "Placement Reviews as provided by 103 CMR 423.09(3)(b)3.a. through d", (.fact "upon the receipt of a written waiver from the inmate"), .no, "be conducted", [], (.fact "be conducted"), .review, 15537⟩,
  -- 4. Inmates in Restrictive Housing for Other Reasons.
  ⟨.statement, "", .yes, .no, "4. Inmates in Restrictive Housing for Other Reasons.", [], (.fact "4. Inmates in Restrictive Housing for Other Reasons."), .nonoperative, 15538⟩,
  -- Inmates e.g., pending investigation, pending classification, pending transfer, or refusing housing placement.
  ⟨.statement, "", .yes, .no, "Inmates e.g., pending investigation, pending classification, pending transfer, or refusing housing placement.", [], (.fact "Inmates e.g., pending investigation, pending classification, pending transfer, or refusing housing placement."), .nonoperative, 15539⟩,
  -- Inmates in Restrictive Housing for any other reason not set forth in 103 CMR 423.09(2)(a) through (c) shall be reviewed by the Placement Review Committee every Monday, Wednesday and Friday.
  ⟨.duty, "Inmates in Restrictive Housing for any other reason not set forth in 103 CMR 423.09(2)(a) through (c)", .yes, .no, "be reviewed by the Placement Review Committee every Monday, Wednesday and Friday", [], (.fact "be reviewed by the Placement Review Committee every Monday, Wednesday and Friday"), .review, 15540⟩,
  -- In addition, for each 90-day Placement Review, the procedures set forth in 103 CMR 423.09(3)(c) shall be followed.
  ⟨.duty, "In addition, for each 90-day Placement Review, the procedures set forth in 103 CMR 423.09(3)(c)", .yes, .no, "be followed", [], (.fact "be followed"), .review, 15541⟩,
  -- (c) 90-day Placement Review. Within 90 days of an inmate's initial placement in Restrictive Housing and within every 90 days thereafter, the inmate shall be reviewed as follows by a three person Placement Review Committee, consisting of one member of security staff, one member of the programming staff, and one member of the mental health staff.
  ⟨.duty, "90-day Placement Review. Within 90 days of an inmate's initial placement in Restrictive Housing and within every 90 days thereafter, the inmate", .yes, .no, "be reviewed as follows by a three person Placement Review Committee, consisting of one member of security staff, one member of the programming staff, and one member of the mental health staff", [⟨"Within 90 days",.le,90,1,"day"⟩], (.fact "be reviewed as follows by a three person Placement Review Committee, consisting of one member of security staff, one member of the programming staff, and one member of the mental health staff"), .review, 15542⟩,
  -- For such reviews, the inmate shall be: 1. provided with 48 hours written notice prior to the Placement Review;
  ⟨.duty, "For such reviews, the inmate", .yes, .no, "be: 1. provided with 48 hours written notice prior to the Placement Review", [], (.fact "be: 1. provided with 48 hours written notice prior to the Placement Review"), .review, 15543⟩,
  -- 2. provided the opportunity to participate in the Placement Review in person;
  ⟨.statement, "", .yes, .no, "2. provided the opportunity to participate in the Placement Review in person;", [], (.fact "2. provided the opportunity to participate in the Placement Review in person;"), .nonoperative, 15544⟩
]
def art825p5 : Array Rule := #[
  -- 3. provided with a written statement as to the evidence relied on and the reasons for the placement decision if no placement change is ordered;
  ⟨.statement, "", .yes, .no, "3. provided with a written statement as to the evidence relied on and the reasons for the placement decision if no placement change is ordered;", [], (.fact "3. provided with a written statement as to the evidence relied on and the reasons for the placement decision if no placement change is ordered;"), .nonoperative, 15545⟩,
  -- and 4. advised, in writing, as to behavior standards and program participation goals that will increase the inmate's chances of a less restrictive placement upon next Placement Review if no placement change was ordered.
  ⟨.procedure, "and 4. advised, in writing, as to behavior standards and program participation goals", (.both (.fact "upon next Placement Review if no placement change was ordered") (.fact "that")), .no, "increase the inmate's chances of a less restrictive placement", [], (.fact "increase the inmate's chances of a less restrictive placement"), .review, 15546⟩,
  -- Notice: The Placement Review Committee shall provide the inmate with at least 48 hours advance written notice of the Placement Review.
  ⟨.duty, "Notice: The Placement Review Committee", .yes, .no, "provide the inmate with at least 48 hours advance written notice of the Placement Review", [⟨"at least 48 hours",.ge,48,1,"hour"⟩], (.fact "provide the inmate with at least 48 hours advance written notice of the Placement Review"), .review, 15547⟩,
  -- The notice shall state the basis upon which the inmate is housed in Restrictive Housing.
  ⟨.duty, "The notice", (.fact "upon which the inmate is housed in Restrictive Housing"), .no, "state the basis", [], (.fact "state the basis"), .draft, 15548⟩,
  -- The notice shall also state the nature of the threat requiring the Restrictive Housing placement.
  ⟨.duty, "The notice", .yes, .no, "also state the nature of the threat requiring the Restrictive Housing placement", [], (.fact "also state the nature of the threat requiring the Restrictive Housing placement"), .draft, 15549⟩,
  -- Notice shall be documented and may be waived by the inmate in writing.
  ⟨.duty, "Notice", .yes, .no, "be documented and may be waived by the inmate in writing", [], (.fact "be documented and may be waived by the inmate in writing"), .review, 15550⟩,
  -- Placement Review: The Placement Review Committee shall conduct a Placement Review.
  ⟨.duty, "Placement Review: The Placement Review Committee", .yes, .no, "conduct a Placement Review", [], (.fact "conduct a Placement Review"), .review, 15551⟩,
  -- The inmate shall be offered the opportunity to participate in the review in person.
  ⟨.duty, "The inmate", .yes, .no, "be offered the opportunity to participate in the review in person", [], (.fact "be offered the opportunity to participate in the review in person"), .review, 15552⟩,
  -- The Placement Review shall not be conducted at cell front.
  ⟨.ban, "The Placement Review", .yes, .no, "be conducted at cell front", [], (.fact "be conducted at cell front"), .review, 15553⟩,
  -- The inmate's failure to appear at the scheduled Placement Review shall be deemed a refusal to appear but shall not be held against the inmate.
  ⟨.construction, "The inmate's failure to appear at the scheduled Placement Review", .yes, .no, "shall be deemed a refusal to appear but shall not be held against the inmate", [], (.fact "shall be deemed a refusal to appear but shall not be held against the inmate"), .review, 15554⟩,
  -- The inmate's refusal to attend the Placement Review shall be documented in IMS.
  ⟨.duty, "The inmate's refusal to attend the Placement Review", .yes, .no, "be documented in IMS", [], (.fact "be documented in IMS"), .review, 15555⟩,
  -- At the Placement Review, the inmate may offer a verbal and/or written statement and/or submit documentation to contest the rationale for his or her placement in Restrictive Housing.
  ⟨.permission, "At the Placement Review, the inmate", .yes, .no, "offer a verbal and/or written statement and/or submit documentation to contest the rationale for his or her placement in Restrictive Housing", [], (.fact "offer a verbal and/or written statement and/or submit documentation to contest the rationale for his or her placement in Restrictive Housing"), .review, 15556⟩,
  -- The inmate shall not be entitled to call witnesses or to representation by counsel.
  ⟨.construction, "The inmate", .yes, .no, "be entitled to call witnesses or to representation by counsel", [], (.fact "be entitled to call witnesses or to representation by counsel"), .review, 15557⟩,
  -- At the conclusion of the Placement Review, the Placement Review Committee shall inform the inmate orally of the recommendation as to whether there is a need for the inmate's continued placement in Restrictive Housing.
  ⟨.duty, "At the conclusion of the Placement Review, the Placement Review Committee", .yes, .no, "inform the inmate orally of the recommendation as to whether there is a need for the inmate's continued placement in Restrictive Housing", [], (.fact "inform the inmate orally of the recommendation as to whether there is a need for the inmate's continued placement in Restrictive Housing"), .draft, 15558⟩,
  -- At any Placement Review conducted 180 days after initial placement, and every 180 days thereafter, the inmate may request that the Placement Review be recorded.
  ⟨.permission, "At any Placement Review conducted 180 days after initial placement, and every 180 days thereafter, the inmate", .yes, .no, "request that the Placement Review be recorded", [], (.fact "request that the Placement Review be recorded"), .review, 15559⟩,
  -- Recommendation: Within two calendar days of the Placement Review, the Placement Review Committee shall enter a recommendation in IMS as to whether the inmate should continue to be housed in Restrictive Housing.
  ⟨.duty, "Recommendation: Within two calendar days of the Placement Review, the Placement Review Committee", .yes, .no, "enter a recommendation in IMS as to whether the inmate should continue to be housed in Restrictive Housing", [⟨"Within two calendar days",.le,2,1,"calendar day"⟩], (.fact "enter a recommendation in IMS as to whether the inmate should continue to be housed in Restrictive Housing"), .review, 15560⟩,
  -- A copy of this recommendation shall be served on the inmate.
  ⟨.duty, "A copy of this recommendation", .yes, .no, "be served on the inmate", [], (.fact "be served on the inmate"), .review, 15561⟩,
  -- The recommendation shall include, but not be limited to, a description of the underlying basis that led to the Restrictive Housing placement (e.g., pending disciplinary hearing), and a determination whether the inmate's return to general population would pose an unacceptable risk to life, property, staff or other inmates, or to the security or orderly running of the institution.
  ⟨.inclusion, "The recommendation", .yes, .no, "but not be limited to, a description of the underlying basis that led to the Restrictive Housing placement (e.g., pending disciplinary hearing), and a determination whether the inmate's return to general population would pose an unacceptable risk to life, property, staff or other inmates, or to the security or orderly running of the institution", [], (.fact "but not be limited to, a description of the underlying basis that led to the Restrictive Housing placement (e.g., pending disciplinary hearing), and a determination whether the inmate's return to general population would pose an unacceptable risk to life, property, staff or other inmates, or to the security or orderly running of the institution"), .review, 15562⟩,
  -- Unless an investigation or safety or security concerns could be compromised, the written recommendation shall generally describe the factual basis or bases of the recommendation, including a brief description of any evidence relied upon by the Placement Review Committee.
  ⟨.duty, "the written recommendation", (.fact "upon by the Placement Review Committee"), (.fact "Unless an investigation or safety or security concerns could be compromised"), "generally describe the factual basis or bases of the recommendation, including a brief description of any evidence relied", [], (.fact "generally describe the factual basis or bases of the recommendation, including a brief description of any evidence relied"), .review, 15563⟩,
  -- The written recommendation shall also document whether the inmate made or submitted any statement or documents, and, when appropriate, that any such statement and/or documents were considered.
  ⟨.duty, "The written recommendation", (.fact "when appropriate, that any such statement and/or documents were considered"), .no, "also document whether the inmate made or submitted any statement or documents, and", [], (.fact "also document whether the inmate made or submitted any statement or documents, and"), .review, 15564⟩,
  -- Standards/Goals: Within two calendar days of the Placement Review, the inmate shall also be served with written notice of the behavioral standards and program participation goals that will increase the inmate's chances of a less restrictive placement upon next Placement Review.
  ⟨.duty, "Standards/Goals: Within two calendar days of the Placement Review, the inmate", (.fact "upon next Placement Review"), .no, "also be served with written notice of the behavioral standards and program participation goals that will increase the inmate's chances of a less restrictive placement", [⟨"Within two calendar days",.le,2,1,"calendar day"⟩], (.fact "also be served with written notice of the behavioral standards and program participation goals that will increase the inmate's chances of a less restrictive placement"), .review, 15565⟩,
  -- The written notice shall include a list of the specific programs being recommended for the inmate while in Restrictive Housing at that facility.
  ⟨.inclusion, "The written notice", .yes, .no, "a list of the specific programs being recommended for the inmate while in Restrictive Housing at that facility", [], (.fact "a list of the specific programs being recommended for the inmate while in Restrictive Housing at that facility"), .draft, 15566⟩,
  -- Inmate Appeal: If the inmate disagrees with the written recommendation of the Placement Review Committee, the inmate may submit a written appeal within five business days of service of the written recommendation.
  ⟨.permission, "Inmate Appeal: the inmate", (.fact "If the inmate disagrees with the written recommendation of the Placement Review Committee"), .no, "submit a written appeal within five business days of service of the written recommendation", [⟨"within five business days",.le,5,1,"business day"⟩], (.fact "submit a written appeal within five business days of service of the written recommendation"), .review, 15567⟩,
  -- Final Decision: Within five calendar days after the close of the appeal period, i.e., the last date upon which the inmate would be entitled to submit an appeal, the Superintendent or designee shall render the final decision in IMS and provide the inmate with such decision in writing.
  ⟨.duty, "Final Decision: Within five calendar days after the close of the appeal period, i.e., the last date the Superintendent or designee", (.fact "upon which the inmate would be entitled to submit an appeal"), .no, "render the final decision in IMS and provide the inmate with such decision in writing", [⟨"Within five calendar days",.le,5,1,"calendar day"⟩], (.fact "render the final decision in IMS and provide the inmate with such decision in writing"), .review, 15568⟩
]
def art825p6 : Array Rule := #[
  -- If it is determined that the inmate shall remain in Restrictive Housing, the written decision shall explain the reasons for the inmate's continued placement/status including, but not limited to, a description of the underlying basis that led to the Restrictive Housing placement (e.g., pending disciplinary hearing) and an explanation why the inmate's return to general population would pose an unacceptable risk to life, property, staff or other inmates, or to the security or orderly running of the institution.
  ⟨.duty, "", (.fact "If it is determined that the inmate"), .no, "remain in Restrictive Housing, the written decision shall explain the reasons for the inmate's continued placement/status including, but not limited to, a description of the underlying basis that led to the Restrictive Housing placement (e.g., pending disciplinary hearing) and an explanation why the inmate's return to general population would pose an unacceptable risk to life, property, staff or other inmates, or to the security or orderly running of the institution", [], (.fact "remain in Restrictive Housing, the written decision shall explain the reasons for the inmate's continued placement/status including, but not limited to, a description of the underlying basis that led to the Restrictive Housing placement (e.g., pending disciplinary hearing) and an explanation why the inmate's return to general population would pose an unacceptable risk to life, property, staff or other inmates, or to the security or orderly running of the institution"), .review, 15569⟩,
  -- Assistance: An inmate, either verbally or in writing, may seek an accommodation pursuant to 103 DOC 408: Reasonable Accommodations for Inmates, for the hearing and appeal.
  ⟨.permission, "Assistance: An inmate, either verbally or in writing", .yes, .no, "seek an accommodation pursuant to 103 DOC 408: Reasonable Accommodations for Inmates, for the hearing and appeal", [], (.fact "seek an accommodation pursuant to 103 DOC 408: Reasonable Accommodations for Inmates, for the hearing and appeal"), .review, 15570⟩,
  -- It shall be the inmate's responsibility to request such assistance within a reasonable time prior to the scheduled hearing or appeal.
  ⟨.construction, "It", .yes, .no, "be the inmate's responsibility to request such assistance within a reasonable time prior to the scheduled hearing or appeal", [], (.fact "be the inmate's responsibility to request such assistance within a reasonable time prior to the scheduled hearing or appeal"), .review, 15571⟩,
  -- Whenever said request is made, the Institution's Americans with Disabilities Act (ADA) Coordinator shall determine what accommodations, if any, are reasonable pursuant to the procedures set forth in 103 DOC 408: Reasonable Accommodations for Inmates.
  ⟨.duty, "the Institution's Americans with Disabilities Act (ADA) Coordinator", (.both (.fact "Whenever said request is made") (.fact "if any, are reasonable pursuant to the procedures set forth in 103 DOC 408: Reasonable Accommodations for Inmates")), .no, "determine what accommodations", [], (.fact "determine what accommodations"), .draft, 15572⟩
]
def art825 : Article := ⟨825,"103 CMR 423.09",((art825p0 ++ (art825p1 ++ art825p2)) ++ ((art825p3 ++ art825p4) ++ (art825p5 ++ art825p6)))⟩

-- 103 CMR 423.10 https://www.mass.gov/regulations/103-CMR-42300-restrictive-housing
def art826p0 : Array Rule := #[
  -- If an inmate on Restrictive Housing status is being is held in a Health Services Unit (HSU) or placed on a mental watch, unless medical or mental health staff determine that it is not in the best interests of the inmate, the inmate shall receive Placement Reviews in accordance with 103 CMR 423.09.
  ⟨.duty, "the inmate", (.fact "If an inmate on Restrictive Housing status is being is held in a Health Services Unit (HSU) or placed on a mental watch"), (.fact "unless medical or mental health staff determine that it is not in the best interests of the inmate"), "receive Placement Reviews in accordance with 103 CMR 423.09", [], (.fact "receive Placement Reviews in accordance with 103 CMR 423.09"), .review, 15573⟩,
  -- If an inmate on Restrictive Housing status is transferred from one facility's Restrictive Housing Unit to another facility's Restrictive Housing Unit, the receiving facility shall schedule the inmate's Placement Review on the basis of the date of initial entrance to Restrictive Housing at the sending facility.
  ⟨.duty, "the receiving facility", (.fact "If an inmate on Restrictive Housing status is transferred from one facility's Restrictive Housing Unit to another facility's Restrictive Housing Unit"), .no, "schedule the inmate's Placement Review on the basis of the date of initial entrance to Restrictive Housing at the sending facility", [], (.fact "schedule the inmate's Placement Review on the basis of the date of initial entrance to Restrictive Housing at the sending facility"), .draft, 15574⟩,
  -- If an inmate is placed on Restrictive Housing status in the inmate's general population housing unit (i.e., in cell confinement) for any reason and then is moved into the Restrictive Housing Unit, the Placement Review shall be scheduled on the basis of the date the inmate was first placed on Restrictive Housing status in the general population unit.
  ⟨.duty, "in cell confinement) for any reason and then is moved into the Restrictive Housing Unit, the Placement Review", (.fact "If an inmate is placed on Restrictive Housing status in the inmate's general population housing unit (i.e"), .no, "be scheduled on the basis of the date the inmate was first placed on Restrictive Housing status in the general population unit", [], (.fact "be scheduled on the basis of the date the inmate was first placed on Restrictive Housing status in the general population unit"), .review, 15575⟩
]
def art826 : Article := ⟨826,"103 CMR 423.10",art826p0⟩

-- 103 CMR 423.11 https://www.mass.gov/regulations/103-CMR-42300-restrictive-housing
def art827p0 : Array Rule := #[
  -- Consistent with the safety of all staff and inmates, an inmate may be transferred from Restrictive Housing to outplacement such as a Secure Adjustment Unit, following recommendation from the Placement Review Committee and a determination by the Superintendent or designee that the inmate no longer requires Restrictive Housing but cannot be placed in general population.
  ⟨.permission, "Consistent with the safety of all staff and inmates, an inmate", .yes, .no, "be transferred from Restrictive Housing to outplacement such as a Secure Adjustment Unit, following recommendation from the Placement Review Committee and a determination by the Superintendent or designee that the inmate no longer requires Restrictive Housing but cannot be placed in general population", [], (.fact "be transferred from Restrictive Housing to outplacement such as a Secure Adjustment Unit, following recommendation from the Placement Review Committee and a determination by the Superintendent or designee that the inmate no longer requires Restrictive Housing but cannot be placed in general population"), .review, 15576⟩,
  -- An inmate may be placed in a Secure Adjustment Unit for reasons including, but not limited to, when an inmate is:
  ⟨.permission, "An inmate", (.fact "when an inmate is"), .no, "be placed in a Secure Adjustment Unit for reasons including, but not limited to", [], (.fact "be placed in a Secure Adjustment Unit for reasons including, but not limited to"), .review, 15577⟩,
  -- (a) awaiting a hearing for a violation of institution rules or regulations;
  ⟨.statement, "", .yes, .no, "(a) awaiting a hearing for a violation of institution rules or regulations;", [], (.fact "(a) awaiting a hearing for a violation of institution rules or regulations;"), .nonoperative, 15578⟩,
  -- (b) pending investigation of a serious violation of institution rules or regulations;
  ⟨.statement, "", .yes, .no, "(b) pending investigation of a serious violation of institution rules or regulations;", [], (.fact "(b) pending investigation of a serious violation of institution rules or regulations;"), .nonoperative, 15579⟩,
  -- (c) pending investigation for disciplinary offenses or criminal acts that may have occurred while incarcerated;
  ⟨.permission, "pending investigation for disciplinary offenses or criminal acts", (.fact "that"), .no, "have occurred while incarcerated", [], (.fact "have occurred while incarcerated"), .review, 15580⟩,
  -- (d) pending transfer; (e) pending classification.
  ⟨.statement, "", .yes, .no, "(d) pending transfer; (e) pending classification.", [], (.fact "(d) pending transfer; (e) pending classification."), .nonoperative, 15581⟩,
  -- To initiate the temporary placement of an inmate from Restrictive Housing to a Secure Adjustment Unit, the Superintendent or designee shall submit a completed Secure Adjustment Unit transfer request form to the Classification Division.
  ⟨.duty, "To initiate the temporary placement of an inmate from Restrictive Housing to a Secure Adjustment Unit, the Superintendent or designee", .yes, .no, "submit a completed Secure Adjustment Unit transfer request form to the Classification Division", [], (.fact "submit a completed Secure Adjustment Unit transfer request form to the Classification Division"), .draft, 15582⟩,
  -- The Classification Division shall then identify a bed in an appropriate Secure Adjustment Unit and effect such transfer.
  ⟨.duty, "The Classification Division", .yes, .no, "then identify a bed in an appropriate Secure Adjustment Unit and effect such transfer", [], (.fact "then identify a bed in an appropriate Secure Adjustment Unit and effect such transfer"), .review, 15583⟩
]
def art827 : Article := ⟨827,"103 CMR 423.11",art827p0⟩

-- 103 CMR 423.12 https://www.mass.gov/regulations/103-CMR-42300-restrictive-housing
def art828p0 : Array Rule := #[
  -- Each inmate in Restrictive Housing shall be visited daily by a member of the medical staff (unless medical attention is needed more frequently) to ensure his or her health and well-being are maintained.
  ⟨.duty, "Each inmate in Restrictive Housing", .yes, (.fact "unless medical attention is needed more frequently) to ensure his or her health and well-being are maintained"), "be visited daily by a member of the medical staff (", [], (.fact "be visited daily by a member of the medical staff ("), .review, 15584⟩,
  -- These visits shall be in addition to dispensing medication, shall be announced, and shall be documented in IMS.
  ⟨.duty, "These visits", .yes, .no, "be in addition to dispensing medication, shall be announced, and shall be documented in IMS", [], (.fact "be in addition to dispensing medication, shall be announced, and shall be documented in IMS"), .review, 15585⟩,
  -- Documentation shall be separate from a medication log and shall include that an announcement has been made.
  ⟨.duty, "Documentation", .yes, .no, "be separate from a medication log and shall include that an announcement has been made", [], (.both (.fact "be separate from a medication log") (.fact "include that an announcement has been made")), .review, 15586⟩,
  -- Additional documentation by medical staff shall be entered in the IMS Restrictive Housing Inmate Daily Log screen.
  ⟨.duty, "Additional documentation by medical staff", .yes, .no, "be entered in the IMS Restrictive Housing Inmate Daily Log screen", [], (.fact "be entered in the IMS Restrictive Housing Inmate Daily Log screen"), .review, 15587⟩,
  -- Mental health reviews, rounds and services shall be provided in accordance with 103 DOC 650: Mental Health Services.
  ⟨.duty, "Mental health reviews, rounds and services", .yes, .no, "be provided in accordance with 103 DOC 650: Mental Health Services", [], (.fact "be provided in accordance with 103 DOC 650: Mental Health Services"), .review, 15588⟩,
  -- A Qualified Mental Health Professional shall make rounds in every Restrictive Housing unit and may conduct an out-of-cell meeting with an inmate for whom a confidential meeting is warranted in the clinician's professional judgment.
  ⟨.duty, "A Qualified Mental Health Professional", .yes, .no, "make rounds in every Restrictive Housing unit and may conduct an out-of-cell meeting with an inmate for whom a confidential meeting is warranted in the clinician's professional judgment", [], (.fact "make rounds in every Restrictive Housing unit and may conduct an out-of-cell meeting with an inmate for whom a confidential meeting is warranted in the clinician's professional judgment"), .review, 15589⟩,
  -- Inmates shall be evaluated by a Qualified Mental Health Professional in accordance with clinical standards adopted by the Department of Correction and the Qualified Mental Health Professional's clinical judgment to determine whether the inmate has a serious mental illness (SMI) or Restrictive Housing is otherwise contraindicated.
  ⟨.duty, "Inmates", .yes, .no, "be evaluated by a Qualified Mental Health Professional in accordance with clinical standards adopted by the Department of Correction and the Qualified Mental Health Professional's clinical judgment to determine whether the inmate has a serious mental illness (SMI) or Restrictive Housing is otherwise contraindicated", [], (.fact "be evaluated by a Qualified Mental Health Professional in accordance with clinical standards adopted by the Department of Correction and the Qualified Mental Health Professional's clinical judgment to determine whether the inmate has a serious mental illness (SMI) or Restrictive Housing is otherwise contraindicated"), .review, 15590⟩,
  -- An inmate diagnosed with an SMI who is held in Restrictive Housing shall be offered additional mental health treatment in accordance with clinical standards set forth in 103 DOC 650: Mental Health Services.
  ⟨.duty, "An inmate diagnosed with an SMI", (.fact "who is held in Restrictive Housing"), .no, "be offered additional mental health treatment in accordance with clinical standards set forth in 103 DOC 650: Mental Health Services", [], (.fact "be offered additional mental health treatment in accordance with clinical standards set forth in 103 DOC 650: Mental Health Services"), .review, 15591⟩,
  -- If an inmate diagnosed with an SMI remains in Restrictive Housing for more than 30 days, mental health staff shall develop an individualized treatment plan that includes weekly monitoring by mental health staff, treatment as necessary, and steps to facilitate the transition of the inmate back to general population.
  ⟨.duty, "mental health staff", (.fact "If an inmate diagnosed with an SMI remains in Restrictive Housing for more than 30 days"), .no, "develop an individualized treatment plan that includes weekly monitoring by mental health staff, treatment as necessary, and steps to facilitate the transition of the inmate back to general population", [⟨"more than 30 days",.gt,30,1,"day"⟩], (.fact "develop an individualized treatment plan that includes weekly monitoring by mental health staff, treatment as necessary, and steps to facilitate the transition of the inmate back to general population"), .review, 15592⟩
]
def art828 : Article := ⟨828,"103 CMR 423.12",art828p0⟩

-- 103 CMR 423.13 https://www.mass.gov/regulations/103-CMR-42300-restrictive-housing
def art829p0 : Array Rule := #[
  -- Each superintendent shall ensure each Restrictive Housing Unit provides for security, safety and orderly operation.
  ⟨.duty, "Each superintendent", .yes, .no, "ensure each Restrictive Housing Unit provides for security, safety and orderly operation", [], (.fact "ensure each Restrictive Housing Unit provides for security, safety and orderly operation"), .review, 15593⟩,
  -- Inmates in Restrictive Housing shall be provided with the following:
  ⟨.duty, "Inmates in Restrictive Housing", .yes, .no, "be provided with the following", [], (.fact "be provided with the following"), .review, 15594⟩,
  -- (a) meals that meet the same standards established by the Commissioner for general population inmates;
  ⟨.statement, "", .yes, .no, "(a) meals that meet the same standards established by the Commissioner for general population inmates;", [], (.fact "(a) meals that meet the same standards established by the Commissioner for general population inmates;"), .nonoperative, 15595⟩,
  -- (b) access to showers and shaving not less than three days per week;
  ⟨.statement, "", .yes, .no, "(b) access to showers and shaving not less than three days per week;", [⟨"not less than three days",.ge,3,1,"day"⟩], (.fact "(b) access to showers and shaving not less than three days per week;"), .nonoperative, 15596⟩,
  -- (c) issuance of an allowed exchange of clothing, bedding, and linen, and provided laundry, barbering, and hair care services on the same basis as general population;
  ⟨.statement, "", .yes, .no, "(c) issuance of an allowed exchange of clothing, bedding, and linen, and provided laundry, barbering, and hair care services on the same basis as general population;", [], (.fact "(c) issuance of an allowed exchange of clothing, bedding, and linen, and provided laundry, barbering, and hair care services on the same basis as general population;"), .nonoperative, 15597⟩,
  -- (d) the same opportunities for writing and receipt of letters as is available to the general population;
  ⟨.statement, "", .yes, .no, "(d) the same opportunities for writing and receipt of letters as is available to the general population;", [], (.fact "(d) the same opportunities for writing and receipt of letters as is available to the general population;"), .nonoperative, 15598⟩,
  -- (e) access to legal materials and legal reference material;
  ⟨.statement, "", .yes, .no, "(e) access to legal materials and legal reference material;", [], (.fact "(e) access to legal materials and legal reference material;"), .nonoperative, 15599⟩,
  -- (f) rights of visitation and communication by those properly authorized;
  ⟨.statement, "", .yes, .no, "(f) rights of visitation and communication by those properly authorized;", [], (.fact "(f) rights of visitation and communication by those properly authorized;"), .nonoperative, 15600⟩,
  -- provided, however, that the authorization may be diminished for the enforcement of discipline for a period not to exceed 15 days for each offense;
  ⟨.permission, "", (.fact "provided, however, that the authorization"), .no, "be diminished for the enforcement of discipline for a period not to exceed 15 days for each offense", [], (.fact "be diminished for the enforcement of discipline for a period not to exceed 15 days for each offense"), .review, 15601⟩,
  -- (g) access to reading and writing materials and the opportunity to borrow reading materials from the institution library unless clinically contraindicated;
  ⟨.statement, "", .yes, .no, "(g) access to reading and writing materials and the opportunity to borrow reading materials from the institution library unless clinically contraindicated;", [], (.fact "(g) access to reading and writing materials and the opportunity to borrow reading materials from the institution library unless clinically contraindicated;"), .nonoperative, 15602⟩,
  -- (h) access to either a radio or television, the choice of which will be in the Department's sole discretion, if confinement exceeds 30 days;
  ⟨.procedure, "access to either a radio or television, the choice of", (.both (.fact "if confinement exceeds 30 days") (.fact "which")), .no, "be in the Department's sole discretion", [], (.fact "be in the Department's sole discretion"), .review, 15603⟩,
  -- (i) periodic mental and psychiatric examinations under the supervision of the Department of Mental Health;
  ⟨.statement, "", .yes, .no, "(i) periodic mental and psychiatric examinations under the supervision of the Department of Mental Health;", [], (.fact "(i) periodic mental and psychiatric examinations under the supervision of the Department of Mental Health;"), .nonoperative, 15604⟩,
  -- (j) medical and psychiatric treatment as clinically indicated under the supervision of the Department of Mental Health;
  ⟨.statement, "", .yes, .no, "(j) medical and psychiatric treatment as clinically indicated under the supervision of the Department of Mental Health;", [], (.fact "(j) medical and psychiatric treatment as clinically indicated under the supervision of the Department of Mental Health;"), .nonoperative, 15605⟩,
  -- (k) access to canteen purchases and privileges to retain property in a cell as provided by 103 CMR 403.00: Inmate Property, however, such access and privileges may be diminished for the enforcement of discipline for a period not to exceed 15 days for each offense or where inconsistent with the security of the unit;
  ⟨.permission, "access to canteen purchases and privileges to retain property in a cell as provided by 103 CMR 403.00: Inmate Property, however, such access and privileges", (.fact "where inconsistent with the security of the unit"), .no, "be diminished for the enforcement of discipline for a period not to exceed 15 days for each offense or", [⟨"not to exceed 15 days",.le,15,1,"day"⟩], (.fact "be diminished for the enforcement of discipline for a period not to exceed 15 days for each offense or"), .review, 15606⟩,
  -- (l) one hour of exercise per day outside their cells, five days per week, unless security or safety considerations dictate otherwise.
  ⟨.statement, "", .yes, .no, "(l) one hour of exercise per day outside their cells, five days per week, unless security or safety considerations dictate otherwise.", [], (.fact "(l) one hour of exercise per day outside their cells, five days per week, unless security or safety considerations dictate otherwise."), .nonoperative, 15607⟩,
  -- Additional out-of-cell time shall be provided as required by 103 DOC 650: Mental Health Services;
  ⟨.duty, "Additional out-of-cell time", .yes, .no, "be provided as required by 103 DOC 650: Mental Health Services", [], (.fact "be provided as required by 103 DOC 650: Mental Health Services"), .review, 15608⟩,
  -- (m) telephone privileges in accordance with 103 CMR 482.00: Telephone Access and Use.
  ⟨.statement, "", .yes, .no, "(m) telephone privileges in accordance with 103 CMR 482.00: Telephone Access and Use.", [], (.fact "(m) telephone privileges in accordance with 103 CMR 482.00: Telephone Access and Use."), .nonoperative, 15609⟩,
  -- Superintendents may set limits on the permitted number of telephone calls;
  ⟨.permission, "Superintendents", .yes, .no, "set limits on the permitted number of telephone calls", [], (.fact "set limits on the permitted number of telephone calls"), .review, 15610⟩,
  -- and (n) the same access to disability accommodations as inmates in general population, except where inconsistent with the security of the unit.
  ⟨.statement, "", .yes, .no, "and (n) the same access to disability accommodations as inmates in general population, except where inconsistent with the security of the unit.", [], (.fact "and (n) the same access to disability accommodations as inmates in general population, except where inconsistent with the security of the unit."), .nonoperative, 15611⟩,
  -- Subject to any disciplinary sanctions imposed in accordance with 103 CMR 430.00: Inmate Discipline, upon initial entry to Restrictive Housing, inmates who possess such will be permitted to retain their personal tablets.
  ⟨.procedure, "inmates", (.both (.fact "Subject to any disciplinary sanctions imposed in accordance with 103 CMR 430.00: Inmate Discipline") (.both (.fact "upon initial entry to Restrictive Housing") (.fact "who possess such"))), .no, "be permitted to retain their personal tablets", [], (.fact "be permitted to retain their personal tablets"), .review, 15612⟩,
  -- Upon request, after initial entry to Restrictive Housing, and subject to disciplinary sanctions imposed in accordance with 103 CMR 430.00, inmates who do not possess personal tablets will be provided with radios and headphones to use while in Restrictive Housing.
  ⟨.procedure, "after initial entry to Restrictive Housing, and inmates", (.both (.fact "Upon request") (.both (.fact "subject to disciplinary sanctions imposed in accordance with 103 CMR 430.00") (.fact "who do not possess personal tablets"))), .no, "be provided with radios and headphones to use while in Restrictive Housing", [], (.fact "be provided with radios and headphones to use while in Restrictive Housing"), .review, 15613⟩,
  -- Notwithstanding the provisions of 103 CMR 423.13, the Superintendent may further limit the amount of property and issue scrubs in lieu of such clothing for security purposes if there is imminent danger that an inmate or inmates will destroy an item, or induce injury to self or others.
  ⟨.permission, "the Superintendent", (.both (.fact "Notwithstanding the provisions of 103 CMR 423.13") (.fact "if there is imminent danger that an inmate or inmates will destroy an item, or induce injury to self or others")), .no, "further limit the amount of property and issue scrubs in lieu of such clothing for security purposes", [], (.fact "further limit the amount of property and issue scrubs in lieu of such clothing for security purposes"), .review, 15614⟩,
  -- Inmates held in Restrictive Housing for a period of more than 30 days shall have access to vocational, educational and rehabilitative programs to the maximum extent possible consistent with the safety and security of the unit and shall receive good time for participation at the same rates as the general population.
  ⟨.duty, "Inmates held in Restrictive Housing for a period of more than 30 days", .yes, .no, "have access to vocational, educational and rehabilitative programs to the maximum extent possible consistent with the safety and security of the unit and shall receive good time for participation at the same rates as the general population", [⟨"more than 30 days",.gt,30,1,"day"⟩], (.both (.fact "have access to vocational, educational and rehabilitative programs to the maximum extent possible consistent with the safety and security of the unit") (.fact "receive good time for participation at the same rates as the general population")), .review, 15615⟩,
  -- In addition, step down programs shall also be offered to facilitate the gradual reintegration of the inmate into general population or the community.
  ⟨.duty, "In addition, step down programs", .yes, .no, "also be offered to facilitate the gradual reintegration of the inmate into general population or the community", [], (.fact "also be offered to facilitate the gradual reintegration of the inmate into general population or the community"), .review, 15616⟩
]
def art829p1 : Array Rule := #[
  -- Any inmate who has fewer than 180 days until the inmate's mandatory release date or parole release date and is held in Restrictive Housing shall be offered reentry programming that shall include, but not be limited to, substantial resocialization programming in a group setting, regular mental health counseling to assist with the transition, housing assistance, assistance obtaining state and federal benefits, employment readiness training and programming designed to help the person rebuild interpersonal relationships, which may include, but not be limited to, anger management and parenting courses and other reentry planning services offered to inmates in a general population setting.
  ⟨.duty, "Any inmate", (.fact "who has fewer than 180 days until the inmate's mandatory release date or parole release date and is held in Restrictive Housing"), .no, "be offered reentry programming that shall include, but not be limited to, substantial resocialization programming in a group setting, regular mental health counseling to assist with the transition, housing assistance, assistance obtaining state and federal benefits, employment readiness training and programming designed to help the person rebuild interpersonal relationships, which may include, but not be limited to, anger management and parenting courses and other reentry planning services offered to inmates in a general population setting", [⟨"fewer than 180 days",.lt,180,1,"day"⟩], (.fact "be offered reentry programming that shall include, but not be limited to, substantial resocialization programming in a group setting, regular mental health counseling to assist with the transition, housing assistance, assistance obtaining state and federal benefits, employment readiness training and programming designed to help the person rebuild interpersonal relationships, which may include, but not be limited to, anger management and parenting courses and other reentry planning services offered to inmates in a general population setting"), .review, 15617⟩
]
def art829 : Article := ⟨829,"103 CMR 423.13",(art829p0 ++ art829p1)⟩

-- 103 CMR 423.14 https://www.mass.gov/regulations/103-CMR-42300-restrictive-housing
def art830p0 : Array Rule := #[
  -- To maximize out-of-cell activities, the Superintendent or designee at each facility with a Restrictive Housing Unit shall assess whether, and to what extent, out-of-cell activities over and above five hours per week of out-of-cell recreation time (i.e., one hour per day, five days a week) per inmate are consistent with the safety and security of all staff and inmates in that Restrictive Housing Unit.
  ⟨.duty, "To maximize out-of-cell activities, the Superintendent or designee at each facility with a Restrictive Housing Unit", .yes, .no, "assess whether, and to what extent, out-of-cell activities over and above five hours per week of out-of-cell recreation time (i.e., one hour per day, five days a week) per inmate are consistent with the safety and security of all staff and inmates in that Restrictive Housing Unit", [], (.fact "assess whether, and to what extent, out-of-cell activities over and above five hours per week of out-of-cell recreation time (i.e., one hour per day, five days a week) per inmate are consistent with the safety and security of all staff and inmates in that Restrictive Housing Unit"), .review, 15618⟩,
  -- Such additional out-of-cell activities may include, but not be limited to, additional recreation periods, longer recreational periods, or programming.
  ⟨.permission, "Such additional out-of-cell activities", .yes, .no, "include, but not be limited to, additional recreation periods, longer recreational periods, or programming", [], (.fact "include, but not be limited to, additional recreation periods, longer recreational periods, or programming"), .review, 15619⟩,
  -- In assessing whether additional out-of-cell activities or programs can safely be offered, the Superintendent or designee shall consider any factors deemed pertinent to such assessment, including but not limited to, the number of inmates in the Restrictive Housing Unit, the number of available correction officers, the number of available program staff, the availability of physical space in the Unit, the nature of the threat posed by particular inmates, and/or the climate of the Restrictive Housing Unit.
  ⟨.duty, "In assessing whether additional out-of-cell activities or programs can safely be offered, the Superintendent or designee", .yes, .no, "consider any factors deemed pertinent to such assessment, including but not limited to, the number of inmates in the Restrictive Housing Unit, the number of available correction officers, the number of available program staff, the availability of physical space in the Unit, the nature of the threat posed by particular inmates, and/or the climate of the Restrictive Housing Unit", [], (.fact "consider any factors deemed pertinent to such assessment, including but not limited to, the number of inmates in the Restrictive Housing Unit, the number of available correction officers, the number of available program staff, the availability of physical space in the Unit, the nature of the threat posed by particular inmates, and/or the climate of the Restrictive Housing Unit"), .review, 15620⟩
]
def art830 : Article := ⟨830,"103 CMR 423.14",art830p0⟩

-- 103 CMR 423.15 https://www.mass.gov/regulations/103-CMR-42300-restrictive-housing
def art831p0 : Array Rule := #[
  -- (1) Records. All activities and events governed by 103 CMR 423.00 shall be documented in IMS including, but not limited to: admissions and releases;
  ⟨.duty, "Records. All activities and events governed by 103 CMR 423.00", .yes, .no, "be documented in IMS including, but not limited to: admissions and releases", [], (.fact "be documented in IMS including, but not limited to: admissions and releases"), .review, 15621⟩,
  -- unit visitors; unusual events; inmates' opportunities for showering;
  ⟨.statement, "", .yes, .no, "unit visitors; unusual events; inmates' opportunities for showering;", [], (.fact "unit visitors; unusual events; inmates' opportunities for showering;"), .nonoperative, 15622⟩,
  -- out of cell exercise; telephone access;
  ⟨.statement, "", .yes, .no, "out of cell exercise; telephone access;", [], (.fact "out of cell exercise; telephone access;"), .nonoperative, 15623⟩,
  -- reviews conducted pursuant to 103 CMR 423.09 and 423.10;
  ⟨.statement, "", .yes, .no, "reviews conducted pursuant to 103 CMR 423.09 and 423.10;", [], (.fact "reviews conducted pursuant to 103 CMR 423.09 and 423.10;"), .nonoperative, 15624⟩,
  -- and deprivation of any usually authorized items or privileges of an inmate.
  ⟨.statement, "", .yes, .no, "and deprivation of any usually authorized items or privileges of an inmate.", [], (.fact "and deprivation of any usually authorized items or privileges of an inmate."), .nonoperative, 15625⟩,
  -- In the latter mentioned instance, any such deprivation of a usual item or activity shall require that a report be filled out and sent to the Director of Security or designee and to the inmate's case folder.
  ⟨.duty, "In the latter mentioned instance, any such deprivation of a usual item or activity", .yes, .no, "require that a report be filled out and sent to the Director of Security or designee and to the inmate's case folder", [], (.fact "require that a report be filled out and sent to the Director of Security or designee and to the inmate's case folder"), .review, 15626⟩,
  -- The Restrictive Housing Unit correctional program officer shall maintain Placement Review records.
  ⟨.duty, "The Restrictive Housing Unit correctional program officer", .yes, .no, "maintain Placement Review records", [], (.fact "maintain Placement Review records"), .draft, 15627⟩,
  -- (2) Restrictive Housing Unit Staff Qualifications and Training.
  ⟨.statement, "", .yes, .no, "(2) Restrictive Housing Unit Staff Qualifications and Training.", [], (.fact "(2) Restrictive Housing Unit Staff Qualifications and Training."), .nonoperative, 15628⟩,
  -- All correction officers, supervisors and managers assigned to Restrictive Housing shall be trained in accordance with standards adopted by the Commissioner in consultation with the sheriffs and the Department of Mental Health and shall comport with the requirements set forth in 103 DOC 216: Training and Staff Development.
  ⟨.duty, "All correction officers, supervisors and managers assigned to Restrictive Housing", .yes, .no, "be trained in accordance with standards adopted by the Commissioner in consultation with the sheriffs and the Department of Mental Health and shall comport with the requirements set forth in 103 DOC 216: Training and Staff Development", [], (.both (.fact "be trained in accordance with standards adopted by the Commissioner in consultation with the sheriffs and the Department of Mental Health") (.fact "comport with the requirements set forth in 103 DOC 216: Training and Staff Development")), .review, 15629⟩,
  -- Training should include, but not be limited to, suicide prevention, trauma informed care, crisis intervention, de-escalation, signs and symptoms of mental illness, co-occurring disorders, emergency response, code 99, fire exits, restraints, IMS entries, counts, showers, medication, recreation, phones, rounds, pyramid of force, unit structure/operations, post orders, and interpersonal communications.
  ⟨.procedure, "Training", .yes, .no, "include, but not be limited to, suicide prevention, trauma informed care, crisis intervention, de-escalation, signs and symptoms of mental illness, co-occurring disorders, emergency response, code 99, fire exits, restraints, IMS entries, counts, showers, medication, recreation, phones, rounds, pyramid of force, unit structure/operations, post orders, and interpersonal communications", [], (.fact "include, but not be limited to, suicide prevention, trauma informed care, crisis intervention, de-escalation, signs and symptoms of mental illness, co-occurring disorders, emergency response, code 99, fire exits, restraints, IMS entries, counts, showers, medication, recreation, phones, rounds, pyramid of force, unit structure/operations, post orders, and interpersonal communications"), .review, 15630⟩
]
def art831 : Article := ⟨831,"103 CMR 423.15",art831p0⟩

-- 103 CMR 423.16 https://www.mass.gov/regulations/103-CMR-42300-restrictive-housing
def art832p0 : Array Rule := #[
  -- The Deputy Commissioner, Prison Division shall be responsible for implementation of 103 CMR 423.16 and for the review of all institutional procedures.
  ⟨.duty, "The Deputy Commissioner, Prison Division", .yes, .no, "be responsible for implementation of 103 CMR 423.16 and for the review of all institutional procedures", [], (.fact "be responsible for implementation of 103 CMR 423.16 and for the review of all institutional procedures"), .review, 15631⟩,
  -- Each superintendent shall ensure that institutional practices conform to these directives.
  ⟨.duty, "Each superintendent", .yes, .no, "ensure that institutional practices conform to these directives", [], (.fact "ensure that institutional practices conform to these directives"), .draft, 15632⟩
]
def art832 : Article := ⟨832,"103 CMR 423.16",art832p0⟩

-- 103 CMR 423.17 https://www.mass.gov/regulations/103-CMR-42300-restrictive-housing
def art833p0 : Array Rule := #[
  -- In any instance in which an act or action required by 103 CMR 423.00 cannot or does not occur for reason of Exigent Circumstances, notification shall be made to the Deputy Commissioner, Prison Division.
  ⟨.ban, "In any instance in", (.fact "which an act or action required by 103 CMR 423.00"), .no, "or does not occur for reason of Exigent Circumstances, notification shall be made to the Deputy Commissioner, Prison Division", [], (.fact "or does not occur for reason of Exigent Circumstances, notification shall be made to the Deputy Commissioner, Prison Division"), .review, 15633⟩,
  -- Where practicable, notification shall be made prior to the time mandated for the occurrence of such act or action.
  ⟨.duty, "notification", (.fact "Where practicable"), .no, "be made prior to the time mandated for the occurrence of such act or action", [], (.fact "be made prior to the time mandated for the occurrence of such act or action"), .review, 15634⟩,
  -- In such instance, responsible staff shall attempt to resolve the Exigent Circumstances as soon as possible, and the act or action shall be performed as soon as possible after the Exigent Circumstances cease to exist.
  ⟨.duty, "In such instance, responsible staff", .yes, .no, "attempt to resolve the Exigent Circumstances as soon as possible, and the act or action shall be performed as soon as possible after the Exigent Circumstances cease to exist", [], (.fact "attempt to resolve the Exigent Circumstances as soon as possible, and the act or action shall be performed as soon as possible after the Exigent Circumstances cease to exist"), .review, 15635⟩
]
def art833 : Article := ⟨833,"103 CMR 423.17",art833p0⟩

-- 103 CMR 423.18 https://www.mass.gov/regulations/103-CMR-42300-restrictive-housing
def art834p0 : Array Rule := #[
  -- 103 CMR 423.00 shall be reviewed at least annually by the Commissioner or a designee.
  ⟨.duty, "103 CMR 423.00", .yes, .no, "be reviewed at least annually by the Commissioner or a designee", [], (.fact "be reviewed at least annually by the Commissioner or a designee"), .review, 15636⟩,
  -- The person or persons conducting the review shall issue a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner's written approval and shall become effective pursuant to applicable law.
  ⟨.duty, "The person or persons conducting the review", .yes, .no, "issue a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner's written approval and shall become effective pursuant to applicable law", [], (.fact "issue a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner's written approval and shall become effective pursuant to applicable law"), .review, 15637⟩
]
def art834 : Article := ⟨834,"103 CMR 423.18",art834p0⟩

-- 103 CMR 423.19 https://www.mass.gov/regulations/103-CMR-42300-restrictive-housing
def art835p0 : Array Rule := #[
  -- If any article, section, subsection, sentence, clause or phrase of 103 CMR 423.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner, or otherwise inoperative, such decision shall not affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 423.00.
  ⟨.ban, "section, subsection, sentence, clause or phrase of 103 CMR 423.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner, or otherwise inoperative, such decision", (.fact "If any article"), .no, "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 423.00", [], (.fact "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 423.00"), .review, 15638⟩,
  -- REGULATORY AUTHORITY 103 CMR 423.00: M.G.L. c. 124, §§ 1(c) and (q);
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 423.00: M.G.L. c. 124, §§ 1(c) and (q);", [], (.fact "REGULATORY AUTHORITY 103 CMR 423.00: M.G.L. c. 124, §§ 1(c) and (q);"), .nonoperative, 15639⟩,
  -- M.G.L. c. 127, §§ 39, 39A, 39B, 39C, 39E, 39F and 39H.
  ⟨.statement, "", .yes, .no, "M.G.L. c. 127, §§ 39, 39A, 39B, 39C, 39E, 39F and 39H.", [], (.fact "M.G.L. c. 127, §§ 39, 39A, 39B, 39C, 39E, 39F and 39H."), .nonoperative, 15640⟩
]
def art835 : Article := ⟨835,"103 CMR 423.19",art835p0⟩

-- 103 CMR 424.01 https://www.mass.gov/regulations/103-CMR-42400-phase-treatment-program
def art836p0 : Array Rule := #[
  -- The purpose of 103 CMR 424.00 is to establish rules regarding patients at Bridgewater State Hospital who are identified by clinical staff as needing a more highly structured clinical program.
  ⟨.purpose, "The", .yes, .no, "103 CMR 424.00 is to establish rules regarding patients at Bridgewater State Hospital who are identified by clinical staff as needing a more highly structured clinical program", [], (.fact "103 CMR 424.00 is to establish rules regarding patients at Bridgewater State Hospital who are identified by clinical staff as needing a more highly structured clinical program"), .review, 15641⟩,
  -- The Phase Treatment Program is designed to help patients improve behaviors, gain internal controls and advance to less restrictive housing units while protecting the safety of patients and staff.
  ⟨.purpose, "The Phase Treatment Program is", .yes, .no, "help patients improve behaviors, gain internal controls and advance to less restrictive housing units while protecting the safety of patients and staff", [], (.fact "help patients improve behaviors, gain internal controls and advance to less restrictive housing units while protecting the safety of patients and staff"), .review, 15642⟩
]
def art836 : Article := ⟨836,"103 CMR 424.01",art836p0⟩

-- 103 CMR 424.02 https://www.mass.gov/regulations/103-CMR-42400-phase-treatment-program
def art837p0 : Array Rule := #[
  -- 103 CMR 424.00 is issued pursuant to M.G.L. c. 124, § 1(q).
  ⟨.statement, "", .yes, .no, "103 CMR 424.00 is issued pursuant to M.G.L. c. 124, § 1(q).", [], (.fact "103 CMR 424.00 is issued pursuant to M.G.L. c. 124, § 1(q)."), .nonoperative, 15643⟩,
  -- 103 CMR 424.00 is not intended to confer any procedural or substantive rights not otherwise granted by state or federal law, nor any private cause of action.
  ⟨.statement, "", .yes, .no, "103 CMR 424.00 is not intended to confer any procedural or substantive rights not otherwise granted by state or federal law, nor any private cause of action.", [], (.fact "103 CMR 424.00 is not intended to confer any procedural or substantive rights not otherwise granted by state or federal law, nor any private cause of action."), .nonoperative, 15644⟩
]
def art837 : Article := ⟨837,"103 CMR 424.02",art837p0⟩

-- 103 CMR 424.03 https://www.mass.gov/regulations/103-CMR-42400-phase-treatment-program
def art838p0 : Array Rule := #[
  -- 103 CMR 424.00 cancels all previous Department policy statements, bulletins, directives, orders, notices, rules or regulations regarding the Phase Treatment Program.
  ⟨.repeal, "103 CMR 424.00", .yes, .no, "all previous Department policy statements, bulletins, directives, orders, notices, rules or regulations regarding the Phase Treatment Program", [], (.fact "all previous Department policy statements, bulletins, directives, orders, notices, rules or regulations regarding the Phase Treatment Program"), .review, 15645⟩
]
def art838 : Article := ⟨838,"103 CMR 424.03",art838p0⟩

-- 103 CMR 424.04 https://www.mass.gov/regulations/103-CMR-42400-phase-treatment-program
def art839p0 : Array Rule := #[
  -- 103 CMR 424.00 shall be applicable to all staff and patients at Bridgewater State Hospital.
  ⟨.duty, "103 CMR 424.00", .yes, .no, "be applicable to all staff and patients at Bridgewater State Hospital", [], (.fact "be applicable to all staff and patients at Bridgewater State Hospital"), .review, 15646⟩
]
def art839 : Article := ⟨839,"103 CMR 424.04",art839p0⟩

-- 103 CMR 424.05 https://www.mass.gov/regulations/103-CMR-42400-phase-treatment-program
def art840p0 : Array Rule := #[
  -- 103 CMR 424.00 shall be maintained within the central policy file of the Department, the Bridgewater State Hospital policy file and patient law library, and shall be accessible to all Department employees.
  ⟨.duty, "103 CMR 424.00", .yes, .no, "be maintained within the central policy file of the Department, the Bridgewater State Hospital policy file and patient law library, and shall be accessible to all Department employees", [], (.both (.fact "be maintained within the central policy file of the Department, the Bridgewater State Hospital policy file and patient law library,") (.fact "be accessible to all Department employees")), .review, 15647⟩
]
def art840 : Article := ⟨840,"103 CMR 424.05",art840p0⟩

-- 103 CMR 424.06 https://www.mass.gov/regulations/103-CMR-42400-phase-treatment-program
def art841p0 : Array Rule := #[
  -- Business Day - Monday through Friday, excluding holidays.
  ⟨.statement, "", .yes, .no, "Business Day - Monday through Friday, excluding holidays.", [], (.fact "Business Day - Monday through Friday, excluding holidays."), .nonoperative, 15648⟩,
  -- Business Hours - Mondays through Fridays, 9:00 A.M. to 5:00 P.M., excluding holidays.
  ⟨.statement, "", .yes, .no, "Business Hours - Mondays through Fridays, 9:00 A.M. to 5:00 P.M., excluding holidays.", [], (.fact "Business Hours - Mondays through Fridays, 9:00 A.M. to 5:00 P.M., excluding holidays."), .nonoperative, 15649⟩,
  -- Commissioner - The Commissioner of Correction.
  ⟨.statement, "", .yes, .no, "Commissioner - The Commissioner of Correction.", [], (.fact "Commissioner - The Commissioner of Correction."), .nonoperative, 15650⟩,
  -- Medical Director - The Medical Director of Bridgewater State Hospital.
  ⟨.statement, "", .yes, .no, "Medical Director - The Medical Director of Bridgewater State Hospital.", [], (.fact "Medical Director - The Medical Director of Bridgewater State Hospital."), .nonoperative, 15651⟩,
  -- Phase Treatment Program - A progressively structured clinical privilege program designed to facilitate treatment objectives by assigning patients to one of four phase program status designations based on the individual patient's behavioral characteristics and treatment needs.
  ⟨.purpose, "Phase Treatment Program - A progressively structured clinical privilege program", .yes, .no, "facilitate treatment objectives by assigning patients to one of four phase program status designations based on the individual patient's behavioral characteristics and treatment needs", [], (.fact "facilitate treatment objectives by assigning patients to one of four phase program status designations based on the individual patient's behavioral characteristics and treatment needs"), .review, 15652⟩,
  -- There are four phase levels: Special Treatment Status, Phase I, Phase II and Phase III.
  ⟨.statement, "", .yes, .no, "There are four phase levels: Special Treatment Status, Phase I, Phase II and Phase III.", [], (.fact "There are four phase levels: Special Treatment Status, Phase I, Phase II and Phase III."), .nonoperative, 15653⟩,
  -- Special Treatment Status Housing Areas - Areas designated by the Superintendent to house patients placed on Special Treatment Status (STS).
  ⟨.statement, "", .yes, .no, "Special Treatment Status Housing Areas - Areas designated by the Superintendent to house patients placed on Special Treatment Status (STS).", [], (.fact "Special Treatment Status Housing Areas - Areas designated by the Superintendent to house patients placed on Special Treatment Status (STS)."), .nonoperative, 15654⟩,
  -- Normally, patients assigned to Special Treatment Status shall be housed in a designated area of the maximum security units.
  ⟨.duty, "Normally, patients assigned to Special Treatment Status", .yes, .no, "be housed in a designated area of the maximum security units", [], (.fact "be housed in a designated area of the maximum security units"), .review, 15655⟩,
  -- Superintendent - The chief administrative officer at Bridgewater State Hospital.
  ⟨.statement, "", .yes, .no, "Superintendent - The chief administrative officer at Bridgewater State Hospital.", [], (.fact "Superintendent - The chief administrative officer at Bridgewater State Hospital."), .nonoperative, 15656⟩,
  -- Treatment Team - A multi-disciplinary unit based team charged with developing treatment plans and delivering services to patients.
  ⟨.statement, "", .yes, .no, "Treatment Team - A multi-disciplinary unit based team charged with developing treatment plans and delivering services to patients.", [], (.fact "Treatment Team - A multi-disciplinary unit based team charged with developing treatment plans and delivering services to patients."), .nonoperative, 15657⟩,
  -- Unit Director - The staff person responsible for clinical management and treatment planning of patients assigned to a particular unit.
  ⟨.statement, "", .yes, .no, "Unit Director - The staff person responsible for clinical management and treatment planning of patients assigned to a particular unit.", [], (.fact "Unit Director - The staff person responsible for clinical management and treatment planning of patients assigned to a particular unit."), .nonoperative, 15658⟩
]
def art841 : Article := ⟨841,"103 CMR 424.06",art841p0⟩

-- 103 CMR 424.07 https://www.mass.gov/regulations/103-CMR-42400-phase-treatment-program
def art842p0 : Array Rule := #[
  -- (1) Patients may be placed or retained on the Phase Treatment Program if, by their behavior, they are unable to be housed safely, and participate in treatment, with the general population, and if they do not require emergency interventions such as seclusion or restraint.
  ⟨.permission, "Patients", (.both (.fact "if, by their behavior, they are unable to be housed safely, and participate in treatment, with the general population,") (.fact "if they do not require emergency interventions such as seclusion or restraint")), .no, "be placed or retained on the Phase Treatment Program", [], (.fact "be placed or retained on the Phase Treatment Program"), .review, 15659⟩,
  -- (2)(a) Patients may be assigned to Special Treatment Status by a staff psychiatrist, based on a clinical assessment, and in collaboration with the Treatment Team whenever possible.
  ⟨.permission, "Patients", (.fact "whenever possible"), .no, "be assigned to Special Treatment Status by a staff psychiatrist, based on a clinical assessment, and in collaboration with the Treatment Team", [], (.fact "be assigned to Special Treatment Status by a staff psychiatrist, based on a clinical assessment, and in collaboration with the Treatment Team"), .review, 15660⟩,
  -- (b) Patients may be placed on Phases I, II, or III by any clinician, based on a clinical assessment, and in collaboration with the treatment team whenever possible.
  ⟨.permission, "Patients", (.fact "whenever possible"), .no, "be placed on Phases I, II, or III by any clinician, based on a clinical assessment, and in collaboration with the treatment team", [], (.fact "be placed on Phases I, II, or III by any clinician, based on a clinical assessment, and in collaboration with the treatment team"), .review, 15661⟩,
  -- (c) During non-business hours, a patient may be temporarily placed on Phase I status by the officer in charge of the unit, pending a clinical evaluation, ifthepatient is engaging in behavior which, if left unaddressed, could lead to the patient posing a threat to self, others, or the security of the institution.
  ⟨.permission, "a patient", (.both (.fact "During non-business hours") (.fact "if left unaddressed, could lead to the patient posing a threat to self, others, or the security of the institution")), .no, "be temporarily placed on Phase I status by the officer in charge of the unit, pending a clinical evaluation, ifthepatient is engaging in behavior which", [], (.fact "be temporarily placed on Phase I status by the officer in charge of the unit, pending a clinical evaluation, ifthepatient is engaging in behavior which"), .review, 15662⟩,
  -- Such a clinical evaluation shall be conducted the next business day.
  ⟨.duty, "Such a clinical evaluation", .yes, .no, "be conducted the next business day", [], (.fact "be conducted the next business day"), .review, 15663⟩,
  -- (3) The psychiatrist or clinician placing the patient on the Phase Treatment Program will:
  ⟨.procedure, "The psychiatrist or clinician placing the patient on the Phase Treatment Program", .yes, .no, "(3) The psychiatrist or clinician placing the patient on the Phase Treatment Program will:", [], (.fact "(3) The psychiatrist or clinician placing the patient on the Phase Treatment Program will:"), .review, 15664⟩,
  -- (a) Explain the reasons for such placement to the patient;
  ⟨.statement, "", .yes, .no, "(a) Explain the reasons for such placement to the patient;", [], (.fact "(a) Explain the reasons for such placement to the patient;"), .nonoperative, 15665⟩,
  -- and (b) Describe to the patient the behaviors necessary for advancement to a higher level.
  ⟨.statement, "", .yes, .no, "and (b) Describe to the patient the behaviors necessary for advancement to a higher level.", [], (.fact "and (b) Describe to the patient the behaviors necessary for advancement to a higher level."), .nonoperative, 15666⟩,
  -- (4) The Treatment Team will modify the Master Treatment Plan, in collaboration with the patient.
  ⟨.procedure, "The Treatment Team", .yes, .no, "modify the Master Treatment Plan, in collaboration with the patient", [], (.fact "modify the Master Treatment Plan, in collaboration with the patient"), .review, 15667⟩,
  -- This will include: (a) Identifying skills necessary for the patient to move to a less restrictive level;
  ⟨.procedure, "This", .yes, .no, "include: (a) Identifying skills necessary for the patient to move to a less restrictive level", [], (.fact "include: (a) Identifying skills necessary for the patient to move to a less restrictive level"), .review, 15668⟩,
  -- (b) Formulating and providing interventions to assist the patient in attaining those skills;
  ⟨.statement, "", .yes, .no, "(b) Formulating and providing interventions to assist the patient in attaining those skills;", [], (.fact "(b) Formulating and providing interventions to assist the patient in attaining those skills;"), .nonoperative, 15669⟩,
  -- (c) Assessing the effectiveness of the interventions;
  ⟨.statement, "", .yes, .no, "(c) Assessing the effectiveness of the interventions;", [], (.fact "(c) Assessing the effectiveness of the interventions;"), .nonoperative, 15670⟩,
  -- (d) Revising the Treatment Plan as indicated.
  ⟨.statement, "", .yes, .no, "(d) Revising the Treatment Plan as indicated.", [], (.fact "(d) Revising the Treatment Plan as indicated."), .nonoperative, 15671⟩,
  -- (5) All patients placed on the Phase Treatment Program will have their status reviewed by the Treatment Team on a daily basis during business hours, and shall be advanced toalessrestrictivestatus as soon as clinically indicated.
  ⟨.duty, "All patients placed on the Phase Treatment Program will have their status reviewed by the Treatment Team on a daily basis during business hours, and", .yes, .no, "be advanced toalessrestrictivestatus as soon as clinically indicated", [], (.fact "be advanced toalessrestrictivestatus as soon as clinically indicated"), .review, 15672⟩,
  -- (6) All assignments to SpecialTreatment Status shallbe reviewed bythe Medical Director or his/her designee on the next business day.
  ⟨.statement, "", .yes, .no, "(6) All assignments to SpecialTreatment Status shallbe reviewed bythe Medical Director or his/her designee on the next business day.", [], (.fact "(6) All assignments to SpecialTreatment Status shallbe reviewed bythe Medical Director or his/her designee on the next business day."), .nonoperative, 15673⟩,
  -- (7) Patients on Special Treatment Status and Phases I and II will participate in the on-unit rehabilitation treatment program to the fullest possible extent.
  ⟨.procedure, "Patients on Special Treatment Status and Phases I and II", .yes, .no, "participate in the on-unit rehabilitation treatment program to the fullest possible extent", [], (.fact "participate in the on-unit rehabilitation treatment program to the fullest possible extent"), .review, 15674⟩
]
def art842 : Article := ⟨842,"103 CMR 424.07",art842p0⟩

-- 103 CMR 424.08 https://www.mass.gov/regulations/103-CMR-42400-phase-treatment-program
def art843p0 : Array Rule := #[
  -- (1) The Unit Director, or the unit director's designee, of the unit in which the patient is currently housed shallhave a clinical contact with each patient on Special Treatment Status at least once daily.
  ⟨.statement, "", .yes, .no, "(1) The Unit Director, or the unit director's designee, of the unit in which the patient is currently housed shallhave a clinical contact with each patient on Special Treatment Status at least once daily.", [], (.fact "(1) The Unit Director, or the unit director's designee, of the unit in which the patient is currently housed shallhave a clinical contact with each patient on Special Treatment Status at least once daily."), .nonoperative, 15675⟩,
  -- (2) During the daily clinical contact, the patient shall be evaluated and any clinical needs shall be addressed as the clinician deems appropriate.
  ⟨.duty, "the patient", (.fact "During the daily clinical contact"), .no, "be evaluated and any clinical needs shall be addressed as the clinician deems appropriate", [], (.fact "be evaluated and any clinical needs shall be addressed as the clinician deems appropriate"), .review, 15676⟩,
  -- (3) The Treatment Team shall provide the Medical Director with a written assessment of each patient on Special Treatment Status weekly, or at a more frequent interval, if appropriate.
  ⟨.duty, "The Treatment Team", (.fact "if appropriate"), .no, "provide the Medical Director with a written assessment of each patient on Special Treatment Status weekly, or at a more frequent interval", [], (.fact "provide the Medical Director with a written assessment of each patient on Special Treatment Status weekly, or at a more frequent interval"), .review, 15677⟩,
  -- This assessment shall contain a recommendation concerning whether the patient should remain on Special Treatment Status.
  ⟨.duty, "This assessment", .yes, .no, "contain a recommendation concerning whether the patient should remain on Special Treatment Status", [], (.fact "contain a recommendation concerning whether the patient should remain on Special Treatment Status"), .draft, 15678⟩,
  -- The Medical Director may, in the exercise of his/her professional judgment, accept or reject the recommendation.
  ⟨.permission, "The Medical Director", .yes, .no, "in the exercise of his/her professional judgment, accept or reject the recommendation", [], (.fact "in the exercise of his/her professional judgment, accept or reject the recommendation"), .review, 15679⟩
]
def art843 : Article := ⟨843,"103 CMR 424.08",art843p0⟩

-- 103 CMR 424.09 https://www.mass.gov/regulations/103-CMR-42400-phase-treatment-program
def art844p0 : Array Rule := #[
  -- (1) The Superintendent and Medical Director shall develop procedures for the operation of, and privilege restrictions in, the phase treatment program.
  ⟨.duty, "The Superintendent and Medical Director", .yes, .no, "develop procedures for the operation of, and privilege restrictions in, the phase treatment program", [], (.fact "develop procedures for the operation of, and privilege restrictions in, the phase treatment program"), .review, 15680⟩,
  -- These procedures shall include, at a minimum, the following:
  ⟨.inclusion, "These procedures", .yes, .no, "at a minimum, the following", [], (.fact "at a minimum, the following"), .review, 15681⟩,
  -- (a) Clothing: Phase Treatment Program patients shall wear patient clothing.
  ⟨.duty, "Clothing: Phase Treatment Program patients", .yes, .no, "wear patient clothing", [], (.fact "wear patient clothing"), .review, 15682⟩,
  -- (b) Personal Hygiene: Phase Treatment Program patients will be offered the opportunity to shower and shave daily.
  ⟨.procedure, "Personal Hygiene: Phase Treatment Program patients", .yes, .no, "be offered the opportunity to shower and shave daily", [], (.fact "be offered the opportunity to shower and shave daily"), .review, 15683⟩,
  -- Patients on Special Treatment Status shall be escorted to and from showers while handcuffed.
  ⟨.duty, "Patients on Special Treatment Status", .yes, .no, "be escorted to and from showers while handcuffed", [], (.fact "be escorted to and from showers while handcuffed"), .review, 15684⟩,
  -- Only one Special Treatment Status patient shall be showered at a time.
  ⟨.duty, "Only one Special Treatment Status patient", .yes, .no, "be showered at a time", [], (.fact "be showered at a time"), .review, 15685⟩,
  -- STS patients shall be entitled to one haircut per month in the barber shop.
  ⟨.right, "STS patients", .yes, .no, "one haircut per month in the barber shop", [], (.fact "one haircut per month in the barber shop"), .draft, 15686⟩,
  -- (c) Meals: STS patients will be fed in their rooms.
  ⟨.procedure, "Meals: STS patients", .yes, .no, "be fed in their rooms", [], (.fact "be fed in their rooms"), .review, 15687⟩,
  -- Except for those patients on dysphagia status, all STS patients shall receive the same meals as patients in the general population.
  ⟨.duty, "all STS patients", .yes, (.fact "Except for those patients on dysphagia status"), "receive the same meals as patients in the general population", [], (.fact "receive the same meals as patients in the general population"), .draft, 15688⟩,
  -- All other Phase Treatment Program patients shall eat in the chow hall.
  ⟨.duty, "All other Phase Treatment Program patients", .yes, .no, "eat in the chow hall", [], (.fact "eat in the chow hall"), .draft, 15689⟩,
  -- (d) Patient Movement: STS patients shall be handcuffed and escorted when removed from the STS corridor in the Maximum unit.
  ⟨.duty, "Patient Movement: STS patients", (.fact "when removed from the STS corridor in the Maximum unit"), .no, "be handcuffed and escorted", [], (.fact "be handcuffed and escorted"), .review, 15690⟩,
  -- All restraints shall be removed when the patient reaches the other location and again when the patient is returned to the Special Treatment Corridor.
  ⟨.duty, "All restraints", (.fact "when the patient reaches the other location and again when the patient is returned to the Special Treatment Corridor"), .no, "be removed", [], (.fact "be removed"), .review, 15691⟩,
  -- STS patients shallbe strip searched, at the discretion of the unit sergeant or designee, upon their removal from, and upon their return to, the STS corridor in the Maximum unit.
  ⟨.statement, "", .yes, .no, "STS patients shallbe strip searched, at the discretion of the unit sergeant or designee, upon their removal from, and upon their return to, the STS corridor in the Maximum unit.", [], (.fact "STS patients shallbe strip searched, at the discretion of the unit sergeant or designee, upon their removal from, and upon their return to, the STS corridor in the Maximum unit."), .nonoperative, 15692⟩,
  -- STS patients in the MaximumUnit shall not have access to patients who are not onthat status.
  ⟨.ban, "STS patients in the MaximumUnit", .yes, .no, "have access to patients who are not onthat status", [], (.fact "have access to patients who are not onthat status"), .draft, 15693⟩,
  -- Phase I patients, while generally restricted to the corridor on the unit will be allowed out of corridor without mechanical restraint under direct correction officer supervision, as directed by the Treatment Team.
  ⟨.procedure, "Phase I patients, while generally restricted to the corridor on the unit", .yes, .no, "be allowed out of corridor without mechanical restraint under direct correction officer supervision, as directed by the Treatment Team", [], (.fact "be allowed out of corridor without mechanical restraint under direct correction officer supervision, as directed by the Treatment Team"), .review, 15694⟩,
  -- (e) Exercise: STS patients will be offered the opportunityto go to outdoor recreation up to one hour on a daily basis regardless of weather.
  ⟨.procedure, "Exercise: STS patients", .yes, .no, "be offered the opportunityto go to outdoor recreation up to one hour on a daily basis regardless of weather", [], (.fact "be offered the opportunityto go to outdoor recreation up to one hour on a daily basis regardless of weather"), .review, 15695⟩,
  -- Time involved in other activities such as showers or telephone shall not be deducted from this period.
  ⟨.ban, "Time involved in other activities such as showers or telephone", .yes, .no, "be deducted from this period", [], (.fact "be deducted from this period"), .review, 15696⟩,
  -- All other Phase TreatmentProgram patients shall be allowed to exercise in the gym.
  ⟨.duty, "All other Phase TreatmentProgram patients", .yes, .no, "be allowed to exercise in the gym", [], (.fact "be allowed to exercise in the gym"), .review, 15697⟩,
  -- (f) Telephone Calls: STS patients will be offered two 30 minute phone period each week, not including attorney calls.
  ⟨.procedure, "Telephone Calls: STS patients", .yes, .no, "be offered two 30 minute phone period each week, not including attorney calls", [], (.fact "be offered two 30 minute phone period each week, not including attorney calls"), .review, 15698⟩,
  -- An STS patient must notify the Unit Sergeant that he wishes to make a phone call.
  ⟨.duty, "An STS patient", .yes, .no, "notify the Unit Sergeant that he wishes to make a phone call", [], (.fact "notify the Unit Sergeant that he wishes to make a phone call"), .draft, 15699⟩,
  -- All other Phase Treatment Program patients shall have the same telephone privileges as other patients.
  ⟨.duty, "All other Phase Treatment Program patients", .yes, .no, "have the same telephone privileges as other patients", [], (.fact "have the same telephone privileges as other patients"), .draft, 15700⟩,
  -- (g) Law Library: All Phase Treatment Program patients will have access to the law library at least five hours per week and will be permitted to utilize books, paper, pencil and the typewriter.
  ⟨.procedure, "Law Library: All Phase Treatment Program patients", .yes, .no, "have access to the law library at least five hours per week and will be permitted to utilize books, paper, pencil and the typewriter", [⟨"at least five hours",.ge,5,1,"hour"⟩], (.fact "have access to the law library at least five hours per week and will be permitted to utilize books, paper, pencil and the typewriter"), .review, 15701⟩,
  -- (h) General Library: STS and Phase I patients shall not visit the general library.
  ⟨.ban, "General Library: STS and Phase I patients", .yes, .no, "visit the general library", [], (.fact "visit the general library"), .review, 15702⟩,
  -- STS patients will be authorized to retain two paperback books, provided by the Librarian, in their rooms at one time.
  ⟨.procedure, "STS patients", .yes, .no, "be authorized to retain two paperback books, provided by the Librarian, in their rooms at one time", [], (.fact "be authorized to retain two paperback books, provided by the Librarian, in their rooms at one time"), .review, 15703⟩
]
def art844p1 : Array Rule := #[
  -- Phase I patients shall be allowed access to additional reading materials.
  ⟨.duty, "Phase I patients", .yes, .no, "be allowed access to additional reading materials", [], (.fact "be allowed access to additional reading materials"), .review, 15704⟩,
  -- A list of available books will be provided by the Librarian.
  ⟨.procedure, "A list of available books", .yes, .no, "be provided by the Librarian", [], (.fact "be provided by the Librarian"), .review, 15705⟩,
  -- All other Phase Treatment Program patients shall have the same general library privileges as other patients.
  ⟨.duty, "All other Phase Treatment Program patients", .yes, .no, "have the same general library privileges as other patients", [], (.fact "have the same general library privileges as other patients"), .draft, 15706⟩,
  -- (i) Canteen Privileges: STS patients shall have canteen access for basic hygiene supplies, stamps, paper and envelopes only.
  ⟨.duty, "Canteen Privileges: STS patients", .yes, .no, "have canteen access for basic hygiene supplies, stamps, paper and envelopes only", [], (.fact "have canteen access for basic hygiene supplies, stamps, paper and envelopes only"), .review, 15707⟩,
  -- Pencils will be provided by mental health workers, and returned after use.
  ⟨.procedure, "Pencils", .yes, .no, "be provided by mental health workers, and returned after use", [], (.fact "be provided by mental health workers, and returned after use"), .review, 15708⟩,
  -- All other Phase Treatment Program patients shall have the same canteen privileges as other patients.
  ⟨.duty, "All other Phase Treatment Program patients", .yes, .no, "have the same canteen privileges as other patients", [], (.fact "have the same canteen privileges as other patients"), .draft, 15709⟩,
  -- (j) Visits: STS patients may have one visit per week of one hour duration with an immediate family member.
  ⟨.permission, "Visits: STS patients", .yes, .no, "have one visit per week of one hour duration with an immediate family member", [], (.fact "have one visit per week of one hour duration with an immediate family member"), .review, 15710⟩,
  -- Visits will be permitted on a prescheduled basis in the Visiting Room, subject to the approval of the Deputy Superintendent.
  ⟨.procedure, "Visits", (.fact "subject to the approval of the Deputy Superintendent"), .no, "be permitted on a prescheduled basis in the Visiting Room", [], (.fact "be permitted on a prescheduled basis in the Visiting Room"), .review, 15711⟩,
  -- Attorney visits for STS patients are not subject to this time limitation or pre-approval requirement.
  ⟨.exceptionRule, "Attorney visits for STS patients", .yes, .no, "this time limitation or pre-approval requirement", [], (.fact "this time limitation or pre-approval requirement"), .review, 15712⟩,
  -- Phase I patients may have visitors unless contraindicated by the Treatment Team.
  ⟨.permission, "Phase I patients", .yes, (.fact "unless contraindicated by the Treatment Team"), "have visitors", [], (.fact "have visitors"), .draft, 15713⟩,
  -- Allother Phase Treatment Program patients shall have the same general visiting privileges as other patients.
  ⟨.duty, "Allother Phase Treatment Program patients", .yes, .no, "have the same general visiting privileges as other patients", [], (.fact "have the same general visiting privileges as other patients"), .draft, 15714⟩,
  -- (k) Chaplain Visits: Upon request, a regularly scheduled time for the Chaplain to visit an STS patient will be arranged.
  ⟨.procedure, "Chaplain Visits: a regularly scheduled time for the Chaplain to visit an STS patient", (.fact "Upon request"), .no, "be arranged", [], (.fact "be arranged"), .review, 15715⟩,
  -- The Chaplain shall also conduct weekly visits in all units where STS patients are housed.
  ⟨.duty, "The Chaplain", (.fact "where STS patients are housed"), .no, "also conduct weekly visits in all units", [], (.fact "also conduct weekly visits in all units"), .draft, 15716⟩,
  -- All other Phase Treatment Program patients shall have the same access to the Chaplain as other patients.
  ⟨.duty, "All other Phase Treatment Program patients", .yes, .no, "have the same access to the Chaplain as other patients", [], (.fact "have the same access to the Chaplain as other patients"), .draft, 15717⟩,
  -- (l) Mail: All Phase Treatment Program patients shall be provided the same opportunities for writing and receipt of letters as is available to other patients.
  ⟨.duty, "Mail: All Phase Treatment Program patients", .yes, .no, "be provided the same opportunities for writing and receipt of letters as is available to other patients", [], (.fact "be provided the same opportunities for writing and receipt of letters as is available to other patients"), .review, 15718⟩,
  -- (m) Medical Services: All Phase Treatment Program patients shall receive the same medical services as other patients.
  ⟨.duty, "Medical Services: All Phase Treatment Program patients", .yes, .no, "receive the same medical services as other patients", [], (.fact "receive the same medical services as other patients"), .review, 15719⟩
]
def art844 : Article := ⟨844,"103 CMR 424.09",(art844p0 ++ art844p1)⟩

-- 103 CMR 424.10 https://www.mass.gov/regulations/103-CMR-42400-phase-treatment-program
def art845p0 : Array Rule := #[
  -- All time limits set forth in 103 CMR 424.00 are directory.
  ⟨.statement, "", .yes, .no, "All time limits set forth in 103 CMR 424.00 are directory.", [], (.fact "All time limits set forth in 103 CMR 424.00 are directory."), .nonoperative, 15720⟩
]
def art845 : Article := ⟨845,"103 CMR 424.10",art845p0⟩

-- 103 CMR 424.11 https://www.mass.gov/regulations/103-CMR-42400-phase-treatment-program
def art846p0 : Array Rule := #[
  -- If the Commissioner determines that an emergency exists, the Commissioner may temporarily suspend part or all of 103 CMR 424.00.
  ⟨.permission, "the Commissioner", (.fact "If the Commissioner determines that an emergency exists"), .no, "temporarily suspend part or all of 103 CMR 424.00", [], (.fact "temporarily suspend part or all of 103 CMR 424.00"), .review, 15721⟩
]
def art846 : Article := ⟨846,"103 CMR 424.11",art846p0⟩

-- 103 CMR 424.12 https://www.mass.gov/regulations/103-CMR-42400-phase-treatment-program
def art847p0 : Array Rule := #[
  -- 103 CMR 424.00 shall be scheduled for review annually from the effective date by the Commissioner or his designee.
  ⟨.duty, "103 CMR 424.00", .yes, .no, "be scheduled for review annually from the effective date by the Commissioner or his designee", [], (.fact "be scheduled for review annually from the effective date by the Commissioner or his designee"), .review, 15722⟩,
  -- The party or parties conducting the review should develop a memorandumto the Commissioner with a copy to the Central PolicyFile indicatingrevisions, additions, or deletions.
  ⟨.procedure, "The party or parties conducting the review", .yes, .no, "develop a memorandumto the Commissioner with a copy to the Central PolicyFile indicatingrevisions, additions, or deletions", [], (.fact "develop a memorandumto the Commissioner with a copy to the Central PolicyFile indicatingrevisions, additions, or deletions"), .review, 15723⟩
]
def art847 : Article := ⟨847,"103 CMR 424.12",art847p0⟩

-- 103 CMR 424.13 https://www.mass.gov/regulations/103-CMR-42400-phase-treatment-program
def art848p0 : Array Rule := #[
  -- If any article, section, subsection, sentence, clause or phrase of 103 CMR 424.00 is, for any reason, held by a court of competent jurisdiction to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decision shall not affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 424.00.
  ⟨.ban, "section, subsection, sentence, clause or phrase of 103 CMR 424.00 is, for any reason, held by a court of competent jurisdiction to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decision", (.fact "If any article"), .no, "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 424.00", [], (.fact "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 424.00"), .review, 15724⟩,
  -- REGULATORY AUTHORITY 103 CMR 424.00: M.G.L. c. 124, § 1(q).
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 424.00: M.G.L. c. 124, § 1(q).", [], (.fact "REGULATORY AUTHORITY 103 CMR 424.00: M.G.L. c. 124, § 1(q)."), .nonoperative, 15725⟩
]
def art848 : Article := ⟨848,"103 CMR 424.13",art848p0⟩

-- 103 CMR 425.01 https://www.mass.gov/regulations/103-CMR-42500-placement-reviews-in-secure-treatment-units
def art849p0 : Array Rule := #[
  -- The purpose of 103 CMR 425.00 is to establish placement reviews in Secure Treatment Units.
  ⟨.purpose, "The", .yes, .no, "103 CMR 425.00 is to establish placement reviews in Secure Treatment Units", [], (.fact "103 CMR 425.00 is to establish placement reviews in Secure Treatment Units"), .review, 15726⟩
]
def art849 : Article := ⟨849,"103 CMR 425.01",art849p0⟩

-- 103 CMR 425.02 https://www.mass.gov/regulations/103-CMR-42500-placement-reviews-in-secure-treatment-units
def art850p0 : Array Rule := #[
  -- 103 CMR 425.00 cancels all previous Department policy statements, bulletins, directives, orders, notices, rules and regulations regarding placement reviews in Secure Treatment Units that are not inconsistent with 103 CMR 425.00.
  ⟨.repeal, "103 CMR 425.00", .yes, .no, "all previous Department policy statements, bulletins, directives, orders, notices, rules and regulations regarding placement reviews in Secure Treatment Units that are not inconsistent with 103 CMR 425.00", [], (.fact "all previous Department policy statements, bulletins, directives, orders, notices, rules and regulations regarding placement reviews in Secure Treatment Units that are not inconsistent with 103 CMR 425.00"), .review, 15727⟩
]
def art850 : Article := ⟨850,"103 CMR 425.02",art850p0⟩

-- 103 CMR 425.03 https://www.mass.gov/regulations/103-CMR-42500-placement-reviews-in-secure-treatment-units
def art851p0 : Array Rule := #[
  -- 103 CMR 425.00 applies to Secure Treatment Units.
  ⟨.scope, "103 CMR 425.00", .yes, .no, "Secure Treatment Units", [], (.fact "Secure Treatment Units"), .review, 15728⟩
]
def art851 : Article := ⟨851,"103 CMR 425.03",art851p0⟩

-- 103 CMR 425.04 https://www.mass.gov/regulations/103-CMR-42500-placement-reviews-in-secure-treatment-units
def art852p0 : Array Rule := #[
  -- 103 CMR 425.00 shall be maintained within the Department of Correction's central policy file, in each institution's central policy file, in each institution's inmate law library, and shall be made available to the public.
  ⟨.duty, "103 CMR 425.00", .yes, .no, "be maintained within the Department of Correction's central policy file, in each institution's central policy file, in each institution's inmate law library, and shall be made available to the public", [], (.both (.fact "be maintained within the Department of Correction's central policy file, in each institution's central policy file, in each institution's inmate law library,") (.fact "be made available to the public")), .review, 15729⟩
]
def art852 : Article := ⟨852,"103 CMR 425.04",art852p0⟩

-- 103 CMR 425.05 https://www.mass.gov/regulations/103-CMR-42500-placement-reviews-in-secure-treatment-units
def art853p0 : Array Rule := #[
  -- Department Disciplinary Unit (DDU).
  ⟨.statement, "", .yes, .no, "Department Disciplinary Unit (DDU).", [], (.fact "Department Disciplinary Unit (DDU)."), .nonoperative, 15730⟩,
  -- A restricted area or areas designated by the Commissioner to which an inmate has received a recommended sanction by a Special Hearing Officer.
  ⟨.statement, "", .yes, .no, "A restricted area or areas designated by the Commissioner to which an inmate has received a recommended sanction by a Special Hearing Officer.", [], (.fact "A restricted area or areas designated by the Commissioner to which an inmate has received a recommended sanction by a Special Hearing Officer."), .nonoperative, 15731⟩,
  -- Deputy Commissioner, Prison Division.
  ⟨.statement, "", .yes, .no, "Deputy Commissioner, Prison Division.", [], (.fact "Deputy Commissioner, Prison Division."), .nonoperative, 15732⟩,
  -- The executive staff person who reports to the Commissioner, and whose duties include, but are not limited to, the management of: Assistant Deputy Commissioner(s) of the Prison Division, and the Central Inmate Disciplinary Unit.
  ⟨.inclusion, "The executive staff person", (.fact "who reports to the Commissioner, and whose duties"), .no, "but are not limited to, the management of: Assistant Deputy Commissioner(s) of the Prison Division, and the Central Inmate Disciplinary Unit", [], (.fact "but are not limited to, the management of: Assistant Deputy Commissioner(s) of the Prison Division, and the Central Inmate Disciplinary Unit"), .review, 15733⟩,
  -- Exigent Circumstances. Circumstances that create an unacceptable risk to the safety of any person.
  ⟨.statement, "", .yes, .no, "Exigent Circumstances. Circumstances that create an unacceptable risk to the safety of any person.", [], (.fact "Exigent Circumstances. Circumstances that create an unacceptable risk to the safety of any person."), .nonoperative, 15734⟩,
  -- Multidisciplinary Treatment Team. A treatment team that may consist of the following: Unit Clinical Coordinator;
  ⟨.permission, "Multidisciplinary Treatment Team. A treatment team", (.fact "that"), .no, "consist of the following: Unit Clinical Coordinator", [], (.fact "consist of the following: Unit Clinical Coordinator"), .review, 15735⟩,
  -- Captain; Unit Sergeant; assigned Correction Officers;
  ⟨.statement, "", .yes, .no, "Captain; Unit Sergeant; assigned Correction Officers;", [], (.fact "Captain; Unit Sergeant; assigned Correction Officers;"), .nonoperative, 15736⟩,
  -- Correctional Program Officer; mental health clinicians;
  ⟨.statement, "", .yes, .no, "Correctional Program Officer; mental health clinicians;", [], (.fact "Correctional Program Officer; mental health clinicians;"), .nonoperative, 15737⟩,
  -- medical staff; and program staff. For the purposes of 103 CMR 425.00, the Multidisciplinary Treatment Team shall provide Placement Reviews.
  ⟨.duty, "medical staff; and program staff. For the purposes of 103 CMR 425.00, the Multidisciplinary Treatment Team", .yes, .no, "provide Placement Reviews", [], (.fact "provide Placement Reviews"), .review, 15738⟩,
  -- Placement Review. A periodic review conducted by a multidisciplinary treatment team for the purposes of ascertaining an inmate's continued need for placement and retention in a Secure Treat Restrictive Housing.
  ⟨.definition, "Placement Review", .yes, .no, "A periodic review conducted by a multidisciplinary treatment team for the purposes of ascertaining an inmate's continued need for placement and retention in a Secure Treat Restrictive Housing", [], (.fact "A periodic review conducted by a multidisciplinary treatment team for the purposes of ascertaining an inmate's continued need for placement and retention in a Secure Treat Restrictive Housing"), .review, 15739⟩,
  -- A placement that requires an inmate to be confined to a cell for at least 22 hours per day for the safe and secure operation of the facility.
  ⟨.statement, "", .yes, .no, "A placement that requires an inmate to be confined to a cell for at least 22 hours per day for the safe and secure operation of the facility.", [⟨"at least 22 hours",.ge,22,1,"hour"⟩], (.fact "A placement that requires an inmate to be confined to a cell for at least 22 hours per day for the safe and secure operation of the facility."), .nonoperative, 15740⟩,
  -- For purposes of 103 CMR 425.00, Restrictive Housing shall not include the following: any placement ordered by a medical or mental health provider, including but not limited to, the placement of an inmate in a Health Services Unit;
  ⟨.ban, "For purposes of 103 CMR 425.00, Restrictive Housing", .yes, .no, "include the following: any placement ordered by a medical or mental health provider, including but not limited to, the placement of an inmate in a Health Services Unit", [], (.fact "include the following: any placement ordered by a medical or mental health provider, including but not limited to, the placement of an inmate in a Health Services Unit"), .review, 15741⟩,
  -- the placement of an inmate in a hospital;
  ⟨.statement, "", .yes, .no, "the placement of an inmate in a hospital;", [], (.fact "the placement of an inmate in a hospital;"), .nonoperative, 15742⟩,
  -- the placement of an inmate in a medical setting where treatment is being provided;
  ⟨.statement, "", .yes, .no, "the placement of an inmate in a medical setting where treatment is being provided;", [], (.fact "the placement of an inmate in a medical setting where treatment is being provided;"), .nonoperative, 15743⟩,
  -- or the placement of an inmate on a mental health watch.
  ⟨.statement, "", .yes, .no, "or the placement of an inmate on a mental health watch.", [], (.fact "or the placement of an inmate on a mental health watch."), .nonoperative, 15744⟩,
  -- Secure Treatment Unit (STU). A maximum security residential treatment program that is not Restrictive Housing and that is designed to provide an alternative to Restrictive Housing for inmates diagnosed with serious mental illness in accordance with clinical standards adopted by the Department of Correction.
  ⟨.definition, "Secure Treatment Unit (STU)", .yes, .no, "A maximum security residential treatment program that is not Restrictive Housing and that is designed to provide an alternative to Restrictive Housing for inmates diagnosed with serious mental illness in accordance with clinical standards adopted by the Department of Correction", [], (.fact "A maximum security residential treatment program that is not Restrictive Housing and that is designed to provide an alternative to Restrictive Housing for inmates diagnosed with serious mental illness in accordance with clinical standards adopted by the Department of Correction"), .review, 15745⟩,
  -- Serious Mental Illness. A current or recent diagnosis by a qualified mental health professional of one or more of the following disorders described in the 5th edition of the Diagnostic and Statistical Manual of Mental Disorders:
  ⟨.definition, "Serious Mental Illness", .yes, .no, "A current or recent diagnosis by a qualified mental health professional of one or more of the following disorders described in the 5th edition of the Diagnostic and Statistical Manual of Mental Disorders", [], (.fact "A current or recent diagnosis by a qualified mental health professional of one or more of the following disorders described in the 5th edition of the Diagnostic and Statistical Manual of Mental Disorders"), .review, 15746⟩,
  -- (a) schizophrenia and other psychotic disorders;
  ⟨.statement, "", .yes, .no, "(a) schizophrenia and other psychotic disorders;", [], (.fact "(a) schizophrenia and other psychotic disorders;"), .nonoperative, 15747⟩,
  -- (b) major depressive disorders; (c) all types of bipolar disorders;
  ⟨.statement, "", .yes, .no, "(b) major depressive disorders; (c) all types of bipolar disorders;", [], (.fact "(b) major depressive disorders; (c) all types of bipolar disorders;"), .nonoperative, 15748⟩,
  -- (d) a neurodevelopmental disorder, dementia or other cognitive disorder;
  ⟨.statement, "", .yes, .no, "(d) a neurodevelopmental disorder, dementia or other cognitive disorder;", [], (.fact "(d) a neurodevelopmental disorder, dementia or other cognitive disorder;"), .nonoperative, 15749⟩,
  -- (e) any disorder commonly characterized by breaks with reality or perceptions of reality;
  ⟨.statement, "", .yes, .no, "(e) any disorder commonly characterized by breaks with reality or perceptions of reality;", [], (.fact "(e) any disorder commonly characterized by breaks with reality or perceptions of reality;"), .nonoperative, 15750⟩,
  -- (f) all types of anxiety disorders;
  ⟨.statement, "", .yes, .no, "(f) all types of anxiety disorders;", [], (.fact "(f) all types of anxiety disorders;"), .nonoperative, 15751⟩,
  -- (g) trauma and stressor related disorders;
  ⟨.statement, "", .yes, .no, "(g) trauma and stressor related disorders;", [], (.fact "(g) trauma and stressor related disorders;"), .nonoperative, 15752⟩,
  -- or (h) severe personality disorders;
  ⟨.statement, "", .yes, .no, "or (h) severe personality disorders;", [], (.fact "or (h) severe personality disorders;"), .nonoperative, 15753⟩
]
def art853p1 : Array Rule := #[
  -- or a finding by a qualified mental health professional that the inmate is at serious risk of substantially deteriorating mentally or emotionally while confined in Restrictive Housing, or already has so deteriorated while confined in Restrictive Housing, such that diversion or removal is deemed to be clinically appropriate by a qualified mental health professional.
  ⟨.construction, "or a finding by a qualified mental health professional", (.fact "that the inmate is at serious risk of substantially deteriorating mentally or emotionally while confined in Restrictive Housing, or already has so deteriorated while confined in Restrictive Housing, such that diversion or removal"), .no, "to be clinically appropriate by a qualified mental health professional", [], (.fact "to be clinically appropriate by a qualified mental health professional"), .review, 15754⟩
]
def art853 : Article := ⟨853,"103 CMR 425.05",(art853p0 ++ art853p1)⟩

-- 103 CMR 425.06 https://www.mass.gov/regulations/103-CMR-42500-placement-reviews-in-secure-treatment-units
def art854p0 : Array Rule := #[
  -- The Commissioner may establish and operate Secure Treatment Units at correctional institutions as deemed necessary for the purposes set forth in 103 CMR 425.00.
  ⟨.permission, "The Commissioner", .yes, .no, "establish and operate Secure Treatment Units at correctional institutions as deemed necessary for the purposes set forth in 103 CMR 425.00", [], (.fact "establish and operate Secure Treatment Units at correctional institutions as deemed necessary for the purposes set forth in 103 CMR 425.00"), .review, 15755⟩,
  -- Secure Treatment Units include the maximum security Secure Treatment Program (STP) and the maximum security Behavioral Management Unit (BMU).
  ⟨.inclusion, "Secure Treatment Units", .yes, .no, "the maximum security Secure Treatment Program (STP) and the maximum security Behavioral Management Unit (BMU)", [], (.fact "the maximum security Secure Treatment Program (STP) and the maximum security Behavioral Management Unit (BMU)"), .review, 15756⟩
]
def art854 : Article := ⟨854,"103 CMR 425.06",art854p0⟩

-- 103 CMR 425.07 https://www.mass.gov/regulations/103-CMR-42500-placement-reviews-in-secure-treatment-units
def art855p0 : Array Rule := #[
  -- Placement and transfer to a Secure Treatment Unit shall be made as provided in 103 DOC 650: Mental Health Services.
  ⟨.duty, "Placement and transfer to a Secure Treatment Unit", .yes, .no, "be made as provided in 103 DOC 650: Mental Health Services", [], (.fact "be made as provided in 103 DOC 650: Mental Health Services"), .review, 15757⟩,
  -- An inmate transferred from the Department Disciplinary Unit
  ⟨.statement, "", .yes, .no, "An inmate transferred from the Department Disciplinary Unit", [], (.fact "An inmate transferred from the Department Disciplinary Unit"), .nonoperative, 15758⟩,
  -- (DDU) where the inmate was serving a DDU sanction will continue to serve and be credited with the time served for such sanction during his or her placement in the Secure Treatment Unit.
  ⟨.procedure, "", (.fact "where the inmate was serving a DDU sanction"), .no, "continue to serve and be credited with the time served for such sanction during his or her placement in the Secure Treatment Unit", [], (.fact "continue to serve and be credited with the time served for such sanction during his or her placement in the Secure Treatment Unit"), .review, 15759⟩
]
def art855 : Article := ⟨855,"103 CMR 425.07",art855p0⟩

-- 103 CMR 425.08 https://www.mass.gov/regulations/103-CMR-42500-placement-reviews-in-secure-treatment-units
def art856p0 : Array Rule := #[
  -- An inmate who is placed in a Secure Treatment Unit while pending a disciplinary hearing or while serving a disciplinary detention or DDU sanction imposed pursuant to 103 CMR 430.00: Inmate Discipline shall be reviewed as follows:
  ⟨.duty, "An inmate", (.fact "who is placed in a Secure Treatment Unit while pending a disciplinary hearing or while serving a disciplinary detention or DDU sanction imposed pursuant to 103 CMR 430.00: Inmate Discipline"), .no, "be reviewed as follows", [], (.fact "be reviewed as follows"), .review, 15760⟩,
  -- (a) The inmate's status shall be reviewed at least every 72 hours;
  ⟨.duty, "The inmate's status", .yes, .no, "be reviewed at least every 72 hours", [], (.fact "be reviewed at least every 72 hours"), .review, 15761⟩,
  -- and (b) At each review, the multidisciplinary treatment team shall review the inmate's status and discuss any identified issues or concerns.
  ⟨.duty, "and (b) At each review, the multidisciplinary treatment team", .yes, .no, "review the inmate's status and discuss any identified issues or concerns", [], (.fact "review the inmate's status and discuss any identified issues or concerns"), .review, 15762⟩,
  -- The review may include consideration of the reason for placement, security issues, disciplinary issues, classification status, conflicts, mental health issues, program needs, compliance with treatment plan goals and objectives, and any other pertinent information.
  ⟨.permission, "The review", .yes, .no, "include consideration of the reason for placement, security issues, disciplinary issues, classification status, conflicts, mental health issues, program needs, compliance with treatment plan goals and objectives, and any other pertinent information", [], (.fact "include consideration of the reason for placement, security issues, disciplinary issues, classification status, conflicts, mental health issues, program needs, compliance with treatment plan goals and objectives, and any other pertinent information"), .review, 15763⟩,
  -- These reviews shall be documented in the Inmate Management System (IMS).
  ⟨.duty, "These reviews", .yes, .no, "be documented in the Inmate Management System (IMS)", [], (.fact "be documented in the Inmate Management System (IMS)"), .review, 15764⟩
]
def art856 : Article := ⟨856,"103 CMR 425.08",art856p0⟩

-- 103 CMR 425.09 https://www.mass.gov/regulations/103-CMR-42500-placement-reviews-in-secure-treatment-units
def art857p0 : Array Rule := #[
  -- Whenever in the opinion of the Commissioner, Deputy Commissioner or the Superintendent of a state correctional institution an emergency exists which requires the suspension of part or all of 103 CMR 425.00, such suspension may be ordered, provided that any such suspension beyond 48 hours must be authorized by the Commissioner for good cause.
  ⟨.permission, "Deputy Commissioner or the Superintendent of a state correctional institution an emergency exists", (.both (.fact "Whenever in the opinion of the Commissioner") (.both (.fact "provided that any such suspension beyond 48 hours must be authorized by the Commissioner for good cause") (.fact "which requires the suspension of part or all of 103 CMR 425.00, such suspension"))), .no, "be ordered", [], (.fact "be ordered"), .review, 15765⟩
]
def art857 : Article := ⟨857,"103 CMR 425.09",art857p0⟩

-- 103 CMR 425.10 https://www.mass.gov/regulations/103-CMR-42500-placement-reviews-in-secure-treatment-units
def art858p0 : Array Rule := #[
  -- The determination whether Exigent Circumstances precludes the occurrence of an act or action otherwise required by 103 CMR 425.00 shall be made by the Deputy Commissioner, Prison Division.
  ⟨.duty, "The determination whether Exigent Circumstances precludes the occurrence of an act or action otherwise required by 103 CMR 425.00", .yes, .no, "be made by the Deputy Commissioner, Prison Division", [], (.fact "be made by the Deputy Commissioner, Prison Division"), .review, 15766⟩,
  -- In all other instances in which an act or action required by 103 CMR 425.00 does not occur for reason of Exigent Circumstances, notification shall be made to the Deputy Commissioner, Prison Division.
  ⟨.duty, "In all other instances in", (.fact "which an act or action required by 103 CMR 425.00 does not occur for reason of Exigent Circumstances, notification"), .no, "be made to the Deputy Commissioner, Prison Division", [], (.fact "be made to the Deputy Commissioner, Prison Division"), .review, 15767⟩,
  -- In such instance, responsible staff shall attempt to resolve the Exigent Circumstances as soon as practicable, and the act or action shall be performed as soon as possible after the Exigent Circumstances cease to exist.
  ⟨.duty, "In such instance, responsible staff", .yes, .no, "attempt to resolve the Exigent Circumstances as soon as practicable, and the act or action shall be performed as soon as possible after the Exigent Circumstances cease to exist", [], (.fact "attempt to resolve the Exigent Circumstances as soon as practicable, and the act or action shall be performed as soon as possible after the Exigent Circumstances cease to exist"), .review, 15768⟩
]
def art858 : Article := ⟨858,"103 CMR 425.10",art858p0⟩

-- 103 CMR 425.11 https://www.mass.gov/regulations/103-CMR-42500-placement-reviews-in-secure-treatment-units
def art859p0 : Array Rule := #[
  -- The Deputy Commissioner, Prison Division, shall implement and monitor 103 CMR 425.00 throughout the Department.
  ⟨.duty, "The Deputy Commissioner, Prison Division", .yes, .no, "implement and monitor 103 CMR 425.00 throughout the Department", [], (.fact "implement and monitor 103 CMR 425.00 throughout the Department"), .review, 15769⟩,
  -- Each Superintendent of an institution with a Secure Treatment Unit shall implement and monitor 103 CMR 425.00 at the institution.
  ⟨.duty, "Each Superintendent of an institution with a Secure Treatment Unit", .yes, .no, "implement and monitor 103 CMR 425.00 at the institution", [], (.fact "implement and monitor 103 CMR 425.00 at the institution"), .review, 15770⟩
]
def art859 : Article := ⟨859,"103 CMR 425.11",art859p0⟩

-- 103 CMR 425.12 https://www.mass.gov/regulations/103-CMR-42500-placement-reviews-in-secure-treatment-units
def art860p0 : Array Rule := #[
  -- 103 CMR 425.00 shall be reviewed at least annually by the Commissioner or a designee.
  ⟨.duty, "103 CMR 425.00", .yes, .no, "be reviewed at least annually by the Commissioner or a designee", [], (.fact "be reviewed at least annually by the Commissioner or a designee"), .review, 15771⟩,
  -- The person or persons conducting the review shall develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner's written approval and shall become effective pursuant to applicable law.
  ⟨.duty, "The person or persons conducting the review", .yes, .no, "develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner's written approval and shall become effective pursuant to applicable law", [], (.fact "develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner's written approval and shall become effective pursuant to applicable law"), .review, 15772⟩
]
def art860 : Article := ⟨860,"103 CMR 425.12",art860p0⟩

-- 103 CMR 425.13 https://www.mass.gov/regulations/103-CMR-42500-placement-reviews-in-secure-treatment-units
def art861p0 : Array Rule := #[
  -- If any article, section, subsection, sentence, clause or phrase of 103 CMR 425.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decision shall not affect the validity of any other article, section, clause or phrase of 103 CMR 425.00.
  ⟨.ban, "section, subsection, sentence, clause or phrase of 103 CMR 425.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decision", (.fact "If any article"), .no, "affect the validity of any other article, section, clause or phrase of 103 CMR 425.00", [], (.fact "affect the validity of any other article, section, clause or phrase of 103 CMR 425.00"), .review, 15773⟩,
  -- REGULATORY AUTHORITY 103 CMR 425.00: M.G.L. c. 124, §§ 1(b), (c), (i) and (q);
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 425.00: M.G.L. c. 124, §§ 1(b), (c), (i) and (q);", [], (.fact "REGULATORY AUTHORITY 103 CMR 425.00: M.G.L. c. 124, §§ 1(b), (c), (i) and (q);"), .nonoperative, 15774⟩,
  -- M.G.L. c. 127, §§ 1, 39B and 39H.
  ⟨.statement, "", .yes, .no, "M.G.L. c. 127, §§ 1, 39B and 39H.", [], (.fact "M.G.L. c. 127, §§ 1, 39B and 39H."), .nonoperative, 15775⟩
]
def art861 : Article := ⟨861,"103 CMR 425.13",art861p0⟩

-- 103 CMR 430.01 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art862p0 : Array Rule := #[
  -- 103 CMR 430.00 establishes a fair and impartial system governing Massachusetts Department of Correction (Department) Inmate disciplinary proceedings.
  ⟨.purpose, "103 CMR 430.00", .yes, .no, "a fair and impartial system governing Massachusetts Department of Correction (Department) Inmate disciplinary proceedings", [], (.fact "a fair and impartial system governing Massachusetts Department of Correction (Department) Inmate disciplinary proceedings"), .review, 15776⟩,
  -- The process is intended to serve as a method of maintaining order in the institutions while encouraging positive inmate behavior change.
  ⟨.statement, "", .yes, .no, "The process is intended to serve as a method of maintaining order in the institutions while encouraging positive inmate behavior change.", [], (.fact "The process is intended to serve as a method of maintaining order in the institutions while encouraging positive inmate behavior change."), .nonoperative, 15777⟩
]
def art862 : Article := ⟨862,"103 CMR 430.01",art862p0⟩

-- 103 CMR 430.02 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art863p0 : Array Rule := #[
  -- 103 CMR 430.00 cancels all previous Department or Institution policy statements, rules or regulations, and all previous Commissioner's Bulletins and Orders, regarding the conduct of disciplinary proceedings, to the extent they are inconsistent with 103 CMR 430.00.
  ⟨.repeal, "103 CMR 430.00", .yes, .no, "all previous Department or Institution policy statements, rules or regulations, and all previous Commissioner's Bulletins and Orders, regarding the conduct of disciplinary proceedings, to the extent they are inconsistent with 103 CMR 430.00", [], (.fact "all previous Department or Institution policy statements, rules or regulations, and all previous Commissioner's Bulletins and Orders, regarding the conduct of disciplinary proceedings, to the extent they are inconsistent with 103 CMR 430.00"), .review, 15778⟩,
  -- (Mass. Register #1387 3/22/19)
  ⟨.statement, "", .yes, .no, "(Mass. Register #1387 3/22/19)", [], (.fact "(Mass. Register #1387 3/22/19)"), .nonoperative, 15779⟩
]
def art863 : Article := ⟨863,"103 CMR 430.02",art863p0⟩

-- 103 CMR 430.03 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art864p0 : Array Rule := #[
  -- 103 CMR 430.00 is applicable to Department employees and inmates incarcerated within Department institutions, except patients committed under M.G.L. c. 123, residents committed under M.G.L. c. 123A and confined at the Massachusetts Treatment Center or a branch thereof and subject to the provisions of 103 CMR 431.00: Observation of Behavior Reports and residents of the Massachusetts Alcohol and Substance Abuse Center.
  ⟨.scope, "103 CMR 430.00", .yes, (.fact "except patients committed under M.G.L. c. 123, residents committed under M.G.L. c. 123A and confined at the Massachusetts Treatment Center or a branch thereof and subject to the provisions of 103 CMR 431.00: Observation of Behavior Reports and residents of the Massachusetts Alcohol and Substance Abuse Center"), "to Department employees and inmates incarcerated within Department institutions", [], (.fact "to Department employees and inmates incarcerated within Department institutions"), .review, 15780⟩,
  -- 103 CMR 430.00 is not intended to confer any procedural or substantive rights not otherwise granted by state or federal law.
  ⟨.statement, "", .yes, .no, "103 CMR 430.00 is not intended to confer any procedural or substantive rights not otherwise granted by state or federal law.", [], (.fact "103 CMR 430.00 is not intended to confer any procedural or substantive rights not otherwise granted by state or federal law."), .nonoperative, 15781⟩
]
def art864 : Article := ⟨864,"103 CMR 430.03",art864p0⟩

-- 103 CMR 430.04 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art865p0 : Array Rule := #[
  -- The Department of Correction shall maintain an employee accessible copy of 103 CMR 430.00 within its Central Policy File.
  ⟨.duty, "The Department of Correction", .yes, .no, "maintain an employee accessible copy of 103 CMR 430.00 within its Central Policy File", [], (.fact "maintain an employee accessible copy of 103 CMR 430.00 within its Central Policy File"), .review, 15782⟩,
  -- Each Superintendent shall maintain a copy of 103 CMR 430.00 within his or her Central Policy File, and at each inmate library.
  ⟨.duty, "Each Superintendent", .yes, .no, "maintain a copy of 103 CMR 430.00 within his or her Central Policy File, and at each inmate library", [], (.fact "maintain a copy of 103 CMR 430.00 within his or her Central Policy File, and at each inmate library"), .review, 15783⟩
]
def art865 : Article := ⟨865,"103 CMR 430.04",art865p0⟩

-- 103 CMR 430.05 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art866p0 : Array Rule := #[
  -- Aggravated Assault. An assault where aggravating factors exist including, but not limited to: use of a weapon;
  ⟨.definition, "Aggravated Assault", (.fact "where aggravating factors exist including, but not limited to: use of a weapon"), .no, "An assault", [], (.fact "An assault"), .review, 15784⟩,
  -- biting; use of a shod foot; multiple participants involved in the assault;
  ⟨.statement, "", .yes, .no, "biting; use of a shod foot; multiple participants involved in the assault;", [], (.fact "biting; use of a shod foot; multiple participants involved in the assault;"), .nonoperative, 15785⟩,
  -- seriousness of bodily injury; or, any other factors that manifest extreme indifference to life.
  ⟨.statement, "", .yes, .no, "seriousness of bodily injury; or, any other factors that manifest extreme indifference to life.", [], (.fact "seriousness of bodily injury; or, any other factors that manifest extreme indifference to life."), .nonoperative, 15786⟩,
  -- Automatic Discovery. Evidence which the Disciplinary Officer shall provide to the inmate automatically, and without request by the inmate, prior to the disciplinary hearing.
  ⟨.duty, "Automatic Discovery. Evidence", (.fact "which the Disciplinary Officer"), .no, "provide to the inmate automatically, and without request by the inmate, prior to the disciplinary hearing", [], (.fact "provide to the inmate automatically, and without request by the inmate, prior to the disciplinary hearing"), .review, 15787⟩,
  -- Business Day. Monday through Friday, excluding holidays.
  ⟨.statement, "", .yes, .no, "Business Day. Monday through Friday, excluding holidays.", [], (.fact "Business Day. Monday through Friday, excluding holidays."), .nonoperative, 15788⟩,
  -- Central Inmate Disciplinary Unit (CIDU).
  ⟨.statement, "", .yes, .no, "Central Inmate Disciplinary Unit (CIDU).", [], (.fact "Central Inmate Disciplinary Unit (CIDU)."), .nonoperative, 15789⟩,
  -- The centralized unit responsible for the oversight, implementation and auditing of all inmate disciplinary functions within the Department.
  ⟨.statement, "", .yes, .no, "The centralized unit responsible for the oversight, implementation and auditing of all inmate disciplinary functions within the Department.", [], (.fact "The centralized unit responsible for the oversight, implementation and auditing of all inmate disciplinary functions within the Department."), .nonoperative, 15790⟩,
  -- Commissioner. The Commissioner of Correction.
  ⟨.definition, "Commissioner", .yes, .no, "The Commissioner of Correction", [], (.fact "The Commissioner of Correction"), .review, 15791⟩,
  -- Department Disciplinary Unit (DDU).
  ⟨.statement, "", .yes, .no, "Department Disciplinary Unit (DDU).", [], (.fact "Department Disciplinary Unit (DDU)."), .nonoperative, 15792⟩,
  -- A restricted area or areas designated by the Commissioner to which an inmate has received a sanction recommended by a Special Hearing Officer.
  ⟨.statement, "", .yes, .no, "A restricted area or areas designated by the Commissioner to which an inmate has received a sanction recommended by a Special Hearing Officer.", [], (.fact "A restricted area or areas designated by the Commissioner to which an inmate has received a sanction recommended by a Special Hearing Officer."), .nonoperative, 15793⟩,
  -- Deputy Commissioner of the Prison Division (Deputy Commissioner).
  ⟨.statement, "", .yes, .no, "Deputy Commissioner of the Prison Division (Deputy Commissioner).", [], (.fact "Deputy Commissioner of the Prison Division (Deputy Commissioner)."), .nonoperative, 15794⟩,
  -- The executive staff person who reports to the Commissioner, and whose duties include, but are not limited to, the management of: Assistant Deputy Commissioner(s) of the Prison Division, the Central Inmate Disciplinary Unit, and the Office of Communication and Administrative Resolution.
  ⟨.inclusion, "The executive staff person", (.fact "who reports to the Commissioner, and whose duties"), .no, "but are not limited to, the management of: Assistant Deputy Commissioner(s) of the Prison Division, the Central Inmate Disciplinary Unit, and the Office of Communication and Administrative Resolution", [], (.fact "but are not limited to, the management of: Assistant Deputy Commissioner(s) of the Prison Division, the Central Inmate Disciplinary Unit, and the Office of Communication and Administrative Resolution"), .review, 15795⟩,
  -- Director of Inmate Discipline (Director or Director of Discipline).
  ⟨.statement, "", .yes, .no, "Director of Inmate Discipline (Director or Director of Discipline).", [], (.fact "Director of Inmate Discipline (Director or Director of Discipline)."), .nonoperative, 15796⟩,
  -- The administrative manager appointed by the Commissioner to oversee all inmate disciplinary functions within the Department, excluding Placement Reviews and conditions of confinement in the DDU.
  ⟨.statement, "", .yes, .no, "The administrative manager appointed by the Commissioner to oversee all inmate disciplinary functions within the Department, excluding Placement Reviews and conditions of confinement in the DDU.", [], (.fact "The administrative manager appointed by the Commissioner to oversee all inmate disciplinary functions within the Department, excluding Placement Reviews and conditions of confinement in the DDU."), .nonoperative, 15797⟩,
  -- Disciplinary Detention. The Restrictive Housing of an inmate who has been found guilty of a serious violation of 103 CMR 430.00.
  ⟨.definition, "Disciplinary Detention", .yes, .no, "The Restrictive Housing of an inmate who has been found guilty of a serious violation of 103 CMR 430.00", [], (.fact "The Restrictive Housing of an inmate who has been found guilty of a serious violation of 103 CMR 430.00"), .review, 15798⟩,
  -- Such sanction shall not exceed 15 days for one offense and no more than 30 days for all violations arising out of the same or substantially connected incident(s), unless specifically authorized by the Commissioner.
  ⟨.ban, "Such sanction", .yes, (.fact "unless specifically authorized by the Commissioner"), "exceed 15 days for one offense and no more than 30 days for all violations arising out of the same or substantially connected incident(s)", [⟨"shall not exceed 15 days",.le,15,1,"day"⟩, ⟨"no more than 30 days",.le,30,1,"day"⟩], (.fact "exceed 15 days for one offense and no more than 30 days for all violations arising out of the same or substantially connected incident(s)"), .review, 15799⟩,
  -- Disciplinary detention does not refer to inmates sanctioned to a DDU.
  ⟨.statement, "", .yes, .no, "Disciplinary detention does not refer to inmates sanctioned to a DDU.", [], (.fact "Disciplinary detention does not refer to inmates sanctioned to a DDU."), .nonoperative, 15800⟩,
  -- Disciplinary Restrictive Housing. A placement of an inmate in Restrictive Housing in a state correctional facility for disciplinary purposes to serve a Disciplinary Detention or DDU sanction after a finding has been made that the inmate has committed a breach of discipline.
  ⟨.definition, "Disciplinary Restrictive Housing", .yes, .no, "A placement of an inmate in Restrictive Housing in a state correctional facility for disciplinary purposes to serve a Disciplinary Detention or DDU sanction after a finding has been made that the inmate has committed a breach of discipline", [], (.fact "A placement of an inmate in Restrictive Housing in a state correctional facility for disciplinary purposes to serve a Disciplinary Detention or DDU sanction after a finding has been made that the inmate has committed a breach of discipline"), .review, 15801⟩,
  -- Disciplinary Officer. An officer of supervisory rank or function appointed by the Director in minimum and pre-release security level institutions, or the Superintendent, in consultation with the Director, in medium and maximum security level institutions.
  ⟨.definition, "Disciplinary Officer", .yes, .no, "An officer of supervisory rank or function appointed by the Director in minimum and pre-release security level institutions, or the Superintendent, in consultation with the Director, in medium and maximum security level institutions", [], (.fact "An officer of supervisory rank or function appointed by the Director in minimum and pre-release security level institutions, or the Superintendent, in consultation with the Director, in medium and maximum security level institutions"), .review, 15802⟩,
  -- Disciplinary Officers shall oversee disciplinary processing functions at the institutional level and shall directly report to their appointing authority;
  ⟨.duty, "Disciplinary Officers", .yes, .no, "oversee disciplinary processing functions at the institutional level and shall directly report to their appointing authority", [], (.both (.fact "oversee disciplinary processing functions at the institutional level") (.fact "directly report to their appointing authority")), .review, 15803⟩,
  -- i.e., the Director or Superintendent.
  ⟨.statement, "", .yes, .no, "i.e., the Director or Superintendent.", [], (.fact "i.e., the Director or Superintendent."), .nonoperative, 15804⟩,
  -- Exculpatory Evidence. Evidence that is potentially helpful to the inmate in either proving innocence or in establishing lesser responsibility for the offense(s) as charged.
  ⟨.statement, "", .yes, .no, "Exculpatory Evidence. Evidence that is potentially helpful to the inmate in either proving innocence or in establishing lesser responsibility for the offense(s) as charged.", [], (.fact "Exculpatory Evidence. Evidence that is potentially helpful to the inmate in either proving innocence or in establishing lesser responsibility for the offense(s) as charged."), .nonoperative, 15805⟩,
  -- Exigent Circumstances. Circumstances that create an unacceptable risk to the safety of any person.
  ⟨.statement, "", .yes, .no, "Exigent Circumstances. Circumstances that create an unacceptable risk to the safety of any person.", [], (.fact "Exigent Circumstances. Circumstances that create an unacceptable risk to the safety of any person."), .nonoperative, 15806⟩,
  -- Hearing Officer. An officer of supervisory rank who is appointed by and reports to the Director to conduct disciplinary hearings.
  ⟨.definition, "Hearing Officer", .yes, .no, "An officer of supervisory rank who is appointed by and reports to the Director to conduct disciplinary hearings", [], (.fact "An officer of supervisory rank who is appointed by and reports to the Director to conduct disciplinary hearings"), .review, 15807⟩
]
def art866p1 : Array Rule := #[
  -- Inmate Management System (IMS). The Department's automated information system that provides processing, storage and retrieval of inmate-related information needed by Department personnel and other authorized users within the criminal justice system.
  ⟨.definition, "Inmate Management System (IMS)", .yes, .no, "The Department's automated information system that provides processing, storage and retrieval of inmate-related information needed by Department personnel and other authorized users within the criminal justice system", [], (.fact "The Department's automated information system that provides processing, storage and retrieval of inmate-related information needed by Department personnel and other authorized users within the criminal justice system"), .review, 15808⟩,
  -- Intimate Act. An act that suggests overly familiar behavior, e.g., kissing, caressing or other related acts, excluding acts that are defined as sexual abuse in 103 DOC 519.00: Sexual Harassment/Abuse Response and Prevention Policy (SHARPP).
  ⟨.definition, "Intimate Act. An act", (.fact "that suggests overly familiar behavior, e.g., kissing, caressing or other related acts, excluding acts that"), .no, "sexual abuse in 103 DOC 519.00: Sexual Harassment/Abuse Response and Prevention Policy (SHARPP)", [], (.fact "sexual abuse in 103 DOC 519.00: Sexual Harassment/Abuse Response and Prevention Policy (SHARPP)"), .review, 15809⟩,
  -- Offer of Proof. A brief description of expected testimony or evidence.
  ⟨.definition, "Offer of Proof", .yes, .no, "A brief description of expected testimony or evidence", [], (.fact "A brief description of expected testimony or evidence"), .review, 15810⟩,
  -- Placement Review. A multidisciplinary examination to determine whether Restrictive Housing continues to be necessary to reasonably manage risks of harm, notwithstanding any previous finding of a disciplinary breach, exigent circumstances, or other circumstances supporting a placement in Restrictive Housing.
  ⟨.definition, "Placement Review", (.fact "notwithstanding any previous finding of a disciplinary breach, exigent circumstances, or other circumstances supporting a placement in Restrictive Housing"), .no, "A multidisciplinary examination to determine whether Restrictive Housing continues to be necessary to reasonably manage risks of harm", [], (.fact "A multidisciplinary examination to determine whether Restrictive Housing continues to be necessary to reasonably manage risks of harm"), .review, 15811⟩,
  -- Placement Review Committee. A multidisciplinary group which shall include, but may not be limited to:
  ⟨.inclusion, "Placement Review Committee. A multidisciplinary group", (.fact "which"), .no, "but may not be limited to", [], (.fact "but may not be limited to"), .review, 15812⟩,
  -- (a) member of the security staff; (b) member of the programming staff;
  ⟨.statement, "", .yes, .no, "(a) member of the security staff; (b) member of the programming staff;", [], (.fact "(a) member of the security staff; (b) member of the programming staff;"), .nonoperative, 15813⟩,
  -- and (c) one member of the mental health staff.
  ⟨.statement, "", .yes, .no, "and (c) one member of the mental health staff.", [], (.fact "and (c) one member of the mental health staff."), .nonoperative, 15814⟩,
  -- This Committee may include the Superintendent, Deputy Superintendents, Director of Security, Director of Classification, Restrictive Housing Unit Captain, or their respective designees, and such other staff as deemed necessary to determine whether Restrictive Housing continues to be necessary to reasonably manage risks of harm, notwithstanding any previous finding of a disciplinary breach, exigent circumstances or other circumstances supporting a placement in Restrictive Housing.
  ⟨.permission, "This Committee", (.fact "notwithstanding any previous finding of a disciplinary breach, exigent circumstances or other circumstances supporting a placement in Restrictive Housing"), .no, "include the Superintendent, Deputy Superintendents, Director of Security, Director of Classification, Restrictive Housing Unit Captain, or their respective designees, and such other staff as deemed necessary to determine whether Restrictive Housing continues to be necessary to reasonably manage risks of harm", [], (.fact "include the Superintendent, Deputy Superintendents, Director of Security, Director of Classification, Restrictive Housing Unit Captain, or their respective designees, and such other staff as deemed necessary to determine whether Restrictive Housing continues to be necessary to reasonably manage risks of harm"), .review, 15815⟩,
  -- Preponderance of Evidence. A belief, formed after weighing the evidence, that the proponent's contention is more likely true than not true.
  ⟨.definition, "Preponderance of Evidence", .yes, .no, "A belief, formed after weighing the evidence, that the proponent's contention is more likely true than not true", [], (.fact "A belief, formed after weighing the evidence, that the proponent's contention is more likely true than not true"), .review, 15816⟩,
  -- Proponent. The staff member seeking a guilty finding against an inmate, or supporting a disciplinary report against an inmate.
  ⟨.definition, "Proponent", .yes, .no, "The staff member seeking a guilty finding against an inmate, or supporting a disciplinary report against an inmate", [], (.fact "The staff member seeking a guilty finding against an inmate, or supporting a disciplinary report against an inmate"), .review, 15817⟩,
  -- Qualified Mental Health Professionals.
  ⟨.statement, "", .yes, .no, "Qualified Mental Health Professionals.", [], (.fact "Qualified Mental Health Professionals."), .nonoperative, 15818⟩,
  -- Treatment providers who are psychiatrists, psychologists, psychiatric social workers, psychiatric nurses, and others who by virtue of their education, credentials and experience are permitted by law to evaluate and care for the mental health needs of patients.
  ⟨.statement, "", .yes, .no, "Treatment providers who are psychiatrists, psychologists, psychiatric social workers, psychiatric nurses, and others who by virtue of their education, credentials and experience are permitted by law to evaluate and care for the mental health needs of patients.", [], (.fact "Treatment providers who are psychiatrists, psychologists, psychiatric social workers, psychiatric nurses, and others who by virtue of their education, credentials and experience are permitted by law to evaluate and care for the mental health needs of patients."), .nonoperative, 15819⟩,
  -- Restrictive Housing. A placement that requires an inmate to be confined to a cell for at least 22 hours per day for the safe and secure operation of the facility.
  ⟨.definition, "Restrictive Housing", .yes, .no, "A placement that requires an inmate to be confined to a cell for at least 22 hours per day for the safe and secure operation of the facility", [⟨"at least 22 hours",.ge,22,1,"hour"⟩], (.fact "A placement that requires an inmate to be confined to a cell for at least 22 hours per day for the safe and secure operation of the facility"), .review, 15820⟩,
  -- For purposes of 103 CMR 430.00, Restrictive Housing shall not include the following: any placement ordered by a medical or mental health provider, including but not limited to, the placement of an inmate in a Health Services Unit;
  ⟨.ban, "For purposes of 103 CMR 430.00, Restrictive Housing", .yes, .no, "include the following: any placement ordered by a medical or mental health provider, including but not limited to, the placement of an inmate in a Health Services Unit", [], (.fact "include the following: any placement ordered by a medical or mental health provider, including but not limited to, the placement of an inmate in a Health Services Unit"), .review, 15821⟩,
  -- the placement of an inmate in a hospital;
  ⟨.statement, "", .yes, .no, "the placement of an inmate in a hospital;", [], (.fact "the placement of an inmate in a hospital;"), .nonoperative, 15822⟩,
  -- the placement of an inmate in a medical setting where treatment is being provided;
  ⟨.statement, "", .yes, .no, "the placement of an inmate in a medical setting where treatment is being provided;", [], (.fact "the placement of an inmate in a medical setting where treatment is being provided;"), .nonoperative, 15823⟩,
  -- or the placement of an inmate on a mental health watch.
  ⟨.statement, "", .yes, .no, "or the placement of an inmate on a mental health watch.", [], (.fact "or the placement of an inmate on a mental health watch."), .nonoperative, 15824⟩,
  -- Secure Adjustment Unit. A highly structured unit that is not Restrictive Housing and that provides access to cognitive behavioral treatment, education, programs, structured recreation, leisure time activities and mental health services for those inmates diverted from or released from Restrictive Housing.
  ⟨.definition, "Secure Adjustment Unit", .yes, .no, "A highly structured unit that is not Restrictive Housing and that provides access to cognitive behavioral treatment, education, programs, structured recreation, leisure time activities and mental health services for those inmates diverted from or released from Restrictive Housing", [], (.fact "A highly structured unit that is not Restrictive Housing and that provides access to cognitive behavioral treatment, education, programs, structured recreation, leisure time activities and mental health services for those inmates diverted from or released from Restrictive Housing"), .review, 15825⟩,
  -- Secure Treatment Unit. A maximum security residential treatment program that is not Restrictive Housing and that is designed to provide an alternative to Restrictive Housing for inmates diagnosed with serious mental illness in accordance with clinical standards adopted by the Department of Correction.
  ⟨.definition, "Secure Treatment Unit", .yes, .no, "A maximum security residential treatment program that is not Restrictive Housing and that is designed to provide an alternative to Restrictive Housing for inmates diagnosed with serious mental illness in accordance with clinical standards adopted by the Department of Correction", [], (.fact "A maximum security residential treatment program that is not Restrictive Housing and that is designed to provide an alternative to Restrictive Housing for inmates diagnosed with serious mental illness in accordance with clinical standards adopted by the Department of Correction"), .review, 15826⟩,
  -- Secure Treatment Units consist of the Secure Treatment Program and the Behavioral Management Unit.
  ⟨.statement, "", .yes, .no, "Secure Treatment Units consist of the Secure Treatment Program and the Behavioral Management Unit.", [], (.fact "Secure Treatment Units consist of the Secure Treatment Program and the Behavioral Management Unit."), .nonoperative, 15827⟩,
  -- Serious Mental Illness (SMI). A current or recent diagnosis by a qualified mental health th professional of one or more of the following disorders described in the 5 edition of the Diagnostic and Statistical Manual of Mental Disorders:
  ⟨.definition, "Serious Mental Illness (SMI)", .yes, .no, "A current or recent diagnosis by a qualified mental health th professional of one or more of the following disorders described in the 5 edition of the Diagnostic and Statistical Manual of Mental Disorders", [], (.fact "A current or recent diagnosis by a qualified mental health th professional of one or more of the following disorders described in the 5 edition of the Diagnostic and Statistical Manual of Mental Disorders"), .review, 15828⟩,
  -- (a) schizophrenia and other psychotic disorders;
  ⟨.statement, "", .yes, .no, "(a) schizophrenia and other psychotic disorders;", [], (.fact "(a) schizophrenia and other psychotic disorders;"), .nonoperative, 15829⟩,
  -- (b) major depressive disorders; (c) all types of bipolar disorders;
  ⟨.statement, "", .yes, .no, "(b) major depressive disorders; (c) all types of bipolar disorders;", [], (.fact "(b) major depressive disorders; (c) all types of bipolar disorders;"), .nonoperative, 15830⟩,
  -- (d) a neurodevelopmental disorder, dementia or other cognitive disorder;
  ⟨.statement, "", .yes, .no, "(d) a neurodevelopmental disorder, dementia or other cognitive disorder;", [], (.fact "(d) a neurodevelopmental disorder, dementia or other cognitive disorder;"), .nonoperative, 15831⟩
]
def art866p2 : Array Rule := #[
  -- (e) any disorder commonly characterized by breaks with reality or perceptions of reality;
  ⟨.statement, "", .yes, .no, "(e) any disorder commonly characterized by breaks with reality or perceptions of reality;", [], (.fact "(e) any disorder commonly characterized by breaks with reality or perceptions of reality;"), .nonoperative, 15832⟩,
  -- (f) all types of anxiety disorders;
  ⟨.statement, "", .yes, .no, "(f) all types of anxiety disorders;", [], (.fact "(f) all types of anxiety disorders;"), .nonoperative, 15833⟩,
  -- (g) trauma and stressor related disorders;
  ⟨.statement, "", .yes, .no, "(g) trauma and stressor related disorders;", [], (.fact "(g) trauma and stressor related disorders;"), .nonoperative, 15834⟩,
  -- (h) severe personality disorders; or
  ⟨.statement, "", .yes, .no, "(h) severe personality disorders; or", [], (.fact "(h) severe personality disorders; or"), .nonoperative, 15835⟩,
  -- (i) a finding by a qualified mental health professional that the inmate is at serious risk of substantially deteriorating mentally or emotionally while confined in Restrictive Housing, or already has so deteriorated while confined in Restrictive Housing, such that diversion or removal is deemed to be clinically appropriate by a qualified mental health professional.
  ⟨.construction, "a finding by a qualified mental health professional", (.fact "that the inmate is at serious risk of substantially deteriorating mentally or emotionally while confined in Restrictive Housing, or already has so deteriorated while confined in Restrictive Housing, such that diversion or removal"), .no, "to be clinically appropriate by a qualified mental health professional", [], (.fact "to be clinically appropriate by a qualified mental health professional"), .review, 15836⟩,
  -- Special Disciplinary Officer. A person appointed by the Commissioner, Superintendent or the Director to oversee any disciplinary matter or class of disciplinary matters, or an officer of supervisory rank or function appointed by the Director to oversee disciplinary processing functions for matters approved for a DDU disciplinary hearing.
  ⟨.definition, "Special Disciplinary Officer", .yes, .no, "A person appointed by the Commissioner, Superintendent or the Director to oversee any disciplinary matter or class of disciplinary matters, or an officer of supervisory rank or function appointed by the Director to oversee disciplinary processing functions for matters approved for a DDU disciplinary hearing", [], (.fact "A person appointed by the Commissioner, Superintendent or the Director to oversee any disciplinary matter or class of disciplinary matters, or an officer of supervisory rank or function appointed by the Director to oversee disciplinary processing functions for matters approved for a DDU disciplinary hearing"), .review, 15837⟩,
  -- The Special Disciplinary Officer shall report directly to the appointing authority unless otherwise directed by the Commissioner.
  ⟨.duty, "The Special Disciplinary Officer", .yes, (.fact "unless otherwise directed by the Commissioner"), "report directly to the appointing authority", [], (.fact "report directly to the appointing authority"), .draft, 15838⟩,
  -- Special Hearing Officer. A Hearing Officer appointed by the Commissioner to conduct DDU disciplinary hearings who shall report directly to the Director.
  ⟨.duty, "Special Hearing Officer. A Hearing Officer appointed by the Commissioner to conduct DDU disciplinary hearings", (.fact "who"), .no, "report directly to the Director", [], (.fact "report directly to the Director"), .review, 15839⟩,
  -- Stalking. The willful and malicious engagement in a knowing pattern of conduct or series of acts over a period of time directed at a specific person which seriously alarms that person and would cause a reasonable person to suffer substantial emotional distress.
  ⟨.definition, "Stalking", .yes, .no, "The willful and malicious engagement in a knowing pattern of conduct or series of acts over a period of time directed at a specific person which seriously alarms that person and would cause a reasonable person to suffer substantial emotional distress", [], (.fact "The willful and malicious engagement in a knowing pattern of conduct or series of acts over a period of time directed at a specific person which seriously alarms that person and would cause a reasonable person to suffer substantial emotional distress"), .review, 15840⟩,
  -- Superintendent. The chief administrative officer of a state correctional institution.
  ⟨.definition, "Superintendent", .yes, .no, "The chief administrative officer of a state correctional institution", [], (.fact "The chief administrative officer of a state correctional institution"), .review, 15841⟩
]
def art866 : Article := ⟨866,"103 CMR 430.05",(art866p0 ++ (art866p1 ++ art866p2))⟩

-- 103 CMR 430.06 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art867p0 : Array Rule := #[
  -- Disciplinary reports solely for self-injurious behavior are prohibited.
  ⟨.ban, "Disciplinary reports solely for self-injurious behavior", .yes, .no, "Disciplinary reports solely for self-injurious behavior are prohibited.", [], (.fact "Disciplinary reports solely for self-injurious behavior are prohibited."), .review, 15842⟩,
  -- Disciplinary reports for behavior directly and wholly related to self-injurious behavior, such as destruction of state property, are also prohibited.
  ⟨.statement, "", .yes, .no, "Disciplinary reports for behavior directly and wholly related to self-injurious behavior, such as destruction of state property, are also prohibited.", [], (.fact "Disciplinary reports for behavior directly and wholly related to self-injurious behavior, such as destruction of state property, are also prohibited."), .nonoperative, 15843⟩,
  -- Likewise, disciplinary reports for reporting to the Department or contract staff feelings or intentions of self-injury or suicide are prohibited.
  ⟨.ban, "Likewise, disciplinary reports for reporting to the Department or contract staff feelings or intentions of self-injury or suicide", .yes, .no, "Likewise, disciplinary reports for reporting to the Department or contract staff feelings or intentions of self-injury or suicide are prohibited.", [], (.fact "Likewise, disciplinary reports for reporting to the Department or contract staff feelings or intentions of self-injury or suicide are prohibited."), .review, 15844⟩,
  -- Whenever a staff person becomes aware of an inmate's self-injurious behavior, the staff person shall prepare an incident report and communicate the matter to the appropriate mental health staff in accordance with 103 DOC 650: Mental Health.
  ⟨.duty, "the staff person", (.fact "Whenever a staff person becomes aware of an inmate's self-injurious behavior"), .no, "prepare an incident report and communicate the matter to the appropriate mental health staff in accordance with 103 DOC 650: Mental Health", [], (.fact "prepare an incident report and communicate the matter to the appropriate mental health staff in accordance with 103 DOC 650: Mental Health"), .review, 15845⟩
]
def art867 : Article := ⟨867,"103 CMR 430.06",art867p0⟩

-- 103 CMR 430.07 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art868p0 : Array Rule := #[
  -- (1) The Superintendent at each maximum and medium institution, in consultation with the Director, shall appoint a Disciplinary Officer who is of supervisory rank or function, who shall perform the functions of that office, as set forth in 103 CMR 430.00.
  ⟨.duty, "The Superintendent at each maximum and medium institution, in consultation with the Director", .yes, .no, "appoint a Disciplinary Officer who is of supervisory rank or function, who shall perform the functions of that office, as set forth in 103 CMR 430.00", [], (.fact "appoint a Disciplinary Officer who is of supervisory rank or function, who shall perform the functions of that office, as set forth in 103 CMR 430.00"), .review, 15846⟩,
  -- The Director shall appoint a Disciplinary Officer(s) who is of supervisory rank or function who shall perform the disciplinary office functions at minimum and pre-release institutions, as set forth in 103 CMR 430.00.
  ⟨.duty, "The Director", .yes, .no, "appoint a Disciplinary Officer(s) who is of supervisory rank or function who shall perform the disciplinary office functions at minimum and pre-release institutions, as set forth in 103 CMR 430.00", [], (.fact "appoint a Disciplinary Officer(s) who is of supervisory rank or function who shall perform the disciplinary office functions at minimum and pre-release institutions, as set forth in 103 CMR 430.00"), .review, 15847⟩,
  -- The Superintendent or Director may appoint an Assistant Disciplinary Officer(s) who is of equal or lesser rank to the Disciplinary Officer for the purpose of performing the functions of that office as set forth in 103 CMR 430.00.
  ⟨.permission, "The Superintendent or Director", .yes, .no, "appoint an Assistant Disciplinary Officer(s) who is of equal or lesser rank to the Disciplinary Officer for the purpose of performing the functions of that office as set forth in 103 CMR 430.00", [], (.fact "appoint an Assistant Disciplinary Officer(s) who is of equal or lesser rank to the Disciplinary Officer for the purpose of performing the functions of that office as set forth in 103 CMR 430.00"), .review, 15848⟩,
  -- The Superintendent or Director may appoint a Disciplinary Officer(s) and Assistant Disciplinary Officer(s) for a definite or indefinite term.
  ⟨.permission, "The Superintendent or Director", .yes, .no, "appoint a Disciplinary Officer(s) and Assistant Disciplinary Officer(s) for a definite or indefinite term", [], (.fact "appoint a Disciplinary Officer(s) and Assistant Disciplinary Officer(s) for a definite or indefinite term"), .review, 15849⟩,
  -- The Commissioner or Superintendent may appoint a Special Disciplinary Officer for any disciplinary matter or class of disciplinary matters.
  ⟨.permission, "The Commissioner or Superintendent", .yes, .no, "appoint a Special Disciplinary Officer for any disciplinary matter or class of disciplinary matters", [], (.fact "appoint a Special Disciplinary Officer for any disciplinary matter or class of disciplinary matters"), .review, 15850⟩,
  -- The Director may appoint a Disciplinary Officer(s) of supervisory rank or function for the purpose of performing the functions of a Disciplinary Officer, as set forth in 103 CMR 430.00, for disciplinary matters which may result in the inmate receiving a sanction to a DDU.
  ⟨.permission, "The Director", .yes, .no, "appoint a Disciplinary Officer(s) of supervisory rank or function for the purpose of performing the functions of a Disciplinary Officer, as set forth in 103 CMR 430.00, for disciplinary matters which may result in the inmate receiving a sanction to a DDU", [], (.fact "appoint a Disciplinary Officer(s) of supervisory rank or function for the purpose of performing the functions of a Disciplinary Officer, as set forth in 103 CMR 430.00, for disciplinary matters which may result in the inmate receiving a sanction to a DDU"), .review, 15851⟩,
  -- (2) The Director shall appoint a Hearing Officer or officers to conduct disciplinary hearings as set forth in 103 CMR 430.00.
  ⟨.duty, "The Director", .yes, .no, "appoint a Hearing Officer or officers to conduct disciplinary hearings as set forth in 103 CMR 430.00", [], (.fact "appoint a Hearing Officer or officers to conduct disciplinary hearings as set forth in 103 CMR 430.00"), .review, 15852⟩,
  -- The Director may appoint a Hearing Officer or officers for a definite or indefinite term and may, in addition, appoint a new Hearing Officer to hear and determine any disciplinary matter or class of disciplinary matters.
  ⟨.permission, "The Director", .yes, .no, "appoint a Hearing Officer or officers for a definite or indefinite term and may, in addition, appoint a new Hearing Officer to hear and determine any disciplinary matter or class of disciplinary matters", [], (.fact "appoint a Hearing Officer or officers for a definite or indefinite term and may, in addition, appoint a new Hearing Officer to hear and determine any disciplinary matter or class of disciplinary matters"), .review, 15853⟩,
  -- (3) The Commissioner may appoint a Special Hearing Officer or officers to handle a particular matter or class of matters.
  ⟨.permission, "The Commissioner", .yes, .no, "appoint a Special Hearing Officer or officers to handle a particular matter or class of matters", [], (.fact "appoint a Special Hearing Officer or officers to handle a particular matter or class of matters"), .review, 15854⟩
]
def art868 : Article := ⟨868,"103 CMR 430.07",art868p0⟩

-- 103 CMR 430.08 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art869p0 : Array Rule := #[
  -- In cases where the Disciplinary Officer, in consultation with the Superintendent, determines that a sanction to a DDU may be warranted, the Disciplinary Officer shall forward a copy of the disciplinary report and a summary of available information to the Director.
  ⟨.permission, "In cases in consultation with the Superintendent, determines", (.both (.fact "where the Disciplinary Officer") (.fact "that a sanction to a DDU")), .no, "be warranted, the Disciplinary Officer shall forward a copy of the disciplinary report and a summary of available information to the Director", [], (.fact "be warranted, the Disciplinary Officer shall forward a copy of the disciplinary report and a summary of available information to the Director"), .review, 15855⟩,
  -- The Director shall make the final determination whether a DDU hearing shall be held.
  ⟨.duty, "The Director", .yes, .no, "make the final determination whether a DDU hearing shall be held", [], (.fact "make the final determination whether a DDU hearing shall be held"), .review, 15856⟩
]
def art869 : Article := ⟨869,"103 CMR 430.08",art869p0⟩

-- 103 CMR 430.09 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art870p0 : Array Rule := #[
  -- (1) Informal Handling of Lesser Offenses.
  ⟨.statement, "", .yes, .no, "(1) Informal Handling of Lesser Offenses.", [], (.fact "(1) Informal Handling of Lesser Offenses."), .nonoperative, 15857⟩,
  -- The informal handling of lesser offenses in accordance with existing practices is not precluded or discouraged by 103 CMR 430.00.
  ⟨.statement, "", .yes, .no, "The informal handling of lesser offenses in accordance with existing practices is not precluded or discouraged by 103 CMR 430.00.", [], (.fact "The informal handling of lesser offenses in accordance with existing practices is not precluded or discouraged by 103 CMR 430.00."), .nonoperative, 15858⟩,
  -- Where an employee reasonably believes that formal disciplinary action is not necessary, the employee may, with the approval and review of the employee's supervisor, within 24 hours issue a written warning or take other appropriate action and handle the matter informally.
  ⟨.permission, "the employee", (.fact "Where an employee reasonably believes that formal disciplinary action is not necessary"), .no, "with the approval and review of the employee's supervisor, within 24 hours issue a written warning or take other appropriate action and handle the matter informally", [⟨"within 24 hours",.le,24,1,"hour"⟩], (.fact "with the approval and review of the employee's supervisor, within 24 hours issue a written warning or take other appropriate action and handle the matter informally"), .review, 15859⟩,
  -- When informal sanctions are imposed the inmate shall be notified through an Informal Sanction Form.
  ⟨.duty, "", (.fact "When informal sanctions are imposed the inmate"), .no, "be notified through an Informal Sanction Form", [], (.fact "be notified through an Informal Sanction Form"), .review, 15860⟩,
  -- Additionally, each institution shall record this information into the unit/IMS Informal Sanction Screen within 24 hours to monitor and track informal sanctions being issued within the institution.
  ⟨.duty, "Additionally, each institution", .yes, .no, "record this information into the unit/IMS Informal Sanction Screen within 24 hours to monitor and track informal sanctions being issued within the institution", [⟨"within 24 hours",.le,24,1,"hour"⟩], (.fact "record this information into the unit/IMS Informal Sanction Screen within 24 hours to monitor and track informal sanctions being issued within the institution"), .review, 15861⟩,
  -- Inmates may challenge the informal handling of a disciplinary matter and request that the matter be handled formally, and that a disciplinary report be written.
  ⟨.permission, "Inmates", .yes, .no, "challenge the informal handling of a disciplinary matter and request that the matter be handled formally, and that a disciplinary report be written", [], (.fact "challenge the informal handling of a disciplinary matter and request that the matter be handled formally, and that a disciplinary report be written"), .review, 15862⟩,
  -- If an inmate refuses to sign the Informal Sanction Form, which refusal acts as the inmate's exercise of a challenge to informal handling, the employee may proceed as provided in 103 CMR 430.09(2).
  ⟨.permission, "which refusal acts as the inmate's exercise of a challenge to informal handling, the employee", (.fact "If an inmate refuses to sign the Informal Sanction Form"), .no, "proceed as provided in 103 CMR 430.09(2)", [], (.fact "proceed as provided in 103 CMR 430.09(2)"), .review, 15863⟩,
  -- Informal Sanctions are limited to one of the following:
  ⟨.statement, "", .yes, .no, "Informal Sanctions are limited to one of the following:", [], (.fact "Informal Sanctions are limited to one of the following:"), .nonoperative, 15864⟩,
  -- (a) Written Warning; (b) One - five hours extra duty;
  ⟨.statement, "", .yes, .no, "(a) Written Warning; (b) One - five hours extra duty;", [], (.fact "(a) Written Warning; (b) One - five hours extra duty;"), .nonoperative, 15865⟩,
  -- to be assigned as needed by the Unit Officer;
  ⟨.statement, "", .yes, .no, "to be assigned as needed by the Unit Officer;", [], (.fact "to be assigned as needed by the Unit Officer;"), .nonoperative, 15866⟩,
  -- (c) One - three days restriction in one's room or unit, to begin within 24 hours of the incident.
  ⟨.statement, "", .yes, .no, "(c) One - three days restriction in one's room or unit, to begin within 24 hours of the incident.", [], (.fact "(c) One - three days restriction in one's room or unit, to begin within 24 hours of the incident."), .nonoperative, 15867⟩,
  -- Inmates on this type of restriction may leave the room or unit to appear at scheduled appointments, programs or meals;
  ⟨.permission, "Inmates on this type of restriction", .yes, .no, "leave the room or unit to appear at scheduled appointments, programs or meals", [], (.fact "leave the room or unit to appear at scheduled appointments, programs or meals"), .review, 15868⟩,
  -- or (d) One - three days loss of a specified leisure activity;
  ⟨.statement, "", .yes, .no, "or (d) One - three days loss of a specified leisure activity;", [], (.fact "or (d) One - three days loss of a specified leisure activity;"), .nonoperative, 15869⟩,
  -- to begin within 24 hours of the incident.
  ⟨.statement, "", .yes, .no, "to begin within 24 hours of the incident.", [], (.fact "to begin within 24 hours of the incident."), .nonoperative, 15870⟩,
  -- (2) Formal Handling of Disciplinary Offenses.
  ⟨.statement, "", .yes, .no, "(2) Formal Handling of Disciplinary Offenses.", [], (.fact "(2) Formal Handling of Disciplinary Offenses."), .nonoperative, 15871⟩,
  -- Where informal handling is not appropriate, an employee who has reason to believe that a disciplinary offense has been committed by an inmate shall write a disciplinary report and submit it to the employee's supervisor for review within 24 hours.
  ⟨.duty, "an employee", (.both (.fact "Where informal handling is not appropriate") (.fact "who has reason to believe that a disciplinary offense has been committed by an inmate")), .no, "write a disciplinary report and submit it to the employee's supervisor for review within 24 hours", [⟨"within 24 hours",.le,24,1,"hour"⟩], (.fact "write a disciplinary report and submit it to the employee's supervisor for review within 24 hours"), .review, 15872⟩,
  -- (a) Upon receipt of the disciplinary report, a supervisor shall further investigate the matter if deemed necessary, within 24 hours, and recommend one of the following: 1. the matter be handled informally in consultation with the reporting staff person;
  ⟨.duty, "a supervisor", (.both (.fact "Upon receipt of the disciplinary report") (.fact "if deemed necessary, within 24 hours, and recommend one of the following: 1. the matter be handled informally in consultation with the reporting staff person")), .no, "further investigate the matter", [⟨"within 24 hours",.le,24,1,"hour"⟩], (.fact "further investigate the matter"), .review, 15873⟩,
  -- 2. the matter be dismissed if further investigation, facts or mitigating circumstances change the facts as originally presented;
  ⟨.statement, "", .yes, .no, "2. the matter be dismissed if further investigation, facts or mitigating circumstances change the facts as originally presented;", [], (.fact "2. the matter be dismissed if further investigation, facts or mitigating circumstances change the facts as originally presented;"), .nonoperative, 15874⟩,
  -- 3. formal action be taken and forward the report to the Shift Commander.
  ⟨.statement, "", .yes, .no, "3. formal action be taken and forward the report to the Shift Commander.", [], (.fact "3. formal action be taken and forward the report to the Shift Commander."), .nonoperative, 15875⟩,
  -- (b) Upon receipt of the disciplinary report the Shift Commander shall, within 24 hours, recommend one of the following: 1. further investigation;
  ⟨.duty, "", (.fact "Upon receipt of the disciplinary report the Shift Commander"), .no, "within 24 hours, recommend one of the following: 1. further investigation", [⟨"within 24 hours",.le,24,1,"hour"⟩], (.fact "within 24 hours, recommend one of the following: 1. further investigation"), .review, 15876⟩,
  -- 2. the matter be handled informally in consultation with the reporting staff person's supervisor;
  ⟨.statement, "", .yes, .no, "2. the matter be handled informally in consultation with the reporting staff person's supervisor;", [], (.fact "2. the matter be handled informally in consultation with the reporting staff person's supervisor;"), .nonoperative, 15877⟩,
  -- 3. the matter be dismissed if further investigation, facts or mitigating circumstances change the facts as originally presented;
  ⟨.statement, "", .yes, .no, "3. the matter be dismissed if further investigation, facts or mitigating circumstances change the facts as originally presented;", [], (.fact "3. the matter be dismissed if further investigation, facts or mitigating circumstances change the facts as originally presented;"), .nonoperative, 15878⟩,
  -- 4. formal action be taken and forward the report to the Disciplinary Officer.
  ⟨.statement, "", .yes, .no, "4. formal action be taken and forward the report to the Disciplinary Officer.", [], (.fact "4. formal action be taken and forward the report to the Disciplinary Officer."), .nonoperative, 15879⟩,
  -- (3) At all levels of review, the disciplinary report shall be reviewed for accuracy, while ensuring adherence to applicable time frames.
  ⟨.duty, "At all levels of review, the disciplinary report", .yes, .no, "be reviewed for accuracy, while ensuring adherence to applicable time frames", [], (.fact "be reviewed for accuracy, while ensuring adherence to applicable time frames"), .review, 15880⟩
]
def art870p1 : Array Rule := #[
  -- (4) All disciplinary reports shall be reviewed as required by 103 DOC 650: Mental Health Policy.
  ⟨.duty, "All disciplinary reports", .yes, .no, "be reviewed as required by 103 DOC 650: Mental Health Policy", [], (.fact "be reviewed as required by 103 DOC 650: Mental Health Policy"), .review, 15881⟩
]
def art870 : Article := ⟨870,"103 CMR 430.09",(art870p0 ++ art870p1)⟩

-- 103 CMR 430.10 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art871p0 : Array Rule := #[
  -- Within two business days from receipt of the disciplinary report, the Disciplinary Officer shall review the disciplinary report, or make any further investigation the Disciplinary Officer deems necessary, including a review of informant information, if applicable, and do one of the following:
  ⟨.duty, "the Disciplinary Officer", (.both (.fact "Within two business days from receipt of the disciplinary report") (.fact "if applicable, and do one of the following")), .no, "review the disciplinary report, or make any further investigation the Disciplinary Officer deems necessary, including a review of informant information", [⟨"Within two business days",.le,2,1,"business day"⟩], (.either (.fact "review the disciplinary report,") (.fact "make any further investigation the Disciplinary Officer deems necessary, including a review of informant information")), .review, 15882⟩,
  -- (a) dismiss the disciplinary report;
  ⟨.statement, "", .yes, .no, "(a) dismiss the disciplinary report;", [], (.fact "(a) dismiss the disciplinary report;"), .nonoperative, 15883⟩,
  -- (b) reduce the disciplinary report to an incident report;
  ⟨.statement, "", .yes, .no, "(b) reduce the disciplinary report to an incident report;", [], (.fact "(b) reduce the disciplinary report to an incident report;"), .nonoperative, 15884⟩,
  -- (c) with the approval of the Superintendent, take no immediate action on the report pending the receipt of further information;
  ⟨.statement, "", .yes, .no, "(c) with the approval of the Superintendent, take no immediate action on the report pending the receipt of further information;", [], (.fact "(c) with the approval of the Superintendent, take no immediate action on the report pending the receipt of further information;"), .nonoperative, 15885⟩,
  -- or (d) proceed with formal disciplinary action and assign offenses as set forth in 103 CMR 430.24.
  ⟨.statement, "", .yes, .no, "or (d) proceed with formal disciplinary action and assign offenses as set forth in 103 CMR 430.24.", [], (.fact "or (d) proceed with formal disciplinary action and assign offenses as set forth in 103 CMR 430.24."), .nonoperative, 15886⟩
]
def art871 : Article := ⟨871,"103 CMR 430.10",art871p0⟩

-- 103 CMR 430.11 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art872p0 : Array Rule := #[
  -- Officer (1) Within two business days of the Disciplinary Officer or a designee assigning offenses to the disciplinary report, a copy of the disciplinary report, a notice of hearing, a request for representation/witness form and a request for evidence form, shall be served upon the inmate by the Disciplinary Officer or a designee.
  ⟨.duty, "Officer (1) Within two business days of the Disciplinary Officer or a designee assigning offenses to the disciplinary report, a copy of the disciplinary report, a notice of hearing, a request for representation/witness form and a request for evidence form", (.fact "upon the inmate by the Disciplinary Officer or a designee"), .no, "be served", [⟨"Within two business days",.le,2,1,"business day"⟩], (.fact "be served"), .review, 15887⟩,
  -- Automatic discovery shall ordinarily be served on the inmate at this time, but not less than 48 hours before the hearing.
  ⟨.duty, "Automatic discovery", .yes, .no, "ordinarily be served on the inmate at this time, but not less than 48 hours before the hearing", [⟨"not less than 48 hours",.ge,48,1,"hour"⟩], (.fact "ordinarily be served on the inmate at this time, but not less than 48 hours before the hearing"), .draft, 15888⟩,
  -- Automatic discovery includes: (a) copies of incident reports concerning the incident alleged to have occurred in the disciplinary report;
  ⟨.inclusion, "Automatic discovery", .yes, .no, "(a) copies of incident reports concerning the incident alleged to have occurred in the disciplinary report", [], (.fact "(a) copies of incident reports concerning the incident alleged to have occurred in the disciplinary report"), .review, 15889⟩,
  -- (b) copies of, or access to, all exculpatory evidence;
  ⟨.statement, "", .yes, .no, "(b) copies of, or access to, all exculpatory evidence;", [], (.fact "(b) copies of, or access to, all exculpatory evidence;"), .nonoperative, 15890⟩,
  -- (c) copies of, or access to, all documentary, photographic, audio, or videographic evidence referred to in the disciplinary report or which the Disciplinary Officer intends to introduce at the hearing;
  ⟨.statement, "", .yes, .no, "(c) copies of, or access to, all documentary, photographic, audio, or videographic evidence referred to in the disciplinary report or which the Disciplinary Officer intends to introduce at the hearing;", [], (.fact "(c) copies of, or access to, all documentary, photographic, audio, or videographic evidence referred to in the disciplinary report or which the Disciplinary Officer intends to introduce at the hearing;"), .nonoperative, 15891⟩,
  -- (d) informant information checklist with applicable sections completed by the Disciplinary Officer;
  ⟨.statement, "", .yes, .no, "(d) informant information checklist with applicable sections completed by the Disciplinary Officer;", [], (.fact "(d) informant information checklist with applicable sections completed by the Disciplinary Officer;"), .nonoperative, 15892⟩,
  -- (e) In cases where the Disciplinary Officer determines restitution may be an appropriate sanction, the disciplinary officer shall provide the inmate with an itemized list of damages or costs associated with or resulting from the inmate's actions.
  ⟨.permission, "In cases", (.fact "where the Disciplinary Officer determines restitution"), .no, "be an appropriate sanction, the disciplinary officer shall provide the inmate with an itemized list of damages or costs associated with or resulting from the inmate's actions", [], (.fact "be an appropriate sanction, the disciplinary officer shall provide the inmate with an itemized list of damages or costs associated with or resulting from the inmate's actions"), .review, 15893⟩,
  -- (2) The Disciplinary Officer or designee shall approve or deny with good cause and in writing any requests made by the inmate for witnesses or evidence.
  ⟨.duty, "The Disciplinary Officer or designee", .yes, .no, "approve or deny with good cause and in writing any requests made by the inmate for witnesses or evidence", [], (.fact "approve or deny with good cause and in writing any requests made by the inmate for witnesses or evidence"), .review, 15894⟩,
  -- This response shall be served on the inmate or his or her representative no less than 48 hours prior to the hearing.
  ⟨.duty, "This response", .yes, .no, "be served on the inmate or his or her representative no less than 48 hours prior to the hearing", [⟨"no less than 48 hours",.ge,48,1,"hour"⟩], (.fact "be served on the inmate or his or her representative no less than 48 hours prior to the hearing"), .review, 15895⟩,
  -- The factors that the Disciplinary Officer or designee may consider when ruling on these requests shall include, but not be limited to, the following:
  ⟨.permission, "The factors", (.both (.fact "when ruling on these requests shall include, but not be limited to, the following") (.fact "that the Disciplinary Officer or designee")), .no, "consider", [], (.fact "consider"), .review, 15896⟩,
  -- (a) relevance; (b) whether the evidence is cumulative or repetitive;
  ⟨.statement, "", .yes, .no, "(a) relevance; (b) whether the evidence is cumulative or repetitive;", [], (.fact "(a) relevance; (b) whether the evidence is cumulative or repetitive;"), .nonoperative, 15897⟩,
  -- (c) unavailability of the reporting staff person or other staff person for a prolonged period of time due to illness, authorized absence or for other good cause;
  ⟨.statement, "", .yes, .no, "(c) unavailability of the reporting staff person or other staff person for a prolonged period of time due to illness, authorized absence or for other good cause;", [], (.fact "(c) unavailability of the reporting staff person or other staff person for a prolonged period of time due to illness, authorized absence or for other good cause;"), .nonoperative, 15898⟩,
  -- (d) failure of the inmate to provide a sufficient offer of proof of the expected testimony of a proposed witness or the need for requested evidence.
  ⟨.statement, "", .yes, .no, "(d) failure of the inmate to provide a sufficient offer of proof of the expected testimony of a proposed witness or the need for requested evidence.", [], (.fact "(d) failure of the inmate to provide a sufficient offer of proof of the expected testimony of a proposed witness or the need for requested evidence."), .nonoperative, 15899⟩,
  -- (3) The Disciplinary Officer shall schedule a hearing before a Hearing Officer within a reasonable time, but not less than 24 hours after the inmate has been served with both the disciplinary report and the notice specifying the date and time of the hearing.
  ⟨.duty, "The Disciplinary Officer", .yes, .no, "schedule a hearing before a Hearing Officer within a reasonable time, but not less than 24 hours after the inmate has been served with both the disciplinary report and the notice specifying the date and time of the hearing", [⟨"not less than 24 hours",.ge,24,1,"hour"⟩], (.fact "schedule a hearing before a Hearing Officer within a reasonable time, but not less than 24 hours after the inmate has been served with both the disciplinary report and the notice specifying the date and time of the hearing"), .review, 15900⟩,
  -- The Disciplinary Officer or Hearing Officer may continue a hearing.
  ⟨.permission, "The Disciplinary Officer or Hearing Officer", .yes, .no, "continue a hearing", [], (.fact "continue a hearing"), .draft, 15901⟩,
  -- The inmate or, if applicable, his or her representative shall be given written notice of such continuance and the new date and time for the hearing.
  ⟨.duty, "The inmate or, his or her representative", (.fact "if applicable"), .no, "be given written notice of such continuance and the new date and time for the hearing", [], (.fact "be given written notice of such continuance and the new date and time for the hearing"), .review, 15902⟩,
  -- The inmate shall be entitled to one continuance for good cause provided that any request for a continuance must ordinarily be made at least 24 hours prior to the scheduled time of the hearing.
  ⟨.right, "The inmate", (.fact "provided that any request for a continuance must ordinarily be made at least 24 hours prior to the scheduled time of the hearing"), .no, "one continuance for good cause", [⟨"at least 24 hours",.ge,24,1,"hour"⟩], (.fact "one continuance for good cause"), .review, 15903⟩,
  -- Requests for continuances shall not be unreasonably denied.
  ⟨.ban, "Requests for continuances", .yes, .no, "be unreasonably denied", [], (.fact "be unreasonably denied"), .review, 15904⟩,
  -- (4) An inmate may waive the right to 24 hours notice of the disciplinary hearing.
  ⟨.permission, "An inmate", .yes, .no, "waive the right to 24 hours notice of the disciplinary hearing", [], (.fact "waive the right to 24 hours notice of the disciplinary hearing"), .draft, 15905⟩,
  -- An inmate may waive the right to appear before the Hearing Officer.
  ⟨.permission, "An inmate", .yes, .no, "waive the right to appear before the Hearing Officer", [], (.fact "waive the right to appear before the Hearing Officer"), .draft, 15906⟩,
  -- Such waivers shall be appropriately documented.
  ⟨.duty, "Such waivers", .yes, .no, "be appropriately documented", [], (.fact "be appropriately documented"), .review, 15907⟩,
  -- (5) An inmate may waive the right to a disciplinary hearing and enter a guilty plea or agree to a continuance without a finding pursuant to 103 CMR 430.26 before the Disciplinary Officer or Hearing Officer.
  ⟨.permission, "An inmate", .yes, .no, "waive the right to a disciplinary hearing and enter a guilty plea or agree to a continuance without a finding pursuant to 103 CMR 430.26 before the Disciplinary Officer or Hearing Officer", [], (.fact "waive the right to a disciplinary hearing and enter a guilty plea or agree to a continuance without a finding pursuant to 103 CMR 430.26 before the Disciplinary Officer or Hearing Officer"), .review, 15908⟩,
  -- If the inmate pleads guilty, the Disciplinary Officer or Hearing Officer shall conduct an interview with the inmate and may assess mitigating circumstances presented by the inmate.
  ⟨.duty, "the Disciplinary Officer or Hearing Officer", (.fact "If the inmate pleads guilty"), .no, "conduct an interview with the inmate and may assess mitigating circumstances presented by the inmate", [], (.fact "conduct an interview with the inmate and may assess mitigating circumstances presented by the inmate"), .review, 15909⟩,
  -- The Disciplinary Officer or Hearing Officer shall then recommend sanction(s) in accordance with 103 CMR 430.25.
  ⟨.duty, "The Disciplinary Officer or Hearing Officer", .yes, .no, "then recommend sanction(s) in accordance with 103 CMR 430.25", [], (.fact "then recommend sanction(s) in accordance with 103 CMR 430.25"), .review, 15910⟩
]
def art872p1 : Array Rule := #[
  -- An inmate may appeal the sanction in accordance with 103 CMR 430.18.
  ⟨.permission, "An inmate", .yes, .no, "appeal the sanction in accordance with 103 CMR 430.18", [], (.fact "appeal the sanction in accordance with 103 CMR 430.18"), .review, 15911⟩,
  -- (6) If an inmate wishes to be represented in accordance with the provisions of 103 CMR 430.12(1) and (2), or if the inmate wishes to have the reporting staff person or other witnesses present in accordance with the provisions of 103 CMR 430.14(4) and (5), the inmate shall complete the request for representation and witness form and submit it to the Disciplinary Officer within 24 hours of receipt.
  ⟨.duty, "or the inmate", (.both (.fact "If an inmate wishes to be represented in accordance with the provisions of 103 CMR 430.12(1) and (2)") (.fact "if the inmate wishes to have the reporting staff person or other witnesses present in accordance with the provisions of 103 CMR 430.14(4) and (5)")), .no, "complete the request for representation and witness form and submit it to the Disciplinary Officer within 24 hours of receipt", [⟨"within 24 hours",.le,24,1,"hour"⟩], (.fact "complete the request for representation and witness form and submit it to the Disciplinary Officer within 24 hours of receipt"), .review, 15912⟩,
  -- The inmate must submit the request for evidence form within 24 hours of receipt.
  ⟨.duty, "The inmate", .yes, .no, "submit the request for evidence form within 24 hours of receipt", [⟨"within 24 hours",.le,24,1,"hour"⟩], (.both (.fact "submit the request for evidence form") (.quantity "elapsed | within 24 hours of receipt" ⟨"within 24 hours",.le,24,1,"hour"⟩)), .review, 15913⟩,
  -- The inmate's unexcused failure to submit a request for representation and witness form or evidence form may, at the discretion of the Disciplinary Officer, constitute a waiver of the inmate's rights to call witnesses, request additional evidence, and to be represented at the hearing.
  ⟨.permission, "The inmate's unexcused failure to submit a request for representation and witness form or evidence form", .yes, .no, "at the discretion of the Disciplinary Officer, constitute a waiver of the inmate's rights to call witnesses, request additional evidence, and to be represented at the hearing", [], (.fact "at the discretion of the Disciplinary Officer, constitute a waiver of the inmate's rights to call witnesses, request additional evidence, and to be represented at the hearing"), .review, 15914⟩,
  -- However, such a failure to submit forms shall not deny the inmate automatic discovery.
  ⟨.ban, "However, such a failure to submit forms", .yes, .no, "deny the inmate automatic discovery", [], (.fact "deny the inmate automatic discovery"), .draft, 15915⟩,
  -- (7) Contraband evidence that is deemed to constitute a risk to the safety or security of the institution, its staff, inmates, or any participant in the hearing process shall not be presented at the hearing.
  ⟨.ban, "Contraband evidence", (.fact "that is deemed to constitute a risk to the safety or security of the institution, its staff, inmates, or any participant in the hearing process"), .no, "be presented at the hearing", [], (.fact "be presented at the hearing"), .review, 15916⟩,
  -- The Disciplinary Officer or designee shall make reasonable attempts to supply the inmate with either photographs or photocopies of the evidence, unless the photographs or photocopies of the evidence would themselves be contraband or constitute a security risk (for example, pornography).
  ⟨.duty, "The Disciplinary Officer or designee", .yes, (.fact "unless the photographs or photocopies of the evidence would themselves be contraband or constitute a security risk (for example, pornography)"), "make reasonable attempts to supply the inmate with either photographs or photocopies of the evidence", [], (.fact "make reasonable attempts to supply the inmate with either photographs or photocopies of the evidence"), .review, 15917⟩,
  -- Attorneys or law students who represent the inmate, may request in writing, to view contraband evidence prior to the hearing by notifying the Disciplinary Officer at least 48 hours prior to the hearing.
  ⟨.permission, "Attorneys or law students", (.fact "who represent the inmate"), .no, "request in writing, to view contraband evidence prior to the hearing by notifying the Disciplinary Officer at least 48 hours prior to the hearing", [⟨"at least 48 hours",.ge,48,1,"hour"⟩], (.fact "request in writing, to view contraband evidence prior to the hearing by notifying the Disciplinary Officer at least 48 hours prior to the hearing"), .review, 15918⟩,
  -- The Disciplinary Officer shall grant or deny the request with a written explanation should the request be denied.
  ⟨.duty, "The Disciplinary Officer", .yes, .no, "grant or deny the request with a written explanation should the request be denied", [], (.fact "grant or deny the request with a written explanation should the request be denied"), .review, 15919⟩
]
def art872 : Article := ⟨872,"103 CMR 430.11",(art872p0 ++ art872p1)⟩

-- 103 CMR 430.12 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art873p0 : Array Rule := #[
  -- (1) An inmate may be represented by an attorney or a law student in disciplinary proceedings in accordance with 103 CMR 430.00.
  ⟨.permission, "An inmate", .yes, .no, "be represented by an attorney or a law student in disciplinary proceedings in accordance with 103 CMR 430.00", [], (.fact "be represented by an attorney or a law student in disciplinary proceedings in accordance with 103 CMR 430.00"), .review, 15920⟩,
  -- It is the inmate's responsibility to secure such representation.
  ⟨.statement, "", .yes, .no, "It is the inmate's responsibility to secure such representation.", [], (.fact "It is the inmate's responsibility to secure such representation."), .nonoperative, 15921⟩,
  -- The inmate shall be allowed to make, or have made on the inmate's behalf, a telephone call for that purpose.
  ⟨.duty, "The inmate", .yes, .no, "be allowed to make, or have made on the inmate's behalf, a telephone call for that purpose", [], (.fact "be allowed to make, or have made on the inmate's behalf, a telephone call for that purpose"), .review, 15922⟩,
  -- If a representative agrees to represent an inmate, he or she shall provide written notice to the Disciplinary Officer.
  ⟨.duty, "he or she", (.fact "If a representative agrees to represent an inmate"), .no, "provide written notice to the Disciplinary Officer", [], (.fact "provide written notice to the Disciplinary Officer"), .draft, 15923⟩,
  -- Provided written notice is received, a Disciplinary Officer shall allow a continuance request unless the Disciplinary Officer determines the continuance would cause undue delay or is otherwise unreasonable.
  ⟨.duty, "Provided written notice is received, a Disciplinary Officer", .yes, (.fact "unless the Disciplinary Officer determines the continuance would cause undue delay or is otherwise unreasonable"), "allow a continuance request", [], (.fact "allow a continuance request"), .review, 15924⟩,
  -- The inmate's representative shall be entitled to make one amended written request for witnesses, evidence or the reporting staff person's presence, provided that such amended request is communicated to the Disciplinary Officer at least three business days prior to the scheduled time for the hearing.
  ⟨.right, "The inmate's representative", (.fact "provided that such amended request is communicated to the Disciplinary Officer at least three business days prior to the scheduled time for the hearing"), .no, "make one amended written request for witnesses, evidence or the reporting staff person's presence", [], (.fact "make one amended written request for witnesses, evidence or the reporting staff person's presence"), .review, 15925⟩,
  -- (2) Where an inmate is illiterate or non-English speaking, or where the issues presented are complex, the inmate shall be afforded the right to be assisted by a staff member designated by the Disciplinary Officer or by the Department's designated telephonic interpreter service.
  ⟨.duty, "or the inmate", (.both (.fact "Where an inmate is illiterate or non-English speaking") (.fact "where the issues presented are complex")), .no, "be afforded the right to be assisted by a staff member designated by the Disciplinary Officer or by the Department's designated telephonic interpreter service", [], (.fact "be afforded the right to be assisted by a staff member designated by the Disciplinary Officer or by the Department's designated telephonic interpreter service"), .review, 15926⟩,
  -- It shall be the inmate's responsibility to request such assistance within a reasonable time prior to the scheduled hearing.
  ⟨.construction, "It", .yes, .no, "be the inmate's responsibility to request such assistance within a reasonable time prior to the scheduled hearing", [], (.fact "be the inmate's responsibility to request such assistance within a reasonable time prior to the scheduled hearing"), .review, 15927⟩,
  -- (3) An inmate, either verbally or in writing, may seek an accommodation pursuant to 103 DOC 408: Reasonable Accommodations for Inmates, for any of the procedures set forth in 103 CMR 430.00.
  ⟨.permission, "An inmate, either verbally or in writing", .yes, .no, "seek an accommodation pursuant to 103 DOC 408: Reasonable Accommodations for Inmates, for any of the procedures set forth in 103 CMR 430.00", [], (.fact "seek an accommodation pursuant to 103 DOC 408: Reasonable Accommodations for Inmates, for any of the procedures set forth in 103 CMR 430.00"), .review, 15928⟩,
  -- Whenever said request is made, the Institution's Americans with Disabilities Act (ADA) Coordinator shall determine what accommodations, if any, are reasonable pursuant to the procedures set forth in 103 DOC 408.
  ⟨.duty, "the Institution's Americans with Disabilities Act (ADA) Coordinator", (.both (.fact "Whenever said request is made") (.fact "if any, are reasonable pursuant to the procedures set forth in 103 DOC 408")), .no, "determine what accommodations", [], (.fact "determine what accommodations"), .draft, 15929⟩,
  -- (4) An inmate shall be permitted to record a hearing before a Hearing Officer through use of tape or electronic recording equipment provided by the inmate or the inmate's representative.
  ⟨.duty, "An inmate", .yes, .no, "be permitted to record a hearing before a Hearing Officer through use of tape or electronic recording equipment provided by the inmate or the inmate's representative", [], (.fact "be permitted to record a hearing before a Hearing Officer through use of tape or electronic recording equipment provided by the inmate or the inmate's representative"), .review, 15930⟩,
  -- Upon timely request by the inmate to the Disciplinary Officer, ordinarily to be made along with the inmate's request for representation/witness form, but in no case less than 48 hours prior to the hearing, the Hearing Officer or designee shall record the hearing electronically and provide a copy of the hearing for the inmate's use with a reasonable charge to be paid by the inmate.
  ⟨.duty, "ordinarily to be made along with the inmate's request for representation/witness form, but in no case less than 48 hours prior to the hearing, the Hearing Officer or designee", (.fact "Upon timely request by the inmate to the Disciplinary Officer"), .no, "record the hearing electronically and provide a copy of the hearing for the inmate's use with a reasonable charge to be paid by the inmate", [⟨"less than 48 hours",.lt,48,1,"hour"⟩], (.both (.fact "record the hearing electronically") (.fact "provide a copy of the hearing for the inmate's use with a reasonable charge to be paid by the inmate")), .review, 15931⟩,
  -- An indigent inmate, as defined by 103 CMR 481.00: Inmate Mail, shall be afforded a recorded copy of the hearing upon prior written request by the inmate or the inmate's representative.
  ⟨.duty, "An indigent inmate, as defined by 103 CMR 481.00: Inmate Mail", (.fact "upon prior written request by the inmate or the inmate's representative"), .no, "be afforded a recorded copy of the hearing", [], (.fact "be afforded a recorded copy of the hearing"), .review, 15932⟩,
  -- The inmate shall be required to deliver any recordings so used to the Hearing Officer at the close of the disciplinary hearing.
  ⟨.duty, "The inmate", .yes, .no, "be required to deliver any recordings so used to the Hearing Officer at the close of the disciplinary hearing", [], (.fact "be required to deliver any recordings so used to the Hearing Officer at the close of the disciplinary hearing"), .review, 15933⟩,
  -- The Hearing Officer shall deliver such recording(s) to the Disciplinary Officer who shall be responsible for the safekeeping of the recordings.
  ⟨.duty, "The Hearing Officer", .yes, .no, "deliver such recording(s) to the Disciplinary Officer who shall be responsible for the safekeeping of the recordings", [], (.fact "deliver such recording(s) to the Disciplinary Officer who shall be responsible for the safekeeping of the recordings"), .review, 15934⟩,
  -- The inmate or the inmate's representative shall have access to the recording(s) for future reference and the representative shall be permitted to make and retain a duplicate recording at the hearing.
  ⟨.duty, "The inmate or the inmate's representative", .yes, .no, "have access to the recording(s) for future reference and the representative shall be permitted to make and retain a duplicate recording at the hearing", [], (.fact "have access to the recording(s) for future reference and the representative shall be permitted to make and retain a duplicate recording at the hearing"), .review, 15935⟩
]
def art873 : Article := ⟨873,"103 CMR 430.12",art873p0⟩

-- 103 CMR 430.13 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art874p0 : Array Rule := #[
  -- (1) The Hearing Officer shall govern the conduct of every phase of a hearing including, but not limited to, the interpretation and construction of 103 CMR 430.00 and the conduct of all parties.
  ⟨.duty, "The Hearing Officer", .yes, .no, "govern the conduct of every phase of a hearing including, but not limited to, the interpretation and construction of 103 CMR 430.00 and the conduct of all parties", [], (.fact "govern the conduct of every phase of a hearing including, but not limited to, the interpretation and construction of 103 CMR 430.00 and the conduct of all parties"), .review, 15936⟩,
  -- The Hearing Officer may, for good cause, go into executive session at any time to consider procedures, and reconvene the hearing at a reasonable date and time.
  ⟨.permission, "The Hearing Officer", .yes, .no, "for good cause, go into executive session at any time to consider procedures, and reconvene the hearing at a reasonable date and time", [], (.fact "for good cause, go into executive session at any time to consider procedures, and reconvene the hearing at a reasonable date and time"), .review, 15937⟩,
  -- (2) The Hearing Officer shall be impartial.
  ⟨.duty, "The Hearing Officer", .yes, .no, "be impartial", [], (.fact "be impartial"), .review, 15938⟩,
  -- If the inmate or inmate's representative challenges the impartiality of the Hearing Officer, the Director or a designee shall determine if the inmate/representative has stated substantial reasons to support the claim.
  ⟨.duty, "the Director or a designee", (.both (.fact "If the inmate or inmate's representative challenges the impartiality of the Hearing Officer") (.fact "if the inmate/representative has stated substantial reasons to support the claim")), .no, "determine", [], (.fact "determine"), .review, 15939⟩,
  -- For example, a witness to the event at issue shall not sit as a Hearing Officer.
  ⟨.ban, "For example, a witness to the event at issue", .yes, .no, "sit as a Hearing Officer", [], (.fact "sit as a Hearing Officer"), .draft, 15940⟩,
  -- If the Director removes the Hearing Officer, the Director shall designate a replacement as soon as practicable.
  ⟨.duty, "the Director", (.fact "If the Director removes the Hearing Officer"), .no, "designate a replacement as soon as practicable", [], (.fact "designate a replacement as soon as practicable"), .draft, 15941⟩,
  -- (3) The Hearing Officer shall not be bound by the rules of evidence or privilege observed by the courts of the Commonwealth.
  ⟨.ban, "The Hearing Officer", .yes, .no, "be bound by the rules of evidence or privilege observed by the courts of the Commonwealth", [], (.fact "be bound by the rules of evidence or privilege observed by the courts of the Commonwealth"), .review, 15942⟩,
  -- (4) All parties, counsel, witnesses and other persons present at a hearing shall conduct themselves in a professional manner consistent with the standards of decorum commonly observed in the courts of the Commonwealth.
  ⟨.duty, "All parties, counsel, witnesses and other persons present at a hearing", .yes, .no, "conduct themselves in a professional manner consistent with the standards of decorum commonly observed in the courts of the Commonwealth", [], (.fact "conduct themselves in a professional manner consistent with the standards of decorum commonly observed in the courts of the Commonwealth"), .draft, 15943⟩,
  -- The Hearing Officer may take whatever appropriate actions are necessary to conduct a hearing when confronted with the improper conduct of any participant.
  ⟨.permission, "The Hearing Officer", (.fact "when confronted with the improper conduct of any participant"), .no, "take whatever appropriate actions are necessary to conduct a hearing", [], (.fact "take whatever appropriate actions are necessary to conduct a hearing"), .draft, 15944⟩,
  -- (5) The Hearing Officer cannot compel the attendance of non-Department of Correction staff.
  ⟨.ban, "The Hearing Officer", .yes, .no, "compel the attendance of non-Department of Correction staff", [], (.fact "compel the attendance of non-Department of Correction staff"), .draft, 15945⟩,
  -- (6) The Hearing Officer shall make findings of fact, determine guilt or innocence, and make sanction recommendations.
  ⟨.duty, "The Hearing Officer", .yes, .no, "make findings of fact, determine guilt or innocence, and make sanction recommendations", [], (.fact "make findings of fact, determine guilt or innocence, and make sanction recommendations"), .review, 15946⟩
]
def art874 : Article := ⟨874,"103 CMR 430.13",art874p0⟩

-- 103 CMR 430.14 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art875p0 : Array Rule := #[
  -- (1) At the beginning of a hearing on a disciplinary offense which is designated as a referral to the District Attorney for prosecution, prior to the reading of offenses to the inmate, the Hearing Officer shall advise the inmate that the inmate has the right to remain silent and that anything the inmate says during the hearing may be used against the inmate in a court of law.
  ⟨.duty, "At the beginning of a hearing on a disciplinary offense", (.fact "which is designated as a referral to the District Attorney for prosecution, prior to the reading of offenses to the inmate, the Hearing Officer"), .no, "advise the inmate that the inmate has the right to remain silent and that anything the inmate says during the hearing may be used against the inmate in a court of law", [], (.fact "advise the inmate that the inmate has the right to remain silent and that anything the inmate says during the hearing may be used against the inmate in a court of law"), .review, 15947⟩,
  -- For any other hearing on a disciplinary offense, at the beginning of the hearing the Hearing Officer shall read the offenses to the inmate and ask if the inmate wishes to admit or deny the offenses.
  ⟨.duty, "For any other hearing on a disciplinary offense, at the beginning of the hearing the Hearing Officer", (.fact "if the inmate wishes to admit or deny the offenses"), .no, "read the offenses to the inmate and ask", [], (.fact "read the offenses to the inmate and ask"), .review, 15948⟩,
  -- If the inmate admits the offenses, the Hearing Officer may immediately consider mitigating evidence when recommending the sanction(s).
  ⟨.permission, "the Hearing Officer", (.both (.fact "If the inmate admits the offenses") (.fact "when recommending the sanction(s)")), .no, "immediately consider mitigating evidence", [], (.fact "immediately consider mitigating evidence"), .draft, 15949⟩,
  -- (2) If the inmate does not admit the offenses, the Hearing Officer shall conduct a fact finding hearing at which the Hearing Officer may consider written, oral and physical evidence.
  ⟨.duty, "the Hearing Officer", (.fact "If the inmate does not admit the offenses"), .no, "conduct a fact finding hearing at which the Hearing Officer may consider written, oral and physical evidence", [], (.fact "conduct a fact finding hearing at which the Hearing Officer may consider written, oral and physical evidence"), .review, 15950⟩,
  -- All evidence considered by the Hearing Officer shall be presented in the presence of the inmate, except certain informant information, which shall be presented in accordance with the provisions of 103 CMR 430.15.
  ⟨.duty, "All evidence considered by the Hearing Officer", .yes, (.fact "except certain informant information, which shall be presented in accordance with the provisions of 103 CMR 430.15"), "be presented in the presence of the inmate", [], (.fact "be presented in the presence of the inmate"), .review, 15951⟩,
  -- (3) The Hearing Officer shall begin the disciplinary hearing by identifying the date, time and place of the hearing, the parties present, and reading the disciplinary report aloud.
  ⟨.duty, "The Hearing Officer", .yes, .no, "begin the disciplinary hearing by identifying the date, time and place of the hearing, the parties present, and reading the disciplinary report aloud", [], (.fact "begin the disciplinary hearing by identifying the date, time and place of the hearing, the parties present, and reading the disciplinary report aloud"), .review, 15952⟩,
  -- The inmate shall then be asked for a plea of guilty or not guilty.
  ⟨.duty, "The inmate", .yes, .no, "then be asked for a plea of guilty or not guilty", [], (.fact "then be asked for a plea of guilty or not guilty"), .review, 15953⟩,
  -- After the reading of the disciplinary report and the inmate's plea, the Hearing Officer shall consider any preliminary matters.
  ⟨.duty, "the Hearing Officer", (.fact "After the reading of the disciplinary report and the inmate's plea"), .no, "consider any preliminary matters", [], (.fact "consider any preliminary matters"), .review, 15954⟩,
  -- When requested by the Hearing Officer, Reporting Officer, or upon his or her own initiative, the Disciplinary Officer or Assistant Disciplinary Officer shall present the case at issue.
  ⟨.duty, "Reporting Officer, or the Disciplinary Officer or Assistant Disciplinary Officer", (.both (.fact "When requested by the Hearing Officer") (.fact "upon his or her own initiative")), .no, "present the case at issue", [], (.fact "present the case at issue"), .review, 15955⟩,
  -- Evidence shall ordinarily be presented first by the proponent(s) of the disciplinary report(s), with an opportunity for cross-examination allowed by the inmate or the inmate's representative.
  ⟨.duty, "Evidence", .yes, .no, "ordinarily be presented first by the proponent(s) of the disciplinary report(s), with an opportunity for cross-examination allowed by the inmate or the inmate's representative", [], (.fact "ordinarily be presented first by the proponent(s) of the disciplinary report(s), with an opportunity for cross-examination allowed by the inmate or the inmate's representative"), .review, 15956⟩,
  -- The inmate shall then be allowed, but is not required to, present testimony or evidence in support of the inmate's case.
  ⟨.duty, "The inmate", .yes, .no, "then be allowed, but is not required to, present testimony or evidence in support of the inmate's case", [], (.fact "then be allowed, but is not required to, present testimony or evidence in support of the inmate's case"), .review, 15957⟩,
  -- An inmate's silence may be used to draw an adverse inference against the inmate, but silence shall not be the sole basis for a guilty finding.
  ⟨.permission, "An inmate's silence", .yes, .no, "be used to draw an adverse inference against the inmate, but silence shall not be the sole basis for a guilty finding", [], (.fact "be used to draw an adverse inference against the inmate, but silence shall not be the sole basis for a guilty finding"), .review, 15958⟩,
  -- An inmate's request for sequestration of witnesses shall not be unreasonably denied, although the Hearing Officer may have appropriate staff present throughout the hearing as required by particular security or safety concerns.
  ⟨.ban, "An inmate's request for sequestration of witnesses", .yes, .no, "be unreasonably denied, although the Hearing Officer may have appropriate staff present throughout the hearing as required by particular security or safety concerns", [], (.fact "be unreasonably denied, although the Hearing Officer may have appropriate staff present throughout the hearing as required by particular security or safety concerns"), .review, 15959⟩,
  -- The foregoing procedure in no way limits the authority of the Hearing Officer as set forth in 103 CMR 430.13.
  ⟨.statement, "", .yes, .no, "The foregoing procedure in no way limits the authority of the Hearing Officer as set forth in 103 CMR 430.13.", [], (.fact "The foregoing procedure in no way limits the authority of the Hearing Officer as set forth in 103 CMR 430.13."), .nonoperative, 15960⟩,
  -- (4) The inmate may call and question witnesses in his or her defense, or to present other evidence, when permitting him or her to do so will not be unduly hazardous to personal or institutional safety.
  ⟨.permission, "The inmate", (.fact "when permitting him or her to do so will not be unduly hazardous to personal or institutional safety"), .no, "call and question witnesses in his or her defense, or to present other evidence", [], (.fact "call and question witnesses in his or her defense, or to present other evidence"), .review, 15961⟩,
  -- The factors that the Hearing Officer may consider when considering an inmate's request to call witnesses, questioning of witnesses, or offer other documentary or physical evidence shall include, but shall not be limited to, the following:
  ⟨.permission, "The factors", (.both (.fact "when considering an inmate's request to call witnesses, questioning of witnesses, or offer other documentary or physical evidence shall include, but shall not be limited to, the following") (.fact "that the Hearing Officer")), .no, "consider", [], (.fact "consider"), .review, 15962⟩,
  -- (a) relevance; (b) whether the evidence or witness testimony is cumulative or repetitive;
  ⟨.statement, "", .yes, .no, "(a) relevance; (b) whether the evidence or witness testimony is cumulative or repetitive;", [], (.fact "(a) relevance; (b) whether the evidence or witness testimony is cumulative or repetitive;"), .nonoperative, 15963⟩,
  -- and (c) hazards presented by an individual case.
  ⟨.statement, "", .yes, .no, "and (c) hazards presented by an individual case.", [], (.fact "and (c) hazards presented by an individual case."), .nonoperative, 15964⟩,
  -- (5) The reporting staff person shall, when requested by the inmate or the Hearing Officer, attend the hearing unless the Superintendent or designee determines that good cause exists for the officer's unavailability.
  ⟨.duty, "The reporting staff person", (.fact "when requested by the inmate or the Hearing Officer"), (.fact "unless the Superintendent or designee determines that good cause exists for the officer's unavailability"), "attend the hearing", [], (.fact "attend the hearing"), .review, 15965⟩,
  -- Any determination of unavailability shall be in writing and shall be completed prior to the commencement of the hearing.
  ⟨.duty, "Any determination of unavailability", .yes, .no, "be in writing and shall be completed prior to the commencement of the hearing", [], (.both (.fact "be in writing") (.fact "be completed prior to the commencement of the hearing")), .review, 15966⟩,
  -- The Superintendent or a designee may approve the determination or disapprove it and require rescheduling of the hearing at a time when the reporting staff person will be available.
  ⟨.permission, "The Superintendent or a designee", (.fact "when the reporting staff person will be available"), .no, "approve the determination or disapprove it and require rescheduling of the hearing at a time", [], (.fact "approve the determination or disapprove it and require rescheduling of the hearing at a time"), .review, 15967⟩,
  -- If the inmate does not request the presence of the reporting staff person at the disciplinary hearing, the Hearing Officer may accept the reporting staff person's statement in the report as true, provided that the report is based on the staff person's eyewitness account or other personal knowledge and is otherwise credible.
  ⟨.permission, "the Hearing Officer", (.both (.fact "If the inmate does not request the presence of the reporting staff person at the disciplinary hearing") (.fact "provided that the report is based on the staff person's eyewitness account or other personal knowledge and is otherwise credible")), .no, "accept the reporting staff person's statement in the report as true", [], (.fact "accept the reporting staff person's statement in the report as true"), .review, 15968⟩,
  -- Further, such statements in the report may be considered by the Hearing Officer in making findings pursuant to 103 CMR 430.16(1).
  ⟨.permission, "Further, such statements in the report", .yes, .no, "be considered by the Hearing Officer in making findings pursuant to 103 CMR 430.16(1)", [], (.fact "be considered by the Hearing Officer in making findings pursuant to 103 CMR 430.16(1)"), .review, 15969⟩,
  -- In the event that the inmate has requested the presence of the reporting staff person at the disciplinary hearing, but the officer is nonetheless unavailable, the Hearing Officer may assess the credibility of the staff person's statement in the report and is not required to accept it as true.
  ⟨.permission, "but the officer is nonetheless unavailable, the Hearing Officer", (.fact "In the event that the inmate has requested the presence of the reporting staff person at the disciplinary hearing"), .no, "assess the credibility of the staff person's statement in the report and is not required to accept it as true", [], (.fact "assess the credibility of the staff person's statement in the report and is not required to accept it as true"), .review, 15970⟩
]
def art875p1 : Array Rule := #[
  -- (6) The Hearing Officer may call and question witnesses on the Hearing Officer's own motion.
  ⟨.permission, "The Hearing Officer", .yes, .no, "call and question witnesses on the Hearing Officer's own motion", [], (.fact "call and question witnesses on the Hearing Officer's own motion"), .review, 15971⟩,
  -- The Hearing Officer may continue a hearing.
  ⟨.permission, "The Hearing Officer", .yes, .no, "continue a hearing", [], (.fact "continue a hearing"), .draft, 15972⟩
]
def art875 : Article := ⟨875,"103 CMR 430.14",(art875p0 ++ art875p1)⟩

-- 103 CMR 430.15 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art876p0 : Array Rule := #[
  -- In disciplinary cases involving informant information, the Hearing Officer may consider documentary evidence and/or testimony which is not presented in the presence of the inmate or the inmate's representative only if, after viewing or hearing such documentary evidence or testimony, the following has occurred:
  ⟨.permission, "In disciplinary cases involving informant information, the Hearing Officer", (.fact "only if, after viewing or hearing such documentary evidence or testimony, the following has occurred"), .no, "consider documentary evidence and/or testimony which is not presented in the presence of the inmate or the inmate's representative", [], (.fact "consider documentary evidence and/or testimony which is not presented in the presence of the inmate or the inmate's representative"), .review, 15973⟩,
  -- (1) The Hearing Officer has made a finding that the informant is reliable and that the information is credible.
  ⟨.statement, "", .yes, .no, "(1) The Hearing Officer has made a finding that the informant is reliable and that the information is credible.", [], (.fact "(1) The Hearing Officer has made a finding that the informant is reliable and that the information is credible."), .nonoperative, 15974⟩,
  -- This finding shall be included in the record and should contain the following information:
  ⟨.duty, "This finding", .yes, .no, "be included in the record and should contain the following information", [], (.fact "be included in the record and should contain the following information"), .review, 15975⟩,
  -- (a) The facts upon which the Hearing Officer based the conclusion that the informant was reliable and that the information was credible.
  ⟨.statement, "", .yes, .no, "(a) The facts upon which the Hearing Officer based the conclusion that the informant was reliable and that the information was credible.", [], (.fact "(a) The facts upon which the Hearing Officer based the conclusion that the informant was reliable and that the information was credible."), .nonoperative, 15976⟩,
  -- These facts should ordinarily not be general and must be specific, as set forth in 103 CMR 430.15(l)(b).
  ⟨.duty, "These facts should ordinarily not be general and", .yes, .no, "be specific, as set forth in 103 CMR 430.15(l)(b)", [], (.fact "be specific, as set forth in 103 CMR 430.15(l)(b)"), .review, 15977⟩,
  -- (b) A statement of the information provided by the informant with as much specificity as is possible, without creating a substantial risk of disclosing the identity of the informant.
  ⟨.statement, "", .yes, .no, "(b) A statement of the information provided by the informant with as much specificity as is possible, without creating a substantial risk of disclosing the identity of the informant.", [], (.fact "(b) A statement of the information provided by the informant with as much specificity as is possible, without creating a substantial risk of disclosing the identity of the informant."), .nonoperative, 15978⟩,
  -- The statement should demonstrate that the informant had personal knowledge of the information provided.
  ⟨.procedure, "The statement", .yes, .no, "demonstrate that the informant had personal knowledge of the information provided", [], (.fact "demonstrate that the informant had personal knowledge of the information provided"), .review, 15979⟩,
  -- (c) In making the foregoing findings, the Hearing Officer shall be guided by and record the findings on a form approved by the Commissioner consistent with 103 CMR 430.00, which form includes criteria focusing on the personal knowledge, reliability, and credibility of the informant and the specificity of the information supplied.
  ⟨.duty, "In making the foregoing findings, the Hearing Officer", .yes, .no, "be guided by and record the findings on a form approved by the Commissioner consistent with 103 CMR 430.00, which form includes criteria focusing on the personal knowledge, reliability, and credibility of the informant and the specificity of the information supplied", [], (.fact "be guided by and record the findings on a form approved by the Commissioner consistent with 103 CMR 430.00, which form includes criteria focusing on the personal knowledge, reliability, and credibility of the informant and the specificity of the information supplied"), .review, 15980⟩,
  -- A separate inquiry and finding shall be made for each informant.
  ⟨.duty, "A separate inquiry and finding", .yes, .no, "be made for each informant", [], (.fact "be made for each informant"), .review, 15981⟩,
  -- Each form with these findings shall be given to the inmate at a reasonable time before the inmate is given an opportunity to question the reporting officer or other witnesses and to present the inmate's case.
  ⟨.duty, "Each form with these findings", .yes, .no, "be given to the inmate at a reasonable time before the inmate is given an opportunity to question the reporting officer or other witnesses and to present the inmate's case", [], (.fact "be given to the inmate at a reasonable time before the inmate is given an opportunity to question the reporting officer or other witnesses and to present the inmate's case"), .review, 15982⟩,
  -- (2) The Hearing Officer has made a finding that the disclosure of the documentary evidence or testimony provided by the informant to the inmate or the inmate's representative would create a substantial risk of harm to the informant, to any other person, or to the security of the institution.
  ⟨.statement, "", .yes, .no, "(2) The Hearing Officer has made a finding that the disclosure of the documentary evidence or testimony provided by the informant to the inmate or the inmate's representative would create a substantial risk of harm to the informant, to any other person, or to the security of the institution.", [], (.fact "(2) The Hearing Officer has made a finding that the disclosure of the documentary evidence or testimony provided by the informant to the inmate or the inmate's representative would create a substantial risk of harm to the informant, to any other person, or to the security of the institution."), .nonoperative, 15983⟩,
  -- (3) The Hearing Officer has presented a written summary of the information provided by the informant to the inmate at the hearing, which shall be included with the form required by 103 CMR 430.15.
  ⟨.duty, "The Hearing Officer has presented a written summary of the information provided by the informant to the inmate at the hearing", (.fact "which"), .no, "be included with the form required by 103 CMR 430.15", [], (.fact "be included with the form required by 103 CMR 430.15"), .review, 15984⟩,
  -- Such a presentation may, however, be foregone in cases where disclosure of the information in any greater detail than that which is contained in the disciplinary report itself would create a substantial risk of disclosing the identity of the informant.
  ⟨.permission, "Such a presentation", (.fact "where disclosure of the information in any greater detail than that which is contained in the disciplinary report itself would create a substantial risk of disclosing the identity of the informant"), .no, "however, be foregone in cases", [], (.fact "however, be foregone in cases"), .draft, 15985⟩,
  -- In such a case, the Hearing Officer shall justify this nondisclosure with specific written findings included in the form given to the inmate.
  ⟨.duty, "In such a case, the Hearing Officer", .yes, .no, "justify this nondisclosure with specific written findings included in the form given to the inmate", [], (.fact "justify this nondisclosure with specific written findings included in the form given to the inmate"), .draft, 15986⟩,
  -- However, the inmate or the inmate's representative may question the reporting officer subject to the provisions of 103 CMR 430.13 and 103 CMR 430.15(1)(b) with regard to the reliability and credibility of the informant.
  ⟨.permission, "However, the inmate or the inmate's representative", (.fact "subject to the provisions of 103 CMR 430.13 and 103 CMR 430.15(1)(b) with regard to the reliability and credibility of the informant"), .no, "question the reporting officer", [], (.fact "question the reporting officer"), .review, 15987⟩,
  -- (4) The Hearing Officer may consider informant information and base the findings in 103 CMR 430.15(1) on information which is limited to oral or written hearsay evidence subject to the foregoing provisions.
  ⟨.permission, "The Hearing Officer", (.fact "subject to the foregoing provisions"), .no, "consider informant information and base the findings in 103 CMR 430.15(1) on information which is limited to oral or written hearsay evidence", [], (.fact "consider informant information and base the findings in 103 CMR 430.15(1) on information which is limited to oral or written hearsay evidence"), .review, 15988⟩,
  -- The Hearing Officer shall not be required to interview the informant in person.
  ⟨.ban, "The Hearing Officer", .yes, .no, "be required to interview the informant in person", [], (.fact "be required to interview the informant in person"), .review, 15989⟩,
  -- (5) The form required by 103 CMR 430.15 and any written summary of informant information shall be included in the Hearing Officer's written record of the proceedings.
  ⟨.duty, "The form required by 103 CMR 430.15 and any written summary of informant information", .yes, .no, "be included in the Hearing Officer's written record of the proceedings", [], (.fact "be included in the Hearing Officer's written record of the proceedings"), .review, 15990⟩,
  -- This standard form may, from time to time, be revised with the approval of the Commissioner;
  ⟨.permission, "This standard form", .yes, .no, "from time to time, be revised with the approval of the Commissioner", [], (.fact "from time to time, be revised with the approval of the Commissioner"), .review, 15991⟩,
  -- in such case, any prior form(s) shall be discontinued and the revised form shall be used in all disciplinary hearings until it is replaced.
  ⟨.duty, "in such case, any prior form(s)", .yes, .no, "be discontinued and the revised form shall be used in all disciplinary hearings until it is replaced", [], (.fact "be discontinued and the revised form shall be used in all disciplinary hearings until it is replaced"), .review, 15992⟩
]
def art876 : Article := ⟨876,"103 CMR 430.15",art876p0⟩

-- 103 CMR 430.16 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art877p0 : Array Rule := #[
  -- (1) After the close of the presentation of the evidence, the Hearing Officer shall consider and determine the guilt or innocence of the inmate.
  ⟨.duty, "the Hearing Officer", (.fact "After the close of the presentation of the evidence"), .no, "consider and determine the guilt or innocence of the inmate", [], (.fact "consider and determine the guilt or innocence of the inmate"), .review, 15993⟩,
  -- Evidence relied upon by the Hearing Officer, shall be that on which reasonable persons are accustomed to rely in the conduct of serious affairs.
  ⟨.duty, "Evidence relied", (.fact "upon by the Hearing Officer"), .no, "be that on which reasonable persons are accustomed to rely in the conduct of serious affairs", [], (.fact "be that on which reasonable persons are accustomed to rely in the conduct of serious affairs"), .review, 15994⟩,
  -- The proponent(s) of the disciplinary report shall have the burden of proving the offense(s) by a preponderance of the evidence.
  ⟨.duty, "The proponent(s) of the disciplinary report", .yes, .no, "have the burden of proving the offense(s) by a preponderance of the evidence", [], (.fact "have the burden of proving the offense(s) by a preponderance of the evidence"), .review, 15995⟩,
  -- (2) If the inmate is found guilty, the Hearing Officer may recommend one or more of the sanctions listed in 103 CMR 430.25.
  ⟨.permission, "the Hearing Officer", (.fact "If the inmate is found guilty"), .no, "recommend one or more of the sanctions listed in 103 CMR 430.25", [], (.fact "recommend one or more of the sanctions listed in 103 CMR 430.25"), .review, 15996⟩,
  -- The inmate's disciplinary chronology shall not be considered by the Hearing Officer in determining the guilt or innocence of the inmate, but it may be considered in deciding the appropriate sanction.
  ⟨.construction, "The inmate's disciplinary chronology", .yes, .no, "be considered by the Hearing Officer in determining the guilt or innocence of the inmate, but it may be considered in deciding the appropriate sanction", [], (.fact "be considered by the Hearing Officer in determining the guilt or innocence of the inmate, but it may be considered in deciding the appropriate sanction"), .review, 15997⟩,
  -- The Hearing Officer may recall the inmate after reaching a guilty finding but prior to recommending a sanction to discuss issues related to the decision on sanction(s).
  ⟨.permission, "The Hearing Officer", .yes, .no, "recall the inmate after reaching a guilty finding but prior to recommending a sanction to discuss issues related to the decision on sanction(s)", [], (.fact "recall the inmate after reaching a guilty finding but prior to recommending a sanction to discuss issues related to the decision on sanction(s)"), .review, 15998⟩,
  -- Upon a rehearing, the Hearing Officer should not increase the sanction(s) previously recommended without good cause.
  ⟨.procedure, "the Hearing Officer", (.fact "Upon a rehearing"), .no, "increase the sanction(s) previously recommended without good cause", [], (.fact "increase the sanction(s) previously recommended without good cause"), .review, 15999⟩,
  -- (3) Findings requiring the payment of an amount of restitution shall be supported by a preponderance of the evidence.
  ⟨.duty, "Findings requiring the payment of an amount of restitution", .yes, .no, "be supported by a preponderance of the evidence", [], (.fact "be supported by a preponderance of the evidence"), .review, 16000⟩
]
def art877 : Article := ⟨877,"103 CMR 430.16",art877p0⟩

-- 103 CMR 430.17 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art878p0 : Array Rule := #[
  -- (1) If a guilty finding is reached, the Hearing Officer shall prepare a written decision containing the following:
  ⟨.duty, "the Hearing Officer", (.fact "If a guilty finding is reached"), .no, "prepare a written decision containing the following", [], (.fact "prepare a written decision containing the following"), .review, 16001⟩,
  -- (a) a description of the evidence relied upon in reaching the guilty finding;
  ⟨.statement, "", .yes, .no, "(a) a description of the evidence relied upon in reaching the guilty finding;", [], (.fact "(a) a description of the evidence relied upon in reaching the guilty finding;"), .nonoperative, 16002⟩,
  -- (b) a statement of the reason(s) for the sanction recommendations, including any mitigating circumstances;
  ⟨.statement, "", .yes, .no, "(b) a statement of the reason(s) for the sanction recommendations, including any mitigating circumstances;", [], (.fact "(b) a statement of the reason(s) for the sanction recommendations, including any mitigating circumstances;"), .nonoperative, 16003⟩,
  -- (c) an explanation for the exclusion of evidence and witnesses;
  ⟨.statement, "", .yes, .no, "(c) an explanation for the exclusion of evidence and witnesses;", [], (.fact "(c) an explanation for the exclusion of evidence and witnesses;"), .nonoperative, 16004⟩,
  -- (d) a notice of the right of appeal.
  ⟨.statement, "", .yes, .no, "(d) a notice of the right of appeal.", [], (.fact "(d) a notice of the right of appeal."), .nonoperative, 16005⟩,
  -- This written decision shall be given to the inmate within five business days of the close of the hearing.
  ⟨.duty, "This written decision", .yes, .no, "be given to the inmate within five business days of the close of the hearing", [⟨"within five business days",.le,5,1,"business day"⟩], (.both (.fact "be given to the inmate") (.quantity "elapsed | within five business days of the close of the hearing" ⟨"within five business days",.le,5,1,"business day"⟩)), .review, 16006⟩,
  -- A copy of the findings and sanctions (if any) shall also be sent directly to the individual who represented the inmate at the disciplinary hearing via mail, facsimile or electronic means, at the request of the inmate or the inmate's representative.
  ⟨.duty, "A copy of the findings and sanctions (", (.fact "if any)"), .no, "also be sent directly to the individual who represented the inmate at the disciplinary hearing via mail, facsimile or electronic means, at the request of the inmate or the inmate's representative", [], (.fact "also be sent directly to the individual who represented the inmate at the disciplinary hearing via mail, facsimile or electronic means, at the request of the inmate or the inmate's representative"), .review, 16007⟩,
  -- (2) The evidence relied upon for the guilty finding and the reasons for the sanction recommendation shall be set out in specific terms.
  ⟨.duty, "The evidence relied", (.fact "upon for the guilty finding and the reasons for the sanction recommendation"), .no, "be set out in specific terms", [], (.fact "be set out in specific terms"), .review, 16008⟩,
  -- Where the hearing has involved the use of informant information, the statement of the evidence shall be set out in accordance with 103 CMR 430.15.
  ⟨.duty, "the statement of the evidence", (.fact "Where the hearing has involved the use of informant information"), .no, "be set out in accordance with 103 CMR 430.15", [], (.fact "be set out in accordance with 103 CMR 430.15"), .review, 16009⟩,
  -- (3) The Disciplinary Officer shall maintain all disciplinary decisions, dispositions and appeal results.
  ⟨.duty, "The Disciplinary Officer", .yes, .no, "maintain all disciplinary decisions, dispositions and appeal results", [], (.fact "maintain all disciplinary decisions, dispositions and appeal results"), .review, 16010⟩,
  -- The Disciplinary Officer shall regularly confer with supervisory staff regarding the disciplinary decisions and appeals resulting from disciplinary reports written by their subordinate staff to benefit and learn from this feedback.
  ⟨.duty, "The Disciplinary Officer", .yes, .no, "regularly confer with supervisory staff regarding the disciplinary decisions and appeals resulting from disciplinary reports written by their subordinate staff to benefit and learn from this feedback", [], (.fact "regularly confer with supervisory staff regarding the disciplinary decisions and appeals resulting from disciplinary reports written by their subordinate staff to benefit and learn from this feedback"), .review, 16011⟩,
  -- (4) Where the inmate has been found guilty, all reports, notices, correspondence, requests and any other related documents shall be kept in the inmate's institutional and central office records.
  ⟨.duty, "all reports, notices, correspondence, requests and any other related documents", (.fact "Where the inmate has been found guilty"), .no, "be kept in the inmate's institutional and central office records", [], (.fact "be kept in the inmate's institutional and central office records"), .review, 16012⟩
]
def art878 : Article := ⟨878,"103 CMR 430.17",art878p0⟩

-- 103 CMR 430.18 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art879p0 : Array Rule := #[
  -- (1) All inmates may appeal the finding or sanction(s) of the Hearing Officer to the Superintendent within 15 days following the inmate's receipt of the Hearing Officer's written th decision.
  ⟨.permission, "All inmates", .yes, .no, "appeal the finding or sanction(s) of the Hearing Officer to the Superintendent within 15 days following the inmate's receipt of the Hearing Officer's written th decision", [⟨"within 15 days",.le,15,1,"day"⟩], (.fact "appeal the finding or sanction(s) of the Hearing Officer to the Superintendent within 15 days following the inmate's receipt of the Hearing Officer's written th decision"), .review, 16013⟩,
  -- If the 15 day of this appeal period does not fall on a business day, this day will not th count and the next business day shall be counted as the 15 day.
  ⟨.duty, "this day will not th count and the next business day", (.fact "If the 15 day of this appeal period does not fall on a business day"), .no, "be counted as the 15 day", [], (.fact "be counted as the 15 day"), .review, 16014⟩,
  -- In matters in which a DDU sanction is recommended, the appeal shall be to the Deputy Commissioner of the Prison Division or a designee.
  ⟨.duty, "In matters in", (.fact "which a DDU sanction is recommended, the appeal"), .no, "be to the Deputy Commissioner of the Prison Division or a designee", [], (.fact "be to the Deputy Commissioner of the Prison Division or a designee"), .review, 16015⟩,
  -- (2) The Superintendent, as the appellate authority, may sustain the finding and sanction recommendation(s) of the Hearing Officer, order a rehearing, reduce or suspend the recommended sanction, dismiss the offenses, or take whatever remedial action the Superintendent deems appropriate.
  ⟨.permission, "The Superintendent, as the appellate authority", .yes, .no, "sustain the finding and sanction recommendation(s) of the Hearing Officer, order a rehearing, reduce or suspend the recommended sanction, dismiss the offenses, or take whatever remedial action the Superintendent deems appropriate", [], (.fact "sustain the finding and sanction recommendation(s) of the Hearing Officer, order a rehearing, reduce or suspend the recommended sanction, dismiss the offenses, or take whatever remedial action the Superintendent deems appropriate"), .review, 16016⟩,
  -- The Superintendent may take into consideration an inmate's documented disability upon appeal.
  ⟨.permission, "The Superintendent", (.fact "upon appeal"), .no, "take into consideration an inmate's documented disability", [], (.fact "take into consideration an inmate's documented disability"), .draft, 16017⟩,
  -- In no event shall the Superintendent increase any sanction recommendation on an appeal from a decision of the Hearing Officer, but may decrease the recommended sanctions as defined in 103 CMR 430.25.
  ⟨.duty, "In no event", .yes, .no, "the Superintendent increase any sanction recommendation on an appeal from a decision of the Hearing Officer, but may decrease the recommended sanctions as defined in 103 CMR 430.25", [], (.fact "the Superintendent increase any sanction recommendation on an appeal from a decision of the Hearing Officer, but may decrease the recommended sanctions as defined in 103 CMR 430.25"), .review, 16018⟩,
  -- The Superintendent shall normally decide an appeal within 30 days of its receipt and notify the inmate in writing of the decision with supporting reasons.
  ⟨.duty, "The Superintendent", .yes, .no, "normally decide an appeal within 30 days of its receipt and notify the inmate in writing of the decision with supporting reasons", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "normally decide an appeal within 30 days of its receipt and notify the inmate in writing of the decision with supporting reasons"), .review, 16019⟩,
  -- If a rehearing is ordered, the disciplinary process shall recommence from service of the disciplinary report.
  ⟨.duty, "the disciplinary process", (.fact "If a rehearing is ordered"), .no, "recommence from service of the disciplinary report", [], (.fact "recommence from service of the disciplinary report"), .draft, 16020⟩,
  -- A new Hearing Officer shall be assigned to conduct the rehearing.
  ⟨.duty, "A new Hearing Officer", .yes, .no, "be assigned to conduct the rehearing", [], (.fact "be assigned to conduct the rehearing"), .review, 16021⟩,
  -- (3) The Commissioner or a designee may appoint an individual or group of individuals to serve as the appellate authority in place of the Superintendent or Deputy Commissioner of the Prison Division in any disciplinary case or class of cases.
  ⟨.permission, "The Commissioner or a designee", .yes, .no, "appoint an individual or group of individuals to serve as the appellate authority in place of the Superintendent or Deputy Commissioner of the Prison Division in any disciplinary case or class of cases", [], (.fact "appoint an individual or group of individuals to serve as the appellate authority in place of the Superintendent or Deputy Commissioner of the Prison Division in any disciplinary case or class of cases"), .review, 16022⟩
]
def art879 : Article := ⟨879,"103 CMR 430.18",art879p0⟩

-- 103 CMR 430.19 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art880p0 : Array Rule := #[
  -- The Deputy Superintendent shall conduct a procedural review of all disciplinary dispositions within ten business days of the conclusion of the appeal process, to ensure that all procedural guidelines established in accordance with 103 CMR 430.00, have been complied with.
  ⟨.duty, "The Deputy Superintendent", .yes, .no, "conduct a procedural review of all disciplinary dispositions within ten business days of the conclusion of the appeal process, to ensure that all procedural guidelines established in accordance with 103 CMR 430.00, have been complied with", [⟨"within ten business days",.le,10,1,"business day"⟩], (.both (.fact "conduct a procedural review of all disciplinary dispositions") (.quantity "elapsed | within ten business days of the conclusion of the appeal process, to ensure that all procedural guidelines established in accordance with 103 CMR 430.00, have been complied with" ⟨"within ten business days",.le,10,1,"business day"⟩)), .review, 16023⟩,
  -- This review shall be documented.
  ⟨.duty, "This review", .yes, .no, "be documented", [], (.fact "be documented"), .review, 16024⟩
]
def art880 : Article := ⟨880,"103 CMR 430.19",art880p0⟩

-- 103 CMR 430.20 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art881p0 : Array Rule := #[
  -- Dismissed and not guilty disciplinary reports may be kept for the specific and exclusive purposes of research, officer training and statistical data.
  ⟨.permission, "Dismissed and not guilty disciplinary reports", .yes, .no, "be kept for the specific and exclusive purposes of research, officer training and statistical data", [], (.fact "be kept for the specific and exclusive purposes of research, officer training and statistical data"), .review, 16025⟩,
  -- Access to any and all of an inmate's disciplinary history by criminal justice and law enforcement agencies is permitted as authorized by law.
  ⟨.statement, "", .yes, .no, "Access to any and all of an inmate's disciplinary history by criminal justice and law enforcement agencies is permitted as authorized by law.", [], (.fact "Access to any and all of an inmate's disciplinary history by criminal justice and law enforcement agencies is permitted as authorized by law."), .nonoperative, 16026⟩
]
def art881 : Article := ⟨881,"103 CMR 430.20",art881p0⟩

-- 103 CMR 430.21 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art882p0 : Array Rule := #[
  -- When an inmate is placed in Restrictive Housing pending investigation for a possible disciplinary offense and/or pending adjudication of a charged disciplinary offense, such placements shall be governed by 103 CMR 423.00: Restrictive Housing.
  ⟨.duty, "such placements", (.fact "When an inmate is placed in Restrictive Housing pending investigation for a possible disciplinary offense and/or pending adjudication of a charged disciplinary offense"), .no, "be governed by 103 CMR 423.00: Restrictive Housing", [], (.fact "be governed by 103 CMR 423.00: Restrictive Housing"), .review, 16027⟩,
  -- If an inmate is subsequently found guilty of any offense arising from an incident which led to the inmate's placement in Restrictive Housing, the inmate shall receive credit for each day in Restrictive Housing against a resulting DDU or disciplinary detention sanction.
  ⟨.duty, "the inmate", (.fact "If an inmate is subsequently found guilty of any offense arising from an incident which led to the inmate's placement in Restrictive Housing"), .no, "receive credit for each day in Restrictive Housing against a resulting DDU or disciplinary detention sanction", [], (.fact "receive credit for each day in Restrictive Housing against a resulting DDU or disciplinary detention sanction"), .review, 16028⟩
]
def art882 : Article := ⟨882,"103 CMR 430.21",art882p0⟩

-- 103 CMR 430.22 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art883p0 : Array Rule := #[
  -- (1) An inmate may be placed in disciplinary detention only pursuant to a sanction recommended by a Hearing Officer and approved by an appellate authority if the inmate filed an appeal.
  ⟨.permission, "An inmate", (.fact "if the inmate filed an appeal"), .no, "be placed in disciplinary detention only pursuant to a sanction recommended by a Hearing Officer and approved by an appellate authority", [], (.fact "be placed in disciplinary detention only pursuant to a sanction recommended by a Hearing Officer and approved by an appellate authority"), .review, 16029⟩,
  -- Placement in disciplinary detention shall not occur until:
  ⟨.ban, "Placement in disciplinary detention", .yes, .no, "occur until", [], (.fact "occur until"), .review, 16030⟩,
  -- (a) the inmate has waived the right to appeal either through submitting a written waiver to the Disciplinary Officer or failure to file an appeal within the time prescribed in 103 CMR 430.18;
  ⟨.statement, "", .yes, .no, "(a) the inmate has waived the right to appeal either through submitting a written waiver to the Disciplinary Officer or failure to file an appeal within the time prescribed in 103 CMR 430.18;", [], (.fact "(a) the inmate has waived the right to appeal either through submitting a written waiver to the Disciplinary Officer or failure to file an appeal within the time prescribed in 103 CMR 430.18;"), .nonoperative, 16031⟩,
  -- or (b) the inmate's appeal has been decided against the inmate;
  ⟨.statement, "", .yes, .no, "or (b) the inmate's appeal has been decided against the inmate;", [], (.fact "or (b) the inmate's appeal has been decided against the inmate;"), .nonoperative, 16032⟩,
  -- or (c) the inmate has requested in writing to begin the disciplinary detention time notwith- tanding the fact that the appeal is pending.
  ⟨.statement, "", .yes, .no, "or (c) the inmate has requested in writing to begin the disciplinary detention time notwith- tanding the fact that the appeal is pending.", [], (.fact "or (c) the inmate has requested in writing to begin the disciplinary detention time notwith- tanding the fact that the appeal is pending."), .nonoperative, 16033⟩,
  -- (2) The Superintendent shall designate such person or persons as deemed appropriate to review the status of inmates who do not have a serious mental illness housed in disciplinary detention on a weekly basis.
  ⟨.duty, "The Superintendent", .yes, .no, "designate such person or persons as deemed appropriate to review the status of inmates who do not have a serious mental illness housed in disciplinary detention on a weekly basis", [], (.fact "designate such person or persons as deemed appropriate to review the status of inmates who do not have a serious mental illness housed in disciplinary detention on a weekly basis"), .review, 16034⟩,
  -- If an inmate in disciplinary detention has a serious mental illness, the inmate shall be reviewed as set forth in 103 CMR 430.31(1) through (6).
  ⟨.duty, "the inmate", (.fact "If an inmate in disciplinary detention has a serious mental illness"), .no, "be reviewed as set forth in 103 CMR 430.31(1) through (6)", [], (.fact "be reviewed as set forth in 103 CMR 430.31(1) through (6)"), .review, 16035⟩,
  -- Consistent with the safety of all staff and inmates, an SMI inmate on disciplinary detention status may be transferred to an outplacement such as a Secure Adjustment Unit or Secure Treatment Unit in accordance with the process set forth in 103 CMR 430.31(8).
  ⟨.permission, "Consistent with the safety of all staff and inmates, an SMI inmate on disciplinary detention status", .yes, .no, "be transferred to an outplacement such as a Secure Adjustment Unit or Secure Treatment Unit in accordance with the process set forth in 103 CMR 430.31(8)", [], (.fact "be transferred to an outplacement such as a Secure Adjustment Unit or Secure Treatment Unit in accordance with the process set forth in 103 CMR 430.31(8)"), .review, 16036⟩,
  -- (3) No inmate shall be retained in disciplinary detention continuously for more than 15 days for any one offense.
  ⟨.ban, "inmate", .yes, .no, "be retained in disciplinary detention continuously for more than 15 days for any one offense", [⟨"more than 15 days",.gt,15,1,"day"⟩], (.fact "be retained in disciplinary detention continuously for more than 15 days for any one offense"), .review, 16037⟩,
  -- No more than 30 days disciplinary detention shall be imposed on an inmate for all offenses arising out of the same or substantially connected incident(s), unless specifically authorized by the Commissioner.
  ⟨.ban, "more than 30 days disciplinary detention", .yes, (.fact "unless specifically authorized by the Commissioner"), "be imposed on an inmate for all offenses arising out of the same or substantially connected incident(s)", [⟨"No more than 30 days",.le,30,1,"day"⟩], (.fact "be imposed on an inmate for all offenses arising out of the same or substantially connected incident(s)"), .review, 16038⟩,
  -- No inmate shall, at any given time, be facing more than 30 days disciplinary detention time, unless for good cause specifically authorized in writing by the Commissioner.
  ⟨.ban, "inmate", .yes, (.fact "unless for good cause specifically authorized in writing by the Commissioner"), "at any given time, be facing more than 30 days disciplinary detention time", [⟨"more than 30 days",.gt,30,1,"day"⟩], (.fact "at any given time, be facing more than 30 days disciplinary detention time"), .review, 16039⟩,
  -- Each Superintendent may convert disciplinary detention to an equal amount of room/unit restriction based on operational needs of the facility.
  ⟨.permission, "Each Superintendent", .yes, .no, "convert disciplinary detention to an equal amount of room/unit restriction based on operational needs of the facility", [], (.fact "convert disciplinary detention to an equal amount of room/unit restriction based on operational needs of the facility"), .draft, 16040⟩,
  -- (4) Inmates placed in disciplinary detention shall be subject to the same limitations and programming requirements set forth in 103 CMR 430.32 and 103 CMR 430.33 for inmates in the DDU.
  ⟨.status, "Inmates placed in disciplinary detention", (.fact "subject to the same limitations and programming requirements set forth in 103 CMR 430.32 and 103 CMR 430.33 for inmates in the DDU"), .no, "shall be", [], (.fact "shall be"), .review, 16041⟩
]
def art883 : Article := ⟨883,"103 CMR 430.22",art883p0⟩

-- 103 CMR 430.23 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art884p0 : Array Rule := #[
  -- The procedural time limits set forth in 103 CMR 430.00, except for those set forth in 103 CMR 420.28 and 103 CMR 430.29, are directory and may be waived by the Superintendent, Commissioner or their designees for good cause and in writing.
  ⟨.permission, "The procedural time limits set forth in 103 CMR 430.00, are directory and", .yes, (.fact "except for those set forth in 103 CMR 420.28 and 103 CMR 430.29"), "be waived by the Superintendent, Commissioner or their designees for good cause and in writing", [], (.fact "be waived by the Superintendent, Commissioner or their designees for good cause and in writing"), .review, 16042⟩
]
def art884 : Article := ⟨884,"103 CMR 430.23",art884p0⟩

-- 103 CMR 430.24 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art885p0 : Array Rule := #[
  -- Category One. 1-1 Killing of another.
  ⟨.statement, "", .yes, .no, "Category One. 1-1 Killing of another.", [], (.fact "Category One. 1-1 Killing of another."), .nonoperative, 16043⟩,
  -- 1-2 Aggravated assault on a staff member, contract employee, member of the public, volunteer or animal.
  ⟨.statement, "", .yes, .no, "1-2 Aggravated assault on a staff member, contract employee, member of the public, volunteer or animal.", [], (.fact "1-2 Aggravated assault on a staff member, contract employee, member of the public, volunteer or animal."), .nonoperative, 16044⟩,
  -- 1-3 Aggravated assault of another inmate or parolee.
  ⟨.statement, "", .yes, .no, "1-3 Aggravated assault of another inmate or parolee.", [], (.fact "1-3 Aggravated assault of another inmate or parolee."), .nonoperative, 16045⟩,
  -- 1-4 Aggravated assault on a visitor.
  ⟨.statement, "", .yes, .no, "1-4 Aggravated assault on a visitor.", [], (.fact "1-4 Aggravated assault on a visitor."), .nonoperative, 16046⟩,
  -- 1-5 Taking or holding any person hostage.
  ⟨.statement, "", .yes, .no, "1-5 Taking or holding any person hostage.", [], (.fact "1-5 Taking or holding any person hostage."), .nonoperative, 16047⟩,
  -- 1-6 Escape or attempted escape. 1-7 Possession, manufacture, or introduction of an explosive device or any ammunition, or any components of an explosive device or ammunition.
  ⟨.statement, "", .yes, .no, "1-6 Escape or attempted escape. 1-7 Possession, manufacture, or introduction of an explosive device or any ammunition, or any components of an explosive device or ammunition.", [], (.fact "1-6 Escape or attempted escape. 1-7 Possession, manufacture, or introduction of an explosive device or any ammunition, or any components of an explosive device or ammunition."), .nonoperative, 16048⟩,
  -- 1-8 Possession, manufacture, or introduction of any gun, firearm, weapon, sharpened instrument, knife or poison of any component thereof.
  ⟨.statement, "", .yes, .no, "1-8 Possession, manufacture, or introduction of any gun, firearm, weapon, sharpened instrument, knife or poison of any component thereof.", [], (.fact "1-8 Possession, manufacture, or introduction of any gun, firearm, weapon, sharpened instrument, knife or poison of any component thereof."), .nonoperative, 16049⟩,
  -- 1-9 Sexual assault on a staff member, contract employee, member of the public, or volunteer.
  ⟨.statement, "", .yes, .no, "1-9 Sexual assault on a staff member, contract employee, member of the public, or volunteer.", [], (.fact "1-9 Sexual assault on a staff member, contract employee, member of the public, or volunteer."), .nonoperative, 16050⟩,
  -- 1-10 Sexual assault or sexual abuse of another inmate.
  ⟨.statement, "", .yes, .no, "1-10 Sexual assault or sexual abuse of another inmate.", [], (.fact "1-10 Sexual assault or sexual abuse of another inmate."), .nonoperative, 16051⟩,
  -- 1-11 Sexual assault on a visitor. 1-12 Rioting.
  ⟨.statement, "", .yes, .no, "1-11 Sexual assault on a visitor. 1-12 Rioting.", [], (.fact "1-11 Sexual assault on a visitor. 1-12 Rioting."), .nonoperative, 16052⟩,
  -- 1-13 Inciting others to riot or inciting other inmates to participate in a major group demonstration within any institution.
  ⟨.statement, "", .yes, .no, "1-13 Inciting others to riot or inciting other inmates to participate in a major group demonstration within any institution.", [], (.fact "1-13 Inciting others to riot or inciting other inmates to participate in a major group demonstration within any institution."), .nonoperative, 16053⟩,
  -- 1-14 Setting a fire, using or placing a bomb or incendiary device.
  ⟨.statement, "", .yes, .no, "1-14 Setting a fire, using or placing a bomb or incendiary device.", [], (.fact "1-14 Setting a fire, using or placing a bomb or incendiary device."), .nonoperative, 16054⟩,
  -- 1-15 Introduction, distribution or transfer of any narcotic, controlled substance, illegal drug, unauthorized drug or drug paraphernalia.
  ⟨.statement, "", .yes, .no, "1-15 Introduction, distribution or transfer of any narcotic, controlled substance, illegal drug, unauthorized drug or drug paraphernalia.", [], (.fact "1-15 Introduction, distribution or transfer of any narcotic, controlled substance, illegal drug, unauthorized drug or drug paraphernalia."), .nonoperative, 16055⟩,
  -- 1-16 Engaging in or inciting an organized work stoppage.
  ⟨.statement, "", .yes, .no, "1-16 Engaging in or inciting an organized work stoppage.", [], (.fact "1-16 Engaging in or inciting an organized work stoppage."), .nonoperative, 16056⟩,
  -- 1-17 Fighting with, assaulting or threatening another person, due to security threat group activities or gang activities.
  ⟨.statement, "", .yes, .no, "1-17 Fighting with, assaulting or threatening another person, due to security threat group activities or gang activities.", [], (.fact "1-17 Fighting with, assaulting or threatening another person, due to security threat group activities or gang activities."), .nonoperative, 16057⟩,
  -- 1-18 Engaging, encouraging, recruiting or pressuring others to engage in security threat group activities.
  ⟨.statement, "", .yes, .no, "1-18 Engaging, encouraging, recruiting or pressuring others to engage in security threat group activities.", [], (.fact "1-18 Engaging, encouraging, recruiting or pressuring others to engage in security threat group activities."), .nonoperative, 16058⟩,
  -- 1-19 Fighting with or assaulting any person in an area designated for visiting, while visits are occurring.
  ⟨.statement, "", .yes, .no, "1-19 Fighting with or assaulting any person in an area designated for visiting, while visits are occurring.", [], (.fact "1-19 Fighting with or assaulting any person in an area designated for visiting, while visits are occurring."), .nonoperative, 16059⟩,
  -- 1-20 Attempting to commit any of the above offenses, making plans to commit any of the above offenses or aiding another person to commit any of the above offenses shall be considered the same as the commission of the offense itself.
  ⟨.construction, "1-20 Attempting to commit any of the above offenses, making plans to commit any of the above offenses or aiding another person to commit any of the above offenses", .yes, .no, "be considered the same as the commission of the offense itself", [], (.fact "be considered the same as the commission of the offense itself"), .review, 16060⟩,
  -- Category Two. 2-1 Unauthorized possession of items or material likely to be used in an escape.
  ⟨.statement, "", .yes, .no, "Category Two. 2-1 Unauthorized possession of items or material likely to be used in an escape.", [], (.fact "Category Two. 2-1 Unauthorized possession of items or material likely to be used in an escape."), .nonoperative, 16061⟩,
  -- 2-2 Causing a valid threat of transmission of a contagious disease to any person due to intentional or reckless action.
  ⟨.statement, "", .yes, .no, "2-2 Causing a valid threat of transmission of a contagious disease to any person due to intentional or reckless action.", [], (.fact "2-2 Causing a valid threat of transmission of a contagious disease to any person due to intentional or reckless action."), .nonoperative, 16062⟩,
  -- 2-3 Assault on a staff member, contract employee, member of the public, volunteer, or animal.
  ⟨.statement, "", .yes, .no, "2-3 Assault on a staff member, contract employee, member of the public, volunteer, or animal.", [], (.fact "2-3 Assault on a staff member, contract employee, member of the public, volunteer, or animal."), .nonoperative, 16063⟩,
  -- 2-4 Assault on another inmate or parolee.
  ⟨.statement, "", .yes, .no, "2-4 Assault on another inmate or parolee.", [], (.fact "2-4 Assault on another inmate or parolee."), .nonoperative, 16064⟩,
  -- 2-5 Assault on a visitor. 2-6 Making a bomb threat, or using a hoax device, or a hoax substance.
  ⟨.statement, "", .yes, .no, "2-5 Assault on a visitor. 2-6 Making a bomb threat, or using a hoax device, or a hoax substance.", [], (.fact "2-5 Assault on a visitor. 2-6 Making a bomb threat, or using a hoax device, or a hoax substance."), .nonoperative, 16065⟩,
  -- 2-7 Fighting with any person. 2-8 Refusing to submit to urinalysis, breathalyzer, or other standard sobriety test or altering or interfering with any such test, or failing to provide a urine sample when ordered to do so by a staff member without medical or mental health justification.
  ⟨.statement, "", .yes, .no, "2-7 Fighting with any person. 2-8 Refusing to submit to urinalysis, breathalyzer, or other standard sobriety test or altering or interfering with any such test, or failing to provide a urine sample when ordered to do so by a staff member without medical or mental health justification.", [], (.fact "2-7 Fighting with any person. 2-8 Refusing to submit to urinalysis, breathalyzer, or other standard sobriety test or altering or interfering with any such test, or failing to provide a urine sample when ordered to do so by a staff member without medical or mental health justification."), .nonoperative, 16066⟩
]
def art885p1 : Array Rule := #[
  -- 2-9 Refusing or failing to submit to testing required by statute, or order, such as DNA blood tests, when ordered to do so by a staff member.
  ⟨.statement, "", .yes, .no, "2-9 Refusing or failing to submit to testing required by statute, or order, such as DNA blood tests, when ordered to do so by a staff member.", [], (.fact "2-9 Refusing or failing to submit to testing required by statute, or order, such as DNA blood tests, when ordered to do so by a staff member."), .nonoperative, 16067⟩,
  -- 2-10 Engaging in or inciting a group demonstration inside the correctional institution or a hunger strike inside the correctional institution.
  ⟨.statement, "", .yes, .no, "2-10 Engaging in or inciting a group demonstration inside the correctional institution or a hunger strike inside the correctional institution.", [], (.fact "2-10 Engaging in or inciting a group demonstration inside the correctional institution or a hunger strike inside the correctional institution."), .nonoperative, 16068⟩,
  -- 2-11 Unauthorized use or possession of drugs, narcotics, illegal drugs, unauthorized drugs or drug paraphernalia.
  ⟨.statement, "", .yes, .no, "2-11 Unauthorized use or possession of drugs, narcotics, illegal drugs, unauthorized drugs or drug paraphernalia.", [], (.fact "2-11 Unauthorized use or possession of drugs, narcotics, illegal drugs, unauthorized drugs or drug paraphernalia."), .nonoperative, 16069⟩,
  -- 2-12 Possession, manufacture or introduction of unauthorized keys.
  ⟨.statement, "", .yes, .no, "2-12 Possession, manufacture or introduction of unauthorized keys.", [], (.fact "2-12 Possession, manufacture or introduction of unauthorized keys."), .nonoperative, 16070⟩,
  -- 2-13 Indecent exposure, or masturbating in the view of another person.
  ⟨.statement, "", .yes, .no, "2-13 Indecent exposure, or masturbating in the view of another person.", [], (.fact "2-13 Indecent exposure, or masturbating in the view of another person."), .nonoperative, 16071⟩,
  -- 2-14 Receiving test results indicating the presence of unauthorized drugs, alcohol or other intoxicants.
  ⟨.statement, "", .yes, .no, "2-14 Receiving test results indicating the presence of unauthorized drugs, alcohol or other intoxicants.", [], (.fact "2-14 Receiving test results indicating the presence of unauthorized drugs, alcohol or other intoxicants."), .nonoperative, 16072⟩,
  -- 2-15 Interfering with staff members, medical personnel, firefighters, or law enforcement personnel in the performance of their duties during an emergency.
  ⟨.statement, "", .yes, .no, "2-15 Interfering with staff members, medical personnel, firefighters, or law enforcement personnel in the performance of their duties during an emergency.", [], (.fact "2-15 Interfering with staff members, medical personnel, firefighters, or law enforcement personnel in the performance of their duties during an emergency."), .nonoperative, 16073⟩,
  -- 2-16 Tampering with, damaging, blocking or interfering with any locking or security device or window.
  ⟨.statement, "", .yes, .no, "2-16 Tampering with, damaging, blocking or interfering with any locking or security device or window.", [], (.fact "2-16 Tampering with, damaging, blocking or interfering with any locking or security device or window."), .nonoperative, 16074⟩,
  -- 2-17 Impersonating any staff member, contract employee, volunteer or visitor.
  ⟨.statement, "", .yes, .no, "2-17 Impersonating any staff member, contract employee, volunteer or visitor.", [], (.fact "2-17 Impersonating any staff member, contract employee, volunteer or visitor."), .nonoperative, 16075⟩,
  -- 2-18 Causing an inaccurate count by means of unauthorized absence, hiding, concealing oneself or other form of deception or distraction.
  ⟨.definition, "2-18 Causing an inaccurate count by", .yes, .no, "of unauthorized absence, hiding, concealing oneself or other form of deception or distraction", [], (.fact "of unauthorized absence, hiding, concealing oneself or other form of deception or distraction"), .review, 16076⟩,
  -- 2-19 Possessing, making, introducing or transferring intoxicants and alcohol, or possession of ingredients, equipment, formula, or instructions that are used in making intoxicants and alcohol.
  ⟨.statement, "", .yes, .no, "2-19 Possessing, making, introducing or transferring intoxicants and alcohol, or possession of ingredients, equipment, formula, or instructions that are used in making intoxicants and alcohol.", [], (.fact "2-19 Possessing, making, introducing or transferring intoxicants and alcohol, or possession of ingredients, equipment, formula, or instructions that are used in making intoxicants and alcohol."), .nonoperative, 16077⟩,
  -- 2-20 Possession of the clothing of a staff member or contract employee, or visitor.
  ⟨.statement, "", .yes, .no, "2-20 Possession of the clothing of a staff member or contract employee, or visitor.", [], (.fact "2-20 Possession of the clothing of a staff member or contract employee, or visitor."), .nonoperative, 16078⟩,
  -- 2-21 Causing injury to another person by resisting orders, resisting forced movement or physical efforts to restrain.
  ⟨.statement, "", .yes, .no, "2-21 Causing injury to another person by resisting orders, resisting forced movement or physical efforts to restrain.", [], (.fact "2-21 Causing injury to another person by resisting orders, resisting forced movement or physical efforts to restrain."), .nonoperative, 16079⟩,
  -- 2-22 Making a false fire alarm or tampering with, damaging, blocking or interfering with firealarms, fire extinguishers, fire hoses, fire exits, or other fire fighting equipment or devices.
  ⟨.statement, "", .yes, .no, "2-22 Making a false fire alarm or tampering with, damaging, blocking or interfering with firealarms, fire extinguishers, fire hoses, fire exits, or other fire fighting equipment or devices.", [], (.fact "2-22 Making a false fire alarm or tampering with, damaging, blocking or interfering with firealarms, fire extinguishers, fire hoses, fire exits, or other fire fighting equipment or devices."), .nonoperative, 16080⟩,
  -- 2-23 Counterfeiting, committing forgery, altering or unauthorized reproduction of any document, article of identification, money, security, or official paper.
  ⟨.statement, "", .yes, .no, "2-23 Counterfeiting, committing forgery, altering or unauthorized reproduction of any document, article of identification, money, security, or official paper.", [], (.fact "2-23 Counterfeiting, committing forgery, altering or unauthorized reproduction of any document, article of identification, money, security, or official paper."), .nonoperative, 16081⟩,
  -- 2-24 Conduct which interferes with the security or orderly running of the institution.
  ⟨.statement, "", .yes, .no, "2-24 Conduct which interferes with the security or orderly running of the institution.", [], (.fact "2-24 Conduct which interferes with the security or orderly running of the institution."), .nonoperative, 16082⟩,
  -- 2-25 Wearing or displaying colors or any type of emblem, insignia or logo suggesting possible membership or affiliation with a gang, group party or other association whenever such wearing or display may, when the Superintendent has reasonable cause to believe, pose a threat to the security, good order or safety of the institution.
  ⟨.permission, "2-25 Wearing or displaying colors or any type of emblem, insignia or logo suggesting possible membership or affiliation with a gang, group party or other association", (.both (.fact "whenever such wearing or display") (.fact "when the Superintendent has reasonable cause to believe")), .no, "pose a threat to the security, good order or safety of the institution", [], (.fact "pose a threat to the security, good order or safety of the institution"), .review, 16083⟩,
  -- 2-26 Possessing, wearing or using security threat group paraphernalia or photographs.
  ⟨.statement, "", .yes, .no, "2-26 Possessing, wearing or using security threat group paraphernalia or photographs.", [], (.fact "2-26 Possessing, wearing or using security threat group paraphernalia or photographs."), .nonoperative, 16084⟩,
  -- 2-27 Failure to timely report to a location or program assignment resulting in a declaration of escape status.
  ⟨.statement, "", .yes, .no, "2-27 Failure to timely report to a location or program assignment resulting in a declaration of escape status.", [], (.fact "2-27 Failure to timely report to a location or program assignment resulting in a declaration of escape status."), .nonoperative, 16085⟩,
  -- 2-28 Distribution or sale of tobacco.
  ⟨.statement, "", .yes, .no, "2-28 Distribution or sale of tobacco.", [], (.fact "2-28 Distribution or sale of tobacco."), .nonoperative, 16086⟩,
  -- 2-29 Engaging in intimate acts and/or sexual acts with another.
  ⟨.statement, "", .yes, .no, "2-29 Engaging in intimate acts and/or sexual acts with another.", [], (.fact "2-29 Engaging in intimate acts and/or sexual acts with another."), .nonoperative, 16087⟩,
  -- 2-30 Stalking. 2-31 Possession of a cell phone, unauthorized electronic device, or paraphernalia for a cell phone or unauthorized electronic device, regardless of whether the cell phone/device is operable.
  ⟨.statement, "", .yes, .no, "2-30 Stalking. 2-31 Possession of a cell phone, unauthorized electronic device, or paraphernalia for a cell phone or unauthorized electronic device, regardless of whether the cell phone/device is operable.", [], (.fact "2-30 Stalking. 2-31 Possession of a cell phone, unauthorized electronic device, or paraphernalia for a cell phone or unauthorized electronic device, regardless of whether the cell phone/device is operable."), .nonoperative, 16088⟩,
  -- 2-32 Attempting to commit any of the above offenses, making plans to commit any of the above offenses or aiding another person to commit any of the above offenses shall be considered the same as the commission of the offense itself.
  ⟨.construction, "2-32 Attempting to commit any of the above offenses, making plans to commit any of the above offenses or aiding another person to commit any of the above offenses", .yes, .no, "be considered the same as the commission of the offense itself", [], (.fact "be considered the same as the commission of the offense itself"), .review, 16089⟩,
  -- Category Three. 3-1 Lying to or providing false information to a staff member.
  ⟨.statement, "", .yes, .no, "Category Three. 3-1 Lying to or providing false information to a staff member.", [], (.fact "Category Three. 3-1 Lying to or providing false information to a staff member."), .nonoperative, 16090⟩
]
def art885p2 : Array Rule := #[
  -- 3-2 Receipt or possession of contraband of items not authorized for retention by inmates.
  ⟨.statement, "", .yes, .no, "3-2 Receipt or possession of contraband of items not authorized for retention by inmates.", [], (.fact "3-2 Receipt or possession of contraband of items not authorized for retention by inmates."), .nonoperative, 16091⟩,
  -- 3-3 Reserved for Future Use. 3-4 Threatening another with bodily harm or with any offense against another person, their property or their family.
  ⟨.statement, "", .yes, .no, "3-3 Reserved for Future Use. 3-4 Threatening another with bodily harm or with any offense against another person, their property or their family.", [], (.fact "3-3 Reserved for Future Use. 3-4 Threatening another with bodily harm or with any offense against another person, their property or their family."), .nonoperative, 16092⟩,
  -- 3-5 Refusing a direct order by any staff member.
  ⟨.statement, "", .yes, .no, "3-5 Refusing a direct order by any staff member.", [], (.fact "3-5 Refusing a direct order by any staff member."), .nonoperative, 16093⟩,
  -- 3-6 Impersonating another inmate. 3-7 Refusing a transfer to another institution.
  ⟨.statement, "", .yes, .no, "3-6 Impersonating another inmate. 3-7 Refusing a transfer to another institution.", [], (.fact "3-6 Impersonating another inmate. 3-7 Refusing a transfer to another institution."), .nonoperative, 16094⟩,
  -- 3-8 Extortion, blackmail, or demanding or receiving money or anything of value in return for protection against others, or under threat of informing.
  ⟨.statement, "", .yes, .no, "3-8 Extortion, blackmail, or demanding or receiving money or anything of value in return for protection against others, or under threat of informing.", [], (.fact "3-8 Extortion, blackmail, or demanding or receiving money or anything of value in return for protection against others, or under threat of informing."), .nonoperative, 16095⟩,
  -- 3-9 Throwing objects, materials, substances, or spitting at another.
  ⟨.statement, "", .yes, .no, "3-9 Throwing objects, materials, substances, or spitting at another.", [], (.fact "3-9 Throwing objects, materials, substances, or spitting at another."), .nonoperative, 16096⟩,
  -- 3-10 Theft of property or possession of stolen property.
  ⟨.statement, "", .yes, .no, "3-10 Theft of property or possession of stolen property.", [], (.fact "3-10 Theft of property or possession of stolen property."), .nonoperative, 16097⟩,
  -- 3-11 Unauthorized accumulation/misuse of prescribed medication.
  ⟨.statement, "", .yes, .no, "3-11 Unauthorized accumulation/misuse of prescribed medication.", [], (.fact "3-11 Unauthorized accumulation/misuse of prescribed medication."), .nonoperative, 16098⟩,
  -- 3-12 Possession, manufacture, or introduction of an unauthorized tool.
  ⟨.statement, "", .yes, .no, "3-12 Possession, manufacture, or introduction of an unauthorized tool.", [], (.fact "3-12 Possession, manufacture, or introduction of an unauthorized tool."), .nonoperative, 16099⟩,
  -- 3-13 Organizing or participating in an unauthorized group activity or meeting inside the correctional institution.
  ⟨.statement, "", .yes, .no, "3-13 Organizing or participating in an unauthorized group activity or meeting inside the correctional institution.", [], (.fact "3-13 Organizing or participating in an unauthorized group activity or meeting inside the correctional institution."), .nonoperative, 16100⟩,
  -- 3-14 Giving, selling, borrowing, lending, or trading money or anything of value to, or accepting or purchasing money or anything of value from another inmate or an inmate's friend(s) or family.
  ⟨.statement, "", .yes, .no, "3-14 Giving, selling, borrowing, lending, or trading money or anything of value to, or accepting or purchasing money or anything of value from another inmate or an inmate's friend(s) or family.", [], (.fact "3-14 Giving, selling, borrowing, lending, or trading money or anything of value to, or accepting or purchasing money or anything of value from another inmate or an inmate's friend(s) or family."), .nonoperative, 16101⟩,
  -- 3-15 Flooding a cell or other area of the institution.
  ⟨.statement, "", .yes, .no, "3-15 Flooding a cell or other area of the institution.", [], (.fact "3-15 Flooding a cell or other area of the institution."), .nonoperative, 16102⟩,
  -- 3-16 Refusing a cell or housing assignment.
  ⟨.statement, "", .yes, .no, "3-16 Refusing a cell or housing assignment.", [], (.fact "3-16 Refusing a cell or housing assignment."), .nonoperative, 16103⟩,
  -- 3-17 Causing an individual to be penalized or proceeded against by providing false information.
  ⟨.statement, "", .yes, .no, "3-17 Causing an individual to be penalized or proceeded against by providing false information.", [], (.fact "3-17 Causing an individual to be penalized or proceeded against by providing false information."), .nonoperative, 16104⟩,
  -- 3-18 Gambling and/or possession of gambling paraphernalia.
  ⟨.statement, "", .yes, .no, "3-18 Gambling and/or possession of gambling paraphernalia.", [], (.fact "3-18 Gambling and/or possession of gambling paraphernalia."), .nonoperative, 16105⟩,
  -- 3-19 Giving, receiving or offering any person a bribe or anything of value for an unauthorized favor or service.
  ⟨.statement, "", .yes, .no, "3-19 Giving, receiving or offering any person a bribe or anything of value for an unauthorized favor or service.", [], (.fact "3-19 Giving, receiving or offering any person a bribe or anything of value for an unauthorized favor or service."), .nonoperative, 16106⟩,
  -- 3-20 Receiving a tattoo while incarcerated, tattooing another, or possessing tattoo paraphernalia and/or body piercing.
  ⟨.statement, "", .yes, .no, "3-20 Receiving a tattoo while incarcerated, tattooing another, or possessing tattoo paraphernalia and/or body piercing.", [], (.fact "3-20 Receiving a tattoo while incarcerated, tattooing another, or possessing tattoo paraphernalia and/or body piercing."), .nonoperative, 16107⟩,
  -- 3-21 Fraud, embezzlement, or obtaining goods, services, money or anything of value under false pretense.
  ⟨.statement, "", .yes, .no, "3-21 Fraud, embezzlement, or obtaining goods, services, money or anything of value under false pretense.", [], (.fact "3-21 Fraud, embezzlement, or obtaining goods, services, money or anything of value under false pretense."), .nonoperative, 16108⟩,
  -- 3-22 Creating an emergency by feigning illness or injury.
  ⟨.statement, "", .yes, .no, "3-22 Creating an emergency by feigning illness or injury.", [], (.fact "3-22 Creating an emergency by feigning illness or injury."), .nonoperative, 16109⟩,
  -- 3-23 Possession of tobacco products and/or an incendiary device.
  ⟨.statement, "", .yes, .no, "3-23 Possession of tobacco products and/or an incendiary device.", [], (.fact "3-23 Possession of tobacco products and/or an incendiary device."), .nonoperative, 16110⟩,
  -- 3-24 Being out of place or in an unauthorized area outside of the inmate's unit.
  ⟨.statement, "", .yes, .no, "3-24 Being out of place or in an unauthorized area outside of the inmate's unit.", [], (.fact "3-24 Being out of place or in an unauthorized area outside of the inmate's unit."), .nonoperative, 16111⟩,
  -- 3-25 Communicating, directly or indirectly with any staff member, contract employee, volunteer or their relatives at their home addresses, home telephone numbers, email addresses, social media accounts or for non-official business.
  ⟨.statement, "", .yes, .no, "3-25 Communicating, directly or indirectly with any staff member, contract employee, volunteer or their relatives at their home addresses, home telephone numbers, email addresses, social media accounts or for non-official business.", [], (.fact "3-25 Communicating, directly or indirectly with any staff member, contract employee, volunteer or their relatives at their home addresses, home telephone numbers, email addresses, social media accounts or for non-official business."), .nonoperative, 16112⟩,
  -- 3-26 Use of obscene, abusive or insolent language or gesture.
  ⟨.statement, "", .yes, .no, "3-26 Use of obscene, abusive or insolent language or gesture.", [], (.fact "3-26 Use of obscene, abusive or insolent language or gesture."), .nonoperative, 16113⟩,
  -- 3-27 Conduct which disrupts the normal operation of the facility or unit.
  ⟨.statement, "", .yes, .no, "3-27 Conduct which disrupts the normal operation of the facility or unit.", [], (.fact "3-27 Conduct which disrupts the normal operation of the facility or unit."), .nonoperative, 16114⟩
]
def art885p3 : Array Rule := #[
  -- 3-28 Possession of an altered appliance.
  ⟨.statement, "", .yes, .no, "3-28 Possession of an altered appliance.", [], (.fact "3-28 Possession of an altered appliance."), .nonoperative, 16115⟩,
  -- 3-29 Engaging in an unauthorized visit while on a community work crew or a pre-release work assignment.
  ⟨.statement, "", .yes, .no, "3-29 Engaging in an unauthorized visit while on a community work crew or a pre-release work assignment.", [], (.fact "3-29 Engaging in an unauthorized visit while on a community work crew or a pre-release work assignment."), .nonoperative, 16116⟩,
  -- 3-30 Attempting to commit any of the above offenses, making plans to commit any of the above offenses or aiding another person to commit any of the above offenses shall be considered the same as the commission of the offense itself.
  ⟨.construction, "3-30 Attempting to commit any of the above offenses, making plans to commit any of the above offenses or aiding another person to commit any of the above offenses", .yes, .no, "be considered the same as the commission of the offense itself", [], (.fact "be considered the same as the commission of the offense itself"), .review, 16117⟩,
  -- Category Four. 4-1 Receipt or possession of contraband.
  ⟨.statement, "", .yes, .no, "Category Four. 4-1 Receipt or possession of contraband.", [], (.fact "Category Four. 4-1 Receipt or possession of contraband."), .nonoperative, 16118⟩,
  -- 4-2 Mutilating, defacing or destroying state property or the property of another person.
  ⟨.statement, "", .yes, .no, "4-2 Mutilating, defacing or destroying state property or the property of another person.", [], (.fact "4-2 Mutilating, defacing or destroying state property or the property of another person."), .nonoperative, 16119⟩,
  -- 4-3 Unauthorized possession of money or other negotiable items.
  ⟨.statement, "", .yes, .no, "4-3 Unauthorized possession of money or other negotiable items.", [], (.fact "4-3 Unauthorized possession of money or other negotiable items."), .nonoperative, 16120⟩,
  -- 4-4 Use of mail or telephone in violation of established rules or regulations.
  ⟨.statement, "", .yes, .no, "4-4 Use of mail or telephone in violation of established rules or regulations.", [], (.fact "4-4 Use of mail or telephone in violation of established rules or regulations."), .nonoperative, 16121⟩,
  -- 4-5 Telephoning or sending written communications to any person contrary to previous written warnings and/or documented disciplinary action.
  ⟨.statement, "", .yes, .no, "4-5 Telephoning or sending written communications to any person contrary to previous written warnings and/or documented disciplinary action.", [], (.fact "4-5 Telephoning or sending written communications to any person contrary to previous written warnings and/or documented disciplinary action."), .nonoperative, 16122⟩,
  -- 4-6 Possession of any photographic, or hand drawn material and/or unauthorized publication that depicts sexually explicit acts, and/or nudity.
  ⟨.statement, "", .yes, .no, "4-6 Possession of any photographic, or hand drawn material and/or unauthorized publication that depicts sexually explicit acts, and/or nudity.", [], (.fact "4-6 Possession of any photographic, or hand drawn material and/or unauthorized publication that depicts sexually explicit acts, and/or nudity."), .nonoperative, 16123⟩,
  -- 4-7 Reserved for Future Use. 4-8 Misuse or waste of issued supplies, goods, services, or property.
  ⟨.statement, "", .yes, .no, "4-7 Reserved for Future Use. 4-8 Misuse or waste of issued supplies, goods, services, or property.", [], (.fact "4-7 Reserved for Future Use. 4-8 Misuse or waste of issued supplies, goods, services, or property."), .nonoperative, 16124⟩,
  -- 4-9 Failure to maintain acceptable hygiene.
  ⟨.statement, "", .yes, .no, "4-9 Failure to maintain acceptable hygiene.", [], (.fact "4-9 Failure to maintain acceptable hygiene."), .nonoperative, 16125⟩,
  -- 4-10 Failure to maintain acceptable hygiene or appearance of a housing area.
  ⟨.statement, "", .yes, .no, "4-10 Failure to maintain acceptable hygiene or appearance of a housing area.", [], (.fact "4-10 Failure to maintain acceptable hygiene or appearance of a housing area."), .nonoperative, 16126⟩,
  -- 4-11 Violating any departmental rule or regulation, or any other rule, regulation, or condition of an institution or community based program.
  ⟨.statement, "", .yes, .no, "4-11 Violating any departmental rule or regulation, or any other rule, regulation, or condition of an institution or community based program.", [], (.fact "4-11 Violating any departmental rule or regulation, or any other rule, regulation, or condition of an institution or community based program."), .nonoperative, 16127⟩,
  -- 4-12 Failure to comply with standing count procedures.
  ⟨.statement, "", .yes, .no, "4-12 Failure to comply with standing count procedures.", [], (.fact "4-12 Failure to comply with standing count procedures."), .nonoperative, 16128⟩,
  -- 4-13 Being out of place or an unauthorized area within a unit.
  ⟨.statement, "", .yes, .no, "4-13 Being out of place or an unauthorized area within a unit.", [], (.fact "4-13 Being out of place or an unauthorized area within a unit."), .nonoperative, 16129⟩,
  -- 4-14 Reserved for Future Use. 4-15 Attempting to commit any of the above offenses, making plans to commit any of the above offenses or aiding another person to commit any of the above offenses shall be considered the same as the commission of the offense itself.
  ⟨.construction, "4-14 Reserved for Future Use. 4-15 Attempting to commit any of the above offenses, making plans to commit any of the above offenses or aiding another person to commit any of the above offenses", .yes, .no, "be considered the same as the commission of the offense itself", [], (.fact "be considered the same as the commission of the offense itself"), .review, 16130⟩
]
def art885 : Article := ⟨885,"103 CMR 430.24",((art885p0 ++ art885p1) ++ (art885p2 ++ art885p3))⟩

-- 103 CMR 430.25 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art886p0 : Array Rule := #[
  -- (1) Sanctions for each Category 1 offense are as follows:
  ⟨.statement, "", .yes, .no, "(1) Sanctions for each Category 1 offense are as follows:", [], (.fact "(1) Sanctions for each Category 1 offense are as follows:"), .nonoperative, 16131⟩,
  -- (a) Loss of statutory good time, not to exceed 360 days loss for all charges arising out of any one incident or substantially related incidents;
  ⟨.statement, "", .yes, .no, "(a) Loss of statutory good time, not to exceed 360 days loss for all charges arising out of any one incident or substantially related incidents;", [⟨"not to exceed 360 days",.le,360,1,"day"⟩], (.fact "(a) Loss of statutory good time, not to exceed 360 days loss for all charges arising out of any one incident or substantially related incidents;"), .nonoperative, 16132⟩,
  -- (b) Disciplinary Detention for up to 15 days;
  ⟨.statement, "", .yes, .no, "(b) Disciplinary Detention for up to 15 days;", [], (.fact "(b) Disciplinary Detention for up to 15 days;"), .nonoperative, 16133⟩,
  -- (c) 60-120 days loss of a privilege including, but not limited to, one of the following: television, radio, multi-media player, personal tablet, canteen, either visits or phone privileges, hot pots, and leisure programs;
  ⟨.statement, "", .yes, .no, "(c) 60-120 days loss of a privilege including, but not limited to, one of the following: television, radio, multi-media player, personal tablet, canteen, either visits or phone privileges, hot pots, and leisure programs;", [], (.fact "(c) 60-120 days loss of a privilege including, but not limited to, one of the following: television, radio, multi-media player, personal tablet, canteen, either visits or phone privileges, hot pots, and leisure programs;"), .nonoperative, 16134⟩,
  -- (d) Cell or housing restriction for up to 20 days;
  ⟨.statement, "", .yes, .no, "(d) Cell or housing restriction for up to 20 days;", [], (.fact "(d) Cell or housing restriction for up to 20 days;"), .nonoperative, 16135⟩,
  -- and (e) Restitution. (f) Referral to the DDU for a period not to exceed ten years for all violations arising out of one incident or substantially related incidents;
  ⟨.statement, "", .yes, .no, "and (e) Restitution. (f) Referral to the DDU for a period not to exceed ten years for all violations arising out of one incident or substantially related incidents;", [⟨"not to exceed ten years",.le,10,1,"year"⟩], (.fact "and (e) Restitution. (f) Referral to the DDU for a period not to exceed ten years for all violations arising out of one incident or substantially related incidents;"), .nonoperative, 16136⟩,
  -- No more than one sanction (excluding restitution) shall be imposed per offense and no more than five sanctions (excluding restitution) may be imposed for all offenses arising out of any one or substantially related incidents in which the highest offense(s) alleged is from Category 1.
  ⟨.ban, "more than one sanction (excluding restitution)", .yes, .no, "be imposed per offense and no more than five sanctions (excluding restitution) may be imposed for all offenses arising out of any one or substantially related incidents in which the highest offense(s) alleged is from Category 1", [], (.fact "be imposed per offense and no more than five sanctions (excluding restitution) may be imposed for all offenses arising out of any one or substantially related incidents in which the highest offense(s) alleged is from Category 1"), .review, 16137⟩,
  -- (2) Sanctions for each Category 2 offenses are as follows:
  ⟨.statement, "", .yes, .no, "(2) Sanctions for each Category 2 offenses are as follows:", [], (.fact "(2) Sanctions for each Category 2 offenses are as follows:"), .nonoperative, 16138⟩,
  -- (a) Loss of statutory good time, not to exceed 180 days loss for all charges arising out of any one incident or substantially related incidents;
  ⟨.statement, "", .yes, .no, "(a) Loss of statutory good time, not to exceed 180 days loss for all charges arising out of any one incident or substantially related incidents;", [⟨"not to exceed 180 days",.le,180,1,"day"⟩], (.fact "(a) Loss of statutory good time, not to exceed 180 days loss for all charges arising out of any one incident or substantially related incidents;"), .nonoperative, 16139⟩,
  -- (b) Disciplinary Detention for up to 15 days;
  ⟨.statement, "", .yes, .no, "(b) Disciplinary Detention for up to 15 days;", [], (.fact "(b) Disciplinary Detention for up to 15 days;"), .nonoperative, 16140⟩,
  -- (c) 30-90 days loss of a privilege including, but not limited to, one of the following: television, radio, multi-media player, personal tablet, canteen, either visits or phone privileges, hot pots, and leisure programs;
  ⟨.statement, "", .yes, .no, "(c) 30-90 days loss of a privilege including, but not limited to, one of the following: television, radio, multi-media player, personal tablet, canteen, either visits or phone privileges, hot pots, and leisure programs;", [], (.fact "(c) 30-90 days loss of a privilege including, but not limited to, one of the following: television, radio, multi-media player, personal tablet, canteen, either visits or phone privileges, hot pots, and leisure programs;"), .nonoperative, 16141⟩,
  -- (d) Cell or housing restriction for up to 15 days;
  ⟨.statement, "", .yes, .no, "(d) Cell or housing restriction for up to 15 days;", [], (.fact "(d) Cell or housing restriction for up to 15 days;"), .nonoperative, 16142⟩,
  -- (e) Restitution; (f) Referral to the DDU for a period not to exceed five years for all violations arising out of one incident or substantially related incidents.
  ⟨.statement, "", .yes, .no, "(e) Restitution; (f) Referral to the DDU for a period not to exceed five years for all violations arising out of one incident or substantially related incidents.", [⟨"not to exceed five years",.le,5,1,"year"⟩], (.fact "(e) Restitution; (f) Referral to the DDU for a period not to exceed five years for all violations arising out of one incident or substantially related incidents."), .nonoperative, 16143⟩,
  -- No more than one sanction (excluding restitution) shall be imposed per offense and no more than four sanctions (excluding restitution) may be imposed for all offenses arising out of anyone or substantially related incidents in which the highest offense(s) alleged is from Category 2.
  ⟨.ban, "more than one sanction (excluding restitution)", .yes, .no, "be imposed per offense and no more than four sanctions (excluding restitution) may be imposed for all offenses arising out of anyone or substantially related incidents in which the highest offense(s) alleged is from Category 2", [], (.fact "be imposed per offense and no more than four sanctions (excluding restitution) may be imposed for all offenses arising out of anyone or substantially related incidents in which the highest offense(s) alleged is from Category 2"), .review, 16144⟩,
  -- (3) Sanctions for each Category 3 offense are as follows:
  ⟨.statement, "", .yes, .no, "(3) Sanctions for each Category 3 offense are as follows:", [], (.fact "(3) Sanctions for each Category 3 offense are as follows:"), .nonoperative, 16145⟩,
  -- (a) Disciplinary Detention for up to ten days;
  ⟨.statement, "", .yes, .no, "(a) Disciplinary Detention for up to ten days;", [], (.fact "(a) Disciplinary Detention for up to ten days;"), .nonoperative, 16146⟩,
  -- (b) Up to 60 days loss of a privilege including, but not limited to, one of the following: television, radio, multi-media player, personal tablet, canteen, either visits or phone privileges, hot pots, and leisure programs;
  ⟨.statement, "", .yes, .no, "(b) Up to 60 days loss of a privilege including, but not limited to, one of the following: television, radio, multi-media player, personal tablet, canteen, either visits or phone privileges, hot pots, and leisure programs;", [], (.fact "(b) Up to 60 days loss of a privilege including, but not limited to, one of the following: television, radio, multi-media player, personal tablet, canteen, either visits or phone privileges, hot pots, and leisure programs;"), .nonoperative, 16147⟩,
  -- (c) Cell or housing restriction for up to ten days;
  ⟨.statement, "", .yes, .no, "(c) Cell or housing restriction for up to ten days;", [], (.fact "(c) Cell or housing restriction for up to ten days;"), .nonoperative, 16148⟩,
  -- (d) Restitution; (e) Prohibition from replacing any altered appliance for up to four months;
  ⟨.statement, "", .yes, .no, "(d) Restitution; (e) Prohibition from replacing any altered appliance for up to four months;", [], (.fact "(d) Restitution; (e) Prohibition from replacing any altered appliance for up to four months;"), .nonoperative, 16149⟩,
  -- (f) Up to 15 hours of extra duty. No more than one sanction (excluding restitution) shall be imposed per offense and no more than three sanctions (excluding restitution) may be imposed for all offenses arising out of anyone or substantially related incidents in which the highest offense(s) alleged is from Category 3.
  ⟨.duty, "Up to 15 hours of extra duty. No more than one sanction (excluding restitution)", .yes, .no, "be imposed per offense and no more than three sanctions (excluding restitution) may be imposed for all offenses arising out of anyone or substantially related incidents in which the highest offense(s) alleged is from Category 3", [], (.fact "be imposed per offense and no more than three sanctions (excluding restitution) may be imposed for all offenses arising out of anyone or substantially related incidents in which the highest offense(s) alleged is from Category 3"), .review, 16150⟩,
  -- (4) Sanctions for each Category 4 offense are as follows:
  ⟨.statement, "", .yes, .no, "(4) Sanctions for each Category 4 offense are as follows:", [], (.fact "(4) Sanctions for each Category 4 offense are as follows:"), .nonoperative, 16151⟩,
  -- (a) Up to 30 days loss of a privilege including, but not limited to, one of the following: television, radio, multi-media player, personal tablet, canteen, either visits or phone privileges, hot pots, and leisure programs;
  ⟨.statement, "", .yes, .no, "(a) Up to 30 days loss of a privilege including, but not limited to, one of the following: television, radio, multi-media player, personal tablet, canteen, either visits or phone privileges, hot pots, and leisure programs;", [], (.fact "(a) Up to 30 days loss of a privilege including, but not limited to, one of the following: television, radio, multi-media player, personal tablet, canteen, either visits or phone privileges, hot pots, and leisure programs;"), .nonoperative, 16152⟩,
  -- (b) Restitution; (c) Room/Unit restriction up to five days;
  ⟨.statement, "", .yes, .no, "(b) Restitution; (c) Room/Unit restriction up to five days;", [], (.fact "(b) Restitution; (c) Room/Unit restriction up to five days;"), .nonoperative, 16153⟩,
  -- (d) Prohibition from replacing any altered appliance for up to four months;
  ⟨.statement, "", .yes, .no, "(d) Prohibition from replacing any altered appliance for up to four months;", [], (.fact "(d) Prohibition from replacing any altered appliance for up to four months;"), .nonoperative, 16154⟩
]
def art886p1 : Array Rule := #[
  -- (e) Up to ten hours of extra duty;
  ⟨.statement, "", .yes, .no, "(e) Up to ten hours of extra duty;", [], (.fact "(e) Up to ten hours of extra duty;"), .nonoperative, 16155⟩,
  -- (f) Written reprimand. No more than one sanction (excluding restitution) shall be imposed per offense and no more than two sanctions (excluding restitution) may be imposed for all offenses arising out of anyone or substantially related incidents in which the highest offense(s) alleged is from Category 4.
  ⟨.duty, "Written reprimand. No more than one sanction (excluding restitution)", .yes, .no, "be imposed per offense and no more than two sanctions (excluding restitution) may be imposed for all offenses arising out of anyone or substantially related incidents in which the highest offense(s) alleged is from Category 4", [], (.fact "be imposed per offense and no more than two sanctions (excluding restitution) may be imposed for all offenses arising out of anyone or substantially related incidents in which the highest offense(s) alleged is from Category 4"), .review, 16156⟩,
  -- (5) No more than a total of 30 days disciplinary detention or 40 days cell, housing, or unit restriction may be imposed for all violations arising out of one incident or substantially related incidents.
  ⟨.ban, "more than a total of 30 days disciplinary detention or 40 days cell, housing, or unit restriction", .yes, .no, "be imposed for all violations arising out of one incident or substantially related incidents", [], (.fact "be imposed for all violations arising out of one incident or substantially related incidents"), .review, 16157⟩,
  -- (6) Findings requiring the payment of an amount of restitution by an inmate shall be supported by a preponderance of evidence.
  ⟨.duty, "Findings requiring the payment of an amount of restitution by an inmate", .yes, .no, "be supported by a preponderance of evidence", [], (.fact "be supported by a preponderance of evidence"), .review, 16158⟩
]
def art886 : Article := ⟨886,"103 CMR 430.25",(art886p0 ++ art886p1)⟩

-- 103 CMR 430.26 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art887p0 : Array Rule := #[
  -- Inmates on Restrictive Housing status shall not serve more than a total of 15 days sanction of loss of phone, property (including, but not limited to, television, radio, multi-media players and personal tablets), visits or canteen.
  ⟨.ban, "Inmates on Restrictive Housing status", .yes, .no, "serve more than a total of 15 days sanction of loss of phone, property (including, but not limited to, television, radio, multi-media players and personal tablets), visits or canteen", [], (.fact "serve more than a total of 15 days sanction of loss of phone, property (including, but not limited to, television, radio, multi-media players and personal tablets), visits or canteen"), .review, 16159⟩,
  -- If an inmate retains the use of either a radio or television, he or she may receive a loss of privilege sanction consistent with 103 CMR 430.25(1) through
  ⟨.permission, "he or she", (.fact "If an inmate retains the use of either a radio or television"), .no, "receive a loss of privilege sanction consistent with 103 CMR 430.25(1) through", [], (.fact "receive a loss of privilege sanction consistent with 103 CMR 430.25(1) through"), .review, 16160⟩,
  -- (4), of one, but not both, at the same time.
  ⟨.statement, "", .yes, .no, "(4), of one, but not both, at the same time.", [], (.fact "(4), of one, but not both, at the same time."), .nonoperative, 16161⟩
]
def art887 : Article := ⟨887,"103 CMR 430.26",art887p0⟩

-- 103 CMR 430.27 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art888p0 : Array Rule := #[
  -- (1) Disciplinary Officers, Hearing Officers, and any appellate authority under 103 CMR 430.00 may, wholly within their discretion, and with the consent of the inmate, continue the inmate's disciplinary report(s) without a finding for a period not to exceed one year or any shorter period as may be set by the Disciplinary Officer, Hearing Officer, or appellate authority.
  ⟨.permission, "Disciplinary Officers, Hearing Officers, and any appellate authority under 103 CMR 430.00", .yes, .no, "wholly within their discretion, and with the consent of the inmate, continue the inmate's disciplinary report(s) without a finding for a period not to exceed one year or any shorter period as may be set by the Disciplinary Officer, Hearing Officer, or appellate authority", [⟨"not to exceed one year",.le,1,1,"year"⟩], (.fact "wholly within their discretion, and with the consent of the inmate, continue the inmate's disciplinary report(s) without a finding for a period not to exceed one year or any shorter period as may be set by the Disciplinary Officer, Hearing Officer, or appellate authority"), .review, 16162⟩,
  -- If, at the conclusion of any such continuance, the inmate has pending but unresolved disciplinary charges, the continuance shall be extended until after a hearing is held, and findings issued for any such pending charges which arose during the period of continuance.
  ⟨.duty, "at the conclusion of any such continuance, the inmate has pending but unresolved disciplinary charges, the continuance", (.fact "If"), .no, "be extended until after a hearing is held, and findings issued for any such pending charges which arose during the period of continuance", [], (.fact "be extended until after a hearing is held, and findings issued for any such pending charges which arose during the period of continuance"), .review, 16163⟩,
  -- At the end of any such continuance, the disciplinary report which was continued without a finding shall be filed, unless prior to such time the inmate is charged with and later found guilty of a disciplinary offense committed during the period of the continuance.
  ⟨.duty, "At the end of any such continuance, the disciplinary report", (.fact "which was continued without a finding"), (.fact "unless prior to such time the inmate is charged with and later found guilty of a disciplinary offense committed during the period of the continuance"), "be filed", [], (.fact "be filed"), .review, 16164⟩,
  -- If the inmate has been found guilty of a disciplinary offense committed during the period of the continuance, guilty findings shall automatically enter on all charges in the continued disciplinary report and the inmate shall be allowed to be heard only on the question of sanctions.
  ⟨.duty, "guilty findings", (.fact "If the inmate has been found guilty of a disciplinary offense committed during the period of the continuance"), .no, "automatically enter on all charges in the continued disciplinary report and the inmate shall be allowed to be heard only on the question of sanctions", [], (.fact "automatically enter on all charges in the continued disciplinary report and the inmate shall be allowed to be heard only on the question of sanctions"), .review, 16165⟩,
  -- A request to be heard on the question of sanctions shall be directed to the Superintendent of the institution in which the inmate is housed.
  ⟨.duty, "A request to be heard on the question of sanctions", .yes, .no, "be directed to the Superintendent of the institution in which the inmate is housed", [], (.fact "be directed to the Superintendent of the institution in which the inmate is housed"), .review, 16166⟩,
  -- (2) An inmate agreeing to a continuance without a finding shall be informed in writing that the inmate is waiving the right to a hearing or appeal under 103 CMR 430.00, other than the right to be heard on the question of sanctions if sanctions are later imposed.
  ⟨.duty, "An inmate agreeing to a continuance without a finding", .yes, (.fact "other than the right to be heard on the question of sanctions if sanctions are later imposed"), "be informed in writing that the inmate is waiving the right to a hearing or appeal under 103 CMR 430.00", [], (.fact "be informed in writing that the inmate is waiving the right to a hearing or appeal under 103 CMR 430.00"), .review, 16167⟩,
  -- The inmate in such case shall have no right to appeal the guilty findings or sanction entered under 103 CMR 430.27(2).
  ⟨.duty, "The inmate in such case", .yes, .no, "have no right to appeal the guilty findings or sanction entered under 103 CMR 430.27(2)", [], (.fact "have no right to appeal the guilty findings or sanction entered under 103 CMR 430.27(2)"), .review, 16168⟩,
  -- Such waiver shall be on a form consistent with 103 CMR 430.00 and approved by the Commissioner or designee and shall be signed by the inmate and any staff aforementioned in 103 CMR 430.26(1).
  ⟨.duty, "Such waiver", .yes, .no, "be on a form consistent with 103 CMR 430.00 and approved by the Commissioner or designee and shall be signed by the inmate and any staff aforementioned in 103 CMR 430.26(1)", [], (.both (.fact "be on a form consistent with 103 CMR 430.00 and approved by the Commissioner or designee") (.fact "be signed by the inmate and any staff aforementioned in 103 CMR 430.26(1)")), .review, 16169⟩,
  -- A request to be heard on sanctions shall be directed to the Superintendent of the institution in which the inmate is housed.
  ⟨.duty, "A request to be heard on sanctions", .yes, .no, "be directed to the Superintendent of the institution in which the inmate is housed", [], (.fact "be directed to the Superintendent of the institution in which the inmate is housed"), .review, 16170⟩,
  -- (3) Continuances without a finding under 103 CMR 430.26 shall not ordinarily be granted for Category 1 offenses.
  ⟨.ban, "Continuances without a finding under 103 CMR 430.26", .yes, .no, "ordinarily be granted for Category 1 offenses", [], (.fact "ordinarily be granted for Category 1 offenses"), .review, 16171⟩
]
def art888 : Article := ⟨888,"103 CMR 430.27",art888p0⟩

-- 103 CMR 430.28 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art889p0 : Array Rule := #[
  -- (1) The Commissioner shall appoint a Special Hearing Officer(s) to hear all disciplinary matters which may result in the inmate receiving a sanction to a DDU.
  ⟨.duty, "The Commissioner", .yes, .no, "appoint a Special Hearing Officer(s) to hear all disciplinary matters which may result in the inmate receiving a sanction to a DDU", [], (.fact "appoint a Special Hearing Officer(s) to hear all disciplinary matters which may result in the inmate receiving a sanction to a DDU"), .review, 16172⟩,
  -- The Director may appoint a Special Disciplinary Officer(s) for disciplinary matters which may result in the inmate receiving a sanction to a DDU.
  ⟨.permission, "The Director", .yes, .no, "appoint a Special Disciplinary Officer(s) for disciplinary matters which may result in the inmate receiving a sanction to a DDU", [], (.fact "appoint a Special Disciplinary Officer(s) for disciplinary matters which may result in the inmate receiving a sanction to a DDU"), .review, 16173⟩,
  -- This Special Disciplinary Officer shall perform the functions of a Disciplinary Officer, as set forth in 103 CMR 430.00 including, but not limited to, acting as the proponent.
  ⟨.duty, "This Special Disciplinary Officer", .yes, .no, "perform the functions of a Disciplinary Officer, as set forth in 103 CMR 430.00 including, but not limited to, acting as the proponent", [], (.fact "perform the functions of a Disciplinary Officer, as set forth in 103 CMR 430.00 including, but not limited to, acting as the proponent"), .review, 16174⟩,
  -- (2) All DDU hearings shall be recorded by the Special Hearing Officer.
  ⟨.duty, "All DDU hearings", .yes, .no, "be recorded by the Special Hearing Officer", [], (.fact "be recorded by the Special Hearing Officer"), .review, 16175⟩,
  -- (3) A DDU Special Hearing Officer may suspend a sanction, or any portion thereof, for a period of time not to exceed 12 months.
  ⟨.permission, "A DDU Special Hearing Officer", .yes, .no, "suspend a sanction, or any portion thereof, for a period of time not to exceed 12 months", [⟨"not to exceed 12 months",.le,12,1,"month"⟩], (.fact "suspend a sanction, or any portion thereof, for a period of time not to exceed 12 months"), .review, 16176⟩,
  -- (4) The Deputy Commissioner of the Prison Division or a designee shall serve as the appellate authority in any disciplinary case in which an inmate receives a recommended sanction to a DDU, subject to the procedures set forth in 103 CMR 430.18(1).
  ⟨.duty, "The Deputy Commissioner of the Prison Division or a designee", (.fact "subject to the procedures set forth in 103 CMR 430.18(1)"), .no, "serve as the appellate authority in any disciplinary case in which an inmate receives a recommended sanction to a DDU", [], (.fact "serve as the appellate authority in any disciplinary case in which an inmate receives a recommended sanction to a DDU"), .review, 16177⟩,
  -- When no DDU sanction is imposed, the inmate shall follow the normal appeal procedure provided by 103 CMR 430.18.
  ⟨.duty, "the inmate", (.fact "When no DDU sanction is imposed"), .no, "follow the normal appeal procedure provided by 103 CMR 430.18", [], (.fact "follow the normal appeal procedure provided by 103 CMR 430.18"), .review, 16178⟩,
  -- (5) The Deputy Commissioner of the Prison Division shall designate a staff person to conduct a disposition procedural review of all DDU hearings within ten business days of the conclusion of the appeal process to ensure that all procedural guidelines established in accordance with 103 CMR 430 have been complied with.
  ⟨.duty, "The Deputy Commissioner of the Prison Division", .yes, .no, "designate a staff person to conduct a disposition procedural review of all DDU hearings within ten business days of the conclusion of the appeal process to ensure that all procedural guidelines established in accordance with 103 CMR 430 have been complied with", [⟨"within ten business days",.le,10,1,"business day"⟩], (.both (.fact "designate a staff person to conduct a disposition procedural review of all DDU hearings") (.quantity "elapsed | within ten business days of the conclusion of the appeal process to ensure that all procedural guidelines established in accordance with 103 CMR 430 have been complied with" ⟨"within ten business days",.le,10,1,"business day"⟩)), .review, 16179⟩,
  -- This review shall be documented in IMS.
  ⟨.duty, "This review", .yes, .no, "be documented in IMS", [], (.fact "be documented in IMS"), .review, 16180⟩,
  -- (6) The Superintendent may recommend that the Deputy Commissioner of the Prison Division approve an inmate(s) for release from the DDU prior to the expiration of the DDU sanction.
  ⟨.permission, "The Superintendent", .yes, .no, "recommend that the Deputy Commissioner of the Prison Division approve an inmate(s) for release from the DDU prior to the expiration of the DDU sanction", [], (.fact "recommend that the Deputy Commissioner of the Prison Division approve an inmate(s) for release from the DDU prior to the expiration of the DDU sanction"), .review, 16181⟩,
  -- The factors to be considered in making such a request to the Deputy Commissioner include, but shall not be limited to: the medical or mental health needs of an individual inmate, the need to prepare an inmate for release from custody, whether the inmate has made a positive institutional adjustment, or the operational needs of the DDU, e.g.:
  ⟨.ban, "The factors to be considered in making such a request to the Deputy Commissioner include, but", .yes, .no, "be limited to: the medical or mental health needs of an individual inmate, the need to prepare an inmate for release from custody, whether the inmate has made a positive institutional adjustment, or the operational needs of the DDU, e.g", [], (.fact "be limited to: the medical or mental health needs of an individual inmate, the need to prepare an inmate for release from custody, whether the inmate has made a positive institutional adjustment, or the operational needs of the DDU, e.g"), .review, 16182⟩,
  -- (a) number of DDU placements; (b) nature of the disciplinary report resulting in the current DDU placement;
  ⟨.statement, "", .yes, .no, "(a) number of DDU placements; (b) nature of the disciplinary report resulting in the current DDU placement;", [], (.fact "(a) number of DDU placements; (b) nature of the disciplinary report resulting in the current DDU placement;"), .nonoperative, 16183⟩,
  -- (c) length of time to release from custody.
  ⟨.statement, "", .yes, .no, "(c) length of time to release from custody.", [], (.fact "(c) length of time to release from custody."), .nonoperative, 16184⟩,
  -- (7) Inmates who are granted early release from the DDU prior to the expiration of the DDU sanction shall have the remainder of the DDU sanction suspended, conditional upon the inmate's disciplinary behavior.
  ⟨.duty, "Inmates", (.both (.fact "upon the inmate's disciplinary behavior") (.fact "who are granted early release from the DDU prior to the expiration of the DDU sanction")), .no, "have the remainder of the DDU sanction suspended, conditional", [], (.fact "have the remainder of the DDU sanction suspended, conditional"), .review, 16185⟩,
  -- If an inmate subsequently receives a new disciplinary report for a Category 1 or Category 2 offense, the Deputy Commissioner of the Prison Division shall conduct a desk review to determine whether the inmate's disciplinary behavior warrants the resumption of the DDU sanction.
  ⟨.duty, "the Deputy Commissioner of the Prison Division", (.fact "If an inmate subsequently receives a new disciplinary report for a Category 1 or Category 2 offense"), .no, "conduct a desk review to determine whether the inmate's disciplinary behavior warrants the resumption of the DDU sanction", [], (.fact "conduct a desk review to determine whether the inmate's disciplinary behavior warrants the resumption of the DDU sanction"), .review, 16186⟩,
  -- The original termination date of the DDU sanction shall remain in effect.
  ⟨.construction, "The original termination date of the DDU sanction", .yes, .no, "remain in effect", [], (.fact "remain in effect"), .review, 16187⟩,
  -- (8) When an inmate in the DDU is expected to be released to the community within 40 days, any continued retention of the inmate in the DDU must be authorized by the Deputy Commissioner of the Prison Division or designee.
  ⟨.duty, "any continued retention of the inmate in the DDU", (.fact "When an inmate in the DDU is expected to be released to the community within 40 days"), .no, "be authorized by the Deputy Commissioner of the Prison Division or designee", [⟨"within 40 days",.le,40,1,"day"⟩], (.fact "be authorized by the Deputy Commissioner of the Prison Division or designee"), .review, 16188⟩,
  -- When the inmate is released to the community directly from the DDU, the release shall be documented in an incident report indicating the approving authority for the continued placement in the DDU, the detailed release plan, and the required notifications provided in accordance with 103 DOC 493: Reentry Policy, 103 DOC 407: Victim Services, and 103 DOC 404: Inmate Release Policy.
  ⟨.duty, "the release", (.fact "When the inmate is released to the community directly from the DDU"), .no, "be documented in an incident report indicating the approving authority for the continued placement in the DDU, the detailed release plan, and the required notifications provided in accordance with 103 DOC 493: Reentry Policy, 103 DOC 407: Victim Services, and 103 DOC 404: Inmate Release Policy", [], (.fact "be documented in an incident report indicating the approving authority for the continued placement in the DDU, the detailed release plan, and the required notifications provided in accordance with 103 DOC 493: Reentry Policy, 103 DOC 407: Victim Services, and 103 DOC 404: Inmate Release Policy"), .review, 16189⟩,
  -- The requirements of 103 CMR 430.25(8) do not apply to immediate court-ordered releases.
  ⟨.exceptionRule, "The requirements of 103 CMR 430.25(8)", .yes, .no, "immediate court-ordered releases", [], (.fact "immediate court-ordered releases"), .review, 16190⟩,
  -- (9) Any inmate released from the custody of the Department directly to the community pursuant to his or her Good Conduct Discharge (GCD) date, shall similarly be released from his or her DDU imposed sanction.
  ⟨.duty, "Any inmate released from the custody of the Department directly to the community pursuant to his or her Good Conduct Discharge (GCD) date", .yes, .no, "similarly be released from his or her DDU imposed sanction", [], (.fact "similarly be released from his or her DDU imposed sanction"), .review, 16191⟩
]
def art889 : Article := ⟨889,"103 CMR 430.28",art889p0⟩

-- 103 CMR 430.29 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art890p0 : Array Rule := #[
  -- Before placement in the DDU, an inmate shall be screened by a Qualified Mental Health Professional to determine if the inmate has a serious mental illness (SMI) or to determine if placement in the DDU is otherwise clinically contraindicated based on clinical standards adopted by the Department of Correction, with said standards adopted in consultation with the Department of Mental Health, and the Qualified Mental Health Professional's clinical judgment.
  ⟨.duty, "an inmate", (.both (.fact "Before placement in the DDU") (.fact "if the inmate has a serious mental illness (SMI) or to determine if placement in the DDU is otherwise clinically contraindicated based on clinical standards adopted by the Department of Correction, with said standards adopted in consultation with the Department of Mental Health, and the Qualified Mental Health Professional's clinical judgment")), .no, "be screened by a Qualified Mental Health Professional to determine", [], (.fact "be screened by a Qualified Mental Health Professional to determine"), .review, 16192⟩,
  -- Additional mental health procedures and treatment attendant to DDU placement shall comport with the requirements set forth in 103 DOC 650: Mental Health Services.
  ⟨.duty, "Additional mental health procedures and treatment attendant to DDU placement", .yes, .no, "comport with the requirements set forth in 103 DOC 650: Mental Health Services", [], (.fact "comport with the requirements set forth in 103 DOC 650: Mental Health Services"), .draft, 16193⟩,
  -- Additionally, prior to or immediately upon placement in the DDU, the inmate shall be screened by medical staff to determine whether there are any medical contraindications to placement in the DDU, including the existence of a permanent physical disability that precludes placement in the DDU.
  ⟨.duty, "Additionally, prior to or immediately the inmate", (.fact "upon placement in the DDU"), .no, "be screened by medical staff to determine whether there are any medical contraindications to placement in the DDU, including the existence of a permanent physical disability that precludes placement in the DDU", [], (.fact "be screened by medical staff to determine whether there are any medical contraindications to placement in the DDU, including the existence of a permanent physical disability that precludes placement in the DDU"), .review, 16194⟩,
  -- In such case, the inmate shall not be placed in the DDU.
  ⟨.ban, "In such case, the inmate", .yes, .no, "be placed in the DDU", [], (.fact "be placed in the DDU"), .review, 16195⟩,
  -- This screening shall be documented and placed in the inmate's medical record.
  ⟨.duty, "This screening", .yes, .no, "be documented and placed in the inmate's medical record", [], (.fact "be documented and placed in the inmate's medical record"), .review, 16196⟩
]
def art890 : Article := ⟨890,"103 CMR 430.29",art890p0⟩

-- Check artificial fact patterns against the actual declarations above.
#eval Bench.checkAll #[art750, art751, art752, art753, art754, art755, art756, art757, art758, art759, art760, art761, art762, art763, art764, art765, art766, art767, art768, art769, art770, art771, art772, art773, art774, art775, art776, art777, art778, art779, art780, art781, art782, art783, art784, art785, art786, art787, art788, art789, art790, art791, art792, art793, art794, art795, art796, art797, art798, art799, art800, art801, art802, art803, art804, art805, art806, art807, art808, art809, art810, art811, art812, art813, art814, art815, art816, art817, art818, art819, art820, art821, art822, art823, art824, art825, art826, art827, art828, art829, art830, art831, art832, art833, art834, art835, art836, art837, art838, art839, art840, art841, art842, art843, art844, art845, art846, art847, art848, art849, art850, art851, art852, art853, art854, art855, art856, art857, art858, art859, art860, art861, art862, art863, art864, art865, art866, art867, art868, art869, art870, art871, art872, art873, art874, art875, art876, art877, art878, art879, art880, art881, art882, art883, art884, art885, art886, art887, art888, art889, art890]
