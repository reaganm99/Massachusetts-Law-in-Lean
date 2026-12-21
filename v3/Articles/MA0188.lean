import Bench
open MADepth
namespace MADepth.Library
set_option maxRecDepth 8000
set_option maxHeartbeats 5000000

-- 515 CMR 4.02 https://www.mass.gov/regulations/515-CMR-400-indemnification-for-certain-legal-fees
def art14360p0 : Array Rule := #[
  -- (1) The public safety employee shall give written notification to his or her employer, at the outset, that he or she has been sued and intends to retain private counsel.
  ⟨.duty, "The public safety employee", .yes, .no, "give written notification to his or her employer, at the outset, that he or she has been sued and intends to retain private counsel", [], (.fact "give written notification to his or her employer, at the outset, that he or she has been sued and intends to retain private counsel"), .review, 255665⟩,
  -- (2) No claim for indemnification of private legal fees and costs shall be approved unless the employer agency has determined that those fees and costs are reasonable and necessary.
  ⟨.ban, "claim for indemnification of private legal fees and costs", .yes, (.fact "unless the employer agency has determined that those fees and costs are reasonable and necessary"), "be approved", [], (.fact "be approved"), .review, 255666⟩,
  -- (3) Maximum hourly rates for private defense attorneys shall be set at the standard hourly rates which the Attorney General pays to Special Assistant Attorneys General.
  ⟨.duty, "Maximum hourly rates for private defense attorneys", .yes, .no, "be set at the standard hourly rates which the Attorney General pays to Special Assistant Attorneys General", [], (.fact "be set at the standard hourly rates which the Attorney General pays to Special Assistant Attorneys General"), .review, 255667⟩,
  -- (4) No settlement of the underlying tort or civil rights litigation shall be entered into without the employer agency’s prior written approval.
  ⟨.ban, "settlement of the underlying tort or civil rights litigation", .yes, .no, "be entered into without the employer agency’s prior written approval", [], (.fact "be entered into without the employer agency’s prior written approval"), .review, 255668⟩,
  -- (5) As a general rule, the payment of private legal fees and litigation costs shall be made only at the conclusion of the underlying tort or civil rights litigation, at which time the appropriateness of indemnification can be determined.
  ⟨.duty, "As a general rule, the payment of private legal fees and litigation costs", .yes, .no, "be made only at the conclusion of the underlying tort or civil rights litigation, at which time the appropriateness of indemnification can be determined", [], (.fact "be made only at the conclusion of the underlying tort or civil rights litigation, at which time the appropriateness of indemnification can be determined"), .review, 255669⟩,
  -- However, an exception to 515 CMR 4.02(5) may be made where delay has occurred in disposing of the underlying case.
  ⟨.permission, "However, an exception to 515 CMR 4.02(5)", (.fact "where delay has occurred in disposing of the underlying case"), .no, "be made", [], (.fact "be made"), .review, 255670⟩,
  -- In such case, the public safety employee may request in writing that the employer pay his or her interim legal fees prior to final disposition of that case.
  ⟨.permission, "In such case, the public safety employee", .yes, .no, "request in writing that the employer pay his or her interim legal fees prior to final disposition of that case", [], (.fact "request in writing that the employer pay his or her interim legal fees prior to final disposition of that case"), .review, 255671⟩,
  -- (a) When making such a request the public safety employee shall agree in writing to reimburse the public employer for all interim legal fees which are disbursed on behalf of the employee during the course of the litigation if, after final disposition of the underlying action, the employer determines that indemnification is inappropriate because it finds that the employee acted beyond the scope of his or her official duties, or in a willful, wanton or malicious manner.
  ⟨.duty, "", (.both (.fact "When making such a request the public safety employee") (.fact "if, after final disposition of the underlying action, the employer determines that indemnification is inappropriate because it finds that the employee acted beyond the scope of his or her official duties, or in a willful, wanton or malicious manner")), .no, "agree in writing to reimburse the public employer for all interim legal fees which are disbursed on behalf of the employee during the course of the litigation", [], (.fact "agree in writing to reimburse the public employer for all interim legal fees which are disbursed on behalf of the employee during the course of the litigation"), .review, 255672⟩,
  -- (b) The decision to pay interim legal fees shall be discretionary with the employer.
  ⟨.duty, "The decision to pay interim legal fees", .yes, .no, "be discretionary with the employer", [], (.fact "be discretionary with the employer"), .review, 255673⟩,
  -- Requests shall be considered on a case-by-case basis, but shall not be denied unreasonably.
  ⟨.construction, "Requests", .yes, .no, "be considered on a case-by-case basis, but shall not be denied unreasonably", [], (.fact "be considered on a case-by-case basis, but shall not be denied unreasonably"), .review, 255674⟩,
  -- Special consideration will be given to cases more than 18 months old and to cases on appeal after final judgment in the trial court.
  ⟨.procedure, "Special consideration", .yes, .no, "be given to cases more than 18 months old and to cases on appeal after final judgment in the trial court", [⟨"more than 18 months",.gt,18,1,"month"⟩], (.fact "be given to cases more than 18 months old and to cases on appeal after final judgment in the trial court"), .review, 255675⟩,
  -- (6) If the public employer in its discretion deems interim legal fees and costs to be appropriate, it may determine the amount of those interim fees in accordance with 515 CMR 4.02(2), and request their appropriation by filing a supplemental budget request for submission to the Massachusetts Legislature.
  ⟨.permission, "it", (.fact "If the public employer in its discretion deems interim legal fees and costs to be appropriate"), .no, "determine the amount of those interim fees in accordance with 515 CMR 4.02(2), and request their appropriation by filing a supplemental budget request for submission to the Massachusetts Legislature", [], (.fact "determine the amount of those interim fees in accordance with 515 CMR 4.02(2), and request their appropriation by filing a supplemental budget request for submission to the Massachusetts Legislature"), .review, 255676⟩,
  -- (MA REG. # 1328, Dated 12-16-16) (7) An employer which has determined that indemnification is appropriate, shall transmit its file and determination to the Executive Office of Public Safety before authorizing payment or seeking a special appropriation.
  ⟨.duty, "(MA REG. # 1328, Dated 12-16-16) (7) An employer", (.fact "which has determined that indemnification is appropriate"), .no, "transmit its file and determination to the Executive Office of Public Safety before authorizing payment or seeking a special appropriation", [], (.fact "transmit its file and determination to the Executive Office of Public Safety before authorizing payment or seeking a special appropriation"), .review, 255677⟩,
  -- REGULATORY AUTHORITY 515 CMR 4.00: M.G.L. c. 7, § 4;
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 515 CMR 4.00: M.G.L. c. 7, § 4;", [], (.fact "REGULATORY AUTHORITY 515 CMR 4.00: M.G.L. c. 7, § 4;"), .nonoperative, 255678⟩,
  -- c. 22C, § 3 and c. 258 § 9A.
  ⟨.statement, "", .yes, .no, "c. 22C, § 3 and c. 258 § 9A.", [], (.fact "c. 22C, § 3 and c. 258 § 9A."), .nonoperative, 255679⟩
]
def art14360 : Article := ⟨14360,"515 CMR 4.02",art14360p0⟩

-- 515 CMR 5.01 https://www.mass.gov/regulations/515-CMR-500-standards-of-skill-for-special-state-police-officers
def art14361p0 : Array Rule := #[
  -- 515 CMR 5.00 ensures proper standards of skill for special state police officers pursuant to the terms and provisions of M.G.L. c. 22C, § 69.
  ⟨.statement, "", .yes, .no, "515 CMR 5.00 ensures proper standards of skill for special state police officers pursuant to the terms and provisions of M.G.L. c. 22C, § 69.", [], (.fact "515 CMR 5.00 ensures proper standards of skill for special state police officers pursuant to the terms and provisions of M.G.L. c. 22C, § 69."), .nonoperative, 255680⟩
]
def art14361 : Article := ⟨14361,"515 CMR 5.01",art14361p0⟩

-- 515 CMR 5.02 https://www.mass.gov/regulations/515-CMR-500-standards-of-skill-for-special-state-police-officers
def art14362p0 : Array Rule := #[
  -- 515 CMR 5.00 is adopted by the Department of State Police under the authority of M.G.L. c. 22C, § 69 and St. 1991, c. 412 to ensure proper standards of skill for special state police officers licensed by the Colonel of the Department of State Police under the provisions of M.G.L. c. 22C, §§ 56 through 68.
  ⟨.statement, "", .yes, .no, "515 CMR 5.00 is adopted by the Department of State Police under the authority of M.G.L. c. 22C, § 69 and St. 1991, c. 412 to ensure proper standards of skill for special state police officers licensed by the Colonel of the Department of State Police under the provisions of M.G.L. c. 22C, §§ 56 through 68.", [], (.fact "515 CMR 5.00 is adopted by the Department of State Police under the authority of M.G.L. c. 22C, § 69 and St. 1991, c. 412 to ensure proper standards of skill for special state police officers licensed by the Colonel of the Department of State Police under the provisions of M.G.L. c. 22C, §§ 56 through 68."), .nonoperative, 255681⟩
]
def art14362 : Article := ⟨14362,"515 CMR 5.02",art14362p0⟩

-- 515 CMR 5.03 https://www.mass.gov/regulations/515-CMR-500-standards-of-skill-for-special-state-police-officers
def art14363p0 : Array Rule := #[
  -- Agency. Any institution, department, agency, society, authority, college, university, hospital, or corporation which is authorized pursuant to M.G.L. c. 22C, §§ 56 through 68, to request or petition the Colonel to appoint certain employees of such agency as special state police officers.
  ⟨.definition, "Agency", .yes, .no, "Any institution, department, agency, society, authority, college, university, hospital, or corporation which is authorized pursuant to M.G.L. c. 22C, §§ 56 through 68, to request or petition the Colonel to appoint certain employees of such agency as special state police officers", [], (.fact "Any institution, department, agency, society, authority, college, university, hospital, or corporation which is authorized pursuant to M.G.L. c. 22C, §§ 56 through 68, to request or petition the Colonel to appoint certain employees of such agency as special state police officers"), .review, 255682⟩,
  -- Colonel. The Colonel of the Department of State Police.
  ⟨.definition, "Colonel", .yes, .no, "The Colonel of the Department of State Police", [], (.fact "The Colonel of the Department of State Police"), .review, 255683⟩,
  -- Department. The Department of State Police, a department within the Executive Office of Public Safety, as created by St. 1991, c. 412.
  ⟨.definition, "Department", .yes, .no, "The Department of State Police, a department within the Executive Office of Public Safety, as created by St. 1991, c. 412", [], (.fact "The Department of State Police, a department within the Executive Office of Public Safety, as created by St. 1991, c. 412"), .review, 255684⟩,
  -- Qualified Officer of Agency. A person designated by an agency to act as chief or director of the special state police officers of said agency.
  ⟨.definition, "Qualified Officer of Agency", .yes, .no, "A person designated by an agency to act as chief or director of the special state police officers of said agency", [], (.fact "A person designated by an agency to act as chief or director of the special state police officers of said agency"), .review, 255685⟩,
  -- Special State Police Officers. Any person employed by an agency and duly appointed by the Colonel as a special state police officer in accordance with M.G.L. c. 22C, §§ 56 through 68.
  ⟨.definition, "Special State Police Officers", .yes, .no, "Any person employed by an agency and duly appointed by the Colonel as a special state police officer in accordance with M.G.L. c. 22C, §§ 56 through 68", [], (.fact "Any person employed by an agency and duly appointed by the Colonel as a special state police officer in accordance with M.G.L. c. 22C, §§ 56 through 68"), .review, 255686⟩
]
def art14363 : Article := ⟨14363,"515 CMR 5.03",art14363p0⟩

-- 515 CMR 5.04 https://www.mass.gov/regulations/515-CMR-500-standards-of-skill-for-special-state-police-officers
def art14364p0 : Array Rule := #[
  -- (1) Applicant. Must not be younger than 19 years old, a United States citizen, and an employee of an agency described in M.G.L. c. 22C, §§ 56 through 68.
  ⟨.ban, "Applicant", .yes, .no, "be younger than 19 years old, a United States citizen, and an employee of an agency described in M.G.L. c. 22C, §§ 56 through 68", [], (.fact "be younger than 19 years old, a United States citizen, and an employee of an agency described in M.G.L. c. 22C, §§ 56 through 68"), .review, 255687⟩,
  -- (2) Fingerprinting. The requesting agency shall submit with the application form referenced in 515 CMR 5.04(5) two fingerprint cards for each applicant, of the type currently in use by the Department's Identification Section.
  ⟨.duty, "Fingerprinting. The requesting agency", .yes, .no, "submit with the application form referenced in 515 CMR 5.04(5) two fingerprint cards for each applicant, of the type currently in use by the Department's Identification Section", [], (.fact "submit with the application form referenced in 515 CMR 5.04(5) two fingerprint cards for each applicant, of the type currently in use by the Department's Identification Section"), .review, 255688⟩,
  -- (3) References. Each applicant shall submit reference letters from three citizens of the United States who have known the applicant for at least three years preceding the date of application.
  ⟨.duty, "References. Each applicant", .yes, .no, "submit reference letters from three citizens of the United States who have known the applicant for at least three years preceding the date of application", [⟨"at least three years",.ge,3,1,"year"⟩], (.fact "submit reference letters from three citizens of the United States who have known the applicant for at least three years preceding the date of application"), .review, 255689⟩,
  -- The letters shall include statements relative to the applicant's character and his/her appointment suitability.
  ⟨.inclusion, "The letters", .yes, .no, "statements relative to the applicant's character and his/her appointment suitability", [], (.fact "statements relative to the applicant's character and his/her appointment suitability"), .review, 255690⟩,
  -- (MA REG. # 1328, Dated 12-16-16) (4) Application Form.
  ⟨.statement, "", .yes, .no, "(MA REG. # 1328, Dated 12-16-16) (4) Application Form.", [], (.fact "(MA REG. # 1328, Dated 12-16-16) (4) Application Form."), .nonoperative, 255691⟩,
  -- (a) A standard Department application form shall be completed by each applicant, notarized, endorsed by the qualified officer of the requesting agency, and forwarded to the Department.
  ⟨.duty, "A standard Department application form", .yes, .no, "be completed by each applicant, notarized, endorsed by the qualified officer of the requesting agency, and forwarded to the Department", [], (.fact "be completed by each applicant, notarized, endorsed by the qualified officer of the requesting agency, and forwarded to the Department"), .review, 255692⟩,
  -- (b) The form shall contain a disclaimer whereby the agency agrees to indemnify and hold harmless the Colonel and/or the Department against any and all damages and liability resulting from or in consequence of the negligent or wrongful act or omission of the applicant while acting within the scope of his or her office, employment or commission.
  ⟨.duty, "The form", .yes, .no, "contain a disclaimer whereby the agency agrees to indemnify and hold harmless the Colonel and/or the Department against any and all damages and liability resulting from or in consequence of the negligent or wrongful act or omission of the applicant while acting within the scope of his or her office, employment or commission", [], (.fact "contain a disclaimer whereby the agency agrees to indemnify and hold harmless the Colonel and/or the Department against any and all damages and liability resulting from or in consequence of the negligent or wrongful act or omission of the applicant while acting within the scope of his or her office, employment or commission"), .review, 255693⟩,
  -- (5) Applicant Processing Procedure.
  ⟨.statement, "", .yes, .no, "(5) Applicant Processing Procedure.", [], (.fact "(5) Applicant Processing Procedure."), .nonoperative, 255694⟩,
  -- The Department, upon receipt of all required submissions, shall review and act upon the applicant's appointment.
  ⟨.duty, "The Department", (.both (.fact "upon receipt of all required submissions") (.fact "upon the applicant's appointment")), .no, "review and act", [], (.fact "review and act"), .review, 255695⟩,
  -- Upon determination of the applicant's status, the Department shall notify the qualified officer as to its decision.
  ⟨.duty, "the Department", (.fact "Upon determination of the applicant's status"), .no, "notify the qualified officer as to its decision", [], (.fact "notify the qualified officer as to its decision"), .draft, 255696⟩,
  -- (6) Carrying of Firearms by Special State Police Officers.
  ⟨.statement, "", .yes, .no, "(6) Carrying of Firearms by Special State Police Officers.", [], (.fact "(6) Carrying of Firearms by Special State Police Officers."), .nonoperative, 255697⟩,
  -- (a) A special state police officer employed by any agency shall not carry a firearm on duty unless the officer complies with 515 CMR 5.04(7)(b) through (d).
  ⟨.ban, "A special state police officer employed by any agency", .yes, (.fact "unless the officer complies with 515 CMR 5.04(7)(b) through (d)"), "carry a firearm on duty", [], (.fact "carry a firearm on duty"), .draft, 255698⟩,
  -- (b) The special state police officer shall successfully complete a firearms training instruction program as approved by the Colonel.
  ⟨.duty, "The special state police officer", .yes, .no, "successfully complete a firearms training instruction program as approved by the Colonel", [], (.fact "successfully complete a firearms training instruction program as approved by the Colonel"), .draft, 255699⟩,
  -- (c) The special state police officer shall have been issued a license to carry firearms in accordance with M.G.L. c. 140, § 131.
  ⟨.duty, "The special state police officer", .yes, .no, "have been issued a license to carry firearms in accordance with M.G.L. c. 140, § 131", [], (.fact "have been issued a license to carry firearms in accordance with M.G.L. c. 140, § 131"), .review, 255700⟩,
  -- (d) The special state police officer shall successfully complete a firearms training component of the annual in-service training program further described in 515 CMR 5.06.
  ⟨.duty, "The special state police officer", .yes, .no, "successfully complete a firearms training component of the annual in-service training program further described in 515 CMR 5.06", [], (.fact "successfully complete a firearms training component of the annual in-service training program further described in 515 CMR 5.06"), .review, 255701⟩,
  -- (e) Upon the discharge of an authorized service firearm, whether on or off duty, the special state police officer, through the qualified officer of the employing agency, shall immediately notify, by telephone, the Department's Detective Unit in the County where the incident occurred.
  ⟨.duty, "whether on or off duty, the special state police officer, through the qualified officer of the employing agency", (.both (.fact "Upon the discharge of an authorized service firearm") (.fact "where the incident occurred")), .no, "immediately notify, by telephone, the Department's Detective Unit in the County", [], (.fact "immediately notify, by telephone, the Department's Detective Unit in the County"), .review, 255702⟩,
  -- A written report shall be forwarded to the appropriate Detective Unit by the qualified officer of the agency no later than five days after the incident.
  ⟨.duty, "A written report", .yes, .no, "be forwarded to the appropriate Detective Unit by the qualified officer of the agency no later than five days after the incident", [⟨"no later than five days",.le,5,1,"day"⟩], (.both (.fact "be forwarded to the appropriate Detective Unit by the qualified officer of the agency") (.quantity "elapsed | no later than five days after the incident" ⟨"no later than five days",.le,5,1,"day"⟩)), .review, 255703⟩,
  -- This reporting procedure is not required if the firearm was discharged during authorized firearms training programs or events sponsored by an agency or the Department.
  ⟨.statement, "", .yes, .no, "This reporting procedure is not required if the firearm was discharged during authorized firearms training programs or events sponsored by an agency or the Department.", [], (.fact "This reporting procedure is not required if the firearm was discharged during authorized firearms training programs or events sponsored by an agency or the Department."), .nonoperative, 255704⟩,
  -- (7) Conformance to Training Standards.
  ⟨.statement, "", .yes, .no, "(7) Conformance to Training Standards.", [], (.fact "(7) Conformance to Training Standards."), .nonoperative, 255705⟩,
  -- (a) On or after July 1, 1994, all applicants for appointment as special state police officers, shall be required to have successfully completed an approved course of training for special state police officers as further described by 515 CMR 5.05(1) through (3).
  ⟨.duty, "On or after July 1, 1994, all applicants for appointment as special state police officers", .yes, .no, "be required to have successfully completed an approved course of training for special state police officers as further described by 515 CMR 5.05(1) through (3)", [], (.fact "be required to have successfully completed an approved course of training for special state police officers as further described by 515 CMR 5.05(1) through (3)"), .review, 255706⟩,
  -- (b) All persons appointed as special state police officers prior to July 1, 1994, shall not be required to conform to the provisions of 515 CMR 5.04(8)(a).
  ⟨.ban, "All persons appointed as special state police officers prior to July 1, 1994", .yes, .no, "be required to conform to the provisions of 515 CMR 5.04(8)(a)", [], (.fact "be required to conform to the provisions of 515 CMR 5.04(8)(a)"), .review, 255707⟩,
  -- (c) On or after July 1, 1994, all appointees, regardless of initial appointment date, shall be required, annually, to complete an approved course of in-service training as further described in 515 CMR 5.06.
  ⟨.duty, "On or after July 1, 1994, all appointees, regardless of initial appointment date", .yes, .no, "be required, annually, to complete an approved course of in-service training as further described in 515 CMR 5.06", [], (.fact "be required, annually, to complete an approved course of in-service training as further described in 515 CMR 5.06"), .review, 255708⟩,
  -- (d) Failure to comply with any term or provision of 515 CMR 5.04(8) shall result in license suspension, revocation or non-renewal.
  ⟨.duty, "Failure to comply with any term or provision of 515 CMR 5.04(8)", .yes, .no, "result in license suspension, revocation or non-renewal", [], (.fact "result in license suspension, revocation or non-renewal"), .review, 255709⟩,
  -- (8) Fees. (a) Original and renewal applications submitted in accordance with M.G.L. c. 22C, § 63, shall be accompanied by a fee, the amount of which shall be determined annually by the Commissioner of Administration and Finance pursuant to the provisions of M.G.L. c. 7, § 3b.
  ⟨.duty, "Fees. (a) Original and renewal applications submitted in accordance with M.G.L. c. 22C, § 63", .yes, .no, "be accompanied by a fee, the amount of which shall be determined annually by the Commissioner of Administration and Finance pursuant to the provisions of M.G.L. c. 7, § 3b", [], (.fact "be accompanied by a fee, the amount of which shall be determined annually by the Commissioner of Administration and Finance pursuant to the provisions of M.G.L. c. 7, § 3b"), .review, 255710⟩
]
def art14364p1 : Array Rule := #[
  -- (b) Requests for M.G.L. c. 22C, § 63 renewals shall be submitted to the Department at least 30 days prior to expiration of the license.
  ⟨.duty, "Requests for M.G.L. c. 22C, § 63 renewals", .yes, .no, "be submitted to the Department at least 30 days prior to expiration of the license", [⟨"at least 30 days",.ge,30,1,"day"⟩], (.fact "be submitted to the Department at least 30 days prior to expiration of the license"), .review, 255711⟩,
  -- (9) Department's Notification of Termination.
  ⟨.statement, "", .yes, .no, "(9) Department's Notification of Termination.", [], (.fact "(9) Department's Notification of Termination."), .nonoperative, 255712⟩,
  -- The Department shall be notified immediately, in writing, by the qualified officer of an agency ceasing to require the services of a special state police officer.
  ⟨.duty, "The Department", .yes, .no, "be notified immediately, in writing, by the qualified officer of an agency ceasing to require the services of a special state police officer", [], (.fact "be notified immediately, in writing, by the qualified officer of an agency ceasing to require the services of a special state police officer"), .review, 255713⟩,
  -- The qualified officer shall, within 30 days thereafter, return such special state police officer's identification card to the Department.
  ⟨.duty, "The qualified officer", .yes, .no, "within 30 days thereafter, return such special state police officer's identification card to the Department", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "within 30 days thereafter, return such special state police officer's identification card to the Department"), .review, 255714⟩,
  -- Upon receipt of such notification, the Department shall rescind the license and all police powers of such special state police officer.
  ⟨.duty, "the Department", (.fact "Upon receipt of such notification"), .no, "rescind the license and all police powers of such special state police officer", [], (.fact "rescind the license and all police powers of such special state police officer"), .review, 255715⟩,
  -- (10) Annual List of Employees. st st
  ⟨.statement, "", .yes, .no, "(10) Annual List of Employees. st st", [], (.fact "(10) Annual List of Employees. st st"), .nonoperative, 255716⟩,
  -- (a) On or after January 1 , but not later than January 31 , each calendar year, each agency shall submit a list of special state police officers so employed to the Department, to include the names, dates of birth, addresses, social security numbers, special state police warrant/license numbers, expiration dates, firearms license numbers with expiration dates, and latest completion dates of in-service training for each special state police officer on a form approved by the Colonel.
  ⟨.duty, "On or after January 1 , but not later than January 31 , each calendar year, each agency", .yes, .no, "submit a list of special state police officers so employed to the Department, to include the names, dates of birth, addresses, social security numbers, special state police warrant/license numbers, expiration dates, firearms license numbers with expiration dates, and latest completion dates of in-service training for each special state police officer on a form approved by the Colonel", [], (.fact "submit a list of special state police officers so employed to the Department, to include the names, dates of birth, addresses, social security numbers, special state police warrant/license numbers, expiration dates, firearms license numbers with expiration dates, and latest completion dates of in-service training for each special state police officer on a form approved by the Colonel"), .review, 255717⟩,
  -- The list shall contain a description of the make, model and serial number of all authorized firearms carried by special state police officers of the agency, whether property of such agency or of the officer.
  ⟨.duty, "The list", .yes, .no, "contain a description of the make, model and serial number of all authorized firearms carried by special state police officers of the agency, whether property of such agency or of the officer", [], (.fact "contain a description of the make, model and serial number of all authorized firearms carried by special state police officers of the agency, whether property of such agency or of the officer"), .review, 255718⟩,
  -- (b) In addition to the requirements of 515 CMR 5.04(11)(a), the Departments of Mental Health, Developmental Services and Public Health shall denote the institution to which each officer was assigned on January 1st of the referenced year.
  ⟨.duty, "In addition to the requirements of 515 CMR 5.04(11)(a), the Departments of Mental Health, Developmental Services and Public Health", .yes, .no, "denote the institution to which each officer was assigned on January 1st of the referenced year", [], (.fact "denote the institution to which each officer was assigned on January 1st of the referenced year"), .review, 255719⟩,
  -- (11) Warrant Identification Card. Upon the Department's determination that the applicant has met all requirements for appointment, an appointment warrant will be forwarded to the agency in the name of the appointee.
  ⟨.procedure, "Warrant Identification Card. an appointment warrant", (.fact "Upon the Department's determination that the applicant has met all requirements for appointment"), .no, "be forwarded to the agency in the name of the appointee", [], (.fact "be forwarded to the agency in the name of the appointee"), .review, 255720⟩,
  -- Following administration of the prescribed oath by a notary public, the warrant shall be returned to the Department and the agency shall retain a photocopy for its records.
  ⟨.duty, "Following administration of the prescribed oath by a notary public, the warrant", .yes, .no, "be returned to the Department and the agency shall retain a photocopy for its records", [], (.fact "be returned to the Department and the agency shall retain a photocopy for its records"), .review, 255721⟩,
  -- Upon receipt of the completed warrant, a Department approved identification card will be issued to the officer and such identification shall be carried by said officer at all times while on duty.
  ⟨.duty, "a Department approved identification card will be issued to the officer and such identification", (.fact "Upon receipt of the completed warrant"), .no, "be carried by said officer at all times while on duty", [], (.fact "be carried by said officer at all times while on duty"), .review, 255722⟩,
  -- (12) Applicant's Criminal History.
  ⟨.statement, "", .yes, .no, "(12) Applicant's Criminal History.", [], (.fact "(12) Applicant's Criminal History."), .nonoperative, 255723⟩,
  -- (a) Any person convicted of a felony shall not be appointed as a special state police officer.
  ⟨.ban, "Any person convicted of a felony", .yes, .no, "be appointed as a special state police officer", [], (.fact "be appointed as a special state police officer"), .review, 255724⟩,
  -- (b) The Department shall revoke forthwith the license of any special state police officer convicted of a felony.
  ⟨.duty, "The Department", .yes, .no, "revoke forthwith the license of any special state police officer convicted of a felony", [], (.fact "revoke forthwith the license of any special state police officer convicted of a felony"), .draft, 255725⟩,
  -- (c) The qualified officer of an agency, upon notification of the felonious arrest, indictment, or issuance of criminal complaint or initiation of a criminal investigation against a special state police officer of that agency, shall immediately restrict such officer's duties to administrative functions.
  ⟨.duty, "The qualified officer of an agency, indictment, or issuance of criminal complaint or initiation of a criminal investigation against a special state police officer of", (.both (.fact "upon notification of the felonious arrest") (.fact "that agency")), .no, "immediately restrict such officer's duties to administrative functions", [], (.fact "immediately restrict such officer's duties to administrative functions"), .review, 255726⟩,
  -- As soon as possible, the agency shall notify the Department in writing of such action, so that the Colonel may restrict the enforcement powers of such officer as he deems necessary.
  ⟨.duty, "As soon as possible, the agency", .yes, .no, "notify the Department in writing of such action, so that the Colonel may restrict the enforcement powers of such officer as he deems necessary", [], (.fact "notify the Department in writing of such action, so that the Colonel may restrict the enforcement powers of such officer as he deems necessary"), .review, 255727⟩,
  -- (13) Reappointment. Any special state police officer who has left the employment of an agency in good standing may, within three years, be reappointed by the Colonel, as a special state police officer upon completion of the appropriate course of in-service training as described in 515 CMR 5.06.
  ⟨.permission, "Reappointment. Any special state police officer", (.both (.fact "upon completion of the appropriate course of in-service training as described in 515 CMR 5.06") (.fact "who has left the employment of an agency in good standing")), .no, "within three years, be reappointed by the Colonel, as a special state police officer", [⟨"within three years",.le,3,1,"year"⟩], (.fact "within three years, be reappointed by the Colonel, as a special state police officer"), .review, 255728⟩,
  -- If the period of separation is greater than three years, prior to reappointment, the Colonel may require further training in addition to that described in 515 CMR 5.06.
  ⟨.permission, "prior to reappointment, the Colonel", (.fact "If the period of separation is greater than three years"), .no, "require further training in addition to that described in 515 CMR 5.06", [⟨"greater than three years",.gt,3,1,"year"⟩], (.fact "require further training in addition to that described in 515 CMR 5.06"), .review, 255729⟩,
  -- (14) Enforcement of Motor Vehicle and/or Recreational Vehicle Regulations by Special State Police.
  ⟨.statement, "", .yes, .no, "(14) Enforcement of Motor Vehicle and/or Recreational Vehicle Regulations by Special State Police.", [], (.fact "(14) Enforcement of Motor Vehicle and/or Recreational Vehicle Regulations by Special State Police."), .nonoperative, 255730⟩,
  -- Any special state police officer empowered to enforce either M.G.L. c. 90B and/or M.G.L. c. 90C shall successfully complete a program of motor vehicle law training approved by the Colonel in addition to all other training required by 515 CMR 5.00.
  ⟨.duty, "Any special state police officer empowered to enforce either M.G.L. c. 90B and/or M.G.L. c. 90C", .yes, .no, "successfully complete a program of motor vehicle law training approved by the Colonel in addition to all other training required by 515 CMR 5.00", [], (.fact "successfully complete a program of motor vehicle law training approved by the Colonel in addition to all other training required by 515 CMR 5.00"), .review, 255731⟩
]
def art14364 : Article := ⟨14364,"515 CMR 5.04",(art14364p0 ++ art14364p1)⟩

-- 515 CMR 5.05 https://www.mass.gov/regulations/515-CMR-500-standards-of-skill-for-special-state-police-officers
def art14365p0 : Array Rule := #[
  -- (1) On or after July 1, 1994, all applicants for appointment to the position of special state police officer shall successfully complete a recruit training instruction program.
  ⟨.duty, "On or after July 1, 1994, all applicants for appointment to the position of special state police officer", .yes, .no, "successfully complete a recruit training instruction program", [], (.fact "successfully complete a recruit training instruction program"), .review, 255732⟩,
  -- Prior to admission into the recruit training instruction program, all applicants shall be required to pass reasonable medical/physical fitness standards as approved by the Colonel.
  ⟨.duty, "Prior to admission into the recruit training instruction program, all applicants", .yes, .no, "be required to pass reasonable medical/physical fitness standards as approved by the Colonel", [], (.fact "be required to pass reasonable medical/physical fitness standards as approved by the Colonel"), .review, 255733⟩,
  -- (2) Programs of recruit training instruction approved by the Municipal Police Training Council, other governmental body, or recognized professional association of a group of agencies or institutions, may be submitted to the Colonel for acceptance and approval in lieu of requirements of 515 CMR 5.05(1).
  ⟨.permission, "Programs of recruit training instruction approved by the Municipal Police Training Council, other governmental body, or recognized professional association of a group of agencies or institutions", .yes, .no, "be submitted to the Colonel for acceptance and approval in lieu of requirements of 515 CMR 5.05(1)", [], (.fact "be submitted to the Colonel for acceptance and approval in lieu of requirements of 515 CMR 5.05(1)"), .review, 255734⟩,
  -- All determinations of equivalency as made by the Colonel shall be final.
  ⟨.construction, "All determinations of equivalency as made by the Colonel", .yes, .no, "be final", [], (.fact "be final"), .review, 255735⟩,
  -- (3) The core curriculum of all programs of recruit training instruction referred to in 515 CMR 5.05(1) and (2) shall consist of a minimum of 300 hours of training.
  ⟨.construction, "The core curriculum of all programs of recruit training instruction referred to in 515 CMR 5.05(1) and (2)", .yes, .no, "consist of a minimum of 300 hours of training", [], (.fact "consist of a minimum of 300 hours of training"), .review, 255736⟩
]
def art14365 : Article := ⟨14365,"515 CMR 5.05",art14365p0⟩

-- 515 CMR 5.06 https://www.mass.gov/regulations/515-CMR-500-standards-of-skill-for-special-state-police-officers
def art14366p0 : Array Rule := #[
  -- In order to maintain a current and valid appointment, all special state police officers, regardless of initial appointment date, shall successfully complete an annual program of in- service training approved by the Colonel.
  ⟨.duty, "In order to maintain a current and valid appointment, all special state police officers, regardless of initial appointment date", .yes, .no, "successfully complete an annual program of in- service training approved by the Colonel", [], (.fact "successfully complete an annual program of in- service training approved by the Colonel"), .draft, 255737⟩
]
def art14366 : Article := ⟨14366,"515 CMR 5.06",art14366p0⟩

-- 515 CMR 5.07 https://www.mass.gov/regulations/515-CMR-500-standards-of-skill-for-special-state-police-officers
def art14367p0 : Array Rule := #[
  -- (1) Arrest and Search Warrant Procedures.
  ⟨.statement, "", .yes, .no, "(1) Arrest and Search Warrant Procedures.", [], (.fact "(1) Arrest and Search Warrant Procedures."), .nonoperative, 255738⟩,
  -- (a) Any special state police officer seeking a search or arrest warrant from a court of competent jurisdiction to be served at a location not within the statutory jurisdictional boundaries of the employing agency, shall notify the Department's Troop Commander, or his or her designee, in the County where the warrant will be served, prior to service of the warrant.
  ⟨.duty, "Any special state police officer seeking a search or arrest warrant from a court of competent jurisdiction to be served at a location not within the statutory jurisdictional boundaries of the employing agency", (.fact "where the warrant will be served, prior to service of the warrant"), .no, "notify the Department's Troop Commander, or his or her designee, in the County", [], (.fact "notify the Department's Troop Commander, or his or her designee, in the County"), .review, 255739⟩,
  -- (b) A special state police officer serving an arrest or search warrant, at a location not within the statutory jurisdictional boundaries of the employing agency, shall be accompanied by a sworn member of the Department, or if authorized by the Troop Commander, or his or her designee, a sworn member of a local police department of competent jurisdiction.
  ⟨.duty, "A special state police officer serving an arrest or search warrant, at a location not within the statutory jurisdictional boundaries of the employing agency", (.fact "if authorized by the Troop Commander, or his or her designee, a sworn member of a local police department of competent jurisdiction"), .no, "be accompanied by a sworn member of the Department, or", [], (.fact "be accompanied by a sworn member of the Department, or"), .review, 255740⟩,
  -- In no case shall an arrest or search warrant be served by a special state police officer of any agency, at a location not within the agency's jurisdictional boundaries, without a sworn member of the Department or a sworn member of a local police department present at time and place of service, excepting instances of articulable exigent circumstances.
  ⟨.duty, "In no case", .yes, .no, "an arrest or search warrant be served by a special state police officer of any agency, at a location not within the agency's jurisdictional boundaries, without a sworn member of the Department or a sworn member of a local police department present at time and place of service, excepting instances of articulable exigent circumstances", [], (.fact "an arrest or search warrant be served by a special state police officer of any agency, at a location not within the agency's jurisdictional boundaries, without a sworn member of the Department or a sworn member of a local police department present at time and place of service, excepting instances of articulable exigent circumstances"), .review, 255741⟩,
  -- (c) A qualified officer of each agency noted in M.G.L. c. 22C, §§ 56 through 68, shall report the following information monthly to the Department for each warrant issued.
  ⟨.duty, "A qualified officer of each agency noted in M.G.L. c. 22C, §§ 56 through 68", .yes, .no, "report the following information monthly to the Department for each warrant issued", [], (.fact "report the following information monthly to the Department for each warrant issued"), .review, 255742⟩,
  -- Type of warrant, warrant number, reason for issuance, authorizing Court, names of arrestees, locations of buildings, dwellings or vehicles searched and identity of the sworn member of the Department or local police department present at time of warrant service.
  ⟨.statement, "", .yes, .no, "Type of warrant, warrant number, reason for issuance, authorizing Court, names of arrestees, locations of buildings, dwellings or vehicles searched and identity of the sworn member of the Department or local police department present at time of warrant service.", [], (.fact "Type of warrant, warrant number, reason for issuance, authorizing Court, names of arrestees, locations of buildings, dwellings or vehicles searched and identity of the sworn member of the Department or local police department present at time of warrant service."), .nonoperative, 255743⟩,
  -- Only those search and/or arrest warrants which agencies have applied for at courts of competent jurisdiction by submission of affidavits or sworn statements are required to be reported in this manner.
  ⟨.duty, "Only those search and/or arrest warrants", (.fact "which agencies have applied for at courts of competent jurisdiction by submission of affidavits or sworn statements"), .no, "be reported in this manner", [], (.fact "be reported in this manner"), .review, 255744⟩,
  -- (2) Felony Notification Procedures.
  ⟨.statement, "", .yes, .no, "(2) Felony Notification Procedures.", [], (.fact "(2) Felony Notification Procedures."), .nonoperative, 255745⟩,
  -- A qualified officer of each agency noted in M.G.L. c. 22C, §§ 56 through 68, shall submit, on a form approved by the Colonel, a monthly report to the Department indicating all crimes, classified as felonies, which have occurred within the agency's jurisdiction during the previous month.
  ⟨.duty, "A qualified officer of each agency noted in M.G.L. c. 22C, §§ 56 through 68", .yes, .no, "submit, on a form approved by the Colonel, a monthly report to the Department indicating all crimes, classified as felonies, which have occurred within the agency's jurisdiction during the previous month", [], (.fact "submit, on a form approved by the Colonel, a monthly report to the Department indicating all crimes, classified as felonies, which have occurred within the agency's jurisdiction during the previous month"), .draft, 255746⟩
]
def art14367 : Article := ⟨14367,"515 CMR 5.07",art14367p0⟩

-- 515 CMR 5.08 https://www.mass.gov/regulations/515-CMR-500-standards-of-skill-for-special-state-police-officers
def art14368p0 : Array Rule := #[
  -- A violation of the terms and/or provisions of 515 CMR 5.00 may result in the denial, suspension, revocation, or non-renewal of the violator's special state police license.
  ⟨.permission, "A violation of the terms and/or provisions of 515 CMR 5.00", .yes, .no, "result in the denial, suspension, revocation, or non-renewal of the violator's special state police license", [], (.fact "result in the denial, suspension, revocation, or non-renewal of the violator's special state police license"), .review, 255747⟩,
  -- REGULATORY AUTHORITY 515 CMR 5.00: M.G.L. c. 22C, §§ 56 through 68.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 515 CMR 5.00: M.G.L. c. 22C, §§ 56 through 68.", [], (.fact "REGULATORY AUTHORITY 515 CMR 5.00: M.G.L. c. 22C, §§ 56 through 68."), .nonoperative, 255748⟩
]
def art14368 : Article := ⟨14368,"515 CMR 5.08",art14368p0⟩

-- 515 CMR 6.01 https://www.mass.gov/regulations/515-CMR-600-law-enforcement-officers-safety-act-qualification-standards-and-instructor-certification
def art14369p0 : Array Rule := #[
  -- The purpose of 515 CMR 6.00 is to provide rules and regulations governing the certification of qualified retired law enforcement officers and instructors for the purpose of complying with the Law Enforcement Officers Safety Act of 2004, 18 U.S.C. § 926C, amended by Pub.
  ⟨.purpose, "The", .yes, .no, "515 CMR 6.00 is to provide rules and regulations governing the certification of qualified retired law enforcement officers and instructors for the purpose of complying with the Law Enforcement Officers Safety Act of 2004, 18 U.S.C. § 926C, amended by Pub", [], (.fact "515 CMR 6.00 is to provide rules and regulations governing the certification of qualified retired law enforcement officers and instructors for the purpose of complying with the Law Enforcement Officers Safety Act of 2004, 18 U.S.C. § 926C, amended by Pub"), .review, 255749⟩,
  -- L. No. 111-272 (2010).
  ⟨.statement, "", .yes, .no, "L. No. 111-272 (2010).", [], (.fact "L. No. 111-272 (2010)."), .nonoperative, 255750⟩
]
def art14369 : Article := ⟨14369,"515 CMR 6.01",art14369p0⟩

-- 515 CMR 6.02 https://www.mass.gov/regulations/515-CMR-600-law-enforcement-officers-safety-act-qualification-standards-and-instructor-certification
def art14370p0 : Array Rule := #[
  -- As used in 515 CMR 6.00: Colonel. The Colonel of the Massachusetts Department of State Police or his or her designee.
  ⟨.statement, "", .yes, .no, "As used in 515 CMR 6.00: Colonel. The Colonel of the Massachusetts Department of State Police or his or her designee.", [], (.fact "As used in 515 CMR 6.00: Colonel. The Colonel of the Massachusetts Department of State Police or his or her designee."), .nonoperative, 255751⟩,
  -- LEOSA. Law Enforcement Officers Safety Act of 2004, 18 U.S.C. § 926C, amended by Pub.
  ⟨.statement, "", .yes, .no, "LEOSA. Law Enforcement Officers Safety Act of 2004, 18 U.S.C. § 926C, amended by Pub.", [], (.fact "LEOSA. Law Enforcement Officers Safety Act of 2004, 18 U.S.C. § 926C, amended by Pub."), .nonoperative, 255752⟩,
  -- L. No. 111-272 (2010). LEOSA Qualification Card.
  ⟨.statement, "", .yes, .no, "L. No. 111-272 (2010). LEOSA Qualification Card.", [], (.fact "L. No. 111-272 (2010). LEOSA Qualification Card."), .nonoperative, 255753⟩,
  -- The Law Enforcement Officers Safety Act Qualification Card, which shall serve as proof of qualification issued pursuant to 515 CMR 6.00.
  ⟨.duty, "The Law Enforcement Officers Safety Act Qualification Card", (.fact "which"), .no, "serve as proof of qualification issued pursuant to 515 CMR 6.00", [], (.fact "serve as proof of qualification issued pursuant to 515 CMR 6.00"), .review, 255754⟩,
  -- LEOSA Instructor. A firearms instructor certified by the Colonel to issue a LEOSA Card to a qualified retired law enforcement officer.
  ⟨.definition, "LEOSA Instructor", .yes, .no, "A firearms instructor certified by the Colonel to issue a LEOSA Card to a qualified retired law enforcement officer", [], (.fact "A firearms instructor certified by the Colonel to issue a LEOSA Card to a qualified retired law enforcement officer"), .review, 255755⟩,
  -- LTC. License to Carry Firearms, as set forth in M.G.L. c. 140, § 131.
  ⟨.statement, "", .yes, .no, "LTC. License to Carry Firearms, as set forth in M.G.L. c. 140, § 131.", [], (.fact "LTC. License to Carry Firearms, as set forth in M.G.L. c. 140, § 131."), .nonoperative, 255756⟩,
  -- MPTC. Municipal Police Training Committee.
  ⟨.statement, "", .yes, .no, "MPTC. Municipal Police Training Committee.", [], (.fact "MPTC. Municipal Police Training Committee."), .nonoperative, 255757⟩,
  -- Qualified Retired Law Enforcement Officer.
  ⟨.statement, "", .yes, .no, "Qualified Retired Law Enforcement Officer.", [], (.fact "Qualified Retired Law Enforcement Officer."), .nonoperative, 255758⟩,
  -- An individual who: (a) separated from service in good standing with a public agency as a law enforcement officer;
  ⟨.statement, "", .yes, .no, "An individual who: (a) separated from service in good standing with a public agency as a law enforcement officer;", [], (.fact "An individual who: (a) separated from service in good standing with a public agency as a law enforcement officer;"), .nonoperative, 255759⟩,
  -- (b) before such separation, was authorized by law to engage in or supervise the prevention, detection, investigation, or prosecution of, or the incarceration of any person for, any violation of law, and had statutory powers of arrest;
  ⟨.statement, "", .yes, .no, "(b) before such separation, was authorized by law to engage in or supervise the prevention, detection, investigation, or prosecution of, or the incarceration of any person for, any violation of law, and had statutory powers of arrest;", [], (.fact "(b) before such separation, was authorized by law to engage in or supervise the prevention, detection, investigation, or prosecution of, or the incarceration of any person for, any violation of law, and had statutory powers of arrest;"), .nonoperative, 255760⟩,
  -- (c) 1. before such separation, served as a law enforcement officer for an aggregate of ten years or more;
  ⟨.statement, "", .yes, .no, "(c) 1. before such separation, served as a law enforcement officer for an aggregate of ten years or more;", [⟨"ten years or more",.ge,10,1,"year"⟩], (.fact "(c) 1. before such separation, served as a law enforcement officer for an aggregate of ten years or more;"), .nonoperative, 255761⟩,
  -- or 2. separated from service with such agency, after completing any applicable probationary period of such service, due to a service-connected disability, as determined by such agency;
  ⟨.statement, "", .yes, .no, "or 2. separated from service with such agency, after completing any applicable probationary period of such service, due to a service-connected disability, as determined by such agency;", [], (.fact "or 2. separated from service with such agency, after completing any applicable probationary period of such service, due to a service-connected disability, as determined by such agency;"), .nonoperative, 255762⟩,
  -- (d) during the most recent 12-month period, has met, at the expense of the individual, the standards for qualification in firearms training for active law enforcement officers, as determined by the state in which the individual resides;
  ⟨.statement, "", .yes, .no, "(d) during the most recent 12-month period, has met, at the expense of the individual, the standards for qualification in firearms training for active law enforcement officers, as determined by the state in which the individual resides;", [], (.fact "(d) during the most recent 12-month period, has met, at the expense of the individual, the standards for qualification in firearms training for active law enforcement officers, as determined by the state in which the individual resides;"), .nonoperative, 255763⟩,
  -- (e) 1. has not been officially found by a qualified medical professional employed by the agency to be unqualified for reasons relating to mental health and as a result of this finding will not be issued the photographic identification as described in 18 U.S.C. § 926C;
  ⟨.ban, "1. has not been officially found by a qualified medical professional employed by the agency to be unqualified for reasons relating to mental health and as a result of this finding", .yes, .no, "be issued the photographic identification as described in 18 U.S.C. § 926C", [], (.fact "be issued the photographic identification as described in 18 U.S.C. § 926C"), .review, 255764⟩,
  -- or 2. has not entered into an agreement with the agency from which the individual is separating from service in which that individual acknowledges he or she is not qualified under 515 CMR 6.02: Qualified Retired Law Enforcement Officer(e)2. for reasons relating to mental health and for those reasons will not receive or accept the photographic identification as described in 18 U.S.C. § 926C;
  ⟨.ban, "or 2. has not entered into an agreement with the agency from", (.fact "which the individual is separating from service in which that individual acknowledges he or she is not qualified under 515 CMR 6.02: Qualified Retired Law Enforcement Officer(e)2. for reasons relating to mental health and for those reasons"), .no, "receive or accept the photographic identification as described in 18 U.S.C. § 926C", [], (.fact "receive or accept the photographic identification as described in 18 U.S.C. § 926C"), .review, 255765⟩,
  -- (f) is not under the influence of alcohol or another intoxicating or hallucinatory drug or substance;
  ⟨.statement, "", .yes, .no, "(f) is not under the influence of alcohol or another intoxicating or hallucinatory drug or substance;", [], (.fact "(f) is not under the influence of alcohol or another intoxicating or hallucinatory drug or substance;"), .nonoperative, 255766⟩,
  -- and (g) is not prohibited by Federal law from receiving a firearm.
  ⟨.statement, "", .yes, .no, "and (g) is not prohibited by Federal law from receiving a firearm.", [], (.fact "and (g) is not prohibited by Federal law from receiving a firearm."), .nonoperative, 255767⟩,
  -- Student. A qualified retired law enforcement officer taking a LEOSA course.
  ⟨.definition, "Student", .yes, .no, "A qualified retired law enforcement officer taking a LEOSA course", [], (.fact "A qualified retired law enforcement officer taking a LEOSA course"), .review, 255768⟩,
  -- Valid Retired Law Enforcement Officer Identification Card.
  ⟨.statement, "", .yes, .no, "Valid Retired Law Enforcement Officer Identification Card.", [], (.fact "Valid Retired Law Enforcement Officer Identification Card."), .nonoperative, 255769⟩,
  -- A card issued pursuant to 501 CMR 13.00: Standards for Identification Cards for Retired Law Enforcement Officers.
  ⟨.statement, "", .yes, .no, "A card issued pursuant to 501 CMR 13.00: Standards for Identification Cards for Retired Law Enforcement Officers.", [], (.fact "A card issued pursuant to 501 CMR 13.00: Standards for Identification Cards for Retired Law Enforcement Officers."), .nonoperative, 255770⟩
]
def art14370 : Article := ⟨14370,"515 CMR 6.02",art14370p0⟩

-- 515 CMR 6.03 https://www.mass.gov/regulations/515-CMR-600-law-enforcement-officers-safety-act-qualification-standards-and-instructor-certification
def art14371p0 : Array Rule := #[
  -- (1) Requirements. For certification as a LEOSA Instructor, a person shall provide documentation of:
  ⟨.duty, "Requirements. For certification as a LEOSA Instructor, a person", .yes, .no, "provide documentation of", [], (.fact "provide documentation of"), .review, 255771⟩,
  -- (a) A valid LTC; and (b) Current status as at least one of the following: 1. a Law Enforcement Firearms or Personal Protection Instructor from a nationally recognized organization that teaches personal protection, practical handgun skills and the proper use of force with a firearm, or a firearms instructor certified by such organization;
  ⟨.statement, "", .yes, .no, "(a) A valid LTC; and (b) Current status as at least one of the following: 1. a Law Enforcement Firearms or Personal Protection Instructor from a nationally recognized organization that teaches personal protection, practical handgun skills and the proper use of force with a firearm, or a firearms instructor certified by such organization;", [], (.fact "(a) A valid LTC; and (b) Current status as at least one of the following: 1. a Law Enforcement Firearms or Personal Protection Instructor from a nationally recognized organization that teaches personal protection, practical handgun skills and the proper use of force with a firearm, or a firearms instructor certified by such organization;"), .nonoperative, 255772⟩,
  -- 2. a federal, state or municipal law enforcement firearms instructor;
  ⟨.statement, "", .yes, .no, "2. a federal, state or municipal law enforcement firearms instructor;", [], (.fact "2. a federal, state or municipal law enforcement firearms instructor;"), .nonoperative, 255773⟩,
  -- 3. a United States military firearms instructor;
  ⟨.statement, "", .yes, .no, "3. a United States military firearms instructor;", [], (.fact "3. a United States military firearms instructor;"), .nonoperative, 255774⟩,
  -- 4. a firearms instructor of the MPTC, or a firearms instructor certified by the MPTC;
  ⟨.statement, "", .yes, .no, "4. a firearms instructor of the MPTC, or a firearms instructor certified by the MPTC;", [], (.fact "4. a firearms instructor of the MPTC, or a firearms instructor certified by the MPTC;"), .nonoperative, 255775⟩,
  -- 5. a firearms instructor of a firearms manufacturer or its academy, or a firearms instructor certified by such academy;
  ⟨.statement, "", .yes, .no, "5. a firearms instructor of a firearms manufacturer or its academy, or a firearms instructor certified by such academy;", [], (.fact "5. a firearms instructor of a firearms manufacturer or its academy, or a firearms instructor certified by such academy;"), .nonoperative, 255776⟩,
  -- or 6. any other person, in the discretion of the Colonel, competent to give instruction in a LEOSA course which may include any person who operates a firearms training program as described in 515 CMR 6.04.
  ⟨.permission, "or 6. any other person, in the discretion of the Colonel, competent to give instruction in a LEOSA course", (.fact "which"), .no, "include any person who operates a firearms training program as described in 515 CMR 6.04", [], (.fact "include any person who operates a firearms training program as described in 515 CMR 6.04"), .review, 255777⟩,
  -- (2) Basic Firearms Safety Instructors.
  ⟨.statement, "", .yes, .no, "(2) Basic Firearms Safety Instructors.", [], (.fact "(2) Basic Firearms Safety Instructors."), .nonoperative, 255778⟩,
  -- Certification as a Basic Firearms Safety Instructor in accordance with 515 CMR 3.00: Firearms Course and Instructor Certifications and Firearms Surrender Programs is separate and distinct from LEOSA Instructor certification.
  ⟨.statement, "", .yes, .no, "Certification as a Basic Firearms Safety Instructor in accordance with 515 CMR 3.00: Firearms Course and Instructor Certifications and Firearms Surrender Programs is separate and distinct from LEOSA Instructor certification.", [], (.fact "Certification as a Basic Firearms Safety Instructor in accordance with 515 CMR 3.00: Firearms Course and Instructor Certifications and Firearms Surrender Programs is separate and distinct from LEOSA Instructor certification."), .nonoperative, 255779⟩,
  -- Basic Firearms Safety Instructor certification does not guarantee LEOSA Instructor certification, nor is it a prerequisite for such certification.
  ⟨.statement, "", .yes, .no, "Basic Firearms Safety Instructor certification does not guarantee LEOSA Instructor certification, nor is it a prerequisite for such certification.", [], (.fact "Basic Firearms Safety Instructor certification does not guarantee LEOSA Instructor certification, nor is it a prerequisite for such certification."), .nonoperative, 255780⟩,
  -- (3) Application. An application for certification as a LEOSA Instructor can be obtained by writing to the Department of State Police, Licensing Unit, 470 Worcester Road, Framingham, MA 01702 or by visiting www.mass.gov/msp.
  ⟨.statement, "", .yes, .no, "(3) Application. An application for certification as a LEOSA Instructor can be obtained by writing to the Department of State Police, Licensing Unit, 470 Worcester Road, Framingham, MA 01702 or by visiting www.mass.gov/msp.", [], (.fact "(3) Application. An application for certification as a LEOSA Instructor can be obtained by writing to the Department of State Police, Licensing Unit, 470 Worcester Road, Framingham, MA 01702 or by visiting www.mass.gov/msp."), .nonoperative, 255781⟩,
  -- Upon completing the application and submitting the application fee as set forth in the application, and required documentation, the package can be mailed or delivered to the same address.
  ⟨.statement, "", .yes, .no, "Upon completing the application and submitting the application fee as set forth in the application, and required documentation, the package can be mailed or delivered to the same address.", [], (.fact "Upon completing the application and submitting the application fee as set forth in the application, and required documentation, the package can be mailed or delivered to the same address."), .nonoperative, 255782⟩,
  -- The Colonel may require additional verifying or other information, such as suitability information, as deemed necessary before issuing certification.
  ⟨.permission, "The Colonel", .yes, .no, "require additional verifying or other information, such as suitability information, as deemed necessary before issuing certification", [], (.fact "require additional verifying or other information, such as suitability information, as deemed necessary before issuing certification"), .review, 255783⟩,
  -- Certification or non-approval will be mailed to the applicant.
  ⟨.procedure, "Certification or non-approval", .yes, .no, "be mailed to the applicant", [], (.fact "be mailed to the applicant"), .review, 255784⟩,
  -- (4) Instructor Certification. Certification as a LEOSA Instructor shall be valid for a period of ten years, unless sooner revoked by the Colonel for failure to meet the licensing standards for a LTC, LEOSA Instructor standards, LEOSA Instructor obligations, or because of unsuitability, in the discretion of the Colonel.
  ⟨.construction, "Instructor Certification. Certification as a LEOSA Instructor", .yes, (.fact "unless sooner revoked by the Colonel for failure to meet the licensing standards for a LTC, LEOSA Instructor standards, LEOSA Instructor obligations, or because of unsuitability, in the discretion of the Colonel"), "be valid for a period of ten years", [], (.fact "be valid for a period of ten years"), .review, 255785⟩,
  -- Each LEOSA Instructor's Certificate shall be on a form prescribed by the Colonel and shall be designated a unique number.
  ⟨.duty, "Each LEOSA Instructor's Certificate", .yes, .no, "be on a form prescribed by the Colonel and shall be designated a unique number", [], (.both (.fact "be on a form prescribed by the Colonel") (.fact "be designated a unique number")), .review, 255786⟩,
  -- (5) Certified LEOSA Instructor Obligations.
  ⟨.statement, "", .yes, .no, "(5) Certified LEOSA Instructor Obligations.", [], (.fact "(5) Certified LEOSA Instructor Obligations."), .nonoperative, 255787⟩,
  -- The LEOSA Instructor shall: (a) Require students to complete an application prescribed by the Colonel to be completed upon certification.
  ⟨.duty, "The LEOSA Instructor", (.fact "upon certification"), .no, "(a) Require students to complete an application prescribed by the Colonel to be completed", [], (.fact "(a) Require students to complete an application prescribed by the Colonel to be completed"), .review, 255788⟩,
  -- The application, signed and dated by the student, shall be maintained by the instructor for a minimum of one year following expiration of any subsequently-obtained LEOSA Qualification Card.
  ⟨.duty, "The application, signed and dated by the student", .yes, .no, "be maintained by the instructor for a minimum of one year following expiration of any subsequently-obtained LEOSA Qualification Card", [], (.fact "be maintained by the instructor for a minimum of one year following expiration of any subsequently-obtained LEOSA Qualification Card"), .review, 255789⟩,
  -- A copy of the application may also be given to the student.
  ⟨.permission, "A copy of the application", .yes, .no, "also be given to the student", [], (.fact "also be given to the student"), .draft, 255790⟩,
  -- (b) Require, on the course date, the student to present a valid retired law enforcement officer identification card issued by the law enforcement agency from which the student retired, pursuant to 18 U.S.C. § 926C, indicating at a minimum that the officer is an otherwise qualified retired law enforcement officer.
  ⟨.statement, "", .yes, .no, "(b) Require, on the course date, the student to present a valid retired law enforcement officer identification card issued by the law enforcement agency from which the student retired, pursuant to 18 U.S.C. § 926C, indicating at a minimum that the officer is an otherwise qualified retired law enforcement officer.", [], (.fact "(b) Require, on the course date, the student to present a valid retired law enforcement officer identification card issued by the law enforcement agency from which the student retired, pursuant to 18 U.S.C. § 926C, indicating at a minimum that the officer is an otherwise qualified retired law enforcement officer."), .nonoperative, 255791⟩,
  -- (c) Require, on the course date, the student to present a valid license to carry issued pursuant to M.G.L. c. 140, § 131.
  ⟨.statement, "", .yes, .no, "(c) Require, on the course date, the student to present a valid license to carry issued pursuant to M.G.L. c. 140, § 131.", [], (.fact "(c) Require, on the course date, the student to present a valid license to carry issued pursuant to M.G.L. c. 140, § 131."), .nonoperative, 255792⟩,
  -- (d) Forward information regarding students who successfully complete the instructor's LEOSA course on a separate form prescribed by the Colonel to the Department of State Police, Licensing Unit, 470 Worcester Road, Framingham, MA 01702.
  ⟨.statement, "", .yes, .no, "(d) Forward information regarding students who successfully complete the instructor's LEOSA course on a separate form prescribed by the Colonel to the Department of State Police, Licensing Unit, 470 Worcester Road, Framingham, MA 01702.", [], (.fact "(d) Forward information regarding students who successfully complete the instructor's LEOSA course on a separate form prescribed by the Colonel to the Department of State Police, Licensing Unit, 470 Worcester Road, Framingham, MA 01702."), .nonoperative, 255793⟩,
  -- (e) Forward information regarding students who do not successfully complete the qualification course to the Colonel and the law enforcement agency from which the student obtained his or her valid retired law enforcement officer identification card.
  ⟨.statement, "", .yes, .no, "(e) Forward information regarding students who do not successfully complete the qualification course to the Colonel and the law enforcement agency from which the student obtained his or her valid retired law enforcement officer identification card.", [], (.fact "(e) Forward information regarding students who do not successfully complete the qualification course to the Colonel and the law enforcement agency from which the student obtained his or her valid retired law enforcement officer identification card."), .nonoperative, 255794⟩
]
def art14371p1 : Array Rule := #[
  -- (f) Issue the LEOSA Card, on a form prescribed and authorized by the Colonel, to the student upon successful completion of the qualification course.
  ⟨.statement, "", .yes, .no, "(f) Issue the LEOSA Card, on a form prescribed and authorized by the Colonel, to the student upon successful completion of the qualification course.", [], (.fact "(f) Issue the LEOSA Card, on a form prescribed and authorized by the Colonel, to the student upon successful completion of the qualification course."), .nonoperative, 255795⟩,
  -- (g) Forward a copy of each student's LEOSA Card to the law enforcement agency from which the student is retired.
  ⟨.statement, "", .yes, .no, "(g) Forward a copy of each student's LEOSA Card to the law enforcement agency from which the student is retired.", [], (.fact "(g) Forward a copy of each student's LEOSA Card to the law enforcement agency from which the student is retired."), .nonoperative, 255796⟩
]
def art14371 : Article := ⟨14371,"515 CMR 6.03",(art14371p0 ++ art14371p1)⟩

-- 515 CMR 6.04 https://www.mass.gov/regulations/515-CMR-600-law-enforcement-officers-safety-act-qualification-standards-and-instructor-certification
def art14372p0 : Array Rule := #[
  -- (1) In order to obtain a LEOSA Qualification card, the student must meet the statewide standards for qualification in firearms training as established by the Municipal Police Training Committee.
  ⟨.duty, "In order to obtain a LEOSA Qualification card, the student", .yes, .no, "meet the statewide standards for qualification in firearms training as established by the Municipal Police Training Committee", [], (.fact "meet the statewide standards for qualification in firearms training as established by the Municipal Police Training Committee"), .draft, 255797⟩,
  -- (2) The student shall use a firearm of the type, whether semi-automatic or revolver, to be carried by the qualified retired law enforcement officer under the authority of the LEOSA.
  ⟨.duty, "The student", .yes, .no, "use a firearm of the type, whether semi-automatic or revolver, to be carried by the qualified retired law enforcement officer under the authority of the LEOSA", [], (.fact "use a firearm of the type, whether semi-automatic or revolver, to be carried by the qualified retired law enforcement officer under the authority of the LEOSA"), .review, 255798⟩,
  -- (3) LEOSA Qualification Card. Certificates of completion in the form of a wallet-sized card or a card capable of being folded into a wallet size shall be provided by the certified LEOSA instructor to the student upon meeting all standards set forth in 515 CMR 6.00.
  ⟨.duty, "LEOSA Qualification Card. Certificates of completion in the form of a wallet-sized card or a card capable of being folded into a wallet size", (.fact "upon meeting all standards set forth in 515 CMR 6.00"), .no, "be provided by the certified LEOSA instructor to the student", [], (.fact "be provided by the certified LEOSA instructor to the student"), .review, 255799⟩,
  -- All such cards shall be in a form prescribed and authorized by the Colonel and shall contain the following information:
  ⟨.duty, "All such cards", .yes, .no, "be in a form prescribed and authorized by the Colonel and shall contain the following information", [], (.both (.fact "be in a form prescribed and authorized by the Colonel") (.fact "contain the following information")), .review, 255800⟩,
  -- (a) That the card is evidence that the person named on the card has completed the required training in accordance with 515 CMR 6.04 and 18 U.S.C. § 926C;
  ⟨.statement, "", .yes, .no, "(a) That the card is evidence that the person named on the card has completed the required training in accordance with 515 CMR 6.04 and 18 U.S.C. § 926C;", [], (.fact "(a) That the card is evidence that the person named on the card has completed the required training in accordance with 515 CMR 6.04 and 18 U.S.C. § 926C;"), .nonoperative, 255801⟩,
  -- (b) That the card is valid for 12 months from the date on which the course was completed with prominent display of the date of expiration;
  ⟨.statement, "", .yes, .no, "(b) That the card is valid for 12 months from the date on which the course was completed with prominent display of the date of expiration;", [], (.fact "(b) That the card is valid for 12 months from the date on which the course was completed with prominent display of the date of expiration;"), .nonoperative, 255802⟩,
  -- (c) Prominent display that the certificate is only valid for purposes of 18 U.S.C. § 926C when presented with a valid retired law enforcement officer identification card.
  ⟨.statement, "", .yes, .no, "(c) Prominent display that the certificate is only valid for purposes of 18 U.S.C. § 926C when presented with a valid retired law enforcement officer identification card.", [], (.fact "(c) Prominent display that the certificate is only valid for purposes of 18 U.S.C. § 926C when presented with a valid retired law enforcement officer identification card."), .nonoperative, 255803⟩,
  -- (d) Name and date of birth of the student;
  ⟨.statement, "", .yes, .no, "(d) Name and date of birth of the student;", [], (.fact "(d) Name and date of birth of the student;"), .nonoperative, 255804⟩,
  -- (e) Name of the law enforcement agency from which the student retired;
  ⟨.statement, "", .yes, .no, "(e) Name of the law enforcement agency from which the student retired;", [], (.fact "(e) Name of the law enforcement agency from which the student retired;"), .nonoperative, 255805⟩,
  -- (f) Date of course completion; (g) Certified LEOSA instructor's typed or printed name, signature, and LEOSA Instructor Certification number.
  ⟨.statement, "", .yes, .no, "(f) Date of course completion; (g) Certified LEOSA instructor's typed or printed name, signature, and LEOSA Instructor Certification number.", [], (.fact "(f) Date of course completion; (g) Certified LEOSA instructor's typed or printed name, signature, and LEOSA Instructor Certification number."), .nonoperative, 255806⟩
]
def art14372 : Article := ⟨14372,"515 CMR 6.04",art14372p0⟩

-- 515 CMR 6.05 https://www.mass.gov/regulations/515-CMR-600-law-enforcement-officers-safety-act-qualification-standards-and-instructor-certification
def art14373p0 : Array Rule := #[
  -- If any portion of 515 CMR 6.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Colonel of the Massachusetts State Police or otherwise inoperative, such decision shall not affect the validity of any other portion or 515 CMR 6.00.
  ⟨.ban, "contrary to statute, in excess of the authority of the Colonel of the Massachusetts State Police or otherwise inoperative, such decision", (.fact "If any portion of 515 CMR 6.00 is for any reason held to be unconstitutional"), .no, "affect the validity of any other portion or 515 CMR 6.00", [], (.fact "affect the validity of any other portion or 515 CMR 6.00"), .review, 255807⟩,
  -- REGULATORY AUTHORITY 515 CMR 6.00: M.G.L. c. 140, § 131(r) and 18 U.S.C. c. 44.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 515 CMR 6.00: M.G.L. c. 140, § 131(r) and 18 U.S.C. c. 44.", [], (.fact "REGULATORY AUTHORITY 515 CMR 6.00: M.G.L. c. 140, § 131(r) and 18 U.S.C. c. 44."), .nonoperative, 255808⟩,
  -- RETIRED LAW ENFORCEMENT OFFICER APPLICATION FOR FIREARMS CERTIFICATION Name: ___________________________________________________________________________
  ⟨.statement, "", .yes, .no, "RETIRED LAW ENFORCEMENT OFFICER APPLICATION FOR FIREARMS CERTIFICATION Name: ___________________________________________________________________________", [], (.fact "RETIRED LAW ENFORCEMENT OFFICER APPLICATION FOR FIREARMS CERTIFICATION Name: ___________________________________________________________________________"), .nonoperative, 255809⟩,
  -- (First) (Last) (M.I) Home Address: _________________________________________________________________________________ (Street) (State) (Zip Code) DOB: _____________ LTC #: _____________________________ Name of Law Enforcement Agency from which applicant retired: ______________________________________________________ I understand that in order to carry a concealed firearm as a qualified retired law enforcement officer in accordance with 18 U.S.C. § 926C, I must satisfy certain basic criteria.
  ⟨.duty, "(M.I) Home Address: _________________________________________________________________________________ (Street) (State) (Zip Code) DOB: _____________ LTC #: _____________________________ Name of Law Enforcement Agency from", (.fact "which applicant retired: ______________________________________________________ I understand that in order to carry a concealed firearm as a qualified retired law enforcement officer in accordance with 18 U.S.C. § 926C, I"), .no, "satisfy certain basic criteria", [], (.fact "satisfy certain basic criteria"), .review, 255810⟩,
  -- The law enforcement agency from which I retired has issued me a photographic identification.
  ⟨.statement, "", .yes, .no, "The law enforcement agency from which I retired has issued me a photographic identification.", [], (.fact "The law enforcement agency from which I retired has issued me a photographic identification."), .nonoperative, 255811⟩,
  -- I retired in good standing from a public agency as a law enforcement officer.
  ⟨.statement, "", .yes, .no, "I retired in good standing from a public agency as a law enforcement officer.", [], (.fact "I retired in good standing from a public agency as a law enforcement officer."), .nonoperative, 255812⟩,
  -- I did not retire for reasons of mental instability.
  ⟨.statement, "", .yes, .no, "I did not retire for reasons of mental instability.", [], (.fact "I did not retire for reasons of mental instability."), .nonoperative, 255813⟩,
  -- I was authorized to engage in or supervise the prevention, detection, investigation or prosecution of, or the incarceration of any person for, any violation of law, and I had statutory powers of arrest.
  ⟨.statement, "", .yes, .no, "I was authorized to engage in or supervise the prevention, detection, investigation or prosecution of, or the incarceration of any person for, any violation of law, and I had statutory powers of arrest.", [], (.fact "I was authorized to engage in or supervise the prevention, detection, investigation or prosecution of, or the incarceration of any person for, any violation of law, and I had statutory powers of arrest."), .nonoperative, 255814⟩,
  -- Before retirement, I was regularly employed as a law enforcement officer for 15 or more years aggregated, or retired after completing probation due to service-connected disability as determined by the agency I retired from.
  ⟨.statement, "", .yes, .no, "Before retirement, I was regularly employed as a law enforcement officer for 15 or more years aggregated, or retired after completing probation due to service-connected disability as determined by the agency I retired from.", [], (.fact "Before retirement, I was regularly employed as a law enforcement officer for 15 or more years aggregated, or retired after completing probation due to service-connected disability as determined by the agency I retired from."), .nonoperative, 255815⟩,
  -- I have a non-forfeitable right to benefits under my agency’s retirement plan.
  ⟨.statement, "", .yes, .no, "I have a non-forfeitable right to benefits under my agency’s retirement plan.", [], (.fact "I have a non-forfeitable right to benefits under my agency’s retirement plan."), .nonoperative, 255816⟩,
  -- I am not now under the influence of alcohol or another intoxicating or hallucinatory drug or substance, and I will not carry a firearm while I am under the influence of alcohol or another intoxicating or hallucinatory drug or substance.
  ⟨.ban, "I am not now under the influence of alcohol or another intoxicating or hallucinatory drug or substance, and I", .yes, .no, "carry a firearm while I am under the influence of alcohol or another intoxicating or hallucinatory drug or substance", [], (.fact "carry a firearm while I am under the influence of alcohol or another intoxicating or hallucinatory drug or substance"), .review, 255817⟩,
  -- I am not prohibited by state or federal law from receiving a firearm.
  ⟨.statement, "", .yes, .no, "I am not prohibited by state or federal law from receiving a firearm.", [], (.fact "I am not prohibited by state or federal law from receiving a firearm."), .nonoperative, 255818⟩,
  -- I understand that the definition of “firearm” does not include any machine gun, firearms silencer, or destructive device.
  ⟨.exclusion, "I understand", (.fact "that the definition of “firearm”"), .no, "any machine gun, firearms silencer, or destructive device", [], (.fact "any machine gun, firearms silencer, or destructive device"), .review, 255819⟩,
  -- I understand that I must carry the Massachusetts LEOSA certification, along with a photographic identification issued by my agency, when I carry the concealed weapon.
  ⟨.duty, "I understand", (.both (.fact "when I carry the concealed weapon") (.fact "that I")), .no, "carry the Massachusetts LEOSA certification, along with a photographic identification issued by my agency", [], (.fact "carry the Massachusetts LEOSA certification, along with a photographic identification issued by my agency"), .review, 255820⟩,
  -- I understand that my certification expires 12 months from its issue date.
  ⟨.statement, "", .yes, .no, "I understand that my certification expires 12 months from its issue date.", [], (.fact "I understand that my certification expires 12 months from its issue date."), .nonoperative, 255821⟩,
  -- I understand that the Law Enforcement Officers Safety Act of 2004, 18 U.S.C. § 926C, does not give me any rights whatsoever to exercise law enforcement authority or take police action under any circumstances.
  ⟨.exclusion, "I understand", (.fact "that the Law Enforcement Officers Safety Act of 2004, 18 U.S.C. § 926C"), .no, "me any rights whatsoever to exercise law enforcement authority or take police action under any circumstances", [], (.fact "me any rights whatsoever to exercise law enforcement authority or take police action under any circumstances"), .review, 255822⟩,
  -- I do hereby declare and affirm under the penalties of perjury that the contents of this application are true and correct to the best of my knowledge, information, and belief and I so indicate by signing below in the designated space. ___________________________________ ________________ Applicant Signature Date
  ⟨.statement, "", .yes, .no, "I do hereby declare and affirm under the penalties of perjury that the contents of this application are true and correct to the best of my knowledge, information, and belief and I so indicate by signing below in the designated space. ___________________________________ ________________ Applicant Signature Date", [], (.fact "I do hereby declare and affirm under the penalties of perjury that the contents of this application are true and correct to the best of my knowledge, information, and belief and I so indicate by signing below in the designated space. ___________________________________ ________________ Applicant Signature Date"), .nonoperative, 255823⟩
]
def art14373 : Article := ⟨14373,"515 CMR 6.05",art14373p0⟩

-- 515 CMR 7.01 https://www.mass.gov/regulations/515-CMR-700-long-term-retention-and-preservation-of-evidence-by-governmental-entities
def art14374p0 : Array Rule := #[
  -- The purpose of 515 CMR 7.00 is to govern long term retention and preservation of evidence or biological material by any governmental entity as required by M.G.L. c. 278A, § 16(b).
  ⟨.purpose, "The", .yes, .no, "515 CMR 7.00 is to govern long term retention and preservation of evidence or biological material by any governmental entity as required by M.G.L. c. 278A, § 16(b)", [], (.fact "515 CMR 7.00 is to govern long term retention and preservation of evidence or biological material by any governmental entity as required by M.G.L. c. 278A, § 16(b)"), .review, 255824⟩
]
def art14374 : Article := ⟨14374,"515 CMR 7.01",art14374p0⟩

-- 515 CMR 7.02 https://www.mass.gov/regulations/515-CMR-700-long-term-retention-and-preservation-of-evidence-by-governmental-entities
def art14375p0 : Array Rule := #[
  -- Biological Evidence. Samples of biological material-such as hair, tissue, bones, teeth, blood, 1 semen, or other bodily fluids-or evidence items containing biological material.
  ⟨.statement, "", .yes, .no, "Biological Evidence. Samples of biological material-such as hair, tissue, bones, teeth, blood, 1 semen, or other bodily fluids-or evidence items containing biological material.", [], (.fact "Biological Evidence. Samples of biological material-such as hair, tissue, bones, teeth, blood, 1 semen, or other bodily fluids-or evidence items containing biological material."), .nonoperative, 255825⟩,
  -- Breathable/Porous Container. Packaging through which liquids or vapors may pass (e.g., paper 1 bags and cloth bags).
  ⟨.permission, "Breathable/Porous Container. Packaging through", (.fact "which liquids or vapors"), .no, "pass (e.g., paper 1 bags and cloth bags)", [], (.fact "pass (e.g., paper 1 bags and cloth bags)"), .review, 255826⟩,
  -- Chain of Custody. Identification of the person or agency having custody of evidence and the place where that evidence is kept, in chronological order from the time evidence is collected to its destruction.
  ⟨.statement, "", .yes, .no, "Chain of Custody. Identification of the person or agency having custody of evidence and the place where that evidence is kept, in chronological order from the time evidence is collected to its destruction.", [], (.fact "Chain of Custody. Identification of the person or agency having custody of evidence and the place where that evidence is kept, in chronological order from the time evidence is collected to its destruction."), .nonoperative, 255827⟩,
  -- A formal, written process that records the persons having custody of evidence from initial point of receipt or custody by a representative of a law enforcement agency to its final disposition by the agency.
  ⟨.statement, "", .yes, .no, "A formal, written process that records the persons having custody of evidence from initial point of receipt or custody by a representative of a law enforcement agency to its final disposition by the agency.", [], (.fact "A formal, written process that records the persons having custody of evidence from initial point of receipt or custody by a representative of a law enforcement agency to its final disposition by the agency."), .nonoperative, 255828⟩,
  -- The record also reflects the dates and reasons evidence is transferred from one location or person to another.
  ⟨.statement, "", .yes, .no, "The record also reflects the dates and reasons evidence is transferred from one location or person to another.", [], (.fact "The record also reflects the dates and reasons evidence is transferred from one location or person to another."), .nonoperative, 255829⟩,
  -- 2 Combustible Liquid. Any liquid that has a closed cup flashpoint at or above 37.8/C (100/F).
  ⟨.statement, "", .yes, .no, "2 Combustible Liquid. Any liquid that has a closed cup flashpoint at or above 37.8/C (100/F).", [], (.fact "2 Combustible Liquid. Any liquid that has a closed cup flashpoint at or above 37.8/C (100/F)."), .nonoperative, 255830⟩,
  -- Contamination. The unwanted transfer of material from another source to a piece of physical 1 evidence.
  ⟨.definition, "Contamination", .yes, .no, "The unwanted transfer of material from another source to a piece of physical 1 evidence", [], (.fact "The unwanted transfer of material from another source to a piece of physical 1 evidence"), .review, 255831⟩,
  -- 1 Degradation. The transition from a higher to a lower level of quality.
  ⟨.statement, "", .yes, .no, "1 Degradation. The transition from a higher to a lower level of quality.", [], (.fact "1 Degradation. The transition from a higher to a lower level of quality."), .nonoperative, 255832⟩,
  -- Designated Evidence Personnel. The individual(s) who receives, inventories, packages, labels or transports evidence and who has access to evidence storage areas.
  ⟨.definition, "Designated Evidence Personnel", .yes, .no, "The individual(s) who receives, inventories, packages, labels or transports evidence and who has access to evidence storage areas", [], (.fact "The individual(s) who receives, inventories, packages, labels or transports evidence and who has access to evidence storage areas"), .review, 255833⟩,
  -- Evidence. Material, regardless of form, which is received by an agency for the purpose of 3 obtaining information relevant to a criminal investigation.
  ⟨.purpose, "Evidence. Material, regardless of form", (.fact "which is received by an agency for the"), .no, "3 obtaining information relevant to a criminal investigation", [], (.fact "3 obtaining information relevant to a criminal investigation"), .review, 255834⟩,
  -- Evidence Custodian. The person who is responsible for evidence processing in a given location (e.g., property and evidence room, hospital, court, crime laboratory).
  ⟨.definition, "Evidence Custodian", .yes, .no, "The person who is responsible for evidence processing in a given location (e.g., property and evidence room, hospital, court, crime laboratory)", [], (.fact "The person who is responsible for evidence processing in a given location (e.g., property and evidence room, hospital, court, crime laboratory)"), .review, 255835⟩,
  -- This person can be an evidence collector or handler as well.
  ⟨.statement, "", .yes, .no, "This person can be an evidence collector or handler as well.", [], (.fact "This person can be an evidence collector or handler as well."), .nonoperative, 255836⟩,
  -- Evidence Packaging. The manner in which items with potential evidentiary value are wrapped, 1 bagged, or boxed to be preserved, documented, and labeled.
  ⟨.definition, "Evidence Packaging", .yes, .no, "The manner in which items with potential evidentiary value are wrapped, 1 bagged, or boxed to be preserved, documented, and labeled", [], (.fact "The manner in which items with potential evidentiary value are wrapped, 1 bagged, or boxed to be preserved, documented, and labeled"), .review, 255837⟩,
  -- (MA REG. # 1379, Dated 11-30-18) Evidence Storage Area.
  ⟨.statement, "", .yes, .no, "(MA REG. # 1379, Dated 11-30-18) Evidence Storage Area.", [], (.fact "(MA REG. # 1379, Dated 11-30-18) Evidence Storage Area."), .nonoperative, 255838⟩,
  -- A secure limited access location or designation to store evidence with the proper climate control.
  ⟨.statement, "", .yes, .no, "A secure limited access location or designation to store evidence with the proper climate control.", [], (.fact "A secure limited access location or designation to store evidence with the proper climate control."), .nonoperative, 255839⟩,
  -- Flammable Liquid. A liquid that has a closed cup flashpoint below 37.8/C (100/F).
  ⟨.definition, "Flammable Liquid", .yes, .no, "A liquid that has a closed cup flashpoint below 37.8/C (100/F)", [], (.fact "A liquid that has a closed cup flashpoint below 37.8/C (100/F)"), .review, 255840⟩,
  -- FTA™. An absorbent cellulose based paper that contains four chemical substances to protect 4 DNA molecules from degradation and preserve the paper from bacterial growth.
  ⟨.statement, "", .yes, .no, "FTA™. An absorbent cellulose based paper that contains four chemical substances to protect 4 DNA molecules from degradation and preserve the paper from bacterial growth.", [], (.fact "FTA™. An absorbent cellulose based paper that contains four chemical substances to protect 4 DNA molecules from degradation and preserve the paper from bacterial growth."), .nonoperative, 255841⟩,
  -- Long Term Storage. The evidence retention period for a period of time that a person remains in the custody of the Commonwealth or under parole or probation supervision in connection with that crime, without regard to whether the evidence or biological material was introduced at trial.
  ⟨.definition, "Long Term Storage", .yes, .no, "The evidence retention period for a period of time that a person remains in the custody of the Commonwealth or under parole or probation supervision in connection with that crime, without regard to whether the evidence or biological material was introduced at trial", [], (.fact "The evidence retention period for a period of time that a person remains in the custody of the Commonwealth or under parole or probation supervision in connection with that crime, without regard to whether the evidence or biological material was introduced at trial"), .review, 255842⟩,
  -- 5 NIST. National Institute of Standards and Technology.
  ⟨.statement, "", .yes, .no, "5 NIST. National Institute of Standards and Technology.", [], (.fact "5 NIST. National Institute of Standards and Technology."), .nonoperative, 255843⟩,
  -- Non-toxicological Biological Evidence.
  ⟨.statement, "", .yes, .no, "Non-toxicological Biological Evidence.", [], (.fact "Non-toxicological Biological Evidence."), .nonoperative, 255844⟩,
  -- Samples that are biological in nature such as hair, tissue, bones, teeth, blood, semen, salvia, skin cells or other body fluids as well as items of evidence potentially containing biological materials.
  ⟨.statement, "", .yes, .no, "Samples that are biological in nature such as hair, tissue, bones, teeth, blood, semen, salvia, skin cells or other body fluids as well as items of evidence potentially containing biological materials.", [], (.fact "Samples that are biological in nature such as hair, tissue, bones, teeth, blood, semen, salvia, skin cells or other body fluids as well as items of evidence potentially containing biological materials."), .nonoperative, 255845⟩,
  -- 1 Packaging. Container used to house individual items of evidence.
  ⟨.statement, "", .yes, .no, "1 Packaging. Container used to house individual items of evidence.", [], (.fact "1 Packaging. Container used to house individual items of evidence."), .nonoperative, 255846⟩,
  -- Personal Protective Equipment (PPE).
  ⟨.statement, "", .yes, .no, "Personal Protective Equipment (PPE).", [], (.fact "Personal Protective Equipment (PPE)."), .nonoperative, 255847⟩,
  -- Items used to prevent an individual's direct contact with blood borne) pathogens.
  ⟨.statement, "", .yes, .no, "Items used to prevent an individual's direct contact with blood borne) pathogens.", [], (.fact "Items used to prevent an individual's direct contact with blood borne) pathogens."), .nonoperative, 255848⟩
]
def art14375p1 : Array Rule := #[
  -- PPE includes disposable gloves, disposable overalls, disposable shoe 1 covers, laboratory coats, masks, and eye protection.
  ⟨.inclusion, "PPE", .yes, .no, "disposable gloves, disposable overalls, disposable shoe 1 covers, laboratory coats, masks, and eye protection", [], (.fact "disposable gloves, disposable overalls, disposable shoe 1 covers, laboratory coats, masks, and eye protection"), .review, 255849⟩,
  -- Quality Control. Activities designed according to established standards that are used to ensure 4 the quality of analytical data and to ensure this data satisfies specified criteria.
  ⟨.statement, "", .yes, .no, "Quality Control. Activities designed according to established standards that are used to ensure 4 the quality of analytical data and to ensure this data satisfies specified criteria.", [], (.fact "Quality Control. Activities designed according to established standards that are used to ensure 4 the quality of analytical data and to ensure this data satisfies specified criteria."), .nonoperative, 255850⟩,
  -- Toxicological Biological Evidence.
  ⟨.statement, "", .yes, .no, "Toxicological Biological Evidence.", [], (.fact "Toxicological Biological Evidence."), .nonoperative, 255851⟩,
  -- Samples such as blood, urine, vitreous humor, gastric contents, tissues and other body fluids from either ante (operating under the influence) or post 1 mortem (autopsy) cases.
  ⟨.statement, "", .yes, .no, "Samples such as blood, urine, vitreous humor, gastric contents, tissues and other body fluids from either ante (operating under the influence) or post 1 mortem (autopsy) cases.", [], (.fact "Samples such as blood, urine, vitreous humor, gastric contents, tissues and other body fluids from either ante (operating under the influence) or post 1 mortem (autopsy) cases."), .nonoperative, 255852⟩,
  -- References: 1 The Biological Evidence Preservation Handbook: Best Practices for Evidence Handlers www.nist.gov/forensics/upload/NIST-IR-7928.pdf 2 National Fire Protection Association.
  ⟨.statement, "", .yes, .no, "References: 1 The Biological Evidence Preservation Handbook: Best Practices for Evidence Handlers www.nist.gov/forensics/upload/NIST-IR-7928.pdf 2 National Fire Protection Association.", [], (.fact "References: 1 The Biological Evidence Preservation Handbook: Best Practices for Evidence Handlers www.nist.gov/forensics/upload/NIST-IR-7928.pdf 2 National Fire Protection Association."), .nonoperative, 255853⟩,
  -- NFPA 921: Guide for Fire and Explosion Investigations 2014 3 Massachusetts State Police Crime Laboratory.
  ⟨.statement, "", .yes, .no, "NFPA 921: Guide for Fire and Explosion Investigations 2014 3 Massachusetts State Police Crime Laboratory.", [], (.fact "NFPA 921: Guide for Fire and Explosion Investigations 2014 3 Massachusetts State Police Crime Laboratory."), .nonoperative, 255854⟩,
  -- Quality Assurance Manual QAMS-D001-v4.0 4 Butler, John M.
  ⟨.statement, "", .yes, .no, "Quality Assurance Manual QAMS-D001-v4.0 4 Butler, John M.", [], (.fact "Quality Assurance Manual QAMS-D001-v4.0 4 Butler, John M."), .nonoperative, 255855⟩,
  -- Forensic DNA Typing: Biology, Technology, and Genetics of STR Markers.
  ⟨.statement, "", .yes, .no, "Forensic DNA Typing: Biology, Technology, and Genetics of STR Markers.", [], (.fact "Forensic DNA Typing: Biology, Technology, and Genetics of STR Markers."), .nonoperative, 255856⟩,
  -- Elsevier 2005 5 Massachusetts State Police Crime Laboratory.
  ⟨.statement, "", .yes, .no, "Elsevier 2005 5 Massachusetts State Police Crime Laboratory.", [], (.fact "Elsevier 2005 5 Massachusetts State Police Crime Laboratory."), .nonoperative, 255857⟩,
  -- DNA Unit Administrative Manual DNA­ D300-v3.0
  ⟨.statement, "", .yes, .no, "DNA Unit Administrative Manual DNA­ D300-v3.0", [], (.fact "DNA Unit Administrative Manual DNA­ D300-v3.0"), .nonoperative, 255858⟩
]
def art14375 : Article := ⟨14375,"515 CMR 7.02",(art14375p0 ++ art14375p1)⟩

-- 515 CMR 7.03 https://www.mass.gov/regulations/515-CMR-700-long-term-retention-and-preservation-of-evidence-by-governmental-entities
def art14376p0 : Array Rule := #[
  -- (1) Any governmental entity that is in possession of evidence or biological material that is collected for its potential evidentiary value during the investigation of a crime, the prosecution of which results in a conviction, shall retain evidence or biological material for the period of time that a person remains in the custody of the Commonwealth, or under parole or probation supervision in connection with the crime, without regard to whether the evidence or biological material was introduced at trial.
  ⟨.duty, "Any governmental entity", (.fact "that is in possession of evidence or biological material that is collected for its potential evidentiary value during the investigation of a crime, the prosecution of which results in a conviction"), .no, "retain evidence or biological material for the period of time that a person remains in the custody of the Commonwealth, or under parole or probation supervision in connection with the crime, without regard to whether the evidence or biological material was introduced at trial", [], (.fact "retain evidence or biological material for the period of time that a person remains in the custody of the Commonwealth, or under parole or probation supervision in connection with the crime, without regard to whether the evidence or biological material was introduced at trial"), .review, 255859⟩,
  -- (2) Because 515 CMR 7.00 only governs the long term storage of evidence in post-conviction circumstances, it does not apply, for example, in the following circumstances: when evidence is ordered destroyed by the court;
  ⟨.scope, "Because 515 CMR 7.00 only", (.fact "when evidence is ordered destroyed by the court"), .no, "the long term storage of evidence in post-conviction circumstances, it does not apply, for example, in the following circumstances", [], (.fact "the long term storage of evidence in post-conviction circumstances, it does not apply, for example, in the following circumstances"), .review, 255860⟩,
  -- when evidence is ordered forfeited to the Commonwealth;
  ⟨.statement, "", .yes, .no, "when evidence is ordered forfeited to the Commonwealth;", [], (.fact "when evidence is ordered forfeited to the Commonwealth;"), .nonoperative, 255861⟩,
  -- or when evidence is held during the pendency of trial.
  ⟨.statement, "", .yes, .no, "or when evidence is held during the pendency of trial.", [], (.fact "or when evidence is held during the pendency of trial."), .nonoperative, 255862⟩,
  -- The foregoing list is not exhaustive.
  ⟨.statement, "", .yes, .no, "The foregoing list is not exhaustive.", [], (.fact "The foregoing list is not exhaustive."), .nonoperative, 255863⟩,
  -- (3) 515 CMR 7.00 sets fourth standards for:
  ⟨.statement, "", .yes, .no, "(3) 515 CMR 7.00 sets fourth standards for:", [], (.fact "(3) 515 CMR 7.00 sets fourth standards for:"), .nonoperative, 255864⟩,
  -- (a) maintaining the integrity of biological materials over time, including methods for evidence packaging, storage, and preservation;
  ⟨.statement, "", .yes, .no, "(a) maintaining the integrity of biological materials over time, including methods for evidence packaging, storage, and preservation;", [], (.fact "(a) maintaining the integrity of biological materials over time, including methods for evidence packaging, storage, and preservation;"), .nonoperative, 255865⟩,
  -- (b) the designation of officials at each governmental entity with custodial responsibility;
  ⟨.statement, "", .yes, .no, "(b) the designation of officials at each governmental entity with custodial responsibility;", [], (.fact "(b) the designation of officials at each governmental entity with custodial responsibility;"), .nonoperative, 255866⟩,
  -- and (c) requirements for contemporaneously recorded documentation of individuals having and obtaining custody of any evidence or biological material.
  ⟨.statement, "", .yes, .no, "and (c) requirements for contemporaneously recorded documentation of individuals having and obtaining custody of any evidence or biological material.", [], (.fact "and (c) requirements for contemporaneously recorded documentation of individuals having and obtaining custody of any evidence or biological material."), .nonoperative, 255867⟩
]
def art14376 : Article := ⟨14376,"515 CMR 7.03",art14376p0⟩

-- 515 CMR 7.04 https://www.mass.gov/regulations/515-CMR-700-long-term-retention-and-preservation-of-evidence-by-governmental-entities
def art14377p0 : Array Rule := #[
  -- (1) Personal protective equipment (PPE) should be used to protect the evidence handlers from potentially hazardous biological materials as well as to protect the evidence from loss, cross-transfer, contamination, and/or deleterious change.
  ⟨.procedure, "Personal protective equipment (PPE)", .yes, .no, "be used to protect the evidence handlers from potentially hazardous biological materials as well as to protect the evidence from loss, cross-transfer, contamination, and/or deleterious change", [], (.fact "be used to protect the evidence handlers from potentially hazardous biological materials as well as to protect the evidence from loss, cross-transfer, contamination, and/or deleterious change"), .review, 255868⟩,
  -- (2) Upon receipt of evidence or biological material for long-term storage, items shall be packaged in a manner that complies with chain-of-custody and storage requirements relative to that specific type of evidence.
  ⟨.duty, "items", (.fact "Upon receipt of evidence or biological material for long-term storage"), .no, "be packaged in a manner that complies with chain-of-custody and storage requirements relative to that specific type of evidence", [], (.fact "be packaged in a manner that complies with chain-of-custody and storage requirements relative to that specific type of evidence"), .review, 255869⟩,
  -- (3) Evidence shall be stored in a manner that is reasonably designed to preserve its condition and to prevent its destruction or deterioration.
  ⟨.duty, "Evidence", .yes, .no, "be stored in a manner that is reasonably designed to preserve its condition and to prevent its destruction or deterioration", [], (.fact "be stored in a manner that is reasonably designed to preserve its condition and to prevent its destruction or deterioration"), .review, 255870⟩,
  -- In certain circumstances, evidence which has previously been packaged or stored in less than ideal conditions may be repackaged and stored appropriately to prohibit any further deleterious change.
  ⟨.permission, "In certain circumstances, evidence", (.fact "which has previously been packaged or stored in less than ideal conditions"), .no, "be repackaged and stored appropriately to prohibit any further deleterious change", [], (.fact "be repackaged and stored appropriately to prohibit any further deleterious change"), .review, 255871⟩,
  -- The Massachusetts State Police Crime Laboratory should be consulted to assess the condition of the evidence and advise the custodial agency as to proper repackaging guidelines.
  ⟨.procedure, "The Massachusetts State Police Crime Laboratory", .yes, .no, "be consulted to assess the condition of the evidence and advise the custodial agency as to proper repackaging guidelines", [], (.fact "be consulted to assess the condition of the evidence and advise the custodial agency as to proper repackaging guidelines"), .review, 255872⟩,
  -- (4) Each package shall be labeled with information essential to efficient evidence processing, filing, and retrieving, including at a minimum, case or incident number and item number or similarly identifying information.
  ⟨.duty, "Each package", .yes, .no, "be labeled with information essential to efficient evidence processing, filing, and retrieving, including at a minimum, case or incident number and item number or similarly identifying information", [], (.fact "be labeled with information essential to efficient evidence processing, filing, and retrieving, including at a minimum, case or incident number and item number or similarly identifying information"), .review, 255873⟩,
  -- (5) Each item of evidence or biological material shall be packaged separately to avoid comingling of items to prevent cross-contamination.
  ⟨.duty, "Each item of evidence or biological material", .yes, .no, "be packaged separately to avoid comingling of items to prevent cross-contamination", [], (.fact "be packaged separately to avoid comingling of items to prevent cross-contamination"), .review, 255874⟩
]
def art14377 : Article := ⟨14377,"515 CMR 7.04",art14377p0⟩

-- 515 CMR 7.05 https://www.mass.gov/regulations/515-CMR-700-long-term-retention-and-preservation-of-evidence-by-governmental-entities
def art14378p0 : Array Rule := #[
  -- (1) Custodial agencies shall ensure temperature and humidity conditions at all locations where evidence is stored are maintained appropriately, as this is essential to achieving optimal preservation.
  ⟨.duty, "Custodial agencies", (.fact "where evidence is stored are maintained appropriately, as this is essential to achieving optimal preservation"), .no, "ensure temperature and humidity conditions at all locations", [], (.fact "ensure temperature and humidity conditions at all locations"), .review, 255875⟩,
  -- (2) Appropriate personnel at custodial agencies may keep a manual and/or electronic quality control log of the daily temperature and humidity readings.
  ⟨.permission, "Appropriate personnel at custodial agencies", .yes, .no, "keep a manual and/or electronic quality control log of the daily temperature and humidity readings", [], (.fact "keep a manual and/or electronic quality control log of the daily temperature and humidity readings"), .review, 255876⟩,
  -- These logs shall be accessible to authorized personnel upon request.
  ⟨.duty, "These logs", (.fact "upon request"), .no, "be accessible to authorized personnel", [], (.fact "be accessible to authorized personnel"), .review, 255877⟩
]
def art14378 : Article := ⟨14378,"515 CMR 7.05",art14378p0⟩

-- 515 CMR 7.06 https://www.mass.gov/regulations/515-CMR-700-long-term-retention-and-preservation-of-evidence-by-governmental-entities
def art14379p0 : Array Rule := #[
  -- (1) Because moisture can cause biological material to be destroyed by bacterial growth, non-toxicological biological evidence shall be thoroughly dried prior to packaging and storage unless:
  ⟨.duty, "Because moisture can cause biological material to be destroyed by bacterial growth, non-toxicological biological evidence", .yes, (.fact "unless"), "be thoroughly dried prior to packaging and storage", [], (.fact "be thoroughly dried prior to packaging and storage"), .review, 255878⟩,
  -- (a) It is not possible to dry the evidence as is (e.g., a tube of liquid blood).
  ⟨.statement, "", .yes, .no, "(a) It is not possible to dry the evidence as is (e.g., a tube of liquid blood).", [], (.fact "(a) It is not possible to dry the evidence as is (e.g., a tube of liquid blood)."), .nonoperative, 255879⟩,
  -- In this case, it is acceptable to retain a sample of the blood on a medium such as FTA™ paper that is suitable for long-term storage conditions and discard the remainder of the sample.
  ⟨.statement, "", .yes, .no, "In this case, it is acceptable to retain a sample of the blood on a medium such as FTA™ paper that is suitable for long-term storage conditions and discard the remainder of the sample.", [], (.fact "In this case, it is acceptable to retain a sample of the blood on a medium such as FTA™ paper that is suitable for long-term storage conditions and discard the remainder of the sample."), .nonoperative, 255880⟩,
  -- (b) If evidence cannot be dried or stored on alternate media such as tissue samples, bone, liquid urine, or blood, the evidence shall be stored in impermeable, nonporous, airtight containers and frozen.
  ⟨.ban, "", (.fact "If evidence"), .no, "be dried or stored on alternate media such as tissue samples, bone, liquid urine, or blood, the evidence shall be stored in impermeable, nonporous, airtight containers and frozen", [], (.fact "be dried or stored on alternate media such as tissue samples, bone, liquid urine, or blood, the evidence shall be stored in impermeable, nonporous, airtight containers and frozen"), .review, 255881⟩,
  -- Glass containers shall never be used for packaging, as freezing can cause the vial to explode or crack.
  ⟨.duty, "Glass containers", .yes, .no, "never be used for packaging, as freezing can cause the vial to explode or crack", [], (.fact "never be used for packaging, as freezing can cause the vial to explode or crack"), .review, 255882⟩,
  -- (2) Breathable (porous) containers which minimize the retention of potentially damaging moisture shall be utilized for the storage of non-toxicological biological materials.
  ⟨.duty, "Breathable (porous) containers", (.fact "which minimize the retention of potentially damaging moisture"), .no, "be utilized for the storage of non-toxicological biological materials", [], (.fact "be utilized for the storage of non-toxicological biological materials"), .review, 255883⟩,
  -- Breathable containers include, but are not limited to, previously unused paper bags, glassine envelopes, coin envelopes, butcher paper, and cardboard boxes.
  ⟨.inclusion, "Breathable containers", .yes, .no, "but are not limited to, previously unused paper bags, glassine envelopes, coin envelopes, butcher paper, and cardboard boxes", [], (.fact "but are not limited to, previously unused paper bags, glassine envelopes, coin envelopes, butcher paper, and cardboard boxes"), .review, 255884⟩,
  -- (For additional information on packaging, refer to Page 16 of the NIST Biological Evidence Preservation Handbook.)
  ⟨.statement, "", .yes, .no, "(For additional information on packaging, refer to Page 16 of the NIST Biological Evidence Preservation Handbook.)", [], (.fact "(For additional information on packaging, refer to Page 16 of the NIST Biological Evidence Preservation Handbook.)"), .nonoperative, 255885⟩,
  -- (3) Evidence containing non-toxicological biological material shall be stored under conditions that reduce the rate of bacterial growth and the degradation of DNA.
  ⟨.duty, "Evidence containing non-toxicological biological material", .yes, .no, "be stored under conditions that reduce the rate of bacterial growth and the degradation of DNA", [], (.fact "be stored under conditions that reduce the rate of bacterial growth and the degradation of DNA"), .review, 255886⟩,
  -- Depending on the nature of the evidence, acceptable conditions may include refrigeration, freezing, or in a temperature controlled environment.
  ⟨.permission, "Depending on the nature of the evidence, acceptable conditions", .yes, .no, "include refrigeration, freezing, or in a temperature controlled environment", [], (.fact "include refrigeration, freezing, or in a temperature controlled environment"), .review, 255887⟩,
  -- (Refer to Table 111-1 and Table 111-2 of the NIST Biological Evidence Preservation Handbook for specific information regarding the storage options.)
  ⟨.statement, "", .yes, .no, "(Refer to Table 111-1 and Table 111-2 of the NIST Biological Evidence Preservation Handbook for specific information regarding the storage options.)", [], (.fact "(Refer to Table 111-1 and Table 111-2 of the NIST Biological Evidence Preservation Handbook for specific information regarding the storage options.)"), .nonoperative, 255888⟩,
  -- (4) At no time shall non-toxicological biological evidence be stored in environments where the potential for large temperature and humidity fluctuations outside of the ideal range exists .
  ⟨.duty, "At no time", (.fact "where the potential for large temperature and humidity fluctuations outside of the ideal range exists"), .no, "non-toxicological biological evidence be stored in environments", [], (.fact "non-toxicological biological evidence be stored in environments"), .review, 255889⟩,
  -- (5) Conditions of non-toxicological biological evidence storage shall, at a minimum, include protection from moisture, excessive heat, and sunlight.
  ⟨.duty, "Conditions of non-toxicological biological evidence storage", .yes, .no, "at a minimum, include protection from moisture, excessive heat, and sunlight", [], (.fact "at a minimum, include protection from moisture, excessive heat, and sunlight"), .review, 255890⟩
]
def art14379 : Article := ⟨14379,"515 CMR 7.06",art14379p0⟩

-- 515 CMR 7.07 https://www.mass.gov/regulations/515-CMR-700-long-term-retention-and-preservation-of-evidence-by-governmental-entities
def art14380p0 : Array Rule := #[
  -- (1) Evidence containing toxicological biological material (antemortem or postmortem) shall be stored under conditions that reduce the rate of decomposition and bacterial growth.
  ⟨.duty, "Evidence containing toxicological biological material (antemortem or postmortem)", .yes, .no, "be stored under conditions that reduce the rate of decomposition and bacterial growth", [], (.fact "be stored under conditions that reduce the rate of decomposition and bacterial growth"), .review, 255891⟩,
  -- Ideal conditions for toxicological biological evidence shall be maintained at 0ºC to -30º C (32ºF to -22ºF) (frozen).
  ⟨.duty, "Ideal conditions for toxicological biological evidence", .yes, .no, "be maintained at 0ºC to -30º C (32ºF to -22ºF) (frozen)", [], (.fact "be maintained at 0ºC to -30º C (32ºF to -22ºF) (frozen)"), .review, 255892⟩,
  -- (2) At no time shall toxicological biological evidence be stored in environments where the potential for large temperature and humidity fluctuations outside of the ideal range exists.
  ⟨.duty, "At no time", (.fact "where the potential for large temperature and humidity fluctuations outside of the ideal range exists"), .no, "toxicological biological evidence be stored in environments", [], (.fact "toxicological biological evidence be stored in environments"), .review, 255893⟩,
  -- (3) Conditions of toxicological biological evidence storage shall include protection from moisture, excessive heat, and protection from sunlight.
  ⟨.inclusion, "Conditions of toxicological biological evidence storage", .yes, .no, "protection from moisture, excessive heat, and protection from sunlight", [], (.fact "protection from moisture, excessive heat, and protection from sunlight"), .review, 255894⟩,
  -- (4) Tissue samples, liquid urine, or liquid blood shall be stored in impermeable, nonporous, airtight containers such as a metal can or plastic vial and frozen.
  ⟨.duty, "Tissue samples, liquid urine, or liquid blood", .yes, .no, "be stored in impermeable, nonporous, airtight containers such as a metal can or plastic vial and frozen", [], (.fact "be stored in impermeable, nonporous, airtight containers such as a metal can or plastic vial and frozen"), .review, 255895⟩,
  -- Glass containers should not be used for long-term storage packaging, as freezing can cause the vial to explode or crack Custodial entities shall avoid employing preservation agents such as formalin or formaldehyde.
  ⟨.duty, "Glass containers should not be used for long-term storage packaging, as freezing can cause the vial to explode or crack Custodial entities", .yes, .no, "avoid employing preservation agents such as formalin or formaldehyde", [], (.fact "avoid employing preservation agents such as formalin or formaldehyde"), .review, 255896⟩
]
def art14380 : Article := ⟨14380,"515 CMR 7.07",art14380p0⟩

-- 515 CMR 7.08 https://www.mass.gov/regulations/515-CMR-700-long-term-retention-and-preservation-of-evidence-by-governmental-entities
def art14381p0 : Array Rule := #[
  -- (1) Evidence shall be stored in a room temperature environment not to exceed 27ºC (80ºF).
  ⟨.duty, "Evidence", .yes, .no, "be stored in a room temperature environment not to exceed 27ºC (80ºF)", [], (.fact "be stored in a room temperature environment not to exceed 27ºC (80ºF)"), .review, 255897⟩,
  -- (2) Ideal conditions for evidence in the form of a food product (e.g., milk, juice, food) shall be maintained at 4ºC to 8ºC (39ºF to 47ºF) (refrigerated).
  ⟨.duty, "Ideal conditions for evidence in the form of a food product (e.g., milk, juice, food)", .yes, .no, "be maintained at 4ºC to 8ºC (39ºF to 47ºF) (refrigerated)", [], (.fact "be maintained at 4ºC to 8ºC (39ºF to 47ºF) (refrigerated)"), .review, 255898⟩,
  -- (3) Evidence shall be stored in an environment not to exceed 60% humidity.
  ⟨.duty, "Evidence", .yes, .no, "be stored in an environment not to exceed 60% humidity", [], (.fact "be stored in an environment not to exceed 60% humidity"), .review, 255899⟩
]
def art14381 : Article := ⟨14381,"515 CMR 7.08",art14381p0⟩

-- 515 CMR 7.09 https://www.mass.gov/regulations/515-CMR-700-long-term-retention-and-preservation-of-evidence-by-governmental-entities
def art14382p0 : Array Rule := #[
  -- (1) Explosive powders and/or unexploded evidence components shall be stored in storage lockers that are in compliance with the requirements of the federal Bureau of Alcohol, Tobacco, Firearms and Explosives (ATFE).
  ⟨.duty, "Explosive powders and/or unexploded evidence components", .yes, .no, "be stored in storage lockers that are in compliance with the requirements of the federal Bureau of Alcohol, Tobacco, Firearms and Explosives (ATFE)", [], (.fact "be stored in storage lockers that are in compliance with the requirements of the federal Bureau of Alcohol, Tobacco, Firearms and Explosives (ATFE)"), .review, 255900⟩,
  -- The storage unit shall be temperature- and humidity-controlled, vented, and explosion proof.
  ⟨.duty, "The storage unit", .yes, .no, "be temperature- and humidity-controlled, vented, and explosion proof", [], (.fact "be temperature- and humidity-controlled, vented, and explosion proof"), .review, 255901⟩,
  -- (2) Fire debris shall be sealed within Kapak bags or in metal cans within Kapak bags.
  ⟨.duty, "Fire debris", .yes, .no, "be sealed within Kapak bags or in metal cans within Kapak bags", [], (.fact "be sealed within Kapak bags or in metal cans within Kapak bags"), .review, 255902⟩,
  -- Acceptable can volumes are: one pint, one quart, and one gallon.
  ⟨.statement, "", .yes, .no, "Acceptable can volumes are: one pint, one quart, and one gallon.", [], (.fact "Acceptable can volumes are: one pint, one quart, and one gallon."), .nonoperative, 255903⟩,
  -- Extract from fire debris analysis should be stored in a glass vial within a sealed Kapak bag.
  ⟨.procedure, "Extract from fire debris analysis", .yes, .no, "be stored in a glass vial within a sealed Kapak bag", [], (.fact "be stored in a glass vial within a sealed Kapak bag"), .review, 255904⟩,
  -- (3) Flammable-combustible liquids shall be preserved in glass vials.
  ⟨.duty, "Flammable-combustible liquids", .yes, .no, "be preserved in glass vials", [], (.fact "be preserved in glass vials"), .review, 255905⟩,
  -- These vials should be contained within a shatter proof external container (e.g., metal can).
  ⟨.procedure, "These vials", .yes, .no, "be contained within a shatter proof external container (e.g., metal can)", [], (.fact "be contained within a shatter proof external container (e.g., metal can)"), .review, 255906⟩,
  -- (4) Debris from explosions shall be packaged within Kapak bags or metal cans within Kapak bags.
  ⟨.duty, "Debris from explosions", .yes, .no, "be packaged within Kapak bags or metal cans within Kapak bags", [], (.fact "be packaged within Kapak bags or metal cans within Kapak bags"), .review, 255907⟩,
  -- (5) Chemical reaction bombs shall be maintained in sealed plastic pouches (e.g., Kapak bags).
  ⟨.duty, "Chemical reaction bombs", .yes, .no, "be maintained in sealed plastic pouches (e.g., Kapak bags)", [], (.fact "be maintained in sealed plastic pouches (e.g., Kapak bags)"), .review, 255908⟩,
  -- (6) Explosive powders shall be maintained in static free bags.
  ⟨.duty, "Explosive powders", .yes, .no, "be maintained in static free bags", [], (.fact "be maintained in static free bags"), .review, 255909⟩,
  -- (7) Device components shall be placed into unused envelopes such as a manila envelope.
  ⟨.duty, "Device components", .yes, .no, "be placed into unused envelopes such as a manila envelope", [], (.fact "be placed into unused envelopes such as a manila envelope"), .review, 255910⟩,
  -- (8) Gunshot residue sampling vials shall be sealed in plastic pouches (e.g., Kapak bags) or within paper envelopes
  ⟨.duty, "Gunshot residue sampling vials", .yes, .no, "be sealed in plastic pouches (e.g., Kapak bags) or within paper envelopes", [], (.fact "be sealed in plastic pouches (e.g., Kapak bags) or within paper envelopes"), .review, 255911⟩
]
def art14382 : Article := ⟨14382,"515 CMR 7.09",art14382p0⟩

-- 515 CMR 7.10 https://www.mass.gov/regulations/515-CMR-700-long-term-retention-and-preservation-of-evidence-by-governmental-entities
def art14383p0 : Array Rule := #[
  -- (1) Access to evidence storage areas shall be limited to those personnel designated by the proper authority at the custodial agency.
  ⟨.duty, "Access to evidence storage areas", .yes, .no, "be limited to those personnel designated by the proper authority at the custodial agency", [], (.fact "be limited to those personnel designated by the proper authority at the custodial agency"), .review, 255912⟩,
  -- (2) Custodial agencies shall maintain a list of authorized personnel who have access to storage locations and this list shall be easily available, if requested.
  ⟨.duty, "Custodial agencies", (.fact "if requested"), .no, "maintain a list of authorized personnel who have access to storage locations and this list shall be easily available", [], (.fact "maintain a list of authorized personnel who have access to storage locations and this list shall be easily available"), .review, 255913⟩,
  -- (3) Custodial agencies shall document personnel who enter each storage location by means of a manual or electronic log or security system.
  ⟨.duty, "Custodial agencies", .yes, .no, "document personnel who enter each storage location by means of a manual or electronic log or security system", [], (.fact "document personnel who enter each storage location by means of a manual or electronic log or security system"), .review, 255914⟩
]
def art14383 : Article := ⟨14383,"515 CMR 7.10",art14383p0⟩

-- 515 CMR 7.11 https://www.mass.gov/regulations/515-CMR-700-long-term-retention-and-preservation-of-evidence-by-governmental-entities
def art14384p0 : Array Rule := #[
  -- (1) Chain of custody must be maintained when evidence is removed from a secure storage location.
  ⟨.duty, "Chain of custody", (.fact "when evidence is removed from a secure storage location"), .no, "be maintained", [], (.fact "be maintained"), .review, 255915⟩,
  -- The item(s) of evidence transferred, personnel making the transfer, and the new custody location of the evidence must be documented contemporaneously by date.
  ⟨.duty, "The item(s) of evidence transferred, personnel making the transfer, and the new custody location of the evidence", .yes, .no, "be documented contemporaneously by date", [], (.fact "be documented contemporaneously by date"), .review, 255916⟩,
  -- (2) Evidence shall be tracked through a manual log or entered into an electronic tracking system database contemporaneously.
  ⟨.duty, "Evidence", .yes, .no, "be tracked through a manual log or entered into an electronic tracking system database contemporaneously", [], (.fact "be tracked through a manual log or entered into an electronic tracking system database contemporaneously"), .review, 255917⟩
]
def art14384 : Article := ⟨14384,"515 CMR 7.11",art14384p0⟩

-- 515 CMR 7.12 https://www.mass.gov/regulations/515-CMR-700-long-term-retention-and-preservation-of-evidence-by-governmental-entities
def art14385p0 : Array Rule := #[
  -- (1) Security logs indicating access to the evidence shall be maintained and retained for the period of time equivalent to the evidence retention period.
  ⟨.duty, "Security logs indicating access to the evidence", .yes, .no, "be maintained and retained for the period of time equivalent to the evidence retention period", [], (.fact "be maintained and retained for the period of time equivalent to the evidence retention period"), .review, 255918⟩,
  -- (2) Temperature and humidity control logs shall be maintained and retained for the period of time equivalent to the evidence retention period.
  ⟨.duty, "Temperature and humidity control logs", .yes, .no, "be maintained and retained for the period of time equivalent to the evidence retention period", [], (.fact "be maintained and retained for the period of time equivalent to the evidence retention period"), .review, 255919⟩
]
def art14385 : Article := ⟨14385,"515 CMR 7.12",art14385p0⟩

-- 515 CMR 7.13 https://www.mass.gov/regulations/515-CMR-700-long-term-retention-and-preservation-of-evidence-by-governmental-entities
def art14386p0 : Array Rule := #[
  -- (1) Governmental entities shall develop, document, and implement policies and procedures to meet the requirements prescribed by 515 CMR 7.00.
  ⟨.duty, "Governmental entities", .yes, .no, "develop, document, and implement policies and procedures to meet the requirements prescribed by 515 CMR 7.00", [], (.fact "develop, document, and implement policies and procedures to meet the requirements prescribed by 515 CMR 7.00"), .review, 255920⟩,
  -- At a minimum, these policies shall include:
  ⟨.inclusion, "At a minimum, these policies", .yes, .no, "At a minimum, these policies shall include:", [], (.fact "At a minimum, these policies shall include:"), .review, 255921⟩,
  -- (a) a procedure to ensure consistency of the overall evidence storage retention process and
  ⟨.statement, "", .yes, .no, "(a) a procedure to ensure consistency of the overall evidence storage retention process and", [], (.fact "(a) a procedure to ensure consistency of the overall evidence storage retention process and"), .nonoperative, 255922⟩,
  -- (b) a written directive as to the specific storage and packaging instructions for all types of evidence.
  ⟨.statement, "", .yes, .no, "(b) a written directive as to the specific storage and packaging instructions for all types of evidence.", [], (.fact "(b) a written directive as to the specific storage and packaging instructions for all types of evidence."), .nonoperative, 255923⟩,
  -- (2) It is recommended that the Massachusetts State Police Crime Laboratory be consulted when an agency is developing packaging directives or encounters a unique type of evidence or biological material.
  ⟨.statement, "", .yes, .no, "(2) It is recommended that the Massachusetts State Police Crime Laboratory be consulted when an agency is developing packaging directives or encounters a unique type of evidence or biological material.", [], (.fact "(2) It is recommended that the Massachusetts State Police Crime Laboratory be consulted when an agency is developing packaging directives or encounters a unique type of evidence or biological material."), .nonoperative, 255924⟩
]
def art14386 : Article := ⟨14386,"515 CMR 7.13",art14386p0⟩

-- 515 CMR 7.14 https://www.mass.gov/regulations/515-CMR-700-long-term-retention-and-preservation-of-evidence-by-governmental-entities
def art14387p0 : Array Rule := #[
  -- If any article, section, subsection, clause, or phrase of 515 CMR 7.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Department of State Police, or otherwise inoperative, such decision shall not affect the validity of any other article, section, subsection, sentence, clause, or phrase of 515 CMR 7.00.
  ⟨.ban, "section, subsection, clause, or phrase of 515 CMR 7.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Department of State Police, or otherwise inoperative, such decision", (.fact "If any article"), .no, "affect the validity of any other article, section, subsection, sentence, clause, or phrase of 515 CMR 7.00", [], (.fact "affect the validity of any other article, section, subsection, sentence, clause, or phrase of 515 CMR 7.00"), .review, 255925⟩,
  -- REGULATORY AUTHORITY 515 CMR 7.00: M.G.L. c. 278A, § 16(b).
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 515 CMR 7.00: M.G.L. c. 278A, § 16(b).", [], (.fact "REGULATORY AUTHORITY 515 CMR 7.00: M.G.L. c. 278A, § 16(b)."), .nonoperative, 255926⟩
]
def art14387 : Article := ⟨14387,"515 CMR 7.14",art14387p0⟩

-- 515 CMR 8.01 https://www.mass.gov/regulations/515-CMR-800-testing-of-quantity-limited-evidence-within-the-sexual-assault-evidence-collection-kit-pursuant-to-mgl-c-41-ss-97b-12
def art14388p0 : Array Rule := #[
  -- 515 CMR 8.00 shall apply to all sexual assault evidence collection kits submitted to the Massachusetts State Police Crime Laboratory (MSPCL) pursuant to M.G.L. c. 41, § 97B½ for testing.
  ⟨.construction, "515 CMR 8.00", .yes, .no, "apply to all sexual assault evidence collection kits submitted to the Massachusetts State Police Crime Laboratory (MSPCL) pursuant to M.G.L. c. 41, § 97B½ for testing", [], (.fact "apply to all sexual assault evidence collection kits submitted to the Massachusetts State Police Crime Laboratory (MSPCL) pursuant to M.G.L. c. 41, § 97B½ for testing"), .review, 255927⟩,
  -- Pursuant to M.G.L. c. 41, § 97B½(b), the MSPCL shall test all sexual assault evidence collection kits within 30 days of receipt from local law enforcement.
  ⟨.duty, "Pursuant to M.G.L. c. 41, § 97B½(b), the MSPCL", .yes, .no, "test all sexual assault evidence collection kits within 30 days of receipt from local law enforcement", [⟨"within 30 days",.le,30,1,"day"⟩], (.both (.fact "test all sexual assault evidence collection kits") (.quantity "elapsed | within 30 days of receipt from local law enforcement" ⟨"within 30 days",.le,30,1,"day"⟩)), .review, 255928⟩,
  -- 515 CMR 8.00 governs the notification, testing, and the tolling period of quantity limited evidence contained in sexual assault evidence collection evidence kits.
  ⟨.scope, "515 CMR 8.00", .yes, .no, "the notification, testing, and the tolling period of quantity limited evidence contained in sexual assault evidence collection evidence kits", [], (.fact "the notification, testing, and the tolling period of quantity limited evidence contained in sexual assault evidence collection evidence kits"), .review, 255929⟩,
  -- 515 CMR 8.00 shall not apply to evidence other than what is contained within a sexual assault evidence coliection kit.
  ⟨.exceptionRule, "515 CMR 8.00", .yes, (.fact "other than what is contained within a sexual assault evidence coliection kit"), "to evidence", [], (.fact "to evidence"), .review, 255930⟩
]
def art14388 : Article := ⟨14388,"515 CMR 8.01",art14388p0⟩

-- 515 CMR 8.02 https://www.mass.gov/regulations/515-CMR-800-testing-of-quantity-limited-evidence-within-the-sexual-assault-evidence-collection-kit-pursuant-to-mgl-c-41-ss-97b-12
def art14389p0 : Array Rule := #[
  -- As used in 515 CMR 8.00: Exhaustive Testing.
  ⟨.statement, "", .yes, .no, "As used in 515 CMR 8.00: Exhaustive Testing.", [], (.fact "As used in 515 CMR 8.00: Exhaustive Testing."), .nonoperative, 255931⟩,
  -- Testing of a quantity limited item that consumes the entire sample for DNA analysis in order to maximize the potential for obtaining DNA results.
  ⟨.statement, "", .yes, .no, "Testing of a quantity limited item that consumes the entire sample for DNA analysis in order to maximize the potential for obtaining DNA results.", [], (.fact "Testing of a quantity limited item that consumes the entire sample for DNA analysis in order to maximize the potential for obtaining DNA results."), .nonoperative, 255932⟩,
  -- Quantity Limited Evidence (QLIM). An item of evidence is quantity limited when the MSPCL determines that the item's limited quantity will require exhaustive testing during DNA analysis in order to maximize the potential for obtaining DNA results.
  ⟨.definition, "Quantity Limited Evidence (QLIM)", (.fact "when the MSPCL determines that the item's limited quantity will require exhaustive testing during DNA analysis in order to maximize the potential for obtaining DNA results"), .no, "An item of evidence is quantity limited", [], (.fact "An item of evidence is quantity limited"), .review, 255933⟩,
  -- Received. A SAECK is received when the MSPCL is in possession of the physical SAECK and all documentation required to proceed with the forensic examination (e.g., police report or other necessary contextual documentation).
  ⟨.definition, "Received", (.fact "when the MSPCL is in possession of the physical SAECK and all documentation required to proceed with the forensic examination (e.g., police report or other necessary contextual documentation)"), .no, "A SAECK is received", [], (.fact "A SAECK is received"), .review, 255934⟩,
  -- Sexual Assault Evidence Collection Kit (SAECK).
  ⟨.statement, "", .yes, .no, "Sexual Assault Evidence Collection Kit (SAECK).", [], (.fact "Sexual Assault Evidence Collection Kit (SAECK)."), .nonoperative, 255935⟩,
  -- A sealed box containing detailed protocols and materials necessary to conduct a forensic medical sexual assault examination and the forensic evidence collected from a sexual assault survivor.
  ⟨.statement, "", .yes, .no, "A sealed box containing detailed protocols and materials necessary to conduct a forensic medical sexual assault examination and the forensic evidence collected from a sexual assault survivor.", [], (.fact "A sealed box containing detailed protocols and materials necessary to conduct a forensic medical sexual assault examination and the forensic evidence collected from a sexual assault survivor."), .nonoperative, 255936⟩,
  -- Tolled. A SAECK is considered tolled when the most forensically probative item of evidence has been identified as QLIM and would be exhausted by DNA testing, causing a delay in the testing period for a period of time as designated in 515 CMR 8.03.
  ⟨.definition, "Tolled", (.fact "when the most forensically probative item of evidence has been identified as QLIM and would be exhausted by DNA testing, causing a delay in the testing period for a period of time as designated in 515 CMR 8.03"), .no, "A SAECK is considered tolled", [], (.fact "A SAECK is considered tolled"), .review, 255937⟩
]
def art14389 : Article := ⟨14389,"515 CMR 8.02",art14389p0⟩

-- 515 CMR 8.03 https://www.mass.gov/regulations/515-CMR-800-testing-of-quantity-limited-evidence-within-the-sexual-assault-evidence-collection-kit-pursuant-to-mgl-c-41-ss-97b-12
def art14390p0 : Array Rule := #[
  -- (1) When the MSPCL has identified that the most forensically probative item of evidence from a SAECK is quantity limited:
  ⟨.statement, "", .yes, .no, "(1) When the MSPCL has identified that the most forensically probative item of evidence from a SAECK is quantity limited:", [], (.fact "(1) When the MSPCL has identified that the most forensically probative item of evidence from a SAECK is quantity limited:"), .nonoperative, 255938⟩,
  -- (a) The MSPCL will provide the prosecuting attorney's office with jurisdiction over the case or investigation with written notice of the quantity limited sample.
  ⟨.procedure, "The MSPCL", .yes, .no, "provide the prosecuting attorney's office with jurisdiction over the case or investigation with written notice of the quantity limited sample", [], (.fact "provide the prosecuting attorney's office with jurisdiction over the case or investigation with written notice of the quantity limited sample"), .review, 255939⟩,
  -- (b) The notice from the MSPCL to the prosecuting attorney's office will: 1.
  ⟨.procedure, "The notice from the MSPCL to the prosecuting attorney's office", .yes, .no, "1", [], (.fact "1"), .review, 255940⟩,
  -- Inform the prosecuting attorney's office that the selected item(s) of evidence is quantity limited and that DNA testing will consume the raw evidence.
  ⟨.procedure, "Inform the prosecuting attorney's office", (.fact "that the selected item(s) of evidence is quantity limited and that DNA testing"), .no, "consume the raw evidence", [], (.fact "consume the raw evidence"), .review, 255941⟩,
  -- 2. Notify the prosecuting attorney’s office that the statutory period-for testing is being tolled for 30 business days.
  ⟨.statement, "", .yes, .no, "2. Notify the prosecuting attorney’s office that the statutory period-for testing is being tolled for 30 business days.", [], (.fact "2. Notify the prosecuting attorney’s office that the statutory period-for testing is being tolled for 30 business days."), .nonoperative, 255942⟩,
  -- 3. Identify the date on which a response is required.
  ⟨.statement, "", .yes, .no, "3. Identify the date on which a response is required.", [], (.fact "3. Identify the date on which a response is required."), .nonoperative, 255943⟩,
  -- 4. Include all appropriate forms.
  ⟨.inclusion, "4", .yes, .no, "all appropriate forms", [], (.fact "all appropriate forms"), .review, 255944⟩,
  -- (2) Each prosecuting attorney's office shall designate an individual as the point-of-contact who is responsible for receiving notice of quantity limited evidence and notify the MSPCL of the point-of-contact.
  ⟨.duty, "Each prosecuting attorney's office", .yes, .no, "designate an individual as the point-of-contact who is responsible for receiving notice of quantity limited evidence and notify the MSPCL of the point-of-contact", [], (.fact "designate an individual as the point-of-contact who is responsible for receiving notice of quantity limited evidence and notify the MSPCL of the point-of-contact"), .review, 255945⟩,
  -- (3) Testing may proceed when the MSPCL receives a written response from the prosecuting attorney's office with notification of one of the following:
  ⟨.permission, "Testing", (.fact "when the MSPCL receives a written response from the prosecuting attorney's office with notification of one of the following"), .no, "proceed", [], (.fact "proceed"), .review, 255946⟩,
  -- (a) The prosecuting attorney's office authorizes the MSPCL to proceed with exhaustive testing.
  ⟨.statement, "", .yes, .no, "(a) The prosecuting attorney's office authorizes the MSPCL to proceed with exhaustive testing.", [], (.fact "(a) The prosecuting attorney's office authorizes the MSPCL to proceed with exhaustive testing."), .nonoperative, 255947⟩,
  -- Testing will resume when the response to the MSPCL notice is received.
  ⟨.procedure, "Testing", (.fact "when the response to the MSPCL notice is received"), .no, "resume", [], (.fact "resume"), .review, 255948⟩,
  -- (b) The prosecuting attorney's office, defense attorney, or defendant requests or a court orders scientific representation present to observe the DNA testing.
  ⟨.statement, "", .yes, .no, "(b) The prosecuting attorney's office, defense attorney, or defendant requests or a court orders scientific representation present to observe the DNA testing.", [], (.fact "(b) The prosecuting attorney's office, defense attorney, or defendant requests or a court orders scientific representation present to observe the DNA testing."), .nonoperative, 255949⟩,
  -- In such case, the MSPCL will work with the scientific representative to schedule a date on which the scientific representative will be present to observe the DNA testing.
  ⟨.procedure, "In such case, the MSPCL", .yes, .no, "work with the scientific representative to schedule a date on which the scientific representative will be present to observe the DNA testing", [], (.fact "work with the scientific representative to schedule a date on which the scientific representative will be present to observe the DNA testing"), .review, 255950⟩,
  -- Testing will resume on the date scheduled by the MSPCL and the scientific representative for observation of testing.
  ⟨.procedure, "Testing", .yes, .no, "resume on the date scheduled by the MSPCL and the scientific representative for observation of testing", [], (.fact "resume on the date scheduled by the MSPCL and the scientific representative for observation of testing"), .review, 255951⟩,
  -- (4) The statutory time period to test the SAECK will be tolled under the following conditions:
  ⟨.procedure, "The statutory time period to test the SAECK", .yes, .no, "be tolled under the following conditions", [], (.fact "be tolled under the following conditions"), .review, 255952⟩,
  -- (a) The prosecuting attorney's office determines that it is in the interests of justice that testing be halted and notifies the MSPCL of this determination.
  ⟨.statement, "", .yes, .no, "(a) The prosecuting attorney's office determines that it is in the interests of justice that testing be halted and notifies the MSPCL of this determination.", [], (.fact "(a) The prosecuting attorney's office determines that it is in the interests of justice that testing be halted and notifies the MSPCL of this determination."), .nonoperative, 255953⟩,
  -- (b) If the MSPCL does not receive a response from the prosecuting attorney's office by the date set forth in the written notice, the case will be treated as administratively closed by the MSPCL and the QLIM sample will be stored pursuant to M.G.L. c. 41, § 97B.
  ⟨.procedure, "the case", (.fact "If the MSPCL does not receive a response from the prosecuting attorney's office by the date set forth in the written notice"), .no, "be treated as administratively closed by the MSPCL and the QLIM sample will be stored pursuant to M.G.L. c. 41, § 97B", [], (.fact "be treated as administratively closed by the MSPCL and the QLIM sample will be stored pursuant to M.G.L. c. 41, § 97B"), .review, 255954⟩
]
def art14390 : Article := ⟨14390,"515 CMR 8.03",art14390p0⟩

-- 515 CMR 8.04 https://www.mass.gov/regulations/515-CMR-800-testing-of-quantity-limited-evidence-within-the-sexual-assault-evidence-collection-kit-pursuant-to-mgl-c-41-ss-97b-12
def art14391p0 : Array Rule := #[
  -- 5.15 CMR 8.00 shall be reviewed at least annually by the Undersecretary of Forensic Science and Technology, or a designee.
  ⟨.duty, "5.15 CMR 8.00", .yes, .no, "be reviewed at least annually by the Undersecretary of Forensic Science and Technology, or a designee", [], (.fact "be reviewed at least annually by the Undersecretary of Forensic Science and Technology, or a designee"), .review, 255955⟩
]
def art14391 : Article := ⟨14391,"515 CMR 8.04",art14391p0⟩

-- 515 CMR 8.05 https://www.mass.gov/regulations/515-CMR-800-testing-of-quantity-limited-evidence-within-the-sexual-assault-evidence-collection-kit-pursuant-to-mgl-c-41-ss-97b-12
def art14392p0 : Array Rule := #[
  -- If any article, section, subsection, clause, or phrase of 515 CMR 8.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Department of State Police, or otherwise inoperative, such decision shall not affect the validity of any other article, section, subsection, sentence, clause, or phrase of 515 CMR 8.00.
  ⟨.ban, "section, subsection, clause, or phrase of 515 CMR 8.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Department of State Police, or otherwise inoperative, such decision", (.fact "If any article"), .no, "affect the validity of any other article, section, subsection, sentence, clause, or phrase of 515 CMR 8.00", [], (.fact "affect the validity of any other article, section, subsection, sentence, clause, or phrase of 515 CMR 8.00"), .review, 255956⟩,
  -- REGULATORY AUTHORITY 515 CMR 8.00: M.G.L. c. 41, § 97B½.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 515 CMR 8.00: M.G.L. c. 41, § 97B½.", [], (.fact "REGULATORY AUTHORITY 515 CMR 8.00: M.G.L. c. 41, § 97B½."), .nonoperative, 255957⟩
]
def art14392 : Article := ⟨14392,"515 CMR 8.05",art14392p0⟩

-- 515 CMR 9.01 https://www.mass.gov/regulations/515-CMR-900-promotional-process-for-rank-of-major
def art14393p0 : Array Rule := #[
  -- (1) Purpose. The purpose of 515 CMR 9.00 is to establish a process for promotion to the rank of Major.
  ⟨.purpose, "Purpose. The", .yes, .no, "515 CMR 9.00 is to establish a process for promotion to the rank of Major", [], (.fact "515 CMR 9.00 is to establish a process for promotion to the rank of Major"), .review, 255958⟩,
  -- (2) Scope. 515 CMR 9.00 applies to all Captains, as defined by M.G.L. c. 22C, § 26A and Article 4 of the Massachusetts State Police Rules and Regulations, who seek promotion to the rank of Major.
  ⟨.scope, "Scope. 515 CMR 9.00", .yes, .no, "all Captains, as defined by M.G.L. c. 22C, § 26A and Article 4 of the Massachusetts State Police Rules and Regulations, who seek promotion to the rank of Major", [], (.fact "all Captains, as defined by M.G.L. c. 22C, § 26A and Article 4 of the Massachusetts State Police Rules and Regulations, who seek promotion to the rank of Major"), .review, 255959⟩,
  -- 9:02: Eligibility A member of the Department is eligible for consideration for promotion to the rank of Major if the member has attained the rank of Captain and has at least 15 years of service as a uniformed member.
  ⟨.right, "9:02: Eligibility A member of the Department", (.fact "if the member has attained the rank of Captain and has at least 15 years of service as a uniformed member"), .no, "for consideration for promotion to the rank of Major", [⟨"at least 15 years",.ge,15,1,"year"⟩], (.fact "for consideration for promotion to the rank of Major"), .review, 255960⟩,
  -- A member shall not be eligible for promotion if the member is under active investigation for violating the Department's Rules and Regulations for serious misconduct as defined by Department General Order ADM-15 - Office of Professional Integrity and Accountability Investigations unless the Colonel exercises their discretion and determines that the member should be eligible for promotion notwithstanding the active investigation.
  ⟨.ban, "A member", (.fact "if the member is under active investigation for violating the Department's Rules and Regulations for serious misconduct as defined by Department General Order ADM-15 - Office of Professional Integrity and Accountability Investigations unless the Colonel exercises their discretion and determines that the member should be eligible for promotion notwithstanding the active investigation"), .no, "be eligible for promotion", [], (.fact "be eligible for promotion"), .review, 255961⟩,
  -- If the Colonel makes such a determination, the Colonel shall document in a written memorandum the reasons for that determination, which shall become part of a file maintained by the Office of the Superintendent.
  ⟨.duty, "the Colonel", (.fact "If the Colonel makes such a determination"), .no, "document in a written memorandum the reasons for that determination, which shall become part of a file maintained by the Office of the Superintendent", [], (.fact "document in a written memorandum the reasons for that determination, which shall become part of a file maintained by the Office of the Superintendent"), .review, 255962⟩,
  -- Otherwise, the member shall be eligible for consideration for promotion once an investigation into allegations of serious misconduct is formallyclosed, the member is subsequentlydetermined to be in good standing with the Massachusetts Police Officer Standards and Training (POST) Commission, and the member has satisfied any Department disciplinary requirements.
  ⟨.duty, "Otherwise, the member", .yes, .no, "be eligible for consideration for promotion once an investigation into allegations of serious misconduct is formallyclosed, the member is subsequentlydetermined to be in good standing with the Massachusetts Police Officer Standards and Training (POST) Commission, and the member has satisfied any Department disciplinary requirements", [], (.fact "be eligible for consideration for promotion once an investigation into allegations of serious misconduct is formallyclosed, the member is subsequentlydetermined to be in good standing with the Massachusetts Police Officer Standards and Training (POST) Commission, and the member has satisfied any Department disciplinary requirements"), .review, 255963⟩,
  -- If the investigation into allegations of serious misconduct results in a finding of "Unfounded" or "Exonerated" and the member is subsequently promoted, the promotion and pay grade will be retroactive to the date they should have been promoted had the underlying allegations not been made.
  ⟨.procedure, "the promotion and pay grade", (.fact "If the investigation into allegations of serious misconduct results in a finding of \"Unfounded\" or \"Exonerated\" and the member is subsequently promoted"), .no, "be retroactive to the date they should have been promoted had the underlying allegations not been made", [], (.fact "be retroactive to the date they should have been promoted had the underlying allegations not been made"), .review, 255964⟩
]
def art14393 : Article := ⟨14393,"515 CMR 9.01",art14393p0⟩

-- 515 CMR 9.02 https://www.mass.gov/regulations/515-CMR-900-promotional-process-for-rank-of-major
def art14394p0 : Array Rule := #[
  -- 9.03: Selection Process
  ⟨.statement, "", .yes, .no, "9.03: Selection Process", [], (.fact "9.03: Selection Process"), .nonoperative, 255965⟩
]
def art14394 : Article := ⟨14394,"515 CMR 9.02",art14394p0⟩

-- 515 CMR 9.03 https://www.mass.gov/regulations/515-CMR-900-promotional-process-for-rank-of-major
def art14395p0 : Array Rule := #[
  -- The Colonel may establish a selection process for the rank of Major, which may include a Promotional Selection Committee.
  ⟨.permission, "The Colonel", .yes, .no, "establish a selection process for the rank of Major, which may include a Promotional Selection Committee", [], (.fact "establish a selection process for the rank of Major, which may include a Promotional Selection Committee"), .review, 255966⟩,
  -- If assembled by the Colonel, the Promotional Selection Committee shall present for the Colonel’s consideration a minimum of three members for each available position.
  ⟨.duty, "the Promotional Selection Committee", (.fact "If assembled by the Colonel"), .no, "present for the Colonel’s consideration a minimum of three members for each available position", [], (.fact "present for the Colonel’s consideration a minimum of three members for each available position"), .draft, 255967⟩,
  -- When evaluating candidates for promotion to the rank of Major, the Colonel shall consider the recommendations from the Promotional Selection Committee, and the members’ demonstration of leadership attributes, employment history inside and outside of the Department, disciplinary history, professional development, and other criteria the Colonel reasonably concludes, in consultation with the Committee, are related to the performance of the job of Major.
  ⟨.duty, "the Colonel", (.fact "When evaluating candidates for promotion to the rank of Major"), .no, "consider the recommendations from the Promotional Selection Committee, and the members’ demonstration of leadership attributes, employment history inside and outside of the Department, disciplinary history, professional development, and other criteria the Colonel reasonably concludes, in consultation with the Committee, are related to the performance of the job of Major", [], (.fact "consider the recommendations from the Promotional Selection Committee, and the members’ demonstration of leadership attributes, employment history inside and outside of the Department, disciplinary history, professional development, and other criteria the Colonel reasonably concludes, in consultation with the Committee, are related to the performance of the job of Major"), .review, 255968⟩,
  -- REGULATORY AUTHORITY: 515 CMR 9.00: M.G.L. c. 22C, § 27.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY: 515 CMR 9.00: M.G.L. c. 22C, § 27.", [], (.fact "REGULATORY AUTHORITY: 515 CMR 9.00: M.G.L. c. 22C, § 27."), .nonoperative, 255969⟩,
  -- (Mass. Register #1558, 10/10/2025)
  ⟨.statement, "", .yes, .no, "(Mass. Register #1558, 10/10/2025)", [], (.fact "(Mass. Register #1558, 10/10/2025)"), .nonoperative, 255970⟩
]
def art14395 : Article := ⟨14395,"515 CMR 9.03",art14395p0⟩

-- 520 CMR 1.01 https://www.mass.gov/regulations/520-CMR-100-enforcement-of-civil-fines
def art14396p0 : Array Rule := #[
  -- (1) Purpose and Scope. (a) The purpose of 520 CMR 1.00 is to establish reasonable standards for the issuance of civil fines pursuant to M.G.L. c. 22, § 22 by authorized personnel of the Department.
  ⟨.purpose, "Purpose and Scope. (a) The", .yes, .no, "520 CMR 1.00 is to establish reasonable standards for the issuance of civil fines pursuant to M.G.L. c. 22, § 22 by authorized personnel of the Department", [], (.fact "520 CMR 1.00 is to establish reasonable standards for the issuance of civil fines pursuant to M.G.L. c. 22, § 22 by authorized personnel of the Department"), .review, 255971⟩,
  -- (b) 520 CMR 1.00 does not apply to fines issued for the operation of an elevator with an expired certificate pursuant to M.G.L. c. 143, § 65 and 520 CMR 16.00: Enforcement of Civil Fines for Expired Elevator Certificates.
  ⟨.exceptionRule, "520 CMR 1.00", .yes, .no, "fines issued for the operation of an elevator with an expired certificate pursuant to M.G.L. c. 143, § 65 and 520 CMR 16.00: Enforcement of Civil Fines for Expired Elevator Certificates", [], (.fact "fines issued for the operation of an elevator with an expired certificate pursuant to M.G.L. c. 143, § 65 and 520 CMR 16.00: Enforcement of Civil Fines for Expired Elevator Certificates"), .review, 255972⟩,
  -- (2) Definitions. Board. The Board of Elevator Regulations.
  ⟨.statement, "", .yes, .no, "(2) Definitions. Board. The Board of Elevator Regulations.", [], (.fact "(2) Definitions. Board. The Board of Elevator Regulations."), .nonoperative, 255973⟩,
  -- Commissioner. The Commissioner of the Department of Public Safety.
  ⟨.definition, "Commissioner", .yes, .no, "The Commissioner of the Department of Public Safety", [], (.fact "The Commissioner of the Department of Public Safety"), .review, 255974⟩,
  -- Department. The Department of Public Safety.
  ⟨.definition, "Department", .yes, .no, "The Department of Public Safety", [], (.fact "The Department of Public Safety"), .review, 255975⟩,
  -- Elevator. Moving stairways, dumbwaiters, moving walks, material lifts, wheelchair lifts, automatic people movers, vertical reciprocating conveyors, orchestra lifts, car lifts, and other associated devices, within the elevator industry recognized by the Board of Elevator Regulations except inclined stair lifts located and installed in residential homes.
  ⟨.statement, "", .yes, .no, "Elevator. Moving stairways, dumbwaiters, moving walks, material lifts, wheelchair lifts, automatic people movers, vertical reciprocating conveyors, orchestra lifts, car lifts, and other associated devices, within the elevator industry recognized by the Board of Elevator Regulations except inclined stair lifts located and installed in residential homes.", [], (.fact "Elevator. Moving stairways, dumbwaiters, moving walks, material lifts, wheelchair lifts, automatic people movers, vertical reciprocating conveyors, orchestra lifts, car lifts, and other associated devices, within the elevator industry recognized by the Board of Elevator Regulations except inclined stair lifts located and installed in residential homes."), .nonoperative, 255976⟩,
  -- Security System. Wires, conduits, apparatus, devices, fixtures, or other appliances installed and interconnected electrically or electronically to permit access control, proprietary signalling, surveillance and the detection of burglary, intrusion, holdup, or other conditions requiring response or the transmission of signals or audible alarms.
  ⟨.statement, "", .yes, .no, "Security System. Wires, conduits, apparatus, devices, fixtures, or other appliances installed and interconnected electrically or electronically to permit access control, proprietary signalling, surveillance and the detection of burglary, intrusion, holdup, or other conditions requiring response or the transmission of signals or audible alarms.", [], (.fact "Security System. Wires, conduits, apparatus, devices, fixtures, or other appliances installed and interconnected electrically or electronically to permit access control, proprietary signalling, surveillance and the detection of burglary, intrusion, holdup, or other conditions requiring response or the transmission of signals or audible alarms."), .nonoperative, 255977⟩
]
def art14396 : Article := ⟨14396,"520 CMR 1.01",art14396p0⟩

-- 520 CMR 1.02 https://www.mass.gov/regulations/520-CMR-100-enforcement-of-civil-fines
def art14397p0 : Array Rule := #[
  -- (1) 520 CMR 1.02 establishes the standards for the assessment of fines pursuant to M.G.L. c. 22, § 22.
  ⟨.purpose, "520 CMR 1.02", .yes, .no, "the standards for the assessment of fines pursuant to M.G.L. c. 22, § 22", [], (.fact "the standards for the assessment of fines pursuant to M.G.L. c. 22, § 22"), .review, 255978⟩,
  -- (2) The Commissioner or the Commissioner's designee and such other person as may be specifically authorized may issue a written notice of violation, which shall be a written warning or a citation to assess civil monetary fines of not more than $5,000.
  ⟨.permission, "The Commissioner or the Commissioner's designee and such other person as", .yes, .no, "be specifically authorized may issue a written notice of violation, which shall be a written warning or a citation to assess civil monetary fines of not more than $5,000", [⟨"not more than $5,000",.le,5000,1,"dollar"⟩], (.fact "be specifically authorized may issue a written notice of violation, which shall be a written warning or a citation to assess civil monetary fines of not more than $5,000"), .review, 255979⟩,
  -- A fine may be imposed for any of the violations identified as follows:
  ⟨.permission, "A fine", .yes, .no, "be imposed for any of the violations identified as follows", [], (.fact "be imposed for any of the violations identified as follows"), .review, 255980⟩,
  -- (a) Architectural Access Board. 1. Authorized individuals who may issue a warning or citation under 520 CMR 1.02(2)(a) are limited to the Commissioner, the Commissioner's designee, an inspector assigned to the building division, or a designee of the Architectural Access Board.
  ⟨.permission, "Architectural Access Board. 1. Authorized individuals", (.fact "who"), .no, "issue a warning or citation under 520 CMR 1.02(2)(a) are limited to the Commissioner, the Commissioner's designee, an inspector assigned to the building division, or a designee of the Architectural Access Board", [], (.fact "issue a warning or citation under 520 CMR 1.02(2)(a) are limited to the Commissioner, the Commissioner's designee, an inspector assigned to the building division, or a designee of the Architectural Access Board"), .review, 255981⟩,
  -- 2. Violations under 520 CMR 1.02(2)(a) include: a.
  ⟨.inclusion, "2. Violations under 520 CMR 1.02(2)(a)", .yes, .no, "a", [], (.fact "a"), .review, 255982⟩,
  -- Any violation of 521 CMR; and b. Any other violations of M.G.L. c. 22, § 13A.
  ⟨.statement, "", .yes, .no, "Any violation of 521 CMR; and b. Any other violations of M.G.L. c. 22, § 13A.", [], (.fact "Any violation of 521 CMR; and b. Any other violations of M.G.L. c. 22, § 13A."), .nonoperative, 255983⟩,
  -- (b) Public Warehouses. 1. Authorized individuals who may issue a warning or citation under 520 CMR 1.02(2)(b) are limited to the Commissioner or the Commissioner's designee.
  ⟨.permission, "Public Warehouses. 1. Authorized individuals", (.fact "who"), .no, "issue a warning or citation under 520 CMR 1.02(2)(b) are limited to the Commissioner or the Commissioner's designee", [], (.fact "issue a warning or citation under 520 CMR 1.02(2)(b) are limited to the Commissioner or the Commissioner's designee"), .review, 255984⟩,
  -- 2. Violations under 520 CMR 1.02(2)(b) include: a.
  ⟨.inclusion, "2. Violations under 520 CMR 1.02(2)(b)", .yes, .no, "a", [], (.fact "a"), .review, 255985⟩,
  -- Maintaining a public warehouse without a license;
  ⟨.statement, "", .yes, .no, "Maintaining a public warehouse without a license;", [], (.fact "Maintaining a public warehouse without a license;"), .nonoperative, 255986⟩,
  -- b. Disposing of receipt after attachment;
  ⟨.statement, "", .yes, .no, "b. Disposing of receipt after attachment;", [], (.fact "b. Disposing of receipt after attachment;"), .nonoperative, 255987⟩,
  -- and c. Any other violations of M.G.L. c. 105, § 1, 2, or 64.
  ⟨.statement, "", .yes, .no, "and c. Any other violations of M.G.L. c. 105, § 1, 2, or 64.", [], (.fact "and c. Any other violations of M.G.L. c. 105, § 1, 2, or 64."), .nonoperative, 255988⟩,
  -- (MA REG. # 1293, Dated 8-14-15) (c) Amusements.
  ⟨.statement, "", .yes, .no, "(MA REG. # 1293, Dated 8-14-15) (c) Amusements.", [], (.fact "(MA REG. # 1293, Dated 8-14-15) (c) Amusements."), .nonoperative, 255989⟩,
  -- 1. Authorized individuals who may issue a warning or citation under 520 CMR 1.02(2)(c) are limited to the Commissioner, the Commissioner's designee, or an inspector assigned to the building division or the engineering division.
  ⟨.permission, "1. Authorized individuals", (.fact "who"), .no, "issue a warning or citation under 520 CMR 1.02(2)(c) are limited to the Commissioner, the Commissioner's designee, or an inspector assigned to the building division or the engineering division", [], (.fact "issue a warning or citation under 520 CMR 1.02(2)(c) are limited to the Commissioner, the Commissioner's designee, or an inspector assigned to the building division or the engineering division"), .review, 255990⟩,
  -- 2. Violations under 520 CMR 1.02(2)(c) include: a.
  ⟨.inclusion, "2. Violations under 520 CMR 1.02(2)(c)", .yes, .no, "a", [], (.fact "a"), .review, 255991⟩,
  -- Any violation of 520 CMR 5.00: Amusement Devices;
  ⟨.statement, "", .yes, .no, "Any violation of 520 CMR 5.00: Amusement Devices;", [], (.fact "Any violation of 520 CMR 5.00: Amusement Devices;"), .nonoperative, 255992⟩,
  -- b. Operation or installation of an amusement device without a permit or license;
  ⟨.statement, "", .yes, .no, "b. Operation or installation of an amusement device without a permit or license;", [], (.fact "b. Operation or installation of an amusement device without a permit or license;"), .nonoperative, 255993⟩,
  -- c. Operation of an amusement device without having provided to the Commissioner a certificate of examination and proof of liability insurance;
  ⟨.statement, "", .yes, .no, "c. Operation of an amusement device without having provided to the Commissioner a certificate of examination and proof of liability insurance;", [], (.fact "c. Operation of an amusement device without having provided to the Commissioner a certificate of examination and proof of liability insurance;"), .nonoperative, 255994⟩,
  -- d. Failure to notify the Commissioner of the location and dates of a traveling carnival;
  ⟨.statement, "", .yes, .no, "d. Failure to notify the Commissioner of the location and dates of a traveling carnival;", [], (.fact "d. Failure to notify the Commissioner of the location and dates of a traveling carnival;"), .nonoperative, 255995⟩,
  -- e. Continuing to operate an amusement device following an injury reportable to the Commissioner without completing all necessary repairs to the satisfaction of the Commissioner;
  ⟨.statement, "", .yes, .no, "e. Continuing to operate an amusement device following an injury reportable to the Commissioner without completing all necessary repairs to the satisfaction of the Commissioner;", [], (.fact "e. Continuing to operate an amusement device following an injury reportable to the Commissioner without completing all necessary repairs to the satisfaction of the Commissioner;"), .nonoperative, 255996⟩,
  -- f. Failure to pay the required fee for investigation following a reportable incident;
  ⟨.statement, "", .yes, .no, "f. Failure to pay the required fee for investigation following a reportable incident;", [], (.fact "f. Failure to pay the required fee for investigation following a reportable incident;"), .nonoperative, 255997⟩,
  -- g. Failure to notify the Commissioner or the Commissioner's designee of a reportable injury;
  ⟨.statement, "", .yes, .no, "g. Failure to notify the Commissioner or the Commissioner's designee of a reportable injury;", [], (.fact "g. Failure to notify the Commissioner or the Commissioner's designee of a reportable injury;"), .nonoperative, 255998⟩,
  -- h. Failure to notify the Commissioner or to close a device following cancellation or expiration of insurance;
  ⟨.statement, "", .yes, .no, "h. Failure to notify the Commissioner or to close a device following cancellation or expiration of insurance;", [], (.fact "h. Failure to notify the Commissioner or to close a device following cancellation or expiration of insurance;"), .nonoperative, 255999⟩,
  -- i. Failure to display on an applicable amusement device procedures for braking and allowing the amusement device to come to a safe stop;
  ⟨.statement, "", .yes, .no, "i. Failure to display on an applicable amusement device procedures for braking and allowing the amusement device to come to a safe stop;", [], (.fact "i. Failure to display on an applicable amusement device procedures for braking and allowing the amusement device to come to a safe stop;"), .nonoperative, 256000⟩,
  -- j. Failure to maintain records; k.
  ⟨.statement, "", .yes, .no, "j. Failure to maintain records; k.", [], (.fact "j. Failure to maintain records; k."), .nonoperative, 256001⟩
]
def art14397p1 : Array Rule := #[
  -- Failure to obtain or conduct an inspection;
  ⟨.statement, "", .yes, .no, "Failure to obtain or conduct an inspection;", [], (.fact "Failure to obtain or conduct an inspection;"), .nonoperative, 256002⟩,
  -- l. Failure to maintain permanent and extensive training, inspection and maintenance policies relative to routine and emergency safety;
  ⟨.statement, "", .yes, .no, "l. Failure to maintain permanent and extensive training, inspection and maintenance policies relative to routine and emergency safety;", [], (.fact "l. Failure to maintain permanent and extensive training, inspection and maintenance policies relative to routine and emergency safety;"), .nonoperative, 256003⟩,
  -- m. Failure of an amusement park to employ emergency personnel or ambulance services;
  ⟨.statement, "", .yes, .no, "m. Failure of an amusement park to employ emergency personnel or ambulance services;", [], (.fact "m. Failure of an amusement park to employ emergency personnel or ambulance services;"), .nonoperative, 256004⟩,
  -- n. Failure to employ a Certified Maintenance Mechanic certified by the Commissioner to oversee operation, maintenance and inspection of amusement devices;
  ⟨.statement, "", .yes, .no, "n. Failure to employ a Certified Maintenance Mechanic certified by the Commissioner to oversee operation, maintenance and inspection of amusement devices;", [], (.fact "n. Failure to employ a Certified Maintenance Mechanic certified by the Commissioner to oversee operation, maintenance and inspection of amusement devices;"), .nonoperative, 256005⟩,
  -- o. Operation of a ride by a minor;
  ⟨.statement, "", .yes, .no, "o. Operation of a ride by a minor;", [], (.fact "o. Operation of a ride by a minor;"), .nonoperative, 256006⟩,
  -- p. Failure to maintain a drug and alcohol policy;
  ⟨.statement, "", .yes, .no, "p. Failure to maintain a drug and alcohol policy;", [], (.fact "p. Failure to maintain a drug and alcohol policy;"), .nonoperative, 256007⟩,
  -- and q. Any other violations of M.G.L. c. 140, § 205A.
  ⟨.statement, "", .yes, .no, "and q. Any other violations of M.G.L. c. 140, § 205A.", [], (.fact "and q. Any other violations of M.G.L. c. 140, § 205A."), .nonoperative, 256008⟩,
  -- (d) Building Division. 1. Authorized individuals who may issue a warning or citation under 520 CMR 1.02(2)(d) are limited to the Commissioner, the Commissioner's designee, or an inspector assigned to the building division of the Department.
  ⟨.permission, "Building Division. 1. Authorized individuals", (.fact "who"), .no, "issue a warning or citation under 520 CMR 1.02(2)(d) are limited to the Commissioner, the Commissioner's designee, or an inspector assigned to the building division of the Department", [], (.fact "issue a warning or citation under 520 CMR 1.02(2)(d) are limited to the Commissioner, the Commissioner's designee, or an inspector assigned to the building division of the Department"), .review, 256009⟩,
  -- 2. Violations under 520 CMR 1.02(2)(d) include: a.
  ⟨.inclusion, "2. Violations under 520 CMR 1.02(2)(d)", .yes, .no, "a", [], (.fact "a"), .review, 256010⟩,
  -- Performing construction supervising without possessing a valid construction supervisor license;
  ⟨.statement, "", .yes, .no, "Performing construction supervising without possessing a valid construction supervisor license;", [], (.fact "Performing construction supervising without possessing a valid construction supervisor license;"), .nonoperative, 256011⟩,
  -- b. Failure of construction supervisor license holder to supervise work;
  ⟨.statement, "", .yes, .no, "b. Failure of construction supervisor license holder to supervise work;", [], (.fact "b. Failure of construction supervisor license holder to supervise work;"), .nonoperative, 256012⟩,
  -- c. Failure of construction supervisor license holder to produce his license at a job site;
  ⟨.statement, "", .yes, .no, "c. Failure of construction supervisor license holder to produce his license at a job site;", [], (.fact "c. Failure of construction supervisor license holder to produce his license at a job site;"), .nonoperative, 256013⟩,
  -- d. Failure of construction supervisor license holder to notify the building official of violations;
  ⟨.statement, "", .yes, .no, "d. Failure of construction supervisor license holder to notify the building official of violations;", [], (.fact "d. Failure of construction supervisor license holder to notify the building official of violations;"), .nonoperative, 256014⟩,
  -- e. Noncompliance with notice requirements regarding an unsafe structure;
  ⟨.statement, "", .yes, .no, "e. Noncompliance with notice requirements regarding an unsafe structure;", [], (.fact "e. Noncompliance with notice requirements regarding an unsafe structure;"), .nonoperative, 256015⟩,
  -- f. Hindering an inspector from entering a building or enclosure;
  ⟨.statement, "", .yes, .no, "f. Hindering an inspector from entering a building or enclosure;", [], (.fact "f. Hindering an inspector from entering a building or enclosure;"), .nonoperative, 256016⟩,
  -- g. Knowingly selling, fabricating, assembling, glazing, installing, consenting or causing to be installed glazing materials other than safety glazing materials in, or for use in, any hazardous location;
  ⟨.statement, "", .yes, .no, "g. Knowingly selling, fabricating, assembling, glazing, installing, consenting or causing to be installed glazing materials other than safety glazing materials in, or for use in, any hazardous location;", [], (.fact "g. Knowingly selling, fabricating, assembling, glazing, installing, consenting or causing to be installed glazing materials other than safety glazing materials in, or for use in, any hazardous location;"), .nonoperative, 256017⟩,
  -- and h. Any other violations of 780 CMR 110.R.5: Licensing of Construction Supervisors or M.G.L. c. 143, § 3V, 9, or 50.
  ⟨.statement, "", .yes, .no, "and h. Any other violations of 780 CMR 110.R.5: Licensing of Construction Supervisors or M.G.L. c. 143, § 3V, 9, or 50.", [], (.fact "and h. Any other violations of 780 CMR 110.R.5: Licensing of Construction Supervisors or M.G.L. c. 143, § 3V, 9, or 50."), .nonoperative, 256018⟩,
  -- (e) Elevator. 1. Authorized individuals who may issue a warning or citation under 520 CMR 1.02(2)(e) are limited to the Commissioner, the Commissioner's designee, or an inspector assigned to the elevator division of the Department.
  ⟨.permission, "Elevator. 1. Authorized individuals", (.fact "who"), .no, "issue a warning or citation under 520 CMR 1.02(2)(e) are limited to the Commissioner, the Commissioner's designee, or an inspector assigned to the elevator division of the Department", [], (.fact "issue a warning or citation under 520 CMR 1.02(2)(e) are limited to the Commissioner, the Commissioner's designee, or an inspector assigned to the elevator division of the Department"), .review, 256019⟩,
  -- 2. Violations under 520 CMR 1.02(2)(e) include: a.
  ⟨.inclusion, "2. Violations under 520 CMR 1.02(2)(e)", .yes, .no, "a", [], (.fact "a"), .review, 256020⟩,
  -- Failure to obtain a permit; b. Failure to pay the required inspection fee;
  ⟨.statement, "", .yes, .no, "Failure to obtain a permit; b. Failure to pay the required inspection fee;", [], (.fact "Failure to obtain a permit; b. Failure to pay the required inspection fee;"), .nonoperative, 256021⟩,
  -- c. Failure to arrange annual inspection;
  ⟨.statement, "", .yes, .no, "c. Failure to arrange annual inspection;", [], (.fact "c. Failure to arrange annual inspection;"), .nonoperative, 256022⟩,
  -- d. Failure to post certificate of inspection;
  ⟨.statement, "", .yes, .no, "d. Failure to post certificate of inspection;", [], (.fact "d. Failure to post certificate of inspection;"), .nonoperative, 256023⟩,
  -- e. Operating elevator after receiving notice of unsafe condition or removing notice of unsafe conditions;
  ⟨.statement, "", .yes, .no, "e. Operating elevator after receiving notice of unsafe condition or removing notice of unsafe conditions;", [], (.fact "e. Operating elevator after receiving notice of unsafe condition or removing notice of unsafe conditions;"), .nonoperative, 256024⟩,
  -- f. Failure to report unsafe conditions and/or accident;
  ⟨.statement, "", .yes, .no, "f. Failure to report unsafe conditions and/or accident;", [], (.fact "f. Failure to report unsafe conditions and/or accident;"), .nonoperative, 256025⟩
]
def art14397p2 : Array Rule := #[
  -- g. Working without a license; and h.
  ⟨.statement, "", .yes, .no, "g. Working without a license; and h.", [], (.fact "g. Working without a license; and h."), .nonoperative, 256026⟩,
  -- Any other violations of M.G.L. c. 143, § 65, 71, or 71D.
  ⟨.statement, "", .yes, .no, "Any other violations of M.G.L. c. 143, § 65, 71, or 71D.", [], (.fact "Any other violations of M.G.L. c. 143, § 65, 71, or 71D."), .nonoperative, 256027⟩,
  -- 3. Authorized individuals issuing a citation for failure to arrange for annual inspection, may not also cite an owner or operator under 520 CMR 16.00: Enforcement of Civil Fines for Expired Elevator Certificates for the same unit.
  ⟨.ban, "3. Authorized individuals issuing a citation for failure to arrange for annual inspection", .yes, .no, "also cite an owner or operator under 520 CMR 16.00: Enforcement of Civil Fines for Expired Elevator Certificates for the same unit", [], (.fact "also cite an owner or operator under 520 CMR 16.00: Enforcement of Civil Fines for Expired Elevator Certificates for the same unit"), .review, 256028⟩,
  -- (f) Engineering. 1. Authorized individuals who may issue a warning or citation under 520 CMR 1.02(2)(f) are limited to the Commissioner, the Commissioner's designee, or an inspector assigned to the engineering division of the Department.
  ⟨.permission, "Engineering. 1. Authorized individuals", (.fact "who"), .no, "issue a warning or citation under 520 CMR 1.02(2)(f) are limited to the Commissioner, the Commissioner's designee, or an inspector assigned to the engineering division of the Department", [], (.fact "issue a warning or citation under 520 CMR 1.02(2)(f) are limited to the Commissioner, the Commissioner's designee, or an inspector assigned to the engineering division of the Department"), .review, 256029⟩,
  -- 2. Violations under 520 CMR 1.02(2)(f) include: a.
  ⟨.inclusion, "2. Violations under 520 CMR 1.02(2)(f)", .yes, .no, "a", [], (.fact "a"), .review, 256030⟩,
  -- Any violation of 520 CMR 6.00: Hoisting Machinery;
  ⟨.statement, "", .yes, .no, "Any violation of 520 CMR 6.00: Hoisting Machinery;", [], (.fact "Any violation of 520 CMR 6.00: Hoisting Machinery;"), .nonoperative, 256031⟩,
  -- b. Operation of hoisting machinery without a license;
  ⟨.statement, "", .yes, .no, "b. Operation of hoisting machinery without a license;", [], (.fact "b. Operation of hoisting machinery without a license;"), .nonoperative, 256032⟩,
  -- c. Allowing an unlicensed person to operate hoisting machinery;
  ⟨.statement, "", .yes, .no, "c. Allowing an unlicensed person to operate hoisting machinery;", [], (.fact "c. Allowing an unlicensed person to operate hoisting machinery;"), .nonoperative, 256033⟩,
  -- d. Having charge of or operation of a steam boiler or engine or its appurtenances without a license;
  ⟨.statement, "", .yes, .no, "d. Having charge of or operation of a steam boiler or engine or its appurtenances without a license;", [], (.fact "d. Having charge of or operation of a steam boiler or engine or its appurtenances without a license;"), .nonoperative, 256034⟩,
  -- e. Failure to engage in periodic attendance of a boiler or engine of nine to 250 horsepower in the aggregate;
  ⟨.statement, "", .yes, .no, "e. Failure to engage in periodic attendance of a boiler or engine of nine to 250 horsepower in the aggregate;", [], (.fact "e. Failure to engage in periodic attendance of a boiler or engine of nine to 250 horsepower in the aggregate;"), .nonoperative, 256035⟩,
  -- f. Failure to engage in noncontinuous attendance of a boiler or engine of 251 to 500 horsepower in the aggregate;
  ⟨.statement, "", .yes, .no, "f. Failure to engage in noncontinuous attendance of a boiler or engine of 251 to 500 horsepower in the aggregate;", [], (.fact "f. Failure to engage in noncontinuous attendance of a boiler or engine of 251 to 500 horsepower in the aggregate;"), .nonoperative, 256036⟩,
  -- g. Failure to engage in continuous attendance of a boiler or engine of 501 horsepower or more in the aggregate;
  ⟨.statement, "", .yes, .no, "g. Failure to engage in continuous attendance of a boiler or engine of 501 horsepower or more in the aggregate;", [], (.fact "g. Failure to engage in continuous attendance of a boiler or engine of 501 horsepower or more in the aggregate;"), .nonoperative, 256037⟩,
  -- h. Operation of a boiler without inspection;
  ⟨.statement, "", .yes, .no, "h. Operation of a boiler without inspection;", [], (.fact "h. Operation of a boiler without inspection;"), .nonoperative, 256038⟩,
  -- i. Unsafe operation of a boiler, including excess temperature or pressure;
  ⟨.statement, "", .yes, .no, "i. Unsafe operation of a boiler, including excess temperature or pressure;", [], (.fact "i. Unsafe operation of a boiler, including excess temperature or pressure;"), .nonoperative, 256039⟩,
  -- j. Failure to report boiler location;
  ⟨.statement, "", .yes, .no, "j. Failure to report boiler location;", [], (.fact "j. Failure to report boiler location;"), .nonoperative, 256040⟩,
  -- k. Removal or tampering with safety appliance or boiler tag;
  ⟨.statement, "", .yes, .no, "k. Removal or tampering with safety appliance or boiler tag;", [], (.fact "k. Removal or tampering with safety appliance or boiler tag;"), .nonoperative, 256041⟩,
  -- l. Failure to hold license or certificate of competency to inspect boilers;
  ⟨.statement, "", .yes, .no, "l. Failure to hold license or certificate of competency to inspect boilers;", [], (.fact "l. Failure to hold license or certificate of competency to inspect boilers;"), .nonoperative, 256042⟩,
  -- m. Failure to provide safety appliance for heating boiler;
  ⟨.statement, "", .yes, .no, "m. Failure to provide safety appliance for heating boiler;", [], (.fact "m. Failure to provide safety appliance for heating boiler;"), .nonoperative, 256043⟩,
  -- n. Failure to display boiler certificate of inspection;
  ⟨.statement, "", .yes, .no, "n. Failure to display boiler certificate of inspection;", [], (.fact "n. Failure to display boiler certificate of inspection;"), .nonoperative, 256044⟩,
  -- o. Failure to notify of boiler safety defect;
  ⟨.statement, "", .yes, .no, "o. Failure to notify of boiler safety defect;", [], (.fact "o. Failure to notify of boiler safety defect;"), .nonoperative, 256045⟩,
  -- p. Prevention of boiler inspector's entry onto premises;
  ⟨.statement, "", .yes, .no, "p. Prevention of boiler inspector's entry onto premises;", [], (.fact "p. Prevention of boiler inspector's entry onto premises;"), .nonoperative, 256046⟩,
  -- q. Failure to forward boiler inspection;
  ⟨.statement, "", .yes, .no, "q. Failure to forward boiler inspection;", [], (.fact "q. Failure to forward boiler inspection;"), .nonoperative, 256047⟩,
  -- r. Failure to pay boiler fees; s. Insurance company's failure to report cancellation or refusal of insurance on a boiler;
  ⟨.statement, "", .yes, .no, "r. Failure to pay boiler fees; s. Insurance company's failure to report cancellation or refusal of insurance on a boiler;", [], (.fact "r. Failure to pay boiler fees; s. Insurance company's failure to report cancellation or refusal of insurance on a boiler;"), .nonoperative, 256048⟩,
  -- t. Working as a pipefitter without a license;
  ⟨.statement, "", .yes, .no, "t. Working as a pipefitter without a license;", [], (.fact "t. Working as a pipefitter without a license;"), .nonoperative, 256049⟩
]
def art14397p3 : Array Rule := #[
  -- u. Working as a refrigeration technician without a license;
  ⟨.statement, "", .yes, .no, "u. Working as a refrigeration technician without a license;", [], (.fact "u. Working as a refrigeration technician without a license;"), .nonoperative, 256050⟩,
  -- v. Working as a sprinkler fitter without a license;
  ⟨.statement, "", .yes, .no, "v. Working as a sprinkler fitter without a license;", [], (.fact "v. Working as a sprinkler fitter without a license;"), .nonoperative, 256051⟩,
  -- and w. Any other violations of M.G.L. c. 146, §§ 5 through 41, 46, 53 through 54A, 70 through 80, or 89.
  ⟨.statement, "", .yes, .no, "and w. Any other violations of M.G.L. c. 146, §§ 5 through 41, 46, 53 through 54A, 70 through 80, or 89.", [], (.fact "and w. Any other violations of M.G.L. c. 146, §§ 5 through 41, 46, 53 through 54A, 70 through 80, or 89."), .nonoperative, 256052⟩,
  -- (g) S-licenses. 1. Authorized individuals who may issue a warning or citation under 520 CMR 1.02(2)(g) are limited to the Commissioner or the Commissioner's designee.
  ⟨.permission, "S-licenses. 1. Authorized individuals", (.fact "who"), .no, "issue a warning or citation under 520 CMR 1.02(2)(g) are limited to the Commissioner or the Commissioner's designee", [], (.fact "issue a warning or citation under 520 CMR 1.02(2)(g) are limited to the Commissioner or the Commissioner's designee"), .review, 256053⟩,
  -- 2. Violations under 520 CMR 1.02(2)(g) include: a.
  ⟨.inclusion, "2. Violations under 520 CMR 1.02(2)(g)", .yes, .no, "a", [], (.fact "a"), .review, 256054⟩,
  -- Engaging, advertising, or holding oneself out as in the business of installing, repairing or offering maintenance for security systems without an S-license;
  ⟨.statement, "", .yes, .no, "Engaging, advertising, or holding oneself out as in the business of installing, repairing or offering maintenance for security systems without an S-license;", [], (.fact "Engaging, advertising, or holding oneself out as in the business of installing, repairing or offering maintenance for security systems without an S-license;"), .nonoperative, 256055⟩,
  -- b. Engaging, advertising, or holding oneself out as in the business of installing, repairing, or offering maintenance for security systems with a fraudulent S-license;
  ⟨.statement, "", .yes, .no, "b. Engaging, advertising, or holding oneself out as in the business of installing, repairing, or offering maintenance for security systems with a fraudulent S-license;", [], (.fact "b. Engaging, advertising, or holding oneself out as in the business of installing, repairing, or offering maintenance for security systems with a fraudulent S-license;"), .nonoperative, 256056⟩,
  -- c. Installing, repairing, or maintaining a security system without a certificate of clearance;
  ⟨.statement, "", .yes, .no, "c. Installing, repairing, or maintaining a security system without a certificate of clearance;", [], (.fact "c. Installing, repairing, or maintaining a security system without a certificate of clearance;"), .nonoperative, 256057⟩,
  -- d. Installing, repairing, or maintaining a security system with a fraudulent certificate of clearance;
  ⟨.statement, "", .yes, .no, "d. Installing, repairing, or maintaining a security system with a fraudulent certificate of clearance;", [], (.fact "d. Installing, repairing, or maintaining a security system with a fraudulent certificate of clearance;"), .nonoperative, 256058⟩,
  -- e. Falsely stating or representing oneself to acquire a certificate of clearance;
  ⟨.statement, "", .yes, .no, "e. Falsely stating or representing oneself to acquire a certificate of clearance;", [], (.fact "e. Falsely stating or representing oneself to acquire a certificate of clearance;"), .nonoperative, 256059⟩,
  -- f. Allowing an employee to work without a certificate of clearance;
  ⟨.statement, "", .yes, .no, "f. Allowing an employee to work without a certificate of clearance;", [], (.fact "f. Allowing an employee to work without a certificate of clearance;"), .nonoperative, 256060⟩,
  -- and g. Any other violations of M.G.L. c. 147, § 57 or 60.
  ⟨.statement, "", .yes, .no, "and g. Any other violations of M.G.L. c. 147, § 57 or 60.", [], (.fact "and g. Any other violations of M.G.L. c. 147, § 57 or 60."), .nonoperative, 256061⟩,
  -- (h) Horse Drawn Carriages. 1. Authorized individuals who may issue a warning or citation under 520 CMR 1.02(2)(h) are limited to the Commissioner or the Commissioner's designee.
  ⟨.permission, "Horse Drawn Carriages. 1. Authorized individuals", (.fact "who"), .no, "issue a warning or citation under 520 CMR 1.02(2)(h) are limited to the Commissioner or the Commissioner's designee", [], (.fact "issue a warning or citation under 520 CMR 1.02(2)(h) are limited to the Commissioner or the Commissioner's designee"), .review, 256062⟩,
  -- 2. Violations under 520 CMR 1.02(2)(h) include: Any violation of 520 CMR 13.00: The Operation of Horse Drawn Carriages for Public Hire on Public Roads and Ways of the Commonwealth to Ensure Public Safety.
  ⟨.inclusion, "2. Violations under 520 CMR 1.02(2)(h)", .yes, .no, "Any violation of 520 CMR 13.00: The Operation of Horse Drawn Carriages for Public Hire on Public Roads and Ways of the Commonwealth to Ensure Public Safety", [], (.fact "Any violation of 520 CMR 13.00: The Operation of Horse Drawn Carriages for Public Hire on Public Roads and Ways of the Commonwealth to Ensure Public Safety"), .review, 256063⟩,
  -- (3) Fines assessed under 520 CMR 1.02(2) shall be administered as follows:
  ⟨.duty, "Fines assessed under 520 CMR 1.02(2)", .yes, .no, "be administered as follows", [], (.fact "be administered as follows"), .review, 256064⟩,
  -- (a) For a first offense, violators will receive a warning or a fine of up to $1,000 per violation;
  ⟨.procedure, "For a first offense, violators", .yes, .no, "receive a warning or a fine of up to $1,000 per violation", [], (.fact "receive a warning or a fine of up to $1,000 per violation"), .review, 256065⟩,
  -- (b) For a second offense, violators will receive a fine ranging from $1,000 to $3,000 per violation;
  ⟨.procedure, "For a second offense, violators", .yes, .no, "receive a fine ranging from $1,000 to $3,000 per violation", [], (.fact "receive a fine ranging from $1,000 to $3,000 per violation"), .review, 256066⟩,
  -- (c) For third and subsequent offenses, violators will receive a fine ranging from $3,000 to $5,000 per violation;
  ⟨.procedure, "For third and subsequent offenses, violators", .yes, .no, "receive a fine ranging from $3,000 to $5,000 per violation", [], (.fact "receive a fine ranging from $3,000 to $5,000 per violation"), .review, 256067⟩,
  -- (d) Unless the violator files an appeal pursuant to 520 CMR 1.03, fines shall be due within 120 days of receipt of the notice of violation;.
  ⟨.duty, "fines", .yes, (.fact "Unless the violator files an appeal pursuant to 520 CMR 1.03"), "be due within 120 days of receipt of the notice of violation", [⟨"within 120 days",.le,120,1,"day"⟩], (.both (.fact "be due") (.quantity "elapsed | within 120 days of receipt of the notice of violation" ⟨"within 120 days",.le,120,1,"day"⟩)), .review, 256068⟩,
  -- (e) A repeat offense shall be deemed a first offense if it occurs three or more years after the most recent offense.
  ⟨.construction, "A repeat offense", (.fact "if it occurs three or more years after the most recent offense"), .no, "shall be deemed a first offense", [], (.fact "shall be deemed a first offense"), .review, 256069⟩,
  -- (4) Recreational Tramways. The Commissioner may issue a written notice of violation, which shall be a written warning or a citation to assess civil monetary fines of not more than $1,000 for a violation of M.G.L. c. 143, §§ 71K and 71N;
  ⟨.permission, "Recreational Tramways. The Commissioner", .yes, .no, "issue a written notice of violation, which shall be a written warning or a citation to assess civil monetary fines of not more than $1,000 for a violation of M.G.L. c. 143, §§ 71K and 71N", [⟨"not more than $1,000",.le,1000,1,"dollar"⟩], (.fact "issue a written notice of violation, which shall be a written warning or a citation to assess civil monetary fines of not more than $1,000 for a violation of M.G.L. c. 143, §§ 71K and 71N"), .review, 256070⟩,
  -- provided, however, that a designee of the Recreational Tramway Board may also issue a warning or citation under M.G.L. c. 143, §§ 71K and 71N.
  ⟨.permission, "", (.fact "provided, however, that a designee of the Recreational Tramway Board"), .no, "also issue a warning or citation under M.G.L. c. 143, §§ 71K and 71N", [], (.fact "also issue a warning or citation under M.G.L. c. 143, §§ 71K and 71N"), .review, 256071⟩,
  -- (a) Violations under 520 CMR 1.02(4) include: 1.
  ⟨.inclusion, "Violations under 520 CMR 1.02(4)", .yes, .no, "1", [], (.fact "1"), .review, 256072⟩,
  -- Operation of a recreational tramway without a license;
  ⟨.statement, "", .yes, .no, "Operation of a recreational tramway without a license;", [], (.fact "Operation of a recreational tramway without a license;"), .nonoperative, 256073⟩
]
def art14397p4 : Array Rule := #[
  -- 2. Failure to warn of maintenance or snow-making equipment usage;
  ⟨.statement, "", .yes, .no, "2. Failure to warn of maintenance or snow-making equipment usage;", [], (.fact "2. Failure to warn of maintenance or snow-making equipment usage;"), .nonoperative, 256074⟩,
  -- 3. Failure to mark trail maintenance and emergency vehicles;
  ⟨.statement, "", .yes, .no, "3. Failure to mark trail maintenance and emergency vehicles;", [], (.fact "3. Failure to mark trail maintenance and emergency vehicles;"), .nonoperative, 256075⟩,
  -- 4. Failure to mark snow-making hydrant locations;
  ⟨.statement, "", .yes, .no, "4. Failure to mark snow-making hydrant locations;", [], (.fact "4. Failure to mark snow-making hydrant locations;"), .nonoperative, 256076⟩,
  -- 5. Failure to post the limitations on actions against ski area operators;
  ⟨.statement, "", .yes, .no, "5. Failure to post the limitations on actions against ski area operators;", [], (.fact "5. Failure to post the limitations on actions against ski area operators;"), .nonoperative, 256077⟩,
  -- 6. Failure to maintain signs properly;
  ⟨.statement, "", .yes, .no, "6. Failure to maintain signs properly;", [], (.fact "6. Failure to maintain signs properly;"), .nonoperative, 256078⟩,
  -- and 7. Any other violations of M.G.L. c. 143, §§ 71K or 71N.
  ⟨.statement, "", .yes, .no, "and 7. Any other violations of M.G.L. c. 143, §§ 71K or 71N.", [], (.fact "and 7. Any other violations of M.G.L. c. 143, §§ 71K or 71N."), .nonoperative, 256079⟩,
  -- (b) Fines assessed under 520 CMR 1.02(4) shall be administered as follows: 1.
  ⟨.duty, "Fines assessed under 520 CMR 1.02(4)", .yes, .no, "be administered as follows: 1", [], (.fact "be administered as follows: 1"), .review, 256080⟩,
  -- For a first offense, violators will receive a warning or a fine of up to $1,000 per violation;
  ⟨.procedure, "For a first offense, violators", .yes, .no, "receive a warning or a fine of up to $1,000 per violation", [], (.fact "receive a warning or a fine of up to $1,000 per violation"), .review, 256081⟩,
  -- 2. For a second offense, violators will receive a fine ranging from $500 to $1,000 per violation;
  ⟨.procedure, "2. For a second offense, violators", .yes, .no, "receive a fine ranging from $500 to $1,000 per violation", [], (.fact "receive a fine ranging from $500 to $1,000 per violation"), .review, 256082⟩,
  -- 3. For third and subsequent offenses, violators will receive the maximum fine of $1,000 per violation;
  ⟨.procedure, "3. For third and subsequent offenses, violators", .yes, .no, "receive the maximum fine of $1,000 per violation", [], (.fact "receive the maximum fine of $1,000 per violation"), .review, 256083⟩,
  -- 4. Unless the violator files an appeal pursuant to 520 CMR 1.03, fines shall be due within 120 days of receipt of the notice of violation.
  ⟨.duty, "4. fines", .yes, (.fact "Unless the violator files an appeal pursuant to 520 CMR 1.03"), "be due within 120 days of receipt of the notice of violation", [⟨"within 120 days",.le,120,1,"day"⟩], (.both (.fact "be due") (.quantity "elapsed | within 120 days of receipt of the notice of violation" ⟨"within 120 days",.le,120,1,"day"⟩)), .review, 256084⟩,
  -- 5. A repeat offense shall be deemed a first offense if it occurs three or more years after the most recent offense.
  ⟨.construction, "5. A repeat offense", (.fact "if it occurs three or more years after the most recent offense"), .no, "shall be deemed a first offense", [], (.fact "shall be deemed a first offense"), .review, 256085⟩,
  -- (5) Factors in Determining Amount of Penalty.
  ⟨.statement, "", .yes, .no, "(5) Factors in Determining Amount of Penalty.", [], (.fact "(5) Factors in Determining Amount of Penalty."), .nonoperative, 256086⟩,
  -- In determining the amount of the administrative penalty for fines assessed under 520 CMR 1.02, the Department of Public Safety and/or authorized designee shall consider some or all of the following factors:
  ⟨.duty, "In determining the amount of the administrative penalty for fines assessed under 520 CMR 1.02, the Department of Public Safety and/or authorized designee", .yes, .no, "consider some or all of the following factors", [], (.fact "consider some or all of the following factors"), .review, 256087⟩,
  -- (a) The willfulness of the violation;
  ⟨.statement, "", .yes, .no, "(a) The willfulness of the violation;", [], (.fact "(a) The willfulness of the violation;"), .nonoperative, 256088⟩,
  -- (b) Previous violations resulting in the imposition of administrative penalties;
  ⟨.statement, "", .yes, .no, "(b) Previous violations resulting in the imposition of administrative penalties;", [], (.fact "(b) Previous violations resulting in the imposition of administrative penalties;"), .nonoperative, 256089⟩,
  -- (c) Whether the violation resulted in an accident involving bodily injury or death;
  ⟨.statement, "", .yes, .no, "(c) Whether the violation resulted in an accident involving bodily injury or death;", [], (.fact "(c) Whether the violation resulted in an accident involving bodily injury or death;"), .nonoperative, 256090⟩,
  -- (d) The actual or potential danger to the public;
  ⟨.statement, "", .yes, .no, "(d) The actual or potential danger to the public;", [], (.fact "(d) The actual or potential danger to the public;"), .nonoperative, 256091⟩,
  -- (e) Whether the violator did everything reasonable to attempt to comply with the law or regulation;
  ⟨.statement, "", .yes, .no, "(e) Whether the violator did everything reasonable to attempt to comply with the law or regulation;", [], (.fact "(e) Whether the violator did everything reasonable to attempt to comply with the law or regulation;"), .nonoperative, 256092⟩,
  -- (f) Whether imposition of the administrative penalty is likely to deter future noncompliance;
  ⟨.statement, "", .yes, .no, "(f) Whether imposition of the administrative penalty is likely to deter future noncompliance;", [], (.fact "(f) Whether imposition of the administrative penalty is likely to deter future noncompliance;"), .nonoperative, 256093⟩,
  -- and (g) The interests of public safety.
  ⟨.statement, "", .yes, .no, "and (g) The interests of public safety.", [], (.fact "and (g) The interests of public safety."), .nonoperative, 256094⟩,
  -- (6) Failure to Pay Fines. If a violator fails to pay a fine issued pursuant to 520 CMR 1.02, the Department may take action including, but not limited, to the following until such time as the fine has been paid in full:
  ⟨.permission, "Failure to Pay Fines. the Department", (.fact "If a violator fails to pay a fine issued pursuant to 520 CMR 1.02"), .no, "take action including, but not limited, to the following until such time as the fine has been paid in full", [], (.fact "take action including, but not limited, to the following until such time as the fine has been paid in full"), .review, 256095⟩,
  -- (a) The Department will not issue a license, certificate or permit;
  ⟨.ban, "The Department", .yes, .no, "issue a license, certificate or permit", [], (.fact "issue a license, certificate or permit"), .review, 256096⟩,
  -- (b) The Department may prohibit the licensee, certificate holder, or permit holder from renewing their license, certificate or permit;
  ⟨.permission, "The Department", .yes, .no, "prohibit the licensee, certificate holder, or permit holder from renewing their license, certificate or permit", [], (.fact "prohibit the licensee, certificate holder, or permit holder from renewing their license, certificate or permit"), .review, 256097⟩
]
def art14397p5 : Array Rule := #[
  -- (c) The Department may prevent the individual from sitting for any examination required to obtain a license, certificate or permit;
  ⟨.permission, "The Department", .yes, .no, "prevent the individual from sitting for any examination required to obtain a license, certificate or permit", [], (.fact "prevent the individual from sitting for any examination required to obtain a license, certificate or permit"), .review, 256098⟩,
  -- (d) The Department will refer all outstanding debts to the Office of the State Comptroller which is authorized to initiate collection proceedings in accordance with M.G.L. c. 7A, § 3;
  ⟨.permission, "The Department will refer all outstanding debts to the Office of the State Comptroller", (.fact "which"), .no, "initiate collection proceedings in accordance with M.G.L. c. 7A, § 3", [], (.fact "initiate collection proceedings in accordance with M.G.L. c. 7A, § 3"), .review, 256099⟩,
  -- M.G.L. c. 7A, § 18 and 815 CMR 9.00: Collection of Debts.
  ⟨.statement, "", .yes, .no, "M.G.L. c. 7A, § 18 and 815 CMR 9.00: Collection of Debts.", [], (.fact "M.G.L. c. 7A, § 18 and 815 CMR 9.00: Collection of Debts."), .nonoperative, 256100⟩
]
def art14397 : Article := ⟨14397,"520 CMR 1.02",((art14397p0 ++ (art14397p1 ++ art14397p2)) ++ (art14397p3 ++ (art14397p4 ++ art14397p5)))⟩

-- 520 CMR 1.03 https://www.mass.gov/regulations/520-CMR-100-enforcement-of-civil-fines
def art14398p0 : Array Rule := #[
  -- (1) 520 CMR 1.03 establishes the appeal process for all fines assessed pursuant to 520 CMR 1.00.
  ⟨.purpose, "520 CMR 1.03", .yes, .no, "the appeal process for all fines assessed pursuant to 520 CMR 1.00", [], (.fact "the appeal process for all fines assessed pursuant to 520 CMR 1.00"), .review, 256101⟩,
  -- (2) Notice. The Department shall provide written notice of alleged violation(s) and intent to impose administrative penalties to the violator on a Notice form authorized by the Department.
  ⟨.duty, "Notice. The Department", .yes, .no, "provide written notice of alleged violation(s) and intent to impose administrative penalties to the violator on a Notice form authorized by the Department", [], (.fact "provide written notice of alleged violation(s) and intent to impose administrative penalties to the violator on a Notice form authorized by the Department"), .review, 256102⟩,
  -- The Notice shall specify: (a) The provision(s) of the law or regulation with which there has been non-compliance;
  ⟨.duty, "The Notice", .yes, .no, "specify: (a) The provision(s) of the law or regulation with which there has been non-compliance", [], (.fact "specify: (a) The provision(s) of the law or regulation with which there has been non-compliance"), .review, 256103⟩,
  -- (b) The amount that is to be assessed as a penalty for each alleged violation;
  ⟨.statement, "", .yes, .no, "(b) The amount that is to be assessed as a penalty for each alleged violation;", [], (.fact "(b) The amount that is to be assessed as a penalty for each alleged violation;"), .nonoperative, 256104⟩,
  -- (c) The procedure for requesting a hearing as set forth in 520 CMR 1.03(3).
  ⟨.statement, "", .yes, .no, "(c) The procedure for requesting a hearing as set forth in 520 CMR 1.03(3).", [], (.fact "(c) The procedure for requesting a hearing as set forth in 520 CMR 1.03(3)."), .nonoperative, 256105⟩,
  -- (3) Appeals. Warnings are not subject to appeal.
  ⟨.exceptionRule, "Appeals. Warnings", .yes, .no, "appeal", [], (.fact "appeal"), .review, 256106⟩,
  -- A person aggrieved by the issuance of a fine may make written demand upon the Commissioner for an appeal hearing before the Commissioner or his or her designee.
  ⟨.permission, "A person aggrieved by the issuance of a fine", (.fact "upon the Commissioner for an appeal hearing before the Commissioner or his or her designee"), .no, "make written demand", [], (.fact "make written demand"), .review, 256107⟩,
  -- The hearing shall be held promptly and in accordance with M.G.L. c. 30A and 801 CMR 1.02: Informal/Fair Hearing Rules.
  ⟨.duty, "The hearing", .yes, .no, "be held promptly and in accordance with M.G.L. c. 30A and 801 CMR 1.02: Informal/Fair Hearing Rules", [], (.fact "be held promptly and in accordance with M.G.L. c. 30A and 801 CMR 1.02: Informal/Fair Hearing Rules"), .review, 256108⟩,
  -- A hearing officer shall have the duty to reach a fair, independent and impartial decision based upon the issues and evidence presented at the hearing and in accordance with the law.
  ⟨.duty, "A hearing officer", (.fact "upon the issues and evidence presented at the hearing and in accordance with the law"), .no, "have the duty to reach a fair, independent and impartial decision based", [], (.fact "have the duty to reach a fair, independent and impartial decision based"), .review, 256109⟩,
  -- Any person aggrieved by a determination of the Department may appeal to the Superior Court in accordance with M.G.L. c. 30A, § 14.
  ⟨.permission, "Any person aggrieved by a determination of the Department", .yes, .no, "appeal to the Superior Court in accordance with M.G.L. c. 30A, § 14", [], (.fact "appeal to the Superior Court in accordance with M.G.L. c. 30A, § 14"), .draft, 256110⟩,
  -- (4) Fees. The Commissioner may assess a fee for appeals filed under 520 CMR 1.03, to be determined by the secretary of administration and finance under M.G.L. c. 7, § 3B.
  ⟨.permission, "Fees. The Commissioner", .yes, .no, "assess a fee for appeals filed under 520 CMR 1.03, to be determined by the secretary of administration and finance under M.G.L. c. 7, § 3B", [], (.fact "assess a fee for appeals filed under 520 CMR 1.03, to be determined by the secretary of administration and finance under M.G.L. c. 7, § 3B"), .review, 256111⟩,
  -- (5) The failure to appeal within 120 days of the issuance of a fine constitutes a waiver of the right to appeal and all fines set forth in the notice shall be imposed.
  ⟨.duty, "The failure to appeal within 120 days of the issuance of a fine constitutes a waiver of the right to appeal and all fines set forth in the notice", .yes, .no, "be imposed", [⟨"within 120 days",.le,120,1,"day"⟩], (.fact "be imposed"), .review, 256112⟩,
  -- REGULATORY AUTHORITY 520 CMR 1.00: M.G.L. c. 22, § 22.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 520 CMR 1.00: M.G.L. c. 22, § 22.", [], (.fact "REGULATORY AUTHORITY 520 CMR 1.00: M.G.L. c. 22, § 22."), .nonoperative, 256113⟩
]
def art14398 : Article := ⟨14398,"520 CMR 1.03",art14398p0⟩

-- 520 CMR 13.01 https://www.mass.gov/regulations/520-CMR-1300-the-operation-of-horse-drawn-carriages-for-public-hire-on-public-roads-and-ways-of-the-commonwealth-to-ensure-public-safety
def art14399p0 : Array Rule := #[
  -- (1) Pursuant to M.G.L. c. 22, § 20, the Department of Public Safety is authorized to promulgate rules and regulations governing the operation of horse drawn carriages.
  ⟨.permission, "Pursuant to M.G.L. c. 22, § 20, the Department of Public Safety", .yes, .no, "promulgate rules and regulations governing the operation of horse drawn carriages", [], (.fact "promulgate rules and regulations governing the operation of horse drawn carriages"), .review, 256114⟩,
  -- 520 CMR 13.00 establish the general administrative provisions including the License and Certificate of Competency issuance and inspections for all Horse Drawn Carriages excluding Horse Drawn Carriages used in funeral proceedings.
  ⟨.statement, "", .yes, .no, "520 CMR 13.00 establish the general administrative provisions including the License and Certificate of Competency issuance and inspections for all Horse Drawn Carriages excluding Horse Drawn Carriages used in funeral proceedings.", [], (.fact "520 CMR 13.00 establish the general administrative provisions including the License and Certificate of Competency issuance and inspections for all Horse Drawn Carriages excluding Horse Drawn Carriages used in funeral proceedings."), .nonoperative, 256115⟩,
  -- (2) Purpose. The purpose of 520 CMR 13.00 is to regulate the operation of Horse Drawn Carriages for public hire on public roads and ways of the Commonwealth to ensure the safety of the public.
  ⟨.purpose, "Purpose. The", .yes, .no, "520 CMR 13.00 is to regulate the operation of Horse Drawn Carriages for public hire on public roads and ways of the Commonwealth to ensure the safety of the public", [], (.fact "520 CMR 13.00 is to regulate the operation of Horse Drawn Carriages for public hire on public roads and ways of the Commonwealth to ensure the safety of the public"), .review, 256116⟩
]
def art14399 : Article := ⟨14399,"520 CMR 13.01",art14399p0⟩

-- 520 CMR 13.02 https://www.mass.gov/regulations/520-CMR-1300-the-operation-of-horse-drawn-carriages-for-public-hire-on-public-roads-and-ways-of-the-commonwealth-to-ensure-public-safety
def art14400p0 : Array Rule := #[
  -- As used in 520 CMR 13.00, the following terms shall have the following meanings unless otherwise indicated: Apprentice.
  ⟨.duty, "As used in 520 CMR 13.00, the following terms", .yes, (.fact "unless otherwise indicated: Apprentice"), "have the following meanings", [], (.fact "have the following meanings"), .review, 256117⟩,
  -- An individual who is at least 18 years of age, holds a valid driver's license, and is under the direct guidance and supervision of a driver holding a valid Certificate of Competency.
  ⟨.statement, "", .yes, .no, "An individual who is at least 18 years of age, holds a valid driver's license, and is under the direct guidance and supervision of a driver holding a valid Certificate of Competency.", [⟨"at least 18 years",.ge,18,1,"year"⟩], (.fact "An individual who is at least 18 years of age, holds a valid driver's license, and is under the direct guidance and supervision of a driver holding a valid Certificate of Competency."), .nonoperative, 256118⟩,
  -- Certificate of Competency. A certificate issued by the Department to a Driver upon demonstration of competency and approval by the Department.
  ⟨.definition, "Certificate of Competency", (.fact "upon demonstration of competency and approval by the Department"), .no, "A certificate issued by the Department to a Driver", [], (.fact "A certificate issued by the Department to a Driver"), .review, 256119⟩,
  -- Commissioner. The Commissioner of the Department of Public Safety.
  ⟨.definition, "Commissioner", .yes, .no, "The Commissioner of the Department of Public Safety", [], (.fact "The Commissioner of the Department of Public Safety"), .review, 256120⟩,
  -- Department. Department of Public Safety.
  ⟨.statement, "", .yes, .no, "Department. Department of Public Safety.", [], (.fact "Department. Department of Public Safety."), .nonoperative, 256121⟩,
  -- Division. The Division of Inspection of the Department of Public Safety.
  ⟨.definition, "Division", .yes, .no, "The Division of Inspection of the Department of Public Safety", [], (.fact "The Division of Inspection of the Department of Public Safety"), .review, 256122⟩,
  -- Driver. A person who holds a valid Certificate of Competency and a valid driver's license.
  ⟨.definition, "Driver", .yes, .no, "A person who holds a valid Certificate of Competency and a valid driver's license", [], (.fact "A person who holds a valid Certificate of Competency and a valid driver's license"), .review, 256123⟩,
  -- Groom. A person employed by a company operating Horse Drawn Carriages who is knowledgeable in horse care and carriage operation.
  ⟨.definition, "Groom", .yes, .no, "A person employed by a company operating Horse Drawn Carriages who is knowledgeable in horse care and carriage operation", [], (.fact "A person employed by a company operating Horse Drawn Carriages who is knowledgeable in horse care and carriage operation"), .review, 256124⟩,
  -- Horse Drawn Carriage. Any wheeled device similar to, but not limited to, wagons, carriages, carts, or similar devices in, upon, or by which any living person may be transported;
  ⟨.permission, "Horse Drawn Carriage. Any wheeled device similar to, but not limited to, wagons, carriages, carts, or similar devices in, or by", (.both (.fact "upon") (.fact "which any living person")), .no, "be transported", [], (.fact "be transported"), .review, 256125⟩,
  -- designed to be drawn by one or more horse(s), hold passengers, and be driven for hire.
  ⟨.statement, "", .yes, .no, "designed to be drawn by one or more horse(s), hold passengers, and be driven for hire.", [], (.fact "designed to be drawn by one or more horse(s), hold passengers, and be driven for hire."), .nonoperative, 256126⟩,
  -- Inspector. A District Engineering Inspector of the Division of Inspection of the Department of Public Safety.
  ⟨.definition, "Inspector", .yes, .no, "A District Engineering Inspector of the Division of Inspection of the Department of Public Safety", [], (.fact "A District Engineering Inspector of the Division of Inspection of the Department of Public Safety"), .review, 256127⟩,
  -- License. A certificate issued by the Department to an owner of a company operating Horse Drawn Carriages.
  ⟨.definition, "License", .yes, .no, "A certificate issued by the Department to an owner of a company operating Horse Drawn Carriages", [], (.fact "A certificate issued by the Department to an owner of a company operating Horse Drawn Carriages"), .review, 256128⟩
]
def art14400 : Article := ⟨14400,"520 CMR 13.02",art14400p0⟩

-- 520 CMR 13.03 https://www.mass.gov/regulations/520-CMR-1300-the-operation-of-horse-drawn-carriages-for-public-hire-on-public-roads-and-ways-of-the-commonwealth-to-ensure-public-safety
def art14401p0 : Array Rule := #[
  -- (1) It shall be unlawful for any individual to operate or permit another to operate a Horse Drawn Carriage for public hire unless the person has first obtained a License from the Commissioner.
  ⟨.duty, "It", .yes, (.fact "unless the person has first obtained a License from the Commissioner"), "be unlawful for any individual to operate or permit another to operate a Horse Drawn Carriage for public hire", [], (.fact "be unlawful for any individual to operate or permit another to operate a Horse Drawn Carriage for public hire"), .review, 256129⟩,
  -- (2) Prior to obtaining a License the applicant shall provide the Department with the following:
  ⟨.duty, "Prior to obtaining a License the applicant", .yes, .no, "provide the Department with the following", [], (.fact "provide the Department with the following"), .review, 256130⟩,
  -- (a) Completed application as required by the Department;
  ⟨.statement, "", .yes, .no, "(a) Completed application as required by the Department;", [], (.fact "(a) Completed application as required by the Department;"), .nonoperative, 256131⟩,
  -- (b) A $25.00 non-refundable application fee;
  ⟨.statement, "", .yes, .no, "(b) A $25.00 non-refundable application fee;", [], (.fact "(b) A $25.00 non-refundable application fee;"), .nonoperative, 256132⟩,
  -- (c) a $100 License fee for one horse and carriage (which includes the $50 carriage inspection fee);
  ⟨.inclusion, "a $100 License fee for one horse and carriage (", (.fact "which"), .no, "the $50 carriage inspection fee)", [], (.fact "the $50 carriage inspection fee)"), .review, 256133⟩,
  -- (d) a $50 inspection fee for each additional carriage.
  ⟨.statement, "", .yes, .no, "(d) a $50 inspection fee for each additional carriage.", [], (.fact "(d) a $50 inspection fee for each additional carriage."), .nonoperative, 256134⟩,
  -- Additional horses shall be licensed at $50 each;
  ⟨.duty, "Additional horses", .yes, .no, "be licensed at $50 each", [], (.fact "be licensed at $50 each"), .review, 256135⟩,
  -- (e) A list of Drivers and proof of their meeting all relevant provisions applicable to them as set forth in 520 CMR 13.04;
  ⟨.scope, "A list of Drivers and proof of their meeting all relevant provisions", .yes, .no, "them as set forth in 520 CMR 13.04", [], (.fact "them as set forth in 520 CMR 13.04"), .review, 256136⟩,
  -- (f) Proof of insurance valid for the duration of the licensing period.
  ⟨.statement, "", .yes, .no, "(f) Proof of insurance valid for the duration of the licensing period.", [], (.fact "(f) Proof of insurance valid for the duration of the licensing period."), .nonoperative, 256137⟩,
  -- Coverage shall be as follows: The applicant shall furnish proof of general liability insurance in the minimum amount of $1,000,000.00 per occurrence limit with a $2,000,000.00 general aggregate limit written on an occurrence form, a bond or other substantially equivalent proof approved by the Commissioner;
  ⟨.duty, "Coverage", .yes, .no, "be as follows: The applicant shall furnish proof of general liability insurance in the minimum amount of $1,000,000.00 per occurrence limit with a $2,000,000.00 general aggregate limit written on an occurrence form, a bond or other substantially equivalent proof approved by the Commissioner", [], (.fact "be as follows: The applicant shall furnish proof of general liability insurance in the minimum amount of $1,000,000.00 per occurrence limit with a $2,000,000.00 general aggregate limit written on an occurrence form, a bond or other substantially equivalent proof approved by the Commissioner"), .review, 256138⟩,
  -- (g) A health Certificate signed by the examining veterinarian shall be submitted with application and yearly renewal for License to the Commissioner;
  ⟨.duty, "A health Certificate signed by the examining veterinarian", .yes, .no, "be submitted with application and yearly renewal for License to the Commissioner", [], (.fact "be submitted with application and yearly renewal for License to the Commissioner"), .review, 256139⟩,
  -- (h) A completed criminal offender record information (CORI) Request Form.
  ⟨.statement, "", .yes, .no, "(h) A completed criminal offender record information (CORI) Request Form.", [], (.fact "(h) A completed criminal offender record information (CORI) Request Form."), .nonoperative, 256140⟩,
  -- (3) Applications for renewing existing Licenses shall be made to the Commissioner by st February 1 of each calendar year.
  ⟨.duty, "Applications for renewing existing Licenses", .yes, .no, "be made to the Commissioner by st February 1 of each calendar year", [], (.fact "be made to the Commissioner by st February 1 of each calendar year"), .review, 256141⟩,
  -- A License shall be valid for a period of one year or until the expiration of the insurance certificate, whichever occurs sooner.
  ⟨.construction, "A License", .yes, .no, "be valid for a period of one year or until the expiration of the insurance certificate, whichever occurs sooner", [], (.fact "be valid for a period of one year or until the expiration of the insurance certificate, whichever occurs sooner"), .review, 256142⟩,
  -- License Extension - Military Service.
  ⟨.statement, "", .yes, .no, "License Extension - Military Service.", [], (.fact "License Extension - Military Service."), .nonoperative, 256143⟩,
  -- If the Licensee is on active duty with the armed forces of the United States, as defined in M.G.L. c. 4, § 7 clause forty-third, the License shall remain valid until the Licensee is released from active duty and for a period of not less than 90 days following that release.
  ⟨.duty, "as defined in M.G.L. c. 4, § 7 clause forty-third, the License", (.fact "If the Licensee is on active duty with the armed forces of the United States"), .no, "remain valid until the Licensee is released from active duty and for a period of not less than 90 days following that release", [⟨"not less than 90 days",.ge,90,1,"day"⟩], (.fact "remain valid until the Licensee is released from active duty and for a period of not less than 90 days following that release"), .review, 256144⟩,
  -- For 520 CMR 13.03(7) to apply, the Licensee must be given an Honorable Discharge, a General Discharge, or an Under Other than Honorable Conditions
  ⟨.duty, "For 520 CMR 13.03(7) to apply, the Licensee", .yes, (.fact "Other than Honorable Conditions"), "be given an Honorable Discharge, a General Discharge, or an Under", [], (.fact "be given an Honorable Discharge, a General Discharge, or an Under"), .review, 256145⟩,
  -- (UOTHC) Discharge as noted on their discharge and separation papers.
  ⟨.statement, "", .yes, .no, "(UOTHC) Discharge as noted on their discharge and separation papers.", [], (.fact "(UOTHC) Discharge as noted on their discharge and separation papers."), .nonoperative, 256146⟩,
  -- (4) Only those horses and carriages which appear on the application form and for which the fees have been paid may be used for hire.
  ⟨.permission, "Only those horses and carriages", (.fact "which appear on the application form and for which the fees have been paid"), .no, "be used for hire", [], (.fact "be used for hire"), .review, 256147⟩,
  -- (5) Denials; Appeals. The Commissioner may refuse to grant or renew a License based upon the following grounds:
  ⟨.permission, "Denials; Appeals. The Commissioner", (.fact "upon the following grounds"), .no, "refuse to grant or renew a License based", [], (.fact "refuse to grant or renew a License based"), .review, 256148⟩,
  -- (a) Submittal of an incomplete application or submittal of an application on a form not authorized by the Department;
  ⟨.statement, "", .yes, .no, "(a) Submittal of an incomplete application or submittal of an application on a form not authorized by the Department;", [], (.fact "(a) Submittal of an incomplete application or submittal of an application on a form not authorized by the Department;"), .nonoperative, 256149⟩,
  -- (b) Failure to submit a completed CORI Request Form and/or a determination by the Commissioner that the applicant's criminal record falls within the Department's list of presumptive disqualifications for licensure;
  ⟨.statement, "", .yes, .no, "(b) Failure to submit a completed CORI Request Form and/or a determination by the Commissioner that the applicant's criminal record falls within the Department's list of presumptive disqualifications for licensure;", [], (.fact "(b) Failure to submit a completed CORI Request Form and/or a determination by the Commissioner that the applicant's criminal record falls within the Department's list of presumptive disqualifications for licensure;"), .nonoperative, 256150⟩,
  -- (c) Failure to submit the required fees;
  ⟨.statement, "", .yes, .no, "(c) Failure to submit the required fees;", [], (.fact "(c) Failure to submit the required fees;"), .nonoperative, 256151⟩,
  -- (d) The knowing submission of false, invalid, incorrect or fraudulent information;
  ⟨.statement, "", .yes, .no, "(d) The knowing submission of false, invalid, incorrect or fraudulent information;", [], (.fact "(d) The knowing submission of false, invalid, incorrect or fraudulent information;"), .nonoperative, 256152⟩
]
def art14401p1 : Array Rule := #[
  -- (e) Failure to submit work records pursuant to 520 CMR 13.05(2);
  ⟨.statement, "", .yes, .no, "(e) Failure to submit work records pursuant to 520 CMR 13.05(2);", [], (.fact "(e) Failure to submit work records pursuant to 520 CMR 13.05(2);"), .nonoperative, 256153⟩,
  -- (f) If the License was suspended or revoked during the previous licensing period or if the applicant fails to qualify under any provisions of 520 CMR 13.00;
  ⟨.statement, "", .yes, .no, "(f) If the License was suspended or revoked during the previous licensing period or if the applicant fails to qualify under any provisions of 520 CMR 13.00;", [], (.fact "(f) If the License was suspended or revoked during the previous licensing period or if the applicant fails to qualify under any provisions of 520 CMR 13.00;"), .nonoperative, 256154⟩,
  -- (g) If the Commissioner finds that the applicant does not possess the integrity and general fitness to operate Horse Drawn Carriages in a safe manner and in the public interest consistent with 520 CMR 13.01 and M.G.L. c. 22, § 20.
  ⟨.statement, "", .yes, .no, "(g) If the Commissioner finds that the applicant does not possess the integrity and general fitness to operate Horse Drawn Carriages in a safe manner and in the public interest consistent with 520 CMR 13.01 and M.G.L. c. 22, § 20.", [], (.fact "(g) If the Commissioner finds that the applicant does not possess the integrity and general fitness to operate Horse Drawn Carriages in a safe manner and in the public interest consistent with 520 CMR 13.01 and M.G.L. c. 22, § 20."), .nonoperative, 256155⟩,
  -- In the event that the License shall not be granted or renewed, the Commissioner shall notify the applicant in writing within 30 days, setting forth the reasons for the denial.
  ⟨.ban, "", (.fact "In the event that the License"), .no, "be granted or renewed, the Commissioner shall notify the applicant in writing within 30 days, setting forth the reasons for the denial", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "be granted or renewed, the Commissioner shall notify the applicant in writing within 30 days, setting forth the reasons for the denial"), .review, 256156⟩,
  -- (6) If the application or renewal is denied, the applicant may within ten business days of receipt of the denial, make written demand upon the Commissioner for a hearing before the Commissioner or his or her designee to determine the reasonableness of the Commissioner's action.
  ⟨.permission, "the applicant", (.both (.fact "If the application or renewal is denied") (.fact "upon the Commissioner for a hearing before the Commissioner or his or her designee to determine the reasonableness of the Commissioner's action")), .no, "within ten business days of receipt of the denial, make written demand", [⟨"within ten business days",.le,10,1,"business day"⟩], (.fact "within ten business days of receipt of the denial, make written demand"), .review, 256157⟩,
  -- The decision from this hearing shall be final.
  ⟨.construction, "The decision from this hearing", .yes, .no, "be final", [], (.fact "be final"), .review, 256158⟩,
  -- If the denial is affirmed, the applicant shall be ineligible to make new application under the previous or new name for a period of one year.
  ⟨.duty, "the applicant", (.fact "If the denial is affirmed"), .no, "be ineligible to make new application under the previous or new name for a period of one year", [], (.fact "be ineligible to make new application under the previous or new name for a period of one year"), .review, 256159⟩,
  -- (7) The Commissioner may determine the number of Licenses granted for any particular locality based on road, route, traffic and other Public Safety concerns, subject to prior local approval.
  ⟨.permission, "The Commissioner", (.fact "subject to prior local approval"), .no, "determine the number of Licenses granted for any particular locality based on road, route, traffic and other Public Safety concerns", [], (.fact "determine the number of Licenses granted for any particular locality based on road, route, traffic and other Public Safety concerns"), .review, 256160⟩,
  -- (8) No person who has ever been convicted of cruelty to animals shall be granted a License.
  ⟨.ban, "person", (.fact "who has ever been convicted of cruelty to animals"), .no, "be granted a License", [], (.fact "be granted a License"), .review, 256161⟩
]
def art14401 : Article := ⟨14401,"520 CMR 13.03",(art14401p0 ++ art14401p1)⟩

-- 520 CMR 13.04 https://www.mass.gov/regulations/520-CMR-1300-the-operation-of-horse-drawn-carriages-for-public-hire-on-public-roads-and-ways-of-the-commonwealth-to-ensure-public-safety
def art14402p0 : Array Rule := #[
  -- Examinations; Denials; Appeals (1) In order to obtain a Certificate of Competency, each Driver shall have a minimum of 80 hours apprenticeship with a Driver who has previously met the requirements under 520 CMR 13.04, and has a minimum of two years driving experience.
  ⟨.duty, "Examinations; Denials; Appeals (1) In order to obtain a Certificate of Competency, each Driver", .yes, .no, "have a minimum of 80 hours apprenticeship with a Driver who has previously met the requirements under 520 CMR 13.04, and has a minimum of two years driving experience", [], (.fact "have a minimum of 80 hours apprenticeship with a Driver who has previously met the requirements under 520 CMR 13.04, and has a minimum of two years driving experience"), .review, 256162⟩,
  -- (2) The apprenticeship shall be sworn to by the Driver and Apprentice on a form provided by the Department and such documentation together with application for examination and $50 fee shall be submitted to the Department.
  ⟨.duty, "The apprenticeship", .yes, .no, "be sworn to by the Driver and Apprentice on a form provided by the Department and such documentation together with application for examination and $50 fee shall be submitted to the Department", [], (.fact "be sworn to by the Driver and Apprentice on a form provided by the Department and such documentation together with application for examination and $50 fee shall be submitted to the Department"), .review, 256163⟩,
  -- (3) Each applicant seeking a Certificate of Competency shall submit to a written examination provided by the Department.
  ⟨.duty, "Each applicant seeking a Certificate of Competency", .yes, .no, "submit to a written examination provided by the Department", [], (.fact "submit to a written examination provided by the Department"), .draft, 256164⟩,
  -- (4) Examinations. Inspectors shall act as examiners for the Certification of Competency.
  ⟨.duty, "Examinations. Inspectors", .yes, .no, "act as examiners for the Certification of Competency", [], (.fact "act as examiners for the Certification of Competency"), .review, 256165⟩,
  -- An Inspector may administer the oath to the Apprentice at the time of examination.
  ⟨.permission, "An Inspector", .yes, .no, "administer the oath to the Apprentice at the time of examination", [], (.fact "administer the oath to the Apprentice at the time of examination"), .draft, 256166⟩,
  -- The examination may include but not be limited to:
  ⟨.permission, "The examination", .yes, .no, "include but not be limited to", [], (.fact "include but not be limited to"), .review, 256167⟩,
  -- (a) All provisions of 520 CMR 13.00;
  ⟨.statement, "", .yes, .no, "(a) All provisions of 520 CMR 13.00;", [], (.fact "(a) All provisions of 520 CMR 13.00;"), .nonoperative, 256168⟩,
  -- (b) Massachusetts Registry of Motor Vehicles rules of the road;
  ⟨.statement, "", .yes, .no, "(b) Massachusetts Registry of Motor Vehicles rules of the road;", [], (.fact "(b) Massachusetts Registry of Motor Vehicles rules of the road;"), .nonoperative, 256169⟩,
  -- (c) The proper method for fitting the bridle, bit, harness and padding to a horse;
  ⟨.statement, "", .yes, .no, "(c) The proper method for fitting the bridle, bit, harness and padding to a horse;", [], (.fact "(c) The proper method for fitting the bridle, bit, harness and padding to a horse;"), .nonoperative, 256170⟩,
  -- and, hitching and unhitching a properly harnessed horse;
  ⟨.statement, "", .yes, .no, "and, hitching and unhitching a properly harnessed horse;", [], (.fact "and, hitching and unhitching a properly harnessed horse;"), .nonoperative, 256171⟩,
  -- (d) The proper handling of a Horse Drawn Carriage;
  ⟨.statement, "", .yes, .no, "(d) The proper handling of a Horse Drawn Carriage;", [], (.fact "(d) The proper handling of a Horse Drawn Carriage;"), .nonoperative, 256172⟩,
  -- and knowledge of responding to emergency situations including but not limited to unexpected animal behavior.
  ⟨.statement, "", .yes, .no, "and knowledge of responding to emergency situations including but not limited to unexpected animal behavior.", [], (.fact "and knowledge of responding to emergency situations including but not limited to unexpected animal behavior."), .nonoperative, 256173⟩,
  -- (5) If the applicant fails the exam as provided for in 520 CMR 13.04(3), they may re-test after 30 days.
  ⟨.permission, "they", (.fact "If the applicant fails the exam as provided for in 520 CMR 13.04(3)"), .no, "re-test after 30 days", [], (.fact "re-test after 30 days"), .review, 256174⟩,
  -- (6) Each applicant shall posses a valid driver's license to be eligible for examination for a Certificate of Competency.
  ⟨.duty, "Each applicant", .yes, .no, "posses a valid driver's license to be eligible for examination for a Certificate of Competency", [], (.fact "posses a valid driver's license to be eligible for examination for a Certificate of Competency"), .draft, 256175⟩,
  -- (7) Applicants shall be at least 18 years of age at the time of application for the Certificate of Competency.
  ⟨.duty, "Applicants", .yes, .no, "be at least 18 years of age at the time of application for the Certificate of Competency", [⟨"at least 18 years",.ge,18,1,"year"⟩], (.fact "be at least 18 years of age at the time of application for the Certificate of Competency"), .review, 256176⟩,
  -- (8) Disqualifications. (a) No person who has ever been convicted of cruelty of animals shall be eligible to sit for the exam for a Certificate of Competency or otherwise be employed by the carriage horse company.
  ⟨.duty, "Disqualifications. (a) No person", (.fact "who has ever been convicted of cruelty of animals"), .no, "be eligible to sit for the exam for a Certificate of Competency or otherwise be employed by the carriage horse company", [], (.fact "be eligible to sit for the exam for a Certificate of Competency or otherwise be employed by the carriage horse company"), .review, 256177⟩,
  -- (b) No person who has a conviction for operating under the influence of alcohol or narcotics, or vehicular homicide in the five years preceding application for a Certificate of Competency shall be eligible to sit for the exam.
  ⟨.ban, "person", (.fact "who has a conviction for operating under the influence of alcohol or narcotics, or vehicular homicide in the five years preceding application for a Certificate of Competency"), .no, "be eligible to sit for the exam", [], (.fact "be eligible to sit for the exam"), .review, 256178⟩,
  -- (9) The Commissioner shall cause an investigation be made of any criminal record of the applicant for a Driver's Certificate of Competency.
  ⟨.duty, "The Commissioner", .yes, .no, "cause an investigation be made of any criminal record of the applicant for a Driver's Certificate of Competency", [], (.fact "cause an investigation be made of any criminal record of the applicant for a Driver's Certificate of Competency"), .draft, 256179⟩,
  -- (10) Renewals. Certificates shall continue in force until the date of birth of the Certificate holder occurring more than 12 months but not more than 24 months after the effective date of such Certificate unless sooner revoked.
  ⟨.duty, "Renewals. Certificates", .yes, (.fact "unless sooner revoked"), "continue in force until the date of birth of the Certificate holder occurring more than 12 months but not more than 24 months after the effective date of such Certificate", [⟨"more than 12 months",.gt,12,1,"month"⟩, ⟨"not more than 24 months",.le,24,1,"month"⟩], (.fact "continue in force until the date of birth of the Certificate holder occurring more than 12 months but not more than 24 months after the effective date of such Certificate"), .review, 256180⟩,
  -- If any such Certificate or the renewal thereof expires in an even year, any subsequent renewal shall expire on the next anniversary of the Certificate holder's birth occurring in an even year.
  ⟨.duty, "any subsequent renewal", (.fact "If any such Certificate or the renewal thereof expires in an even year"), .no, "expire on the next anniversary of the Certificate holder's birth occurring in an even year", [], (.fact "expire on the next anniversary of the Certificate holder's birth occurring in an even year"), .review, 256181⟩,
  -- If any such Certificate or renewal thereof expires in an odd year, any subsequent renewal shall expire on the next anniversary of the Certificate holder's date of birth occurring in an odd year. th A Certificate issued to a person born on February 29 shall, for the purposes of 520 CMR st 13.04(10), expire on March 1 .
  ⟨.duty, "any subsequent renewal", (.fact "If any such Certificate or renewal thereof expires in an odd year"), .no, "expire on the next anniversary of the Certificate holder's date of birth occurring in an odd year. th A Certificate issued to a person born on February 29 shall, for the purposes of 520 CMR st 13.04(10), expire on March 1", [], (.fact "expire on the next anniversary of the Certificate holder's date of birth occurring in an odd year. th A Certificate issued to a person born on February 29 shall, for the purposes of 520 CMR st 13.04(10), expire on March 1"), .review, 256182⟩,
  -- Certificates not renewed at expiration shall become void and shall after one year be reinstated only by re-examination of the former Certificate holder.
  ⟨.duty, "Certificates not renewed at expiration", .yes, .no, "become void and shall after one year be reinstated only by re-examination of the former Certificate holder", [], (.both (.fact "become void") (.fact "after one year be reinstated only by re-examination of the former Certificate holder")), .review, 256183⟩,
  -- Certificate Extension - Military Service.
  ⟨.statement, "", .yes, .no, "Certificate Extension - Military Service.", [], (.fact "Certificate Extension - Military Service."), .nonoperative, 256184⟩,
  -- If the Certificate holder is on active duty with the armed forces of the United States, as defined in M.G.L. c. 4, § 7 clause forty-third, the Certificate shall remain valid until the Certificate holder is released from active duty and for a period of not less than 90 days following that release.
  ⟨.duty, "as defined in M.G.L. c. 4, § 7 clause forty-third, the Certificate", (.fact "If the Certificate holder is on active duty with the armed forces of the United States"), .no, "remain valid until the Certificate holder is released from active duty and for a period of not less than 90 days following that release", [], (.fact "remain valid until the Certificate holder is released from active duty and for a period of not less than 90 days following that release"), .review, 256185⟩
]
def art14402p1 : Array Rule := #[
  -- For 520 CMR 13.04(10) to apply, the Certificate holder must be given an Honorable Discharge, a General Discharge, or an Under Other than Honorable Conditions (UOTHC) Discharge as noted on their discharge and separation papers.
  ⟨.duty, "For 520 CMR 13.04(10) to apply, the Certificate holder", .yes, (.fact "Other than Honorable Conditions (UOTHC) Discharge as noted on their discharge and separation papers"), "be given an Honorable Discharge, a General Discharge, or an Under", [], (.fact "be given an Honorable Discharge, a General Discharge, or an Under"), .review, 256186⟩
]
def art14402 : Article := ⟨14402,"520 CMR 13.04",(art14402p0 ++ art14402p1)⟩

-- 520 CMR 13.05 https://www.mass.gov/regulations/520-CMR-1300-the-operation-of-horse-drawn-carriages-for-public-hire-on-public-roads-and-ways-of-the-commonwealth-to-ensure-public-safety
def art14403p0 : Array Rule := #[
  -- (1) The Driver shall obey all local and Commonwealth of Massachusetts traffic laws and traffic regulations.
  ⟨.duty, "The Driver", .yes, .no, "obey all local and Commonwealth of Massachusetts traffic laws and traffic regulations", [], (.fact "obey all local and Commonwealth of Massachusetts traffic laws and traffic regulations"), .review, 256187⟩,
  -- (2) The Driver shall keep daily work records on forms furnished upon licensing by the st Department and the Licensee shall maintain records for one year.
  ⟨.duty, "The Driver", (.fact "upon licensing by the st Department and the Licensee shall maintain records for one year"), .no, "keep daily work records on forms furnished", [], (.fact "keep daily work records on forms furnished"), .review, 256188⟩,
  -- On or before January 1 , the Licensee shall submit these records to the Department.
  ⟨.duty, "the Licensee", (.fact "On or before January 1"), .no, "submit these records to the Department", [], (.fact "submit these records to the Department"), .review, 256189⟩,
  -- A willfully false entry in the Record Book on Carriage Horses shall be sufficient cause for revocation or suspension of License or Certificate at any time.
  ⟨.duty, "A willfully false entry in the Record Book on Carriage Horses", .yes, .no, "be sufficient cause for revocation or suspension of License or Certificate at any time", [], (.fact "be sufficient cause for revocation or suspension of License or Certificate at any time"), .review, 256190⟩,
  -- Such daily work records for each month shall be kept in the Driver's compartment and always be accessible to the Commissioner or any Inspector.
  ⟨.duty, "Such daily work records for each month", .yes, .no, "be kept in the Driver's compartment and always be accessible to the Commissioner or any Inspector", [], (.fact "be kept in the Driver's compartment and always be accessible to the Commissioner or any Inspector"), .review, 256191⟩,
  -- All daily work record entries shall be legible so that they may be easily read.
  ⟨.duty, "All daily work record entries", .yes, .no, "be legible so that they may be easily read", [], (.fact "be legible so that they may be easily read"), .review, 256192⟩,
  -- Work records shall include the following:
  ⟨.inclusion, "Work records", .yes, .no, "the following", [], (.fact "the following"), .review, 256193⟩,
  -- (a) safety check of harness and carriage and emergency repairs;
  ⟨.statement, "", .yes, .no, "(a) safety check of harness and carriage and emergency repairs;", [], (.fact "(a) safety check of harness and carriage and emergency repairs;"), .nonoperative, 256194⟩,
  -- (b) log of number of passenger(s) per ride, number of rides, location and time of each pick-up and discharge;
  ⟨.statement, "", .yes, .no, "(b) log of number of passenger(s) per ride, number of rides, location and time of each pick-up and discharge;", [], (.fact "(b) log of number of passenger(s) per ride, number of rides, location and time of each pick-up and discharge;"), .nonoperative, 256195⟩,
  -- (c) schedule of horse including the time it began and ended work and dates worked;
  ⟨.statement, "", .yes, .no, "(c) schedule of horse including the time it began and ended work and dates worked;", [], (.fact "(c) schedule of horse including the time it began and ended work and dates worked;"), .nonoperative, 256196⟩,
  -- (d) schedule of rest and water periods horse worked;
  ⟨.statement, "", .yes, .no, "(d) schedule of rest and water periods horse worked;", [], (.fact "(d) schedule of rest and water periods horse worked;"), .nonoperative, 256197⟩,
  -- (e) any emergencies, unusual incidents or accidents;
  ⟨.statement, "", .yes, .no, "(e) any emergencies, unusual incidents or accidents;", [], (.fact "(e) any emergencies, unusual incidents or accidents;"), .nonoperative, 256198⟩,
  -- (f) any and all horse injuries, behavioral problems or maladies;
  ⟨.statement, "", .yes, .no, "(f) any and all horse injuries, behavioral problems or maladies;", [], (.fact "(f) any and all horse injuries, behavioral problems or maladies;"), .nonoperative, 256199⟩,
  -- (g) schedule of private functions of the day including the name of the horse and hours worked;
  ⟨.statement, "", .yes, .no, "(g) schedule of private functions of the day including the name of the horse and hours worked;", [], (.fact "(g) schedule of private functions of the day including the name of the horse and hours worked;"), .nonoperative, 256200⟩,
  -- and (h) apprenticeship records. (3) The Driver shall wear on their person in plain view a uniform photo identification badge identifying their full name and the name of the Licensee for whom they work.
  ⟨.duty, "and (h) apprenticeship records. (3) The Driver", .yes, .no, "wear on their person in plain view a uniform photo identification badge identifying their full name and the name of the Licensee for whom they work", [], (.fact "wear on their person in plain view a uniform photo identification badge identifying their full name and the name of the Licensee for whom they work"), .review, 256201⟩
]
def art14403 : Article := ⟨14403,"520 CMR 13.05",art14403p0⟩

-- 520 CMR 13.06 https://www.mass.gov/regulations/520-CMR-1300-the-operation-of-horse-drawn-carriages-for-public-hire-on-public-roads-and-ways-of-the-commonwealth-to-ensure-public-safety
def art14404p0 : Array Rule := #[
  -- (1) The Licensee will provide gloves to the Driver, should he request them.
  ⟨.procedure, "The Licensee", .yes, .no, "provide gloves to the Driver, should he request them", [], (.fact "provide gloves to the Driver, should he request them"), .review, 256202⟩,
  -- (2) All Drivers must carry their Certificate of Competency on their person at all times while operating a Horse Drawn Carriage and shall furnish the Certificate of Competency for inspection at the request of the Inspector.
  ⟨.duty, "All Drivers", .yes, .no, "carry their Certificate of Competency on their person at all times while operating a Horse Drawn Carriage and shall furnish the Certificate of Competency for inspection at the request of the Inspector", [], (.both (.fact "carry their Certificate of Competency on their person at all times while operating a Horse Drawn Carriage") (.fact "furnish the Certificate of Competency for inspection at the request of the Inspector")), .review, 256203⟩,
  -- (3) All Drivers must carry their valid and current driver's license to operate a motor vehicle at all times while operating a Horse Drawn Carriage and shall furnish the license for inspection at the request of the Inspector.
  ⟨.duty, "All Drivers", .yes, .no, "carry their valid and current driver's license to operate a motor vehicle at all times while operating a Horse Drawn Carriage and shall furnish the license for inspection at the request of the Inspector", [], (.both (.fact "carry their valid and current driver's license to operate a motor vehicle at all times while operating a Horse Drawn Carriage") (.fact "furnish the license for inspection at the request of the Inspector")), .review, 256204⟩,
  -- (4) If any Horse Drawn Carriage becomes unsafe for operation as determined by the Inspector or the Commissioner, the Inspector or Commissioner may order operations to cease and desist immediately until they are made safe for operation or for a period of time to be determined by the Inspector or the Commissioner.
  ⟨.permission, "the Inspector or Commissioner", (.fact "If any Horse Drawn Carriage becomes unsafe for operation as determined by the Inspector or the Commissioner"), .no, "order operations to cease and desist immediately until they are made safe for operation or for a period of time to be determined by the Inspector or the Commissioner", [], (.fact "order operations to cease and desist immediately until they are made safe for operation or for a period of time to be determined by the Inspector or the Commissioner"), .review, 256205⟩,
  -- (5) The Licensee shall make available to the Drivers copies of 520 CMR 13.00 upon request.
  ⟨.duty, "The Licensee", (.fact "upon request"), .no, "make available to the Drivers copies of 520 CMR 13.00", [], (.fact "make available to the Drivers copies of 520 CMR 13.00"), .review, 256206⟩
]
def art14404 : Article := ⟨14404,"520 CMR 13.06",art14404p0⟩

-- 520 CMR 13.07 https://www.mass.gov/regulations/520-CMR-1300-the-operation-of-horse-drawn-carriages-for-public-hire-on-public-roads-and-ways-of-the-commonwealth-to-ensure-public-safety
def art14405p0 : Array Rule := #[
  -- (1) All Horse Drawn Carriages shall be inspected prior to the granting of a Horse Drawn Carriage License or its renewal by an Inspector.
  ⟨.duty, "All Horse Drawn Carriages", .yes, .no, "be inspected prior to the granting of a Horse Drawn Carriage License or its renewal by an Inspector", [], (.fact "be inspected prior to the granting of a Horse Drawn Carriage License or its renewal by an Inspector"), .review, 256207⟩,
  -- (2) The Inspector may cause any Horse Drawn Carriage to be inspected as often as the Commissioner or Inspector shall determine to ensure the safety of the public and/or of the horses.
  ⟨.permission, "The Inspector", .yes, .no, "cause any Horse Drawn Carriage to be inspected as often as the Commissioner or Inspector shall determine to ensure the safety of the public and/or of the horses", [], (.fact "cause any Horse Drawn Carriage to be inspected as often as the Commissioner or Inspector shall determine to ensure the safety of the public and/or of the horses"), .review, 256208⟩
]
def art14405 : Article := ⟨14405,"520 CMR 13.07",art14405p0⟩

-- 520 CMR 13.08 https://www.mass.gov/regulations/520-CMR-1300-the-operation-of-horse-drawn-carriages-for-public-hire-on-public-roads-and-ways-of-the-commonwealth-to-ensure-public-safety
def art14406p0 : Array Rule := #[
  -- (1) No Horse Drawn Carriage shall be permitted to operate unless a valid license plate is issued by the Commissioner and said plate is attached to the rear of the carriage.
  ⟨.ban, "Horse Drawn Carriage", .yes, (.fact "unless a valid license plate is issued by the Commissioner and said plate is attached to the rear of the carriage"), "be permitted to operate", [], (.fact "be permitted to operate"), .review, 256209⟩,
  -- (2) Each Horse Drawn Carriage shall have a card permanently, legibly and conspicuously affixed to the carriage which shall contain the current Horse Drawn Carriage License number, business name, passenger capacity, schedule of rates if applicable, and name and phone number of the Licensee and state the following: "THIS HORSE, CARRIAGE AND DRIVER ARE LICENSED BY THE COMMONWEALTH OF MASSACHUSETTS.
  ⟨.duty, "Each Horse Drawn Carriage", (.fact "if applicable, and name and phone number of the Licensee and state the following: \"THIS HORSE, CARRIAGE AND DRIVER ARE LICENSED BY THE COMMONWEALTH OF MASSACHUSETTS"), .no, "have a card permanently, legibly and conspicuously affixed to the carriage which shall contain the current Horse Drawn Carriage License number, business name, passenger capacity, schedule of rates", [], (.fact "have a card permanently, legibly and conspicuously affixed to the carriage which shall contain the current Horse Drawn Carriage License number, business name, passenger capacity, schedule of rates"), .review, 256210⟩,
  -- THEY ARE INSPECTED BY THE DEPARTMENT OF PUBLIC SAFETY IN ACCORDANCE WITH M.G.L. c. 22, § 20.
  ⟨.statement, "", .yes, .no, "THEY ARE INSPECTED BY THE DEPARTMENT OF PUBLIC SAFETY IN ACCORDANCE WITH M.G.L. c. 22, § 20.", [], (.fact "THEY ARE INSPECTED BY THE DEPARTMENT OF PUBLIC SAFETY IN ACCORDANCE WITH M.G.L. c. 22, § 20."), .nonoperative, 256211⟩,
  -- REPORT ANY PUBLIC SAFETY CONCERNS TO THE DEPARTMENT OF PUBLIC SAFETY at 617-727-3200 or by email: dpsinfo@massmail.state.ma.us.
  ⟨.statement, "", .yes, .no, "REPORT ANY PUBLIC SAFETY CONCERNS TO THE DEPARTMENT OF PUBLIC SAFETY at 617-727-3200 or by email: dpsinfo@massmail.state.ma.us.", [], (.fact "REPORT ANY PUBLIC SAFETY CONCERNS TO THE DEPARTMENT OF PUBLIC SAFETY at 617-727-3200 or by email: dpsinfo@massmail.state.ma.us."), .nonoperative, 256212⟩,
  -- (3) No Horse Drawn Carriage shall be drawn by more than one horse simultaneously unless designed as a multi-hitch vehicle and licensed as such.
  ⟨.ban, "Horse Drawn Carriage", .yes, (.fact "unless designed as a multi-hitch vehicle and licensed as such"), "be drawn by more than one horse simultaneously", [], (.fact "be drawn by more than one horse simultaneously"), .review, 256213⟩,
  -- (4) Each Horse Drawn Carriage shall have wheels that spin freely.
  ⟨.duty, "Each Horse Drawn Carriage", .yes, .no, "have wheels that spin freely", [], (.fact "have wheels that spin freely"), .draft, 256214⟩,
  -- (5) Each Horse Drawn Carriage shall be equipped with a device to catch manure.
  ⟨.duty, "Each Horse Drawn Carriage", .yes, .no, "be equipped with a device to catch manure", [], (.fact "be equipped with a device to catch manure"), .review, 256215⟩,
  -- The device shall not be affixed to any part of the horse's body and shall be emptied at least after every second use.
  ⟨.ban, "The device", .yes, .no, "be affixed to any part of the horse's body and shall be emptied at least after every second use", [], (.fact "be affixed to any part of the horse's body and shall be emptied at least after every second use"), .review, 256216⟩,
  -- Curb stands shall be washed free of urine as often as needed.
  ⟨.duty, "Curb stands", .yes, .no, "be washed free of urine as often as needed", [], (.fact "be washed free of urine as often as needed"), .review, 256217⟩,
  -- (6) Each Horse Drawn Carriage shall have in good working order the following: electric turn signals, tail lights, and front lights that are visible from 500 feet.
  ⟨.duty, "Each Horse Drawn Carriage", .yes, .no, "have in good working order the following: electric turn signals, tail lights, and front lights that are visible from 500 feet", [], (.fact "have in good working order the following: electric turn signals, tail lights, and front lights that are visible from 500 feet"), .review, 256218⟩,
  -- Lights shall be used during the period between one hour after sunset to one hour before sunrise as well as any period when visibility is poor.
  ⟨.duty, "Lights", (.fact "when visibility is poor"), .no, "be used during the period between one hour after sunset to one hour before sunrise as well as any period", [], (.fact "be used during the period between one hour after sunset to one hour before sunrise as well as any period"), .review, 256219⟩,
  -- (7) Each Horse Drawn Carriage shall have reflective white material placed along the length of the shafts of the carriage, which normally parallel the body, head, and legs of the horse.
  ⟨.duty, "Each Horse Drawn Carriage", .yes, .no, "have reflective white material placed along the length of the shafts of the carriage, which normally parallel the body, head, and legs of the horse", [], (.fact "have reflective white material placed along the length of the shafts of the carriage, which normally parallel the body, head, and legs of the horse"), .review, 256220⟩,
  -- (8) Each Horse Drawn Carriage shall have reflectorized slow moving emblem on the rear of the carriage of a size no smaller than 12"x12"x12".
  ⟨.duty, "Each Horse Drawn Carriage", .yes, .no, "have reflectorized slow moving emblem on the rear of the carriage of a size no smaller than 12\"x12\"x12\"", [], (.fact "have reflectorized slow moving emblem on the rear of the carriage of a size no smaller than 12\"x12\"x12\""), .draft, 256221⟩,
  -- The emblem shall be kept clean and in good repair.
  ⟨.duty, "The emblem", .yes, .no, "be kept clean and in good repair", [], (.fact "be kept clean and in good repair"), .review, 256222⟩,
  -- (9) Harness, bridles, breaching bits, and padding shall be appropriately sized, cleaned and adjusted daily for each horse before use and shall be kept clean and in good repair.
  ⟨.duty, "Harness, bridles, breaching bits, and padding", .yes, .no, "be appropriately sized, cleaned and adjusted daily for each horse before use and shall be kept clean and in good repair", [], (.both (.fact "be appropriately sized, cleaned and adjusted daily for each horse before use") (.fact "be kept clean and in good repair")), .review, 256223⟩,
  -- (10) Harnesses shall be kept oiled and cleaned so as to be supple at all times.
  ⟨.duty, "Harnesses", .yes, .no, "be kept oiled and cleaned so as to be supple at all times", [], (.fact "be kept oiled and cleaned so as to be supple at all times"), .review, 256224⟩,
  -- Harnesses shall be kept free of makeshift repairs such as, but not limited to, wire, rope, and weak and rusting chains.
  ⟨.duty, "Harnesses", .yes, .no, "be kept free of makeshift repairs such as, but not limited to, wire, rope, and weak and rusting chains", [], (.fact "be kept free of makeshift repairs such as, but not limited to, wire, rope, and weak and rusting chains"), .review, 256225⟩,
  -- (11) Horse Drawn Carriages shall be curbed for work in areas designated by standard red and white state used regulatory signs.
  ⟨.duty, "Horse Drawn Carriages", .yes, .no, "be curbed for work in areas designated by standard red and white state used regulatory signs", [], (.fact "be curbed for work in areas designated by standard red and white state used regulatory signs"), .review, 256226⟩,
  -- Such designated curbed space is subject to prior approval from local authorities.
  ⟨.scope, "Such designated curbed space", .yes, .no, "prior approval from local authorities", [], (.fact "prior approval from local authorities"), .review, 256227⟩,
  -- These regulatory signs shall read: "CARRIAGE HORSE AREA EXERCISE CAUTION" Designated curb space shall provide protection from extremes of weather, as seasonally appropriate, including but not limited to shade during hot months, protection from high winds, and be blanketing in cold months.
  ⟨.duty, "These regulatory signs", .yes, .no, "read: \"CARRIAGE HORSE AREA EXERCISE CAUTION\" Designated curb space shall provide protection from extremes of weather, as seasonally appropriate, including but not limited to shade during hot months, protection from high winds, and be blanketing in cold months", [], (.fact "read: \"CARRIAGE HORSE AREA EXERCISE CAUTION\" Designated curb space shall provide protection from extremes of weather, as seasonally appropriate, including but not limited to shade during hot months, protection from high winds, and be blanketing in cold months"), .review, 256228⟩,
  -- Reasonable care shall be taken to protect horses, carriages and passengers from traffic.
  ⟨.duty, "Reasonable care", .yes, .no, "be taken to protect horses, carriages and passengers from traffic", [], (.fact "be taken to protect horses, carriages and passengers from traffic"), .review, 256229⟩,
  -- Passengers shall be picked up and discharged only at areas designated as a "CARRIAGE HORSE AREA".
  ⟨.duty, "Passengers", .yes, .no, "be picked up and discharged only at areas designated as a \"CARRIAGE HORSE AREA\"", [], (.fact "be picked up and discharged only at areas designated as a \"CARRIAGE HORSE AREA\""), .review, 256230⟩,
  -- (12) Variance Procedure. (a) If the applicant believes that full compliance with 520 CMR 13.00 is overly burden­ some, the applicant may apply to the Commissioner for a variance from 520 CMR 13.00.
  ⟨.permission, "Variance Procedure. (a) the applicant", (.fact "If the applicant believes that full compliance with 520 CMR 13.00 is overly burden­ some"), .no, "apply to the Commissioner for a variance from 520 CMR 13.00", [], (.fact "apply to the Commissioner for a variance from 520 CMR 13.00"), .review, 256231⟩,
  -- The burden is on the applicant to demonstrate in writing to the Department that the granting of the variance would not compromise public safety or otherwise undermine the purpose of 520 CMR 13.00.
  ⟨.purpose, "The burden is on the applicant to demonstrate in writing to the Department", (.fact "that the granting of the variance would not compromise public safety or otherwise undermine the"), .no, "520 CMR 13.00", [], (.fact "520 CMR 13.00"), .review, 256232⟩
]
def art14406p1 : Array Rule := #[
  -- Application for variance shall be made on a form provided by the Department for this purpose, shall contain such information as is required by the Department, and shall be signed by the applicant.
  ⟨.duty, "Application for variance", .yes, .no, "be made on a form provided by the Department for this purpose, shall contain such information as is required by the Department, and shall be signed by the applicant", [], (.fact "be made on a form provided by the Department for this purpose, shall contain such information as is required by the Department, and shall be signed by the applicant"), .review, 256233⟩,
  -- (b) Upon receipt of an application for a variance, the Commissioner or his or her designee may: 1.
  ⟨.permission, "the Commissioner or his or her designee", (.fact "Upon receipt of an application for a variance"), .no, "1", [], (.fact "1"), .review, 256234⟩,
  -- Grant the application with whatever conditions are deemed appropriate;
  ⟨.construction, "Grant the application with whatever conditions", .yes, .no, "appropriate", [], (.fact "appropriate"), .review, 256235⟩,
  -- or 2. Deny the application without a hearing.
  ⟨.statement, "", .yes, .no, "or 2. Deny the application without a hearing.", [], (.fact "or 2. Deny the application without a hearing."), .nonoperative, 256236⟩,
  -- (c) Any person aggrieved by this decision may file a request for an adjudicatory hearing with the Department within 30 days of receipt of the decision.
  ⟨.permission, "Any person aggrieved by this decision", .yes, .no, "file a request for an adjudicatory hearing with the Department within 30 days of receipt of the decision", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "file a request for an adjudicatory hearing with the Department within 30 days of receipt of the decision"), .review, 256237⟩,
  -- All adjudicatory hearings shall be held in accordance with the provisions of M.G.L. c. 30A and 801 CMR 1.02: Informal/Fair Hearing Rules.
  ⟨.duty, "All adjudicatory hearings", .yes, .no, "be held in accordance with the provisions of M.G.L. c. 30A and 801 CMR 1.02: Informal/Fair Hearing Rules", [], (.fact "be held in accordance with the provisions of M.G.L. c. 30A and 801 CMR 1.02: Informal/Fair Hearing Rules"), .review, 256238⟩,
  -- Any person aggrieved by a decision made after a hearing may appeal to the Superior Court in accordance with M.G.L. c. 30A, § 14.
  ⟨.permission, "Any person aggrieved by a decision made after a hearing", .yes, .no, "appeal to the Superior Court in accordance with M.G.L. c. 30A, § 14", [], (.fact "appeal to the Superior Court in accordance with M.G.L. c. 30A, § 14"), .draft, 256239⟩
]
def art14406 : Article := ⟨14406,"520 CMR 13.08",(art14406p0 ++ art14406p1)⟩

-- 520 CMR 13.09 https://www.mass.gov/regulations/520-CMR-1300-the-operation-of-horse-drawn-carriages-for-public-hire-on-public-roads-and-ways-of-the-commonwealth-to-ensure-public-safety
def art14407p0 : Array Rule := #[
  -- (1) Horses shall never be left unattended.
  ⟨.duty, "Horses", .yes, .no, "never be left unattended", [], (.fact "never be left unattended"), .draft, 256240⟩,
  -- Only the Driver and either an employed Groom or an Apprentice employed by the Licensee under the direct supervision of the Driver may occupy the Driver's seat while the Horse Drawn Carriage is not in operation.
  ⟨.permission, "Only the Driver and either an employed Groom or an Apprentice employed by the Licensee under the direct supervision of the Driver", .yes, .no, "occupy the Driver's seat while the Horse Drawn Carriage is not in operation", [], (.fact "occupy the Driver's seat while the Horse Drawn Carriage is not in operation"), .review, 256241⟩,
  -- (2) Only the Driver or an Apprentice employed by the Licensee under the direct supervision of the Driver may occupy the Driver's seat while the Horse Drawn Carriage is in operation.
  ⟨.permission, "Only the Driver or an Apprentice employed by the Licensee under the direct supervision of the Driver", .yes, .no, "occupy the Driver's seat while the Horse Drawn Carriage is in operation", [], (.fact "occupy the Driver's seat while the Horse Drawn Carriage is in operation"), .review, 256242⟩,
  -- The Driver or Apprentice must have the Horse and Carriage under control at all times.
  ⟨.duty, "The Driver or Apprentice", .yes, .no, "have the Horse and Carriage under control at all times", [], (.fact "have the Horse and Carriage under control at all times"), .review, 256243⟩,
  -- The Driver or Apprentice shall remain seated and maintain control of the lines of the horse while passengers are getting on and off the Horse Drawn Carriage.
  ⟨.duty, "The Driver or Apprentice", .yes, .no, "remain seated and maintain control of the lines of the horse while passengers are getting on and off the Horse Drawn Carriage", [], (.fact "remain seated and maintain control of the lines of the horse while passengers are getting on and off the Horse Drawn Carriage"), .review, 256244⟩,
  -- The Driver or Apprentice shall ensure that passengers do not enter or exit the carriage when the Driver is not on the box and seated.
  ⟨.duty, "The Driver or Apprentice", (.fact "when the Driver is not on the box and seated"), .no, "ensure that passengers do not enter or exit the carriage", [], (.fact "ensure that passengers do not enter or exit the carriage"), .review, 256245⟩,
  -- (3) Horse Drawn Carriages shall be driven only during the hours and on routes previously endorsed by local authorities and subsequently approved by the Commissioner as designated in the Licensee's application.
  ⟨.duty, "Horse Drawn Carriages", .yes, .no, "be driven only during the hours and on routes previously endorsed by local authorities and subsequently approved by the Commissioner as designated in the Licensee's application", [], (.fact "be driven only during the hours and on routes previously endorsed by local authorities and subsequently approved by the Commissioner as designated in the Licensee's application"), .review, 256246⟩,
  -- (4) No single fare shall exceed 30 minutes.
  ⟨.ban, "single fare", .yes, .no, "exceed 30 minutes", [], (.fact "exceed 30 minutes"), .draft, 256247⟩,
  -- There shall be not less than a five minute break between fares.
  ⟨.duty, "There", .yes, .no, "be not less than a five minute break between fares", [], (.fact "be not less than a five minute break between fares"), .review, 256248⟩,
  -- (5) Horse Drawn Carriages shall not be pulled at a speed faster than a slow trot.
  ⟨.ban, "Horse Drawn Carriages", .yes, .no, "be pulled at a speed faster than a slow trot", [], (.fact "be pulled at a speed faster than a slow trot"), .review, 256249⟩,
  -- When traffic permits carriages shall be pulled at a horse's walking pace.
  ⟨.duty, "", (.fact "When traffic permits carriages"), .no, "be pulled at a horse's walking pace", [], (.fact "be pulled at a horse's walking pace"), .review, 256250⟩
]
def art14407 : Article := ⟨14407,"520 CMR 13.09",art14407p0⟩

-- 520 CMR 13.10 https://www.mass.gov/regulations/520-CMR-1300-the-operation-of-horse-drawn-carriages-for-public-hire-on-public-roads-and-ways-of-the-commonwealth-to-ensure-public-safety
def art14408p0 : Array Rule := #[
  -- Safety (1) Horse Drawn Carriages shall not be driven during adverse weather conditions, which shall include, but not be restricted to snow, ice, heavy rain, slippery conditions or extreme cold, heat or humidity.
  ⟨.ban, "Safety (1) Horse Drawn Carriages", .yes, .no, "be driven during adverse weather conditions, which shall include, but not be restricted to snow, ice, heavy rain, slippery conditions or extreme cold, heat or humidity", [], (.fact "be driven during adverse weather conditions, which shall include, but not be restricted to snow, ice, heavy rain, slippery conditions or extreme cold, heat or humidity"), .review, 256251⟩,
  -- (2) Horses shall not be worked in temperatures over 90°F or below 18°F according to the U.S.
  ⟨.ban, "Horses", .yes, .no, "be worked in temperatures over 90°F or below 18°F according to the U.S", [], (.fact "be worked in temperatures over 90°F or below 18°F according to the U.S"), .review, 256252⟩,
  -- Weather Bureau; or if, in the opinion of an Inspector, it appears that a horse is in danger because of extreme temperature.
  ⟨.statement, "", .yes, .no, "Weather Bureau; or if, in the opinion of an Inspector, it appears that a horse is in danger because of extreme temperature.", [], (.fact "Weather Bureau; or if, in the opinion of an Inspector, it appears that a horse is in danger because of extreme temperature."), .nonoperative, 256253⟩
]
def art14408 : Article := ⟨14408,"520 CMR 13.10",art14408p0⟩

-- 520 CMR 13.11 https://www.mass.gov/regulations/520-CMR-1300-the-operation-of-horse-drawn-carriages-for-public-hire-on-public-roads-and-ways-of-the-commonwealth-to-ensure-public-safety
def art14409p0 : Array Rule := #[
  -- (1) A complete written report signed by the Driver and Licensee shall be submitted to the Commissioner and local police departments within 72 hours of any accident injury involving property, passengers, drivers or horse.
  ⟨.duty, "A complete written report signed by the Driver and Licensee", .yes, .no, "be submitted to the Commissioner and local police departments within 72 hours of any accident injury involving property, passengers, drivers or horse", [⟨"within 72 hours",.le,72,1,"hour"⟩], (.fact "be submitted to the Commissioner and local police departments within 72 hours of any accident injury involving property, passengers, drivers or horse"), .review, 256254⟩,
  -- (2) Said reports shall be on a form furnished by the Department and shall include:
  ⟨.duty, "Said reports", .yes, .no, "be on a form furnished by the Department and shall include", [], (.both (.fact "be on a form furnished by the Department") (.fact "include")), .review, 256255⟩,
  -- (1) the proper identification of incident;
  ⟨.statement, "", .yes, .no, "(1) the proper identification of incident;", [], (.fact "(1) the proper identification of incident;"), .nonoperative, 256256⟩,
  -- (2) names and addresses of all parties involved and witnesses;
  ⟨.statement, "", .yes, .no, "(2) names and addresses of all parties involved and witnesses;", [], (.fact "(2) names and addresses of all parties involved and witnesses;"), .nonoperative, 256257⟩,
  -- (3) names of anyagency/person who rendered medical service to victims and/or the medical facility to where they were transferred;
  ⟨.statement, "", .yes, .no, "(3) names of anyagency/person who rendered medical service to victims and/or the medical facility to where they were transferred;", [], (.fact "(3) names of anyagency/person who rendered medical service to victims and/or the medical facility to where they were transferred;"), .nonoperative, 256258⟩,
  -- and (4) the name of the veterinarian who examined the horse within 72 hours of the accident only in those instances in which physical contact was made with such horse and/or in which such horse exhibits any evidence of apparent injury.
  ⟨.statement, "", .yes, .no, "and (4) the name of the veterinarian who examined the horse within 72 hours of the accident only in those instances in which physical contact was made with such horse and/or in which such horse exhibits any evidence of apparent injury.", [], (.fact "and (4) the name of the veterinarian who examined the horse within 72 hours of the accident only in those instances in which physical contact was made with such horse and/or in which such horse exhibits any evidence of apparent injury."), .nonoperative, 256259⟩
]
def art14409 : Article := ⟨14409,"520 CMR 13.11",art14409p0⟩

-- 520 CMR 13.12 https://www.mass.gov/regulations/520-CMR-1300-the-operation-of-horse-drawn-carriages-for-public-hire-on-public-roads-and-ways-of-the-commonwealth-to-ensure-public-safety
def art14410p0 : Array Rule := #[
  -- Suspension or Revocation of Certificate of Competency or License.
  ⟨.statement, "", .yes, .no, "Suspension or Revocation of Certificate of Competency or License.", [], (.fact "Suspension or Revocation of Certificate of Competency or License."), .nonoperative, 256260⟩,
  -- (1) Administrative action, up to and including revocation of a License or Certificate of Competency may be taken for the following reasons:
  ⟨.permission, "Administrative action, up to and including revocation of a License or Certificate of Competency", .yes, .no, "be taken for the following reasons", [], (.fact "be taken for the following reasons"), .review, 256261⟩,
  -- (a) Failure to properly maintain records pursuant to 520 CMR 13.05(2);
  ⟨.statement, "", .yes, .no, "(a) Failure to properly maintain records pursuant to 520 CMR 13.05(2);", [], (.fact "(a) Failure to properly maintain records pursuant to 520 CMR 13.05(2);"), .nonoperative, 256262⟩,
  -- (b) Operating in a manner likely to cause injury;
  ⟨.statement, "", .yes, .no, "(b) Operating in a manner likely to cause injury;", [], (.fact "(b) Operating in a manner likely to cause injury;"), .nonoperative, 256263⟩,
  -- (c) Operating a Horse Drawn Carriage without proper authorization from the Department;
  ⟨.statement, "", .yes, .no, "(c) Operating a Horse Drawn Carriage without proper authorization from the Department;", [], (.fact "(c) Operating a Horse Drawn Carriage without proper authorization from the Department;"), .nonoperative, 256264⟩,
  -- (d) The knowing submission of false, invalid, incorrect or fraudulent information to the Department;
  ⟨.statement, "", .yes, .no, "(d) The knowing submission of false, invalid, incorrect or fraudulent information to the Department;", [], (.fact "(d) The knowing submission of false, invalid, incorrect or fraudulent information to the Department;"), .nonoperative, 256265⟩,
  -- (e) Failure to maintain the required insurance;
  ⟨.statement, "", .yes, .no, "(e) Failure to maintain the required insurance;", [], (.fact "(e) Failure to maintain the required insurance;"), .nonoperative, 256266⟩,
  -- (f) Permitting an individual to operate the Horse Drawn Carriage who does not have a Certificate of Competency except for an Apprentice who is fulfilling apprenticeship requirements under direct personal supervision of a certified Driver;
  ⟨.statement, "", .yes, .no, "(f) Permitting an individual to operate the Horse Drawn Carriage who does not have a Certificate of Competency except for an Apprentice who is fulfilling apprenticeship requirements under direct personal supervision of a certified Driver;", [], (.fact "(f) Permitting an individual to operate the Horse Drawn Carriage who does not have a Certificate of Competency except for an Apprentice who is fulfilling apprenticeship requirements under direct personal supervision of a certified Driver;"), .nonoperative, 256267⟩,
  -- (g) Failure to take corrective action as ordered pursuant to 520 CMR 13.04(16);
  ⟨.statement, "", .yes, .no, "(g) Failure to take corrective action as ordered pursuant to 520 CMR 13.04(16);", [], (.fact "(g) Failure to take corrective action as ordered pursuant to 520 CMR 13.04(16);"), .nonoperative, 256268⟩,
  -- (h) Any violation of an automobile law as defined by M.G.L. c. 90C § 1 or of a local motor vehicle law or regulation is subject to ticketing and fines as established by the Commonwealth and/or the town or locality;
  ⟨.scope, "Any violation of an automobile law as defined by M.G.L. c. 90C § 1 or of a local motor vehicle law or regulation", .yes, .no, "ticketing and fines as established by the Commonwealth and/or the town or locality", [], (.fact "ticketing and fines as established by the Commonwealth and/or the town or locality"), .review, 256269⟩,
  -- (i) For any violation of any provision of 520 CMR 13.00.
  ⟨.statement, "", .yes, .no, "(i) For any violation of any provision of 520 CMR 13.00.", [], (.fact "(i) For any violation of any provision of 520 CMR 13.00."), .nonoperative, 256270⟩,
  -- (2) Whoever violates any provision of 520 CMR 13.00 or prevents or attempts to prevent the Commissioner or any Inspector or any other person designated by the Commissioner from entering on any premises in the discharge of his or her duties or receiving requested information or documents with respect to this act shall be punished by a fine of not less than $250 nor more than $3,000.
  ⟨.sanction, "Whoever violates any provision of 520 CMR 13.00 or prevents or attempts to prevent the Commissioner or any Inspector or any other person designated by the Commissioner from entering on any premises in the discharge of his or her duties or receiving requested information or documents with respect to this act", .yes, .no, "shall be punished by a fine of not less than $250 nor more than $3,000", [⟨"not less than $250",.ge,250,1,"dollar"⟩], (.fact "shall be punished by a fine of not less than $250 nor more than $3,000"), .review, 256271⟩,
  -- (3) Notice of Violations; Hearing and Appeals.
  ⟨.statement, "", .yes, .no, "(3) Notice of Violations; Hearing and Appeals.", [], (.fact "(3) Notice of Violations; Hearing and Appeals."), .nonoperative, 256272⟩,
  -- (a) Notice of Violation. The Department shall send written notice of the alleged violation(s) to the Licensee or holder of the Certificate of Competency.
  ⟨.duty, "Notice of Violation. The Department", .yes, .no, "send written notice of the alleged violation(s) to the Licensee or holder of the Certificate of Competency", [], (.fact "send written notice of the alleged violation(s) to the Licensee or holder of the Certificate of Competency"), .review, 256273⟩,
  -- (b) Hearings. All hearings held pursuant to 520 CMR 13.12 shall be conducted in accordance with 801 CMR 1.02: Informal/Fair Hearing Rules and M.G.L. c. 30A.
  ⟨.duty, "Hearings. All hearings held pursuant to 520 CMR 13.12", .yes, .no, "be conducted in accordance with 801 CMR 1.02: Informal/Fair Hearing Rules and M.G.L. c. 30A", [], (.fact "be conducted in accordance with 801 CMR 1.02: Informal/Fair Hearing Rules and M.G.L. c. 30A"), .review, 256274⟩,
  -- (c) Appeal. Any person aggrieved by a determination of the Commissioner or his or her designee may appeal to the Superior Court in accordance with M.G.L. c. 30A, § 14.
  ⟨.permission, "Appeal. Any person aggrieved by a determination of the Commissioner or his or her designee", .yes, .no, "appeal to the Superior Court in accordance with M.G.L. c. 30A, § 14", [], (.fact "appeal to the Superior Court in accordance with M.G.L. c. 30A, § 14"), .review, 256275⟩,
  -- (4) Appeals. (a) A person aggrieved by the decision of the Commissioner or Inspector in suspending or revoking the Licensee to act as a licensed Horse Drawn Carriage Company, or a Certificate of Competency to be a Carriage Horse Driver may, within ten days, make written demand upon the Commissioner for a hearing before the Commissioner or his or her designee to determine the reasonableness of the Commissioner's action.
  ⟨.permission, "Appeals. (a) A person aggrieved by the decision of the Commissioner or Inspector in suspending or revoking the Licensee to act as a licensed Horse Drawn Carriage Company, or a Certificate of Competency to be a Carriage Horse Driver", (.fact "upon the Commissioner for a hearing before the Commissioner or his or her designee to determine the reasonableness of the Commissioner's action"), .no, "within ten days, make written demand", [⟨"within ten days",.le,10,1,"day"⟩], (.fact "within ten days, make written demand"), .review, 256276⟩,
  -- The hearing shall be held promptly and in accordance with M.G.L. c. 30A and 801 CMR 1.02: Informal/Fair Hearing Rules.
  ⟨.duty, "The hearing", .yes, .no, "be held promptly and in accordance with M.G.L. c. 30A and 801 CMR 1.02: Informal/Fair Hearing Rules", [], (.fact "be held promptly and in accordance with M.G.L. c. 30A and 801 CMR 1.02: Informal/Fair Hearing Rules"), .review, 256277⟩,
  -- (b) Any person aggrieved by a decision made after a hearing may appeal to the Superior Court in accordance with M.G.L. c. 30A § 14.
  ⟨.permission, "Any person aggrieved by a decision made after a hearing", .yes, .no, "appeal to the Superior Court in accordance with M.G.L. c. 30A § 14", [], (.fact "appeal to the Superior Court in accordance with M.G.L. c. 30A § 14"), .draft, 256278⟩
]
def art14410 : Article := ⟨14410,"520 CMR 13.12",art14410p0⟩

-- 520 CMR 13.13 https://www.mass.gov/regulations/520-CMR-1300-the-operation-of-horse-drawn-carriages-for-public-hire-on-public-roads-and-ways-of-the-commonwealth-to-ensure-public-safety
def art14411p0 : Array Rule := #[
  -- Driver Applicants who have a minimum of two cumulative years of full time carriage horse driving experience without incident and have not been previously found in violation of any rules or regulations of any locality within which they operated shall be exempted from 520 CMR 13.04(1) through (3).
  ⟨.duty, "Driver Applicants", (.fact "who have a minimum of two cumulative years of full time carriage horse driving experience without incident and have not been previously found in violation of any rules or regulations of any locality within which they operated"), .no, "be exempted from 520 CMR 13.04(1) through (3)", [], (.fact "be exempted from 520 CMR 13.04(1) through (3)"), .review, 256279⟩,
  -- Such person shall submit to the Commissioner sworn documentation together with application for Certificate of Competency to be a carriage horse Driver and $50 fee attesting to this experience.
  ⟨.duty, "Such person", .yes, .no, "submit to the Commissioner sworn documentation together with application for Certificate of Competency to be a carriage horse Driver and $50 fee attesting to this experience", [], (.fact "submit to the Commissioner sworn documentation together with application for Certificate of Competency to be a carriage horse Driver and $50 fee attesting to this experience"), .review, 256280⟩,
  -- Documentation shall include letters of recommendation as to the skill and knowledge of the applicant pertaining to: driving a horse and carriage;
  ⟨.inclusion, "Documentation", .yes, .no, "letters of recommendation as to the skill and knowledge of the applicant pertaining to: driving a horse and carriage", [], (.fact "letters of recommendation as to the skill and knowledge of the applicant pertaining to: driving a horse and carriage"), .review, 256281⟩,
  -- and, public safety rules of the road for the Commonwealth of Massachusetts.
  ⟨.statement, "", .yes, .no, "and, public safety rules of the road for the Commonwealth of Massachusetts.", [], (.fact "and, public safety rules of the road for the Commonwealth of Massachusetts."), .nonoperative, 256282⟩,
  -- Such documentation shall come from the employer(s) for whom said Driver worked or from professional driving club judges or officials.
  ⟨.duty, "Such documentation", .yes, .no, "come from the employer(s) for whom said Driver worked or from professional driving club judges or officials", [], (.fact "come from the employer(s) for whom said Driver worked or from professional driving club judges or officials"), .review, 256283⟩,
  -- If self-employed, such documentation shall come from the city officials to whom the self-employed Driver reported in the city(s) which hosted the carriage horse operation or professional driving club judges or officials.
  ⟨.duty, "such documentation", (.fact "If self-employed"), .no, "come from the city officials to whom the self-employed Driver reported in the city(s) which hosted the carriage horse operation or professional driving club judges or officials", [], (.fact "come from the city officials to whom the self-employed Driver reported in the city(s) which hosted the carriage horse operation or professional driving club judges or officials"), .review, 256284⟩,
  -- Such documentation shall cover the full two years experience.
  ⟨.duty, "Such documentation", .yes, .no, "cover the full two years experience", [], (.fact "cover the full two years experience"), .draft, 256285⟩,
  -- REGULATORY AUTHORITY 520 CMR 13.00: M.G.L. c. 22, § 20.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 520 CMR 13.00: M.G.L. c. 22, § 20.", [], (.fact "REGULATORY AUTHORITY 520 CMR 13.00: M.G.L. c. 22, § 20."), .nonoperative, 256286⟩
]
def art14411 : Article := ⟨14411,"520 CMR 13.13",art14411p0⟩

-- 520 CMR 14.01 https://www.mass.gov/regulations/520-CMR-1400-excavation-and-trench-safety
def art14412p0 : Array Rule := #[
  -- (1) Purpose and Scope. (a) 520 CMR 14.00 is promulgated by the Department of Public Safety in conjunction with the Division of Occupational Safety pursuant to authority granted by M.G.L. c. 82A, § 1.
  ⟨.statement, "", .yes, .no, "(1) Purpose and Scope. (a) 520 CMR 14.00 is promulgated by the Department of Public Safety in conjunction with the Division of Occupational Safety pursuant to authority granted by M.G.L. c. 82A, § 1.", [], (.fact "(1) Purpose and Scope. (a) 520 CMR 14.00 is promulgated by the Department of Public Safety in conjunction with the Division of Occupational Safety pursuant to authority granted by M.G.L. c. 82A, § 1."), .nonoperative, 256287⟩,
  -- (b) The purpose of 520 CMR 14.00 is to establish reasonable standards to protect the safety of the citizens of the Commonwealth of Massachusetts from the hazards inherent in trenches and to provide for penalties for individuals who violate any provision of 520 CMR 14.00.
  ⟨.purpose, "The", .yes, .no, "520 CMR 14.00 is to establish reasonable standards to protect the safety of the citizens of the Commonwealth of Massachusetts from the hazards inherent in trenches and to provide for penalties for individuals who violate any provision of 520 CMR 14.00", [], (.fact "520 CMR 14.00 is to establish reasonable standards to protect the safety of the citizens of the Commonwealth of Massachusetts from the hazards inherent in trenches and to provide for penalties for individuals who violate any provision of 520 CMR 14.00"), .review, 256288⟩,
  -- (2) Applicability Provision. 520 CMR 14.00 shall apply to any excavator:
  ⟨.construction, "Applicability Provision. 520 CMR 14.00", .yes, .no, "apply to any excavator", [], (.fact "apply to any excavator"), .review, 256289⟩,
  -- (a) shall not be construed or enforced in a manner that directly, substantially or specifically regulates the occupation, safety or health of any employee engaged in employment covered by the Federal Occupational Safety and Health Act (OSHA).
  ⟨.construction, "", .yes, .no, "shall not be construed or enforced in a manner that directly, substantially or specifically regulates the occupation, safety or health of any employee engaged in employment covered by the Federal Occupational Safety and Health Act (OSHA)", [], (.fact "shall not be construed or enforced in a manner that directly, substantially or specifically regulates the occupation, safety or health of any employee engaged in employment covered by the Federal Occupational Safety and Health Act (OSHA)"), .review, 256290⟩,
  -- (b) shall be read in conjunction with and shall not supersede, be construed or be enforced in a manner that contradicts 780 CMR: The Massachusetts State Building Code.
  ⟨.duty, "", .yes, .no, "be read in conjunction with and shall not supersede, be construed or be enforced in a manner that contradicts 780 CMR: The Massachusetts State Building Code", [], (.fact "be read in conjunction with and shall not supersede, be construed or be enforced in a manner that contradicts 780 CMR: The Massachusetts State Building Code"), .review, 256291⟩
]
def art14412 : Article := ⟨14412,"520 CMR 14.01",art14412p0⟩

-- 520 CMR 14.02 https://www.mass.gov/regulations/520-CMR-1400-excavation-and-trench-safety
def art14413p0 : Array Rule := #[
  -- Emergency. An unforeseen condition in which the safety of the public is in imminent danger because of a threat to life or health or where immediate correction is required to maintain or restore essential public utility service.
  ⟨.duty, "Emergency. An unforeseen condition in", (.both (.fact "where immediate correction") (.fact "which the safety of the public is in imminent danger because of a threat to life or health or")), .no, "maintain or restore essential public utility service", [], (.fact "maintain or restore essential public utility service"), .review, 256292⟩,
  -- Excavator. Any entity including, but not limited to, a person, partnership, joint venture, trust, corporation, association, public utility, company or state or local government body or public agency which performs excavation operations including the excavation of trenches.
  ⟨.definition, "Excavator", .yes, .no, "Any entity including, but not limited to, a person, partnership, joint venture, trust, corporation, association, public utility, company or state or local government body or public agency which performs excavation operations including the excavation of trenches", [], (.fact "Any entity including, but not limited to, a person, partnership, joint venture, trust, corporation, association, public utility, company or state or local government body or public agency which performs excavation operations including the excavation of trenches"), .review, 256293⟩,
  -- General Public. All natural persons not engaged in construction activities at a trench site.
  ⟨.statement, "", .yes, .no, "General Public. All natural persons not engaged in construction activities at a trench site.", [], (.fact "General Public. All natural persons not engaged in construction activities at a trench site."), .nonoperative, 256294⟩,
  -- Permit Holder. The excavator who is responsible for acquiring a permit from the Permitting Authority.
  ⟨.definition, "Permit Holder", .yes, .no, "The excavator who is responsible for acquiring a permit from the Permitting Authority", [], (.fact "The excavator who is responsible for acquiring a permit from the Permitting Authority"), .review, 256295⟩,
  -- Permitting Authority. A city, town, or public agency required to administer the provisions of 520 CMR 14.03.
  ⟨.definition, "Permitting Authority", .yes, .no, "A city, town, or public agency required to administer the provisions of 520 CMR 14.03", [], (.fact "A city, town, or public agency required to administer the provisions of 520 CMR 14.03"), .review, 256296⟩,
  -- Public Agency. A department, agency, board, commission, authority, or other instrumentality of the commonwealth.
  ⟨.definition, "Public Agency", .yes, .no, "A department, agency, board, commission, authority, or other instrumentality of the commonwealth", [], (.fact "A department, agency, board, commission, authority, or other instrumentality of the commonwealth"), .review, 256297⟩,
  -- Serious Injury. A personal injury that results in death, dismemberment, significant disfigurement, permanent loss of the use of a body organ, member, function, or system, a compound fracture, or other significant injury that requires immediate admission and overnight hospitalization and observation by a licensed physician.
  ⟨.definition, "Serious Injury", .yes, .no, "A personal injury that results in death, dismemberment, significant disfigurement, permanent loss of the use of a body organ, member, function, or system, a compound fracture, or other significant injury that requires immediate admission and overnight hospitalization and observation by a licensed physician", [], (.fact "A personal injury that results in death, dismemberment, significant disfigurement, permanent loss of the use of a body organ, member, function, or system, a compound fracture, or other significant injury that requires immediate admission and overnight hospitalization and observation by a licensed physician"), .review, 256298⟩,
  -- Trench. An excavation which is narrow in relation to its length, made below the surface ground in excess of three feet below grade and the depth of which is, in general, greater than the width, but the width of the trench, as measured at the bottom, is no greater than 15 feet.
  ⟨.definition, "Trench", .yes, .no, "An excavation which is narrow in relation to its length, made below the surface ground in excess of three feet below grade and the depth of which is, in general, greater than the width, but the width of the trench, as measured at the bottom, is no greater than 15 feet", [⟨"in excess of three feet",.gt,3,1,"feet"⟩], (.fact "An excavation which is narrow in relation to its length, made below the surface ground in excess of three feet below grade and the depth of which is, in general, greater than the width, but the width of the trench, as measured at the bottom, is no greater than 15 feet"), .review, 256299⟩,
  -- Unattended Trench. A trench where neither the, excavator, or any of the people who are engaged in construction activities at the trench, are present.
  ⟨.definition, "Unattended Trench", (.fact "where neither the, excavator, or any of the people who are engaged in construction activities at the trench, are present"), .no, "A trench", [], (.fact "A trench"), .review, 256300⟩
]
def art14413 : Article := ⟨14413,"520 CMR 14.02",art14413p0⟩

-- 520 CMR 14.03 https://www.mass.gov/regulations/520-CMR-1400-excavation-and-trench-safety
def art14414p0 : Array Rule := #[
  -- (1) No person shall, except in an emergency, make a trench excavation, in any public way, public property, or privately owned land until a permit is obtained from the appropriately designated permitting authority.
  ⟨.ban, "person", .yes, (.fact "except in an emergency"), "make a trench excavation, in any public way, public property, or privately owned land until a permit is obtained from the appropriately designated permitting authority", [], (.fact "make a trench excavation, in any public way, public property, or privately owned land until a permit is obtained from the appropriately designated permitting authority"), .review, 256301⟩,
  -- (2) Issuance of Permit. (a) No person shall, except in an emergency, contract for the making of or make a trench, in any public way, public property, or privately owned land until a permit is obtained from the appropriately designated person within the city, town, or public agency that is authorized to issue the permit.
  ⟨.duty, "Issuance of Permit. (a) No person", .yes, (.fact "except in an emergency"), "contract for the making of or make a trench, in any public way, public property, or privately owned land until a permit is obtained from the appropriately designated person within the city, town, or public agency that is authorized to issue the permit", [], (.fact "contract for the making of or make a trench, in any public way, public property, or privately owned land until a permit is obtained from the appropriately designated person within the city, town, or public agency that is authorized to issue the permit"), .review, 256302⟩,
  -- The Permitting Authority may issue a single project permit for multiple trenches in a project.
  ⟨.permission, "The Permitting Authority", .yes, .no, "issue a single project permit for multiple trenches in a project", [], (.fact "issue a single project permit for multiple trenches in a project"), .draft, 256303⟩,
  -- (b) Each city, town or regionalized entity shall designate one board or officer to issue permits for the excavation of trenches on privately owned land or land owned by a city or town.
  ⟨.duty, "Each city, town or regionalized entity", .yes, .no, "designate one board or officer to issue permits for the excavation of trenches on privately owned land or land owned by a city or town", [], (.fact "designate one board or officer to issue permits for the excavation of trenches on privately owned land or land owned by a city or town"), .review, 256304⟩,
  -- Cities or towns that regionalize or share permitting and inspection functions with other cities or towns may utilize these regionalized entities for the permitting of trenches.
  ⟨.permission, "Cities or towns", (.fact "that regionalize or share permitting and inspection functions with other cities or towns"), .no, "utilize these regionalized entities for the permitting of trenches", [], (.fact "utilize these regionalized entities for the permitting of trenches"), .review, 256305⟩,
  -- (c) Any individual or entity creating a trench on property that is owned or controlled by a public agency or that a public agency otherwise has a property interest in, including but not limited to an easement, shall obtain a permit from that public agency unless the permitting authority is otherwise designated through a written agreement.
  ⟨.duty, "Any individual or entity creating a trench on property", (.fact "that is owned or controlled by a public agency or that a public agency otherwise has a property interest in, including but not limited to an easement"), (.fact "unless the permitting authority is otherwise designated through a written agreement"), "obtain a permit from that public agency", [], (.fact "obtain a permit from that public agency"), .review, 256306⟩,
  -- The public agency issuing the permit shall electronically notify the Department of Public Safety of the permit's issuance and shall provide the following information: 1.
  ⟨.duty, "The public agency issuing the permit", .yes, .no, "electronically notify the Department of Public Safety of the permit's issuance and shall provide the following information: 1", [], (.both (.fact "electronically notify the Department of Public Safety of the permit's issuance") (.fact "provide the following information: 1")), .review, 256307⟩,
  -- The location of the excavation indicated on the permit;
  ⟨.statement, "", .yes, .no, "The location of the excavation indicated on the permit;", [], (.fact "The location of the excavation indicated on the permit;"), .nonoperative, 256308⟩,
  -- 2. The anticipated date to begin the trench operation;
  ⟨.statement, "", .yes, .no, "2. The anticipated date to begin the trench operation;", [], (.fact "2. The anticipated date to begin the trench operation;"), .nonoperative, 256309⟩,
  -- 3. The anticipated date to conclude the trench operation;
  ⟨.statement, "", .yes, .no, "3. The anticipated date to conclude the trench operation;", [], (.fact "3. The anticipated date to conclude the trench operation;"), .nonoperative, 256310⟩,
  -- 4. The name of the permit holder; and
  ⟨.statement, "", .yes, .no, "4. The name of the permit holder; and", [], (.fact "4. The name of the permit holder; and"), .nonoperative, 256311⟩,
  -- (d) When issuing a permit under 520 CMR 14.03(2), the permitting authority shall attach a summary of OSHA Regulation 1926 Subpart P-Excavations and a summary of any regulation promulgated by the Department of Public Safety in conjunction with the Division of Occupational Safety in accordance with M.G.L. c. 82A.
  ⟨.duty, "the permitting authority", (.fact "When issuing a permit under 520 CMR 14.03(2)"), .no, "attach a summary of OSHA Regulation 1926 Subpart P-Excavations and a summary of any regulation promulgated by the Department of Public Safety in conjunction with the Division of Occupational Safety in accordance with M.G.L. c. 82A", [], (.fact "attach a summary of OSHA Regulation 1926 Subpart P-Excavations and a summary of any regulation promulgated by the Department of Public Safety in conjunction with the Division of Occupational Safety in accordance with M.G.L. c. 82A"), .review, 256312⟩,
  -- (3) Permit Requirements. In order to obtain a permit, the following information must be submitted to the permitting authority:
  ⟨.duty, "Permit Requirements. In order to obtain a permit, the following information", .yes, .no, "be submitted to the permitting authority", [], (.fact "be submitted to the permitting authority"), .review, 256313⟩,
  -- (a) Completed application; (b) Certificate of insurance;
  ⟨.statement, "", .yes, .no, "(a) Completed application; (b) Certificate of insurance;", [], (.fact "(a) Completed application; (b) Certificate of insurance;"), .nonoperative, 256314⟩,
  -- (c) Required fee in accordance with 520 CMR 14.03(6) where applicable.
  ⟨.statement, "", .yes, .no, "(c) Required fee in accordance with 520 CMR 14.03(6) where applicable.", [], (.fact "(c) Required fee in accordance with 520 CMR 14.03(6) where applicable."), .nonoperative, 256315⟩,
  -- (4) Contents of Permit Applications.
  ⟨.statement, "", .yes, .no, "(4) Contents of Permit Applications.", [], (.fact "(4) Contents of Permit Applications."), .nonoperative, 256316⟩,
  -- All permit applications must contain the following information:
  ⟨.duty, "All permit applications", .yes, .no, "contain the following information", [], (.fact "contain the following information"), .review, 256317⟩,
  -- (a) Digsafe number; (b) Name and contact information of the excavator;
  ⟨.statement, "", .yes, .no, "(a) Digsafe number; (b) Name and contact information of the excavator;", [], (.fact "(a) Digsafe number; (b) Name and contact information of the excavator;"), .nonoperative, 256318⟩,
  -- (c) Emergency (after hours) contact information;
  ⟨.statement, "", .yes, .no, "(c) Emergency (after hours) contact information;", [], (.fact "(c) Emergency (after hours) contact information;"), .nonoperative, 256319⟩,
  -- (d) Permit expiration date (if applicable);
  ⟨.statement, "", .yes, .no, "(d) Permit expiration date (if applicable);", [], (.fact "(d) Permit expiration date (if applicable);"), .nonoperative, 256320⟩,
  -- (e) Specific location of the trench(es);
  ⟨.statement, "", .yes, .no, "(e) Specific location of the trench(es);", [], (.fact "(e) Specific location of the trench(es);"), .nonoperative, 256321⟩,
  -- (f) Name and contact information of insurer;
  ⟨.statement, "", .yes, .no, "(f) Name and contact information of insurer;", [], (.fact "(f) Name and contact information of insurer;"), .nonoperative, 256322⟩,
  -- (g) All permit applications shall also include the following statements pursuant to M.G.L. c. 82A, § 3(3) and (5)(i) and (ii): 1. "Persons engaging in any trenching operation shall familiarize themselves with the federal safety standards promulgated by the Occupational Safety and Health Administration on excavations: 29 CFR 1926.650 et seq., entitled Subpart P Excavations." 2. "By applying for, accepting and signing this permit, the applicant attests to the following: a. that he has read and understood the regulations promulgated by the Department of Public Safety with regard to trench safety;
  ⟨.duty, "All permit applications", .yes, .no, "also include the following statements pursuant to M.G.L. c. 82A, § 3(3) and (5)(i) and (ii): 1. \"Persons engaging in any trenching operation shall familiarize themselves with the federal safety standards promulgated by the Occupational Safety and Health Administration on excavations: 29 CFR 1926.650 et seq., entitled Subpart P Excavations.\" 2. \"By applying for, accepting and signing this permit, the applicant attests to the following: a. that he has read and understood the regulations promulgated by the Department of Public Safety with regard to trench safety", [], (.fact "also include the following statements pursuant to M.G.L. c. 82A, § 3(3) and (5)(i) and (ii): 1. \"Persons engaging in any trenching operation shall familiarize themselves with the federal safety standards promulgated by the Occupational Safety and Health Administration on excavations: 29 CFR 1926.650 et seq., entitled Subpart P Excavations.\" 2. \"By applying for, accepting and signing this permit, the applicant attests to the following: a. that he has read and understood the regulations promulgated by the Department of Public Safety with regard to trench safety"), .review, 256323⟩,
  -- b. that he has read and understood the federal safety standards promulgated by the Occupational Safety and Health Administration on excavations: 29 CFR 1926.650 et seq., entitled Subpart P "Excavations".
  ⟨.statement, "", .yes, .no, "b. that he has read and understood the federal safety standards promulgated by the Occupational Safety and Health Administration on excavations: 29 CFR 1926.650 et seq., entitled Subpart P \"Excavations\".", [], (.fact "b. that he has read and understood the federal safety standards promulgated by the Occupational Safety and Health Administration on excavations: 29 CFR 1926.650 et seq., entitled Subpart P \"Excavations\"."), .nonoperative, 256324⟩
]
def art14414p1 : Array Rule := #[
  -- (5) Posting. All Permits issued pursuant to 520 CMR 14.00 shall be posted in plain view on the site of the trench.
  ⟨.duty, "Posting. All Permits issued pursuant to 520 CMR 14.00", .yes, .no, "be posted in plain view on the site of the trench", [], (.fact "be posted in plain view on the site of the trench"), .review, 256325⟩,
  -- All permits shall be made available to the permitting authority, any investigator from the Division of Occupational Safety, any inspector of the Department of Public Safety, or any other lawfully authorized authority.
  ⟨.duty, "All permits", .yes, .no, "be made available to the permitting authority, any investigator from the Division of Occupational Safety, any inspector of the Department of Public Safety, or any other lawfully authorized authority", [], (.fact "be made available to the permitting authority, any investigator from the Division of Occupational Safety, any inspector of the Department of Public Safety, or any other lawfully authorized authority"), .review, 256326⟩,
  -- (6) Permit Fees. In accordance with M.G.L. c. 82A, § 2, the local permitting authority may charge a reasonable fee to cover the administrative costs incurred by the authority in connection with the review and processing of permits except that a gas company, as defined in M.G.L. c. 164, § 1, or any corporation that is subject to the provisions of M.G.L. chs.
  ⟨.permission, "Permit Fees. In accordance with M.G.L. c. 82A, § 2, the local permitting authority", .yes, (.fact "except that a gas company, as defined in M.G.L. c. 164, § 1, or any corporation that is subject to the provisions of M.G.L. chs"), "charge a reasonable fee to cover the administrative costs incurred by the authority in connection with the review and processing of permits", [], (.fact "charge a reasonable fee to cover the administrative costs incurred by the authority in connection with the review and processing of permits"), .review, 256327⟩,
  -- 165, 166 or 166A which has already paid a fee in order to attain a permit to excavate a public way of a city or town shall not be responsible for paying an additional fee for the same excavation.
  ⟨.ban, "165, 166 or 166A", (.fact "which has already paid a fee in order to attain a permit to excavate a public way of a city or town"), .no, "be responsible for paying an additional fee for the same excavation", [], (.fact "be responsible for paying an additional fee for the same excavation"), .review, 256328⟩,
  -- (7) Excavators engaging in any trenching operation who utilize hoisting or other mechanical equipment subject to M.G.L. c. 146 shall only employ individuals licensed to operate said equipment by the department of public safety pursuant to M.G.L. c. 146 and the permit shall be presented to the licensed operator before excavation is commenced.
  ⟨.duty, "Excavators engaging in any trenching operation", (.both (.fact "subject to M.G.L. c. 146") (.fact "who utilize hoisting or other mechanical equipment")), .no, "only employ individuals licensed to operate said equipment by the department of public safety pursuant to M.G.L. c. 146 and the permit shall be presented to the licensed operator before excavation is commenced", [], (.fact "only employ individuals licensed to operate said equipment by the department of public safety pursuant to M.G.L. c. 146 and the permit shall be presented to the licensed operator before excavation is commenced"), .review, 256329⟩
]
def art14414 : Article := ⟨14414,"520 CMR 14.03",(art14414p0 ++ art14414p1)⟩

-- 520 CMR 14.04 https://www.mass.gov/regulations/520-CMR-1400-excavation-and-trench-safety
def art14415p0 : Array Rule := #[
  -- (1) Generally. Wherever an unattended trench exists, the operation shall be secured in a safe manner and suitable protection for the general public shall be provided.
  ⟨.duty, "Generally. Wherever an unattended trench exists, the operation", .yes, .no, "be secured in a safe manner and suitable protection for the general public shall be provided", [], (.fact "be secured in a safe manner and suitable protection for the general public shall be provided"), .review, 256330⟩,
  -- The Excavator shall secure the unattended trench to prevent unauthorized entry when work is not in progress.
  ⟨.duty, "The Excavator", (.fact "when work is not in progress"), .no, "secure the unattended trench to prevent unauthorized entry", [], (.fact "secure the unattended trench to prevent unauthorized entry"), .draft, 256331⟩,
  -- (2) Trenches on Public Ways. Access to unattended trenches opened during construction on a public way shall be restricted by covers or barriers.
  ⟨.duty, "Trenches on Public Ways. Access to unattended trenches opened during construction on a public way", .yes, .no, "be restricted by covers or barriers", [], (.fact "be restricted by covers or barriers"), .review, 256332⟩,
  -- (a) Where covers are used they shall be comprised of steel metal plates no less than ¾ inch thick, or equivalent.
  ⟨.duty, "", (.fact "Where covers are used they"), .no, "be comprised of steel metal plates no less than ¾ inch thick, or equivalent", [], (.fact "be comprised of steel metal plates no less than ¾ inch thick, or equivalent"), .review, 256333⟩,
  -- Covers shall be placed over the trench.
  ⟨.duty, "Covers", .yes, .no, "be placed over the trench", [], (.fact "be placed over the trench"), .review, 256334⟩,
  -- Such covers shall be level and physically secure to prevent the creation of a hazard by inadvertent movement.
  ⟨.duty, "Such covers", .yes, .no, "be level and physically secure to prevent the creation of a hazard by inadvertent movement", [], (.fact "be level and physically secure to prevent the creation of a hazard by inadvertent movement"), .review, 256335⟩,
  -- (b) Where barriers are used they shall comply with the following provisions: 1.
  ⟨.duty, "", (.fact "Where barriers are used they"), .no, "comply with the following provisions: 1", [], (.fact "comply with the following provisions: 1"), .review, 256336⟩,
  -- A continuous barrier not less than six feet in height shall surround the unattended trench.
  ⟨.duty, "A continuous barrier not less than six feet in height", .yes, .no, "surround the unattended trench", [⟨"not less than six feet",.ge,6,1,"feet"⟩], (.fact "surround the unattended trench"), .draft, 256337⟩,
  -- 2. All barriers shall be of adequate strength and shall be supported in a manner that will allow them to be seen by the motorist and provide a stable support not easily blown over by the wind or traffic.
  ⟨.duty, "2. All barriers", .yes, .no, "be of adequate strength and shall be supported in a manner that will allow them to be seen by the motorist and provide a stable support not easily blown over by the wind or traffic", [], (.both (.fact "be of adequate strength") (.fact "be supported in a manner that will allow them to be seen by the motorist and provide a stable support not easily blown over by the wind or traffic")), .review, 256338⟩,
  -- 3. Trench barriers adjacent to high speed traffic may include traffic control barrels ballasted by sandbags or temporary pre-cast concrete barriers as components.
  ⟨.permission, "3. Trench barriers adjacent to high speed traffic", .yes, .no, "include traffic control barrels ballasted by sandbags or temporary pre-cast concrete barriers as components", [], (.fact "include traffic control barrels ballasted by sandbags or temporary pre-cast concrete barriers as components"), .review, 256339⟩,
  -- 4. Trench barriers comprised of multiple sections shall allow not more than four inches between each section.
  ⟨.duty, "4. Trench barriers comprised of multiple sections", .yes, .no, "allow not more than four inches between each section", [⟨"not more than four inches",.le,4,1,"inch"⟩], (.fact "allow not more than four inches between each section"), .review, 256340⟩,
  -- Adjacent sections must be securely fastened to each other.
  ⟨.duty, "Adjacent sections", .yes, .no, "be securely fastened to each other", [], (.fact "be securely fastened to each other"), .review, 256341⟩,
  -- 5. Any openings between the ground and barrier shall not exceed four inches.
  ⟨.ban, "5. Any openings between the ground and barrier", .yes, .no, "exceed four inches", [⟨"shall not exceed four inches",.le,4,1,"inch"⟩], (.fact "exceed four inches"), .review, 256342⟩,
  -- Openings greater than four inches may be protected by solid guards of suitable materials, including plywood or wood planks.
  ⟨.permission, "Openings greater than four inches", .yes, .no, "be protected by solid guards of suitable materials, including plywood or wood planks", [⟨"greater than four inches",.gt,4,1,"inch"⟩], (.fact "be protected by solid guards of suitable materials, including plywood or wood planks"), .review, 256343⟩,
  -- 6. Barriers shall be at a sufficient distance from the trench to be unaffected by changing conditions of the trench site.
  ⟨.duty, "6. Barriers", .yes, .no, "be at a sufficient distance from the trench to be unaffected by changing conditions of the trench site", [], (.fact "be at a sufficient distance from the trench to be unaffected by changing conditions of the trench site"), .review, 256344⟩,
  -- (3) Trenches at Fixed Work Sites Other than on a Public Way.
  ⟨.statement, "", .yes, .no, "(3) Trenches at Fixed Work Sites Other than on a Public Way.", [], (.fact "(3) Trenches at Fixed Work Sites Other than on a Public Way."), .nonoperative, 256345⟩,
  -- Access to unattended trenches opened during construction at a fixed work site on public or private property shall be restricted by covers or portable barriers.
  ⟨.duty, "Access to unattended trenches opened during construction at a fixed work site on public or private property", .yes, .no, "be restricted by covers or portable barriers", [], (.fact "be restricted by covers or portable barriers"), .review, 256346⟩,
  -- (a) Where covers are used they shall be comprised of steel metal plates no less than ¾ inch thick or equivalent.
  ⟨.duty, "", (.fact "Where covers are used they"), .no, "be comprised of steel metal plates no less than ¾ inch thick or equivalent", [], (.fact "be comprised of steel metal plates no less than ¾ inch thick or equivalent"), .review, 256347⟩,
  -- Covers shall be placed over trenches.
  ⟨.duty, "Covers", .yes, .no, "be placed over trenches", [], (.fact "be placed over trenches"), .review, 256348⟩,
  -- Such covers shall be level and physically secure to prevent the creation of a hazard by inadvertent movement.
  ⟨.duty, "Such covers", .yes, .no, "be level and physically secure to prevent the creation of a hazard by inadvertent movement", [], (.fact "be level and physically secure to prevent the creation of a hazard by inadvertent movement"), .review, 256349⟩,
  -- (b) Where portable protective barriers are used, barriers of a height not less than six feet shall be constructed surrounding the entire perimeter of the trench.
  ⟨.duty, "barriers of a height not less than six feet", (.fact "Where portable protective barriers are used"), .no, "be constructed surrounding the entire perimeter of the trench", [⟨"not less than six feet",.ge,6,1,"feet"⟩], (.fact "be constructed surrounding the entire perimeter of the trench"), .review, 256350⟩,
  -- 1. Barriers comprised of multiple sections may allow not more than four inches between each section.
  ⟨.permission, "1. Barriers comprised of multiple sections", .yes, .no, "allow not more than four inches between each section", [⟨"not more than four inches",.le,4,1,"inch"⟩], (.fact "allow not more than four inches between each section"), .review, 256351⟩,
  -- Adjacent sections must be securely fastened to each other.
  ⟨.duty, "Adjacent sections", .yes, .no, "be securely fastened to each other", [], (.fact "be securely fastened to each other"), .review, 256352⟩,
  -- 2. Openings between the ground and fence shall not exceed four inches.
  ⟨.ban, "2. Openings between the ground and fence", .yes, .no, "exceed four inches", [⟨"shall not exceed four inches",.le,4,1,"inch"⟩], (.fact "exceed four inches"), .review, 256353⟩
]
def art14415p1 : Array Rule := #[
  -- Openings greater than four inches may be protected by solid guards or suitable materials, including plywood or wood planks.
  ⟨.permission, "Openings greater than four inches", .yes, .no, "be protected by solid guards or suitable materials, including plywood or wood planks", [⟨"greater than four inches",.gt,4,1,"inch"⟩], (.fact "be protected by solid guards or suitable materials, including plywood or wood planks"), .review, 256354⟩,
  -- 3. Fence-type barriers shall be adequately secured by vertical support members.
  ⟨.duty, "3. Fence-type barriers", .yes, .no, "be adequately secured by vertical support members", [], (.fact "be adequately secured by vertical support members"), .review, 256355⟩,
  -- Fencing spaces shall not exceed four inches when measured as mesh size or between slats.
  ⟨.ban, "Fencing spaces", (.fact "when measured as mesh size or between slats"), .no, "exceed four inches", [⟨"shall not exceed four inches",.le,4,1,"inch"⟩], (.fact "exceed four inches"), .review, 256356⟩,
  -- 4. Solid barriers shall not contain holes or indentations larger than four inches.
  ⟨.ban, "4. Solid barriers", .yes, .no, "contain holes or indentations larger than four inches", [], (.fact "contain holes or indentations larger than four inches"), .review, 256357⟩,
  -- 5. All horizontal support members shall be located on the trench side of the barrier.
  ⟨.duty, "5. All horizontal support members", .yes, .no, "be located on the trench side of the barrier", [], (.fact "be located on the trench side of the barrier"), .review, 256358⟩,
  -- 6. The wall of a dwelling or other permanent structure of a height of not less than six feet may serve as part of the barrier, provided it complies with all of the provisions of 520 CMR 14.04.
  ⟨.permission, "6. The wall of a dwelling or other permanent structure of a height of not less than six feet", .yes, .no, "serve as part of the barrier, provided it complies with all of the provisions of 520 CMR 14.04", [⟨"not less than six feet",.ge,6,1,"feet"⟩], (.fact "serve as part of the barrier, provided it complies with all of the provisions of 520 CMR 14.04"), .review, 256359⟩,
  -- 7. Gates and other means of egress must: a.
  ⟨.definition, "7. Gates and other", .yes, .no, "of egress must: a", [], (.fact "of egress must: a"), .review, 256360⟩,
  -- Comply with the size and strength provisions of 520 CMR 14.04(3)(b);
  ⟨.statement, "", .yes, .no, "Comply with the size and strength provisions of 520 CMR 14.04(3)(b);", [], (.fact "Comply with the size and strength provisions of 520 CMR 14.04(3)(b);"), .nonoperative, 256361⟩,
  -- b. Be securely fastened to adjacent barrier components;
  ⟨.statement, "", .yes, .no, "b. Be securely fastened to adjacent barrier components;", [], (.fact "b. Be securely fastened to adjacent barrier components;"), .nonoperative, 256362⟩,
  -- c. Allow not more than four inches between gates and barrier components;
  ⟨.statement, "", .yes, .no, "c. Allow not more than four inches between gates and barrier components;", [⟨"not more than four inches",.le,4,1,"inch"⟩], (.fact "c. Allow not more than four inches between gates and barrier components;"), .nonoperative, 256363⟩,
  -- and d. Be securely locked with a padlock, combination lock, or other suitable locking device.
  ⟨.statement, "", .yes, .no, "and d. Be securely locked with a padlock, combination lock, or other suitable locking device.", [], (.fact "and d. Be securely locked with a padlock, combination lock, or other suitable locking device."), .nonoperative, 256364⟩,
  -- 8. Barriers must be clearly marked on all sides with signs indicating "Danger - Do Not Enter", "Authorized Personnel Only" or equivalent warning.
  ⟨.duty, "8. Barriers", .yes, .no, "be clearly marked on all sides with signs indicating \"Danger - Do Not Enter\", \"Authorized Personnel Only\" or equivalent warning", [], (.fact "be clearly marked on all sides with signs indicating \"Danger - Do Not Enter\", \"Authorized Personnel Only\" or equivalent warning"), .review, 256365⟩,
  -- 9. Barriers shall be placed at a sufficient distance from the trench to be unaffected by changing conditions of the trench site.
  ⟨.duty, "9. Barriers", .yes, .no, "be placed at a sufficient distance from the trench to be unaffected by changing conditions of the trench site", [], (.fact "be placed at a sufficient distance from the trench to be unaffected by changing conditions of the trench site"), .review, 256366⟩,
  -- (4) The provisions of 520 CMR 14.04 may be substituted by continuous personal monitoring of the unattended trench by the permit holder or by person(s) under the control and direction of the permit holder.
  ⟨.permission, "The provisions of 520 CMR 14.04", .yes, .no, "be substituted by continuous personal monitoring of the unattended trench by the permit holder or by person(s) under the control and direction of the permit holder", [], (.fact "be substituted by continuous personal monitoring of the unattended trench by the permit holder or by person(s) under the control and direction of the permit holder"), .review, 256367⟩,
  -- (5) The provisions of 520 CMR 14.04 may be substituted by backfilling the work site while unattended.
  ⟨.permission, "The provisions of 520 CMR 14.04", .yes, .no, "be substituted by backfilling the work site while unattended", [], (.fact "be substituted by backfilling the work site while unattended"), .review, 256368⟩,
  -- (6) The permitting authority may require any additional, site-specific provisions it deems necessary to protect the general public as a condition to any permit issued.
  ⟨.permission, "The permitting authority", .yes, .no, "require any additional, site-specific provisions it deems necessary to protect the general public as a condition to any permit issued", [], (.fact "require any additional, site-specific provisions it deems necessary to protect the general public as a condition to any permit issued"), .draft, 256369⟩
]
def art14415 : Article := ⟨14415,"520 CMR 14.04",(art14415p0 ++ art14415p1)⟩

-- 520 CMR 14.05 https://www.mass.gov/regulations/520-CMR-1400-excavation-and-trench-safety
def art14416p0 : Array Rule := #[
  -- (1) Scope. 520 CMR 14.05 establishes the suspension and revocation procedures for all permits, establishes the penalty structure for the assessment of administrative penalties and sets forth the procedure for immediate shut down of the site.
  ⟨.purpose, "Scope. 520 CMR 14.05", .yes, .no, "the suspension and revocation procedures for all permits, establishes the penalty structure for the assessment of administrative penalties and sets forth the procedure for immediate shut down of the site", [], (.fact "the suspension and revocation procedures for all permits, establishes the penalty structure for the assessment of administrative penalties and sets forth the procedure for immediate shut down of the site"), .review, 256370⟩,
  -- (2) Revocation and Suspension of Permit by Permitting Authority.
  ⟨.statement, "", .yes, .no, "(2) Revocation and Suspension of Permit by Permitting Authority.", [], (.fact "(2) Revocation and Suspension of Permit by Permitting Authority."), .nonoperative, 256371⟩,
  -- The permitting authority may, after a hearing, suspend or revoke a permit issued pursuant 520 CMR 14.03.
  ⟨.permission, "The permitting authority", .yes, .no, "after a hearing, suspend or revoke a permit issued pursuant 520 CMR 14.03", [], (.fact "after a hearing, suspend or revoke a permit issued pursuant 520 CMR 14.03"), .review, 256372⟩,
  -- All hearings under 520 CMR 14.05 shall be held in accordance with M.G.L. c. 30A and 801 CMR 1.02.
  ⟨.duty, "All hearings under 520 CMR 14.05", .yes, .no, "be held in accordance with M.G.L. c. 30A and 801 CMR 1.02", [], (.fact "be held in accordance with M.G.L. c. 30A and 801 CMR 1.02"), .review, 256373⟩,
  -- Each permitting authority shall have the discretion to establish the grounds consistent with 520 CMR 14.00 for a suspension or revocation however such suspension or revocation shall not be imposed in a manner which directly, substantially or specifically regulates the occupational safety or health of any employee engaged in employment covered by the Federal Occupational Safety and Health Act.
  ⟨.duty, "Each permitting authority", .yes, .no, "have the discretion to establish the grounds consistent with 520 CMR 14.00 for a suspension or revocation however such suspension or revocation shall not be imposed in a manner which directly, substantially or specifically regulates the occupational safety or health of any employee engaged in employment covered by the Federal Occupational Safety and Health Act", [], (.fact "have the discretion to establish the grounds consistent with 520 CMR 14.00 for a suspension or revocation however such suspension or revocation shall not be imposed in a manner which directly, substantially or specifically regulates the occupational safety or health of any employee engaged in employment covered by the Federal Occupational Safety and Health Act"), .review, 256374⟩,
  -- (3) Assessment of Fines by the Department of Public Safety.
  ⟨.statement, "", .yes, .no, "(3) Assessment of Fines by the Department of Public Safety.", [], (.fact "(3) Assessment of Fines by the Department of Public Safety."), .nonoperative, 256375⟩,
  -- (a) Notwithstanding any action taken by a permitting authority pursuant to 520 CMR 14.05(2), the Department of Public Safety may assess administrative fines against the excavator in accordance with M.G.L. c. 82A § 1.
  ⟨.permission, "the Department of Public Safety", (.fact "Notwithstanding any action taken by a permitting authority pursuant to 520 CMR 14.05(2)"), .no, "assess administrative fines against the excavator in accordance with M.G.L. c. 82A § 1", [], (.fact "assess administrative fines against the excavator in accordance with M.G.L. c. 82A § 1"), .review, 256376⟩,
  -- (b) Penalty Structure. Whenever the Department of Public Safety finds upon inspection, investigation or other information in its possession, that a violation of any provision of 520 CMR 14.00 has occurred, the Department may assess an administrative penalty not to exceed $5,000.00 for each violation.
  ⟨.permission, "Penalty Structure. investigation or other information in its possession", (.both (.fact "Whenever the Department of Public Safety finds upon inspection") (.fact "that a violation of any provision of 520 CMR 14.00 has occurred, the Department")), .no, "assess an administrative penalty not to exceed $5,000.00 for each violation", [], (.fact "assess an administrative penalty not to exceed $5,000.00 for each violation"), .review, 256377⟩,
  -- Each day during which a violation exists shall constitute a separate offense.
  ⟨.construction, "Each day during", (.fact "which a violation exists"), .no, "constitute a separate offense", [], (.fact "constitute a separate offense"), .review, 256378⟩,
  -- (c) Factors in Determining Amount of Penalty.
  ⟨.statement, "", .yes, .no, "(c) Factors in Determining Amount of Penalty.", [], (.fact "(c) Factors in Determining Amount of Penalty."), .nonoperative, 256379⟩,
  -- In determining the amount of the administrative penalty, the Department of Public Safety may consider one or more of the following: 1.
  ⟨.permission, "In determining the amount of the administrative penalty, the Department of Public Safety", .yes, .no, "consider one or more of the following: 1", [], (.fact "consider one or more of the following: 1"), .review, 256380⟩,
  -- The willfulness of the violation; 2.
  ⟨.statement, "", .yes, .no, "The willfulness of the violation; 2.", [], (.fact "The willfulness of the violation; 2."), .nonoperative, 256381⟩,
  -- Previous violations resulting in the imposition of administrative penalties as set forth in the rules of the Department of Public Safety;
  ⟨.statement, "", .yes, .no, "Previous violations resulting in the imposition of administrative penalties as set forth in the rules of the Department of Public Safety;", [], (.fact "Previous violations resulting in the imposition of administrative penalties as set forth in the rules of the Department of Public Safety;"), .nonoperative, 256382⟩,
  -- 3. Whether the violation resulted in an accident involving bodily injury or death to a member of the general public;
  ⟨.statement, "", .yes, .no, "3. Whether the violation resulted in an accident involving bodily injury or death to a member of the general public;", [], (.fact "3. Whether the violation resulted in an accident involving bodily injury or death to a member of the general public;"), .nonoperative, 256383⟩,
  -- 4. The actual or potential danger to the public;
  ⟨.statement, "", .yes, .no, "4. The actual or potential danger to the public;", [], (.fact "4. The actual or potential danger to the public;"), .nonoperative, 256384⟩,
  -- 5. Whether the excavator did everything reasonable to attempt to comply with 520 CMR 14.00;
  ⟨.statement, "", .yes, .no, "5. Whether the excavator did everything reasonable to attempt to comply with 520 CMR 14.00;", [], (.fact "5. Whether the excavator did everything reasonable to attempt to comply with 520 CMR 14.00;"), .nonoperative, 256385⟩,
  -- 6. Actions, if any, taken by the permitting authority;
  ⟨.statement, "", .yes, .no, "6. Actions, if any, taken by the permitting authority;", [], (.fact "6. Actions, if any, taken by the permitting authority;"), .nonoperative, 256386⟩,
  -- 7. Whether imposition of the administrative penalty is likely to deter future noncompliance;
  ⟨.statement, "", .yes, .no, "7. Whether imposition of the administrative penalty is likely to deter future noncompliance;", [], (.fact "7. Whether imposition of the administrative penalty is likely to deter future noncompliance;"), .nonoperative, 256387⟩,
  -- and 8. The interests of public safety.
  ⟨.statement, "", .yes, .no, "and 8. The interests of public safety.", [], (.fact "and 8. The interests of public safety."), .nonoperative, 256388⟩,
  -- (d) Notice. The Department of Public Safety shall send written notice of alleged violation(s) and intent to impose administrative penalties to the violator.
  ⟨.duty, "Notice. The Department of Public Safety", .yes, .no, "send written notice of alleged violation(s) and intent to impose administrative penalties to the violator", [], (.fact "send written notice of alleged violation(s) and intent to impose administrative penalties to the violator"), .review, 256389⟩,
  -- The Notice shall specify: 1. The specific condition(s) which constitute the violation;
  ⟨.duty, "The Notice", .yes, .no, "specify: 1. The specific condition(s) which constitute the violation", [], (.fact "specify: 1. The specific condition(s) which constitute the violation"), .review, 256390⟩,
  -- 2. The provision(s) of 520 CMR 14.00 with which there has been non-compliance;
  ⟨.statement, "", .yes, .no, "2. The provision(s) of 520 CMR 14.00 with which there has been non-compliance;", [], (.fact "2. The provision(s) of 520 CMR 14.00 with which there has been non-compliance;"), .nonoperative, 256391⟩,
  -- 3. The amount that is to be assessed as a penalty for each alleged violation;
  ⟨.statement, "", .yes, .no, "3. The amount that is to be assessed as a penalty for each alleged violation;", [], (.fact "3. The amount that is to be assessed as a penalty for each alleged violation;"), .nonoperative, 256392⟩,
  -- 4. The procedure for requesting a hearing as set forth in 520 CMR 14.05(7).
  ⟨.statement, "", .yes, .no, "4. The procedure for requesting a hearing as set forth in 520 CMR 14.05(7).", [], (.fact "4. The procedure for requesting a hearing as set forth in 520 CMR 14.05(7)."), .nonoperative, 256393⟩
]
def art14416p1 : Array Rule := #[
  -- (e) Hearings. Written requests for a hearing must be filed with the Department of Public Safety within ten calendar days of receipt of the notice of violation issued pursuant to 520 CMR 14.05(7).
  ⟨.duty, "Hearings. Written requests for a hearing", .yes, .no, "be filed with the Department of Public Safety within ten calendar days of receipt of the notice of violation issued pursuant to 520 CMR 14.05(7)", [⟨"within ten calendar days",.le,10,1,"calendar day"⟩], (.both (.fact "be filed with the Department of Public Safety") (.quantity "elapsed | within ten calendar days of receipt of the notice of violation issued pursuant to 520 CMR 14.05(7)" ⟨"within ten calendar days",.le,10,1,"calendar day"⟩)), .review, 256394⟩,
  -- (4) The failure to make a timely request for a hearing shall constitute a waiver of the right to a hearing and imposition of the penalty set forth in the Notice.
  ⟨.construction, "The failure to make a timely request for a hearing", .yes, .no, "constitute a waiver of the right to a hearing and imposition of the penalty set forth in the Notice", [], (.fact "constitute a waiver of the right to a hearing and imposition of the penalty set forth in the Notice"), .review, 256395⟩,
  -- A hearing shall be commenced by the Department of Public Safety within a reasonable period after the request for a hearing has been received by the Department of Public Safety.
  ⟨.duty, "A hearing", .yes, .no, "be commenced by the Department of Public Safety within a reasonable period after the request for a hearing has been received by the Department of Public Safety", [], (.fact "be commenced by the Department of Public Safety within a reasonable period after the request for a hearing has been received by the Department of Public Safety"), .review, 256396⟩,
  -- Any person aggrieved by a determination of the Department of Public Safety may appeal to the Superior Court in accordance with M.G.L. c. 30A, §14.
  ⟨.permission, "Any person aggrieved by a determination of the Department of Public Safety", .yes, .no, "appeal to the Superior Court in accordance with M.G.L. c. 30A, §14", [], (.fact "appeal to the Superior Court in accordance with M.G.L. c. 30A, §14"), .draft, 256397⟩,
  -- (5) Immediate Shutdown by State or Local Authorities.
  ⟨.statement, "", .yes, .no, "(5) Immediate Shutdown by State or Local Authorities.", [], (.fact "(5) Immediate Shutdown by State or Local Authorities."), .nonoperative, 256398⟩,
  -- (a) Whenever the permitting authority, or an inspector from either the Department of Public Safety or the Division of Occupational Safety deems a condition at a trench site to be a threat to public safety he may order that the area around the trench be made safe for the general public and may further order the immediate shutdown of the site until such time as the condition has been corrected to the satisfaction of the authority responsible for the immediate shutdown.
  ⟨.permission, "or an inspector from either the Department of Public Safety or the Division of Occupational Safety deems a condition at a trench site to be a threat to public safety he", (.fact "Whenever the permitting authority"), .no, "order that the area around the trench be made safe for the general public and may further order the immediate shutdown of the site until such time as the condition has been corrected to the satisfaction of the authority responsible for the immediate shutdown", [], (.fact "order that the area around the trench be made safe for the general public and may further order the immediate shutdown of the site until such time as the condition has been corrected to the satisfaction of the authority responsible for the immediate shutdown"), .review, 256399⟩,
  -- (b) Conditions which warrant immediate shutdown of a trench site by the local permitting authority, an inspector from the Department of Public Safety or the Division of Occupational Safety may include: 1.
  ⟨.permission, "Conditions", (.fact "which warrant immediate shutdown of a trench site by the local permitting authority, an inspector from the Department of Public Safety or the Division of Occupational Safety"), .no, "include: 1", [], (.fact "include: 1"), .review, 256400⟩,
  -- A fatality or serious injury to a member of the general public;
  ⟨.statement, "", .yes, .no, "A fatality or serious injury to a member of the general public;", [], (.fact "A fatality or serious injury to a member of the general public;"), .nonoperative, 256401⟩,
  -- 2. Failure to use protections for the General Public in accordance with 520 CMR 14.00 or an ineffective use of any protection for the General Public allowed by 520 CMR 14.04;
  ⟨.statement, "", .yes, .no, "2. Failure to use protections for the General Public in accordance with 520 CMR 14.00 or an ineffective use of any protection for the General Public allowed by 520 CMR 14.04;", [], (.fact "2. Failure to use protections for the General Public in accordance with 520 CMR 14.00 or an ineffective use of any protection for the General Public allowed by 520 CMR 14.04;"), .nonoperative, 256402⟩,
  -- 3. Failure to obtain a permit from the permitting authority;
  ⟨.statement, "", .yes, .no, "3. Failure to obtain a permit from the permitting authority;", [], (.fact "3. Failure to obtain a permit from the permitting authority;"), .nonoperative, 256403⟩,
  -- 4. Any other condition that constitutes a serious threat to life, limb or property of the general public as determined by the permitting authority, an inspector from the Department of Public Safety, or the Division of Occupational Safety.
  ⟨.statement, "", .yes, .no, "4. Any other condition that constitutes a serious threat to life, limb or property of the general public as determined by the permitting authority, an inspector from the Department of Public Safety, or the Division of Occupational Safety.", [], (.fact "4. Any other condition that constitutes a serious threat to life, limb or property of the general public as determined by the permitting authority, an inspector from the Department of Public Safety, or the Division of Occupational Safety."), .nonoperative, 256404⟩,
  -- (6) Re-inspection Following Immediate Shutdown.
  ⟨.statement, "", .yes, .no, "(6) Re-inspection Following Immediate Shutdown.", [], (.fact "(6) Re-inspection Following Immediate Shutdown."), .nonoperative, 256405⟩,
  -- The trench site shall remain closed until all necessary repairs and corrections have been made to the satisfaction of the authority responsible for the immediate shutdown, provided however, that the Department of Public Safety and Division of Occupational Safety shall have concurrent jurisdiction to authorize the reopening of a trench shut down by either agency.
  ⟨.duty, "The trench site", .yes, .no, "remain closed until all necessary repairs and corrections have been made to the satisfaction of the authority responsible for the immediate shutdown, provided however, that the Department of Public Safety and Division of Occupational Safety shall have concurrent jurisdiction to authorize the reopening of a trench shut down by either agency", [], (.fact "remain closed until all necessary repairs and corrections have been made to the satisfaction of the authority responsible for the immediate shutdown, provided however, that the Department of Public Safety and Division of Occupational Safety shall have concurrent jurisdiction to authorize the reopening of a trench shut down by either agency"), .review, 256406⟩,
  -- Reopening of the site may not occur until the site has been inspected by the authority ordering the immediate shutdown and found to be safe for reopening and operation;
  ⟨.ban, "Reopening of the site", .yes, .no, "occur until the site has been inspected by the authority ordering the immediate shutdown and found to be safe for reopening and operation", [], (.fact "occur until the site has been inspected by the authority ordering the immediate shutdown and found to be safe for reopening and operation"), .review, 256407⟩,
  -- said inspection shall occur within two business days of written notification by the Excavator to the Permitting Authority that it has complied with all repairs and corrections ordered by the Permitting Authority.
  ⟨.duty, "said inspection", .yes, .no, "occur within two business days of written notification by the Excavator to the Permitting Authority that it has complied with all repairs and corrections ordered by the Permitting Authority", [⟨"within two business days",.le,2,1,"business day"⟩], (.fact "occur within two business days of written notification by the Excavator to the Permitting Authority that it has complied with all repairs and corrections ordered by the Permitting Authority"), .review, 256408⟩,
  -- (7) Appeal from Immediate Shutdown.
  ⟨.statement, "", .yes, .no, "(7) Appeal from Immediate Shutdown.", [], (.fact "(7) Appeal from Immediate Shutdown."), .nonoperative, 256409⟩,
  -- Any person aggrieved by the decision by the Department of Public Safety, the Division of Occupational Safety, or the permitting authority to shut down a trench site pursuant to 520 CMR 14.05(5) may make an appeal for a hearing to the entity responsible for the immediate shutdown.
  ⟨.permission, "Any person aggrieved by the decision by the Department of Public Safety, the Division of Occupational Safety, or the permitting authority to shut down a trench site pursuant to 520 CMR 14.05(5)", .yes, .no, "make an appeal for a hearing to the entity responsible for the immediate shutdown", [], (.fact "make an appeal for a hearing to the entity responsible for the immediate shutdown"), .review, 256410⟩,
  -- The site shall remain shut down during the appeal period.
  ⟨.duty, "The site", .yes, .no, "remain shut down during the appeal period", [], (.fact "remain shut down during the appeal period"), .draft, 256411⟩,
  -- Such appeal shall be made in writing within ten calendar days.
  ⟨.duty, "Such appeal", .yes, .no, "be made in writing within ten calendar days", [⟨"within ten calendar days",.le,10,1,"calendar day"⟩], (.both (.fact "be made in writing") (.quantity "elapsed | within ten calendar days" ⟨"within ten calendar days",.le,10,1,"calendar day"⟩)), .review, 256412⟩,
  -- Upon receipt of the appeal, a hearing shall be scheduled promptly.
  ⟨.duty, "a hearing", (.fact "Upon receipt of the appeal"), .no, "be scheduled promptly", [], (.fact "be scheduled promptly"), .review, 256413⟩,
  -- All hearings under 520 CMR 14.05(5) shall be held in accordance with M.G.L. c. 30A and 801 CMR 1.02.
  ⟨.duty, "All hearings under 520 CMR 14.05(5)", .yes, .no, "be held in accordance with M.G.L. c. 30A and 801 CMR 1.02", [], (.fact "be held in accordance with M.G.L. c. 30A and 801 CMR 1.02"), .review, 256414⟩,
  -- Any person aggrieved by a decision after hearing may appeal to the Superior Court in accordance with M.G.L. c. 30A, § 14.
  ⟨.permission, "Any person aggrieved by a decision after hearing", .yes, .no, "appeal to the Superior Court in accordance with M.G.L. c. 30A, § 14", [], (.fact "appeal to the Superior Court in accordance with M.G.L. c. 30A, § 14"), .draft, 256415⟩,
  -- (8) Serious Injury/Fatality; Notification;
  ⟨.statement, "", .yes, .no, "(8) Serious Injury/Fatality; Notification;", [], (.fact "(8) Serious Injury/Fatality; Notification;"), .nonoperative, 256416⟩,
  -- Investigation. (a) Notification. An excavator shall report all serious injuries or fatalities which occur at the location of a trench to the State Police within one hour from the time the serious injury occurred.
  ⟨.duty, "Investigation. (a) Notification. An excavator", .yes, .no, "report all serious injuries or fatalities which occur at the location of a trench to the State Police within one hour from the time the serious injury occurred", [⟨"within one hour",.le,1,1,"hour"⟩], (.fact "report all serious injuries or fatalities which occur at the location of a trench to the State Police within one hour from the time the serious injury occurred"), .review, 256417⟩
]
def art14416p2 : Array Rule := #[
  -- (b) Investigation. In the event that a serious injury or fatality occurs, the trench site shall be immediately secured.
  ⟨.duty, "Investigation. the trench site", (.fact "In the event that a serious injury or fatality occurs"), .no, "be immediately secured", [], (.fact "be immediately secured"), .review, 256418⟩,
  -- The site surrounding the trench shall not be disturbed, cleaned, or altered in any way except by a public authority or as necessary for the preservation of life and property or the removal of the injured person(s) until receiving express authorization from an inspector of the Department of Public Safety.
  ⟨.ban, "The site surrounding the trench", .yes, (.fact "except by a public authority or as necessary for the preservation of life and property or the removal of the injured person(s) until receiving express authorization from an inspector of the Department of Public Safety"), "be disturbed, cleaned, or altered in any way", [], (.fact "be disturbed, cleaned, or altered in any way"), .review, 256419⟩,
  -- REGULATORY AUTHORITY 520 CMR 14.00: M.G.L. c. 82A, §§ 1 through 5.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 520 CMR 14.00: M.G.L. c. 82A, §§ 1 through 5.", [], (.fact "REGULATORY AUTHORITY 520 CMR 14.00: M.G.L. c. 82A, §§ 1 through 5."), .nonoperative, 256420⟩
]
def art14416 : Article := ⟨14416,"520 CMR 14.05",(art14416p0 ++ (art14416p1 ++ art14416p2))⟩

-- 520 CMR 15.01 https://www.mass.gov/regulations/520-CMR-1500-permitting-of-ice-cream-truck-vendors
def art14417p0 : Array Rule := #[
  -- (1) Purpose and Scope. (a) 520 CMR 15.00 is promulgated by the Department of Public Safety pursuant to authority granted by M.G.L. c. 270, § 25(a).
  ⟨.statement, "", .yes, .no, "(1) Purpose and Scope. (a) 520 CMR 15.00 is promulgated by the Department of Public Safety pursuant to authority granted by M.G.L. c. 270, § 25(a).", [], (.fact "(1) Purpose and Scope. (a) 520 CMR 15.00 is promulgated by the Department of Public Safety pursuant to authority granted by M.G.L. c. 270, § 25(a)."), .nonoperative, 256421⟩,
  -- (b) The purpose of 520 CMR 15.00 is to establish uniform standards and requirements for the issuance of permits to engage in ice cream truck vending.
  ⟨.purpose, "The", .yes, .no, "520 CMR 15.00 is to establish uniform standards and requirements for the issuance of permits to engage in ice cream truck vending", [], (.fact "520 CMR 15.00 is to establish uniform standards and requirements for the issuance of permits to engage in ice cream truck vending"), .review, 256422⟩,
  -- (2) Applicability Provision. 520 CMR 15.00 shall apply to any person who engages in ice Cream truck vending as defined by 520 CMR 15.02: Definitions: Ice Cream Truck Vendor/Operator and M.G.L. c. 270, § 25(a).
  ⟨.construction, "Applicability Provision. 520 CMR 15.00", .yes, .no, "apply to any person who engages in ice Cream truck vending as defined by 520 CMR 15.02: Definitions: Ice Cream Truck Vendor/Operator and M.G.L. c. 270, § 25(a)", [], (.fact "apply to any person who engages in ice Cream truck vending as defined by 520 CMR 15.02: Definitions: Ice Cream Truck Vendor/Operator and M.G.L. c. 270, § 25(a)"), .review, 256423⟩,
  -- 15.02: Definitions Department, the Department of Public Safety.
  ⟨.statement, "", .yes, .no, "15.02: Definitions Department, the Department of Public Safety.", [], (.fact "15.02: Definitions Department, the Department of Public Safety."), .nonoperative, 256424⟩,
  -- Ice Cream, any frozen dairy or frozen water-based food product.
  ⟨.statement, "", .yes, .no, "Ice Cream, any frozen dairy or frozen water-based food product.", [], (.fact "Ice Cream, any frozen dairy or frozen water-based food product."), .nonoperative, 256425⟩,
  -- Ice Cream Truck, any motor vehicle used for selling, displaying or offering to sell ice cream.
  ⟨.statement, "", .yes, .no, "Ice Cream Truck, any motor vehicle used for selling, displaying or offering to sell ice cream.", [], (.fact "Ice Cream Truck, any motor vehicle used for selling, displaying or offering to sell ice cream."), .nonoperative, 256426⟩,
  -- Ice Cream Truck Vending, the selling, displaying or offering to sell ice cream or any other prepackaged food product from an ice cream truck.
  ⟨.statement, "", .yes, .no, "Ice Cream Truck Vending, the selling, displaying or offering to sell ice cream or any other prepackaged food product from an ice cream truck.", [], (.fact "Ice Cream Truck Vending, the selling, displaying or offering to sell ice cream or any other prepackaged food product from an ice cream truck."), .nonoperative, 256427⟩,
  -- Ice Cream Truck Vendor/Operator, any person who owns, sells, displays, or offers to sell ice cream from an ice cream truck or any person who drives or operates such a vehicle.
  ⟨.statement, "", .yes, .no, "Ice Cream Truck Vendor/Operator, any person who owns, sells, displays, or offers to sell ice cream from an ice cream truck or any person who drives or operates such a vehicle.", [], (.fact "Ice Cream Truck Vendor/Operator, any person who owns, sells, displays, or offers to sell ice cream from an ice cream truck or any person who drives or operates such a vehicle."), .nonoperative, 256428⟩,
  -- Permitting Authority, the chief of police or the board or officer having control of the police in a city or town, or person authorized by them.
  ⟨.statement, "", .yes, .no, "Permitting Authority, the chief of police or the board or officer having control of the police in a city or town, or person authorized by them.", [], (.fact "Permitting Authority, the chief of police or the board or officer having control of the police in a city or town, or person authorized by them."), .nonoperative, 256429⟩
]
def art14417 : Article := ⟨14417,"520 CMR 15.01",art14417p0⟩

-- 520 CMR 15.02 https://www.mass.gov/regulations/520-CMR-1500-permitting-of-ice-cream-truck-vendors
def art14418p0 : Array Rule := #[
  -- permit to do so by the Permitting Authority within the municipality where the permit applicant lives or intends to operate an ice cream truck.
  ⟨.inactive, "", .yes, .no, "permit to do so by the Permitting Authority within the municipality where the permit applicant lives or intends to operate an ice cream truck.", [], (.fact "permit to do so by the Permitting Authority within the municipality where the permit applicant lives or intends to operate an ice cream truck."), .withheld, 256430⟩,
  -- A permit issued by the Permitting Authority within the municipality where the permit applicant lives shall be valid in all municipalities throughout the Commonwealth.
  ⟨.inactive, "", .yes, .no, "A permit issued by the Permitting Authority within the municipality where the permit applicant lives shall be valid in all municipalities throughout the Commonwealth.", [], (.fact "A permit issued by the Permitting Authority within the municipality where the permit applicant lives shall be valid in all municipalities throughout the Commonwealth."), .withheld, 256431⟩,
  -- A permit must be issued for every person who intends to engage in ice cream truck vending.
  ⟨.inactive, "", .yes, .no, "A permit must be issued for every person who intends to engage in ice cream truck vending.", [], (.fact "A permit must be issued for every person who intends to engage in ice cream truck vending."), .withheld, 256432⟩,
  -- (2) All permits issued pursuant to 520 CMR 15.00 shall be conspicuously displayed and clearly visible on the windshield of any ice cream truck operated or from which ice cream or any other prepackaged food product is sold.
  ⟨.inactive, "", .yes, .no, "(2) All permits issued pursuant to 520 CMR 15.00 shall be conspicuously displayed and clearly visible on the windshield of any ice cream truck operated or from which ice cream or any other prepackaged food product is sold.", [], (.fact "(2) All permits issued pursuant to 520 CMR 15.00 shall be conspicuously displayed and clearly visible on the windshield of any ice cream truck operated or from which ice cream or any other prepackaged food product is sold."), .withheld, 256433⟩
]
def art14418 : Article := ⟨14418,"520 CMR 15.02",art14418p0⟩

-- 520 CMR 15.03 https://www.mass.gov/regulations/520-CMR-1500-permitting-of-ice-cream-truck-vendors
def art14419p0 : Array Rule := #[
  -- (1) No person shall engage in ice cream truck vending, as defined in 520 CMR
  ⟨.ban, "person", .yes, .no, "engage in ice cream truck vending, as defined in 520 CMR", [], (.fact "engage in ice cream truck vending, as defined in 520 CMR"), .review, 256434⟩
]
def art14419 : Article := ⟨14419,"520 CMR 15.03",art14419p0⟩

-- 520 CMR 15.04 https://www.mass.gov/regulations/520-CMR-1500-permitting-of-ice-cream-truck-vendors
def art14420p0 : Array Rule := #[
  -- When issuing permits pursuant to 520 CMR 15.00, all Permitting Authorities must utilize the uniform application and permit form approved by the Department.
  ⟨.duty, "all Permitting Authorities", (.fact "When issuing permits pursuant to 520 CMR 15.00"), .no, "utilize the uniform application and permit form approved by the Department", [], (.fact "utilize the uniform application and permit form approved by the Department"), .review, 256435⟩,
  -- The uniform permit shall include a current photograph of the applicant.
  ⟨.inclusion, "The uniform permit", .yes, .no, "a current photograph of the applicant", [], (.fact "a current photograph of the applicant"), .draft, 256436⟩
]
def art14420 : Article := ⟨14420,"520 CMR 15.04",art14420p0⟩

-- 520 CMR 15.05 https://www.mass.gov/regulations/520-CMR-1500-permitting-of-ice-cream-truck-vendors
def art14421p0 : Array Rule := #[
  -- Applicant (1) Issuance. In order to obtain a permit, the following information shall be submitted to the Permitting Authority:
  ⟨.duty, "Applicant (1) Issuance. In order to obtain a permit, the following information", .yes, .no, "be submitted to the Permitting Authority", [], (.fact "be submitted to the Permitting Authority"), .review, 256437⟩,
  -- (a) Completed application on the uniform application form approved by the Department;
  ⟨.statement, "", .yes, .no, "(a) Completed application on the uniform application form approved by the Department;", [], (.fact "(a) Completed application on the uniform application form approved by the Department;"), .nonoperative, 256438⟩,
  -- (b) A copy of applicant's fingerprints;
  ⟨.statement, "", .yes, .no, "(b) A copy of applicant's fingerprints;", [], (.fact "(b) A copy of applicant's fingerprints;"), .nonoperative, 256439⟩,
  -- and (c) Two current photographs of the applicant. st
  ⟨.statement, "", .yes, .no, "and (c) Two current photographs of the applicant. st", [], (.fact "and (c) Two current photographs of the applicant. st"), .nonoperative, 256440⟩,
  -- (2) Renewals. The initial permit shall expire on January 1 and will expire annually thereafter.
  ⟨.duty, "Renewals. The initial permit", .yes, .no, "expire on January 1 and will expire annually thereafter", [], (.fact "expire on January 1 and will expire annually thereafter"), .review, 256441⟩,
  -- In order to renew a permit, the applicant shall submit the following to the Permitting Authority:
  ⟨.duty, "In order to renew a permit, the applicant", .yes, .no, "submit the following to the Permitting Authority", [], (.fact "submit the following to the Permitting Authority"), .review, 256442⟩,
  -- (a) Completed application on the uniform application for renewal form approved by the Department;
  ⟨.statement, "", .yes, .no, "(a) Completed application on the uniform application for renewal form approved by the Department;", [], (.fact "(a) Completed application on the uniform application for renewal form approved by the Department;"), .nonoperative, 256443⟩,
  -- (b) A copy of applicant's fingerprints;
  ⟨.statement, "", .yes, .no, "(b) A copy of applicant's fingerprints;", [], (.fact "(b) A copy of applicant's fingerprints;"), .nonoperative, 256444⟩,
  -- and (c) Two current photographs of the applicant.
  ⟨.statement, "", .yes, .no, "and (c) Two current photographs of the applicant.", [], (.fact "and (c) Two current photographs of the applicant."), .nonoperative, 256445⟩,
  -- The applicant shall submit a fee required by the Permitting Authority for conducting the requisite criminal background check pursuant to 520 CMR 15.05(1)(b) and (2)(b).
  ⟨.duty, "The applicant", .yes, .no, "submit a fee required by the Permitting Authority for conducting the requisite criminal background check pursuant to 520 CMR 15.05(1)(b) and (2)(b)", [], (.fact "submit a fee required by the Permitting Authority for conducting the requisite criminal background check pursuant to 520 CMR 15.05(1)(b) and (2)(b)"), .review, 256446⟩,
  -- (3) Investigation by Permitting Authority into Criminal History of Applicant.
  ⟨.statement, "", .yes, .no, "(3) Investigation by Permitting Authority into Criminal History of Applicant.", [], (.fact "(3) Investigation by Permitting Authority into Criminal History of Applicant."), .nonoperative, 256447⟩,
  -- Upon receipt of the permit application or application for renewal, the Permitting Authority shall conduct an investigation into the criminal history of a permit applicant to determine eligibility.
  ⟨.duty, "the Permitting Authority", (.fact "Upon receipt of the permit application or application for renewal"), .no, "conduct an investigation into the criminal history of a permit applicant to determine eligibility", [], (.fact "conduct an investigation into the criminal history of a permit applicant to determine eligibility"), .review, 256448⟩,
  -- (a) The investigation shall include performing a state and national criminal history records check as authorized by M.G.L. c. 6, § 172B½.
  ⟨.inclusion, "The investigation", .yes, .no, "performing a state and national criminal history records check as authorized by M.G.L. c. 6, § 172B½", [], (.fact "performing a state and national criminal history records check as authorized by M.G.L. c. 6, § 172B½"), .review, 256449⟩,
  -- (b) A Permitting Authority may charge an appropriate fee for the investigation pursuant to M.G.L. c. 6, § 172B½.
  ⟨.permission, "A Permitting Authority", .yes, .no, "charge an appropriate fee for the investigation pursuant to M.G.L. c. 6, § 172B½", [], (.fact "charge an appropriate fee for the investigation pursuant to M.G.L. c. 6, § 172B½"), .review, 256450⟩,
  -- (4) As part of this investigation, the Permitting Authority shall ensure that the identity of the new/renewal applicant is true and accurate and in the case of a renewal, that the applicant is linked to the original Permit number.
  ⟨.duty, "As part of this investigation, the Permitting Authority", .yes, .no, "ensure that the identity of the new/renewal applicant is true and accurate and in the case of a renewal, that the applicant is linked to the original Permit number", [], (.fact "ensure that the identity of the new/renewal applicant is true and accurate and in the case of a renewal, that the applicant is linked to the original Permit number"), .review, 256451⟩,
  -- (5) In no case, however, shall a Permitting Authority issue a permit to any person who is a sex offender as defined by M.G.L. c. 6, § 178C.
  ⟨.duty, "In no case, however", .yes, .no, "a Permitting Authority issue a permit to any person who is a sex offender as defined by M.G.L. c. 6, § 178C", [], (.fact "a Permitting Authority issue a permit to any person who is a sex offender as defined by M.G.L. c. 6, § 178C"), .draft, 256452⟩,
  -- (6) Any permit issued under 520 CMR 15.05 shall be the uniform Permit approved by the Department.
  ⟨.construction, "Any permit issued under 520 CMR 15.05", .yes, .no, "be the uniform Permit approved by the Department", [], (.fact "be the uniform Permit approved by the Department"), .review, 256453⟩
]
def art14421 : Article := ⟨14421,"520 CMR 15.05",art14421p0⟩

-- 520 CMR 15.06 https://www.mass.gov/regulations/520-CMR-1500-permitting-of-ice-cream-truck-vendors
def art14422p0 : Array Rule := #[
  -- (1) The Permitting Authority may assess an administrative fine of $500.00 against any person who violates 520 CMR 15.03(1) and (2).
  ⟨.permission, "The Permitting Authority", .yes, .no, "assess an administrative fine of $500.00 against any person who violates 520 CMR 15.03(1) and (2)", [], (.fact "assess an administrative fine of $500.00 against any person who violates 520 CMR 15.03(1) and (2)"), .review, 256454⟩,
  -- (2) Each day that such person is in operation in violation of 520 CMR 15.03(1) and (2) may be considered a separate violation.
  ⟨.permission, "Each day", (.fact "that such person is in operation in violation of 520 CMR 15.03(1) and (2)"), .no, "be considered a separate violation", [], (.fact "be considered a separate violation"), .review, 256455⟩,
  -- (3) The Permitting Authority shall send written notice of alleged violation(s) and intent to impose administrative fines to the person.
  ⟨.duty, "The Permitting Authority", .yes, .no, "send written notice of alleged violation(s) and intent to impose administrative fines to the person", [], (.fact "send written notice of alleged violation(s) and intent to impose administrative fines to the person"), .review, 256456⟩,
  -- The notice shall specify: (a) The specific condition(s) which constitute the violation;
  ⟨.duty, "The notice", .yes, .no, "specify: (a) The specific condition(s) which constitute the violation", [], (.fact "specify: (a) The specific condition(s) which constitute the violation"), .review, 256457⟩,
  -- (b) The provision(s) of the regulation which are alleged to have been violated;
  ⟨.statement, "", .yes, .no, "(b) The provision(s) of the regulation which are alleged to have been violated;", [], (.fact "(b) The provision(s) of the regulation which are alleged to have been violated;"), .nonoperative, 256458⟩,
  -- (c) The amount that is to be assessed for each alleged violation;
  ⟨.statement, "", .yes, .no, "(c) The amount that is to be assessed for each alleged violation;", [], (.fact "(c) The amount that is to be assessed for each alleged violation;"), .nonoperative, 256459⟩,
  -- and (d) The procedure for requesting an administrative hearing.
  ⟨.statement, "", .yes, .no, "and (d) The procedure for requesting an administrative hearing.", [], (.fact "and (d) The procedure for requesting an administrative hearing."), .nonoperative, 256460⟩,
  -- (4) Hearings. Written requests for a hearing must be filed with the Permitting Authority within ten calendar days of receipt of the notice of violation issued pursuant to 520 CMR 15.06(3)(d).
  ⟨.duty, "Hearings. Written requests for a hearing", .yes, .no, "be filed with the Permitting Authority within ten calendar days of receipt of the notice of violation issued pursuant to 520 CMR 15.06(3)(d)", [⟨"within ten calendar days",.le,10,1,"calendar day"⟩], (.both (.fact "be filed with the Permitting Authority") (.quantity "elapsed | within ten calendar days of receipt of the notice of violation issued pursuant to 520 CMR 15.06(3)(d)" ⟨"within ten calendar days",.le,10,1,"calendar day"⟩)), .review, 256461⟩,
  -- (5) The failure to make a timely request for a hearing shall constitute a waiver of the right to a hearing and warrant imposition of the fine set forth in the notice.
  ⟨.construction, "The failure to make a timely request for a hearing", .yes, .no, "constitute a waiver of the right to a hearing and warrant imposition of the fine set forth in the notice", [], (.fact "constitute a waiver of the right to a hearing and warrant imposition of the fine set forth in the notice"), .review, 256462⟩,
  -- REGULATORY AUTHORITY 520 CMR 15.00: M.G.L c. 270, § 25(a).
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 520 CMR 15.00: M.G.L c. 270, § 25(a).", [], (.fact "REGULATORY AUTHORITY 520 CMR 15.00: M.G.L c. 270, § 25(a)."), .nonoperative, 256463⟩
]
def art14422 : Article := ⟨14422,"520 CMR 15.06",art14422p0⟩

-- 520 CMR 16.01 https://www.mass.gov/regulations/520-CMR-1600-enforcement-of-civil-fines-for-expired-elevator-certificates
def art14423p0 : Array Rule := #[
  -- (1) Purpose and Scope. The purpose of 520 CMR 16.00 is to establish reasonable standards for the issuance and appeal of civil fines pursuant to M.G.L. c. 143, § 65 by authorized personnel of the Department for the operation of an elevator beyond its certificate expiration date.
  ⟨.purpose, "Purpose and Scope. The", .yes, .no, "520 CMR 16.00 is to establish reasonable standards for the issuance and appeal of civil fines pursuant to M.G.L. c. 143, § 65 by authorized personnel of the Department for the operation of an elevator beyond its certificate expiration date", [], (.fact "520 CMR 16.00 is to establish reasonable standards for the issuance and appeal of civil fines pursuant to M.G.L. c. 143, § 65 by authorized personnel of the Department for the operation of an elevator beyond its certificate expiration date"), .review, 256464⟩,
  -- (2) Definitions. Board. The Board of Elevator Regulations.
  ⟨.statement, "", .yes, .no, "(2) Definitions. Board. The Board of Elevator Regulations.", [], (.fact "(2) Definitions. Board. The Board of Elevator Regulations."), .nonoperative, 256465⟩,
  -- Commissioner. The Commissioner of the Department of Public Safety.
  ⟨.definition, "Commissioner", .yes, .no, "The Commissioner of the Department of Public Safety", [], (.fact "The Commissioner of the Department of Public Safety"), .review, 256466⟩,
  -- Department. The Department of Public Safety.
  ⟨.definition, "Department", .yes, .no, "The Department of Public Safety", [], (.fact "The Department of Public Safety"), .review, 256467⟩
]
def art14423 : Article := ⟨14423,"520 CMR 16.01",art14423p0⟩

-- 520 CMR 16.02 https://www.mass.gov/regulations/520-CMR-1600-enforcement-of-civil-fines-for-expired-elevator-certificates
def art14424p0 : Array Rule := #[
  -- (1) 520 CMR 16.02 establishes the standards for the assessment of fines for operating an elevator after the expiration of its certificate in violation of M.G.L. c. 143, § 65.
  ⟨.purpose, "520 CMR 16.02", .yes, .no, "the standards for the assessment of fines for operating an elevator after the expiration of its certificate in violation of M.G.L. c. 143, § 65", [], (.fact "the standards for the assessment of fines for operating an elevator after the expiration of its certificate in violation of M.G.L. c. 143, § 65"), .review, 256468⟩,
  -- (2) No elevator shall be operated without a valid inspection certificate issued by the Department.
  ⟨.ban, "elevator", .yes, .no, "be operated without a valid inspection certificate issued by the Department", [], (.fact "be operated without a valid inspection certificate issued by the Department"), .review, 256469⟩,
  -- An elevator shall be deemed to be operating for the purposes of 520 CMR 16.00 unless it has been placed out of service or decommissioned in accordance with a procedure approved by the Board.
  ⟨.construction, "An elevator", .yes, (.fact "unless it has been placed out of service or decommissioned in accordance with a procedure approved by the Board"), "shall be deemed to be operating for the purposes of 520 CMR 16.00", [], (.fact "shall be deemed to be operating for the purposes of 520 CMR 16.00"), .review, 256470⟩,
  -- (3) The Department shall fine an owner or operator of an elevator for $100 per day that an elevator is in operation without a valid certificate.
  ⟨.duty, "The Department", .yes, .no, "fine an owner or operator of an elevator for $100 per day that an elevator is in operation without a valid certificate", [], (.fact "fine an owner or operator of an elevator for $100 per day that an elevator is in operation without a valid certificate"), .review, 256471⟩,
  -- (4) Fines shall stop accruing on the date on which the Department receives a written request from the owner or operator for an inspection of the elevator by the Department, or on which the elevator has been placed out of service or decommissioned in accordance with a procedure approved by the Board, whichever comes first.
  ⟨.duty, "Fines", .yes, .no, "stop accruing on the date on which the Department receives a written request from the owner or operator for an inspection of the elevator by the Department, or on which the elevator has been placed out of service or decommissioned in accordance with a procedure approved by the Board, whichever comes first", [], (.fact "stop accruing on the date on which the Department receives a written request from the owner or operator for an inspection of the elevator by the Department, or on which the elevator has been placed out of service or decommissioned in accordance with a procedure approved by the Board, whichever comes first"), .review, 256472⟩,
  -- (5) Upon application for an annual inspection, the owner or operator shall provide to the Department a current mailing address for the location of the elevator and a current mailing address for the owner of the elevator.
  ⟨.duty, "the owner or operator", (.fact "Upon application for an annual inspection"), .no, "provide to the Department a current mailing address for the location of the elevator and a current mailing address for the owner of the elevator", [], (.fact "provide to the Department a current mailing address for the location of the elevator and a current mailing address for the owner of the elevator"), .review, 256473⟩,
  -- (6) Maximum Fines. The maximum fines for all elevators shall be in accordance with M.G.L. c. 143, § 65.
  ⟨.duty, "Maximum Fines. The maximum fines for all elevators", .yes, .no, "be in accordance with M.G.L. c. 143, § 65", [], (.fact "be in accordance with M.G.L. c. 143, § 65"), .review, 256474⟩,
  -- (7) Notice. The Commissioner or the Commissioner's designee, or another person as the Commissioner may specifically authorize, may issue a written notice of violation under M.G.L. c. 22, § 22 for a violation of 520 CMR 16.02.
  ⟨.permission, "Notice. The Commissioner or the Commissioner's designee, or another person as the Commissioner", .yes, .no, "specifically authorize, may issue a written notice of violation under M.G.L. c. 22, § 22 for a violation of 520 CMR 16.02", [], (.fact "specifically authorize, may issue a written notice of violation under M.G.L. c. 22, § 22 for a violation of 520 CMR 16.02"), .review, 256475⟩,
  -- The notice shall specify: (a) The provision(s) of the law or regulation with which there has been non-compliance;
  ⟨.duty, "The notice", .yes, .no, "specify: (a) The provision(s) of the law or regulation with which there has been non-compliance", [], (.fact "specify: (a) The provision(s) of the law or regulation with which there has been non-compliance"), .review, 256476⟩,
  -- (b) The amount that is being assessed as a penalty for each alleged violation;
  ⟨.statement, "", .yes, .no, "(b) The amount that is being assessed as a penalty for each alleged violation;", [], (.fact "(b) The amount that is being assessed as a penalty for each alleged violation;"), .nonoperative, 256477⟩,
  -- (c) The procedure for requesting an administrative review as set forth in 520 CMR 16.03.
  ⟨.statement, "", .yes, .no, "(c) The procedure for requesting an administrative review as set forth in 520 CMR 16.03.", [], (.fact "(c) The procedure for requesting an administrative review as set forth in 520 CMR 16.03."), .nonoperative, 256478⟩,
  -- (8) Unless the violator requests an administrative review pursuant to 520 CMR 16.03(2), fines shall be due within 30 days of receipt of the notice of violation.
  ⟨.duty, "fines", .yes, (.fact "Unless the violator requests an administrative review pursuant to 520 CMR 16.03(2)"), "be due within 30 days of receipt of the notice of violation", [⟨"within 30 days",.le,30,1,"day"⟩], (.both (.fact "be due") (.quantity "elapsed | within 30 days of receipt of the notice of violation" ⟨"within 30 days",.le,30,1,"day"⟩)), .review, 256479⟩,
  -- 1/27/17 (Effective 11/4/16) - corrected 520 CMR - 127
  ⟨.statement, "", .yes, .no, "1/27/17 (Effective 11/4/16) - corrected 520 CMR - 127", [], (.fact "1/27/17 (Effective 11/4/16) - corrected 520 CMR - 127"), .nonoperative, 256480⟩,
  -- (9) Failure to Pay Fines. If a violator fails to pay a fine issued pursuant to 520 CMR 16.02 or file an appeal requesting administrative review under 520 CMR 16.03(2) within 30 days of receipt of the notice of violation, the Department may shut down the elevator(s) pursuant to and as provided in the applicable provisions of 524 CMR pertaining to noncompliance with Department directives and violations of M.G.L. c. 143, §§ 62 through 71G, c. 22, § 22,
  ⟨.permission, "Failure to Pay Fines. the Department", (.fact "If a violator fails to pay a fine issued pursuant to 520 CMR 16.02 or file an appeal requesting administrative review under 520 CMR 16.03(2) within 30 days of receipt of the notice of violation"), .no, "shut down the elevator(s) pursuant to and as provided in the applicable provisions of 524 CMR pertaining to noncompliance with Department directives and violations of M.G.L. c. 143, §§ 62 through 71G, c. 22, § 22", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "shut down the elevator(s) pursuant to and as provided in the applicable provisions of 524 CMR pertaining to noncompliance with Department directives and violations of M.G.L. c. 143, §§ 62 through 71G, c. 22, § 22"), .review, 256481⟩
]
def art14424 : Article := ⟨14424,"520 CMR 16.02",art14424p0⟩

-- 520 CMR 16.03 https://www.mass.gov/regulations/520-CMR-1600-enforcement-of-civil-fines-for-expired-elevator-certificates
def art14425p0 : Array Rule := #[
  -- (1) Purpose and Scope. 520 CMR 16.03 establishes procedures and standards for the appeal of all fines assessed pursuant to 520 CMR 16.00, including administrative review and requests for hearings.
  ⟨.purpose, "Purpose and Scope. 520 CMR 16.03", .yes, .no, "procedures and standards for the appeal of all fines assessed pursuant to 520 CMR 16.00, including administrative review and requests for hearings", [], (.fact "procedures and standards for the appeal of all fines assessed pursuant to 520 CMR 16.00, including administrative review and requests for hearings"), .review, 256482⟩,
  -- (2) Initial Request for Administrative Review.
  ⟨.statement, "", .yes, .no, "(2) Initial Request for Administrative Review.", [], (.fact "(2) Initial Request for Administrative Review."), .nonoperative, 256483⟩,
  -- A person aggrieved by the issuance of a fine may make written demand upon the Commissioner for an administrative review by the Commissioner or his or her designee on forms approved by the Department.
  ⟨.permission, "A person aggrieved by the issuance of a fine", (.fact "upon the Commissioner for an administrative review by the Commissioner or his or her designee on forms approved by the Department"), .no, "make written demand", [], (.fact "make written demand"), .review, 256484⟩,
  -- The request for review must fully state and support the reasons why a waiver or reduction of a fine is warranted, including specific reference to all relevant factors under 520 CMR 16.03(6) and any and all supporting documentation.
  ⟨.duty, "The request for review", .yes, .no, "fully state and support the reasons why a waiver or reduction of a fine is warranted, including specific reference to all relevant factors under 520 CMR 16.03(6) and any and all supporting documentation", [], (.fact "fully state and support the reasons why a waiver or reduction of a fine is warranted, including specific reference to all relevant factors under 520 CMR 16.03(6) and any and all supporting documentation"), .review, 256485⟩,
  -- The Commissioner or his or her designee shall conduct an administrative review, based solely on the evidence presented within the written request and Department records, and shall issue a written decision.
  ⟨.duty, "The Commissioner or his or her designee", .yes, .no, "conduct an administrative review, based solely on the evidence presented within the written request and Department records, and shall issue a written decision", [], (.both (.fact "conduct an administrative review, based solely on the evidence presented within the written request and Department records,") (.fact "issue a written decision")), .review, 256486⟩,
  -- (3) Request for Hearing. An appellant may request a hearing within 30 days upon receipt of the decision after administrative review if the requested relief was denied in whole or in part.
  ⟨.permission, "Request for Hearing. An appellant", (.fact "upon receipt of the decision after administrative review if the requested relief was denied in whole or in part"), .no, "request a hearing within 30 days", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "request a hearing within 30 days"), .review, 256487⟩,
  -- Upon receipt of a valid request, the Department shall schedule and conduct a hearing and shall issue a written decision thereon.
  ⟨.duty, "the Department", (.fact "Upon receipt of a valid request"), .no, "schedule and conduct a hearing and shall issue a written decision thereon", [], (.both (.fact "schedule and conduct a hearing") (.fact "issue a written decision thereon")), .review, 256488⟩,
  -- (4) Fees. The Commissioner may assess a fee for an appeal filed under 520 CMR 16.03, to be determined by the secretary ofadrninistration and finance under M.G.L. c. 7, § 3B.
  ⟨.permission, "Fees. The Commissioner", .yes, .no, "assess a fee for an appeal filed under 520 CMR 16.03, to be determined by the secretary ofadrninistration and finance under M.G.L. c. 7, § 3B", [], (.fact "assess a fee for an appeal filed under 520 CMR 16.03, to be determined by the secretary ofadrninistration and finance under M.G.L. c. 7, § 3B"), .review, 256489⟩,
  -- (5) Waiver of Appeal. The failure to file an appeal requesting administrative review within 30 days of receipt of the notice of violation constitutes a waiver of the right to appeal, and all fines set forth in the notice shall be imposed.
  ⟨.duty, "Waiver of Appeal. The failure to file an appeal requesting administrative review within 30 days of receipt of the notice of violation constitutes a waiver of the right to appeal, and all fines set forth in the notice", .yes, .no, "be imposed", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "be imposed"), .review, 256490⟩,
  -- The payment of a fine constitutes a waiver of the right to appeal.
  ⟨.statement, "", .yes, .no, "The payment of a fine constitutes a waiver of the right to appeal.", [], (.fact "The payment of a fine constitutes a waiver of the right to appeal."), .nonoperative, 256491⟩,
  -- (6) Waiver or Reduction of Fines. The Commissioner or the Commissioner's designee may waive all or a portion of the $100 per day fine assessed for operating an elevator after the expiration of its certificate in violation of M.G.L. c. 143, § 65.
  ⟨.permission, "Waiver or Reduction of Fines. The Commissioner or the Commissioner's designee", .yes, .no, "waive all or a portion of the $100 per day fine assessed for operating an elevator after the expiration of its certificate in violation of M.G.L. c. 143, § 65", [], (.fact "waive all or a portion of the $100 per day fine assessed for operating an elevator after the expiration of its certificate in violation of M.G.L. c. 143, § 65"), .review, 256492⟩,
  -- In determining whether to waive all or a portion of the fine, the Department may consider the following factors:
  ⟨.permission, "In determining whether to waive all or a portion of the fine, the Department", .yes, .no, "consider the following factors", [], (.fact "consider the following factors"), .review, 256493⟩,
  -- (a) Willfulness or lack thereof; (b) Previous violations of 520 CMR 16.02;
  ⟨.statement, "", .yes, .no, "(a) Willfulness or lack thereof; (b) Previous violations of 520 CMR 16.02;", [], (.fact "(a) Willfulness or lack thereof; (b) Previous violations of 520 CMR 16.02;"), .nonoperative, 256494⟩,
  -- (c) Clerical Errors. Substantial evidence of a clerical error shall include, but not be limited to, inadvertent errors on the application for annual inspection;
  ⟨.inclusion, "Clerical Errors. Substantial evidence of a clerical error", .yes, .no, "but not be limited to, inadvertent errors on the application for annual inspection", [], (.fact "but not be limited to, inadvertent errors on the application for annual inspection"), .review, 256495⟩,
  -- (d) Inaccurate Assessment. Substantial evidence of an inaccurate assessment shall be limited to evidence that a fine was issued in excess of or contrary to statutory authority or regulation, or based on incorrect information;
  ⟨.duty, "Inaccurate Assessment. Substantial evidence of an inaccurate assessment", .yes, .no, "be limited to evidence that a fine was issued in excess of or contrary to statutory authority or regulation, or based on incorrect information", [], (.fact "be limited to evidence that a fine was issued in excess of or contrary to statutory authority or regulation, or based on incorrect information"), .review, 256496⟩,
  -- (e) Lack of Prior Use. Substantial evidence of lack of prior use shall include proof that the unit was not capable of being operated during the period for which the fine was assessed;
  ⟨.inclusion, "Lack of Prior Use. Substantial evidence of lack of prior use", .yes, .no, "proof that the unit was not capable of being operated during the period for which the fine was assessed", [], (.fact "proof that the unit was not capable of being operated during the period for which the fine was assessed"), .review, 256497⟩,
  -- (f) De minimis Risk of Injury to Public.
  ⟨.statement, "", .yes, .no, "(f) De minimis Risk of Injury to Public.", [], (.fact "(f) De minimis Risk of Injury to Public."), .nonoperative, 256498⟩,
  -- Substantial evidence of a de minimis risk of injury shall include proof that members ofthe public were incapable of accessing the elevator for the entire period of operation without a valid certificate.
  ⟨.inclusion, "Substantial evidence of a de minimis risk of injury", .yes, .no, "proof that members ofthe public were incapable of accessing the elevator for the entire period of operation without a valid certificate", [], (.fact "proof that members ofthe public were incapable of accessing the elevator for the entire period of operation without a valid certificate"), .review, 256499⟩,
  -- Per 520 CMR 16.02(2), an elevator is deemed operational unless it has been placed out of service or decommissioned in accordance with a procedure approved by the Board;
  ⟨.construction, "Per 520 CMR 16.02(2), an elevator", .yes, (.fact "unless it has been placed out of service or decommissioned in accordance with a procedure approved by the Board"), "operational", [], (.fact "operational"), .review, 256500⟩,
  -- (g) Financial Hardship. For all elevator owners, including individuals and corporate entities, organizations, municipalities, religious institutions, or other entities, demonstrated financial hardship shall mean financial difficulty paying the fine as determined by the Commissioner or his or her designee based on substantial evidence provided by the owner or his or her representative.
  ⟨.definition, "Financial Hardship. For all elevator owners, including individuals and corporate entities, organizations, municipalities, religious institutions, or other entities, demonstrated financial hardship", .yes, .no, "financial difficulty paying the fine as determined by the Commissioner or his or her designee based on substantial evidence provided by the owner or his or her representative", [], (.fact "financial difficulty paying the fine as determined by the Commissioner or his or her designee based on substantial evidence provided by the owner or his or her representative"), .review, 256501⟩,
  -- Upon a finding of severe financial hardship, the Commissioner or the Commissioner's designee shall waive the fine;
  ⟨.duty, "the Commissioner or the Commissioner's designee", (.fact "Upon a finding of severe financial hardship"), .no, "waive the fine", [], (.fact "waive the fine"), .review, 256502⟩,
  -- and (h) Other Factors. Any reason for appeal or relief from the imposed fine other than those in 520 CMR 16.03(6)(a) through (g), supported by substantial evidence.
  ⟨.statement, "", .yes, .no, "and (h) Other Factors. Any reason for appeal or relief from the imposed fine other than those in 520 CMR 16.03(6)(a) through (g), supported by substantial evidence.", [], (.fact "and (h) Other Factors. Any reason for appeal or relief from the imposed fine other than those in 520 CMR 16.03(6)(a) through (g), supported by substantial evidence."), .nonoperative, 256503⟩,
  -- (7) Payment of Fines Upheld on Appeal.
  ⟨.statement, "", .yes, .no, "(7) Payment of Fines Upheld on Appeal.", [], (.fact "(7) Payment of Fines Upheld on Appeal."), .nonoperative, 256504⟩,
  -- Unless the violator requests a hearing, fines shall be due within 30 days of receipt of the written decision provided for in 520 CMR 16.03(2).
  ⟨.duty, "fines", .yes, (.fact "Unless the violator requests a hearing"), "be due within 30 days of receipt of the written decision provided for in 520 CMR 16.03(2)", [⟨"within 30 days",.le,30,1,"day"⟩], (.both (.fact "be due") (.quantity "elapsed | within 30 days of receipt of the written decision provided for in 520 CMR 16.03(2)" ⟨"within 30 days",.le,30,1,"day"⟩)), .review, 256505⟩
]
def art14425p1 : Array Rule := #[
  -- If a hearing is requested, and the fine is upheld in whole or in part, payment is due within 30 days of receipt of the hearing decision.
  ⟨.statement, "", .yes, .no, "If a hearing is requested, and the fine is upheld in whole or in part, payment is due within 30 days of receipt of the hearing decision.", [], (.fact "If a hearing is requested, and the fine is upheld in whole or in part, payment is due within 30 days of receipt of the hearing decision."), .nonoperative, 256506⟩,
  -- If a violator fails to pay the fine within the applicable timeframe, the Department may shut down the elevator(s) pursuant to and as provided in the applicable provisions of 524 CMR pertaining to noncompliance with Department directives and violations of M.G.L. c. 143. §§ 62 through 71G, c. 22, § 22, 524 CMR: Board of Elevator Regulations and 520 CMR 16.00.
  ⟨.permission, "the Department", (.fact "If a violator fails to pay the fine within the applicable timeframe"), .no, "shut down the elevator(s) pursuant to and as provided in the applicable provisions of 524 CMR pertaining to noncompliance with Department directives and violations of M.G.L. c. 143. §§ 62 through 71G, c. 22, § 22, 524 CMR: Board of Elevator Regulations and 520 CMR 16.00", [], (.fact "shut down the elevator(s) pursuant to and as provided in the applicable provisions of 524 CMR pertaining to noncompliance with Department directives and violations of M.G.L. c. 143. §§ 62 through 71G, c. 22, § 22, 524 CMR: Board of Elevator Regulations and 520 CMR 16.00"), .review, 256507⟩,
  -- (8) Extensions of Time. If a fine is upheld in whole or in part, the Commissioner or the Commissioner's designee may, in his or her discretion, allow an extended period of time in which to pay upon the violator's submission of substantial evidence of an inability to pay within the applicable timeframe.
  ⟨.permission, "Extensions of Time. the Commissioner or the Commissioner's designee", (.both (.fact "If a fine is upheld in whole or in part") (.fact "upon the violator's submission of substantial evidence of an inability to pay within the applicable timeframe")), .no, "in his or her discretion, allow an extended period of time in which to pay", [], (.fact "in his or her discretion, allow an extended period of time in which to pay"), .review, 256508⟩,
  -- Such extension shall not exceed three months from the date of the decision except upon a showing of extraordinary circumstances.
  ⟨.ban, "Such extension", .yes, (.fact "except upon a showing of extraordinary circumstances"), "exceed three months from the date of the decision", [⟨"shall not exceed three months",.le,3,1,"month"⟩], (.fact "exceed three months from the date of the decision"), .review, 256509⟩,
  -- (9) Judicial Review. Any person aggrieved by a determination of the Department following a hearing may appeal to the Superior Court in accordance with M.G.L. c. 30A, § 14.
  ⟨.permission, "Judicial Review. Any person aggrieved by a determination of the Department following a hearing", .yes, .no, "appeal to the Superior Court in accordance with M.G.L. c. 30A, § 14", [], (.fact "appeal to the Superior Court in accordance with M.G.L. c. 30A, § 14"), .review, 256510⟩,
  -- REGULATORY AUTHORITY 520 CMR 16.00: M.G.L. c. 22, § 22 and c. 143, § 65.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 520 CMR 16.00: M.G.L. c. 22, § 22 and c. 143, § 65.", [], (.fact "REGULATORY AUTHORITY 520 CMR 16.00: M.G.L. c. 22, § 22 and c. 143, § 65."), .nonoperative, 256511⟩,
  -- 1/27/17 (Effective 11/4/16) - corrected 520 CMR - 129
  ⟨.statement, "", .yes, .no, "1/27/17 (Effective 11/4/16) - corrected 520 CMR - 129", [], (.fact "1/27/17 (Effective 11/4/16) - corrected 520 CMR - 129"), .nonoperative, 256512⟩
]
def art14425 : Article := ⟨14425,"520 CMR 16.03",(art14425p0 ++ art14425p1)⟩

-- 520 CMR 5.01 https://www.mass.gov/regulations/520-CMR-500-amusement-devices
def art14426p0 : Array Rule := #[
  -- (1) Scope. 520 CMR 5.00 is promulgated by the Department of Public Safety (Department) pursuant to authority granted by M.G.L. c. 140, § 205A.
  ⟨.statement, "", .yes, .no, "(1) Scope. 520 CMR 5.00 is promulgated by the Department of Public Safety (Department) pursuant to authority granted by M.G.L. c. 140, § 205A.", [], (.fact "(1) Scope. 520 CMR 5.00 is promulgated by the Department of Public Safety (Department) pursuant to authority granted by M.G.L. c. 140, § 205A."), .nonoperative, 256513⟩,
  -- The purpose of 520 CMR 5.00 is to provide reasonable standards for the design, construction, inspection and operation of amusement devices for the safety of the public.
  ⟨.purpose, "The", .yes, .no, "520 CMR 5.00 is to provide reasonable standards for the design, construction, inspection and operation of amusement devices for the safety of the public", [], (.fact "520 CMR 5.00 is to provide reasonable standards for the design, construction, inspection and operation of amusement devices for the safety of the public"), .review, 256514⟩,
  -- 520 CMR 5.00 shall apply to amusement devices as defined by 520 CMR 5.01.
  ⟨.construction, "520 CMR 5.00", .yes, .no, "apply to amusement devices as defined by 520 CMR 5.01", [], (.fact "apply to amusement devices as defined by 520 CMR 5.01"), .review, 256515⟩,
  -- 520 CMR 5.02, 5.04, 5.05, 5.07, and 5.08 shall not apply to inflatable devices challenge courses, or climbing wall facilities as defined in 520 CMR 5.01, except that 520 CMR 5.02(2) shall apply.
  ⟨.exceptionRule, "520 CMR 5.02, 5.04, 5.05, 5.07, and 5.08", .yes, (.fact "except that 520 CMR 5.02(2) shall apply"), "to inflatable devices challenge courses, or climbing wall facilities as defined in 520 CMR 5.01", [], (.fact "to inflatable devices challenge courses, or climbing wall facilities as defined in 520 CMR 5.01"), .review, 256516⟩,
  -- 520 CMR 5.00 shall not apply to: (a) A manually, mechanically or electrically operated, coin-operated ride, which is customarily placed, singly or in groups, in a public location and which does not normally require the supervision or services of an operator;
  ⟨.exceptionRule, "520 CMR 5.00", .yes, .no, "to: (a) A manually, mechanically or electrically operated, coin-operated ride, which is customarily placed, singly or in groups, in a public location and which does not normally require the supervision or services of an operator", [], (.fact "to: (a) A manually, mechanically or electrically operated, coin-operated ride, which is customarily placed, singly or in groups, in a public location and which does not normally require the supervision or services of an operator"), .review, 256517⟩,
  -- or (b) A rider- or gravity-propelled ride that is not a mechanical device, or is not limited to a fixed or restricted course, and is not located in an amusement area or park.
  ⟨.statement, "", .yes, .no, "or (b) A rider- or gravity-propelled ride that is not a mechanical device, or is not limited to a fixed or restricted course, and is not located in an amusement area or park.", [], (.fact "or (b) A rider- or gravity-propelled ride that is not a mechanical device, or is not limited to a fixed or restricted course, and is not located in an amusement area or park."), .nonoperative, 256518⟩,
  -- Where there is a conflict between 520 CMR 5.00 and any referenced standard other than American Society for Testing and Materials (ASTM), 520 CMR 5.00 shall govern.
  ⟨.duty, "520 CMR 5.00", (.fact "Where there is a conflict between 520 CMR 5.00 and any referenced standard other than American Society for Testing and Materials (ASTM)"), .no, "govern", [], (.fact "govern"), .review, 256519⟩,
  -- (2) Definitions. The following words and terms, when used in 520 CMR 5.00, shall have the following meanings unless the context clearly indicates otherwise or the term is redefined for a specific section or purpose.
  ⟨.duty, "Definitions. The following words and terms", (.fact "when used in 520 CMR 5.00"), (.fact "unless the context clearly indicates otherwise or the term is redefined for a specific section or purpose"), "have the following meanings", [], (.fact "have the following meanings"), .review, 256520⟩,
  -- ACCT. The Association for Challenge Course Technology.
  ⟨.definition, "ACCT", .yes, .no, "The Association for Challenge Course Technology", [], (.fact "The Association for Challenge Course Technology"), .review, 256521⟩,
  -- ACS Number. An identifying number issued by the Department and associated with a specific artificial climbing structure included on an artificial climbing structure floor plan.
  ⟨.definition, "ACS Number", .yes, .no, "An identifying number issued by the Department and associated with a specific artificial climbing structure included on an artificial climbing structure floor plan", [], (.fact "An identifying number issued by the Department and associated with a specific artificial climbing structure included on an artificial climbing structure floor plan"), .review, 256522⟩,
  -- Agreement of Non-disclosure. A document provided by and approved by the Department of Criminal Justice Information Services binding the executing parties to request, access and review criminal offender record information to the extent authorized by the Department of Criminal Justice Information Services and not to reveal, transmit or republish in whole or in part any information obtained as the result of a criminal offender records information report that would be in violation of M.G.L. c. 6, §§ 168 through 178B.
  ⟨.definition, "Agreement of Non-disclosure", .yes, .no, "A document provided by and approved by the Department of Criminal Justice Information Services binding the executing parties to request, access and review criminal offender record information to the extent authorized by the Department of Criminal Justice Information Services and not to reveal, transmit or republish in whole or in part any information obtained as the result of a criminal offender records information report that would be in violation of M.G.L. c. 6, §§ 168 through 178B", [], (.fact "A document provided by and approved by the Department of Criminal Justice Information Services binding the executing parties to request, access and review criminal offender record information to the extent authorized by the Department of Criminal Justice Information Services and not to reveal, transmit or republish in whole or in part any information obtained as the result of a criminal offender records information report that would be in violation of M.G.L. c. 6, §§ 168 through 178B"), .review, 256523⟩,
  -- AIMS. Amusement Industry Manufacturers and Suppliers International.
  ⟨.statement, "", .yes, .no, "AIMS. Amusement Industry Manufacturers and Suppliers International.", [], (.fact "AIMS. Amusement Industry Manufacturers and Suppliers International."), .nonoperative, 256524⟩,
  -- Amusement Device. A fixed or portable mechanical device similar to, but not limited to ferris wheels, carousals, rock walls, euro-bungee or similar devices, inclined railways or similar devices, including inflatables, challenge courses, and artificial climbing structures, as well as amusement devices as defined by ASTM.
  ⟨.definition, "Amusement Device", .yes, .no, "A fixed or portable mechanical device similar to, but not limited to ferris wheels, carousals, rock walls, euro-bungee or similar devices, inclined railways or similar devices, including inflatables, challenge courses, and artificial climbing structures, as well as amusement devices as defined by ASTM", [], (.fact "A fixed or portable mechanical device similar to, but not limited to ferris wheels, carousals, rock walls, euro-bungee or similar devices, inclined railways or similar devices, including inflatables, challenge courses, and artificial climbing structures, as well as amusement devices as defined by ASTM"), .review, 256525⟩,
  -- Coin operated devices, skill games or playground equipments that have no mechanical devices are not within 520 CMR 5.01(2): Amusement Device.
  ⟨.statement, "", .yes, .no, "Coin operated devices, skill games or playground equipments that have no mechanical devices are not within 520 CMR 5.01(2): Amusement Device.", [], (.fact "Coin operated devices, skill games or playground equipments that have no mechanical devices are not within 520 CMR 5.01(2): Amusement Device."), .nonoperative, 256526⟩,
  -- Go karts, concession go karts, and other mechanical devices that are confined to one path of travel shall be considered an amusement device per path of travel.
  ⟨.construction, "Go karts, concession go karts, and other mechanical devices", (.fact "that are confined to one path of travel"), .no, "be considered an amusement device per path of travel", [], (.fact "be considered an amusement device per path of travel"), .review, 256527⟩,
  -- (MA REG. # 1335, Dated 3-24-17) Amusement Park.
  ⟨.statement, "", .yes, .no, "(MA REG. # 1335, Dated 3-24-17) Amusement Park.", [], (.fact "(MA REG. # 1335, Dated 3-24-17) Amusement Park."), .nonoperative, 256528⟩,
  -- A location that has 35 or more amusement devices that may be operated.
  ⟨.permission, "A location", (.fact "that has 35 or more amusement devices that"), .no, "be operated", [], (.fact "be operated"), .review, 256529⟩,
  -- Amusement Park Operator. Any person, firm or corporation that owns, leases, manages or operates an amusement park.
  ⟨.definition, "Amusement Park Operator", .yes, .no, "Any person, firm or corporation that owns, leases, manages or operates an amusement park", [], (.fact "Any person, firm or corporation that owns, leases, manages or operates an amusement park"), .review, 256530⟩,
  -- Application. A standard form of application, issued by the Department, for a license to operate an amusement device as defined by 520 CMR 5.00.
  ⟨.definition, "Application", .yes, .no, "A standard form of application, issued by the Department, for a license to operate an amusement device as defined by 520 CMR 5.00", [], (.fact "A standard form of application, issued by the Department, for a license to operate an amusement device as defined by 520 CMR 5.00"), .review, 256531⟩,
  -- A.N.S.I. American National Standards Institute.
  ⟨.statement, "", .yes, .no, "A.N.S.I. American National Standards Institute.", [], (.fact "A.N.S.I. American National Standards Institute."), .nonoperative, 256532⟩,
  -- Artificial Climbing Structure (ACS).
  ⟨.statement, "", .yes, .no, "Artificial Climbing Structure (ACS).", [], (.fact "Artificial Climbing Structure (ACS)."), .nonoperative, 256533⟩,
  -- Sports equipment exclusively designed and originally built to simulate rock climbing and not located in an amusement park or carnival.
  ⟨.statement, "", .yes, .no, "Sports equipment exclusively designed and originally built to simulate rock climbing and not located in an amusement park or carnival.", [], (.fact "Sports equipment exclusively designed and originally built to simulate rock climbing and not located in an amusement park or carnival."), .nonoperative, 256534⟩,
  -- ACSs may be designed and used for lead climbing, top rope climbing, and/or bouldering.
  ⟨.permission, "ACSs", .yes, .no, "be designed and used for lead climbing, top rope climbing, and/or bouldering", [], (.fact "be designed and used for lead climbing, top rope climbing, and/or bouldering"), .review, 256535⟩,
  -- ACSs may be temporary or permanent.
  ⟨.permission, "ACSs", .yes, .no, "be temporary or permanent", [], (.fact "be temporary or permanent"), .review, 256536⟩
]
def art14426p1 : Array Rule := #[
  -- ACSs may be considered Challenge Course elements when used as part of a supervised educational/recreational curriculum.
  ⟨.permission, "ACSs", (.fact "when used as part of a supervised educational/recreational curriculum"), .no, "be considered Challenge Course elements", [], (.fact "be considered Challenge Course elements"), .review, 256537⟩,
  -- A.S.M.E. American Society of Mechanical Engineers.
  ⟨.statement, "", .yes, .no, "A.S.M.E. American Society of Mechanical Engineers.", [], (.fact "A.S.M.E. American Society of Mechanical Engineers."), .nonoperative, 256538⟩,
  -- ASTM. American Society for Testing and Materials International.
  ⟨.statement, "", .yes, .no, "ASTM. American Society for Testing and Materials International.", [], (.fact "ASTM. American Society for Testing and Materials International."), .nonoperative, 256539⟩,
  -- Automatic Mode. The ability, after initialization, of the amusement ride or device to start, operate, move, etc. with limited or no operator intervention.
  ⟨.definition, "Automatic Mode", .yes, .no, "The ability, after initialization, of the amusement ride or device to start, operate, move, etc. with limited or no operator intervention", [], (.fact "The ability, after initialization, of the amusement ride or device to start, operate, move, etc. with limited or no operator intervention"), .review, 256540⟩,
  -- A.W.S. American Welding Society. Belay Systems.
  ⟨.statement, "", .yes, .no, "A.W.S. American Welding Society. Belay Systems.", [], (.fact "A.W.S. American Welding Society. Belay Systems."), .nonoperative, 256541⟩,
  -- Systems of equipment, and corresponding techniques, which control a climbing rope, lanyard, cable or other material to provide fall protection to a moving climber.
  ⟨.statement, "", .yes, .no, "Systems of equipment, and corresponding techniques, which control a climbing rope, lanyard, cable or other material to provide fall protection to a moving climber.", [], (.fact "Systems of equipment, and corresponding techniques, which control a climbing rope, lanyard, cable or other material to provide fall protection to a moving climber."), .nonoperative, 256542⟩,
  -- Belay systems may employ a variety of equipment and techniques and may be human-operated or automatic mechanical systems.
  ⟨.permission, "Belay systems", .yes, .no, "employ a variety of equipment and techniques and may be human-operated or automatic mechanical systems", [], (.fact "employ a variety of equipment and techniques and may be human-operated or automatic mechanical systems"), .review, 256543⟩,
  -- Block System. A system on an amusement device with separate vehicles designed to limit the number of vehicles in a certain area of the ride.
  ⟨.definition, "Block System", .yes, .no, "A system on an amusement device with separate vehicles designed to limit the number of vehicles in a certain area of the ride", [], (.fact "A system on an amusement device with separate vehicles designed to limit the number of vehicles in a certain area of the ride"), .review, 256544⟩,
  -- Carnival. A mobile enterprise principally devoted to offering amusement or entertainment to the public in, upon, or by means of portable amusement devices or temporary types of structures in any number or combination, whether or not associated with other structures or forms of public attraction.
  ⟨.definition, "Carnival. A mobile enterprise principally devoted to offering amusement or entertainment to the public in, or by", (.fact "upon"), .no, "of portable amusement devices or temporary types of structures in any number or combination, whether or not associated with other structures or forms of public attraction", [], (.fact "of portable amusement devices or temporary types of structures in any number or combination, whether or not associated with other structures or forms of public attraction"), .review, 256545⟩,
  -- Certificate of Competency. A certificate issued to individuals pursuant to M.G.L. c. 146, § 62.
  ⟨.definition, "Certificate of Competency", .yes, .no, "A certificate issued to individuals pursuant to M.G.L. c. 146, § 62", [], (.fact "A certificate issued to individuals pursuant to M.G.L. c. 146, § 62"), .review, 256546⟩,
  -- Certified Inflatable Device Mechanic.
  ⟨.statement, "", .yes, .no, "Certified Inflatable Device Mechanic.", [], (.fact "Certified Inflatable Device Mechanic."), .nonoperative, 256547⟩,
  -- An individual designated by the owner of an inflatable device as the person responsible for overseeing the maintenance of an inflatable device and who has a valid NAARSO Level I or II certification, AIMS Level I or II maintenance certification or a person holding a B.S. in engineering with a minimum of three years experience in the amusement industry, or a person certified by the Department as an inflatable device mechanic in accordance with 520 CMR 5.09(1)(j).
  ⟨.statement, "", .yes, .no, "An individual designated by the owner of an inflatable device as the person responsible for overseeing the maintenance of an inflatable device and who has a valid NAARSO Level I or II certification, AIMS Level I or II maintenance certification or a person holding a B.S. in engineering with a minimum of three years experience in the amusement industry, or a person certified by the Department as an inflatable device mechanic in accordance with 520 CMR 5.09(1)(j).", [], (.fact "An individual designated by the owner of an inflatable device as the person responsible for overseeing the maintenance of an inflatable device and who has a valid NAARSO Level I or II certification, AIMS Level I or II maintenance certification or a person holding a B.S. in engineering with a minimum of three years experience in the amusement industry, or a person certified by the Department as an inflatable device mechanic in accordance with 520 CMR 5.09(1)(j)."), .nonoperative, 256548⟩,
  -- Certified Inspector. A person who has obtained a Massachusetts Certificate of Competency to inspect amusement devices or to inspect climbing walls and challenge courses, and who is not an employee of the Department.
  ⟨.definition, "Certified Inspector", .yes, .no, "A person who has obtained a Massachusetts Certificate of Competency to inspect amusement devices or to inspect climbing walls and challenge courses, and who is not an employee of the Department", [], (.fact "A person who has obtained a Massachusetts Certificate of Competency to inspect amusement devices or to inspect climbing walls and challenge courses, and who is not an employee of the Department"), .review, 256549⟩,
  -- Certified Maintenance Mechanic. An individual designated by the owner of an amusement device as the person responsible for overseeing the assembly, set up and maintenance of amusement devices and who has been certified by the Department as a certified maintenance mechanic in accordance with 520 CMR 5.02.
  ⟨.definition, "Certified Maintenance Mechanic", .yes, .no, "An individual designated by the owner of an amusement device as the person responsible for overseeing the assembly, set up and maintenance of amusement devices and who has been certified by the Department as a certified maintenance mechanic in accordance with 520 CMR 5.02", [], (.fact "An individual designated by the owner of an amusement device as the person responsible for overseeing the assembly, set up and maintenance of amusement devices and who has been certified by the Department as a certified maintenance mechanic in accordance with 520 CMR 5.02"), .review, 256550⟩,
  -- Challenge Course. A facility or facilities not located in an amusement park or carnival consisting of one or more elements that challenge participants as part of a supervised educational/ recreational curriculum.
  ⟨.definition, "Challenge Course", .yes, .no, "A facility or facilities not located in an amusement park or carnival consisting of one or more elements that challenge participants as part of a supervised educational/ recreational curriculum", [], (.fact "A facility or facilities not located in an amusement park or carnival consisting of one or more elements that challenge participants as part of a supervised educational/ recreational curriculum"), .review, 256551⟩,
  -- Challenge Course Manager. A person who is 21 years of age or older and is primarily responsible for the oversight, management, and general operation of the Challenge Course, including, but not limited to, developing and maintaining operating policies and procedures, supervision and training of staff, performance evaluation, routine maintenance and inspection of the facility and equipment, and general record keeping.
  ⟨.definition, "Challenge Course Manager", .yes, .no, "A person who is 21 years of age or older and is primarily responsible for the oversight, management, and general operation of the Challenge Course, including, but not limited to, developing and maintaining operating policies and procedures, supervision and training of staff, performance evaluation, routine maintenance and inspection of the facility and equipment, and general record keeping", [], (.fact "A person who is 21 years of age or older and is primarily responsible for the oversight, management, and general operation of the Challenge Course, including, but not limited to, developing and maintaining operating policies and procedures, supervision and training of staff, performance evaluation, routine maintenance and inspection of the facility and equipment, and general record keeping"), .review, 256552⟩,
  -- Challenge Course Staff. A person located on-site during the operation of the challenge course who is 18 years of age or older who works under the supervision of the Challenge Course Manager and is responsible for day-to-day operation of the Challenge Course, including but not limited to supervision of Staff Assistants, routine maintenance and inspection of equipment and general equipment record keeping.
  ⟨.definition, "Challenge Course Staff", .yes, .no, "A person located on-site during the operation of the challenge course who is 18 years of age or older who works under the supervision of the Challenge Course Manager and is responsible for day-to-day operation of the Challenge Course, including but not limited to supervision of Staff Assistants, routine maintenance and inspection of equipment and general equipment record keeping", [], (.fact "A person located on-site during the operation of the challenge course who is 18 years of age or older who works under the supervision of the Challenge Course Manager and is responsible for day-to-day operation of the Challenge Course, including but not limited to supervision of Staff Assistants, routine maintenance and inspection of equipment and general equipment record keeping"), .review, 256553⟩,
  -- Challenge Course Staff Assistant. A person who may operate Challenge Course elements only under the direct supervision of Challenge Course Staff.
  ⟨.permission, "Challenge Course Staff Assistant. A person", (.fact "who"), .no, "operate Challenge Course elements only under the direct supervision of Challenge Course Staff", [], (.fact "operate Challenge Course elements only under the direct supervision of Challenge Course Staff"), .review, 256554⟩,
  -- CIK. Commission International de Karting.
  ⟨.statement, "", .yes, .no, "CIK. Commission International de Karting.", [], (.fact "CIK. Commission International de Karting."), .nonoperative, 256555⟩,
  -- Climbing Wall Facility. A facility not located in an amusement park or carnival designed and built for the sport of rock climbing, including ascending, descending, and traversing over simulated rock surfaces that use belay systems in their normal operation.
  ⟨.definition, "Climbing Wall Facility", .yes, .no, "A facility not located in an amusement park or carnival designed and built for the sport of rock climbing, including ascending, descending, and traversing over simulated rock surfaces that use belay systems in their normal operation", [], (.fact "A facility not located in an amusement park or carnival designed and built for the sport of rock climbing, including ascending, descending, and traversing over simulated rock surfaces that use belay systems in their normal operation"), .review, 256556⟩,
  -- Climbing Wall Facility Manager. A person who is 21 years of age or older and is primarily responsible for the oversight, management, and general operation of the Climbing Wall Facility, including, but not limited to, developing and maintaining operating policies and procedures, supervision and training of staff, performance evaluation, routine maintenance and inspection of the facility and equipment, and general record keeping.
  ⟨.definition, "Climbing Wall Facility Manager", .yes, .no, "A person who is 21 years of age or older and is primarily responsible for the oversight, management, and general operation of the Climbing Wall Facility, including, but not limited to, developing and maintaining operating policies and procedures, supervision and training of staff, performance evaluation, routine maintenance and inspection of the facility and equipment, and general record keeping", [], (.fact "A person who is 21 years of age or older and is primarily responsible for the oversight, management, and general operation of the Climbing Wall Facility, including, but not limited to, developing and maintaining operating policies and procedures, supervision and training of staff, performance evaluation, routine maintenance and inspection of the facility and equipment, and general record keeping"), .review, 256557⟩,
  -- Climbing Wall Facility Staff. A person located on-site during the operation of the Climbing Wall Facility who is 18 years of age or older who works under the supervision of the Climbing Wall Facility Manager and is responsible for the day-to-day operation of the climbing wall, including but not limited to supervision of Staff Assistants, routine maintenance and inspection of equipment and general equipment record keeping.
  ⟨.definition, "Climbing Wall Facility Staff", .yes, .no, "A person located on-site during the operation of the Climbing Wall Facility who is 18 years of age or older who works under the supervision of the Climbing Wall Facility Manager and is responsible for the day-to-day operation of the climbing wall, including but not limited to supervision of Staff Assistants, routine maintenance and inspection of equipment and general equipment record keeping", [], (.fact "A person located on-site during the operation of the Climbing Wall Facility who is 18 years of age or older who works under the supervision of the Climbing Wall Facility Manager and is responsible for the day-to-day operation of the climbing wall, including but not limited to supervision of Staff Assistants, routine maintenance and inspection of equipment and general equipment record keeping"), .review, 256558⟩,
  -- Climbing Wall Facility Staff Assistant.
  ⟨.statement, "", .yes, .no, "Climbing Wall Facility Staff Assistant.", [], (.fact "Climbing Wall Facility Staff Assistant."), .nonoperative, 256559⟩,
  -- A person who may assist in the operation of an Artificial Climbing Structure only under the direct supervision of Climbing Wall Facility Staff.
  ⟨.permission, "A person", (.fact "who"), .no, "assist in the operation of an Artificial Climbing Structure only under the direct supervision of Climbing Wall Facility Staff", [], (.fact "assist in the operation of an Artificial Climbing Structure only under the direct supervision of Climbing Wall Facility Staff"), .review, 256560⟩
]
def art14426p2 : Array Rule := #[
  -- Climbing Wall Operating Manual. A document that includes policies and procedures for the orientation of patrons, belay training and testing or patrons, care and use of facility-owned climbing equipment, and emergency procedures.
  ⟨.definition, "Climbing Wall Operating Manual", .yes, .no, "A document that includes policies and procedures for the orientation of patrons, belay training and testing or patrons, care and use of facility-owned climbing equipment, and emergency procedures", [], (.fact "A document that includes policies and procedures for the orientation of patrons, belay training and testing or patrons, care and use of facility-owned climbing equipment, and emergency procedures"), .review, 256561⟩,
  -- Commissioner. The Commissioner of the Department of Public Safety.
  ⟨.definition, "Commissioner", .yes, .no, "The Commissioner of the Department of Public Safety", [], (.fact "The Commissioner of the Department of Public Safety"), .review, 256562⟩,
  -- Containment. The features in an amusement device which accommodate the patron for the purpose of riding the ride.
  ⟨.definition, "Containment", .yes, .no, "The features in an amusement device which accommodate the patron for the purpose of riding the ride", [], (.fact "The features in an amusement device which accommodate the patron for the purpose of riding the ride"), .review, 256563⟩,
  -- This may include but is not limited to the seats, side walls, walls or bulkheads ahead of the rider(s), floors, objects within the vicinity of the rider(s), restraint systems and cages.
  ⟨.permission, "This", .yes, .no, "include but is not limited to the seats, side walls, walls or bulkheads ahead of the rider(s), floors, objects within the vicinity of the rider(s), restraint systems and cages", [], (.fact "include but is not limited to the seats, side walls, walls or bulkheads ahead of the rider(s), floors, objects within the vicinity of the rider(s), restraint systems and cages"), .review, 256564⟩,
  -- CORI. Criminal Offender Record Information.
  ⟨.statement, "", .yes, .no, "CORI. Criminal Offender Record Information.", [], (.fact "CORI. Criminal Offender Record Information."), .nonoperative, 256565⟩,
  -- Criminal History Inquiry Procedure.
  ⟨.statement, "", .yes, .no, "Criminal History Inquiry Procedure.", [], (.fact "Criminal History Inquiry Procedure."), .nonoperative, 256566⟩,
  -- A document required to be produced by an applicant for licensure that establishes the applicant's policy for conducting criminal history inquiries and providing subsequent notification to applicants of their suitability for employment.
  ⟨.purpose, "A document required to be produced by an applicant for licensure", (.fact "that"), .no, "the applicant's policy for conducting criminal history inquiries and providing subsequent notification to applicants of their suitability for employment", [], (.fact "the applicant's policy for conducting criminal history inquiries and providing subsequent notification to applicants of their suitability for employment"), .review, 256567⟩,
  -- CWA. Climbing Wall Association. Daily Equipment Inspection Log.
  ⟨.statement, "", .yes, .no, "CWA. Climbing Wall Association. Daily Equipment Inspection Log.", [], (.fact "CWA. Climbing Wall Association. Daily Equipment Inspection Log."), .nonoperative, 256568⟩,
  -- A form for use on Challenge Courses and in Climbing Wall Facilities completed by the Challenge Course Staff or Climbing Wall Facility Staff which documents that the equipment has been inspected before each day’s use.
  ⟨.statement, "", .yes, .no, "A form for use on Challenge Courses and in Climbing Wall Facilities completed by the Challenge Course Staff or Climbing Wall Facility Staff which documents that the equipment has been inspected before each day’s use.", [], (.fact "A form for use on Challenge Courses and in Climbing Wall Facilities completed by the Challenge Course Staff or Climbing Wall Facility Staff which documents that the equipment has been inspected before each day’s use."), .nonoperative, 256569⟩,
  -- Daily Maintenance Inspection Log. A form completed by the certified maintenance mechanic or the maintenance technician which details the results of the maintenance inspection.
  ⟨.definition, "Daily Maintenance Inspection Log", .yes, .no, "A form completed by the certified maintenance mechanic or the maintenance technician which details the results of the maintenance inspection", [], (.fact "A form completed by the certified maintenance mechanic or the maintenance technician which details the results of the maintenance inspection"), .review, 256570⟩,
  -- Daily Operator’s Inspection Log. A formcompleted bytherideoperator which details the results of the operator’s inspection.
  ⟨.statement, "", .yes, .no, "Daily Operator’s Inspection Log. A formcompleted bytherideoperator which details the results of the operator’s inspection.", [], (.fact "Daily Operator’s Inspection Log. A formcompleted bytherideoperator which details the results of the operator’s inspection."), .nonoperative, 256571⟩,
  -- DCJIS. Department of Criminal Justice Information Services.
  ⟨.statement, "", .yes, .no, "DCJIS. Department of Criminal Justice Information Services.", [], (.fact "DCJIS. Department of Criminal Justice Information Services."), .nonoperative, 256572⟩,
  -- Department. The Department of Public Safety.
  ⟨.definition, "Department", .yes, .no, "The Department of Public Safety", [], (.fact "The Department of Public Safety"), .review, 256573⟩,
  -- Department of Criminal Justice Information Services CORI Request Form.
  ⟨.statement, "", .yes, .no, "Department of Criminal Justice Information Services CORI Request Form.", [], (.fact "Department of Criminal Justice Information Services CORI Request Form."), .nonoperative, 256574⟩,
  -- A form produced by the Department of Criminal Justice Information Services which, when executed by an applicant, grants authority to a Department of Criminal Justice Information Services-authorized party to access information regulated by the Department of Criminal Justice Information Services and maintained by the Board of Probation regarding the criminal history of the applicant within the Massachusetts Court system.
  ⟨.statement, "", .yes, .no, "A form produced by the Department of Criminal Justice Information Services which, when executed by an applicant, grants authority to a Department of Criminal Justice Information Services-authorized party to access information regulated by the Department of Criminal Justice Information Services and maintained by the Board of Probation regarding the criminal history of the applicant within the Massachusetts Court system.", [], (.fact "A form produced by the Department of Criminal Justice Information Services which, when executed by an applicant, grants authority to a Department of Criminal Justice Information Services-authorized party to access information regulated by the Department of Criminal Justice Information Services and maintained by the Board of Probation regarding the criminal history of the applicant within the Massachusetts Court system."), .nonoperative, 256575⟩,
  -- Element. An apparatus which may include but not be limited to, equipment designed to simulate rock climbing, beams, bridges, cable traverses, climbing walls, nets, platforms, ropes, swings, towers, or zip wires that employ fall protection systems in their operation.
  ⟨.permission, "Element. An apparatus", (.fact "which"), .no, "include but not be limited to, equipment designed to simulate rock climbing, beams, bridges, cable traverses, climbing walls, nets, platforms, ropes, swings, towers, or zip wires that employ fall protection systems in their operation", [], (.fact "include but not be limited to, equipment designed to simulate rock climbing, beams, bridges, cable traverses, climbing walls, nets, platforms, ropes, swings, towers, or zip wires that employ fall protection systems in their operation"), .review, 256576⟩,
  -- Elements may be installed on or in trees, poles, portable structures, buildings or be a part of a self-supporting structure.
  ⟨.permission, "Elements", .yes, .no, "be installed on or in trees, poles, portable structures, buildings or be a part of a self-supporting structure", [], (.fact "be installed on or in trees, poles, portable structures, buildings or be a part of a self-supporting structure"), .review, 256577⟩,
  -- Element Number. An identifying number issued by the Department and associated with a specific element or artificial climbing structure included on a challenge course site plan.
  ⟨.definition, "Element Number", .yes, .no, "An identifying number issued by the Department and associated with a specific element or artificial climbing structure included on a challenge course site plan", [], (.fact "An identifying number issued by the Department and associated with a specific element or artificial climbing structure included on a challenge course site plan"), .review, 256578⟩,
  -- Employee CORI Reports. Documents generated as a result of the process of requesting, receiving, and evaluating criminal offender record information.
  ⟨.statement, "", .yes, .no, "Employee CORI Reports. Documents generated as a result of the process of requesting, receiving, and evaluating criminal offender record information.", [], (.fact "Employee CORI Reports. Documents generated as a result of the process of requesting, receiving, and evaluating criminal offender record information."), .nonoperative, 256579⟩,
  -- Employee Training Documentation. A form that details specific training received by operators of amusement devices.
  ⟨.definition, "Employee Training Documentation", .yes, .no, "A form that details specific training received by operators of amusement devices", [], (.fact "A form that details specific training received by operators of amusement devices"), .review, 256580⟩,
  -- Fastening Devices. Bolts, nuts, pins, clips or any other component that secures one part to another.
  ⟨.statement, "", .yes, .no, "Fastening Devices. Bolts, nuts, pins, clips or any other component that secures one part to another.", [], (.fact "Fastening Devices. Bolts, nuts, pins, clips or any other component that secures one part to another."), .nonoperative, 256581⟩,
  -- Fence. A type of barrier consisting of, but not limited to, posts, boards, wire, stakes, or rails that is used to inhibit patrons from coming into undesirable contact with the moving portion or restricted portion of an amusement ride or device.
  ⟨.definition, "Fence", .yes, .no, "A type of barrier consisting of, but not limited to, posts, boards, wire, stakes, or rails that is used to inhibit patrons from coming into undesirable contact with the moving portion or restricted portion of an amusement ride or device", [], (.fact "A type of barrier consisting of, but not limited to, posts, boards, wire, stakes, or rails that is used to inhibit patrons from coming into undesirable contact with the moving portion or restricted portion of an amusement ride or device"), .review, 256582⟩,
  -- FIA. Federation International de l’Automobile.
  ⟨.statement, "", .yes, .no, "FIA. Federation International de l’Automobile.", [], (.fact "FIA. Federation International de l’Automobile."), .nonoperative, 256583⟩,
  -- First Aid. The one-time treatment or subsequent observation of scratches, cuts not requiring stitches, burns, splinters, contusions and minor complaints.
  ⟨.definition, "First Aid", .yes, .no, "The one-time treatment or subsequent observation of scratches, cuts not requiring stitches, burns, splinters, contusions and minor complaints", [], (.fact "The one-time treatment or subsequent observation of scratches, cuts not requiring stitches, burns, splinters, contusions and minor complaints"), .review, 256584⟩
]
def art14426p3 : Array Rule := #[
  -- For purposes of 520 CMR 5.00, "first aid" shall not include first response to a serious injury.
  ⟨.ban, "For purposes of 520 CMR 5.00, \"first aid\"", .yes, .no, "include first response to a serious injury", [], (.fact "include first response to a serious injury"), .review, 256585⟩,
  -- Fixed Amusement Device. An amusement device which stays at one location during the term of the licensed year.
  ⟨.definition, "Fixed Amusement Device", .yes, .no, "An amusement device which stays at one location during the term of the licensed year", [], (.fact "An amusement device which stays at one location during the term of the licensed year"), .review, 256586⟩,
  -- Floor Plan. A document which includes a graphic representation of sufficient clarity to identify all ACS, the corresponding ACS number beginning at 01 for the first element and continuing sequentially until all ACS are numbered and the plan indicates the approximate location in a specified facility.
  ⟨.definition, "Floor Plan", .yes, .no, "A document which includes a graphic representation of sufficient clarity to identify all ACS, the corresponding ACS number beginning at 01 for the first element and continuing sequentially until all ACS are numbered and the plan indicates the approximate location in a specified facility", [], (.fact "A document which includes a graphic representation of sufficient clarity to identify all ACS, the corresponding ACS number beginning at 01 for the first element and continuing sequentially until all ACS are numbered and the plan indicates the approximate location in a specified facility"), .review, 256587⟩,
  -- Gate. A section of fencing that may be opened.
  ⟨.permission, "Gate. A section of fencing", (.fact "that"), .no, "be opened", [], (.fact "be opened"), .review, 256588⟩,
  -- Hand Mode. The ability of the amusement ride or device to start, operate, move, etc. only with operator intervention.
  ⟨.definition, "Hand Mode", .yes, .no, "The ability of the amusement ride or device to start, operate, move, etc. only with operator intervention", [], (.fact "The ability of the amusement ride or device to start, operate, move, etc. only with operator intervention"), .review, 256589⟩,
  -- IKF. International Karting Federation.
  ⟨.statement, "", .yes, .no, "IKF. International Karting Federation.", [], (.fact "IKF. International Karting Federation."), .nonoperative, 256590⟩,
  -- Illness. Personal discomfort resulting in treatment including personal illness, food poisoning, drug abuse, toxic inhalation, insect stings or other similar occurrence.
  ⟨.statement, "", .yes, .no, "Illness. Personal discomfort resulting in treatment including personal illness, food poisoning, drug abuse, toxic inhalation, insect stings or other similar occurrence.", [], (.fact "Illness. Personal discomfort resulting in treatment including personal illness, food poisoning, drug abuse, toxic inhalation, insect stings or other similar occurrence."), .nonoperative, 256591⟩,
  -- Inflatable. A device of any size that incorporates a structural and mechanical system and employs a high strength fabric or film that achieves its strength, shape, and stability by tensioning from internal air pressure.
  ⟨.definition, "Inflatable", .yes, .no, "A device of any size that incorporates a structural and mechanical system and employs a high strength fabric or film that achieves its strength, shape, and stability by tensioning from internal air pressure", [], (.fact "A device of any size that incorporates a structural and mechanical system and employs a high strength fabric or film that achieves its strength, shape, and stability by tensioning from internal air pressure"), .review, 256592⟩,
  -- Inflatable shall not include devices which are privately owned and/or operated or similar inflatable devices that are used for professional exhibition or stunt work, safety and rescue activities, aerial or aviation structures or devices, exhibit floats or similar inflatable devices.
  ⟨.ban, "Inflatable", .yes, .no, "include devices which are privately owned and/or operated or similar inflatable devices that are used for professional exhibition or stunt work, safety and rescue activities, aerial or aviation structures or devices, exhibit floats or similar inflatable devices", [], (.fact "include devices which are privately owned and/or operated or similar inflatable devices that are used for professional exhibition or stunt work, safety and rescue activities, aerial or aviation structures or devices, exhibit floats or similar inflatable devices"), .review, 256593⟩,
  -- Injury. Sustained bodily harm resulting in treatment such as trauma, cuts, bruises, burns, and sprains.
  ⟨.statement, "", .yes, .no, "Injury. Sustained bodily harm resulting in treatment such as trauma, cuts, bruises, burns, and sprains.", [], (.fact "Injury. Sustained bodily harm resulting in treatment such as trauma, cuts, bruises, burns, and sprains."), .nonoperative, 256594⟩,
  -- Injury and Incident Documentation.
  ⟨.statement, "", .yes, .no, "Injury and Incident Documentation.", [], (.fact "Injury and Incident Documentation."), .nonoperative, 256595⟩,
  -- A form detailing all specific information regarding any injury or incident that may have occurred.
  ⟨.permission, "A form detailing all specific information regarding any injury or incident", (.fact "that"), .no, "have occurred", [], (.fact "have occurred"), .review, 256596⟩,
  -- Itinerary. A form provided to the Department, by an owner which lists the locations and dates where the owner intends to use an amusement device, as well as the intended amusement devices to be used at that location.
  ⟨.definition, "Itinerary", (.fact "where the owner intends to use an amusement device, as well as the intended amusement devices to be used at that location"), .no, "A form provided to the Department, by an owner which lists the locations and dates", [], (.fact "A form provided to the Department, by an owner which lists the locations and dates"), .review, 256597⟩,
  -- Key Component. A component or system that has been designated by the manufacturer as requiring special fabrication, maintenance, inspection or operation due to its importance to the continued proper and safe operation of the amusement device.
  ⟨.definition, "Key Component", .yes, .no, "A component or system that has been designated by the manufacturer as requiring special fabrication, maintenance, inspection or operation due to its importance to the continued proper and safe operation of the amusement device", [], (.fact "A component or system that has been designated by the manufacturer as requiring special fabrication, maintenance, inspection or operation due to its importance to the continued proper and safe operation of the amusement device"), .review, 256598⟩,
  -- Large Inflatable. An inflatable that has a surface that is designed to enable patrons to stand, sit or climb to a height of 12 feet or higher.
  ⟨.definition, "Large Inflatable", .yes, .no, "An inflatable that has a surface that is designed to enable patrons to stand, sit or climb to a height of 12 feet or higher", [], (.fact "An inflatable that has a surface that is designed to enable patrons to stand, sit or climb to a height of 12 feet or higher"), .review, 256599⟩,
  -- Latched. Held securely against opening except by intentional action of the rider, operator or other means.
  ⟨.definition, "Latched. Held securely against opening operator or other", .yes, (.fact "except by intentional action of the rider"), "Latched. Held securely against opening except by intentional action of the rider, operator or other means.", [], (.fact "Latched. Held securely against opening except by intentional action of the rider, operator or other means."), .review, 256600⟩,
  -- License. A certificate issued by the Department to an owner after the owner’s application has been submitted to and approved by the Department.
  ⟨.definition, "License", .yes, .no, "A certificate issued by the Department to an owner after the owner’s application has been submitted to and approved by the Department", [], (.fact "A certificate issued by the Department to an owner after the owner’s application has been submitted to and approved by the Department"), .review, 256601⟩,
  -- Local Operating Procedures. Site specific information and procedures that are based upon the Standard Operating Procedure and reviewed by the Certified Inspector which establish minimum acceptable criteria for all Challenge Course programming at the site.
  ⟨.statement, "", .yes, .no, "Local Operating Procedures. Site specific information and procedures that are based upon the Standard Operating Procedure and reviewed by the Certified Inspector which establish minimum acceptable criteria for all Challenge Course programming at the site.", [], (.fact "Local Operating Procedures. Site specific information and procedures that are based upon the Standard Operating Procedure and reviewed by the Certified Inspector which establish minimum acceptable criteria for all Challenge Course programming at the site."), .nonoperative, 256602⟩,
  -- The documents are developed by the Challenge Course Manager and shall define policies, procedures and practices and shall include, but not be limited to, appropriate operating procedures for specific elements and the Daily Equipment Inspection Log Low Element.
  ⟨.duty, "The documents are developed by the Challenge Course Manager and", .yes, .no, "define policies, procedures and practices and shall include, but not be limited to, appropriate operating procedures for specific elements and the Daily Equipment Inspection Log Low Element", [], (.both (.fact "define policies, procedures and practices") (.fact "include, but not be limited to, appropriate operating procedures for specific elements and the Daily Equipment Inspection Log Low Element")), .review, 256603⟩,
  -- A Challenge Course element or activity where participant is spotted if needed to limit risk, and where the use of a belay system is not required.
  ⟨.statement, "", .yes, .no, "A Challenge Course element or activity where participant is spotted if needed to limit risk, and where the use of a belay system is not required.", [], (.fact "A Challenge Course element or activity where participant is spotted if needed to limit risk, and where the use of a belay system is not required."), .nonoperative, 256604⟩,
  -- Maintenance Repair Log. A log completed by the certified maintenance mechanic, the maintenance technician, the Challenge Course Staff, or the Climbing Wall Facility Staff which details all work performed on the amusement ride, artificial climbing structure, or challenge course.
  ⟨.definition, "Maintenance Repair Log", .yes, .no, "A log completed by the certified maintenance mechanic, the maintenance technician, the Challenge Course Staff, or the Climbing Wall Facility Staff which details all work performed on the amusement ride, artificial climbing structure, or challenge course", [], (.fact "A log completed by the certified maintenance mechanic, the maintenance technician, the Challenge Course Staff, or the Climbing Wall Facility Staff which details all work performed on the amusement ride, artificial climbing structure, or challenge course"), .review, 256605⟩,
  -- Maintenance Technician. A person who is appropriately trained in the maintenance, repair, and upkeep of amusement devices and their components and has received training appropriate to their job function.
  ⟨.definition, "Maintenance Technician", .yes, .no, "A person who is appropriately trained in the maintenance, repair, and upkeep of amusement devices and their components and has received training appropriate to their job function", [], (.fact "A person who is appropriately trained in the maintenance, repair, and upkeep of amusement devices and their components and has received training appropriate to their job function"), .review, 256606⟩,
  -- Major Modification. Any change in either the structural or operational characteristics of a ride which alters its performance from that specified in the manufacturer’s design criteria.
  ⟨.definition, "Major Modification", .yes, .no, "Any change in either the structural or operational characteristics of a ride which alters its performance from that specified in the manufacturer’s design criteria", [], (.fact "Any change in either the structural or operational characteristics of a ride which alters its performance from that specified in the manufacturer’s design criteria"), .review, 256607⟩,
  -- Manufacturer. A person who has responsibility for the manufacture of any amusement device to be used or installed in the Commonwealth, or sold for use in the Commonwealth.
  ⟨.definition, "Manufacturer", .yes, .no, "A person who has responsibility for the manufacture of any amusement device to be used or installed in the Commonwealth, or sold for use in the Commonwealth", [], (.fact "A person who has responsibility for the manufacture of any amusement device to be used or installed in the Commonwealth, or sold for use in the Commonwealth"), .review, 256608⟩
]
def art14426p4 : Array Rule := #[
  -- Manufacturer’s Bulletins. Documents provided by the manufacturer to owners regarding alerts and maintenance modifications after an amusement device has been manufactured.
  ⟨.statement, "", .yes, .no, "Manufacturer’s Bulletins. Documents provided by the manufacturer to owners regarding alerts and maintenance modifications after an amusement device has been manufactured.", [], (.fact "Manufacturer’s Bulletins. Documents provided by the manufacturer to owners regarding alerts and maintenance modifications after an amusement device has been manufactured."), .nonoperative, 256609⟩,
  -- Manufacturer’s Maintenance Manual.
  ⟨.statement, "", .yes, .no, "Manufacturer’s Maintenance Manual.", [], (.fact "Manufacturer’s Maintenance Manual."), .nonoperative, 256610⟩,
  -- A document provided by the manufacturer that details the maintenance requirements and procedures of the amusement device.
  ⟨.statement, "", .yes, .no, "A document provided by the manufacturer that details the maintenance requirements and procedures of the amusement device.", [], (.fact "A document provided by the manufacturer that details the maintenance requirements and procedures of the amusement device."), .nonoperative, 256611⟩,
  -- Manufacturer’s Operators Manual. A document provided by the manufacturer that details the operational requirements of an amusement device.
  ⟨.statement, "", .yes, .no, "Manufacturer’s Operators Manual. A document provided by the manufacturer that details the operational requirements of an amusement device.", [], (.fact "Manufacturer’s Operators Manual. A document provided by the manufacturer that details the operational requirements of an amusement device."), .nonoperative, 256612⟩,
  -- Manufacturer’s Set-up and Assembly Manual.
  ⟨.statement, "", .yes, .no, "Manufacturer’s Set-up and Assembly Manual.", [], (.fact "Manufacturer’s Set-up and Assembly Manual."), .nonoperative, 256613⟩,
  -- A document provided by the manufacturer of an amusement device that details the requirements and procedures to properly erect the amusement device.
  ⟨.statement, "", .yes, .no, "A document provided by the manufacturer of an amusement device that details the requirements and procedures to properly erect the amusement device.", [], (.fact "A document provided by the manufacturer of an amusement device that details the requirements and procedures to properly erect the amusement device."), .nonoperative, 256614⟩,
  -- Mechanical Malfunction. A structural failure of a load bearing element, a mechanical or electrical failure of a drive or control system component or a failure of a restraint system that compromises ride safety.
  ⟨.definition, "Mechanical Malfunction", .yes, .no, "A structural failure of a load bearing element, a mechanical or electrical failure of a drive or control system component or a failure of a restraint system that compromises ride safety", [], (.fact "A structural failure of a load bearing element, a mechanical or electrical failure of a drive or control system component or a failure of a restraint system that compromises ride safety"), .review, 256615⟩,
  -- Minor Injury/Illness. Injuries and illnesses which may or may not require emergency first aid or significant treatment, or both, but cannot be otherwise classified as a serious injury or illness.
  ⟨.permission, "Minor Injury/Illness. Injuries and illnesses", (.fact "which"), .no, "or may not require emergency first aid or significant treatment, or both, but cannot be otherwise classified as a serious injury or illness", [], (.fact "or may not require emergency first aid or significant treatment, or both, but cannot be otherwise classified as a serious injury or illness"), .review, 256616⟩,
  -- This category includes incidents where treatment is limited to such things as the dispensation of over-the-counter medication or plastic adhesive strips, cleansing, rest, and other similar duties or assistance.
  ⟨.inclusion, "This category", (.fact "where treatment is limited to such things as the dispensation of over-the-counter medication or plastic adhesive strips, cleansing, rest, and other similar duties or assistance"), .no, "incidents", [], (.fact "incidents"), .review, 256617⟩,
  -- Minor Modification. Any change that does not alter the structural or operational characteristics of the ride or change its performance from that specified in the manufacturer’s design criteria.
  ⟨.definition, "Minor Modification", .yes, .no, "Any change that does not alter the structural or operational characteristics of the ride or change its performance from that specified in the manufacturer’s design criteria", [], (.fact "Any change that does not alter the structural or operational characteristics of the ride or change its performance from that specified in the manufacturer’s design criteria"), .review, 256618⟩,
  -- MSA. Motor Sports Association. NAARSO.
  ⟨.statement, "", .yes, .no, "MSA. Motor Sports Association. NAARSO.", [], (.fact "MSA. Motor Sports Association. NAARSO."), .nonoperative, 256619⟩,
  -- National Association of Amusement Ride Safety Officials.
  ⟨.statement, "", .yes, .no, "National Association of Amusement Ride Safety Officials.", [], (.fact "National Association of Amusement Ride Safety Officials."), .nonoperative, 256620⟩,
  -- NDT “Non-destructive Testing”. To examine and evaluate parts, areas, or items for defects at or below the surface.
  ⟨.statement, "", .yes, .no, "NDT “Non-destructive Testing”. To examine and evaluate parts, areas, or items for defects at or below the surface.", [], (.fact "NDT “Non-destructive Testing”. To examine and evaluate parts, areas, or items for defects at or below the surface."), .nonoperative, 256621⟩,
  -- NDT Statement. A non-destructive testing plan or a statement from the manufacturer that NDT is not required.
  ⟨.definition, "NDT Statement", .yes, .no, "A non-destructive testing plan or a statement from the manufacturer that NDT is not required", [], (.fact "A non-destructive testing plan or a statement from the manufacturer that NDT is not required"), .review, 256622⟩,
  -- Operating Manual. The document that contains the required procedures and forms for the safe operation of an amusement device at the stated site.
  ⟨.definition, "Operating Manual", .yes, .no, "The document that contains the required procedures and forms for the safe operation of an amusement device at the stated site", [], (.fact "The document that contains the required procedures and forms for the safe operation of an amusement device at the stated site"), .review, 256623⟩,
  -- Operator. See Ride Operator. Operator Assistant.
  ⟨.statement, "", .yes, .no, "Operator. See Ride Operator. Operator Assistant.", [], (.fact "Operator. See Ride Operator. Operator Assistant."), .nonoperative, 256624⟩,
  -- A person 16 years of age or older whose duties include, but are not limited to, loading and unloading riders of amusement devices, including inflatable devices, collecting tickets, checking seatbelts, lap bars and other restraints and occupying the entrance or exit areas to prevent intrusion while the amusement device or the inflatable is in operation, but who is not the operator.
  ⟨.inclusion, "A person 16 years of age or older", (.fact "whose duties"), .no, "but are not limited to, loading and unloading riders of amusement devices, including inflatable devices, collecting tickets, checking seatbelts, lap bars and other restraints and occupying the entrance or exit areas to prevent intrusion while the amusement device or the inflatable is in operation, but who is not the operator", [], (.fact "but are not limited to, loading and unloading riders of amusement devices, including inflatable devices, collecting tickets, checking seatbelts, lap bars and other restraints and occupying the entrance or exit areas to prevent intrusion while the amusement device or the inflatable is in operation, but who is not the operator"), .review, 256625⟩,
  -- Operator Presence Device. A device which, when activated, requires an operator to remain in contact with the switch during the entire ride cycle.
  ⟨.definition, "Operator Presence Device", (.fact "when activated, requires an operator to remain in contact with the switch during the entire ride cycle"), .no, "A device which", [], (.fact "A device which"), .review, 256626⟩,
  -- Owner. A person who owns, leases, or manages the operations of amusement devices, including individuals, partnerships, and corporations.
  ⟨.definition, "Owner", .yes, .no, "A person who owns, leases, or manages the operations of amusement devices, including individuals, partnerships, and corporations", [], (.fact "A person who owns, leases, or manages the operations of amusement devices, including individuals, partnerships, and corporations"), .review, 256627⟩,
  -- Park. See Amusement Park. Parking Brakes.
  ⟨.statement, "", .yes, .no, "Park. See Amusement Park. Parking Brakes.", [], (.fact "Park. See Amusement Park. Parking Brakes."), .nonoperative, 256628⟩,
  -- Brakes that are used to keep the amusement device from moving once the ride has stopped.
  ⟨.statement, "", .yes, .no, "Brakes that are used to keep the amusement device from moving once the ride has stopped.", [], (.fact "Brakes that are used to keep the amusement device from moving once the ride has stopped."), .nonoperative, 256629⟩,
  -- Participant. An individual who engages in activities on a Challenge Course element under the supervision of Challenge Course Staff.
  ⟨.definition, "Participant", .yes, .no, "An individual who engages in activities on a Challenge Course element under the supervision of Challenge Course Staff", [], (.fact "An individual who engages in activities on a Challenge Course element under the supervision of Challenge Course Staff"), .review, 256630⟩,
  -- Patron. See Rider. Permit. A sticker with a unique number, assigned by the Department and adhered to the Unique State Identification (USID) plate of an amusement device at the beginning of each amusement season.
  ⟨.statement, "", .yes, .no, "Patron. See Rider. Permit. A sticker with a unique number, assigned by the Department and adhered to the Unique State Identification (USID) plate of an amusement device at the beginning of each amusement season.", [], (.fact "Patron. See Rider. Permit. A sticker with a unique number, assigned by the Department and adhered to the Unique State Identification (USID) plate of an amusement device at the beginning of each amusement season."), .nonoperative, 256631⟩,
  -- See USID. Portable Amusement Device.
  ⟨.statement, "", .yes, .no, "See USID. Portable Amusement Device.", [], (.fact "See USID. Portable Amusement Device."), .nonoperative, 256632⟩
]
def art14426p5 : Array Rule := #[
  -- An amusement device which is transported to different locations within the term of the licensed year.
  ⟨.statement, "", .yes, .no, "An amusement device which is transported to different locations within the term of the licensed year.", [], (.fact "An amusement device which is transported to different locations within the term of the licensed year."), .nonoperative, 256633⟩,
  -- Primary Circulation Area. An area leading directly to the entrance or exit of a ride that is normally traveled by patrons.
  ⟨.definition, "Primary Circulation Area", .yes, .no, "An area leading directly to the entrance or exit of a ride that is normally traveled by patrons", [], (.fact "An area leading directly to the entrance or exit of a ride that is normally traveled by patrons"), .review, 256634⟩,
  -- These areas would not include emergency exit routes, maintenance areas, or other areas not normally on the route of the patron.
  ⟨.inclusion, "These areas would not", .yes, .no, "emergency exit routes, maintenance areas, or other areas not normally on the route of the patron", [], (.fact "emergency exit routes, maintenance areas, or other areas not normally on the route of the patron"), .review, 256635⟩,
  -- Qualified Challenge Course Professional.
  ⟨.statement, "", .yes, .no, "Qualified Challenge Course Professional.", [], (.fact "Qualified Challenge Course Professional."), .nonoperative, 256636⟩,
  -- An individual who is trained in providing Challenge Course services including any one or combination of the following: design, installation, inspection and training services and who has been certified by the ACCT, an equivalent organization, or submits evidence of comparable qualification that is approved by the Commissioner.
  ⟨.statement, "", .yes, .no, "An individual who is trained in providing Challenge Course services including any one or combination of the following: design, installation, inspection and training services and who has been certified by the ACCT, an equivalent organization, or submits evidence of comparable qualification that is approved by the Commissioner.", [], (.fact "An individual who is trained in providing Challenge Course services including any one or combination of the following: design, installation, inspection and training services and who has been certified by the ACCT, an equivalent organization, or submits evidence of comparable qualification that is approved by the Commissioner."), .nonoperative, 256637⟩,
  -- Evidence of qualification to be a Qualified Challenge Course Professional may include, but shall not limited to: a person holding a B.S. in engineering with a minimum of one year experience in the design, engineering, or manufacturing of challenge courses, or a person with a minimum of three years experience in the design, engineering, or manufacturing of challenge courses.
  ⟨.permission, "Evidence of qualification to be a Qualified Challenge Course Professional", .yes, .no, "include, but shall not limited to: a person holding a B.S. in engineering with a minimum of one year experience in the design, engineering, or manufacturing of challenge courses, or a person with a minimum of three years experience in the design, engineering, or manufacturing of challenge courses", [], (.fact "include, but shall not limited to: a person holding a B.S. in engineering with a minimum of one year experience in the design, engineering, or manufacturing of challenge courses, or a person with a minimum of three years experience in the design, engineering, or manufacturing of challenge courses"), .review, 256638⟩,
  -- Qualified Manufacturer’s Representative.
  ⟨.statement, "", .yes, .no, "Qualified Manufacturer’s Representative.", [], (.fact "Qualified Manufacturer’s Representative."), .nonoperative, 256639⟩,
  -- The person or persons qualified by prior experience, education, or training, and designated by the manufacturer, to inspect artificial climbing structures.
  ⟨.statement, "", .yes, .no, "The person or persons qualified by prior experience, education, or training, and designated by the manufacturer, to inspect artificial climbing structures.", [], (.fact "The person or persons qualified by prior experience, education, or training, and designated by the manufacturer, to inspect artificial climbing structures."), .nonoperative, 256640⟩,
  -- The Qualified Manufacturer’s Representative shall be trained by the manufacturer to conduct inspections of artificial climbing structures, and may be trained to inspect related personal protective equipment.
  ⟨.duty, "The Qualified Manufacturer’s Representative", .yes, .no, "be trained by the manufacturer to conduct inspections of artificial climbing structures, and may be trained to inspect related personal protective equipment", [], (.fact "be trained by the manufacturer to conduct inspections of artificial climbing structures, and may be trained to inspect related personal protective equipment"), .review, 256641⟩,
  -- Evidence of qualification to be a Qualified Manufacturer’s Representative may include, but shall not limited to: a person holding a B.S. in engineering with a minimum of one year experience in the design, engineering, or manufacturing of artificial climbing structures, or a person with a minimum of three years experience in the design, engineering, or manufacturing of artificial climbing structures.
  ⟨.permission, "Evidence of qualification to be a Qualified Manufacturer’s Representative", .yes, .no, "include, but shall not limited to: a person holding a B.S. in engineering with a minimum of one year experience in the design, engineering, or manufacturing of artificial climbing structures, or a person with a minimum of three years experience in the design, engineering, or manufacturing of artificial climbing structures", [], (.fact "include, but shall not limited to: a person holding a B.S. in engineering with a minimum of one year experience in the design, engineering, or manufacturing of artificial climbing structures, or a person with a minimum of three years experience in the design, engineering, or manufacturing of artificial climbing structures"), .review, 256642⟩,
  -- Reassembly. The installation, erection, or reconstruction of an amusement device following transportation or storage and prior to operation.
  ⟨.definition, "Reassembly", .yes, .no, "The installation, erection, or reconstruction of an amusement device following transportation or storage and prior to operation", [], (.fact "The installation, erection, or reconstruction of an amusement device following transportation or storage and prior to operation"), .review, 256643⟩,
  -- Records. Documents that an owner shall be in possession of, and shall make available to inspectors of the Department upon request.
  ⟨.duty, "Records. Documents", (.both (.fact "upon request") (.fact "that an owner")), .no, "be in possession of, and shall make available to inspectors of the Department", [], (.both (.fact "be in possession of,") (.fact "make available to inspectors of the Department")), .review, 256644⟩,
  -- (a) In accordance with the requirements of 520 CMR 5.04(5);
  ⟨.statement, "", .yes, .no, "(a) In accordance with the requirements of 520 CMR 5.04(5);", [], (.fact "(a) In accordance with the requirements of 520 CMR 5.04(5);"), .nonoperative, 256645⟩,
  -- 5.09(2)(d); 5.13(17)(d), such documents shall include, but are not limited to: 1.
  ⟨.inclusion, "5.09(2)(d); 5.13(17)(d), such documents", .yes, .no, "but are not limited to: 1", [], (.fact "but are not limited to: 1"), .review, 256646⟩,
  -- Manufacturer’s set up and assembly manual;
  ⟨.statement, "", .yes, .no, "Manufacturer’s set up and assembly manual;", [], (.fact "Manufacturer’s set up and assembly manual;"), .nonoperative, 256647⟩,
  -- 2. Manufacturer’s maintenance manual;
  ⟨.statement, "", .yes, .no, "2. Manufacturer’s maintenance manual;", [], (.fact "2. Manufacturer’s maintenance manual;"), .nonoperative, 256648⟩,
  -- 3. Manufacturer’s bulletins; 4. Manufacturer’s operators manual;
  ⟨.statement, "", .yes, .no, "3. Manufacturer’s bulletins; 4. Manufacturer’s operators manual;", [], (.fact "3. Manufacturer’s bulletins; 4. Manufacturer’s operators manual;"), .nonoperative, 256649⟩,
  -- 5. Daily maintenance inspection logs (except for inflatables);
  ⟨.statement, "", .yes, .no, "5. Daily maintenance inspection logs (except for inflatables);", [], (.fact "5. Daily maintenance inspection logs (except for inflatables);"), .nonoperative, 256650⟩,
  -- 6. Daily operator inspection logs;
  ⟨.statement, "", .yes, .no, "6. Daily operator inspection logs;", [], (.fact "6. Daily operator inspection logs;"), .nonoperative, 256651⟩,
  -- 7. Maintenance repair logs; 8. Amusement incident reports;
  ⟨.statement, "", .yes, .no, "7. Maintenance repair logs; 8. Amusement incident reports;", [], (.fact "7. Maintenance repair logs; 8. Amusement incident reports;"), .nonoperative, 256652⟩,
  -- 9. Employee training documentation;
  ⟨.statement, "", .yes, .no, "9. Employee training documentation;", [], (.fact "9. Employee training documentation;"), .nonoperative, 256653⟩,
  -- (b) In accordance with the requirements of 520 CMR 5.14(2)(d)(challenge courses) and 5.15(3)(d)(climbing walls) such documents shall include, but are not limited to: 1.
  ⟨.inclusion, "In accordance with the requirements of 520 CMR 5.14(2)(d)(challenge courses) and 5.15(3)(d)(climbing walls) such documents", .yes, .no, "but are not limited to: 1", [], (.fact "but are not limited to: 1"), .review, 256654⟩,
  -- Local operating procedures; 2. Site plans;
  ⟨.statement, "", .yes, .no, "Local operating procedures; 2. Site plans;", [], (.fact "Local operating procedures; 2. Site plans;"), .nonoperative, 256655⟩,
  -- 3. Daily equipment inspection logs;
  ⟨.statement, "", .yes, .no, "3. Daily equipment inspection logs;", [], (.fact "3. Daily equipment inspection logs;"), .nonoperative, 256656⟩
]
def art14426p6 : Array Rule := #[
  -- 4. Staff training plans; and 5. Maintenance repair logs.
  ⟨.statement, "", .yes, .no, "4. Staff training plans; and 5. Maintenance repair logs.", [], (.fact "4. Staff training plans; and 5. Maintenance repair logs."), .nonoperative, 256657⟩,
  -- Reduction Brakes. Brakes designed to slow the motion of the amusement device.
  ⟨.purpose, "Reduction Brakes. Brakes", .yes, .no, "slow the motion of the amusement device", [], (.fact "slow the motion of the amusement device"), .review, 256658⟩,
  -- Redundant Restraint Devices. Independent restraints in the sense that the secondary device, for example, lap bar, containment enclosure, is able to restrain the patron in case of failure of the primary restraint.
  ⟨.statement, "", .yes, .no, "Redundant Restraint Devices. Independent restraints in the sense that the secondary device, for example, lap bar, containment enclosure, is able to restrain the patron in case of failure of the primary restraint.", [], (.fact "Redundant Restraint Devices. Independent restraints in the sense that the secondary device, for example, lap bar, containment enclosure, is able to restrain the patron in case of failure of the primary restraint."), .nonoperative, 256659⟩,
  -- Renter. An individual who executes a contract with the owner of an inflatable device for the temporary use of the device.
  ⟨.definition, "Renter", .yes, .no, "An individual who executes a contract with the owner of an inflatable device for the temporary use of the device", [], (.fact "An individual who executes a contract with the owner of an inflatable device for the temporary use of the device"), .review, 256660⟩,
  -- Repair. To restore an amusement device component with like components or materials that meet or exceed current design specifications for the amusement device.
  ⟨.statement, "", .yes, .no, "Repair. To restore an amusement device component with like components or materials that meet or exceed current design specifications for the amusement device.", [], (.fact "Repair. To restore an amusement device component with like components or materials that meet or exceed current design specifications for the amusement device."), .nonoperative, 256661⟩,
  -- Restraint. The system, device or characteristic that is intended to inhibit or restrict the movement of the patron(s).
  ⟨.definition, "Restraint", .yes, .no, "The system, device or characteristic that is intended to inhibit or restrict the movement of the patron(s)", [], (.fact "The system, device or characteristic that is intended to inhibit or restrict the movement of the patron(s)"), .review, 256662⟩,
  -- Retarding Brakes. A device that prevents the ride from exceeding a determined speed by means of friction or induction magnets.
  ⟨.definition, "Retarding Brakes. A device", (.fact "that prevents the ride from exceeding a determined speed by"), .no, "of friction or induction magnets", [], (.fact "of friction or induction magnets"), .review, 256663⟩,
  -- Ride. See Amusement Device. Ride Operator.
  ⟨.statement, "", .yes, .no, "Ride. See Amusement Device. Ride Operator.", [], (.fact "Ride. See Amusement Device. Ride Operator."), .nonoperative, 256664⟩,
  -- Any person 18 years of age or older, engaged in or directly controlling the operations of an amusement device, including large inflatable devices.
  ⟨.statement, "", .yes, .no, "Any person 18 years of age or older, engaged in or directly controlling the operations of an amusement device, including large inflatable devices.", [], (.fact "Any person 18 years of age or older, engaged in or directly controlling the operations of an amusement device, including large inflatable devices."), .nonoperative, 256665⟩,
  -- Rider. A person riding on or utilizing an amusement device, including inflatable devices and artificial climbing structures.
  ⟨.definition, "Rider", .yes, .no, "A person riding on or utilizing an amusement device, including inflatable devices and artificial climbing structures", [], (.fact "A person riding on or utilizing an amusement device, including inflatable devices and artificial climbing structures"), .review, 256666⟩,
  -- Safety Bulletin. A supplemental notification delivered by the manufacturer to an owner that contains new information or new recommendations for inspections, testing, repair, operation or training.
  ⟨.definition, "Safety Bulletin", .yes, .no, "A supplemental notification delivered by the manufacturer to an owner that contains new information or new recommendations for inspections, testing, repair, operation or training", [], (.fact "A supplemental notification delivered by the manufacturer to an owner that contains new information or new recommendations for inspections, testing, repair, operation or training"), .review, 256667⟩,
  -- This term includes, but is not limited to, Safety Alerts, Service Bulletins, and Notifications as indicated in ASTM F-853.
  ⟨.inclusion, "This term", .yes, .no, "but is not limited to, Safety Alerts, Service Bulletins, and Notifications as indicated in ASTM F-853", [], (.fact "but is not limited to, Safety Alerts, Service Bulletins, and Notifications as indicated in ASTM F-853"), .review, 256668⟩,
  -- SCCA. Sports Car Club of America. Serious Injury/Illness.
  ⟨.statement, "", .yes, .no, "SCCA. Sports Car Club of America. Serious Injury/Illness.", [], (.fact "SCCA. Sports Car Club of America. Serious Injury/Illness."), .nonoperative, 256669⟩,
  -- A personal injury/illness that results in death, dismemberment, significant disfigurement, permanent loss of the use of a body organ, member, function, or system, a compound fracture, or other significant injury/illness that requires immediate admission and overnight hospitalization and observation by a licensed physician.
  ⟨.statement, "", .yes, .no, "A personal injury/illness that results in death, dismemberment, significant disfigurement, permanent loss of the use of a body organ, member, function, or system, a compound fracture, or other significant injury/illness that requires immediate admission and overnight hospitalization and observation by a licensed physician.", [], (.fact "A personal injury/illness that results in death, dismemberment, significant disfigurement, permanent loss of the use of a body organ, member, function, or system, a compound fracture, or other significant injury/illness that requires immediate admission and overnight hospitalization and observation by a licensed physician."), .nonoperative, 256670⟩,
  -- Site Plan. A document which includes a graphic representation of sufficient clarity to identify individual Challenge Course Elements, the corresponding element number beginning at 01 for the first element and continuing sequentially until all elements are numbered and the approximate location in a specified course or facility.
  ⟨.definition, "Site Plan", .yes, .no, "A document which includes a graphic representation of sufficient clarity to identify individual Challenge Course Elements, the corresponding element number beginning at 01 for the first element and continuing sequentially until all elements are numbered and the approximate location in a specified course or facility", [], (.fact "A document which includes a graphic representation of sufficient clarity to identify individual Challenge Course Elements, the corresponding element number beginning at 01 for the first element and continuing sequentially until all elements are numbered and the approximate location in a specified course or facility"), .review, 256671⟩,
  -- Small Inflatable. An inflatable that has a surface that is designed to enable patrons to stand, sit or climb at a height of less than 12 feet.
  ⟨.definition, "Small Inflatable", .yes, .no, "An inflatable that has a surface that is designed to enable patrons to stand, sit or climb at a height of less than 12 feet", [⟨"less than 12 feet",.lt,12,1,"feet"⟩], (.fact "An inflatable that has a surface that is designed to enable patrons to stand, sit or climb at a height of less than 12 feet"), .review, 256672⟩,
  -- Staff Training Plan. A written document that records the professional and internal training history and training requirements for Climbing Wall Facility personnel or Challenge Course personnel.
  ⟨.definition, "Staff Training Plan", .yes, .no, "A written document that records the professional and internal training history and training requirements for Climbing Wall Facility personnel or Challenge Course personnel", [], (.fact "A written document that records the professional and internal training history and training requirements for Climbing Wall Facility personnel or Challenge Course personnel"), .review, 256673⟩,
  -- The training requirements must be completed prior to Climbing Wall Facility personnel or Challenge Course personnel being allowed to operate an Artificial Climbing Structure or Challenge Course.
  ⟨.duty, "The training requirements", .yes, .no, "be completed prior to Climbing Wall Facility personnel or Challenge Course personnel being allowed to operate an Artificial Climbing Structure or Challenge Course", [], (.fact "be completed prior to Climbing Wall Facility personnel or Challenge Course personnel being allowed to operate an Artificial Climbing Structure or Challenge Course"), .review, 256674⟩,
  -- The Staff Training Plan shall be created by the Challenge Course Manager or the Climbing Wall Facility Manager in conjunction with the Qualified Challenge Course Professional or Qualified Manufacturer's Representative and shall at a minimum adhere to training standards set forth within ACCT Challenge Course Standards, 8th Edition for challenge course personnel or CWA Industry Practices A Sourcebook for the Operation of rd Manufactured Climbing Walls, 3 Edition, 2007, for climbing wall staff or equivalent standards as approved by the Commissioner.
  ⟨.duty, "The Staff Training Plan", .yes, .no, "be created by the Challenge Course Manager or the Climbing Wall Facility Manager in conjunction with the Qualified Challenge Course Professional or Qualified Manufacturer's Representative and shall at a minimum adhere to training standards set forth within ACCT Challenge Course Standards, 8th Edition for challenge course personnel or CWA Industry Practices A Sourcebook for the Operation of rd Manufactured Climbing Walls, 3 Edition, 2007, for climbing wall staff or equivalent standards as approved by the Commissioner", [], (.both (.fact "be created by the Challenge Course Manager or the Climbing Wall Facility Manager in conjunction with the Qualified Challenge Course Professional or Qualified Manufacturer's Representative") (.fact "at a minimum adhere to training standards set forth within ACCT Challenge Course Standards, 8th Edition for challenge course personnel or CWA Industry Practices A Sourcebook for the Operation of rd Manufactured Climbing Walls, 3 Edition, 2007, for climbing wall staff or equivalent standards as approved by the Commissioner")), .review, 256675⟩,
  -- Standard Operating Procedure. A document approved by the Qualified Challenge Course Professional that establishes general minimum acceptable standards of operation for the Challenge Course in accordance with ACCT or equivalent standards as approved by the Commissioner.
  ⟨.definition, "Standard Operating Procedure", .yes, .no, "A document approved by the Qualified Challenge Course Professional that establishes general minimum acceptable standards of operation for the Challenge Course in accordance with ACCT or equivalent standards as approved by the Commissioner", [], (.fact "A document approved by the Qualified Challenge Course Professional that establishes general minimum acceptable standards of operation for the Challenge Course in accordance with ACCT or equivalent standards as approved by the Commissioner"), .review, 256676⟩,
  -- Standard Operating Procedures are not designed to address issues that are specific to individual Challenge Course programs.
  ⟨.purpose, "Standard Operating Procedures are not", .yes, .no, "address issues that are specific to individual Challenge Course programs", [], (.fact "address issues that are specific to individual Challenge Course programs"), .review, 256677⟩,
  -- State Inspector. An inspector of the Department of Public Safety assigned by the Commissioner, who has been trained by the Department in the inspection of amusement devices to ensure compliance with ASTM standards and 520 CMR 5.00.
  ⟨.definition, "State Inspector", .yes, .no, "An inspector of the Department of Public Safety assigned by the Commissioner, who has been trained by the Department in the inspection of amusement devices to ensure compliance with ASTM standards and 520 CMR 5.00", [], (.fact "An inspector of the Department of Public Safety assigned by the Commissioner, who has been trained by the Department in the inspection of amusement devices to ensure compliance with ASTM standards and 520 CMR 5.00"), .review, 256678⟩,
  -- Trailer Mounted Kiddie Ride. An amusement device designed primarily for use by children up to 12 years of age which is mounted on a trailer and is designated as a kiddie ride by the manufacturer.
  ⟨.definition, "Trailer Mounted Kiddie Ride", .yes, .no, "An amusement device designed primarily for use by children up to 12 years of age which is mounted on a trailer and is designated as a kiddie ride by the manufacturer", [], (.fact "An amusement device designed primarily for use by children up to 12 years of age which is mounted on a trailer and is designated as a kiddie ride by the manufacturer"), .review, 256679⟩,
  -- Traveler. A binder or electronic file in a universally accepted format that travels with the amusement device and which shall contain the records and state or certified inspection reports performed on the ride for the past 30 days.
  ⟨.duty, "Traveler. A binder or electronic file in a universally accepted format", (.fact "that travels with the amusement device and which"), .no, "contain the records and state or certified inspection reports performed on the ride for the past 30 days", [], (.fact "contain the records and state or certified inspection reports performed on the ride for the past 30 days"), .review, 256680⟩
]
def art14426p7 : Array Rule := #[
  -- Trim Brakes. See Retarding Brakes.
  ⟨.statement, "", .yes, .no, "Trim Brakes. See Retarding Brakes.", [], (.fact "Trim Brakes. See Retarding Brakes."), .nonoperative, 256681⟩,
  -- UIAA. International Climbing and Mountaineering Federation (Union Internationale des Association d'Alpinisme).
  ⟨.statement, "", .yes, .no, "UIAA. International Climbing and Mountaineering Federation (Union Internationale des Association d'Alpinisme).", [], (.fact "UIAA. International Climbing and Mountaineering Federation (Union Internationale des Association d'Alpinisme)."), .nonoperative, 256682⟩,
  -- USID Number. A unique identifying number assigned to each ride at the time the first permit is issued.
  ⟨.definition, "USID Number", .yes, .no, "A unique identifying number assigned to each ride at the time the first permit is issued", [], (.fact "A unique identifying number assigned to each ride at the time the first permit is issued"), .review, 256683⟩,
  -- WKA. World Karting Association. (3) Standards Adopted.
  ⟨.statement, "", .yes, .no, "WKA. World Karting Association. (3) Standards Adopted.", [], (.fact "WKA. World Karting Association. (3) Standards Adopted."), .nonoperative, 256684⟩,
  -- The standards listed below are adopted and incorporated as part of 520 CMR 5.00.
  ⟨.statement, "", .yes, .no, "The standards listed below are adopted and incorporated as part of 520 CMR 5.00.", [], (.fact "The standards listed below are adopted and incorporated as part of 520 CMR 5.00."), .nonoperative, 256685⟩,
  -- Devices constructed in accordance with the ASTM standards or other recognized engineering standards in effect at the time of the device's manufacture shall be considered constructed in accordance with the following standards.
  ⟨.construction, "Devices constructed in accordance with the ASTM standards or other recognized engineering standards in effect at the time of the device's manufacture", .yes, .no, "be considered constructed in accordance with the following standards", [], (.fact "be considered constructed in accordance with the following standards"), .review, 256686⟩,
  -- In the event that any provision in any of the following standards, other than ASTM, conflicts with a provision of 520 CMR 5.00, 520 CMR 5.00 shall govern.
  ⟨.duty, "conflicts with a provision of 520 CMR 5.00, 520 CMR 5.00", (.fact "In the event that any provision in any of the following standards"), (.fact "other than ASTM"), "govern", [], (.fact "govern"), .review, 256687⟩,
  -- 29 CFR OSHA Part 1910 OCCUPATIONAL SAFETY AND HEALTH STANDARDS Subpart O -- Machinery and Machine Guarding ACCT Challenge Course Standards 8th Edition ANSI B11.19 2010 Performance Criteria for Safeguarding ASTM F770 - 11 Standard Practice for Ownership and Operation of Amusement Rides and Devices ASTM F846-92 Standard Guide for Testing Performance of Amusement Rides and Devices (2009) ASTM F853 - 05 Standard Practice for Maintenance Procedures for Amusement Rides and Devices ASTM F1159-11 Practice for Design and Manufacture of Patron Directed, Artificial Climbing Walls, Dry Slide, Coin Operated and Purposeful Water Immersion Amusement Rides and Devices and Air-supported Structures ASTM F1193 - 06 Practice for Quality, Manufacture, and Construction of Amusement Rides and Devices ASTM 1772 - 12 Standard Specifications for Harnesses for Rescue, Safety, and Sport Activities ASTM F2374 - 10 Standard Practice for Design, Manufacture, Operation, and Maintenance of Inflatable Amusement Devices ASTM F2974-13 Standard Guide for Inspection of Amusement Rides and Devices AWS D1.1/D1.1M 2010 STRUCTURAL WELDING CODE - STEEL AWS D1.2/D1.2M 2008 STRUCTURAL WELDING CODE - ALUMINUM AWS D1.3 2008 STRUCTURAL WELDING CODE - SHEET STEEL CWA IndustryPractices.
  ⟨.statement, "", .yes, .no, "29 CFR OSHA Part 1910 OCCUPATIONAL SAFETY AND HEALTH STANDARDS Subpart O -- Machinery and Machine Guarding ACCT Challenge Course Standards 8th Edition ANSI B11.19 2010 Performance Criteria for Safeguarding ASTM F770 - 11 Standard Practice for Ownership and Operation of Amusement Rides and Devices ASTM F846-92 Standard Guide for Testing Performance of Amusement Rides and Devices (2009) ASTM F853 - 05 Standard Practice for Maintenance Procedures for Amusement Rides and Devices ASTM F1159-11 Practice for Design and Manufacture of Patron Directed, Artificial Climbing Walls, Dry Slide, Coin Operated and Purposeful Water Immersion Amusement Rides and Devices and Air-supported Structures ASTM F1193 - 06 Practice for Quality, Manufacture, and Construction of Amusement Rides and Devices ASTM 1772 - 12 Standard Specifications for Harnesses for Rescue, Safety, and Sport Activities ASTM F2374 - 10 Standard Practice for Design, Manufacture, Operation, and Maintenance of Inflatable Amusement Devices ASTM F2974-13 Standard Guide for Inspection of Amusement Rides and Devices AWS D1.1/D1.1M 2010 STRUCTURAL WELDING CODE - STEEL AWS D1.2/D1.2M 2008 STRUCTURAL WELDING CODE - ALUMINUM AWS D1.3 2008 STRUCTURAL WELDING CODE - SHEET STEEL CWA IndustryPractices.", [], (.fact "29 CFR OSHA Part 1910 OCCUPATIONAL SAFETY AND HEALTH STANDARDS Subpart O -- Machinery and Machine Guarding ACCT Challenge Course Standards 8th Edition ANSI B11.19 2010 Performance Criteria for Safeguarding ASTM F770 - 11 Standard Practice for Ownership and Operation of Amusement Rides and Devices ASTM F846-92 Standard Guide for Testing Performance of Amusement Rides and Devices (2009) ASTM F853 - 05 Standard Practice for Maintenance Procedures for Amusement Rides and Devices ASTM F1159-11 Practice for Design and Manufacture of Patron Directed, Artificial Climbing Walls, Dry Slide, Coin Operated and Purposeful Water Immersion Amusement Rides and Devices and Air-supported Structures ASTM F1193 - 06 Practice for Quality, Manufacture, and Construction of Amusement Rides and Devices ASTM 1772 - 12 Standard Specifications for Harnesses for Rescue, Safety, and Sport Activities ASTM F2374 - 10 Standard Practice for Design, Manufacture, Operation, and Maintenance of Inflatable Amusement Devices ASTM F2974-13 Standard Guide for Inspection of Amusement Rides and Devices AWS D1.1/D1.1M 2010 STRUCTURAL WELDING CODE - STEEL AWS D1.2/D1.2M 2008 STRUCTURAL WELDING CODE - ALUMINUM AWS D1.3 2008 STRUCTURAL WELDING CODE - SHEET STEEL CWA IndustryPractices."), .nonoperative, 256688⟩,
  -- A Sourcebook for the Operation of Manufactured Climbing Walls, 3rd Edition
  ⟨.statement, "", .yes, .no, "A Sourcebook for the Operation of Manufactured Climbing Walls, 3rd Edition", [], (.fact "A Sourcebook for the Operation of Manufactured Climbing Walls, 3rd Edition"), .nonoperative, 256689⟩,
  -- (2007) CWA Climbing Wall Association Standard.
  ⟨.statement, "", .yes, .no, "(2007) CWA Climbing Wall Association Standard.", [], (.fact "(2007) CWA Climbing Wall Association Standard."), .nonoperative, 256690⟩,
  -- General Specification for the Design and Engineering of st Artificial Climbing Structures, 1 Edition (January 2009) CWA Climbing Wall Association Standard.
  ⟨.statement, "", .yes, .no, "General Specification for the Design and Engineering of st Artificial Climbing Structures, 1 Edition (January 2009) CWA Climbing Wall Association Standard.", [], (.fact "General Specification for the Design and Engineering of st Artificial Climbing Structures, 1 Edition (January 2009) CWA Climbing Wall Association Standard."), .nonoperative, 256691⟩,
  -- Specification for the Structural Inspection of Artificial st Climbing Structures, 1 Edition (March 2009) EN 12277 - 07 Mountaineering Equipment - Harnesses - Safety Requirements and Test Methods EN 12572 - 07 Artificial Climbing Structures - Safety Requirements and Test Methods for Bouldering Walls EN 12492 - 12 Mountaineering Equipment - Helmets for Mountaineers - Safety Requirements and Test Methods These standards are on file with the Secretary of State and are incorporated by reference in the 520 CMR 5.00.
  ⟨.repeal, "Specification for the Structural Inspection of Artificial st Climbing Structures, 1 Edition (March 2009) EN 12277 - 07 Mountaineering Equipment - Harnesses - Safety Requirements and Test Methods EN 12572 - 07 Artificial Climbing Structures - Safety Requirements and Test Methods for Bouldering Walls EN 12492 - 12 Mountaineering Equipment - Helmets for Mountaineers - Safety Requirements and Test Methods These standards are on file with the Secretary of State and", .yes, .no, "in the 520 CMR 5.00", [], (.fact "in the 520 CMR 5.00"), .review, 256692⟩,
  -- The following standards are adopted in 520 CMR 5.00 and are available from the National Fire Protection Association: NFPA 10 2013 Portable Fire Extinguishers NFPA 70 2014 National Electrical Code UIAA 105-04 International Climbing and Mountaineering Federation Standards for Harnesses UIAA 106-04 International Climbing and Mountaineering Federation Standards for Helmets
  ⟨.statement, "", .yes, .no, "The following standards are adopted in 520 CMR 5.00 and are available from the National Fire Protection Association: NFPA 10 2013 Portable Fire Extinguishers NFPA 70 2014 National Electrical Code UIAA 105-04 International Climbing and Mountaineering Federation Standards for Harnesses UIAA 106-04 International Climbing and Mountaineering Federation Standards for Helmets", [], (.fact "The following standards are adopted in 520 CMR 5.00 and are available from the National Fire Protection Association: NFPA 10 2013 Portable Fire Extinguishers NFPA 70 2014 National Electrical Code UIAA 105-04 International Climbing and Mountaineering Federation Standards for Harnesses UIAA 106-04 International Climbing and Mountaineering Federation Standards for Helmets"), .nonoperative, 256693⟩
]
def art14426 : Article := ⟨14426,"520 CMR 5.01",(((art14426p0 ++ art14426p1) ++ (art14426p2 ++ art14426p3)) ++ ((art14426p4 ++ art14426p5) ++ (art14426p6 ++ art14426p7)))⟩

-- 520 CMR 5.02 https://www.mass.gov/regulations/520-CMR-500-amusement-devices
def art14427p0 : Array Rule := #[
  -- (1) Scope. 520 CMR 5.02 establishes general administrative provisions including license and permit issuance, fees, inspections, and variances for all amusement devices other than inflatables, Challenge Courses and Artificial Climbing Structures.
  ⟨.purpose, "Scope. 520 CMR 5.02", .yes, (.fact "other than inflatables, Challenge Courses and Artificial Climbing Structures"), "general administrative provisions including license and permit issuance, fees, inspections, and variances for all amusement devices", [], (.fact "general administrative provisions including license and permit issuance, fees, inspections, and variances for all amusement devices"), .review, 256694⟩,
  -- (2) Amusement Advisory Board. There shall be a voluntary board appointed by the Commissioner, which shall hold at least one meeting annually and at such other times as it may determine, to review issues relative to 520 CMR 5.00 and safety of amusement devices.
  ⟨.construction, "Amusement Advisory Board. There", .yes, .no, "be a voluntary board appointed by the Commissioner, which shall hold at least one meeting annually and at such other times as it may determine, to review issues relative to 520 CMR 5.00 and safety of amusement devices", [], (.fact "be a voluntary board appointed by the Commissioner, which shall hold at least one meeting annually and at such other times as it may determine, to review issues relative to 520 CMR 5.00 and safety of amusement devices"), .review, 256695⟩,
  -- The Board shall submit recommendations regarding changes to 520 CMR 5.00 as it deems necessary and appropriate.
  ⟨.duty, "The Board", .yes, .no, "submit recommendations regarding changes to 520 CMR 5.00 as it deems necessary and appropriate", [], (.fact "submit recommendations regarding changes to 520 CMR 5.00 as it deems necessary and appropriate"), .review, 256696⟩,
  -- Such recommendations may be adopted at the discretion of the Commissioner.
  ⟨.permission, "Such recommendations", .yes, .no, "be adopted at the discretion of the Commissioner", [], (.fact "be adopted at the discretion of the Commissioner"), .review, 256697⟩,
  -- The Board shall consist of 16 members, one of whom shall be the Commissioner of Public Safety or his or her designee, two of whom shall be owners of traveling amusement devices, two of whom shall represent owners of permanent amusement devices, one of whom shall represent the kart industry, one of whom shall be a member of the New England Association of Amusement Parks and Attractions, one of whom shall be a member of the Amusement Industry Manufacturers and Suppliers International, one of whom shall be a member of the American Society for Testing and Materials, one of whom shall be a district engineering inspector, one of whom shall be a state building inspector, one of whom shall be a local building inspector, one of whom shall be a member on the Board of Fire Prevention Regulations specializing in electrical components and connectors, one of whom shall be a third party inspector, one of whom shall represent the Challenge Course industry, and one of whom shall represent the Climbing Wall industry.
  ⟨.construction, "The Board", .yes, .no, "consist of 16 members, one of whom shall be the Commissioner of Public Safety or his or her designee, two of whom shall be owners of traveling amusement devices, two of whom shall represent owners of permanent amusement devices, one of whom shall represent the kart industry, one of whom shall be a member of the New England Association of Amusement Parks and Attractions, one of whom shall be a member of the Amusement Industry Manufacturers and Suppliers International, one of whom shall be a member of the American Society for Testing and Materials, one of whom shall be a district engineering inspector, one of whom shall be a state building inspector, one of whom shall be a local building inspector, one of whom shall be a member on the Board of Fire Prevention Regulations specializing in electrical components and connectors, one of whom shall be a third party inspector, one of whom shall represent the Challenge Course industry, and one of whom shall represent the Climbing Wall industry", [], (.fact "consist of 16 members, one of whom shall be the Commissioner of Public Safety or his or her designee, two of whom shall be owners of traveling amusement devices, two of whom shall represent owners of permanent amusement devices, one of whom shall represent the kart industry, one of whom shall be a member of the New England Association of Amusement Parks and Attractions, one of whom shall be a member of the Amusement Industry Manufacturers and Suppliers International, one of whom shall be a member of the American Society for Testing and Materials, one of whom shall be a district engineering inspector, one of whom shall be a state building inspector, one of whom shall be a local building inspector, one of whom shall be a member on the Board of Fire Prevention Regulations specializing in electrical components and connectors, one of whom shall be a third party inspector, one of whom shall represent the Challenge Course industry, and one of whom shall represent the Climbing Wall industry"), .review, 256698⟩,
  -- Board members shall serve for a term of four years and may be removed at the discretion of the Commissioner.
  ⟨.duty, "Board members", .yes, .no, "serve for a term of four years and may be removed at the discretion of the Commissioner", [], (.fact "serve for a term of four years and may be removed at the discretion of the Commissioner"), .review, 256699⟩,
  -- The Commissioner of Public Safety or his or her designee shall serve as the Chairman.
  ⟨.duty, "The Commissioner of Public Safety or his or her designee", .yes, .no, "serve as the Chairman", [], (.fact "serve as the Chairman"), .draft, 256700⟩,
  -- (3) Signage. Signage shall be posted in accordance with the Amusement Device Manual.
  ⟨.duty, "Signage. Signage", .yes, .no, "be posted in accordance with the Amusement Device Manual", [], (.fact "be posted in accordance with the Amusement Device Manual"), .review, 256701⟩,
  -- The owner shall comply with the established minimum and/or maximum height requirements of the manufacturer.
  ⟨.duty, "The owner", .yes, .no, "comply with the established minimum and/or maximum height requirements of the manufacturer", [], (.fact "comply with the established minimum and/or maximum height requirements of the manufacturer"), .review, 256702⟩,
  -- In pre-existing rides whereby the manufacturer no longer exists, and minimum height requirements were not provided, the owner shall establish the minimum height requirements based on nationally recognized standards or from design criteria stamped by a professional engineer which shall reference height restrictions from nationally recognized publications.
  ⟨.duty, "In pre-existing rides whereby the manufacturer no longer exists, and minimum height requirements were not provided, the owner", .yes, .no, "establish the minimum height requirements based on nationally recognized standards or from design criteria stamped by a professional engineer which shall reference height restrictions from nationally recognized publications", [], (.fact "establish the minimum height requirements based on nationally recognized standards or from design criteria stamped by a professional engineer which shall reference height restrictions from nationally recognized publications"), .review, 256703⟩,
  -- Such height restrictions shall be provided to the Department by the owner or manufacturer prior to issuance of the license.
  ⟨.duty, "Such height restrictions", .yes, .no, "be provided to the Department by the owner or manufacturer prior to issuance of the license", [], (.fact "be provided to the Department by the owner or manufacturer prior to issuance of the license"), .review, 256704⟩,
  -- (4) New Amusement Devices. Owners applying for a license that includes a request for a permit for a new amusement device coming into the Commonwealth for the first time shall also be required to submit the following information with the application:
  ⟨.duty, "New Amusement Devices. Owners applying for a license", (.fact "that includes a request for a permit for a new amusement device coming into the Commonwealth for the first time"), .no, "also be required to submit the following information with the application", [], (.fact "also be required to submit the following information with the application"), .review, 256705⟩,
  -- (a) The plans for the new amusement device;
  ⟨.statement, "", .yes, .no, "(a) The plans for the new amusement device;", [], (.fact "(a) The plans for the new amusement device;"), .nonoperative, 256706⟩,
  -- and (b) A copy of the manufacturer’s maintenance and operating manuals for the new amusement device.
  ⟨.statement, "", .yes, .no, "and (b) A copy of the manufacturer’s maintenance and operating manuals for the new amusement device.", [], (.fact "and (b) A copy of the manufacturer’s maintenance and operating manuals for the new amusement device."), .nonoperative, 256707⟩,
  -- (5) Issuance of Annual License and Ride Permits;
  ⟨.statement, "", .yes, .no, "(5) Issuance of Annual License and Ride Permits;", [], (.fact "(5) Issuance of Annual License and Ride Permits;"), .nonoperative, 256708⟩,
  -- Denials; Appeals. (a) No person shall manufacture or sell for use in the Commonwealth, operate, arrange for, or cause to be used, any ride that is not in compliance with 520 CMR 5.00.
  ⟨.duty, "Denials; Appeals. (a) No person", .yes, .no, "manufacture or sell for use in the Commonwealth, operate, arrange for, or cause to be used, any ride that is not in compliance with 520 CMR 5.00", [], (.fact "manufacture or sell for use in the Commonwealth, operate, arrange for, or cause to be used, any ride that is not in compliance with 520 CMR 5.00"), .review, 256709⟩,
  -- (b) Prior to any amusement owner being licensed to operate in the Commonwealth, the owner shall provide the following documents to the Department: 1.
  ⟨.duty, "Prior to any amusement owner being licensed to operate in the Commonwealth, the owner", .yes, .no, "provide the following documents to the Department: 1", [], (.fact "provide the following documents to the Department: 1"), .review, 256710⟩,
  -- Completed application as provided by the Department;
  ⟨.statement, "", .yes, .no, "Completed application as provided by the Department;", [], (.fact "Completed application as provided by the Department;"), .nonoperative, 256711⟩,
  -- 2. Required Fees in accordance with the fee schedule set forth in 801 CMR 4.02: Fees for Licenses, Permits, and Services to Be Charged by State Agencies;
  ⟨.statement, "", .yes, .no, "2. Required Fees in accordance with the fee schedule set forth in 801 CMR 4.02: Fees for Licenses, Permits, and Services to Be Charged by State Agencies;", [], (.fact "2. Required Fees in accordance with the fee schedule set forth in 801 CMR 4.02: Fees for Licenses, Permits, and Services to Be Charged by State Agencies;"), .nonoperative, 256712⟩,
  -- 3. Certified Inspector Report; 4. Itinerary (except for trailer mounted kiddie rides and permanent amusement parks);
  ⟨.statement, "", .yes, .no, "3. Certified Inspector Report; 4. Itinerary (except for trailer mounted kiddie rides and permanent amusement parks);", [], (.fact "3. Certified Inspector Report; 4. Itinerary (except for trailer mounted kiddie rides and permanent amusement parks);"), .nonoperative, 256713⟩,
  -- 5. Certificate of insurance demonstrating compliance with M.G.L. c. 140, § 205A, and 520 CMR 5.00;
  ⟨.statement, "", .yes, .no, "5. Certificate of insurance demonstrating compliance with M.G.L. c. 140, § 205A, and 520 CMR 5.00;", [], (.fact "5. Certificate of insurance demonstrating compliance with M.G.L. c. 140, § 205A, and 520 CMR 5.00;"), .nonoperative, 256714⟩,
  -- 6. A list of all Certified Maintenance Mechanics and a Certificate issued by the Department pursuant to 520 CMR 5.02(14);
  ⟨.statement, "", .yes, .no, "6. A list of all Certified Maintenance Mechanics and a Certificate issued by the Department pursuant to 520 CMR 5.02(14);", [], (.fact "6. A list of all Certified Maintenance Mechanics and a Certificate issued by the Department pursuant to 520 CMR 5.02(14);"), .nonoperative, 256715⟩,
  -- 7. A list of the operators trained in conformance with the manufacturer's specifications and attested to annually by the owner.
  ⟨.statement, "", .yes, .no, "7. A list of the operators trained in conformance with the manufacturer's specifications and attested to annually by the owner.", [], (.fact "7. A list of the operators trained in conformance with the manufacturer's specifications and attested to annually by the owner."), .nonoperative, 256716⟩,
  -- Such list shall include the names of the certified operators who are 18 years of age or older and the devices for which they have been trained and certified to operate.
  ⟨.inclusion, "Such list", .yes, .no, "the names of the certified operators who are 18 years of age or older and the devices for which they have been trained and certified to operate", [], (.fact "the names of the certified operators who are 18 years of age or older and the devices for which they have been trained and certified to operate"), .review, 256717⟩
]
def art14427p1 : Array Rule := #[
  -- 8. A list of staff operating belay systems for portable, fabricated non-inflatable rock walls with a height in excess of 12 feet measured from the landing surface to the highest anchor, who have been provided training as specified by the climbing wall manufacturer and\or belay system manufacturer.
  ⟨.statement, "", .yes, .no, "8. A list of staff operating belay systems for portable, fabricated non-inflatable rock walls with a height in excess of 12 feet measured from the landing surface to the highest anchor, who have been provided training as specified by the climbing wall manufacturer and\\or belay system manufacturer.", [⟨"in excess of 12 feet",.gt,12,1,"feet"⟩], (.fact "8. A list of staff operating belay systems for portable, fabricated non-inflatable rock walls with a height in excess of 12 feet measured from the landing surface to the highest anchor, who have been provided training as specified by the climbing wall manufacturer and\\or belay system manufacturer."), .nonoperative, 256718⟩,
  -- The owner shall require a certification signed by the belay operator indicating the ride name and level of training.
  ⟨.duty, "The owner", .yes, .no, "require a certification signed by the belay operator indicating the ride name and level of training", [], (.fact "require a certification signed by the belay operator indicating the ride name and level of training"), .review, 256719⟩,
  -- This certification shall be kept on file by the owner for at least three years.
  ⟨.duty, "This certification", .yes, .no, "be kept on file by the owner for at least three years", [⟨"at least three years",.ge,3,1,"year"⟩], (.fact "be kept on file by the owner for at least three years"), .review, 256720⟩,
  -- 9. A manufacturer's data report for each amusement device (if not currently on file with the Department).
  ⟨.statement, "", .yes, .no, "9. A manufacturer's data report for each amusement device (if not currently on file with the Department).", [], (.fact "9. A manufacturer's data report for each amusement device (if not currently on file with the Department)."), .nonoperative, 256721⟩,
  -- 10. A completed criminal offender record information (CORI) Request Form, 11.
  ⟨.statement, "", .yes, .no, "10. A completed criminal offender record information (CORI) Request Form, 11.", [], (.fact "10. A completed criminal offender record information (CORI) Request Form, 11."), .nonoperative, 256722⟩,
  -- A criminal history inquiry procedure in accordance with 520 CMR 5.04(16).
  ⟨.statement, "", .yes, .no, "A criminal history inquiry procedure in accordance with 520 CMR 5.04(16).", [], (.fact "A criminal history inquiry procedure in accordance with 520 CMR 5.04(16)."), .nonoperative, 256723⟩,
  -- 12. For portable, fabricated non-inflatable rock walls with a height in excess of 12 feet measured from the landing surface to the highest anchor;
  ⟨.statement, "", .yes, .no, "12. For portable, fabricated non-inflatable rock walls with a height in excess of 12 feet measured from the landing surface to the highest anchor;", [⟨"in excess of 12 feet",.gt,12,1,"feet"⟩], (.fact "12. For portable, fabricated non-inflatable rock walls with a height in excess of 12 feet measured from the landing surface to the highest anchor;"), .nonoperative, 256724⟩,
  -- the owner shall affirm that: a. Anchor supports for the wall comply with manufacturer specifications, EN12572 or CWA Engineering Specifications;
  ⟨.duty, "the owner", .yes, .no, "affirm that: a. Anchor supports for the wall comply with manufacturer specifications, EN12572 or CWA Engineering Specifications", [], (.fact "affirm that: a. Anchor supports for the wall comply with manufacturer specifications, EN12572 or CWA Engineering Specifications"), .review, 256725⟩,
  -- b. Only automatic belay systems are used;
  ⟨.statement, "", .yes, .no, "b. Only automatic belay systems are used;", [], (.fact "b. Only automatic belay systems are used;"), .nonoperative, 256726⟩,
  -- c. Anchor supports for climbing wall meet the requirements of the auto belay manufacturer;
  ⟨.statement, "", .yes, .no, "c. Anchor supports for climbing wall meet the requirements of the auto belay manufacturer;", [], (.fact "c. Anchor supports for climbing wall meet the requirements of the auto belay manufacturer;"), .nonoperative, 256727⟩,
  -- d. Harnesses that conform to either the rock wall manufacturer recommendations ASTM F1772, UIAA105, or EN12277 are used by all patrons;
  ⟨.statement, "", .yes, .no, "d. Harnesses that conform to either the rock wall manufacturer recommendations ASTM F1772, UIAA105, or EN12277 are used by all patrons;", [], (.fact "d. Harnesses that conform to either the rock wall manufacturer recommendations ASTM F1772, UIAA105, or EN12277 are used by all patrons;"), .nonoperative, 256728⟩,
  -- e. Helmets that conform to either the rock wall manufacturer recommendations, EN12492 or UIAA106 or equivalent ASTM standards are used by all patrons.
  ⟨.statement, "", .yes, .no, "e. Helmets that conform to either the rock wall manufacturer recommendations, EN12492 or UIAA106 or equivalent ASTM standards are used by all patrons.", [], (.fact "e. Helmets that conform to either the rock wall manufacturer recommendations, EN12492 or UIAA106 or equivalent ASTM standards are used by all patrons."), .nonoperative, 256729⟩,
  -- 13. An operating fact sheet per ASTM F770 – 06a for each device.
  ⟨.statement, "", .yes, .no, "13. An operating fact sheet per ASTM F770 – 06a for each device.", [], (.fact "13. An operating fact sheet per ASTM F770 – 06a for each device."), .nonoperative, 256730⟩,
  -- 14. Maintenance requirements, maintenance schedules, inspection requirements, and inspection schedules each in a checklist format on a ride by ride basis per ASTM F770–06a and ASTM F 853-98 for each device.
  ⟨.statement, "", .yes, .no, "14. Maintenance requirements, maintenance schedules, inspection requirements, and inspection schedules each in a checklist format on a ride by ride basis per ASTM F770–06a and ASTM F 853-98 for each device.", [], (.fact "14. Maintenance requirements, maintenance schedules, inspection requirements, and inspection schedules each in a checklist format on a ride by ride basis per ASTM F770–06a and ASTM F 853-98 for each device."), .nonoperative, 256731⟩,
  -- (c) The owner shall apply for an annual license at least ten days prior to commencing operations each year on a form supplied by the Department.
  ⟨.construction, "The owner", .yes, .no, "apply for an annual license at least ten days prior to commencing operations each year on a form supplied by the Department", [⟨"at least ten days",.ge,10,1,"day"⟩], (.fact "apply for an annual license at least ten days prior to commencing operations each year on a form supplied by the Department"), .review, 256732⟩,
  -- An annual license shall be valid for a period of one year or until the expiration of the insurance certificate, whichever occurs sooner.
  ⟨.construction, "An annual license", .yes, .no, "be valid for a period of one year or until the expiration of the insurance certificate, whichever occurs sooner", [], (.fact "be valid for a period of one year or until the expiration of the insurance certificate, whichever occurs sooner"), .review, 256733⟩,
  -- (d) Licensure shall be conditioned upon the completion of a CORI inquiry by the Department pursuant to authorization granted by the DCJIS in accordance with M.G.L. c. 6, § 172(b) and in accordance with the Department’s guidelines for evaluating CORI reports.
  ⟨.duty, "Licensure", (.fact "upon the completion of a CORI inquiry by the Department pursuant to authorization granted by the DCJIS in accordance with M.G.L. c. 6, § 172(b) and in accordance with the Department’s guidelines for evaluating CORI reports"), .no, "be conditioned", [], (.fact "be conditioned"), .review, 256734⟩,
  -- (e) Upon approval, the Department shall issue a license to the owner to operate in the Commonwealth and permits for the amusement devices identified in the application.
  ⟨.duty, "the Department", (.fact "Upon approval"), .no, "issue a license to the owner to operate in the Commonwealth and permits for the amusement devices identified in the application", [], (.fact "issue a license to the owner to operate in the Commonwealth and permits for the amusement devices identified in the application"), .review, 256735⟩,
  -- The owner shall affix the permit to the USID plate(s) upon receipt for each approved amusement device.
  ⟨.duty, "The owner", (.fact "upon receipt for each approved amusement device"), .no, "affix the permit to the USID plate(s)", [], (.fact "affix the permit to the USID plate(s)"), .review, 256736⟩,
  -- (f) No amusement device shall be operated without a valid annual license and permit.
  ⟨.ban, "amusement device", .yes, .no, "be operated without a valid annual license and permit", [], (.fact "be operated without a valid annual license and permit"), .review, 256737⟩,
  -- (g) Denial; Appeals. 1. The Commissioner may refuse to issue a license to an applicant based on the following grounds: a.
  ⟨.permission, "Denial; Appeals. 1. The Commissioner", .yes, .no, "refuse to issue a license to an applicant based on the following grounds: a", [], (.fact "refuse to issue a license to an applicant based on the following grounds: a"), .review, 256738⟩,
  -- Submittal of an incomplete application or submittal of an application on a form not authorized by the Department;
  ⟨.statement, "", .yes, .no, "Submittal of an incomplete application or submittal of an application on a form not authorized by the Department;", [], (.fact "Submittal of an incomplete application or submittal of an application on a form not authorized by the Department;"), .nonoperative, 256739⟩,
  -- b. Failure to submit a completed CORI Request Form;
  ⟨.statement, "", .yes, .no, "b. Failure to submit a completed CORI Request Form;", [], (.fact "b. Failure to submit a completed CORI Request Form;"), .nonoperative, 256740⟩,
  -- c. Failure to submit a criminal history inquiry procedure;
  ⟨.statement, "", .yes, .no, "c. Failure to submit a criminal history inquiry procedure;", [], (.fact "c. Failure to submit a criminal history inquiry procedure;"), .nonoperative, 256741⟩
]
def art14427p2 : Array Rule := #[
  -- d. Failure to submit required fees;
  ⟨.statement, "", .yes, .no, "d. Failure to submit required fees;", [], (.fact "d. Failure to submit required fees;"), .nonoperative, 256742⟩,
  -- e. The knowing submission of false, invalid, incorrect or fraudulent information;
  ⟨.statement, "", .yes, .no, "e. The knowing submission of false, invalid, incorrect or fraudulent information;", [], (.fact "e. The knowing submission of false, invalid, incorrect or fraudulent information;"), .nonoperative, 256743⟩,
  -- f. If at the time of application, the applicant is under investigation by the Department or other law enforcement agency in connection with the operation of amusement devices;
  ⟨.statement, "", .yes, .no, "f. If at the time of application, the applicant is under investigation by the Department or other law enforcement agency in connection with the operation of amusement devices;", [], (.fact "f. If at the time of application, the applicant is under investigation by the Department or other law enforcement agency in connection with the operation of amusement devices;"), .nonoperative, 256744⟩,
  -- g. If the Commissioner finds that the applicant does not possess the integrity and general fitness to operate amusement devices in a safe manner and in the public interest consistent with 520 CMR 5.00 or M.G.L. c. 140, § 205A.
  ⟨.statement, "", .yes, .no, "g. If the Commissioner finds that the applicant does not possess the integrity and general fitness to operate amusement devices in a safe manner and in the public interest consistent with 520 CMR 5.00 or M.G.L. c. 140, § 205A.", [], (.fact "g. If the Commissioner finds that the applicant does not possess the integrity and general fitness to operate amusement devices in a safe manner and in the public interest consistent with 520 CMR 5.00 or M.G.L. c. 140, § 205A."), .nonoperative, 256745⟩,
  -- 2. If the Commissioner refuses to issue a license, he shall notify the applicant in writing, setting forth the reasons for the denial.
  ⟨.duty, "2. he", (.fact "If the Commissioner refuses to issue a license"), .no, "notify the applicant in writing, setting forth the reasons for the denial", [], (.fact "notify the applicant in writing, setting forth the reasons for the denial"), .review, 256746⟩,
  -- Within 21 days of receipt of the denial, the applicant may make written demand upon the Commissioner for a hearing before the Commissioner or his designee to determine the reasonableness of the Commissioner’s action.
  ⟨.permission, "the applicant", (.both (.fact "Within 21 days of receipt of the denial") (.fact "upon the Commissioner for a hearing before the Commissioner or his designee to determine the reasonableness of the Commissioner’s action")), .no, "make written demand", [⟨"Within 21 days",.le,21,1,"day"⟩], (.fact "make written demand"), .review, 256747⟩,
  -- The hearing shall be held promptly and in accordance with M.G.L. c. 30A and 801 CMR 1.02: Informal/Fair Hearing Rules.
  ⟨.duty, "The hearing", .yes, .no, "be held promptly and in accordance with M.G.L. c. 30A and 801 CMR 1.02: Informal/Fair Hearing Rules", [], (.fact "be held promptly and in accordance with M.G.L. c. 30A and 801 CMR 1.02: Informal/Fair Hearing Rules"), .review, 256748⟩,
  -- 3. If, after a hearing, the Commissioner denies the issuance of the license, he shall notify the applicant in writing.
  ⟨.duty, "3. after a hearing, the Commissioner denies the issuance of the license, he", (.fact "If"), .no, "notify the applicant in writing", [], (.fact "notify the applicant in writing"), .review, 256749⟩,
  -- Such notice shall be sent by certified mail and first class mail and shall contain the reasons supporting the denial.
  ⟨.duty, "Such notice", .yes, .no, "be sent by certified mail and first class mail and shall contain the reasons supporting the denial", [], (.both (.fact "be sent by certified mail and first class mail") (.fact "contain the reasons supporting the denial")), .review, 256750⟩,
  -- Within 30 days after receipt of the notice, the applicant may appeal such denial to Superior Court in accordance with M.G.L. c. 30A, § 14.
  ⟨.permission, "the applicant", (.fact "Within 30 days after receipt of the notice"), .no, "appeal such denial to Superior Court in accordance with M.G.L. c. 30A, § 14", [⟨"Within 30 days",.le,30,1,"day"⟩], (.fact "appeal such denial to Superior Court in accordance with M.G.L. c. 30A, § 14"), .review, 256751⟩,
  -- (6) Modification. When a ride with a valid permit undergoes a major modification, the owner of the ride shall take the ride out of service and re-apply to the Department for a new permit.
  ⟨.duty, "Modification. the owner of the ride", (.fact "When a ride with a valid permit undergoes a major modification"), .no, "take the ride out of service and re-apply to the Department for a new permit", [], (.fact "take the ride out of service and re-apply to the Department for a new permit"), .review, 256752⟩,
  -- (a) The application for a new permit shall include the following: 1.
  ⟨.inclusion, "The application for a new permit", .yes, .no, "the following: 1", [], (.fact "the following: 1"), .review, 256753⟩,
  -- One copy of the original license issued by the Department;
  ⟨.statement, "", .yes, .no, "One copy of the original license issued by the Department;", [], (.fact "One copy of the original license issued by the Department;"), .nonoperative, 256754⟩,
  -- 2. All supplemental safety bulletins, safety alerts, or notifications issued following the issuance of the original license;
  ⟨.statement, "", .yes, .no, "2. All supplemental safety bulletins, safety alerts, or notifications issued following the issuance of the original license;", [], (.fact "2. All supplemental safety bulletins, safety alerts, or notifications issued following the issuance of the original license;"), .nonoperative, 256755⟩,
  -- 3. One full set of drawings, designs, specifications, and other construction documents, signed and sealed by the manufacturer or a Massachusetts registered professional engineer, that demonstrate compliance with 520 CMR 5.00;
  ⟨.statement, "", .yes, .no, "3. One full set of drawings, designs, specifications, and other construction documents, signed and sealed by the manufacturer or a Massachusetts registered professional engineer, that demonstrate compliance with 520 CMR 5.00;", [], (.fact "3. One full set of drawings, designs, specifications, and other construction documents, signed and sealed by the manufacturer or a Massachusetts registered professional engineer, that demonstrate compliance with 520 CMR 5.00;"), .nonoperative, 256756⟩,
  -- and 4. An inspection report from the certified inspector.
  ⟨.statement, "", .yes, .no, "and 4. An inspection report from the certified inspector.", [], (.fact "and 4. An inspection report from the certified inspector."), .nonoperative, 256757⟩,
  -- (b) The differences between the information submitted in support of the original license and that provided with the application for a modification shall be clearly shown by the applicant.
  ⟨.duty, "The differences between the information submitted in support of the original license and", (.fact "that provided with the application for a modification"), .no, "be clearly shown by the applicant", [], (.fact "be clearly shown by the applicant"), .review, 256758⟩,
  -- (7) Fees. A fee shall be paid by the applicant for each amusement device, other than non- mechanical amusement devices, listed in the application in accordance with the fee schedule as set forth in 801 CMR 4.02: Fees for Licenses, Permits, and Services to be Charged by State Agencies.
  ⟨.duty, "Fees. A fee", .yes, (.fact "other than non- mechanical amusement devices, listed in the application in accordance with the fee schedule as set forth in 801 CMR 4.02: Fees for Licenses, Permits, and Services to be Charged by State Agencies"), "be paid by the applicant for each amusement device", [], (.fact "be paid by the applicant for each amusement device"), .review, 256759⟩,
  -- (8) Insurance. (a) Except as provided for owners of fixed carousels in 520 CMR 5.02(8)(b), the owner of an amusement device shall furnish proof that all individual amusement devices permitted by the Department are insured and shall further furnish proof of financial responsibility to satisfy claims for damages on account of any physical injury or property damage suffered by any person during the authorized operation of the amusement device by way of commercial general liability insurance in the minimum amount of $1,000,000.00 per occurrence limit with a $2,000,000.00 general aggregate limit written on an occurrence form, a bond or other substantially equivalent proof approved by the Commissioner.
  ⟨.duty, "Insurance. (a) the owner of an amusement device", .yes, (.fact "Except as provided for owners of fixed carousels in 520 CMR 5.02(8)(b)"), "furnish proof that all individual amusement devices permitted by the Department are insured and shall further furnish proof of financial responsibility to satisfy claims for damages on account of any physical injury or property damage suffered by any person during the authorized operation of the amusement device by way of commercial general liability insurance in the minimum amount of $1,000,000.00 per occurrence limit with a $2,000,000.00 general aggregate limit written on an occurrence form, a bond or other substantially equivalent proof approved by the Commissioner", [], (.both (.fact "furnish proof that all individual amusement devices permitted by the Department are insured") (.fact "further furnish proof of financial responsibility to satisfy claims for damages on account of any physical injury or property damage suffered by any person during the authorized operation of the amusement device by way of commercial general liability insurance in the minimum amount of $1,000,000.00 per occurrence limit with a $2,000,000.00 general aggregate limit written on an occurrence form, a bond or other substantially equivalent proof approved by the Commissioner")), .review, 256760⟩,
  -- (b) Owners of an amusement device which is a fixed carousel shall furnish proof of financial responsibility to satisfy claims of damages on account of any physical injury or property damage suffered by any person by way of commercial general liability insurance in the minimum amount of $1,000,000.00 per occurrence written on an occurrence from, bond or other substantially equivalent proof approved by the Commissioner.
  ⟨.duty, "Owners of an amusement device", (.fact "which is a fixed carousel"), .no, "furnish proof of financial responsibility to satisfy claims of damages on account of any physical injury or property damage suffered by any person by way of commercial general liability insurance in the minimum amount of $1,000,000.00 per occurrence written on an occurrence from, bond or other substantially equivalent proof approved by the Commissioner", [], (.fact "furnish proof of financial responsibility to satisfy claims of damages on account of any physical injury or property damage suffered by any person by way of commercial general liability insurance in the minimum amount of $1,000,000.00 per occurrence written on an occurrence from, bond or other substantially equivalent proof approved by the Commissioner"), .review, 256761⟩,
  -- (c) Certified inspectors shall also furnish proof of general liability insurance in the minimum amount of $1,000,000 per occurrence limit written on an occurrence form.
  ⟨.duty, "Certified inspectors", .yes, .no, "also furnish proof of general liability insurance in the minimum amount of $1,000,000 per occurrence limit written on an occurrence form", [], (.fact "also furnish proof of general liability insurance in the minimum amount of $1,000,000 per occurrence limit written on an occurrence form"), .draft, 256762⟩,
  -- 1. Certified inspectors shall notify the Department within 14 days of changes in general liability insurance coverage, including but not limited to cancellation of the policy for which proof was previously provided to the Department.
  ⟨.duty, "1. Certified inspectors", .yes, .no, "notify the Department within 14 days of changes in general liability insurance coverage, including but not limited to cancellation of the policy for which proof was previously provided to the Department", [⟨"within 14 days",.le,14,1,"day"⟩], (.both (.fact "notify the Department") (.quantity "elapsed | within 14 days of changes in general liability insurance coverage, including but not limited to cancellation of the policy for which proof was previously provided to the Department" ⟨"within 14 days",.le,14,1,"day"⟩)), .review, 256763⟩,
  -- 2. Certified inspectors shall provide proof of insurance to the Department upon obtaining general liability coverage that varies in any way from the proof originally provided to the Department for initial certification.
  ⟨.duty, "2. Certified inspectors", (.fact "upon obtaining general liability coverage that varies in any way from the proof originally provided to the Department for initial certification"), .no, "provide proof of insurance to the Department", [], (.fact "provide proof of insurance to the Department"), .review, 256764⟩,
  -- Reasons for providing proof of new insurance may include but shall not be limited to relocation and new employment.
  ⟨.permission, "Reasons for providing proof of new insurance", .yes, .no, "include but shall not be limited to relocation and new employment", [], (.fact "include but shall not be limited to relocation and new employment"), .review, 256765⟩
]
def art14427p3 : Array Rule := #[
  -- (9) State Identification Numbers.
  ⟨.statement, "", .yes, .no, "(9) State Identification Numbers.", [], (.fact "(9) State Identification Numbers."), .nonoperative, 256766⟩,
  -- (a) Each amusement device shall be identified using a USID number permanently affixed to the amusement device.
  ⟨.duty, "Each amusement device", .yes, .no, "be identified using a USID number permanently affixed to the amusement device", [], (.fact "be identified using a USID number permanently affixed to the amusement device"), .review, 256767⟩,
  -- Amusement devices shall not operate unless affixed with a USID number plate.
  ⟨.ban, "Amusement devices", .yes, (.fact "unless affixed with a USID number plate"), "operate", [], (.fact "operate"), .review, 256768⟩,
  -- (b) When an amusement device is approved for an annual permit, the owner shall affix an annual permit to the USID plate to identify to the public that the amusement device conforms with the requirements to be licensed for that year.
  ⟨.duty, "the owner", (.fact "When an amusement device is approved for an annual permit"), .no, "affix an annual permit to the USID plate to identify to the public that the amusement device conforms with the requirements to be licensed for that year", [], (.fact "affix an annual permit to the USID plate to identify to the public that the amusement device conforms with the requirements to be licensed for that year"), .draft, 256769⟩,
  -- (c) New amusement devices that do not have a USID number plate shall receive such plate upon application for the annual permit along with the submission of the corresponding manufacturer’s data sheet.
  ⟨.duty, "New amusement devices", (.both (.fact "upon application for the annual permit along with the submission of the corresponding manufacturer’s data sheet") (.fact "that do not have a USID number plate")), .no, "receive such plate", [], (.fact "receive such plate"), .review, 256770⟩,
  -- Such plate will be placed on the amusement device by a state inspector.
  ⟨.procedure, "Such plate", .yes, .no, "be placed on the amusement device by a state inspector", [], (.fact "be placed on the amusement device by a state inspector"), .review, 256771⟩,
  -- The owner shall facilitate the installation of the plate by the state inspector.
  ⟨.duty, "The owner", .yes, .no, "facilitate the installation of the plate by the state inspector", [], (.fact "facilitate the installation of the plate by the state inspector"), .draft, 256772⟩,
  -- (d) The owner shall notify the Department in writing immediately upon discovery that a previously issued USID number plate is missing from an amusement device.
  ⟨.duty, "The owner", (.fact "upon discovery that a previously issued USID number plate is missing from an amusement device"), .no, "notify the Department in writing immediately", [], (.fact "notify the Department in writing immediately"), .draft, 256773⟩,
  -- The Department shall issue a new USID number and number plate upon resubmission of the following: 1.
  ⟨.duty, "The Department", (.fact "upon resubmission of the following: 1"), .no, "issue a new USID number and number plate", [], (.fact "issue a new USID number and number plate"), .review, 256774⟩,
  -- A Completed Application; 2. Certified Inspector Report;
  ⟨.statement, "", .yes, .no, "A Completed Application; 2. Certified Inspector Report;", [], (.fact "A Completed Application; 2. Certified Inspector Report;"), .nonoperative, 256775⟩,
  -- 3. A Certificate of insurance demonstrating compliance with M.G.L. c. 140, § 205A and 520 CMR 5.00;
  ⟨.statement, "", .yes, .no, "3. A Certificate of insurance demonstrating compliance with M.G.L. c. 140, § 205A and 520 CMR 5.00;", [], (.fact "3. A Certificate of insurance demonstrating compliance with M.G.L. c. 140, § 205A and 520 CMR 5.00;"), .nonoperative, 256776⟩,
  -- and 4. A list of the names of the certified operators who are 18 years of age or older and the devices for which they have been trained and certified to operate;
  ⟨.statement, "", .yes, .no, "and 4. A list of the names of the certified operators who are 18 years of age or older and the devices for which they have been trained and certified to operate;", [], (.fact "and 4. A list of the names of the certified operators who are 18 years of age or older and the devices for which they have been trained and certified to operate;"), .nonoperative, 256777⟩,
  -- and 5. A manufacturer’s data report for each amusement device (if not currently on file with the Department).
  ⟨.statement, "", .yes, .no, "and 5. A manufacturer’s data report for each amusement device (if not currently on file with the Department).", [], (.fact "and 5. A manufacturer’s data report for each amusement device (if not currently on file with the Department)."), .nonoperative, 256778⟩,
  -- (10) Inspector and Police Admission to Grounds.
  ⟨.statement, "", .yes, .no, "(10) Inspector and Police Admission to Grounds.", [], (.fact "(10) Inspector and Police Admission to Grounds."), .nonoperative, 256779⟩,
  -- As a condition of the license, owners shall grant unlimited access to any law enforcement officers, fire officials or inspector(s) of the Department to the grounds and amusement devices covered by 520 CMR 5.00 in the performance of their duties.
  ⟨.duty, "As a condition of the license, owners", .yes, .no, "grant unlimited access to any law enforcement officers, fire officials or inspector(s) of the Department to the grounds and amusement devices covered by 520 CMR 5.00 in the performance of their duties", [], (.fact "grant unlimited access to any law enforcement officers, fire officials or inspector(s) of the Department to the grounds and amusement devices covered by 520 CMR 5.00 in the performance of their duties"), .review, 256780⟩,
  -- (11) Inspections (a) All amusement devices shall undergo an annual inspection that shall include but is not limited to all components specified by the manufacturer.
  ⟨.duty, "Inspections (a) All amusement devices", .yes, .no, "undergo an annual inspection that shall include but is not limited to all components specified by the manufacturer", [], (.fact "undergo an annual inspection that shall include but is not limited to all components specified by the manufacturer"), .review, 256781⟩,
  -- All manufacturer recommendations pertaining to specialized testing and inspection procedures shall be followed and comply with ASTM F2974.
  ⟨.duty, "All manufacturer recommendations pertaining to specialized testing and inspection procedures", .yes, .no, "be followed and comply with ASTM F2974", [], (.fact "be followed and comply with ASTM F2974"), .review, 256782⟩,
  -- (b) Inspection by the Certified Inspector.
  ⟨.statement, "", .yes, .no, "(b) Inspection by the Certified Inspector.", [], (.fact "(b) Inspection by the Certified Inspector."), .nonoperative, 256783⟩,
  -- 1. All amusement devices shall be inspected by a certified inspector prior to being allowed to operate in the Commonwealth.
  ⟨.duty, "1. All amusement devices", .yes, .no, "be inspected by a certified inspector prior to being allowed to operate in the Commonwealth", [], (.fact "be inspected by a certified inspector prior to being allowed to operate in the Commonwealth"), .review, 256784⟩,
  -- 2. The certified inspector shall ensure that the manufacturer’s specifications and recommendations as they pertain to parts to be disassembled, inspected, and replaced are followed.
  ⟨.duty, "2. The certified inspector", .yes, .no, "ensure that the manufacturer’s specifications and recommendations as they pertain to parts to be disassembled, inspected, and replaced are followed", [], (.fact "ensure that the manufacturer’s specifications and recommendations as they pertain to parts to be disassembled, inspected, and replaced are followed"), .review, 256785⟩,
  -- 3. The certified inspector shall review maintenance records for the ride from the previous year and ensure that all pertinent safety bulletins and manufacturer specified repairs/modifications/upkeep requirements have been implemented where necessary.
  ⟨.duty, "3. The certified inspector", (.fact "where necessary"), .no, "review maintenance records for the ride from the previous year and ensure that all pertinent safety bulletins and manufacturer specified repairs/modifications/upkeep requirements have been implemented", [], (.fact "review maintenance records for the ride from the previous year and ensure that all pertinent safety bulletins and manufacturer specified repairs/modifications/upkeep requirements have been implemented"), .review, 256786⟩,
  -- 4. The certified inspector will document, both in report form and photographs, any unusual issue that may be discovered.
  ⟨.permission, "4. The certified inspector will document, both in report form and photographs, any unusual issue", (.fact "that"), .no, "be discovered", [], (.fact "be discovered"), .review, 256787⟩,
  -- The inspector shall notify the owner and shall not certify the ride until the issues are abated.
  ⟨.duty, "The inspector", .yes, .no, "notify the owner and shall not certify the ride until the issues are abated", [], (.fact "notify the owner and shall not certify the ride until the issues are abated"), .review, 256788⟩,
  -- 5. Upon completion of the inspection, the certified inspector shall document any and all findings that require attention as per the manufacturer, as well as any areas that are of concern to the certified inspector for further observation.
  ⟨.duty, "5. the certified inspector", (.fact "Upon completion of the inspection"), .no, "document any and all findings that require attention as per the manufacturer, as well as any areas that are of concern to the certified inspector for further observation", [], (.fact "document any and all findings that require attention as per the manufacturer, as well as any areas that are of concern to the certified inspector for further observation"), .review, 256789⟩
]
def art14427p4 : Array Rule := #[
  -- 6. The certified inspector shall: a.
  ⟨.duty, "6. The certified inspector", .yes, .no, "a", [], (.fact "a"), .review, 256790⟩,
  -- Conduct an in-depth physical/visual inspection that may require disassembly of the ride and its components, and may also require the services of a person certified or trained in a specialty.
  ⟨.permission, "Conduct an in-depth physical/visual inspection", (.fact "that"), .no, "require disassembly of the ride and its components, and may also require the services of a person certified or trained in a specialty", [], (.fact "require disassembly of the ride and its components, and may also require the services of a person certified or trained in a specialty"), .review, 256791⟩,
  -- The inspection shall include: i. Moving parts;
  ⟨.inclusion, "The inspection", .yes, .no, "i. Moving parts", [], (.fact "i. Moving parts"), .review, 256792⟩,
  -- ii. Integrity of bolts, pins, clips and nuts;
  ⟨.statement, "", .yes, .no, "ii. Integrity of bolts, pins, clips and nuts;", [], (.fact "ii. Integrity of bolts, pins, clips and nuts;"), .nonoperative, 256793⟩,
  -- iii. Leveling system; iv. Proper guarding of motors, belts and drives;
  ⟨.statement, "", .yes, .no, "iii. Leveling system; iv. Proper guarding of motors, belts and drives;", [], (.fact "iii. Leveling system; iv. Proper guarding of motors, belts and drives;"), .nonoperative, 256794⟩,
  -- v. Structural integrity; vi. Brakes;
  ⟨.statement, "", .yes, .no, "v. Structural integrity; vi. Brakes;", [], (.fact "v. Structural integrity; vi. Brakes;"), .nonoperative, 256795⟩,
  -- vii. Hydraulic and pneumatic systems;
  ⟨.statement, "", .yes, .no, "vii. Hydraulic and pneumatic systems;", [], (.fact "vii. Hydraulic and pneumatic systems;"), .nonoperative, 256796⟩,
  -- viii. Vehicle integrity; ix. Electrical components;
  ⟨.statement, "", .yes, .no, "viii. Vehicle integrity; ix. Electrical components;", [], (.fact "viii. Vehicle integrity; ix. Electrical components;"), .nonoperative, 256797⟩,
  -- and x. Review of any specialty inspection report. b.
  ⟨.statement, "", .yes, .no, "and x. Review of any specialty inspection report. b.", [], (.fact "and x. Review of any specialty inspection report. b."), .nonoperative, 256798⟩,
  -- Review of the certification that the manufacturer has tested the ride in accordance with applicable ASTM standards and determined that the ride is satisfactory.
  ⟨.statement, "", .yes, .no, "Review of the certification that the manufacturer has tested the ride in accordance with applicable ASTM standards and determined that the ride is satisfactory.", [], (.fact "Review of the certification that the manufacturer has tested the ride in accordance with applicable ASTM standards and determined that the ride is satisfactory."), .nonoperative, 256799⟩,
  -- This certification shall remain with the ride. c. Review of all maintenance documentation concerning ride repairs, all modifications and standard upkeep for the previous year;
  ⟨.duty, "This certification", .yes, .no, "remain with the ride. c. Review of all maintenance documentation concerning ride repairs, all modifications and standard upkeep for the previous year", [], (.fact "remain with the ride. c. Review of all maintenance documentation concerning ride repairs, all modifications and standard upkeep for the previous year"), .review, 256800⟩,
  -- d. Review of operator training records for the previous year;
  ⟨.statement, "", .yes, .no, "d. Review of operator training records for the previous year;", [], (.fact "d. Review of operator training records for the previous year;"), .nonoperative, 256801⟩,
  -- e. Review of any specialist’s reports not already cited in the certified inspector’s report;
  ⟨.statement, "", .yes, .no, "e. Review of any specialist’s reports not already cited in the certified inspector’s report;", [], (.fact "e. Review of any specialist’s reports not already cited in the certified inspector’s report;"), .nonoperative, 256802⟩,
  -- f. Conduct operational tests of all rides, including but not limited to block checks, redundant safety systems, emergency brakes, anti-roll back systems;
  ⟨.statement, "", .yes, .no, "f. Conduct operational tests of all rides, including but not limited to block checks, redundant safety systems, emergency brakes, anti-roll back systems;", [], (.fact "f. Conduct operational tests of all rides, including but not limited to block checks, redundant safety systems, emergency brakes, anti-roll back systems;"), .nonoperative, 256803⟩,
  -- and g. Observe test cycles of all rides. h.
  ⟨.statement, "", .yes, .no, "and g. Observe test cycles of all rides. h.", [], (.fact "and g. Observe test cycles of all rides. h."), .nonoperative, 256804⟩,
  -- For portable, fabricated non-inflatable rock walls with a height in excess of 12 feet measured from the landing surface to the highest anchor;
  ⟨.statement, "", .yes, .no, "For portable, fabricated non-inflatable rock walls with a height in excess of 12 feet measured from the landing surface to the highest anchor;", [⟨"in excess of 12 feet",.gt,12,1,"feet"⟩], (.fact "For portable, fabricated non-inflatable rock walls with a height in excess of 12 feet measured from the landing surface to the highest anchor;"), .nonoperative, 256805⟩,
  -- the inspector shall confirm that: i.
  ⟨.duty, "the inspector", .yes, .no, "confirm that: i", [], (.fact "confirm that: i"), .draft, 256806⟩,
  -- Anchor supports for the wall comply with manufacturer specifications, EN12572 or CWA Engineering Specifications;
  ⟨.statement, "", .yes, .no, "Anchor supports for the wall comply with manufacturer specifications, EN12572 or CWA Engineering Specifications;", [], (.fact "Anchor supports for the wall comply with manufacturer specifications, EN12572 or CWA Engineering Specifications;"), .nonoperative, 256807⟩,
  -- ii. Only automatic belay systems are used;
  ⟨.statement, "", .yes, .no, "ii. Only automatic belay systems are used;", [], (.fact "ii. Only automatic belay systems are used;"), .nonoperative, 256808⟩,
  -- iii. Anchor supports for climbing walls meet the requirements of the auto belay manufacturer;
  ⟨.statement, "", .yes, .no, "iii. Anchor supports for climbing walls meet the requirements of the auto belay manufacturer;", [], (.fact "iii. Anchor supports for climbing walls meet the requirements of the auto belay manufacturer;"), .nonoperative, 256809⟩,
  -- iv. Harnesses provided conform to either the rock wall manufacturer recommendations ASTM F1772, UIAA105, or EN12277;
  ⟨.statement, "", .yes, .no, "iv. Harnesses provided conform to either the rock wall manufacturer recommendations ASTM F1772, UIAA105, or EN12277;", [], (.fact "iv. Harnesses provided conform to either the rock wall manufacturer recommendations ASTM F1772, UIAA105, or EN12277;"), .nonoperative, 256810⟩,
  -- v. Helmets provided conform to either the rock wall manufacturer recommendations, EN12492 or UIAA106 or equivalent ASTM standards.
  ⟨.statement, "", .yes, .no, "v. Helmets provided conform to either the rock wall manufacturer recommendations, EN12492 or UIAA106 or equivalent ASTM standards.", [], (.fact "v. Helmets provided conform to either the rock wall manufacturer recommendations, EN12492 or UIAA106 or equivalent ASTM standards."), .nonoperative, 256811⟩,
  -- 7. The certified inspector shall document any issues of concern and notify the owner of such concerns.
  ⟨.duty, "7. The certified inspector", .yes, .no, "document any issues of concern and notify the owner of such concerns", [], (.fact "document any issues of concern and notify the owner of such concerns"), .review, 256812⟩,
  -- Issues directly affecting the safety and integrity of the ride shall be immediately addressed.
  ⟨.duty, "Issues directly affecting the safety and integrity of the ride", .yes, .no, "be immediately addressed", [], (.fact "be immediately addressed"), .review, 256813⟩
]
def art14427p5 : Array Rule := #[
  -- The certified inspector shall not certify a ride until the issues have been appropriately abated.
  ⟨.ban, "The certified inspector", .yes, .no, "certify a ride until the issues have been appropriately abated", [], (.fact "certify a ride until the issues have been appropriately abated"), .draft, 256814⟩,
  -- 8. The certified inspector shall submit a report to the Department on a form provided by the Department.
  ⟨.duty, "8. The certified inspector", .yes, .no, "submit a report to the Department on a form provided by the Department", [], (.fact "submit a report to the Department on a form provided by the Department"), .review, 256815⟩,
  -- This report shall: a. Identify all major modifications performed on the ride for the past year;
  ⟨.duty, "This report", .yes, .no, "a. Identify all major modifications performed on the ride for the past year", [], (.fact "a. Identify all major modifications performed on the ride for the past year"), .review, 256816⟩,
  -- b. Confirm the review of the following records;
  ⟨.statement, "", .yes, .no, "b. Confirm the review of the following records;", [], (.fact "b. Confirm the review of the following records;"), .nonoperative, 256817⟩,
  -- c. Specialty inspection reports; d.
  ⟨.statement, "", .yes, .no, "c. Specialty inspection reports; d.", [], (.fact "c. Specialty inspection reports; d."), .nonoperative, 256818⟩,
  -- Maintenance logs from the previous year;
  ⟨.statement, "", .yes, .no, "Maintenance logs from the previous year;", [], (.fact "Maintenance logs from the previous year;"), .nonoperative, 256819⟩,
  -- e. Operator training logs from the previous year;
  ⟨.statement, "", .yes, .no, "e. Operator training logs from the previous year;", [], (.fact "e. Operator training logs from the previous year;"), .nonoperative, 256820⟩,
  -- f. Provide documentation of all non-destructive examinations performed in the past year;
  ⟨.statement, "", .yes, .no, "f. Provide documentation of all non-destructive examinations performed in the past year;", [], (.fact "f. Provide documentation of all non-destructive examinations performed in the past year;"), .nonoperative, 256821⟩,
  -- g. Identify items found to be out of compliance and what was done to bring the device into compliance;
  ⟨.statement, "", .yes, .no, "g. Identify items found to be out of compliance and what was done to bring the device into compliance;", [], (.fact "g. Identify items found to be out of compliance and what was done to bring the device into compliance;"), .nonoperative, 256822⟩,
  -- h. Include the signature of the certified inspector;
  ⟨.inclusion, "h", .yes, .no, "the signature of the certified inspector", [], (.fact "the signature of the certified inspector"), .review, 256823⟩,
  -- and i. State the name and Massachusetts Certificate of Competency License Number of the certified inspector printed legibly.
  ⟨.statement, "", .yes, .no, "and i. State the name and Massachusetts Certificate of Competency License Number of the certified inspector printed legibly.", [], (.fact "and i. State the name and Massachusetts Certificate of Competency License Number of the certified inspector printed legibly."), .nonoperative, 256824⟩,
  -- (c) Acceptance Inspection. 1. An acceptance inspection shall be performed on all newly constructed and manufactured rides which are brought in to the Commonwealth for the first time.
  ⟨.duty, "Acceptance Inspection. 1. An acceptance inspection", .yes, .no, "be performed on all newly constructed and manufactured rides which are brought in to the Commonwealth for the first time", [], (.fact "be performed on all newly constructed and manufactured rides which are brought in to the Commonwealth for the first time"), .review, 256825⟩,
  -- The acceptance inspection may be performed by either the certified inspector or the manufacturer’s representative.
  ⟨.permission, "The acceptance inspection", .yes, .no, "be performed by either the certified inspector or the manufacturer’s representative", [], (.fact "be performed by either the certified inspector or the manufacturer’s representative"), .review, 256826⟩,
  -- The acceptance inspection shall include the following: a.
  ⟨.inclusion, "The acceptance inspection", .yes, .no, "the following: a", [], (.fact "the following: a"), .review, 256827⟩,
  -- A review of the operator training records and owner certification;
  ⟨.statement, "", .yes, .no, "A review of the operator training records and owner certification;", [], (.fact "A review of the operator training records and owner certification;"), .nonoperative, 256828⟩,
  -- b. A review of the certification that the manufacturer has tested the ride in accordance with applicable ASTM standards and determined that the ride is satisfactory.
  ⟨.statement, "", .yes, .no, "b. A review of the certification that the manufacturer has tested the ride in accordance with applicable ASTM standards and determined that the ride is satisfactory.", [], (.fact "b. A review of the certification that the manufacturer has tested the ride in accordance with applicable ASTM standards and determined that the ride is satisfactory."), .nonoperative, 256829⟩,
  -- This certification shall remain with the ride;
  ⟨.duty, "This certification", .yes, .no, "remain with the ride", [], (.fact "remain with the ride"), .review, 256830⟩,
  -- c. A check of redundant safety systems;
  ⟨.statement, "", .yes, .no, "c. A check of redundant safety systems;", [], (.fact "c. A check of redundant safety systems;"), .nonoperative, 256831⟩,
  -- and d. An operating inspection, during which all safety systems shall be checked and the ride shall be cycled as during normal operation.
  ⟨.duty, "and d. An operating inspection, during", (.fact "which all safety systems"), .no, "be checked and the ride shall be cycled as during normal operation", [], (.fact "be checked and the ride shall be cycled as during normal operation"), .review, 256832⟩,
  -- 2. The results of the Acceptance Inspection shall be submitted to the owner and the Department using the “New Ride Acceptance Form”.
  ⟨.duty, "2. The results of the Acceptance Inspection", .yes, .no, "be submitted to the owner and the Department using the “New Ride Acceptance Form”", [], (.fact "be submitted to the owner and the Department using the “New Ride Acceptance Form”"), .review, 256833⟩,
  -- 3. For all other amusement devices brought into the Commonwealth for the first time, an inspection shall be performed by the certified inspector in accordance with the requirements of 520 CMR 5.02(11)(b) before the ride may operate.
  ⟨.duty, "3. For all other amusement devices brought into the Commonwealth for the first time, an inspection", .yes, .no, "be performed by the certified inspector in accordance with the requirements of 520 CMR 5.02(11)(b) before the ride may operate", [], (.fact "be performed by the certified inspector in accordance with the requirements of 520 CMR 5.02(11)(b) before the ride may operate"), .review, 256834⟩,
  -- Such inspections shall be documented and submitted to the Department using the “New Ride Acceptance Form”.
  ⟨.duty, "Such inspections", .yes, .no, "be documented and submitted to the Department using the “New Ride Acceptance Form”", [], (.fact "be documented and submitted to the Department using the “New Ride Acceptance Form”"), .review, 256835⟩,
  -- (d) Maintenance Inspection. 1. A maintenance inspection shall be performed by a certified maintenance mechanic or a maintenance technician working under the direction of a certified maintenance mechanic.
  ⟨.duty, "Maintenance Inspection. 1. A maintenance inspection", .yes, .no, "be performed by a certified maintenance mechanic or a maintenance technician working under the direction of a certified maintenance mechanic", [], (.fact "be performed by a certified maintenance mechanic or a maintenance technician working under the direction of a certified maintenance mechanic"), .review, 256836⟩,
  -- The inspection and tests shall be based on any manufacturer requirements and shall include but not be limited to the operation of control devices, speed limiting devices, brakes and other equipment provided for safety.
  ⟨.duty, "The inspection and tests", .yes, .no, "be based on any manufacturer requirements and shall include but not be limited to the operation of control devices, speed limiting devices, brakes and other equipment provided for safety", [], (.both (.fact "be based on any manufacturer requirements") (.fact "include but not be limited to the operation of control devices, speed limiting devices, brakes and other equipment provided for safety")), .review, 256837⟩
]
def art14427p6 : Array Rule := #[
  -- It shall be performed at a frequency required by the manufacturer, but not less than each day, prior to the amusement device being open to the general public.
  ⟨.duty, "It", .yes, .no, "be performed at a frequency required by the manufacturer, but not less than each day, prior to the amusement device being open to the general public", [], (.fact "be performed at a frequency required by the manufacturer, but not less than each day, prior to the amusement device being open to the general public"), .review, 256838⟩,
  -- Such inspections shall be conducted at the location at which the amusement device is being operated.
  ⟨.duty, "Such inspections", .yes, .no, "be conducted at the location at which the amusement device is being operated", [], (.fact "be conducted at the location at which the amusement device is being operated"), .review, 256839⟩,
  -- Maintenance inspections shall be documented in the daily maintenance inspection logs and shall be kept on location with the amusement device for one year.
  ⟨.duty, "Maintenance inspections", .yes, .no, "be documented in the daily maintenance inspection logs and shall be kept on location with the amusement device for one year", [], (.both (.fact "be documented in the daily maintenance inspection logs") (.fact "be kept on location with the amusement device for one year")), .review, 256840⟩,
  -- The daily maintenance inspection logs shall be retained by the owner for the life of the ride unless the amusement device is transferred to a new owner pursuant to 520 CMR 5.04(14).
  ⟨.duty, "The daily maintenance inspection logs", .yes, (.fact "unless the amusement device is transferred to a new owner pursuant to 520 CMR 5.04(14)"), "be retained by the owner for the life of the ride", [], (.fact "be retained by the owner for the life of the ride"), .review, 256841⟩,
  -- 2. Trailer mounted kiddie rides and inflatables may be inspected at the owner’s designated location prior to the device being transported to the location where it will be operated.
  ⟨.permission, "2. Trailer mounted kiddie rides and inflatables", (.fact "where it will be operated"), .no, "be inspected at the owner’s designated location prior to the device being transported to the location", [], (.fact "be inspected at the owner’s designated location prior to the device being transported to the location"), .review, 256842⟩,
  -- 3. Maintenance inspections shall include, but not be limited to: a.
  ⟨.inclusion, "3. Maintenance inspections", .yes, .no, "but not be limited to: a", [], (.fact "but not be limited to: a"), .review, 256843⟩,
  -- A review of the maintenance records including daily maintenance inspection logs, maintenance repair logs;
  ⟨.statement, "", .yes, .no, "A review of the maintenance records including daily maintenance inspection logs, maintenance repair logs;", [], (.fact "A review of the maintenance records including daily maintenance inspection logs, maintenance repair logs;"), .nonoperative, 256844⟩,
  -- b. A physical inspection of the device including: i.
  ⟨.statement, "", .yes, .no, "b. A physical inspection of the device including: i.", [], (.fact "b. A physical inspection of the device including: i."), .nonoperative, 256845⟩,
  -- Inspection of all passenger carrying devices including all restraints, latches, pins, clips, fasteners, padding, and pinch points;
  ⟨.statement, "", .yes, .no, "Inspection of all passenger carrying devices including all restraints, latches, pins, clips, fasteners, padding, and pinch points;", [], (.fact "Inspection of all passenger carrying devices including all restraints, latches, pins, clips, fasteners, padding, and pinch points;"), .nonoperative, 256846⟩,
  -- ii. Function test of all block systems, signal systems, brakes and control devices;
  ⟨.statement, "", .yes, .no, "ii. Function test of all block systems, signal systems, brakes and control devices;", [], (.fact "ii. Function test of all block systems, signal systems, brakes and control devices;"), .nonoperative, 256847⟩,
  -- iii. Visual inspection of fencing and guards;
  ⟨.statement, "", .yes, .no, "iii. Visual inspection of fencing and guards;", [], (.fact "iii. Visual inspection of fencing and guards;"), .nonoperative, 256848⟩,
  -- iv. Visual inspection of stairways, ramps and platforms for potential hazards;
  ⟨.statement, "", .yes, .no, "iv. Visual inspection of stairways, ramps and platforms for potential hazards;", [], (.fact "iv. Visual inspection of stairways, ramps and platforms for potential hazards;"), .nonoperative, 256849⟩,
  -- v. Visual inspection of ride structure and moving parts including fasteners, safety pins, clips and keys;
  ⟨.statement, "", .yes, .no, "v. Visual inspection of ride structure and moving parts including fasteners, safety pins, clips and keys;", [], (.fact "v. Visual inspection of ride structure and moving parts including fasteners, safety pins, clips and keys;"), .nonoperative, 256850⟩,
  -- vi. Blocking, support braces and jack stands;
  ⟨.statement, "", .yes, .no, "vi. Blocking, support braces and jack stands;", [], (.fact "vi. Blocking, support braces and jack stands;"), .nonoperative, 256851⟩,
  -- vii. Inspection of the leveling system;
  ⟨.statement, "", .yes, .no, "vii. Inspection of the leveling system;", [], (.fact "vii. Inspection of the leveling system;"), .nonoperative, 256852⟩,
  -- viii. Inspection for adjacent hazards and interferences;
  ⟨.statement, "", .yes, .no, "viii. Inspection for adjacent hazards and interferences;", [], (.fact "viii. Inspection for adjacent hazards and interferences;"), .nonoperative, 256853⟩,
  -- ix. Inspection of proper bracing, anchors and guy lines;
  ⟨.statement, "", .yes, .no, "ix. Inspection of proper bracing, anchors and guy lines;", [], (.fact "ix. Inspection of proper bracing, anchors and guy lines;"), .nonoperative, 256854⟩,
  -- x. Inspection of proper guarding on motors, belts and drives;
  ⟨.statement, "", .yes, .no, "x. Inspection of proper guarding on motors, belts and drives;", [], (.fact "x. Inspection of proper guarding on motors, belts and drives;"), .nonoperative, 256855⟩,
  -- xi. Inspection of wheels, sprockets, chains, belts and pulleys for excessive wear;
  ⟨.statement, "", .yes, .no, "xi. Inspection of wheels, sprockets, chains, belts and pulleys for excessive wear;", [], (.fact "xi. Inspection of wheels, sprockets, chains, belts and pulleys for excessive wear;"), .nonoperative, 256856⟩,
  -- xii. Visual inspections of the brakes for excessive wear;
  ⟨.statement, "", .yes, .no, "xii. Visual inspections of the brakes for excessive wear;", [], (.fact "xii. Visual inspections of the brakes for excessive wear;"), .nonoperative, 256857⟩,
  -- xiii. Inspection of the hydraulics and pneumatic systems for leaks;
  ⟨.statement, "", .yes, .no, "xiii. Inspection of the hydraulics and pneumatic systems for leaks;", [], (.fact "xiii. Inspection of the hydraulics and pneumatic systems for leaks;"), .nonoperative, 256858⟩,
  -- and xiv. Inspection for apparent electrical problems and to ensure that the amusement device is properly grounded. c. For portable, fabricated non-inflatable rock walls with a height in excess of 12 feet measured from the landing surface to the highest anchor;
  ⟨.statement, "", .yes, .no, "and xiv. Inspection for apparent electrical problems and to ensure that the amusement device is properly grounded. c. For portable, fabricated non-inflatable rock walls with a height in excess of 12 feet measured from the landing surface to the highest anchor;", [⟨"in excess of 12 feet",.gt,12,1,"feet"⟩], (.fact "and xiv. Inspection for apparent electrical problems and to ensure that the amusement device is properly grounded. c. For portable, fabricated non-inflatable rock walls with a height in excess of 12 feet measured from the landing surface to the highest anchor;"), .nonoperative, 256859⟩,
  -- the inspector shall confirm that: i.
  ⟨.duty, "the inspector", .yes, .no, "confirm that: i", [], (.fact "confirm that: i"), .draft, 256860⟩,
  -- Anchor supports for the wall comply with manufacturer specifications, EN12572 or CWA Engineering Specifications;
  ⟨.statement, "", .yes, .no, "Anchor supports for the wall comply with manufacturer specifications, EN12572 or CWA Engineering Specifications;", [], (.fact "Anchor supports for the wall comply with manufacturer specifications, EN12572 or CWA Engineering Specifications;"), .nonoperative, 256861⟩
]
def art14427p7 : Array Rule := #[
  -- ii. Only automatic belay systems are used;
  ⟨.statement, "", .yes, .no, "ii. Only automatic belay systems are used;", [], (.fact "ii. Only automatic belay systems are used;"), .nonoperative, 256862⟩,
  -- iii. Anchor supports for climbing walls meet the requirements of the auto belay manufacturer;
  ⟨.statement, "", .yes, .no, "iii. Anchor supports for climbing walls meet the requirements of the auto belay manufacturer;", [], (.fact "iii. Anchor supports for climbing walls meet the requirements of the auto belay manufacturer;"), .nonoperative, 256863⟩,
  -- iv. Harnesses provided conform to either the rock wall manufacturer recommendations ASTM F1772, UIAA105, or EN12277;
  ⟨.statement, "", .yes, .no, "iv. Harnesses provided conform to either the rock wall manufacturer recommendations ASTM F1772, UIAA105, or EN12277;", [], (.fact "iv. Harnesses provided conform to either the rock wall manufacturer recommendations ASTM F1772, UIAA105, or EN12277;"), .nonoperative, 256864⟩,
  -- v. Helmets provided conform to either the rock wall manufacturer recommendations, EN12492 or UIAA106 or equivalent ASTM standards. d.
  ⟨.statement, "", .yes, .no, "v. Helmets provided conform to either the rock wall manufacturer recommendations, EN12492 or UIAA106 or equivalent ASTM standards. d.", [], (.fact "v. Helmets provided conform to either the rock wall manufacturer recommendations, EN12492 or UIAA106 or equivalent ASTM standards. d."), .nonoperative, 256865⟩,
  -- In addition to 520 CMR 5.02(11)(d)3.b., the maintenance inspection shall also include any additional inspectional requirements contained in the manufacturer's manual for that ride. e.
  ⟨.duty, "In addition to 520 CMR 5.02(11)(d)3.b., the maintenance inspection", .yes, .no, "also include any additional inspectional requirements contained in the manufacturer's manual for that ride. e", [], (.fact "also include any additional inspectional requirements contained in the manufacturer's manual for that ride. e"), .review, 256866⟩,
  -- Completion of the maintenance inspection log, which shall include the following: i.
  ⟨.inclusion, "Completion of the maintenance inspection log", (.fact "which"), .no, "the following: i", [], (.fact "the following: i"), .review, 256867⟩,
  -- The name of the ride; ii. The printed name of the certified maintenance mechanic reviewing the inspection log;
  ⟨.statement, "", .yes, .no, "The name of the ride; ii. The printed name of the certified maintenance mechanic reviewing the inspection log;", [], (.fact "The name of the ride; ii. The printed name of the certified maintenance mechanic reviewing the inspection log;"), .nonoperative, 256868⟩,
  -- iii. The signature of the certified maintenance mechanic reviewing the inspection log;
  ⟨.statement, "", .yes, .no, "iii. The signature of the certified maintenance mechanic reviewing the inspection log;", [], (.fact "iii. The signature of the certified maintenance mechanic reviewing the inspection log;"), .nonoperative, 256869⟩,
  -- iv. If the inspection is performed by a maintenance technician under the direction of the certified maintenance mechanic, the maintenance inspection log shall include the printed name and signature of both the maintenance technician and the certified maintenance mechanic. v.
  ⟨.inclusion, "iv. the maintenance inspection log", (.fact "If the inspection is performed by a maintenance technician under the direction of the certified maintenance mechanic"), .no, "the printed name and signature of both the maintenance technician and the certified maintenance mechanic. v", [], (.fact "the printed name and signature of both the maintenance technician and the certified maintenance mechanic. v"), .review, 256870⟩,
  -- Date and time of the inspection; vi.
  ⟨.statement, "", .yes, .no, "Date and time of the inspection; vi.", [], (.fact "Date and time of the inspection; vi."), .nonoperative, 256871⟩,
  -- A summary of deficiencies found and corrected during the inspection of the device;
  ⟨.statement, "", .yes, .no, "A summary of deficiencies found and corrected during the inspection of the device;", [], (.fact "A summary of deficiencies found and corrected during the inspection of the device;"), .nonoperative, 256872⟩,
  -- vii. The results of the maintenance inspection.
  ⟨.statement, "", .yes, .no, "vii. The results of the maintenance inspection.", [], (.fact "vii. The results of the maintenance inspection."), .nonoperative, 256873⟩,
  -- (e) Inspections by the State Inspector.
  ⟨.statement, "", .yes, .no, "(e) Inspections by the State Inspector.", [], (.fact "(e) Inspections by the State Inspector."), .nonoperative, 256874⟩,
  -- 1. Prior to the use of any amusement device, the state inspector may inspect the general safety of all amusement devices, to ensure that they are in compliance with 520 CMR 5.00.
  ⟨.permission, "1. Prior to the use of any amusement device, the state inspector", .yes, .no, "inspect the general safety of all amusement devices, to ensure that they are in compliance with 520 CMR 5.00", [], (.fact "inspect the general safety of all amusement devices, to ensure that they are in compliance with 520 CMR 5.00"), .review, 256875⟩,
  -- The Department may charge a fee in accordance with the fee schedule as set forth in 801 CMR 4.02: Fees for Licenses, Permits, and Services to be Charged by State Agencies.
  ⟨.permission, "The Department", .yes, .no, "charge a fee in accordance with the fee schedule as set forth in 801 CMR 4.02: Fees for Licenses, Permits, and Services to be Charged by State Agencies", [], (.fact "charge a fee in accordance with the fee schedule as set forth in 801 CMR 4.02: Fees for Licenses, Permits, and Services to be Charged by State Agencies"), .review, 256876⟩,
  -- 2. Trailer mounted kiddie rides and inflatables may be inspected at the owner’s designated location prior to the device being transported to the location where it will be operated.
  ⟨.permission, "2. Trailer mounted kiddie rides and inflatables", (.fact "where it will be operated"), .no, "be inspected at the owner’s designated location prior to the device being transported to the location", [], (.fact "be inspected at the owner’s designated location prior to the device being transported to the location"), .review, 256877⟩,
  -- 3. This general safety inspection may include: a.
  ⟨.permission, "3. This general safety inspection", .yes, .no, "include: a", [], (.fact "include: a"), .review, 256878⟩,
  -- A review of the maintenance records for the past 30 days, including daily maintenance logs;
  ⟨.statement, "", .yes, .no, "A review of the maintenance records for the past 30 days, including daily maintenance logs;", [], (.fact "A review of the maintenance records for the past 30 days, including daily maintenance logs;"), .nonoperative, 256879⟩,
  -- b. A review of the daily operator logs;
  ⟨.statement, "", .yes, .no, "b. A review of the daily operator logs;", [], (.fact "b. A review of the daily operator logs;"), .nonoperative, 256880⟩,
  -- c. A review of the operator training records and operator identification;
  ⟨.statement, "", .yes, .no, "c. A review of the operator training records and operator identification;", [], (.fact "c. A review of the operator training records and operator identification;"), .nonoperative, 256881⟩,
  -- d. A visual inspection of the device including: i.
  ⟨.statement, "", .yes, .no, "d. A visual inspection of the device including: i.", [], (.fact "d. A visual inspection of the device including: i."), .nonoperative, 256882⟩,
  -- Safety belts, bars, locks and other passenger restraining devices;
  ⟨.statement, "", .yes, .no, "Safety belts, bars, locks and other passenger restraining devices;", [], (.fact "Safety belts, bars, locks and other passenger restraining devices;"), .nonoperative, 256883⟩,
  -- ii. Proper operation of all automatic and manual safety devices, including safety lockout switches;
  ⟨.statement, "", .yes, .no, "ii. Proper operation of all automatic and manual safety devices, including safety lockout switches;", [], (.fact "ii. Proper operation of all automatic and manual safety devices, including safety lockout switches;"), .nonoperative, 256884⟩,
  -- iii. Proper operation of all signal system, and control devices, including emergency stops and overspeed systems;
  ⟨.statement, "", .yes, .no, "iii. Proper operation of all signal system, and control devices, including emergency stops and overspeed systems;", [], (.fact "iii. Proper operation of all signal system, and control devices, including emergency stops and overspeed systems;"), .nonoperative, 256885⟩
]
def art14427p8 : Array Rule := #[
  -- iv. Proper bolting, safety pins and keys that are normally disassembled and re­ assembled at each setup;
  ⟨.statement, "", .yes, .no, "iv. Proper bolting, safety pins and keys that are normally disassembled and re­ assembled at each setup;", [], (.fact "iv. Proper bolting, safety pins and keys that are normally disassembled and re­ assembled at each setup;"), .nonoperative, 256886⟩,
  -- v. Fencing, guards, stairways and ramps;
  ⟨.statement, "", .yes, .no, "v. Fencing, guards, stairways and ramps;", [], (.fact "v. Fencing, guards, stairways and ramps;"), .nonoperative, 256887⟩,
  -- vi. Ride structure and moving parts;
  ⟨.statement, "", .yes, .no, "vi. Ride structure and moving parts;", [], (.fact "vi. Ride structure and moving parts;"), .nonoperative, 256888⟩,
  -- vii. Inspection of the blocking and leveling system;
  ⟨.statement, "", .yes, .no, "vii. Inspection of the blocking and leveling system;", [], (.fact "vii. Inspection of the blocking and leveling system;"), .nonoperative, 256889⟩,
  -- viii. Inspection of proper bracing, anchors and guy lines;
  ⟨.statement, "", .yes, .no, "viii. Inspection of proper bracing, anchors and guy lines;", [], (.fact "viii. Inspection of proper bracing, anchors and guy lines;"), .nonoperative, 256890⟩,
  -- ix. Identification of the ride; x.
  ⟨.statement, "", .yes, .no, "ix. Identification of the ride; x.", [], (.fact "ix. Identification of the ride; x."), .nonoperative, 256891⟩,
  -- Inspection for adjacent hazards and interferences;
  ⟨.statement, "", .yes, .no, "Inspection for adjacent hazards and interferences;", [], (.fact "Inspection for adjacent hazards and interferences;"), .nonoperative, 256892⟩,
  -- xi. Inspection of proper guarding on motors, belts and drives;
  ⟨.statement, "", .yes, .no, "xi. Inspection of proper guarding on motors, belts and drives;", [], (.fact "xi. Inspection of proper guarding on motors, belts and drives;"), .nonoperative, 256893⟩,
  -- xii. Inspection of the ride for obvious excessive wear;
  ⟨.statement, "", .yes, .no, "xii. Inspection of the ride for obvious excessive wear;", [], (.fact "xii. Inspection of the ride for obvious excessive wear;"), .nonoperative, 256894⟩,
  -- xiii. Inspection of the brakes; xiv.
  ⟨.statement, "", .yes, .no, "xiii. Inspection of the brakes; xiv.", [], (.fact "xiii. Inspection of the brakes; xiv."), .nonoperative, 256895⟩,
  -- Inspection of the hydraulics and air systems for obvious leaks;
  ⟨.statement, "", .yes, .no, "Inspection of the hydraulics and air systems for obvious leaks;", [], (.fact "Inspection of the hydraulics and air systems for obvious leaks;"), .nonoperative, 256896⟩,
  -- xv. Inspection of the containment for obvious sharp points and pinch points;
  ⟨.statement, "", .yes, .no, "xv. Inspection of the containment for obvious sharp points and pinch points;", [], (.fact "xv. Inspection of the containment for obvious sharp points and pinch points;"), .nonoperative, 256897⟩,
  -- xvi. Inspection for obvious electrical problems. e.
  ⟨.statement, "", .yes, .no, "xvi. Inspection for obvious electrical problems. e.", [], (.fact "xvi. Inspection for obvious electrical problems. e."), .nonoperative, 256898⟩,
  -- An inspection of the device in operation. f.
  ⟨.statement, "", .yes, .no, "An inspection of the device in operation. f.", [], (.fact "An inspection of the device in operation. f."), .nonoperative, 256899⟩,
  -- For portable, fabricated non-inflatable rock walls with a height in excess of 12 feet measured from the landing surface to the highest anchor;
  ⟨.statement, "", .yes, .no, "For portable, fabricated non-inflatable rock walls with a height in excess of 12 feet measured from the landing surface to the highest anchor;", [⟨"in excess of 12 feet",.gt,12,1,"feet"⟩], (.fact "For portable, fabricated non-inflatable rock walls with a height in excess of 12 feet measured from the landing surface to the highest anchor;"), .nonoperative, 256900⟩,
  -- the inspector shall confirm that: i.
  ⟨.duty, "the inspector", .yes, .no, "confirm that: i", [], (.fact "confirm that: i"), .draft, 256901⟩,
  -- Anchor supports for the wall comply with manufacturer specifications, EN12572 or CWA Engineering Specifications;
  ⟨.statement, "", .yes, .no, "Anchor supports for the wall comply with manufacturer specifications, EN12572 or CWA Engineering Specifications;", [], (.fact "Anchor supports for the wall comply with manufacturer specifications, EN12572 or CWA Engineering Specifications;"), .nonoperative, 256902⟩,
  -- ii. Only automatic belay systems are used;
  ⟨.statement, "", .yes, .no, "ii. Only automatic belay systems are used;", [], (.fact "ii. Only automatic belay systems are used;"), .nonoperative, 256903⟩,
  -- iii. Anchor supports for climbing walls meet the requirements of the auto belay manufacturer;
  ⟨.statement, "", .yes, .no, "iii. Anchor supports for climbing walls meet the requirements of the auto belay manufacturer;", [], (.fact "iii. Anchor supports for climbing walls meet the requirements of the auto belay manufacturer;"), .nonoperative, 256904⟩,
  -- iv. Harnesses provided conform to either the rock wall manufacturer recommendations ASTM F1772, UIAA105, or EN12277;
  ⟨.statement, "", .yes, .no, "iv. Harnesses provided conform to either the rock wall manufacturer recommendations ASTM F1772, UIAA105, or EN12277;", [], (.fact "iv. Harnesses provided conform to either the rock wall manufacturer recommendations ASTM F1772, UIAA105, or EN12277;"), .nonoperative, 256905⟩,
  -- v. Helmets provided conform to either the rock wall manufacturer recommendations, EN12492 or UIAA106 or equivalent ASTM standards.
  ⟨.statement, "", .yes, .no, "v. Helmets provided conform to either the rock wall manufacturer recommendations, EN12492 or UIAA106 or equivalent ASTM standards.", [], (.fact "v. Helmets provided conform to either the rock wall manufacturer recommendations, EN12492 or UIAA106 or equivalent ASTM standards."), .nonoperative, 256906⟩,
  -- 4. State inspectors shall not be responsible for dismantling amusement devices and are not expected to remove panels that, by design, are not intended to be regularly removed, such as those riveted or welded in place.
  ⟨.ban, "4. State inspectors", .yes, .no, "be responsible for dismantling amusement devices and are not expected to remove panels that, by design, are not intended to be regularly removed, such as those riveted or welded in place", [], (.fact "be responsible for dismantling amusement devices and are not expected to remove panels that, by design, are not intended to be regularly removed, such as those riveted or welded in place"), .review, 256907⟩,
  -- The state inspector shall document any issues of concern and immediately notify the owner, or owner’s representative, of such concerns.
  ⟨.duty, "The state inspector", .yes, .no, "document any issues of concern and immediately notify the owner, or owner’s representative, of such concerns", [], (.fact "document any issues of concern and immediately notify the owner, or owner’s representative, of such concerns"), .review, 256908⟩,
  -- Issues directly affecting the safety and integrity of the ride shall be immediately addressed.
  ⟨.duty, "Issues directly affecting the safety and integrity of the ride", .yes, .no, "be immediately addressed", [], (.fact "be immediately addressed"), .review, 256909⟩
]
def art14427p9 : Array Rule := #[
  -- Upon completion of the inspection, the state inspector shall provide the owner, or owner’s representative, with a written inspection report.
  ⟨.duty, "the state inspector", (.fact "Upon completion of the inspection"), .no, "provide the owner, or owner’s representative, with a written inspection report", [], (.fact "provide the owner, or owner’s representative, with a written inspection report"), .review, 256910⟩,
  -- No ride shall be permitted to operate without correction of all issues listed by the inspector on the inspection report unless expressly authorized in writing by the inspector.
  ⟨.ban, "ride", .yes, (.fact "unless expressly authorized in writing by the inspector"), "be permitted to operate without correction of all issues listed by the inspector on the inspection report", [], (.fact "be permitted to operate without correction of all issues listed by the inspector on the inspection report"), .review, 256911⟩,
  -- Such authorization shall include a specific date within which to abate the violation;
  ⟨.inclusion, "Such authorization", .yes, .no, "a specific date within which to abate the violation", [], (.fact "a specific date within which to abate the violation"), .review, 256912⟩,
  -- however, in no case shall a ride be permitted to operate at another location until the violation has been cleared.
  ⟨.duty, "however, in no case", .yes, .no, "a ride be permitted to operate at another location until the violation has been cleared", [], (.fact "a ride be permitted to operate at another location until the violation has been cleared"), .review, 256913⟩,
  -- If through no fault of the owner, a state inspector does not perform the inspection at the scheduled time, the owner may operate the amusement device(s) only after receiving explicit written authorization from the Commissioner or his or her designee.
  ⟨.permission, "a state inspector does not perform the inspection at the scheduled time, the owner", (.fact "If through no fault of the owner"), .no, "operate the amusement device(s) only after receiving explicit written authorization from the Commissioner or his or her designee", [], (.fact "operate the amusement device(s) only after receiving explicit written authorization from the Commissioner or his or her designee"), .review, 256914⟩,
  -- (f) Ride Preparation. 1. The owner shall ensure that the ride is ready for the state inspection and operation at the scheduled time for the state inspection.
  ⟨.duty, "Ride Preparation. 1. The owner", .yes, .no, "ensure that the ride is ready for the state inspection and operation at the scheduled time for the state inspection", [], (.fact "ensure that the ride is ready for the state inspection and operation at the scheduled time for the state inspection"), .review, 256915⟩,
  -- 2. Prior to the state inspection being performed, the owner or his designee shall provide the state inspector with a completed Daily Maintenance Inspection Log.
  ⟨.duty, "2. Prior to the state inspection being performed, the owner or his designee", .yes, .no, "provide the state inspector with a completed Daily Maintenance Inspection Log", [], (.fact "provide the state inspector with a completed Daily Maintenance Inspection Log"), .review, 256916⟩,
  -- 3. Prior to the state inspection being performed the certified maintenance mechanic shall certify by signing the Amusement Device Checklist that the ride(s) to be inspected comply with 520 CMR 5.00 and are ready for state inspection and operation.
  ⟨.duty, "3. Prior to the state inspection being performed the certified maintenance mechanic", .yes, .no, "certify by signing the Amusement Device Checklist that the ride(s) to be inspected comply with 520 CMR 5.00 and are ready for state inspection and operation", [], (.fact "certify by signing the Amusement Device Checklist that the ride(s) to be inspected comply with 520 CMR 5.00 and are ready for state inspection and operation"), .review, 256917⟩,
  -- 4. Personnel shall be available to operate the ride during the state inspection.
  ⟨.duty, "4. Personnel", .yes, .no, "be available to operate the ride during the state inspection", [], (.fact "be available to operate the ride during the state inspection"), .review, 256918⟩,
  -- 5. Where required, power shall be provided to operate the ride.
  ⟨.duty, "5. power", (.fact "Where required"), .no, "be provided to operate the ride", [], (.fact "be provided to operate the ride"), .review, 256919⟩,
  -- 6. If the ride is not ready at the time of the scheduled state inspection, it shall be deemed to have failed the inspection.
  ⟨.construction, "6. it", (.fact "If the ride is not ready at the time of the scheduled state inspection"), .no, "shall be deemed to have failed the inspection", [], (.fact "shall be deemed to have failed the inspection"), .review, 256920⟩,
  -- The ride shall not operate until such time that it has passed the state inspection.
  ⟨.ban, "The ride", .yes, .no, "operate until such time that it has passed the state inspection", [], (.fact "operate until such time that it has passed the state inspection"), .draft, 256921⟩,
  -- 7. Rides shall not be allowed to operate until all violations have been resolved to the satisfaction of the Commissioner or his designee.
  ⟨.ban, "7. Rides", .yes, .no, "be allowed to operate until all violations have been resolved to the satisfaction of the Commissioner or his designee", [], (.fact "be allowed to operate until all violations have been resolved to the satisfaction of the Commissioner or his designee"), .review, 256922⟩,
  -- 8. If a ride is not certified at the time of inspection, the state inspector performing the inspection shall state on the Amusement Device Checklist whether a re-inspection is required after the violation has been resolved.
  ⟨.duty, "8. the state inspector performing the inspection", (.fact "If a ride is not certified at the time of inspection"), .no, "state on the Amusement Device Checklist whether a re-inspection is required after the violation has been resolved", [], (.fact "state on the Amusement Device Checklist whether a re-inspection is required after the violation has been resolved"), .review, 256923⟩,
  -- (g) Re-inspection. Where a ride is not certified for operation at the time of inspection and requires a re-inspection, an owner shall apply to the Department for a re-inspection of the device.
  ⟨.construction, "Re-inspection. an owner", (.fact "Where a ride is not certified for operation at the time of inspection and requires a re-inspection"), .no, "apply to the Department for a re-inspection of the device", [], (.fact "apply to the Department for a re-inspection of the device"), .review, 256924⟩,
  -- The Department may charge a fee for the re-inspection in accordance with the fee schedule as set forth in 801 CMR 4.02: Fees for Licenses, Permits, and Services to be Charged by State Agencies.
  ⟨.permission, "The Department", .yes, .no, "charge a fee for the re-inspection in accordance with the fee schedule as set forth in 801 CMR 4.02: Fees for Licenses, Permits, and Services to be Charged by State Agencies", [], (.fact "charge a fee for the re-inspection in accordance with the fee schedule as set forth in 801 CMR 4.02: Fees for Licenses, Permits, and Services to be Charged by State Agencies"), .review, 256925⟩,
  -- (h) Operator Inspection. An operator inspection shall be performed prior to the operator placing a ride into operation for the first time that day.
  ⟨.duty, "Operator Inspection. An operator inspection", .yes, .no, "be performed prior to the operator placing a ride into operation for the first time that day", [], (.fact "be performed prior to the operator placing a ride into operation for the first time that day"), .review, 256926⟩,
  -- The operator shall make subsequent inspections when the owner determines that further inspections are required.
  ⟨.duty, "The operator", (.fact "when the owner determines that further inspections are required"), .no, "make subsequent inspections", [], (.fact "make subsequent inspections"), .draft, 256927⟩,
  -- The operator inspection shall include, but not be limited to: 1.
  ⟨.inclusion, "The operator inspection", .yes, .no, "but not be limited to: 1", [], (.fact "but not be limited to: 1"), .draft, 256928⟩,
  -- Safety belts, bars, locks and other passenger restraining devices;
  ⟨.statement, "", .yes, .no, "Safety belts, bars, locks and other passenger restraining devices;", [], (.fact "Safety belts, bars, locks and other passenger restraining devices;"), .nonoperative, 256929⟩,
  -- 2. All automatic and manual safety devices, as designated by the owner;
  ⟨.statement, "", .yes, .no, "2. All automatic and manual safety devices, as designated by the owner;", [], (.fact "2. All automatic and manual safety devices, as designated by the owner;"), .nonoperative, 256930⟩,
  -- 3. Signal systems, brakes and control devices;
  ⟨.statement, "", .yes, .no, "3. Signal systems, brakes and control devices;", [], (.fact "3. Signal systems, brakes and control devices;"), .nonoperative, 256931⟩,
  -- 4. Safety pins and keys as designated by the owner;
  ⟨.statement, "", .yes, .no, "4. Safety pins and keys as designated by the owner;", [], (.fact "4. Safety pins and keys as designated by the owner;"), .nonoperative, 256932⟩,
  -- 5. Fencing, guards, stairways and ramps;
  ⟨.statement, "", .yes, .no, "5. Fencing, guards, stairways and ramps;", [], (.fact "5. Fencing, guards, stairways and ramps;"), .nonoperative, 256933⟩
]
def art14427p10 : Array Rule := #[
  -- 6. Ride structure and moving parts as designated by the owner;
  ⟨.statement, "", .yes, .no, "6. Ride structure and moving parts as designated by the owner;", [], (.fact "6. Ride structure and moving parts as designated by the owner;"), .nonoperative, 256934⟩,
  -- 7. Blocking, support braces and jackstands to ensure the ride is level as designated by the owner;
  ⟨.statement, "", .yes, .no, "7. Blocking, support braces and jackstands to ensure the ride is level as designated by the owner;", [], (.fact "7. Blocking, support braces and jackstands to ensure the ride is level as designated by the owner;"), .nonoperative, 256935⟩,
  -- 8. Confirmation with the certified maintenance mechanic that the ride is properly grounded;
  ⟨.statement, "", .yes, .no, "8. Confirmation with the certified maintenance mechanic that the ride is properly grounded;", [], (.fact "8. Confirmation with the certified maintenance mechanic that the ride is properly grounded;"), .nonoperative, 256936⟩,
  -- 9. Confirmation with the certified maintenance mechanic that the ride is properly lubricated per the manufacturer’s recommendations;
  ⟨.statement, "", .yes, .no, "9. Confirmation with the certified maintenance mechanic that the ride is properly lubricated per the manufacturer’s recommendations;", [], (.fact "9. Confirmation with the certified maintenance mechanic that the ride is properly lubricated per the manufacturer’s recommendations;"), .nonoperative, 256937⟩,
  -- 10. Testing communication equipment necessary for operation (if applicable);
  ⟨.statement, "", .yes, .no, "10. Testing communication equipment necessary for operation (if applicable);", [], (.fact "10. Testing communication equipment necessary for operation (if applicable);"), .nonoperative, 256938⟩,
  -- 11. Prior to opening, operating the ride through one complete cycle to ensure safe and proper functioning of all controls and devices;
  ⟨.statement, "", .yes, .no, "11. Prior to opening, operating the ride through one complete cycle to ensure safe and proper functioning of all controls and devices;", [], (.fact "11. Prior to opening, operating the ride through one complete cycle to ensure safe and proper functioning of all controls and devices;"), .nonoperative, 256939⟩,
  -- 12. The printed name of the operator making the inspection;
  ⟨.statement, "", .yes, .no, "12. The printed name of the operator making the inspection;", [], (.fact "12. The printed name of the operator making the inspection;"), .nonoperative, 256940⟩,
  -- 13. Signature of the operator making the inspection;
  ⟨.statement, "", .yes, .no, "13. Signature of the operator making the inspection;", [], (.fact "13. Signature of the operator making the inspection;"), .nonoperative, 256941⟩,
  -- and 14. Date and time of the inspection.
  ⟨.statement, "", .yes, .no, "and 14. Date and time of the inspection.", [], (.fact "and 14. Date and time of the inspection."), .nonoperative, 256942⟩,
  -- The maintenance inspection log may be accepted in place of the operator log only if the certified maintenance mechanic and operator are the same person.
  ⟨.permission, "The maintenance inspection log", (.fact "only if the certified maintenance mechanic and operator are the same person"), .no, "be accepted in place of the operator log", [], (.fact "be accepted in place of the operator log"), .review, 256943⟩,
  -- (12) Manuals. (a) All manuals shall be printed or prepared in English.
  ⟨.duty, "Manuals. (a) All manuals", .yes, .no, "be printed or prepared in English", [], (.fact "be printed or prepared in English"), .review, 256944⟩,
  -- (b) The owner shall provide the Department with electronic copies of the manufacturer’s maintenance and operator manual for each amusement device for which a permit is being sought, unless the amusement device is listed on the Department’s website at www.mass.gov/dps.
  ⟨.duty, "The owner", .yes, (.fact "unless the amusement device is listed on the Department’s website at www.mass.gov/dps"), "provide the Department with electronic copies of the manufacturer’s maintenance and operator manual for each amusement device for which a permit is being sought", [], (.fact "provide the Department with electronic copies of the manufacturer’s maintenance and operator manual for each amusement device for which a permit is being sought"), .review, 256945⟩,
  -- (c) Where there is no manufacturer to provide these manuals, the owner shall submit to the Department electronic manuals prepared by a Massachusetts registered professional engineer.
  ⟨.duty, "the owner", (.fact "Where there is no manufacturer to provide these manuals"), .no, "submit to the Department electronic manuals prepared by a Massachusetts registered professional engineer", [], (.fact "submit to the Department electronic manuals prepared by a Massachusetts registered professional engineer"), .draft, 256946⟩,
  -- (d) When the owner encounters difficulty in providing these manuals, the applicant may request that the Department approve a schedule for their submittal.
  ⟨.permission, "the applicant", (.fact "When the owner encounters difficulty in providing these manuals"), .no, "request that the Department approve a schedule for their submittal", [], (.fact "request that the Department approve a schedule for their submittal"), .draft, 256947⟩,
  -- (e) Following the initial electronic submission and acceptance of these documents, the annual application shall include only changes to the manufacturer’s maintenance recommendations and operating instructions, if any.
  ⟨.inclusion, "Following the initial electronic submission and acceptance of these documents, the annual application", (.fact "if any"), .no, "only changes to the manufacturer’s maintenance recommendations and operating instructions", [], (.fact "only changes to the manufacturer’s maintenance recommendations and operating instructions"), .review, 256948⟩,
  -- (f) The manufacturer may submit these documents on behalf of all applicants who own or operate a particular ride.
  ⟨.permission, "The manufacturer", .yes, .no, "submit these documents on behalf of all applicants who own or operate a particular ride", [], (.fact "submit these documents on behalf of all applicants who own or operate a particular ride"), .review, 256949⟩,
  -- (13) Variance. (a) If the owner or manufacturer believes that full compliance with 520 CMR 5.00 is overly burdensome, the owner or manufacturer may apply to the Commissioner for a variance from 520 CMR 5.00.
  ⟨.permission, "Variance. (a) the owner or manufacturer", (.fact "If the owner or manufacturer believes that full compliance with 520 CMR 5.00 is overly burdensome"), .no, "apply to the Commissioner for a variance from 520 CMR 5.00", [], (.fact "apply to the Commissioner for a variance from 520 CMR 5.00"), .review, 256950⟩,
  -- The burden is on the applicant to demonstrate in writing to the Department that the granting of the variance would not compromise public safety or otherwise undermine the purpose of 520 CMR 5.00.
  ⟨.purpose, "The burden is on the applicant to demonstrate in writing to the Department", (.fact "that the granting of the variance would not compromise public safety or otherwise undermine the"), .no, "520 CMR 5.00", [], (.fact "520 CMR 5.00"), .review, 256951⟩,
  -- Application for a variance shall be made on a form provided by the Department for this purpose shall contain such information as is required by the Department, and shall be signed by the applicant.
  ⟨.duty, "Application for a variance", .yes, .no, "be made on a form provided by the Department for this purpose shall contain such information as is required by the Department, and shall be signed by the applicant", [], (.fact "be made on a form provided by the Department for this purpose shall contain such information as is required by the Department, and shall be signed by the applicant"), .review, 256952⟩,
  -- (b) Upon receipt of an application for a variance, the Commissioner, or his or her designee may: 1.
  ⟨.permission, "the Commissioner, or his or her designee", (.fact "Upon receipt of an application for a variance"), .no, "1", [], (.fact "1"), .review, 256953⟩,
  -- Grant the application with whatever conditions are deemed appropriate;
  ⟨.construction, "Grant the application with whatever conditions", .yes, .no, "appropriate", [], (.fact "appropriate"), .review, 256954⟩,
  -- 2. Deny the application without a hearing.
  ⟨.statement, "", .yes, .no, "2. Deny the application without a hearing.", [], (.fact "2. Deny the application without a hearing."), .nonoperative, 256955⟩,
  -- 3. Any person aggrieved by this decision may file a request for an adjudicatory hearing with the Department within 30 days of receipt of the decision.
  ⟨.permission, "3. Any person aggrieved by this decision", .yes, .no, "file a request for an adjudicatory hearing with the Department within 30 days of receipt of the decision", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "file a request for an adjudicatory hearing with the Department within 30 days of receipt of the decision"), .review, 256956⟩,
  -- All adjudicatory hearings shall be held in accordance with the provisions of M.G.L. c. 30A and 801 CMR 1.02: Informal/Fair Hearing Rules.
  ⟨.duty, "All adjudicatory hearings", .yes, .no, "be held in accordance with the provisions of M.G.L. c. 30A and 801 CMR 1.02: Informal/Fair Hearing Rules", [], (.fact "be held in accordance with the provisions of M.G.L. c. 30A and 801 CMR 1.02: Informal/Fair Hearing Rules"), .review, 256957⟩
]
def art14427p11 : Array Rule := #[
  -- Any person aggrieved by a decision made after a hearing may appeal to the Superior Court in accordance with M.G.L. c. 30A, § 14.
  ⟨.permission, "Any person aggrieved by a decision made after a hearing", .yes, .no, "appeal to the Superior Court in accordance with M.G.L. c. 30A, § 14", [], (.fact "appeal to the Superior Court in accordance with M.G.L. c. 30A, § 14"), .draft, 256958⟩,
  -- (14) Certified Maintenance Mechanic State Certification.
  ⟨.statement, "", .yes, .no, "(14) Certified Maintenance Mechanic State Certification.", [], (.fact "(14) Certified Maintenance Mechanic State Certification."), .nonoperative, 256959⟩,
  -- Any individual who performs maintenance for an owner may apply to the Department to be certified as a Massachusetts certified maintenance mechanic through an examination administered by the Department, except that an individual who holds a NAARSO or AIMS Level I or II certification may be certified by the Department by providing proof of said certification in lieu of taking an examination.
  ⟨.permission, "Any individual", (.fact "who performs maintenance for an owner"), (.fact "except that an individual who holds a NAARSO or AIMS Level I or II certification may be certified by the Department by providing proof of said certification in lieu of taking an examination"), "apply to the Department to be certified as a Massachusetts certified maintenance mechanic through an examination administered by the Department", [], (.fact "apply to the Department to be certified as a Massachusetts certified maintenance mechanic through an examination administered by the Department"), .review, 256960⟩,
  -- A certificate shall continue in force until the date of birth of the holder occurring more than 12 months but not more than 24 months after the effective date of such certificate unless suspended or revoked for incompetence or untrustworthiness of the holder.
  ⟨.duty, "A certificate", .yes, (.fact "unless suspended or revoked for incompetence or untrustworthiness of the holder"), "continue in force until the date of birth of the holder occurring more than 12 months but not more than 24 months after the effective date of such certificate", [⟨"more than 12 months",.gt,12,1,"month"⟩, ⟨"not more than 24 months",.le,24,1,"month"⟩], (.fact "continue in force until the date of birth of the holder occurring more than 12 months but not more than 24 months after the effective date of such certificate"), .review, 256961⟩,
  -- If any such certificate expires in an even year, any subsequent renewal shall expire on the next anniversary of the holder's date of birth occurring in an even year.
  ⟨.duty, "any subsequent renewal", (.fact "If any such certificate expires in an even year"), .no, "expire on the next anniversary of the holder's date of birth occurring in an even year", [], (.fact "expire on the next anniversary of the holder's date of birth occurring in an even year"), .draft, 256962⟩,
  -- If any such certificate or renewal thereof expires in an odd year, any subsequent renewal shall expire on the next anniversary of the holder's date of birth th occurring in an odd year.
  ⟨.duty, "any subsequent renewal", (.fact "If any such certificate or renewal thereof expires in an odd year"), .no, "expire on the next anniversary of the holder's date of birth th occurring in an odd year", [], (.fact "expire on the next anniversary of the holder's date of birth th occurring in an odd year"), .review, 256963⟩,
  -- A certificate issued to a person born on February 29 , for the purposes st of 520 CMR 5.02(14), expire on March 1 .
  ⟨.statement, "", .yes, .no, "A certificate issued to a person born on February 29 , for the purposes st of 520 CMR 5.02(14), expire on March 1 .", [], (.fact "A certificate issued to a person born on February 29 , for the purposes st of 520 CMR 5.02(14), expire on March 1 ."), .nonoperative, 256964⟩,
  -- Certificate Extension - Military Service.
  ⟨.statement, "", .yes, .no, "Certificate Extension - Military Service.", [], (.fact "Certificate Extension - Military Service."), .nonoperative, 256965⟩,
  -- If the certificate holder is on active duty with the armed forces of the United States, as defined in M.G.L. c. 4, § 7, clause forty-third, the certificate shall remain valid until the certificate holder is released from active duty and for a period of not less than 90 days following that release.
  ⟨.duty, "as defined in M.G.L. c. 4, § 7, clause forty-third, the certificate", (.fact "If the certificate holder is on active duty with the armed forces of the United States"), .no, "remain valid until the certificate holder is released from active duty and for a period of not less than 90 days following that release", [], (.fact "remain valid until the certificate holder is released from active duty and for a period of not less than 90 days following that release"), .review, 256966⟩,
  -- For 520 CMR 5.02(14) to apply, the certificate holder must be given an Honorable Discharge, a General Discharge, or an Under Other than Honorable Conditions (UOTHC) Discharge, as noted on their discharge and separation papers.
  ⟨.duty, "For 520 CMR 5.02(14) to apply, the certificate holder", .yes, (.fact "Other than Honorable Conditions (UOTHC) Discharge, as noted on their discharge and separation papers"), "be given an Honorable Discharge, a General Discharge, or an Under", [], (.fact "be given an Honorable Discharge, a General Discharge, or an Under"), .review, 256967⟩
]
def art14427 : Article := ⟨14427,"520 CMR 5.02",(((art14427p0 ++ (art14427p1 ++ art14427p2)) ++ (art14427p3 ++ (art14427p4 ++ art14427p5))) ++ ((art14427p6 ++ (art14427p7 ++ art14427p8)) ++ (art14427p9 ++ (art14427p10 ++ art14427p11))))⟩

-- 520 CMR 5.03 https://www.mass.gov/regulations/520-CMR-500-amusement-devices
def art14428p0 : Array Rule := #[
  -- (1) Scope. 520 CMR 5.03 establishes the rider’s responsibilities when using amusement devices including inflatables.
  ⟨.purpose, "Scope. 520 CMR 5.03", (.fact "when using amusement devices including inflatables"), .no, "the rider’s responsibilities", [], (.fact "the rider’s responsibilities"), .review, 256968⟩,
  -- (2) Rider Responsibility Requirements.
  ⟨.statement, "", .yes, .no, "(2) Rider Responsibility Requirements.", [], (.fact "(2) Rider Responsibility Requirements."), .nonoperative, 256969⟩,
  -- There are inherent risks in the participation in or on any amusement device.
  ⟨.statement, "", .yes, .no, "There are inherent risks in the participation in or on any amusement device.", [], (.fact "There are inherent risks in the participation in or on any amusement device."), .nonoperative, 256970⟩,
  -- Riders accept the risks inherent in such participation of which the ordinary prudent person is or should be aware.
  ⟨.procedure, "Riders accept the risks inherent in such participation of", (.fact "which the ordinary prudent person is or"), .no, "be aware", [], (.fact "be aware"), .review, 256971⟩,
  -- (a) Riders shall exercise good judgment and act in a responsible manner while using any amusement device.
  ⟨.duty, "Riders", .yes, .no, "exercise good judgment and act in a responsible manner while using any amusement device", [], (.fact "exercise good judgment and act in a responsible manner while using any amusement device"), .review, 256972⟩,
  -- Riders shall obey all oral warnings by the ride operator, certified maintenance mechanic, or any inspector.
  ⟨.duty, "Riders", .yes, .no, "obey all oral warnings by the ride operator, certified maintenance mechanic, or any inspector", [], (.fact "obey all oral warnings by the ride operator, certified maintenance mechanic, or any inspector"), .review, 256973⟩,
  -- (b) Riders shall obey all instructional and warning signs clearly posted on the amusement device.
  ⟨.duty, "Riders", .yes, .no, "obey all instructional and warning signs clearly posted on the amusement device", [], (.fact "obey all instructional and warning signs clearly posted on the amusement device"), .review, 256974⟩,
  -- (c) Riders shall not place themselves on any amusement device when under the influence of drugs or alcohol.
  ⟨.ban, "Riders", (.fact "when under the influence of drugs or alcohol"), .no, "place themselves on any amusement device", [], (.fact "place themselves on any amusement device"), .review, 256975⟩,
  -- (d) Riders shall use all amusement ride safety devices provided on a ride to ensure their safety.
  ⟨.duty, "Riders", .yes, .no, "use all amusement ride safety devices provided on a ride to ensure their safety", [], (.fact "use all amusement ride safety devices provided on a ride to ensure their safety"), .draft, 256976⟩,
  -- No person shall bypass, remove or make any safety device inoperable.
  ⟨.ban, "person", .yes, .no, "bypass, remove or make any safety device inoperable", [], (.fact "bypass, remove or make any safety device inoperable"), .review, 256977⟩,
  -- (e) Riders have a responsibility to notify the ride operator of any pre-existing health conditions that may negatively affect the health and safety of the rider if he or she were to ride the amusement device.
  ⟨.permission, "Riders have a responsibility to notify the ride operator of any pre-existing health conditions", (.both (.fact "if he or she were to ride the amusement device") (.fact "that")), .no, "negatively affect the health and safety of the rider", [], (.fact "negatively affect the health and safety of the rider"), .review, 256978⟩
]
def art14428 : Article := ⟨14428,"520 CMR 5.03",art14428p0⟩

-- Check artificial fact patterns against the actual declarations above.
#eval Bench.checkAll #[art14360, art14361, art14362, art14363, art14364, art14365, art14366, art14367, art14368, art14369, art14370, art14371, art14372, art14373, art14374, art14375, art14376, art14377, art14378, art14379, art14380, art14381, art14382, art14383, art14384, art14385, art14386, art14387, art14388, art14389, art14390, art14391, art14392, art14393, art14394, art14395, art14396, art14397, art14398, art14399, art14400, art14401, art14402, art14403, art14404, art14405, art14406, art14407, art14408, art14409, art14410, art14411, art14412, art14413, art14414, art14415, art14416, art14417, art14418, art14419, art14420, art14421, art14422, art14423, art14424, art14425, art14426, art14427, art14428]
