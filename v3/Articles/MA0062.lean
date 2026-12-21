import Bench
open MADepth
namespace MADepth.Library
set_option maxRecDepth 8000
set_option maxHeartbeats 5000000

-- 120 CMR 401.05 https://www.mass.gov/regulations/120-CMR-40100-victim-access-hearings
def art6351p0 : Array Rule := #[
  -- The Parole Board will notify victims of its decision on the next business day after the decision is rendered.
  ⟨.procedure, "The Parole Board", .yes, .no, "victims of its decision on the next business day after the decision is rendered", [], (.fact "victims of its decision on the next business day after the decision is rendered"), .review, 86749⟩,
  -- REGULATORY AUTHORITY 120 CMR 401.00: M.G.L. c. 27, § 5;
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 120 CMR 401.00: M.G.L. c. 27, § 5;", [], (.fact "REGULATORY AUTHORITY 120 CMR 401.00: M.G.L. c. 27, § 5;"), .nonoperative, 86750⟩,
  -- c. 127, §§ 130, 133A.
  ⟨.statement, "", .yes, .no, "c. 127, §§ 130, 133A.", [], (.fact "c. 127, §§ 130, 133A."), .nonoperative, 86751⟩
]
def art6351 : Article := ⟨6351,"120 CMR 401.05",art6351p0⟩

-- 120 CMR 500.01 https://www.mass.gov/regulations/120-CMR-50000-dissemination-of-cori-evaluative-information-and-intelligence-information
def art6352p0 : Array Rule := #[
  -- As a criminal justice agency responsible for maintaining criminal offender record information
  ⟨.statement, "", .yes, .no, "As a criminal justice agency responsible for maintaining criminal offender record information", [], (.fact "As a criminal justice agency responsible for maintaining criminal offender record information"), .nonoperative, 86752⟩,
  -- (CORI), the Parole Board will disseminate CORI only in accordance with 120 CMR 500.00 and 803 CMR 2.00: Criminal Offender Record Information (CORI).
  ⟨.procedure, "the Parole Board", .yes, .no, "disseminate CORI only in accordance with 120 CMR 500.00 and 803 CMR 2.00: Criminal Offender Record Information (CORI)", [], (.fact "disseminate CORI only in accordance with 120 CMR 500.00 and 803 CMR 2.00: Criminal Offender Record Information (CORI)"), .review, 86753⟩
]
def art6352 : Article := ⟨6352,"120 CMR 500.01",art6352p0⟩

-- 120 CMR 500.02 https://www.mass.gov/regulations/120-CMR-50000-dissemination-of-cori-evaluative-information-and-intelligence-information
def art6353p0 : Array Rule := #[
  -- (1) The Parole Board shall make available to any person, upon request, information that it has the primary responsibility for creating and maintaining regarding custody status and placement within the criminal justice system as provided in M.G.L. c. 6, § 172.
  ⟨.duty, "The Parole Board", (.fact "upon request, information that it has the primary responsibility for creating and maintaining regarding custody status and placement within the criminal justice system as provided in M.G.L. c. 6, § 172"), .no, "make available to any person", [], (.fact "make available to any person"), .review, 86754⟩,
  -- This information is limited to whether a criminal offender currently:
  ⟨.statement, "", .yes, .no, "This information is limited to whether a criminal offender currently:", [], (.fact "This information is limited to whether a criminal offender currently:"), .nonoperative, 86755⟩,
  -- (a) is confined in a correctional institution;
  ⟨.statement, "", .yes, .no, "(a) is confined in a correctional institution;", [], (.fact "(a) is confined in a correctional institution;"), .nonoperative, 86756⟩,
  -- (b) is eligible for parole on an estimated date;
  ⟨.right, "", .yes, .no, "for parole on an estimated date", [], (.fact "for parole on an estimated date"), .review, 86757⟩,
  -- or (c) has begun parole supervision on a specified date;
  ⟨.statement, "", .yes, .no, "or (c) has begun parole supervision on a specified date;", [], (.fact "or (c) has begun parole supervision on a specified date;"), .nonoperative, 86758⟩,
  -- and has ended, or is expected to end parole supervision on a specified date.
  ⟨.statement, "", .yes, .no, "and has ended, or is expected to end parole supervision on a specified date.", [], (.fact "and has ended, or is expected to end parole supervision on a specified date."), .nonoperative, 86759⟩,
  -- (2) TheParole Board maydisseminate CORIthat is specifically related to and contemporaneous with the search for or apprehension of any person.
  ⟨.statement, "", .yes, .no, "(2) TheParole Board maydisseminate CORIthat is specifically related to and contemporaneous with the search for or apprehension of any person.", [], (.fact "(2) TheParole Board maydisseminate CORIthat is specifically related to and contemporaneous with the search for or apprehension of any person."), .nonoperative, 86760⟩,
  -- (3) Except as provided in 120 CMR 500.02(1) and (2), CORI and evaluative information will not be disseminated to individuals without service of a valid subpoena and a court order.
  ⟨.procedure, "CORI and evaluative information", .yes, (.fact "Except as provided in 120 CMR 500.02(1) and (2)"), "not be disseminated to individuals without service of a valid subpoena and a court order", [], (.fact "not be disseminated to individuals without service of a valid subpoena and a court order"), .review, 86761⟩,
  -- (4) The Parole Board may make available a summary, which may include references to criminal offender record information or evaluative information, concerning a decision to release an individual, to deny such release, or to change an individual's custody status.
  ⟨.permission, "The Parole Board", .yes, .no, "make available a summary, which may include references to criminal offender record information or evaluative information, concerning a decision to release an individual, to deny such release, or to change an individual's custody status", [], (.fact "make available a summary, which may include references to criminal offender record information or evaluative information, concerning a decision to release an individual, to deny such release, or to change an individual's custody status"), .review, 86762⟩,
  -- M.G.L. c. 6, § 172(j).
  ⟨.statement, "", .yes, .no, "M.G.L. c. 6, § 172(j).", [], (.fact "M.G.L. c. 6, § 172(j)."), .nonoperative, 86763⟩
]
def art6353 : Article := ⟨6353,"120 CMR 500.02",art6353p0⟩

-- 120 CMR 500.03 https://www.mass.gov/regulations/120-CMR-50000-dissemination-of-cori-evaluative-information-and-intelligence-information
def art6354p0 : Array Rule := #[
  -- Each individual shall have the right to inspect CORI which refers to him or her as provided in M.G.L. c. 6, § 175.
  ⟨.duty, "Each individual", .yes, .no, "have the right to inspect CORI which refers to him or her as provided in M.G.L. c. 6, § 175", [], (.fact "have the right to inspect CORI which refers to him or her as provided in M.G.L. c. 6, § 175"), .review, 86764⟩,
  -- Such dissemination shall be in accordance with 803 CMR 7.10: Dissemination of Criminal Offender Record Information (CORI) to a Criminal Justice Agency (CJA), and subject to redaction if necessary to protect anyone from harm or to protect the source of information.
  ⟨.duty, "Such dissemination", (.fact "subject to redaction if necessary to protect anyone from harm or to protect the source of information"), .no, "be in accordance with 803 CMR 7.10: Dissemination of Criminal Offender Record Information (CORI) to a Criminal Justice Agency (CJA), and", [], (.fact "be in accordance with 803 CMR 7.10: Dissemination of Criminal Offender Record Information (CORI) to a Criminal Justice Agency (CJA), and"), .review, 86765⟩,
  -- See M.G.L. c. 127, § 130; c. 66A; and c. 4, § 7(26).
  ⟨.statement, "", .yes, .no, "See M.G.L. c. 127, § 130; c. 66A; and c. 4, § 7(26).", [], (.fact "See M.G.L. c. 127, § 130; c. 66A; and c. 4, § 7(26)."), .nonoperative, 86766⟩
]
def art6354 : Article := ⟨6354,"120 CMR 500.03",art6354p0⟩

-- 120 CMR 500.04 https://www.mass.gov/regulations/120-CMR-50000-dissemination-of-cori-evaluative-information-and-intelligence-information
def art6355p0 : Array Rule := #[
  -- The Parole Board will notify victims who are CORI-registered of the offender's parole eligibility and parole status in accordance with 120 CMR 400.00: Victim Input and Notification of Parole Hearings and Decisions and M.G.L. c. 258B.
  ⟨.procedure, "The Parole Board", .yes, .no, "victims who are CORI-registered of the offender's parole eligibility and parole status in accordance with 120 CMR 400.00: Victim Input and Notification of Parole Hearings and Decisions and M.G.L. c. 258B", [], (.fact "victims who are CORI-registered of the offender's parole eligibility and parole status in accordance with 120 CMR 400.00: Victim Input and Notification of Parole Hearings and Decisions and M.G.L. c. 258B"), .review, 86767⟩
]
def art6355 : Article := ⟨6355,"120 CMR 500.04",art6355p0⟩

-- 120 CMR 500.05 https://www.mass.gov/regulations/120-CMR-50000-dissemination-of-cori-evaluative-information-and-intelligence-information
def art6356p0 : Array Rule := #[
  -- The Parole Board shall disseminate CORI to criminal justice agencies.
  ⟨.duty, "The Parole Board", .yes, .no, "disseminate CORI to criminal justice agencies", [], (.fact "disseminate CORI to criminal justice agencies"), .draft, 86768⟩,
  -- M.G.L. c. 6, § 172. (MA REG. # 1330, Dated 1-13-17)
  ⟨.statement, "", .yes, .no, "M.G.L. c. 6, § 172. (MA REG. # 1330, Dated 1-13-17)", [], (.fact "M.G.L. c. 6, § 172. (MA REG. # 1330, Dated 1-13-17)"), .nonoperative, 86769⟩
]
def art6356 : Article := ⟨6356,"120 CMR 500.05",art6356p0⟩

-- 120 CMR 500.06 https://www.mass.gov/regulations/120-CMR-50000-dissemination-of-cori-evaluative-information-and-intelligence-information
def art6357p0 : Array Rule := #[
  -- (1) Upon written request by the offender or his or her representative, with verified written authority, the Parole Board shall disseminate evaluative information generated by it unless disclosure of such information falls under one of the exemptions listed in 120 CMR 500.06(2).
  ⟨.duty, "with verified written authority, the Parole Board", (.fact "Upon written request by the offender or his or her representative"), (.fact "unless disclosure of such information falls under one of the exemptions listed in 120 CMR 500.06(2)"), "disseminate evaluative information generated by it", [], (.fact "disseminate evaluative information generated by it"), .review, 86770⟩,
  -- (2) The following evaluative information shall not be disseminated pursuant to M.G.L. c. 127, § 130, c. 4, § 7(26), and c. 66A:
  ⟨.ban, "The following evaluative information", .yes, .no, "be disseminated pursuant to M.G.L. c. 127, § 130, c. 4, § 7(26), and c. 66A", [], (.fact "be disseminated pursuant to M.G.L. c. 127, § 130, c. 4, § 7(26), and c. 66A"), .review, 86771⟩,
  -- (a) information which would pose a direct and articulable threat to the safety of an individual;
  ⟨.statement, "", .yes, .no, "(a) information which would pose a direct and articulable threat to the safety of an individual;", [], (.fact "(a) information which would pose a direct and articulable threat to the safety of an individual;"), .nonoperative, 86772⟩,
  -- (b) information which would pose a direct and articulable threat to the security of a correctional facility;
  ⟨.statement, "", .yes, .no, "(b) information which would pose a direct and articulable threat to the security of a correctional facility;", [], (.fact "(b) information which would pose a direct and articulable threat to the security of a correctional facility;"), .nonoperative, 86773⟩,
  -- (c) information deemed confidential by the Parole Board;
  ⟨.statement, "", .yes, .no, "(c) information deemed confidential by the Parole Board;", [], (.fact "(c) information deemed confidential by the Parole Board;"), .nonoperative, 86774⟩,
  -- (d) documents or working papers of the deliberative process of the hearing panel.
  ⟨.statement, "", .yes, .no, "(d) documents or working papers of the deliberative process of the hearing panel.", [], (.fact "(d) documents or working papers of the deliberative process of the hearing panel."), .nonoperative, 86775⟩,
  -- (3) All efforts shall be made to disclose evaluative information which is reasonably segregable from documents withheld under 120 CMR 500.06(2).
  ⟨.duty, "All efforts", .yes, .no, "be made to disclose evaluative information which is reasonably segregable from documents withheld under 120 CMR 500.06(2)", [], (.fact "be made to disclose evaluative information which is reasonably segregable from documents withheld under 120 CMR 500.06(2)"), .review, 86776⟩
]
def art6357 : Article := ⟨6357,"120 CMR 500.06",art6357p0⟩

-- 120 CMR 500.07 https://www.mass.gov/regulations/120-CMR-50000-dissemination-of-cori-evaluative-information-and-intelligence-information
def art6358p0 : Array Rule := #[
  -- The Parole Board may disseminate evaluative information to criminal justice agencies that is necessary for the discharge of their statutory responsibilities.
  ⟨.permission, "The Parole Board", .yes, .no, "disseminate evaluative information to criminal justice agencies that is necessary for the discharge of their statutory responsibilities", [], (.fact "disseminate evaluative information to criminal justice agencies that is necessary for the discharge of their statutory responsibilities"), .draft, 86777⟩
]
def art6358 : Article := ⟨6358,"120 CMR 500.07",art6358p0⟩

-- 120 CMR 500.08 https://www.mass.gov/regulations/120-CMR-50000-dissemination-of-cori-evaluative-information-and-intelligence-information
def art6359p0 : Array Rule := #[
  -- The Parole Board shall disclose intelligence information only to law enforcement and criminal justice agencies.
  ⟨.duty, "The Parole Board", .yes, .no, "disclose intelligence information only to law enforcement and criminal justice agencies", [], (.fact "disclose intelligence information only to law enforcement and criminal justice agencies"), .review, 86778⟩,
  -- REGULATORY AUTHORITY 120 CMR 500.00: M.G.L. c. 27, § 5;
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 120 CMR 500.00: M.G.L. c. 27, § 5;", [], (.fact "REGULATORY AUTHORITY 120 CMR 500.00: M.G.L. c. 27, § 5;"), .nonoperative, 86779⟩,
  -- c. 6, § 172 .
  ⟨.statement, "", .yes, .no, "c. 6, § 172 .", [], (.fact "c. 6, § 172 ."), .nonoperative, 86780⟩
]
def art6359 : Article := ⟨6359,"120 CMR 500.08",art6359p0⟩

-- 120 CMR 700.01 https://www.mass.gov/regulations/120-CMR-70000-termination-of-parole
def art6360p0 : Array Rule := #[
  -- The purpose of 120 CMR 700.00 is to establish rules and procedures governing the process by which the Parole Board may issue a certificate of termination of sentence.
  ⟨.permission, "The purpose of 120 CMR 700.00 is to establish rules and procedures governing the process by", (.fact "which the Parole Board"), .no, "issue a certificate of termination of sentence", [], (.fact "issue a certificate of termination of sentence"), .review, 86781⟩
]
def art6360 : Article := ⟨6360,"120 CMR 700.01",art6360p0⟩

-- 120 CMR 700.02 https://www.mass.gov/regulations/120-CMR-70000-termination-of-parole
def art6361p0 : Array Rule := #[
  -- 120 CMR 700.00 shall apply to all Parole Board employees and Parolees eligible for termination of a sentence pursuant to M.G.L. c. 127 § 130A.
  ⟨.construction, "120 CMR 700.00", .yes, .no, "apply to all Parole Board employees and Parolees eligible for termination of a sentence pursuant to M.G.L. c. 127 § 130A", [], (.fact "apply to all Parole Board employees and Parolees eligible for termination of a sentence pursuant to M.G.L. c. 127 § 130A"), .review, 86782⟩
]
def art6361 : Article := ⟨6361,"120 CMR 700.02",art6361p0⟩

-- 120 CMR 700.03 https://www.mass.gov/regulations/120-CMR-70000-termination-of-parole
def art6362p0 : Array Rule := #[
  -- In addition to the definitions set forth in 120 CMR 700.00, the definitions contained in 120 CMR 100.00 are incorporated herein: Certificate of Termination.
  ⟨.statement, "", .yes, .no, "In addition to the definitions set forth in 120 CMR 700.00, the definitions contained in 120 CMR 100.00 are incorporated herein: Certificate of Termination.", [], (.fact "In addition to the definitions set forth in 120 CMR 700.00, the definitions contained in 120 CMR 100.00 are incorporated herein: Certificate of Termination."), .nonoperative, 86783⟩,
  -- Certificate issued to Parolee only after a majority of the Parole Board has voted to approve the Parolee's Termination Application.
  ⟨.statement, "", .yes, .no, "Certificate issued to Parolee only after a majority of the Parole Board has voted to approve the Parolee's Termination Application.", [], (.fact "Certificate issued to Parolee only after a majority of the Parole Board has voted to approve the Parolee's Termination Application."), .nonoperative, 86784⟩,
  -- Reduced Supervision. A classification that the Parole Board may designate to a Parolee only after they have been on Standard Supervision for at least six months, have been in compliance with parole conditions, and have been assessed as low risk or very low risk during their most recent assessment.
  ⟨.permission, "Reduced Supervision. A classification", (.fact "that the Parole Board"), .no, "designate to a Parolee only after they have been on Standard Supervision for at least six months, have been in compliance with parole conditions, and have been assessed as low risk or very low risk during their most recent assessment", [⟨"at least six months",.ge,6,1,"month"⟩], (.fact "designate to a Parolee only after they have been on Standard Supervision for at least six months, have been in compliance with parole conditions, and have been assessed as low risk or very low risk during their most recent assessment"), .review, 86785⟩,
  -- Standard Supervision. A classification that the Parole Board may designate to a parolee who has been assessed as no higher than medium risk during their most recent assessment ans who has otherwise been in compliance with parole coditions, after having completed any required period of supervision at the intensive and/or maximum level(s) of supervision.
  ⟨.permission, "Standard Supervision. A classification", (.fact "that the Parole Board"), .no, "designate to a parolee who has been assessed as no higher than medium risk during their most recent assessment ans who has otherwise been in compliance with parole coditions, after having completed any required period of supervision at the intensive and/or maximum level(s) of supervision", [], (.fact "designate to a parolee who has been assessed as no higher than medium risk during their most recent assessment ans who has otherwise been in compliance with parole coditions, after having completed any required period of supervision at the intensive and/or maximum level(s) of supervision"), .review, 86786⟩,
  -- Termination Application. Completed form and accompanying documents reviewed by the Parole Board when determining whether to issue a certification of termination of a parolee’s sentence under M.G.L. c. 127, § 130 A.
  ⟨.statement, "", .yes, .no, "Termination Application. Completed form and accompanying documents reviewed by the Parole Board when determining whether to issue a certification of termination of a parolee’s sentence under M.G.L. c. 127, § 130 A.", [], (.fact "Termination Application. Completed form and accompanying documents reviewed by the Parole Board when determining whether to issue a certification of termination of a parolee’s sentence under M.G.L. c. 127, § 130 A."), .nonoperative, 86787⟩
]
def art6362 : Article := ⟨6362,"120 CMR 700.03",art6362p0⟩

-- 120 CMR 700.04 https://www.mass.gov/regulations/120-CMR-70000-termination-of-parole
def art6363p0 : Array Rule := #[
  -- (1) To be eligible for consideration for a Certificate of Termination of parole under M.G.L. c. 127 § 130A, the Parolee must have:
  ⟨.duty, "To be eligible for consideration for a Certificate of Termination of parole under M.G.L. c. 127 § 130A, the Parolee", .yes, .no, "have", [], (.fact "have"), .review, 86788⟩,
  -- (a) Completed at least one year of satisfactory parole supervision;
  ⟨.statement, "", .yes, .no, "(a) Completed at least one year of satisfactory parole supervision;", [⟨"at least one year",.ge,1,1,"year"⟩], (.fact "(a) Completed at least one year of satisfactory parole supervision;"), .nonoperative, 86789⟩,
  -- (b) Been assessed as low or very low risk on their annual risk re-assessment and be under Reduced Supervision, or be under Standard Supervision and have completed at least ten years of supervision and assessed at moderate on their annual risk assessment;
  ⟨.statement, "", .yes, .no, "(b) Been assessed as low or very low risk on their annual risk re-assessment and be under Reduced Supervision, or be under Standard Supervision and have completed at least ten years of supervision and assessed at moderate on their annual risk assessment;", [⟨"at least ten years",.ge,10,1,"year"⟩], (.fact "(b) Been assessed as low or very low risk on their annual risk re-assessment and be under Reduced Supervision, or be under Standard Supervision and have completed at least ten years of supervision and assessed at moderate on their annual risk assessment;"), .nonoperative, 86790⟩,
  -- (c) Received no written warnings, parole violation reports, or warrants in the past year;
  ⟨.statement, "", .yes, .no, "(c) Received no written warnings, parole violation reports, or warrants in the past year;", [], (.fact "(c) Received no written warnings, parole violation reports, or warrants in the past year;"), .nonoperative, 86791⟩,
  -- (d) No open court cases; (e) Be in compliance with all other parole supervision requirements;
  ⟨.statement, "", .yes, .no, "(d) No open court cases; (e) Be in compliance with all other parole supervision requirements;", [], (.fact "(d) No open court cases; (e) Be in compliance with all other parole supervision requirements;"), .nonoperative, 86792⟩,
  -- or (f) Completed the so-called special incarceration boot camp program and subsequently completed at least four months of satisfactory parole.
  ⟨.statement, "", .yes, .no, "or (f) Completed the so-called special incarceration boot camp program and subsequently completed at least four months of satisfactory parole.", [⟨"at least four months",.ge,4,1,"month"⟩], (.fact "or (f) Completed the so-called special incarceration boot camp program and subsequently completed at least four months of satisfactory parole."), .nonoperative, 86793⟩,
  -- (2) Parolees shall only be eligible for consideration of termination of parole every 12 months.
  ⟨.duty, "Parolees", .yes, .no, "only be eligible for consideration of termination of parole every 12 months", [], (.fact "only be eligible for consideration of termination of parole every 12 months"), .review, 86794⟩,
  -- (Mass. Register #1485, 12/23/2022)
  ⟨.statement, "", .yes, .no, "(Mass. Register #1485, 12/23/2022)", [], (.fact "(Mass. Register #1485, 12/23/2022)"), .nonoperative, 86795⟩
]
def art6363 : Article := ⟨6363,"120 CMR 700.04",art6363p0⟩

-- 120 CMR 700.05 https://www.mass.gov/regulations/120-CMR-70000-termination-of-parole
def art6364p0 : Array Rule := #[
  -- (1) The Parole Board may, by a majority vote of all of the members, issue to a Parolee under its supervision a Certificate of Termination of sentence, provided that in the judgment of the Parole Board such termination shall be in the public interest.
  ⟨.permission, "The Parole Board", (.fact "provided that in the judgment of the Parole Board such termination shall be in the public interest"), .no, "by a majority vote of all of the members, issue to a Parolee under its supervision a Certificate of Termination of sentence", [], (.fact "by a majority vote of all of the members, issue to a Parolee under its supervision a Certificate of Termination of sentence"), .review, 86796⟩,
  -- (2) Factors taken under consideration by the Parole Board in determining whether a certificate of termination is in the public interest shall include, but are not limited to, the following:
  ⟨.inclusion, "Factors taken under consideration by the Parole Board in determining whether a certificate of termination is in the public interest", .yes, .no, "but are not limited to, the following", [], (.fact "but are not limited to, the following"), .review, 86797⟩,
  -- (a) The Parolee’s criminal history;
  ⟨.statement, "", .yes, .no, "(a) The Parolee’s criminal history;", [], (.fact "(a) The Parolee’s criminal history;"), .nonoperative, 86798⟩,
  -- (b) The nature and severity of the Parolee’s underlying offense for which the Parolee was granted a permit to be at liberty;
  ⟨.statement, "", .yes, .no, "(b) The nature and severity of the Parolee’s underlying offense for which the Parolee was granted a permit to be at liberty;", [], (.fact "(b) The nature and severity of the Parolee’s underlying offense for which the Parolee was granted a permit to be at liberty;"), .nonoperative, 86799⟩,
  -- (c) Whether the Parolee is under investigation by a law enforcement authority;
  ⟨.statement, "", .yes, .no, "(c) Whether the Parolee is under investigation by a law enforcement authority;", [], (.fact "(c) Whether the Parolee is under investigation by a law enforcement authority;"), .nonoperative, 86800⟩,
  -- (d) The Parolee’s history of violating the terms or conditions of parole;
  ⟨.statement, "", .yes, .no, "(d) The Parolee’s history of violating the terms or conditions of parole;", [], (.fact "(d) The Parolee’s history of violating the terms or conditions of parole;"), .nonoperative, 86801⟩,
  -- (e) The Parolee’s history of adjustment in the following areas: social, family, work, and attitude towards supervision;
  ⟨.statement, "", .yes, .no, "(e) The Parolee’s history of adjustment in the following areas: social, family, work, and attitude towards supervision;", [], (.fact "(e) The Parolee’s history of adjustment in the following areas: social, family, work, and attitude towards supervision;"), .nonoperative, 86802⟩,
  -- (f) Health; (g) Community service or involvement in the community;
  ⟨.statement, "", .yes, .no, "(f) Health; (g) Community service or involvement in the community;", [], (.fact "(f) Health; (g) Community service or involvement in the community;"), .nonoperative, 86803⟩,
  -- and (h) Positive pro-social accomplishments.
  ⟨.statement, "", .yes, .no, "and (h) Positive pro-social accomplishments.", [], (.fact "and (h) Positive pro-social accomplishments."), .nonoperative, 86804⟩
]
def art6364 : Article := ⟨6364,"120 CMR 700.05",art6364p0⟩

-- 120 CMR 700.06 https://www.mass.gov/regulations/120-CMR-70000-termination-of-parole
def art6365p0 : Array Rule := #[
  -- (1) Parolees seeking a Certificate of Termination shall submit a completed Termination Application to the Office of General Counsel.
  ⟨.duty, "Parolees seeking a Certificate of Termination", .yes, .no, "submit a completed Termination Application to the Office of General Counsel", [], (.fact "submit a completed Termination Application to the Office of General Counsel"), .draft, 86805⟩,
  -- (a) Upon request of the Parolee, the Parole Officers shall, within ten days of receipt of Parolee’s request, review the Parolee’s Termination Application and, if necessary, aid with gathering all required documents within the custody and control of the Parole Board to ensure the Termination Application is complete.
  ⟨.duty, "the Parole Officers", (.both (.fact "Upon request of the Parolee") (.fact "if necessary, aid with gathering all required documents within the custody and control of the Parole Board to ensure the Termination Application is complete")), .no, "within ten days of receipt of Parolee’s request, review the Parolee’s Termination Application and", [⟨"within ten days",.le,10,1,"day"⟩], (.fact "within ten days of receipt of Parolee’s request, review the Parolee’s Termination Application and"), .review, 86806⟩,
  -- The Parolee may also include letters of support and/or other documentation that they feel would be relevant to the Parole Board’s decision.
  ⟨.permission, "The Parolee", .yes, .no, "also include letters of support and/or other documentation that they feel would be relevant to the Parole Board’s decision", [], (.fact "also include letters of support and/or other documentation that they feel would be relevant to the Parole Board’s decision"), .review, 86807⟩,
  -- (b) Parolees may only submit one Termination Application per year as set forth in 120 CMR 700.04.
  ⟨.permission, "Parolees", .yes, .no, "only submit one Termination Application per year as set forth in 120 CMR 700.04", [], (.fact "only submit one Termination Application per year as set forth in 120 CMR 700.04"), .review, 86808⟩,
  -- (2) The Office of General Counsel shall review the Termination Application to determine if the Parolee meets the minimum eligibility requirements set forth in 120 CMR 700.04.
  ⟨.duty, "The Office of General Counsel", (.fact "if the Parolee meets the minimum eligibility requirements set forth in 120 CMR 700.04"), .no, "review the Termination Application to determine", [], (.fact "review the Termination Application to determine"), .draft, 86809⟩,
  -- (3) If the Office of General Counsel determines that the Parolee does not meet the minimum eligibility requirements, the Office of General Counsel shall, within ten days, notify the Parolee of its determination in writing that their Termination Application is not being referred to the Parole Board for review and vote.
  ⟨.duty, "the Office of General Counsel", (.fact "If the Office of General Counsel determines that the Parolee does not meet the minimum eligibility requirements"), .no, "within ten days, notify the Parolee of its determination in writing that their Termination Application is not being referred to the Parole Board for review and vote", [⟨"within ten days",.le,10,1,"day"⟩], (.fact "within ten days, notify the Parolee of its determination in writing that their Termination Application is not being referred to the Parole Board for review and vote"), .review, 86810⟩,
  -- The notice shall also indicate that the Parolee may submit another Termination Application in 12 months.
  ⟨.duty, "The notice", .yes, .no, "also indicate that the Parolee may submit another Termination Application in 12 months", [], (.fact "also indicate that the Parolee may submit another Termination Application in 12 months"), .review, 86811⟩,
  -- (4) If the Office of General Counsel determines that the Parolee meets the minimum eligibility requirements, the Office of General Counsel shall notify the Parolee and Chief of Field Services of its determination within ten days of receipt of the completed Termination Application and notify the Parole Board that the Termination Application will be provided for review and vote upon completion of the process set forth in 120 CMR 700.06(5).
  ⟨.duty, "the Office of General Counsel", (.both (.fact "If the Office of General Counsel determines that the Parolee meets the minimum eligibility requirements") (.fact "upon completion of the process set forth in 120 CMR 700.06(5)")), .no, "notify the Parolee and Chief of Field Services of its determination within ten days of receipt of the completed Termination Application and notify the Parole Board that the Termination Application will be provided for review and vote", [⟨"within ten days",.le,10,1,"day"⟩], (.fact "notify the Parolee and Chief of Field Services of its determination within ten days of receipt of the completed Termination Application and notify the Parole Board that the Termination Application will be provided for review and vote"), .review, 86812⟩,
  -- (5) The Chief of Field Services shall provide the following documents to the Office of the General Counsel within ten days of receipt of notification that the Parolee meets eligibility requirements:
  ⟨.duty, "The Chief of Field Services", .yes, .no, "provide the following documents to the Office of the General Counsel within ten days of receipt of notification that the Parolee meets eligibility requirements", [⟨"within ten days",.le,10,1,"day"⟩], (.both (.fact "provide the following documents to the Office of the General Counsel") (.quantity "elapsed | within ten days of receipt of notification that the Parolee meets eligibility requirements" ⟨"within ten days",.le,10,1,"day"⟩)), .review, 86813⟩,
  -- (a) The Parole Officer’s favorable or unfavorable recommendation for termination of Parole;
  ⟨.statement, "", .yes, .no, "(a) The Parole Officer’s favorable or unfavorable recommendation for termination of Parole;", [], (.fact "(a) The Parole Officer’s favorable or unfavorable recommendation for termination of Parole;"), .nonoperative, 86814⟩,
  -- (b) The Parole Supervisor’s favorable or unfavorable recommendation for termination of Parole;
  ⟨.statement, "", .yes, .no, "(b) The Parole Supervisor’s favorable or unfavorable recommendation for termination of Parole;", [], (.fact "(b) The Parole Supervisor’s favorable or unfavorable recommendation for termination of Parole;"), .nonoperative, 86815⟩,
  -- (c) The Deputy Chief’s favorable or unfavorable recommendation for termination of Parole;
  ⟨.statement, "", .yes, .no, "(c) The Deputy Chief’s favorable or unfavorable recommendation for termination of Parole;", [], (.fact "(c) The Deputy Chief’s favorable or unfavorable recommendation for termination of Parole;"), .nonoperative, 86816⟩,
  -- (d) BOP/III/Warrant Inquiries; and
  ⟨.statement, "", .yes, .no, "(d) BOP/III/Warrant Inquiries; and", [], (.fact "(d) BOP/III/Warrant Inquiries; and"), .nonoperative, 86817⟩,
  -- (e) Final written confirmation from law enforcement.
  ⟨.statement, "", .yes, .no, "(e) Final written confirmation from law enforcement.", [], (.fact "(e) Final written confirmation from law enforcement."), .nonoperative, 86818⟩,
  -- (6) The Office of General Counsel shall have 45 days from receipt of Termination Application from Parolee as set forth in 120 CMR700.06(1) to provide the Termination Application, along with the documents set forth in 120 CMR 700.06(5), to the Parole Board for review and vote.
  ⟨.duty, "The Office of General Counsel", .yes, .no, "have 45 days from receipt of Termination Application from Parolee as set forth in 120 CMR700.06(1) to provide the Termination Application, along with the documents set forth in 120 CMR 700.06(5), to the Parole Board for review and vote", [], (.fact "have 45 days from receipt of Termination Application from Parolee as set forth in 120 CMR700.06(1) to provide the Termination Application, along with the documents set forth in 120 CMR 700.06(5), to the Parole Board for review and vote"), .review, 86819⟩,
  -- (7) Prior to a vote, all certified CORI petitioners shall be contacted by the Victims Services Unit pursuant to M.G.L. c. 6, § 178A.
  ⟨.duty, "Prior to a vote, all certified CORI petitioners", .yes, .no, "be contacted by the Victims Services Unit pursuant to M.G.L. c. 6, § 178A", [], (.fact "be contacted by the Victims Services Unit pursuant to M.G.L. c. 6, § 178A"), .review, 86820⟩,
  -- (8) Within 60 days of receipt of the Termination Application from the Office of the General Counsel, the Parole Board shall vote in executive session in accordance with regulations governing Parole hearings and decision-making.
  ⟨.duty, "the Parole Board", (.fact "Within 60 days of receipt of the Termination Application from the Office of the General Counsel"), .no, "vote in executive session in accordance with regulations governing Parole hearings and decision-making", [⟨"Within 60 days",.le,60,1,"day"⟩], (.fact "vote in executive session in accordance with regulations governing Parole hearings and decision-making"), .review, 86821⟩,
  -- The Board may expand the timeline by a majority vote to allow for supplementation of the application and/or to conduct a hearing, as requested by the Parole Board.
  ⟨.permission, "The Board", .yes, .no, "expand the timeline by a majority vote to allow for supplementation of the application and/or to conduct a hearing, as requested by the Parole Board", [], (.fact "expand the timeline by a majority vote to allow for supplementation of the application and/or to conduct a hearing, as requested by the Parole Board"), .review, 86822⟩,
  -- (9) The Parole Board shall provide the Parolee with written notice of its final decision which shall be rendered no later than 30 days after the Parole Board vote.
  ⟨.duty, "The Parole Board", .yes, .no, "provide the Parolee with written notice of its final decision which shall be rendered no later than 30 days after the Parole Board vote", [⟨"no later than 30 days",.le,30,1,"day"⟩], (.fact "provide the Parolee with written notice of its final decision which shall be rendered no later than 30 days after the Parole Board vote"), .review, 86823⟩,
  -- In the event a Certificate of Termination is not granted, such notice shall include the reason[s] for the denial and that the Parolee may submit another Termination Application in one years’ time.
  ⟨.inclusion, "In the event a Certificate of Termination is not granted, such notice", .yes, .no, "the reason[s] for the denial and that the Parolee may submit another Termination Application in one years’ time", [], (.fact "the reason[s] for the denial and that the Parolee may submit another Termination Application in one years’ time"), .review, 86824⟩,
  -- (10) In the event a Certificate of Termination is granted, the Parole Board shall furnish a copy to the Commissioner of Correction and the judge who pronounced sentence, in accordance with the terms of M.G.L. c. 127, § 130A.
  ⟨.duty, "In the event a Certificate of Termination is granted, the Parole Board", .yes, .no, "furnish a copy to the Commissioner of Correction and the judge who pronounced sentence, in accordance with the terms of M.G.L. c. 127, § 130A", [], (.fact "furnish a copy to the Commissioner of Correction and the judge who pronounced sentence, in accordance with the terms of M.G.L. c. 127, § 130A"), .review, 86825⟩,
  -- In the event the judge who pronounced sentence is retired or deceased, a copy of the Certificate of Termination shall be forwarded to the Regional Administrative Justice of the Superior Court for the County in which the Parolee was sentenced.
  ⟨.duty, "In the event the judge", (.fact "who pronounced sentence is retired or deceased, a copy of the Certificate of Termination"), .no, "be forwarded to the Regional Administrative Justice of the Superior Court for the County in which the Parolee was sentenced", [], (.fact "be forwarded to the Regional Administrative Justice of the Superior Court for the County in which the Parolee was sentenced"), .review, 86826⟩,
  -- (11) Written notice of the Parole Board’s Certificates of Termination shall be provided to all certified CORI petitioners on the next business day following the date of notification to the parolee of the full Parole Board’s decision.
  ⟨.duty, "Written notice of the Parole Board’s Certificates of Termination", .yes, .no, "be provided to all certified CORI petitioners on the next business day following the date of notification to the parolee of the full Parole Board’s decision", [], (.fact "be provided to all certified CORI petitioners on the next business day following the date of notification to the parolee of the full Parole Board’s decision"), .review, 86827⟩
]
def art6365 : Article := ⟨6365,"120 CMR 700.06",art6365p0⟩

-- 120 CMR 700.07 https://www.mass.gov/regulations/120-CMR-70000-termination-of-parole
def art6366p0 : Array Rule := #[
  -- If any article, section, subsection, sentence, clause, or phrase of 120 CMR 700.00 is for any reason held to be unconstitutional, contrary to statute, or in excess of the statutory authority of the Secretary of Public Safety and Security or otherwise inoperative, such decision shall not affect the validity of any other article, section, subsection, sentence, clause, or phrase of 120 CMR 700.00.
  ⟨.ban, "section, subsection, sentence, clause, or phrase of 120 CMR 700.00 is for any reason held to be unconstitutional, contrary to statute, or in excess of the statutory authority of the Secretary of Public Safety and Security or otherwise inoperative, such decision", (.fact "If any article"), .no, "affect the validity of any other article, section, subsection, sentence, clause, or phrase of 120 CMR 700.00", [], (.fact "affect the validity of any other article, section, subsection, sentence, clause, or phrase of 120 CMR 700.00"), .review, 86828⟩,
  -- REGULATORY AUTHORITY 120 CMR 700.00: M.G.L. c. 27, § 5;
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 120 CMR 700.00: M.G.L. c. 27, § 5;", [], (.fact "REGULATORY AUTHORITY 120 CMR 700.00: M.G.L. c. 27, § 5;"), .nonoperative, 86829⟩,
  -- and M.G.L. c. 127, § 130A
  ⟨.statement, "", .yes, .no, "and M.G.L. c. 127, § 130A", [], (.fact "and M.G.L. c. 127, § 130A"), .nonoperative, 86830⟩
]
def art6366 : Article := ⟨6366,"120 CMR 700.07",art6366p0⟩

-- 120 CMR 900.01 https://www.mass.gov/regulations/120-CMR-90000-executive-clemency-generally
def art6367p0 : Array Rule := #[
  -- (1) The Advisory Board of Pardons shall review petitions for executive clemency, conduct hearings, and make recommendations to the Governor regarding petitions for executive clemency.
  ⟨.duty, "The Advisory Board of Pardons", .yes, .no, "review petitions for executive clemency, conduct hearings, and make recommendations to the Governor regarding petitions for executive clemency", [], (.both (.fact "review petitions for executive clemency, conduct hearings,") (.fact "make recommendations to the Governor regarding petitions for executive clemency")), .draft, 86831⟩,
  -- (2) The Advisory Board of Pardons shall be directed by the Governor's Executive Clemency Guidelines in its consideration of petitions for executive clemency.
  ⟨.duty, "The Advisory Board of Pardons", .yes, .no, "be directed by the Governor's Executive Clemency Guidelines in its consideration of petitions for executive clemency", [], (.fact "be directed by the Governor's Executive Clemency Guidelines in its consideration of petitions for executive clemency"), .review, 86832⟩,
  -- The petitioner must prove the merits of the petition by clear and convincing evidence, as defined in 120 CMR 100.00: Definitions.
  ⟨.duty, "The petitioner", .yes, .no, "prove the merits of the petition by clear and convincing evidence, as defined in 120 CMR 100.00: Definitions", [], (.fact "prove the merits of the petition by clear and convincing evidence, as defined in 120 CMR 100.00: Definitions"), .review, 86833⟩,
  -- (3) An Advisory Board member shall abstain from voting on petitions for executive clemency on the basis of personal involvement in the case which may present the appearance of impropriety or might prevent that member from making an impartial recommendation.
  ⟨.duty, "An Advisory Board member", .yes, .no, "abstain from voting on petitions for executive clemency on the basis of personal involvement in the case which may present the appearance of impropriety or might prevent that member from making an impartial recommendation", [], (.fact "abstain from voting on petitions for executive clemency on the basis of personal involvement in the case which may present the appearance of impropriety or might prevent that member from making an impartial recommendation"), .review, 86834⟩,
  -- (4) Upon receipt of a petition for executive clemency, the Advisory Board of Pardons shall notify interested parties pursuant to M.G.L. c. 127, § 154.
  ⟨.duty, "the Advisory Board of Pardons", (.fact "Upon receipt of a petition for executive clemency"), .no, "notify interested parties pursuant to M.G.L. c. 127, § 154", [], (.fact "notify interested parties pursuant to M.G.L. c. 127, § 154"), .review, 86835⟩,
  -- (5) A petition for executive clemency shall be reviewed administratively by the Advisory Board of Pardons for compliance with relevant Massachusetts General Laws and the Governor’s Executive Clemency Guidelines.
  ⟨.duty, "A petition for executive clemency", .yes, .no, "be reviewed administratively by the Advisory Board of Pardons for compliance with relevant Massachusetts General Laws and the Governor’s Executive Clemency Guidelines", [], (.fact "be reviewed administratively by the Advisory Board of Pardons for compliance with relevant Massachusetts General Laws and the Governor’s Executive Clemency Guidelines"), .review, 86836⟩,
  -- If the petition does not substantially comply with the criteria set by statute and the Governor’s Executive Clemency Guidelines, the Advisory Board of Pardons shall forward the petition to the Governor with a recommendation that the petition be denied and a statement of the reasons therefor.
  ⟨.duty, "the Advisory Board of Pardons", (.fact "If the petition does not substantially comply with the criteria set by statute and the Governor’s Executive Clemency Guidelines"), .no, "forward the petition to the Governor with a recommendation that the petition be denied and a statement of the reasons therefor", [], (.fact "forward the petition to the Governor with a recommendation that the petition be denied and a statement of the reasons therefor"), .review, 86837⟩,
  -- The Advisory Board of Pardons shall notify the petitioner of its recommendation.
  ⟨.duty, "The Advisory Board of Pardons", .yes, .no, "notify the petitioner of its recommendation", [], (.fact "notify the petitioner of its recommendation"), .draft, 86838⟩,
  -- (6) If a petition is deemed to be in compliance after the administrative review, the Advisory Board of Pardons shall conduct a preliminary investigation and prepare a case summary concerning the petitioner's criminal, social, and institutional histories, and any other facts deemed relevant to the merit of the petition.
  ⟨.duty, "the Advisory Board of Pardons", (.fact "If a petition is deemed to be in compliance after the administrative review"), .no, "conduct a preliminary investigation and prepare a case summary concerning the petitioner's criminal, social, and institutional histories, and any other facts deemed relevant to the merit of the petition", [], (.fact "conduct a preliminary investigation and prepare a case summary concerning the petitioner's criminal, social, and institutional histories, and any other facts deemed relevant to the merit of the petition"), .review, 86839⟩,
  -- (7) The Advisory Board of Pardons shall review the petition, case summary, any supporting documentation, and investigatory materials.
  ⟨.duty, "The Advisory Board of Pardons", .yes, .no, "review the petition, case summary, any supporting documentation, and investigatory materials", [], (.fact "review the petition, case summary, any supporting documentation, and investigatory materials"), .review, 86840⟩,
  -- After such review, the Advisory Board of Pardons may recommend denial of the petition or approve the scheduling of a hearing on the merits of the petition.
  ⟨.permission, "the Advisory Board of Pardons", (.fact "After such review"), .no, "recommend denial of the petition or approve the scheduling of a hearing on the merits of the petition", [], (.fact "recommend denial of the petition or approve the scheduling of a hearing on the merits of the petition"), .review, 86841⟩,
  -- Where investigation reveals that the petition does not substantially comply with the criteria set by statute and the Governor’s Executive Clemency Guidelines, the Advisory Board of Pardons shall forward the petition to the Governor with a recommendation that the petition be denied and a statement of the reasons therefor.
  ⟨.duty, "the Advisory Board of Pardons", (.fact "Where investigation reveals that the petition does not substantially comply with the criteria set by statute and the Governor’s Executive Clemency Guidelines"), .no, "forward the petition to the Governor with a recommendation that the petition be denied and a statement of the reasons therefor", [], (.fact "forward the petition to the Governor with a recommendation that the petition be denied and a statement of the reasons therefor"), .review, 86842⟩
]
def art6367 : Article := ⟨6367,"120 CMR 900.01",art6367p0⟩

-- 120 CMR 900.02 https://www.mass.gov/regulations/120-CMR-90000-executive-clemency-generally
def art6368p0 : Array Rule := #[
  -- (1) Where the Advisory Board of Pardons determines a petition merits a hearing, the Advisory Board of Pardons will notify the Governor, in writing, of its intention to hold a hearing.
  ⟨.procedure, "the Advisory Board of Pardons", (.fact "Where the Advisory Board of Pardons determines a petition merits a hearing"), .no, "the Governor, in writing, of its intention to hold a hearing", [], (.fact "the Governor, in writing, of its intention to hold a hearing"), .review, 86843⟩,
  -- (2) The Advisory Board of Pardons shall also notify the following parties of the hearing:
  ⟨.duty, "The Advisory Board of Pardons", .yes, .no, "also notify the following parties of the hearing", [], (.fact "also notify the following parties of the hearing"), .review, 86844⟩,
  -- (a) the Attorney General of the Commonwealth;
  ⟨.statement, "", .yes, .no, "(a) the Attorney General of the Commonwealth;", [], (.fact "(a) the Attorney General of the Commonwealth;"), .nonoperative, 86845⟩,
  -- (b) the Chief of Police of the municipality in which the crime was committed, if such can be ascertained;
  ⟨.statement, "", .yes, .no, "(b) the Chief of Police of the municipality in which the crime was committed, if such can be ascertained;", [], (.fact "(b) the Chief of Police of the municipality in which the crime was committed, if such can be ascertained;"), .nonoperative, 86846⟩,
  -- (c) the District Attorney in whose district sentence was imposed;
  ⟨.statement, "", .yes, .no, "(c) the District Attorney in whose district sentence was imposed;", [], (.fact "(c) the District Attorney in whose district sentence was imposed;"), .nonoperative, 86847⟩,
  -- (MA REG. # 1330, Dated 1-13-17) (d) the Secretary of Public Safety and Security;
  ⟨.statement, "", .yes, .no, "(MA REG. # 1330, Dated 1-13-17) (d) the Secretary of Public Safety and Security;", [], (.fact "(MA REG. # 1330, Dated 1-13-17) (d) the Secretary of Public Safety and Security;"), .nonoperative, 86848⟩,
  -- and (e) if the petitioner is incarcerated in a state facility, the Commissioner of Correction;
  ⟨.statement, "", .yes, .no, "and (e) if the petitioner is incarcerated in a state facility, the Commissioner of Correction;", [], (.fact "and (e) if the petitioner is incarcerated in a state facility, the Commissioner of Correction;"), .nonoperative, 86849⟩,
  -- or if the petitioner is incarcerated in a county facility, the county Sheriff, or his or her designee.
  ⟨.statement, "", .yes, .no, "or if the petitioner is incarcerated in a county facility, the county Sheriff, or his or her designee.", [], (.fact "or if the petitioner is incarcerated in a county facility, the county Sheriff, or his or her designee."), .nonoperative, 86850⟩,
  -- (3) Victims shall be notified of a hearing as provided in 120 CMR 400.00: Victim Input and Notification of Parole Hearings and Decisions.
  ⟨.duty, "Victims", .yes, .no, "be notified of a hearing as provided in 120 CMR 400.00: Victim Input and Notification of Parole Hearings and Decisions", [], (.fact "be notified of a hearing as provided in 120 CMR 400.00: Victim Input and Notification of Parole Hearings and Decisions"), .review, 86851⟩
]
def art6368 : Article := ⟨6368,"120 CMR 900.02",art6368p0⟩

-- 120 CMR 900.03 https://www.mass.gov/regulations/120-CMR-90000-executive-clemency-generally
def art6369p0 : Array Rule := #[
  -- (1) The burden shall be on the petitioner to show, by clear and convincing evidence, that executive clemency relief is appropriate.
  ⟨.duty, "The burden", .yes, .no, "be on the petitioner to show, by clear and convincing evidence, that executive clemency relief is appropriate", [], (.fact "be on the petitioner to show, by clear and convincing evidence, that executive clemency relief is appropriate"), .review, 86852⟩,
  -- See 120 CMR 100.00: Definitions. (2) The hearing process shall be a public proceeding as outlined in 120 CMR 301.06(2).
  ⟨.construction, "See 120 CMR 100.00: Definitions. (2) The hearing process", .yes, .no, "be a public proceeding as outlined in 120 CMR 301.06(2)", [], (.fact "be a public proceeding as outlined in 120 CMR 301.06(2)"), .review, 86853⟩,
  -- (3) At an executive session scheduled after the hearing, the Advisory Board of Pardons shall determine, by a majority vote, what recommendation to make to the Governor.
  ⟨.duty, "At an executive session scheduled after the hearing, the Advisory Board of Pardons", .yes, .no, "determine, by a majority vote, what recommendation to make to the Governor", [], (.fact "determine, by a majority vote, what recommendation to make to the Governor"), .draft, 86854⟩,
  -- Dissenting Advisory Board members may submit minority opinions for consideration by the Governor.
  ⟨.permission, "Dissenting Advisory Board members", .yes, .no, "submit minority opinions for consideration by the Governor", [], (.fact "submit minority opinions for consideration by the Governor"), .draft, 86855⟩,
  -- (4) The Advisory Board of Pardons shall submit its recommendation and supporting documents to the Governor expeditiously after forming arecommendation.
  ⟨.duty, "The Advisory Board of Pardons", .yes, .no, "submit its recommendation and supporting documents to the Governor expeditiously after forming arecommendation", [], (.fact "submit its recommendation and supporting documents to the Governor expeditiously after forming arecommendation"), .review, 86856⟩,
  -- The AdvisoryBoard of Pardons shall not disclose its recommendation, either verbally or in writing, until after such recommendation is submitted to the Office of the Governor.
  ⟨.ban, "The AdvisoryBoard of Pardons", .yes, .no, "disclose its recommendation, either verbally or in writing, until after such recommendation is submitted to the Office of the Governor", [], (.fact "disclose its recommendation, either verbally or in writing, until after such recommendation is submitted to the Office of the Governor"), .review, 86857⟩
]
def art6369 : Article := ⟨6369,"120 CMR 900.03",art6369p0⟩

-- 120 CMR 900.04 https://www.mass.gov/regulations/120-CMR-90000-executive-clemency-generally
def art6370p0 : Array Rule := #[
  -- (1) When the Advisory Board of Pardons submits their recommendation to the Governor, the Advisory Board of Pardons shall deem the petition denied from the date of express denial by the Governor, or when the Governor does not render a decision within the timeframe established by the Governor’s Executive Clemency Guidelines.
  ⟨.duty, "the Advisory Board of Pardons", (.both (.fact "When the Advisory Board of Pardons submits their recommendation to the Governor") (.fact "when the Governor does not render a decision within the timeframe established by the Governor’s Executive Clemency Guidelines")), .no, "deem the petition denied from the date of express denial by the Governor, or", [], (.fact "deem the petition denied from the date of express denial by the Governor, or"), .review, 86858⟩,
  -- The Advisory Board of Pardons shall not accept another petition from the petitioner within one calendar year from the date of the denial.
  ⟨.ban, "The Advisory Board of Pardons", .yes, .no, "accept another petition from the petitioner within one calendar year from the date of the denial", [], (.fact "accept another petition from the petitioner within one calendar year from the date of the denial"), .draft, 86859⟩,
  -- (2) The Advisory Board of Pardons may waive the refiling restrictions in 120 CMR 900.04(1) if the petitioner demonstrates a material and compelling change in circumstances.
  ⟨.permission, "The Advisory Board of Pardons", (.fact "if the petitioner demonstrates a material and compelling change in circumstances"), .no, "waive the refiling restrictions in 120 CMR 900.04(1)", [], (.fact "waive the refiling restrictions in 120 CMR 900.04(1)"), .review, 86860⟩
]
def art6370 : Article := ⟨6370,"120 CMR 900.04",art6370p0⟩

-- 120 CMR 900.05 https://www.mass.gov/regulations/120-CMR-90000-executive-clemency-generally
def art6371p0 : Array Rule := #[
  -- (1) The petition for commutation of sentence or pardon of offenses and all supporting documentation shall be public records upon filing of the petition with the Office of the Governor.
  ⟨.duty, "The petition for commutation of sentence or pardon of offenses and all supporting documentation", (.fact "upon filing of the petition with the Office of the Governor"), .no, "be public records", [], (.fact "be public records"), .review, 86861⟩,
  -- (2) Any supporting documentation or testimony presented at a commutation or pardon hearing shall become a public record upon completion of the hearing.
  ⟨.duty, "Any supporting documentation or testimony presented at a commutation or pardon hearing", (.fact "upon completion of the hearing"), .no, "become a public record", [], (.fact "become a public record"), .draft, 86862⟩,
  -- Any documents or testimony submitted subsequent to a hearing, and the Advisory Board of Pardons recommendation to the Governor, shall become public records upon receipt by the Governor of the Advisory Board of Pardons recommendation.
  ⟨.duty, "Any documents or testimony submitted subsequent to a hearing, and the Advisory Board of Pardons recommendation to the Governor", (.fact "upon receipt by the Governor of the Advisory Board of Pardons recommendation"), .no, "become public records", [], (.fact "become public records"), .draft, 86863⟩,
  -- (3) Notwithstanding 120 CMR 900.05(1) and (2), the Advisory Board of Pardons may designate any information as confidential, and such information shall be transmitted to the Governor under seal.
  ⟨.permission, "the Advisory Board of Pardons", (.fact "Notwithstanding 120 CMR 900.05(1) and (2)"), .no, "designate any information as confidential, and such information shall be transmitted to the Governor under seal", [], (.fact "designate any information as confidential, and such information shall be transmitted to the Governor under seal"), .review, 86864⟩,
  -- Information designated confidential shall not be considered a public record.
  ⟨.construction, "Information designated confidential", .yes, .no, "be considered a public record", [], (.fact "be considered a public record"), .review, 86865⟩,
  -- See M.G.L. c. 127, § 154. REGULATORY AUTHORITY 120 CMR 900.00: M.G.L. c. 27, §§ 4 through 7;
  ⟨.statement, "", .yes, .no, "See M.G.L. c. 127, § 154. REGULATORY AUTHORITY 120 CMR 900.00: M.G.L. c. 27, §§ 4 through 7;", [], (.fact "See M.G.L. c. 127, § 154. REGULATORY AUTHORITY 120 CMR 900.00: M.G.L. c. 27, §§ 4 through 7;"), .nonoperative, 86866⟩,
  -- c. 127, §§ 152 through 169.
  ⟨.statement, "", .yes, .no, "c. 127, §§ 152 through 169.", [], (.fact "c. 127, §§ 152 through 169."), .nonoperative, 86867⟩
]
def art6371 : Article := ⟨6371,"120 CMR 900.05",art6371p0⟩

-- 121 CMR 1.03 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6372p0 : Array Rule := #[
  -- applicable, as specified in 121 CMR 1.000, to appeals of decisions made under the Massachusetts Refugee Resettlement Program (MRRP), 121 CMR 2.000: Massachusetts Refugee Resettlement Program, and 121 CMR 3.000: Auxiliary Activities.
  ⟨.statement, "", .yes, .no, "applicable, as specified in 121 CMR 1.000, to appeals of decisions made under the Massachusetts Refugee Resettlement Program (MRRP), 121 CMR 2.000: Massachusetts Refugee Resettlement Program, and 121 CMR 3.000: Auxiliary Activities.", [], (.fact "applicable, as specified in 121 CMR 1.000, to appeals of decisions made under the Massachusetts Refugee Resettlement Program (MRRP), 121 CMR 2.000: Massachusetts Refugee Resettlement Program, and 121 CMR 3.000: Auxiliary Activities."), .nonoperative, 86868⟩,
  -- (MA REG. # 1328, Dated 12-16-16) 801 CMR 1.02: Informal/Fair Hearing Rules, 1.03: Miscellaneous Provisions Applicable to All Adjudicatory Proceedings are incorporated in 121 CMR 1.000 and govern the conduct of hearings under the Massachusetts Refugee Resettlement Program (MRRP), for an applicant or participant appealing an adverse action or failure to act by a Case Management Provider.
  ⟨.scope, "(MA REG. # 1328, Dated 12-16-16) 801 CMR 1.02: Informal/Fair Hearing Rules, 1.03: Miscellaneous Provisions Applicable to All Adjudicatory Proceedings are incorporated in 121 CMR 1.000 and", .yes, .no, "the conduct of hearings under the Massachusetts Refugee Resettlement Program (MRRP), for an applicant or participant appealing an adverse action or failure to act by a Case Management Provider", [], (.fact "the conduct of hearings under the Massachusetts Refugee Resettlement Program (MRRP), for an applicant or participant appealing an adverse action or failure to act by a Case Management Provider"), .review, 86869⟩,
  -- 121 CMR 1.000, is intended to supplement those regulations.
  ⟨.statement, "", .yes, .no, "121 CMR 1.000, is intended to supplement those regulations.", [], (.fact "121 CMR 1.000, is intended to supplement those regulations."), .nonoperative, 86870⟩,
  -- The Office for Refugees and Immigrants (ORI) may enter into inter-departmental service agreements with other state agencies or outside independent hearing officers to conduct hearings.
  ⟨.permission, "The Office for Refugees and Immigrants (ORI)", .yes, .no, "enter into inter-departmental service agreements with other state agencies or outside independent hearing officers to conduct hearings", [], (.fact "enter into inter-departmental service agreements with other state agencies or outside independent hearing officers to conduct hearings"), .review, 86871⟩
]
def art6372 : Article := ⟨6372,"121 CMR 1.03",art6372p0⟩

-- 121 CMR 1.100 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6373p0 : Array Rule := #[
  -- 121 CMR 1.000 is promulgated pursuant to M.G.L. c. 6, § 207, c. 30A;
  ⟨.statement, "", .yes, .no, "121 CMR 1.000 is promulgated pursuant to M.G.L. c. 6, § 207, c. 30A;", [], (.fact "121 CMR 1.000 is promulgated pursuant to M.G.L. c. 6, § 207, c. 30A;"), .nonoperative, 86872⟩,
  -- 45 CFR 205.10, 400.23, 400.54 and 400.83;
  ⟨.statement, "", .yes, .no, "45 CFR 205.10, 400.23, 400.54 and 400.83;", [], (.fact "45 CFR 205.10, 400.23, 400.54 and 400.83;"), .nonoperative, 86873⟩,
  -- 801 CMR 1.02: Informal/Fair Hearing Rules and
  ⟨.statement, "", .yes, .no, "801 CMR 1.02: Informal/Fair Hearing Rules and", [], (.fact "801 CMR 1.02: Informal/Fair Hearing Rules and"), .nonoperative, 86874⟩
]
def art6373 : Article := ⟨6373,"121 CMR 1.100",art6373p0⟩

-- 121 CMR 1.110 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6374p0 : Array Rule := #[
  -- A fair hearing is an appeal of an action proposed, taken or not taken by a Case Management Provider.
  ⟨.statement, "", .yes, .no, "A fair hearing is an appeal of an action proposed, taken or not taken by a Case Management Provider.", [], (.fact "A fair hearing is an appeal of an action proposed, taken or not taken by a Case Management Provider."), .nonoperative, 86875⟩,
  -- The hearing is conducted by a hearing officer who is the ORI Director or designated by him or her.
  ⟨.statement, "", .yes, .no, "The hearing is conducted by a hearing officer who is the ORI Director or designated by him or her.", [], (.fact "The hearing is conducted by a hearing officer who is the ORI Director or designated by him or her."), .nonoperative, 86876⟩,
  -- The hearing shall be conducted in a fair and impartial manner and determine the legal rights, duties, benefits, or privileges of applicants and participants.
  ⟨.duty, "The hearing", .yes, .no, "be conducted in a fair and impartial manner and determine the legal rights, duties, benefits, or privileges of applicants and participants", [], (.fact "be conducted in a fair and impartial manner and determine the legal rights, duties, benefits, or privileges of applicants and participants"), .review, 86877⟩,
  -- The hearing officer's decision is based on the facts, the law, and the other circumstances of the case as presented by the parties.
  ⟨.procedure, "The hearing officer's decision", .yes, .no, "the facts, the law, and the other circumstances of the case as presented by the parties", [], (.fact "the facts, the law, and the other circumstances of the case as presented by the parties"), .review, 86878⟩,
  -- The decision of the hearing officer is not subject to review by the ORI Director.
  ⟨.exceptionRule, "The decision of the hearing officer", .yes, .no, "review by the ORI Director", [], (.fact "review by the ORI Director"), .review, 86879⟩,
  -- The decision of the impartial hearing officer is a final agency decision within the meaning of the state Administrative Procedures Act, M.G.L. c. 30A.
  ⟨.statement, "", .yes, .no, "The decision of the impartial hearing officer is a final agency decision within the meaning of the state Administrative Procedures Act, M.G.L. c. 30A.", [], (.fact "The decision of the impartial hearing officer is a final agency decision within the meaning of the state Administrative Procedures Act, M.G.L. c. 30A."), .nonoperative, 86880⟩
]
def art6374 : Article := ⟨6374,"121 CMR 1.110",art6374p0⟩

-- 121 CMR 1.120 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6375p0 : Array Rule := #[
  -- The following terms are used primarily in 121 CMR 1.000: Adequate Notice.
  ⟨.statement, "", .yes, .no, "The following terms are used primarily in 121 CMR 1.000: Adequate Notice.", [], (.fact "The following terms are used primarily in 121 CMR 1.000: Adequate Notice."), .nonoperative, 86881⟩,
  -- A written notice of an intended action to reduce, suspend or terminate assistance.
  ⟨.statement, "", .yes, .no, "A written notice of an intended action to reduce, suspend or terminate assistance.", [], (.fact "A written notice of an intended action to reduce, suspend or terminate assistance."), .nonoperative, 86882⟩,
  -- It must contain: (a) a statement of the intended action;
  ⟨.duty, "It", .yes, .no, "contain: (a) a statement of the intended action", [], (.fact "contain: (a) a statement of the intended action"), .review, 86883⟩,
  -- (b) the reason(s) for the intended action;
  ⟨.statement, "", .yes, .no, "(b) the reason(s) for the intended action;", [], (.fact "(b) the reason(s) for the intended action;"), .nonoperative, 86884⟩,
  -- (c) a citation to the regulation(s) supporting the action;
  ⟨.statement, "", .yes, .no, "(c) a citation to the regulation(s) supporting the action;", [], (.fact "(c) a citation to the regulation(s) supporting the action;"), .nonoperative, 86885⟩,
  -- (d) an explanation of the right and procedures to request a fair hearing;
  ⟨.statement, "", .yes, .no, "(d) an explanation of the right and procedures to request a fair hearing;", [], (.fact "(d) an explanation of the right and procedures to request a fair hearing;"), .nonoperative, 86886⟩,
  -- (e) the circumstances under which assistance is continued if a hearing is requested;
  ⟨.statement, "", .yes, .no, "(e) the circumstances under which assistance is continued if a hearing is requested;", [], (.fact "(e) the circumstances under which assistance is continued if a hearing is requested;"), .nonoperative, 86887⟩,
  -- and (f) a statement that if the action is upheld, assistance paid pending appeal is subject to recovery.
  ⟨.scope, "and (f) a statement", (.both (.fact "if the action is upheld") (.fact "that assistance paid pending appeal")), .no, "recovery", [], (.fact "recovery"), .review, 86888⟩,
  -- Appeal. A written request for a fair hearing on an action proposed or taken by a Case Management Provider or on the Provider's failure to act.
  ⟨.definition, "Appeal", .yes, .no, "A written request for a fair hearing on an action proposed or taken by a Case Management Provider or on the Provider's failure to act", [], (.fact "A written request for a fair hearing on an action proposed or taken by a Case Management Provider or on the Provider's failure to act"), .review, 86889⟩,
  -- Appellant. An applicant or participant requesting a fair hearing.
  ⟨.definition, "Appellant", .yes, .no, "An applicant or participant requesting a fair hearing", [], (.fact "An applicant or participant requesting a fair hearing"), .review, 86890⟩,
  -- Applicant. A person or family who has applied or been denied the opportunity to apply for benefits available under MRRP.
  ⟨.definition, "Applicant", .yes, .no, "A person or family who has applied or been denied the opportunity to apply for benefits available under MRRP", [], (.fact "A person or family who has applied or been denied the opportunity to apply for benefits available under MRRP"), .review, 86891⟩,
  -- Assistance. Case Management, an employment service(s), or financial or medical assistance offered under MRRP.
  ⟨.statement, "", .yes, .no, "Assistance. Case Management, an employment service(s), or financial or medical assistance offered under MRRP.", [], (.fact "Assistance. Case Management, an employment service(s), or financial or medical assistance offered under MRRP."), .nonoperative, 86892⟩,
  -- Authorized Representative. A person who is authorized in writing by the appellant to represent him or her at a hearing.
  ⟨.definition, "Authorized Representative", .yes, .no, "A person who is authorized in writing by the appellant to represent him or her at a hearing", [], (.fact "A person who is authorized in writing by the appellant to represent him or her at a hearing"), .review, 86893⟩,
  -- Fair Hearing. A proceeding conducted by the ORI Director or his or her designee who shall be an impartial hearing officer appointed to review an action proposed, taken or not taken by a Case Management Provider, which has been appealed.
  ⟨.construction, "Fair Hearing. A proceeding conducted by the ORI Director or his or her designee", (.fact "who"), .no, "be an impartial hearing officer appointed to review an action proposed, taken or not taken by a Case Management Provider, which has been appealed", [], (.fact "be an impartial hearing officer appointed to review an action proposed, taken or not taken by a Case Management Provider, which has been appealed"), .review, 86894⟩,
  -- If the hearing is conducted by an appointed hearing officer, the decision of the hearing officer shall not be subject to review by the ORI Director.
  ⟨.ban, "the decision of the hearing officer", (.both (.fact "If the hearing is conducted by an appointed hearing officer") (.fact "subject to review by the ORI Director")), .no, "be", [], (.fact "be"), .review, 86895⟩,
  -- The decision of the hearing officer shall be a final agency decision within the meaning of and subject to judicial review under M.G.L. c. 30A.
  ⟨.construction, "The decision of the hearing officer", (.fact "subject to judicial review under M.G.L. c. 30A"), .no, "be a final agency decision within the meaning of and", [], (.fact "be a final agency decision within the meaning of and"), .review, 86896⟩,
  -- Interpreter. A person who translates for the appellant, when the appellant's primary language is not English or when the appellant is deaf or hearing-impaired.
  ⟨.definition, "Interpreter", (.either (.fact "when the appellant's primary language is not English") (.fact "when the appellant is deaf or hearing-impaired")), .no, "A person who translates for the appellant", [], (.fact "A person who translates for the appellant"), .review, 86897⟩,
  -- The interpreter is sworn to make an impartial and accurate translation of the events occurring at the hearing.
  ⟨.statement, "", .yes, .no, "The interpreter is sworn to make an impartial and accurate translation of the events occurring at the hearing.", [], (.fact "The interpreter is sworn to make an impartial and accurate translation of the events occurring at the hearing."), .nonoperative, 86898⟩,
  -- Party. The appellant or a Case Management Provider.
  ⟨.definition, "Party", .yes, .no, "The appellant or a Case Management Provider", [], (.fact "The appellant or a Case Management Provider"), .review, 86899⟩,
  -- Subpoena. A document which commands a witness to attend and give testimony before a court or an administrative proceeding such as a fair hearing, at a scheduled time and place.
  ⟨.definition, "Subpoena", .yes, .no, "A document which commands a witness to attend and give testimony before a court or an administrative proceeding such as a fair hearing, at a scheduled time and place", [], (.fact "A document which commands a witness to attend and give testimony before a court or an administrative proceeding such as a fair hearing, at a scheduled time and place"), .review, 86900⟩,
  -- A subpoena also can require a witness to produce before the court or administrative proceeding any books, documents, papers, records, or tangible evidence relating to any matter in question at the hearing.
  ⟨.statement, "", .yes, .no, "A subpoena also can require a witness to produce before the court or administrative proceeding any books, documents, papers, records, or tangible evidence relating to any matter in question at the hearing.", [], (.fact "A subpoena also can require a witness to produce before the court or administrative proceeding any books, documents, papers, records, or tangible evidence relating to any matter in question at the hearing."), .nonoperative, 86901⟩,
  -- Timely Notice. Adequate notice mailed or given to a refugee at least ten calendar days prior to the effective date of an intended action.
  ⟨.statement, "", .yes, .no, "Timely Notice. Adequate notice mailed or given to a refugee at least ten calendar days prior to the effective date of an intended action.", [], (.fact "Timely Notice. Adequate notice mailed or given to a refugee at least ten calendar days prior to the effective date of an intended action."), .nonoperative, 86902⟩
]
def art6375 : Article := ⟨6375,"121 CMR 1.120",art6375p0⟩

-- 121 CMR 1.200 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6376p0 : Array Rule := #[
  -- If the ORI Director is not going to preside as the hearing officer, he or she shall designate an impartial person or persons to conduct hearings and make decisions under 121 CMR 1.000.
  ⟨.duty, "he or she", (.fact "If the ORI Director is not going to preside as the hearing officer"), .no, "designate an impartial person or persons to conduct hearings and make decisions under 121 CMR 1.000", [], (.fact "designate an impartial person or persons to conduct hearings and make decisions under 121 CMR 1.000"), .review, 86903⟩,
  -- No person shall attempt to interfere with or influence the decision of the hearing officer or the implementation of the decision.
  ⟨.ban, "person", .yes, .no, "attempt to interfere with or influence the decision of the hearing officer or the implementation of the decision", [], (.fact "attempt to interfere with or influence the decision of the hearing officer or the implementation of the decision"), .review, 86904⟩,
  -- No person shall review the decision of the hearing officer prior to its issuance.
  ⟨.ban, "person", .yes, .no, "review the decision of the hearing officer prior to its issuance", [], (.fact "review the decision of the hearing officer prior to its issuance"), .draft, 86905⟩,
  -- Neither the ORI Director nor an appointed hearing officer shall preside in a hearing in which a decision in which he or she has had prior involvement is in dispute.
  ⟨.duty, "Neither the ORI Director nor an appointed hearing officer", .yes, .no, "preside in a hearing in which a decision in which he or she has had prior involvement is in dispute", [], (.fact "preside in a hearing in which a decision in which he or she has had prior involvement is in dispute"), .review, 86906⟩
]
def art6376 : Article := ⟨6376,"121 CMR 1.200",art6376p0⟩

-- 121 CMR 1.210 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6377p0 : Array Rule := #[
  -- (1) The hearing officer has a duty to:
  ⟨.statement, "", .yes, .no, "(1) The hearing officer has a duty to:", [], (.fact "(1) The hearing officer has a duty to:"), .nonoperative, 86907⟩,
  -- (a) Administer the oath or affirmation to anyone who will testify at the hearing and to an interpreter/translator;
  ⟨.procedure, "Administer the oath or affirmation to anyone", (.fact "who"), .no, "testify at the hearing and to an interpreter/translator", [], (.fact "testify at the hearing and to an interpreter/translator"), .review, 86908⟩,
  -- (b) Insure that everyone present has a full opportunity to offer all information necessary to decide the issues involved and protect the rights of the parties;
  ⟨.statement, "", .yes, .no, "(b) Insure that everyone present has a full opportunity to offer all information necessary to decide the issues involved and protect the rights of the parties;", [], (.fact "(b) Insure that everyone present has a full opportunity to offer all information necessary to decide the issues involved and protect the rights of the parties;"), .nonoperative, 86909⟩,
  -- (c) Insure an orderly presentation of the evidence;
  ⟨.statement, "", .yes, .no, "(c) Insure an orderly presentation of the evidence;", [], (.fact "(c) Insure an orderly presentation of the evidence;"), .nonoperative, 86910⟩,
  -- (d) Give all parties a full opportunity to present their claims orally or in writing and to secure witnesses and evidence to establish their claims;
  ⟨.statement, "", .yes, .no, "(d) Give all parties a full opportunity to present their claims orally or in writing and to secure witnesses and evidence to establish their claims;", [], (.fact "(d) Give all parties a full opportunity to present their claims orally or in writing and to secure witnesses and evidence to establish their claims;"), .nonoperative, 86911⟩,
  -- (e) Receive, rule on, exclude, or limit evidence;
  ⟨.statement, "", .yes, .no, "(e) Receive, rule on, exclude, or limit evidence;", [], (.fact "(e) Receive, rule on, exclude, or limit evidence;"), .nonoperative, 86912⟩,
  -- (f) Introduce into the record by reference or production any regulations, statutes, memoranda, or other materials he or she believes relevant to the issues at the hearing;
  ⟨.statement, "", .yes, .no, "(f) Introduce into the record by reference or production any regulations, statutes, memoranda, or other materials he or she believes relevant to the issues at the hearing;", [], (.fact "(f) Introduce into the record by reference or production any regulations, statutes, memoranda, or other materials he or she believes relevant to the issues at the hearing;"), .nonoperative, 86913⟩,
  -- (g) Insure a record is made of the proceedings;
  ⟨.statement, "", .yes, .no, "(g) Insure a record is made of the proceedings;", [], (.fact "(g) Insure a record is made of the proceedings;"), .nonoperative, 86914⟩,
  -- (h) Make a fair, independent and impartial decision based on the issues and evidence presented at the hearing and in accordance with the law and, when appropriate, order ORI or Case Management Provider action;
  ⟨.statement, "", .yes, .no, "(h) Make a fair, independent and impartial decision based on the issues and evidence presented at the hearing and in accordance with the law and, when appropriate, order ORI or Case Management Provider action;", [], (.fact "(h) Make a fair, independent and impartial decision based on the issues and evidence presented at the hearing and in accordance with the law and, when appropriate, order ORI or Case Management Provider action;"), .nonoperative, 86915⟩,
  -- and (i) Inform appellants who are not fluent in English of the right to a full and accurate interpretation by their own interpreter, or by an ORI-provided interpreter.
  ⟨.statement, "", .yes, .no, "and (i) Inform appellants who are not fluent in English of the right to a full and accurate interpretation by their own interpreter, or by an ORI-provided interpreter.", [], (.fact "and (i) Inform appellants who are not fluent in English of the right to a full and accurate interpretation by their own interpreter, or by an ORI-provided interpreter."), .nonoperative, 86916⟩,
  -- All statements, including questions, answers and comments, of the appellant, hearing officer, witnesses, and any other persons participating in the hearing, shall be fully translated without any alteration.
  ⟨.duty, "All statements, including questions, answers and comments, of the appellant, hearing officer, witnesses, and any other persons participating in the hearing", .yes, .no, "be fully translated without any alteration", [], (.fact "be fully translated without any alteration"), .review, 86917⟩,
  -- (2) The hearing officer has the power to:
  ⟨.permission, "The hearing officer", .yes, .no, "(2) The hearing officer has the power to:", [], (.fact "(2) The hearing officer has the power to:"), .review, 86918⟩,
  -- (a) Limit attendance at the hearing;
  ⟨.statement, "", .yes, .no, "(a) Limit attendance at the hearing;", [], (.fact "(a) Limit attendance at the hearing;"), .nonoperative, 86919⟩,
  -- (b) Change the date, time, or place of the hearing;
  ⟨.statement, "", .yes, .no, "(b) Change the date, time, or place of the hearing;", [], (.fact "(b) Change the date, time, or place of the hearing;"), .nonoperative, 86920⟩,
  -- (c) Request a statement of the issue(s) and define the issue(s);
  ⟨.statement, "", .yes, .no, "(c) Request a statement of the issue(s) and define the issue(s);", [], (.fact "(c) Request a statement of the issue(s) and define the issue(s);"), .nonoperative, 86921⟩,
  -- (d) Regulate the presentation of evidence to insure a complete record of the proceedings;
  ⟨.scope, "", .yes, .no, "the presentation of evidence to insure a complete record of the proceedings", [], (.fact "the presentation of evidence to insure a complete record of the proceedings"), .review, 86922⟩,
  -- (e) Issue subpoenas on his or her own or upon request of any party;
  ⟨.statement, "", .yes, .no, "(e) Issue subpoenas on his or her own or upon request of any party;", [], (.fact "(e) Issue subpoenas on his or her own or upon request of any party;"), .nonoperative, 86923⟩,
  -- (f) Examine witnesses; (g) Continue the hearing to permit either party to produce additional evidence, witnesses, or other materials;
  ⟨.statement, "", .yes, .no, "(f) Examine witnesses; (g) Continue the hearing to permit either party to produce additional evidence, witnesses, or other materials;", [], (.fact "(f) Examine witnesses; (g) Continue the hearing to permit either party to produce additional evidence, witnesses, or other materials;"), .nonoperative, 86924⟩,
  -- (h) Authorize, when appropriate, ORI to pay for the costs of an independent medical examination;
  ⟨.statement, "", .yes, .no, "(h) Authorize, when appropriate, ORI to pay for the costs of an independent medical examination;", [], (.fact "(h) Authorize, when appropriate, ORI to pay for the costs of an independent medical examination;"), .nonoperative, 86925⟩,
  -- (i) Rule on any requests that may be made during the hearing;
  ⟨.permission, "Rule on any requests", (.fact "that"), .no, "be made during the hearing", [], (.fact "be made during the hearing"), .review, 86926⟩,
  -- (j) Reconvene the hearing at his or her discretion at any time prior to making the final decision under 121 CMR 1.635;
  ⟨.statement, "", .yes, .no, "(j) Reconvene the hearing at his or her discretion at any time prior to making the final decision under 121 CMR 1.635;", [], (.fact "(j) Reconvene the hearing at his or her discretion at any time prior to making the final decision under 121 CMR 1.635;"), .nonoperative, 86927⟩,
  -- and (k) Order parties to submit briefs.
  ⟨.statement, "", .yes, .no, "and (k) Order parties to submit briefs.", [], (.fact "and (k) Order parties to submit briefs."), .nonoperative, 86928⟩
]
def art6377 : Article := ⟨6377,"121 CMR 1.210",art6377p0⟩

-- 121 CMR 1.300 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6378p0 : Array Rule := #[
  -- The appellant shall have the right to:
  ⟨.duty, "The appellant", .yes, .no, "have the right to", [], (.fact "have the right to"), .review, 86929⟩,
  -- (a) Be assisted by an authorized representative;
  ⟨.statement, "", .yes, .no, "(a) Be assisted by an authorized representative;", [], (.fact "(a) Be assisted by an authorized representative;"), .nonoperative, 86930⟩,
  -- (b) Present witnesses; (c) Introduce evidence from his or her case record or any other pertinent Case Management Provider documents;
  ⟨.statement, "", .yes, .no, "(b) Present witnesses; (c) Introduce evidence from his or her case record or any other pertinent Case Management Provider documents;", [], (.fact "(b) Present witnesses; (c) Introduce evidence from his or her case record or any other pertinent Case Management Provider documents;"), .nonoperative, 86931⟩,
  -- (d) Present and establish all relevant facts and circumstances by oral testimony and documentary evidence;
  ⟨.statement, "", .yes, .no, "(d) Present and establish all relevant facts and circumstances by oral testimony and documentary evidence;", [], (.fact "(d) Present and establish all relevant facts and circumstances by oral testimony and documentary evidence;"), .nonoperative, 86932⟩,
  -- (e) Present oral and written arguments without undue interference;
  ⟨.statement, "", .yes, .no, "(e) Present oral and written arguments without undue interference;", [], (.fact "(e) Present oral and written arguments without undue interference;"), .nonoperative, 86933⟩,
  -- (f) Question or refute any testimony, and confront and cross-examine adverse witnesses.
  ⟨.statement, "", .yes, .no, "(f) Question or refute any testimony, and confront and cross-examine adverse witnesses.", [], (.fact "(f) Question or refute any testimony, and confront and cross-examine adverse witnesses."), .nonoperative, 86934⟩,
  -- (g) Be assisted by an interpreter when limited English proficiency prevents adequate participation in the fair hearing.
  ⟨.statement, "", .yes, .no, "(g) Be assisted by an interpreter when limited English proficiency prevents adequate participation in the fair hearing.", [], (.fact "(g) Be assisted by an interpreter when limited English proficiency prevents adequate participation in the fair hearing."), .nonoperative, 86935⟩
]
def art6378 : Article := ⟨6378,"121 CMR 1.300",art6378p0⟩

-- 121 CMR 1.310 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6379p0 : Array Rule := #[
  -- (1) An appellant has the right to be represented at his or her own expense by any person who is authorized in writing to do so or who accompanies the appellant to the hearing.
  ⟨.right, "An appellant", .yes, .no, "be represented at his or her own expense by any person who is authorized in writing to do so or who accompanies the appellant to the hearing", [], (.fact "be represented at his or her own expense by any person who is authorized in writing to do so or who accompanies the appellant to the hearing"), .review, 86936⟩,
  -- The appellant shall submit a signed authorization, prior to or at the hearing, containing the name, address, and telephone number of the representative.
  ⟨.duty, "The appellant", .yes, .no, "submit a signed authorization, prior to or at the hearing, containing the name, address, and telephone number of the representative", [], (.fact "submit a signed authorization, prior to or at the hearing, containing the name, address, and telephone number of the representative"), .review, 86937⟩,
  -- A representative may exercise on a party's behalf the rights and powers vested in that party by 121 CMR 1.000.
  ⟨.permission, "A representative", .yes, .no, "exercise on a party's behalf the rights and powers vested in that party by 121 CMR 1.000", [], (.fact "exercise on a party's behalf the rights and powers vested in that party by 121 CMR 1.000"), .review, 86938⟩,
  -- (2) Where an interpreter also acts as the appellant's authorized representative, the appellant shall sign a statement acknowledging such roles and waiving any objection to having the representative/interpreter serve in both capacities.
  ⟨.duty, "the appellant", (.fact "Where an interpreter also acts as the appellant's authorized representative"), .no, "sign a statement acknowledging such roles and waiving any objection to having the representative/interpreter serve in both capacities", [], (.fact "sign a statement acknowledging such roles and waiving any objection to having the representative/interpreter serve in both capacities"), .review, 86939⟩
]
def art6379 : Article := ⟨6379,"121 CMR 1.310",art6379p0⟩

-- 121 CMR 1.320 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6380p0 : Array Rule := #[
  -- (1) ORI shall inform appellants that, upon reasonable request, it will provide auxiliary aids to appellants who have impaired sensory, manual or speaking skills if the impairment(s) would prevent adequate participation of the appellant at the hearing.
  ⟨.duty, "ORI", (.fact "upon reasonable request, it will provide auxiliary aids to appellants who have impaired sensory, manual or speaking skills if the impairment(s) would prevent adequate participation of the appellant at the hearing"), .no, "inform appellants that", [], (.fact "inform appellants that"), .review, 86940⟩,
  -- ORI shall appoint an interpreter for an appellant who is deaf or hearing-impaired, unless the appellant provides his or her own interpreter or knowingly and voluntarily signs a waiver of interpreter assistance.
  ⟨.duty, "ORI", .yes, (.fact "unless the appellant provides his or her own interpreter or knowingly and voluntarily signs a waiver of interpreter assistance"), "appoint an interpreter for an appellant who is deaf or hearing-impaired", [], (.fact "appoint an interpreter for an appellant who is deaf or hearing-impaired"), .review, 86941⟩,
  -- (2) ORI shall inform appellants that if their limited English language proficiency prevents them from participating in a hearing an interpreter will be appointed at no cost to them unless they want to bring their own interpreters.
  ⟨.duty, "ORI", (.fact "if their limited English language proficiency prevents them from participating in a hearing an interpreter will be appointed at no cost to them unless they want to bring their own interpreters"), .no, "inform appellants that", [], (.fact "inform appellants that"), .review, 86942⟩
]
def art6380 : Article := ⟨6380,"121 CMR 1.320",art6380p0⟩

-- 121 CMR 1.330 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6381p0 : Array Rule := #[
  -- The Case Management Provider shall:
  ⟨.duty, "The Case Management Provider", .yes, .no, "The Case Management Provider shall:", [], (.fact "The Case Management Provider shall:"), .review, 86943⟩,
  -- (a) Submit at the hearing all evidence on which any decision at issue is based;
  ⟨.statement, "", .yes, .no, "(a) Submit at the hearing all evidence on which any decision at issue is based;", [], (.fact "(a) Submit at the hearing all evidence on which any decision at issue is based;"), .nonoperative, 86944⟩,
  -- (b) Designate a representative to represent the Case Management Provider at the hearing;
  ⟨.statement, "", .yes, .no, "(b) Designate a representative to represent the Case Management Provider at the hearing;", [], (.fact "(b) Designate a representative to represent the Case Management Provider at the hearing;"), .nonoperative, 86945⟩,
  -- (c) Present witnesses when appropriate;
  ⟨.statement, "", .yes, .no, "(c) Present witnesses when appropriate;", [], (.fact "(c) Present witnesses when appropriate;"), .nonoperative, 86946⟩,
  -- (d) Insure that the case record is present at the hearing and that the appellant has adequate opportunity to examine it prior to and during the hearing;
  ⟨.statement, "", .yes, .no, "(d) Insure that the case record is present at the hearing and that the appellant has adequate opportunity to examine it prior to and during the hearing;", [], (.fact "(d) Insure that the case record is present at the hearing and that the appellant has adequate opportunity to examine it prior to and during the hearing;"), .nonoperative, 86947⟩,
  -- (e) Introduce into evidence material from the case record and other pertinent Case Management Provider documents which pertain to the issue raised during the hearing and which are not otherwise confidential;
  ⟨.scope, "Introduce into evidence material from the case record and other pertinent Case Management Provider documents", (.fact "which"), .no, "the issue raised during the hearing and which are not otherwise confidential", [], (.fact "the issue raised during the hearing and which are not otherwise confidential"), .review, 86948⟩,
  -- (f) Present and establish all relevant facts and circumstances by oral testimony and documentary evidence;
  ⟨.statement, "", .yes, .no, "(f) Present and establish all relevant facts and circumstances by oral testimony and documentary evidence;", [], (.fact "(f) Present and establish all relevant facts and circumstances by oral testimony and documentary evidence;"), .nonoperative, 86949⟩,
  -- (g) Present arguments without undue interference;
  ⟨.statement, "", .yes, .no, "(g) Present arguments without undue interference;", [], (.fact "(g) Present arguments without undue interference;"), .nonoperative, 86950⟩,
  -- (h) Have the right to question and refute any testimony and confront and cross-examine adverse witnesses;
  ⟨.right, "", .yes, .no, "question and refute any testimony and confront and cross-examine adverse witnesses", [], (.fact "question and refute any testimony and confront and cross-examine adverse witnesses"), .review, 86951⟩,
  -- (i) Arrange for the appearance at the hearing of a representative of other agencies, if appropriate.
  ⟨.statement, "", .yes, .no, "(i) Arrange for the appearance at the hearing of a representative of other agencies, if appropriate.", [], (.fact "(i) Arrange for the appearance at the hearing of a representative of other agencies, if appropriate."), .nonoperative, 86952⟩
]
def art6381 : Article := ⟨6381,"121 CMR 1.330",art6381p0⟩

-- 121 CMR 1.400 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6382p0 : Array Rule := #[
  -- (1) At the time of application and of any Case Management Provider action affecting an applicant’s or participant’s assistance, the agency shall inform the applicant or participant in writing of his or her right to a hearing, of the method for requesting a hearing, and of the right to an authorized representative.
  ⟨.duty, "At the time of application and of any Case Management Provider action affecting an applicant’s or participant’s assistance, the agency", .yes, .no, "inform the applicant or participant in writing of his or her right to a hearing, of the method for requesting a hearing, and of the right to an authorized representative", [], (.fact "inform the applicant or participant in writing of his or her right to a hearing, of the method for requesting a hearing, and of the right to an authorized representative"), .review, 86953⟩,
  -- (2) Whenever an applicant or participant disagrees with a Case Management Provider action, the agency shall inform him or her of the right to request a fair hearing.
  ⟨.duty, "the agency", (.fact "Whenever an applicant or participant disagrees with a Case Management Provider action"), .no, "inform him or her of the right to request a fair hearing", [], (.fact "inform him or her of the right to request a fair hearing"), .review, 86954⟩,
  -- Agency actions include a determination on a claim of exemption from participation under 121 CMR 2.725: Exemptions from Participation or a denial of good cause under 121 CMR 2.730: Good Cause for Failure to Cooperate, Failure to Participate, or Terminating or Refusing Employment or Employment Services.
  ⟨.inclusion, "Agency actions", .yes, .no, "a determination on a claim of exemption from participation under 121 CMR 2.725: Exemptions from Participation or a denial of good cause under 121 CMR 2.730: Good Cause for Failure to Cooperate, Failure to Participate, or Terminating or Refusing Employment or Employment Services", [], (.fact "a determination on a claim of exemption from participation under 121 CMR 2.725: Exemptions from Participation or a denial of good cause under 121 CMR 2.730: Good Cause for Failure to Cooperate, Failure to Participate, or Terminating or Refusing Employment or Employment Services"), .review, 86955⟩,
  -- (3) The Case Management Provider shall assist the applicant or participant by providing an appeal form and, if requested, by helping with the completion of the form.
  ⟨.duty, "The Case Management Provider", (.fact "if requested, by helping with the completion of the form"), .no, "assist the applicant or participant by providing an appeal form and", [], (.fact "assist the applicant or participant by providing an appeal form and"), .review, 86956⟩,
  -- The Case Management Provider must assure the unrestricted freedom to request a fair hearing.
  ⟨.duty, "The Case Management Provider", .yes, .no, "assure the unrestricted freedom to request a fair hearing", [], (.fact "assure the unrestricted freedom to request a fair hearing"), .draft, 86957⟩,
  -- (4) If there is an individual or organization that provides free legal representation, the Case Management Provider shall inform the applicant or participant requesting a hearing of the possible availability of that service.
  ⟨.duty, "the Case Management Provider", (.fact "If there is an individual or organization that provides free legal representation"), .no, "inform the applicant or participant requesting a hearing of the possible availability of that service", [], (.fact "inform the applicant or participant requesting a hearing of the possible availability of that service"), .review, 86958⟩
]
def art6382 : Article := ⟨6382,"121 CMR 1.400",art6382p0⟩

-- 121 CMR 1.405 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6383p0 : Array Rule := #[
  -- (1) The date of request for a fair hearing is the date on which ORI receives a written statement from the applicant or participant or his or her representative appealing an action or proposed action or failure to act by a Case Management Provider.
  ⟨.statement, "", .yes, .no, "(1) The date of request for a fair hearing is the date on which ORI receives a written statement from the applicant or participant or his or her representative appealing an action or proposed action or failure to act by a Case Management Provider.", [], (.fact "(1) The date of request for a fair hearing is the date on which ORI receives a written statement from the applicant or participant or his or her representative appealing an action or proposed action or failure to act by a Case Management Provider."), .nonoperative, 86959⟩,
  -- Receipt by the refugee's Case Management Provider, who shall forward the request to ORI, shall also constitute receipt by ORI.
  ⟨.duty, "Receipt by the refugee's Case Management Provider", (.fact "who"), .no, "forward the request to ORI, shall also constitute receipt by ORI", [], (.fact "forward the request to ORI, shall also constitute receipt by ORI"), .review, 86960⟩,
  -- (2) The request for a fair hearing must be postmarked or delivered to ORI or the refugee's Case Management Provider within the following time limits:
  ⟨.duty, "The request for a fair hearing", .yes, .no, "be postmarked or delivered to ORI or the refugee's Case Management Provider within the following time limits", [], (.fact "be postmarked or delivered to ORI or the refugee's Case Management Provider within the following time limits"), .review, 86961⟩,
  -- (a) 45 days from the date of official written notice of action by the Case Management Provider.
  ⟨.statement, "", .yes, .no, "(a) 45 days from the date of official written notice of action by the Case Management Provider.", [], (.fact "(a) 45 days from the date of official written notice of action by the Case Management Provider."), .nonoperative, 86962⟩,
  -- (b) Unless waived by the ORI Director or his or her designee, 60 days from: 1.
  ⟨.statement, "", .yes, .no, "(b) Unless waived by the ORI Director or his or her designee, 60 days from: 1.", [], (.fact "(b) Unless waived by the ORI Director or his or her designee, 60 days from: 1."), .nonoperative, 86963⟩,
  -- The date of application when the Case Management Provider fails to act on an application;
  ⟨.statement, "", .yes, .no, "The date of application when the Case Management Provider fails to act on an application;", [], (.fact "The date of application when the Case Management Provider fails to act on an application;"), .nonoperative, 86964⟩,
  -- 2. The date of request for service when the Case Management Provider fails to act on said request;
  ⟨.statement, "", .yes, .no, "2. The date of request for service when the Case Management Provider fails to act on said request;", [], (.fact "2. The date of request for service when the Case Management Provider fails to act on said request;"), .nonoperative, 86965⟩,
  -- or 3. The date of Case Management Provider action when the Case Management Provider fails to send official written notice of the action, unless the appellant files an affidavit with the Director of the ORI stating that he or she: a.
  ⟨.statement, "", .yes, .no, "or 3. The date of Case Management Provider action when the Case Management Provider fails to send official written notice of the action, unless the appellant files an affidavit with the Director of the ORI stating that he or she: a.", [], (.fact "or 3. The date of Case Management Provider action when the Case Management Provider fails to send official written notice of the action, unless the appellant files an affidavit with the Director of the ORI stating that he or she: a."), .nonoperative, 86966⟩,
  -- Did not know of the right to appeal;
  ⟨.statement, "", .yes, .no, "Did not know of the right to appeal;", [], (.fact "Did not know of the right to appeal;"), .nonoperative, 86967⟩,
  -- b. Reasonably believed that the problem was being resolved administratively;
  ⟨.statement, "", .yes, .no, "b. Reasonably believed that the problem was being resolved administratively;", [], (.fact "b. Reasonably believed that the problem was being resolved administratively;"), .nonoperative, 86968⟩,
  -- c. Was justifiably unaware of the conduct in question;
  ⟨.statement, "", .yes, .no, "c. Was justifiably unaware of the conduct in question;", [], (.fact "c. Was justifiably unaware of the conduct in question;"), .nonoperative, 86969⟩,
  -- or d. Was unaware of the action taken.
  ⟨.statement, "", .yes, .no, "or d. Was unaware of the action taken.", [], (.fact "or d. Was unaware of the action taken."), .nonoperative, 86970⟩
]
def art6383 : Article := ⟨6383,"121 CMR 1.405",art6383p0⟩

-- 121 CMR 1.410 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6384p0 : Array Rule := #[
  -- (1) If a refugee requests a hearing within the ten-day timely notice period (postmarked or delivered to ORI or the refugee's Case Management Provider), Refugee Cash Assistance shall not be reduced or terminated until a decision is made after a hearing, unless:
  ⟨.ban, "Refugee Cash Assistance", (.fact "If a refugee requests a hearing within the ten-day timely notice period (postmarked or delivered to ORI or the refugee's Case Management Provider)"), (.fact "unless"), "be reduced or terminated until a decision is made after a hearing", [], (.fact "be reduced or terminated until a decision is made after a hearing"), .review, 86971⟩,
  -- (a) The sole issue is one of state or federal law requiring automatic adjustments for classes of participants and the computation of the grant is not an issue;
  ⟨.statement, "", .yes, .no, "(a) The sole issue is one of state or federal law requiring automatic adjustments for classes of participants and the computation of the grant is not an issue;", [], (.fact "(a) The sole issue is one of state or federal law requiring automatic adjustments for classes of participants and the computation of the grant is not an issue;"), .nonoperative, 86972⟩,
  -- (b) A change affecting the participant's grant occurs while the fair hearing decision is pending and the participant fails to request a hearing after notice of the change;
  ⟨.statement, "", .yes, .no, "(b) A change affecting the participant's grant occurs while the fair hearing decision is pending and the participant fails to request a hearing after notice of the change;", [], (.fact "(b) A change affecting the participant's grant occurs while the fair hearing decision is pending and the participant fails to request a hearing after notice of the change;"), .nonoperative, 86973⟩,
  -- (c) The participant requests that he or she not receive continued assistance pending appeal;
  ⟨.statement, "", .yes, .no, "(c) The participant requests that he or she not receive continued assistance pending appeal;", [], (.fact "(c) The participant requests that he or she not receive continued assistance pending appeal;"), .nonoperative, 86974⟩,
  -- or (d) The reason for termination is the expiration of time eligibility unless there is a factual dispute about the dates of eligibility.
  ⟨.statement, "", .yes, .no, "or (d) The reason for termination is the expiration of time eligibility unless there is a factual dispute about the dates of eligibility.", [], (.fact "or (d) The reason for termination is the expiration of time eligibility unless there is a factual dispute about the dates of eligibility."), .nonoperative, 86975⟩,
  -- Note: If there is a dispute regarding date of entry, it shall be resolved by information from the U.S.
  ⟨.duty, "Note: it", (.fact "If there is a dispute regarding date of entry"), .no, "be resolved by information from the U.S", [], (.fact "be resolved by information from the U.S"), .review, 86976⟩,
  -- Citizenship and Immigration Services, rather than fair hearing as specified in 121 CMR 2.655: End of Time-eligibility Period.
  ⟨.statement, "", .yes, .no, "Citizenship and Immigration Services, rather than fair hearing as specified in 121 CMR 2.655: End of Time-eligibility Period.", [], (.fact "Citizenship and Immigration Services, rather than fair hearing as specified in 121 CMR 2.655: End of Time-eligibility Period."), .nonoperative, 86977⟩,
  -- (2) Refugee Cash Assistance paid while an appeal is pending is subject to recovery if the decision to reduce or terminate is upheld.
  ⟨.scope, "Refugee Cash Assistance paid while an appeal is pending", (.fact "if the decision to reduce or terminate is upheld"), .no, "recovery", [], (.fact "recovery"), .review, 86978⟩
]
def art6384 : Article := ⟨6384,"121 CMR 1.410",art6384p0⟩

-- 121 CMR 1.415 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6385p0 : Array Rule := #[
  -- Applicants and participants have a right to request a fair hearing in any of the situations described below:
  ⟨.right, "Applicants and participants", .yes, .no, "request a fair hearing in any of the situations described below", [], (.fact "request a fair hearing in any of the situations described below"), .review, 86979⟩,
  -- (a) Denial of an application or request for participation in MRRP or a component under MRRP or the right to apply or reapply for participation in MRRP or a component under MRRP;
  ⟨.statement, "", .yes, .no, "(a) Denial of an application or request for participation in MRRP or a component under MRRP or the right to apply or reapply for participation in MRRP or a component under MRRP;", [], (.fact "(a) Denial of an application or request for participation in MRRP or a component under MRRP or the right to apply or reapply for participation in MRRP or a component under MRRP;"), .nonoperative, 86980⟩,
  -- (b) The failure of a Case Management Provider to give notice in a timely manner of action on an application for MRRP;
  ⟨.statement, "", .yes, .no, "(b) The failure of a Case Management Provider to give notice in a timely manner of action on an application for MRRP;", [], (.fact "(b) The failure of a Case Management Provider to give notice in a timely manner of action on an application for MRRP;"), .nonoperative, 86981⟩,
  -- (c) A Case Management Provider action concerning the suspension, reduction or termination of assistance of any kind under MRRP;
  ⟨.statement, "", .yes, .no, "(c) A Case Management Provider action concerning the suspension, reduction or termination of assistance of any kind under MRRP;", [], (.fact "(c) A Case Management Provider action concerning the suspension, reduction or termination of assistance of any kind under MRRP;"), .nonoperative, 86982⟩,
  -- (d) The failure of the Case Management Provider to give notice in a timely manner of action taken on a request for increased assistance;
  ⟨.statement, "", .yes, .no, "(d) The failure of the Case Management Provider to give notice in a timely manner of action taken on a request for increased assistance;", [], (.fact "(d) The failure of the Case Management Provider to give notice in a timely manner of action taken on a request for increased assistance;"), .nonoperative, 86983⟩,
  -- (e) Unresolved disputes involving: 1. issues concerning employment or training services, including, but not limited, to the designation of a participant, exemption from participation status, good cause determination;
  ⟨.statement, "", .yes, .no, "(e) Unresolved disputes involving: 1. issues concerning employment or training services, including, but not limited, to the designation of a participant, exemption from participation status, good cause determination;", [], (.fact "(e) Unresolved disputes involving: 1. issues concerning employment or training services, including, but not limited, to the designation of a participant, exemption from participation status, good cause determination;"), .nonoperative, 86984⟩,
  -- 2. scope and amount of payment; or 3. a decision to recoup an overpayment;
  ⟨.statement, "", .yes, .no, "2. scope and amount of payment; or 3. a decision to recoup an overpayment;", [], (.fact "2. scope and amount of payment; or 3. a decision to recoup an overpayment;"), .nonoperative, 86985⟩,
  -- (f) Any condition of eligibility for, or receipt of, assistance which is not authorized by 121 CMR 2.400 through 2.565;
  ⟨.statement, "", .yes, .no, "(f) Any condition of eligibility for, or receipt of, assistance which is not authorized by 121 CMR 2.400 through 2.565;", [], (.fact "(f) Any condition of eligibility for, or receipt of, assistance which is not authorized by 121 CMR 2.400 through 2.565;"), .nonoperative, 86986⟩,
  -- (g) The failure of the Case Management Provider to act upon a request for assistance within time limits required by 121 CMR 2.600: Determination of Initial and Continuing Eligibility.
  ⟨.statement, "", .yes, .no, "(g) The failure of the Case Management Provider to act upon a request for assistance within time limits required by 121 CMR 2.600: Determination of Initial and Continuing Eligibility.", [], (.fact "(g) The failure of the Case Management Provider to act upon a request for assistance within time limits required by 121 CMR 2.600: Determination of Initial and Continuing Eligibility."), .nonoperative, 86987⟩,
  -- (h) A denial or termination of eligibility for Refugee Medical Assistance.
  ⟨.statement, "", .yes, .no, "(h) A denial or termination of eligibility for Refugee Medical Assistance.", [], (.fact "(h) A denial or termination of eligibility for Refugee Medical Assistance."), .nonoperative, 86988⟩,
  -- If a specific medical service is denied or a provider of medical services is denied, the appeal is through the Division of MassHealth.
  ⟨.statement, "", .yes, .no, "If a specific medical service is denied or a provider of medical services is denied, the appeal is through the Division of MassHealth.", [], (.fact "If a specific medical service is denied or a provider of medical services is denied, the appeal is through the Division of MassHealth."), .nonoperative, 86989⟩
]
def art6385 : Article := ⟨6385,"121 CMR 1.415",art6385p0⟩

-- 121 CMR 1.420 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6386p0 : Array Rule := #[
  -- (1) ORI shall dismiss a request for a hearing when:
  ⟨.duty, "ORI", (.fact "when"), .no, "dismiss a request for a hearing", [], (.fact "dismiss a request for a hearing"), .review, 86990⟩,
  -- (a) The request is not received within the time limits specified in 121 CMR 1.405;
  ⟨.statement, "", .yes, .no, "(a) The request is not received within the time limits specified in 121 CMR 1.405;", [], (.fact "(a) The request is not received within the time limits specified in 121 CMR 1.405;"), .nonoperative, 86991⟩,
  -- (b) The request is withdrawn in writing by the appellant or his or her authorized representative;
  ⟨.statement, "", .yes, .no, "(b) The request is withdrawn in writing by the appellant or his or her authorized representative;", [], (.fact "(b) The request is withdrawn in writing by the appellant or his or her authorized representative;"), .nonoperative, 86992⟩,
  -- (c) The sole issue is one of state or federal law requiring automatic adjustments for classes of participants and the grant computation is not an issue;
  ⟨.statement, "", .yes, .no, "(c) The sole issue is one of state or federal law requiring automatic adjustments for classes of participants and the grant computation is not an issue;", [], (.fact "(c) The sole issue is one of state or federal law requiring automatic adjustments for classes of participants and the grant computation is not an issue;"), .nonoperative, 86993⟩,
  -- (d) The stated reason for the request is not grounds for appeal as specified in 121 CMR 1.415;
  ⟨.statement, "", .yes, .no, "(d) The stated reason for the request is not grounds for appeal as specified in 121 CMR 1.415;", [], (.fact "(d) The stated reason for the request is not grounds for appeal as specified in 121 CMR 1.415;"), .nonoperative, 86994⟩,
  -- (e) The stated reason for the hearing request is outside the scope of 121 CMR 1.000 as stated in 121 CMR 1.100;
  ⟨.statement, "", .yes, .no, "(e) The stated reason for the hearing request is outside the scope of 121 CMR 1.000 as stated in 121 CMR 1.100;", [], (.fact "(e) The stated reason for the hearing request is outside the scope of 121 CMR 1.000 as stated in 121 CMR 1.100;"), .nonoperative, 86995⟩,
  -- (f) The party requesting the hearing is not an applicant for or a participant in MRRP;
  ⟨.statement, "", .yes, .no, "(f) The party requesting the hearing is not an applicant for or a participant in MRRP;", [], (.fact "(f) The party requesting the hearing is not an applicant for or a participant in MRRP;"), .nonoperative, 86996⟩,
  -- (g) The sole issue is the refugee's date of entry, which determines his or her benefits time eligibility period.
  ⟨.statement, "", .yes, .no, "(g) The sole issue is the refugee's date of entry, which determines his or her benefits time eligibility period.", [], (.fact "(g) The sole issue is the refugee's date of entry, which determines his or her benefits time eligibility period."), .nonoperative, 86997⟩,
  -- The dispute shall be resolved by information from the U.S.
  ⟨.duty, "The dispute", .yes, .no, "be resolved by information from the U.S", [], (.fact "be resolved by information from the U.S"), .review, 86998⟩,
  -- Citizenship and Immigration Services, as specified in 121 CMR 2.655: End of Time-eligibility Period.
  ⟨.statement, "", .yes, .no, "Citizenship and Immigration Services, as specified in 121 CMR 2.655: End of Time-eligibility Period.", [], (.fact "Citizenship and Immigration Services, as specified in 121 CMR 2.655: End of Time-eligibility Period."), .nonoperative, 86999⟩,
  -- (2) The ORI Director has the discretion to order a hearing scheduled to allow the appellant an opportunity to contest the dismissal.
  ⟨.statement, "", .yes, .no, "(2) The ORI Director has the discretion to order a hearing scheduled to allow the appellant an opportunity to contest the dismissal.", [], (.fact "(2) The ORI Director has the discretion to order a hearing scheduled to allow the appellant an opportunity to contest the dismissal."), .nonoperative, 87000⟩
]
def art6386 : Article := ⟨6386,"121 CMR 1.420",art6386p0⟩

-- 121 CMR 1.425 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6387p0 : Array Rule := #[
  -- The Case Management Provider may change its decision prior to a hearing.
  ⟨.permission, "The Case Management Provider", .yes, .no, "change its decision prior to a hearing", [], (.fact "change its decision prior to a hearing"), .draft, 87001⟩,
  -- If the change resolves the issue and the appellant wishes to withdraw his or her appeal, the Case Management Provider shall transmit to ORI the appellant's written withdrawal, which contains the changes, signed by the case manager.
  ⟨.duty, "the Case Management Provider", (.fact "If the change resolves the issue and the appellant wishes to withdraw his or her appeal"), .no, "transmit to ORI the appellant's written withdrawal, which contains the changes, signed by the case manager", [], (.fact "transmit to ORI the appellant's written withdrawal, which contains the changes, signed by the case manager"), .review, 87002⟩,
  -- ORI shall not delay a fair hearing because a possible adjustment is under consideration unless the appellant requests a delay.
  ⟨.ban, "ORI", .yes, (.fact "unless the appellant requests a delay"), "delay a fair hearing because a possible adjustment is under consideration", [], (.fact "delay a fair hearing because a possible adjustment is under consideration"), .draft, 87003⟩
]
def art6387 : Article := ⟨6387,"121 CMR 1.425",art6387p0⟩

-- 121 CMR 1.430 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6388p0 : Array Rule := #[
  -- The appellant may waive the right to appear at a hearing and submit documentary evidence and a supporting memorandum.
  ⟨.permission, "The appellant", .yes, .no, "waive the right to appear at a hearing and submit documentary evidence and a supporting memorandum", [], (.fact "waive the right to appear at a hearing and submit documentary evidence and a supporting memorandum"), .review, 87004⟩
]
def art6388 : Article := ⟨6388,"121 CMR 1.430",art6388p0⟩

-- 121 CMR 1.500 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6389p0 : Array Rule := #[
  -- (1) The hearing officer shall notify the appellant and the appellant's representative, if any, of the time, date, and place of the hearing.
  ⟨.duty, "The hearing officer", (.fact "if any, of the time, date, and place of the hearing"), .no, "notify the appellant and the appellant's representative", [], (.fact "notify the appellant and the appellant's representative"), .review, 87005⟩,
  -- The notice shall be mailed to all parties at least ten days prior to the hearing to permit adequate preparation of the case.
  ⟨.duty, "The notice", .yes, .no, "be mailed to all parties at least ten days prior to the hearing to permit adequate preparation of the case", [⟨"at least ten days",.ge,10,1,"day"⟩], (.fact "be mailed to all parties at least ten days prior to the hearing to permit adequate preparation of the case"), .review, 87006⟩,
  -- However, the appellant or his or her representative may request less advance notice to expedite the scheduling of the hearing.
  ⟨.permission, "However, the appellant or his or her representative", .yes, .no, "request less advance notice to expedite the scheduling of the hearing", [], (.fact "request less advance notice to expedite the scheduling of the hearing"), .draft, 87007⟩,
  -- (2) The notice shall contain the following:
  ⟨.duty, "The notice", .yes, .no, "contain the following", [], (.fact "contain the following"), .review, 87008⟩,
  -- (a) Date, Time and Place of Hearing;
  ⟨.statement, "", .yes, .no, "(a) Date, Time and Place of Hearing;", [], (.fact "(a) Date, Time and Place of Hearing;"), .nonoperative, 87009⟩,
  -- (b) Contact Person. The name, address, and phone number of the person to notify if the appellant cannot attend the scheduled hearing and the procedure for requesting a postponement;
  ⟨.ban, "Contact Person. The name, address, and phone number of the person to notify", (.fact "if the appellant"), .no, "attend the scheduled hearing and the procedure for requesting a postponement", [], (.fact "attend the scheduled hearing and the procedure for requesting a postponement"), .review, 87010⟩,
  -- (c) Fair Hearing Procedures. An explanation of ORI's hearing procedures and any other information which will provide the appellant with an understanding of the proceedings and contribute to the effective presentation of the appellant's case, including the right to counsel or authorized representation at the appellant's expense;
  ⟨.procedure, "Fair Hearing Procedures. An explanation of ORI's hearing procedures and any other information", (.fact "which"), .no, "provide the appellant with an understanding of the proceedings and contribute to the effective presentation of the appellant's case, including the right to counsel or authorized representation at the appellant's expense", [], (.fact "provide the appellant with an understanding of the proceedings and contribute to the effective presentation of the appellant's case, including the right to counsel or authorized representation at the appellant's expense"), .review, 87011⟩,
  -- (d) The Right to Examine the Case File.
  ⟨.statement, "", .yes, .no, "(d) The Right to Examine the Case File.", [], (.fact "(d) The Right to Examine the Case File."), .nonoperative, 87012⟩,
  -- A statement that the appellant or representative may examine the case file prior to the hearing;
  ⟨.permission, "A statement", (.fact "that the appellant or representative"), .no, "examine the case file prior to the hearing", [], (.fact "examine the case file prior to the hearing"), .review, 87013⟩,
  -- (e) Dismissal of Appeal for Failure to Appear.
  ⟨.statement, "", .yes, .no, "(e) Dismissal of Appeal for Failure to Appear.", [], (.fact "(e) Dismissal of Appeal for Failure to Appear."), .nonoperative, 87014⟩,
  -- A statement to the appellant indicating that ORI will dismiss the hearing request if the appellant or his or her representative fails to appear for the hearing without good cause.
  ⟨.procedure, "A statement to the appellant indicating", (.both (.fact "if the appellant or his or her representative fails to appear for the hearing without good cause") (.fact "that ORI")), .no, "dismiss the hearing request", [], (.fact "dismiss the hearing request"), .review, 87015⟩,
  -- (f) Right to an Interpreter. A statement that the appellant may bring an interpreter of his or her own choosing to the hearing at her or his cost or have one provided at no cost.
  ⟨.permission, "Right to an Interpreter. A statement", (.fact "that the appellant"), .no, "bring an interpreter of his or her own choosing to the hearing at her or his cost or have one provided at no cost", [], (.fact "bring an interpreter of his or her own choosing to the hearing at her or his cost or have one provided at no cost"), .review, 87016⟩
]
def art6389 : Article := ⟨6389,"121 CMR 1.500",art6389p0⟩

-- 121 CMR 1.510 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6390p0 : Array Rule := #[
  -- (1) ORI must register the appeal and set a date for a hearing no later than five working days from the date it receives the request for a hearing.
  ⟨.duty, "ORI", .yes, .no, "register the appeal and set a date for a hearing no later than five working days from the date it receives the request for a hearing", [⟨"no later than five working days",.le,5,1,"working day"⟩], (.fact "register the appeal and set a date for a hearing no later than five working days from the date it receives the request for a hearing"), .review, 87017⟩,
  -- The hearing officer will notify all parties of the hearing date at least ten calendar days prior to the date scheduled for the hearing.
  ⟨.procedure, "The hearing officer", .yes, .no, "all parties of the hearing date at least ten calendar days prior to the date scheduled for the hearing", [], (.fact "all parties of the hearing date at least ten calendar days prior to the date scheduled for the hearing"), .review, 87018⟩,
  -- The appellant may request an expedited hearing.
  ⟨.permission, "The appellant", .yes, .no, "request an expedited hearing", [], (.fact "request an expedited hearing"), .draft, 87019⟩,
  -- A request for an expedited hearing auto­ matically waives the requirement for the ten-day advance mailing notifying the appellant of the hearing date.
  ⟨.statement, "", .yes, .no, "A request for an expedited hearing auto­ matically waives the requirement for the ten-day advance mailing notifying the appellant of the hearing date.", [], (.fact "A request for an expedited hearing auto­ matically waives the requirement for the ten-day advance mailing notifying the appellant of the hearing date."), .nonoperative, 87020⟩,
  -- The appellant and/or the appellant's representative will be contacted, orally when possible, at least 48 hours prior to the hearing.
  ⟨.procedure, "The appellant and/or the appellant's representative", (.fact "when possible, at least 48 hours prior to the hearing"), .no, "be contacted, orally", [⟨"at least 48 hours",.ge,48,1,"hour"⟩], (.fact "be contacted, orally"), .review, 87021⟩,
  -- (2) ORI shall select an accessible hearing site.
  ⟨.duty, "ORI", .yes, .no, "select an accessible hearing site", [], (.fact "select an accessible hearing site"), .draft, 87022⟩,
  -- If the appellant has a handicap or disability which reasonably prevents his or her appearance at the designated site, he or she may request that the hearing be held at his or her home or other accessible location.
  ⟨.permission, "he or she", (.fact "If the appellant has a handicap or disability which reasonably prevents his or her appearance at the designated site"), .no, "request that the hearing be held at his or her home or other accessible location", [], (.fact "request that the hearing be held at his or her home or other accessible location"), .review, 87023⟩
]
def art6390 : Article := ⟨6390,"121 CMR 1.510",art6390p0⟩

-- 121 CMR 1.520 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6391p0 : Array Rule := #[
  -- (1) The hearing officer may change the date, time, and place of the hearing upon prior notice to all parties.
  ⟨.permission, "The hearing officer", (.fact "upon prior notice to all parties"), .no, "change the date, time, and place of the hearing", [], (.fact "change the date, time, and place of the hearing"), .review, 87024⟩,
  -- (2) The hearing officer has the discretion to reschedule the hearing at the request of either party to a hearing.
  ⟨.statement, "", .yes, .no, "(2) The hearing officer has the discretion to reschedule the hearing at the request of either party to a hearing.", [], (.fact "(2) The hearing officer has the discretion to reschedule the hearing at the request of either party to a hearing."), .nonoperative, 87025⟩
]
def art6391 : Article := ⟨6391,"121 CMR 1.520",art6391p0⟩

-- 121 CMR 1.530 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6392p0 : Array Rule := #[
  -- (1) If the appellant fails to appear at the hearing, the hearing officer shall notify the appellant in writing with a copy to the appellant's representative, if any, that if within ten calendar days of the notice the appellant fails to request a rescheduled hearing and show good cause for the failure to appear, the appeal will be considered abandoned.
  ⟨.duty, "the hearing officer", (.both (.fact "If the appellant fails to appear at the hearing") (.fact "if any, that if within ten calendar days of the notice the appellant fails to request a rescheduled hearing and show good cause for the failure to appear, the appeal will be considered abandoned")), .no, "notify the appellant in writing with a copy to the appellant's representative", [⟨"within ten calendar days",.le,10,1,"calendar day"⟩], (.fact "notify the appellant in writing with a copy to the appellant's representative"), .review, 87026⟩,
  -- (2) When the record discloses the failure of the appellant to file documents required by these rules, respond to notices or correspondence, or comply with orders or when the appellant otherwise indicates intention not to continue with the prosecution of his or her appeal, ORI may issue an order requiring the appellant to show cause why the matter should not be dismissed for lack of prosecution.
  ⟨.permission, "respond to notices or correspondence, or comply with orders or ORI", (.both (.fact "When the record discloses the failure of the appellant to file documents required by these rules") (.fact "when the appellant otherwise indicates intention not to continue with the prosecution of his or her appeal")), .no, "issue an order requiring the appellant to show cause why the matter should not be dismissed for lack of prosecution", [], (.fact "issue an order requiring the appellant to show cause why the matter should not be dismissed for lack of prosecution"), .review, 87027⟩,
  -- (3) If the hearing officer finds good cause, the appeal shall be rescheduled;
  ⟨.duty, "the appeal", (.fact "If the hearing officer finds good cause"), .no, "be rescheduled", [], (.fact "be rescheduled"), .review, 87028⟩,
  -- if not, the appeal shall be dismissed and aid pending appeal shall be discontinued.
  ⟨.duty, "the appeal", (.fact "if not"), .no, "be dismissed and aid pending appeal shall be discontinued", [], (.fact "be dismissed and aid pending appeal shall be discontinued"), .review, 87029⟩
]
def art6392 : Article := ⟨6392,"121 CMR 1.530",art6392p0⟩

-- 121 CMR 1.540 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6393p0 : Array Rule := #[
  -- (1) The hearing officer shall notify the appellant of the dismissal and of the procedures for vacating a dismissal.
  ⟨.duty, "The hearing officer", .yes, .no, "notify the appellant of the dismissal and of the procedures for vacating a dismissal", [], (.fact "notify the appellant of the dismissal and of the procedures for vacating a dismissal"), .review, 87030⟩,
  -- (2) The appellant must request vacation of the dismissal in writing within ten days of the date of the dismissal notice.
  ⟨.duty, "The appellant", .yes, .no, "request vacation of the dismissal in writing within ten days of the date of the dismissal notice", [⟨"within ten days",.le,10,1,"day"⟩], (.both (.fact "request vacation of the dismissal in writing") (.quantity "elapsed | within ten days of the date of the dismissal notice" ⟨"within ten days",.le,10,1,"day"⟩)), .review, 87031⟩,
  -- (3) The hearing officer may vacate the dismissal upon finding that the appellant has shown good cause for failure to appear at a scheduled hearing or otherwise prosecute the appeal.
  ⟨.permission, "The hearing officer", (.fact "upon finding that the appellant has shown good cause for failure to appear at a scheduled hearing or otherwise prosecute the appeal"), .no, "vacate the dismissal", [], (.fact "vacate the dismissal"), .review, 87032⟩
]
def art6393 : Article := ⟨6393,"121 CMR 1.540",art6393p0⟩

-- 121 CMR 1.600 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6394p0 : Array Rule := #[
  -- (1) ORI encourages all parties to engage in voluntary discovery.
  ⟨.statement, "", .yes, .no, "(1) ORI encourages all parties to engage in voluntary discovery.", [], (.fact "(1) ORI encourages all parties to engage in voluntary discovery."), .nonoperative, 87033⟩,
  -- (2) The Case Management Provider must give the appellant or authorized representative reasonable opportunity to examine and copy or photocopy the entire content of the case file and all other documents and records to be used by the Case Management Provider at the hearing.
  ⟨.duty, "The Case Management Provider", .yes, .no, "give the appellant or authorized representative reasonable opportunity to examine and copy or photocopy the entire content of the case file and all other documents and records to be used by the Case Management Provider at the hearing", [], (.fact "give the appellant or authorized representative reasonable opportunity to examine and copy or photocopy the entire content of the case file and all other documents and records to be used by the Case Management Provider at the hearing"), .review, 87034⟩
]
def art6394 : Article := ⟨6394,"121 CMR 1.600",art6394p0⟩

-- 121 CMR 1.605 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6395p0 : Array Rule := #[
  -- (1) Any party to a hearing and ORI on its own shall have the right to a subpoena requiring the attendance and testimony of witnesses and the production of tangible evidence relating to any matter in question at the hearing.
  ⟨.duty, "Any party to a hearing and ORI on its own", .yes, .no, "have the right to a subpoena requiring the attendance and testimony of witnesses and the production of tangible evidence relating to any matter in question at the hearing", [], (.fact "have the right to a subpoena requiring the attendance and testimony of witnesses and the production of tangible evidence relating to any matter in question at the hearing"), .review, 87035⟩,
  -- (2) Any party may have the subpoena issued by a notary public or justice of the peace in the name of ORI, or apply to ORI in writing for the issuance of the subpoena, which shall issue a subpoena within two working days of receiving the application.
  ⟨.permission, "Any party", .yes, .no, "have the subpoena issued by a notary public or justice of the peace in the name of ORI, or apply to ORI in writing for the issuance of the subpoena, which shall issue a subpoena within two working days of receiving the application", [⟨"within two working days",.le,2,1,"working day"⟩], (.fact "have the subpoena issued by a notary public or justice of the peace in the name of ORI, or apply to ORI in writing for the issuance of the subpoena, which shall issue a subpoena within two working days of receiving the application"), .review, 87036⟩,
  -- (3) Any witness subpoenaed may petition ORI to vacate or modify a subpoena.
  ⟨.permission, "Any witness subpoenaed", .yes, .no, "petition ORI to vacate or modify a subpoena", [], (.fact "petition ORI to vacate or modify a subpoena"), .review, 87037⟩,
  -- (a) The hearing officer shall in an informal manner give the party who requested the issuance of the subpoena notice of the petition orally or in writing.
  ⟨.duty, "The hearing officer", .yes, .no, "in an informal manner give the party who requested the issuance of the subpoena notice of the petition orally or in writing", [], (.fact "in an informal manner give the party who requested the issuance of the subpoena notice of the petition orally or in writing"), .review, 87038⟩,
  -- The notice shall quote the contents of the petition and shall indicate that the party may oppose the petition orally or, if time permits, in writing to the hearing officer.
  ⟨.duty, "The notice", (.fact "if time permits, in writing to the hearing officer"), .no, "quote the contents of the petition and shall indicate that the party may oppose the petition orally or", [], (.both (.fact "quote the contents of the petition") (.fact "indicate that the party may oppose the petition orally or")), .review, 87039⟩,
  -- If time does not permit a party to respond to the request to vacate, the hearing shall be postponed long enough to permit the party to respond to the petition.
  ⟨.duty, "the hearing", (.fact "If time does not permit a party to respond to the request to vacate"), .no, "be postponed long enough to permit the party to respond to the petition", [], (.fact "be postponed long enough to permit the party to respond to the petition"), .review, 87040⟩,
  -- This procedure shall not be construed to require a hearing or adjudicatory proceeding.
  ⟨.construction, "This procedure", .yes, .no, "shall not be construed to require a hearing or adjudicatory proceeding", [], (.fact "shall not be construed to require a hearing or adjudicatory proceeding"), .review, 87041⟩,
  -- (b) After such investigation as the hearing officer considers appropriate, the hearing officer may grant the petition in whole or in part only if the hearing officer finds that: 1. the testimony or the evidence whose production is required does not relate with reasonable directness to any matter in question;
  ⟨.permission, "the hearing officer", (.both (.fact "After such investigation as the hearing officer considers appropriate") (.fact "only if the hearing officer finds that: 1. the testimony or the evidence whose production is required does not relate with reasonable directness to any matter in question")), .no, "grant the petition in whole or in part", [], (.fact "grant the petition in whole or in part"), .review, 87042⟩,
  -- 2. the subpoena is unreasonable or oppressive;
  ⟨.statement, "", .yes, .no, "2. the subpoena is unreasonable or oppressive;", [], (.fact "2. the subpoena is unreasonable or oppressive;"), .nonoperative, 87043⟩,
  -- 3. the subpoena has not been issued a reasonable period in advance of the time when the evidence is requested.
  ⟨.statement, "", .yes, .no, "3. the subpoena has not been issued a reasonable period in advance of the time when the evidence is requested.", [], (.fact "3. the subpoena has not been issued a reasonable period in advance of the time when the evidence is requested."), .nonoperative, 87044⟩,
  -- (4) If any person fails to comply with a properly issued subpoena, ORI (or the party who requested the subpoena) may petition the Superior Court for an order requiring compliance with the terms of the subpoena.
  ⟨.permission, "ORI (or the party", (.both (.fact "If any person fails to comply with a properly issued subpoena") (.fact "who requested the subpoena)")), .no, "petition the Superior Court for an order requiring compliance with the terms of the subpoena", [], (.fact "petition the Superior Court for an order requiring compliance with the terms of the subpoena"), .review, 87045⟩,
  -- If the Superior Court issues such an order, the person against whom the order is issued must comply with the subpoena or be subject to the contempt powers of the Court.
  ⟨.duty, "the person against whom the order is issued", (.both (.fact "If the Superior Court issues such an order") (.fact "subject to the contempt powers of the Court")), .no, "comply with the subpoena or be", [], (.fact "comply with the subpoena or be"), .review, 87046⟩
]
def art6395 : Article := ⟨6395,"121 CMR 1.605",art6395p0⟩

-- 121 CMR 1.610 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6396p0 : Array Rule := #[
  -- (1) There are no formal rules of evidence in fair hearings.
  ⟨.statement, "", .yes, .no, "(1) There are no formal rules of evidence in fair hearings.", [], (.fact "(1) There are no formal rules of evidence in fair hearings."), .nonoperative, 87047⟩,
  -- The hearing officer shall follow statutory rules of privilege recognized in Massachusetts.
  ⟨.duty, "The hearing officer", .yes, .no, "follow statutory rules of privilege recognized in Massachusetts", [], (.fact "follow statutory rules of privilege recognized in Massachusetts"), .draft, 87048⟩,
  -- The hearing officer may admit any evidence if it is the kind of evidence on which reasonable persons are accustomed to rely in the conduct of serious affairs.
  ⟨.permission, "The hearing officer", (.fact "if it is the kind of evidence on which reasonable persons are accustomed to rely in the conduct of serious affairs"), .no, "admit any evidence", [], (.fact "admit any evidence"), .draft, 87049⟩,
  -- The hearing officer may exclude repetitious or irrelevant evidence.
  ⟨.permission, "The hearing officer", .yes, .no, "exclude repetitious or irrelevant evidence", [], (.fact "exclude repetitious or irrelevant evidence"), .review, 87050⟩,
  -- (2) The hearing officer shall not exclude evidence at the hearing for the reason that it had not been previously submitted to the Case Management Provider, provided that the Case Management Provider representative has reasonable time to examine and respond to the newly submitted evidence.
  ⟨.ban, "The hearing officer", (.fact "provided that the Case Management Provider representative has reasonable time to examine and respond to the newly submitted evidence"), .no, "exclude evidence at the hearing for the reason that it had not been previously submitted to the Case Management Provider", [], (.fact "exclude evidence at the hearing for the reason that it had not been previously submitted to the Case Management Provider"), .review, 87051⟩,
  -- However, the Case Management Provider may not offer documents or records that it has not previously made available to the appellant.
  ⟨.ban, "However, the Case Management Provider", .yes, .no, "offer documents or records that it has not previously made available to the appellant", [], (.fact "offer documents or records that it has not previously made available to the appellant"), .review, 87052⟩,
  -- (3) The effective date of any adjustments to the appellant's grant level or eligibility status shall be the date on which all eligibility conditions were met, regardless of when the supporting evidence was submitted.
  ⟨.construction, "The effective date of any adjustments to the appellant's grant level or eligibility status", (.fact "when the supporting evidence was submitted"), .no, "be the date on which all eligibility conditions were met, regardless of", [], (.fact "be the date on which all eligibility conditions were met, regardless of"), .review, 87053⟩,
  -- (4) Except as the hearing officer may order under 121 CMR 1.635 and 1.710, evidence on which a decision is based must be presented at the hearing.
  ⟨.permission, "", .yes, (.fact "Except as the hearing officer"), "order under 121 CMR 1.635 and 1.710, evidence on which a decision is based must be presented at the hearing", [], (.fact "order under 121 CMR 1.635 and 1.710, evidence on which a decision is based must be presented at the hearing"), .review, 87054⟩,
  -- Copies of any evidence not submitted at the hearing shall be provided to all other parties who shall then have the opportunity to respond.
  ⟨.duty, "Copies of any evidence not submitted at the hearing", .yes, .no, "be provided to all other parties who shall then have the opportunity to respond", [], (.fact "be provided to all other parties who shall then have the opportunity to respond"), .review, 87055⟩,
  -- (5) Witnesses shall give oral testimony under oath or affirmation and be available for cross-examination.
  ⟨.duty, "Witnesses", .yes, .no, "give oral testimony under oath or affirmation and be available for cross-examination", [], (.fact "give oral testimony under oath or affirmation and be available for cross-examination"), .review, 87056⟩,
  -- (6) Regulations and statutes may be put into evidence by reference to the citation or by submitting a copy of the regulations.
  ⟨.permission, "Regulations and statutes", .yes, .no, "be put into evidence by reference to the citation or by submitting a copy of the regulations", [], (.fact "be put into evidence by reference to the citation or by submitting a copy of the regulations"), .review, 87057⟩,
  -- Memoranda and other materials may be put into evidence by submission of the original or a copy.
  ⟨.permission, "Memoranda and other materials", .yes, .no, "be put into evidence by submission of the original or a copy", [], (.fact "be put into evidence by submission of the original or a copy"), .review, 87058⟩,
  -- (7) Parties may submit as evidence stipulations of facts or stipulations to the accuracy of testimony by absent witnesses.
  ⟨.permission, "Parties", .yes, .no, "submit as evidence stipulations of facts or stipulations to the accuracy of testimony by absent witnesses", [], (.fact "submit as evidence stipulations of facts or stipulations to the accuracy of testimony by absent witnesses"), .review, 87059⟩,
  -- (8) The hearing officer may require either party, with appropriate notice to the other party, to submit additional evidence on any relevant matter.
  ⟨.permission, "The hearing officer", .yes, .no, "require either party, with appropriate notice to the other party, to submit additional evidence on any relevant matter", [], (.fact "require either party, with appropriate notice to the other party, to submit additional evidence on any relevant matter"), .draft, 87060⟩
]
def art6396 : Article := ⟨6396,"121 CMR 1.610",art6396p0⟩

-- 121 CMR 1.615 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6397p0 : Array Rule := #[
  -- When the hearing involves medical issues, the hearing officer may order that a medical examination and assessment be obtained from an impartial medical practitioner.
  ⟨.permission, "the hearing officer", (.fact "When the hearing involves medical issues"), .no, "order that a medical examination and assessment be obtained from an impartial medical practitioner", [], (.fact "order that a medical examination and assessment be obtained from an impartial medical practitioner"), .review, 87061⟩,
  -- Such examination and assessment shall be made a part of the record and shall be at the expense of ORI.
  ⟨.duty, "Such examination and assessment", .yes, .no, "be made a part of the record and shall be at the expense of ORI", [], (.both (.fact "be made a part of the record") (.fact "be at the expense of ORI")), .review, 87062⟩
]
def art6397 : Article := ⟨6397,"121 CMR 1.615",art6397p0⟩

-- 121 CMR 1.620 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6398p0 : Array Rule := #[
  -- ORI may respond to a series of individual requests for hearings by conducting a single group hearing when the sole issue is one of state and/or federal law, regulation or policy and where individual issues of fact are not disputed.
  ⟨.permission, "ORI", (.both (.fact "when the sole issue is one of state and/or federal law, regulation or policy") (.fact "where individual issues of fact are not disputed")), .no, "respond to a series of individual requests for hearings by conducting a single group hearing", [], (.fact "respond to a series of individual requests for hearings by conducting a single group hearing"), .review, 87063⟩,
  -- In all group hearings, the regulations governing individual hearings must be followed.
  ⟨.duty, "In all group hearings, the regulations governing individual hearings", .yes, .no, "be followed", [], (.fact "be followed"), .review, 87064⟩,
  -- Each appellant shall be permitted to present his or her own case or have the case presented by a representative.
  ⟨.duty, "Each appellant", .yes, .no, "be permitted to present his or her own case or have the case presented by a representative", [], (.fact "be permitted to present his or her own case or have the case presented by a representative"), .review, 87065⟩,
  -- However, all or part of the appellants in the hearing may submit their case as a group.
  ⟨.permission, "However, all or part of the appellants in the hearing", .yes, .no, "submit their case as a group", [], (.fact "submit their case as a group"), .draft, 87066⟩
]
def art6398 : Article := ⟨6398,"121 CMR 1.620",art6398p0⟩

-- 121 CMR 1.625 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6399p0 : Array Rule := #[
  -- (1) If the hearing officer determines that the sole issue is the legality of state or federal law or regulation, or change in federal or state law, the hearing officer shall issue a written interim order denying the appeal and directing the Case Management Provider to proceed with any action delayed pending the hearing.
  ⟨.duty, "or change in federal or state law, the hearing officer", (.fact "If the hearing officer determines that the sole issue is the legality of state or federal law or regulation"), .no, "issue a written interim order denying the appeal and directing the Case Management Provider to proceed with any action delayed pending the hearing", [], (.fact "issue a written interim order denying the appeal and directing the Case Management Provider to proceed with any action delayed pending the hearing"), .review, 87067⟩,
  -- The order shall be made a part of the record.
  ⟨.duty, "The order", .yes, .no, "be made a part of the record", [], (.fact "be made a part of the record"), .review, 87068⟩,
  -- The hearing officer is also required to issue a final written decision.
  ⟨.statement, "", .yes, .no, "The hearing officer is also required to issue a final written decision.", [], (.fact "The hearing officer is also required to issue a final written decision."), .nonoperative, 87069⟩,
  -- (2) The hearing officer may further order, in writing, the Case Management Provider or ORI to take immediate action to implement a decision announced at the hearing pending issuance of the decision.
  ⟨.permission, "The hearing officer", .yes, .no, "further order, in writing, the Case Management Provider or ORI to take immediate action to implement a decision announced at the hearing pending issuance of the decision", [], (.fact "further order, in writing, the Case Management Provider or ORI to take immediate action to implement a decision announced at the hearing pending issuance of the decision"), .review, 87070⟩,
  -- (3) If at the hearing the appellant and the Case Management Provider resolve the issue(s) appealed, they may propose language for the hearing officer's decision.
  ⟨.permission, "they", (.fact "If at the hearing the appellant and the Case Management Provider resolve the issue(s) appealed"), .no, "propose language for the hearing officer's decision", [], (.fact "propose language for the hearing officer's decision"), .review, 87071⟩,
  -- The hearing officer has the discretion to accept the proposed language.
  ⟨.statement, "", .yes, .no, "The hearing officer has the discretion to accept the proposed language.", [], (.fact "The hearing officer has the discretion to accept the proposed language."), .nonoperative, 87072⟩
]
def art6399 : Article := ⟨6399,"121 CMR 1.625",art6399p0⟩

-- 121 CMR 1.630 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6400p0 : Array Rule := #[
  -- The hearing may be continued at the discretion of the hearing officer.
  ⟨.permission, "The hearing", .yes, .no, "be continued at the discretion of the hearing officer", [], (.fact "be continued at the discretion of the hearing officer"), .review, 87073⟩,
  -- All parties shall be notified as to the time, date, and place of the continuance.
  ⟨.duty, "All parties", .yes, .no, "be notified as to the time, date, and place of the continuance", [], (.fact "be notified as to the time, date, and place of the continuance"), .review, 87074⟩
]
def art6400 : Article := ⟨6400,"121 CMR 1.630",art6400p0⟩

-- 121 CMR 1.635 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6401p0 : Array Rule := #[
  -- After the close of the hearing and prior to a decision, the hearing officer, if he or she finds it necessary, may reopen the record or, if appropriate, the hearing to consider additional testimony, evidence, materials or legal rules before making a decision.
  ⟨.permission, "the hearing officer", (.both (.fact "After the close of the hearing and prior to a decision") (.both (.fact "if he or she finds it necessary") (.fact "if appropriate, the hearing to consider additional testimony, evidence, materials or legal rules before making a decision"))), .no, "reopen the record or", [], (.fact "reopen the record or"), .review, 87075⟩,
  -- If this procedure is elected, the hearing officer must give ten days' written notice to all parties of the reopening together with the reasons for the action.
  ⟨.duty, "the hearing officer", (.fact "If this procedure is elected"), .no, "give ten days' written notice to all parties of the reopening together with the reasons for the action", [], (.fact "give ten days' written notice to all parties of the reopening together with the reasons for the action"), .draft, 87076⟩,
  -- The notice must include the date, time and place of the resumed hearing, which shall be held at a location accessible to the appellant.
  ⟨.duty, "The notice", .yes, .no, "include the date, time and place of the resumed hearing, which shall be held at a location accessible to the appellant", [], (.fact "include the date, time and place of the resumed hearing, which shall be held at a location accessible to the appellant"), .review, 87077⟩,
  -- Prior to a hearing decision, any party to a hearing may request in writing that the hearing officer exercise this power and the request shall become part of the record.
  ⟨.permission, "Prior to a hearing decision, any party to a hearing", .yes, .no, "request in writing that the hearing officer exercise this power and the request shall become part of the record", [], (.fact "request in writing that the hearing officer exercise this power and the request shall become part of the record"), .review, 87078⟩
]
def art6401 : Article := ⟨6401,"121 CMR 1.635",art6401p0⟩

-- 121 CMR 1.640 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6402p0 : Array Rule := #[
  -- (1) The record shall be the exclusive source of the hearing officer's decision.
  ⟨.construction, "The record", .yes, .no, "be the exclusive source of the hearing officer's decision", [], (.fact "be the exclusive source of the hearing officer's decision"), .review, 87079⟩,
  -- The record shall include: (a) All documents and other evidence offered and taken;
  ⟨.inclusion, "The record", .yes, .no, "(a) All documents and other evidence offered and taken", [], (.fact "(a) All documents and other evidence offered and taken"), .review, 87080⟩,
  -- (b) Complete tape recordings or transcripts of the proceedings;
  ⟨.statement, "", .yes, .no, "(b) Complete tape recordings or transcripts of the proceedings;", [], (.fact "(b) Complete tape recordings or transcripts of the proceedings;"), .nonoperative, 87081⟩,
  -- (c) All exhibits and documents introduced at the hearing;
  ⟨.statement, "", .yes, .no, "(c) All exhibits and documents introduced at the hearing;", [], (.fact "(c) All exhibits and documents introduced at the hearing;"), .nonoperative, 87082⟩,
  -- and (d) For purposes of judicial review, the hearing officer's decision.
  ⟨.statement, "", .yes, .no, "and (d) For purposes of judicial review, the hearing officer's decision.", [], (.fact "and (d) For purposes of judicial review, the hearing officer's decision."), .nonoperative, 87083⟩,
  -- (2) All evidence and testimony at the hearing shall be recorded electronically or stenographically.
  ⟨.duty, "All evidence and testimony at the hearing", .yes, .no, "be recorded electronically or stenographically", [], (.fact "be recorded electronically or stenographically"), .review, 87084⟩,
  -- (a) At the discretion of the hearing officer, any party may also record the hearing.
  ⟨.permission, "At the discretion of the hearing officer, any party", .yes, .no, "also record the hearing", [], (.fact "also record the hearing"), .draft, 87085⟩,
  -- (b) Whether or not an appellant intends to file a Complaint for Judicial Review, transcripts or duplicate tapes of the proceedings shall be supplied, upon request by the appellant, at his or her expense.
  ⟨.duty, "Whether or not an appellant intends to file a Complaint for Judicial Review, transcripts or duplicate tapes of the proceedings", (.fact "upon request by the appellant, at his or her expense"), .no, "be supplied", [], (.fact "be supplied"), .review, 87086⟩,
  -- The record shall be open for inspection by any party or his or her authorized representative during the regular business hours of ORI.
  ⟨.duty, "The record", .yes, .no, "be open for inspection by any party or his or her authorized representative during the regular business hours of ORI", [], (.fact "be open for inspection by any party or his or her authorized representative during the regular business hours of ORI"), .review, 87087⟩
]
def art6402 : Article := ⟨6402,"121 CMR 1.640",art6402p0⟩

-- 121 CMR 1.700 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6403p0 : Array Rule := #[
  -- (1) The hearing officer must make a final decision within 30 days of the date of request for a hearing when the issue under appeal is:
  ⟨.duty, "The hearing officer", (.fact "when the issue under appeal is"), .no, "make a final decision within 30 days of the date of request for a hearing", [⟨"within 30 days",.le,30,1,"day"⟩], (.both (.fact "make a final decision") (.quantity "elapsed | within 30 days of the date of request for a hearing" ⟨"within 30 days",.le,30,1,"day"⟩)), .review, 87088⟩,
  -- (a) the denial of the right to apply or reapply for assistance;
  ⟨.statement, "", .yes, .no, "(a) the denial of the right to apply or reapply for assistance;", [], (.fact "(a) the denial of the right to apply or reapply for assistance;"), .nonoperative, 87089⟩,
  -- (b) the denial of an application for assistance;
  ⟨.statement, "", .yes, .no, "(b) the denial of an application for assistance;", [], (.fact "(b) the denial of an application for assistance;"), .nonoperative, 87090⟩,
  -- (c) the failure to act on an application in a timely manner.
  ⟨.statement, "", .yes, .no, "(c) the failure to act on an application in a timely manner.", [], (.fact "(c) the failure to act on an application in a timely manner."), .nonoperative, 87091⟩,
  -- (2) The hearing officer must make a decision within 60 days of the date of request for a hearing for all other appeals.
  ⟨.duty, "The hearing officer", .yes, .no, "make a decision within 60 days of the date of request for a hearing for all other appeals", [⟨"within 60 days",.le,60,1,"day"⟩], (.both (.fact "make a decision") (.quantity "elapsed | within 60 days of the date of request for a hearing for all other appeals" ⟨"within 60 days",.le,60,1,"day"⟩)), .review, 87092⟩,
  -- (3) These time limits may be extended for good cause.
  ⟨.permission, "These time limits", .yes, .no, "be extended for good cause", [], (.fact "be extended for good cause"), .review, 87093⟩
]
def art6403 : Article := ⟨6403,"121 CMR 1.700",art6403p0⟩

-- 121 CMR 1.710 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6404p0 : Array Rule := #[
  -- (1) The hearing officer's decision shall be based upon testimony, documentary evidence, other tangible evidence and legal rules presented at the hearing.
  ⟨.duty, "The hearing officer's decision", (.fact "upon testimony, documentary evidence, other tangible evidence and legal rules presented at the hearing"), .no, "be based", [], (.fact "be based"), .review, 87094⟩,
  -- Any evidence, testimony, materials, legal rules or arguments presented after the close of the hearing will be excluded unless the hearing is reopened, the parties stipulate procedures for response, or waive the right to respond.
  ⟨.procedure, "Any evidence, testimony, materials, legal rules or arguments presented after the close of the hearing", .yes, (.fact "unless the hearing is reopened, the parties stipulate procedures for response, or waive the right to respond"), "be excluded", [], (.fact "be excluded"), .review, 87095⟩,
  -- (2) The decision shall be based upon a preponderance of evidence.
  ⟨.duty, "The decision", (.fact "upon a preponderance of evidence"), .no, "be based", [], (.fact "be based"), .review, 87096⟩,
  -- (3) The decision must be made in accordance with the law.
  ⟨.duty, "The decision", .yes, .no, "be made in accordance with the law", [], (.fact "be made in accordance with the law"), .review, 87097⟩,
  -- (a) The law includes the State and Federal Constitutions, statutes, regulations, and decisions of State and Federal Courts.
  ⟨.inclusion, "The law", .yes, .no, "the State and Federal Constitutions, statutes, regulations, and decisions of State and Federal Courts", [], (.fact "the State and Federal Constitutions, statutes, regulations, and decisions of State and Federal Courts"), .review, 87098⟩,
  -- (b) The hearing officer may not determine the legality of ORI regulations.
  ⟨.ban, "The hearing officer", .yes, .no, "determine the legality of ORI regulations", [], (.fact "determine the legality of ORI regulations"), .draft, 87099⟩,
  -- If the legality of an ORI regulation is at issue, the hearing officer shall base the decision on the regulation, explaining in the decision that he or she is without authority to decide the legality of the regulation.
  ⟨.duty, "the hearing officer", (.fact "If the legality of an ORI regulation is at issue"), .no, "base the decision on the regulation, explaining in the decision that he or she is without authority to decide the legality of the regulation", [], (.fact "base the decision on the regulation, explaining in the decision that he or she is without authority to decide the legality of the regulation"), .review, 87100⟩,
  -- (c) The hearing officer cannot as the sole basis for the decision rely on ORI memoranda and materials containing nonregulatory rules, standards, or interpretations.
  ⟨.ban, "The hearing officer", .yes, .no, "as the sole basis for the decision rely on ORI memoranda and materials containing nonregulatory rules, standards, or interpretations", [], (.fact "as the sole basis for the decision rely on ORI memoranda and materials containing nonregulatory rules, standards, or interpretations"), .review, 87101⟩,
  -- (d) However, the hearing officer may admit as evidence pertinent ORI procedures or policies and may allow the appellant time to respond in writing to those items admitted as evidence.
  ⟨.permission, "However, the hearing officer", .yes, .no, "admit as evidence pertinent ORI procedures or policies and may allow the appellant time to respond in writing to those items admitted as evidence", [], (.fact "admit as evidence pertinent ORI procedures or policies and may allow the appellant time to respond in writing to those items admitted as evidence"), .review, 87102⟩
]
def art6404 : Article := ⟨6404,"121 CMR 1.710",art6404p0⟩

-- 121 CMR 1.720 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6405p0 : Array Rule := #[
  -- (1) The decision of the hearing officer shall contain the following:
  ⟨.duty, "The decision of the hearing officer", .yes, .no, "contain the following", [], (.fact "contain the following"), .review, 87103⟩,
  -- (a) Statement of the issues involved in the hearing;
  ⟨.statement, "", .yes, .no, "(a) Statement of the issues involved in the hearing;", [], (.fact "(a) Statement of the issues involved in the hearing;"), .nonoperative, 87104⟩,
  -- (b) Summary of evidence; (c) Findings of fact on all relevant factual matters;
  ⟨.statement, "", .yes, .no, "(b) Summary of evidence; (c) Findings of fact on all relevant factual matters;", [], (.fact "(b) Summary of evidence; (c) Findings of fact on all relevant factual matters;"), .nonoperative, 87105⟩,
  -- (d) Rulings of law on all relevant legal issues, with citations to supporting regulations or other law;
  ⟨.statement, "", .yes, .no, "(d) Rulings of law on all relevant legal issues, with citations to supporting regulations or other law;", [], (.fact "(d) Rulings of law on all relevant legal issues, with citations to supporting regulations or other law;"), .nonoperative, 87106⟩,
  -- (e) Conclusions drawn from the findings of fact and rulings of law if appropriate;
  ⟨.statement, "", .yes, .no, "(e) Conclusions drawn from the findings of fact and rulings of law if appropriate;", [], (.fact "(e) Conclusions drawn from the findings of fact and rulings of law if appropriate;"), .nonoperative, 87107⟩,
  -- (f) The hearing officer's order, which shall require appropriate action to be taken by the Case Management Provider or ORI including, if appropriate, retroactive and/or prospective relief.
  ⟨.duty, "The hearing officer's order", (.both (.fact "if appropriate, retroactive and/or prospective relief") (.fact "which")), .no, "require appropriate action to be taken by the Case Management Provider or ORI including", [], (.fact "require appropriate action to be taken by the Case Management Provider or ORI including"), .review, 87108⟩,
  -- (2) The hearing officer shall notify the appellant of the right to full and prompt implementation of the decision under 121 CMR 1.750 and of the right to judicial review under M.G.L. c. 30A.
  ⟨.duty, "The hearing officer", .yes, .no, "notify the appellant of the right to full and prompt implementation of the decision under 121 CMR 1.750 and of the right to judicial review under M.G.L. c. 30A", [], (.fact "notify the appellant of the right to full and prompt implementation of the decision under 121 CMR 1.750 and of the right to judicial review under M.G.L. c. 30A"), .review, 87109⟩
]
def art6405 : Article := ⟨6405,"121 CMR 1.720",art6405p0⟩

-- 121 CMR 1.730 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6406p0 : Array Rule := #[
  -- The hearing officer shall transmit copies of the decision to the appellant, the appellant's authorized representative, interpreter (if requested) and appropriate Case Management Provider.
  ⟨.duty, "The hearing officer", (.fact "if requested) and appropriate Case Management Provider"), .no, "transmit copies of the decision to the appellant, the appellant's authorized representative, interpreter (", [], (.fact "transmit copies of the decision to the appellant, the appellant's authorized representative, interpreter ("), .review, 87110⟩
]
def art6406 : Article := ⟨6406,"121 CMR 1.730",art6406p0⟩

-- 121 CMR 1.740 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6407p0 : Array Rule := #[
  -- The decision of the hearing officer shall be final and binding on the Case Management Provider.
  ⟨.construction, "The decision of the hearing officer", .yes, .no, "be final and binding on the Case Management Provider", [], (.fact "be final and binding on the Case Management Provider"), .review, 87111⟩,
  -- ORI shall not interfere with the independence of the decision-making process of the hearing officer.
  ⟨.ban, "ORI", .yes, .no, "interfere with the independence of the decision-making process of the hearing officer", [], (.fact "interfere with the independence of the decision-making process of the hearing officer"), .draft, 87112⟩,
  -- The hearing officer's findings of facts are binding on the parties to that case and cannot be disputed again between them in any other administrative proceeding, unless otherwise provided by law.
  ⟨.ban, "The hearing officer's findings of facts are binding on the parties to", (.fact "that case and"), (.fact "unless otherwise provided by law"), "be disputed again between them in any other administrative proceeding", [], (.fact "be disputed again between them in any other administrative proceeding"), .review, 87113⟩
]
def art6407 : Article := ⟨6407,"121 CMR 1.740",art6407p0⟩

-- 121 CMR 1.750 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6408p0 : Array Rule := #[
  -- (1) Notification to Appellant. When the decision is issued, the Case Management Provider shall notify the appellant of his or her right to full and prompt implementation of the decision within ten days.
  ⟨.duty, "Notification to Appellant. the Case Management Provider", (.fact "When the decision is issued"), .no, "notify the appellant of his or her right to full and prompt implementation of the decision within ten days", [⟨"within ten days",.le,10,1,"day"⟩], (.fact "notify the appellant of his or her right to full and prompt implementation of the decision within ten days"), .review, 87114⟩,
  -- The notice shall direct the appellant to notify the appropriate ORI official in writing if there is not full compliance.
  ⟨.duty, "The notice", (.fact "if there is not full compliance"), .no, "direct the appellant to notify the appropriate ORI official in writing", [], (.fact "direct the appellant to notify the appropriate ORI official in writing"), .draft, 87115⟩,
  -- (2) Responsibility of the Case Management Provider.
  ⟨.statement, "", .yes, .no, "(2) Responsibility of the Case Management Provider.", [], (.fact "(2) Responsibility of the Case Management Provider."), .nonoperative, 87116⟩,
  -- The Case Management Provider shall be responsible for the full and prompt implementation of all fair hearing decisions so that the appellant will receive any benefits due within 30 days of the date of the decision.
  ⟨.duty, "The Case Management Provider", .yes, .no, "be responsible for the full and prompt implementation of all fair hearing decisions so that the appellant will receive any benefits due within 30 days of the date of the decision", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "be responsible for the full and prompt implementation of all fair hearing decisions so that the appellant will receive any benefits due within 30 days of the date of the decision"), .review, 87117⟩,
  -- No official or any other employee of the Case Management Provider or ORI shall obstruct or otherwise interfere with, review, change or attempt to influence the implementation of the fair hearing decision.
  ⟨.ban, "official or any other employee of the Case Management Provider or ORI", .yes, .no, "obstruct or otherwise interfere with, review, change or attempt to influence the implementation of the fair hearing decision", [], (.fact "obstruct or otherwise interfere with, review, change or attempt to influence the implementation of the fair hearing decision"), .review, 87118⟩
]
def art6408 : Article := ⟨6408,"121 CMR 1.750",art6408p0⟩

-- 121 CMR 1.800 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6409p0 : Array Rule := #[
  -- If the appellant is dissatisfied with the final decision of the hearing officer, he or she may exercise the right of judicial review in accordance with M.G.L. c. 30A.
  ⟨.permission, "he or she", (.fact "If the appellant is dissatisfied with the final decision of the hearing officer"), .no, "exercise the right of judicial review in accordance with M.G.L. c. 30A", [], (.fact "exercise the right of judicial review in accordance with M.G.L. c. 30A"), .draft, 87119⟩,
  -- The appellant seeking judicial review must file a complaint either with the Superior Court in the county where he or she resides or has his or her principal place of business, or in Suffolk County, within 30 days after receipt of the fair hearing decision.
  ⟨.duty, "The appellant seeking judicial review", (.fact "where he or she resides or has his or her principal place of business, or in Suffolk County, within 30 days after receipt of the fair hearing decision"), .no, "file a complaint either with the Superior Court in the county", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "file a complaint either with the Superior Court in the county"), .review, 87120⟩
]
def art6409 : Article := ⟨6409,"121 CMR 1.800",art6409p0⟩

-- 121 CMR 1.810 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6410p0 : Array Rule := #[
  -- The record of the fair hearing shall be provided to the appellant within the appropriate time limits after filing a Complaint for Judicial Review.
  ⟨.duty, "The record of the fair hearing", .yes, .no, "be provided to the appellant within the appropriate time limits after filing a Complaint for Judicial Review", [], (.fact "be provided to the appellant within the appropriate time limits after filing a Complaint for Judicial Review"), .review, 87121⟩,
  -- ORI will provide the appellant access to the record by allowing the appellant and/or representative to examine and copy all documentary evidence and to listen to the tape recording or review the hearing with the stenographer, if applicable.
  ⟨.procedure, "ORI", (.fact "if applicable"), .no, "provide the appellant access to the record by allowing the appellant and/or representative to examine and copy all documentary evidence and to listen to the tape recording or review the hearing with the stenographer", [], (.fact "provide the appellant access to the record by allowing the appellant and/or representative to examine and copy all documentary evidence and to listen to the tape recording or review the hearing with the stenographer"), .review, 87122⟩
]
def art6410 : Article := ⟨6410,"121 CMR 1.810",art6410p0⟩

-- 121 CMR 1.820 https://www.mass.gov/regulations/121-CMR-100-fair-hearings
def art6411p0 : Array Rule := #[
  -- ORI will compile all fair hearing decisions for each calendar month.
  ⟨.procedure, "ORI", .yes, .no, "compile all fair hearing decisions for each calendar month", [], (.fact "compile all fair hearing decisions for each calendar month"), .review, 87123⟩,
  -- ORI will make copies of this compilation available to the public.
  ⟨.procedure, "ORI", .yes, .no, "make copies of this compilation available to the public", [], (.fact "make copies of this compilation available to the public"), .review, 87124⟩,
  -- ORI will protect applicant/participant confidentially by deleting personal data, including the appellant's name and address.
  ⟨.procedure, "ORI", .yes, .no, "protect applicant/participant confidentially by deleting personal data, including the appellant's name and address", [], (.fact "protect applicant/participant confidentially by deleting personal data, including the appellant's name and address"), .review, 87125⟩,
  -- REGULATORY AUTHORITY: 121 CMR 1.000: M.G.L. c. 6, § 207(g);
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY: 121 CMR 1.000: M.G.L. c. 6, § 207(g);", [], (.fact "REGULATORY AUTHORITY: 121 CMR 1.000: M.G.L. c. 6, § 207(g);"), .nonoperative, 87126⟩,
  -- c. 30A; 45 CFR 205.10, 400.23, 400.54 and 400.83;
  ⟨.statement, "", .yes, .no, "c. 30A; 45 CFR 205.10, 400.23, 400.54 and 400.83;", [], (.fact "c. 30A; 45 CFR 205.10, 400.23, 400.54 and 400.83;"), .nonoperative, 87127⟩,
  -- 801 CMR 1.02 and 1.03. (PAGES 17 THROUGH 30 ARE RESERVED FOR FUTURE USE.)
  ⟨.statement, "", .yes, .no, "801 CMR 1.02 and 1.03. (PAGES 17 THROUGH 30 ARE RESERVED FOR FUTURE USE.)", [], (.fact "801 CMR 1.02 and 1.03. (PAGES 17 THROUGH 30 ARE RESERVED FOR FUTURE USE.)"), .nonoperative, 87128⟩
]
def art6411 : Article := ⟨6411,"121 CMR 1.820",art6411p0⟩

-- 121 CMR 2.050 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6412p0 : Array Rule := #[
  -- The Massachusetts Office for Refugees and Immigrants (ORI) was established by St. 1992, c. 133, § 171;
  ⟨.statement, "", .yes, .no, "The Massachusetts Office for Refugees and Immigrants (ORI) was established by St. 1992, c. 133, § 171;", [], (.fact "The Massachusetts Office for Refugees and Immigrants (ORI) was established by St. 1992, c. 133, § 171;"), .nonoperative, 87129⟩,
  -- M.G.L. c. 6, §§ 205 through 208. Its purpose is to promote the full participation of refugees and immigrants as self-sufficient individuals and families in the economic, social and civic life of Massachusetts.
  ⟨.statement, "", .yes, .no, "M.G.L. c. 6, §§ 205 through 208. Its purpose is to promote the full participation of refugees and immigrants as self-sufficient individuals and families in the economic, social and civic life of Massachusetts.", [], (.fact "M.G.L. c. 6, §§ 205 through 208. Its purpose is to promote the full participation of refugees and immigrants as self-sufficient individuals and families in the economic, social and civic life of Massachusetts."), .nonoperative, 87130⟩,
  -- The Director of ORI is the state refugee coordinator designated pursuant to the federal Refugee Act of 1980 as the state official with primary responsibility for the coordination of public and private resources in refugee resettlement.
  ⟨.statement, "", .yes, .no, "The Director of ORI is the state refugee coordinator designated pursuant to the federal Refugee Act of 1980 as the state official with primary responsibility for the coordination of public and private resources in refugee resettlement.", [], (.fact "The Director of ORI is the state refugee coordinator designated pursuant to the federal Refugee Act of 1980 as the state official with primary responsibility for the coordination of public and private resources in refugee resettlement."), .nonoperative, 87131⟩
]
def art6412 : Article := ⟨6412,"121 CMR 2.050",art6412p0⟩

-- 121 CMR 2.100 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6413p0 : Array Rule := #[
  -- (1) The Refugee Act of 1980, Chapter 2 of Title IV of the Immigration and Nationality Act (8 USC 1521 et seq.) established the federal Refugee Resettlement Program.
  ⟨.statement, "", .yes, .no, "(1) The Refugee Act of 1980, Chapter 2 of Title IV of the Immigration and Nationality Act (8 USC 1521 et seq.) established the federal Refugee Resettlement Program.", [], (.fact "(1) The Refugee Act of 1980, Chapter 2 of Title IV of the Immigration and Nationality Act (8 USC 1521 et seq.) established the federal Refugee Resettlement Program."), .nonoperative, 87132⟩,
  -- 8 USC 1521 et seq. authorizes funds for the administration and implementation of social and educational services, employment training and placement, and cash and medical assistance for refugees.
  ⟨.statement, "", .yes, .no, "8 USC 1521 et seq. authorizes funds for the administration and implementation of social and educational services, employment training and placement, and cash and medical assistance for refugees.", [], (.fact "8 USC 1521 et seq. authorizes funds for the administration and implementation of social and educational services, employment training and placement, and cash and medical assistance for refugees."), .nonoperative, 87133⟩,
  -- 8 USC 1521 et seq. is intended to promote the resettlement and economic self-sufficiency of refugees within the shortest time possible.
  ⟨.statement, "", .yes, .no, "8 USC 1521 et seq. is intended to promote the resettlement and economic self-sufficiency of refugees within the shortest time possible.", [], (.fact "8 USC 1521 et seq. is intended to promote the resettlement and economic self-sufficiency of refugees within the shortest time possible."), .nonoperative, 87134⟩,
  -- (2) An amendment to 8 USC 1521 et seq. authorized the Secretary of the United States Department of Health and Human Services to approve alternative programs "...under which refugees are provided interim support, medical services, support services, and case management, as needed, in a manner that encourages self-sufficiency, reduces welfare dependency, and fosters greater coordination among the resettlement agencies and service providers." Section 412(e)(7) of the Immigration and Nationality Act, 8 U.S.C. 1522(e)(7).
  ⟨.statement, "", .yes, .no, "(2) An amendment to 8 USC 1521 et seq. authorized the Secretary of the United States Department of Health and Human Services to approve alternative programs \"...under which refugees are provided interim support, medical services, support services, and case management, as needed, in a manner that encourages self-sufficiency, reduces welfare dependency, and fosters greater coordination among the resettlement agencies and service providers.\" Section 412(e)(7) of the Immigration and Nationality Act, 8 U.S.C. 1522(e)(7).", [], (.fact "(2) An amendment to 8 USC 1521 et seq. authorized the Secretary of the United States Department of Health and Human Services to approve alternative programs \"...under which refugees are provided interim support, medical services, support services, and case management, as needed, in a manner that encourages self-sufficiency, reduces welfare dependency, and fosters greater coordination among the resettlement agencies and service providers.\" Section 412(e)(7) of the Immigration and Nationality Act, 8 U.S.C. 1522(e)(7)."), .nonoperative, 87135⟩,
  -- The Massachusetts Refugee Resettlement Program (MRRP) is such an alternative program.
  ⟨.statement, "", .yes, .no, "The Massachusetts Refugee Resettlement Program (MRRP) is such an alternative program.", [], (.fact "The Massachusetts Refugee Resettlement Program (MRRP) is such an alternative program."), .nonoperative, 87136⟩,
  -- (3) The primary purpose of MRRP is to assist refugees to achieve durable self-sufficiency.
  ⟨.purpose, "The primary", .yes, .no, "MRRP is to assist refugees to achieve durable self-sufficiency", [], (.fact "MRRP is to assist refugees to achieve durable self-sufficiency"), .review, 87137⟩,
  -- It seeks to accomplish this purpose by emphasizing coordination of services, early employment and post-employment services.
  ⟨.statement, "", .yes, .no, "It seeks to accomplish this purpose by emphasizing coordination of services, early employment and post-employment services.", [], (.fact "It seeks to accomplish this purpose by emphasizing coordination of services, early employment and post-employment services."), .nonoperative, 87138⟩
]
def art6413 : Article := ⟨6413,"121 CMR 2.100",art6413p0⟩

-- 121 CMR 2.110 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6414p0 : Array Rule := #[
  -- (1) Subject to available funds, ORI administers MRRP through contracts with local governments, community-based organizations and/or other public or private organizations.
  ⟨.statement, "", .yes, .no, "(1) Subject to available funds, ORI administers MRRP through contracts with local governments, community-based organizations and/or other public or private organizations.", [], (.fact "(1) Subject to available funds, ORI administers MRRP through contracts with local governments, community-based organizations and/or other public or private organizations."), .nonoperative, 87139⟩,
  -- (2) The major components of MRRP are:
  ⟨.statement, "", .yes, .no, "(2) The major components of MRRP are:", [], (.fact "(2) The major components of MRRP are:"), .nonoperative, 87140⟩,
  -- (a) Refugee Case Management Services offer refugees access to Employment Services, Refugee Cash Assistance, Refugee Medical Assistance, and other services necessary for successful resettlement.
  ⟨.statement, "", .yes, .no, "(a) Refugee Case Management Services offer refugees access to Employment Services, Refugee Cash Assistance, Refugee Medical Assistance, and other services necessary for successful resettlement.", [], (.fact "(a) Refugee Case Management Services offer refugees access to Employment Services, Refugee Cash Assistance, Refugee Medical Assistance, and other services necessary for successful resettlement."), .nonoperative, 87141⟩,
  -- Case managers assess needs and refer refugees to service providers, coordinate and oversee the development of a Family Self-sufficiency Plan, monitor progress on the Plan, determine initial and continuing eligibility for Refugee Cash Assistance, and assist refugees in applying for Refugee Medical Assistance or MassHealth.
  ⟨.statement, "", .yes, .no, "Case managers assess needs and refer refugees to service providers, coordinate and oversee the development of a Family Self-sufficiency Plan, monitor progress on the Plan, determine initial and continuing eligibility for Refugee Cash Assistance, and assist refugees in applying for Refugee Medical Assistance or MassHealth.", [], (.fact "Case managers assess needs and refer refugees to service providers, coordinate and oversee the development of a Family Self-sufficiency Plan, monitor progress on the Plan, determine initial and continuing eligibility for Refugee Cash Assistance, and assist refugees in applying for Refugee Medical Assistance or MassHealth."), .nonoperative, 87142⟩,
  -- (b) Refugee Employment Services offer pre-placement services to assist employable family members to secure early employment and post-placement services designed to help the family achieve durable self-sufficiency.
  ⟨.purpose, "Refugee Employment Services offer pre-placement services to assist employable family members to secure early employment and post-placement services", .yes, .no, "help the family achieve durable self-sufficiency", [], (.fact "help the family achieve durable self-sufficiency"), .review, 87143⟩,
  -- English language training is available as an employment service to the extent that it is necessary for the initial employment and, after initial placement, to the extent that it is necessary for the family to achieve durable self-sufficiency.
  ⟨.statement, "", .yes, .no, "English language training is available as an employment service to the extent that it is necessary for the initial employment and, after initial placement, to the extent that it is necessary for the family to achieve durable self-sufficiency.", [], (.fact "English language training is available as an employment service to the extent that it is necessary for the initial employment and, after initial placement, to the extent that it is necessary for the family to achieve durable self-sufficiency."), .nonoperative, 87144⟩,
  -- (c) Refugee Cash Assistance offers transitional financial support to refugees who are ineligible for TANF, referred to as Transitional Aid to Families with Dependent Children
  ⟨.statement, "", .yes, .no, "(c) Refugee Cash Assistance offers transitional financial support to refugees who are ineligible for TANF, referred to as Transitional Aid to Families with Dependent Children", [], (.fact "(c) Refugee Cash Assistance offers transitional financial support to refugees who are ineligible for TANF, referred to as Transitional Aid to Families with Dependent Children"), .nonoperative, 87145⟩,
  -- (TAFDC) in Massachusetts; or SSI. (d) Refugee Medical Assistance provides transitional medical coverage for those refugees ineligible for Medicaid (referred to as MassHealth in Massachusetts).
  ⟨.statement, "", .yes, .no, "(TAFDC) in Massachusetts; or SSI. (d) Refugee Medical Assistance provides transitional medical coverage for those refugees ineligible for Medicaid (referred to as MassHealth in Massachusetts).", [], (.fact "(TAFDC) in Massachusetts; or SSI. (d) Refugee Medical Assistance provides transitional medical coverage for those refugees ineligible for Medicaid (referred to as MassHealth in Massachusetts)."), .nonoperative, 87146⟩
]
def art6414 : Article := ⟨6414,"121 CMR 2.110",art6414p0⟩

-- 121 CMR 2.120 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6415p0 : Array Rule := #[
  -- (1) Refugee Status and Eligibility.
  ⟨.statement, "", .yes, .no, "(1) Refugee Status and Eligibility.", [], (.fact "(1) Refugee Status and Eligibility."), .nonoperative, 87147⟩,
  -- MRRP eligibility requires appropriate documentation that a person is a refugee, asylee, Amerasian, Cuban or Haitian Entrant, Certified Trafficking Victim, or Afghan or Iraqi Special Immigrant, as defined and specified in 121 CMR 2.420.
  ⟨.statement, "", .yes, .no, "MRRP eligibility requires appropriate documentation that a person is a refugee, asylee, Amerasian, Cuban or Haitian Entrant, Certified Trafficking Victim, or Afghan or Iraqi Special Immigrant, as defined and specified in 121 CMR 2.420.", [], (.fact "MRRP eligibility requires appropriate documentation that a person is a refugee, asylee, Amerasian, Cuban or Haitian Entrant, Certified Trafficking Victim, or Afghan or Iraqi Special Immigrant, as defined and specified in 121 CMR 2.420."), .nonoperative, 87148⟩,
  -- For purposes of MRRP and 121 CMR 2.000, "refugee" is used to describe anyone who meets the requirements of 121 CMR 2.420.
  ⟨.statement, "", .yes, .no, "For purposes of MRRP and 121 CMR 2.000, \"refugee\" is used to describe anyone who meets the requirements of 121 CMR 2.420.", [], (.fact "For purposes of MRRP and 121 CMR 2.000, \"refugee\" is used to describe anyone who meets the requirements of 121 CMR 2.420."), .nonoperative, 87149⟩,
  -- (2) Residence. Only Massachusetts residents are eligible for assistance under MRRP.
  ⟨.right, "Residence. Only Massachusetts residents", .yes, .no, "for assistance under MRRP", [], (.fact "for assistance under MRRP"), .review, 87150⟩,
  -- (3) Time-limited Eligibility. Time eligibility for Refugee Case Management, Employment Services and Medical Assistance, the major components of the MRRP, begins with the Date of Entry, as set forth in 121 CMR 2.425;
  ⟨.statement, "", .yes, .no, "(3) Time-limited Eligibility. Time eligibility for Refugee Case Management, Employment Services and Medical Assistance, the major components of the MRRP, begins with the Date of Entry, as set forth in 121 CMR 2.425;", [], (.fact "(3) Time-limited Eligibility. Time eligibility for Refugee Case Management, Employment Services and Medical Assistance, the major components of the MRRP, begins with the Date of Entry, as set forth in 121 CMR 2.425;"), .nonoperative, 87151⟩,
  -- and expires for each component, as set forth in 121 CMR 2.430.
  ⟨.statement, "", .yes, .no, "and expires for each component, as set forth in 121 CMR 2.430.", [], (.fact "and expires for each component, as set forth in 121 CMR 2.430."), .nonoperative, 87152⟩
]
def art6415 : Article := ⟨6415,"121 CMR 2.120",art6415p0⟩

-- 121 CMR 2.130 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6416p0 : Array Rule := #[
  -- As used in the administration of the MRRP: Adequate Notice.
  ⟨.statement, "", .yes, .no, "As used in the administration of the MRRP: Adequate Notice.", [], (.fact "As used in the administration of the MRRP: Adequate Notice."), .nonoperative, 87153⟩,
  -- A written notice of an intended action to reduce, suspend or terminate assistance.
  ⟨.statement, "", .yes, .no, "A written notice of an intended action to reduce, suspend or terminate assistance.", [], (.fact "A written notice of an intended action to reduce, suspend or terminate assistance."), .nonoperative, 87154⟩,
  -- It must contain: (a) a statement of the intended action;
  ⟨.duty, "It", .yes, .no, "contain: (a) a statement of the intended action", [], (.fact "contain: (a) a statement of the intended action"), .review, 87155⟩,
  -- (b) the reason(s) for the intended action;
  ⟨.statement, "", .yes, .no, "(b) the reason(s) for the intended action;", [], (.fact "(b) the reason(s) for the intended action;"), .nonoperative, 87156⟩,
  -- (c) a citation to the regulation(s) supporting the action;
  ⟨.statement, "", .yes, .no, "(c) a citation to the regulation(s) supporting the action;", [], (.fact "(c) a citation to the regulation(s) supporting the action;"), .nonoperative, 87157⟩,
  -- (d) an explanation of the right and procedures to request a fair hearing;
  ⟨.statement, "", .yes, .no, "(d) an explanation of the right and procedures to request a fair hearing;", [], (.fact "(d) an explanation of the right and procedures to request a fair hearing;"), .nonoperative, 87158⟩,
  -- (e) the circumstances under which assistance is continued if a hearing is requested;
  ⟨.statement, "", .yes, .no, "(e) the circumstances under which assistance is continued if a hearing is requested;", [], (.fact "(e) the circumstances under which assistance is continued if a hearing is requested;"), .nonoperative, 87159⟩,
  -- and (f) a statement that if the action is upheld, assistance paid pending appeal is subject to recoupment.
  ⟨.scope, "and (f) a statement", (.both (.fact "if the action is upheld") (.fact "that assistance paid pending appeal")), .no, "recoupment", [], (.fact "recoupment"), .review, 87160⟩,
  -- Adult Caretaker. (a) a parent; or
  ⟨.statement, "", .yes, .no, "Adult Caretaker. (a) a parent; or", [], (.fact "Adult Caretaker. (a) a parent; or"), .nonoperative, 87161⟩,
  -- (b) a close non-parental adult relative who is willing and able to care for the child;
  ⟨.statement, "", .yes, .no, "(b) a close non-parental adult relative who is willing and able to care for the child;", [], (.fact "(b) a close non-parental adult relative who is willing and able to care for the child;"), .nonoperative, 87162⟩,
  -- or (c) an adult with a clear and court verifiable claim to custody of the child who is living with and caring for the dependent child.
  ⟨.statement, "", .yes, .no, "or (c) an adult with a clear and court verifiable claim to custody of the child who is living with and caring for the dependent child.", [], (.fact "or (c) an adult with a clear and court verifiable claim to custody of the child who is living with and caring for the dependent child."), .nonoperative, 87163⟩,
  -- Appeal. A written request for a fair hearing on an action proposed or taken by a Case Management Provider or on the Provider's failure to act.
  ⟨.definition, "Appeal", .yes, .no, "A written request for a fair hearing on an action proposed or taken by a Case Management Provider or on the Provider's failure to act", [], (.fact "A written request for a fair hearing on an action proposed or taken by a Case Management Provider or on the Provider's failure to act"), .review, 87164⟩,
  -- Appropriate Offer of Employment. An offer of a job that pays at least the minimum wage, that does not jeopardize the health or safety of the refugee or otherwise give rise to circumstances that would constitute good cause as described in 121 CMR 2.730, and that is consistent with the early employment and self-sufficiency strategy described in the Family Self-sufficiency Plan.
  ⟨.definition, "Appropriate Offer of Employment", .yes, .no, "An offer of a job that pays at least the minimum wage, that does not jeopardize the health or safety of the refugee or otherwise give rise to circumstances that would constitute good cause as described in 121 CMR 2.730, and that is consistent with the early employment and self-sufficiency strategy described in the Family Self-sufficiency Plan", [], (.fact "An offer of a job that pays at least the minimum wage, that does not jeopardize the health or safety of the refugee or otherwise give rise to circumstances that would constitute good cause as described in 121 CMR 2.730, and that is consistent with the early employment and self-sufficiency strategy described in the Family Self-sufficiency Plan"), .review, 87165⟩,
  -- Assistance Unit. Those refugees whose needs are considered in determining eligibility for and the amount of a Refugee Cash Assistance grant and who are eligible to receive Refugee Cash Assistance and Refugee Medical Assistance.
  ⟨.right, "Assistance Unit. Those refugees", (.fact "whose needs are considered in determining eligibility for and the amount of a Refugee Cash Assistance grant and who"), .no, "to receive Refugee Cash Assistance and Refugee Medical Assistance", [], (.fact "to receive Refugee Cash Assistance and Refugee Medical Assistance"), .review, 87166⟩,
  -- All persons who are required to be in the assistance unit must be included in the filing unit.
  ⟨.duty, "All persons", (.fact "who"), .no, "be in the assistance unit must be included in the filing unit", [], (.fact "be in the assistance unit must be included in the filing unit"), .review, 87167⟩,
  -- See 121 CMR 2.510 a description of who must be in the assistance unit.
  ⟨.duty, "See 121 CMR 2.510 a description of", (.fact "who"), .no, "be in the assistance unit", [], (.fact "be in the assistance unit"), .review, 87168⟩,
  -- Case Management Provider. A provider under contract with ORI to perform certain functions under MRRP that serve to remove all barriers to employment, self-sufficiency and successful resettlement.
  ⟨.definition, "Case Management Provider", .yes, .no, "A provider under contract with ORI to perform certain functions under MRRP that serve to remove all barriers to employment, self-sufficiency and successful resettlement", [], (.fact "A provider under contract with ORI to perform certain functions under MRRP that serve to remove all barriers to employment, self-sufficiency and successful resettlement"), .review, 87169⟩,
  -- These include, but are not limited to:
  ⟨.inclusion, "These", .yes, .no, "but are not limited to", [], (.fact "but are not limited to"), .review, 87170⟩,
  -- (a) determining initial and ongoing eligibility for Refugee Cash Assistance, and other MRRP services;
  ⟨.statement, "", .yes, .no, "(a) determining initial and ongoing eligibility for Refugee Cash Assistance, and other MRRP services;", [], (.fact "(a) determining initial and ongoing eligibility for Refugee Cash Assistance, and other MRRP services;"), .nonoperative, 87171⟩,
  -- (b) assisting refugees in applying for Refugee Medical Assistance, or MassHealth;
  ⟨.statement, "", .yes, .no, "(b) assisting refugees in applying for Refugee Medical Assistance, or MassHealth;", [], (.fact "(b) assisting refugees in applying for Refugee Medical Assistance, or MassHealth;"), .nonoperative, 87172⟩,
  -- (c) referring refugees to appropriate services and programs;
  ⟨.statement, "", .yes, .no, "(c) referring refugees to appropriate services and programs;", [], (.fact "(c) referring refugees to appropriate services and programs;"), .nonoperative, 87173⟩,
  -- (d) working with refugees and employment service agencies to develop a Family Self-sufficiency Plan designed to employ at least one adult in the shortest possible time and lead to durable self-sufficiency for the family;
  ⟨.purpose, "working with refugees and employment service agencies to develop a Family Self-sufficiency Plan", .yes, .no, "employ at least one adult in the shortest possible time and lead to durable self-sufficiency for the family", [], (.fact "employ at least one adult in the shortest possible time and lead to durable self-sufficiency for the family"), .review, 87174⟩,
  -- and (e) tracking the progress of the Family Self-sufficiency Plan.
  ⟨.statement, "", .yes, .no, "and (e) tracking the progress of the Family Self-sufficiency Plan.", [], (.fact "and (e) tracking the progress of the Family Self-sufficiency Plan."), .nonoperative, 87175⟩,
  -- Case Record. The permanent written collection of the information necessary for determining eligibility, developing and implementing a Family Self-sufficiency Plan, and providing case management and related MRRP services.
  ⟨.definition, "Case Record", .yes, .no, "The permanent written collection of the information necessary for determining eligibility, developing and implementing a Family Self-sufficiency Plan, and providing case management and related MRRP services", [], (.fact "The permanent written collection of the information necessary for determining eligibility, developing and implementing a Family Self-sufficiency Plan, and providing case management and related MRRP services"), .review, 87176⟩
]
def art6416p1 : Array Rule := #[
  -- Case Review. A review of eligibility and progress of a refugee client toward early employment and self-sufficiency benchmarks.
  ⟨.definition, "Case Review", .yes, .no, "A review of eligibility and progress of a refugee client toward early employment and self-sufficiency benchmarks", [], (.fact "A review of eligibility and progress of a refugee client toward early employment and self-sufficiency benchmarks"), .review, 87177⟩,
  -- Competent Medical Authority. A physician, osteopath, nurse practitioner or psychologist licensed by the Commonwealth of Massachusetts, or for the limited purpose of diagnosing pregnancy and pregnancy-related incapacity, a nurse-midwife who meets the educational and certification requirements mandated by state law and/or regulations.
  ⟨.definition, "Competent Medical Authority", .yes, .no, "A physician, osteopath, nurse practitioner or psychologist licensed by the Commonwealth of Massachusetts, or for the limited purpose of diagnosing pregnancy and pregnancy-related incapacity, a nurse-midwife who meets the educational and certification requirements mandated by state law and/or regulations", [], (.fact "A physician, osteopath, nurse practitioner or psychologist licensed by the Commonwealth of Massachusetts, or for the limited purpose of diagnosing pregnancy and pregnancy-related incapacity, a nurse-midwife who meets the educational and certification requirements mandated by state law and/or regulations"), .review, 87178⟩,
  -- Date of Entry. The date the refugee was admitted to the U.S. in refugee status and initially became time eligible for refugee benefits.
  ⟨.definition, "Date of Entry", .yes, .no, "The date the refugee was admitted to the U.S. in refugee status and initially became time eligible for refugee benefits", [], (.fact "The date the refugee was admitted to the U.S. in refugee status and initially became time eligible for refugee benefits"), .review, 87179⟩,
  -- See 121 CMR 2.420, for the definition of Refugee Status, and 121 CMR 2.425 for the definition of Date of Entry by immigration status.
  ⟨.statement, "", .yes, .no, "See 121 CMR 2.420, for the definition of Refugee Status, and 121 CMR 2.425 for the definition of Date of Entry by immigration status.", [], (.fact "See 121 CMR 2.420, for the definition of Refugee Status, and 121 CMR 2.425 for the definition of Date of Entry by immigration status."), .nonoperative, 87180⟩,
  -- Days. Calendar days unless working days are specified.
  ⟨.statement, "", .yes, .no, "Days. Calendar days unless working days are specified.", [], (.fact "Days. Calendar days unless working days are specified."), .nonoperative, 87181⟩,
  -- Time periods expire on the last day of the period unless the day falls on a Saturday, Sunday, legal holiday or other day on which the office of ORI or the Case Management Provider is closed, in which event the last day of the time period shall be the next following business day.
  ⟨.construction, "Time periods expire on the last day of the period Sunday, legal holiday or other day on", (.fact "which the office of ORI or the Case Management Provider is closed, in which event the last day of the time period"), (.fact "unless the day falls on a Saturday"), "be the next following business day", [], (.fact "be the next following business day"), .review, 87182⟩,
  -- Dependent Child. A child who lives with a parent or other adult caretaker and is younger than 18 years old;
  ⟨.definition, "Dependent Child", .yes, .no, "A child who lives with a parent or other adult caretaker and is younger than 18 years old", [], (.fact "A child who lives with a parent or other adult caretaker and is younger than 18 years old"), .review, 87183⟩,
  -- or younger than 19 years old if a full-time student in grade 12 or below, or in a vocational or technical training program of the equivalent level that is designed to lead to gainful employment, and the child is expected to graduate or complete the course of study or training before his or her 19th birthday.
  ⟨.purpose, "or younger than 19 years old or in a vocational or technical training program of the equivalent level", (.both (.fact "if a full-time student in grade 12 or below") (.fact "that is")), .no, "lead to gainful employment, and the child is expected to graduate or complete the course of study or training before his or her 19th birthday", [], (.fact "lead to gainful employment, and the child is expected to graduate or complete the course of study or training before his or her 19th birthday"), .review, 87184⟩,
  -- Durable Self-sufficiency. The assistance unit's gross income exceeds 450% of the federal poverty level.
  ⟨.definition, "Durable Self-sufficiency", .yes, .no, "The assistance unit's gross income exceeds 450% of the federal poverty level", [], (.fact "The assistance unit's gross income exceeds 450% of the federal poverty level"), .review, 87185⟩,
  -- Employable. Not exempt from participation in Employment Services under 121 CMR 2.725.
  ⟨.statement, "", .yes, .no, "Employable. Not exempt from participation in Employment Services under 121 CMR 2.725.", [], (.fact "Employable. Not exempt from participation in Employment Services under 121 CMR 2.725."), .nonoperative, 87186⟩,
  -- Employment Services Provider. A provider under contract with ORI to provide refugees referred for supervised job search by Case Management Providers, job placement, employment counseling, job development, vocational skills training, English language training where needed, and follow-up services designed to assist the participant(s) to obtain early employment and the family to achieve durable self-sufficiency.
  ⟨.definition, "Employment Services Provider", (.fact "where needed, and follow-up services designed to assist the participant(s) to obtain early employment and the family to achieve durable self-sufficiency"), .no, "A provider under contract with ORI to provide refugees referred for supervised job search by Case Management Providers, job placement, employment counseling, job development, vocational skills training, English language training", [], (.fact "A provider under contract with ORI to provide refugees referred for supervised job search by Case Management Providers, job placement, employment counseling, job development, vocational skills training, English language training"), .review, 87187⟩,
  -- Fair Hearing. A proceeding conducted by the ORI Director or his or her designee, who shall be an impartial hearing officer appointed to review an action proposed, taken, or not taken by a Case Management Provider, which has been appealed.
  ⟨.construction, "Fair Hearing. A proceeding conducted by the ORI Director or his or her designee", (.fact "who"), .no, "be an impartial hearing officer appointed to review an action proposed, taken, or not taken by a Case Management Provider, which has been appealed", [], (.fact "be an impartial hearing officer appointed to review an action proposed, taken, or not taken by a Case Management Provider, which has been appealed"), .review, 87188⟩,
  -- If the hearing is conducted by an appointed hearing officer, the decision of the hearing officer shall not be subject to review by the ORI Director.
  ⟨.ban, "the decision of the hearing officer", (.both (.fact "If the hearing is conducted by an appointed hearing officer") (.fact "subject to review by the ORI Director")), .no, "be", [], (.fact "be"), .review, 87189⟩,
  -- The decision of the hearing officer shall be a final agency decision within the meaning of and subject to judicial review under M.G.L. c. 30A.
  ⟨.construction, "The decision of the hearing officer", (.fact "subject to judicial review under M.G.L. c. 30A"), .no, "be a final agency decision within the meaning of and", [], (.fact "be a final agency decision within the meaning of and"), .review, 87190⟩,
  -- Family Self-sufficiency Plan. A detailed action plan having definite short-term and long-term employment goals designed to enable an assistance unit to achieve durable self-sufficiency.
  ⟨.definition, "Family Self-sufficiency Plan", .yes, .no, "A detailed action plan having definite short-term and long-term employment goals designed to enable an assistance unit to achieve durable self-sufficiency", [], (.fact "A detailed action plan having definite short-term and long-term employment goals designed to enable an assistance unit to achieve durable self-sufficiency"), .review, 87191⟩,
  -- Filing Unit. Those people whose income must be considered in determining the eligibility of and the grant amount for the assistance unit.
  ⟨.construction, "Filing Unit. Those people", (.fact "whose income"), .no, "be considered in determining the eligibility of and the grant amount for the assistance unit", [], (.fact "be considered in determining the eligibility of and the grant amount for the assistance unit"), .review, 87192⟩,
  -- Filing Unit includes the members of the assistance unit and anyone else who have a legal obligation to financially support a member of the assistance unit.
  ⟨.inclusion, "Filing Unit", .yes, .no, "the members of the assistance unit and anyone else who have a legal obligation to financially support a member of the assistance unit", [], (.fact "the members of the assistance unit and anyone else who have a legal obligation to financially support a member of the assistance unit"), .review, 87193⟩,
  -- Grant. The total amount of refugee cash assistance (RCA) that an assistance unit is eligible to receive per month.
  ⟨.definition, "Grant", .yes, .no, "The total amount of refugee cash assistance (RCA) that an assistance unit is eligible to receive per month", [], (.fact "The total amount of refugee cash assistance (RCA) that an assistance unit is eligible to receive per month"), .review, 87194⟩,
  -- Grantee. The person who receives the grant for the assistance unit.
  ⟨.definition, "Grantee", .yes, .no, "The person who receives the grant for the assistance unit", [], (.fact "The person who receives the grant for the assistance unit"), .review, 87195⟩,
  -- Income. Any money, goods, or services, received from any source, such as salaries, wages, tips, incentives, annuities, free shelter or utilities, child support or alimony.
  ⟨.definition, "Income", .yes, .no, "Any money, goods, or services, received from any source, such as salaries, wages, tips, incentives, annuities, free shelter or utilities, child support or alimony", [], (.fact "Any money, goods, or services, received from any source, such as salaries, wages, tips, incentives, annuities, free shelter or utilities, child support or alimony"), .review, 87196⟩,
  -- Match Grant. A public/private partnership agreement between a Refugee Resettlement Agency and the federal Office of Refugee Resettlement under which refugee resettlement costs are shared between the government and the Resettlement Agency, for up to 180 days from the date of program eligibility.
  ⟨.definition, "Match Grant", .yes, .no, "A public/private partnership agreement between a Refugee Resettlement Agency and the federal Office of Refugee Resettlement under which refugee resettlement costs are shared between the government and the Resettlement Agency, for up to 180 days from the date of program eligibility", [], (.fact "A public/private partnership agreement between a Refugee Resettlement Agency and the federal Office of Refugee Resettlement under which refugee resettlement costs are shared between the government and the Resettlement Agency, for up to 180 days from the date of program eligibility"), .review, 87197⟩,
  -- Resettlement Agencies who resettle refugees pursuant to Match Grants are responsible for cash and in-kind support for refugees for an additional 90 days beyond the normal 30 days in a Reception and Placement Agreement.
  ⟨.statement, "", .yes, .no, "Resettlement Agencies who resettle refugees pursuant to Match Grants are responsible for cash and in-kind support for refugees for an additional 90 days beyond the normal 30 days in a Reception and Placement Agreement.", [], (.fact "Resettlement Agencies who resettle refugees pursuant to Match Grants are responsible for cash and in-kind support for refugees for an additional 90 days beyond the normal 30 days in a Reception and Placement Agreement."), .nonoperative, 87198⟩,
  -- Match Grant assistance is in lieu of any other type of refugee assistance, with the exception of Refugee Medical Assistance, during this time period.
  ⟨.statement, "", .yes, .no, "Match Grant assistance is in lieu of any other type of refugee assistance, with the exception of Refugee Medical Assistance, during this time period.", [], (.fact "Match Grant assistance is in lieu of any other type of refugee assistance, with the exception of Refugee Medical Assistance, during this time period."), .nonoperative, 87199⟩,
  -- Medicaid (referred to as MassHealth in Massachusetts).
  ⟨.statement, "", .yes, .no, "Medicaid (referred to as MassHealth in Massachusetts).", [], (.fact "Medicaid (referred to as MassHealth in Massachusetts)."), .nonoperative, 87200⟩
]
def art6416p2 : Array Rule := #[
  -- A health care program for low and moderate-income individuals and families, administered by the Massachusetts Office of MassHealth.
  ⟨.statement, "", .yes, .no, "A health care program for low and moderate-income individuals and families, administered by the Massachusetts Office of MassHealth.", [], (.fact "A health care program for low and moderate-income individuals and families, administered by the Massachusetts Office of MassHealth."), .nonoperative, 87201⟩,
  -- Nonexempt Refugee. A refugee in an assistance unit who does not meet the requirements for exemption from participation set forth at 121 CMR 2.725.
  ⟨.definition, "Nonexempt Refugee", .yes, .no, "A refugee in an assistance unit who does not meet the requirements for exemption from participation set forth at 121 CMR 2.725", [], (.fact "A refugee in an assistance unit who does not meet the requirements for exemption from participation set forth at 121 CMR 2.725"), .review, 87202⟩,
  -- Participant. An adult member of the assistance unit designated in the Family Self-sufficiency Plan as appropriate for employment.
  ⟨.definition, "Participant", .yes, .no, "An adult member of the assistance unit designated in the Family Self-sufficiency Plan as appropriate for employment", [], (.fact "An adult member of the assistance unit designated in the Family Self-sufficiency Plan as appropriate for employment"), .review, 87203⟩,
  -- Reception and Placement (R&P). The initial resettlement process and period during which a Refugee Resettlement Agency or other sponsor under a cooperative agreement with the U.S.
  ⟨.definition, "Reception and Placement (R&P)", .yes, .no, "The initial resettlement process and period during which a Refugee Resettlement Agency or other sponsor under a cooperative agreement with the U.S", [], (.fact "The initial resettlement process and period during which a Refugee Resettlement Agency or other sponsor under a cooperative agreement with the U.S"), .review, 87204⟩,
  -- Department of State is responsible for assisting the refugee.
  ⟨.statement, "", .yes, .no, "Department of State is responsible for assisting the refugee.", [], (.fact "Department of State is responsible for assisting the refugee."), .nonoperative, 87205⟩,
  -- Refugee Cash Assistance (RCA). A program of temporary financial support for members of an assistance unit.
  ⟨.definition, "Refugee Cash Assistance (RCA)", .yes, .no, "A program of temporary financial support for members of an assistance unit", [], (.fact "A program of temporary financial support for members of an assistance unit"), .review, 87206⟩,
  -- Case Management Agencies determine eligibility and authorize grant amount.
  ⟨.statement, "", .yes, .no, "Case Management Agencies determine eligibility and authorize grant amount.", [], (.fact "Case Management Agencies determine eligibility and authorize grant amount."), .nonoperative, 87207⟩,
  -- ORI issues payments. Refugee Medical Assistance (RMA).
  ⟨.statement, "", .yes, .no, "ORI issues payments. Refugee Medical Assistance (RMA).", [], (.fact "ORI issues payments. Refugee Medical Assistance (RMA)."), .nonoperative, 87208⟩,
  -- A program of temporary medical assistance for an assistance unit that is ineligible for MassHealth.
  ⟨.exclusion, "A program of temporary medical assistance for an assistance unit", (.fact "that"), .no, "for MassHealth", [], (.fact "for MassHealth"), .review, 87209⟩,
  -- Case Management Providers assist refugee clients to apply to the Massachusetts Office of MassHealth for the program.
  ⟨.scope, "Case Management Providers assist refugee clients to", .yes, .no, "the Massachusetts Office of MassHealth for the program", [], (.fact "the Massachusetts Office of MassHealth for the program"), .review, 87210⟩,
  -- Refugee Resettlement Agency. A voluntary agency assigned responsibility by the U.S.
  ⟨.definition, "Refugee Resettlement Agency", .yes, .no, "A voluntary agency assigned responsibility by the U.S", [], (.fact "A voluntary agency assigned responsibility by the U.S"), .review, 87211⟩,
  -- Department of State for initial reception and placement of refugees for resettlement.
  ⟨.statement, "", .yes, .no, "Department of State for initial reception and placement of refugees for resettlement.", [], (.fact "Department of State for initial reception and placement of refugees for resettlement."), .nonoperative, 87212⟩,
  -- VOLAG is an alternative term used to identify voluntary agencies providing initial refugee resettlement services.
  ⟨.statement, "", .yes, .no, "VOLAG is an alternative term used to identify voluntary agencies providing initial refugee resettlement services.", [], (.fact "VOLAG is an alternative term used to identify voluntary agencies providing initial refugee resettlement services."), .nonoperative, 87213⟩,
  -- Refugee Service Provider. An agency which receives funding to provide services under the Massachusetts Refugee Resettlement Program.
  ⟨.definition, "Refugee Service Provider", .yes, .no, "An agency which receives funding to provide services under the Massachusetts Refugee Resettlement Program", [], (.fact "An agency which receives funding to provide services under the Massachusetts Refugee Resettlement Program"), .review, 87214⟩,
  -- Resident. An individual who is living in the Commonwealth of Massachusetts.
  ⟨.definition, "Resident", .yes, .no, "An individual who is living in the Commonwealth of Massachusetts", [], (.fact "An individual who is living in the Commonwealth of Massachusetts"), .review, 87215⟩,
  -- Secondary Migrant. A refugee who initially settles elsewhere in the United States and subsequently moves to Massachusetts.
  ⟨.definition, "Secondary Migrant", .yes, .no, "A refugee who initially settles elsewhere in the United States and subsequently moves to Massachusetts", [], (.fact "A refugee who initially settles elsewhere in the United States and subsequently moves to Massachusetts"), .review, 87216⟩,
  -- Self-sufficiency. Earning a total family income at a level that enables a family unit to support itself without receipt of a cash assistance grant.
  ⟨.statement, "", .yes, .no, "Self-sufficiency. Earning a total family income at a level that enables a family unit to support itself without receipt of a cash assistance grant.", [], (.fact "Self-sufficiency. Earning a total family income at a level that enables a family unit to support itself without receipt of a cash assistance grant."), .nonoperative, 87217⟩,
  -- Standard of Assistance. The maximum amount of Refugee Cash Assistance that an assistance unit may receive monthly, and is the standard used to determine eligibility and grant amount.
  ⟨.permission, "Standard of Assistance. The maximum amount of Refugee Cash Assistance", (.fact "that an assistance unit"), .no, "receive monthly, and is the standard used to determine eligibility and grant amount", [], (.fact "receive monthly, and is the standard used to determine eligibility and grant amount"), .review, 87218⟩,
  -- Supplemental Security Income (SSI).
  ⟨.statement, "", .yes, .no, "Supplemental Security Income (SSI).", [], (.fact "Supplemental Security Income (SSI)."), .nonoperative, 87219⟩,
  -- A financial assistance program for individuals with low income who are 65 years of age or older or who meet disability standards, administered by the Social Security Administration.
  ⟨.statement, "", .yes, .no, "A financial assistance program for individuals with low income who are 65 years of age or older or who meet disability standards, administered by the Social Security Administration.", [], (.fact "A financial assistance program for individuals with low income who are 65 years of age or older or who meet disability standards, administered by the Social Security Administration."), .nonoperative, 87220⟩,
  -- Transitional Aid to Families with Dependent Children (TAFDC).
  ⟨.statement, "", .yes, .no, "Transitional Aid to Families with Dependent Children (TAFDC).", [], (.fact "Transitional Aid to Families with Dependent Children (TAFDC)."), .nonoperative, 87221⟩,
  -- A financial assistance and employment services program for low income families with dependent children, administered by the Massachusetts Department of Transitional Assistance.
  ⟨.statement, "", .yes, .no, "A financial assistance and employment services program for low income families with dependent children, administered by the Massachusetts Department of Transitional Assistance.", [], (.fact "A financial assistance and employment services program for low income families with dependent children, administered by the Massachusetts Department of Transitional Assistance."), .nonoperative, 87222⟩,
  -- Timely Notice. Adequate notice, mailed, or given, to a refugee at least ten calendar days prior to the effective date of an intended action.
  ⟨.statement, "", .yes, .no, "Timely Notice. Adequate notice, mailed, or given, to a refugee at least ten calendar days prior to the effective date of an intended action.", [], (.fact "Timely Notice. Adequate notice, mailed, or given, to a refugee at least ten calendar days prior to the effective date of an intended action."), .nonoperative, 87223⟩,
  -- Verification. The process of ensuring the validity of a statement or circumstance for purposes of determining or re-determining eligibility.
  ⟨.definition, "Verification", .yes, .no, "The process of ensuring the validity of a statement or circumstance for purposes of determining or re-determining eligibility", [], (.fact "The process of ensuring the validity of a statement or circumstance for purposes of determining or re-determining eligibility"), .review, 87224⟩
]
def art6416 : Article := ⟨6416,"121 CMR 2.130",(art6416p0 ++ (art6416p1 ++ art6416p2))⟩

-- 121 CMR 2.200 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6417p0 : Array Rule := #[
  -- The policies of the Massachusetts Refugee Resettlement Program shall be administered in accordance with the rights guaranteed by Massachusetts and federal law, the MRRP regulations at 121 CMR 1.000 through 3.000, federal regulations, the policies of ORI and general principles of privacy and personal dignity.
  ⟨.duty, "The policies of the Massachusetts Refugee Resettlement Program", .yes, .no, "be administered in accordance with the rights guaranteed by Massachusetts and federal law, the MRRP regulations at 121 CMR 1.000 through 3.000, federal regulations, the policies of ORI and general principles of privacy and personal dignity", [], (.fact "be administered in accordance with the rights guaranteed by Massachusetts and federal law, the MRRP regulations at 121 CMR 1.000 through 3.000, federal regulations, the policies of ORI and general principles of privacy and personal dignity"), .review, 87225⟩,
  -- A refugee has a right to be informed of his or her rights and responsibilities under the MRRP.
  ⟨.right, "A refugee", .yes, .no, "be informed of his or her rights and responsibilities under the MRRP", [], (.fact "be informed of his or her rights and responsibilities under the MRRP"), .review, 87226⟩,
  -- This includes the right of access to 121 CMR 1.000 through 3.000, which shall be available during regular business hours at Case Management Providers and ORI.
  ⟨.duty, "This includes the right of access to 121 CMR 1.000 through 3.000", (.fact "which"), .no, "be available during regular business hours at Case Management Providers and ORI", [], (.fact "be available during regular business hours at Case Management Providers and ORI"), .review, 87227⟩
]
def art6417 : Article := ⟨6417,"121 CMR 2.200",art6417p0⟩

-- 121 CMR 2.210 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6418p0 : Array Rule := #[
  -- All activities conducted by ORI and its contractors must be carried out in accordance with Title VI of the Civil Rights Act of 1964 (42 USC 2000d et seq.), the Americans with Disabilities Act, Section 504 of the Rehabilitation Act of 1973, as amended (29 USC 794), the Age Discrimination Act of 1975, as amended (42 USC 6101 et seq.), and the Massachusetts Constitution.
  ⟨.duty, "All activities conducted by ORI and its contractors", .yes, .no, "be carried out in accordance with Title VI of the Civil Rights Act of 1964 (42 USC 2000d et seq.), the Americans with Disabilities Act, Section 504 of the Rehabilitation Act of 1973, as amended (29 USC 794), the Age Discrimination Act of 1975, as amended (42 USC 6101 et seq.), and the Massachusetts Constitution", [], (.fact "be carried out in accordance with Title VI of the Civil Rights Act of 1964 (42 USC 2000d et seq.), the Americans with Disabilities Act, Section 504 of the Rehabilitation Act of 1973, as amended (29 USC 794), the Age Discrimination Act of 1975, as amended (42 USC 6101 et seq.), and the Massachusetts Constitution"), .review, 87228⟩,
  -- ORI does not discriminate on the basis of race, color, sex, national origin, disability, sexual orientation or age in admission or access to, or treatment or employment in, its programs or activities, nor shall any ORI contractor.
  ⟨.duty, "ORI does not discriminate on the basis of race, color, sex, national origin, disability, sexual orientation or age in admission or access to, or treatment or employment in, its programs or activities, nor", .yes, .no, "any ORI contractor", [], (.fact "any ORI contractor"), .review, 87229⟩,
  -- A Civil Rights Officer has been designated to coordinate ORI's compliance with the U.S.
  ⟨.statement, "", .yes, .no, "A Civil Rights Officer has been designated to coordinate ORI's compliance with the U.S.", [], (.fact "A Civil Rights Officer has been designated to coordinate ORI's compliance with the U.S."), .nonoperative, 87230⟩,
  -- Department of Health and Human Services regulations (45 CFR Parts 80, 84 and 91), including ensuring services are delivered in a language that the refugee can understand.
  ⟨.statement, "", .yes, .no, "Department of Health and Human Services regulations (45 CFR Parts 80, 84 and 91), including ensuring services are delivered in a language that the refugee can understand.", [], (.fact "Department of Health and Human Services regulations (45 CFR Parts 80, 84 and 91), including ensuring services are delivered in a language that the refugee can understand."), .nonoperative, 87231⟩,
  -- For further information about resolution of discrimination complaints, contact should be made with the Civil Rights Officer or the General Counsel, Office for Refugees and Immigrants, 600 Washington Street, Suite 400, Boston, MA 02111.
  ⟨.procedure, "For further information about resolution of discrimination complaints, contact", .yes, .no, "be made with the Civil Rights Officer or the General Counsel, Office for Refugees and Immigrants, 600 Washington Street, Suite 400, Boston, MA 02111", [], (.fact "be made with the Civil Rights Officer or the General Counsel, Office for Refugees and Immigrants, 600 Washington Street, Suite 400, Boston, MA 02111"), .review, 87232⟩
]
def art6418 : Article := ⟨6418,"121 CMR 2.210",art6418p0⟩

-- 121 CMR 2.220 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6419p0 : Array Rule := #[
  -- The confidentiality of information in the case record shall be protected in accordance with the provisions of M.G.L. c. 66A, and 45 CFR 400.27.
  ⟨.duty, "The confidentiality of information in the case record", .yes, .no, "be protected in accordance with the provisions of M.G.L. c. 66A, and 45 CFR 400.27", [], (.fact "be protected in accordance with the provisions of M.G.L. c. 66A, and 45 CFR 400.27"), .review, 87233⟩,
  -- Refugees shall be advised that, if their current Case Management Provider is not the Refugee Resettlement Agency that was responsible for their initial resettlement, the Provider will notifiy the initial Refugee Resettlement Agency when they apply for refugee cash assistance and/or are receiving MRRP services.
  ⟨.duty, "Refugees", (.fact "if their current Case Management Provider is not the Refugee Resettlement Agency that was responsible for their initial resettlement, the Provider will notifiy the initial Refugee Resettlement Agency when they apply for refugee cash assistance and/or are receiving MRRP services"), .no, "be advised that", [], (.fact "be advised that"), .review, 87234⟩,
  -- Information in case records may be disclosed for certain purposes which do not violate the right to confidentiality and are necessary for program administration.
  ⟨.permission, "Information in case records", .yes, .no, "be disclosed for certain purposes which do not violate the right to confidentiality and are necessary for program administration", [], (.fact "be disclosed for certain purposes which do not violate the right to confidentiality and are necessary for program administration"), .review, 87235⟩
]
def art6419 : Article := ⟨6419,"121 CMR 2.220",art6419p0⟩

-- 121 CMR 2.230 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6420p0 : Array Rule := #[
  -- A refugee or his or her designated representative has the right to inspect his or her own case record and to challenge information contained therein.
  ⟨.right, "A refugee or his or her designated representative", .yes, .no, "inspect his or her own case record and to challenge information contained therein", [], (.fact "inspect his or her own case record and to challenge information contained therein"), .review, 87236⟩,
  -- The Case Management Provider shall correct information determined to be inaccurate.
  ⟨.duty, "The Case Management Provider", .yes, .no, "correct information determined to be inaccurate", [], (.fact "correct information determined to be inaccurate"), .draft, 87237⟩
]
def art6420 : Article := ⟨6420,"121 CMR 2.230",art6420p0⟩

-- 121 CMR 2.240 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6421p0 : Array Rule := #[
  -- A refugee has the right to a fair hearing as set forth in 121 CMR 2.665 to dispute an adverse action, proposed action, or failure to act by the Case Management Provider.
  ⟨.right, "A refugee", .yes, .no, "a fair hearing as set forth in 121 CMR 2.665 to dispute an adverse action, proposed action, or failure to act by the Case Management Provider", [], (.fact "a fair hearing as set forth in 121 CMR 2.665 to dispute an adverse action, proposed action, or failure to act by the Case Management Provider"), .review, 87238⟩
]
def art6421 : Article := ⟨6421,"121 CMR 2.240",art6421p0⟩

-- 121 CMR 2.250 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6422p0 : Array Rule := #[
  -- A refugee has a right to be assisted, accompanied or represented by any person in contacts with the Case Management Provider or ORI.
  ⟨.right, "A refugee", .yes, .no, "be assisted, accompanied or represented by any person in contacts with the Case Management Provider or ORI", [], (.fact "be assisted, accompanied or represented by any person in contacts with the Case Management Provider or ORI"), .review, 87239⟩
]
def art6422 : Article := ⟨6422,"121 CMR 2.250",art6422p0⟩

-- 121 CMR 2.260 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6423p0 : Array Rule := #[
  -- A refugee whose limited English proficiency prevents him or her from understanding his or her rights and responsibilities and from benefiting from the MRRP has the right to services from a case manager who can communicate in the refugee's primary language.
  ⟨.right, "A refugee", (.fact "whose limited English proficiency prevents him or her from understanding his or her rights and responsibilities and from benefiting from the MRRP"), .no, "services from a case manager who can communicate in the refugee's primary language", [], (.fact "services from a case manager who can communicate in the refugee's primary language"), .review, 87240⟩,
  -- If such bilingual staff is not available, an interpreter shall be provided at no cost to the refugee unless the refugee prefers his or her own interpreter.
  ⟨.duty, "an interpreter", (.fact "If such bilingual staff is not available"), (.fact "unless the refugee prefers his or her own interpreter"), "be provided at no cost to the refugee", [], (.fact "be provided at no cost to the refugee"), .review, 87241⟩,
  -- MRRP notices and forms, as they relate to program eligibility, duration and amount of refugee cash assistance payments, and participation requirements;
  ⟨.statement, "", .yes, .no, "MRRP notices and forms, as they relate to program eligibility, duration and amount of refugee cash assistance payments, and participation requirements;", [], (.fact "MRRP notices and forms, as they relate to program eligibility, duration and amount of refugee cash assistance payments, and participation requirements;"), .nonoperative, 87242⟩,
  -- shall be in languages commonly used by refugees.
  ⟨.duty, "", .yes, .no, "be in languages commonly used by refugees", [], (.fact "be in languages commonly used by refugees"), .review, 87243⟩,
  -- Any notices not in a refugee's language shall contain a Provider statement confirming that the refugee received assistance translating program notices or letters.
  ⟨.duty, "Any notices not in a refugee's language", .yes, .no, "contain a Provider statement confirming that the refugee received assistance translating program notices or letters", [], (.fact "contain a Provider statement confirming that the refugee received assistance translating program notices or letters"), .review, 87244⟩
]
def art6423 : Article := ⟨6423,"121 CMR 2.260",art6423p0⟩

-- 121 CMR 2.300 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6424p0 : Array Rule := #[
  -- The Case Management Provider shall explain to the refugee all rights and responsibilities under the MRRP.
  ⟨.duty, "The Case Management Provider", .yes, .no, "explain to the refugee all rights and responsibilities under the MRRP", [], (.fact "explain to the refugee all rights and responsibilities under the MRRP"), .review, 87245⟩,
  -- The refugee shall sign an agreement acknowledging that he or she has been advised of his or her rights and responsibilities, and will abide by the terms of the program.
  ⟨.duty, "The refugee", .yes, .no, "sign an agreement acknowledging that he or she has been advised of his or her rights and responsibilities, and will abide by the terms of the program", [], (.fact "sign an agreement acknowledging that he or she has been advised of his or her rights and responsibilities, and will abide by the terms of the program"), .review, 87246⟩
]
def art6424 : Article := ⟨6424,"121 CMR 2.300",art6424p0⟩

-- 121 CMR 2.310 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6425p0 : Array Rule := #[
  -- (1) The Case Management Provider is responsible for explaining the verification process to the refugee, identifying the specific verifications that must be submitted and alternative verifications that may establish eligibility factors, and assisting in obtaining required verification(s) when the provider is aware that the refugee will have difficulty in obtaining the verification(s).
  ⟨.duty, "The Case Management Provider is responsible for explaining the verification process to the refugee, identifying the specific verifications", (.both (.fact "when the provider is aware that the refugee will have difficulty in obtaining the verification(s)") (.fact "that")), .no, "be submitted and alternative verifications that may establish eligibility factors, and assisting in obtaining required verification(s)", [], (.fact "be submitted and alternative verifications that may establish eligibility factors, and assisting in obtaining required verification(s)"), .review, 87247⟩,
  -- The Case Management Provider shall give the refugee a list of required verifications.
  ⟨.duty, "The Case Management Provider", .yes, .no, "give the refugee a list of required verifications", [], (.fact "give the refugee a list of required verifications"), .draft, 87248⟩,
  -- (2) Any information, not subject to change, provided to a Refugee Resettlement Agency through the Reception and Placement (R&P) process shall be considered verified unless there is information challenging its accuracy.
  ⟨.construction, "Any information, not provided to a Refugee Resettlement Agency through the Reception and Placement (R&P) process", (.fact "subject to change"), (.fact "unless there is information challenging its accuracy"), "be considered verified", [], (.fact "be considered verified"), .review, 87249⟩,
  -- This shall not prohibit a refugee from correcting inaccurate information in the case record.
  ⟨.ban, "This", .yes, .no, "prohibit a refugee from correcting inaccurate information in the case record", [], (.fact "prohibit a refugee from correcting inaccurate information in the case record"), .draft, 87250⟩,
  -- (3) If the Case Management Provider is not the Refugee Resettlement Agency that was responsible for the Reception and Placement process, the Case Management Provider shall, if necessary, contact the responsible Agency for information required to verify eligibility.
  ⟨.duty, "the Case Management Provider", (.both (.fact "If the Case Management Provider is not the Refugee Resettlement Agency that was responsible for the Reception and Placement process") (.fact "if necessary")), .no, "contact the responsible Agency for information required to verify eligibility", [], (.fact "contact the responsible Agency for information required to verify eligibility"), .review, 87251⟩,
  -- (4) The refugee shall submit verifications, not already provided through the R&P process, which demonstrate that the refugee has satisfied eligibility factors for participation in the program.
  ⟨.duty, "The refugee", .yes, .no, "submit verifications, not already provided through the R&P process, which demonstrate that the refugee has satisfied eligibility factors for participation in the program", [], (.fact "submit verifications, not already provided through the R&P process, which demonstrate that the refugee has satisfied eligibility factors for participation in the program"), .draft, 87252⟩,
  -- (5) Self-declarations may not be used to verify refugee status, date of entry, or participation in Employment Services.
  ⟨.ban, "Self-declarations", .yes, .no, "be used to verify refugee status, date of entry, or participation in Employment Services", [], (.fact "be used to verify refugee status, date of entry, or participation in Employment Services"), .review, 87253⟩,
  -- (6) If the refugee does not submit the required documentation, and if the Case Management Provider cannot verify that the refugee has met all MRRP eligibility factors after it contacts appropriate third parties, the provider must deny, terminate or reduce assistance for the affected assistance unit member(s).
  ⟨.ban, "and", (.both (.fact "If the refugee does not submit the required documentation") (.fact "if the Case Management Provider")), .no, "verify that the refugee has met all MRRP eligibility factors after it contacts appropriate third parties, the provider must deny, terminate or reduce assistance for the affected assistance unit member(s)", [], (.fact "verify that the refugee has met all MRRP eligibility factors after it contacts appropriate third parties, the provider must deny, terminate or reduce assistance for the affected assistance unit member(s)"), .review, 87254⟩,
  -- (7) If the provider cannot determine financial eligibility for any member of the filing unit, the entire assistance unit is ineligible for financial assistance.
  ⟨.ban, "", (.fact "If the provider"), .no, "determine financial eligibility for any member of the filing unit, the entire assistance unit is ineligible for financial assistance", [], (.fact "determine financial eligibility for any member of the filing unit, the entire assistance unit is ineligible for financial assistance"), .review, 87255⟩,
  -- In the case of initial financial eligibility determination, if the applicant submits required documentations within 30 days of denial of assistance, the provider may approve the refugee's application retroactive to the date of filing.
  ⟨.permission, "the provider", (.both (.fact "In the case of initial financial eligibility determination") (.fact "if the applicant submits required documentations within 30 days of denial of assistance")), .no, "approve the refugee's application retroactive to the date of filing", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "approve the refugee's application retroactive to the date of filing"), .review, 87256⟩,
  -- In the case of a redetermination of financial eligibility, if the applicant submits required documentation within 30 days of termination, the provider may approve the refugee's financial eligibility retroactive to the date of termination.
  ⟨.permission, "the provider", (.both (.fact "In the case of a redetermination of financial eligibility") (.fact "if the applicant submits required documentation within 30 days of termination")), .no, "approve the refugee's financial eligibility retroactive to the date of termination", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "approve the refugee's financial eligibility retroactive to the date of termination"), .review, 87257⟩,
  -- See 121 CMR 2.640.
  ⟨.statement, "", .yes, .no, "See 121 CMR 2.640.", [], (.fact "See 121 CMR 2.640."), .nonoperative, 87258⟩
]
def art6425 : Article := ⟨6425,"121 CMR 2.310",art6425p0⟩

-- 121 CMR 2.320 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6426p0 : Array Rule := #[
  -- The refugee is required to report to the Case Management Provider within five working days any changes in his or her circumstances that may affect the assistance unit's eligibility or grant amount.
  ⟨.duty, "The refugee", .yes, .no, "report to the Case Management Provider within five working days any changes in his or her circumstances that may affect the assistance unit's eligibility or grant amount", [⟨"within five working days",.le,5,1,"working day"⟩], (.fact "report to the Case Management Provider within five working days any changes in his or her circumstances that may affect the assistance unit's eligibility or grant amount"), .review, 87259⟩,
  -- The only exception to this timeframe is for a refugee who is receiving Refugee Cash Assistance or Refugee Medical Assistance while an application for SSI is pending.
  ⟨.statement, "", .yes, .no, "The only exception to this timeframe is for a refugee who is receiving Refugee Cash Assistance or Refugee Medical Assistance while an application for SSI is pending.", [], (.fact "The only exception to this timeframe is for a refugee who is receiving Refugee Cash Assistance or Refugee Medical Assistance while an application for SSI is pending."), .nonoperative, 87260⟩,
  -- In this case, the refugee must notify the Case Management Provider within one working day of receiving an SSI award letter from the Social Security Administration.
  ⟨.duty, "In this case, the refugee", .yes, .no, "notify the Case Management Provider within one working day of receiving an SSI award letter from the Social Security Administration", [⟨"within one working day",.le,1,1,"working day"⟩], (.both (.fact "notify the Case Management Provider") (.quantity "elapsed | within one working day of receiving an SSI award letter from the Social Security Administration" ⟨"within one working day",.le,1,1,"working day"⟩)), .review, 87261⟩
]
def art6426 : Article := ⟨6426,"121 CMR 2.320",art6426p0⟩

-- 121 CMR 2.330 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6427p0 : Array Rule := #[
  -- The refugee shall provide information in response to requests from the Case Management Provider or ORI for purposes of quality control or state or federal audits.
  ⟨.duty, "The refugee", .yes, .no, "provide information in response to requests from the Case Management Provider or ORI for purposes of quality control or state or federal audits", [], (.fact "provide information in response to requests from the Case Management Provider or ORI for purposes of quality control or state or federal audits"), .review, 87262⟩
]
def art6427 : Article := ⟨6427,"121 CMR 2.330",art6427p0⟩

-- 121 CMR 2.340 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6428p0 : Array Rule := #[
  -- (1) Case managers shall review case records to monitor continued eligibility and progress toward durable self-sufficiency.
  ⟨.duty, "Case managers", .yes, .no, "review case records to monitor continued eligibility and progress toward durable self-sufficiency", [], (.fact "review case records to monitor continued eligibility and progress toward durable self-sufficiency"), .review, 87263⟩,
  -- A refugee shall cooperate in this process as a condition of continued eligibility.
  ⟨.duty, "A refugee", .yes, .no, "cooperate in this process as a condition of continued eligibility", [], (.fact "cooperate in this process as a condition of continued eligibility"), .draft, 87264⟩,
  -- Case managers may schedule an appointment with a refugee as part of the review process when they are aware of changes or anticipated changes in family composition, income, employment, and other changes in circumstances that may affect eligibility, or an approaching or past critical point in the Family Self-sufficiency Plan.
  ⟨.permission, "Case managers", (.fact "when they are aware of changes or anticipated changes in family composition, income, employment, and other changes in circumstances that may affect eligibility, or an approaching or past critical point in the Family Self-sufficiency Plan"), .no, "schedule an appointment with a refugee as part of the review process", [], (.fact "schedule an appointment with a refugee as part of the review process"), .review, 87265⟩,
  -- (2) A refugee is responsible for keeping scheduled appointments.
  ⟨.statement, "", .yes, .no, "(2) A refugee is responsible for keeping scheduled appointments.", [], (.fact "(2) A refugee is responsible for keeping scheduled appointments."), .nonoperative, 87266⟩,
  -- A refugee who misses a scheduled meeting to determine eligibility may be ineligible unless he or she contacts the case manager by the day of the meeting to reschedule or, if unable to make such advance contact, the day after the circumstances ended that prevented the contact.
  ⟨.permission, "A refugee", (.fact "who misses a scheduled meeting to determine eligibility"), (.fact "unless he or she contacts the case manager by the day of the meeting to reschedule or, if unable to make such advance contact, the day after the circumstances ended that prevented the contact"), "be ineligible", [], (.fact "be ineligible"), .review, 87267⟩
]
def art6428 : Article := ⟨6428,"121 CMR 2.340",art6428p0⟩

-- 121 CMR 2.400 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6429p0 : Array Rule := #[
  -- (1) Eligibility Factors. In addition to the responsibilities described in 121 CMR 2.310 through 2.340, there are substantive eligibility requirements that a refugee must meet to be eligible for MRRP.
  ⟨.duty, "Eligibility Factors. In addition to the responsibilities described in 121 CMR 2.310 through 2.340, there are substantive eligibility requirements", (.fact "that a refugee"), .no, "meet to be eligible for MRRP", [], (.fact "meet to be eligible for MRRP"), .review, 87268⟩,
  -- The non-financial requirements are described in 121 CMR 2.410 through 2.440, and the financial factors and method of computing the Refugee Cash Assistance grant are described in 121 CMR 2.500 through 2.560.
  ⟨.statement, "", .yes, .no, "The non-financial requirements are described in 121 CMR 2.410 through 2.440, and the financial factors and method of computing the Refugee Cash Assistance grant are described in 121 CMR 2.500 through 2.560.", [], (.fact "The non-financial requirements are described in 121 CMR 2.410 through 2.440, and the financial factors and method of computing the Refugee Cash Assistance grant are described in 121 CMR 2.500 through 2.560."), .nonoperative, 87269⟩,
  -- The factors which disqualify a refugee from receiving different types of assistance under MRRP are described in 121 CMR 2.450 through 2.490.
  ⟨.statement, "", .yes, .no, "The factors which disqualify a refugee from receiving different types of assistance under MRRP are described in 121 CMR 2.450 through 2.490.", [], (.fact "The factors which disqualify a refugee from receiving different types of assistance under MRRP are described in 121 CMR 2.450 through 2.490."), .nonoperative, 87270⟩,
  -- (2) Verification. Acceptable verifications for different eligibility factors are described in 121 CMR 2.540, 2.620(5) and 2.625.
  ⟨.statement, "", .yes, .no, "(2) Verification. Acceptable verifications for different eligibility factors are described in 121 CMR 2.540, 2.620(5) and 2.625.", [], (.fact "(2) Verification. Acceptable verifications for different eligibility factors are described in 121 CMR 2.540, 2.620(5) and 2.625."), .nonoperative, 87271⟩,
  -- Whenever information that establishes an eligibility factor is available from the Reception and Placement process, that information shall be sufficient verification unless there is conflicting information, or unless the refugee disputes the accuracy of the information.
  ⟨.duty, "that information", (.fact "Whenever information that establishes an eligibility factor is available from the Reception and Placement process"), (.either (.fact "unless there is conflicting information,") (.fact "unless the refugee disputes the accuracy of the information")), "be sufficient verification", [], (.fact "be sufficient verification"), .review, 87272⟩
]
def art6429 : Article := ⟨6429,"121 CMR 2.400",art6429p0⟩

-- 121 CMR 2.410 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6430p0 : Array Rule := #[
  -- The refugee shall be a resident of Massachusetts.
  ⟨.construction, "The refugee", .yes, .no, "be a resident of Massachusetts", [], (.fact "be a resident of Massachusetts"), .review, 87273⟩,
  -- There is no duration requirement to establish residence.
  ⟨.statement, "", .yes, .no, "There is no duration requirement to establish residence.", [], (.fact "There is no duration requirement to establish residence."), .nonoperative, 87274⟩,
  -- Residence need only be verified when there is information available to the case manager that is contradictory, inconsistent or incomplete.
  ⟨.statement, "", .yes, .no, "Residence need only be verified when there is information available to the case manager that is contradictory, inconsistent or incomplete.", [], (.fact "Residence need only be verified when there is information available to the case manager that is contradictory, inconsistent or incomplete."), .nonoperative, 87275⟩,
  -- Residence can then be verified by any record or document, such as a rent receipt, driver's license, utility record, pay stub, employment record, or third-party affidavit.
  ⟨.statement, "", .yes, .no, "Residence can then be verified by any record or document, such as a rent receipt, driver's license, utility record, pay stub, employment record, or third-party affidavit.", [], (.fact "Residence can then be verified by any record or document, such as a rent receipt, driver's license, utility record, pay stub, employment record, or third-party affidavit."), .nonoperative, 87276⟩,
  -- Written documentation may be required for a change of address.
  ⟨.permission, "Written documentation", .yes, .no, "be required for a change of address", [], (.fact "be required for a change of address"), .review, 87277⟩
]
def art6430 : Article := ⟨6430,"121 CMR 2.410",art6430p0⟩

-- 121 CMR 2.420 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6431p0 : Array Rule := #[
  -- (1) Individuals with the following statuses may be eligible for services and benefits under the MA Refugee Resettlement Program.
  ⟨.permission, "Individuals with the following statuses", .yes, .no, "be eligible for services and benefits under the MA Refugee Resettlement Program", [], (.fact "be eligible for services and benefits under the MA Refugee Resettlement Program"), .review, 87278⟩,
  -- For purposes of the program, "refugee" is used to describe anyone who falls within the following statuses.
  ⟨.statement, "", .yes, .no, "For purposes of the program, \"refugee\" is used to describe anyone who falls within the following statuses.", [], (.fact "For purposes of the program, \"refugee\" is used to describe anyone who falls within the following statuses."), .nonoperative, 87279⟩,
  -- Also see 45 CFR § 400.43(a)(1) through (6):
  ⟨.statement, "", .yes, .no, "Also see 45 CFR § 400.43(a)(1) through (6):", [], (.fact "Also see 45 CFR § 400.43(a)(1) through (6):"), .nonoperative, 87280⟩,
  -- (a) Individuals paroled as refugees or asylees under § 212(d)(5) of the Immigration and Nationality Act (INA).
  ⟨.statement, "", .yes, .no, "(a) Individuals paroled as refugees or asylees under § 212(d)(5) of the Immigration and Nationality Act (INA).", [], (.fact "(a) Individuals paroled as refugees or asylees under § 212(d)(5) of the Immigration and Nationality Act (INA)."), .nonoperative, 87281⟩,
  -- (b) Refugees admitted under § 207 of the INA.
  ⟨.statement, "", .yes, .no, "(b) Refugees admitted under § 207 of the INA.", [], (.fact "(b) Refugees admitted under § 207 of the INA."), .nonoperative, 87282⟩,
  -- (c) Asylees whose status was granted under § 208 of the INA.
  ⟨.statement, "", .yes, .no, "(c) Asylees whose status was granted under § 208 of the INA.", [], (.fact "(c) Asylees whose status was granted under § 208 of the INA."), .nonoperative, 87283⟩,
  -- (d) Cuban and Haitian entrants, as defined below, in accordance with the requirements in 45 CFR § 401.2: 1.
  ⟨.statement, "", .yes, .no, "(d) Cuban and Haitian entrants, as defined below, in accordance with the requirements in 45 CFR § 401.2: 1.", [], (.fact "(d) Cuban and Haitian entrants, as defined below, in accordance with the requirements in 45 CFR § 401.2: 1."), .nonoperative, 87284⟩,
  -- Any individual granted parole status as a Cuban/Haitian Entrant (Status Pending) or granted any other special status subsequently established under the immigration laws for nationals of Cuba or Haiti, regardless of the status of the individual at the time assistance or services are provided.
  ⟨.statement, "", .yes, .no, "Any individual granted parole status as a Cuban/Haitian Entrant (Status Pending) or granted any other special status subsequently established under the immigration laws for nationals of Cuba or Haiti, regardless of the status of the individual at the time assistance or services are provided.", [], (.fact "Any individual granted parole status as a Cuban/Haitian Entrant (Status Pending) or granted any other special status subsequently established under the immigration laws for nationals of Cuba or Haiti, regardless of the status of the individual at the time assistance or services are provided."), .nonoperative, 87285⟩,
  -- 2. A national of Cuba or Haiti who was paroled into the U.S. and has not acquired any other status under the INA and with respect to whom a final, non-appealable, and legally enforceable order of removal, deportation or exclusion has not been entered.
  ⟨.statement, "", .yes, .no, "2. A national of Cuba or Haiti who was paroled into the U.S. and has not acquired any other status under the INA and with respect to whom a final, non-appealable, and legally enforceable order of removal, deportation or exclusion has not been entered.", [], (.fact "2. A national of Cuba or Haiti who was paroled into the U.S. and has not acquired any other status under the INA and with respect to whom a final, non-appealable, and legally enforceable order of removal, deportation or exclusion has not been entered."), .nonoperative, 87286⟩,
  -- 3. A national of Cuba or Haiti who is the subject of removal, deportation or exclusion proceedings under the INA and with respect to whom a final, non-appealable, and legally enforceable order of removal, deportation or exclusion has not been entered.
  ⟨.statement, "", .yes, .no, "3. A national of Cuba or Haiti who is the subject of removal, deportation or exclusion proceedings under the INA and with respect to whom a final, non-appealable, and legally enforceable order of removal, deportation or exclusion has not been entered.", [], (.fact "3. A national of Cuba or Haiti who is the subject of removal, deportation or exclusion proceedings under the INA and with respect to whom a final, non-appealable, and legally enforceable order of removal, deportation or exclusion has not been entered."), .nonoperative, 87287⟩,
  -- 4. A national of Cuba or Haiti who has an application for asylum pending with USCIS or the Executive Office of Immigration Review, U.S.
  ⟨.statement, "", .yes, .no, "4. A national of Cuba or Haiti who has an application for asylum pending with USCIS or the Executive Office of Immigration Review, U.S.", [], (.fact "4. A national of Cuba or Haiti who has an application for asylum pending with USCIS or the Executive Office of Immigration Review, U.S."), .nonoperative, 87288⟩,
  -- Department of Justice, and with respect to whom a final, non-appealable, and legally enforceable order of removal, deportation or exclusion has not been entered.
  ⟨.statement, "", .yes, .no, "Department of Justice, and with respect to whom a final, non-appealable, and legally enforceable order of removal, deportation or exclusion has not been entered.", [], (.fact "Department of Justice, and with respect to whom a final, non-appealable, and legally enforceable order of removal, deportation or exclusion has not been entered."), .nonoperative, 87289⟩,
  -- (e) Lawful permanent residents provided the individuals previously held one of the statuses identified 121 CMR 2.420(4)(a) through (d).
  ⟨.statement, "", .yes, .no, "(e) Lawful permanent residents provided the individuals previously held one of the statuses identified 121 CMR 2.420(4)(a) through (d).", [], (.fact "(e) Lawful permanent residents provided the individuals previously held one of the statuses identified 121 CMR 2.420(4)(a) through (d)."), .nonoperative, 87290⟩,
  -- (f) Certain Amerasians from Vietnam who are admitted to the United States as immigrants pursuant to § 584 of the Foreign Operations, Export Financing, and Related Programs Appropriations Act, 1988 (as contained in § 101(e) of Public Law 100-202), as amended (8 U.S.C. § 1101 note).
  ⟨.statement, "", .yes, .no, "(f) Certain Amerasians from Vietnam who are admitted to the United States as immigrants pursuant to § 584 of the Foreign Operations, Export Financing, and Related Programs Appropriations Act, 1988 (as contained in § 101(e) of Public Law 100-202), as amended (8 U.S.C. § 1101 note).", [], (.fact "(f) Certain Amerasians from Vietnam who are admitted to the United States as immigrants pursuant to § 584 of the Foreign Operations, Export Financing, and Related Programs Appropriations Act, 1988 (as contained in § 101(e) of Public Law 100-202), as amended (8 U.S.C. § 1101 note)."), .nonoperative, 87291⟩,
  -- (g) Iraqi and Afghan Special Immigrants per section 1244(g) of Div.
  ⟨.statement, "", .yes, .no, "(g) Iraqi and Afghan Special Immigrants per section 1244(g) of Div.", [], (.fact "(g) Iraqi and Afghan Special Immigrants per section 1244(g) of Div."), .nonoperative, 87292⟩,
  -- A of Pub. L. 110-181, as amended (8 U.S.C. § 1157 note) and section 602(b) (8) of Div.
  ⟨.statement, "", .yes, .no, "A of Pub. L. 110-181, as amended (8 U.S.C. § 1157 note) and section 602(b) (8) of Div.", [], (.fact "A of Pub. L. 110-181, as amended (8 U.S.C. § 1157 note) and section 602(b) (8) of Div."), .nonoperative, 87293⟩,
  -- F of Pub. L. 118-8, as amended (8 U.S.C. § 1101 note).
  ⟨.statement, "", .yes, .no, "F of Pub. L. 118-8, as amended (8 U.S.C. § 1101 note).", [], (.fact "F of Pub. L. 118-8, as amended (8 U.S.C. § 1101 note)."), .nonoperative, 87294⟩,
  -- (h) Victims of a severe form of trafficking in persons per the Victims of Trafficking and Violence Protection Act of 2000, Pub.
  ⟨.statement, "", .yes, .no, "(h) Victims of a severe form of trafficking in persons per the Victims of Trafficking and Violence Protection Act of 2000, Pub.", [], (.fact "(h) Victims of a severe form of trafficking in persons per the Victims of Trafficking and Violence Protection Act of 2000, Pub."), .nonoperative, 87295⟩,
  -- L. No. 106-386, as amended, 22 U.S.C. § 7105(b) (1)
  ⟨.statement, "", .yes, .no, "L. No. 106-386, as amended, 22 U.S.C. § 7105(b) (1)", [], (.fact "L. No. 106-386, as amended, 22 U.S.C. § 7105(b) (1)"), .nonoperative, 87296⟩,
  -- (A) and (C). (2) Individuals must submit valid documentation of refugee, asylee, Cuban and Haitian Entrant, Iraqi and Afghan Special Immigrant Visa (SIV) holder, or Amerasian status from U.S.
  ⟨.duty, "and (C). (2) Individuals", .yes, .no, "submit valid documentation of refugee, asylee, Cuban and Haitian Entrant, Iraqi and Afghan Special Immigrant Visa (SIV) holder, or Amerasian status from U.S", [], (.fact "submit valid documentation of refugee, asylee, Cuban and Haitian Entrant, Iraqi and Afghan Special Immigrant Visa (SIV) holder, or Amerasian status from U.S"), .review, 87297⟩,
  -- Citizenship and Immigration Services (USCIS);
  ⟨.statement, "", .yes, .no, "Citizenship and Immigration Services (USCIS);", [], (.fact "Citizenship and Immigration Services (USCIS);"), .nonoperative, 87298⟩,
  -- or of Victim of human trafficking status from the federal Administration for Children and Families or from USCIS.
  ⟨.statement, "", .yes, .no, "or of Victim of human trafficking status from the federal Administration for Children and Families or from USCIS.", [], (.fact "or of Victim of human trafficking status from the federal Administration for Children and Families or from USCIS."), .nonoperative, 87299⟩,
  -- If the refugee does not have USCIS documentation, biographical data received from the U.S.
  ⟨.statement, "", .yes, .no, "If the refugee does not have USCIS documentation, biographical data received from the U.S.", [], (.fact "If the refugee does not have USCIS documentation, biographical data received from the U.S."), .nonoperative, 87300⟩,
  -- Department of State can serve as temporary replacement verification.
  ⟨.statement, "", .yes, .no, "Department of State can serve as temporary replacement verification.", [], (.fact "Department of State can serve as temporary replacement verification."), .nonoperative, 87301⟩
]
def art6431p1 : Array Rule := #[
  -- (3) A child(ren) of a refugee(s) who is not a refugee(s) him or herself, including a U.
  ⟨.statement, "", .yes, .no, "(3) A child(ren) of a refugee(s) who is not a refugee(s) him or herself, including a U.", [], (.fact "(3) A child(ren) of a refugee(s) who is not a refugee(s) him or herself, including a U."), .nonoperative, 87302⟩,
  -- S. citizen, may be eligible as long as he or she is living with a parent(s) who is a refugee(s) and not living with a parent who is not a refugee.
  ⟨.permission, "S. citizen", .yes, .no, "be eligible as long as he or she is living with a parent(s) who is a refugee(s) and not living with a parent who is not a refugee", [], (.fact "be eligible as long as he or she is living with a parent(s) who is a refugee(s) and not living with a parent who is not a refugee"), .review, 87303⟩,
  -- A birth record, or third-party affidavit if a birth record is not available, shall verify relationship.
  ⟨.duty, "A birth record, or third-party affidavit", (.fact "if a birth record is not available"), .no, "verify relationship", [], (.fact "verify relationship"), .review, 87304⟩
]
def art6431 : Article := ⟨6431,"121 CMR 2.420",(art6431p0 ++ art6431p1)⟩

-- 121 CMR 2.425 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6432p0 : Array Rule := #[
  -- The Date of Entry of populations eligible for benefits and services under the Massachusetts Refugee Resettlement Program is the date of arrival to the U.S. in a qualifying status;
  ⟨.statement, "", .yes, .no, "The Date of Entry of populations eligible for benefits and services under the Massachusetts Refugee Resettlement Program is the date of arrival to the U.S. in a qualifying status;", [], (.fact "The Date of Entry of populations eligible for benefits and services under the Massachusetts Refugee Resettlement Program is the date of arrival to the U.S. in a qualifying status;"), .nonoperative, 87305⟩,
  -- or for persons applying for status from within the U.S., the date of grant of qualifying status, as set forth in 121 CMR 2.425(1) through (14):
  ⟨.statement, "", .yes, .no, "or for persons applying for status from within the U.S., the date of grant of qualifying status, as set forth in 121 CMR 2.425(1) through (14):", [], (.fact "or for persons applying for status from within the U.S., the date of grant of qualifying status, as set forth in 121 CMR 2.425(1) through (14):"), .nonoperative, 87306⟩,
  -- (1) Refugee Principal Applicant: date of arrival to the U.S. in refugee status.
  ⟨.statement, "", .yes, .no, "(1) Refugee Principal Applicant: date of arrival to the U.S. in refugee status.", [], (.fact "(1) Refugee Principal Applicant: date of arrival to the U.S. in refugee status."), .nonoperative, 87307⟩,
  -- (2) Refugee Derivative: date of arrival to the U.S. in derivative refugee status.
  ⟨.statement, "", .yes, .no, "(2) Refugee Derivative: date of arrival to the U.S. in derivative refugee status.", [], (.fact "(2) Refugee Derivative: date of arrival to the U.S. in derivative refugee status."), .nonoperative, 87308⟩,
  -- (3) Asylee Principal Applicant: date of grant of asylee status.
  ⟨.statement, "", .yes, .no, "(3) Asylee Principal Applicant: date of grant of asylee status.", [], (.fact "(3) Asylee Principal Applicant: date of grant of asylee status."), .nonoperative, 87309⟩,
  -- (4) Asylee Derivative Consular Processed (Overseas): date of arrival to the U.S. in derivative asylee status.
  ⟨.statement, "", .yes, .no, "(4) Asylee Derivative Consular Processed (Overseas): date of arrival to the U.S. in derivative asylee status.", [], (.fact "(4) Asylee Derivative Consular Processed (Overseas): date of arrival to the U.S. in derivative asylee status."), .nonoperative, 87310⟩,
  -- (5) Asylee Derivative Domestic Processed (within the U.S.): date of grant of derivative asylee status.
  ⟨.statement, "", .yes, .no, "(5) Asylee Derivative Domestic Processed (within the U.S.): date of grant of derivative asylee status.", [], (.fact "(5) Asylee Derivative Domestic Processed (within the U.S.): date of grant of derivative asylee status."), .nonoperative, 87311⟩,
  -- (6) Cuban/Haitian Entrant: date individual becomes a Cuban/Haitian Entrant.
  ⟨.statement, "", .yes, .no, "(6) Cuban/Haitian Entrant: date individual becomes a Cuban/Haitian Entrant.", [], (.fact "(6) Cuban/Haitian Entrant: date individual becomes a Cuban/Haitian Entrant."), .nonoperative, 87312⟩,
  -- See 121 CMR 2.420(4). (7) Iraqi or Afghan Special Immigrant (SIV) Consular Processed: date of arrival to the U.S. in SIV status.
  ⟨.statement, "", .yes, .no, "See 121 CMR 2.420(4). (7) Iraqi or Afghan Special Immigrant (SIV) Consular Processed: date of arrival to the U.S. in SIV status.", [], (.fact "See 121 CMR 2.420(4). (7) Iraqi or Afghan Special Immigrant (SIV) Consular Processed: date of arrival to the U.S. in SIV status."), .nonoperative, 87313⟩,
  -- (8) Iraqi or Afghan Special Immigrant (SIV) Domestic Processed: date of grant of SIV status.
  ⟨.statement, "", .yes, .no, "(8) Iraqi or Afghan Special Immigrant (SIV) Domestic Processed: date of grant of SIV status.", [], (.fact "(8) Iraqi or Afghan Special Immigrant (SIV) Domestic Processed: date of grant of SIV status."), .nonoperative, 87314⟩,
  -- (9) Iraqi or Afghan Special Immigrant (SIV) Derivative Consular Processed: date of arrival to the U.S. in derivative SIV status.
  ⟨.statement, "", .yes, .no, "(9) Iraqi or Afghan Special Immigrant (SIV) Derivative Consular Processed: date of arrival to the U.S. in derivative SIV status.", [], (.fact "(9) Iraqi or Afghan Special Immigrant (SIV) Derivative Consular Processed: date of arrival to the U.S. in derivative SIV status."), .nonoperative, 87315⟩,
  -- (10) Iraqi or Afghan Special Immigrant (SIV) Derivative Domestic Processed: date of grant of derivative SIV status.
  ⟨.statement, "", .yes, .no, "(10) Iraqi or Afghan Special Immigrant (SIV) Derivative Domestic Processed: date of grant of derivative SIV status.", [], (.fact "(10) Iraqi or Afghan Special Immigrant (SIV) Derivative Domestic Processed: date of grant of derivative SIV status."), .nonoperative, 87316⟩,
  -- (11) Adult Victims of Trafficking (VOT): date of Certification Letter issued by the federal Administration for Children and Families.
  ⟨.statement, "", .yes, .no, "(11) Adult Victims of Trafficking (VOT): date of Certification Letter issued by the federal Administration for Children and Families.", [], (.fact "(11) Adult Victims of Trafficking (VOT): date of Certification Letter issued by the federal Administration for Children and Families."), .nonoperative, 87317⟩,
  -- (12) Child of Adult Victim of Trafficking: date of ACF Eligibility Letter.
  ⟨.statement, "", .yes, .no, "(12) Child of Adult Victim of Trafficking: date of ACF Eligibility Letter.", [], (.fact "(12) Child of Adult Victim of Trafficking: date of ACF Eligibility Letter."), .nonoperative, 87318⟩,
  -- (13) Derivatives of Victims of Trafficking with T status Consular Processed: date of admission to the U.S. in derivative T status.
  ⟨.statement, "", .yes, .no, "(13) Derivatives of Victims of Trafficking with T status Consular Processed: date of admission to the U.S. in derivative T status.", [], (.fact "(13) Derivatives of Victims of Trafficking with T status Consular Processed: date of admission to the U.S. in derivative T status."), .nonoperative, 87319⟩,
  -- (14) Derivatives of Victims of Trafficking with T status Domestic Processed: date of grant of derivative T status.
  ⟨.statement, "", .yes, .no, "(14) Derivatives of Victims of Trafficking with T status Domestic Processed: date of grant of derivative T status.", [], (.fact "(14) Derivatives of Victims of Trafficking with T status Domestic Processed: date of grant of derivative T status."), .nonoperative, 87320⟩,
  -- The assistance unit may contain individuals who have different dates of entry.
  ⟨.permission, "The assistance unit", .yes, .no, "contain individuals who have different dates of entry", [], (.fact "contain individuals who have different dates of entry"), .draft, 87321⟩,
  -- Disputes regarding dates of entry are resolved through review of documentation issued by the U.S.
  ⟨.statement, "", .yes, .no, "Disputes regarding dates of entry are resolved through review of documentation issued by the U.S.", [], (.fact "Disputes regarding dates of entry are resolved through review of documentation issued by the U.S."), .nonoperative, 87322⟩,
  -- Citizenship and Immigration Services, or from the Immigration Courts of the Executive Office of Immigration Review, U.S.
  ⟨.statement, "", .yes, .no, "Citizenship and Immigration Services, or from the Immigration Courts of the Executive Office of Immigration Review, U.S.", [], (.fact "Citizenship and Immigration Services, or from the Immigration Courts of the Executive Office of Immigration Review, U.S."), .nonoperative, 87323⟩,
  -- Department of Justice, rather than by fair hearing.
  ⟨.statement, "", .yes, .no, "Department of Justice, rather than by fair hearing.", [], (.fact "Department of Justice, rather than by fair hearing."), .nonoperative, 87324⟩
]
def art6432 : Article := ⟨6432,"121 CMR 2.425",art6432p0⟩

-- 121 CMR 2.430 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6433p0 : Array Rule := #[
  -- (1) Federal directives, the Massachusetts Wilson/Fish Cooperative Agreement and federal funds limit time eligibility for MRRP to specified periods starting with the refugee's Date of Entry.
  ⟨.statement, "", .yes, .no, "(1) Federal directives, the Massachusetts Wilson/Fish Cooperative Agreement and federal funds limit time eligibility for MRRP to specified periods starting with the refugee's Date of Entry.", [], (.fact "(1) Federal directives, the Massachusetts Wilson/Fish Cooperative Agreement and federal funds limit time eligibility for MRRP to specified periods starting with the refugee's Date of Entry."), .nonoperative, 87325⟩,
  -- The time limits may be changed without publication of changes in 121 CMR 2.000, but refugees whose eligibility for Refugee Cash Assistance or Refugee Medical Assistance is adversely affected will receive timely notice of the change.
  ⟨.permission, "The time limits", .yes, .no, "be changed without publication of changes in 121 CMR 2.000, but refugees whose eligibility for Refugee Cash Assistance or Refugee Medical Assistance is adversely affected will receive timely notice of the change", [], (.fact "be changed without publication of changes in 121 CMR 2.000, but refugees whose eligibility for Refugee Cash Assistance or Refugee Medical Assistance is adversely affected will receive timely notice of the change"), .review, 87326⟩,
  -- (2) As of August 1, 2016, time eligibility for Refugee Cash Assistance and Refugee Medical Assistance begins on the Date of Entry, and expires at the end of the refugee’s eighth month in the U.S.
  ⟨.statement, "", .yes, .no, "(2) As of August 1, 2016, time eligibility for Refugee Cash Assistance and Refugee Medical Assistance begins on the Date of Entry, and expires at the end of the refugee’s eighth month in the U.S.", [], (.fact "(2) As of August 1, 2016, time eligibility for Refugee Cash Assistance and Refugee Medical Assistance begins on the Date of Entry, and expires at the end of the refugee’s eighth month in the U.S."), .nonoperative, 87327⟩,
  -- See 121 CMR 2.420 and 2.425. (3) Refugee Employment Services.
  ⟨.statement, "", .yes, .no, "See 121 CMR 2.420 and 2.425. (3) Refugee Employment Services.", [], (.fact "See 121 CMR 2.420 and 2.425. (3) Refugee Employment Services."), .nonoperative, 87328⟩,
  -- A refugee may be eligible for employment services beyond the eligibility time limit for Refugee Cash Assistance and Refugee Medical Assistance, for up to the first 60 months from his or her Date of Entry, as long as such services are part of his or her Family Self-sufficiency Plan.
  ⟨.permission, "A refugee", .yes, .no, "be eligible for employment services beyond the eligibility time limit for Refugee Cash Assistance and Refugee Medical Assistance, for up to the first 60 months from his or her Date of Entry, as long as such services are part of his or her Family Self-sufficiency Plan", [], (.fact "be eligible for employment services beyond the eligibility time limit for Refugee Cash Assistance and Refugee Medical Assistance, for up to the first 60 months from his or her Date of Entry, as long as such services are part of his or her Family Self-sufficiency Plan"), .review, 87329⟩,
  -- (4) Refugee Case Management Services.
  ⟨.statement, "", .yes, .no, "(4) Refugee Case Management Services.", [], (.fact "(4) Refugee Case Management Services."), .nonoperative, 87330⟩,
  -- A refugee may be eligible for case management services beyond the eligibility time limit for Refugee Cash Assistance and Refugee Medical Assistance, for up to the first 60 months from his or her Date of Entry.
  ⟨.permission, "A refugee", .yes, .no, "be eligible for case management services beyond the eligibility time limit for Refugee Cash Assistance and Refugee Medical Assistance, for up to the first 60 months from his or her Date of Entry", [], (.fact "be eligible for case management services beyond the eligibility time limit for Refugee Cash Assistance and Refugee Medical Assistance, for up to the first 60 months from his or her Date of Entry"), .review, 87331⟩,
  -- (5) The period for which a refugee may be provided benefits and services under the MRRP (refereed to as the benefit access period) begins with the date of application.
  ⟨.permission, "The period for", (.fact "which a refugee"), .no, "be provided benefits and services under the MRRP (refereed to as the benefit access period) begins with the date of application", [], (.fact "be provided benefits and services under the MRRP (refereed to as the benefit access period) begins with the date of application"), .review, 87332⟩,
  -- See 121 CMR 2.615(2)(a).
  ⟨.statement, "", .yes, .no, "See 121 CMR 2.615(2)(a).", [], (.fact "See 121 CMR 2.615(2)(a)."), .nonoperative, 87333⟩
]
def art6433 : Article := ⟨6433,"121 CMR 2.430",art6433p0⟩

-- 121 CMR 2.440 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6434p0 : Array Rule := #[
  -- (1) A refugee who is determined to be employable, is required to participate in refugee employment services, unless exempt from participation.
  ⟨.duty, "A refugee", (.fact "who is determined to be employable"), (.fact "unless exempt from participation"), "participate in refugee employment services", [], (.fact "participate in refugee employment services"), .review, 87334⟩,
  -- See 121 CMR 2.720 and 121 CMR 2.725.
  ⟨.statement, "", .yes, .no, "See 121 CMR 2.720 and 121 CMR 2.725.", [], (.fact "See 121 CMR 2.720 and 121 CMR 2.725."), .nonoperative, 87335⟩,
  -- (2) A participant cannot have refused an appropriate offer of employment nor have voluntarily terminated such employment unless exempted from participation in employment services, or, unless he or she had good cause for such action.
  ⟨.ban, "A participant", .yes, (.fact "unless exempted from participation in employment services, or, unless he or she had good cause for such action"), "have refused an appropriate offer of employment nor have voluntarily terminated such employment", [], (.fact "have refused an appropriate offer of employment nor have voluntarily terminated such employment"), .review, 87336⟩,
  -- See 121 CMR 2.730 (3) The requirement to participate in employment services does not apply to Refugee Medical Assistance eligibility.
  ⟨.exceptionRule, "See 121 CMR 2.730 (3) The requirement to participate in employment services", .yes, .no, "Refugee Medical Assistance eligibility", [], (.fact "Refugee Medical Assistance eligibility"), .review, 87337⟩
]
def art6434 : Article := ⟨6434,"121 CMR 2.440",art6434p0⟩

-- 121 CMR 2.450 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6435p0 : Array Rule := #[
  -- (1) SSI Eligibility. A refugee who the Social Security Administration determines is eligible for SSI, is not eligible for Refugee Cash Assistance, or Refugee Medical Assistance.
  ⟨.right, "SSI Eligibility. A refugee", (.fact "who the Social Security Administration determines"), .no, "for SSI, is not eligible for Refugee Cash Assistance, or Refugee Medical Assistance", [], (.fact "for SSI, is not eligible for Refugee Cash Assistance, or Refugee Medical Assistance"), .review, 87338⟩,
  -- (2) Application for SSI. If a refugee appears to be eligible for SSI because of age or because he or she is unable to work due to a permanent mental or physical disability, the refugee must apply for SSI.
  ⟨.construction, "Application for SSI. the refugee", (.fact "If a refugee appears to be eligible for SSI because of age or because he or she is unable to work due to a permanent mental or physical disability"), .no, "apply for SSI", [], (.fact "apply for SSI"), .review, 87339⟩,
  -- Refugee Cash Assistance and/or Refugee Medical Assistance shall be provided to an otherwise SSI eligible refugee while an application for SSI is pending, effective the date of the MRRP application, provided the refugee submits documentation from the Social Security Administration that he or she has applied for SSI.
  ⟨.duty, "Refugee Cash Assistance and/or Refugee Medical Assistance", .yes, .no, "be provided to an otherwise SSI eligible refugee while an application for SSI is pending, effective the date of the MRRP application, provided the refugee submits documentation from the Social Security Administration that he or she has applied for SSI", [], (.fact "be provided to an otherwise SSI eligible refugee while an application for SSI is pending, effective the date of the MRRP application, provided the refugee submits documentation from the Social Security Administration that he or she has applied for SSI"), .review, 87340⟩,
  -- (3) Termination of Refugee Cash Assistance and Refugee Medical Assistance.
  ⟨.statement, "", .yes, .no, "(3) Termination of Refugee Cash Assistance and Refugee Medical Assistance.", [], (.fact "(3) Termination of Refugee Cash Assistance and Refugee Medical Assistance."), .nonoperative, 87341⟩,
  -- A refugee who is receiving Refugee Cash Assistance or Refugee Medical Assistance while an application for SSI is pending shall notify the Case Management Provider within one working day of receiving an SSI award letter from the Social Security Administration.
  ⟨.duty, "A refugee", (.fact "who is receiving Refugee Cash Assistance or Refugee Medical Assistance while an application for SSI is pending"), .no, "notify the Case Management Provider within one working day of receiving an SSI award letter from the Social Security Administration", [⟨"within one working day",.le,1,1,"working day"⟩], (.both (.fact "notify the Case Management Provider") (.quantity "elapsed | within one working day of receiving an SSI award letter from the Social Security Administration" ⟨"within one working day",.le,1,1,"working day"⟩)), .review, 87342⟩,
  -- Any Refugee Cash Assistance payment made as the result of delay in notification of the case manager shall be an overpayment.
  ⟨.construction, "Any Refugee Cash Assistance payment made as the result of delay in notification of the case manager", .yes, .no, "be an overpayment", [], (.fact "be an overpayment"), .review, 87343⟩,
  -- Adequate notice given to the refugee, or mailed so as to arrive, on or before the date the next Refugee Cash Assistance check was due, shall be sufficient notice to terminate Refugee Cash Assistance when the reason for termination is SSI eligibility.
  ⟨.duty, "Adequate notice given to the refugee, or mailed so as to arrive, on or before the date the next Refugee Cash Assistance check was due", (.fact "when the reason for termination is SSI eligibility"), .no, "be sufficient notice to terminate Refugee Cash Assistance", [], (.fact "be sufficient notice to terminate Refugee Cash Assistance"), .review, 87344⟩,
  -- (4) Employment Services. A refugee who is not eligible for Refugee Cash Assistance because of eligibility for SSI may still be eligible for employment services.
  ⟨.permission, "Employment Services. A refugee", (.fact "who is not eligible for Refugee Cash Assistance because of eligibility for SSI"), .no, "still be eligible for employment services", [], (.fact "still be eligible for employment services"), .review, 87345⟩
]
def art6435 : Article := ⟨6435,"121 CMR 2.450",art6435p0⟩

-- 121 CMR 2.460 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6436p0 : Array Rule := #[
  -- (1) Eligibility. A refugee who the Massachusetts Department of Transitional Assistance (DTA) determines is eligible for TAFDC, is not eligible for Refugee Cash Assistance or Refugee Medical Assistance.
  ⟨.right, "Eligibility. A refugee", (.fact "who the Massachusetts Department of Transitional Assistance (DTA) determines"), .no, "for TAFDC, is not eligible for Refugee Cash Assistance or Refugee Medical Assistance", [], (.fact "for TAFDC, is not eligible for Refugee Cash Assistance or Refugee Medical Assistance"), .review, 87346⟩,
  -- (2) Applicants. If a refugee appears to be eligible for TAFDC at the time of application for the MRRP, the Case Management Provider must refer the refugee to the Department of Transitional Assistance (DTA) to apply for TAFDC as soon as possible after date of entry.
  ⟨.duty, "Applicants. the Case Management Provider", (.fact "If a refugee appears to be eligible for TAFDC at the time of application for the MRRP"), .no, "refer the refugee to the Department of Transitional Assistance (DTA) to apply for TAFDC as soon as possible after date of entry", [], (.fact "refer the refugee to the Department of Transitional Assistance (DTA) to apply for TAFDC as soon as possible after date of entry"), .review, 87347⟩,
  -- Only upon DTA denial of TAFDC eligibility can the Case Management Provider determine whether a client is eligible for Refugee Cash Assistance.
  ⟨.statement, "", .yes, .no, "Only upon DTA denial of TAFDC eligibility can the Case Management Provider determine whether a client is eligible for Refugee Cash Assistance.", [], (.fact "Only upon DTA denial of TAFDC eligibility can the Case Management Provider determine whether a client is eligible for Refugee Cash Assistance."), .nonoperative, 87348⟩,
  -- The denial must be verified by a copy of the notice from the DTA or other written or oral communication from the Department to the case manager.
  ⟨.duty, "The denial", .yes, .no, "be verified by a copy of the notice from the DTA or other written or oral communication from the Department to the case manager", [], (.fact "be verified by a copy of the notice from the DTA or other written or oral communication from the Department to the case manager"), .review, 87349⟩,
  -- Oral communication, including the reason for denial, shall be noted in the case record.
  ⟨.duty, "Oral communication, including the reason for denial", .yes, .no, "be noted in the case record", [], (.fact "be noted in the case record"), .review, 87350⟩,
  -- If TAFDC is denied, Refugee Cash Assistance, subject to the time limitations of the program, shall be retroactive to the date of the MRRP application.
  ⟨.duty, "Refugee Cash Assistance", (.both (.fact "If TAFDC is denied") (.fact "subject to the time limitations of the program")), .no, "be retroactive to the date of the MRRP application", [], (.fact "be retroactive to the date of the MRRP application"), .review, 87351⟩,
  -- (3) Open Refugee Cash Assistance Cases.
  ⟨.statement, "", .yes, .no, "(3) Open Refugee Cash Assistance Cases.", [], (.fact "(3) Open Refugee Cash Assistance Cases."), .nonoperative, 87352⟩,
  -- If a refugee who is receiving Refugee Cash Assistance appears to have become eligible for TAFDC because of changed circumstances, for example birth of a child or pregnancy, he or she must apply for TAFDC immediately.
  ⟨.construction, "for example birth of a child or pregnancy, he or she", (.fact "If a refugee who is receiving Refugee Cash Assistance appears to have become eligible for TAFDC because of changed circumstances"), .no, "apply for TAFDC immediately", [], (.fact "apply for TAFDC immediately"), .review, 87353⟩,
  -- Refugee Cash Assistance will be authorized for up to 30 days from the date the case manager refers the refugee to the Department of Transitional Assistance for application, unless TAFDC is denied.
  ⟨.procedure, "Refugee Cash Assistance", .yes, (.fact "unless TAFDC is denied"), "be authorized for up to 30 days from the date the case manager refers the refugee to the Department of Transitional Assistance for application", [], (.fact "be authorized for up to 30 days from the date the case manager refers the refugee to the Department of Transitional Assistance for application"), .review, 87354⟩,
  -- The denial shall be verified by a copy of the notice from the Department of Transitional Assistance or other written or oral communication from the Department to the case manager.
  ⟨.duty, "The denial", .yes, .no, "be verified by a copy of the notice from the Department of Transitional Assistance or other written or oral communication from the Department to the case manager", [], (.fact "be verified by a copy of the notice from the Department of Transitional Assistance or other written or oral communication from the Department to the case manager"), .review, 87355⟩,
  -- Oral communication, including the reason for denial, shall be noted in the case record.
  ⟨.duty, "Oral communication, including the reason for denial", .yes, .no, "be noted in the case record", [], (.fact "be noted in the case record"), .review, 87356⟩,
  -- (4) Delay in TAFDC Application. The Case Management Provider shall inquire at the local Department of Transitional Assistance office if a refugee has not received a written notice of approval or denial for TAFDC within 30 days of the date of application.
  ⟨.duty, "Delay in TAFDC Application. The Case Management Provider", (.fact "if a refugee has not received a written notice of approval or denial for TAFDC within 30 days of the date of application"), .no, "inquire at the local Department of Transitional Assistance office", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "inquire at the local Department of Transitional Assistance office"), .review, 87357⟩,
  -- In the case of an open Refugee Cash Assistance case, if no decision has been made because of missing verification, Refugee Cash Assistance shall be continued until the TAFDC application is acted upon.
  ⟨.duty, "Refugee Cash Assistance", (.both (.fact "In the case of an open Refugee Cash Assistance case") (.both (.fact "if no decision has been made because of missing verification") (.fact "upon"))), .no, "be continued until the TAFDC application is acted", [], (.fact "be continued until the TAFDC application is acted"), .review, 87358⟩,
  -- The Case Management Provider shall assist in securing verifications.
  ⟨.duty, "The Case Management Provider", .yes, .no, "assist in securing verifications", [], (.fact "assist in securing verifications"), .draft, 87359⟩,
  -- (5) Termination of Refugee Cash Assistance.
  ⟨.statement, "", .yes, .no, "(5) Termination of Refugee Cash Assistance.", [], (.fact "(5) Termination of Refugee Cash Assistance."), .nonoperative, 87360⟩,
  -- When a refugee who is receiving Refugee Cash Assistance is approved for TAFDC, adequate notice given to the refugee, or mailed so as to arrive, on or before the next scheduled Refugee Cash Assistance payment, shall be sufficient notice to terminate Refugee Cash Assistance.
  ⟨.duty, "adequate notice given to the refugee, or mailed so as to arrive, on or before the next scheduled Refugee Cash Assistance payment", (.fact "When a refugee who is receiving Refugee Cash Assistance is approved for TAFDC"), .no, "be sufficient notice to terminate Refugee Cash Assistance", [], (.fact "be sufficient notice to terminate Refugee Cash Assistance"), .review, 87361⟩,
  -- (6) Employment Services. A refugee who is not eligible for Refugee Cash Assistance because of eligibility for TAFDC is eligible for employment services.
  ⟨.exclusion, "Employment Services. A refugee", (.fact "who"), .no, "for Refugee Cash Assistance because of eligibility for TAFDC is eligible for employment services", [], (.fact "for Refugee Cash Assistance because of eligibility for TAFDC is eligible for employment services"), .review, 87362⟩
]
def art6436 : Article := ⟨6436,"121 CMR 2.460",art6436p0⟩

-- 121 CMR 2.470 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6437p0 : Array Rule := #[
  -- A refugee who is eligible for MassHealth is not eligible for Refugee Medical Assistance.
  ⟨.right, "A refugee", (.fact "who"), .no, "for MassHealth is not eligible for Refugee Medical Assistance", [], (.fact "for MassHealth is not eligible for Refugee Medical Assistance"), .review, 87363⟩
]
def art6437 : Article := ⟨6437,"121 CMR 2.470",art6437p0⟩

-- 121 CMR 2.480 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6438p0 : Array Rule := #[
  -- (1) A refugee who is receiving Refugee Cash Assistance cannot be a full-time student in an institution of higher education unless enrolled in a program that is an English-language or other training program, less than 12 months in duration, designed to prepare and place the participant in employment and consistent with the Family Self-sufficiency Plan.
  ⟨.construction, "A refugee", (.fact "who is receiving Refugee Cash Assistance"), (.fact "unless enrolled in a program that is an English-language or other training program, less than 12 months in duration, designed to prepare and place the participant in employment and consistent with the Family Self-sufficiency Plan"), "be a full-time student in an institution of higher education", [⟨"less than 12 months",.lt,12,1,"month"⟩], (.fact "be a full-time student in an institution of higher education"), .review, 87364⟩,
  -- Such a program cannot interfere with early employment goals of the participant.
  ⟨.ban, "Such a program", .yes, .no, "interfere with early employment goals of the participant", [], (.fact "interfere with early employment goals of the participant"), .draft, 87365⟩,
  -- The case manager must verify that these conditions are being met
  ⟨.duty, "The case manager", .yes, .no, "verify that these conditions are being met", [], (.fact "verify that these conditions are being met"), .draft, 87366⟩,
  -- (2) 121 CMR 2.480 does not apply to Refugee Medical Assistance eligibility.
  ⟨.exceptionRule, "121 CMR 2.480", .yes, .no, "Refugee Medical Assistance eligibility", [], (.fact "Refugee Medical Assistance eligibility"), .review, 87367⟩
]
def art6438 : Article := ⟨6438,"121 CMR 2.480",art6438p0⟩

-- 121 CMR 2.490 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6439p0 : Array Rule := #[
  -- A refugee who is enrolled in the Unaccompanied Refugee Minor Program is not eligible for MRRP.
  ⟨.exclusion, "A refugee", (.fact "who is enrolled in the Unaccompanied Refugee Minor Program"), .no, "for MRRP", [], (.fact "for MRRP"), .review, 87368⟩
]
def art6439 : Article := ⟨6439,"121 CMR 2.490",art6439p0⟩

-- 121 CMR 2.500 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6440p0 : Array Rule := #[
  -- (1) Eligibility Factors. In addition to the requirements described in 121 CMR 2.310 through 2.340, and 121 CMR 2.410 through 2.490, there are financial eligibility requirements that a refugee must meet in order to be eligible for Refugee Cash Assistance.
  ⟨.duty, "Eligibility Factors. In addition to the requirements described in 121 CMR 2.310 through 2.340, and 121 CMR 2.410 through 2.490, there are financial eligibility requirements", (.fact "that a refugee"), .no, "meet in order to be eligible for Refugee Cash Assistance", [], (.fact "meet in order to be eligible for Refugee Cash Assistance"), .review, 87369⟩,
  -- The financial factors and method of computing the Refugee Cash Assistance grant are described in 121 CMR 2.500 through 2.565.
  ⟨.statement, "", .yes, .no, "The financial factors and method of computing the Refugee Cash Assistance grant are described in 121 CMR 2.500 through 2.565.", [], (.fact "The financial factors and method of computing the Refugee Cash Assistance grant are described in 121 CMR 2.500 through 2.565."), .nonoperative, 87370⟩,
  -- (2) Employment Services. Members of an assistance unit that is financially ineligible for Refugee Cash Assistance may be eligible for Employment Services subject to the limitations described in 121 CMR 2.430(4).
  ⟨.permission, "Employment Services. Members of an assistance unit", (.both (.fact "subject to the limitations described in 121 CMR 2.430(4)") (.fact "that is financially ineligible for Refugee Cash Assistance")), .no, "be eligible for Employment Services", [], (.fact "be eligible for Employment Services"), .review, 87371⟩,
  -- (3) Refugee Medical Assistance. A refugee who is ineligible for Medicaid (referred to as MassHealth in Massachusetts) is eligible for Refugee Medical Assistance during his or her first eight months in the United States.
  ⟨.exclusion, "Refugee Medical Assistance. A refugee", (.fact "who"), .no, "for Medicaid (referred to as MassHealth in Massachusetts) is eligible for Refugee Medical Assistance during his or her first eight months in the United States", [], (.fact "for Medicaid (referred to as MassHealth in Massachusetts) is eligible for Refugee Medical Assistance during his or her first eight months in the United States"), .review, 87372⟩,
  -- A refugee who becomes ineligible for Refugee Cash Assistance because of income may continue to receive Refugee Medical Assistance during his or her first eight months in the United States.
  ⟨.permission, "A refugee", (.fact "who becomes ineligible for Refugee Cash Assistance because of income"), .no, "continue to receive Refugee Medical Assistance during his or her first eight months in the United States", [], (.fact "continue to receive Refugee Medical Assistance during his or her first eight months in the United States"), .review, 87373⟩
]
def art6440 : Article := ⟨6440,"121 CMR 2.500",art6440p0⟩

-- 121 CMR 2.505 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6441p0 : Array Rule := #[
  -- There are four steps in determining financial eligibility and grant amount:
  ⟨.statement, "", .yes, .no, "There are four steps in determining financial eligibility and grant amount:", [], (.fact "There are four steps in determining financial eligibility and grant amount:"), .nonoperative, 87374⟩,
  -- (a) Determining who shall be in the filing and assistance unit;
  ⟨.duty, "Determining", (.fact "who"), .no, "be in the filing and assistance unit", [], (.fact "be in the filing and assistance unit"), .review, 87375⟩,
  -- (b) Determining how much countable earned and unearned income there is in the filing unit;
  ⟨.statement, "", .yes, .no, "(b) Determining how much countable earned and unearned income there is in the filing unit;", [], (.fact "(b) Determining how much countable earned and unearned income there is in the filing unit;"), .nonoperative, 87376⟩,
  -- (c) Making allowable deductions from earned income;
  ⟨.statement, "", .yes, .no, "(c) Making allowable deductions from earned income;", [], (.fact "(c) Making allowable deductions from earned income;"), .nonoperative, 87377⟩,
  -- (d) Comparing the filing unit's total countable income after allowable deductions to the Standard of Assistance (121 CMR 2.555) for the number of people in the assistance unit.
  ⟨.statement, "", .yes, .no, "(d) Comparing the filing unit's total countable income after allowable deductions to the Standard of Assistance (121 CMR 2.555) for the number of people in the assistance unit.", [], (.fact "(d) Comparing the filing unit's total countable income after allowable deductions to the Standard of Assistance (121 CMR 2.555) for the number of people in the assistance unit."), .nonoperative, 87378⟩,
  -- If it is less than the Standard of Assistance for the number of people in the assistance unit, the assistance unit is eligible, and the monthly grant amount is the difference between the Standard of Assistance and total countable income after allowable deductions.
  ⟨.right, "the assistance unit", (.fact "If it is less than the Standard of Assistance for the number of people in the assistance unit"), .no, "and the monthly grant amount is the difference between the Standard of Assistance and total countable income after allowable deductions", [], (.fact "and the monthly grant amount is the difference between the Standard of Assistance and total countable income after allowable deductions"), .review, 87379⟩,
  -- If the filing unit’s total countable income after allowable deductions is greater than the Standard of Assistance in the assistance unit, the assistance unit is not eligible.
  ⟨.exclusion, "the assistance unit", (.fact "If the filing unit’s total countable income after allowable deductions is greater than the Standard of Assistance in the assistance unit"), .no, "If the filing unit’s total countable income after allowable deductions is greater than the Standard of Assistance in the assistance unit, the assistance unit is not eligible.", [], (.fact "If the filing unit’s total countable income after allowable deductions is greater than the Standard of Assistance in the assistance unit, the assistance unit is not eligible."), .review, 87380⟩
]
def art6441 : Article := ⟨6441,"121 CMR 2.505",art6441p0⟩

-- 121 CMR 2.510 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6442p0 : Array Rule := #[
  -- Refugees who live together and meet the non-financial eligibility requirements for MRRP, as set forth in 121 CMR 2.400, shall be considered to be an assistance unit according to the following:
  ⟨.construction, "Refugees", (.fact "who live together and meet the non-financial eligibility requirements for MRRP, as set forth in 121 CMR 2.400"), .no, "be considered to be an assistance unit according to the following", [], (.fact "be considered to be an assistance unit according to the following"), .review, 87381⟩,
  -- (a) Each childless, unmarried adult 18 years of age or older is an assistance unit.
  ⟨.statement, "", .yes, .no, "(a) Each childless, unmarried adult 18 years of age or older is an assistance unit.", [], (.fact "(a) Each childless, unmarried adult 18 years of age or older is an assistance unit."), .nonoperative, 87382⟩,
  -- (b) Each emancipated minor is an assistance unit.
  ⟨.statement, "", .yes, .no, "(b) Each emancipated minor is an assistance unit.", [], (.fact "(b) Each emancipated minor is an assistance unit."), .nonoperative, 87383⟩,
  -- An emancipated minor is an individual younger than 18 years old who is married, divorced, or separated;
  ⟨.statement, "", .yes, .no, "An emancipated minor is an individual younger than 18 years old who is married, divorced, or separated;", [], (.fact "An emancipated minor is an individual younger than 18 years old who is married, divorced, or separated;"), .nonoperative, 87384⟩,
  -- has served in the armed forces; or has been emancipated by a court.
  ⟨.statement, "", .yes, .no, "has served in the armed forces; or has been emancipated by a court.", [], (.fact "has served in the armed forces; or has been emancipated by a court."), .nonoperative, 87385⟩,
  -- (c) Each married couple having no dependent children is an assistance unit.
  ⟨.statement, "", .yes, .no, "(c) Each married couple having no dependent children is an assistance unit.", [], (.fact "(c) Each married couple having no dependent children is an assistance unit."), .nonoperative, 87386⟩,
  -- (d) Dependent children younger than 18 years old, and their siblings or half-siblings who are dependent children, and their parents or adult caretakers are an assistance unit.
  ⟨.statement, "", .yes, .no, "(d) Dependent children younger than 18 years old, and their siblings or half-siblings who are dependent children, and their parents or adult caretakers are an assistance unit.", [], (.fact "(d) Dependent children younger than 18 years old, and their siblings or half-siblings who are dependent children, and their parents or adult caretakers are an assistance unit."), .nonoperative, 87387⟩
]
def art6442 : Article := ⟨6442,"121 CMR 2.510",art6442p0⟩

-- 121 CMR 2.515 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6443p0 : Array Rule := #[
  -- (1) The filing unit consists of the members of the assistance unit and anyone else residing in the household who has a legal obligation to support a member of the assistance unit.
  ⟨.statement, "", .yes, .no, "(1) The filing unit consists of the members of the assistance unit and anyone else residing in the household who has a legal obligation to support a member of the assistance unit.", [], (.fact "(1) The filing unit consists of the members of the assistance unit and anyone else residing in the household who has a legal obligation to support a member of the assistance unit."), .nonoperative, 87388⟩,
  -- A refugee who is in the filing unit but not in the assistance unit will most typically be a parent or spouse who is no longer time eligible for MRRP.
  ⟨.procedure, "A refugee", (.fact "who is in the filing unit but not in the assistance unit"), .no, "most typically be a parent or spouse who is no longer time eligible for MRRP", [], (.fact "most typically be a parent or spouse who is no longer time eligible for MRRP"), .review, 87389⟩,
  -- A non-refugee may be in the filing unit but not the assistance unit.
  ⟨.permission, "A non-refugee", .yes, .no, "be in the filing unit but not the assistance unit", [], (.fact "be in the filing unit but not the assistance unit"), .review, 87390⟩,
  -- (2) Natural or adoptive parents have a legal obligation to support dependent children, and spouses have a legal obligation to support each other.
  ⟨.statement, "", .yes, .no, "(2) Natural or adoptive parents have a legal obligation to support dependent children, and spouses have a legal obligation to support each other.", [], (.fact "(2) Natural or adoptive parents have a legal obligation to support dependent children, and spouses have a legal obligation to support each other."), .nonoperative, 87391⟩,
  -- (3) The income of members of the filing unit shall be considered in the same manner regardless of whether or not they are in the assistance unit, except that an amount equal to the Standard of Assistance for the number of people who are in the filing unit and not in the assistance unit shall be deducted from countable income.
  ⟨.construction, "The income of members of the filing unit", .yes, (.fact "except that an amount equal to the Standard of Assistance for the number of people who are in the filing unit and not in the assistance unit shall be deducted from countable income"), "be considered in the same manner regardless of whether or not they are in the assistance unit", [], (.fact "be considered in the same manner regardless of whether or not they are in the assistance unit"), .review, 87392⟩
]
def art6443 : Article := ⟨6443,"121 CMR 2.515",art6443p0⟩

-- 121 CMR 2.520 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6444p0 : Array Rule := #[
  -- (1) Income may be either countable or non-countable and earned or unearned.
  ⟨.permission, "Income", .yes, .no, "be either countable or non-countable and earned or unearned", [], (.fact "be either countable or non-countable and earned or unearned"), .review, 87393⟩,
  -- (2) All countable income is considered on a monthly basis and is applied to the determination or redetermination of eligibility and calculation of grant amount in the month in which it is expected to be received by the filing unit.
  ⟨.statement, "", .yes, .no, "(2) All countable income is considered on a monthly basis and is applied to the determination or redetermination of eligibility and calculation of grant amount in the month in which it is expected to be received by the filing unit.", [], (.fact "(2) All countable income is considered on a monthly basis and is applied to the determination or redetermination of eligibility and calculation of grant amount in the month in which it is expected to be received by the filing unit."), .nonoperative, 87394⟩,
  -- Amounts of income paid in other than monthly amounts must be converted to monthly amounts.
  ⟨.duty, "Amounts of income paid in", .yes, (.fact "other than monthly amounts"), "be converted to monthly amounts", [], (.fact "be converted to monthly amounts"), .review, 87395⟩,
  -- (3) The most current monthly income information provided to the Case Management Provider is used as the basis for the eligibility determination and grant calculation until information is received indicating a change in income or eligibility.
  ⟨.statement, "", .yes, .no, "(3) The most current monthly income information provided to the Case Management Provider is used as the basis for the eligibility determination and grant calculation until information is received indicating a change in income or eligibility.", [], (.fact "(3) The most current monthly income information provided to the Case Management Provider is used as the basis for the eligibility determination and grant calculation until information is received indicating a change in income or eligibility."), .nonoperative, 87396⟩,
  -- If verified income information indicates an underpayment or overpayment, an adjustment shall be made promptly.
  ⟨.duty, "an adjustment", (.fact "If verified income information indicates an underpayment or overpayment"), .no, "be made promptly", [], (.fact "be made promptly"), .review, 87397⟩
]
def art6444 : Article := ⟨6444,"121 CMR 2.520",art6444p0⟩

-- 121 CMR 2.525 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6445p0 : Array Rule := #[
  -- (1) Earned Income. Earned income is income, in cash or in-kind, earned through employment or self-employment.
  ⟨.statement, "", .yes, .no, "(1) Earned Income. Earned income is income, in cash or in-kind, earned through employment or self-employment.", [], (.fact "(1) Earned Income. Earned income is income, in cash or in-kind, earned through employment or self-employment."), .nonoperative, 87398⟩,
  -- Earned income may be received as wages, salary, tips, commissions, or in- kind.
  ⟨.permission, "Earned income", .yes, .no, "be received as wages, salary, tips, commissions, or in- kind", [], (.fact "be received as wages, salary, tips, commissions, or in- kind"), .review, 87399⟩,
  -- For employees, earned income is the total gross amount received.
  ⟨.statement, "", .yes, .no, "For employees, earned income is the total gross amount received.", [], (.fact "For employees, earned income is the total gross amount received."), .nonoperative, 87400⟩,
  -- With respect to self-employment, earned income is the total gross income less total business expenses.
  ⟨.statement, "", .yes, .no, "With respect to self-employment, earned income is the total gross income less total business expenses.", [], (.fact "With respect to self-employment, earned income is the total gross income less total business expenses."), .nonoperative, 87401⟩,
  -- Business expenses do not include personal expenses, such as lunches and transportation to and from work.
  ⟨.exclusion, "Business expenses", .yes, .no, "personal expenses, such as lunches and transportation to and from work", [], (.fact "personal expenses, such as lunches and transportation to and from work"), .review, 87402⟩,
  -- (2) Unearned Income. Unearned income is all income that a person does not earn by the application of his or her own efforts, or by the application of his or her own managerial skills.
  ⟨.statement, "", .yes, .no, "(2) Unearned Income. Unearned income is all income that a person does not earn by the application of his or her own efforts, or by the application of his or her own managerial skills.", [], (.fact "(2) Unearned Income. Unearned income is all income that a person does not earn by the application of his or her own efforts, or by the application of his or her own managerial skills."), .nonoperative, 87403⟩,
  -- Unearned income includes, but is not limited to:
  ⟨.inclusion, "Unearned income", .yes, .no, "but is not limited to", [], (.fact "but is not limited to"), .review, 87404⟩,
  -- (a) Dividends; (b) Interest; (c) Unemployment Compensation payments;
  ⟨.statement, "", .yes, .no, "(a) Dividends; (b) Interest; (c) Unemployment Compensation payments;", [], (.fact "(a) Dividends; (b) Interest; (c) Unemployment Compensation payments;"), .nonoperative, 87405⟩,
  -- (d) Pensions; and (e) Contributions.
  ⟨.statement, "", .yes, .no, "(d) Pensions; and (e) Contributions.", [], (.fact "(d) Pensions; and (e) Contributions."), .nonoperative, 87406⟩,
  -- (3) In-kind Income. Income-in-kind is income in any form other than money.
  ⟨.statement, "", .yes, .no, "(3) In-kind Income. Income-in-kind is income in any form other than money.", [], (.fact "(3) In-kind Income. Income-in-kind is income in any form other than money."), .nonoperative, 87407⟩,
  -- It may consist of a share of crops, free services, free rent, free utilities, clothing, or food, but it is not necessarily limited to these.
  ⟨.permission, "It", .yes, .no, "consist of a share of crops, free services, free rent, free utilities, clothing, or food, but it is not necessarily limited to these", [], (.fact "consist of a share of crops, free services, free rent, free utilities, clothing, or food, but it is not necessarily limited to these"), .review, 87408⟩,
  -- It may be earned or unearned. For purposes of financial eligibility for Refugee Cash Assistance and calculation of the grant amount, shelter (including rent, mortgage, fuel or utilities) and food provided at no cost to the refugee shall be valued at ORI's Guide for Income-in-Kind, 121 CMR 2.560.
  ⟨.permission, "It", .yes, .no, "be earned or unearned. For purposes of financial eligibility for Refugee Cash Assistance and calculation of the grant amount, shelter (including rent, mortgage, fuel or utilities) and food provided at no cost to the refugee shall be valued at ORI's Guide for Income-in-Kind, 121 CMR 2.560", [], (.fact "be earned or unearned. For purposes of financial eligibility for Refugee Cash Assistance and calculation of the grant amount, shelter (including rent, mortgage, fuel or utilities) and food provided at no cost to the refugee shall be valued at ORI's Guide for Income-in-Kind, 121 CMR 2.560"), .review, 87409⟩,
  -- (4) Roomer and Boarder Income. When a refugee provides a room or room and board in his or her home or rented dwelling to a person not included in the filing unit, he or she shall be considered to be self-employed.
  ⟨.construction, "Roomer and Boarder Income. he or she", (.fact "When a refugee provides a room or room and board in his or her home or rented dwelling to a person not included in the filing unit"), .no, "be considered to be self-employed", [], (.fact "be considered to be self-employed"), .review, 87410⟩,
  -- The amount received from the roomer or boarder, less, whichever is greater, actual business expenses, or as a business expense allowance, 25% of the income from roomers and 75% of the income from boarders, shall be deemed earned income.
  ⟨.construction, "The amount received from the roomer or boarder, less, whichever is greater, actual business expenses, or as a business expense allowance, 25% of the income from roomers and 75% of the income from boarders", .yes, .no, "shall be deemed earned income", [], (.fact "shall be deemed earned income"), .review, 87411⟩,
  -- A refugee who receives income from a roomer or boarder shall be allowed the earned income deductions under 121 CMR 2.535 except for the dependent care and travel expense deductions.
  ⟨.duty, "A refugee", (.fact "who receives income from a roomer or boarder"), (.fact "except for the dependent care and travel expense deductions"), "be allowed the earned income deductions under 121 CMR 2.535", [], (.fact "be allowed the earned income deductions under 121 CMR 2.535"), .review, 87412⟩,
  -- A simple sharing of expenses by members of a household does not establish either a roomer or boarder relationship and is not income to members of the household.
  ⟨.statement, "", .yes, .no, "A simple sharing of expenses by members of a household does not establish either a roomer or boarder relationship and is not income to members of the household.", [], (.fact "A simple sharing of expenses by members of a household does not establish either a roomer or boarder relationship and is not income to members of the household."), .nonoperative, 87413⟩,
  -- (5) Lump Sum Income. Lump sum income is a one-time nonrecurring payment, such as lottery winnings, inheritances, settlements, or awards.
  ⟨.statement, "", .yes, .no, "(5) Lump Sum Income. Lump sum income is a one-time nonrecurring payment, such as lottery winnings, inheritances, settlements, or awards.", [], (.fact "(5) Lump Sum Income. Lump sum income is a one-time nonrecurring payment, such as lottery winnings, inheritances, settlements, or awards."), .nonoperative, 87414⟩,
  -- Unless it qualifies as non-countable under 121 CMR 2.530, it shall be treated as income in the month received.
  ⟨.duty, "it", .yes, (.fact "Unless it qualifies as non-countable under 121 CMR 2.530"), "be treated as income in the month received", [], (.fact "be treated as income in the month received"), .review, 87415⟩,
  -- (6) Child Support and Alimony.
  ⟨.statement, "", .yes, .no, "(6) Child Support and Alimony.", [], (.fact "(6) Child Support and Alimony."), .nonoperative, 87416⟩
]
def art6445 : Article := ⟨6445,"121 CMR 2.525",art6445p0⟩

-- 121 CMR 2.530 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6446p0 : Array Rule := #[
  -- The following income is never countable:
  ⟨.statement, "", .yes, .no, "The following income is never countable:", [], (.fact "The following income is never countable:"), .nonoperative, 87417⟩,
  -- (a) All income of any member of the filing unit: 1.
  ⟨.statement, "", .yes, .no, "(a) All income of any member of the filing unit: 1.", [], (.fact "(a) All income of any member of the filing unit: 1."), .nonoperative, 87418⟩,
  -- Who receives Supplemental Security Income (SSI) payments;
  ⟨.statement, "", .yes, .no, "Who receives Supplemental Security Income (SSI) payments;", [], (.fact "Who receives Supplemental Security Income (SSI) payments;"), .nonoperative, 87419⟩,
  -- or 2. For whom state and/or federal foster-care maintenance payments are being provided, including the child of the foster child when the foster-care maintenance payment includes the child;
  ⟨.inclusion, "or 2. For whom state and/or federal foster-care maintenance payments are being provided, including the child of the foster child", (.fact "when the foster-care maintenance payment"), .no, "the child", [], (.fact "the child"), .review, 87420⟩,
  -- (b) The cash value (face amount) of Food Stamps and the cash value of USDA-donated Food Stamps or surplus commodities;
  ⟨.statement, "", .yes, .no, "(b) The cash value (face amount) of Food Stamps and the cash value of USDA-donated Food Stamps or surplus commodities;", [], (.fact "(b) The cash value (face amount) of Food Stamps and the cash value of USDA-donated Food Stamps or surplus commodities;"), .nonoperative, 87421⟩,
  -- (c) Payments under the Nutrition Program for the Elderly (Title VII of the Older Americans Act of 1965);
  ⟨.statement, "", .yes, .no, "(c) Payments under the Nutrition Program for the Elderly (Title VII of the Older Americans Act of 1965);", [], (.fact "(c) Payments under the Nutrition Program for the Elderly (Title VII of the Older Americans Act of 1965);"), .nonoperative, 87422⟩,
  -- (d) The value of assistance received under the Child Nutrition Act of 1966 and the National School Lunch Act;
  ⟨.statement, "", .yes, .no, "(d) The value of assistance received under the Child Nutrition Act of 1966 and the National School Lunch Act;", [], (.fact "(d) The value of assistance received under the Child Nutrition Act of 1966 and the National School Lunch Act;"), .nonoperative, 87423⟩,
  -- (e) Home produce for consumption by members of the filing unit and their families;
  ⟨.statement, "", .yes, .no, "(e) Home produce for consumption by members of the filing unit and their families;", [], (.fact "(e) Home produce for consumption by members of the filing unit and their families;"), .nonoperative, 87424⟩,
  -- (f) Expense allowances and weekly incentive payments of up to $30 from the Division of Employment and Training and expense allowances authorized under MRRP, including the MRRP Early Employment Incentive;
  ⟨.statement, "", .yes, .no, "(f) Expense allowances and weekly incentive payments of up to $30 from the Division of Employment and Training and expense allowances authorized under MRRP, including the MRRP Early Employment Incentive;", [], (.fact "(f) Expense allowances and weekly incentive payments of up to $30 from the Division of Employment and Training and expense allowances authorized under MRRP, including the MRRP Early Employment Incentive;"), .nonoperative, 87425⟩,
  -- (g) Training or work related expenses approved by ORI;
  ⟨.statement, "", .yes, .no, "(g) Training or work related expenses approved by ORI;", [], (.fact "(g) Training or work related expenses approved by ORI;"), .nonoperative, 87426⟩,
  -- (h) Incentive payments of $30 per week or less received under a vocational rehabilitation program of the Massachusetts Rehabilitation Commission;
  ⟨.statement, "", .yes, .no, "(h) Incentive payments of $30 per week or less received under a vocational rehabilitation program of the Massachusetts Rehabilitation Commission;", [], (.fact "(h) Incentive payments of $30 per week or less received under a vocational rehabilitation program of the Massachusetts Rehabilitation Commission;"), .nonoperative, 87427⟩,
  -- (i) Reimbursement payments for education and/or training-related expenses received from participation in programs administered by other agencies and organizations that are non- duplicative of Refugee Cash Assistance payments and are provided for specific goods or services.
  ⟨.statement, "", .yes, .no, "(i) Reimbursement payments for education and/or training-related expenses received from participation in programs administered by other agencies and organizations that are non- duplicative of Refugee Cash Assistance payments and are provided for specific goods or services.", [], (.fact "(i) Reimbursement payments for education and/or training-related expenses received from participation in programs administered by other agencies and organizations that are non- duplicative of Refugee Cash Assistance payments and are provided for specific goods or services."), .nonoperative, 87428⟩,
  -- Such reimbursement payments include, but are not limited to, transportation allowances, childcare costs, and the costs of books, supplies, or uniforms;
  ⟨.inclusion, "Such reimbursement payments", .yes, .no, "but are not limited to, transportation allowances, childcare costs, and the costs of books, supplies, or uniforms", [], (.fact "but are not limited to, transportation allowances, childcare costs, and the costs of books, supplies, or uniforms"), .review, 87429⟩,
  -- (j) Any grant, including but not limited to scholarships, the terms of which preclude its use for current maintenance;
  ⟨.statement, "", .yes, .no, "(j) Any grant, including but not limited to scholarships, the terms of which preclude its use for current maintenance;", [], (.fact "(j) Any grant, including but not limited to scholarships, the terms of which preclude its use for current maintenance;"), .nonoperative, 87430⟩,
  -- (k) Any grant or loan to an undergraduate student for educational purposes made or insured under any program administered by the United States Commissioner of Education;
  ⟨.statement, "", .yes, .no, "(k) Any grant or loan to an undergraduate student for educational purposes made or insured under any program administered by the United States Commissioner of Education;", [], (.fact "(k) Any grant or loan to an undergraduate student for educational purposes made or insured under any program administered by the United States Commissioner of Education;"), .nonoperative, 87431⟩,
  -- (l) Irregular or infrequent income, such as gifts, that cannot be reasonably projected over time and are less than $30 per refugee in any quarter;
  ⟨.ban, "Irregular or infrequent income, such as gifts", (.fact "that"), .no, "be reasonably projected over time and are less than $30 per refugee in any quarter", [⟨"less than $30",.lt,30,1,"dollar"⟩], (.fact "be reasonably projected over time and are less than $30 per refugee in any quarter"), .review, 87432⟩,
  -- (m) Contributions from people not legally responsible for the support of a member of the assistance unit that are restricted for a specific purpose and provide for a portion of the needs specified in 121 CMR 2.560, or provide for needs not included in 121 CMR 2.560.
  ⟨.statement, "", .yes, .no, "(m) Contributions from people not legally responsible for the support of a member of the assistance unit that are restricted for a specific purpose and provide for a portion of the needs specified in 121 CMR 2.560, or provide for needs not included in 121 CMR 2.560.", [], (.fact "(m) Contributions from people not legally responsible for the support of a member of the assistance unit that are restricted for a specific purpose and provide for a portion of the needs specified in 121 CMR 2.560, or provide for needs not included in 121 CMR 2.560."), .nonoperative, 87433⟩,
  -- A contribution from a nonlegally responsible person that meets the entire cost of one or more of the needs specified in 121 CMR 2.560 is countable income and is deducted using the standard values in 121 CMR 2.560.
  ⟨.statement, "", .yes, .no, "A contribution from a nonlegally responsible person that meets the entire cost of one or more of the needs specified in 121 CMR 2.560 is countable income and is deducted using the standard values in 121 CMR 2.560.", [], (.fact "A contribution from a nonlegally responsible person that meets the entire cost of one or more of the needs specified in 121 CMR 2.560 is countable income and is deducted using the standard values in 121 CMR 2.560."), .nonoperative, 87434⟩,
  -- (n) Payments to, or reimbursement given to volunteers serving as foster grandparents, senior health aides, or senior companions, or serving in the Service Corps of Retired Executives, or in VISTA, or in any other program established under the Domestic Service Act of 1973;
  ⟨.statement, "", .yes, .no, "(n) Payments to, or reimbursement given to volunteers serving as foster grandparents, senior health aides, or senior companions, or serving in the Service Corps of Retired Executives, or in VISTA, or in any other program established under the Domestic Service Act of 1973;", [], (.fact "(n) Payments to, or reimbursement given to volunteers serving as foster grandparents, senior health aides, or senior companions, or serving in the Service Corps of Retired Executives, or in VISTA, or in any other program established under the Domestic Service Act of 1973;"), .nonoperative, 87435⟩,
  -- (o) Highway relocation assistance payments, Urban Renewal Assistance payments, disaster relief payments used for relocation, and payments from private agencies used for relocation.
  ⟨.statement, "", .yes, .no, "(o) Highway relocation assistance payments, Urban Renewal Assistance payments, disaster relief payments used for relocation, and payments from private agencies used for relocation.", [], (.fact "(o) Highway relocation assistance payments, Urban Renewal Assistance payments, disaster relief payments used for relocation, and payments from private agencies used for relocation."), .nonoperative, 87436⟩,
  -- (p) Housing subsidies received under any Massachusetts or Federal housing program including utility allowances paid under such programs;
  ⟨.statement, "", .yes, .no, "(p) Housing subsidies received under any Massachusetts or Federal housing program including utility allowances paid under such programs;", [], (.fact "(p) Housing subsidies received under any Massachusetts or Federal housing program including utility allowances paid under such programs;"), .nonoperative, 87437⟩,
  -- (q) A loan verified by a written document, signed by the borrower, that expresses the borrower's intent to repay;
  ⟨.statement, "", .yes, .no, "(q) A loan verified by a written document, signed by the borrower, that expresses the borrower's intent to repay;", [], (.fact "(q) A loan verified by a written document, signed by the borrower, that expresses the borrower's intent to repay;"), .nonoperative, 87438⟩,
  -- (r) All earned income of a child younger than 14 years old, and all earned income of a dependent child younger than 19 years old who is a full time student;
  ⟨.statement, "", .yes, .no, "(r) All earned income of a child younger than 14 years old, and all earned income of a dependent child younger than 19 years old who is a full time student;", [], (.fact "(r) All earned income of a child younger than 14 years old, and all earned income of a dependent child younger than 19 years old who is a full time student;"), .nonoperative, 87439⟩,
  -- (s) Foster Parent Payments made by any public or licensed private non-profit Child Welfare Agency;
  ⟨.statement, "", .yes, .no, "(s) Foster Parent Payments made by any public or licensed private non-profit Child Welfare Agency;", [], (.fact "(s) Foster Parent Payments made by any public or licensed private non-profit Child Welfare Agency;"), .nonoperative, 87440⟩
]
def art6446p1 : Array Rule := #[
  -- (t) Payments from the Home Energy Assistance Program;
  ⟨.statement, "", .yes, .no, "(t) Payments from the Home Energy Assistance Program;", [], (.fact "(t) Payments from the Home Energy Assistance Program;"), .nonoperative, 87441⟩,
  -- (u) Assistance from other social service agencies or organizations that does not duplicate assistance received under MRRP;
  ⟨.statement, "", .yes, .no, "(u) Assistance from other social service agencies or organizations that does not duplicate assistance received under MRRP;", [], (.fact "(u) Assistance from other social service agencies or organizations that does not duplicate assistance received under MRRP;"), .nonoperative, 87442⟩,
  -- (v) MRRP payments resulting from a correction of an underpayment or a fair hearing decision;
  ⟨.statement, "", .yes, .no, "(v) MRRP payments resulting from a correction of an underpayment or a fair hearing decision;", [], (.fact "(v) MRRP payments resulting from a correction of an underpayment or a fair hearing decision;"), .nonoperative, 87443⟩,
  -- (w) Refunds from a utility company, landlord or other vendor that were originally from MRRP benefits, fuel assistance, or other non-countable income funds;
  ⟨.statement, "", .yes, .no, "(w) Refunds from a utility company, landlord or other vendor that were originally from MRRP benefits, fuel assistance, or other non-countable income funds;", [], (.fact "(w) Refunds from a utility company, landlord or other vendor that were originally from MRRP benefits, fuel assistance, or other non-countable income funds;"), .nonoperative, 87444⟩,
  -- (x) Any portion of a Workers' Compensation, property damage, personal injury, Compensation to Victims of Violent Crimes Act, or death settlement or award that is spent for the purpose for which it was originally earmarked and is not compensation for lost wages;
  ⟨.statement, "", .yes, .no, "(x) Any portion of a Workers' Compensation, property damage, personal injury, Compensation to Victims of Violent Crimes Act, or death settlement or award that is spent for the purpose for which it was originally earmarked and is not compensation for lost wages;", [], (.fact "(x) Any portion of a Workers' Compensation, property damage, personal injury, Compensation to Victims of Violent Crimes Act, or death settlement or award that is spent for the purpose for which it was originally earmarked and is not compensation for lost wages;"), .nonoperative, 87445⟩,
  -- (y) Up to the first $50 in current child support received on the family's behalf and paid to the family in any month;
  ⟨.statement, "", .yes, .no, "(y) Up to the first $50 in current child support received on the family's behalf and paid to the family in any month;", [], (.fact "(y) Up to the first $50 in current child support received on the family's behalf and paid to the family in any month;"), .nonoperative, 87446⟩,
  -- (z) Earned income tax credits whether received as advance payments of earned income tax credits or as part or all of an income tax refund;
  ⟨.statement, "", .yes, .no, "(z) Earned income tax credits whether received as advance payments of earned income tax credits or as part or all of an income tax refund;", [], (.fact "(z) Earned income tax credits whether received as advance payments of earned income tax credits or as part or all of an income tax refund;"), .nonoperative, 87447⟩,
  -- (aa) Money received from a loan secured by the equity in the home of an individual who is 60 years of age or older (so-called "reverse mortgage");
  ⟨.statement, "", .yes, .no, "(aa) Money received from a loan secured by the equity in the home of an individual who is 60 years of age or older (so-called \"reverse mortgage\");", [], (.fact "(aa) Money received from a loan secured by the equity in the home of an individual who is 60 years of age or older (so-called \"reverse mortgage\");"), .nonoperative, 87448⟩,
  -- and (bb) Payments under TAFDC or Emergency Aid to the Elderly, Disabled and Children
  ⟨.statement, "", .yes, .no, "and (bb) Payments under TAFDC or Emergency Aid to the Elderly, Disabled and Children", [], (.fact "and (bb) Payments under TAFDC or Emergency Aid to the Elderly, Disabled and Children"), .nonoperative, 87449⟩,
  -- (EAEDC).
  ⟨.statement, "", .yes, .no, "(EAEDC).", [], (.fact "(EAEDC)."), .nonoperative, 87450⟩
]
def art6446 : Article := ⟨6446,"121 CMR 2.530",(art6446p0 ++ art6446p1)⟩

-- 121 CMR 2.535 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6447p0 : Array Rule := #[
  -- (1) $90 Work-related Expense Deduction.
  ⟨.statement, "", .yes, .no, "(1) $90 Work-related Expense Deduction.", [], (.fact "(1) $90 Work-related Expense Deduction."), .nonoperative, 87451⟩,
  -- A member of the filing unit, regardless of refugee status, is entitled to a $90 monthly deduction from gross wages in determining eligibility and in determining the amount of a Refugee Cash Assistance grant.
  ⟨.right, "A member of the filing unit, regardless of refugee status", .yes, .no, "a $90 monthly deduction from gross wages in determining eligibility and in determining the amount of a Refugee Cash Assistance grant", [], (.fact "a $90 monthly deduction from gross wages in determining eligibility and in determining the amount of a Refugee Cash Assistance grant"), .review, 87452⟩,
  -- (2) $30 and a Disregard. A member of the filing unit, regardless of refugee status, after the $90 work-related expense deduction, but before a dependent care deduction and transportation expense deduction, is eligible to have $30 and a of the remaining gross earned income disregarded.
  ⟨.right, "$30 and a Disregard. A member of the filing unit, regardless of refugee status, after the $90 work-related expense deduction, but before a dependent care deduction and transportation expense deduction", .yes, .no, "to have $30 and a of the remaining gross earned income disregarded", [], (.fact "to have $30 and a of the remaining gross earned income disregarded"), .review, 87453⟩,
  -- (3) Dependent Care Deduction. (a) Requirements.
  ⟨.statement, "", .yes, .no, "(3) Dependent Care Deduction. (a) Requirements.", [], (.fact "(3) Dependent Care Deduction. (a) Requirements."), .nonoperative, 87454⟩,
  -- A member of the filing unit who is employed may receive a deduction from income equal to the expenditure for the care of a dependent child or an incapacitated individual requiring such care, if: 1. the dependent child or incapacitated individual is a member of the filing unit;
  ⟨.permission, "A member of the filing unit", (.both (.fact "if: 1. the dependent child or incapacitated individual is a member of the filing unit") (.fact "who is employed")), .no, "receive a deduction from income equal to the expenditure for the care of a dependent child or an incapacitated individual requiring such care", [], (.fact "receive a deduction from income equal to the expenditure for the care of a dependent child or an incapacitated individual requiring such care"), .review, 87455⟩,
  -- 2. the provision of such care is necessary for the filing unit member to be employed;
  ⟨.statement, "", .yes, .no, "2. the provision of such care is necessary for the filing unit member to be employed;", [], (.fact "2. the provision of such care is necessary for the filing unit member to be employed;"), .nonoperative, 87456⟩,
  -- and 3. the refugee is not otherwise reimbursed for such care.
  ⟨.statement, "", .yes, .no, "and 3. the refugee is not otherwise reimbursed for such care.", [], (.fact "and 3. the refugee is not otherwise reimbursed for such care."), .nonoperative, 87457⟩,
  -- (b) Maximum Deductions Allowed. The amount allowed as a deduction for a member of the filing unit who is employed full-time shall be the cost of dependent care, including the cost of transporting dependents to and from dependent care, but shall not exceed $175 per dependent child two years of age two or older, or incapacitated individual per month.
  ⟨.construction, "Maximum Deductions Allowed. The amount allowed as a deduction for a member of the filing unit", (.fact "who is employed full-time"), .no, "be the cost of dependent care, including the cost of transporting dependents to and from dependent care, but shall not exceed $175 per dependent child two years of age two or older, or incapacitated individual per month", [⟨"shall not exceed $175",.le,175,1,"dollar"⟩], (.fact "be the cost of dependent care, including the cost of transporting dependents to and from dependent care, but shall not exceed $175 per dependent child two years of age two or older, or incapacitated individual per month"), .review, 87458⟩,
  -- The monthly maximum allowable deduction shall not exceed $200 for a dependent child younger than two years old.
  ⟨.ban, "The monthly maximum allowable deduction", .yes, .no, "exceed $200 for a dependent child younger than two years old", [⟨"shall not exceed $200",.le,200,1,"dollar"⟩], (.fact "exceed $200 for a dependent child younger than two years old"), .draft, 87459⟩,
  -- A person employed less than full-time may receive a proportionate share of the maximum allowable deduction according to the following standards.
  ⟨.permission, "A person employed less than full-time", .yes, .no, "receive a proportionate share of the maximum allowable deduction according to the following standards", [], (.fact "receive a proportionate share of the maximum allowable deduction according to the following standards"), .review, 87460⟩,
  -- MAXIMUM DEDUCTIONS DEPENDENT CHILD WEEKLY HOURS MONTHLY HOURS 2 YRS OF AGE YOUNGER THAN OR OLDER 2 YRS OLD 1 - 10 1 - 43 $44 $50 11 - 20 44 - 87 $88 $100 21 - 30 88 – 130 $132 $150 31 - above 131 - above $175 $200 The allowable deduction shall always be the lesser of the actual cost or the maximum allowable.
  ⟨.duty, "MAXIMUM DEDUCTIONS DEPENDENT CHILD WEEKLY HOURS MONTHLY HOURS 2 YRS OF AGE YOUNGER THAN OR OLDER 2 YRS OLD 1 - 10 1 - 43 $44 $50 11 - 20 44 - 87 $88 $100 21 - 30 88 – 130 $132 $150 31 - above 131 - above $175 $200 The allowable deduction", .yes, .no, "always be the lesser of the actual cost or the maximum allowable", [], (.fact "always be the lesser of the actual cost or the maximum allowable"), .review, 87461⟩,
  -- (c) Verification. The expenses for which the dependent care deduction are claimed shall be verified at the same time income is verified and when there are any changes in costs or need as specified in 121 CMR 2.535(3)(c)1. through 3.: 1.
  ⟨.duty, "Verification. The expenses for", (.both (.fact "when there are any changes in costs or need as specified in 121 CMR 2.535(3)(c)1. through 3.: 1") (.fact "which the dependent care deduction are claimed")), .no, "be verified at the same time income is verified and", [], (.fact "be verified at the same time income is verified and"), .review, 87462⟩,
  -- Acceptable verifications for dependent care expenses are a signed and dated statement from the dependent care provider or a canceled check or money order payable to the dependent care provider.
  ⟨.statement, "", .yes, .no, "Acceptable verifications for dependent care expenses are a signed and dated statement from the dependent care provider or a canceled check or money order payable to the dependent care provider.", [], (.fact "Acceptable verifications for dependent care expenses are a signed and dated statement from the dependent care provider or a canceled check or money order payable to the dependent care provider."), .nonoperative, 87463⟩,
  -- If none of the above documents are available, verification of dependent care expenses shall be a dated statement of the actual cost of dependent care, signed by the employed individual.
  ⟨.construction, "verification of dependent care expenses", (.fact "If none of the above documents are available"), .no, "be a dated statement of the actual cost of dependent care, signed by the employed individual", [], (.fact "be a dated statement of the actual cost of dependent care, signed by the employed individual"), .review, 87464⟩,
  -- 2. The verification of the cost of transporting dependents to and from dependent care shall be a signed and dated statement from the employed individual stating the actual cost of such transportation.
  ⟨.construction, "2. The verification of the cost of transporting dependents to and from dependent care", .yes, .no, "be a signed and dated statement from the employed individual stating the actual cost of such transportation", [], (.fact "be a signed and dated statement from the employed individual stating the actual cost of such transportation"), .review, 87465⟩,
  -- 3. The incapacity of an individual in the assistance unit, other than a dependent child, for whom dependent care costs are being claimed, must be verified.
  ⟨.duty, "3. The incapacity of an individual in the assistance unit, for whom dependent care costs are being claimed", .yes, (.fact "other than a dependent child"), "be verified", [], (.fact "be verified"), .review, 87466⟩,
  -- Incapacity is verified by a current statement from a competent medical authority.
  ⟨.statement, "", .yes, .no, "Incapacity is verified by a current statement from a competent medical authority.", [], (.fact "Incapacity is verified by a current statement from a competent medical authority."), .nonoperative, 87467⟩,
  -- (4) Transportation Expense Deduction.
  ⟨.statement, "", .yes, .no, "(4) Transportation Expense Deduction.", [], (.fact "(4) Transportation Expense Deduction."), .nonoperative, 87468⟩,
  -- (a) Requirements. An employed member of the filing unit may deduct from his or her earnings an amount equal to the cost of transportation necessary for him or her to maintain employment as long as: 1.
  ⟨.permission, "Requirements. An employed member of the filing unit", .yes, .no, "deduct from his or her earnings an amount equal to the cost of transportation necessary for him or her to maintain employment as long as: 1", [], (.fact "deduct from his or her earnings an amount equal to the cost of transportation necessary for him or her to maintain employment as long as: 1"), .review, 87469⟩,
  -- There is no other person or agency available to pay the costs or provide the transportation at no cost to the employee;
  ⟨.statement, "", .yes, .no, "There is no other person or agency available to pay the costs or provide the transportation at no cost to the employee;", [], (.fact "There is no other person or agency available to pay the costs or provide the transportation at no cost to the employee;"), .nonoperative, 87470⟩,
  -- and 2. The employee is using the least costly mode of transportation.
  ⟨.statement, "", .yes, .no, "and 2. The employee is using the least costly mode of transportation.", [], (.fact "and 2. The employee is using the least costly mode of transportation."), .nonoperative, 87471⟩,
  -- (b) Maximum Deduction. The deduction for transportation expenses shall not exceed $150.00 per month of verified participation and shall be based on the actual cost to the participant, as reasonably incurred, of transportation by: 1. public bus or rail;
  ⟨.ban, "Maximum Deduction. The deduction for transportation expenses", .yes, .no, "exceed $150.00 per month of verified participation and shall be based on the actual cost to the participant, as reasonably incurred, of transportation by: 1. public bus or rail", [], (.fact "exceed $150.00 per month of verified participation and shall be based on the actual cost to the participant, as reasonably incurred, of transportation by: 1. public bus or rail"), .review, 87472⟩,
  -- or 2. private automobile, by applying the mileage rate currently allowed State employees.
  ⟨.statement, "", .yes, .no, "or 2. private automobile, by applying the mileage rate currently allowed State employees.", [], (.fact "or 2. private automobile, by applying the mileage rate currently allowed State employees."), .nonoperative, 87473⟩,
  -- (c) Verification. A participant shall verify transportation expenses by giving his or her case manager a statement of costs per month indicating mode of transportation.
  ⟨.duty, "Verification. A participant", .yes, .no, "verify transportation expenses by giving his or her case manager a statement of costs per month indicating mode of transportation", [], (.fact "verify transportation expenses by giving his or her case manager a statement of costs per month indicating mode of transportation"), .review, 87474⟩
]
def art6447p1 : Array Rule := #[
  -- Transportation expenses shall be verified whenever income is verified and whenever there is a change in costs or mode of transportation.
  ⟨.duty, "Transportation expenses", (.both (.fact "whenever income is verified") (.fact "whenever there is a change in costs or mode of transportation")), .no, "be verified", [], (.fact "be verified"), .review, 87475⟩
]
def art6447 : Article := ⟨6447,"121 CMR 2.535",(art6447p0 ++ art6447p1)⟩

-- 121 CMR 2.540 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6448p0 : Array Rule := #[
  -- (1) Verification and Determination of Monthly Wages.
  ⟨.statement, "", .yes, .no, "(1) Verification and Determination of Monthly Wages.", [], (.fact "(1) Verification and Determination of Monthly Wages."), .nonoperative, 87476⟩,
  -- Earned income from wages shall be verified at application, whenever there is a change in amount, and at any time a member of the filing unit reports he or she has commenced employment.
  ⟨.duty, "Earned income from wages", (.fact "whenever there is a change in amount, and at any time a member of the filing unit reports he or she has commenced employment"), .no, "be verified at application", [], (.fact "be verified at application"), .review, 87477⟩,
  -- Earned income shall be verified by pay stubs, pay envelopes, a written statement signed by an employer and/or client, or a verbal statement by the employer and/or client.
  ⟨.duty, "Earned income", .yes, .no, "be verified by pay stubs, pay envelopes, a written statement signed by an employer and/or client, or a verbal statement by the employer and/or client", [], (.fact "be verified by pay stubs, pay envelopes, a written statement signed by an employer and/or client, or a verbal statement by the employer and/or client"), .review, 87478⟩,
  -- The verification must show the gross wages (including tips, if applicable) and the number of hours worked.
  ⟨.duty, "The verification", (.fact "if applicable) and the number of hours worked"), .no, "show the gross wages (including tips", [], (.fact "show the gross wages (including tips"), .review, 87479⟩,
  -- (a) If the employee is paid weekly, the average of the four consecutive weeks' pay received prior to the application date shall be multiplied by 4.333 to obtain an average monthly wage.
  ⟨.duty, "the average of the four consecutive weeks' pay received prior to the application date", (.fact "If the employee is paid weekly"), .no, "be multiplied by 4.333 to obtain an average monthly wage", [], (.fact "be multiplied by 4.333 to obtain an average monthly wage"), .review, 87480⟩,
  -- If the filing unit member has worked less than four weeks, any wage information that is available will be used initially, and the figure shall be revised if necessary when four consecutive weeks of wage information is available.
  ⟨.duty, "any wage information", (.both (.fact "If the filing unit member has worked less than four weeks") (.both (.fact "if necessary when four consecutive weeks of wage information is available") (.fact "that is available will be used initially, and the figure"))), .no, "be revised", [⟨"less than four weeks",.lt,4,1,"week"⟩], (.fact "be revised"), .review, 87481⟩,
  -- (b) If the employee is paid bi-weekly, an average of the last two consecutive pay periods shall be multiplied by 2.167 to obtain a monthly figure.
  ⟨.duty, "an average of the last two consecutive pay periods", (.fact "If the employee is paid bi-weekly"), .no, "be multiplied by 2.167 to obtain a monthly figure", [], (.fact "be multiplied by 2.167 to obtain a monthly figure"), .review, 87482⟩,
  -- If the employee is paid twice a month, the last two consecutive pay periods shall be added to obtain a monthly figure.
  ⟨.duty, "the last two consecutive pay periods", (.fact "If the employee is paid twice a month"), .no, "be added to obtain a monthly figure", [], (.fact "be added to obtain a monthly figure"), .review, 87483⟩,
  -- (c) If the employee is paid monthly, the monthly figure shall be used.
  ⟨.duty, "the monthly figure", (.fact "If the employee is paid monthly"), .no, "be used", [], (.fact "be used"), .review, 87484⟩,
  -- (d) If the employee receives a contractual annual salary, the amount to be used is the contractual annual salary divided by 12.
  ⟨.statement, "", .yes, .no, "(d) If the employee receives a contractual annual salary, the amount to be used is the contractual annual salary divided by 12.", [], (.fact "(d) If the employee receives a contractual annual salary, the amount to be used is the contractual annual salary divided by 12."), .nonoperative, 87485⟩,
  -- Verification of the annual salary should be obtained in the form of a signed copy of the contract or a signed letter stating the annual salary to be received.
  ⟨.procedure, "Verification of the annual salary", .yes, .no, "be obtained in the form of a signed copy of the contract or a signed letter stating the annual salary to be received", [], (.fact "be obtained in the form of a signed copy of the contract or a signed letter stating the annual salary to be received"), .review, 87486⟩,
  -- (e) Pay stubs, pay envelopes, or a written statement signed by an employer showing wages paid and the number of hours worked in the year to date may be used to determine an anticipated monthly wage if the number of weeks' pay represented is shown or can be computed.
  ⟨.permission, "Pay stubs, pay envelopes, or a written statement signed by an employer showing wages paid and the number of hours worked in the year to date", (.fact "if the number of weeks' pay represented is shown or can be computed"), .no, "be used to determine an anticipated monthly wage", [], (.fact "be used to determine an anticipated monthly wage"), .review, 87487⟩,
  -- The average weekly earnings derived are multiplied by 4.333 to obtain a monthly figure.
  ⟨.statement, "", .yes, .no, "The average weekly earnings derived are multiplied by 4.333 to obtain a monthly figure.", [], (.fact "The average weekly earnings derived are multiplied by 4.333 to obtain a monthly figure."), .nonoperative, 87488⟩,
  -- (2) Verification and Determination of Self-employment Income.
  ⟨.statement, "", .yes, .no, "(2) Verification and Determination of Self-employment Income.", [], (.fact "(2) Verification and Determination of Self-employment Income."), .nonoperative, 87489⟩,
  -- Self-employment income is verified on a monthly basis by means of business records that show the total amount of income and the total business expenses associated with the gross income earned.
  ⟨.definition, "Self-employment income is verified on a monthly basis by", .yes, .no, "of business records that show the total amount of income and the total business expenses associated with the gross income earned", [], (.fact "of business records that show the total amount of income and the total business expenses associated with the gross income earned"), .review, 87490⟩,
  -- Business expenses may be verified by records of bank deposits, records of wages paid to employees, and Social Security and other taxes paid on, and withheld from those wages, rent receipts, utility payments receipts, bills of lading, receipts for purchase of stock, and Workers' Compensation payment records.
  ⟨.permission, "Business expenses", .yes, .no, "be verified by records of bank deposits, records of wages paid to employees, and Social Security and other taxes paid on, and withheld from those wages, rent receipts, utility payments receipts, bills of lading, receipts for purchase of stock, and Workers' Compensation payment records", [], (.fact "be verified by records of bank deposits, records of wages paid to employees, and Social Security and other taxes paid on, and withheld from those wages, rent receipts, utility payments receipts, bills of lading, receipts for purchase of stock, and Workers' Compensation payment records"), .review, 87491⟩,
  -- (3) Unearned Income. Unearned income shall be verified at application and whenever there is a change in income.
  ⟨.duty, "Unearned Income. Unearned income", (.fact "whenever there is a change in income"), .no, "be verified at application and", [], (.fact "be verified at application and"), .review, 87492⟩,
  -- Income that is received on other than a monthly basis shall be converted to a monthly amount in the same manner as earned income.
  ⟨.duty, "Income", (.fact "that is received on"), (.fact "other than a monthly basis"), "be converted to a monthly amount in the same manner as earned income", [], (.fact "be converted to a monthly amount in the same manner as earned income"), .review, 87493⟩,
  -- Unearned income shall be verified by a copy of the benefit payment check, a copy of a benefit or award letter, retirement fund documents, Social Security benefit statements, a written statement indicating the amount and frequency of the payment from the provider or person making the payment, or information received by ORI or the Case Management Provider from agencies such as the Social Security Administration, Department of Transitional Assistance or Executive Office of Labor and Workforce Development indicating the current amount and frequency of the payment.
  ⟨.duty, "Unearned income", .yes, .no, "be verified by a copy of the benefit payment check, a copy of a benefit or award letter, retirement fund documents, Social Security benefit statements, a written statement indicating the amount and frequency of the payment from the provider or person making the payment, or information received by ORI or the Case Management Provider from agencies such as the Social Security Administration, Department of Transitional Assistance or Executive Office of Labor and Workforce Development indicating the current amount and frequency of the payment", [], (.fact "be verified by a copy of the benefit payment check, a copy of a benefit or award letter, retirement fund documents, Social Security benefit statements, a written statement indicating the amount and frequency of the payment from the provider or person making the payment, or information received by ORI or the Case Management Provider from agencies such as the Social Security Administration, Department of Transitional Assistance or Executive Office of Labor and Workforce Development indicating the current amount and frequency of the payment"), .review, 87494⟩
]
def art6448 : Article := ⟨6448,"121 CMR 2.540",art6448p0⟩

-- 121 CMR 2.545 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6449p0 : Array Rule := #[
  -- If the financial eligibility of the assistance unit cannot be determined because of the failure or refusal of any member of the filing unit to provide information or verification, the entire assistance unit is ineligible, and Refugee Cash Assistance shall be denied or terminated.
  ⟨.ban, "", (.fact "If the financial eligibility of the assistance unit"), .no, "be determined because of the failure or refusal of any member of the filing unit to provide information or verification, the entire assistance unit is ineligible, and Refugee Cash Assistance shall be denied or terminated", [], (.fact "be determined because of the failure or refusal of any member of the filing unit to provide information or verification, the entire assistance unit is ineligible, and Refugee Cash Assistance shall be denied or terminated"), .review, 87495⟩
]
def art6449 : Article := ⟨6449,"121 CMR 2.545",art6449p0⟩

-- 121 CMR 2.550 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6450p0 : Array Rule := #[
  -- Financial eligibility and the grant amount are calculated as follows: Step 1: Identify the earned income of each member of the filing unit, excluding non- countable income.
  ⟨.procedure, "Financial eligibility and the grant amount", .yes, .no, "follows: Step 1: Identify the earned income of each member of the filing unit, excluding non- countable income", [], (.fact "follows: Step 1: Identify the earned income of each member of the filing unit, excluding non- countable income"), .review, 87496⟩,
  -- Step 2: Subtract sequentially from the remaining gross earnings of each member of the filing unit an amount of income equal to:
  ⟨.statement, "", .yes, .no, "Step 2: Subtract sequentially from the remaining gross earnings of each member of the filing unit an amount of income equal to:", [], (.fact "Step 2: Subtract sequentially from the remaining gross earnings of each member of the filing unit an amount of income equal to:"), .nonoperative, 87497⟩,
  -- (a) the $90 work-related expense deduction;
  ⟨.statement, "", .yes, .no, "(a) the $90 work-related expense deduction;", [], (.fact "(a) the $90 work-related expense deduction;"), .nonoperative, 87498⟩,
  -- (b) the $30 and one third disregard;
  ⟨.statement, "", .yes, .no, "(b) the $30 and one third disregard;", [], (.fact "(b) the $30 and one third disregard;"), .nonoperative, 87499⟩,
  -- (c) any allowable dependent care deduction;
  ⟨.statement, "", .yes, .no, "(c) any allowable dependent care deduction;", [], (.fact "(c) any allowable dependent care deduction;"), .nonoperative, 87500⟩,
  -- (d) any allowable transportation expense deduction.
  ⟨.statement, "", .yes, .no, "(d) any allowable transportation expense deduction.", [], (.fact "(d) any allowable transportation expense deduction."), .nonoperative, 87501⟩,
  -- Step 3: Total the countable earned income remaining from the filing unit.
  ⟨.statement, "", .yes, .no, "Step 3: Total the countable earned income remaining from the filing unit.", [], (.fact "Step 3: Total the countable earned income remaining from the filing unit."), .nonoperative, 87502⟩,
  -- Step 4: Total the countable unearned income from the filing unit.
  ⟨.statement, "", .yes, .no, "Step 4: Total the countable unearned income from the filing unit.", [], (.fact "Step 4: Total the countable unearned income from the filing unit."), .nonoperative, 87503⟩,
  -- Step 5: Add the totals from Steps 3 and 4.
  ⟨.statement, "", .yes, .no, "Step 5: Add the totals from Steps 3 and 4.", [], (.fact "Step 5: Add the totals from Steps 3 and 4."), .nonoperative, 87504⟩,
  -- Step 6: Subtract from the Step 5 total the Standard of Assistance for the members of the filing unit who are not in the assistance unit, if any.
  ⟨.statement, "", .yes, .no, "Step 6: Subtract from the Step 5 total the Standard of Assistance for the members of the filing unit who are not in the assistance unit, if any.", [], (.fact "Step 6: Subtract from the Step 5 total the Standard of Assistance for the members of the filing unit who are not in the assistance unit, if any."), .nonoperative, 87505⟩,
  -- Step 7: Subtract the Step 6 result from the Standard of Assistance appropriate to the assistance unit.
  ⟨.statement, "", .yes, .no, "Step 7: Subtract the Step 6 result from the Standard of Assistance appropriate to the assistance unit.", [], (.fact "Step 7: Subtract the Step 6 result from the Standard of Assistance appropriate to the assistance unit."), .nonoperative, 87506⟩,
  -- If the result is less than or equal to zero, the assistance unit is ineligible.
  ⟨.exclusion, "the assistance unit", (.fact "If the result is less than or equal to zero"), .no, "If the result is less than or equal to zero, the assistance unit is ineligible.", [], (.fact "If the result is less than or equal to zero, the assistance unit is ineligible."), .review, 87507⟩,
  -- If the result is greater than zero, the assistance unit is eligible to receive the resulting amount.
  ⟨.right, "the assistance unit", (.fact "If the result is greater than zero"), .no, "to receive the resulting amount", [], (.fact "to receive the resulting amount"), .review, 87508⟩
]
def art6450 : Article := ⟨6450,"121 CMR 2.550",art6450p0⟩

-- 121 CMR 2.555 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6451p0 : Array Rule := #[
  -- The figures in the Standard of Assistance Table are the maximum amounts that an assistance unit may receive as monthly Refugee Cash Assistance.
  ⟨.permission, "The figures in the Standard of Assistance Table are the maximum amounts", (.fact "that an assistance unit"), .no, "receive as monthly Refugee Cash Assistance", [], (.fact "receive as monthly Refugee Cash Assistance"), .review, 87509⟩,
  -- Assistance Unit Size Amount 1 $428.00 2 531.00 3 633.00 4 731.00 5 832.00 6 936.00 7 1,037.00 8 1,137.00 9 1,237.00 10 1,338.00 Increment 105.00
  ⟨.statement, "", .yes, .no, "Assistance Unit Size Amount 1 $428.00 2 531.00 3 633.00 4 731.00 5 832.00 6 936.00 7 1,037.00 8 1,137.00 9 1,237.00 10 1,338.00 Increment 105.00", [], (.fact "Assistance Unit Size Amount 1 $428.00 2 531.00 3 633.00 4 731.00 5 832.00 6 936.00 7 1,037.00 8 1,137.00 9 1,237.00 10 1,338.00 Increment 105.00"), .nonoperative, 87510⟩
]
def art6451 : Article := ⟨6451,"121 CMR 2.555",art6451p0⟩

-- 121 CMR 2.560 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6452p0 : Array Rule := #[
  -- Income-in-kind is income other than cash provided to the assistance unit.
  ⟨.statement, "", .yes, .no, "Income-in-kind is income other than cash provided to the assistance unit.", [], (.fact "Income-in-kind is income other than cash provided to the assistance unit."), .nonoperative, 87511⟩,
  -- It may consist of free shelter, free utilities, or free food.
  ⟨.permission, "It", .yes, .no, "consist of free shelter, free utilities, or free food", [], (.fact "consist of free shelter, free utilities, or free food"), .review, 87512⟩,
  -- If the actual entire cost of any of these items is provided to the assistance unit, the following values shall be given to them as income.
  ⟨.duty, "the following values", (.fact "If the actual entire cost of any of these items is provided to the assistance unit"), .no, "be given to them as income", [], (.fact "be given to them as income"), .review, 87513⟩,
  -- Table of Monthly Values For Income-in-kind Income-in-Kind Value per Assistance Unit Rent or Mortgage, Unheated Facility $102.00 per month Rent or Mortgage, Heated Facility 126.30 per month Fuel 27.90 per month Utilities 18.60 per month Food (Individual) 41.80 per month
  ⟨.statement, "", .yes, .no, "Table of Monthly Values For Income-in-kind Income-in-Kind Value per Assistance Unit Rent or Mortgage, Unheated Facility $102.00 per month Rent or Mortgage, Heated Facility 126.30 per month Fuel 27.90 per month Utilities 18.60 per month Food (Individual) 41.80 per month", [], (.fact "Table of Monthly Values For Income-in-kind Income-in-Kind Value per Assistance Unit Rent or Mortgage, Unheated Facility $102.00 per month Rent or Mortgage, Heated Facility 126.30 per month Fuel 27.90 per month Utilities 18.60 per month Food (Individual) 41.80 per month"), .nonoperative, 87514⟩
]
def art6452 : Article := ⟨6452,"121 CMR 2.560",art6452p0⟩

-- 121 CMR 2.565 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6453p0 : Array Rule := #[
  -- Refugee Cash Assistance grants are paid in semi-monthly checks.
  ⟨.statement, "", .yes, .no, "Refugee Cash Assistance grants are paid in semi-monthly checks.", [], (.fact "Refugee Cash Assistance grants are paid in semi-monthly checks."), .nonoperative, 87515⟩
]
def art6453 : Article := ⟨6453,"121 CMR 2.565",art6453p0⟩

-- 121 CMR 2.600 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6454p0 : Array Rule := #[
  -- Case Management Providers are responsible for the determination of initial and continuing eligibility.
  ⟨.statement, "", .yes, .no, "Case Management Providers are responsible for the determination of initial and continuing eligibility.", [], (.fact "Case Management Providers are responsible for the determination of initial and continuing eligibility."), .nonoperative, 87516⟩,
  -- Refugees shall cooperate in this process as a condition of eligibility.
  ⟨.duty, "Refugees", .yes, .no, "cooperate in this process as a condition of eligibility", [], (.fact "cooperate in this process as a condition of eligibility"), .draft, 87517⟩,
  -- The application process consists of the tasks that determine the eligibility of an MRRP applicant.
  ⟨.statement, "", .yes, .no, "The application process consists of the tasks that determine the eligibility of an MRRP applicant.", [], (.fact "The application process consists of the tasks that determine the eligibility of an MRRP applicant."), .nonoperative, 87518⟩,
  -- These tasks begin with the filing of an application and end with a final decision on the application.
  ⟨.statement, "", .yes, .no, "These tasks begin with the filing of an application and end with a final decision on the application.", [], (.fact "These tasks begin with the filing of an application and end with a final decision on the application."), .nonoperative, 87519⟩
]
def art6454 : Article := ⟨6454,"121 CMR 2.600",art6454p0⟩

-- 121 CMR 2.605 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6455p0 : Array Rule := #[
  -- (1) The Case Management Provider that initially resettles the refugee through the Reception and Placement process, or completes the MRRP application for other program eligible populations, shall continue to serve as the Case Management Provider for the refugee as long as the refugee resides within the area the Provider serves.
  ⟨.duty, "The Case Management Provider", (.fact "that initially resettles the refugee through the Reception and Placement process, or completes the MRRP application for other program eligible populations"), .no, "continue to serve as the Case Management Provider for the refugee as long as the refugee resides within the area the Provider serves", [], (.fact "continue to serve as the Case Management Provider for the refugee as long as the refugee resides within the area the Provider serves"), .review, 87520⟩,
  -- However, the initial Provider may request that ORI reassign the case to a more geographically accessible provider, and upon ORI consultation with the two providers, ORI may designate the more geographically accessible Provider to serve the refugee.
  ⟨.permission, "However, the initial Provider", (.fact "upon ORI consultation with the two providers, ORI may designate the more geographically accessible Provider to serve the refugee"), .no, "request that ORI reassign the case to a more geographically accessible provider, and", [], (.fact "request that ORI reassign the case to a more geographically accessible provider, and"), .review, 87521⟩,
  -- (2) If a refugee moves outside the area served by his or her Case Management Provider, the Provider must notify ORI, as well as the Case Management Provider providing services in the new area, which shall be responsible for serving the refugee.
  ⟨.duty, "the Provider", (.fact "If a refugee moves outside the area served by his or her Case Management Provider"), .no, "notify ORI, as well as the Case Management Provider providing services in the new area, which shall be responsible for serving the refugee", [], (.fact "notify ORI, as well as the Case Management Provider providing services in the new area, which shall be responsible for serving the refugee"), .review, 87522⟩,
  -- If there is more than one Case Management Provider serving the new area, ORI shall assign a Case Management Provider to serve the refugee.
  ⟨.duty, "ORI", (.fact "If there is more than one Case Management Provider serving the new area"), .no, "assign a Case Management Provider to serve the refugee", [], (.fact "assign a Case Management Provider to serve the refugee"), .draft, 87523⟩,
  -- (3) Case Management Providers shall notify ORI whenever a refugee not initially resettled by the Provider, inquires about receiving services from the Provider and the Provider cannot serve the refugee.
  ⟨.duty, "Case Management Providers", (.fact "whenever a refugee not initially resettled by the Provider, inquires about receiving services from the Provider and the Provider cannot serve the refugee"), .no, "notify ORI", [], (.fact "notify ORI"), .review, 87524⟩
]
def art6455 : Article := ⟨6455,"121 CMR 2.605",art6455p0⟩

-- 121 CMR 2.610 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6456p0 : Array Rule := #[
  -- (1) The Case Management Provider shall complete the refugee's MRRP application within the first five days following the date of the refugee's first contact with the Case Management Provider.
  ⟨.duty, "The Case Management Provider", .yes, .no, "complete the refugee's MRRP application within the first five days following the date of the refugee's first contact with the Case Management Provider", [], (.fact "complete the refugee's MRRP application within the first five days following the date of the refugee's first contact with the Case Management Provider"), .review, 87525⟩,
  -- The Case Management Provider shall mail or give to the applicant a written determination of eligibility within five working days of receiving all necessary verifications.
  ⟨.duty, "The Case Management Provider", .yes, .no, "mail or give to the applicant a written determination of eligibility within five working days of receiving all necessary verifications", [⟨"within five working days",.le,5,1,"working day"⟩], (.fact "mail or give to the applicant a written determination of eligibility within five working days of receiving all necessary verifications"), .review, 87526⟩,
  -- (2) The period for which a refugee may be provided benefits and services under the Massachusetts Refugee Resettlement Program, including Refugee Cash Assistance and Refugee Medical Assistance, begins with the date the MRRP application is filed.
  ⟨.permission, "The period for", (.fact "which a refugee"), .no, "be provided benefits and services under the Massachusetts Refugee Resettlement Program, including Refugee Cash Assistance and Refugee Medical Assistance, begins with the date the MRRP application is filed", [], (.fact "be provided benefits and services under the Massachusetts Refugee Resettlement Program, including Refugee Cash Assistance and Refugee Medical Assistance, begins with the date the MRRP application is filed"), .review, 87527⟩,
  -- See 121 CMR 2.615(2)(a). If the initial Refugee Cash Assistance benefit is issued within 31 days of the date of application, ORI shall be considered to have met its application time standards.
  ⟨.construction, "See 121 CMR 2.615(2)(a). ORI", (.fact "If the initial Refugee Cash Assistance benefit is issued within 31 days of the date of application"), .no, "be considered to have met its application time standards", [⟨"within 31 days",.le,31,1,"day"⟩], (.fact "be considered to have met its application time standards"), .review, 87528⟩,
  -- (3) Emergency Payments. An emergency payment shall not exceed $100 or 50% of the anticipated amount of the refugee's next Refugee Cash Assistance payment, whichever is smaller.
  ⟨.ban, "Emergency Payments. An emergency payment", .yes, .no, "exceed $100 or 50% of the anticipated amount of the refugee's next Refugee Cash Assistance payment, whichever is smaller", [⟨"shall not exceed $100",.le,100,1,"dollar"⟩], (.fact "exceed $100 or 50% of the anticipated amount of the refugee's next Refugee Cash Assistance payment, whichever is smaller"), .review, 87529⟩,
  -- It shall be issued within one working day of the time the refugee establishes his or her eligibility for the payment.
  ⟨.duty, "It", .yes, .no, "be issued within one working day of the time the refugee establishes his or her eligibility for the payment", [⟨"within one working day",.le,1,1,"working day"⟩], (.fact "be issued within one working day of the time the refugee establishes his or her eligibility for the payment"), .review, 87530⟩,
  -- The refugee shall acknowledge in writing that the payment will be deducted from his or her next Refugee Cash Assistance payment.
  ⟨.duty, "The refugee", .yes, .no, "acknowledge in writing that the payment will be deducted from his or her next Refugee Cash Assistance payment", [], (.fact "acknowledge in writing that the payment will be deducted from his or her next Refugee Cash Assistance payment"), .review, 87531⟩,
  -- It shall be issued with the specific approval of ORI only when a refugee has urgent needs that cannot wait for the normal issuance of a check and only in the following circumstances:
  ⟨.duty, "It", (.fact "when a refugee has urgent needs that cannot wait for the normal issuance of a check and only in the following circumstances"), .no, "be issued with the specific approval of ORI only", [], (.fact "be issued with the specific approval of ORI only"), .review, 87532⟩,
  -- (a) A refugee's check has been lost or stolen;
  ⟨.statement, "", .yes, .no, "(a) A refugee's check has been lost or stolen;", [], (.fact "(a) A refugee's check has been lost or stolen;"), .nonoperative, 87533⟩,
  -- (b) A refugee has suddenly lost a job without notice and is eligible for Refugee Cash Assistance;
  ⟨.right, "A refugee has suddenly lost a job without notice and", .yes, .no, "for Refugee Cash Assistance", [], (.fact "for Refugee Cash Assistance"), .review, 87534⟩,
  -- or (c) An RCA eligible applicant, not receiving services under the Resettlement and Placement Program, has no other resources and requires immediate assistance before the next scheduled RCA pay date.
  ⟨.statement, "", .yes, .no, "or (c) An RCA eligible applicant, not receiving services under the Resettlement and Placement Program, has no other resources and requires immediate assistance before the next scheduled RCA pay date.", [], (.fact "or (c) An RCA eligible applicant, not receiving services under the Resettlement and Placement Program, has no other resources and requires immediate assistance before the next scheduled RCA pay date."), .nonoperative, 87535⟩
]
def art6456 : Article := ⟨6456,"121 CMR 2.610",art6456p0⟩

-- 121 CMR 2.615 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6457p0 : Array Rule := #[
  -- (1) Right to Apply. Every person has the right, and shall be given the opportunity, to apply for MRRP without delay.
  ⟨.duty, "Right to Apply. Every person has the right, and", .yes, .no, "be given the opportunity, to apply for MRRP without delay", [], (.fact "be given the opportunity, to apply for MRRP without delay"), .review, 87536⟩,
  -- Individuals who inquire about assistance shall be given information about MRRP.
  ⟨.duty, "Individuals", (.fact "who inquire about assistance"), .no, "be given information about MRRP", [], (.fact "be given information about MRRP"), .review, 87537⟩,
  -- The Case Management Provider must accept for decision all applications for MRRP even if a given applicant appears to be ineligible.
  ⟨.duty, "The Case Management Provider", (.fact "if a given applicant appears to be ineligible"), .no, "accept for decision all applications for MRRP even", [], (.fact "accept for decision all applications for MRRP even"), .draft, 87538⟩,
  -- (2) Definitions. (a) An application is a signed and dated request for assistance on a form prescribed by ORI.
  ⟨.statement, "", .yes, .no, "(2) Definitions. (a) An application is a signed and dated request for assistance on a form prescribed by ORI.", [], (.fact "(2) Definitions. (a) An application is a signed and dated request for assistance on a form prescribed by ORI."), .nonoperative, 87539⟩,
  -- The application is filed when the applicant signs and dates the prescribed form.
  ⟨.statement, "", .yes, .no, "The application is filed when the applicant signs and dates the prescribed form.", [], (.fact "The application is filed when the applicant signs and dates the prescribed form."), .nonoperative, 87540⟩,
  -- The case manager and the applicant complete the application together.
  ⟨.statement, "", .yes, .no, "The case manager and the applicant complete the application together.", [], (.fact "The case manager and the applicant complete the application together."), .nonoperative, 87541⟩,
  -- (b) An inquiry is a request for information about MRRP or its eligibility requirements.
  ⟨.statement, "", .yes, .no, "(b) An inquiry is a request for information about MRRP or its eligibility requirements.", [], (.fact "(b) An inquiry is a request for information about MRRP or its eligibility requirements."), .nonoperative, 87542⟩,
  -- An inquiry may result in an application, referral to another Refugee Resettlement Agency, or no further action.
  ⟨.permission, "An inquiry", .yes, .no, "result in an application, referral to another Refugee Resettlement Agency, or no further action", [], (.fact "result in an application, referral to another Refugee Resettlement Agency, or no further action"), .review, 87543⟩,
  -- (3) Activities to be Completed Within 24 Hours.
  ⟨.statement, "", .yes, .no, "(3) Activities to be Completed Within 24 Hours.", [], (.fact "(3) Activities to be Completed Within 24 Hours."), .nonoperative, 87544⟩,
  -- If the Case Management Provider cannot complete the application form within 24 hours of filing, excluding weekends and holidays, the Case Management Provider shall within 24 hours, complete the following activities:
  ⟨.ban, "", (.fact "If the Case Management Provider"), .no, "complete the application form within 24 hours of filing, excluding weekends and holidays, the Case Management Provider shall within 24 hours, complete the following activities", [⟨"within 24 hours",.le,24,1,"hour"⟩], (.fact "complete the application form within 24 hours of filing, excluding weekends and holidays, the Case Management Provider shall within 24 hours, complete the following activities"), .review, 87545⟩,
  -- (a) Log the case in the Case Management Provider's records.
  ⟨.statement, "", .yes, .no, "(a) Log the case in the Case Management Provider's records.", [], (.fact "(a) Log the case in the Case Management Provider's records."), .nonoperative, 87546⟩,
  -- Logging includes recording the applicant's name, address, telephone number, and the date on which the application for assistance was filed;
  ⟨.inclusion, "Logging", .yes, .no, "recording the applicant's name, address, telephone number, and the date on which the application for assistance was filed", [], (.fact "recording the applicant's name, address, telephone number, and the date on which the application for assistance was filed"), .review, 87547⟩,
  -- and (b) Orally inform the applicant of the steps that he or she must take to complete the application and of the general verification requirements, and give the applicant a written list of verifications known to be missing at the time.
  ⟨.duty, "and (b) Orally inform the applicant of the steps", (.fact "that he or she"), .no, "take to complete the application and of the general verification requirements, and give the applicant a written list of verifications known to be missing at the time", [], (.fact "take to complete the application and of the general verification requirements, and give the applicant a written list of verifications known to be missing at the time"), .review, 87548⟩
]
def art6457 : Article := ⟨6457,"121 CMR 2.615",art6457p0⟩

-- 121 CMR 2.620 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6458p0 : Array Rule := #[
  -- (1) Completion of Forms. The ORI Application for the Massachusetts Refugee Resettlement Program (MRRP) is the form for the determination of initial eligibility.
  ⟨.statement, "", .yes, .no, "(1) Completion of Forms. The ORI Application for the Massachusetts Refugee Resettlement Program (MRRP) is the form for the determination of initial eligibility.", [], (.fact "(1) Completion of Forms. The ORI Application for the Massachusetts Refugee Resettlement Program (MRRP) is the form for the determination of initial eligibility."), .nonoperative, 87549⟩,
  -- The Case Management Provider is responsible for the completion of the form which is then signed by both the case manager and the applicant.
  ⟨.statement, "", .yes, .no, "The Case Management Provider is responsible for the completion of the form which is then signed by both the case manager and the applicant.", [], (.fact "The Case Management Provider is responsible for the completion of the form which is then signed by both the case manager and the applicant."), .nonoperative, 87550⟩,
  -- The Case Management Provider is responsible for accurately recording the information provided by the applicant.
  ⟨.statement, "", .yes, .no, "The Case Management Provider is responsible for accurately recording the information provided by the applicant.", [], (.fact "The Case Management Provider is responsible for accurately recording the information provided by the applicant."), .nonoperative, 87551⟩,
  -- (2) Identification of the Applicant.
  ⟨.statement, "", .yes, .no, "(2) Identification of the Applicant.", [], (.fact "(2) Identification of the Applicant."), .nonoperative, 87552⟩,
  -- The Case Management Provider must establish the identity of the applicant unless it served as the Reception and Placement agency.
  ⟨.duty, "The Case Management Provider", .yes, (.fact "unless it served as the Reception and Placement agency"), "establish the identity of the applicant", [], (.fact "establish the identity of the applicant"), .review, 87553⟩,
  -- Proof of identity may be biographical data received from the U.S.
  ⟨.permission, "Proof of identity", .yes, .no, "be biographical data received from the U.S", [], (.fact "be biographical data received from the U.S"), .review, 87554⟩,
  -- Department of State, U.S. Citizenship and Immigration Services documents, a driver's license, marriage license, employment papers, or an affidavit from a third party who has first-hand knowledge of the applicant, if the applicant has demonstrated that he or she has tried unsuccessfully to obtain other documentation.
  ⟨.statement, "", .yes, .no, "Department of State, U.S. Citizenship and Immigration Services documents, a driver's license, marriage license, employment papers, or an affidavit from a third party who has first-hand knowledge of the applicant, if the applicant has demonstrated that he or she has tried unsuccessfully to obtain other documentation.", [], (.fact "Department of State, U.S. Citizenship and Immigration Services documents, a driver's license, marriage license, employment papers, or an affidavit from a third party who has first-hand knowledge of the applicant, if the applicant has demonstrated that he or she has tried unsuccessfully to obtain other documentation."), .nonoperative, 87555⟩,
  -- (3) Development of Other Benefits.
  ⟨.statement, "", .yes, .no, "(3) Development of Other Benefits.", [], (.fact "(3) Development of Other Benefits."), .nonoperative, 87556⟩,
  -- (a) TAFDC and SSI. The Case Management Provider shall refer an applicant who appears to be eligible for SSI or TAFDC to the Social Security Administration or the Massachusetts Department of Transitional Assistance, respectively.
  ⟨.duty, "TAFDC and SSI. The Case Management Provider", .yes, .no, "refer an applicant who appears to be eligible for SSI or TAFDC to the Social Security Administration or the Massachusetts Department of Transitional Assistance, respectively", [], (.fact "refer an applicant who appears to be eligible for SSI or TAFDC to the Social Security Administration or the Massachusetts Department of Transitional Assistance, respectively"), .review, 87557⟩,
  -- (121 CMR 2.450 and 2.460). (b) Medicaid (referred to as MassHealth in Massachusetts).
  ⟨.statement, "", .yes, .no, "(121 CMR 2.450 and 2.460). (b) Medicaid (referred to as MassHealth in Massachusetts).", [], (.fact "(121 CMR 2.450 and 2.460). (b) Medicaid (referred to as MassHealth in Massachusetts)."), .nonoperative, 87558⟩,
  -- The Case Management Provider shall refer all non-TAFDC eligible refugees to Medicaid Certified Enrollment centers for intake and enrollment in MassHealth.
  ⟨.duty, "The Case Management Provider", .yes, .no, "refer all non-TAFDC eligible refugees to Medicaid Certified Enrollment centers for intake and enrollment in MassHealth", [], (.fact "refer all non-TAFDC eligible refugees to Medicaid Certified Enrollment centers for intake and enrollment in MassHealth"), .review, 87559⟩,
  -- (c) If a refugee is not eligible for MassHealth, the Case Management Provider shall complete the Refugee Medical Assistance (RMA) application and submit it to MassHealth for processing and enrollment of the refugee in the RMA program.
  ⟨.duty, "the Case Management Provider", (.fact "If a refugee is not eligible for MassHealth"), .no, "complete the Refugee Medical Assistance (RMA) application and submit it to MassHealth for processing and enrollment of the refugee in the RMA program", [], (.fact "complete the Refugee Medical Assistance (RMA) application and submit it to MassHealth for processing and enrollment of the refugee in the RMA program"), .review, 87560⟩,
  -- (d) Supplemental Nutritional Assistance program (SNAP).
  ⟨.statement, "", .yes, .no, "(d) Supplemental Nutritional Assistance program (SNAP).", [], (.fact "(d) Supplemental Nutritional Assistance program (SNAP)."), .nonoperative, 87561⟩,
  -- The Case Management Provider shall refer the refugee to the Massachusetts Department of Transitional Assistance to apply for SNAP.
  ⟨.duty, "The Case Management Provider", .yes, .no, "refer the refugee to the Massachusetts Department of Transitional Assistance to apply for SNAP", [], (.fact "refer the refugee to the Massachusetts Department of Transitional Assistance to apply for SNAP"), .draft, 87562⟩,
  -- (e) Other Programs. The Case Management Provider shall inform the refugee of other programs for which he or she may be eligible, such as Fuel Assistance, Emergency Assistance, and Housing Assistance.
  ⟨.duty, "Other Programs. The Case Management Provider", .yes, .no, "inform the refugee of other programs for which he or she may be eligible, such as Fuel Assistance, Emergency Assistance, and Housing Assistance", [], (.fact "inform the refugee of other programs for which he or she may be eligible, such as Fuel Assistance, Emergency Assistance, and Housing Assistance"), .review, 87563⟩,
  -- The Case Management Provider shall refer the refugee to agencies responsible for the delivery of such services and provide whatever verifications the Case Management Provider has that will assist the refugee to obtain any benefits that may be available.
  ⟨.duty, "The Case Management Provider", .yes, .no, "refer the refugee to agencies responsible for the delivery of such services and provide whatever verifications the Case Management Provider has that will assist the refugee to obtain any benefits that may be available", [], (.fact "refer the refugee to agencies responsible for the delivery of such services and provide whatever verifications the Case Management Provider has that will assist the refugee to obtain any benefits that may be available"), .review, 87564⟩,
  -- (4) Explanation of Rights and Responsibilities.
  ⟨.statement, "", .yes, .no, "(4) Explanation of Rights and Responsibilities.", [], (.fact "(4) Explanation of Rights and Responsibilities."), .nonoperative, 87565⟩,
  -- The Case Management Provider shall inform the applicant at the time of application of the rights and responsibilities associated with the MRRP Program.
  ⟨.duty, "The Case Management Provider", .yes, .no, "inform the applicant at the time of application of the rights and responsibilities associated with the MRRP Program", [], (.fact "inform the applicant at the time of application of the rights and responsibilities associated with the MRRP Program"), .review, 87566⟩,
  -- The applicant shall sign an acknowledgement of his or her rights and responsibilities.
  ⟨.duty, "The applicant", .yes, .no, "sign an acknowledgement of his or her rights and responsibilities", [], (.fact "sign an acknowledgement of his or her rights and responsibilities"), .review, 87567⟩,
  -- (5) Verification of Information. Verification is the validation of written or oral statements, in order of preference, by means of documentation, third party contacts, and self-declarations by the applicant or participant.
  ⟨.definition, "Verification of Information. Verification is the validation of written or oral statements, in order of preference, by", .yes, .no, "of documentation, third party contacts, and self-declarations by the applicant or participant", [], (.fact "of documentation, third party contacts, and self-declarations by the applicant or participant"), .review, 87568⟩,
  -- Self-declarations may never be used to verify refugee status, date of entry, or participation in activities that are required under a Family Self-sufficiency Plan.
  ⟨.permission, "Self-declarations", .yes, .no, "never be used to verify refugee status, date of entry, or participation in activities that are required under a Family Self-sufficiency Plan", [], (.fact "never be used to verify refugee status, date of entry, or participation in activities that are required under a Family Self-sufficiency Plan"), .review, 87569⟩,
  -- Documentation that is part of the R&P record that verifies information submitted by the applicant or participant shall be considered sufficient verification of an eligibility factor.
  ⟨.construction, "Documentation", (.fact "that is part of the R&P record that verifies information submitted by the applicant or participant"), .no, "be considered sufficient verification of an eligibility factor", [], (.fact "be considered sufficient verification of an eligibility factor"), .review, 87570⟩,
  -- The applicant or participant may submit additional documentation to challenge the accuracy of the information.
  ⟨.permission, "The applicant or participant", .yes, .no, "submit additional documentation to challenge the accuracy of the information", [], (.fact "submit additional documentation to challenge the accuracy of the information"), .draft, 87571⟩,
  -- In addition to identity, income and the factors listed in 121 CMR 2.400 through 2.490, the following eligibility factors must be verified at application:
  ⟨.duty, "In addition to identity, income and the factors listed in 121 CMR 2.400 through 2.490, the following eligibility factors", .yes, .no, "be verified at application", [], (.fact "be verified at application"), .review, 87572⟩
]
def art6458p1 : Array Rule := #[
  -- (a) Date of Birth; (b) Family Relationship;
  ⟨.statement, "", .yes, .no, "(a) Date of Birth; (b) Family Relationship;", [], (.fact "(a) Date of Birth; (b) Family Relationship;"), .nonoperative, 87573⟩,
  -- and (c) Date of Entry. See 121 CMR 2.425.
  ⟨.statement, "", .yes, .no, "and (c) Date of Entry. See 121 CMR 2.425.", [], (.fact "and (c) Date of Entry. See 121 CMR 2.425."), .nonoperative, 87574⟩,
  -- The Case Management Provider shall require verification of factors not listed above when the information available to it is contradictory, inconsistent or incomplete, or when it determines that verification is necessary to ensure efficient administration of MRRP.
  ⟨.duty, "The Case Management Provider", (.either (.fact "when the information available to it is contradictory, inconsistent or incomplete,") (.fact "when it determines that verification is necessary to ensure efficient administration of MRRP")), .no, "require verification of factors not listed above", [], (.fact "require verification of factors not listed above"), .review, 87575⟩,
  -- (6) Releasing Information to Other Case Management Providers.
  ⟨.statement, "", .yes, .no, "(6) Releasing Information to Other Case Management Providers.", [], (.fact "(6) Releasing Information to Other Case Management Providers."), .nonoperative, 87576⟩,
  -- If the Case Management Provider is not the Resettlement Agency that initially resettled the refugee, the Case Management Provider shall notify the Resettlement Agency that the refugee has applied for refugee cash assistance and/or is receiving MRRP services.
  ⟨.duty, "the Case Management Provider", (.fact "If the Case Management Provider is not the Resettlement Agency that initially resettled the refugee"), .no, "notify the Resettlement Agency that the refugee has applied for refugee cash assistance and/or is receiving MRRP services", [], (.fact "notify the Resettlement Agency that the refugee has applied for refugee cash assistance and/or is receiving MRRP services"), .review, 87577⟩
]
def art6458 : Article := ⟨6458,"121 CMR 2.620",(art6458p0 ++ art6458p1)⟩

-- 121 CMR 2.625 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6459p0 : Array Rule := #[
  -- The Case Management Provider may receive most verifications via biographical data provided to it by the U.S.
  ⟨.permission, "The Case Management Provider", .yes, .no, "receive most verifications via biographical data provided to it by the U.S", [], (.fact "receive most verifications via biographical data provided to it by the U.S"), .draft, 87578⟩,
  -- Department of State as part of Reception and Placement process.
  ⟨.statement, "", .yes, .no, "Department of State as part of Reception and Placement process.", [], (.fact "Department of State as part of Reception and Placement process."), .nonoperative, 87579⟩,
  -- When verifications are not available from Reception and Placement documents, unless otherwise specified, the following in order of preference, may be used as verification.
  ⟨.permission, "the following in order of preference", (.fact "When verifications are not available from Reception and Placement documents"), (.fact "unless otherwise specified"), "be used as verification", [], (.fact "be used as verification"), .review, 87580⟩,
  -- Refugee status must be verified in accord with 121 CMR 2.420.
  ⟨.duty, "Refugee status", .yes, .no, "be verified in accord with 121 CMR 2.420", [], (.fact "be verified in accord with 121 CMR 2.420"), .review, 87581⟩,
  -- (1) Original Documents. When the verification is an original document, a clear and legible photocopy of the document shall be made, if possible.
  ⟨.duty, "Original Documents. a clear and legible photocopy of the document", (.both (.fact "When the verification is an original document") (.fact "if possible")), .no, "be made", [], (.fact "be made"), .review, 87582⟩,
  -- If circumstances prevent the photocopying of a document and a copy is not available, the Case Management Provider shall record in the case record the date and source of the document, a summary of its contents and the date the summary was made.
  ⟨.duty, "the Case Management Provider", (.fact "If circumstances prevent the photocopying of a document and a copy is not available"), .no, "record in the case record the date and source of the document, a summary of its contents and the date the summary was made", [], (.fact "record in the case record the date and source of the document, a summary of its contents and the date the summary was made"), .review, 87583⟩,
  -- The case manager shall date and sign the description.
  ⟨.duty, "The case manager", .yes, .no, "date and sign the description", [], (.fact "date and sign the description"), .review, 87584⟩,
  -- A photocopy should be obtained as soon as possible.
  ⟨.procedure, "A photocopy", .yes, .no, "be obtained as soon as possible", [], (.fact "be obtained as soon as possible"), .review, 87585⟩,
  -- The applicant or participant shall be permitted to keep the original document.
  ⟨.duty, "The applicant or participant", .yes, .no, "be permitted to keep the original document", [], (.fact "be permitted to keep the original document"), .review, 87586⟩,
  -- (2) Collateral Contact. Third-party contact is verbal or written confirmation of an applicant or participant's circumstances by a third party, and it may be used to verify certain types of information.
  ⟨.permission, "Collateral Contact. Third-party contact is verbal or written confirmation of an applicant or participant's circumstances by a third party, and it", .yes, .no, "be used to verify certain types of information", [], (.fact "be used to verify certain types of information"), .review, 87587⟩,
  -- The Case Management Provider shall obtain written consent from the applicant or participant for each contact, except as specified in 121 CMR 2.625(4): Information from Government Sources and Banks and except for information from MRRP providers serving the applicant or participant.
  ⟨.duty, "The Case Management Provider", .yes, (.fact "except as specified in 121 CMR 2.625(4): Information from Government Sources and Banks and except for information from MRRP providers serving the applicant or participant"), "obtain written consent from the applicant or participant for each contact", [], (.fact "obtain written consent from the applicant or participant for each contact"), .review, 87588⟩,
  -- If the applicant or participant refuses to allow ORI to verify information by contacting a third party, assistance shall be denied, terminated, or reduced unless the applicant or participant provides alternative verification.
  ⟨.duty, "assistance", (.fact "If the applicant or participant refuses to allow ORI to verify information by contacting a third party"), (.fact "unless the applicant or participant provides alternative verification"), "be denied, terminated, or reduced", [], (.fact "be denied, terminated, or reduced"), .review, 87589⟩,
  -- Statements from third parties may be accepted in person, through the mail, and over the phone.
  ⟨.permission, "Statements from third parties", .yes, .no, "be accepted in person, through the mail, and over the phone", [], (.fact "be accepted in person, through the mail, and over the phone"), .review, 87590⟩,
  -- The Case Management Provider shall evaluate the acceptability of the statement as verification of the particular information.
  ⟨.duty, "The Case Management Provider", .yes, .no, "evaluate the acceptability of the statement as verification of the particular information", [], (.fact "evaluate the acceptability of the statement as verification of the particular information"), .draft, 87591⟩,
  -- The Case Management Provider shall record in the case record the date on which the statement was made, the information, the name, address, telephone number, and position of the person making the statement.
  ⟨.duty, "The Case Management Provider", .yes, .no, "record in the case record the date on which the statement was made, the information, the name, address, telephone number, and position of the person making the statement", [], (.fact "record in the case record the date on which the statement was made, the information, the name, address, telephone number, and position of the person making the statement"), .review, 87592⟩,
  -- (3) Self-declaration. A self-declaration is a written statement of fact that may be given by the applicant or participant or by a third party who has first-hand knowledge of the circumstances of the applicant or participant.
  ⟨.permission, "Self-declaration. A self-declaration is a written statement of fact", (.fact "that"), .no, "be given by the applicant or participant or by a third party who has first-hand knowledge of the circumstances of the applicant or participant", [], (.fact "be given by the applicant or participant or by a third party who has first-hand knowledge of the circumstances of the applicant or participant"), .review, 87593⟩,
  -- When the applicant or participant and the case manager have taken all necessary steps to obtain through third party contact documentary evidence, and it is not available, a self-declaration may be accepted as verification of the following eligibility factors:
  ⟨.permission, "and it is not available, a self-declaration", (.fact "When the applicant or participant and the case manager have taken all necessary steps to obtain through third party contact documentary evidence"), .no, "be accepted as verification of the following eligibility factors", [], (.fact "be accepted as verification of the following eligibility factors"), .review, 87594⟩,
  -- (a) Date of Birth; (b) Family Relationship;
  ⟨.statement, "", .yes, .no, "(a) Date of Birth; (b) Family Relationship;", [], (.fact "(a) Date of Birth; (b) Family Relationship;"), .nonoperative, 87595⟩,
  -- and (c) Factors otherwise specified in 121 CMR 2.000.
  ⟨.statement, "", .yes, .no, "and (c) Factors otherwise specified in 121 CMR 2.000.", [], (.fact "and (c) Factors otherwise specified in 121 CMR 2.000."), .nonoperative, 87596⟩,
  -- (4) Information from Government Sources and Banks.
  ⟨.statement, "", .yes, .no, "(4) Information from Government Sources and Banks.", [], (.fact "(4) Information from Government Sources and Banks."), .nonoperative, 87597⟩,
  -- The Case Management Provider shall inform the applicant or participant that the Case Management Provider and ORI may request information from other sources for purposes of verifying eligibility.
  ⟨.duty, "The Case Management Provider", .yes, .no, "inform the applicant or participant that the Case Management Provider and ORI may request information from other sources for purposes of verifying eligibility", [], (.fact "inform the applicant or participant that the Case Management Provider and ORI may request information from other sources for purposes of verifying eligibility"), .review, 87598⟩,
  -- These include, but are not limited to, banks and other financial institutions, the Massachusetts Executive Office of Labor and Workforce Development, the Registry of Motor Vehicles, the Bureau of Vital Statistics, the Department of Revenue, the Bureau of Special Investigations, the Internal Revenue Service, the Social Security Administration, the U.S.
  ⟨.inclusion, "These", .yes, .no, "but are not limited to, banks and other financial institutions, the Massachusetts Executive Office of Labor and Workforce Development, the Registry of Motor Vehicles, the Bureau of Vital Statistics, the Department of Revenue, the Bureau of Special Investigations, the Internal Revenue Service, the Social Security Administration, the U.S", [], (.fact "but are not limited to, banks and other financial institutions, the Massachusetts Executive Office of Labor and Workforce Development, the Registry of Motor Vehicles, the Bureau of Vital Statistics, the Department of Revenue, the Bureau of Special Investigations, the Internal Revenue Service, the Social Security Administration, the U.S"), .review, 87599⟩,
  -- Citizenship and Immigration Services, the U.S.
  ⟨.statement, "", .yes, .no, "Citizenship and Immigration Services, the U.S.", [], (.fact "Citizenship and Immigration Services, the U.S."), .nonoperative, 87600⟩,
  -- Department of State, and the Massachusetts Department of Transitional Assistance.
  ⟨.statement, "", .yes, .no, "Department of State, and the Massachusetts Department of Transitional Assistance.", [], (.fact "Department of State, and the Massachusetts Department of Transitional Assistance."), .nonoperative, 87601⟩
]
def art6459p1 : Array Rule := #[
  -- The Case Management Provider and ORI are not required to obtain the prior approval of the applicant or participant to acquire and use information from banks or government sources to verify eligibility.
  ⟨.statement, "", .yes, .no, "The Case Management Provider and ORI are not required to obtain the prior approval of the applicant or participant to acquire and use information from banks or government sources to verify eligibility.", [], (.fact "The Case Management Provider and ORI are not required to obtain the prior approval of the applicant or participant to acquire and use information from banks or government sources to verify eligibility."), .nonoperative, 87602⟩,
  -- (5) Case Manager's Observation. A case manager may verify information by personal observation, noting the observation in the case record.
  ⟨.permission, "Case Manager's Observation. A case manager", .yes, .no, "verify information by personal observation, noting the observation in the case record", [], (.fact "verify information by personal observation, noting the observation in the case record"), .review, 87603⟩
]
def art6459 : Article := ⟨6459,"121 CMR 2.625",(art6459p0 ++ art6459p1)⟩

-- 121 CMR 2.630 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6460p0 : Array Rule := #[
  -- (1) Approval or Denial. The application process shall be concluded by an approval or denial of the application unless the applicant voluntarily withdraws his or her application.
  ⟨.duty, "Approval or Denial. The application process", .yes, (.fact "unless the applicant voluntarily withdraws his or her application"), "be concluded by an approval or denial of the application", [], (.fact "be concluded by an approval or denial of the application"), .review, 87604⟩,
  -- The approval or denial must be supported by facts recorded in the case record.
  ⟨.duty, "The approval or denial", .yes, .no, "be supported by facts recorded in the case record", [], (.fact "be supported by facts recorded in the case record"), .review, 87605⟩,
  -- The Case Management Provider shall send adequate notice to the applicant immediately upon determination, but no later than five working days from the receipt of verifications as required by 121 CMR 2.635(3).
  ⟨.duty, "The Case Management Provider", (.fact "upon determination, but no later than five working days from the receipt of verifications as required by 121 CMR 2.635(3)"), .no, "send adequate notice to the applicant immediately", [⟨"no later than five working days",.le,5,1,"working day"⟩], (.fact "send adequate notice to the applicant immediately"), .draft, 87606⟩,
  -- (a) Eligibility. The Case Management Provider shall notify eligible applicants of the approval in writing.
  ⟨.duty, "Eligibility. The Case Management Provider", .yes, .no, "notify eligible applicants of the approval in writing", [], (.fact "notify eligible applicants of the approval in writing"), .review, 87607⟩,
  -- The notice shall include the effective date of eligibility;
  ⟨.inclusion, "The notice", .yes, .no, "the effective date of eligibility", [], (.fact "the effective date of eligibility"), .review, 87608⟩,
  -- the amount of refugee cash assistance authorized, if any;
  ⟨.statement, "", .yes, .no, "the amount of refugee cash assistance authorized, if any;", [], (.fact "the amount of refugee cash assistance authorized, if any;"), .nonoperative, 87609⟩,
  -- and an explanation of the right to appeal.
  ⟨.statement, "", .yes, .no, "and an explanation of the right to appeal.", [], (.fact "and an explanation of the right to appeal."), .nonoperative, 87610⟩,
  -- (b) Ineligibility. If the applicant, or any other family member(s) for whom assistance is requested, is determined to be ineligible, the applicant shall be notified in writing of the denial.
  ⟨.duty, "Ineligibility. or any other family member(s) for whom assistance is requested, is determined to be ineligible, the applicant", (.fact "If the applicant"), .no, "be notified in writing of the denial", [], (.fact "be notified in writing of the denial"), .review, 87611⟩,
  -- The notice of denial shall include the reason(s) for the denial, the specific regulations supporting the denial and an explanation of the right to appeal.
  ⟨.inclusion, "The notice of denial", .yes, .no, "the reason(s) for the denial, the specific regulations supporting the denial and an explanation of the right to appeal", [], (.fact "the reason(s) for the denial, the specific regulations supporting the denial and an explanation of the right to appeal"), .review, 87612⟩,
  -- If the adverse action is the result of the lack of verifications required to make a determination of eligibility, the written notice shall contain a list of the missing verification(s) and shall inform the applicant that a second eligibility determination will be made if the missing verifications are submitted within 30 days of the date of the denial notice.
  ⟨.duty, "the written notice", (.both (.fact "If the adverse action is the result of the lack of verifications required to make a determination of eligibility") (.fact "if the missing verifications are submitted within 30 days of the date of the denial notice")), .no, "contain a list of the missing verification(s) and shall inform the applicant that a second eligibility determination will be made", [⟨"within 30 days",.le,30,1,"day"⟩], (.both (.fact "contain a list of the missing verification(s)") (.fact "inform the applicant that a second eligibility determination will be made")), .review, 87613⟩,
  -- (2) Voluntary Withdrawal. The applicant may voluntarily withdraw his or her application at any time.
  ⟨.permission, "Voluntary Withdrawal. The applicant", .yes, .no, "voluntarily withdraw his or her application at any time", [], (.fact "voluntarily withdraw his or her application at any time"), .review, 87614⟩,
  -- The request must be made in writing and must be confirmed by the Case Management Provider through a notice sent to the applicant and recorded in the case record.
  ⟨.duty, "The request", .yes, .no, "be made in writing and must be confirmed by the Case Management Provider through a notice sent to the applicant and recorded in the case record", [], (.both (.fact "be made in writing") (.fact "be confirmed by the Case Management Provider through a notice sent to the applicant and recorded in the case record")), .review, 87615⟩,
  -- (3) Unable to Locate. If the Case Management Provider cannot locate the applicant after reasonable attempts, the application shall be denied.
  ⟨.ban, "Unable to Locate", (.fact "If the Case Management Provider"), .no, "locate the applicant after reasonable attempts, the application shall be denied", [], (.fact "locate the applicant after reasonable attempts, the application shall be denied"), .review, 87616⟩,
  -- Prior to denial, the Case Management Provider shall notify the applicant of these efforts by mail at the given address and allow a reasonable time for response.
  ⟨.duty, "Prior to denial, the Case Management Provider", .yes, .no, "notify the applicant of these efforts by mail at the given address and allow a reasonable time for response", [], (.fact "notify the applicant of these efforts by mail at the given address and allow a reasonable time for response"), .review, 87617⟩,
  -- If no response is received or if mail is returned by the Postal Service as undeliverable with no forwarding address, the application shall be denied.
  ⟨.duty, "the application", (.either (.fact "If no response is received") (.fact "if mail is returned by the Postal Service as undeliverable with no forwarding address")), .no, "be denied", [], (.fact "be denied"), .review, 87618⟩
]
def art6460 : Article := ⟨6460,"121 CMR 2.630",art6460p0⟩

-- 121 CMR 2.635 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6461p0 : Array Rule := #[
  -- (1) The period for which a refugee may be provided Refugee Cash Assistance and Refugee Medical Assistance begins with the date of the MRRP application, and expires eight months from the refugee's date of entry into the U.S.
  ⟨.permission, "The period for", (.fact "which a refugee"), .no, "be provided Refugee Cash Assistance and Refugee Medical Assistance begins with the date of the MRRP application, and expires eight months from the refugee's date of entry into the U.S", [], (.fact "be provided Refugee Cash Assistance and Refugee Medical Assistance begins with the date of the MRRP application, and expires eight months from the refugee's date of entry into the U.S"), .review, 87619⟩,
  -- See 121 CMR 2.425 and 121 CMR 2.615(2).
  ⟨.statement, "", .yes, .no, "See 121 CMR 2.425 and 121 CMR 2.615(2).", [], (.fact "See 121 CMR 2.425 and 121 CMR 2.615(2)."), .nonoperative, 87620⟩,
  -- (2) Refugee Cash Assistance payments fall on the first and 15th of the month, and a refugee is eligible for the first scheduled RCA payment following his or her date of application.
  ⟨.statement, "", .yes, .no, "(2) Refugee Cash Assistance payments fall on the first and 15th of the month, and a refugee is eligible for the first scheduled RCA payment following his or her date of application.", [], (.fact "(2) Refugee Cash Assistance payments fall on the first and 15th of the month, and a refugee is eligible for the first scheduled RCA payment following his or her date of application."), .nonoperative, 87621⟩,
  -- (3) Applicants must submit all verifications within 14 working days from the date of application;
  ⟨.duty, "Applicants", .yes, .no, "submit all verifications within 14 working days from the date of application", [⟨"within 14 working days",.le,14,1,"working day"⟩], (.both (.fact "submit all verifications") (.quantity "elapsed | within 14 working days from the date of application" ⟨"within 14 working days",.le,14,1,"working day"⟩)), .review, 87622⟩,
  -- otherwise the Case Management Provider shall deny the application on the basis of missing verification.
  ⟨.duty, "otherwise the Case Management Provider", .yes, .no, "deny the application on the basis of missing verification", [], (.fact "deny the application on the basis of missing verification"), .draft, 87623⟩,
  -- (4) If the verifications submitted during the application process do not establish eligibility on or before the date of application, cash assistance is effective on the date on which the verifications establish eligibility.
  ⟨.commencement, "cash assistance", (.fact "If the verifications submitted during the application process do not establish eligibility on or before the date of application"), .no, "on the date on which the verifications establish eligibility", [], (.fact "on the date on which the verifications establish eligibility"), .review, 87624⟩
]
def art6461 : Article := ⟨6461,"121 CMR 2.635",art6461p0⟩

-- 121 CMR 2.640 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6462p0 : Array Rule := #[
  -- An individual whose application for the MRRP has been denied has the right, and shall be given the opportunity, to reapply for the MRRP without delay.
  ⟨.duty, "An individual", (.fact "whose application for the MRRP has been denied has the right, and"), .no, "be given the opportunity, to reapply for the MRRP without delay", [], (.fact "be given the opportunity, to reapply for the MRRP without delay"), .review, 87625⟩,
  -- If the Case Management Provider was unable to make a determination of eligibility solely because required verifications were not provided, and if the applicant subsequently submits all required verifications within 30 calendar days of the date of the denial notice, the applicant shall not be required to submit another application.
  ⟨.ban, "and the applicant", (.both (.fact "If the Case Management Provider was unable to make a determination of eligibility solely because required verifications were not provided") (.fact "if the applicant subsequently submits all required verifications within 30 calendar days of the date of the denial notice")), .no, "be required to submit another application", [⟨"within 30 calendar days",.le,30,1,"calendar day"⟩], (.fact "be required to submit another application"), .review, 87626⟩,
  -- The Case Management Provider shall make a second determination of eligibility based on the information submitted during the initial application process and during the 30 calendar days after the denial notice.
  ⟨.duty, "The Case Management Provider", .yes, .no, "make a second determination of eligibility based on the information submitted during the initial application process and during the 30 calendar days after the denial notice", [], (.fact "make a second determination of eligibility based on the information submitted during the initial application process and during the 30 calendar days after the denial notice"), .review, 87627⟩,
  -- If a reapplication is submitted, it shall be associated with the original application, and the applicant shall not be required to resubmit any verifications that are in the case record and that are not subject to change.
  ⟨.duty, "it", (.both (.fact "If a reapplication is submitted") (.fact "subject to change")), .no, "be associated with the original application, and the applicant shall not be required to resubmit any verifications that are in the case record and that are not", [], (.fact "be associated with the original application, and the applicant shall not be required to resubmit any verifications that are in the case record and that are not"), .review, 87628⟩
]
def art6462 : Article := ⟨6462,"121 CMR 2.640",art6462p0⟩

-- 121 CMR 2.645 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6463p0 : Array Rule := #[
  -- A case review is necessary to establish that a refugee remains eligible for MRRP and to monitor progress toward durable self-sufficiency.
  ⟨.statement, "", .yes, .no, "A case review is necessary to establish that a refugee remains eligible for MRRP and to monitor progress toward durable self-sufficiency.", [], (.fact "A case review is necessary to establish that a refugee remains eligible for MRRP and to monitor progress toward durable self-sufficiency."), .nonoperative, 87629⟩,
  -- The focus of the case review process is on those factors of eligibility that are potentially subject to change and on the progress of the assistance unit toward early employment and durable self-sufficiency.
  ⟨.statement, "", .yes, .no, "The focus of the case review process is on those factors of eligibility that are potentially subject to change and on the progress of the assistance unit toward early employment and durable self-sufficiency.", [], (.fact "The focus of the case review process is on those factors of eligibility that are potentially subject to change and on the progress of the assistance unit toward early employment and durable self-sufficiency."), .nonoperative, 87630⟩,
  -- The case manager shall review an assistance unit's case record to ensure continuing eligibility, to assess progress toward early employment and durable self-sufficiency and to ensure the accuracy of Refugee Cash Assistance payment amounts and the appropriateness of other MRRP services.
  ⟨.duty, "The case manager", .yes, .no, "review an assistance unit's case record to ensure continuing eligibility, to assess progress toward early employment and durable self-sufficiency and to ensure the accuracy of Refugee Cash Assistance payment amounts and the appropriateness of other MRRP services", [], (.fact "review an assistance unit's case record to ensure continuing eligibility, to assess progress toward early employment and durable self-sufficiency and to ensure the accuracy of Refugee Cash Assistance payment amounts and the appropriateness of other MRRP services"), .review, 87631⟩,
  -- A case manager may schedule a personal interview with a refugee as part of a case review, if the case manager is aware of changes or anticipated changes in family composition, employment, income, other circumstances that may affect eligibility, or an approaching or passed critical point in the Family Self-sufficiency Plan.
  ⟨.permission, "A case manager", (.fact "if the case manager is aware of changes or anticipated changes in family composition, employment, income, other circumstances that may affect eligibility, or an approaching or passed critical point in the Family Self-sufficiency Plan"), .no, "schedule a personal interview with a refugee as part of a case review", [], (.fact "schedule a personal interview with a refugee as part of a case review"), .review, 87632⟩,
  -- The case manager may also schedule an interview if necessary to resolve conflicting information.
  ⟨.permission, "The case manager", (.fact "if necessary to resolve conflicting information"), .no, "also schedule an interview", [], (.fact "also schedule an interview"), .draft, 87633⟩,
  -- Failure to attend an interview may result in termination of eligibility for continued services, as specified in 121 CMR 2.340.
  ⟨.permission, "Failure to attend an interview", .yes, .no, "result in termination of eligibility for continued services, as specified in 121 CMR 2.340", [], (.fact "result in termination of eligibility for continued services, as specified in 121 CMR 2.340"), .review, 87634⟩
]
def art6463 : Article := ⟨6463,"121 CMR 2.645",art6463p0⟩

-- 121 CMR 2.650 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6464p0 : Array Rule := #[
  -- (1) Some information, because it is not subject to change, need only be verified once, unless at a later date questions are raised about the current validity of the verification.
  ⟨.exceptionRule, "Some information, because it", .yes, (.fact "unless at a later date questions are raised about the current validity of the verification"), "change, need only be verified once", [], (.fact "change, need only be verified once"), .review, 87635⟩,
  -- Such factors include, but are not limited to: age, identity, and relationship.
  ⟨.inclusion, "Such factors", .yes, .no, "but are not limited to: age, identity, and relationship", [], (.fact "but are not limited to: age, identity, and relationship"), .review, 87636⟩,
  -- (2) Information that is subject to change must be re-verified at times of reported changes or whenever ORI or the Case Management Provider receives information that a change has or may have occurred that affects continued eligibility.
  ⟨.duty, "Information", (.both (.fact "subject to change") (.both (.fact "whenever ORI or the Case Management Provider receives information that a change has or may have occurred that affects continued eligibility") (.fact "that is"))), .no, "be re-verified at times of reported changes or", [], (.fact "be re-verified at times of reported changes or"), .review, 87637⟩,
  -- Such factors include, but are not limited to: participation in activities required by the Family Self-sufficiency Plan, incapacity, income, school attendance, and work-related expenses such as dependent care and transportation expenses.
  ⟨.inclusion, "Such factors", .yes, .no, "but are not limited to: participation in activities required by the Family Self-sufficiency Plan, incapacity, income, school attendance, and work-related expenses such as dependent care and transportation expenses", [], (.fact "but are not limited to: participation in activities required by the Family Self-sufficiency Plan, incapacity, income, school attendance, and work-related expenses such as dependent care and transportation expenses"), .review, 87638⟩
]
def art6464 : Article := ⟨6464,"121 CMR 2.650",art6464p0⟩

-- 121 CMR 2.655 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6465p0 : Array Rule := #[
  -- A refugee who has been in the country for more than the time-eligibility period set by the federal Office of Refugee Resettlement is no longer eligible for Refugee Cash Assistance or Refugee Medical Assistance under the MRRP.
  ⟨.statement, "", .yes, .no, "A refugee who has been in the country for more than the time-eligibility period set by the federal Office of Refugee Resettlement is no longer eligible for Refugee Cash Assistance or Refugee Medical Assistance under the MRRP.", [], (.fact "A refugee who has been in the country for more than the time-eligibility period set by the federal Office of Refugee Resettlement is no longer eligible for Refugee Cash Assistance or Refugee Medical Assistance under the MRRP."), .nonoperative, 87639⟩,
  -- As of August 1, 2016, time eligibility for Refugee Cash Assistance and Refugee Medical Assistance expires at the end of the eighth month a refugee is in the U.S.
  ⟨.statement, "", .yes, .no, "As of August 1, 2016, time eligibility for Refugee Cash Assistance and Refugee Medical Assistance expires at the end of the eighth month a refugee is in the U.S.", [], (.fact "As of August 1, 2016, time eligibility for Refugee Cash Assistance and Refugee Medical Assistance expires at the end of the eighth month a refugee is in the U.S."), .nonoperative, 87640⟩,
  -- A refugee may be eligible for assistance under other programs.
  ⟨.permission, "A refugee", .yes, .no, "be eligible for assistance under other programs", [], (.fact "be eligible for assistance under other programs"), .review, 87641⟩,
  -- The Case Management Provider shall review cases at least 30 days prior to the expiration of RCA and RMA eligibility and refer refugees to the Massachusetts Department of Transitional Assistance, the Office of MassHealth or other agency(ies) that may offer support when it appears that such support or other services will be needed.
  ⟨.duty, "The Case Management Provider", (.fact "when it appears that such support or other services will be needed"), .no, "review cases at least 30 days prior to the expiration of RCA and RMA eligibility and refer refugees to the Massachusetts Department of Transitional Assistance, the Office of MassHealth or other agency(ies) that may offer support", [⟨"at least 30 days",.ge,30,1,"day"⟩], (.fact "review cases at least 30 days prior to the expiration of RCA and RMA eligibility and refer refugees to the Massachusetts Department of Transitional Assistance, the Office of MassHealth or other agency(ies) that may offer support"), .review, 87642⟩,
  -- The Case Management Provider shall make referrals in a timely manner that will minimize the chances of an interruption in assistance.
  ⟨.duty, "The Case Management Provider", .yes, .no, "make referrals in a timely manner that will minimize the chances of an interruption in assistance", [], (.fact "make referrals in a timely manner that will minimize the chances of an interruption in assistance"), .draft, 87643⟩,
  -- If there is a dispute as to a refugee's date of entry, it shall be resolved by information from the U.S.
  ⟨.duty, "it", (.fact "If there is a dispute as to a refugee's date of entry"), .no, "be resolved by information from the U.S", [], (.fact "be resolved by information from the U.S"), .review, 87644⟩,
  -- Citizenship and Immigration Services (USCIS) rather than by fair hearing.
  ⟨.statement, "", .yes, .no, "Citizenship and Immigration Services (USCIS) rather than by fair hearing.", [], (.fact "Citizenship and Immigration Services (USCIS) rather than by fair hearing."), .nonoperative, 87645⟩,
  -- If such information is not available in the case record or its accuracy is disputed, the Case Management Provider shall assist the refugee in obtaining correct information from USCIS.
  ⟨.duty, "the Case Management Provider", (.fact "If such information is not available in the case record or its accuracy is disputed"), .no, "assist the refugee in obtaining correct information from USCIS", [], (.fact "assist the refugee in obtaining correct information from USCIS"), .review, 87646⟩,
  -- Until corrected by USCIS, the date of entry into the U.S. shall be the date in the case record from USCIS.
  ⟨.construction, "Until corrected by USCIS, the date of entry into the U.S", .yes, .no, "be the date in the case record from USCIS", [], (.fact "be the date in the case record from USCIS"), .review, 87647⟩
]
def art6465 : Article := ⟨6465,"121 CMR 2.655",art6465p0⟩

-- 121 CMR 2.660 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6466p0 : Array Rule := #[
  -- (1) Adequate Notice. The Case Management Provider shall give applicants and recipients adequate notice of any action to deny, reduce, suspend or terminate assistance.
  ⟨.duty, "Adequate Notice. The Case Management Provider", .yes, .no, "give applicants and recipients adequate notice of any action to deny, reduce, suspend or terminate assistance", [], (.fact "give applicants and recipients adequate notice of any action to deny, reduce, suspend or terminate assistance"), .review, 87648⟩,
  -- The notice shall contain: (a) A statement of the intended action;
  ⟨.duty, "The notice", .yes, .no, "contain: (a) A statement of the intended action", [], (.fact "contain: (a) A statement of the intended action"), .review, 87649⟩,
  -- (b) The reason(s) for the intended action;
  ⟨.statement, "", .yes, .no, "(b) The reason(s) for the intended action;", [], (.fact "(b) The reason(s) for the intended action;"), .nonoperative, 87650⟩,
  -- (c) A citation to the regulation(s) supporting the action;
  ⟨.statement, "", .yes, .no, "(c) A citation to the regulation(s) supporting the action;", [], (.fact "(c) A citation to the regulation(s) supporting the action;"), .nonoperative, 87651⟩,
  -- (d) An explanation of the right to request a fair hearing;
  ⟨.statement, "", .yes, .no, "(d) An explanation of the right to request a fair hearing;", [], (.fact "(d) An explanation of the right to request a fair hearing;"), .nonoperative, 87652⟩,
  -- (e) The circumstances under which assistance is continued if a hearing is requested;
  ⟨.statement, "", .yes, .no, "(e) The circumstances under which assistance is continued if a hearing is requested;", [], (.fact "(e) The circumstances under which assistance is continued if a hearing is requested;"), .nonoperative, 87653⟩,
  -- and (f) A statement that if the action is upheld, assistance paid pending appeal is subject to recoupment.
  ⟨.scope, "and (f) A statement", (.both (.fact "if the action is upheld") (.fact "that assistance paid pending appeal")), .no, "recoupment", [], (.fact "recoupment"), .review, 87654⟩,
  -- When changes in either federal or state law require automatic grant adjustments for classes of recipients, notice to the recipient shall be considered adequate if it includes a statement of the specific change in law requiring the action rather than a citation to a regulation required in 121 CMR 2.660(1)(c).
  ⟨.construction, "notice to the recipient", (.both (.fact "When changes in either federal or state law require automatic grant adjustments for classes of recipients") (.fact "if it includes a statement of the specific change in law requiring the action rather than a citation to a regulation required in 121 CMR 2.660(1)(c)")), .no, "be considered adequate", [], (.fact "be considered adequate"), .review, 87655⟩,
  -- (2) Timely Notice. In addition to being "adequate notice" as described in 121 CMR 2.660(1), a notice of adverse action shall be timely in that it shall be mailed or given to the applicant or participant at least ten calendar days before the effective date of the proposed action.
  ⟨.duty, "Timely Notice. In addition to being \"adequate notice\" as described in 121 CMR 2.660(1), a notice of adverse action", .yes, .no, "be timely in that it shall be mailed or given to the applicant or participant at least ten calendar days before the effective date of the proposed action", [], (.fact "be timely in that it shall be mailed or given to the applicant or participant at least ten calendar days before the effective date of the proposed action"), .review, 87656⟩,
  -- (3) Timely Notice Exceptions. The Case Management Provider need not send a timely notice, but must send an adequate notice (as defined in 121 CMR 2.660(1)), no later than the date of the action when:
  ⟨.duty, "Timely Notice Exceptions. The Case Management Provider need not send a timely notice, but", (.fact "when"), .no, "send an adequate notice (as defined in 121 CMR 2.660(1)), no later than the date of the action", [], (.fact "send an adequate notice (as defined in 121 CMR 2.660(1)), no later than the date of the action"), .review, 87657⟩,
  -- (a) There is factual information that a refugee has died, and he or she is the only member of the assistance unit.
  ⟨.statement, "", .yes, .no, "(a) There is factual information that a refugee has died, and he or she is the only member of the assistance unit.", [], (.fact "(a) There is factual information that a refugee has died, and he or she is the only member of the assistance unit."), .nonoperative, 87658⟩,
  -- (b) A refugee has signed a statement that he or she no longer wishes assistance.
  ⟨.statement, "", .yes, .no, "(b) A refugee has signed a statement that he or she no longer wishes assistance.", [], (.fact "(b) A refugee has signed a statement that he or she no longer wishes assistance."), .nonoperative, 87659⟩,
  -- (c) The refugee has been institutionalized, and he or she is the only member of the assistance unit.
  ⟨.statement, "", .yes, .no, "(c) The refugee has been institutionalized, and he or she is the only member of the assistance unit.", [], (.fact "(c) The refugee has been institutionalized, and he or she is the only member of the assistance unit."), .nonoperative, 87660⟩,
  -- (d) The refugee has been determined eligible for TAFDC or SSI;
  ⟨.statement, "", .yes, .no, "(d) The refugee has been determined eligible for TAFDC or SSI;", [], (.fact "(d) The refugee has been determined eligible for TAFDC or SSI;"), .nonoperative, 87661⟩,
  -- (e) The Case Management Provider has no knowledge of a refugee's whereabouts, and mail directed to the person has been returned by the Postal Service as undeliverable with no forwarding address.
  ⟨.statement, "", .yes, .no, "(e) The Case Management Provider has no knowledge of a refugee's whereabouts, and mail directed to the person has been returned by the Postal Service as undeliverable with no forwarding address.", [], (.fact "(e) The Case Management Provider has no knowledge of a refugee's whereabouts, and mail directed to the person has been returned by the Postal Service as undeliverable with no forwarding address."), .nonoperative, 87662⟩,
  -- However, a participant's check must be made available if his or her whereabouts become known during the period covered by the check;
  ⟨.duty, "However, a participant's check", (.fact "if his or her whereabouts become known during the period covered by the check"), .no, "be made available", [], (.fact "be made available"), .review, 87663⟩,
  -- (f) Termination of a special allowance granted for a specific period, and the refugee was notified in writing at the time of initiation of the special allowance that it would be automatically terminated at the end of a specified period.
  ⟨.statement, "", .yes, .no, "(f) Termination of a special allowance granted for a specific period, and the refugee was notified in writing at the time of initiation of the special allowance that it would be automatically terminated at the end of a specified period.", [], (.fact "(f) Termination of a special allowance granted for a specific period, and the refugee was notified in writing at the time of initiation of the special allowance that it would be automatically terminated at the end of a specified period."), .nonoperative, 87664⟩
]
def art6466 : Article := ⟨6466,"121 CMR 2.660",art6466p0⟩

-- 121 CMR 2.665 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6467p0 : Array Rule := #[
  -- (1) At the time of application, and at the time of any Case Management Provider action affecting his or her assistance, each applicant or participant shall be informed in writing of his or her right to a hearing, of the method by which a hearing may be requested, and of the right to an authorized representative.
  ⟨.duty, "At the time of application, and at the time of any Case Management Provider action affecting his or her assistance, each applicant or participant", .yes, .no, "be informed in writing of his or her right to a hearing, of the method by which a hearing may be requested, and of the right to an authorized representative", [], (.fact "be informed in writing of his or her right to a hearing, of the method by which a hearing may be requested, and of the right to an authorized representative"), .review, 87665⟩,
  -- (2) Whenever an applicant or participant indicates disagreement with a Case Management Provider action, the applicant or participant shall be informed of the right to request a fair hearing.
  ⟨.duty, "the applicant or participant", (.fact "Whenever an applicant or participant indicates disagreement with a Case Management Provider action"), .no, "be informed of the right to request a fair hearing", [], (.fact "be informed of the right to request a fair hearing"), .review, 87666⟩,
  -- This includes a determination on a claim of exemption from participation under 121 CMR 2.725 or a denial of a claim of good cause under 121 CMR 2.730.
  ⟨.inclusion, "This", .yes, .no, "a determination on a claim of exemption from participation under 121 CMR 2.725 or a denial of a claim of good cause under 121 CMR 2.730", [], (.fact "a determination on a claim of exemption from participation under 121 CMR 2.725 or a denial of a claim of good cause under 121 CMR 2.730"), .review, 87667⟩,
  -- (3) The Case Management Provider shall assist the applicant or participant in requesting a fair hearing by providing an appeal form and, if requested, by helping with the completion of the form.
  ⟨.duty, "The Case Management Provider", (.fact "if requested, by helping with the completion of the form"), .no, "assist the applicant or participant in requesting a fair hearing by providing an appeal form and", [], (.fact "assist the applicant or participant in requesting a fair hearing by providing an appeal form and"), .review, 87668⟩,
  -- The Case Management Provider must assure the unrestricted freedom to request a fair hearing.
  ⟨.duty, "The Case Management Provider", .yes, .no, "assure the unrestricted freedom to request a fair hearing", [], (.fact "assure the unrestricted freedom to request a fair hearing"), .draft, 87669⟩,
  -- (4) If there is an individual or organization that provides free legal representation, the Case Management Provider shall inform the applicant or participant requesting a hearing of the possible availability of that service.
  ⟨.duty, "the Case Management Provider", (.fact "If there is an individual or organization that provides free legal representation"), .no, "inform the applicant or participant requesting a hearing of the possible availability of that service", [], (.fact "inform the applicant or participant requesting a hearing of the possible availability of that service"), .review, 87670⟩
]
def art6467 : Article := ⟨6467,"121 CMR 2.665",art6467p0⟩

-- 121 CMR 2.670 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6468p0 : Array Rule := #[
  -- (1) The date of request for a fair hearing is the date on which ORI receives a written statement from the applicant or participant or his or her representative appealing an action or proposed action or failure to act by a Case Management Provider.
  ⟨.statement, "", .yes, .no, "(1) The date of request for a fair hearing is the date on which ORI receives a written statement from the applicant or participant or his or her representative appealing an action or proposed action or failure to act by a Case Management Provider.", [], (.fact "(1) The date of request for a fair hearing is the date on which ORI receives a written statement from the applicant or participant or his or her representative appealing an action or proposed action or failure to act by a Case Management Provider."), .nonoperative, 87671⟩,
  -- Receipt by the refugee's Case Management Provider, who shall forward the request to ORI, shall also constitute receipt by ORI.
  ⟨.duty, "Receipt by the refugee's Case Management Provider", (.fact "who"), .no, "forward the request to ORI, shall also constitute receipt by ORI", [], (.fact "forward the request to ORI, shall also constitute receipt by ORI"), .review, 87672⟩,
  -- (2) The request for a fair hearing must be postmarked or delivered to ORI or the refugee's Case Management Provider within the following time limits:
  ⟨.duty, "The request for a fair hearing", .yes, .no, "be postmarked or delivered to ORI or the refugee's Case Management Provider within the following time limits", [], (.fact "be postmarked or delivered to ORI or the refugee's Case Management Provider within the following time limits"), .review, 87673⟩,
  -- (a) 45 days from the date of official written notice of action by the Case Management Provider.
  ⟨.statement, "", .yes, .no, "(a) 45 days from the date of official written notice of action by the Case Management Provider.", [], (.fact "(a) 45 days from the date of official written notice of action by the Case Management Provider."), .nonoperative, 87674⟩,
  -- (b) Unless waived by the ORI Director or his or her designee, 60 days from: 1.
  ⟨.statement, "", .yes, .no, "(b) Unless waived by the ORI Director or his or her designee, 60 days from: 1.", [], (.fact "(b) Unless waived by the ORI Director or his or her designee, 60 days from: 1."), .nonoperative, 87675⟩,
  -- The date of application when the Case Management Provider fails to act on an application;
  ⟨.statement, "", .yes, .no, "The date of application when the Case Management Provider fails to act on an application;", [], (.fact "The date of application when the Case Management Provider fails to act on an application;"), .nonoperative, 87676⟩,
  -- 2. The date of request for service when the Case Management Provider fails to act on said request;
  ⟨.statement, "", .yes, .no, "2. The date of request for service when the Case Management Provider fails to act on said request;", [], (.fact "2. The date of request for service when the Case Management Provider fails to act on said request;"), .nonoperative, 87677⟩,
  -- or 3. The date of Case Management Provider action when the Case Management Provider fails to send official written notice of the action, unless the appellant files an affidavit with the Director of ORI stating that he or she: a.
  ⟨.statement, "", .yes, .no, "or 3. The date of Case Management Provider action when the Case Management Provider fails to send official written notice of the action, unless the appellant files an affidavit with the Director of ORI stating that he or she: a.", [], (.fact "or 3. The date of Case Management Provider action when the Case Management Provider fails to send official written notice of the action, unless the appellant files an affidavit with the Director of ORI stating that he or she: a."), .nonoperative, 87678⟩,
  -- Did not know of the right to appeal;
  ⟨.statement, "", .yes, .no, "Did not know of the right to appeal;", [], (.fact "Did not know of the right to appeal;"), .nonoperative, 87679⟩,
  -- b. Reasonably believed that the problem was being resolved administratively;
  ⟨.statement, "", .yes, .no, "b. Reasonably believed that the problem was being resolved administratively;", [], (.fact "b. Reasonably believed that the problem was being resolved administratively;"), .nonoperative, 87680⟩,
  -- c. Was justifiably unaware of the conduct in question;
  ⟨.statement, "", .yes, .no, "c. Was justifiably unaware of the conduct in question;", [], (.fact "c. Was justifiably unaware of the conduct in question;"), .nonoperative, 87681⟩,
  -- or d. Was unaware of the action taken.
  ⟨.statement, "", .yes, .no, "or d. Was unaware of the action taken.", [], (.fact "or d. Was unaware of the action taken."), .nonoperative, 87682⟩
]
def art6468 : Article := ⟨6468,"121 CMR 2.670",art6468p0⟩

-- 121 CMR 2.675 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6469p0 : Array Rule := #[
  -- (1) If a refugee requests a hearing (postmarked or delivered to ORI or the refugee's Case Management Provider) within the ten-day timely notice period, Refugee Cash Assistance shall not be reduced or terminated until a decision is made after a hearing, unless:
  ⟨.ban, "Refugee Cash Assistance", (.fact "If a refugee requests a hearing (postmarked or delivered to ORI or the refugee's Case Management Provider) within the ten-day timely notice period"), (.fact "unless"), "be reduced or terminated until a decision is made after a hearing", [], (.fact "be reduced or terminated until a decision is made after a hearing"), .review, 87683⟩,
  -- (a) The sole issue is one of state or federal law requiring automatic adjustments for classes of participants and the computation of the grant is not an issue;
  ⟨.statement, "", .yes, .no, "(a) The sole issue is one of state or federal law requiring automatic adjustments for classes of participants and the computation of the grant is not an issue;", [], (.fact "(a) The sole issue is one of state or federal law requiring automatic adjustments for classes of participants and the computation of the grant is not an issue;"), .nonoperative, 87684⟩,
  -- (b) A change affecting the participant's grant occurs while the fair hearing decision is pending and the participant fails to request a hearing after notice of the change;
  ⟨.statement, "", .yes, .no, "(b) A change affecting the participant's grant occurs while the fair hearing decision is pending and the participant fails to request a hearing after notice of the change;", [], (.fact "(b) A change affecting the participant's grant occurs while the fair hearing decision is pending and the participant fails to request a hearing after notice of the change;"), .nonoperative, 87685⟩,
  -- (c) The participant requests that he or she not receive continued assistance pending appeal;
  ⟨.statement, "", .yes, .no, "(c) The participant requests that he or she not receive continued assistance pending appeal;", [], (.fact "(c) The participant requests that he or she not receive continued assistance pending appeal;"), .nonoperative, 87686⟩,
  -- or (d) The reason for termination is the expiration of time eligibility unless there is a factual dispute about the dates of eligibility, but see 121 CMR 2.655 for resolution of disputes regarding dates of entry.
  ⟨.statement, "", .yes, .no, "or (d) The reason for termination is the expiration of time eligibility unless there is a factual dispute about the dates of eligibility, but see 121 CMR 2.655 for resolution of disputes regarding dates of entry.", [], (.fact "or (d) The reason for termination is the expiration of time eligibility unless there is a factual dispute about the dates of eligibility, but see 121 CMR 2.655 for resolution of disputes regarding dates of entry."), .nonoperative, 87687⟩,
  -- (2) Refugee Cash Assistance paid while an appeal is pending is subject to recoupment if the decision to reduce or terminate is upheld.
  ⟨.scope, "Refugee Cash Assistance paid while an appeal is pending", (.fact "if the decision to reduce or terminate is upheld"), .no, "recoupment", [], (.fact "recoupment"), .review, 87688⟩
]
def art6469 : Article := ⟨6469,"121 CMR 2.675",art6469p0⟩

-- 121 CMR 2.700 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6470p0 : Array Rule := #[
  -- (1) Services. ORI contracts with Employment Services Providers and others for the provision of employment services that are designed to help the assistance unit achieve early employment and help the family to achieve durable self-sufficiency as quickly as possible.
  ⟨.purpose, "Services. ORI contracts with Employment Services Providers and others for the provision of employment services", (.fact "that are"), .no, "help the assistance unit achieve early employment and help the family to achieve durable self-sufficiency as quickly as possible", [], (.fact "help the assistance unit achieve early employment and help the family to achieve durable self-sufficiency as quickly as possible"), .review, 87689⟩,
  -- (2) Family Self-sufficiency Plan. Refugees participate in employment services according to the requirements of 121 CMR 2.000 and their Family Self-sufficiency Plan.
  ⟨.statement, "", .yes, .no, "(2) Family Self-sufficiency Plan. Refugees participate in employment services according to the requirements of 121 CMR 2.000 and their Family Self-sufficiency Plan.", [], (.fact "(2) Family Self-sufficiency Plan. Refugees participate in employment services according to the requirements of 121 CMR 2.000 and their Family Self-sufficiency Plan."), .nonoperative, 87690⟩,
  -- The Family Self-sufficiency Plan is a detailed action plan having definite short-term and long-term employment goals.
  ⟨.statement, "", .yes, .no, "The Family Self-sufficiency Plan is a detailed action plan having definite short-term and long-term employment goals.", [], (.fact "The Family Self-sufficiency Plan is a detailed action plan having definite short-term and long-term employment goals."), .nonoperative, 87691⟩,
  -- The short-term goals are designed to assist each participant to enter the workforce as soon as possible.
  ⟨.purpose, "The short-term goals are", .yes, .no, "assist each participant to enter the workforce as soon as possible", [], (.fact "assist each participant to enter the workforce as soon as possible"), .review, 87692⟩,
  -- The long-term goals relate to durable self-sufficiency for the assistance unit.
  ⟨.statement, "", .yes, .no, "The long-term goals relate to durable self-sufficiency for the assistance unit.", [], (.fact "The long-term goals relate to durable self-sufficiency for the assistance unit."), .nonoperative, 87693⟩,
  -- The Plan shall contain specific benchmarks and timelines for anticipated services required to achieve the short-term and long-term goals.
  ⟨.duty, "The Plan", .yes, .no, "contain specific benchmarks and timelines for anticipated services required to achieve the short-term and long-term goals", [], (.fact "contain specific benchmarks and timelines for anticipated services required to achieve the short-term and long-term goals"), .review, 87694⟩,
  -- The Plan and any modifications to it are the result of consultations among the assistance unit's employable member(s) and his or her case manager and employment specialist.
  ⟨.statement, "", .yes, .no, "The Plan and any modifications to it are the result of consultations among the assistance unit's employable member(s) and his or her case manager and employment specialist.", [], (.fact "The Plan and any modifications to it are the result of consultations among the assistance unit's employable member(s) and his or her case manager and employment specialist."), .nonoperative, 87695⟩,
  -- The Plan and any modifications shall be a written document signed by each participant, the client's case manager and the client's employment specialist.
  ⟨.construction, "The Plan and any modifications", .yes, .no, "be a written document signed by each participant, the client's case manager and the client's employment specialist", [], (.fact "be a written document signed by each participant, the client's case manager and the client's employment specialist"), .review, 87696⟩
]
def art6470 : Article := ⟨6470,"121 CMR 2.700",art6470p0⟩

-- 121 CMR 2.705 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6471p0 : Array Rule := #[
  -- The following describes some of the services available, subject to funding, eligibility and inclusion in a Family Self-sufficiency Plan.
  ⟨.purpose, "The following", (.fact "subject to funding, eligibility and inclusion in a Family Self-sufficiency Plan"), .no, "some of the services available", [], (.fact "some of the services available"), .review, 87697⟩,
  -- They are designed as pre-job placement services to help each participant become employed as soon as possible and as post-job placement services to help the assistance unit achieve durable self-sufficiency.
  ⟨.statement, "", .yes, .no, "They are designed as pre-job placement services to help each participant become employed as soon as possible and as post-job placement services to help the assistance unit achieve durable self-sufficiency.", [], (.fact "They are designed as pre-job placement services to help each participant become employed as soon as possible and as post-job placement services to help the assistance unit achieve durable self-sufficiency."), .nonoperative, 87698⟩,
  -- (a) Assessment is the development of a composite profile of the participant's work history, training, education, physical condition, competencies, English language proficiency, present degree of employability, and existing barriers to employment.
  ⟨.statement, "", .yes, .no, "(a) Assessment is the development of a composite profile of the participant's work history, training, education, physical condition, competencies, English language proficiency, present degree of employability, and existing barriers to employment.", [], (.fact "(a) Assessment is the development of a composite profile of the participant's work history, training, education, physical condition, competencies, English language proficiency, present degree of employability, and existing barriers to employment."), .nonoperative, 87699⟩,
  -- (b) Information and Referral provides the participant with an accurate and current knowledge of resources available to accelerate progress toward early employment and durable self-sufficiency and provides help to enable participants to identify and gain access to resources appropriate to their needs.
  ⟨.statement, "", .yes, .no, "(b) Information and Referral provides the participant with an accurate and current knowledge of resources available to accelerate progress toward early employment and durable self-sufficiency and provides help to enable participants to identify and gain access to resources appropriate to their needs.", [], (.fact "(b) Information and Referral provides the participant with an accurate and current knowledge of resources available to accelerate progress toward early employment and durable self-sufficiency and provides help to enable participants to identify and gain access to resources appropriate to their needs."), .nonoperative, 87700⟩,
  -- (c) Pre-employment Orientation is an activity, including instruction that familiarizes the participant with American work habits and procedures and provides information and preparation necessary to find and maintain employment.
  ⟨.statement, "", .yes, .no, "(c) Pre-employment Orientation is an activity, including instruction that familiarizes the participant with American work habits and procedures and provides information and preparation necessary to find and maintain employment.", [], (.fact "(c) Pre-employment Orientation is an activity, including instruction that familiarizes the participant with American work habits and procedures and provides information and preparation necessary to find and maintain employment."), .nonoperative, 87701⟩,
  -- (d) Job Counseling is interaction with the participant designed to help him or her in making decisions that will lead to overcoming barriers to employment and to acquire skills needed to be a competitive job seeker and productive worker.
  ⟨.purpose, "Job Counseling is interaction with the participant", .yes, .no, "help him or her in making decisions that will lead to overcoming barriers to employment and to acquire skills needed to be a competitive job seeker and productive worker", [], (.fact "help him or her in making decisions that will lead to overcoming barriers to employment and to acquire skills needed to be a competitive job seeker and productive worker"), .review, 87702⟩,
  -- (e) Job Development is the development of entry-level employment opportunities and employment opportunities at higher levels that contribute toward the achievement of durable self-sufficiency.
  ⟨.statement, "", .yes, .no, "(e) Job Development is the development of entry-level employment opportunities and employment opportunities at higher levels that contribute toward the achievement of durable self-sufficiency.", [], (.fact "(e) Job Development is the development of entry-level employment opportunities and employment opportunities at higher levels that contribute toward the achievement of durable self-sufficiency."), .nonoperative, 87703⟩,
  -- (f) Job Placement is the employment specialist's placement of a participant into a job.
  ⟨.statement, "", .yes, .no, "(f) Job Placement is the employment specialist's placement of a participant into a job.", [], (.fact "(f) Job Placement is the employment specialist's placement of a participant into a job."), .nonoperative, 87704⟩,
  -- (g) Follow-up Services assist a participant in making the successful transition to employment by providing the necessary support to the participant and employer so that the participant is able to maintain his or her job and move toward durable self-sufficiency.
  ⟨.statement, "", .yes, .no, "(g) Follow-up Services assist a participant in making the successful transition to employment by providing the necessary support to the participant and employer so that the participant is able to maintain his or her job and move toward durable self-sufficiency.", [], (.fact "(g) Follow-up Services assist a participant in making the successful transition to employment by providing the necessary support to the participant and employer so that the participant is able to maintain his or her job and move toward durable self-sufficiency."), .nonoperative, 87705⟩,
  -- (h) English Language Training (ELT) is language training designed to provide the participant with the language skills and cultural background needed to seek and maintain entry level employment.
  ⟨.purpose, "English Language Training (ELT) is language training", .yes, .no, "provide the participant with the language skills and cultural background needed to seek and maintain entry level employment", [], (.fact "provide the participant with the language skills and cultural background needed to seek and maintain entry level employment"), .review, 87706⟩,
  -- ESL may be available as a post-placement activity to provide the participant with the skills necessary to upgrade employment.
  ⟨.permission, "ESL", .yes, .no, "be available as a post-placement activity to provide the participant with the skills necessary to upgrade employment", [], (.fact "be available as a post-placement activity to provide the participant with the skills necessary to upgrade employment"), .review, 87707⟩,
  -- (i) Vocational English Language Training (VELT) focuses on a given occupation or specific vocational area that reflect local employment needs.
  ⟨.statement, "", .yes, .no, "(i) Vocational English Language Training (VELT) focuses on a given occupation or specific vocational area that reflect local employment needs.", [], (.fact "(i) Vocational English Language Training (VELT) focuses on a given occupation or specific vocational area that reflect local employment needs."), .nonoperative, 87708⟩,
  -- It provides the language skills needed to seek, retain or upgrade employment in a specific vocational area.
  ⟨.statement, "", .yes, .no, "It provides the language skills needed to seek, retain or upgrade employment in a specific vocational area.", [], (.fact "It provides the language skills needed to seek, retain or upgrade employment in a specific vocational area."), .nonoperative, 87709⟩,
  -- (j) Vocational Skills Training (VST) provides short-term job skills training to assist refugees to upgrade current employment or to obtain new employment with clearly defined career advancement opportunities.
  ⟨.statement, "", .yes, .no, "(j) Vocational Skills Training (VST) provides short-term job skills training to assist refugees to upgrade current employment or to obtain new employment with clearly defined career advancement opportunities.", [], (.fact "(j) Vocational Skills Training (VST) provides short-term job skills training to assist refugees to upgrade current employment or to obtain new employment with clearly defined career advancement opportunities."), .nonoperative, 87710⟩
]
def art6471 : Article := ⟨6471,"121 CMR 2.705",art6471p0⟩

-- 121 CMR 2.710 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6472p0 : Array Rule := #[
  -- Subject to available funds, time eligibility, and other eligibility requirements, MRRP offers the following employment support services:
  ⟨.statement, "", .yes, .no, "Subject to available funds, time eligibility, and other eligibility requirements, MRRP offers the following employment support services:", [], (.fact "Subject to available funds, time eligibility, and other eligibility requirements, MRRP offers the following employment support services:"), .nonoperative, 87711⟩,
  -- (a) Refugee Cash Assistance; (b) Refugee Medical Assistance;
  ⟨.statement, "", .yes, .no, "(a) Refugee Cash Assistance; (b) Refugee Medical Assistance;", [], (.fact "(a) Refugee Cash Assistance; (b) Refugee Medical Assistance;"), .nonoperative, 87712⟩,
  -- and (c) Early Employment Retention Bonus.
  ⟨.statement, "", .yes, .no, "and (c) Early Employment Retention Bonus.", [], (.fact "and (c) Early Employment Retention Bonus."), .nonoperative, 87713⟩
]
def art6472 : Article := ⟨6472,"121 CMR 2.710",art6472p0⟩

-- 121 CMR 2.711 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6473p0 : Array Rule := #[
  -- (1) Refugee Cash Assistance is available to the participant as temporary financial support.
  ⟨.statement, "", .yes, .no, "(1) Refugee Cash Assistance is available to the participant as temporary financial support.", [], (.fact "(1) Refugee Cash Assistance is available to the participant as temporary financial support."), .nonoperative, 87714⟩,
  -- It is also available to certain refugees who are exempt from participation.
  ⟨.exceptionRule, "It is also available to certain refugees", (.fact "who"), .no, "participation", [], (.fact "participation"), .review, 87715⟩,
  -- Non-financial and financial eligibility requirements and factors are described in 121 CMR 2.400 through 2.565.
  ⟨.statement, "", .yes, .no, "Non-financial and financial eligibility requirements and factors are described in 121 CMR 2.400 through 2.565.", [], (.fact "Non-financial and financial eligibility requirements and factors are described in 121 CMR 2.400 through 2.565."), .nonoperative, 87716⟩,
  -- (2) Refugee Medical Assistance is available to a refugee to provide access to medical care.
  ⟨.statement, "", .yes, .no, "(2) Refugee Medical Assistance is available to a refugee to provide access to medical care.", [], (.fact "(2) Refugee Medical Assistance is available to a refugee to provide access to medical care."), .nonoperative, 87717⟩,
  -- It is available to participants and non-participants.
  ⟨.statement, "", .yes, .no, "It is available to participants and non-participants.", [], (.fact "It is available to participants and non-participants."), .nonoperative, 87718⟩,
  -- Eligibility for Refugee Cash Assistance is not required to be eligible for Refugee Medical Assistance.
  ⟨.statement, "", .yes, .no, "Eligibility for Refugee Cash Assistance is not required to be eligible for Refugee Medical Assistance.", [], (.fact "Eligibility for Refugee Cash Assistance is not required to be eligible for Refugee Medical Assistance."), .nonoperative, 87719⟩
]
def art6473 : Article := ⟨6473,"121 CMR 2.711",art6473p0⟩

-- 121 CMR 2.712 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6474p0 : Array Rule := #[
  -- Subject to available funds a refugee may receive an early employment and retention cash payment designed to encourage acceptance of early employment. and continued participation in the labor market.
  ⟨.permission, "", (.fact "Subject to available funds a refugee"), .no, "receive an early employment and retention cash payment designed to encourage acceptance of early employment. and continued participation in the labor market", [], (.fact "receive an early employment and retention cash payment designed to encourage acceptance of early employment. and continued participation in the labor market"), .review, 87720⟩
]
def art6474 : Article := ⟨6474,"121 CMR 2.712",art6474p0⟩

-- 121 CMR 2.715 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6475p0 : Array Rule := #[
  -- Unless exempt, each employable refugee shall participate in employment services specified in a Family Self-sufficiency Plan.
  ⟨.duty, "each employable refugee", .yes, (.fact "Unless exempt"), "participate in employment services specified in a Family Self-sufficiency Plan", [], (.fact "participate in employment services specified in a Family Self-sufficiency Plan"), .draft, 87721⟩,
  -- The Case Management Provider shall refer participants to Employment ServiceProviders.
  ⟨.duty, "The Case Management Provider", .yes, .no, "refer participants to Employment ServiceProviders", [], (.fact "refer participants to Employment ServiceProviders"), .draft, 87722⟩,
  -- If there is no ORI contracted Employment Service Provider available for a participant, the Case Management Provider shall refer the participant to other employment service providers.
  ⟨.duty, "the Case Management Provider", (.fact "If there is no ORI contracted Employment Service Provider available for a participant"), .no, "refer the participant to other employment service providers", [], (.fact "refer the participant to other employment service providers"), .draft, 87723⟩,
  -- The Employment Service Provider shall provide the Case Management Provider with documentation of participation in activities and of any change(s) in the participant's status.
  ⟨.duty, "The Employment Service Provider", .yes, .no, "provide the Case Management Provider with documentation of participation in activities and of any change(s) in the participant's status", [], (.fact "provide the Case Management Provider with documentation of participation in activities and of any change(s) in the participant's status"), .review, 87724⟩,
  -- Both the Case Management Provider and the Employment Services Provider are responsible for providing one another with information concerning the participant when such information affects eligibility or status in the MRRP or progress toward early employment or durable self-sufficiency.
  ⟨.statement, "", .yes, .no, "Both the Case Management Provider and the Employment Services Provider are responsible for providing one another with information concerning the participant when such information affects eligibility or status in the MRRP or progress toward early employment or durable self-sufficiency.", [], (.fact "Both the Case Management Provider and the Employment Services Provider are responsible for providing one another with information concerning the participant when such information affects eligibility or status in the MRRP or progress toward early employment or durable self-sufficiency."), .nonoperative, 87725⟩
]
def art6475 : Article := ⟨6475,"121 CMR 2.715",art6475p0⟩

-- 121 CMR 2.720 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6476p0 : Array Rule := #[
  -- (1) Each participant shall participate a minimum of 20 hours and up to 30 hours per week in approved employment services.
  ⟨.duty, "Each participant", .yes, .no, "participate a minimum of 20 hours and up to 30 hours per week in approved employment services", [], (.fact "participate a minimum of 20 hours and up to 30 hours per week in approved employment services"), .review, 87726⟩,
  -- (2) English and Vocational English language training must be provided in a concurrent rather than sequential time period, together with other employment services.
  ⟨.duty, "English and Vocational English language training", .yes, .no, "be provided in a concurrent rather than sequential time period, together with other employment services", [], (.fact "be provided in a concurrent rather than sequential time period, together with other employment services"), .review, 87727⟩,
  -- (3) A participant shall not terminate employment nor refuse an appropriate job offer without good cause.
  ⟨.ban, "A participant", .yes, .no, "terminate employment nor refuse an appropriate job offer without good cause", [], (.fact "terminate employment nor refuse an appropriate job offer without good cause"), .review, 87728⟩
]
def art6476 : Article := ⟨6476,"121 CMR 2.720",art6476p0⟩

-- 121 CMR 2.725 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6477p0 : Array Rule := #[
  -- (1) A refugee is exempt from participating, unless he or she chooses to participate, if:
  ⟨.exceptionRule, "A refugee", .yes, (.fact "unless he or she chooses to participate, if"), "participating", [], (.fact "participating"), .review, 87729⟩,
  -- (a) The refugee is younger than 18 years old;
  ⟨.statement, "", .yes, .no, "(a) The refugee is younger than 18 years old;", [], (.fact "(a) The refugee is younger than 18 years old;"), .nonoperative, 87730⟩,
  -- or is a student younger than 22 years old, regularly attending full-time high school, technical or vocational school, or any other secondary school in grade 12 or below or an equivalent level of vocational or technical training.
  ⟨.statement, "", .yes, .no, "or is a student younger than 22 years old, regularly attending full-time high school, technical or vocational school, or any other secondary school in grade 12 or below or an equivalent level of vocational or technical training.", [], (.fact "or is a student younger than 22 years old, regularly attending full-time high school, technical or vocational school, or any other secondary school in grade 12 or below or an equivalent level of vocational or technical training."), .nonoperative, 87731⟩,
  -- A student loses his or her eligibility as a student as soon as he or she: receives a high school diploma or its equivalent, stops regularly attending school, or turns 22 years of age.
  ⟨.statement, "", .yes, .no, "A student loses his or her eligibility as a student as soon as he or she: receives a high school diploma or its equivalent, stops regularly attending school, or turns 22 years of age.", [], (.fact "A student loses his or her eligibility as a student as soon as he or she: receives a high school diploma or its equivalent, stops regularly attending school, or turns 22 years of age."), .nonoperative, 87732⟩,
  -- Regularly attending means attending at least 80% of the days since enrollment.
  ⟨.definition, "Regularly attending", .yes, .no, "attending at least 80% of the days since enrollment", [], (.fact "attending at least 80% of the days since enrollment"), .draft, 87733⟩,
  -- Regular attendance is not interrupted when the student is temporarily absent for reasons accepted by the school or institution, official school or institution vacation, illness or family emergency.
  ⟨.statement, "", .yes, .no, "Regular attendance is not interrupted when the student is temporarily absent for reasons accepted by the school or institution, official school or institution vacation, illness or family emergency.", [], (.fact "Regular attendance is not interrupted when the student is temporarily absent for reasons accepted by the school or institution, official school or institution vacation, illness or family emergency."), .nonoperative, 87734⟩,
  -- The student is considered to be regularly attending through the end of his or her graduation month.
  ⟨.statement, "", .yes, .no, "The student is considered to be regularly attending through the end of his or her graduation month.", [], (.fact "The student is considered to be regularly attending through the end of his or her graduation month."), .nonoperative, 87735⟩,
  -- (b) The refugee is caring for another member of the family who has a physical or mental impairment which requires, as determined by competent medical authority, care in the home on a substantially continuous basis, and no other appropriate member of the family is available.
  ⟨.statement, "", .yes, .no, "(b) The refugee is caring for another member of the family who has a physical or mental impairment which requires, as determined by competent medical authority, care in the home on a substantially continuous basis, and no other appropriate member of the family is available.", [], (.fact "(b) The refugee is caring for another member of the family who has a physical or mental impairment which requires, as determined by competent medical authority, care in the home on a substantially continuous basis, and no other appropriate member of the family is available."), .nonoperative, 87736⟩,
  -- (c) The refugee is ill or injured seriously enough to temporarily prevent entry into employment services for not less than an expected 120 days, as determined by competent medical authority.
  ⟨.statement, "", .yes, .no, "(c) The refugee is ill or injured seriously enough to temporarily prevent entry into employment services for not less than an expected 120 days, as determined by competent medical authority.", [], (.fact "(c) The refugee is ill or injured seriously enough to temporarily prevent entry into employment services for not less than an expected 120 days, as determined by competent medical authority."), .nonoperative, 87737⟩,
  -- (d) The refugee is working 20 hours or more per week in paid employment expected to last a minimum of 30 days.
  ⟨.statement, "", .yes, .no, "(d) The refugee is working 20 hours or more per week in paid employment expected to last a minimum of 30 days.", [⟨"20 hours or more",.ge,20,1,"hour"⟩], (.fact "(d) The refugee is working 20 hours or more per week in paid employment expected to last a minimum of 30 days."), .nonoperative, 87738⟩,
  -- This exemption will continue if there is a temporary break of no longer than ten days in the full-time employment.
  ⟨.procedure, "This exemption", (.fact "if there is a temporary break of no longer than ten days in the full-time employment"), .no, "continue", [], (.fact "continue"), .review, 87739⟩,
  -- (e) The refugee is pregnant, and the child is expected to be born within the next four months.
  ⟨.statement, "", .yes, .no, "(e) The refugee is pregnant, and the child is expected to be born within the next four months.", [], (.fact "(e) The refugee is pregnant, and the child is expected to be born within the next four months."), .nonoperative, 87740⟩,
  -- (f) The refugee is incapacitated by a physical or mental impairment that either alone or when combined with age prevents the person from engaging in employment or training.
  ⟨.statement, "", .yes, .no, "(f) The refugee is incapacitated by a physical or mental impairment that either alone or when combined with age prevents the person from engaging in employment or training.", [], (.fact "(f) The refugee is incapacitated by a physical or mental impairment that either alone or when combined with age prevents the person from engaging in employment or training."), .nonoperative, 87741⟩,
  -- The incapacity is expected to last through the end of the refugee's time eligibility.
  ⟨.statement, "", .yes, .no, "The incapacity is expected to last through the end of the refugee's time eligibility.", [], (.fact "The incapacity is expected to last through the end of the refugee's time eligibility."), .nonoperative, 87742⟩,
  -- (g) The refugee is a parent or other caretaker relative who personally provides full-time care of a child younger than two years of age.
  ⟨.statement, "", .yes, .no, "(g) The refugee is a parent or other caretaker relative who personally provides full-time care of a child younger than two years of age.", [], (.fact "(g) The refugee is a parent or other caretaker relative who personally provides full-time care of a child younger than two years of age."), .nonoperative, 87743⟩,
  -- (h) The refugee is 65 years of age or older.
  ⟨.statement, "", .yes, .no, "(h) The refugee is 65 years of age or older.", [], (.fact "(h) The refugee is 65 years of age or older."), .nonoperative, 87744⟩,
  -- (2) Verification of Exemption. (a) Student status shall be verified by: 1.
  ⟨.duty, "Verification of Exemption. (a) Student status", .yes, .no, "be verified by: 1", [], (.fact "be verified by: 1"), .review, 87745⟩,
  -- Current documentation of high school registration, or a signed statement from an appropriate school authority, or 2.
  ⟨.statement, "", .yes, .no, "Current documentation of high school registration, or a signed statement from an appropriate school authority, or 2.", [], (.fact "Current documentation of high school registration, or a signed statement from an appropriate school authority, or 2."), .nonoperative, 87746⟩,
  -- During summer months, if the documentation listed in 121 CMR 2.725(2)(a)1. is unavailable, one of the following: a. a report card from the last semester of the previous school year;
  ⟨.statement, "", .yes, .no, "During summer months, if the documentation listed in 121 CMR 2.725(2)(a)1. is unavailable, one of the following: a. a report card from the last semester of the previous school year;", [], (.fact "During summer months, if the documentation listed in 121 CMR 2.725(2)(a)1. is unavailable, one of the following: a. a report card from the last semester of the previous school year;"), .nonoperative, 87747⟩,
  -- or b. a course schedule or other notice of attendance for the next school year.
  ⟨.statement, "", .yes, .no, "or b. a course schedule or other notice of attendance for the next school year.", [], (.fact "or b. a course schedule or other notice of attendance for the next school year."), .nonoperative, 87748⟩,
  -- (b) Illness, incapacity, or pregnancy shall be verified by a competent medical authority stating the nature and expected duration of the illness or incapacity, and whether it results in total or limited exclusion from participation;
  ⟨.duty, "Illness, incapacity, or pregnancy", .yes, .no, "be verified by a competent medical authority stating the nature and expected duration of the illness or incapacity, and whether it results in total or limited exclusion from participation", [], (.fact "be verified by a competent medical authority stating the nature and expected duration of the illness or incapacity, and whether it results in total or limited exclusion from participation"), .review, 87749⟩,
  -- or stating the anticipated due date of the pregnancy.
  ⟨.statement, "", .yes, .no, "or stating the anticipated due date of the pregnancy.", [], (.fact "or stating the anticipated due date of the pregnancy."), .nonoperative, 87750⟩,
  -- (c) Employment for at least 20 hours per week shall be verified by the wage stubs or by a signed and dated statement from the employer that states the hours per week and the wage paid.
  ⟨.duty, "Employment for at least 20 hours per week", .yes, .no, "be verified by the wage stubs or by a signed and dated statement from the employer that states the hours per week and the wage paid", [⟨"at least 20 hours",.ge,20,1,"hour"⟩], (.fact "be verified by the wage stubs or by a signed and dated statement from the employer that states the hours per week and the wage paid"), .review, 87751⟩,
  -- (d) Care for children younger than two years of age shall be verified by a self-declaration.
  ⟨.duty, "Care for children younger than two years of age", .yes, .no, "be verified by a self-declaration", [], (.fact "be verified by a self-declaration"), .review, 87752⟩
]
def art6477p1 : Array Rule := #[
  -- (3) Inability to communicate in English does not exempt a refugee from participation.
  ⟨.statement, "", .yes, .no, "(3) Inability to communicate in English does not exempt a refugee from participation.", [], (.fact "(3) Inability to communicate in English does not exempt a refugee from participation."), .nonoperative, 87753⟩
]
def art6477 : Article := ⟨6477,"121 CMR 2.725",(art6477p0 ++ art6477p1)⟩

-- 121 CMR 2.730 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6478p0 : Array Rule := #[
  -- or Refusing Employment (1) All nonexempt participants must cooperate in the development and implementation of the Family Self-sufficiency Plan, maintain participation of a minimum of 20 through 30 hours in Employment Services, and not terminate employment or refuse an appropriate offer of employment that is consistent with the Family Self-sufficiency Plan.
  ⟨.duty, "or Refusing Employment (1) All nonexempt participants", .yes, .no, "cooperate in the development and implementation of the Family Self-sufficiency Plan, maintain participation of a minimum of 20 through 30 hours in Employment Services, and not terminate employment or refuse an appropriate offer of employment that is consistent with the Family Self-sufficiency Plan", [], (.fact "cooperate in the development and implementation of the Family Self-sufficiency Plan, maintain participation of a minimum of 20 through 30 hours in Employment Services, and not terminate employment or refuse an appropriate offer of employment that is consistent with the Family Self-sufficiency Plan"), .review, 87754⟩,
  -- (2) Good cause exists in any of these conditions:
  ⟨.statement, "", .yes, .no, "(2) Good cause exists in any of these conditions:", [], (.fact "(2) Good cause exists in any of these conditions:"), .nonoperative, 87755⟩,
  -- (a) The employer discriminates in terms of age, sex, race, religion, ethnic origin, sexual orientation, or physical or mental disability or has sexually harassed an employee.
  ⟨.statement, "", .yes, .no, "(a) The employer discriminates in terms of age, sex, race, religion, ethnic origin, sexual orientation, or physical or mental disability or has sexually harassed an employee.", [], (.fact "(a) The employer discriminates in terms of age, sex, race, religion, ethnic origin, sexual orientation, or physical or mental disability or has sexually harassed an employee."), .nonoperative, 87756⟩,
  -- The participant shall verify discrimination by submitting his or her own dated and signed statement.
  ⟨.duty, "The participant", .yes, .no, "verify discrimination by submitting his or her own dated and signed statement", [], (.fact "verify discrimination by submitting his or her own dated and signed statement"), .review, 87757⟩,
  -- When appropriate, the Case Management Provider may make third-party contacts for further verification.
  ⟨.permission, "the Case Management Provider", (.fact "When appropriate"), .no, "make third-party contacts for further verification", [], (.fact "make third-party contacts for further verification"), .draft, 87758⟩,
  -- (b) The wage is below the applicable federal or state minimum wage laws.
  ⟨.statement, "", .yes, .no, "(b) The wage is below the applicable federal or state minimum wage laws.", [], (.fact "(b) The wage is below the applicable federal or state minimum wage laws."), .nonoperative, 87759⟩,
  -- The participant shall verify the employer's failure to pay the minimum wage by submitting his or her own dated and signed statement.
  ⟨.duty, "The participant", .yes, .no, "verify the employer's failure to pay the minimum wage by submitting his or her own dated and signed statement", [], (.fact "verify the employer's failure to pay the minimum wage by submitting his or her own dated and signed statement"), .review, 87760⟩,
  -- When appropriate, the Case Management Provider may make third-party contacts for further verification.
  ⟨.permission, "the Case Management Provider", (.fact "When appropriate"), .no, "make third-party contacts for further verification", [], (.fact "make third-party contacts for further verification"), .draft, 87761⟩,
  -- (c) The task performed regularly adversely affects or exceeds the participant's physical or mental health capacity.
  ⟨.statement, "", .yes, .no, "(c) The task performed regularly adversely affects or exceeds the participant's physical or mental health capacity.", [], (.fact "(c) The task performed regularly adversely affects or exceeds the participant's physical or mental health capacity."), .nonoperative, 87762⟩,
  -- A dated and signed statement by a competent medical authority shall verify the physical or mental condition.
  ⟨.duty, "A dated and signed statement by a competent medical authority", .yes, .no, "verify the physical or mental condition", [], (.fact "verify the physical or mental condition"), .review, 87763⟩,
  -- (d) Transportation to and from the place of employment or training cannot reasonably be arranged.
  ⟨.ban, "Transportation to and from the place of employment or training", .yes, .no, "reasonably be arranged", [], (.fact "reasonably be arranged"), .draft, 87764⟩,
  -- The Case Management Provider shall require a dated and signed statement from the participant.
  ⟨.duty, "The Case Management Provider", .yes, .no, "require a dated and signed statement from the participant", [], (.fact "require a dated and signed statement from the participant"), .review, 87765⟩,
  -- If the participant does not have access to private transportation, the case manager should make an independent verification through contact with an appropriate transportation official or by examination of public transportation schedules.
  ⟨.procedure, "the case manager", (.fact "If the participant does not have access to private transportation"), .no, "make an independent verification through contact with an appropriate transportation official or by examination of public transportation schedules", [], (.fact "make an independent verification through contact with an appropriate transportation official or by examination of public transportation schedules"), .review, 87766⟩,
  -- (e) The work or training site violates established health and safety standards.
  ⟨.statement, "", .yes, .no, "(e) The work or training site violates established health and safety standards.", [], (.fact "(e) The work or training site violates established health and safety standards."), .nonoperative, 87767⟩,
  -- The participant shall obtain a written statement from the appropriate local, state or federal enforcement agency or board, if available, to verify this condition.
  ⟨.duty, "The participant", (.fact "if available, to verify this condition"), .no, "obtain a written statement from the appropriate local, state or federal enforcement agency or board", [], (.fact "obtain a written statement from the appropriate local, state or federal enforcement agency or board"), .review, 87768⟩,
  -- If the participant cannot obtain such a statement, the participant may verify the condition with his or her own dated and signed statement, subject to appropriate third-party contact by the case manager.
  ⟨.ban, "", (.both (.fact "If the participant") (.fact "subject to appropriate third-party contact by the case manager")), .no, "obtain such a statement, the participant may verify the condition with his or her own dated and signed statement", [], (.fact "obtain such a statement, the participant may verify the condition with his or her own dated and signed statement"), .review, 87769⟩,
  -- (f) The hours of work exceed eight hours per day or 40 hours per week.
  ⟨.statement, "", .yes, .no, "(f) The hours of work exceed eight hours per day or 40 hours per week.", [], (.fact "(f) The hours of work exceed eight hours per day or 40 hours per week."), .nonoperative, 87770⟩,
  -- The participant shall verify the work hours by submitting his or her own dated and signed statement.
  ⟨.duty, "The participant", .yes, .no, "verify the work hours by submitting his or her own dated and signed statement", [], (.fact "verify the work hours by submitting his or her own dated and signed statement"), .review, 87771⟩,
  -- When appropriate, the Case Management Provider may make third-party contacts for further verification.
  ⟨.permission, "the Case Management Provider", (.fact "When appropriate"), .no, "make third-party contacts for further verification", [], (.fact "make third-party contacts for further verification"), .draft, 87772⟩,
  -- (g) The position offered is vacant due to a strike, lockout or other bona fide labor dispute.
  ⟨.statement, "", .yes, .no, "(g) The position offered is vacant due to a strike, lockout or other bona fide labor dispute.", [], (.fact "(g) The position offered is vacant due to a strike, lockout or other bona fide labor dispute."), .nonoperative, 87773⟩,
  -- The Case Management Provider shall require evidence of a strike, lockout or other bona fide labor dispute by a written statement from either the labor or management collective bargaining representative.
  ⟨.duty, "The Case Management Provider", .yes, .no, "require evidence of a strike, lockout or other bona fide labor dispute by a written statement from either the labor or management collective bargaining representative", [], (.fact "require evidence of a strike, lockout or other bona fide labor dispute by a written statement from either the labor or management collective bargaining representative"), .review, 87774⟩,
  -- If unable to obtain such a statement, the Case Management Provider shall require a written, dated, and signed statement from the participant, subject to appropriate third-party contact by the case manager.
  ⟨.duty, "the Case Management Provider", (.both (.fact "If unable to obtain such a statement") (.fact "subject to appropriate third-party contact by the case manager")), .no, "require a written, dated, and signed statement from the participant", [], (.fact "require a written, dated, and signed statement from the participant"), .review, 87775⟩,
  -- (h) The position does not have Workers Compensation Insurance.
  ⟨.statement, "", .yes, .no, "(h) The position does not have Workers Compensation Insurance.", [], (.fact "(h) The position does not have Workers Compensation Insurance."), .nonoperative, 87776⟩,
  -- The participant shall verify the lack of Workers Compensation Insurance by submitting his or her own dated and signed statement.
  ⟨.duty, "The participant", .yes, .no, "verify the lack of Workers Compensation Insurance by submitting his or her own dated and signed statement", [], (.fact "verify the lack of Workers Compensation Insurance by submitting his or her own dated and signed statement"), .review, 87777⟩
]
def art6478p1 : Array Rule := #[
  -- When appropriate, the Case Management Provider may make third-party contacts for further verification.
  ⟨.permission, "the Case Management Provider", (.fact "When appropriate"), .no, "make third-party contacts for further verification", [], (.fact "make third-party contacts for further verification"), .draft, 87778⟩,
  -- (i) Appropriate childcare is needed and not available.
  ⟨.statement, "", .yes, .no, "(i) Appropriate childcare is needed and not available.", [], (.fact "(i) Appropriate childcare is needed and not available."), .nonoperative, 87779⟩,
  -- The participant shall verify the need for and lack of appropriate child care by submitting his or her own dated and signed statement.
  ⟨.duty, "The participant", .yes, .no, "verify the need for and lack of appropriate child care by submitting his or her own dated and signed statement", [], (.fact "verify the need for and lack of appropriate child care by submitting his or her own dated and signed statement"), .review, 87780⟩,
  -- When appropriate, the Case Management Provider may make third-party contacts and personal observations for further verification.
  ⟨.permission, "the Case Management Provider", (.fact "When appropriate"), .no, "make third-party contacts and personal observations for further verification", [], (.fact "make third-party contacts and personal observations for further verification"), .review, 87781⟩,
  -- (j) Acts or omissions of the employer or conditions in the workplace render it unreasonably difficult for the participant to accept or remain on the job.
  ⟨.statement, "", .yes, .no, "(j) Acts or omissions of the employer or conditions in the workplace render it unreasonably difficult for the participant to accept or remain on the job.", [], (.fact "(j) Acts or omissions of the employer or conditions in the workplace render it unreasonably difficult for the participant to accept or remain on the job."), .nonoperative, 87782⟩,
  -- When appropriate, the Case Management Provider may make third-party contacts and personal observations for verification in addition to whatever verification is submitted by the refugee.
  ⟨.permission, "the Case Management Provider", (.fact "When appropriate"), .no, "make third-party contacts and personal observations for verification in addition to whatever verification is submitted by the refugee", [], (.fact "make third-party contacts and personal observations for verification in addition to whatever verification is submitted by the refugee"), .review, 87783⟩
]
def art6478 : Article := ⟨6478,"121 CMR 2.730",(art6478p0 ++ art6478p1)⟩

-- 121 CMR 2.800 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6479p0 : Array Rule := #[
  -- (1) Noncompliance. A refugee who is required to participate in Employment Services is in noncompliance if:
  ⟨.duty, "Noncompliance. A refugee", (.both (.fact "if") (.fact "who")), .no, "participate in Employment Services is in noncompliance", [], (.fact "participate in Employment Services is in noncompliance"), .review, 87784⟩,
  -- (a) The refugee fails to meet his or her 20 through 30 hours of participation per week, as required in the Family Self-sufficiency Plan, or otherwise fails to cooperate as required by 121 CMR 2.000;
  ⟨.statement, "", .yes, .no, "(a) The refugee fails to meet his or her 20 through 30 hours of participation per week, as required in the Family Self-sufficiency Plan, or otherwise fails to cooperate as required by 121 CMR 2.000;", [], (.fact "(a) The refugee fails to meet his or her 20 through 30 hours of participation per week, as required in the Family Self-sufficiency Plan, or otherwise fails to cooperate as required by 121 CMR 2.000;"), .nonoperative, 87785⟩,
  -- or (b) A refugee has terminated employment or refuses an appropriate offer of employment without good cause.
  ⟨.statement, "", .yes, .no, "or (b) A refugee has terminated employment or refuses an appropriate offer of employment without good cause.", [], (.fact "or (b) A refugee has terminated employment or refuses an appropriate offer of employment without good cause."), .nonoperative, 87786⟩,
  -- (2) Noncompliance Corrected. A refugee may reestablish compliance by signing a Conciliation Agreement, and:
  ⟨.permission, "Noncompliance Corrected. A refugee", .yes, .no, "reestablish compliance by signing a Conciliation Agreement, and", [], (.fact "reestablish compliance by signing a Conciliation Agreement, and"), .review, 87787⟩,
  -- (a) If the noncompliance is for failure to meet the requirements of the Family Self-sufficiency Plan, by meeting the requirements of the Plan or agreeing to a revised Plan and otherwise cooperating.
  ⟨.statement, "", .yes, .no, "(a) If the noncompliance is for failure to meet the requirements of the Family Self-sufficiency Plan, by meeting the requirements of the Plan or agreeing to a revised Plan and otherwise cooperating.", [], (.fact "(a) If the noncompliance is for failure to meet the requirements of the Family Self-sufficiency Plan, by meeting the requirements of the Plan or agreeing to a revised Plan and otherwise cooperating."), .nonoperative, 87788⟩,
  -- (b) If the noncompliance is for terminating employment or refusing an appropriate offer of employment without good cause, by returning to or accepting the employment if it is still available;
  ⟨.statement, "", .yes, .no, "(b) If the noncompliance is for terminating employment or refusing an appropriate offer of employment without good cause, by returning to or accepting the employment if it is still available;", [], (.fact "(b) If the noncompliance is for terminating employment or refusing an appropriate offer of employment without good cause, by returning to or accepting the employment if it is still available;"), .nonoperative, 87789⟩,
  -- or, if the position is no longer available, by agreeing to accept the next available appropriate offer of employment and/or agreeing to a revised Plan and otherwise cooperating.
  ⟨.statement, "", .yes, .no, "or, if the position is no longer available, by agreeing to accept the next available appropriate offer of employment and/or agreeing to a revised Plan and otherwise cooperating.", [], (.fact "or, if the position is no longer available, by agreeing to accept the next available appropriate offer of employment and/or agreeing to a revised Plan and otherwise cooperating."), .nonoperative, 87790⟩
]
def art6479 : Article := ⟨6479,"121 CMR 2.800",art6479p0⟩

-- 121 CMR 2.805 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6480p0 : Array Rule := #[
  -- (1) Finding of Noncompliance. Before a case manager issues a finding of noncompliance, he or she shall consult with the Case Management supervisor.
  ⟨.duty, "Finding of Noncompliance. Before a case manager issues a finding of noncompliance, he or she", .yes, .no, "consult with the Case Management supervisor", [], (.fact "consult with the Case Management supervisor"), .review, 87791⟩,
  -- If the supervisor agrees with a finding of noncompliance, the Case Management Provider shall initiate a conciliation period during which every effort shall be made to bring about a resolution of any disputes concerning participation.
  ⟨.duty, "the Case Management Provider", (.fact "If the supervisor agrees with a finding of noncompliance"), .no, "initiate a conciliation period during which every effort shall be made to bring about a resolution of any disputes concerning participation", [], (.fact "initiate a conciliation period during which every effort shall be made to bring about a resolution of any disputes concerning participation"), .review, 87792⟩,
  -- (2) Notice of Conciliation. The Case Management Provider shall within one working day of the supervisor's concurrence with the finding of noncompliance, send the participant a notice of its finding and of its initiation of the conciliation period, and schedule an appointment for a meeting between the participant and the case manager.
  ⟨.duty, "Notice of Conciliation. The Case Management Provider", .yes, .no, "within one working day of the supervisor's concurrence with the finding of noncompliance, send the participant a notice of its finding and of its initiation of the conciliation period, and schedule an appointment for a meeting between the participant and the case manager", [⟨"within one working day",.le,1,1,"working day"⟩], (.fact "within one working day of the supervisor's concurrence with the finding of noncompliance, send the participant a notice of its finding and of its initiation of the conciliation period, and schedule an appointment for a meeting between the participant and the case manager"), .review, 87793⟩,
  -- The written notice shall include an explanation of the reason(s) for the finding of noncompliance, the consequences of failure or refusal to cooperate, a description of the conciliation process, the right to have a representative present, the right to have supervisory staff present, the timelines for action, the consequences of continued noncompliance, and the applicant's or participant's right to appeal an adverse finding.
  ⟨.inclusion, "The written notice", .yes, .no, "an explanation of the reason(s) for the finding of noncompliance, the consequences of failure or refusal to cooperate, a description of the conciliation process, the right to have a representative present, the right to have supervisory staff present, the timelines for action, the consequences of continued noncompliance, and the applicant's or participant's right to appeal an adverse finding", [], (.fact "an explanation of the reason(s) for the finding of noncompliance, the consequences of failure or refusal to cooperate, a description of the conciliation process, the right to have a representative present, the right to have supervisory staff present, the timelines for action, the consequences of continued noncompliance, and the applicant's or participant's right to appeal an adverse finding"), .review, 87794⟩,
  -- The conciliation period shall last a maximum of ten business days following the date of the Notice.
  ⟨.duty, "The conciliation period", .yes, .no, "last a maximum of ten business days following the date of the Notice", [], (.fact "last a maximum of ten business days following the date of the Notice"), .review, 87795⟩,
  -- (3) Conciliation Meeting. The conciliation meeting shall be informal.
  ⟨.duty, "Conciliation Meeting. The conciliation meeting", .yes, .no, "be informal", [], (.fact "be informal"), .review, 87796⟩,
  -- The participant shall be given every opportunity to clarify his or her actions or inactions, including the opportunity to establish good cause even if this was previously rejected.
  ⟨.duty, "The participant", (.fact "if this was previously rejected"), .no, "be given every opportunity to clarify his or her actions or inactions, including the opportunity to establish good cause even", [], (.fact "be given every opportunity to clarify his or her actions or inactions, including the opportunity to establish good cause even"), .review, 87797⟩,
  -- The Case Management Provider shall explain the steps necessary to come into compliance and the consequences of failing to and shall address as many of the participant's concerns as possible.
  ⟨.duty, "The Case Management Provider", .yes, .no, "explain the steps necessary to come into compliance and the consequences of failing to and shall address as many of the participant's concerns as possible", [], (.both (.fact "explain the steps necessary to come into compliance and the consequences of failing to") (.fact "address as many of the participant's concerns as possible")), .review, 87798⟩,
  -- Every effort shall be made to resolve the matter at this meeting in a manner that will eliminate the need for further action.
  ⟨.duty, "Every effort", .yes, .no, "be made to resolve the matter at this meeting in a manner that will eliminate the need for further action", [], (.fact "be made to resolve the matter at this meeting in a manner that will eliminate the need for further action"), .review, 87799⟩,
  -- (4) Successful Conciliation. The conciliation shall be considered successful if:
  ⟨.construction, "Successful Conciliation. The conciliation", (.fact "if"), .no, "be considered successful", [], (.fact "be considered successful"), .review, 87800⟩,
  -- (a) after conciliation, the Case Management Provider, based upon additional or corrected facts received during the conciliation process, withdraws the finding of noncompliance;
  ⟨.statement, "", .yes, .no, "(a) after conciliation, the Case Management Provider, based upon additional or corrected facts received during the conciliation process, withdraws the finding of noncompliance;", [], (.fact "(a) after conciliation, the Case Management Provider, based upon additional or corrected facts received during the conciliation process, withdraws the finding of noncompliance;"), .nonoperative, 87801⟩,
  -- or (b) during conciliation, the participant agrees, by signing the Conciliation Agreement, to cure the noncompliance and agrees to any revisions in the Family Self-sufficiency Plan that reflect the steps necessary to come into compliance.
  ⟨.procedure, "or (b) during conciliation, the participant agrees, by signing the Conciliation Agreement, to cure the noncompliance and", .yes, .no, "any revisions in the Family Self-sufficiency Plan that reflect the steps necessary to come into compliance", [], (.fact "any revisions in the Family Self-sufficiency Plan that reflect the steps necessary to come into compliance"), .review, 87802⟩,
  -- (5) Unsuccessful Conciliation. If after the conciliation is completed, the Case Management Provider finds the participant(s) in noncompliance with MRRP requirements, the Case Management Provider shall sanction the participant.
  ⟨.duty, "Unsuccessful Conciliation. the Case Management Provider finds the participant(s) in noncompliance with MRRP requirements, the Case Management Provider", (.fact "If after the conciliation is completed"), .no, "sanction the participant", [], (.fact "sanction the participant"), .review, 87803⟩,
  -- See 121 CMR 2.810.
  ⟨.statement, "", .yes, .no, "See 121 CMR 2.810.", [], (.fact "See 121 CMR 2.810."), .nonoperative, 87804⟩
]
def art6480 : Article := ⟨6480,"121 CMR 2.805",art6480p0⟩

-- 121 CMR 2.810 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6481p0 : Array Rule := #[
  -- (1) If after the conciliation is completed, the Case Management Provider finds the participant(s) in noncompliance, it shall send a timely notice as follows:
  ⟨.duty, "the Case Management Provider finds the participant(s) in noncompliance, it", (.fact "If after the conciliation is completed"), .no, "send a timely notice as follows", [], (.fact "send a timely notice as follows"), .review, 87805⟩,
  -- (a) If the noncompliance is for failure to meet the requirements for participation in the Family Self-sufficiency Plan, in the case of a nonexempt participant, the notice shall terminate his or her portion of Refugee Cash Assistance and other services and benefits under the MRRP for a period of at least one month.
  ⟨.duty, "in the case of a nonexempt participant, the notice", (.fact "If the noncompliance is for failure to meet the requirements for participation in the Family Self-sufficiency Plan"), .no, "terminate his or her portion of Refugee Cash Assistance and other services and benefits under the MRRP for a period of at least one month", [⟨"at least one month",.ge,1,1,"month"⟩], (.fact "terminate his or her portion of Refugee Cash Assistance and other services and benefits under the MRRP for a period of at least one month"), .review, 87806⟩,
  -- (b) If a nonexempt participant is in noncompliance for the first time for terminating employment or refusing an appropriate offer of employment without good cause, the notice shall terminate his or her portion of Refugee Cash Assistance and other services and benefits under MRRP for the participant for a period of at least one month.
  ⟨.duty, "the notice", (.fact "If a nonexempt participant is in noncompliance for the first time for terminating employment or refusing an appropriate offer of employment without good cause"), .no, "terminate his or her portion of Refugee Cash Assistance and other services and benefits under MRRP for the participant for a period of at least one month", [⟨"at least one month",.ge,1,1,"month"⟩], (.fact "terminate his or her portion of Refugee Cash Assistance and other services and benefits under MRRP for the participant for a period of at least one month"), .review, 87807⟩,
  -- For a second noncompliance by the same participant for this reason, the notice shall terminate eligibility for the participant for Refugee Cash Assistance and other services and benefits under MRRP for at least two months.
  ⟨.duty, "For a second noncompliance by the same participant for this reason, the notice", .yes, .no, "terminate eligibility for the participant for Refugee Cash Assistance and other services and benefits under MRRP for at least two months", [⟨"at least two months",.ge,2,1,"month"⟩], (.fact "terminate eligibility for the participant for Refugee Cash Assistance and other services and benefits under MRRP for at least two months"), .review, 87808⟩,
  -- (2) In addition to the other requirements of timely notice, the notice shall also state when and if the participant may reapply for services.
  ⟨.duty, "In addition to the other requirements of timely notice, the notice", (.both (.fact "when") (.fact "if the participant may reapply for services")), .no, "also state", [], (.fact "also state"), .review, 87809⟩,
  -- (3) 121 CMR 2.810 does not apply to Refugee Medical Assistance eligibility.
  ⟨.exceptionRule, "121 CMR 2.810", .yes, .no, "Refugee Medical Assistance eligibility", [], (.fact "Refugee Medical Assistance eligibility"), .review, 87810⟩
]
def art6481 : Article := ⟨6481,"121 CMR 2.810",art6481p0⟩

-- 121 CMR 2.815 https://www.mass.gov/regulations/121-CMR-200-massachusetts-refugee-resettlement-program
def art6482p0 : Array Rule := #[
  -- Case Management Providers shall have for distribution to every participant, procedures written in English and in the participant's language which explain participation requirements, good cause, the procedures and sanctions for noncompliance, and outline the appeal process.
  ⟨.duty, "Case Management Providers", .yes, .no, "have for distribution to every participant, procedures written in English and in the participant's language which explain participation requirements, good cause, the procedures and sanctions for noncompliance, and outline the appeal process", [], (.fact "have for distribution to every participant, procedures written in English and in the participant's language which explain participation requirements, good cause, the procedures and sanctions for noncompliance, and outline the appeal process"), .review, 87811⟩,
  -- Any notices not in a refugee's language shall contain a Provider statement confirming that the refugee received assistance translating program notices or letters.
  ⟨.duty, "Any notices not in a refugee's language", .yes, .no, "contain a Provider statement confirming that the refugee received assistance translating program notices or letters", [], (.fact "contain a Provider statement confirming that the refugee received assistance translating program notices or letters"), .review, 87812⟩,
  -- REGULATORY AUTHORITY 121 CMR 2.000: M.G.L. c. 6, §§ 206 and 207;
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 121 CMR 2.000: M.G.L. c. 6, §§ 206 and 207;", [], (.fact "REGULATORY AUTHORITY 121 CMR 2.000: M.G.L. c. 6, §§ 206 and 207;"), .nonoperative, 87813⟩,
  -- c. 30A; 8 USC 1521, 1522(e)(7); 45 CFR 205.10, 400.23 and 400.83.
  ⟨.statement, "", .yes, .no, "c. 30A; 8 USC 1521, 1522(e)(7); 45 CFR 205.10, 400.23 and 400.83.", [], (.fact "c. 30A; 8 USC 1521, 1522(e)(7); 45 CFR 205.10, 400.23 and 400.83."), .nonoperative, 87814⟩
]
def art6482 : Article := ⟨6482,"121 CMR 2.815",art6482p0⟩

-- 121 CMR 3.050 https://www.mass.gov/regulations/121-CMR-300-auxiliary-activities
def art6483p0 : Array Rule := #[
  -- 121 CMR 3.000 describes activities that affect the delivery of benefits and are required to ensure the proper and accurate direction of funds under the Massachusetts Refugee Resettlement Program (MRRP).
  ⟨.duty, "121 CMR 3.000 describes activities", (.fact "that affect the delivery of benefits and"), .no, "ensure the proper and accurate direction of funds under the Massachusetts Refugee Resettlement Program (MRRP)", [], (.fact "ensure the proper and accurate direction of funds under the Massachusetts Refugee Resettlement Program (MRRP)"), .review, 87815⟩,
  -- Auxiliary activities include: (a) Complaints and Inquiries, 121 CMR 3.100 through 3.150;
  ⟨.inclusion, "Auxiliary activities", .yes, .no, "(a) Complaints and Inquiries, 121 CMR 3.100 through 3.150", [], (.fact "(a) Complaints and Inquiries, 121 CMR 3.100 through 3.150"), .review, 87816⟩,
  -- (b) Overpayments, Underpayments, Corrections and Recovery, 121 CMR 3.200 through 3.240;
  ⟨.statement, "", .yes, .no, "(b) Overpayments, Underpayments, Corrections and Recovery, 121 CMR 3.200 through 3.240;", [], (.fact "(b) Overpayments, Underpayments, Corrections and Recovery, 121 CMR 3.200 through 3.240;"), .nonoperative, 87817⟩,
  -- (c) Prevention of False or Erroneous Representation, 121 CMR 3.300;
  ⟨.statement, "", .yes, .no, "(c) Prevention of False or Erroneous Representation, 121 CMR 3.300;", [], (.fact "(c) Prevention of False or Erroneous Representation, 121 CMR 3.300;"), .nonoperative, 87818⟩,
  -- (d) Lost and Stolen Checks, 121 CMR 3.400 through 3.420;
  ⟨.statement, "", .yes, .no, "(d) Lost and Stolen Checks, 121 CMR 3.400 through 3.420;", [], (.fact "(d) Lost and Stolen Checks, 121 CMR 3.400 through 3.420;"), .nonoperative, 87819⟩,
  -- and (e) Quality Control, 121 CMR 3.500.
  ⟨.statement, "", .yes, .no, "and (e) Quality Control, 121 CMR 3.500.", [], (.fact "and (e) Quality Control, 121 CMR 3.500."), .nonoperative, 87820⟩
]
def art6483 : Article := ⟨6483,"121 CMR 3.050",art6483p0⟩

-- 121 CMR 3.100 https://www.mass.gov/regulations/121-CMR-300-auxiliary-activities
def art6484p0 : Array Rule := #[
  -- (1) A complaint is an oral or written communication expressing dissatisfaction with or inquiring about the policies and procedures of MRRP or the practices of the Office for Refugees and Immigrants (ORI) or a Case Management Provider in administering it.
  ⟨.statement, "", .yes, .no, "(1) A complaint is an oral or written communication expressing dissatisfaction with or inquiring about the policies and procedures of MRRP or the practices of the Office for Refugees and Immigrants (ORI) or a Case Management Provider in administering it.", [], (.fact "(1) A complaint is an oral or written communication expressing dissatisfaction with or inquiring about the policies and procedures of MRRP or the practices of the Office for Refugees and Immigrants (ORI) or a Case Management Provider in administering it."), .nonoperative, 87821⟩,
  -- Complaints may be made by persons, institutions, or other agencies.
  ⟨.permission, "Complaints", .yes, .no, "be made by persons, institutions, or other agencies", [], (.fact "be made by persons, institutions, or other agencies"), .review, 87822⟩,
  -- A complaint may be oral or in writing.
  ⟨.permission, "A complaint", .yes, .no, "be oral or in writing", [], (.fact "be oral or in writing"), .review, 87823⟩,
  -- (2) Case Management Providers shall have written complaint procedures which at minimum shall:
  ⟨.duty, "Case Management Providers", .yes, .no, "have written complaint procedures which at minimum shall", [], (.fact "have written complaint procedures which at minimum shall"), .review, 87824⟩,
  -- (a) Be given to anyone who requests them;
  ⟨.statement, "", .yes, .no, "(a) Be given to anyone who requests them;", [], (.fact "(a) Be given to anyone who requests them;"), .nonoperative, 87825⟩,
  -- (b) Provide that a complainant who is dissatisfied with a lower level staff response shall receive a response from the director of the agency;
  ⟨.duty, "Provide", (.fact "that a complainant who is dissatisfied with a lower level staff response"), .no, "receive a response from the director of the agency", [], (.fact "receive a response from the director of the agency"), .review, 87826⟩,
  -- and (c) Provide that if the complainant is dissatisfied with the Case Management Provider's response and requests further review, the complaint will be forwarded to ORI for response.
  ⟨.procedure, "and (c) Provide", (.both (.fact "if the complainant is dissatisfied with the Case Management Provider's response and requests further review") (.fact "that the complaint")), .no, "be forwarded to ORI for response", [], (.fact "be forwarded to ORI for response"), .review, 87827⟩
]
def art6484 : Article := ⟨6484,"121 CMR 3.100",art6484p0⟩

-- 121 CMR 3.150 https://www.mass.gov/regulations/121-CMR-300-auxiliary-activities
def art6485p0 : Array Rule := #[
  -- (1) General Inquiries. The Case Management Provider and Employment Services Provider shall respond promptly to general inquiries related to the MRRP.
  ⟨.duty, "General Inquiries. The Case Management Provider and Employment Services Provider", .yes, .no, "respond promptly to general inquiries related to the MRRP", [], (.fact "respond promptly to general inquiries related to the MRRP"), .review, 87828⟩,
  -- (2) Case Inquiries. The Case Management Provider and Employment Services Provider shall respond to case specific inquiries subject to the confidentiality requirements of M.G.L. c. 66A and 45 CFR 400.27.
  ⟨.duty, "Case Inquiries. The Case Management Provider and Employment Services Provider", (.fact "subject to the confidentiality requirements of M.G.L. c. 66A and 45 CFR 400.27"), .no, "respond to case specific inquiries", [], (.fact "respond to case specific inquiries"), .review, 87829⟩,
  -- (MA REG. # 1328, Dated 12-16-16)
  ⟨.statement, "", .yes, .no, "(MA REG. # 1328, Dated 12-16-16)", [], (.fact "(MA REG. # 1328, Dated 12-16-16)"), .nonoperative, 87830⟩
]
def art6485 : Article := ⟨6485,"121 CMR 3.150",art6485p0⟩

-- 121 CMR 3.200 https://www.mass.gov/regulations/121-CMR-300-auxiliary-activities
def art6486p0 : Array Rule := #[
  -- (1) An overpayment to an assistance unit is a payment for which the assistance unit is ineligible or a payment that exceeds the amount for which the assistance unit is eligible.
  ⟨.exclusion, "An overpayment to an assistance unit is a payment for", (.fact "which the assistance unit"), .no, "or a payment that exceeds the amount for which the assistance unit is eligible", [], (.fact "or a payment that exceeds the amount for which the assistance unit is eligible"), .review, 87831⟩,
  -- An overpayment may result from ORI error;
  ⟨.permission, "An overpayment", .yes, .no, "result from ORI error", [], (.fact "result from ORI error"), .review, 87832⟩,
  -- Case Management Provider error; participant error, misrepresentation or withholding of information, including failure to report changes affecting eligibility or grant amount within five working days of the change(s);
  ⟨.statement, "", .yes, .no, "Case Management Provider error; participant error, misrepresentation or withholding of information, including failure to report changes affecting eligibility or grant amount within five working days of the change(s);", [], (.fact "Case Management Provider error; participant error, misrepresentation or withholding of information, including failure to report changes affecting eligibility or grant amount within five working days of the change(s);"), .nonoperative, 87833⟩,
  -- or payment of assistance pending implementation of a fair hearing decision in which a proposed action is upheld.
  ⟨.statement, "", .yes, .no, "or payment of assistance pending implementation of a fair hearing decision in which a proposed action is upheld.", [], (.fact "or payment of assistance pending implementation of a fair hearing decision in which a proposed action is upheld."), .nonoperative, 87834⟩,
  -- (2) An underpayment is a payment to an assistance unit which is less than the amount for which the assistance unit was eligible or a failure to issue a payment due to an eligible assistance unit.
  ⟨.statement, "", .yes, .no, "(2) An underpayment is a payment to an assistance unit which is less than the amount for which the assistance unit was eligible or a failure to issue a payment due to an eligible assistance unit.", [], (.fact "(2) An underpayment is a payment to an assistance unit which is less than the amount for which the assistance unit was eligible or a failure to issue a payment due to an eligible assistance unit."), .nonoperative, 87835⟩
]
def art6486 : Article := ⟨6486,"121 CMR 3.200",art6486p0⟩

-- 121 CMR 3.210 https://www.mass.gov/regulations/121-CMR-300-auxiliary-activities
def art6487p0 : Array Rule := #[
  -- (1) Identification and Correction. The Case Management Provider has the responsibility to identify and to correct overpayments and underpayments of cash assistance.
  ⟨.statement, "", .yes, .no, "(1) Identification and Correction. The Case Management Provider has the responsibility to identify and to correct overpayments and underpayments of cash assistance.", [], (.fact "(1) Identification and Correction. The Case Management Provider has the responsibility to identify and to correct overpayments and underpayments of cash assistance."), .nonoperative, 87836⟩,
  -- If both an underpayment and an overpayment exist, the Case Management Provider may offset one against the other before correcting the payment if the existence and amount of both the underpayment and the overpayment can be promptly determined.
  ⟨.permission, "the Case Management Provider", (.both (.fact "If both an underpayment and an overpayment exist") (.fact "if the existence and amount of both the underpayment and the overpayment can be promptly determined")), .no, "offset one against the other before correcting the payment", [], (.fact "offset one against the other before correcting the payment"), .review, 87837⟩,
  -- Otherwise, the Case Management Provider shall proceed to correct the underpayment and overpayment independently.
  ⟨.duty, "Otherwise, the Case Management Provider", .yes, .no, "proceed to correct the underpayment and overpayment independently", [], (.fact "proceed to correct the underpayment and overpayment independently"), .review, 87838⟩,
  -- (2) Underpayments. Upon notification by a Case Management Provider, ORI shall promptly correct underpayments.
  ⟨.duty, "Underpayments. ORI", (.fact "Upon notification by a Case Management Provider"), .no, "promptly correct underpayments", [], (.fact "promptly correct underpayments"), .review, 87839⟩,
  -- The Case Management Provider shall explain in writing to the participant the amount and cause of the underpayment and advise the participant of the right to request a fair hearing if he or she disputes the amount.
  ⟨.duty, "The Case Management Provider", (.fact "if he or she disputes the amount"), .no, "explain in writing to the participant the amount and cause of the underpayment and advise the participant of the right to request a fair hearing", [], (.fact "explain in writing to the participant the amount and cause of the underpayment and advise the participant of the right to request a fair hearing"), .review, 87840⟩,
  -- Retroactive corrections of underpayments are not income for purposes of determining eligibility and amount of assistance.
  ⟨.statement, "", .yes, .no, "Retroactive corrections of underpayments are not income for purposes of determining eligibility and amount of assistance.", [], (.fact "Retroactive corrections of underpayments are not income for purposes of determining eligibility and amount of assistance."), .nonoperative, 87841⟩,
  -- A refugee may request the correction of an underpayment, appeal the denial or failure to act on such request and appeal the amount determined to have been underpaid.
  ⟨.permission, "A refugee", .yes, .no, "request the correction of an underpayment, appeal the denial or failure to act on such request and appeal the amount determined to have been underpaid", [], (.fact "request the correction of an underpayment, appeal the denial or failure to act on such request and appeal the amount determined to have been underpaid"), .review, 87842⟩,
  -- (3) Overpayments. All overpayments are subject to recovery.
  ⟨.scope, "Overpayments. All overpayments", .yes, .no, "recovery", [], (.fact "recovery"), .review, 87843⟩,
  -- The Case Management Provider shall give the participant an opportunity for a conference in which the Case Management Provider shall give the reason(s) for the overpayment, describe the factual basis for the existence and amount of the overpayment, and explain, when appropriate, the methods of repayment available to the participant.
  ⟨.duty, "The Case Management Provider", (.fact "when appropriate, the methods of repayment available to the participant"), .no, "give the participant an opportunity for a conference in which the Case Management Provider shall give the reason(s) for the overpayment, describe the factual basis for the existence and amount of the overpayment, and explain", [], (.fact "give the participant an opportunity for a conference in which the Case Management Provider shall give the reason(s) for the overpayment, describe the factual basis for the existence and amount of the overpayment, and explain"), .review, 87844⟩,
  -- The participant may furnish information concerning the amount of the overpayment.
  ⟨.permission, "The participant", .yes, .no, "furnish information concerning the amount of the overpayment", [], (.fact "furnish information concerning the amount of the overpayment"), .draft, 87845⟩,
  -- The Case Management Provider shall give the participant timely notice (121 CMR 2.660: Notice), unless waived in writing by the refugee, before acting to recoup an overpayment.
  ⟨.duty, "The Case Management Provider", .yes, (.fact "unless waived in writing by the refugee, before acting to recoup an overpayment"), "give the participant timely notice (121 CMR 2.660: Notice)", [], (.fact "give the participant timely notice (121 CMR 2.660: Notice)"), .review, 87846⟩
]
def art6487 : Article := ⟨6487,"121 CMR 3.210",art6487p0⟩

-- 121 CMR 3.220 https://www.mass.gov/regulations/121-CMR-300-auxiliary-activities
def art6488p0 : Array Rule := #[
  -- (1) Method of Recovery. (a) The Case Management Provider shall seek recovery of an overpayment from current and previous MRRP participants.
  ⟨.duty, "Method of Recovery. (a) The Case Management Provider", .yes, .no, "seek recovery of an overpayment from current and previous MRRP participants", [], (.fact "seek recovery of an overpayment from current and previous MRRP participants"), .review, 87847⟩,
  -- (b) The methods of recovery shall be by: 1. recoupment, which is the recovery of an overpayment by means of a reduction in the assistance unit's grant;
  ⟨.duty, "The methods of recovery", .yes, .no, "be by: 1. recoupment, which is the recovery of an overpayment by means of a reduction in the assistance unit's grant", [], (.fact "be by: 1. recoupment, which is the recovery of an overpayment by means of a reduction in the assistance unit's grant"), .review, 87848⟩,
  -- 2. a lump sum payment; 3. installment payments;
  ⟨.statement, "", .yes, .no, "2. a lump sum payment; 3. installment payments;", [], (.fact "2. a lump sum payment; 3. installment payments;"), .nonoperative, 87849⟩,
  -- or 4. a combination of the three.
  ⟨.statement, "", .yes, .no, "or 4. a combination of the three.", [], (.fact "or 4. a combination of the three."), .nonoperative, 87850⟩,
  -- (c) If a participant refuses to pay or fails to comply with an agreement to repay through a lump sum payment or installment payments or a combination of methods, he or she shall be required to repay the remaining overpayment by recoupment.
  ⟨.duty, "he or she", (.fact "If a participant refuses to pay or fails to comply with an agreement to repay through a lump sum payment or installment payments or a combination of methods"), .no, "be required to repay the remaining overpayment by recoupment", [], (.fact "be required to repay the remaining overpayment by recoupment"), .review, 87851⟩,
  -- (d) The Case Management Provider shall recover overpayments only from the assistance unit that was overpaid.
  ⟨.duty, "The Case Management Provider", .yes, .no, "recover overpayments only from the assistance unit that was overpaid", [], (.fact "recover overpayments only from the assistance unit that was overpaid"), .review, 87852⟩,
  -- (2) Effect on Refugee Cash Assistance Status.
  ⟨.statement, "", .yes, .no, "(2) Effect on Refugee Cash Assistance Status.", [], (.fact "(2) Effect on Refugee Cash Assistance Status."), .nonoperative, 87853⟩,
  -- If through recoupment the monthly grant amount is reduced to zero, the assistance unit shall be considered still to be receiving assistance.
  ⟨.construction, "the assistance unit", (.fact "If through recoupment the monthly grant amount is reduced to zero"), .no, "be considered still to be receiving assistance", [], (.fact "be considered still to be receiving assistance"), .review, 87854⟩,
  -- The amount to be used in redetermining eligibility shall be the original amount of the cash assistance, that does not include the amount of the recoupment.
  ⟨.construction, "The amount to be used in redetermining eligibility", .yes, .no, "be the original amount of the cash assistance, that does not include the amount of the recoupment", [], (.fact "be the original amount of the cash assistance, that does not include the amount of the recoupment"), .review, 87855⟩,
  -- (3) Amount of Recovery. The Case Management Provider shall recover overpayments as long as the assistance unit retains from its assistance grant and other gross income combined a monthly amount equal to 90% of the appropriate Standard of Assistance.
  ⟨.duty, "Amount of Recovery. The Case Management Provider", .yes, .no, "recover overpayments as long as the assistance unit retains from its assistance grant and other gross income combined a monthly amount equal to 90% of the appropriate Standard of Assistance", [], (.fact "recover overpayments as long as the assistance unit retains from its assistance grant and other gross income combined a monthly amount equal to 90% of the appropriate Standard of Assistance"), .review, 87856⟩,
  -- In determining gross income, earned income shall be determined without application of the Work-related Expense Deduction, Dependent Care Deduction or $30 and a Disregard (121 CMR 2.535: Deductions from Earned Income).
  ⟨.duty, "In determining gross income, earned income", .yes, .no, "be determined without application of the Work-related Expense Deduction, Dependent Care Deduction or $30 and a Disregard (121 CMR 2.535: Deductions from Earned Income)", [], (.fact "be determined without application of the Work-related Expense Deduction, Dependent Care Deduction or $30 and a Disregard (121 CMR 2.535: Deductions from Earned Income)"), .review, 87857⟩
]
def art6488 : Article := ⟨6488,"121 CMR 3.220",art6488p0⟩

-- 121 CMR 3.230 https://www.mass.gov/regulations/121-CMR-300-auxiliary-activities
def art6489p0 : Array Rule := #[
  -- Recovery shall continue after cash assistance terminates unless ORI determines it is no longer cost-effective.
  ⟨.duty, "Recovery", .yes, (.fact "unless ORI determines it is no longer cost-effective"), "continue after cash assistance terminates", [], (.fact "continue after cash assistance terminates"), .draft, 87858⟩,
  -- When cash assistance terminates while an overpayment is still due, or when an overpayment is discovered after the cash assistance terminates, the Case Management Provider shall attempt to arrive at an agreement with the refugee for repayment through installments or lump sum or combination of the two.
  ⟨.duty, "or the Case Management Provider", (.both (.fact "When cash assistance terminates while an overpayment is still due") (.fact "when an overpayment is discovered after the cash assistance terminates")), .no, "attempt to arrive at an agreement with the refugee for repayment through installments or lump sum or combination of the two", [], (.fact "attempt to arrive at an agreement with the refugee for repayment through installments or lump sum or combination of the two"), .review, 87859⟩,
  -- If the Case Management Provider and refugee are unable to reach an agreement, or if they reach an agreement and the refugee fails to adhere to it, the overpayment shall be referred to ORI which may pursue it further, including taking legal action if appropriate.
  ⟨.duty, "or the overpayment", (.both (.fact "If the Case Management Provider and refugee are unable to reach an agreement") (.both (.fact "if they reach an agreement and the refugee fails to adhere to it") (.fact "if appropriate"))), .no, "be referred to ORI which may pursue it further, including taking legal action", [], (.fact "be referred to ORI which may pursue it further, including taking legal action"), .review, 87860⟩
]
def art6489 : Article := ⟨6489,"121 CMR 3.230",art6489p0⟩

-- 121 CMR 3.240 https://www.mass.gov/regulations/121-CMR-300-auxiliary-activities
def art6490p0 : Array Rule := #[
  -- When the Case Management Provider has reason to believe that an overpayment was the direct result of a participant's intentional deception, it shall refer the matter to ORI for referral to the Bureau of Special Investigations.
  ⟨.duty, "it", (.fact "When the Case Management Provider has reason to believe that an overpayment was the direct result of a participant's intentional deception"), .no, "refer the matter to ORI for referral to the Bureau of Special Investigations", [], (.fact "refer the matter to ORI for referral to the Bureau of Special Investigations"), .review, 87861⟩
]
def art6490 : Article := ⟨6490,"121 CMR 3.240",art6490p0⟩

-- 121 CMR 3.300 https://www.mass.gov/regulations/121-CMR-300-auxiliary-activities
def art6491p0 : Array Rule := #[
  -- The Case Management Provider shall periodically inform participants of their responsibility for prompt and complete reporting of changes that may affect their eligibility and the amount of their assistance grant.
  ⟨.duty, "The Case Management Provider", .yes, .no, "periodically inform participants of their responsibility for prompt and complete reporting of changes that may affect their eligibility and the amount of their assistance grant", [], (.fact "periodically inform participants of their responsibility for prompt and complete reporting of changes that may affect their eligibility and the amount of their assistance grant"), .review, 87862⟩
]
def art6491 : Article := ⟨6491,"121 CMR 3.300",art6491p0⟩

-- 121 CMR 3.400 https://www.mass.gov/regulations/121-CMR-300-auxiliary-activities
def art6492p0 : Array Rule := #[
  -- (1) When a participant reports that a check is lost or has not been received, the Case Management Provider shall determine the address to which the check was mailed and whether the check has been returned to ORI.
  ⟨.duty, "the Case Management Provider", (.fact "When a participant reports that a check is lost or has not been received"), .no, "determine the address to which the check was mailed and whether the check has been returned to ORI", [], (.fact "determine the address to which the check was mailed and whether the check has been returned to ORI"), .review, 87863⟩,
  -- If the participant has reason to believe that the check has been stolen, he or she must report the theft to the police.
  ⟨.duty, "he or she", (.fact "If the participant has reason to believe that the check has been stolen"), .no, "report the theft to the police", [], (.fact "report the theft to the police"), .draft, 87864⟩,
  -- (2) If a check has not been returned to ORI and four days (including the check date) have elapsed, the participant may request a replacement check by signing a check replacement request form prescribed by ORI.
  ⟨.permission, "the participant", (.fact "If a check has not been returned to ORI and four days (including the check date) have elapsed"), .no, "request a replacement check by signing a check replacement request form prescribed by ORI", [], (.fact "request a replacement check by signing a check replacement request form prescribed by ORI"), .review, 87865⟩,
  -- If he or she does so, he or she must be advised of the need to return the original check if it is received at a later date.
  ⟨.duty, "he or she", (.both (.fact "If he or she does so") (.fact "if it is received at a later date")), .no, "be advised of the need to return the original check", [], (.fact "be advised of the need to return the original check"), .review, 87866⟩
]
def art6492 : Article := ⟨6492,"121 CMR 3.400",art6492p0⟩

-- 121 CMR 3.410 https://www.mass.gov/regulations/121-CMR-300-auxiliary-activities
def art6493p0 : Array Rule := #[
  -- Unless the Case Management Provider has reason to doubt the validity of the claim, the Case Management Provider must approve a request for a replacement check when:
  ⟨.duty, "the Case Management Provider", (.fact "when"), (.fact "Unless the Case Management Provider has reason to doubt the validity of the claim"), "approve a request for a replacement check", [], (.fact "approve a request for a replacement check"), .review, 87867⟩,
  -- (a) The original check is reported lost or stolen and four days (including the check date) have elapsed;
  ⟨.statement, "", .yes, .no, "(a) The original check is reported lost or stolen and four days (including the check date) have elapsed;", [], (.fact "(a) The original check is reported lost or stolen and four days (including the check date) have elapsed;"), .nonoperative, 87868⟩,
  -- or (b) The original check has been returned to the Case Management Provider or ORI and the participant has corrected the circumstances that made the check undeliverable.
  ⟨.statement, "", .yes, .no, "or (b) The original check has been returned to the Case Management Provider or ORI and the participant has corrected the circumstances that made the check undeliverable.", [], (.fact "or (b) The original check has been returned to the Case Management Provider or ORI and the participant has corrected the circumstances that made the check undeliverable."), .nonoperative, 87869⟩
]
def art6493 : Article := ⟨6493,"121 CMR 3.410",art6493p0⟩

-- 121 CMR 3.420 https://www.mass.gov/regulations/121-CMR-300-auxiliary-activities
def art6494p0 : Array Rule := #[
  -- Before issuing a replacement check, ORI shall:
  ⟨.duty, "ORI", (.fact "Before issuing a replacement check"), .no, "Before issuing a replacement check, ORI shall:", [], (.fact "Before issuing a replacement check, ORI shall:"), .review, 87870⟩,
  -- (a) Request a stop payment order on the original check if the original check has not been cashed;
  ⟨.statement, "", .yes, .no, "(a) Request a stop payment order on the original check if the original check has not been cashed;", [], (.fact "(a) Request a stop payment order on the original check if the original check has not been cashed;"), .nonoperative, 87871⟩,
  -- or (b) If the original check has been cashed, require that the participant sign a form prescribed by ORI stating that the endorsement is not his or hers.
  ⟨.statement, "", .yes, .no, "or (b) If the original check has been cashed, require that the participant sign a form prescribed by ORI stating that the endorsement is not his or hers.", [], (.fact "or (b) If the original check has been cashed, require that the participant sign a form prescribed by ORI stating that the endorsement is not his or hers."), .nonoperative, 87872⟩
]
def art6494 : Article := ⟨6494,"121 CMR 3.420",art6494p0⟩

-- 121 CMR 3.500 https://www.mass.gov/regulations/121-CMR-300-auxiliary-activities
def art6495p0 : Array Rule := #[
  -- (1) Quality Control is a system of review designed to measure the accuracy of decisions on eligibility and the amount of assistance for MRRP.
  ⟨.purpose, "Quality Control is a system of review", .yes, .no, "measure the accuracy of decisions on eligibility and the amount of assistance for MRRP", [], (.fact "measure the accuracy of decisions on eligibility and the amount of assistance for MRRP"), .review, 87873⟩,
  -- ORI or its designee shall administer the review system.
  ⟨.duty, "ORI or its designee", .yes, .no, "administer the review system", [], (.fact "administer the review system"), .draft, 87874⟩,
  -- (2) When an assistance unit is selected for review, the participant(s) is required to cooperate with the ORI QualityControl review process as a condition of continued eligibility.
  ⟨.duty, "the participant(s)", (.fact "When an assistance unit is selected for review"), .no, "cooperate with the ORI QualityControl review process as a condition of continued eligibility", [], (.fact "cooperate with the ORI QualityControl review process as a condition of continued eligibility"), .draft, 87875⟩,
  -- Cooperation includes, but is not limited to, a personal interview with the Quality Control reviewer and the furnishing of information necessary to determine eligibility and the amount of assistance.
  ⟨.inclusion, "Cooperation", .yes, .no, "but is not limited to, a personal interview with the Quality Control reviewer and the furnishing of information necessary to determine eligibility and the amount of assistance", [], (.fact "but is not limited to, a personal interview with the Quality Control reviewer and the furnishing of information necessary to determine eligibility and the amount of assistance"), .review, 87876⟩,
  -- REGULATORY AUTHORITY: 121 CMR 3.000: M.G.L. c. 6, § 206 and 207;
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY: 121 CMR 3.000: M.G.L. c. 6, § 206 and 207;", [], (.fact "REGULATORY AUTHORITY: 121 CMR 3.000: M.G.L. c. 6, § 206 and 207;"), .nonoperative, 87877⟩,
  -- c. 30A.
  ⟨.statement, "", .yes, .no, "c. 30A.", [], (.fact "c. 30A."), .nonoperative, 87878⟩
]
def art6495 : Article := ⟨6495,"121 CMR 3.500",art6495p0⟩

-- 122 CMR 1.01 https://www.mass.gov/regulations/122-CMR-100-criminal-offender-record-checks
def art6496p0 : Array Rule := #[
  -- The purpose of 122 CMR 1.00 et seq. is to establish standardized policy and procedures for the Soldiers’ Home in Massachusetts (CSH) and CSH funded programs regarding the review of criminal records of candidates under consideration for employment or regular volunteer or training positions.
  ⟨.purpose, "The", .yes, .no, "122 CMR 1.00 et seq. is to establish standardized policy and procedures for the Soldiers’ Home in Massachusetts (CSH) and CSH funded programs regarding the review of criminal records of candidates under consideration for employment or regular volunteer or training positions", [], (.fact "122 CMR 1.00 et seq. is to establish standardized policy and procedures for the Soldiers’ Home in Massachusetts (CSH) and CSH funded programs regarding the review of criminal records of candidates under consideration for employment or regular volunteer or training positions"), .review, 87879⟩,
  -- The Criminal History Systems Board (CHSB) has authorized Executive Office of Health and Human Services (EOHHS) agencies and their vendor agencies to receivecriminalrecord informationregarding present or prospective employees in any program funded or operated by such agencies.
  ⟨.statement, "", .yes, .no, "The Criminal History Systems Board (CHSB) has authorized Executive Office of Health and Human Services (EOHHS) agencies and their vendor agencies to receivecriminalrecord informationregarding present or prospective employees in any program funded or operated by such agencies.", [], (.fact "The Criminal History Systems Board (CHSB) has authorized Executive Office of Health and Human Services (EOHHS) agencies and their vendor agencies to receivecriminalrecord informationregarding present or prospective employees in any program funded or operated by such agencies."), .nonoperative, 87880⟩
]
def art6496 : Article := ⟨6496,"122 CMR 1.01",art6496p0⟩

-- 122 CMR 1.02 https://www.mass.gov/regulations/122-CMR-100-criminal-offender-record-checks
def art6497p0 : Array Rule := #[
  -- In order to ensure that employees or other persons regularly providing services or support services in any program or facility of the Soldiers’Home inMassachusettsorin vendor agency programs funded by CSH are appropriate for serving intheirpositionswithpotential for unsupervised contact, a Criminal Offender Record Information (CORI) check shall be performed on all candidates for positions or facilities as provided in 122 CMR 1.00.
  ⟨.duty, "In order to ensure", (.fact "that employees or other persons regularly providing services or support services in any program or facility of the Soldiers’Home inMassachusettsorin vendor agency programs funded by CSH are appropriate for serving intheirpositionswithpotential for unsupervised contact, a Criminal Offender Record Information (CORI) check"), .no, "be performed on all candidates for positions or facilities as provided in 122 CMR 1.00", [], (.fact "be performed on all candidates for positions or facilities as provided in 122 CMR 1.00"), .review, 87881⟩,
  -- It is the policy of EOHHS and the Soldiers’ Home in Massachusetts that convictions of certain crimes may pose an unacceptable risk to the vulnerable populations served by the Soldiers’ Home in Massachusetts and its vendor agencies.
  ⟨.permission, "It is the policy of EOHHS and the Soldiers’ Home in Massachusetts", (.fact "that convictions of certain crimes"), .no, "pose an unacceptable risk to the vulnerable populations served by the Soldiers’ Home in Massachusetts and its vendor agencies", [], (.fact "pose an unacceptable risk to the vulnerable populations served by the Soldiers’ Home in Massachusetts and its vendor agencies"), .review, 87882⟩,
  -- 122 CMR 1.00 sets forth minimum standards.
  ⟨.purpose, "122 CMR 1.00", .yes, .no, "minimum standards", [], (.fact "minimum standards"), .review, 87883⟩
]
def art6497 : Article := ⟨6497,"122 CMR 1.02",art6497p0⟩

-- 122 CMR 1.03 https://www.mass.gov/regulations/122-CMR-100-criminal-offender-record-checks
def art6498p0 : Array Rule := #[
  -- 122 CMR 1.00 applies to candidates for positions which entail potential unsupervised contact in CHS funded or operated programs that provide people with CHS services, including volunteers and trainees.
  ⟨.scope, "122 CMR 1.00", .yes, .no, "candidates for positions which entail potential unsupervised contact in CHS funded or operated programs that provide people with CHS services, including volunteers and trainees", [], (.fact "candidates for positions which entail potential unsupervised contact in CHS funded or operated programs that provide people with CHS services, including volunteers and trainees"), .review, 87884⟩,
  -- At the discretion of the hiring authority, the scope of 122 CMR 1.00 may be expanded to include residents, interns, students or other persons regularly offering support to any program or facility in either a paid or unpaid capacity whose services do not entail the potential for unsupervised client contact, upon appropriate certification by the CHSB.
  ⟨.permission, "At the discretion of the hiring authority, the scope of 122 CMR 1.00", (.fact "upon appropriate certification by the CHSB"), .no, "be expanded to include residents, interns, students or other persons regularly offering support to any program or facility in either a paid or unpaid capacity whose services do not entail the potential for unsupervised client contact", [], (.fact "be expanded to include residents, interns, students or other persons regularly offering support to any program or facility in either a paid or unpaid capacity whose services do not entail the potential for unsupervised client contact"), .review, 87885⟩
]
def art6498 : Article := ⟨6498,"122 CMR 1.03",art6498p0⟩

-- 122 CMR 1.04 https://www.mass.gov/regulations/122-CMR-100-criminal-offender-record-checks
def art6499p0 : Array Rule := #[
  -- 122 CMR 1.00 is promulgated pursuant to M.G.L. c. 115A.
  ⟨.statement, "", .yes, .no, "122 CMR 1.00 is promulgated pursuant to M.G.L. c. 115A.", [], (.fact "122 CMR 1.00 is promulgated pursuant to M.G.L. c. 115A."), .nonoperative, 87886⟩
]
def art6499 : Article := ⟨6499,"122 CMR 1.04",art6499p0⟩

-- 122 CMR 1.05 https://www.mass.gov/regulations/122-CMR-100-criminal-offender-record-checks
def art6500p0 : Array Rule := #[
  -- Candidate: Anypersonseekingemployment or a position as a regular volunteer or trainee to provide services for or on behalf of the CHS or its vendor agency programs, where such employment or position involves potential unsupervised contact with program clients.
  ⟨.statement, "", .yes, .no, "Candidate: Anypersonseekingemployment or a position as a regular volunteer or trainee to provide services for or on behalf of the CHS or its vendor agency programs, where such employment or position involves potential unsupervised contact with program clients.", [], (.fact "Candidate: Anypersonseekingemployment or a position as a regular volunteer or trainee to provide services for or on behalf of the CHS or its vendor agency programs, where such employment or position involves potential unsupervised contact with program clients."), .nonoperative, 87887⟩,
  -- Employment includes but is not limited to placement in: state positions;
  ⟨.inclusion, "Employment", .yes, .no, "but is not limited to placement in: state positions", [], (.fact "but is not limited to placement in: state positions"), .review, 87888⟩,
  -- federal positions; positions funded by grants, bonds or other capital outlay;
  ⟨.statement, "", .yes, .no, "federal positions; positions funded by grants, bonds or other capital outlay;", [], (.fact "federal positions; positions funded by grants, bonds or other capital outlay;"), .nonoperative, 87889⟩,
  -- and, vendor agency positions. Community Service Worker: Any individual who, as a condition of probation, is applying for a position.
  ⟨.statement, "", .yes, .no, "and, vendor agency positions. Community Service Worker: Any individual who, as a condition of probation, is applying for a position.", [], (.fact "and, vendor agency positions. Community Service Worker: Any individual who, as a condition of probation, is applying for a position."), .nonoperative, 87890⟩,
  -- CORI Cleared Employee: Any former candidate who was hired as an employee after successfully satisfying the requirements of 122 CMR 1.00.
  ⟨.statement, "", .yes, .no, "CORI Cleared Employee: Any former candidate who was hired as an employee after successfully satisfying the requirements of 122 CMR 1.00.", [], (.fact "CORI Cleared Employee: Any former candidate who was hired as an employee after successfully satisfying the requirements of 122 CMR 1.00."), .nonoperative, 87891⟩,
  -- CORI Coordinator: The person designated by the hiring authority to send requests and receive responses from the CHSB EOHHS CORI Unit.
  ⟨.statement, "", .yes, .no, "CORI Coordinator: The person designated by the hiring authority to send requests and receive responses from the CHSB EOHHS CORI Unit.", [], (.fact "CORI Coordinator: The person designated by the hiring authority to send requests and receive responses from the CHSB EOHHS CORI Unit."), .nonoperative, 87892⟩,
  -- CORI Investigation: The process of requesting and receiving CORI related to candidates for positions with CHS funded or a vendor agency programs.
  ⟨.statement, "", .yes, .no, "CORI Investigation: The process of requesting and receiving CORI related to candidates for positions with CHS funded or a vendor agency programs.", [], (.fact "CORI Investigation: The process of requesting and receiving CORI related to candidates for positions with CHS funded or a vendor agency programs."), .nonoperative, 87893⟩,
  -- Criminal History Systems Board (CHSB) EOHHS CORI Unit: The EOHHS-sponsored unit within the Criminal History Systems Board which processes requests for CORI information and offers technical assistance with any question arising from the results of a search.
  ⟨.statement, "", .yes, .no, "Criminal History Systems Board (CHSB) EOHHS CORI Unit: The EOHHS-sponsored unit within the Criminal History Systems Board which processes requests for CORI information and offers technical assistance with any question arising from the results of a search.", [], (.fact "Criminal History Systems Board (CHSB) EOHHS CORI Unit: The EOHHS-sponsored unit within the Criminal History Systems Board which processes requests for CORI information and offers technical assistance with any question arising from the results of a search."), .nonoperative, 87894⟩,
  -- Criminal Justice Official: Either the candidate’s probation officer, parole officer or correctional facility superintendent (or designee), depending upon whomever had the most recent responsibility for supervision of the candidate.
  ⟨.statement, "", .yes, .no, "Criminal Justice Official: Either the candidate’s probation officer, parole officer or correctional facility superintendent (or designee), depending upon whomever had the most recent responsibility for supervision of the candidate.", [], (.fact "Criminal Justice Official: Either the candidate’s probation officer, parole officer or correctional facility superintendent (or designee), depending upon whomever had the most recent responsibility for supervision of the candidate."), .nonoperative, 87895⟩,
  -- In cases where the candidate was last supervised in a correctional facility, the candidate may advise the hiring authority of any employee of the correctional facility who may have specific information about the candidate that would assist the superintendent in his/her assessment process.
  ⟨.permission, "In cases the candidate", (.fact "where the candidate was last supervised in a correctional facility"), .no, "advise the hiring authority of any employee of the correctional facility who may have specific information about the candidate that would assist the superintendent in his/her assessment process", [], (.fact "advise the hiring authority of any employee of the correctional facility who may have specific information about the candidate that would assist the superintendent in his/her assessment process"), .review, 87896⟩,
  -- CriminalOffender Record Information (CORI): Information regulated by the CriminalHistorySystems Board and maintained by the Board ofProbationregarding criminal information of persons within the Massachusetts Court system.
  ⟨.statement, "", .yes, .no, "CriminalOffender Record Information (CORI): Information regulated by the CriminalHistorySystems Board and maintained by the Board ofProbationregarding criminal information of persons within the Massachusetts Court system.", [], (.fact "CriminalOffender Record Information (CORI): Information regulated by the CriminalHistorySystems Board and maintained by the Board ofProbationregarding criminal information of persons within the Massachusetts Court system."), .nonoperative, 87897⟩,
  -- Discretionary Disqualification: A category of offenses that may result indisqualification for a position which entails potential unsupervised contact with persons receiving services, as provided in 122 CMR 1.11(4).
  ⟨.permission, "Discretionary Disqualification: A category of offenses", (.fact "that"), .no, "result indisqualification for a position which entails potential unsupervised contact with persons receiving services, as provided in 122 CMR 1.11(4)", [], (.fact "result indisqualification for a position which entails potential unsupervised contact with persons receiving services, as provided in 122 CMR 1.11(4)"), .review, 87898⟩,
  -- CHS Funded or Agency Vendor Program: Any program operated by CHS or contracted and funded by CHS with a vendor agency that provides services for or on behalf of CHS clients.
  ⟨.statement, "", .yes, .no, "CHS Funded or Agency Vendor Program: Any program operated by CHS or contracted and funded by CHS with a vendor agency that provides services for or on behalf of CHS clients.", [], (.fact "CHS Funded or Agency Vendor Program: Any program operated by CHS or contracted and funded by CHS with a vendor agency that provides services for or on behalf of CHS clients."), .nonoperative, 87899⟩,
  -- Final Disposition: The date of release from all custody, probation, or parole, or the date of conviction, whichever date is the most recent.
  ⟨.statement, "", .yes, .no, "Final Disposition: The date of release from all custody, probation, or parole, or the date of conviction, whichever date is the most recent.", [], (.fact "Final Disposition: The date of release from all custody, probation, or parole, or the date of conviction, whichever date is the most recent."), .nonoperative, 87900⟩,
  -- Five Year Presumptive Disqualification: A category of offenses where the final disposition of any included offense occurred within five years of the application date for a position in any CHS funded or operated program.
  ⟨.statement, "", .yes, .no, "Five Year Presumptive Disqualification: A category of offenses where the final disposition of any included offense occurred within five years of the application date for a position in any CHS funded or operated program.", [], (.fact "Five Year Presumptive Disqualification: A category of offenses where the final disposition of any included offense occurred within five years of the application date for a position in any CHS funded or operated program."), .nonoperative, 87901⟩,
  -- Conviction of any such offense results in a presumption of disqualification for employment or other service which entails potential unsupervised contact with persons receiving services in any CHS funded or operated program, due to the presumed unacceptable risk posed by the nature of the crime to persons receiving services.
  ⟨.statement, "", .yes, .no, "Conviction of any such offense results in a presumption of disqualification for employment or other service which entails potential unsupervised contact with persons receiving services in any CHS funded or operated program, due to the presumed unacceptable risk posed by the nature of the crime to persons receiving services.", [], (.fact "Conviction of any such offense results in a presumption of disqualification for employment or other service which entails potential unsupervised contact with persons receiving services in any CHS funded or operated program, due to the presumed unacceptable risk posed by the nature of the crime to persons receiving services."), .nonoperative, 87902⟩,
  -- A five year presumptive disqualification shall become a discretionary disqualification if:
  ⟨.duty, "A five year presumptive disqualification", (.fact "if"), .no, "become a discretionary disqualification", [], (.fact "become a discretionary disqualification"), .review, 87903⟩,
  -- (a) five years or more have passed since the final disposition of the offense;
  ⟨.statement, "", .yes, .no, "(a) five years or more have passed since the final disposition of the offense;", [⟨"five years or more",.ge,5,1,"year"⟩], (.fact "(a) five years or more have passed since the final disposition of the offense;"), .nonoperative, 87904⟩,
  -- or (b) the candidate’s criminal justice official concludes in writing that the candidate, within the position sought, does not pose an unacceptable risk of harm to the persons served by the program;
  ⟨.statement, "", .yes, .no, "or (b) the candidate’s criminal justice official concludes in writing that the candidate, within the position sought, does not pose an unacceptable risk of harm to the persons served by the program;", [], (.fact "or (b) the candidate’s criminal justice official concludes in writing that the candidate, within the position sought, does not pose an unacceptable risk of harm to the persons served by the program;"), .nonoperative, 87905⟩,
  -- or (c) the criminal justice official has been determined by the hiring authority to be unavailable or has indicated to the hiring authority that she has insufficient information to render an assessment, then the hiring authority may seek an assessment of the candidate’s risk of harm from a qualified mental health professional and the qualified mental health professional concludes in writing that the candidate, within the position sought, does not pose an unacceptable risk of harm to the persons served by the program.
  ⟨.permission, "or (c) the criminal justice official has been determined by the hiring authority to be unavailable or has indicated to the hiring authority", (.fact "that she has insufficient information to render an assessment, then the hiring authority"), .no, "seek an assessment of the candidate’s risk of harm from a qualified mental health professional and the qualified mental health professional concludes in writing that the candidate, within the position sought, does not pose an unacceptable risk of harm to the persons served by the program", [], (.fact "seek an assessment of the candidate’s risk of harm from a qualified mental health professional and the qualified mental health professional concludes in writing that the candidate, within the position sought, does not pose an unacceptable risk of harm to the persons served by the program"), .review, 87906⟩,
  -- Hiring Authority: The person legally authorized or designated to make hiring decisions within the affected agency, department, office, program, or facility.
  ⟨.statement, "", .yes, .no, "Hiring Authority: The person legally authorized or designated to make hiring decisions within the affected agency, department, office, program, or facility.", [], (.fact "Hiring Authority: The person legally authorized or designated to make hiring decisions within the affected agency, department, office, program, or facility."), .nonoperative, 87907⟩,
  -- Lifetime Presumptive Disqualification: A category of offenses for which conviction of any such offense results in a presumption of a lifetime disqualification for employment or other service which entails potential unsupervised contact with persons receiving services in any CHS funded or operated program, due to the presumed unacceptable risk posed by the nature of the crime to persons receiving services.
  ⟨.statement, "", .yes, .no, "Lifetime Presumptive Disqualification: A category of offenses for which conviction of any such offense results in a presumption of a lifetime disqualification for employment or other service which entails potential unsupervised contact with persons receiving services in any CHS funded or operated program, due to the presumed unacceptable risk posed by the nature of the crime to persons receiving services.", [], (.fact "Lifetime Presumptive Disqualification: A category of offenses for which conviction of any such offense results in a presumption of a lifetime disqualification for employment or other service which entails potential unsupervised contact with persons receiving services in any CHS funded or operated program, due to the presumed unacceptable risk posed by the nature of the crime to persons receiving services."), .nonoperative, 87908⟩,
  -- A lifetime presumptive disqualification shall become a discretionary disqualification if:
  ⟨.duty, "A lifetime presumptive disqualification", (.fact "if"), .no, "become a discretionary disqualification", [], (.fact "become a discretionary disqualification"), .review, 87909⟩,
  -- (a) the candidates criminal justice official concludes in writing that the candidate, within the position sought, does not pose an unacceptable risk of harm to the persons served by the program;
  ⟨.statement, "", .yes, .no, "(a) the candidates criminal justice official concludes in writing that the candidate, within the position sought, does not pose an unacceptable risk of harm to the persons served by the program;", [], (.fact "(a) the candidates criminal justice official concludes in writing that the candidate, within the position sought, does not pose an unacceptable risk of harm to the persons served by the program;"), .nonoperative, 87910⟩
]
def art6500p1 : Array Rule := #[
  -- or (b) the criminal justice official has been determined by the hiring authority to be unavailable or has indicated to the hiring authority that she has insufficient information to render an assessment, then the hiring authority may seek an assessment of the candidate’s risk of harm from a qualified mental health professional and the qualified mental health professional concludes in writing that the candidate, within the position sought, does not pose an unacceptable risk of harm to the persons served by the program.
  ⟨.permission, "or (b) the criminal justice official has been determined by the hiring authority to be unavailable or has indicated to the hiring authority", (.fact "that she has insufficient information to render an assessment, then the hiring authority"), .no, "seek an assessment of the candidate’s risk of harm from a qualified mental health professional and the qualified mental health professional concludes in writing that the candidate, within the position sought, does not pose an unacceptable risk of harm to the persons served by the program", [], (.fact "seek an assessment of the candidate’s risk of harm from a qualified mental health professional and the qualified mental health professional concludes in writing that the candidate, within the position sought, does not pose an unacceptable risk of harm to the persons served by the program"), .review, 87911⟩,
  -- No Record: The conclusion from a CORI search that applicable criminal records relating to the candidate have not been found.
  ⟨.statement, "", .yes, .no, "No Record: The conclusion from a CORI search that applicable criminal records relating to the candidate have not been found.", [], (.fact "No Record: The conclusion from a CORI search that applicable criminal records relating to the candidate have not been found."), .nonoperative, 87912⟩,
  -- A finding of “no record” does not necessarily mean, however, that criminal information is not present in the CORI database.
  ⟨.definition, "A finding of “no record” does not necessarily", .yes, .no, "however, that criminal information is not present in the CORI database", [], (.fact "however, that criminal information is not present in the CORI database"), .review, 87913⟩,
  -- Pending: A criminal offense shall be considered pending if the CORI report indicates that the offense remains open and without final resolution, including that the case has been continued without a finding.
  ⟨.construction, "Pending: A criminal offense", (.fact "if the CORI report indicates that the offense remains open and without final resolution, including that the case has been continued without a finding"), .no, "be considered pending", [], (.fact "be considered pending"), .review, 87914⟩,
  -- Position: Employment, service by a regular volunteer, or trainee.
  ⟨.statement, "", .yes, .no, "Position: Employment, service by a regular volunteer, or trainee.", [], (.fact "Position: Employment, service by a regular volunteer, or trainee."), .nonoperative, 87915⟩,
  -- Potential Unsupervised Contact: Potential for contact with a person who is receiving or applying for CHS services when no other CORI cleared employee is present.
  ⟨.statement, "", .yes, .no, "Potential Unsupervised Contact: Potential for contact with a person who is receiving or applying for CHS services when no other CORI cleared employee is present.", [], (.fact "Potential Unsupervised Contact: Potential for contact with a person who is receiving or applying for CHS services when no other CORI cleared employee is present."), .nonoperative, 87916⟩,
  -- A person having only the potential for incidentalunsupervised contact with clients in commonly used areas such as elevators, hallways and waiting rooms, shall not be considered to have the potential for unsupervised contact for purposes of 122 CMR 1.00.
  ⟨.construction, "A person having only the potential for incidentalunsupervised contact with clients in commonly used areas such as elevators, hallways and waiting rooms", .yes, .no, "be considered to have the potential for unsupervised contact for purposes of 122 CMR 1.00", [], (.fact "be considered to have the potential for unsupervised contact for purposes of 122 CMR 1.00"), .review, 87917⟩,
  -- These excluded areas do not include bathrooms and other isolated areas (not commonly utilized or sight and sound separate from other staff).
  ⟨.exclusion, "These excluded areas", .yes, .no, "bathrooms and other isolated areas (not commonly utilized or sight and sound separate from other staff)", [], (.fact "bathrooms and other isolated areas (not commonly utilized or sight and sound separate from other staff)"), .review, 87918⟩,
  -- Qualified Mental Health Professional: A psychiatrist, licensed to practice medicine under M.G.L. c. 112, § 2, a psychologist, licensed under M.G.L. c. 112, §§ 118 through 121, or a licensed independent clinical social worker licensed under M.G.L. c. 112, §§ 130 through 132;
  ⟨.statement, "", .yes, .no, "Qualified Mental Health Professional: A psychiatrist, licensed to practice medicine under M.G.L. c. 112, § 2, a psychologist, licensed under M.G.L. c. 112, §§ 118 through 121, or a licensed independent clinical social worker licensed under M.G.L. c. 112, §§ 130 through 132;", [], (.fact "Qualified Mental Health Professional: A psychiatrist, licensed to practice medicine under M.G.L. c. 112, § 2, a psychologist, licensed under M.G.L. c. 112, §§ 118 through 121, or a licensed independent clinical social worker licensed under M.G.L. c. 112, §§ 130 through 132;"), .nonoperative, 87919⟩,
  -- provided that the psychiatrist, psychologist, or licensed independent clinical social worker (LICSW) has at least 1,000 hours of experience over a minimum of two years involving assessment, treatment, and consultation concerning individuals with behavior that presents a risk of harm to others in the community, in the workplace, in treatment settings, or in correctional facilities;
  ⟨.statement, "", .yes, .no, "provided that the psychiatrist, psychologist, or licensed independent clinical social worker (LICSW) has at least 1,000 hours of experience over a minimum of two years involving assessment, treatment, and consultation concerning individuals with behavior that presents a risk of harm to others in the community, in the workplace, in treatment settings, or in correctional facilities;", [⟨"at least 1,000 hours",.ge,1000,1,"hour"⟩], (.fact "provided that the psychiatrist, psychologist, or licensed independent clinical social worker (LICSW) has at least 1,000 hours of experience over a minimum of two years involving assessment, treatment, and consultation concerning individuals with behavior that presents a risk of harm to others in the community, in the workplace, in treatment settings, or in correctional facilities;"), .nonoperative, 87920⟩,
  -- provided further that the psychiatrist, psychologist, or licensed independent clinical social worker has not provided treatment to the candidate and is not an employee of the hiring authority.
  ⟨.statement, "", .yes, .no, "provided further that the psychiatrist, psychologist, or licensed independent clinical social worker has not provided treatment to the candidate and is not an employee of the hiring authority.", [], (.fact "provided further that the psychiatrist, psychologist, or licensed independent clinical social worker has not provided treatment to the candidate and is not an employee of the hiring authority."), .nonoperative, 87921⟩,
  -- Ten Year Presumptive Disqualification: A category of offenses where the final disposition of any included offense occurred within ten years of the application date for employment or a person in any CHS funded or operated program.
  ⟨.statement, "", .yes, .no, "Ten Year Presumptive Disqualification: A category of offenses where the final disposition of any included offense occurred within ten years of the application date for employment or a person in any CHS funded or operated program.", [], (.fact "Ten Year Presumptive Disqualification: A category of offenses where the final disposition of any included offense occurred within ten years of the application date for employment or a person in any CHS funded or operated program."), .nonoperative, 87922⟩,
  -- Conviction of any such offense results in a presumption of disqualification for employment or other service which entails potential unsupervised contact with persons receiving services, due to the presumed unacceptable risk posed by the nature of the crime to persons receiving services.
  ⟨.statement, "", .yes, .no, "Conviction of any such offense results in a presumption of disqualification for employment or other service which entails potential unsupervised contact with persons receiving services, due to the presumed unacceptable risk posed by the nature of the crime to persons receiving services.", [], (.fact "Conviction of any such offense results in a presumption of disqualification for employment or other service which entails potential unsupervised contact with persons receiving services, due to the presumed unacceptable risk posed by the nature of the crime to persons receiving services."), .nonoperative, 87923⟩,
  -- A ten year presumptive disqualification shall become a discretionary disqualification if:
  ⟨.duty, "A ten year presumptive disqualification", (.fact "if"), .no, "become a discretionary disqualification", [], (.fact "become a discretionary disqualification"), .review, 87924⟩,
  -- (a) ten years or more have passed since the final disposition of the offense;
  ⟨.statement, "", .yes, .no, "(a) ten years or more have passed since the final disposition of the offense;", [⟨"ten years or more",.ge,10,1,"year"⟩], (.fact "(a) ten years or more have passed since the final disposition of the offense;"), .nonoperative, 87925⟩,
  -- or (b) the candidate’s criminal justice official concludes in writing that the candidate, within the position sought, does not pose an unacceptable risk of harm to the persons served by the program;
  ⟨.statement, "", .yes, .no, "or (b) the candidate’s criminal justice official concludes in writing that the candidate, within the position sought, does not pose an unacceptable risk of harm to the persons served by the program;", [], (.fact "or (b) the candidate’s criminal justice official concludes in writing that the candidate, within the position sought, does not pose an unacceptable risk of harm to the persons served by the program;"), .nonoperative, 87926⟩,
  -- or (c) the criminal justice official has been determined by the hiring authority to be unavailable or has indicated to the hiring authority that she has insufficient information to render an assessment, then the hiring authority may seek an assessment of the candidate’s risk of harm from a qualified mental health professional and the qualified mental health professional concludes in writing that the candidate, within the position sought, does not pose an unacceptable risk of harm to the persons served by the program.
  ⟨.permission, "or (c) the criminal justice official has been determined by the hiring authority to be unavailable or has indicated to the hiring authority", (.fact "that she has insufficient information to render an assessment, then the hiring authority"), .no, "seek an assessment of the candidate’s risk of harm from a qualified mental health professional and the qualified mental health professional concludes in writing that the candidate, within the position sought, does not pose an unacceptable risk of harm to the persons served by the program", [], (.fact "seek an assessment of the candidate’s risk of harm from a qualified mental health professional and the qualified mental health professional concludes in writing that the candidate, within the position sought, does not pose an unacceptable risk of harm to the persons served by the program"), .review, 87927⟩,
  -- Trainee: Anypersonenrolled in an academic program or participating in a pre or post-doctoral training program thatisaffiliated withanaccredited educational institution or hospital, who receives a placement within CHS or a vendor agency program.
  ⟨.statement, "", .yes, .no, "Trainee: Anypersonenrolled in an academic program or participating in a pre or post-doctoral training program thatisaffiliated withanaccredited educational institution or hospital, who receives a placement within CHS or a vendor agency program.", [], (.fact "Trainee: Anypersonenrolled in an academic program or participating in a pre or post-doctoral training program thatisaffiliated withanaccredited educational institution or hospital, who receives a placement within CHS or a vendor agency program."), .nonoperative, 87928⟩,
  -- Vendor Agency Program: The provision of client services by any individual, corporation, partnership, organization, trust, association or other entity through funding by or contract with CHS.
  ⟨.statement, "", .yes, .no, "Vendor Agency Program: The provision of client services by any individual, corporation, partnership, organization, trust, association or other entity through funding by or contract with CHS.", [], (.fact "Vendor Agency Program: The provision of client services by any individual, corporation, partnership, organization, trust, association or other entity through funding by or contract with CHS."), .nonoperative, 87929⟩,
  -- Volunteer: Any person who works in an unpaid capacity for CSH or a vendor agency program.
  ⟨.statement, "", .yes, .no, "Volunteer: Any person who works in an unpaid capacity for CSH or a vendor agency program.", [], (.fact "Volunteer: Any person who works in an unpaid capacity for CSH or a vendor agency program."), .nonoperative, 87930⟩,
  -- For the purposes of 122 CMR 1.05: Volunteer, a current consumer of a facility or program who provides unpaid services at that facility or program shall not be considered a volunteer at that facility or program.
  ⟨.construction, "For the purposes of 122 CMR 1.05: Volunteer, a current consumer of a facility or program", (.fact "who provides unpaid services at that facility or program"), .no, "be considered a volunteer at that facility or program", [], (.fact "be considered a volunteer at that facility or program"), .review, 87931⟩,
  -- Work Release Program: A program of unpaid work performed by any individual who is under the custody of the state or county correctional system.
  ⟨.statement, "", .yes, .no, "Work Release Program: A program of unpaid work performed by any individual who is under the custody of the state or county correctional system.", [], (.fact "Work Release Program: A program of unpaid work performed by any individual who is under the custody of the state or county correctional system."), .nonoperative, 87932⟩
]
def art6500 : Article := ⟨6500,"122 CMR 1.05",(art6500p0 ++ art6500p1)⟩

-- 122 CMR 1.06 https://www.mass.gov/regulations/122-CMR-100-criminal-offender-record-checks
def art6501p0 : Array Rule := #[
  -- All candidates for a position with CSH or a vendor agencyprogramshall complete an application form that contains a section requiring the candidate to disclose whether or not he/she has a criminal record and what crimes, if any, he or she has been convicted of, consistent with M.G.L. c. 151B, § 4, para 9.
  ⟨.statement, "", .yes, .no, "All candidates for a position with CSH or a vendor agencyprogramshall complete an application form that contains a section requiring the candidate to disclose whether or not he/she has a criminal record and what crimes, if any, he or she has been convicted of, consistent with M.G.L. c. 151B, § 4, para 9.", [], (.fact "All candidates for a position with CSH or a vendor agencyprogramshall complete an application form that contains a section requiring the candidate to disclose whether or not he/she has a criminal record and what crimes, if any, he or she has been convicted of, consistent with M.G.L. c. 151B, § 4, para 9."), .nonoperative, 87933⟩,
  -- The application shall not require a candidate to disclose:
  ⟨.ban, "The application", .yes, .no, "require a candidate to disclose", [], (.fact "require a candidate to disclose"), .review, 87934⟩,
  -- (a) an arrest, detention, or disposition regarding any violation of law in which no conviction resulted;
  ⟨.statement, "", .yes, .no, "(a) an arrest, detention, or disposition regarding any violation of law in which no conviction resulted;", [], (.fact "(a) an arrest, detention, or disposition regarding any violation of law in which no conviction resulted;"), .nonoperative, 87935⟩,
  -- or (b) a first conviction for any of the following misdemeanors: drunkenness, simple assault, speeding, minor traffic violations, affray, or disturbance of the peace;
  ⟨.statement, "", .yes, .no, "or (b) a first conviction for any of the following misdemeanors: drunkenness, simple assault, speeding, minor traffic violations, affray, or disturbance of the peace;", [], (.fact "or (b) a first conviction for any of the following misdemeanors: drunkenness, simple assault, speeding, minor traffic violations, affray, or disturbance of the peace;"), .nonoperative, 87936⟩,
  -- or (c) any conviction of a misdemeanor where the date of such conviction or the completionofany period of incarceration resulting therefrom, whichever date is later, occurred five or more years prior to the date of such application for employment or such request for information, unless such person has been convicted of any offense within five years immediately preceding the date of such application for employment or such request for information.
  ⟨.statement, "", .yes, .no, "or (c) any conviction of a misdemeanor where the date of such conviction or the completionofany period of incarceration resulting therefrom, whichever date is later, occurred five or more years prior to the date of such application for employment or such request for information, unless such person has been convicted of any offense within five years immediately preceding the date of such application for employment or such request for information.", [], (.fact "or (c) any conviction of a misdemeanor where the date of such conviction or the completionofany period of incarceration resulting therefrom, whichever date is later, occurred five or more years prior to the date of such application for employment or such request for information, unless such person has been convicted of any offense within five years immediately preceding the date of such application for employment or such request for information."), .nonoperative, 87937⟩,
  -- No application for employment shall be considered complete unless the candidate completes 122 CMR 1.06.
  ⟨.construction, "application for employment", .yes, (.fact "unless the candidate completes 122 CMR 1.06"), "be considered complete", [], (.fact "be considered complete"), .review, 87938⟩
]
def art6501 : Article := ⟨6501,"122 CMR 1.06",art6501p0⟩

-- 122 CMR 1.07 https://www.mass.gov/regulations/122-CMR-100-criminal-offender-record-checks
def art6502p0 : Array Rule := #[
  -- CSH or any vendor agency that participates in either a criminal justice related community service program or a work release program shall require all individuals who participate to disclose his/her criminal record in conformance with 122 CMR 1.06.
  ⟨.duty, "CSH or any vendor agency", (.fact "that participates in either a criminal justice related community service program or a work release program"), .no, "require all individuals who participate to disclose his/her criminal record in conformance with 122 CMR 1.06", [], (.fact "require all individuals who participate to disclose his/her criminal record in conformance with 122 CMR 1.06"), .review, 87939⟩,
  -- In addition, as a condition of participation, the candidate’s criminal justice official must conclude in writing that the individual will not pose an unacceptable risk of harm to CHS clients or will be supervised at all times.
  ⟨.duty, "In addition, as a condition of participation, the candidate’s criminal justice official", .yes, .no, "conclude in writing that the individual will not pose an unacceptable risk of harm to CHS clients or will be supervised at all times", [], (.fact "conclude in writing that the individual will not pose an unacceptable risk of harm to CHS clients or will be supervised at all times"), .review, 87940⟩
]
def art6502 : Article := ⟨6502,"122 CMR 1.07",art6502p0⟩

-- 122 CMR 1.08 https://www.mass.gov/regulations/122-CMR-100-criminal-offender-record-checks
def art6503p0 : Array Rule := #[
  -- (1) The hiringauthorityshall ensure that each candidate provides consent to a CORI investigationas partof his/her application, and to the periodic conduct of further CORI investigations during the course of employment with CHS or the vendor agency program.
  ⟨.statement, "", .yes, .no, "(1) The hiringauthorityshall ensure that each candidate provides consent to a CORI investigationas partof his/her application, and to the periodic conduct of further CORI investigations during the course of employment with CHS or the vendor agency program.", [], (.fact "(1) The hiringauthorityshall ensure that each candidate provides consent to a CORI investigationas partof his/her application, and to the periodic conduct of further CORI investigations during the course of employment with CHS or the vendor agency program."), .nonoperative, 87941⟩,
  -- The hiring authority shall also inform the candidate that his or her CORI maybe utilized by the criminal justice official or qualified mentalhealth professional conducting themselves in conformance with 122 CMR 1.07, 1.11(1), (2) (3) and CHS personnel responsible for carrying out the provisions of 122 CMR 1.15 and 1.16.
  ⟨.duty, "The hiring authority", .yes, .no, "also inform the candidate that his or her CORI maybe utilized by the criminal justice official or qualified mentalhealth professional conducting themselves in conformance with 122 CMR 1.07, 1.11(1), (2) (3) and CHS personnel responsible for carrying out the provisions of 122 CMR 1.15 and 1.16", [], (.fact "also inform the candidate that his or her CORI maybe utilized by the criminal justice official or qualified mentalhealth professional conducting themselves in conformance with 122 CMR 1.07, 1.11(1), (2) (3) and CHS personnel responsible for carrying out the provisions of 122 CMR 1.15 and 1.16"), .review, 87942⟩,
  -- Suchconsent and notification shall be included in the hiring authority’s employment application form.
  ⟨.duty, "Suchconsent and notification", .yes, .no, "be included in the hiring authority’s employment application form", [], (.fact "be included in the hiring authority’s employment application form"), .review, 87943⟩,
  -- (2) The hiringauthorityshallrequire, as a condition of an offer of employment, the completion of the CORI investigation.
  ⟨.statement, "", .yes, .no, "(2) The hiringauthorityshallrequire, as a condition of an offer of employment, the completion of the CORI investigation.", [], (.fact "(2) The hiringauthorityshallrequire, as a condition of an offer of employment, the completion of the CORI investigation."), .nonoperative, 87944⟩,
  -- The hiring authority shall confirm an offer of employment only after the hiring authority receives writtenconfirmationthat the criminalrecord investigation has resulted in a finding of “no record” or until the hiring authority has complied with the requirements of 122 CMR 1.09, 1.11 and 1.12.
  ⟨.duty, "The hiring authority", .yes, .no, "confirm an offer of employment only after the hiring authority receives writtenconfirmationthat the criminalrecord investigation has resulted in a finding of “no record” or until the hiring authority has complied with the requirements of 122 CMR 1.09, 1.11 and 1.12", [], (.fact "confirm an offer of employment only after the hiring authority receives writtenconfirmationthat the criminalrecord investigation has resulted in a finding of “no record” or until the hiring authority has complied with the requirements of 122 CMR 1.09, 1.11 and 1.12"), .review, 87945⟩,
  -- (3) The hiring authority shall not permit any candidate to commence employment or volunteer service until after the candidate is cleared as a result of the CORI investigation in accordance with 122 CMR 1.00.
  ⟨.ban, "The hiring authority", .yes, .no, "permit any candidate to commence employment or volunteer service until after the candidate is cleared as a result of the CORI investigation in accordance with 122 CMR 1.00", [], (.fact "permit any candidate to commence employment or volunteer service until after the candidate is cleared as a result of the CORI investigation in accordance with 122 CMR 1.00"), .review, 87946⟩
]
def art6503 : Article := ⟨6503,"122 CMR 1.08",art6503p0⟩

-- 122 CMR 1.09 https://www.mass.gov/regulations/122-CMR-100-criminal-offender-record-checks
def art6504p0 : Array Rule := #[
  -- (1) All candidates shall complete a CORI Supplement form.
  ⟨.duty, "All candidates", .yes, .no, "complete a CORI Supplement form", [], (.fact "complete a CORI Supplement form"), .draft, 87947⟩,
  -- (2) After the hiring authority makes a preliminary decision to hire or accept the services of an individual, the completed CORI Supplement (authorization) form or electronic equivalent shall be sent to the CHSB EOHHS CORI Unit.
  ⟨.duty, "the completed CORI Supplement (authorization) form or electronic equivalent", (.fact "After the hiring authority makes a preliminary decision to hire or accept the services of an individual"), .no, "be sent to the CHSB EOHHS CORI Unit", [], (.fact "be sent to the CHSB EOHHS CORI Unit"), .review, 87948⟩,
  -- (3) All CORI investigations that result in a finding of “no record” shall be transmitted back to the hiring authority and shall be sufficient evidence of suitability for hire for 45 business days.
  ⟨.duty, "All CORI investigations", (.fact "that result in a finding of “no record”"), .no, "be transmitted back to the hiring authority and shall be sufficient evidence of suitability for hire for 45 business days", [], (.both (.fact "be transmitted back to the hiring authority") (.fact "be sufficient evidence of suitability for hire for 45 business days")), .review, 87949⟩,
  -- A “no record” finding may be valid for consideration for other positions during such 45 days.
  ⟨.permission, "A “no record” finding", .yes, .no, "be valid for consideration for other positions during such 45 days", [], (.fact "be valid for consideration for other positions during such 45 days"), .review, 87950⟩,
  -- (4) All CORI investigations that show findings of criminal records shall be sent immediately to the hiring authority for review and action consistent with 122 CMR.
  ⟨.duty, "All CORI investigations", (.fact "that show findings of criminal records"), .no, "be sent immediately to the hiring authority for review and action consistent with 122 CMR", [], (.fact "be sent immediately to the hiring authority for review and action consistent with 122 CMR"), .review, 87951⟩,
  -- (5) Allhiringauthoritiesshall develop procedures which will ensure that EOHHS can audit compliance with 122 CMR 1.00 pursuant to 122 CMR 1.15.
  ⟨.procedure, "Allhiringauthoritiesshall develop procedures", (.fact "which"), .no, "ensure that EOHHS can audit compliance with 122 CMR 1.00 pursuant to 122 CMR 1.15", [], (.fact "ensure that EOHHS can audit compliance with 122 CMR 1.00 pursuant to 122 CMR 1.15"), .review, 87952⟩
]
def art6504 : Article := ⟨6504,"122 CMR 1.09",art6504p0⟩

-- 122 CMR 1.10 https://www.mass.gov/regulations/122-CMR-100-criminal-offender-record-checks
def art6505p0 : Array Rule := #[
  -- (1) If the CORI investigation reveals a finding of “no record,” such finding shall be documented in the candidate’s file.
  ⟨.duty, "” such finding", (.fact "If the CORI investigation reveals a finding of “no record"), .no, "be documented in the candidate’s file", [], (.fact "be documented in the candidate’s file"), .review, 87953⟩,
  -- (2) If the CORI investigation reveals a “lifetime presumptive disqualification” on the candidate’s record, the candidate shall be informed by the hiring authority that he or she is ineligible for any position which has the potential for unsupervised contact with persons receivingservices inanCHS funded or operated program, unless the provisions of 122 CMR 1.11 and 1.12 are complied with.
  ⟨.duty, "the candidate", (.fact "If the CORI investigation reveals a “lifetime presumptive disqualification” on the candidate’s record"), (.fact "unless the provisions of 122 CMR 1.11 and 1.12 are complied with"), "be informed by the hiring authority that he or she is ineligible for any position which has the potential for unsupervised contact with persons receivingservices inanCHS funded or operated program", [], (.fact "be informed by the hiring authority that he or she is ineligible for any position which has the potential for unsupervised contact with persons receivingservices inanCHS funded or operated program"), .review, 87954⟩,
  -- (3) If the CORI investigation reveals a “ten year presumptive disqualification” on the candidate’s record, the candidate shall be informed by the hiring authority that he or she is ineligible for any position whichhas the potential for unsupervised contact with persons receiving services in an CHS funded or operated program, unless the provisions of 122 CMR 1.11 and 1.12 are complied with.
  ⟨.duty, "the candidate", (.fact "If the CORI investigation reveals a “ten year presumptive disqualification” on the candidate’s record"), (.fact "unless the provisions of 122 CMR 1.11 and 1.12 are complied with"), "be informed by the hiring authority that he or she is ineligible for any position whichhas the potential for unsupervised contact with persons receiving services in an CHS funded or operated program", [], (.fact "be informed by the hiring authority that he or she is ineligible for any position whichhas the potential for unsupervised contact with persons receiving services in an CHS funded or operated program"), .review, 87955⟩,
  -- (4) If the CORI investigation reveals a “five year presumptive disqualification” on the candidate’s record, the candidate shall be informed by the hiring authority that he or she is ineligible for any position which has the potentialfor unsupervised contact with persons receiving services in an CHS funded or operated program, unless the provisions of 122 CMR 1.11 and 1.12 are complied with.
  ⟨.duty, "the candidate", (.fact "If the CORI investigation reveals a “five year presumptive disqualification” on the candidate’s record"), (.fact "unless the provisions of 122 CMR 1.11 and 1.12 are complied with"), "be informed by the hiring authority that he or she is ineligible for any position which has the potentialfor unsupervised contact with persons receiving services in an CHS funded or operated program", [], (.fact "be informed by the hiring authority that he or she is ineligible for any position which has the potentialfor unsupervised contact with persons receiving services in an CHS funded or operated program"), .review, 87956⟩,
  -- (5) If the CORI investigation reveals a “discretionary disqualification” on the candidate’s record, the candidate shall be informed by the hiring authority that he or she is ineligible for any position which has the potential for unsupervised contact with persons receiving services in an CHS funded or operated program, unless the provisions of 122 CMR 1.11 and 1.12 are complied with.
  ⟨.duty, "the candidate", (.fact "If the CORI investigation reveals a “discretionary disqualification” on the candidate’s record"), (.fact "unless the provisions of 122 CMR 1.11 and 1.12 are complied with"), "be informed by the hiring authority that he or she is ineligible for any position which has the potential for unsupervised contact with persons receiving services in an CHS funded or operated program", [], (.fact "be informed by the hiring authority that he or she is ineligible for any position which has the potential for unsupervised contact with persons receiving services in an CHS funded or operated program"), .review, 87957⟩
]
def art6505 : Article := ⟨6505,"122 CMR 1.10",art6505p0⟩

-- 122 CMR 1.11 https://www.mass.gov/regulations/122-CMR-100-criminal-offender-record-checks
def art6506p0 : Array Rule := #[
  -- (1) Lifetime Presumptive Disqualification.
  ⟨.statement, "", .yes, .no, "(1) Lifetime Presumptive Disqualification.", [], (.fact "(1) Lifetime Presumptive Disqualification."), .nonoperative, 87958⟩,
  -- A candidate shall be ineligible for a position in a CHS funded or operated program which entails potential unsupervised contact with persons receiving services if he or she has been convicted of any of the crimes listed in 122 CMR 1.18: Table A, has any pending charges involving crimes listed in 122 CMR 1.18: Table A, or has any outstanding warrants unless:
  ⟨.duty, "A candidate", (.fact "if he or she has been convicted of any of the crimes listed in 122 CMR 1.18: Table A, has any pending charges involving crimes listed in 122 CMR 1.18: Table A, or has any outstanding warrants unless"), .no, "be ineligible for a position in a CHS funded or operated program which entails potential unsupervised contact with persons receiving services", [], (.fact "be ineligible for a position in a CHS funded or operated program which entails potential unsupervised contact with persons receiving services"), .review, 87959⟩,
  -- (a) 1. the candidate’s criminal justice official concludes in writing that the candidate, within the position sought in a CHS or the vendor agency program, does not pose an unacceptable risk of harm to the persons served by the program;
  ⟨.statement, "", .yes, .no, "(a) 1. the candidate’s criminal justice official concludes in writing that the candidate, within the position sought in a CHS or the vendor agency program, does not pose an unacceptable risk of harm to the persons served by the program;", [], (.fact "(a) 1. the candidate’s criminal justice official concludes in writing that the candidate, within the position sought in a CHS or the vendor agency program, does not pose an unacceptable risk of harm to the persons served by the program;"), .nonoperative, 87960⟩,
  -- or 2. ifthe candidate’s criminal justice official has been determined by the hiring authority to be unavailable or has indicated to the hiring authority that she has insufficient information to render an assessment, then the hiring authority may seek an assessment (the cost of which shall be borne by the hiring authority) of the candidate’s risk of harm from a qualified mental health professional and the qualified mentalhealthprofessional concludes in writing that the candidate, within the position sought in an CHS funded or operated program, does not pose an unacceptable risk of harm to the persons served by the program;
  ⟨.permission, "or 2. ifthe candidate’s criminal justice official has been determined by the hiring authority to be unavailable or has indicated to the hiring authority", (.fact "that she has insufficient information to render an assessment, then the hiring authority"), .no, "seek an assessment (the cost of which shall be borne by the hiring authority) of the candidate’s risk of harm from a qualified mental health professional and the qualified mentalhealthprofessional concludes in writing that the candidate, within the position sought in an CHS funded or operated program, does not pose an unacceptable risk of harm to the persons served by the program", [], (.fact "seek an assessment (the cost of which shall be borne by the hiring authority) of the candidate’s risk of harm from a qualified mental health professional and the qualified mentalhealthprofessional concludes in writing that the candidate, within the position sought in an CHS funded or operated program, does not pose an unacceptable risk of harm to the persons served by the program"), .review, 87961⟩,
  -- and (b) the hiring authority has complied with the provisions of 122 CMR 1.12.
  ⟨.statement, "", .yes, .no, "and (b) the hiring authority has complied with the provisions of 122 CMR 1.12.", [], (.fact "and (b) the hiring authority has complied with the provisions of 122 CMR 1.12."), .nonoperative, 87962⟩,
  -- (2) Ten Year Presumptive Disqualification.
  ⟨.statement, "", .yes, .no, "(2) Ten Year Presumptive Disqualification.", [], (.fact "(2) Ten Year Presumptive Disqualification."), .nonoperative, 87963⟩,
  -- A candidate shall be ineligible for a position in a CHS funded or operated program which entails potential unsupervised contact with persons receiving services if he or she has been convicted of any of the crimes listed in 122 CMR 1.18: Table B or if he or she has any pending charges involving crimes listed in 122 CMR 1.18: Table B, unless:
  ⟨.duty, "A candidate", (.either (.fact "if he or she has been convicted of any of the crimes listed in 122 CMR 1.18: Table B") (.fact "if he or she has any pending charges involving crimes listed in 122 CMR 1.18: Table B, unless")), .no, "be ineligible for a position in a CHS funded or operated program which entails potential unsupervised contact with persons receiving services", [], (.fact "be ineligible for a position in a CHS funded or operated program which entails potential unsupervised contact with persons receiving services"), .review, 87964⟩,
  -- (a) 1. ten years or more have passed since the final disposition of the offense;
  ⟨.statement, "", .yes, .no, "(a) 1. ten years or more have passed since the final disposition of the offense;", [⟨"ten years or more",.ge,10,1,"year"⟩], (.fact "(a) 1. ten years or more have passed since the final disposition of the offense;"), .nonoperative, 87965⟩,
  -- or 2. the candidate’s criminal justice official concludes in writing that the candidate, within the positionsought in a CHS or the vendor agency program, does not pose anunacceptable risk of harm to the persons served by the program;
  ⟨.statement, "", .yes, .no, "or 2. the candidate’s criminal justice official concludes in writing that the candidate, within the positionsought in a CHS or the vendor agency program, does not pose anunacceptable risk of harm to the persons served by the program;", [], (.fact "or 2. the candidate’s criminal justice official concludes in writing that the candidate, within the positionsought in a CHS or the vendor agency program, does not pose anunacceptable risk of harm to the persons served by the program;"), .nonoperative, 87966⟩,
  -- or 3. the candidate’s criminal justice official has been determined by the hiring authority to be unavailable or has indicated to the hiring authority that she has insufficient information to render an assessment, then the hiring authority may seek an assessment (the cost of which shall be borne by the hiring authority) of the candidate’s risk of harm from a qualified mental health professional and the qualified mental health professional concludes inwritingthatthe candidate, within the position sought in an CHS funded or operated program, does not pose an unacceptable risk of harm to the persons served by the program;
  ⟨.permission, "or 3. the candidate’s criminal justice official has been determined by the hiring authority to be unavailable or has indicated to the hiring authority", (.fact "that she has insufficient information to render an assessment, then the hiring authority"), .no, "seek an assessment (the cost of which shall be borne by the hiring authority) of the candidate’s risk of harm from a qualified mental health professional and the qualified mental health professional concludes inwritingthatthe candidate, within the position sought in an CHS funded or operated program, does not pose an unacceptable risk of harm to the persons served by the program", [], (.fact "seek an assessment (the cost of which shall be borne by the hiring authority) of the candidate’s risk of harm from a qualified mental health professional and the qualified mental health professional concludes inwritingthatthe candidate, within the position sought in an CHS funded or operated program, does not pose an unacceptable risk of harm to the persons served by the program"), .review, 87967⟩,
  -- and (b) the hiring authority has complied with the provisions of 122 CMR 1.12.
  ⟨.statement, "", .yes, .no, "and (b) the hiring authority has complied with the provisions of 122 CMR 1.12.", [], (.fact "and (b) the hiring authority has complied with the provisions of 122 CMR 1.12."), .nonoperative, 87968⟩,
  -- (3) Five Year Presumptive Disqualification.
  ⟨.statement, "", .yes, .no, "(3) Five Year Presumptive Disqualification.", [], (.fact "(3) Five Year Presumptive Disqualification."), .nonoperative, 87969⟩,
  -- A candidate shall be ineligible for a position in a CHS funded or operated program which entails potential unsupervised contact with persons receiving services if he or she has been convicted of any of the crimes listed in 122 CMR 1.18: Table C or if he or she has any pending charges involving crimes listed in 122 CMR 1.18: Table C, unless:
  ⟨.duty, "A candidate", (.either (.fact "if he or she has been convicted of any of the crimes listed in 122 CMR 1.18: Table C") (.fact "if he or she has any pending charges involving crimes listed in 122 CMR 1.18: Table C, unless")), .no, "be ineligible for a position in a CHS funded or operated program which entails potential unsupervised contact with persons receiving services", [], (.fact "be ineligible for a position in a CHS funded or operated program which entails potential unsupervised contact with persons receiving services"), .review, 87970⟩,
  -- (a) 1. five years or more have passed since the final disposition of the offense;
  ⟨.statement, "", .yes, .no, "(a) 1. five years or more have passed since the final disposition of the offense;", [⟨"five years or more",.ge,5,1,"year"⟩], (.fact "(a) 1. five years or more have passed since the final disposition of the offense;"), .nonoperative, 87971⟩,
  -- or 2. the candidate’s criminal justice official concludes in writing that the candidate within the position sought in a CHS or the vendor agency program does not pose an unacceptable risk of harm to the persons served by the program;
  ⟨.statement, "", .yes, .no, "or 2. the candidate’s criminal justice official concludes in writing that the candidate within the position sought in a CHS or the vendor agency program does not pose an unacceptable risk of harm to the persons served by the program;", [], (.fact "or 2. the candidate’s criminal justice official concludes in writing that the candidate within the position sought in a CHS or the vendor agency program does not pose an unacceptable risk of harm to the persons served by the program;"), .nonoperative, 87972⟩,
  -- or 3. the candidate’s criminal justice official has been determined by the hiring authority to be unavailable or has indicated to the hiring authority that she has insufficient information to render an assessment, then the hiring authority may seek an assessment (the cost of which shall be borne by the hiring authority) of the candidate’s risk of harm from a qualified mental health professional and the qualified mental health professional concludes in writing that the candidate within the position sought in an CHS funded or operated program does not pose an unacceptable risk of harm to the persons served by the program;
  ⟨.permission, "or 3. the candidate’s criminal justice official has been determined by the hiring authority to be unavailable or has indicated to the hiring authority", (.fact "that she has insufficient information to render an assessment, then the hiring authority"), .no, "seek an assessment (the cost of which shall be borne by the hiring authority) of the candidate’s risk of harm from a qualified mental health professional and the qualified mental health professional concludes in writing that the candidate within the position sought in an CHS funded or operated program does not pose an unacceptable risk of harm to the persons served by the program", [], (.fact "seek an assessment (the cost of which shall be borne by the hiring authority) of the candidate’s risk of harm from a qualified mental health professional and the qualified mental health professional concludes in writing that the candidate within the position sought in an CHS funded or operated program does not pose an unacceptable risk of harm to the persons served by the program"), .review, 87973⟩,
  -- and (b) the hiring authority has complied with the provisions of 122 CMR 1.12.
  ⟨.statement, "", .yes, .no, "and (b) the hiring authority has complied with the provisions of 122 CMR 1.12.", [], (.fact "and (b) the hiring authority has complied with the provisions of 122 CMR 1.12."), .nonoperative, 87974⟩,
  -- (4) Discretionary Disqualification.
  ⟨.statement, "", .yes, .no, "(4) Discretionary Disqualification.", [], (.fact "(4) Discretionary Disqualification."), .nonoperative, 87975⟩,
  -- A candidate shall be ineligible for a position in a CHS funded or operated program which entails potential unsupervised contact with persons receiving services if he or she has been convicted of or has pending any of the crimes listed in 122 CMR 1.18: Table D, or if he or she has any pending charges involving crimes listed in 122 CMR 1.18:Table D, unless the hiring authority has complied with the provisions of 122 CMR 1.12.
  ⟨.duty, "A candidate", (.either (.fact "if he or she has been convicted of or has pending any of the crimes listed in 122 CMR 1.18: Table D,") (.fact "if he or she has any pending charges involving crimes listed in 122 CMR 1.18:Table D, unless the hiring authority has complied with the provisions of 122 CMR 1.12")), .no, "be ineligible for a position in a CHS funded or operated program which entails potential unsupervised contact with persons receiving services", [], (.fact "be ineligible for a position in a CHS funded or operated program which entails potential unsupervised contact with persons receiving services"), .review, 87976⟩
]
def art6506 : Article := ⟨6506,"122 CMR 1.11",art6506p0⟩

-- 122 CMR 1.12 https://www.mass.gov/regulations/122-CMR-100-criminal-offender-record-checks
def art6507p0 : Array Rule := #[
  -- (1) Every candidate forwhomtheCORIinvestigation reveals a “lifetime presumptive disqualification”, a “ten year presumptive disqualification,” a “five year presumptive disqualification,” or a “discretionary disqualification”, and who has otherwise met the requirements for further consideration, ifany, of122 CM 1.11, shallreceive additionalreview by the hiring authority to determine if the candidate poses an unacceptableriskofharmto the persons served by the program within the position sought.
  ⟨.statement, "", .yes, .no, "(1) Every candidate forwhomtheCORIinvestigation reveals a “lifetime presumptive disqualification”, a “ten year presumptive disqualification,” a “five year presumptive disqualification,” or a “discretionary disqualification”, and who has otherwise met the requirements for further consideration, ifany, of122 CM 1.11, shallreceive additionalreview by the hiring authority to determine if the candidate poses an unacceptableriskofharmto the persons served by the program within the position sought.", [], (.fact "(1) Every candidate forwhomtheCORIinvestigation reveals a “lifetime presumptive disqualification”, a “ten year presumptive disqualification,” a “five year presumptive disqualification,” or a “discretionary disqualification”, and who has otherwise met the requirements for further consideration, ifany, of122 CM 1.11, shallreceive additionalreview by the hiring authority to determine if the candidate poses an unacceptableriskofharmto the persons served by the program within the position sought."), .nonoperative, 87977⟩,
  -- In reviewing the candidate’s appropriateness for employment given the concern for client safety, due weight shall be given to the following factors:
  ⟨.duty, "In reviewing the candidate’s appropriateness for employment given the concern for client safety, due weight", .yes, .no, "be given to the following factors", [], (.fact "be given to the following factors"), .review, 87978⟩,
  -- (a) Age of the conviction; (b) Age of the candidate at the time of the offense;
  ⟨.statement, "", .yes, .no, "(a) Age of the conviction; (b) Age of the candidate at the time of the offense;", [], (.fact "(a) Age of the conviction; (b) Age of the candidate at the time of the offense;"), .nonoperative, 87979⟩,
  -- (c) Seriousness and specific circumstances of the offense;
  ⟨.statement, "", .yes, .no, "(c) Seriousness and specific circumstances of the offense;", [], (.fact "(c) Seriousness and specific circumstances of the offense;"), .nonoperative, 87980⟩,
  -- (d) Relationship of the criminal act to the nature of the work to be performed;
  ⟨.statement, "", .yes, .no, "(d) Relationship of the criminal act to the nature of the work to be performed;", [], (.fact "(d) Relationship of the criminal act to the nature of the work to be performed;"), .nonoperative, 87981⟩,
  -- (e) The number of offenses; (f) Any relevant evidence of rehabilitation or lack thereof;
  ⟨.statement, "", .yes, .no, "(e) The number of offenses; (f) Any relevant evidence of rehabilitation or lack thereof;", [], (.fact "(e) The number of offenses; (f) Any relevant evidence of rehabilitation or lack thereof;"), .nonoperative, 87982⟩,
  -- (g) Any other relevant information, including information submitted by the candidate;
  ⟨.statement, "", .yes, .no, "(g) Any other relevant information, including information submitted by the candidate;", [], (.fact "(g) Any other relevant information, including information submitted by the candidate;"), .nonoperative, 87983⟩,
  -- the hiring authority shall inform the candidate of the opportunity to submit other relevant information.
  ⟨.duty, "the hiring authority", .yes, .no, "inform the candidate of the opportunity to submit other relevant information", [], (.fact "inform the candidate of the opportunity to submit other relevant information"), .draft, 87984⟩,
  -- (2) In reviewing the criminal record of a candidate, the Hiring Authority may request that the candidate submit additionalinformation, includinga letter from the candidate’s probation, parole officer, treating professional or other knowledgeable source, if not already supplied pursuant to 122 CMR 1.11(1), (2) or (3).
  ⟨.permission, "In reviewing the criminal record of a candidate, the Hiring Authority", (.fact "if not already supplied pursuant to 122 CMR 1.11(1), (2) or (3)"), .no, "request that the candidate submit additionalinformation, includinga letter from the candidate’s probation, parole officer, treating professional or other knowledgeable source", [], (.fact "request that the candidate submit additionalinformation, includinga letter from the candidate’s probation, parole officer, treating professional or other knowledgeable source"), .review, 87985⟩,
  -- The Hiring Authority may also seek additional information from the police, courts, or prosecuting attorneys.
  ⟨.permission, "The Hiring Authority", .yes, .no, "also seek additional information from the police, courts, or prosecuting attorneys", [], (.fact "also seek additional information from the police, courts, or prosecuting attorneys"), .review, 87986⟩,
  -- Following the review, the Hiring Authority shall determine whether:
  ⟨.duty, "Following the review, the Hiring Authority", .yes, .no, "determine whether", [], (.fact "determine whether"), .review, 87987⟩,
  -- (a) To hire the candidate. (b) To not hire the candidate;
  ⟨.statement, "", .yes, .no, "(a) To hire the candidate. (b) To not hire the candidate;", [], (.fact "(a) To hire the candidate. (b) To not hire the candidate;"), .nonoperative, 87988⟩,
  -- or (c) To hire the candidate to either a different position or to the requested position with certain restrictions, including but not limited to close supervision or limited access to client care areas.
  ⟨.statement, "", .yes, .no, "or (c) To hire the candidate to either a different position or to the requested position with certain restrictions, including but not limited to close supervision or limited access to client care areas.", [], (.fact "or (c) To hire the candidate to either a different position or to the requested position with certain restrictions, including but not limited to close supervision or limited access to client care areas."), .nonoperative, 87989⟩,
  -- The Hiring Authority shall require clear and convincing evidence demonstrating the candidate’s appropriateness for employment given the concern for client safety.
  ⟨.duty, "The Hiring Authority", .yes, .no, "require clear and convincing evidence demonstrating the candidate’s appropriateness for employment given the concern for client safety", [], (.fact "require clear and convincing evidence demonstrating the candidate’s appropriateness for employment given the concern for client safety"), .review, 87990⟩,
  -- The Hiring Authority shall document, in writing, the reasons for his or her approval of the candidate for the position.
  ⟨.duty, "The Hiring Authority", .yes, .no, "document, in writing, the reasons for his or her approval of the candidate for the position", [], (.fact "document, in writing, the reasons for his or her approval of the candidate for the position"), .review, 87991⟩,
  -- The Hiring Authority shall maintain a written record, including the rationale for the determination of appropriateness for the positionfor allcandidates awarded a position pursuant to 122 CMR 1.00.
  ⟨.duty, "The Hiring Authority", .yes, .no, "maintain a written record, including the rationale for the determination of appropriateness for the positionfor allcandidates awarded a position pursuant to 122 CMR 1.00", [], (.fact "maintain a written record, including the rationale for the determination of appropriateness for the positionfor allcandidates awarded a position pursuant to 122 CMR 1.00"), .review, 87992⟩,
  -- Nothing herein shall be construed as preventing the hiring authority from deciding not to hire the candidate for any other reason.
  ⟨.construction, "Nothing herein", .yes, .no, "shall be construed as preventing the hiring authority from deciding not to hire the candidate for any other reason", [], (.fact "shall be construed as preventing the hiring authority from deciding not to hire the candidate for any other reason"), .review, 87993⟩
]
def art6507 : Article := ⟨6507,"122 CMR 1.12",art6507p0⟩

-- 122 CMR 1.13 https://www.mass.gov/regulations/122-CMR-100-criminal-offender-record-checks
def art6508p0 : Array Rule := #[
  -- CHS may grant a funded or operated programanexemption from the requirements of 122 CMR 1.11(2)(a) and (3)(a) upon a determination by CHS that an exemption is warranted following consideration of the following criteria:
  ⟨.permission, "CHS", (.fact "upon a determination by CHS that an exemption is warranted following consideration of the following criteria"), .no, "grant a funded or operated programanexemption from the requirements of 122 CMR 1.11(2)(a) and (3)(a)", [], (.fact "grant a funded or operated programanexemption from the requirements of 122 CMR 1.11(2)(a) and (3)(a)"), .review, 87994⟩,
  -- (1) the service needs and level of vulnerability of the clients served by the program;
  ⟨.statement, "", .yes, .no, "(1) the service needs and level of vulnerability of the clients served by the program;", [], (.fact "(1) the service needs and level of vulnerability of the clients served by the program;"), .nonoperative, 87995⟩,
  -- (2) the potential benefits and risks to those clients as a result of the exemption;
  ⟨.statement, "", .yes, .no, "(2) the potential benefits and risks to those clients as a result of the exemption;", [], (.fact "(2) the potential benefits and risks to those clients as a result of the exemption;"), .nonoperative, 87996⟩,
  -- (3) the hiring authority’s capacity to perform the review required by 122 CMR 1.12.
  ⟨.statement, "", .yes, .no, "(3) the hiring authority’s capacity to perform the review required by 122 CMR 1.12.", [], (.fact "(3) the hiring authority’s capacity to perform the review required by 122 CMR 1.12."), .nonoperative, 87997⟩,
  -- Whenever CHS grants an exemption, it shall document, in writing, the basis for determining that the exemption is warranted, including providing its assessment of the level of vulnerability of the clients served by the program.
  ⟨.duty, "it", (.fact "Whenever CHS grants an exemption"), .no, "document, in writing, the basis for determining that the exemption is warranted, including providing its assessment of the level of vulnerability of the clients served by the program", [], (.fact "document, in writing, the basis for determining that the exemption is warranted, including providing its assessment of the level of vulnerability of the clients served by the program"), .review, 87998⟩,
  -- No program shall be eligible for an exemption pursuant to 122 CMR 1.13 if it serves clients 16 years of age or younger or if it serves a population that is primarily 65 years of age or older:
  ⟨.ban, "program", (.either (.fact "if it serves clients 16 years of age or younger") (.fact "if it serves a population that is primarily 65 years of age or older")), .no, "be eligible for an exemption pursuant to 122 CMR 1.13", [], (.fact "be eligible for an exemption pursuant to 122 CMR 1.13"), .review, 87999⟩
]
def art6508 : Article := ⟨6508,"122 CMR 1.13",art6508p0⟩

-- 122 CMR 1.14 https://www.mass.gov/regulations/122-CMR-100-criminal-offender-record-checks
def art6509p0 : Array Rule := #[
  -- CORI records may be disseminated only to individuals certified by the CHSB to receive such information, such as the hiring authority or CORI Coordinator.
  ⟨.permission, "CORI records", .yes, .no, "be disseminated only to individuals certified by the CHSB to receive such information, such as the hiring authority or CORI Coordinator", [], (.fact "be disseminated only to individuals certified by the CHSB to receive such information, such as the hiring authority or CORI Coordinator"), .review, 88000⟩,
  -- The Hiring Authority shall maintain a listing of persons so certified.
  ⟨.duty, "The Hiring Authority", .yes, .no, "maintain a listing of persons so certified", [], (.fact "maintain a listing of persons so certified"), .draft, 88001⟩,
  -- Willful dissemination of Criminal Offender Record Information to unauthorized individuals is punishable by a jail sentence of up to one year and/or a fine of $5,000 in addition to civil penalties, pursuant to M.G.L. c. 6, § 178.
  ⟨.statement, "", .yes, .no, "Willful dissemination of Criminal Offender Record Information to unauthorized individuals is punishable by a jail sentence of up to one year and/or a fine of $5,000 in addition to civil penalties, pursuant to M.G.L. c. 6, § 178.", [], (.fact "Willful dissemination of Criminal Offender Record Information to unauthorized individuals is punishable by a jail sentence of up to one year and/or a fine of $5,000 in addition to civil penalties, pursuant to M.G.L. c. 6, § 178."), .nonoperative, 88002⟩
]
def art6509 : Article := ⟨6509,"122 CMR 1.14",art6509p0⟩

-- 122 CMR 1.15 https://www.mass.gov/regulations/122-CMR-100-criminal-offender-record-checks
def art6510p0 : Array Rule := #[
  -- EOHHS shall periodically review statistical information on all CORI requests and investigations maintained by each hiring authority in accordance with EOHHS policy and procedures.
  ⟨.duty, "EOHHS", .yes, .no, "periodically review statistical information on all CORI requests and investigations maintained by each hiring authority in accordance with EOHHS policy and procedures", [], (.fact "periodically review statistical information on all CORI requests and investigations maintained by each hiring authority in accordance with EOHHS policy and procedures"), .review, 88003⟩,
  -- In addition, EOHHS may establish further requirements for checking CORI findings and the interpretation of such findings by the hiring authority.
  ⟨.permission, "In addition, EOHHS", .yes, .no, "establish further requirements for checking CORI findings and the interpretation of such findings by the hiring authority", [], (.fact "establish further requirements for checking CORI findings and the interpretation of such findings by the hiring authority"), .review, 88004⟩
]
def art6510 : Article := ⟨6510,"122 CMR 1.15",art6510p0⟩

-- 122 CMR 1.16 https://www.mass.gov/regulations/122-CMR-100-criminal-offender-record-checks
def art6511p0 : Array Rule := #[
  -- Any hiring authority who receives an allegation that a CHS or vendor agency employee with a positive CORI history has harmed an CHS client shall immediately report the allegation to the General Counsel of EOHHS.
  ⟨.duty, "Any hiring authority", (.fact "who receives an allegation that a CHS or vendor agency employee with a positive CORI history has harmed an CHS client"), .no, "immediately report the allegation to the General Counsel of EOHHS", [], (.fact "immediately report the allegation to the General Counsel of EOHHS"), .review, 88005⟩,
  -- Notification shall include documentation of the hiring decision of the hiring authority.
  ⟨.inclusion, "Notification", .yes, .no, "documentation of the hiring decision of the hiring authority", [], (.fact "documentation of the hiring decision of the hiring authority"), .draft, 88006⟩
]
def art6511 : Article := ⟨6511,"122 CMR 1.16",art6511p0⟩

-- 122 CMR 1.17 https://www.mass.gov/regulations/122-CMR-100-criminal-offender-record-checks
def art6512p0 : Array Rule := #[
  -- If any provisions of 122 CMR 1.01 through 1.18, or the applications of such provisions to any person or circumstance are held invalid or unconstitutional, the other provisionsof said 122 CMR 1.01 through 1.18, or the application of such provisions to any person or circumstance other than that as to which it is held invalid or unconstitutional, shall not be affected thereby.
  ⟨.ban, "or the applications of such provisions to any person or circumstance are held invalid or unconstitutional, the other provisionsof said 122 CMR 1.01 through 1.18, or the application of such provisions to any person or circumstance", (.fact "If any provisions of 122 CMR 1.01 through 1.18"), (.fact "other than that as to which it is held invalid or unconstitutional"), "be affected thereby", [], (.fact "be affected thereby"), .review, 88007⟩
]
def art6512 : Article := ⟨6512,"122 CMR 1.17",art6512p0⟩

-- 122 CMR 1.18 https://www.mass.gov/regulations/122-CMR-100-criminal-offender-record-checks
def art6513p0 : Array Rule := #[
  -- The offenses included in 122 CMR 1.18: Tables A, B, C and D are to be construed as including all violations of Massachusetts law or like violation ofthe lawofanother state, the United States, or a military, territorial or Indian tribal authority.
  ⟨.statement, "", .yes, .no, "The offenses included in 122 CMR 1.18: Tables A, B, C and D are to be construed as including all violations of Massachusetts law or like violation ofthe lawofanother state, the United States, or a military, territorial or Indian tribal authority.", [], (.fact "The offenses included in 122 CMR 1.18: Tables A, B, C and D are to be construed as including all violations of Massachusetts law or like violation ofthe lawofanother state, the United States, or a military, territorial or Indian tribal authority."), .nonoperative, 88008⟩,
  -- The Hiring Authority shall contact the CHSB EOHHS CORI Unit whenever a CORI investigation reveals an offense that is not included in any of the tables and it appears similar in seriousness to included offenses.
  ⟨.duty, "The Hiring Authority", (.fact "whenever a CORI investigation reveals an offense that is not included in any of the tables and it appears similar in seriousness to included offenses"), .no, "contact the CHSB EOHHS CORI Unit", [], (.fact "contact the CHSB EOHHS CORI Unit"), .review, 88009⟩,
  -- The CHSB EOHHS CORI Unit, in consultation with the EOHHS General Counsel, shall determine, taking into account the purposes of 122 CMR 1.00, if the offense is similar to one of the included offenses.
  ⟨.duty, "The CHSB EOHHS CORI Unit, in consultation with the EOHHS General Counsel", (.fact "if the offense is similar to one of the included offenses"), .no, "determine, taking into account the purposes of 122 CMR 1.00", [], (.fact "determine, taking into account the purposes of 122 CMR 1.00"), .review, 88010⟩,
  -- If it is determined to be similar, then it shall be considered to be included in the same table as the included offense.
  ⟨.construction, "then it", (.fact "If it is determined to be similar"), .no, "be considered to be included in the same table as the included offense", [], (.fact "be considered to be included in the same table as the included offense"), .review, 88011⟩,
  -- If it is determined to be dissimilar, then it shall be considered for inclusion into the appropriate table through the regulatory process.
  ⟨.construction, "then it", (.fact "If it is determined to be dissimilar"), .no, "be considered for inclusion into the appropriate table through the regulatory process", [], (.fact "be considered for inclusion into the appropriate table through the regulatory process"), .review, 88012⟩,
  -- Nothing herein shall preclude the hiring authority from considering any criminal conviction not included in any of the tables in its hiring decisions.
  ⟨.duty, "Nothing herein", .yes, .no, "preclude the hiring authority from considering any criminal conviction not included in any of the tables in its hiring decisions", [], (.fact "preclude the hiring authority from considering any criminal conviction not included in any of the tables in its hiring decisions"), .review, 88013⟩,
  -- TABLE A: Lifetime Presumptive Disqualification M.G.L. A&B, DANGEROUS WEAPON, VICT 65+ c.265 § 15A(a) A&B CHILD W/ INJURY c.265 §13J A&B ON RETARDED PERSON c.265 §13F ADMINISTERING DRUGS/SEX c.272 § 3 ARMED ASSAULT W/INTENT TO MURDER OR ROB c.265 § 18(b) ARMED ASSAULT W/INTENT TO MURDER OR ROB, VICT 65 c.265 § 18(a) ARMED ASSAULT, DWELLING, W/FELONY INTENT c.265 § 18A Table A: continued ARMED CARJACKING c.265 §21A ARMED ROBBERY c.265 § 17 ASSAULT W/INTENT TO MURDER OR MAIM c.265 § 15 ASSAULT W/INTENT TO RAPE c.265 § 24 ASSAULT W/INTENT TO RAPE CHILD c.265 § 24B ATTEMPT ESCAPE OR ESCAPE BY PRISONER OR SEX/DANG c.268 § 16 ATTEMPT TO MURDER c.265 § 16 BURNING DWELLING HOUSE c.266 § 1 DISTRIBUTE CONTROLLED SUBSTAN, MINOR c.94C § 32F EXHIBIT POSING CHILD c.272 § 29A EXTORTION c.265 § 25 HOME INVASION c.265 §18C INCEST c.272 § 17 INDECENT A&B, CHILD 14 OR OVER c.265 § 13H INDECENT A&B, CHILD UNDER 14 c.265 §13B INDECENT A&B, RETARDED PERSON c.265 § 13F INDUCE MINOR TO PROSTITUTION c.272 §4A INTIMIDATION OF WITNESS c.268 § 13B KIDNAPPING c.265 § 26 MALICIOUS EXPLOSION c.266 §101 MANSLAUGHTER, NEGLIGENCE (MINOR/CHILD) c.265 § 13 MANSLAUGHTER c.265 § 13 MAYHEM c.265 §14 MURDER c.265 § 1 PERJURY c.268 § 1 RAPE c.265 §22(b) RAPE AGGRAVATED c.265 § 22(a) RAPE, STATUTORY c.265 § 23 TRAFFICKING IN COCAINE c.94C § 32E(b)(4) TRAFFICKING IN HEROIN c.94C § 32E(c)(4) TRAFFICKING IN MARIJUANA c.94C § 32E(a)(4) UNNATURAL ACTS W/CHILD UNDER 16 c.272 § 35A CONSPIRACY TO COM M IT ANY OF ABOVE OFFENSES ACCESSORY BEFORE ANY CRIME IN THIS CATEGORY ATTEMPTS TO COMMIT ANY CRIME IN THIS CATEGORY TABLE B: Ten Year Presumptive Disqualification M.G.L. A& B DANGEROUS WEAPON c.265 § 15A A&B INTIM IDATION, RACE/COLOR/RELIGION c.265 § 39(a) AID ESCAPE FROM CUSTODY c.268 § 17 ASSAULT BY DANGEROUS WEAPON, VICTIM 65 AND OLDER c.265 §15B(a) ATTEMPT TO BURN DWELLING HOUSE c.266 § 5A ATTEMPTED EXTORTION c.265 §25 BOMB SCARE c.269 § 14 B&E DAY, INTEND COMM FELONY, FEAR c.266 § 17 BRIBERY OF A POLICE OFFICER c.268 § 2 BURGLARY, ARMED c.266 §14 BURGLARY, UNARMED c.266 § 15 BURNING BUILDING c.266 § 2 CARRYING DANGEROUS WEAPON, COMMITTING FELONY c.269 § 10(b) CARRYING DANGEROUS WEAPON, SUB OFFENSE c.269 § 10(d) CIVIL RIGHTS VIOLATION, BODILY INJURY c.265 § 37 COMPOUNDING FELONY c.268 § 36 CONTRIBUTE DELINQUENCY CHILD c.119 § 63 DELIVER DRUGS TO PRISONER c.268 § 28 DERIVING SUPPORT FROM PROSTITUTE c.272 § 7 DISTRIBUTING OBSCENE PICTURES c.272 § 28 ESCAPE BY PRISONER c.268 §16 FORGERY, ALTER PRESCRIPTION c.94C § 33(b) FUGITIVE FROM JUSTICE c.276 § 20A Table B: continued INDUCE PROSTITUTION c.272 § 6 INDUCE SEX, MINOR c.272 § 4 INVOLUNTARY MANSLAUGHTER c.265 §13 KIDNAPPING MINOR BY RELATIVE c.265 § 26A KIDNAPPING MINOR BY RELATIVE, ENDANGER SAFETY c.265 § 26A LARCENY FIREARM c.266 § 30 LARCENY, PERSON 65+ c.266 § 25 MANUFACTURE/DISTRIBUTE CLASS A SUBSTANCE c.94C § 32 MANUFACTURE/DISTRIBUTE CLASS B SUBSTANCE c.94C § 32A MANUFACTURE/DISTRIBUTE CLASS C SUBSTANCE c.94C § 32B MANUFACTURE/DISTRIBUTE/DISPENSE CLASS B SUBSTANCE c.94C § 32A MFG/DIST/DISPENSE CL A W/IN 1000FT SCHOOL c.94C § 32J MFG/DIST/DISPENSE CL B W/IN 1000FT SCHOOL c.94C § 32J M /V HOM ICIDE, UNDER INFLUENCE DRUGS, NEGLIGENT OR RECKLESS c.90 § 24G(a) M/V HOMICIDE, UNDER INFLUENCE LIQUOR c.90 § 24G(b) M /V HOM ICIDE, UNDER INFLUENCE LIQUOR, NEGLIGENT OR RECKLESS c. 90 §24G(b) POSSESS CL A SUB W/INT TO DIST W/INT 1000FT SCHOOL c.94C § 32J POSSESS CL B SUB W/INT TO DIST W/INT 1000FT SCHOOL c.94C § 32J POSSESS CL B SUB W/INT TO DIST/MFG/CULT W/INT 1000FT SCHOOL c.94C § 32J POSSESS CLASS A SUBSTANCE, INTENT TO DISTRIBUTE c.94C § 32(a) POSSESS CLASS B SUBSTANCE, INTENT TO DISTRIBUTE c.94C § 32A(a) POSSESS CLASS B SUBSTANCE, W/INTENT DIST/MFG c.94C § 32A POSSESS CLASS C SUBSTANCE, INTENT TO DISTRIBUTE c.94C § 32B(a) POSSESS CONTROLLED SUB W/INTENT DISTRIB, SUB OFF c.94C § 32(b) POSSESS FIREARM W/O LICENSE c.269 §10(h) POSSESS FIREARM, SERIAL/ID NUM OBLIT c.269 § 11C POSSESS FIREARM, SERIAL/ID NUM OBLIT, COMM FELONY c.269 § 11B POSSESS INFERNAL MACHINE c.266 § 102A POSSESS MACHINE GUN W/O LICENSE POSSESS SHOTGUN, BARREL UND 18 “SAWED OFF” c.269 § 10C POSSESS MACHINE GUN OR SAWED OFF SHOT GUN, SUB OFFENSE c.269 § 10D POSSESS SHOTGUN, BARREL UND 18 “SAWED OFF, SUB OFF c.269 § 10D SELL AMMUNITON W/O LICENSE c.140 § 122B SELL OBSCENE LITERATURE, UNDER 18 c.272 § 28 SELL FIREARM W/O LICENSE c.140 § 128 THROW EXPLOSIVES c.266 § 102 TRAFFICKING IN COCAINE W/ IN 1000FT SCHOOL c.94C § 32J TRAFFICKING IN HEROIN W/ IN 1000FT SCHOOL c.94C § 32J TRAFFICKING IN MARIJ W/ IN 1000FT SCHOOL c.94C § 32J UNARMED ROBBERY c.265 § 19(b) UNARM ED ROBBERY, VICTIM 65+ c.265 § 19(a) UNLAWFUL POSSESSION, BOMB c.148 § 35 UNLAWFUL POSSESSION, FIREARM, COMMISSION FELONY c.265 § 18B UNLAWFULLY PLACE EXPLOSIVES c.266 § 102 UTTER FALSE PRESCRIPTION c.94C § 33 VIOLATE DOMESTIC PROTECTIVE ORDER c.208 § 34C VIOLATION OF PROTECTIVE ORDER (209A) c.209A § 7 CONSPIRACY TO COM M IT ANY OF ABOVE OFFENSES ATTEMPTS TO COMMIT ANY CRIME IN THIS CATEGORY ACCESSORY BEFORE ANY CRIME IN THIS CATEGORY TABLE C: Five Year Presumptive Disqualification M.G.L. ACCESSORY BEFORE FACT c.274 § 2 ACCESSORY AFTER FACT(VARIABLE) c.274 § 4 ASSAULT BY DANGEROUS WEAPON c.265 § 15B(b) ATTEMPT TO COMMIT CRIME (VARIABLE) c.274 §6 B&E DAY, INTENT COMM FELONY c.266 § 18 B&E NIGHT, BLDG/SHIP/M/V, INTEND COMM FELONY c.266 § 16 B&E TRUCK, INTEND COMM FELONY c.266 § 20A BURNING M/V OR PERSONAL PROPERTY c.266 § 5 Table C: continued BURNING TO DEFRAUD INSURANCE CO. c.266 § 10 CARRYING LOADED RIFLE/SHOTGUN, PUBLIC WAY c.269 § 12D DELIVER ARTICLES TO INMATE c.268 § 31 DRUG PARAPHENELIA c.94C § 32I(a) ENTER W/O BRK, BLDG/SHP/M/V, INT FEL , FEAR c.266 § 17 ENTER W/O BRK, NIGHT, DWELL, INTEND COMM FELONY c.266 § 18 ENTICE FEMALE, SEX, INTERCOURSE c.272 § 2 ESCAPE, FURLOUGH c.268 § 16 FALSE INFORMATION FOR GUN PERMIT c.140 § 129 LARCENY, BANK EMPLOYEE OR OFFICER c.266 § 52 LARCENY, CONTROLLED SUBSTANCE, FROM AUTHORIZED PERSON c.94C § 37 LARCENY, PERSON c.266 § 25 MANUFACTURE/DISTRIBUTE CLASS D SUBSTANCE c.94C § 32C M/V HOMICIDE, NEGLIGENT OPERATION c.90 § 24G(b) M/V HOMICIDE, RECKLESS OPERATION c.90 § 24G(b) OPERATE M/V UNDER INFLUENCE, SERIOUS INJURY c.90 §24(1)(a)(1) OPERATE M/V UNDER INFLUENCE, DRUGS, 3RD OFFENSE c.90 §24(1)(a)(1) OPERATE M/V UNDER INFLUENCE, LIQUOR, 3RD OFFENSE c.90 § 24 POSSESS CLASS A SUBSTANCE c.94C §34 POSSESS CLASS B SUBSTANCE c.94C §34 POSSESS CLASS C SUBSTANCE, SUB OFFENSE c.94C §34 POSSESS CLASS D SUBSTANCE, SUB OFFENSE c.94C §34 POSSESS CLASS D SUBSTANCE, INTENT TO DISTRIBUTE c.94C § 32C(a) POSSESS CLASS E SUBSTANCE, INTENT TO DISTRIBUTE c.94C § 32D POSSES CLASS D SUB W/INT TO DIST W/INT 1000FT SCHOOL c.94C §32J POSSESS BURGLARIOUS TOOLS c.266 § 49 POSSESS M/V MASTER KEY c.266 § 49 POSSESS MATTER HARMFUL MINOR c.272 § 28 RECEIVE/BUY STOLEN M/V c.266 § 28(a) UNARMED ASSAULT, INTENT TO ROB c.265 § 20 UNNATURAL ACTS c.272 § 35 VANDALIZE CHURCH/SYNAGOGUE/CEMETERY c.266 § 127A VANDALIZE SCHOOL/CHURCH/EDUCATIONAL BLDG c.266 § 98 VIOLATE STALKING LAW c.265 § 43(a) CONSPIRACY TO COMMIT ANY OF ABOVE OFFENSES ATTEMPTS TO COMMIT ANY CRIME IN THIS CATEGORY ACCESSORY BEFORE ANY CRIME IN THIS CATEGORY TABLE D: Discretionary Disqualification M.G.L. A&B c.265 § 13A A&B ON PUBLIC SERVANT c.265 § 13D A&B ON POLICE OFFICER c.265 § 13D A&B OR ASSAULT ON CORRECTIONAL OFFICER c.127 § 38B ABANDON W/O SUPPORT OF SPOUSE, OR MINOR CHILD c.273 § 1(1) ABANDON M/V c.90 § 22B ACCOSTING c.272 § 53 ADULTERATION ALCOHOLIC BEVERAGE c.138 § 16 AFFRAY c.272 § 53 ALIEN IN POSSESS OF FIREARM c.140 § 13H ANNOYING PHONE CALLS c.269 § 14A ASSAULT c.265 § 13A ATTEMPT TO INJURE DEPOSITORY OF VALUABLES c.266 § 16 B&E, INTEND TO COMM MISDEMEANOR c.266 § 16A B&E RAILROAD CAR c.266 § 19 B&E RECOGNIZANCE VIOLATION c.276 § 82A BEING PRESENT WHERE HEROIN KEPT c.94C § 35 CIVIL RIGHTS VIOLATION, NO BODILY INJURY c.265 § 37 CREDIT CARD, LARCENY OF c.266 § 37B CRUELTY TO ANIMALS c.272 § 77 DISCHARGING FIREARM, 500FT c.269 § 12E Table D: continued DISCHARGING WEAPON NEAR HIGHWAY/DWELL, HUN c.131 § 58 DISPENSE CONTROLLED SUBSTANCE, NOT REGISTERED c.94C § 25 DISTRIBUTE CONTROLLED, SUBSTAN W/O PRESCRIPTION c.94C § 25(1) ENGAGING IN SEX, PROSTITUTION, “JOHN” c.272 § 53A ENTER W/O BRK, TRUCK, INTEND COMM FELONY c.266 § 20A FAIL TO KEEP RECORDS ON CONTROLLED SUBSTANCE c.94C § 15 GAMING, IMPLEMENTS FOUND PRESENT, MANAGER c.271 § 17 GAMING, IMPLEMENTS FOUND PRESENT, OWNER c.271 § 17 HOUSE OF ILL FAME c.272 § 24 ILLEGAL POSSESS CLASS C SUBSTANCE c.94C § 34 ILLEGAL POSSESS CLASS D SUBSTANCE c.94C § 34 ILLEGAL POSSESS CLASS E SUBSTANCE c.94C § 34 INDECENT EXPOSURE c.272 § 53 LARCENY BY CHECK c.266 § 37 LARCENY MORE c.266 §30 LARCENY IN BLDG, SHIP, VESSEL, OR RR CAR c.266 § 20 LARCENY IN TRUCK/TRAILER c.266 § 20B LARCENY, M/V OR TRAILER c.266 § 28 LEAVE COMM W/O SUPPORT MINOR CHILD OUT OF WDLOCK c.273 § 15 LEAVE COMM W/O SUPPORT OF SPOUSE & MINOR CHILD c.273 § 1 LEAVE SCENE AFTER PERSONAL INJURY, M/V c.90 § 24(2)(a1/2)(1) LEWD & LASCIVIOUS SPEECH & BEHAVIOR c.272 § 53 MALICIOUS DESTRUC, PERS/REAL PROP, OVER $250 c.266 § 127 MANUFACTURE/DISTRIBUTE CLASS E SUBSTANCE c.94C § 32D(a) NON-SUPPORT OF MINOR CHILD OUT OF WEDLOCK c.273 § 15 NON-SUPPORT OF MINOR CHILD(REN) c.273 §1 OBSCENE TELEPHONE CALLS c.269 § 14A OBSTRUCT JUSTICE c.268 § 34 OPEN & GROSS LEWDNESS c.272 § 16 OPERATE M/V AFTER LICENSE REVOKED FOR DRUNK DRIVING c.90 § 23 OPERATE M/V UNDER INFLUENCE, DRUGS c.90 § 24(1)(a)(1) OPERATE M/V UNDER INFLUENCE, LIQUOR c.90 § 24 POSSESS ALTERED FID CARD c.140 § 1311 POSSESS COUNTERFEIT SUBS W/INTENT DISTRIBUTE c.94C § 32G POSSESS DANGEROUS WEAPON UNLAWFULLY c.269 § 10(b) POSSESS HYPODERMIC SYRINGE OR NEEDLE c.94C § 27 POSSESS OBSCENE “PORNOGRAPHIC” MATERIAL c.272 § 29 PROCURE LIQUOR FOR MINOR c.138 § 34 PROSTITUTION c.272 § 53A RECEIVE STOLEN PROPERTY, OVER $250 c.266 § 60 RIOT c.269 § 1 SELL/DELIVER ALCOHOLIC BEVERAGES PERSON UNDER 21 c.138 § 34 SOLICITING PROSTITUTE c.272 § 8 SHOPLIFTING, 3RD OR SUB OFFENSE c.266 § 30A SODOMY c.272 § 34 TAKING M/V W/O AUTHORITY, STEAL PARTS c.266 § 28 TELECOMMUNICATIONS FRAUD c.166 § 42A UNAUTHORIZED USE, CREDIT CARD, OVER $250 c.266 § 37C UNLAWFUL POSSESSION, SHOTGUN c.140 § 129C UNLAWFULLY OBTAIN CONTROLLED SUBSTANCE c.94C § 33 USE M/V, COMMISSION OF FELONY c.90 § 24(2)(a) UTTER FORGED INSTRUMENT c.267 § 5 VIOLATE SUPPORT ORDER c.273 §1 VIOLATE SUPPORT ORDER, MINOR CHILD OUT OF WDLOCK c.273 § 15 WILLFULLY & MALICIOUSLY BURN M/V c.266 § 127 WILLFULLY & MALICIOUSLY KILL BEAST c.266 §127 WANTON DESTRUCTION, PERS/REAL PROPERTY c.272 § 73 Table D: continued CONSPIRACY TO COMMIT ANY OF ABOVE OFFENSES ATTEMPTS TO COMMIT ANY CRIME IN THIS CATEGORY ACCESSORY BEFORE ANY CRIME IN THIS CATEGORY
  ⟨.statement, "", .yes, .no, "TABLE A: Lifetime Presumptive Disqualification M.G.L. A&B, DANGEROUS WEAPON, VICT 65+ c.265 § 15A(a) A&B CHILD W/ INJURY c.265 §13J A&B ON RETARDED PERSON c.265 §13F ADMINISTERING DRUGS/SEX c.272 § 3 ARMED ASSAULT W/INTENT TO MURDER OR ROB c.265 § 18(b) ARMED ASSAULT W/INTENT TO MURDER OR ROB, VICT 65 c.265 § 18(a) ARMED ASSAULT, DWELLING, W/FELONY INTENT c.265 § 18A Table A: continued ARMED CARJACKING c.265 §21A ARMED ROBBERY c.265 § 17 ASSAULT W/INTENT TO MURDER OR MAIM c.265 § 15 ASSAULT W/INTENT TO RAPE c.265 § 24 ASSAULT W/INTENT TO RAPE CHILD c.265 § 24B ATTEMPT ESCAPE OR ESCAPE BY PRISONER OR SEX/DANG c.268 § 16 ATTEMPT TO MURDER c.265 § 16 BURNING DWELLING HOUSE c.266 § 1 DISTRIBUTE CONTROLLED SUBSTAN, MINOR c.94C § 32F EXHIBIT POSING CHILD c.272 § 29A EXTORTION c.265 § 25 HOME INVASION c.265 §18C INCEST c.272 § 17 INDECENT A&B, CHILD 14 OR OVER c.265 § 13H INDECENT A&B, CHILD UNDER 14 c.265 §13B INDECENT A&B, RETARDED PERSON c.265 § 13F INDUCE MINOR TO PROSTITUTION c.272 §4A INTIMIDATION OF WITNESS c.268 § 13B KIDNAPPING c.265 § 26 MALICIOUS EXPLOSION c.266 §101 MANSLAUGHTER, NEGLIGENCE (MINOR/CHILD) c.265 § 13 MANSLAUGHTER c.265 § 13 MAYHEM c.265 §14 MURDER c.265 § 1 PERJURY c.268 § 1 RAPE c.265 §22(b) RAPE AGGRAVATED c.265 § 22(a) RAPE, STATUTORY c.265 § 23 TRAFFICKING IN COCAINE c.94C § 32E(b)(4) TRAFFICKING IN HEROIN c.94C § 32E(c)(4) TRAFFICKING IN MARIJUANA c.94C § 32E(a)(4) UNNATURAL ACTS W/CHILD UNDER 16 c.272 § 35A CONSPIRACY TO COM M IT ANY OF ABOVE OFFENSES ACCESSORY BEFORE ANY CRIME IN THIS CATEGORY ATTEMPTS TO COMMIT ANY CRIME IN THIS CATEGORY TABLE B: Ten Year Presumptive Disqualification M.G.L. A& B DANGEROUS WEAPON c.265 § 15A A&B INTIM IDATION, RACE/COLOR/RELIGION c.265 § 39(a) AID ESCAPE FROM CUSTODY c.268 § 17 ASSAULT BY DANGEROUS WEAPON, VICTIM 65 AND OLDER c.265 §15B(a) ATTEMPT TO BURN DWELLING HOUSE c.266 § 5A ATTEMPTED EXTORTION c.265 §25 BOMB SCARE c.269 § 14 B&E DAY, INTEND COMM FELONY, FEAR c.266 § 17 BRIBERY OF A POLICE OFFICER c.268 § 2 BURGLARY, ARMED c.266 §14 BURGLARY, UNARMED c.266 § 15 BURNING BUILDING c.266 § 2 CARRYING DANGEROUS WEAPON, COMMITTING FELONY c.269 § 10(b) CARRYING DANGEROUS WEAPON, SUB OFFENSE c.269 § 10(d) CIVIL RIGHTS VIOLATION, BODILY INJURY c.265 § 37 COMPOUNDING FELONY c.268 § 36 CONTRIBUTE DELINQUENCY CHILD c.119 § 63 DELIVER DRUGS TO PRISONER c.268 § 28 DERIVING SUPPORT FROM PROSTITUTE c.272 § 7 DISTRIBUTING OBSCENE PICTURES c.272 § 28 ESCAPE BY PRISONER c.268 §16 FORGERY, ALTER PRESCRIPTION c.94C § 33(b) FUGITIVE FROM JUSTICE c.276 § 20A Table B: continued INDUCE PROSTITUTION c.272 § 6 INDUCE SEX, MINOR c.272 § 4 INVOLUNTARY MANSLAUGHTER c.265 §13 KIDNAPPING MINOR BY RELATIVE c.265 § 26A KIDNAPPING MINOR BY RELATIVE, ENDANGER SAFETY c.265 § 26A LARCENY FIREARM c.266 § 30 LARCENY, PERSON 65+ c.266 § 25 MANUFACTURE/DISTRIBUTE CLASS A SUBSTANCE c.94C § 32 MANUFACTURE/DISTRIBUTE CLASS B SUBSTANCE c.94C § 32A MANUFACTURE/DISTRIBUTE CLASS C SUBSTANCE c.94C § 32B MANUFACTURE/DISTRIBUTE/DISPENSE CLASS B SUBSTANCE c.94C § 32A MFG/DIST/DISPENSE CL A W/IN 1000FT SCHOOL c.94C § 32J MFG/DIST/DISPENSE CL B W/IN 1000FT SCHOOL c.94C § 32J M /V HOM ICIDE, UNDER INFLUENCE DRUGS, NEGLIGENT OR RECKLESS c.90 § 24G(a) M/V HOMICIDE, UNDER INFLUENCE LIQUOR c.90 § 24G(b) M /V HOM ICIDE, UNDER INFLUENCE LIQUOR, NEGLIGENT OR RECKLESS c. 90 §24G(b) POSSESS CL A SUB W/INT TO DIST W/INT 1000FT SCHOOL c.94C § 32J POSSESS CL B SUB W/INT TO DIST W/INT 1000FT SCHOOL c.94C § 32J POSSESS CL B SUB W/INT TO DIST/MFG/CULT W/INT 1000FT SCHOOL c.94C § 32J POSSESS CLASS A SUBSTANCE, INTENT TO DISTRIBUTE c.94C § 32(a) POSSESS CLASS B SUBSTANCE, INTENT TO DISTRIBUTE c.94C § 32A(a) POSSESS CLASS B SUBSTANCE, W/INTENT DIST/MFG c.94C § 32A POSSESS CLASS C SUBSTANCE, INTENT TO DISTRIBUTE c.94C § 32B(a) POSSESS CONTROLLED SUB W/INTENT DISTRIB, SUB OFF c.94C § 32(b) POSSESS FIREARM W/O LICENSE c.269 §10(h) POSSESS FIREARM, SERIAL/ID NUM OBLIT c.269 § 11C POSSESS FIREARM, SERIAL/ID NUM OBLIT, COMM FELONY c.269 § 11B POSSESS INFERNAL MACHINE c.266 § 102A POSSESS MACHINE GUN W/O LICENSE POSSESS SHOTGUN, BARREL UND 18 “SAWED OFF” c.269 § 10C POSSESS MACHINE GUN OR SAWED OFF SHOT GUN, SUB OFFENSE c.269 § 10D POSSESS SHOTGUN, BARREL UND 18 “SAWED OFF, SUB OFF c.269 § 10D SELL AMMUNITON W/O LICENSE c.140 § 122B SELL OBSCENE LITERATURE, UNDER 18 c.272 § 28 SELL FIREARM W/O LICENSE c.140 § 128 THROW EXPLOSIVES c.266 § 102 TRAFFICKING IN COCAINE W/ IN 1000FT SCHOOL c.94C § 32J TRAFFICKING IN HEROIN W/ IN 1000FT SCHOOL c.94C § 32J TRAFFICKING IN MARIJ W/ IN 1000FT SCHOOL c.94C § 32J UNARMED ROBBERY c.265 § 19(b) UNARM ED ROBBERY, VICTIM 65+ c.265 § 19(a) UNLAWFUL POSSESSION, BOMB c.148 § 35 UNLAWFUL POSSESSION, FIREARM, COMMISSION FELONY c.265 § 18B UNLAWFULLY PLACE EXPLOSIVES c.266 § 102 UTTER FALSE PRESCRIPTION c.94C § 33 VIOLATE DOMESTIC PROTECTIVE ORDER c.208 § 34C VIOLATION OF PROTECTIVE ORDER (209A) c.209A § 7 CONSPIRACY TO COM M IT ANY OF ABOVE OFFENSES ATTEMPTS TO COMMIT ANY CRIME IN THIS CATEGORY ACCESSORY BEFORE ANY CRIME IN THIS CATEGORY TABLE C: Five Year Presumptive Disqualification M.G.L. ACCESSORY BEFORE FACT c.274 § 2 ACCESSORY AFTER FACT(VARIABLE) c.274 § 4 ASSAULT BY DANGEROUS WEAPON c.265 § 15B(b) ATTEMPT TO COMMIT CRIME (VARIABLE) c.274 §6 B&E DAY, INTENT COMM FELONY c.266 § 18 B&E NIGHT, BLDG/SHIP/M/V, INTEND COMM FELONY c.266 § 16 B&E TRUCK, INTEND COMM FELONY c.266 § 20A BURNING M/V OR PERSONAL PROPERTY c.266 § 5 Table C: continued BURNING TO DEFRAUD INSURANCE CO. c.266 § 10 CARRYING LOADED RIFLE/SHOTGUN, PUBLIC WAY c.269 § 12D DELIVER ARTICLES TO INMATE c.268 § 31 DRUG PARAPHENELIA c.94C § 32I(a) ENTER W/O BRK, BLDG/SHP/M/V, INT FEL , FEAR c.266 § 17 ENTER W/O BRK, NIGHT, DWELL, INTEND COMM FELONY c.266 § 18 ENTICE FEMALE, SEX, INTERCOURSE c.272 § 2 ESCAPE, FURLOUGH c.268 § 16 FALSE INFORMATION FOR GUN PERMIT c.140 § 129 LARCENY, BANK EMPLOYEE OR OFFICER c.266 § 52 LARCENY, CONTROLLED SUBSTANCE, FROM AUTHORIZED PERSON c.94C § 37 LARCENY, PERSON c.266 § 25 MANUFACTURE/DISTRIBUTE CLASS D SUBSTANCE c.94C § 32C M/V HOMICIDE, NEGLIGENT OPERATION c.90 § 24G(b) M/V HOMICIDE, RECKLESS OPERATION c.90 § 24G(b) OPERATE M/V UNDER INFLUENCE, SERIOUS INJURY c.90 §24(1)(a)(1) OPERATE M/V UNDER INFLUENCE, DRUGS, 3RD OFFENSE c.90 §24(1)(a)(1) OPERATE M/V UNDER INFLUENCE, LIQUOR, 3RD OFFENSE c.90 § 24 POSSESS CLASS A SUBSTANCE c.94C §34 POSSESS CLASS B SUBSTANCE c.94C §34 POSSESS CLASS C SUBSTANCE, SUB OFFENSE c.94C §34 POSSESS CLASS D SUBSTANCE, SUB OFFENSE c.94C §34 POSSESS CLASS D SUBSTANCE, INTENT TO DISTRIBUTE c.94C § 32C(a) POSSESS CLASS E SUBSTANCE, INTENT TO DISTRIBUTE c.94C § 32D POSSES CLASS D SUB W/INT TO DIST W/INT 1000FT SCHOOL c.94C §32J POSSESS BURGLARIOUS TOOLS c.266 § 49 POSSESS M/V MASTER KEY c.266 § 49 POSSESS MATTER HARMFUL MINOR c.272 § 28 RECEIVE/BUY STOLEN M/V c.266 § 28(a) UNARMED ASSAULT, INTENT TO ROB c.265 § 20 UNNATURAL ACTS c.272 § 35 VANDALIZE CHURCH/SYNAGOGUE/CEMETERY c.266 § 127A VANDALIZE SCHOOL/CHURCH/EDUCATIONAL BLDG c.266 § 98 VIOLATE STALKING LAW c.265 § 43(a) CONSPIRACY TO COMMIT ANY OF ABOVE OFFENSES ATTEMPTS TO COMMIT ANY CRIME IN THIS CATEGORY ACCESSORY BEFORE ANY CRIME IN THIS CATEGORY TABLE D: Discretionary Disqualification M.G.L. A&B c.265 § 13A A&B ON PUBLIC SERVANT c.265 § 13D A&B ON POLICE OFFICER c.265 § 13D A&B OR ASSAULT ON CORRECTIONAL OFFICER c.127 § 38B ABANDON W/O SUPPORT OF SPOUSE, OR MINOR CHILD c.273 § 1(1) ABANDON M/V c.90 § 22B ACCOSTING c.272 § 53 ADULTERATION ALCOHOLIC BEVERAGE c.138 § 16 AFFRAY c.272 § 53 ALIEN IN POSSESS OF FIREARM c.140 § 13H ANNOYING PHONE CALLS c.269 § 14A ASSAULT c.265 § 13A ATTEMPT TO INJURE DEPOSITORY OF VALUABLES c.266 § 16 B&E, INTEND TO COMM MISDEMEANOR c.266 § 16A B&E RAILROAD CAR c.266 § 19 B&E RECOGNIZANCE VIOLATION c.276 § 82A BEING PRESENT WHERE HEROIN KEPT c.94C § 35 CIVIL RIGHTS VIOLATION, NO BODILY INJURY c.265 § 37 CREDIT CARD, LARCENY OF c.266 § 37B CRUELTY TO ANIMALS c.272 § 77 DISCHARGING FIREARM, 500FT c.269 § 12E Table D: continued DISCHARGING WEAPON NEAR HIGHWAY/DWELL, HUN c.131 § 58 DISPENSE CONTROLLED SUBSTANCE, NOT REGISTERED c.94C § 25 DISTRIBUTE CONTROLLED, SUBSTAN W/O PRESCRIPTION c.94C § 25(1) ENGAGING IN SEX, PROSTITUTION, “JOHN” c.272 § 53A ENTER W/O BRK, TRUCK, INTEND COMM FELONY c.266 § 20A FAIL TO KEEP RECORDS ON CONTROLLED SUBSTANCE c.94C § 15 GAMING, IMPLEMENTS FOUND PRESENT, MANAGER c.271 § 17 GAMING, IMPLEMENTS FOUND PRESENT, OWNER c.271 § 17 HOUSE OF ILL FAME c.272 § 24 ILLEGAL POSSESS CLASS C SUBSTANCE c.94C § 34 ILLEGAL POSSESS CLASS D SUBSTANCE c.94C § 34 ILLEGAL POSSESS CLASS E SUBSTANCE c.94C § 34 INDECENT EXPOSURE c.272 § 53 LARCENY BY CHECK c.266 § 37 LARCENY MORE c.266 §30 LARCENY IN BLDG, SHIP, VESSEL, OR RR CAR c.266 § 20 LARCENY IN TRUCK/TRAILER c.266 § 20B LARCENY, M/V OR TRAILER c.266 § 28 LEAVE COMM W/O SUPPORT MINOR CHILD OUT OF WDLOCK c.273 § 15 LEAVE COMM W/O SUPPORT OF SPOUSE & MINOR CHILD c.273 § 1 LEAVE SCENE AFTER PERSONAL INJURY, M/V c.90 § 24(2)(a1/2)(1) LEWD & LASCIVIOUS SPEECH & BEHAVIOR c.272 § 53 MALICIOUS DESTRUC, PERS/REAL PROP, OVER $250 c.266 § 127 MANUFACTURE/DISTRIBUTE CLASS E SUBSTANCE c.94C § 32D(a) NON-SUPPORT OF MINOR CHILD OUT OF WEDLOCK c.273 § 15 NON-SUPPORT OF MINOR CHILD(REN) c.273 §1 OBSCENE TELEPHONE CALLS c.269 § 14A OBSTRUCT JUSTICE c.268 § 34 OPEN & GROSS LEWDNESS c.272 § 16 OPERATE M/V AFTER LICENSE REVOKED FOR DRUNK DRIVING c.90 § 23 OPERATE M/V UNDER INFLUENCE, DRUGS c.90 § 24(1)(a)(1) OPERATE M/V UNDER INFLUENCE, LIQUOR c.90 § 24 POSSESS ALTERED FID CARD c.140 § 1311 POSSESS COUNTERFEIT SUBS W/INTENT DISTRIBUTE c.94C § 32G POSSESS DANGEROUS WEAPON UNLAWFULLY c.269 § 10(b) POSSESS HYPODERMIC SYRINGE OR NEEDLE c.94C § 27 POSSESS OBSCENE “PORNOGRAPHIC” MATERIAL c.272 § 29 PROCURE LIQUOR FOR MINOR c.138 § 34 PROSTITUTION c.272 § 53A RECEIVE STOLEN PROPERTY, OVER $250 c.266 § 60 RIOT c.269 § 1 SELL/DELIVER ALCOHOLIC BEVERAGES PERSON UNDER 21 c.138 § 34 SOLICITING PROSTITUTE c.272 § 8 SHOPLIFTING, 3RD OR SUB OFFENSE c.266 § 30A SODOMY c.272 § 34 TAKING M/V W/O AUTHORITY, STEAL PARTS c.266 § 28 TELECOMMUNICATIONS FRAUD c.166 § 42A UNAUTHORIZED USE, CREDIT CARD, OVER $250 c.266 § 37C UNLAWFUL POSSESSION, SHOTGUN c.140 § 129C UNLAWFULLY OBTAIN CONTROLLED SUBSTANCE c.94C § 33 USE M/V, COMMISSION OF FELONY c.90 § 24(2)(a) UTTER FORGED INSTRUMENT c.267 § 5 VIOLATE SUPPORT ORDER c.273 §1 VIOLATE SUPPORT ORDER, MINOR CHILD OUT OF WDLOCK c.273 § 15 WILLFULLY & MALICIOUSLY BURN M/V c.266 § 127 WILLFULLY & MALICIOUSLY KILL BEAST c.266 §127 WANTON DESTRUCTION, PERS/REAL PROPERTY c.272 § 73 Table D: continued CONSPIRACY TO COMMIT ANY OF ABOVE OFFENSES ATTEMPTS TO COMMIT ANY CRIME IN THIS CATEGORY ACCESSORY BEFORE ANY CRIME IN THIS CATEGORY", [], (.fact "TABLE A: Lifetime Presumptive Disqualification M.G.L. A&B, DANGEROUS WEAPON, VICT 65+ c.265 § 15A(a) A&B CHILD W/ INJURY c.265 §13J A&B ON RETARDED PERSON c.265 §13F ADMINISTERING DRUGS/SEX c.272 § 3 ARMED ASSAULT W/INTENT TO MURDER OR ROB c.265 § 18(b) ARMED ASSAULT W/INTENT TO MURDER OR ROB, VICT 65 c.265 § 18(a) ARMED ASSAULT, DWELLING, W/FELONY INTENT c.265 § 18A Table A: continued ARMED CARJACKING c.265 §21A ARMED ROBBERY c.265 § 17 ASSAULT W/INTENT TO MURDER OR MAIM c.265 § 15 ASSAULT W/INTENT TO RAPE c.265 § 24 ASSAULT W/INTENT TO RAPE CHILD c.265 § 24B ATTEMPT ESCAPE OR ESCAPE BY PRISONER OR SEX/DANG c.268 § 16 ATTEMPT TO MURDER c.265 § 16 BURNING DWELLING HOUSE c.266 § 1 DISTRIBUTE CONTROLLED SUBSTAN, MINOR c.94C § 32F EXHIBIT POSING CHILD c.272 § 29A EXTORTION c.265 § 25 HOME INVASION c.265 §18C INCEST c.272 § 17 INDECENT A&B, CHILD 14 OR OVER c.265 § 13H INDECENT A&B, CHILD UNDER 14 c.265 §13B INDECENT A&B, RETARDED PERSON c.265 § 13F INDUCE MINOR TO PROSTITUTION c.272 §4A INTIMIDATION OF WITNESS c.268 § 13B KIDNAPPING c.265 § 26 MALICIOUS EXPLOSION c.266 §101 MANSLAUGHTER, NEGLIGENCE (MINOR/CHILD) c.265 § 13 MANSLAUGHTER c.265 § 13 MAYHEM c.265 §14 MURDER c.265 § 1 PERJURY c.268 § 1 RAPE c.265 §22(b) RAPE AGGRAVATED c.265 § 22(a) RAPE, STATUTORY c.265 § 23 TRAFFICKING IN COCAINE c.94C § 32E(b)(4) TRAFFICKING IN HEROIN c.94C § 32E(c)(4) TRAFFICKING IN MARIJUANA c.94C § 32E(a)(4) UNNATURAL ACTS W/CHILD UNDER 16 c.272 § 35A CONSPIRACY TO COM M IT ANY OF ABOVE OFFENSES ACCESSORY BEFORE ANY CRIME IN THIS CATEGORY ATTEMPTS TO COMMIT ANY CRIME IN THIS CATEGORY TABLE B: Ten Year Presumptive Disqualification M.G.L. A& B DANGEROUS WEAPON c.265 § 15A A&B INTIM IDATION, RACE/COLOR/RELIGION c.265 § 39(a) AID ESCAPE FROM CUSTODY c.268 § 17 ASSAULT BY DANGEROUS WEAPON, VICTIM 65 AND OLDER c.265 §15B(a) ATTEMPT TO BURN DWELLING HOUSE c.266 § 5A ATTEMPTED EXTORTION c.265 §25 BOMB SCARE c.269 § 14 B&E DAY, INTEND COMM FELONY, FEAR c.266 § 17 BRIBERY OF A POLICE OFFICER c.268 § 2 BURGLARY, ARMED c.266 §14 BURGLARY, UNARMED c.266 § 15 BURNING BUILDING c.266 § 2 CARRYING DANGEROUS WEAPON, COMMITTING FELONY c.269 § 10(b) CARRYING DANGEROUS WEAPON, SUB OFFENSE c.269 § 10(d) CIVIL RIGHTS VIOLATION, BODILY INJURY c.265 § 37 COMPOUNDING FELONY c.268 § 36 CONTRIBUTE DELINQUENCY CHILD c.119 § 63 DELIVER DRUGS TO PRISONER c.268 § 28 DERIVING SUPPORT FROM PROSTITUTE c.272 § 7 DISTRIBUTING OBSCENE PICTURES c.272 § 28 ESCAPE BY PRISONER c.268 §16 FORGERY, ALTER PRESCRIPTION c.94C § 33(b) FUGITIVE FROM JUSTICE c.276 § 20A Table B: continued INDUCE PROSTITUTION c.272 § 6 INDUCE SEX, MINOR c.272 § 4 INVOLUNTARY MANSLAUGHTER c.265 §13 KIDNAPPING MINOR BY RELATIVE c.265 § 26A KIDNAPPING MINOR BY RELATIVE, ENDANGER SAFETY c.265 § 26A LARCENY FIREARM c.266 § 30 LARCENY, PERSON 65+ c.266 § 25 MANUFACTURE/DISTRIBUTE CLASS A SUBSTANCE c.94C § 32 MANUFACTURE/DISTRIBUTE CLASS B SUBSTANCE c.94C § 32A MANUFACTURE/DISTRIBUTE CLASS C SUBSTANCE c.94C § 32B MANUFACTURE/DISTRIBUTE/DISPENSE CLASS B SUBSTANCE c.94C § 32A MFG/DIST/DISPENSE CL A W/IN 1000FT SCHOOL c.94C § 32J MFG/DIST/DISPENSE CL B W/IN 1000FT SCHOOL c.94C § 32J M /V HOM ICIDE, UNDER INFLUENCE DRUGS, NEGLIGENT OR RECKLESS c.90 § 24G(a) M/V HOMICIDE, UNDER INFLUENCE LIQUOR c.90 § 24G(b) M /V HOM ICIDE, UNDER INFLUENCE LIQUOR, NEGLIGENT OR RECKLESS c. 90 §24G(b) POSSESS CL A SUB W/INT TO DIST W/INT 1000FT SCHOOL c.94C § 32J POSSESS CL B SUB W/INT TO DIST W/INT 1000FT SCHOOL c.94C § 32J POSSESS CL B SUB W/INT TO DIST/MFG/CULT W/INT 1000FT SCHOOL c.94C § 32J POSSESS CLASS A SUBSTANCE, INTENT TO DISTRIBUTE c.94C § 32(a) POSSESS CLASS B SUBSTANCE, INTENT TO DISTRIBUTE c.94C § 32A(a) POSSESS CLASS B SUBSTANCE, W/INTENT DIST/MFG c.94C § 32A POSSESS CLASS C SUBSTANCE, INTENT TO DISTRIBUTE c.94C § 32B(a) POSSESS CONTROLLED SUB W/INTENT DISTRIB, SUB OFF c.94C § 32(b) POSSESS FIREARM W/O LICENSE c.269 §10(h) POSSESS FIREARM, SERIAL/ID NUM OBLIT c.269 § 11C POSSESS FIREARM, SERIAL/ID NUM OBLIT, COMM FELONY c.269 § 11B POSSESS INFERNAL MACHINE c.266 § 102A POSSESS MACHINE GUN W/O LICENSE POSSESS SHOTGUN, BARREL UND 18 “SAWED OFF” c.269 § 10C POSSESS MACHINE GUN OR SAWED OFF SHOT GUN, SUB OFFENSE c.269 § 10D POSSESS SHOTGUN, BARREL UND 18 “SAWED OFF, SUB OFF c.269 § 10D SELL AMMUNITON W/O LICENSE c.140 § 122B SELL OBSCENE LITERATURE, UNDER 18 c.272 § 28 SELL FIREARM W/O LICENSE c.140 § 128 THROW EXPLOSIVES c.266 § 102 TRAFFICKING IN COCAINE W/ IN 1000FT SCHOOL c.94C § 32J TRAFFICKING IN HEROIN W/ IN 1000FT SCHOOL c.94C § 32J TRAFFICKING IN MARIJ W/ IN 1000FT SCHOOL c.94C § 32J UNARMED ROBBERY c.265 § 19(b) UNARM ED ROBBERY, VICTIM 65+ c.265 § 19(a) UNLAWFUL POSSESSION, BOMB c.148 § 35 UNLAWFUL POSSESSION, FIREARM, COMMISSION FELONY c.265 § 18B UNLAWFULLY PLACE EXPLOSIVES c.266 § 102 UTTER FALSE PRESCRIPTION c.94C § 33 VIOLATE DOMESTIC PROTECTIVE ORDER c.208 § 34C VIOLATION OF PROTECTIVE ORDER (209A) c.209A § 7 CONSPIRACY TO COM M IT ANY OF ABOVE OFFENSES ATTEMPTS TO COMMIT ANY CRIME IN THIS CATEGORY ACCESSORY BEFORE ANY CRIME IN THIS CATEGORY TABLE C: Five Year Presumptive Disqualification M.G.L. ACCESSORY BEFORE FACT c.274 § 2 ACCESSORY AFTER FACT(VARIABLE) c.274 § 4 ASSAULT BY DANGEROUS WEAPON c.265 § 15B(b) ATTEMPT TO COMMIT CRIME (VARIABLE) c.274 §6 B&E DAY, INTENT COMM FELONY c.266 § 18 B&E NIGHT, BLDG/SHIP/M/V, INTEND COMM FELONY c.266 § 16 B&E TRUCK, INTEND COMM FELONY c.266 § 20A BURNING M/V OR PERSONAL PROPERTY c.266 § 5 Table C: continued BURNING TO DEFRAUD INSURANCE CO. c.266 § 10 CARRYING LOADED RIFLE/SHOTGUN, PUBLIC WAY c.269 § 12D DELIVER ARTICLES TO INMATE c.268 § 31 DRUG PARAPHENELIA c.94C § 32I(a) ENTER W/O BRK, BLDG/SHP/M/V, INT FEL , FEAR c.266 § 17 ENTER W/O BRK, NIGHT, DWELL, INTEND COMM FELONY c.266 § 18 ENTICE FEMALE, SEX, INTERCOURSE c.272 § 2 ESCAPE, FURLOUGH c.268 § 16 FALSE INFORMATION FOR GUN PERMIT c.140 § 129 LARCENY, BANK EMPLOYEE OR OFFICER c.266 § 52 LARCENY, CONTROLLED SUBSTANCE, FROM AUTHORIZED PERSON c.94C § 37 LARCENY, PERSON c.266 § 25 MANUFACTURE/DISTRIBUTE CLASS D SUBSTANCE c.94C § 32C M/V HOMICIDE, NEGLIGENT OPERATION c.90 § 24G(b) M/V HOMICIDE, RECKLESS OPERATION c.90 § 24G(b) OPERATE M/V UNDER INFLUENCE, SERIOUS INJURY c.90 §24(1)(a)(1) OPERATE M/V UNDER INFLUENCE, DRUGS, 3RD OFFENSE c.90 §24(1)(a)(1) OPERATE M/V UNDER INFLUENCE, LIQUOR, 3RD OFFENSE c.90 § 24 POSSESS CLASS A SUBSTANCE c.94C §34 POSSESS CLASS B SUBSTANCE c.94C §34 POSSESS CLASS C SUBSTANCE, SUB OFFENSE c.94C §34 POSSESS CLASS D SUBSTANCE, SUB OFFENSE c.94C §34 POSSESS CLASS D SUBSTANCE, INTENT TO DISTRIBUTE c.94C § 32C(a) POSSESS CLASS E SUBSTANCE, INTENT TO DISTRIBUTE c.94C § 32D POSSES CLASS D SUB W/INT TO DIST W/INT 1000FT SCHOOL c.94C §32J POSSESS BURGLARIOUS TOOLS c.266 § 49 POSSESS M/V MASTER KEY c.266 § 49 POSSESS MATTER HARMFUL MINOR c.272 § 28 RECEIVE/BUY STOLEN M/V c.266 § 28(a) UNARMED ASSAULT, INTENT TO ROB c.265 § 20 UNNATURAL ACTS c.272 § 35 VANDALIZE CHURCH/SYNAGOGUE/CEMETERY c.266 § 127A VANDALIZE SCHOOL/CHURCH/EDUCATIONAL BLDG c.266 § 98 VIOLATE STALKING LAW c.265 § 43(a) CONSPIRACY TO COMMIT ANY OF ABOVE OFFENSES ATTEMPTS TO COMMIT ANY CRIME IN THIS CATEGORY ACCESSORY BEFORE ANY CRIME IN THIS CATEGORY TABLE D: Discretionary Disqualification M.G.L. A&B c.265 § 13A A&B ON PUBLIC SERVANT c.265 § 13D A&B ON POLICE OFFICER c.265 § 13D A&B OR ASSAULT ON CORRECTIONAL OFFICER c.127 § 38B ABANDON W/O SUPPORT OF SPOUSE, OR MINOR CHILD c.273 § 1(1) ABANDON M/V c.90 § 22B ACCOSTING c.272 § 53 ADULTERATION ALCOHOLIC BEVERAGE c.138 § 16 AFFRAY c.272 § 53 ALIEN IN POSSESS OF FIREARM c.140 § 13H ANNOYING PHONE CALLS c.269 § 14A ASSAULT c.265 § 13A ATTEMPT TO INJURE DEPOSITORY OF VALUABLES c.266 § 16 B&E, INTEND TO COMM MISDEMEANOR c.266 § 16A B&E RAILROAD CAR c.266 § 19 B&E RECOGNIZANCE VIOLATION c.276 § 82A BEING PRESENT WHERE HEROIN KEPT c.94C § 35 CIVIL RIGHTS VIOLATION, NO BODILY INJURY c.265 § 37 CREDIT CARD, LARCENY OF c.266 § 37B CRUELTY TO ANIMALS c.272 § 77 DISCHARGING FIREARM, 500FT c.269 § 12E Table D: continued DISCHARGING WEAPON NEAR HIGHWAY/DWELL, HUN c.131 § 58 DISPENSE CONTROLLED SUBSTANCE, NOT REGISTERED c.94C § 25 DISTRIBUTE CONTROLLED, SUBSTAN W/O PRESCRIPTION c.94C § 25(1) ENGAGING IN SEX, PROSTITUTION, “JOHN” c.272 § 53A ENTER W/O BRK, TRUCK, INTEND COMM FELONY c.266 § 20A FAIL TO KEEP RECORDS ON CONTROLLED SUBSTANCE c.94C § 15 GAMING, IMPLEMENTS FOUND PRESENT, MANAGER c.271 § 17 GAMING, IMPLEMENTS FOUND PRESENT, OWNER c.271 § 17 HOUSE OF ILL FAME c.272 § 24 ILLEGAL POSSESS CLASS C SUBSTANCE c.94C § 34 ILLEGAL POSSESS CLASS D SUBSTANCE c.94C § 34 ILLEGAL POSSESS CLASS E SUBSTANCE c.94C § 34 INDECENT EXPOSURE c.272 § 53 LARCENY BY CHECK c.266 § 37 LARCENY MORE c.266 §30 LARCENY IN BLDG, SHIP, VESSEL, OR RR CAR c.266 § 20 LARCENY IN TRUCK/TRAILER c.266 § 20B LARCENY, M/V OR TRAILER c.266 § 28 LEAVE COMM W/O SUPPORT MINOR CHILD OUT OF WDLOCK c.273 § 15 LEAVE COMM W/O SUPPORT OF SPOUSE & MINOR CHILD c.273 § 1 LEAVE SCENE AFTER PERSONAL INJURY, M/V c.90 § 24(2)(a1/2)(1) LEWD & LASCIVIOUS SPEECH & BEHAVIOR c.272 § 53 MALICIOUS DESTRUC, PERS/REAL PROP, OVER $250 c.266 § 127 MANUFACTURE/DISTRIBUTE CLASS E SUBSTANCE c.94C § 32D(a) NON-SUPPORT OF MINOR CHILD OUT OF WEDLOCK c.273 § 15 NON-SUPPORT OF MINOR CHILD(REN) c.273 §1 OBSCENE TELEPHONE CALLS c.269 § 14A OBSTRUCT JUSTICE c.268 § 34 OPEN & GROSS LEWDNESS c.272 § 16 OPERATE M/V AFTER LICENSE REVOKED FOR DRUNK DRIVING c.90 § 23 OPERATE M/V UNDER INFLUENCE, DRUGS c.90 § 24(1)(a)(1) OPERATE M/V UNDER INFLUENCE, LIQUOR c.90 § 24 POSSESS ALTERED FID CARD c.140 § 1311 POSSESS COUNTERFEIT SUBS W/INTENT DISTRIBUTE c.94C § 32G POSSESS DANGEROUS WEAPON UNLAWFULLY c.269 § 10(b) POSSESS HYPODERMIC SYRINGE OR NEEDLE c.94C § 27 POSSESS OBSCENE “PORNOGRAPHIC” MATERIAL c.272 § 29 PROCURE LIQUOR FOR MINOR c.138 § 34 PROSTITUTION c.272 § 53A RECEIVE STOLEN PROPERTY, OVER $250 c.266 § 60 RIOT c.269 § 1 SELL/DELIVER ALCOHOLIC BEVERAGES PERSON UNDER 21 c.138 § 34 SOLICITING PROSTITUTE c.272 § 8 SHOPLIFTING, 3RD OR SUB OFFENSE c.266 § 30A SODOMY c.272 § 34 TAKING M/V W/O AUTHORITY, STEAL PARTS c.266 § 28 TELECOMMUNICATIONS FRAUD c.166 § 42A UNAUTHORIZED USE, CREDIT CARD, OVER $250 c.266 § 37C UNLAWFUL POSSESSION, SHOTGUN c.140 § 129C UNLAWFULLY OBTAIN CONTROLLED SUBSTANCE c.94C § 33 USE M/V, COMMISSION OF FELONY c.90 § 24(2)(a) UTTER FORGED INSTRUMENT c.267 § 5 VIOLATE SUPPORT ORDER c.273 §1 VIOLATE SUPPORT ORDER, MINOR CHILD OUT OF WDLOCK c.273 § 15 WILLFULLY & MALICIOUSLY BURN M/V c.266 § 127 WILLFULLY & MALICIOUSLY KILL BEAST c.266 §127 WANTON DESTRUCTION, PERS/REAL PROPERTY c.272 § 73 Table D: continued CONSPIRACY TO COMMIT ANY OF ABOVE OFFENSES ATTEMPTS TO COMMIT ANY CRIME IN THIS CATEGORY ACCESSORY BEFORE ANY CRIME IN THIS CATEGORY"), .nonoperative, 88014⟩,
  -- REGULATORY AUTHORITY 122 CMR 1.00: M.G.L. c. 115A.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 122 CMR 1.00: M.G.L. c. 115A.", [], (.fact "REGULATORY AUTHORITY 122 CMR 1.00: M.G.L. c. 115A."), .nonoperative, 88015⟩
]
def art6513 : Article := ⟨6513,"122 CMR 1.18",art6513p0⟩

-- 123 CMR 2.01 https://www.mass.gov/regulations/123-CMR-200-investigations-inspections-audits-and-reviews
def art6514p0 : Array Rule := #[
  -- (1) The Office of the Veteran Advocate (OVA) was created by St. 2022, c. 144 codified in part as M.G.L. c. 115B.
  ⟨.statement, "", .yes, .no, "(1) The Office of the Veteran Advocate (OVA) was created by St. 2022, c. 144 codified in part as M.G.L. c. 115B.", [], (.fact "(1) The Office of the Veteran Advocate (OVA) was created by St. 2022, c. 144 codified in part as M.G.L. c. 115B."), .nonoperative, 88016⟩,
  -- OVA safeguards the wellbeing, dignified treatment, rights, and benefits of veterans in the care of, or receiving services from the Commonwealth;
  ⟨.statement, "", .yes, .no, "OVA safeguards the wellbeing, dignified treatment, rights, and benefits of veterans in the care of, or receiving services from the Commonwealth;", [], (.fact "OVA safeguards the wellbeing, dignified treatment, rights, and benefits of veterans in the care of, or receiving services from the Commonwealth;"), .nonoperative, 88017⟩,
  -- ensuring these veterans and their families receive compassionate, timely, and effective services.
  ⟨.statement, "", .yes, .no, "ensuring these veterans and their families receive compassionate, timely, and effective services.", [], (.fact "ensuring these veterans and their families receive compassionate, timely, and effective services."), .nonoperative, 88018⟩,
  -- OVA collaborates to facilitate access to federal and state benefits and conducts thorough investigations to enhance care and services provided to veterans.
  ⟨.statement, "", .yes, .no, "OVA collaborates to facilitate access to federal and state benefits and conducts thorough investigations to enhance care and services provided to veterans.", [], (.fact "OVA collaborates to facilitate access to federal and state benefits and conducts thorough investigations to enhance care and services provided to veterans."), .nonoperative, 88019⟩,
  -- (2) The Office of the Veteran Advocate is authorized to receive complaints and information;
  ⟨.permission, "The Office of the Veteran Advocate", .yes, .no, "receive complaints and information", [], (.fact "receive complaints and information"), .review, 88020⟩,
  -- initiate audits and investigations;
  ⟨.statement, "", .yes, .no, "initiate audits and investigations;", [], (.fact "initiate audits and investigations;"), .nonoperative, 88021⟩,
  -- conduct inspections; review legislation and regulations and make recommendations thereon;
  ⟨.statement, "", .yes, .no, "conduct inspections; review legislation and regulations and make recommendations thereon;", [], (.fact "conduct inspections; review legislation and regulations and make recommendations thereon;"), .nonoperative, 88022⟩,
  -- recommend policies or practices which will assist in its mission;
  ⟨.procedure, "recommend policies or practices", (.fact "which"), .no, "assist in its mission", [], (.fact "assist in its mission"), .review, 88023⟩,
  -- and, when warranted, report or refer its audit or investigative findings to appropriate investigative, prosecutorial, or otherwise interested public agencies.
  ⟨.statement, "", .yes, .no, "and, when warranted, report or refer its audit or investigative findings to appropriate investigative, prosecutorial, or otherwise interested public agencies.", [], (.fact "and, when warranted, report or refer its audit or investigative findings to appropriate investigative, prosecutorial, or otherwise interested public agencies."), .nonoperative, 88024⟩,
  -- 123 CMR 2.00 is promulgated pursuant to M.G.L. c. 115B.
  ⟨.statement, "", .yes, .no, "123 CMR 2.00 is promulgated pursuant to M.G.L. c. 115B.", [], (.fact "123 CMR 2.00 is promulgated pursuant to M.G.L. c. 115B."), .nonoperative, 88025⟩,
  -- They have been adopted to guide OVA in the fair and effective discharge of its statutory function, to inform interested persons of the policies and practices employed by OVA, and to protect the rights of witnesses, complainants, informants, or other individuals or public bodies affected by OVA's proceedings.
  ⟨.statement, "", .yes, .no, "They have been adopted to guide OVA in the fair and effective discharge of its statutory function, to inform interested persons of the policies and practices employed by OVA, and to protect the rights of witnesses, complainants, informants, or other individuals or public bodies affected by OVA's proceedings.", [], (.fact "They have been adopted to guide OVA in the fair and effective discharge of its statutory function, to inform interested persons of the policies and practices employed by OVA, and to protect the rights of witnesses, complainants, informants, or other individuals or public bodies affected by OVA's proceedings."), .nonoperative, 88026⟩
]
def art6514 : Article := ⟨6514,"123 CMR 2.01",art6514p0⟩

-- 123 CMR 2.02 https://www.mass.gov/regulations/123-CMR-200-investigations-inspections-audits-and-reviews
def art6515p0 : Array Rule := #[
  -- 123 CMR 2.00 governs the conduct of the activities of OVA.
  ⟨.scope, "123 CMR 2.00", .yes, .no, "the conduct of the activities of OVA", [], (.fact "the conduct of the activities of OVA"), .review, 88027⟩,
  -- An activity or procedure not expressly covered by 123 CMR 2.00 is permissible if within the jurisdiction of OVA and permitted by law.
  ⟨.statement, "", .yes, .no, "An activity or procedure not expressly covered by 123 CMR 2.00 is permissible if within the jurisdiction of OVA and permitted by law.", [], (.fact "An activity or procedure not expressly covered by 123 CMR 2.00 is permissible if within the jurisdiction of OVA and permitted by law."), .nonoperative, 88028⟩
]
def art6515 : Article := ⟨6515,"123 CMR 2.02",art6515p0⟩

-- 123 CMR 2.03 https://www.mass.gov/regulations/123-CMR-200-investigations-inspections-audits-and-reviews
def art6516p0 : Array Rule := #[
  -- Complainant. Any person who files a complaint pursuant to 123 CMR 2.00.
  ⟨.definition, "Complainant", .yes, .no, "Any person who files a complaint pursuant to 123 CMR 2.00", [], (.fact "Any person who files a complaint pursuant to 123 CMR 2.00"), .review, 88029⟩,
  -- Complaint. A report of an incident or condition filed pursuant to 123 CMR 2.00, regardless of whether the incident or condition is also required to be reported to any other entity pursuant to law or policy.
  ⟨.definition, "Complaint", .yes, .no, "A report of an incident or condition filed pursuant to 123 CMR 2.00, regardless of whether the incident or condition is also required to be reported to any other entity pursuant to law or policy", [], (.fact "A report of an incident or condition filed pursuant to 123 CMR 2.00, regardless of whether the incident or condition is also required to be reported to any other entity pursuant to law or policy"), .review, 88030⟩,
  -- Conditions. Refers to any medical, psychiatric, or other health-related states or circumstances that pose a significant risk of death to an individual.
  ⟨.statement, "", .yes, .no, "Conditions. Refers to any medical, psychiatric, or other health-related states or circumstances that pose a significant risk of death to an individual.", [], (.fact "Conditions. Refers to any medical, psychiatric, or other health-related states or circumstances that pose a significant risk of death to an individual."), .nonoperative, 88031⟩,
  -- These conditions are critical and severe enough that, without immediate and effective intervention, they could lead to death.
  ⟨.statement, "", .yes, .no, "These conditions are critical and severe enough that, without immediate and effective intervention, they could lead to death.", [], (.fact "These conditions are critical and severe enough that, without immediate and effective intervention, they could lead to death."), .nonoperative, 88032⟩,
  -- However, in cases of near fatality, these conditions ultimately do not result in death due to timely and life-saving measures.
  ⟨.statement, "", .yes, .no, "However, in cases of near fatality, these conditions ultimately do not result in death due to timely and life-saving measures.", [], (.fact "However, in cases of near fatality, these conditions ultimately do not result in death due to timely and life-saving measures."), .nonoperative, 88033⟩,
  -- Critical Incident. An incident where a person suffers a fatality, near fatality, serious bodily injury, emotional injury, or there is an imminent risk of harm.
  ⟨.definition, "Critical Incident", (.fact "where a person suffers a fatality, near fatality, serious bodily injury, emotional injury, or there is an imminent risk of harm"), .no, "An incident", [], (.fact "An incident"), .review, 88034⟩,
  -- (Mass. Register #1531, 9/27/2024) Dangerous.
  ⟨.statement, "", .yes, .no, "(Mass. Register #1531, 9/27/2024) Dangerous.", [], (.fact "(Mass. Register #1531, 9/27/2024) Dangerous."), .nonoperative, 88035⟩,
  -- Posing a danger or the potential danger to the health or safety of a client.
  ⟨.statement, "", .yes, .no, "Posing a danger or the potential danger to the health or safety of a client.", [], (.fact "Posing a danger or the potential danger to the health or safety of a client."), .nonoperative, 88036⟩,
  -- Day. Monday through Friday excluding any legal holiday observed by the state.
  ⟨.statement, "", .yes, .no, "Day. Monday through Friday excluding any legal holiday observed by the state.", [], (.fact "Day. Monday through Friday excluding any legal holiday observed by the state."), .nonoperative, 88037⟩,
  -- Emotional Injury. An injury to the mental or psychological capacity or emotional stability as evidenced by a substantial and observable impairment in a person's ability to function within a normal range of performance and behavior as testified to by a qualified mental health professional.
  ⟨.definition, "Emotional Injury", .yes, .no, "An injury to the mental or psychological capacity or emotional stability as evidenced by a substantial and observable impairment in a person's ability to function within a normal range of performance and behavior as testified to by a qualified mental health professional", [], (.fact "An injury to the mental or psychological capacity or emotional stability as evidenced by a substantial and observable impairment in a person's ability to function within a normal range of performance and behavior as testified to by a qualified mental health professional"), .review, 88038⟩,
  -- Evidence. Anything material or real, and information relevant to an investigation and used for proving or disproving violations of law or establishing the facts, truths, or falsity of assertions surrounding such violations.
  ⟨.statement, "", .yes, .no, "Evidence. Anything material or real, and information relevant to an investigation and used for proving or disproving violations of law or establishing the facts, truths, or falsity of assertions surrounding such violations.", [], (.fact "Evidence. Anything material or real, and information relevant to an investigation and used for proving or disproving violations of law or establishing the facts, truths, or falsity of assertions surrounding such violations."), .nonoperative, 88039⟩,
  -- Evidentiary material can be testimonial, documentary, demonstrative, electronic, or physical in nature.
  ⟨.statement, "", .yes, .no, "Evidentiary material can be testimonial, documentary, demonstrative, electronic, or physical in nature.", [], (.fact "Evidentiary material can be testimonial, documentary, demonstrative, electronic, or physical in nature."), .nonoperative, 88040⟩,
  -- Fatality. A death resulting from an incident or medical condition.
  ⟨.definition, "Fatality", .yes, .no, "A death resulting from an incident or medical condition", [], (.fact "A death resulting from an incident or medical condition"), .review, 88041⟩,
  -- Failure in Duty to Care. Any act or omission by an executive agency, its constituent agencies, or employees thereof, that deviates from accepted norms of practice in the agency's professional community and causes a physical or emotional injury to a veteran or their eligible dependents or imminent risk of such injury.
  ⟨.definition, "Failure in Duty to Care", .yes, .no, "Any act or omission by an executive agency, its constituent agencies, or employees thereof, that deviates from accepted norms of practice in the agency's professional community and causes a physical or emotional injury to a veteran or their eligible dependents or imminent risk of such injury", [], (.fact "Any act or omission by an executive agency, its constituent agencies, or employees thereof, that deviates from accepted norms of practice in the agency's professional community and causes a physical or emotional injury to a veteran or their eligible dependents or imminent risk of such injury"), .review, 88042⟩,
  -- Failure in Duty to Care includes the failure to provide humane and dignified treatment, timely, safe, and effective services, and the necessary coordination with local, state, and federal agencies to ensure veterans receive all available benefits and proper care.
  ⟨.inclusion, "Failure in Duty to Care", .yes, .no, "the failure to provide humane and dignified treatment, timely, safe, and effective services, and the necessary coordination with local, state, and federal agencies to ensure veterans receive all available benefits and proper care", [], (.fact "the failure to provide humane and dignified treatment, timely, safe, and effective services, and the necessary coordination with local, state, and federal agencies to ensure veterans receive all available benefits and proper care"), .review, 88043⟩,
  -- Illegal. A violation of state or federal statute, regulation, case law or other law.
  ⟨.definition, "Illegal", .yes, .no, "A violation of state or federal statute, regulation, case law or other law", [], (.fact "A violation of state or federal statute, regulation, case law or other law"), .review, 88044⟩,
  -- Imminent Risk. The immediate and significant likelihood that an event will occur.
  ⟨.definition, "Imminent Risk", .yes, .no, "The immediate and significant likelihood that an event will occur", [], (.fact "The immediate and significant likelihood that an event will occur"), .review, 88045⟩,
  -- Imminent Risk is used to indicate that there is a pressing and urgent danger that requires prompt action to prevent the anticipated harm or injury.
  ⟨.statement, "", .yes, .no, "Imminent Risk is used to indicate that there is a pressing and urgent danger that requires prompt action to prevent the anticipated harm or injury.", [], (.fact "Imminent Risk is used to indicate that there is a pressing and urgent danger that requires prompt action to prevent the anticipated harm or injury."), .nonoperative, 88046⟩,
  -- In the Care of the Commonwealth. Any situation where someone or something is under the responsibility or guardianship of the government or state.
  ⟨.definition, "In the Care of the Commonwealth", (.fact "where someone or something is under the responsibility or guardianship of the government or state"), .no, "Any situation", [], (.fact "Any situation"), .review, 88047⟩,
  -- Therefore, when someone is In the Care of the Commonwealth, it means that they or their affairs are being managed, overseen, or provided for by the government.
  ⟨.definition, "Therefore, it", (.fact "when someone is In the Care of the Commonwealth"), .no, "that they or their affairs are being managed, overseen, or provided for by the government", [], (.fact "that they or their affairs are being managed, overseen, or provided for by the government"), .review, 88048⟩,
  -- Incident. An event or occurrence that directly contributes to or causes a death.
  ⟨.definition, "Incident", .yes, .no, "An event or occurrence that directly contributes to or causes a death", [], (.fact "An event or occurrence that directly contributes to or causes a death"), .review, 88049⟩,
  -- Incident can include accidents, acts of violence, neglect, abuse, or any other external factors that result in fatal harm to the veteran.
  ⟨.inclusion, "Incident can", .yes, .no, "accidents, acts of violence, neglect, abuse, or any other external factors that result in fatal harm to the veteran", [], (.fact "accidents, acts of violence, neglect, abuse, or any other external factors that result in fatal harm to the veteran"), .review, 88050⟩,
  -- An incident typically implies that the death was due to an unforeseen or preventable event rather than natural causes.
  ⟨.statement, "", .yes, .no, "An incident typically implies that the death was due to an unforeseen or preventable event rather than natural causes.", [], (.fact "An incident typically implies that the death was due to an unforeseen or preventable event rather than natural causes."), .nonoperative, 88051⟩,
  -- Inhumane. Demeaning a client or inconsistent with the proper regard for human dignity.
  ⟨.statement, "", .yes, .no, "Inhumane. Demeaning a client or inconsistent with the proper regard for human dignity.", [], (.fact "Inhumane. Demeaning a client or inconsistent with the proper regard for human dignity."), .nonoperative, 88052⟩
]
def art6516p1 : Array Rule := #[
  -- Inspection. Refers to a systematic and formal evaluation or examination of facilities, processes, and operations to ensure compliance with established standards, regulations, and best practices.
  ⟨.statement, "", .yes, .no, "Inspection. Refers to a systematic and formal evaluation or examination of facilities, processes, and operations to ensure compliance with established standards, regulations, and best practices.", [], (.fact "Inspection. Refers to a systematic and formal evaluation or examination of facilities, processes, and operations to ensure compliance with established standards, regulations, and best practices."), .nonoperative, 88053⟩,
  -- The purpose of an inspection is to identify deficiencies, verify adherence to protocols, assess the quality of services provided, and ensure the safety and well-being of individuals within the inspected environment.
  ⟨.purpose, "The", .yes, .no, "an inspection is to identify deficiencies, verify adherence to protocols, assess the quality of services provided, and ensure the safety and well-being of individuals within the inspected environment", [], (.fact "an inspection is to identify deficiencies, verify adherence to protocols, assess the quality of services provided, and ensure the safety and well-being of individuals within the inspected environment"), .review, 88054⟩,
  -- Interrogation. A systematic process of questioning an individual;
  ⟨.definition, "Interrogation", .yes, .no, "A systematic process of questioning an individual", [], (.fact "A systematic process of questioning an individual"), .review, 88055⟩,
  -- with the primary goal of eliciting information, admissions, or confessions pertinent to an investigation or case.
  ⟨.statement, "", .yes, .no, "with the primary goal of eliciting information, admissions, or confessions pertinent to an investigation or case.", [], (.fact "with the primary goal of eliciting information, admissions, or confessions pertinent to an investigation or case."), .nonoperative, 88056⟩,
  -- It is characterized by a controlled environment where the questioner exercises authority and employs various techniques to obtain specific facts or confirm suspicions of wrongdoing.
  ⟨.statement, "", .yes, .no, "It is characterized by a controlled environment where the questioner exercises authority and employs various techniques to obtain specific facts or confirm suspicions of wrongdoing.", [], (.fact "It is characterized by a controlled environment where the questioner exercises authority and employs various techniques to obtain specific facts or confirm suspicions of wrongdoing."), .nonoperative, 88057⟩,
  -- Interview. A structured conversation between two or more parties, where one party (the interviewer) asks questions to gather information, insights, or opinions from the other party (the interviewee).
  ⟨.definition, "Interview", (.fact "where one party (the interviewer) asks questions to gather information, insights, or opinions from the other party (the interviewee)"), .no, "A structured conversation between two or more parties", [], (.fact "A structured conversation between two or more parties"), .review, 88058⟩,
  -- It is designed to collect relevant data, understand experiences, or obtain detailed responses in a non-confrontational and voluntary manner.
  ⟨.purpose, "It is", .yes, .no, "collect relevant data, understand experiences, or obtain detailed responses in a non-confrontational and voluntary manner", [], (.fact "collect relevant data, understand experiences, or obtain detailed responses in a non-confrontational and voluntary manner"), .review, 88059⟩,
  -- Investigation. Refers to a systematic and detailed examination or inquiry conducted to uncover facts, gather evidence, and analyze information regarding a specific incident, allegation, or issue.
  ⟨.statement, "", .yes, .no, "Investigation. Refers to a systematic and detailed examination or inquiry conducted to uncover facts, gather evidence, and analyze information regarding a specific incident, allegation, or issue.", [], (.fact "Investigation. Refers to a systematic and detailed examination or inquiry conducted to uncover facts, gather evidence, and analyze information regarding a specific incident, allegation, or issue."), .nonoperative, 88060⟩,
  -- The purpose of an investigation is to establish the truth, determine the circumstances surrounding the matter in question, identify any violations or misconduct, and provide a basis for informed decision-making and corrective actions.
  ⟨.purpose, "The", .yes, .no, "an investigation is to establish the truth, determine the circumstances surrounding the matter in question, identify any violations or misconduct, and provide a basis for informed decision-making and corrective actions", [], (.fact "an investigation is to establish the truth, determine the circumstances surrounding the matter in question, identify any violations or misconduct, and provide a basis for informed decision-making and corrective actions"), .review, 88061⟩,
  -- The action of investigating something or someone;
  ⟨.statement, "", .yes, .no, "The action of investigating something or someone;", [], (.fact "The action of investigating something or someone;"), .nonoperative, 88062⟩,
  -- formal or systematic examination or research.
  ⟨.statement, "", .yes, .no, "formal or systematic examination or research.", [], (.fact "formal or systematic examination or research."), .nonoperative, 88063⟩,
  -- Medical Condition. Refers to an illness, disease, or chronic health issue that contributes to, or directly causes the death of a veteran.
  ⟨.statement, "", .yes, .no, "Medical Condition. Refers to an illness, disease, or chronic health issue that contributes to, or directly causes the death of a veteran.", [], (.fact "Medical Condition. Refers to an illness, disease, or chronic health issue that contributes to, or directly causes the death of a veteran."), .nonoperative, 88064⟩,
  -- Medical Condition encompasses both acute and chronic health issues that can lead to fatality.
  ⟨.statement, "", .yes, .no, "Medical Condition encompasses both acute and chronic health issues that can lead to fatality.", [], (.fact "Medical Condition encompasses both acute and chronic health issues that can lead to fatality."), .nonoperative, 88065⟩,
  -- Near Fatality. An event in which an individual suffers injuries or conditions that post a significant risk of death but ultimately does not result in death.
  ⟨.definition, "Near Fatality", .yes, .no, "An event in which an individual suffers injuries or conditions that post a significant risk of death but ultimately does not result in death", [], (.fact "An event in which an individual suffers injuries or conditions that post a significant risk of death but ultimately does not result in death"), .review, 88066⟩,
  -- Near Fatality can include situations where life-saving measures are necessary to prevent death Receiving Services from the Commonwealth.
  ⟨.inclusion, "Near Fatality can", (.fact "where life-saving measures are necessary to prevent death Receiving Services from the Commonwealth"), .no, "situations", [], (.fact "situations"), .review, 88067⟩,
  -- Refers to any interaction between a veteran and a "public or private facility".
  ⟨.statement, "", .yes, .no, "Refers to any interaction between a veteran and a \"public or private facility\".", [], (.fact "Refers to any interaction between a veteran and a \"public or private facility\"."), .nonoperative, 88068⟩,
  -- Serious Bodily Injury. Any injury which:
  ⟨.definition, "Serious Bodily Injury", .yes, .no, "Any injury which", [], (.fact "Any injury which"), .review, 88069⟩,
  -- (a) Requires hospitalization for more than 48 hours, commencing within seven days from the date of the injury was received;
  ⟨.statement, "", .yes, .no, "(a) Requires hospitalization for more than 48 hours, commencing within seven days from the date of the injury was received;", [⟨"more than 48 hours",.gt,48,1,"hour"⟩], (.fact "(a) Requires hospitalization for more than 48 hours, commencing within seven days from the date of the injury was received;"), .nonoperative, 88070⟩,
  -- (b) results in a fracture of any bone (except simple fractures of fingers, toes, or nose);
  ⟨.statement, "", .yes, .no, "(b) results in a fracture of any bone (except simple fractures of fingers, toes, or nose);", [], (.fact "(b) results in a fracture of any bone (except simple fractures of fingers, toes, or nose);"), .nonoperative, 88071⟩,
  -- (c) causes severe hemorrhages, nerve, muscle, or tendon damage;
  ⟨.statement, "", .yes, .no, "(c) causes severe hemorrhages, nerve, muscle, or tendon damage;", [], (.fact "(c) causes severe hemorrhages, nerve, muscle, or tendon damage;"), .nonoperative, 88072⟩,
  -- (d) involves any internal organ; or
  ⟨.statement, "", .yes, .no, "(d) involves any internal organ; or", [], (.fact "(d) involves any internal organ; or"), .nonoperative, 88073⟩,
  -- (e) involves second- or third-degree burns, or any burns affecting more than 5% of the body surface.
  ⟨.statement, "", .yes, .no, "(e) involves second- or third-degree burns, or any burns affecting more than 5% of the body surface.", [], (.fact "(e) involves second- or third-degree burns, or any burns affecting more than 5% of the body surface."), .nonoperative, 88074⟩,
  -- Veteran means: (a) any person: 1. whose last discharge or release from their service as defined in 123 CMR 2.00, was under honorable conditions and who;
  ⟨.definition, "Veteran", .yes, .no, "(a) any person: 1. whose last discharge or release from their service as defined in 123 CMR 2.00, was under honorable conditions and who", [], (.fact "(a) any person: 1. whose last discharge or release from their service as defined in 123 CMR 2.00, was under honorable conditions and who"), .review, 88075⟩,
  -- 2. served in the army, marine corps, navy, air force, space force, coast guard, commissioned corps of the public health service or commissioned corps of the national oceanic and atmospheric administration of the United States;
  ⟨.statement, "", .yes, .no, "2. served in the army, marine corps, navy, air force, space force, coast guard, commissioned corps of the public health service or commissioned corps of the national oceanic and atmospheric administration of the United States;", [], (.fact "2. served in the army, marine corps, navy, air force, space force, coast guard, commissioned corps of the public health service or commissioned corps of the national oceanic and atmospheric administration of the United States;"), .nonoperative, 88076⟩
]
def art6516p2 : Array Rule := #[
  -- or 3. on full time national guard duty under Titles 10 or 32 USC or under M.G.L. c. 33, §§ 38, 40 and 41 for not less than 90 days active service, at least one day of which was for wartime service;
  ⟨.statement, "", .yes, .no, "or 3. on full time national guard duty under Titles 10 or 32 USC or under M.G.L. c. 33, §§ 38, 40 and 41 for not less than 90 days active service, at least one day of which was for wartime service;", [⟨"not less than 90 days",.ge,90,1,"day"⟩, ⟨"at least one day",.ge,1,1,"day"⟩], (.fact "or 3. on full time national guard duty under Titles 10 or 32 USC or under M.G.L. c. 33, §§ 38, 40 and 41 for not less than 90 days active service, at least one day of which was for wartime service;"), .nonoperative, 88077⟩,
  -- provided, however, that any person who was awarded a Purple Heart, or a service-connected disability by the Veterans Administration, or who died in such service under conditions other than dishonorable, shall be deemed to be a veteran notwithstanding their failure to complete 90 days of active service.
  ⟨.construction, "or a service-connected disability by the Veterans Administration, or", (.both (.fact "provided, however, that any person who was awarded a Purple Heart") (.both (.fact "notwithstanding their failure to complete 90 days of active service") (.fact "who died in such service under conditions"))), (.fact "other than dishonorable"), "shall be deemed to be a veteran", [], (.fact "shall be deemed to be a veteran"), .review, 88078⟩,
  -- (b) a member of the American Merchant Marine who served in armed conflict between December 7, 1941 and December 31, 1946, and who has received honorable discharges from the United States Coast Guard, Army, or Navy;
  ⟨.statement, "", .yes, .no, "(b) a member of the American Merchant Marine who served in armed conflict between December 7, 1941 and December 31, 1946, and who has received honorable discharges from the United States Coast Guard, Army, or Navy;", [], (.fact "(b) a member of the American Merchant Marine who served in armed conflict between December 7, 1941 and December 31, 1946, and who has received honorable discharges from the United States Coast Guard, Army, or Navy;"), .nonoperative, 88079⟩,
  -- (c) any person: 1. whose last discharge from active service was under honorable conditions;
  ⟨.statement, "", .yes, .no, "(c) any person: 1. whose last discharge from active service was under honorable conditions;", [], (.fact "(c) any person: 1. whose last discharge from active service was under honorable conditions;"), .nonoperative, 88080⟩,
  -- and 2. served in the army, marine corps, navy, air force, space force, coast guard, commissioned corps of the public health service, or commissioned corps of the national oceanic and atmospheric administration of the United States for not less than 180 days active service;
  ⟨.statement, "", .yes, .no, "and 2. served in the army, marine corps, navy, air force, space force, coast guard, commissioned corps of the public health service, or commissioned corps of the national oceanic and atmospheric administration of the United States for not less than 180 days active service;", [⟨"not less than 180 days",.ge,180,1,"day"⟩], (.fact "and 2. served in the army, marine corps, navy, air force, space force, coast guard, commissioned corps of the public health service, or commissioned corps of the national oceanic and atmospheric administration of the United States for not less than 180 days active service;"), .nonoperative, 88081⟩,
  -- provided, however, that any person who was awarded a Purple Heart, or a service-connected disability by the Veterans Administration, or who died in such service under conditions other than dishonorable, shall be deemed to be a veteran notwithstanding their failure to complete 180 days of active service.
  ⟨.construction, "or a service-connected disability by the Veterans Administration, or", (.both (.fact "provided, however, that any person who was awarded a Purple Heart") (.both (.fact "notwithstanding their failure to complete 180 days of active service") (.fact "who died in such service under conditions"))), (.fact "other than dishonorable"), "shall be deemed to be a veteran", [], (.fact "shall be deemed to be a veteran"), .review, 88082⟩,
  -- (d) a current member of any reserve component of the US Armed Forces.
  ⟨.statement, "", .yes, .no, "(d) a current member of any reserve component of the US Armed Forces.", [], (.fact "(d) a current member of any reserve component of the US Armed Forces."), .nonoperative, 88083⟩
]
def art6516 : Article := ⟨6516,"123 CMR 2.03",(art6516p0 ++ (art6516p1 ++ art6516p2))⟩

-- 123 CMR 2.04 https://www.mass.gov/regulations/123-CMR-200-investigations-inspections-audits-and-reviews
def art6517p0 : Array Rule := #[
  -- (1) General. (a) The Veteran Advocate, on their own motion, or in response to information or complaints received, may initiate investigations, inspections, audits, or reviews of legislation, regulations, policies or practices related to safeguarding the wellbeing, dignified treatment, rights, and benefits of veterans in the care of, or receiving services from the Commonwealth;
  ⟨.permission, "General. (a) The Veteran Advocate, on their own motion, or in response to information or complaints received", .yes, .no, "initiate investigations, inspections, audits, or reviews of legislation, regulations, policies or practices related to safeguarding the wellbeing, dignified treatment, rights, and benefits of veterans in the care of, or receiving services from the Commonwealth", [], (.fact "initiate investigations, inspections, audits, or reviews of legislation, regulations, policies or practices related to safeguarding the wellbeing, dignified treatment, rights, and benefits of veterans in the care of, or receiving services from the Commonwealth"), .review, 88084⟩,
  -- ensuring these veterans and their families receive compassionate, timely, and effective services;
  ⟨.statement, "", .yes, .no, "ensuring these veterans and their families receive compassionate, timely, and effective services;", [], (.fact "ensuring these veterans and their families receive compassionate, timely, and effective services;"), .nonoperative, 88085⟩,
  -- facilitating access to federal and state benefits and enhancing care and services provided to veterans.
  ⟨.statement, "", .yes, .no, "facilitating access to federal and state benefits and enhancing care and services provided to veterans.", [], (.fact "facilitating access to federal and state benefits and enhancing care and services provided to veterans."), .nonoperative, 88086⟩,
  -- (b) The Office of the Veteran Advocate shall periodically review, report, and make recommendations, as appropriate, with respect to system-wide improvements that may increase the effectiveness of the care and services provided to veterans and suggested legislative and regulatory changes.
  ⟨.duty, "The Office of the Veteran Advocate", .yes, .no, "periodically review, report, and make recommendations, as appropriate, with respect to system-wide improvements that may increase the effectiveness of the care and services provided to veterans and suggested legislative and regulatory changes", [], (.fact "periodically review, report, and make recommendations, as appropriate, with respect to system-wide improvements that may increase the effectiveness of the care and services provided to veterans and suggested legislative and regulatory changes"), .review, 88087⟩,
  -- (c) The Veteran Advocate, on their own motion, or in response to information or complaints received, may initiate investigations into any Critical Incident occurring that involves a veteran in the care of the Commonwealth.
  ⟨.permission, "The Veteran Advocate, on their own motion, or in response to information or complaints received", .yes, .no, "initiate investigations into any Critical Incident occurring that involves a veteran in the care of the Commonwealth", [], (.fact "initiate investigations into any Critical Incident occurring that involves a veteran in the care of the Commonwealth"), .draft, 88088⟩,
  -- (d) The Veteran Advocate, on their own motion, or in response to information or complaints received, may initiate investigations into any incident were an Executive or Constituent Agency "failed in its duty to care" for a veteran or any other incident falling within the scope of OVA's statutory mandate.
  ⟨.permission, "The Veteran Advocate, on their own motion, or in response to information or complaints received", .yes, .no, "initiate investigations into any incident were an Executive or Constituent Agency \"failed in its duty to care\" for a veteran or any other incident falling within the scope of OVA's statutory mandate", [], (.fact "initiate investigations into any incident were an Executive or Constituent Agency \"failed in its duty to care\" for a veteran or any other incident falling within the scope of OVA's statutory mandate"), .review, 88089⟩,
  -- (e) The initiation of any investigation, inspection, audit or review shall be within the discretion of the Veteran Advocate.
  ⟨.duty, "The initiation of any investigation, inspection, audit or review", .yes, .no, "be within the discretion of the Veteran Advocate", [], (.fact "be within the discretion of the Veteran Advocate"), .review, 88090⟩,
  -- (2) Reporting Requirements. (a) Standard Reporting Requirements.
  ⟨.statement, "", .yes, .no, "(2) Reporting Requirements. (a) Standard Reporting Requirements.", [], (.fact "(2) Reporting Requirements. (a) Standard Reporting Requirements."), .nonoperative, 88091⟩,
  -- 1. All executive, constituent and independent agencies of the Commonwealth shall report the number of veterans currently receiving services, housed at, or in their care, to 5th via OVA monthly, no later than the day of each month a dedicated reporting and data collection system.
  ⟨.duty, "1. All executive, constituent and independent agencies of the Commonwealth", .yes, .no, "report the number of veterans currently receiving services, housed at, or in their care, to 5th via OVA monthly, no later than the day of each month a dedicated reporting and data collection system", [], (.fact "report the number of veterans currently receiving services, housed at, or in their care, to 5th via OVA monthly, no later than the day of each month a dedicated reporting and data collection system"), .review, 88092⟩,
  -- 2. All agencies, companies, organizations and municipalities that received funding, and/or provide care or services to veterans, to include but not be limited to the housing, incarceration, and rehabilitation, from the Commonwealth of Massachusetts shall report the number of veterans that reside in, receive services from, or are housed at their 5th via facilities, to OVA on a monthly basis, no later than the day of each month a dedicated reporting and data collection system.
  ⟨.duty, "2. All agencies, companies, organizations and municipalities", (.fact "that received funding, and/or provide care or services to veterans, to include but not be limited to the housing, incarceration, and rehabilitation, from the Commonwealth of Massachusetts"), .no, "report the number of veterans that reside in, receive services from, or are housed at their 5th via facilities, to OVA on a monthly basis, no later than the day of each month a dedicated reporting and data collection system", [], (.fact "report the number of veterans that reside in, receive services from, or are housed at their 5th via facilities, to OVA on a monthly basis, no later than the day of each month a dedicated reporting and data collection system"), .review, 88093⟩,
  -- (b) Critical Incident Reporting Requirements.
  ⟨.statement, "", .yes, .no, "(b) Critical Incident Reporting Requirements.", [], (.fact "(b) Critical Incident Reporting Requirements."), .nonoperative, 88094⟩,
  -- 1. All executive, constituent, and independent agencies of the Commonwealth shall report all critical incidents involving a veteran in the care of or receiving services from the Commonwealth to the Office of the Veteran Advocate immediately upon discovery via or occurrence of the incident, predetermined reporting methods.
  ⟨.duty, "1. All executive, constituent, and independent agencies of the Commonwealth", (.fact "upon discovery via or occurrence of the incident, predetermined reporting methods"), .no, "report all critical incidents involving a veteran in the care of or receiving services from the Commonwealth to the Office of the Veteran Advocate immediately", [], (.fact "report all critical incidents involving a veteran in the care of or receiving services from the Commonwealth to the Office of the Veteran Advocate immediately"), .review, 88095⟩,
  -- These agencies shall include, but not be limited to, the Massachusetts Department of Corrections, the Massachusetts Department of Public Health, the Massachusetts Department of Mental Health, and the Massachusetts Executive Office of Veterans Services, to include all their sub-agencies, departments, and affiliates.
  ⟨.inclusion, "These agencies", .yes, .no, "but not be limited to, the Massachusetts Department of Corrections, the Massachusetts Department of Public Health, the Massachusetts Department of Mental Health, and the Massachusetts Executive Office of Veterans Services, to include all their sub-agencies, departments, and affiliates", [], (.fact "but not be limited to, the Massachusetts Department of Corrections, the Massachusetts Department of Public Health, the Massachusetts Department of Mental Health, and the Massachusetts Executive Office of Veterans Services, to include all their sub-agencies, departments, and affiliates"), .review, 88096⟩,
  -- 2. All agencies, companies, organizations and municipalities that received funding, and/or provide care or services to veterans, to include but not be limited to the housing, incarceration, and rehabilitation, from the Commonwealth of Massachusetts shall report all incidents meeting the definition of critical incident found in 123 CMR 2.00 to the Office of the Veteran Advocate immediatelyupon discoveryor occurrence of the incident via predetermined reporting methods.
  ⟨.duty, "2. All agencies, companies, organizations and municipalities", (.fact "that received funding, and/or provide care or services to veterans, to include but not be limited to the housing, incarceration, and rehabilitation, from the Commonwealth of Massachusetts"), .no, "report all incidents meeting the definition of critical incident found in 123 CMR 2.00 to the Office of the Veteran Advocate immediatelyupon discoveryor occurrence of the incident via predetermined reporting methods", [], (.fact "report all incidents meeting the definition of critical incident found in 123 CMR 2.00 to the Office of the Veteran Advocate immediatelyupon discoveryor occurrence of the incident via predetermined reporting methods"), .review, 88097⟩,
  -- These agencies/organizations shall include, but not be limited to, All Massachusetts County Sheriff's Offices, Jails and Correctional Facilities, National Veterans Services Organizations (DAV/VFW/Etc.), and all Local, county, and regionalized Veterans Services Organizations.
  ⟨.inclusion, "These agencies/organizations", .yes, .no, "but not be limited to, All Massachusetts County Sheriff's Offices, Jails and Correctional Facilities, National Veterans Services Organizations (DAV/VFW/Etc.), and all Local, county, and regionalized Veterans Services Organizations", [], (.fact "but not be limited to, All Massachusetts County Sheriff's Offices, Jails and Correctional Facilities, National Veterans Services Organizations (DAV/VFW/Etc.), and all Local, county, and regionalized Veterans Services Organizations"), .review, 88098⟩,
  -- (3) Complaints, Information or Referrals.
  ⟨.statement, "", .yes, .no, "(3) Complaints, Information or Referrals.", [], (.fact "(3) Complaints, Information or Referrals."), .nonoperative, 88099⟩,
  -- (a) Complaints, information or referrals may be received by the Office of the Veteran Advocate from any source.
  ⟨.permission, "Complaints, information or referrals", .yes, .no, "be received by the Office of the Veteran Advocate from any source", [], (.fact "be received by the Office of the Veteran Advocate from any source"), .review, 88100⟩,
  -- (b) An executive or constituent agency shall inform the Office of the Veteran Advocate of any critical incident immediately upon discovery or occurrence of the critical incident to ensure a timely response and investigation.
  ⟨.duty, "An executive or constituent agency", (.fact "upon discovery or occurrence of the critical incident to ensure a timely response and investigation"), .no, "inform the Office of the Veteran Advocate of any critical incident immediately", [], (.fact "inform the Office of the Veteran Advocate of any critical incident immediately"), .review, 88101⟩,
  -- (c) Complaints, information or referrals received, including the identity of the complainant or informant or referral source, are records of the Office of the Veteran Advocate.
  ⟨.statement, "", .yes, .no, "(c) Complaints, information or referrals received, including the identity of the complainant or informant or referral source, are records of the Office of the Veteran Advocate.", [], (.fact "(c) Complaints, information or referrals received, including the identity of the complainant or informant or referral source, are records of the Office of the Veteran Advocate."), .nonoperative, 88102⟩,
  -- Such records are not public records within the meaning of M.G.L. c. 4, § 7 clause 26 and shall be kept confidential unless disclosure is deemed necessary in the performance of the duties of the Office.
  ⟨.duty, "Such records are not public records within the meaning of M.G.L. c. 4, § 7 clause 26 and", .yes, (.fact "unless disclosure is deemed necessary in the performance of the duties of the Office"), "be kept confidential", [], (.fact "be kept confidential"), .review, 88103⟩,
  -- (d) Notwithstanding the provisions of 123 CMR 2.04(2)(b) or (d) or 2.04(3), disclosure of the existence or content of a complaint or information or the identity of a complainant or informant may be made by the Veteran Advocate to the Veteran Advocate General Counsel.
  ⟨.permission, "disclosure of the existence or content of a complaint or information or the identity of a complainant or informant", (.fact "Notwithstanding the provisions of 123 CMR 2.04(2)(b) or (d) or 2.04(3)"), .no, "be made by the Veteran Advocate to the Veteran Advocate General Counsel", [], (.fact "be made by the Veteran Advocate to the Veteran Advocate General Counsel"), .review, 88104⟩,
  -- (e) A complainant or informant, other than a public employee covered by 123 CMR 2.04(3) may request anonymity or nondisclosure of their identity to specified persons or organizations.
  ⟨.permission, "A complainant or informant", .yes, (.fact "other than a public employee covered by 123 CMR 2.04(3)"), "request anonymity or nondisclosure of their identity to specified persons or organizations", [], (.fact "request anonymity or nondisclosure of their identity to specified persons or organizations"), .review, 88105⟩,
  -- 1. Such requests shall be in writing and shall be honored by the Veteran Advocate and their agents and employees unless the Veteran Advocate determines that such disclosure is necessary in relation to an investigation, audit or review, notice or referral being planned or conducted by OVA.
  ⟨.duty, "1. Such requests", .yes, (.fact "unless the Veteran Advocate determines that such disclosure is necessary in relation to an investigation, audit or review, notice or referral being planned or conducted by OVA"), "be in writing and shall be honored by the Veteran Advocate and their agents and employees", [], (.both (.fact "be in writing") (.fact "be honored by the Veteran Advocate and their agents and employees")), .review, 88106⟩,
  -- 2. Nonconsensual disclosure shall only be authorized when deemed necessary.
  ⟨.duty, "2. Nonconsensual disclosure", (.fact "when deemed necessary"), .no, "only be authorized", [], (.fact "only be authorized"), .review, 88107⟩
]
def art6517p1 : Array Rule := #[
  -- 3. Prior to making a nonconsensual disclosure, the Veteran Advocate shall cause to be mailed, by certified mail, to a complainant or informant at their last and usual address, if known, notice of such nonconsensual disclosure.
  ⟨.duty, "3. Prior to making a nonconsensual disclosure, the Veteran Advocate", (.fact "if known, notice of such nonconsensual disclosure"), .no, "cause to be mailed, by certified mail, to a complainant or informant at their last and usual address", [], (.fact "cause to be mailed, by certified mail, to a complainant or informant at their last and usual address"), .review, 88108⟩,
  -- Upon such mailing the Veteran Advocate may make the nonconsensual disclosure.
  ⟨.permission, "", (.fact "Upon such mailing the Veteran Advocate"), .no, "make the nonconsensual disclosure", [], (.fact "make the nonconsensual disclosure"), .review, 88109⟩,
  -- (f) Complaints or Information from Public Employees.
  ⟨.statement, "", .yes, .no, "(f) Complaints or Information from Public Employees.", [], (.fact "(f) Complaints or Information from Public Employees."), .nonoperative, 88110⟩,
  -- 1. For purposes of 123 CMR 2.04(3), "public employee" is a person performing services for, or holding an office, position, employment or membership in a federal, state, county or municipal agency, whether by election, appointment, contract for hire or engagement, whether serving with or without compensation, on a full time, regular, part time, intermittent or consultant basis.
  ⟨.statement, "", .yes, .no, "1. For purposes of 123 CMR 2.04(3), \"public employee\" is a person performing services for, or holding an office, position, employment or membership in a federal, state, county or municipal agency, whether by election, appointment, contract for hire or engagement, whether serving with or without compensation, on a full time, regular, part time, intermittent or consultant basis.", [], (.fact "1. For purposes of 123 CMR 2.04(3), \"public employee\" is a person performing services for, or holding an office, position, employment or membership in a federal, state, county or municipal agency, whether by election, appointment, contract for hire or engagement, whether serving with or without compensation, on a full time, regular, part time, intermittent or consultant basis."), .nonoperative, 88111⟩,
  -- 2. The identity of a complainant or informant who is a public employee shall not be disclosed without the written consent of such public employee unless the Veteran Advocate determines that such disclosure is unavoidable or necessary in relation to an investigation, audit or review, notice or referral being planned or conducted by OVA.
  ⟨.ban, "2. The identity of a complainant or informant", (.fact "who is a public employee"), (.fact "unless the Veteran Advocate determines that such disclosure is unavoidable or necessary in relation to an investigation, audit or review, notice or referral being planned or conducted by OVA"), "be disclosed without the written consent of such public employee", [], (.fact "be disclosed without the written consent of such public employee"), .review, 88112⟩,
  -- 3. Such written consent may specify certain individuals or organizations to whom disclosure is authorized and exclude others or specify other limitations or conditions on disclosure.
  ⟨.permission, "3. Such written consent", .yes, .no, "specify certain individuals or organizations to whom disclosure is authorized and exclude others or specify other limitations or conditions on disclosure", [], (.fact "specify certain individuals or organizations to whom disclosure is authorized and exclude others or specify other limitations or conditions on disclosure"), .review, 88113⟩,
  -- Such consent shall be signed by the public employee and shall be maintained as part of the case file or other pertinent record maintained by the Office of the Veteran Advocate.
  ⟨.duty, "Such consent", .yes, .no, "be signed by the public employee and shall be maintained as part of the case file or other pertinent record maintained by the Office of the Veteran Advocate", [], (.both (.fact "be signed by the public employee") (.fact "be maintained as part of the case file or other pertinent record maintained by the Office of the Veteran Advocate")), .review, 88114⟩,
  -- 4. If the Veteran Advocate determines that nonconsensual disclosure is unavoidable or necessary, the public employee shall be notified in writing at least seven days prior to such disclosure.
  ⟨.duty, "4. the public employee", (.fact "If the Veteran Advocate determines that nonconsensual disclosure is unavoidable or necessary"), .no, "be notified in writing at least seven days prior to such disclosure", [⟨"at least seven days",.ge,7,1,"day"⟩], (.fact "be notified in writing at least seven days prior to such disclosure"), .review, 88115⟩,
  -- 5. In the event that a public employee complainant or informant is subject to an adverse personnel action related to their complaint or disclosure of information to the Office of the Veteran Advocate, the Veteran Advocate or their designee may present evidence concerning the circumstances or content of the complaint or information or the circumstances and scope of the disclosure of the identity of the complainant or informant in any forum or tribunal considering or determining the rights of the complainant or informant under M.G.L. c. 12A, § 14(c).
  ⟨.permission, "5. the Veteran Advocate or their designee", (.fact "In the event that a public employee complainant or informant is subject to an adverse personnel action related to their complaint or disclosure of information to the Office of the Veteran Advocate"), .no, "present evidence concerning the circumstances or content of the complaint or information or the circumstances and scope of the disclosure of the identity of the complainant or informant in any forum or tribunal considering or determining the rights of the complainant or informant under M.G.L. c. 12A, § 14(c)", [], (.fact "present evidence concerning the circumstances or content of the complaint or information or the circumstances and scope of the disclosure of the identity of the complainant or informant in any forum or tribunal considering or determining the rights of the complainant or informant under M.G.L. c. 12A, § 14(c)"), .review, 88116⟩
]
def art6517 : Article := ⟨6517,"123 CMR 2.04",(art6517p0 ++ art6517p1)⟩

-- Check artificial fact patterns against the actual declarations above.
#eval Bench.checkAll #[art6351, art6352, art6353, art6354, art6355, art6356, art6357, art6358, art6359, art6360, art6361, art6362, art6363, art6364, art6365, art6366, art6367, art6368, art6369, art6370, art6371, art6372, art6373, art6374, art6375, art6376, art6377, art6378, art6379, art6380, art6381, art6382, art6383, art6384, art6385, art6386, art6387, art6388, art6389, art6390, art6391, art6392, art6393, art6394, art6395, art6396, art6397, art6398, art6399, art6400, art6401, art6402, art6403, art6404, art6405, art6406, art6407, art6408, art6409, art6410, art6411, art6412, art6413, art6414, art6415, art6416, art6417, art6418, art6419, art6420, art6421, art6422, art6423, art6424, art6425, art6426, art6427, art6428, art6429, art6430, art6431, art6432, art6433, art6434, art6435, art6436, art6437, art6438, art6439, art6440, art6441, art6442, art6443, art6444, art6445, art6446, art6447, art6448, art6449, art6450, art6451, art6452, art6453, art6454, art6455, art6456, art6457, art6458, art6459, art6460, art6461, art6462, art6463, art6464, art6465, art6466, art6467, art6468, art6469, art6470, art6471, art6472, art6473, art6474, art6475, art6476, art6477, art6478, art6479, art6480, art6481, art6482, art6483, art6484, art6485, art6486, art6487, art6488, art6489, art6490, art6491, art6492, art6493, art6494, art6495, art6496, art6497, art6498, art6499, art6500, art6501, art6502, art6503, art6504, art6505, art6506, art6507, art6508, art6509, art6510, art6511, art6512, art6513, art6514, art6515, art6516, art6517]
