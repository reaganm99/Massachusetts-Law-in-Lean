import Bench
open MADepth
namespace MADepth.Library
set_option maxRecDepth 8000
set_option maxHeartbeats 5000000

-- 520 CMR 5.15 https://www.mass.gov/regulations/520-CMR-500-amusement-devices
def art14440p0 : Array Rule := #[
  -- (1) General Administrative Provisions.
  ⟨.statement, "", .yes, .no, "(1) General Administrative Provisions.", [], (.fact "(1) General Administrative Provisions."), .nonoperative, 258289⟩,
  -- (a) Scope. 520 CMR 5.15(1) establishes general administrative provisions including license and permit issuance, fees, and inspections for business entities operating Climbing Wall Facilities.
  ⟨.purpose, "Scope. 520 CMR 5.15(1)", .yes, .no, "general administrative provisions including license and permit issuance, fees, and inspections for business entities operating Climbing Wall Facilities", [], (.fact "general administrative provisions including license and permit issuance, fees, and inspections for business entities operating Climbing Wall Facilities"), .review, 258290⟩,
  -- 520 CMR 5.15 shall apply to Climbing Wall Facilities that utilize belay systems for fall protection in their normal operation.
  ⟨.construction, "520 CMR 5.15", .yes, .no, "apply to Climbing Wall Facilities that utilize belay systems for fall protection in their normal operation", [], (.fact "apply to Climbing Wall Facilities that utilize belay systems for fall protection in their normal operation"), .review, 258291⟩,
  -- 520 CMR 5.15 shall not apply to structures or devices otherwise covered in 520 CMR 5.00.
  ⟨.exceptionRule, "520 CMR 5.15", .yes, .no, "to structures or devices otherwise covered in 520 CMR 5.00", [], (.fact "to structures or devices otherwise covered in 520 CMR 5.00"), .review, 258292⟩,
  -- (b) Issuance of Annual License and Permits Denials;
  ⟨.statement, "", .yes, .no, "(b) Issuance of Annual License and Permits Denials;", [], (.fact "(b) Issuance of Annual License and Permits Denials;"), .nonoperative, 258293⟩,
  -- Appeals. 1. No person shall manufacture or sell for use in the Commonwealth, operate, arrange for, or cause to be used, any Artificial climbing structure that is not in compliance with 520 CMR 5.15.
  ⟨.duty, "Appeals. 1. No person", .yes, .no, "manufacture or sell for use in the Commonwealth, operate, arrange for, or cause to be used, any Artificial climbing structure that is not in compliance with 520 CMR 5.15", [], (.fact "manufacture or sell for use in the Commonwealth, operate, arrange for, or cause to be used, any Artificial climbing structure that is not in compliance with 520 CMR 5.15"), .review, 258294⟩,
  -- 2. Prior to any owner being licensed to operate in the Commonwealth, the owner shall provide the following documents to the Department: a.
  ⟨.duty, "2. Prior to any owner being licensed to operate in the Commonwealth, the owner", .yes, .no, "provide the following documents to the Department: a", [], (.fact "provide the following documents to the Department: a"), .review, 258295⟩,
  -- Completed application as provided by the Department;
  ⟨.statement, "", .yes, .no, "Completed application as provided by the Department;", [], (.fact "Completed application as provided by the Department;"), .nonoperative, 258296⟩,
  -- b. Required fees in accordance with the fee schedule set forth in 801 CMR 4.02: Fees of Licenses, Permits, and Services to Be Charged by State Agencies;
  ⟨.statement, "", .yes, .no, "b. Required fees in accordance with the fee schedule set forth in 801 CMR 4.02: Fees of Licenses, Permits, and Services to Be Charged by State Agencies;", [], (.fact "b. Required fees in accordance with the fee schedule set forth in 801 CMR 4.02: Fees of Licenses, Permits, and Services to Be Charged by State Agencies;"), .nonoperative, 258297⟩,
  -- c. An inspection report by a certified inspector;
  ⟨.statement, "", .yes, .no, "c. An inspection report by a certified inspector;", [], (.fact "c. An inspection report by a certified inspector;"), .nonoperative, 258298⟩,
  -- d. Certificate of insurance demonstrating compliance with M.G.L. c. 140, § 205A, and 520 CMR 5.15(1)(d);
  ⟨.statement, "", .yes, .no, "d. Certificate of insurance demonstrating compliance with M.G.L. c. 140, § 205A, and 520 CMR 5.15(1)(d);", [], (.fact "d. Certificate of insurance demonstrating compliance with M.G.L. c. 140, § 205A, and 520 CMR 5.15(1)(d);"), .nonoperative, 258299⟩,
  -- e. The name(s) of the Climbing Wall Facility Manager or Managers;
  ⟨.statement, "", .yes, .no, "e. The name(s) of the Climbing Wall Facility Manager or Managers;", [], (.fact "e. The name(s) of the Climbing Wall Facility Manager or Managers;"), .nonoperative, 258300⟩,
  -- f. A list of the Climbing Wall Facility Staff, trained in compliance with the specifications of the original equipment manufacturer;
  ⟨.statement, "", .yes, .no, "f. A list of the Climbing Wall Facility Staff, trained in compliance with the specifications of the original equipment manufacturer;", [], (.fact "f. A list of the Climbing Wall Facility Staff, trained in compliance with the specifications of the original equipment manufacturer;"), .nonoperative, 258301⟩,
  -- g. A completed Criminal Offender Record Information (CORI) Request Form for the owner;
  ⟨.statement, "", .yes, .no, "g. A completed Criminal Offender Record Information (CORI) Request Form for the owner;", [], (.fact "g. A completed Criminal Offender Record Information (CORI) Request Form for the owner;"), .nonoperative, 258302⟩,
  -- h. A criminal history inquiry procedure in accordance with 520 CMR 5.15(2)(i)2.;
  ⟨.statement, "", .yes, .no, "h. A criminal history inquiry procedure in accordance with 520 CMR 5.15(2)(i)2.;", [], (.fact "h. A criminal history inquiry procedure in accordance with 520 CMR 5.15(2)(i)2.;"), .nonoperative, 258303⟩,
  -- i. The name and qualifications of the Qualified Manufacturer Representative (where applicable for acceptance inspections);
  ⟨.statement, "", .yes, .no, "i. The name and qualifications of the Qualified Manufacturer Representative (where applicable for acceptance inspections);", [], (.fact "i. The name and qualifications of the Qualified Manufacturer Representative (where applicable for acceptance inspections);"), .nonoperative, 258304⟩,
  -- j. Floor Plan(s) numbered sequentially beginning with element number 01;
  ⟨.statement, "", .yes, .no, "j. Floor Plan(s) numbered sequentially beginning with element number 01;", [], (.fact "j. Floor Plan(s) numbered sequentially beginning with element number 01;"), .nonoperative, 258305⟩,
  -- and k. Annual attestation of personnel training.
  ⟨.statement, "", .yes, .no, "and k. Annual attestation of personnel training.", [], (.fact "and k. Annual attestation of personnel training."), .nonoperative, 258306⟩,
  -- 3. The owner shall apply for an annual license for each climbing wall facility at least ten days prior to commencing operations each year on a form supplied by the Department.
  ⟨.construction, "3. The owner", .yes, .no, "apply for an annual license for each climbing wall facility at least ten days prior to commencing operations each year on a form supplied by the Department", [⟨"at least ten days",.ge,10,1,"day"⟩], (.fact "apply for an annual license for each climbing wall facility at least ten days prior to commencing operations each year on a form supplied by the Department"), .review, 258307⟩,
  -- An annual license shall be valid for a period of one year provided that insurance coverage is continuous, or until the expiration of the insurance certificate if insurance coverage is not continuous.
  ⟨.construction, "An annual license", (.fact "provided that insurance coverage is continuous, or until the expiration of the insurance certificate if insurance coverage is not continuous"), .no, "be valid for a period of one year", [], (.fact "be valid for a period of one year"), .review, 258308⟩,
  -- 4. Licensure shall be conditioned upon the completion of a CORI inquiry by the Department pursuant to authorization granted by the DCJIS in accordance with M.G.L. c. 6, § 172(b) and (c) and in accordance with the Department’s guidelines for evaluating CORI reports.
  ⟨.duty, "4. Licensure", (.fact "upon the completion of a CORI inquiry by the Department pursuant to authorization granted by the DCJIS in accordance with M.G.L. c. 6, § 172(b) and (c) and in accordance with the Department’s guidelines for evaluating CORI reports"), .no, "be conditioned", [], (.fact "be conditioned"), .review, 258309⟩,
  -- 5. Upon approval, the Department shall issue a license to the owner to operate a Climbing Wall Facility in the Commonwealth and permits for all Artificial Climbing Structures identified in the site plan submitted with the application.
  ⟨.duty, "5. the Department", (.fact "Upon approval"), .no, "issue a license to the owner to operate a Climbing Wall Facility in the Commonwealth and permits for all Artificial Climbing Structures identified in the site plan submitted with the application", [], (.fact "issue a license to the owner to operate a Climbing Wall Facility in the Commonwealth and permits for all Artificial Climbing Structures identified in the site plan submitted with the application"), .review, 258310⟩,
  -- The Department shall assign each climbing wall facility a designated number.
  ⟨.duty, "The Department", .yes, .no, "assign each climbing wall facility a designated number", [], (.fact "assign each climbing wall facility a designated number"), .draft, 258311⟩,
  -- 6. No Climbing Wall Facility shall be operated without a valid annual license.
  ⟨.duty, "6. No Climbing Wall Facility", .yes, .no, "be operated without a valid annual license", [], (.fact "be operated without a valid annual license"), .review, 258312⟩
]
def art14440p1 : Array Rule := #[
  -- 7. Denial; Appeals. The Commissioner may refuse to issue a license to an applicant based on the following grounds: a.
  ⟨.permission, "7. Denial; Appeals. The Commissioner", .yes, .no, "refuse to issue a license to an applicant based on the following grounds: a", [], (.fact "refuse to issue a license to an applicant based on the following grounds: a"), .review, 258313⟩,
  -- Submittal of an incomplete application or submittal of an application on a form not authorized by the Department;
  ⟨.statement, "", .yes, .no, "Submittal of an incomplete application or submittal of an application on a form not authorized by the Department;", [], (.fact "Submittal of an incomplete application or submittal of an application on a form not authorized by the Department;"), .nonoperative, 258314⟩,
  -- b. Failure to submit a criminal history inquiry procedure;
  ⟨.statement, "", .yes, .no, "b. Failure to submit a criminal history inquiry procedure;", [], (.fact "b. Failure to submit a criminal history inquiry procedure;"), .nonoperative, 258315⟩,
  -- c. Failure to submit required fees;
  ⟨.statement, "", .yes, .no, "c. Failure to submit required fees;", [], (.fact "c. Failure to submit required fees;"), .nonoperative, 258316⟩,
  -- d. Knowingly submitting false, invalid, incorrect or fraudulent information;
  ⟨.statement, "", .yes, .no, "d. Knowingly submitting false, invalid, incorrect or fraudulent information;", [], (.fact "d. Knowingly submitting false, invalid, incorrect or fraudulent information;"), .nonoperative, 258317⟩,
  -- e. Failure to submit a CORI Request Form;
  ⟨.statement, "", .yes, .no, "e. Failure to submit a CORI Request Form;", [], (.fact "e. Failure to submit a CORI Request Form;"), .nonoperative, 258318⟩,
  -- f. If at the time of application, the applicant is under investigation by the Department or other law enforcement agency in connection with the operation of Climbing Wall Facilities;
  ⟨.statement, "", .yes, .no, "f. If at the time of application, the applicant is under investigation by the Department or other law enforcement agency in connection with the operation of Climbing Wall Facilities;", [], (.fact "f. If at the time of application, the applicant is under investigation by the Department or other law enforcement agency in connection with the operation of Climbing Wall Facilities;"), .nonoperative, 258319⟩,
  -- g. If the Commissioner finds that the applicant does not possess the integrity and general fitness to operate Climbing Wall Facilities in a responsible manner and in the public interest consistent with 520 CMR 5.00 or M.G.L. c. 140, § 205A.
  ⟨.statement, "", .yes, .no, "g. If the Commissioner finds that the applicant does not possess the integrity and general fitness to operate Climbing Wall Facilities in a responsible manner and in the public interest consistent with 520 CMR 5.00 or M.G.L. c. 140, § 205A.", [], (.fact "g. If the Commissioner finds that the applicant does not possess the integrity and general fitness to operate Climbing Wall Facilities in a responsible manner and in the public interest consistent with 520 CMR 5.00 or M.G.L. c. 140, § 205A."), .nonoperative, 258320⟩,
  -- 8. If the Commissioner refuses to issue a license, he shall notify the applicant in writing, setting forth the reasons for the denial.
  ⟨.duty, "8. he", (.fact "If the Commissioner refuses to issue a license"), .no, "notify the applicant in writing, setting forth the reasons for the denial", [], (.fact "notify the applicant in writing, setting forth the reasons for the denial"), .review, 258321⟩,
  -- Within 21 days of receipt of the denial, the applicant may make written demand upon the Commissioner for a hearing before the Commissioner or his designee to determine the reasonableness of the Commissioner’s action.
  ⟨.permission, "the applicant", (.both (.fact "Within 21 days of receipt of the denial") (.fact "upon the Commissioner for a hearing before the Commissioner or his designee to determine the reasonableness of the Commissioner’s action")), .no, "make written demand", [⟨"Within 21 days",.le,21,1,"day"⟩], (.fact "make written demand"), .review, 258322⟩,
  -- The hearing shall be held promptly and in accordance with M.G.L. c. 30A and 801 CMR 1.02.
  ⟨.duty, "The hearing", .yes, .no, "be held promptly and in accordance with M.G.L. c. 30A and 801 CMR 1.02", [], (.fact "be held promptly and in accordance with M.G.L. c. 30A and 801 CMR 1.02"), .review, 258323⟩,
  -- 9. If, after a hearing, the Commissioner denies the issuance of the license, he shall notify the applicant in writing.
  ⟨.duty, "9. after a hearing, the Commissioner denies the issuance of the license, he", (.fact "If"), .no, "notify the applicant in writing", [], (.fact "notify the applicant in writing"), .review, 258324⟩,
  -- Such notice shall be sent by certified mail and first class mail and shall contain the reasons supporting the denial.
  ⟨.duty, "Such notice", .yes, .no, "be sent by certified mail and first class mail and shall contain the reasons supporting the denial", [], (.both (.fact "be sent by certified mail and first class mail") (.fact "contain the reasons supporting the denial")), .review, 258325⟩,
  -- Within 30 days after receipt of the notice, the applicant may appeal such denial to Superior Court in accordance with M.G.L. c. 30A, § 14.
  ⟨.permission, "the applicant", (.fact "Within 30 days after receipt of the notice"), .no, "appeal such denial to Superior Court in accordance with M.G.L. c. 30A, § 14", [⟨"Within 30 days",.le,30,1,"day"⟩], (.fact "appeal such denial to Superior Court in accordance with M.G.L. c. 30A, § 14"), .review, 258326⟩,
  -- (c) Fees. A fee shall be paid by the applicant for the Climbing Wall Facility or Facilities listed in the application in accordance with the fee schedule as set forth in 801 CMR 4.02.
  ⟨.duty, "Fees. A fee", .yes, .no, "be paid by the applicant for the Climbing Wall Facility or Facilities listed in the application in accordance with the fee schedule as set forth in 801 CMR 4.02", [], (.fact "be paid by the applicant for the Climbing Wall Facility or Facilities listed in the application in accordance with the fee schedule as set forth in 801 CMR 4.02"), .review, 258327⟩,
  -- (d) Insurance Requirements. 1. The owner of a Climbing Wall Facility shall furnish proof that all individual artificial climbing structures that comprise the Climbing Wall Facility are insured and shall further furnish proof of financial responsibility to satisfy claims for damages on account of any physical injury or property damage suffered by any person during the authorized use of the Climbing Wall Facility.
  ⟨.duty, "Insurance Requirements. 1. The owner of a Climbing Wall Facility", .yes, .no, "furnish proof that all individual artificial climbing structures that comprise the Climbing Wall Facility are insured and shall further furnish proof of financial responsibility to satisfy claims for damages on account of any physical injury or property damage suffered by any person during the authorized use of the Climbing Wall Facility", [], (.both (.fact "furnish proof that all individual artificial climbing structures that comprise the Climbing Wall Facility are insured") (.fact "further furnish proof of financial responsibility to satisfy claims for damages on account of any physical injury or property damage suffered by any person during the authorized use of the Climbing Wall Facility")), .review, 258328⟩,
  -- Proof of financial responsibility shall be furnished by way of commercial general liability insurance, or, in the case of self-insured entities, the pecuniary equivalent as approved by the Commissioner.
  ⟨.duty, "Proof of financial responsibility", .yes, .no, "be furnished by way of commercial general liability insurance, or, in the case of self-insured entities, the pecuniary equivalent as approved by the Commissioner", [], (.fact "be furnished by way of commercial general liability insurance, or, in the case of self-insured entities, the pecuniary equivalent as approved by the Commissioner"), .review, 258329⟩,
  -- Owners shall indicate coverage, in the minimum amount of $1,000,000 per occurrence limit with a $2,000,000 general aggregate limit, or the statutory limit, written on an occurrence form, a bond, or other substantially equivalent proof approved by the Commissioner.
  ⟨.duty, "Owners", .yes, .no, "indicate coverage, in the minimum amount of $1,000,000 per occurrence limit with a $2,000,000 general aggregate limit, or the statutory limit, written on an occurrence form, a bond, or other substantially equivalent proof approved by the Commissioner", [], (.fact "indicate coverage, in the minimum amount of $1,000,000 per occurrence limit with a $2,000,000 general aggregate limit, or the statutory limit, written on an occurrence form, a bond, or other substantially equivalent proof approved by the Commissioner"), .review, 258330⟩,
  -- 2. Certified Inspectors shall also furnish proof of general liability insurance in the minimum amount of $1,000,000 per occurrence limit written on an occurrence form or other substantially equivalent proof approved by the Commissioner, not later than ten days prior to the operation of the Climbing Wall Facility. a.
  ⟨.duty, "2. Certified Inspectors", .yes, .no, "also furnish proof of general liability insurance in the minimum amount of $1,000,000 per occurrence limit written on an occurrence form or other substantially equivalent proof approved by the Commissioner, not later than ten days prior to the operation of the Climbing Wall Facility. a", [⟨"not later than ten days",.le,10,1,"day"⟩], (.fact "also furnish proof of general liability insurance in the minimum amount of $1,000,000 per occurrence limit written on an occurrence form or other substantially equivalent proof approved by the Commissioner, not later than ten days prior to the operation of the Climbing Wall Facility. a"), .review, 258331⟩,
  -- Certified inspectors shall notify the Department within 14 days of changes in general liability insurance coverage, including but not limited to cancellation of the policy for which proof was previously provided to the Department. b.
  ⟨.duty, "Certified inspectors", .yes, .no, "notify the Department within 14 days of changes in general liability insurance coverage, including but not limited to cancellation of the policy for which proof was previously provided to the Department. b", [⟨"within 14 days",.le,14,1,"day"⟩], (.both (.fact "notify the Department") (.quantity "elapsed | within 14 days of changes in general liability insurance coverage, including but not limited to cancellation of the policy for which proof was previously provided to the Department. b" ⟨"within 14 days",.le,14,1,"day"⟩)), .review, 258332⟩,
  -- Certified inspectors shall provide proof of insurance to the Department upon obtaining general liability coverage that varies in any way from the proof originally provided to the Department for initial certification.
  ⟨.duty, "Certified inspectors", (.fact "upon obtaining general liability coverage that varies in any way from the proof originally provided to the Department for initial certification"), .no, "provide proof of insurance to the Department", [], (.fact "provide proof of insurance to the Department"), .draft, 258333⟩,
  -- Reasons for providing proof of new insurance may include but shall not be limited to relocation and new employment.
  ⟨.permission, "Reasons for providing proof of new insurance", .yes, .no, "include but shall not be limited to relocation and new employment", [], (.fact "include but shall not be limited to relocation and new employment"), .review, 258334⟩,
  -- (e) State Identification Numbers. 1.
  ⟨.statement, "", .yes, .no, "(e) State Identification Numbers. 1.", [], (.fact "(e) State Identification Numbers. 1."), .nonoperative, 258335⟩,
  -- Each Climbing Wall Facility shall be identified using a number issued by the Department and posted in each facility.
  ⟨.duty, "Each Climbing Wall Facility", .yes, .no, "be identified using a number issued by the Department and posted in each facility", [], (.fact "be identified using a number issued by the Department and posted in each facility"), .review, 258336⟩
]
def art14440p2 : Array Rule := #[
  -- 2. When a Climbing Wall Facility is approved, the Department shall assign a USID number to each Climbing Wall Facility to identify to the public that the facility conforms to the requirements for licensing.
  ⟨.duty, "2. the Department", (.fact "When a Climbing Wall Facility is approved"), .no, "assign a USID number to each Climbing Wall Facility to identify to the public that the facility conforms to the requirements for licensing", [], (.fact "assign a USID number to each Climbing Wall Facility to identify to the public that the facility conforms to the requirements for licensing"), .review, 258337⟩,
  -- 3. New Climbing Wall Facilities that do not have a Department-issued number shall receive such number upon application for the annual license along with other documentation required by 520 CMR 5.00.
  ⟨.duty, "3. New Climbing Wall Facilities", (.both (.fact "upon application for the annual license along with other documentation required by 520 CMR 5.00") (.fact "that do not have a Department-issued number")), .no, "receive such number", [], (.fact "receive such number"), .review, 258338⟩,
  -- 4. The Climbing Wall Facility's USID number shall be visibly displayed at the facility.
  ⟨.duty, "4. The Climbing Wall Facility's USID number", .yes, .no, "be visibly displayed at the facility", [], (.fact "be visibly displayed at the facility"), .review, 258339⟩,
  -- (f) Inspector and Police Admission to Grounds.
  ⟨.statement, "", .yes, .no, "(f) Inspector and Police Admission to Grounds.", [], (.fact "(f) Inspector and Police Admission to Grounds."), .nonoperative, 258340⟩,
  -- As a condition of the license, owners shall grant unlimited access to any law enforcement officers, fire officials, or inspector(s) of the Department to the grounds and facilities covered by 520 CMR 5.15 in the performance of their duties.
  ⟨.duty, "As a condition of the license, owners", .yes, .no, "grant unlimited access to any law enforcement officers, fire officials, or inspector(s) of the Department to the grounds and facilities covered by 520 CMR 5.15 in the performance of their duties", [], (.fact "grant unlimited access to any law enforcement officers, fire officials, or inspector(s) of the Department to the grounds and facilities covered by 520 CMR 5.15 in the performance of their duties"), .review, 258341⟩,
  -- (g) Inspections. All climbing wall facilities shall be inspected annually by a certified inspector.
  ⟨.duty, "Inspections. All climbing wall facilities", .yes, .no, "be inspected annually by a certified inspector", [], (.fact "be inspected annually by a certified inspector"), .review, 258342⟩,
  -- 1. The inspection shall include all components and procedures specified by the manufacturer of the artificial climbing structure and shall conform to manufacturer specifications.
  ⟨.inclusion, "1. The inspection", .yes, .no, "all components and procedures specified by the manufacturer of the artificial climbing structure and shall conform to manufacturer specifications", [], (.fact "all components and procedures specified by the manufacturer of the artificial climbing structure and shall conform to manufacturer specifications"), .review, 258343⟩,
  -- 2. Inspection by the Certified Inspector. a.
  ⟨.statement, "", .yes, .no, "2. Inspection by the Certified Inspector. a.", [], (.fact "2. Inspection by the Certified Inspector. a."), .nonoperative, 258344⟩,
  -- All fixed ACS shall be inspected by a certified inspector prior to being allowed to operate in the Commonwealth. b.
  ⟨.duty, "All fixed ACS", .yes, .no, "be inspected by a certified inspector prior to being allowed to operate in the Commonwealth. b", [], (.fact "be inspected by a certified inspector prior to being allowed to operate in the Commonwealth. b"), .review, 258345⟩,
  -- All automatic belay devices shall be inspected by a certified inspector annually.
  ⟨.duty, "All automatic belay devices", .yes, .no, "be inspected by a certified inspector annually", [], (.fact "be inspected by a certified inspector annually"), .review, 258346⟩,
  -- The inspection shall include all components and procedures specified by the manufacturer or per manufacturer's specifications and verified as inspected by the Qualified Manufacturer's Representative. c. The certified inspector shall review all pertinent manufacturer bulletins and/or technical notices and will note in the inspection report if required manufacturer specified repairs, modifications, or maintenance requirements have not been met. d.
  ⟨.inclusion, "The inspection", (.fact "if required manufacturer specified repairs, modifications, or maintenance requirements have not been met. d"), .no, "all components and procedures specified by the manufacturer or per manufacturer's specifications and verified as inspected by the Qualified Manufacturer's Representative. c. The certified inspector shall review all pertinent manufacturer bulletins and/or technical notices and will note in the inspection report", [], (.fact "all components and procedures specified by the manufacturer or per manufacturer's specifications and verified as inspected by the Qualified Manufacturer's Representative. c. The certified inspector shall review all pertinent manufacturer bulletins and/or technical notices and will note in the inspection report"), .review, 258347⟩,
  -- The certified inspector shall review the record of all periodic inspections, maintenance, and repairs for the previous year including the Maintenance Repair Log and Daily Equipment Inspection Log to ensure that all routine inspections, maintenance, and repairs have been performed. e.
  ⟨.duty, "The certified inspector", .yes, .no, "review the record of all periodic inspections, maintenance, and repairs for the previous year including the Maintenance Repair Log and Daily Equipment Inspection Log to ensure that all routine inspections, maintenance, and repairs have been performed. e", [], (.fact "review the record of all periodic inspections, maintenance, and repairs for the previous year including the Maintenance Repair Log and Daily Equipment Inspection Log to ensure that all routine inspections, maintenance, and repairs have been performed. e"), .review, 258348⟩,
  -- The certified inspector shall review the operations manual to ensure that minimally acceptable operational standards, policies, and procedures, are in place.
  ⟨.duty, "The certified inspector", .yes, .no, "review the operations manual to ensure that minimally acceptable operational standards, policies, and procedures, are in place", [], (.fact "review the operations manual to ensure that minimally acceptable operational standards, policies, and procedures, are in place"), .review, 258349⟩,
  -- Standards of operation, policies, and procedures shall be in accordance with 520 CMR 5.15 or equivalent standards, as approved by the Commissioner. f.
  ⟨.duty, "Standards of operation, policies, and procedures", .yes, .no, "be in accordance with 520 CMR 5.15 or equivalent standards, as approved by the Commissioner. f", [], (.fact "be in accordance with 520 CMR 5.15 or equivalent standards, as approved by the Commissioner. f"), .review, 258350⟩,
  -- The certified inspector will document, both in report form and photographs, any unusual issue that may be discovered and shall notify the owner of the issue immediately. g.
  ⟨.permission, "The certified inspector will document, both in report form and photographs, any unusual issue", (.fact "that"), .no, "be discovered and shall notify the owner of the issue immediately. g", [], (.fact "be discovered and shall notify the owner of the issue immediately. g"), .review, 258351⟩,
  -- Upon completion of the inspection, the certified inspector shall document any and all findings that require attention as per the manufacturer, as well as any areas that are of concern or in need of further observation.
  ⟨.duty, "the certified inspector", (.fact "Upon completion of the inspection"), .no, "document any and all findings that require attention as per the manufacturer, as well as any areas that are of concern or in need of further observation", [], (.fact "document any and all findings that require attention as per the manufacturer, as well as any areas that are of concern or in need of further observation"), .review, 258352⟩,
  -- This information shall be presented in a report to the owner. h.
  ⟨.duty, "This information", .yes, .no, "be presented in a report to the owner. h", [], (.fact "be presented in a report to the owner. h"), .review, 258353⟩,
  -- Issues directly affecting the safety and integrity of the artificial climbing structure shall be corrected promptly.
  ⟨.duty, "Issues directly affecting the safety and integrity of the artificial climbing structure", .yes, .no, "be corrected promptly", [], (.fact "be corrected promptly"), .review, 258354⟩,
  -- The certified inspector shall not allow any fixed artificial climbing structure, or component of the artificial climbing structure, to pass inspection until the issues are abated or resolved. i.
  ⟨.ban, "The certified inspector", .yes, .no, "allow any fixed artificial climbing structure, or component of the artificial climbing structure, to pass inspection until the issues are abated or resolved. i", [], (.fact "allow any fixed artificial climbing structure, or component of the artificial climbing structure, to pass inspection until the issues are abated or resolved. i"), .review, 258355⟩,
  -- The owner shall submit the Certified Inspector's report to the Department along with a completed Climbing Wall Inspection Summary form provided by the Department.
  ⟨.duty, "The owner", .yes, .no, "submit the Certified Inspector's report to the Department along with a completed Climbing Wall Inspection Summary form provided by the Department", [], (.fact "submit the Certified Inspector's report to the Department along with a completed Climbing Wall Inspection Summary form provided by the Department"), .draft, 258356⟩,
  -- This form shall: i. Identify items found to be out of compliance that could not be appropriately abated or resolved on site;
  ⟨.duty, "This form", .yes, .no, "i. Identify items found to be out of compliance that could not be appropriately abated or resolved on site", [], (.fact "i. Identify items found to be out of compliance that could not be appropriately abated or resolved on site"), .review, 258357⟩,
  -- ii. Document a review of the following records:
  ⟨.statement, "", .yes, .no, "ii. Document a review of the following records:", [], (.fact "ii. Document a review of the following records:"), .nonoperative, 258358⟩,
  -- (i) Daily Equipment Inspection Logs;
  ⟨.statement, "", .yes, .no, "(i) Daily Equipment Inspection Logs;", [], (.fact "(i) Daily Equipment Inspection Logs;"), .nonoperative, 258359⟩,
  -- (ii) Staff Training Plan; and (iii) the Climbing Wall Operating Manual. iii.
  ⟨.statement, "", .yes, .no, "(ii) Staff Training Plan; and (iii) the Climbing Wall Operating Manual. iii.", [], (.fact "(ii) Staff Training Plan; and (iii) the Climbing Wall Operating Manual. iii."), .nonoperative, 258360⟩
]
def art14440p3 : Array Rule := #[
  -- Identify any further corrective actions that may be required;
  ⟨.permission, "Identify any further corrective actions", (.fact "that"), .no, "be required", [], (.fact "be required"), .review, 258361⟩,
  -- iv. Include the date of inspection, name of inspector, and Massachusetts Certificate of Competency License Number of the certified inspector printed legibly.
  ⟨.inclusion, "iv", .yes, .no, "the date of inspection, name of inspector, and Massachusetts Certificate of Competency License Number of the certified inspector printed legibly", [], (.fact "the date of inspection, name of inspector, and Massachusetts Certificate of Competency License Number of the certified inspector printed legibly"), .review, 258362⟩,
  -- (h) Acceptance Inspection. 1. An acceptance inspection shall be performed on all newly constructed fixed ACS which are built in the Commonwealth for the first time.
  ⟨.duty, "Acceptance Inspection. 1. An acceptance inspection", .yes, .no, "be performed on all newly constructed fixed ACS which are built in the Commonwealth for the first time", [], (.fact "be performed on all newly constructed fixed ACS which are built in the Commonwealth for the first time"), .review, 258363⟩,
  -- The acceptance inspection shall be performed by a certified inspector, or a qualified manufacturer’s representative.
  ⟨.duty, "The acceptance inspection", .yes, .no, "be performed by a certified inspector, or a qualified manufacturer’s representative", [], (.fact "be performed by a certified inspector, or a qualified manufacturer’s representative"), .review, 258364⟩,
  -- The inspection shall be performed in accordance with the requirements of 520 CMR 5.15(1)(g)2. before the fixed artificial climbing structure may operate.
  ⟨.duty, "The inspection", .yes, .no, "be performed in accordance with the requirements of 520 CMR 5.15(1)(g)2. before the fixed artificial climbing structure may operate", [], (.fact "be performed in accordance with the requirements of 520 CMR 5.15(1)(g)2. before the fixed artificial climbing structure may operate"), .review, 258365⟩,
  -- (i) Inspections by the State Inspector.
  ⟨.statement, "", .yes, .no, "(i) Inspections by the State Inspector.", [], (.fact "(i) Inspections by the State Inspector."), .nonoperative, 258366⟩,
  -- 1. All fixed artificial climbing structures, and associated equipment, may be inspected by a state inspector.
  ⟨.permission, "1. All fixed artificial climbing structures, and associated equipment", .yes, .no, "be inspected by a state inspector", [], (.fact "be inspected by a state inspector"), .review, 258367⟩,
  -- The Department may charge a fee for inspections in accordance with the fee schedule set forth in 801 CMR 4.02.
  ⟨.permission, "The Department", .yes, .no, "charge a fee for inspections in accordance with the fee schedule set forth in 801 CMR 4.02", [], (.fact "charge a fee for inspections in accordance with the fee schedule set forth in 801 CMR 4.02"), .review, 258368⟩,
  -- 2. The general safety inspection for all fixed artificial climbing structures shall include: a.
  ⟨.inclusion, "2. The general safety inspection for all fixed artificial climbing structures", .yes, .no, "a", [], (.fact "a"), .review, 258369⟩,
  -- A review of any maintenance records;
  ⟨.statement, "", .yes, .no, "A review of any maintenance records;", [], (.fact "A review of any maintenance records;"), .nonoperative, 258370⟩,
  -- b. A review of Daily Equipment Inspection Logs;
  ⟨.statement, "", .yes, .no, "b. A review of Daily Equipment Inspection Logs;", [], (.fact "b. A review of Daily Equipment Inspection Logs;"), .nonoperative, 258371⟩,
  -- c. A review of the Staff Training Plan;
  ⟨.statement, "", .yes, .no, "c. A review of the Staff Training Plan;", [], (.fact "c. A review of the Staff Training Plan;"), .nonoperative, 258372⟩,
  -- d. A review of the Climbing Wall Operating Manual;
  ⟨.statement, "", .yes, .no, "d. A review of the Climbing Wall Operating Manual;", [], (.fact "d. A review of the Climbing Wall Operating Manual;"), .nonoperative, 258373⟩,
  -- e. A visual inspection of the fixed artificial climbing structure;
  ⟨.statement, "", .yes, .no, "e. A visual inspection of the fixed artificial climbing structure;", [], (.fact "e. A visual inspection of the fixed artificial climbing structure;"), .nonoperative, 258374⟩,
  -- f. A visual inspection of anchor points and belay systems;
  ⟨.statement, "", .yes, .no, "f. A visual inspection of anchor points and belay systems;", [], (.fact "f. A visual inspection of anchor points and belay systems;"), .nonoperative, 258375⟩,
  -- g. A visual inspection of climbing equipment;
  ⟨.statement, "", .yes, .no, "g. A visual inspection of climbing equipment;", [], (.fact "g. A visual inspection of climbing equipment;"), .nonoperative, 258376⟩,
  -- and h. A visual inspection for obvious signs of damage, or excessive wear.
  ⟨.statement, "", .yes, .no, "and h. A visual inspection for obvious signs of damage, or excessive wear.", [], (.fact "and h. A visual inspection for obvious signs of damage, or excessive wear."), .nonoperative, 258377⟩,
  -- 3. The state inspector shall document any issues of concern and immediately notify the owner, or his or her representative, of such concerns.
  ⟨.duty, "3. The state inspector", .yes, .no, "document any issues of concern and immediately notify the owner, or his or her representative, of such concerns", [], (.fact "document any issues of concern and immediately notify the owner, or his or her representative, of such concerns"), .review, 258378⟩,
  -- Issues directly affecting the safety and integrity of the fixed artificial climbing structure shall be immediately addressed.
  ⟨.duty, "Issues directly affecting the safety and integrity of the fixed artificial climbing structure", .yes, .no, "be immediately addressed", [], (.fact "be immediately addressed"), .review, 258379⟩,
  -- Upon completion of the inspection, the state inspector shall provide the owner, or his or her representative, with a written inspection report.
  ⟨.duty, "the state inspector", (.fact "Upon completion of the inspection"), .no, "provide the owner, or his or her representative, with a written inspection report", [], (.fact "provide the owner, or his or her representative, with a written inspection report"), .review, 258380⟩,
  -- If an artificial climbing structure, component of an artificial climbing structure or associated equipment is not certified at the time of inspection, the state inspector performing the inspection shall state on the inspection report whether a re-inspection is required after the violation has been resolved.
  ⟨.duty, "component of an artificial climbing structure or associated equipment is not certified at the time of inspection, the state inspector performing the inspection", (.fact "If an artificial climbing structure"), .no, "state on the inspection report whether a re-inspection is required after the violation has been resolved", [], (.fact "state on the inspection report whether a re-inspection is required after the violation has been resolved"), .review, 258381⟩,
  -- 4. The Department may charge a fee for re-inspection in accordance with the fee schedule set forth in 801 CMR 4.02.
  ⟨.permission, "4. The Department", .yes, .no, "charge a fee for re-inspection in accordance with the fee schedule set forth in 801 CMR 4.02", [], (.fact "charge a fee for re-inspection in accordance with the fee schedule set forth in 801 CMR 4.02"), .review, 258382⟩,
  -- 5. Preparation for State Inspection. a.
  ⟨.statement, "", .yes, .no, "5. Preparation for State Inspection. a.", [], (.fact "5. Preparation for State Inspection. a."), .nonoperative, 258383⟩,
  -- The owner shall ensure that the fixed artificial climbing structure is available for the state inspection at the scheduled time.
  ⟨.duty, "The owner", .yes, .no, "ensure that the fixed artificial climbing structure is available for the state inspection at the scheduled time", [], (.fact "ensure that the fixed artificial climbing structure is available for the state inspection at the scheduled time"), .draft, 258384⟩
]
def art14440p4 : Array Rule := #[
  -- If the fixed artificial climbing structure is not available at the scheduled time, it shall be deemed to have failed the inspection. b.
  ⟨.construction, "it", (.fact "If the fixed artificial climbing structure is not available at the scheduled time"), .no, "shall be deemed to have failed the inspection. b", [], (.fact "shall be deemed to have failed the inspection. b"), .review, 258385⟩,
  -- The owner or the owner’s designee shall be available to the State Inspector during the inspection.
  ⟨.duty, "The owner or the owner’s designee", .yes, .no, "be available to the State Inspector during the inspection", [], (.fact "be available to the State Inspector during the inspection"), .review, 258386⟩,
  -- 6. Variance. a. If the owner or manufacturer believes that full compliance with 520 CMR 5.15 is overly burdensome, the owner or manufacturer may apply to the Commissioner for a variance from 520 CMR 5.15.
  ⟨.permission, "6. Variance. a. the owner or manufacturer", (.fact "If the owner or manufacturer believes that full compliance with 520 CMR 5.15 is overly burdensome"), .no, "apply to the Commissioner for a variance from 520 CMR 5.15", [], (.fact "apply to the Commissioner for a variance from 520 CMR 5.15"), .review, 258387⟩,
  -- The burden is on the applicant to demonstrate in writing to the Department that the granting of the variance would not compromise public safety or otherwise undermine the purpose of 520 CMR 5.15.
  ⟨.purpose, "The burden is on the applicant to demonstrate in writing to the Department", (.fact "that the granting of the variance would not compromise public safety or otherwise undermine the"), .no, "520 CMR 5.15", [], (.fact "520 CMR 5.15"), .review, 258388⟩,
  -- Application for a variance shall be made on a form provided by the Department for this purpose shall contain such information as is required by the Department, and shall be signed by the applicant. b.
  ⟨.duty, "Application for a variance", .yes, .no, "be made on a form provided by the Department for this purpose shall contain such information as is required by the Department, and shall be signed by the applicant. b", [], (.fact "be made on a form provided by the Department for this purpose shall contain such information as is required by the Department, and shall be signed by the applicant. b"), .review, 258389⟩,
  -- Upon receipt of an application for a variance, the Commissioner, or his or her designee may: i.
  ⟨.permission, "the Commissioner, or his or her designee", (.fact "Upon receipt of an application for a variance"), .no, "i", [], (.fact "i"), .review, 258390⟩,
  -- Grant the application with whatever conditions are deemed appropriate;
  ⟨.construction, "Grant the application with whatever conditions", .yes, .no, "appropriate", [], (.fact "appropriate"), .review, 258391⟩,
  -- or ii. Deny the application without a hearing;
  ⟨.statement, "", .yes, .no, "or ii. Deny the application without a hearing;", [], (.fact "or ii. Deny the application without a hearing;"), .nonoperative, 258392⟩,
  -- c. Any person aggrieved by this decision may file a request for an adjudicatory hearing with the Department within 30 days of receipt of the decision.
  ⟨.permission, "c. Any person aggrieved by this decision", .yes, .no, "file a request for an adjudicatory hearing with the Department within 30 days of receipt of the decision", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "file a request for an adjudicatory hearing with the Department within 30 days of receipt of the decision"), .review, 258393⟩,
  -- All adjudicatory hearings shall be held in accordance with the provisions of M.G.L. c. 30A and 801 CMR 1.02.
  ⟨.duty, "All adjudicatory hearings", .yes, .no, "be held in accordance with the provisions of M.G.L. c. 30A and 801 CMR 1.02", [], (.fact "be held in accordance with the provisions of M.G.L. c. 30A and 801 CMR 1.02"), .review, 258394⟩,
  -- Any person aggrieved by a decision made after an adjudicatory hearing may appeal to the Superior Court in accordance with M.G.L. c. 30A, § 14.
  ⟨.permission, "Any person aggrieved by a decision made after an adjudicatory hearing", .yes, .no, "appeal to the Superior Court in accordance with M.G.L. c. 30A, § 14", [], (.fact "appeal to the Superior Court in accordance with M.G.L. c. 30A, § 14"), .draft, 258395⟩,
  -- (2) Owner Responsibility. (a) Scope.
  ⟨.statement, "", .yes, .no, "(2) Owner Responsibility. (a) Scope.", [], (.fact "(2) Owner Responsibility. (a) Scope."), .nonoperative, 258396⟩,
  -- 520 CMR 5.15(2) establishes the responsibilities of owners of Climbing Wall Facilities regarding the appropriate operation and maintenance of such facilities.
  ⟨.purpose, "520 CMR 5.15(2)", .yes, .no, "the responsibilities of owners of Climbing Wall Facilities regarding the appropriate operation and maintenance of such facilities", [], (.fact "the responsibilities of owners of Climbing Wall Facilities regarding the appropriate operation and maintenance of such facilities"), .review, 258397⟩,
  -- (b) Structure and Equipment. 1. The owner shall not install, operate, or allow to be operated, any fixed artificial climbing structure that does not have a valid license and permit issued pursuant to 520 CMR 5.15(1)(b).
  ⟨.ban, "Structure and Equipment. 1. The owner", .yes, .no, "install, operate, or allow to be operated, any fixed artificial climbing structure that does not have a valid license and permit issued pursuant to 520 CMR 5.15(1)(b)", [], (.fact "install, operate, or allow to be operated, any fixed artificial climbing structure that does not have a valid license and permit issued pursuant to 520 CMR 5.15(1)(b)"), .review, 258398⟩,
  -- 2. The fixed artificial climbing structure shall be maintained in accordance with 520 CMR 5.15.
  ⟨.duty, "2. The fixed artificial climbing structure", .yes, .no, "be maintained in accordance with 520 CMR 5.15", [], (.fact "be maintained in accordance with 520 CMR 5.15"), .review, 258399⟩,
  -- 3. The fixed artificial climbing structure shall be maintained and operated in accordance with the manufacturer’s operating manual.
  ⟨.duty, "3. The fixed artificial climbing structure", .yes, .no, "be maintained and operated in accordance with the manufacturer’s operating manual", [], (.fact "be maintained and operated in accordance with the manufacturer’s operating manual"), .review, 258400⟩,
  -- 4. All personal protective equipment owned by the facility, including but not limited to: ropes, harnesses, carabiners, belay devices, and slings, shall be inspected, maintained, and used in accordance with the manufacturer’s instructions.
  ⟨.duty, "4. All personal protective equipment owned by the facility, including but not limited to: ropes, harnesses, carabiners, belay devices, and slings", .yes, .no, "be inspected, maintained, and used in accordance with the manufacturer’s instructions", [], (.fact "be inspected, maintained, and used in accordance with the manufacturer’s instructions"), .review, 258401⟩,
  -- (c) Training. 1. The owner shall maintain a Staff Training Plan that identifies and addresses the minimum operational requirements of the Climbing Wall Facility.
  ⟨.duty, "Training. 1. The owner", .yes, .no, "maintain a Staff Training Plan that identifies and addresses the minimum operational requirements of the Climbing Wall Facility", [], (.fact "maintain a Staff Training Plan that identifies and addresses the minimum operational requirements of the Climbing Wall Facility"), .review, 258402⟩,
  -- 2. The owner shall annually attest employees have received an annual skill assessment that shall be documented in the Staff Training Plan.
  ⟨.duty, "2. The owner", .yes, .no, "annually attest employees have received an annual skill assessment that shall be documented in the Staff Training Plan", [], (.fact "annually attest employees have received an annual skill assessment that shall be documented in the Staff Training Plan"), .review, 258403⟩,
  -- 3. The owner shall ensure that all employees are qualified to operate the fixed artificial climbing structure according to the ACS manufacturer’s instructions as described in the manufacturer’s operating manual, climbing equipment manufacturers’ instructions, commonly accepted climbing practices, and Climbing Wall Association standards.
  ⟨.duty, "3. The owner", .yes, .no, "ensure that all employees are qualified to operate the fixed artificial climbing structure according to the ACS manufacturer’s instructions as described in the manufacturer’s operating manual, climbing equipment manufacturers’ instructions, commonly accepted climbing practices, and Climbing Wall Association standards", [], (.fact "ensure that all employees are qualified to operate the fixed artificial climbing structure according to the ACS manufacturer’s instructions as described in the manufacturer’s operating manual, climbing equipment manufacturers’ instructions, commonly accepted climbing practices, and Climbing Wall Association standards"), .review, 258404⟩,
  -- 4. The owner shall maintain documentation of training provided under the employee training program, including the date of the training, name of instructor, topics covered, and employee attendees.
  ⟨.duty, "4. The owner", .yes, .no, "maintain documentation of training provided under the employee training program, including the date of the training, name of instructor, topics covered, and employee attendees", [], (.fact "maintain documentation of training provided under the employee training program, including the date of the training, name of instructor, topics covered, and employee attendees"), .review, 258405⟩,
  -- (d) Records. 1. Records shall be maintained by the owner for the life of the fixed artificial climbing structure, unless the artificial climbing structure is transferred to a new owner in accordance with 520 CMR 5.15(2)(l).
  ⟨.duty, "Records. 1. Records", .yes, (.fact "unless the artificial climbing structure is transferred to a new owner in accordance with 520 CMR 5.15(2)(l)"), "be maintained by the owner for the life of the fixed artificial climbing structure", [], (.fact "be maintained by the owner for the life of the fixed artificial climbing structure"), .review, 258406⟩,
  -- 2. Copies of all manufacturer bulletins, technical notices, or manufacturer's recommendations, received by the owner, shall be forwarded to the Department within 30 days of receipt.
  ⟨.duty, "2. Copies of all manufacturer bulletins, technical notices, or manufacturer's recommendations, received by the owner", .yes, .no, "be forwarded to the Department within 30 days of receipt", [⟨"within 30 days",.le,30,1,"day"⟩], (.both (.fact "be forwarded to the Department") (.quantity "elapsed | within 30 days of receipt" ⟨"within 30 days",.le,30,1,"day"⟩)), .review, 258407⟩,
  -- 3. The manufacturer’s operating manual for all fixed artificial climbing structures shall be kept by the owner or facility manager at a designated location and shall be available to the Department upon request.
  ⟨.duty, "3. The manufacturer’s operating manual for all fixed artificial climbing structures", (.fact "upon request"), .no, "be kept by the owner or facility manager at a designated location and shall be available to the Department", [], (.both (.fact "be kept by the owner or facility manager at a designated location") (.fact "be available to the Department")), .review, 258408⟩
]
def art14440p5 : Array Rule := #[
  -- 4. A record of all maintenance, inspections, and tests for all fixed artificial climbing structures shall be documented and shall be available to the Department for the period of one year.
  ⟨.duty, "4. A record of all maintenance, inspections, and tests for all fixed artificial climbing structures", .yes, .no, "be documented and shall be available to the Department for the period of one year", [], (.both (.fact "be documented") (.fact "be available to the Department for the period of one year")), .review, 258409⟩,
  -- 5. A Staff Training Plan and documentation of training performed in accordance with the Staff Training Plan shall be maintained at the business address of the Climbing Wall Facility by the owner and shall include documentation of training including certificates verifying competency in technical skills for each Climbing Wall Facility staff.
  ⟨.duty, "5. A Staff Training Plan and documentation of training performed in accordance with the Staff Training Plan", .yes, .no, "be maintained at the business address of the Climbing Wall Facility by the owner and shall include documentation of training including certificates verifying competency in technical skills for each Climbing Wall Facility staff", [], (.both (.fact "be maintained at the business address of the Climbing Wall Facility by the owner") (.fact "include documentation of training including certificates verifying competency in technical skills for each Climbing Wall Facility staff")), .review, 258410⟩,
  -- Certificates shall be added to the records as new Climbing Wall Facility Staff are employed, trained and deemed competent in technical skills.
  ⟨.duty, "Certificates", .yes, .no, "be added to the records as new Climbing Wall Facility Staff are employed, trained and deemed competent in technical skills", [], (.fact "be added to the records as new Climbing Wall Facility Staff are employed, trained and deemed competent in technical skills"), .review, 258411⟩,
  -- 6. The owner shall provide a Climbing Wall Facility site plan to the Department at the time of application, a copy of which shall also be kept on site.
  ⟨.duty, "6. The owner", .yes, .no, "provide a Climbing Wall Facility site plan to the Department at the time of application, a copy of which shall also be kept on site", [], (.fact "provide a Climbing Wall Facility site plan to the Department at the time of application, a copy of which shall also be kept on site"), .review, 258412⟩,
  -- All site plans shall include element numbers beginning with 01 and continuing sequentially until all elements are numbered.
  ⟨.inclusion, "All site plans", .yes, .no, "element numbers beginning with 01 and continuing sequentially until all elements are numbered", [], (.fact "element numbers beginning with 01 and continuing sequentially until all elements are numbered"), .review, 258413⟩,
  -- 7. The owner shall provide a list of Climbing Wall Facility Staff and an attestation signed by the owner that at the time of licensure the listed individuals have received the training documented in the Staff Training Plan.
  ⟨.duty, "7. The owner", .yes, .no, "provide a list of Climbing Wall Facility Staff and an attestation signed by the owner that at the time of licensure the listed individuals have received the training documented in the Staff Training Plan", [], (.fact "provide a list of Climbing Wall Facility Staff and an attestation signed by the owner that at the time of licensure the listed individuals have received the training documented in the Staff Training Plan"), .review, 258414⟩,
  -- Additional attestations shall be filed promptlybythe owner following the employment and training of anynew Climbing Wall Facility Manager(s) in accordance with the Staff Training Plan.
  ⟨.duty, "Additional attestations", .yes, .no, "be filed promptlybythe owner following the employment and training of anynew Climbing Wall Facility Manager(s) in accordance with the Staff Training Plan", [], (.fact "be filed promptlybythe owner following the employment and training of anynew Climbing Wall Facility Manager(s) in accordance with the Staff Training Plan"), .review, 258415⟩,
  -- (e) Climbing Wall Operating Manual.
  ⟨.statement, "", .yes, .no, "(e) Climbing Wall Operating Manual.", [], (.fact "(e) Climbing Wall Operating Manual."), .nonoperative, 258416⟩,
  -- The owner shall maintain a climbing wall operating manual that addresses standards as adopted by this regulation for the operation of the Climbing Wall Facility.
  ⟨.duty, "The owner", .yes, .no, "maintain a climbing wall operating manual that addresses standards as adopted by this regulation for the operation of the Climbing Wall Facility", [], (.fact "maintain a climbing wall operating manual that addresses standards as adopted by this regulation for the operation of the Climbing Wall Facility"), .draft, 258417⟩,
  -- (f) Maintenance Repair Log. The Climbing Wall Facility Manager or Climbing Wall Facility Staff shall complete a Maintenance Repair Log each time maintenance, or a repair, is performed on the artificial climbing structure.
  ⟨.duty, "Maintenance Repair Log. The Climbing Wall Facility Manager or Climbing Wall Facility Staff", .yes, .no, "complete a Maintenance Repair Log each time maintenance, or a repair, is performed on the artificial climbing structure", [], (.fact "complete a Maintenance Repair Log each time maintenance, or a repair, is performed on the artificial climbing structure"), .review, 258418⟩,
  -- Maintenance does not include route setting.
  ⟨.exclusion, "Maintenance", .yes, .no, "route setting", [], (.fact "route setting"), .review, 258419⟩,
  -- The Maintenance Repair Log shall be signed.
  ⟨.duty, "The Maintenance Repair Log", .yes, .no, "be signed", [], (.fact "be signed"), .review, 258420⟩,
  -- The Maintenance Repair Log shall include: 1. the date;
  ⟨.inclusion, "The Maintenance Repair Log", .yes, .no, "1. the date", [], (.fact "1. the date"), .review, 258421⟩,
  -- 2. the artificial climbing structure or component of the artificial climbing structure on which maintenance or repair was performed;
  ⟨.statement, "", .yes, .no, "2. the artificial climbing structure or component of the artificial climbing structure on which maintenance or repair was performed;", [], (.fact "2. the artificial climbing structure or component of the artificial climbing structure on which maintenance or repair was performed;"), .nonoperative, 258422⟩,
  -- 3. detailed description of any maintenance or repair performed;
  ⟨.statement, "", .yes, .no, "3. detailed description of any maintenance or repair performed;", [], (.fact "3. detailed description of any maintenance or repair performed;"), .nonoperative, 258423⟩,
  -- and 4. the legible name of the person who performed the maintenance and a copy of any licenses or certificates held by such persons.
  ⟨.statement, "", .yes, .no, "and 4. the legible name of the person who performed the maintenance and a copy of any licenses or certificates held by such persons.", [], (.fact "and 4. the legible name of the person who performed the maintenance and a copy of any licenses or certificates held by such persons."), .nonoperative, 258424⟩,
  -- (g) Daily Equipment Inspection Log.
  ⟨.statement, "", .yes, .no, "(g) Daily Equipment Inspection Log.", [], (.fact "(g) Daily Equipment Inspection Log."), .nonoperative, 258425⟩,
  -- 1. A daily inspection of the Climbing Wall Facility shall be performed by Climbing Wall Facility Staff each day before allowing patrons into the facility for the day.
  ⟨.duty, "1. A daily inspection of the Climbing Wall Facility", .yes, .no, "be performed by Climbing Wall Facility Staff each day before allowing patrons into the facility for the day", [], (.fact "be performed by Climbing Wall Facility Staff each day before allowing patrons into the facility for the day"), .review, 258426⟩,
  -- The daily inspection log shall include: a. the date of the inspection;
  ⟨.inclusion, "The daily inspection log", .yes, .no, "a. the date of the inspection", [], (.fact "a. the date of the inspection"), .review, 258427⟩,
  -- b. the facility being inspected; c. a list of all structural components being checked, including but not limited to, a visual inspection of all belay anchors and anchor points;
  ⟨.statement, "", .yes, .no, "b. the facility being inspected; c. a list of all structural components being checked, including but not limited to, a visual inspection of all belay anchors and anchor points;", [], (.fact "b. the facility being inspected; c. a list of all structural components being checked, including but not limited to, a visual inspection of all belay anchors and anchor points;"), .nonoperative, 258428⟩,
  -- d. a list of all climbing equipment checked, including but not limited to, a visual inspection of climbing ropes, carabiners, belay devices, and harnesses;
  ⟨.statement, "", .yes, .no, "d. a list of all climbing equipment checked, including but not limited to, a visual inspection of climbing ropes, carabiners, belay devices, and harnesses;", [], (.fact "d. a list of all climbing equipment checked, including but not limited to, a visual inspection of climbing ropes, carabiners, belay devices, and harnesses;"), .nonoperative, 258429⟩,
  -- and e. the legible name and signature of the person completing the log.
  ⟨.statement, "", .yes, .no, "and e. the legible name and signature of the person completing the log.", [], (.fact "and e. the legible name and signature of the person completing the log."), .nonoperative, 258430⟩,
  -- (h) Itinerary. 1. At least ten days prior to the first date of intended operation of a Climbing Wall Facility, the owner shall submit a complete itinerary to the Department on the form provided by the Department for this purpose.
  ⟨.duty, "Itinerary. 1. At least ten days prior to the first date of intended operation of a Climbing Wall Facility, the owner", .yes, .no, "submit a complete itinerary to the Department on the form provided by the Department for this purpose", [⟨"At least ten days",.ge,10,1,"day"⟩], (.fact "submit a complete itinerary to the Department on the form provided by the Department for this purpose"), .review, 258431⟩,
  -- The itinerary shall: a. be in writing;
  ⟨.duty, "The itinerary", .yes, .no, "a. be in writing", [], (.fact "a. be in writing"), .review, 258432⟩
]
def art14440p6 : Array Rule := #[
  -- b. identify the intended Climbing Wall Facility by the USID number;
  ⟨.statement, "", .yes, .no, "b. identify the intended Climbing Wall Facility by the USID number;", [], (.fact "b. identify the intended Climbing Wall Facility by the USID number;"), .nonoperative, 258433⟩,
  -- c. include requested time and date of inspection;
  ⟨.inclusion, "c", .yes, .no, "requested time and date of inspection", [], (.fact "requested time and date of inspection"), .review, 258434⟩,
  -- d. state the date the facility is scheduled to begin operation;
  ⟨.statement, "", .yes, .no, "d. state the date the facility is scheduled to begin operation;", [], (.fact "d. state the date the facility is scheduled to begin operation;"), .nonoperative, 258435⟩,
  -- and e. state the specific location including the municipality, street and street number, or block and lot.
  ⟨.statement, "", .yes, .no, "and e. state the specific location including the municipality, street and street number, or block and lot.", [], (.fact "and e. state the specific location including the municipality, street and street number, or block and lot."), .nonoperative, 258436⟩,
  -- 2. Owners shall not set up at a location unless they have submitted a proper itinerary for that location.
  ⟨.ban, "2. Owners", .yes, (.fact "unless they have submitted a proper itinerary for that location"), "set up at a location", [], (.fact "set up at a location"), .review, 258437⟩,
  -- Owners shall not rely on or use itineraries of other companies in order to set up at a location.
  ⟨.ban, "Owners", .yes, .no, "rely on or use itineraries of other companies in order to set up at a location", [], (.fact "rely on or use itineraries of other companies in order to set up at a location"), .review, 258438⟩,
  -- Each owner is responsible for submitting a proper and timely itinerary for its climbing facilities.
  ⟨.statement, "", .yes, .no, "Each owner is responsible for submitting a proper and timely itinerary for its climbing facilities.", [], (.fact "Each owner is responsible for submitting a proper and timely itinerary for its climbing facilities."), .nonoperative, 258439⟩,
  -- (i) Criminal History Inquiries. 1.
  ⟨.statement, "", .yes, .no, "(i) Criminal History Inquiries. 1.", [], (.fact "(i) Criminal History Inquiries. 1."), .nonoperative, 258440⟩,
  -- All owners shall submit to a CORI for the Department’s review as a condition of their license.
  ⟨.duty, "All owners", .yes, .no, "submit to a CORI for the Department’s review as a condition of their license", [], (.fact "submit to a CORI for the Department’s review as a condition of their license"), .draft, 258441⟩,
  -- 2. All Owners shall submit for the Department's approval, a criminal history inquiry procedure as a condition of their license.
  ⟨.duty, "2. All Owners", .yes, .no, "submit for the Department's approval, a criminal history inquiry procedure as a condition of their license", [], (.fact "submit for the Department's approval, a criminal history inquiry procedure as a condition of their license"), .review, 258442⟩,
  -- At a minimum, the procedure must include the following provisions: a.
  ⟨.duty, "At a minimum, the procedure", .yes, .no, "include the following provisions: a", [], (.fact "include the following provisions: a"), .review, 258443⟩,
  -- The owner shall conduct a criminal history inquiry on all individuals 18 years of age or older who are currently employed or seeking employment as a Climbing Wall Facility Manager or Climbing Wall Facility Staff pursuant to M.G.L. c. 6, § 172(c). b.
  ⟨.duty, "The owner", .yes, .no, "conduct a criminal history inquiry on all individuals 18 years of age or older who are currently employed or seeking employment as a Climbing Wall Facility Manager or Climbing Wall Facility Staff pursuant to M.G.L. c. 6, § 172(c). b", [], (.fact "conduct a criminal history inquiry on all individuals 18 years of age or older who are currently employed or seeking employment as a Climbing Wall Facility Manager or Climbing Wall Facility Staff pursuant to M.G.L. c. 6, § 172(c). b"), .review, 258444⟩,
  -- The owner will make all reasonable efforts to complete the inquiry prior to making an offer of employment. c. The owner may offer provisional employment to an applicant not to exceed a period of 14 days, provided that the criminal history inquiry has been initiated and that the provisional employee is at all times under the direct supervision of an employee for whom a criminal history inquiry has been completed. d.
  ⟨.permission, "The owner will make all reasonable efforts to complete the inquiry prior to making an offer of employment. c. The owner", (.fact "provided that the criminal history inquiry has been initiated and that the provisional employee is at all times under the direct supervision of an employee for whom a criminal history inquiry has been completed. d"), .no, "offer provisional employment to an applicant not to exceed a period of 14 days", [], (.fact "offer provisional employment to an applicant not to exceed a period of 14 days"), .review, 258445⟩,
  -- The owner will require that each applicant for employment provides consent to a CORI inquiry on a form provided by the DCJIS as part of his or her application for employment. e.
  ⟨.procedure, "The owner", .yes, .no, "require that each applicant for employment provides consent to a CORI inquiry on a form provided by the DCJIS as part of his or her application for employment. e", [], (.fact "require that each applicant for employment provides consent to a CORI inquiry on a form provided by the DCJIS as part of his or her application for employment. e"), .review, 258446⟩,
  -- The owner will inform the applicant that the CORI may be utilized by the owner in the determination of suitability for employment.
  ⟨.permission, "The owner will inform the applicant", (.fact "that the CORI"), .no, "be utilized by the owner in the determination of suitability for employment", [], (.fact "be utilized by the owner in the determination of suitability for employment"), .review, 258447⟩,
  -- The Department may periodically review the records of CORI inquiry requests made by owners to ensure compliance with M.G.L. c. 6, §§ 168 through 175. f.
  ⟨.permission, "The Department", .yes, .no, "periodically review the records of CORI inquiry requests made by owners to ensure compliance with M.G.L. c. 6, §§ 168 through 175. f", [], (.fact "periodically review the records of CORI inquiry requests made by owners to ensure compliance with M.G.L. c. 6, §§ 168 through 175. f"), .draft, 258448⟩,
  -- The signature of the owner or the owner’s designee certifying the licensee’s intent to comply with the provisions included in the criminal history inquiry procedure submitted to the Department.
  ⟨.statement, "", .yes, .no, "The signature of the owner or the owner’s designee certifying the licensee’s intent to comply with the provisions included in the criminal history inquiry procedure submitted to the Department.", [], (.fact "The signature of the owner or the owner’s designee certifying the licensee’s intent to comply with the provisions included in the criminal history inquiry procedure submitted to the Department."), .nonoperative, 258449⟩,
  -- 3. Owners may collect additional criminal offender information on employees for these positions provided that such information is lawfully obtained and that the procedure to collect such information is submitted to and approved by the Department prior to licensure of the owner.
  ⟨.permission, "3. Owners", (.fact "provided that such information is lawfully obtained and that the procedure to collect such information is submitted to and approved by the Department prior to licensure of the owner"), .no, "collect additional criminal offender information on employees for these positions", [], (.fact "collect additional criminal offender information on employees for these positions"), .review, 258450⟩,
  -- 4. Owners shall comply with all terms outlined in the procedures submitted to the Department pursuant to 520 CMR 5.15(2)(i).
  ⟨.duty, "4. Owners", .yes, .no, "comply with all terms outlined in the procedures submitted to the Department pursuant to 520 CMR 5.15(2)(i)", [], (.fact "comply with all terms outlined in the procedures submitted to the Department pursuant to 520 CMR 5.15(2)(i)"), .review, 258451⟩,
  -- (j) Climbing Wall Facility Manager, Staff, and Staff Assistants.
  ⟨.statement, "", .yes, .no, "(j) Climbing Wall Facility Manager, Staff, and Staff Assistants.", [], (.fact "(j) Climbing Wall Facility Manager, Staff, and Staff Assistants."), .nonoperative, 258452⟩,
  -- 1. The owner shall designate at least one person to be a Climbing Wall Facility Manager, to supervise the climbing facility.
  ⟨.duty, "1. The owner", .yes, .no, "designate at least one person to be a Climbing Wall Facility Manager, to supervise the climbing facility", [⟨"at least one person",.ge,1,1,"person"⟩], (.fact "designate at least one person to be a Climbing Wall Facility Manager, to supervise the climbing facility"), .review, 258453⟩,
  -- 2. Climbing Wall Facility Manager qualifications: a.
  ⟨.statement, "", .yes, .no, "2. Climbing Wall Facility Manager qualifications: a.", [], (.fact "2. Climbing Wall Facility Manager qualifications: a."), .nonoperative, 258454⟩,
  -- The person shall be 21 years of age or older;
  ⟨.duty, "The person", .yes, .no, "be 21 years of age or older", [], (.fact "be 21 years of age or older"), .review, 258455⟩,
  -- b. The person shall not supervise any facility while under the influence of drugs or alcohol;
  ⟨.ban, "b. The person", .yes, .no, "supervise any facility while under the influence of drugs or alcohol", [], (.fact "supervise any facility while under the influence of drugs or alcohol"), .review, 258456⟩
]
def art14440p7 : Array Rule := #[
  -- c. The person shall have a thorough knowledge of the operating policies, procedures, and rules of the Climbing Wall Facility;
  ⟨.duty, "c. The person", .yes, .no, "have a thorough knowledge of the operating policies, procedures, and rules of the Climbing Wall Facility", [], (.fact "have a thorough knowledge of the operating policies, procedures, and rules of the Climbing Wall Facility"), .review, 258457⟩,
  -- d. The person shall understand the manufacturer’s instructions for the operation of the fixed ACS and, if applicable, any additional instructions or requirements of the owner;
  ⟨.duty, "d. The person", (.fact "if applicable, any additional instructions or requirements of the owner"), .no, "understand the manufacturer’s instructions for the operation of the fixed ACS and", [], (.fact "understand the manufacturer’s instructions for the operation of the fixed ACS and"), .review, 258458⟩,
  -- e. The person shall understand the equipment manufacturer’s instructions for the use, care, maintenance, and inspection of any associated equipment such as ropes, harnesses, carabiners, belay devices, or automatic belay systems;
  ⟨.duty, "e. The person", .yes, .no, "understand the equipment manufacturer’s instructions for the use, care, maintenance, and inspection of any associated equipment such as ropes, harnesses, carabiners, belay devices, or automatic belay systems", [], (.fact "understand the equipment manufacturer’s instructions for the use, care, maintenance, and inspection of any associated equipment such as ropes, harnesses, carabiners, belay devices, or automatic belay systems"), .review, 258459⟩,
  -- f. The person shall understand the limitations of the fixed ACS, including age, height, weight, loading, or other requirements regarding whom or how many persons may use the artificial climbing structure at a given time;
  ⟨.duty, "f. The person", .yes, .no, "understand the limitations of the fixed ACS, including age, height, weight, loading, or other requirements regarding whom or how many persons may use the artificial climbing structure at a given time", [], (.fact "understand the limitations of the fixed ACS, including age, height, weight, loading, or other requirements regarding whom or how many persons may use the artificial climbing structure at a given time"), .review, 258460⟩,
  -- and g. The person shall understand the owner’s emergency procedures.
  ⟨.duty, "and g. The person", .yes, .no, "understand the owner’s emergency procedures", [], (.fact "understand the owner’s emergency procedures"), .review, 258461⟩,
  -- 3. The owner may designate a person or persons as Climbing Wall Facility Staff to assist the Climbing Wall Facility Manager in the operation of the climbing wall facility.
  ⟨.permission, "3. The owner", .yes, .no, "designate a person or persons as Climbing Wall Facility Staff to assist the Climbing Wall Facility Manager in the operation of the climbing wall facility", [], (.fact "designate a person or persons as Climbing Wall Facility Staff to assist the Climbing Wall Facility Manager in the operation of the climbing wall facility"), .review, 258462⟩,
  -- 4. Climbing Wall Facility Staff qualifications: a.
  ⟨.statement, "", .yes, .no, "4. Climbing Wall Facility Staff qualifications: a.", [], (.fact "4. Climbing Wall Facility Staff qualifications: a."), .nonoperative, 258463⟩,
  -- The person shall be at least 18 years of age;
  ⟨.duty, "The person", .yes, .no, "be at least 18 years of age", [⟨"at least 18 years",.ge,18,1,"year"⟩], (.fact "be at least 18 years of age"), .review, 258464⟩,
  -- b. The person shall understand the manufacturer’s instructions for the operation of the site specific fixed artificial climbing structure and, if applicable, any additional instructions or requirements of the owner;
  ⟨.duty, "b. The person", (.fact "if applicable, any additional instructions or requirements of the owner"), .no, "understand the manufacturer’s instructions for the operation of the site specific fixed artificial climbing structure and", [], (.fact "understand the manufacturer’s instructions for the operation of the site specific fixed artificial climbing structure and"), .review, 258465⟩,
  -- c. The person shall understand the equipment manufacturer’s instructions for the use, care, maintenance, and inspection of any associated equipment such as ropes, harnesses, carabiners, belay devices, or automatic belay systems;
  ⟨.duty, "c. The person", .yes, .no, "understand the equipment manufacturer’s instructions for the use, care, maintenance, and inspection of any associated equipment such as ropes, harnesses, carabiners, belay devices, or automatic belay systems", [], (.fact "understand the equipment manufacturer’s instructions for the use, care, maintenance, and inspection of any associated equipment such as ropes, harnesses, carabiners, belay devices, or automatic belay systems"), .review, 258466⟩,
  -- d. The person shall understand the limitations of the fixed artificial climbing structure, including age, height, weight, loading, or other requirements regarding whom or how many persons may use the artificial climbing structure at a given time;
  ⟨.duty, "d. The person", .yes, .no, "understand the limitations of the fixed artificial climbing structure, including age, height, weight, loading, or other requirements regarding whom or how many persons may use the artificial climbing structure at a given time", [], (.fact "understand the limitations of the fixed artificial climbing structure, including age, height, weight, loading, or other requirements regarding whom or how many persons may use the artificial climbing structure at a given time"), .review, 258467⟩,
  -- and e. The person shall understand the owner/operator’s emergency procedures.
  ⟨.duty, "and e. The person", .yes, .no, "understand the owner/operator’s emergency procedures", [], (.fact "understand the owner/operator’s emergency procedures"), .review, 258468⟩,
  -- 5. The owner may designate a person or persons as Climbing Wall Facility Staff Assistants to assist the Climbing Wall Facility Manager or Climbing Wall Facility Staff.
  ⟨.permission, "5. The owner", .yes, .no, "designate a person or persons as Climbing Wall Facility Staff Assistants to assist the Climbing Wall Facility Manager or Climbing Wall Facility Staff", [], (.fact "designate a person or persons as Climbing Wall Facility Staff Assistants to assist the Climbing Wall Facility Manager or Climbing Wall Facility Staff"), .review, 258469⟩,
  -- 6. Climbing Wall Facility Staff Assistants shall participate in the operation of an Artificial Climbing Wall only while under the direct supervision of the Climbing Wall Facility Manager or the Climbing Wall Facility Staff.
  ⟨.duty, "6. Climbing Wall Facility Staff Assistants", .yes, .no, "participate in the operation of an Artificial Climbing Wall only while under the direct supervision of the Climbing Wall Facility Manager or the Climbing Wall Facility Staff", [], (.fact "participate in the operation of an Artificial Climbing Wall only while under the direct supervision of the Climbing Wall Facility Manager or the Climbing Wall Facility Staff"), .review, 258470⟩,
  -- 7. The owner or Climbing Wall Facility Manager shall ensure that at least one Climbing Wall Facility Staff member is monitoring the facility and the activities on the climbing structure when patrons are present.
  ⟨.duty, "7. The owner or Climbing Wall Facility Manager", (.fact "when patrons are present"), .no, "ensure that at least one Climbing Wall Facility Staff member is monitoring the facility and the activities on the climbing structure", [], (.fact "ensure that at least one Climbing Wall Facility Staff member is monitoring the facility and the activities on the climbing structure"), .review, 258471⟩,
  -- Such Climbing Wall Facility Staff shall enforce the facility's policies, procedures, and rules for climbing activities.
  ⟨.duty, "Such Climbing Wall Facility Staff", .yes, .no, "enforce the facility's policies, procedures, and rules for climbing activities", [], (.fact "enforce the facility's policies, procedures, and rules for climbing activities"), .review, 258472⟩,
  -- 8. All Climbing Wall Facility personnel shall ensure that the number of patrons on the structure does not exceed the manufacturer’s recommendations.
  ⟨.duty, "8. All Climbing Wall Facility personnel", .yes, .no, "ensure that the number of patrons on the structure does not exceed the manufacturer’s recommendations", [], (.fact "ensure that the number of patrons on the structure does not exceed the manufacturer’s recommendations"), .review, 258473⟩,
  -- The owner, Climbing Wall Manager, or Climbing Wall Staff shall reserve the exclusive right to limit the number of patrons on the structure.
  ⟨.duty, "The owner, Climbing Wall Manager, or Climbing Wall Staff", .yes, .no, "reserve the exclusive right to limit the number of patrons on the structure", [], (.fact "reserve the exclusive right to limit the number of patrons on the structure"), .draft, 258474⟩,
  -- 9. The personnel shall reserve the right to order patrons off of the ACS for any reason.
  ⟨.duty, "9. The personnel", .yes, .no, "reserve the right to order patrons off of the ACS for any reason", [], (.fact "reserve the right to order patrons off of the ACS for any reason"), .review, 258475⟩,
  -- (k) Serious Injury /Investigation.
  ⟨.statement, "", .yes, .no, "(k) Serious Injury /Investigation.", [], (.fact "(k) Serious Injury /Investigation."), .nonoperative, 258476⟩,
  -- 1. Notification. Any serious injury or mechanical malfunction at a facility must be reported to the following telephone number 508-820-1444 within one hour from the time that the serious injury or mechanical malfunction occurred or was discovered.
  ⟨.duty, "1. Notification. Any serious injury or mechanical malfunction at a facility", .yes, .no, "be reported to the following telephone number 508-820-1444 within one hour from the time that the serious injury or mechanical malfunction occurred or was discovered", [⟨"within one hour",.le,1,1,"hour"⟩], (.fact "be reported to the following telephone number 508-820-1444 within one hour from the time that the serious injury or mechanical malfunction occurred or was discovered"), .review, 258477⟩,
  -- The artificial climbing structure, component of the artificial climbing structure, or associated equipment shall not be moved from the site of the serious injury until approval is granted by a state inspector.
  ⟨.ban, "The artificial climbing structure, component of the artificial climbing structure, or associated equipment", .yes, .no, "be moved from the site of the serious injury until approval is granted by a state inspector", [], (.fact "be moved from the site of the serious injury until approval is granted by a state inspector"), .review, 258478⟩,
  -- The only exception to this requirement is for preservation of life and property, the removal of injured persons or bodies, or to permit the flow of emergency vehicles.
  ⟨.statement, "", .yes, .no, "The only exception to this requirement is for preservation of life and property, the removal of injured persons or bodies, or to permit the flow of emergency vehicles.", [], (.fact "The only exception to this requirement is for preservation of life and property, the removal of injured persons or bodies, or to permit the flow of emergency vehicles."), .nonoperative, 258479⟩,
  -- The artificial climbing structure and area surrounding the artificial climbing structure shall not be disturbed, cleaned, or altered in any way that will impede the investigation.
  ⟨.ban, "The artificial climbing structure and area surrounding the artificial climbing structure", .yes, .no, "be disturbed, cleaned, or altered in any way that will impede the investigation", [], (.fact "be disturbed, cleaned, or altered in any way that will impede the investigation"), .review, 258480⟩
]
def art14440p8 : Array Rule := #[
  -- The Department shall investigate the incident pursuant to M.G.L. c. 140, § 205A.
  ⟨.duty, "The Department", .yes, .no, "investigate the incident pursuant to M.G.L. c. 140, § 205A", [], (.fact "investigate the incident pursuant to M.G.L. c. 140, § 205A"), .review, 258481⟩,
  -- 2. Investigation. a. In the event that a serious injury or mechanical malfunction occurs as a result of a malfunction of an artificial climbing structure or a serious injury incident results in major damage to the artificial climbing structure or any of its component systems, the artificial climbing structure shall be immediately shut down and secured until a state inspector has completed an investigation.
  ⟨.duty, "2. Investigation. a. the artificial climbing structure", (.fact "In the event that a serious injury or mechanical malfunction occurs as a result of a malfunction of an artificial climbing structure or a serious injury incident results in major damage to the artificial climbing structure or any of its component systems"), .no, "be immediately shut down and secured until a state inspector has completed an investigation", [], (.fact "be immediately shut down and secured until a state inspector has completed an investigation"), .review, 258482⟩,
  -- No person shall move or alter the serious injury incident scene or the artificial climbing structure, except to remove the victim(s), until the state inspector has determined that the structure is safe.
  ⟨.ban, "person", .yes, (.fact "except to remove the victim(s), until the state inspector has determined that the structure is safe"), "move or alter the serious injury incident scene or the artificial climbing structure", [], (.fact "move or alter the serious injury incident scene or the artificial climbing structure"), .review, 258483⟩,
  -- If a serious injury incident occurs on an artificial climbing structure as the result of the malfunction of the structure or a serious injury results in major damage to the artificial climbing structure or any of its component systems, a report shall be submitted to the Department within 48 hours as required under M.G.L. c. 140, § 205A. b.
  ⟨.duty, "a report", (.fact "If a serious injury incident occurs on an artificial climbing structure as the result of the malfunction of the structure or a serious injury results in major damage to the artificial climbing structure or any of its component systems"), .no, "be submitted to the Department within 48 hours as required under M.G.L. c. 140, § 205A. b", [⟨"within 48 hours",.le,48,1,"hour"⟩], (.both (.fact "be submitted to the Department") (.quantity "elapsed | within 48 hours as required under M.G.L. c. 140, § 205A. b" ⟨"within 48 hours",.le,48,1,"hour"⟩)), .review, 258484⟩,
  -- In the event of a serious injury incident/mechanical malfunction, the owner and operator of the artificial climbing structure shall be responsible for securing the artificial climbing structure and shall be accessible to the Department and its state inspector.
  ⟨.duty, "In the event of a serious injury incident/mechanical malfunction, the owner and operator of the artificial climbing structure", .yes, .no, "be responsible for securing the artificial climbing structure and shall be accessible to the Department and its state inspector", [], (.both (.fact "be responsible for securing the artificial climbing structure") (.fact "be accessible to the Department and its state inspector")), .review, 258485⟩,
  -- (l) Transfer of Ownership. Upon the transfer of ownership of any artificial climbing structure, the owner of the artificial climbing structure being transferred shall notify the Department in writing of the transfer, and shall transfer all records pertaining to that artificial climbing structure to the new owner.
  ⟨.duty, "Transfer of Ownership. the owner of the artificial climbing structure being transferred", (.fact "Upon the transfer of ownership of any artificial climbing structure"), .no, "notify the Department in writing of the transfer, and shall transfer all records pertaining to that artificial climbing structure to the new owner", [], (.both (.fact "notify the Department in writing of the transfer,") (.fact "transfer all records pertaining to that artificial climbing structure to the new owner")), .review, 258486⟩,
  -- The new owner shall obtain a new license and permit prior to operating the artificial climbing structure.
  ⟨.duty, "The new owner", .yes, .no, "obtain a new license and permit prior to operating the artificial climbing structure", [], (.fact "obtain a new license and permit prior to operating the artificial climbing structure"), .review, 258487⟩,
  -- (3) Manufacturer Responsibility. (a) Scope.
  ⟨.statement, "", .yes, .no, "(3) Manufacturer Responsibility. (a) Scope.", [], (.fact "(3) Manufacturer Responsibility. (a) Scope."), .nonoperative, 258488⟩,
  -- 520 CMR 5.15(3) establishes the responsibilities of the manufacturer of artificial climbing structures for operation in the Commonwealth.
  ⟨.purpose, "520 CMR 5.15(3)", .yes, .no, "the responsibilities of the manufacturer of artificial climbing structures for operation in the Commonwealth", [], (.fact "the responsibilities of the manufacturer of artificial climbing structures for operation in the Commonwealth"), .review, 258489⟩,
  -- (b) All fixed artificial climbing structures shall comply with the specifications set forth in: CWA Standards, General Specification for the Design and Engineering of Artificial Climbing Structures, First Edition or equivalent standards as approved by the Commissioner.
  ⟨.duty, "All fixed artificial climbing structures", .yes, .no, "comply with the specifications set forth in: CWA Standards, General Specification for the Design and Engineering of Artificial Climbing Structures, First Edition or equivalent standards as approved by the Commissioner", [], (.fact "comply with the specifications set forth in: CWA Standards, General Specification for the Design and Engineering of Artificial Climbing Structures, First Edition or equivalent standards as approved by the Commissioner"), .review, 258490⟩,
  -- (c) Notification, Bulletins, and Other Information as Required by the Department.
  ⟨.statement, "", .yes, .no, "(c) Notification, Bulletins, and Other Information as Required by the Department.", [], (.fact "(c) Notification, Bulletins, and Other Information as Required by the Department."), .nonoperative, 258491⟩,
  -- 1. When the Artificial Climbing Structure manufacturer is notified by an owner of an incident, whether in the Commonwealth or elsewhere, involving a serious injury due to a failure of a critical structural or mechanical component of a fixed artificial climbing structure, the manufacturer shall promptly evaluate the information in that notification and, if necessary, provide, in the form of a manufacturer’s bulletin, or technical notice, the results of that evaluation, together with any recommendations to eliminate or prevent the situation that created the incident to the Department and to all known owners of the fixed artificial climbing structure in the Commonwealth.
  ⟨.duty, "1. whether in the Commonwealth or elsewhere, involving a serious injury due to a failure of a critical structural or mechanical component of a fixed artificial climbing structure, the manufacturer", (.both (.fact "When the Artificial Climbing Structure manufacturer is notified by an owner of an incident") (.fact "if necessary, provide, in the form of a manufacturer’s bulletin, or technical notice, the results of that evaluation, together with any recommendations to eliminate or prevent the situation that created the incident to the Department and to all known owners of the fixed artificial climbing structure in the Commonwealth")), .no, "promptly evaluate the information in that notification and", [], (.fact "promptly evaluate the information in that notification and"), .review, 258492⟩,
  -- 2. The manufacturer of a fixed artificial climbing structure shall also provide to the Department and to all known owners of the fixed artificial climbing structure in the Commonwealth: a.
  ⟨.duty, "2. The manufacturer of a fixed artificial climbing structure", .yes, .no, "also provide to the Department and to all known owners of the fixed artificial climbing structure in the Commonwealth: a", [], (.fact "also provide to the Department and to all known owners of the fixed artificial climbing structure in the Commonwealth: a"), .review, 258493⟩,
  -- The manufacturer’s safety-related bulletins and technical notices regarding fixed artificial climbing structures;
  ⟨.statement, "", .yes, .no, "The manufacturer’s safety-related bulletins and technical notices regarding fixed artificial climbing structures;", [], (.fact "The manufacturer’s safety-related bulletins and technical notices regarding fixed artificial climbing structures;"), .nonoperative, 258494⟩,
  -- b. Information as necessary for those fixed artificial climbing structures that have individual approval or supplemental modification certification based on the manufacturer’s documentation supplied by the owner or responsible person;
  ⟨.statement, "", .yes, .no, "b. Information as necessary for those fixed artificial climbing structures that have individual approval or supplemental modification certification based on the manufacturer’s documentation supplied by the owner or responsible person;", [], (.fact "b. Information as necessary for those fixed artificial climbing structures that have individual approval or supplemental modification certification based on the manufacturer’s documentation supplied by the owner or responsible person;"), .nonoperative, 258495⟩,
  -- and c. Other documents requested by the Department as a result of an investigation involving a fixed artificial climbing structure.
  ⟨.statement, "", .yes, .no, "and c. Other documents requested by the Department as a result of an investigation involving a fixed artificial climbing structure.", [], (.fact "and c. Other documents requested by the Department as a result of an investigation involving a fixed artificial climbing structure."), .nonoperative, 258496⟩,
  -- (d) Departmental Remedies for Non-compliant Manufacturers.
  ⟨.statement, "", .yes, .no, "(d) Departmental Remedies for Non-compliant Manufacturers.", [], (.fact "(d) Departmental Remedies for Non-compliant Manufacturers."), .nonoperative, 258497⟩,
  -- The Department shall have the authority to prohibit the use of any fixed artificial climbing structure in Commonwealth until such time that the manufacturer has: 1.
  ⟨.duty, "The Department", .yes, .no, "have the authority to prohibit the use of any fixed artificial climbing structure in Commonwealth until such time that the manufacturer has: 1", [], (.fact "have the authority to prohibit the use of any fixed artificial climbing structure in Commonwealth until such time that the manufacturer has: 1"), .draft, 258498⟩,
  -- Submitted to the Department all safety-related bulletins issued on the artificial climbing structure;
  ⟨.statement, "", .yes, .no, "Submitted to the Department all safety-related bulletins issued on the artificial climbing structure;", [], (.fact "Submitted to the Department all safety-related bulletins issued on the artificial climbing structure;"), .nonoperative, 258499⟩,
  -- and 2. Complied with any orders imposed by the Department in order to bring the fixed artificial climbing structure into compliance with 520 CMR 5.15.
  ⟨.statement, "", .yes, .no, "and 2. Complied with any orders imposed by the Department in order to bring the fixed artificial climbing structure into compliance with 520 CMR 5.15.", [], (.fact "and 2. Complied with any orders imposed by the Department in order to bring the fixed artificial climbing structure into compliance with 520 CMR 5.15."), .nonoperative, 258500⟩,
  -- REGULATORY AUTHORITY 520 CMR 5.00: M.G.L. c. 140, § 205A.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 520 CMR 5.00: M.G.L. c. 140, § 205A.", [], (.fact "REGULATORY AUTHORITY 520 CMR 5.00: M.G.L. c. 140, § 205A."), .nonoperative, 258501⟩
]
def art14440 : Article := ⟨14440,"520 CMR 5.15",(((art14440p0 ++ art14440p1) ++ (art14440p2 ++ art14440p3)) ++ ((art14440p4 ++ art14440p5) ++ (art14440p6 ++ (art14440p7 ++ art14440p8))))⟩

-- 522 CMR 1.01 https://www.mass.gov/regulations/522-CMR-100-general-provisions
def art14441p0 : Array Rule := #[
  -- (1) Pursuant to M.G.L. c. 146, § 2, the Board shall formulate or adopt rules formulated by a recognized engineering organization for the construction, installation, and inspection of steam Boilers and power reactor vessels and piping as used in atomic energy installations and for ascertaining the safe working pressure to be carried therein;
  ⟨.inactive, "", .yes, .no, "(1) Pursuant to M.G.L. c. 146, § 2, the Board shall formulate or adopt rules formulated by a recognized engineering organization for the construction, installation, and inspection of steam Boilers and power reactor vessels and piping as used in atomic energy installations and for ascertaining the safe working pressure to be carried therein;", [], (.fact "(1) Pursuant to M.G.L. c. 146, § 2, the Board shall formulate or adopt rules formulated by a recognized engineering organization for the construction, installation, and inspection of steam Boilers and power reactor vessels and piping as used in atomic energy installations and for ascertaining the safe working pressure to be carried therein;"), .withheld, 258502⟩,
  -- prescribe tests, if it deems it necessary, to ascertain the qualities of materials used in the construction of Boilers, power reactor vessels, and piping;
  ⟨.inactive, "", .yes, .no, "prescribe tests, if it deems it necessary, to ascertain the qualities of materials used in the construction of Boilers, power reactor vessels, and piping;", [], (.fact "prescribe tests, if it deems it necessary, to ascertain the qualities of materials used in the construction of Boilers, power reactor vessels, and piping;"), .withheld, 258503⟩,
  -- formulate rules regulating the construction and sizes of safety valves for Boilers of different sizes and pressures, appliances for indicating the pressure of steam and the level of water in the Boiler or power reactor vessel, and such other appliances as the Board may deem necessary to safety in operating steam Boilers or power reactor vessels;
  ⟨.inactive, "", .yes, .no, "formulate rules regulating the construction and sizes of safety valves for Boilers of different sizes and pressures, appliances for indicating the pressure of steam and the level of water in the Boiler or power reactor vessel, and such other appliances as the Board may deem necessary to safety in operating steam Boilers or power reactor vessels;", [], (.fact "formulate rules regulating the construction and sizes of safety valves for Boilers of different sizes and pressures, appliances for indicating the pressure of steam and the level of water in the Boiler or power reactor vessel, and such other appliances as the Board may deem necessary to safety in operating steam Boilers or power reactor vessels;"), .withheld, 258504⟩,
  -- and make a standard form of Certificate.
  ⟨.inactive, "", .yes, .no, "and make a standard form of Certificate.", [], (.fact "and make a standard form of Certificate."), .withheld, 258505⟩,
  -- (2) Pursuant to M.G.L. c. 146, § 35, the Board shall prescribe regulations conforming to recognized standards of engineering practice for the size, shape, construction, gauges, operation, maximum pressure, safety devices, use of oil, and other appurtenances necessary for the safe operation of tanks or other receptacles used for the storing of compressed air.
  ⟨.inactive, "", .yes, .no, "(2) Pursuant to M.G.L. c. 146, § 35, the Board shall prescribe regulations conforming to recognized standards of engineering practice for the size, shape, construction, gauges, operation, maximum pressure, safety devices, use of oil, and other appurtenances necessary for the safe operation of tanks or other receptacles used for the storing of compressed air.", [], (.fact "(2) Pursuant to M.G.L. c. 146, § 35, the Board shall prescribe regulations conforming to recognized standards of engineering practice for the size, shape, construction, gauges, operation, maximum pressure, safety devices, use of oil, and other appurtenances necessary for the safe operation of tanks or other receptacles used for the storing of compressed air."), .withheld, 258506⟩,
  -- (3) Pursuant to M.G.L. c. 146, §§ 43 and 45A, the Board shall adopt rules for the size, design, location, and piping of safetyvalves on ammonia compressors, refrigeration and air conditioning systems.
  ⟨.inactive, "", .yes, .no, "(3) Pursuant to M.G.L. c. 146, §§ 43 and 45A, the Board shall adopt rules for the size, design, location, and piping of safetyvalves on ammonia compressors, refrigeration and air conditioning systems.", [], (.fact "(3) Pursuant to M.G.L. c. 146, §§ 43 and 45A, the Board shall adopt rules for the size, design, location, and piping of safetyvalves on ammonia compressors, refrigeration and air conditioning systems."), .withheld, 258507⟩,
  -- (4) Pursuant to M.G.L. c. 146, §§ 70 and 71, the Board shall adopt rules for the construction, installation, and inspection of all hot water Low Pressure/Heating Boilers.
  ⟨.inactive, "", .yes, .no, "(4) Pursuant to M.G.L. c. 146, §§ 70 and 71, the Board shall adopt rules for the construction, installation, and inspection of all hot water Low Pressure/Heating Boilers.", [], (.fact "(4) Pursuant to M.G.L. c. 146, §§ 70 and 71, the Board shall adopt rules for the construction, installation, and inspection of all hot water Low Pressure/Heating Boilers."), .withheld, 258508⟩,
  -- (5) All reconstruction shall conform to the original stamped code of construction for all Boilers and Pressure Vessels covered by 522 CMR.
  ⟨.inactive, "", .yes, .no, "(5) All reconstruction shall conform to the original stamped code of construction for all Boilers and Pressure Vessels covered by 522 CMR.", [], (.fact "(5) All reconstruction shall conform to the original stamped code of construction for all Boilers and Pressure Vessels covered by 522 CMR."), .withheld, 258509⟩,
  -- (6) The Board shall hold public hearings annually on the first Thursday in May and November, and at such other times as it may determine, on petitions for changes in the rules formulated by it.
  ⟨.inactive, "", .yes, .no, "(6) The Board shall hold public hearings annually on the first Thursday in May and November, and at such other times as it may determine, on petitions for changes in the rules formulated by it.", [], (.fact "(6) The Board shall hold public hearings annually on the first Thursday in May and November, and at such other times as it may determine, on petitions for changes in the rules formulated by it."), .withheld, 258510⟩,
  -- If, after any such hearing, it shall deem it advisable to make changes in said rules, it shall appoint a day for a further hearing, and shall give notice thereof and of the changes proposed by advertising in at least one newspaper in each of the cities of Boston, Worcester, Springfield, Fall River, Lowell, and Lynn, at least ten days before said hearing.
  ⟨.inactive, "", .yes, .no, "If, after any such hearing, it shall deem it advisable to make changes in said rules, it shall appoint a day for a further hearing, and shall give notice thereof and of the changes proposed by advertising in at least one newspaper in each of the cities of Boston, Worcester, Springfield, Fall River, Lowell, and Lynn, at least ten days before said hearing.", [], (.fact "If, after any such hearing, it shall deem it advisable to make changes in said rules, it shall appoint a day for a further hearing, and shall give notice thereof and of the changes proposed by advertising in at least one newspaper in each of the cities of Boston, Worcester, Springfield, Fall River, Lowell, and Lynn, at least ten days before said hearing."), .withheld, 258511⟩,
  -- If the Board on its own initiative contemplates changes in said rules, like notice and a hearing shall be given and held before the adoption thereof.
  ⟨.inactive, "", .yes, .no, "If the Board on its own initiative contemplates changes in said rules, like notice and a hearing shall be given and held before the adoption thereof.", [], (.fact "If the Board on its own initiative contemplates changes in said rules, like notice and a hearing shall be given and held before the adoption thereof."), .withheld, 258512⟩,
  -- Pursuant to M.G.L. c. 146, § 4, changes in the rules which affect the construction of new Boilers shall take effect six months after their filing as provided in M.G.L. c. 146, § 2;
  ⟨.inactive, "", .yes, .no, "Pursuant to M.G.L. c. 146, § 4, changes in the rules which affect the construction of new Boilers shall take effect six months after their filing as provided in M.G.L. c. 146, § 2;", [], (.fact "Pursuant to M.G.L. c. 146, § 4, changes in the rules which affect the construction of new Boilers shall take effect six months after their filing as provided in M.G.L. c. 146, § 2;"), .withheld, 258513⟩,
  -- provided, that the Board may, upon request, permit the application of such change in rules to Boilers manufactured or installed during said six months.
  ⟨.inactive, "", .yes, .no, "provided, that the Board may, upon request, permit the application of such change in rules to Boilers manufactured or installed during said six months.", [], (.fact "provided, that the Board may, upon request, permit the application of such change in rules to Boilers manufactured or installed during said six months."), .withheld, 258514⟩,
  -- When a person desires to manufacture a special type of Boiler the design of which is not covered by the rules formulated by the Board, he or she shall submit drawings and specifications of such Boiler to said Board, which, if it approves, shall permit the construction thereof.
  ⟨.inactive, "", .yes, .no, "When a person desires to manufacture a special type of Boiler the design of which is not covered by the rules formulated by the Board, he or she shall submit drawings and specifications of such Boiler to said Board, which, if it approves, shall permit the construction thereof.", [], (.fact "When a person desires to manufacture a special type of Boiler the design of which is not covered by the rules formulated by the Board, he or she shall submit drawings and specifications of such Boiler to said Board, which, if it approves, shall permit the construction thereof."), .withheld, 258515⟩,
  -- (Mass. Register #1539, 1/17/2025) 1.02: Definitions The following words and terms, when used in 522 CMR, shall have the following meanings: Alteration.
  ⟨.inactive, "", .yes, .no, "(Mass. Register #1539, 1/17/2025) 1.02: Definitions The following words and terms, when used in 522 CMR, shall have the following meanings: Alteration.", [], (.fact "(Mass. Register #1539, 1/17/2025) 1.02: Definitions The following words and terms, when used in 522 CMR, shall have the following meanings: Alteration."), .withheld, 258516⟩,
  -- A change in the item described on the original Manufacturer’s Data Report which affects the pressure containing capability of the pressure-retaining item.
  ⟨.inactive, "", .yes, .no, "A change in the item described on the original Manufacturer’s Data Report which affects the pressure containing capability of the pressure-retaining item.", [], (.fact "A change in the item described on the original Manufacturer’s Data Report which affects the pressure containing capability of the pressure-retaining item."), .withheld, 258517⟩,
  -- Nonphysical changes such as an increase in the maximum allowable working pressure (internal or external), increase in design temperature, or a reduction in minimum temperature of a pressure-retaining item shall be considered an alteration pursuant to the NBIC.
  ⟨.inactive, "", .yes, .no, "Nonphysical changes such as an increase in the maximum allowable working pressure (internal or external), increase in design temperature, or a reduction in minimum temperature of a pressure-retaining item shall be considered an alteration pursuant to the NBIC.", [], (.fact "Nonphysical changes such as an increase in the maximum allowable working pressure (internal or external), increase in design temperature, or a reduction in minimum temperature of a pressure-retaining item shall be considered an alteration pursuant to the NBIC."), .withheld, 258518⟩,
  -- ANSI. American National Standards Institute.
  ⟨.inactive, "", .yes, .no, "ANSI. American National Standards Institute.", [], (.fact "ANSI. American National Standards Institute."), .withheld, 258519⟩,
  -- Approved Nationally Recognized Testing Laboratory.
  ⟨.inactive, "", .yes, .no, "Approved Nationally Recognized Testing Laboratory.", [], (.fact "Approved Nationally Recognized Testing Laboratory."), .withheld, 258520⟩,
  -- A laboratory that is acceptable to the Board and provides uniform testing and examination procedures and standards for meeting design, manufacturing, and factory testing requirements of ANSI/ASHRAE 15;
  ⟨.inactive, "", .yes, .no, "A laboratory that is acceptable to the Board and provides uniform testing and examination procedures and standards for meeting design, manufacturing, and factory testing requirements of ANSI/ASHRAE 15;", [], (.fact "A laboratory that is acceptable to the Board and provides uniform testing and examination procedures and standards for meeting design, manufacturing, and factory testing requirements of ANSI/ASHRAE 15;"), .withheld, 258521⟩,
  -- is organized, equipped, and qualified for testing;
  ⟨.inactive, "", .yes, .no, "is organized, equipped, and qualified for testing;", [], (.fact "is organized, equipped, and qualified for testing;"), .withheld, 258522⟩,
  -- and has a follow-up inspection service for the current production of the listed products.
  ⟨.inactive, "", .yes, .no, "and has a follow-up inspection service for the current production of the listed products.", [], (.fact "and has a follow-up inspection service for the current production of the listed products."), .withheld, 258523⟩,
  -- Appurtenance. A component or piping added to a Boiler/Pressure Vessel necessary for its proper operation.
  ⟨.inactive, "", .yes, .no, "Appurtenance. A component or piping added to a Boiler/Pressure Vessel necessary for its proper operation.", [], (.fact "Appurtenance. A component or piping added to a Boiler/Pressure Vessel necessary for its proper operation."), .withheld, 258524⟩,
  -- ASHRAE. American Society of Heating, Refrigerating, and Air Conditioning Engineers.
  ⟨.inactive, "", .yes, .no, "ASHRAE. American Society of Heating, Refrigerating, and Air Conditioning Engineers.", [], (.fact "ASHRAE. American Society of Heating, Refrigerating, and Air Conditioning Engineers."), .withheld, 258525⟩
]
def art14441p1 : Array Rule := #[
  -- ASME. American Society of Mechanical Engineers.
  ⟨.inactive, "", .yes, .no, "ASME. American Society of Mechanical Engineers.", [], (.fact "ASME. American Society of Mechanical Engineers."), .withheld, 258526⟩,
  -- ASNT. The American Society for Nondestructive Testing.
  ⟨.inactive, "", .yes, .no, "ASNT. The American Society for Nondestructive Testing.", [], (.fact "ASNT. The American Society for Nondestructive Testing."), .withheld, 258527⟩,
  -- Authorized Inspection Agency. An insurance companyauthorized to insure Boilers and Pressure Vessels in the Commonwealth that holds a valid National Board certificate of accreditation, or certificate of acceptance, for employing National Board Commissioned Inspectors to perform inspection activities.
  ⟨.inactive, "", .yes, .no, "Authorized Inspection Agency. An insurance companyauthorized to insure Boilers and Pressure Vessels in the Commonwealth that holds a valid National Board certificate of accreditation, or certificate of acceptance, for employing National Board Commissioned Inspectors to perform inspection activities.", [], (.fact "Authorized Inspection Agency. An insurance companyauthorized to insure Boilers and Pressure Vessels in the Commonwealth that holds a valid National Board certificate of accreditation, or certificate of acceptance, for employing National Board Commissioned Inspectors to perform inspection activities."), .withheld, 258528⟩,
  -- Authorized Inspector. An employee of an Authorized Inspection Agency holding a valid National Board AI Commission and endorsements, who is authorized to perform shop inspections, field assembly inspections, alterations, and repairs of boilers and pressure vessels.
  ⟨.inactive, "", .yes, .no, "Authorized Inspector. An employee of an Authorized Inspection Agency holding a valid National Board AI Commission and endorsements, who is authorized to perform shop inspections, field assembly inspections, alterations, and repairs of boilers and pressure vessels.", [], (.fact "Authorized Inspector. An employee of an Authorized Inspection Agency holding a valid National Board AI Commission and endorsements, who is authorized to perform shop inspections, field assembly inspections, alterations, and repairs of boilers and pressure vessels."), .withheld, 258529⟩,
  -- Authorized Inservice Inspector. An employee of an Authorized Inspection Agency holding a Certificate of Competency as a Boiler inspector, issued to them by the Department to perform Inservice Inspections of Boilers and Pressure Vessels within the Commonwealth.
  ⟨.inactive, "", .yes, .no, "Authorized Inservice Inspector. An employee of an Authorized Inspection Agency holding a Certificate of Competency as a Boiler inspector, issued to them by the Department to perform Inservice Inspections of Boilers and Pressure Vessels within the Commonwealth.", [], (.fact "Authorized Inservice Inspector. An employee of an Authorized Inspection Agency holding a Certificate of Competency as a Boiler inspector, issued to them by the Department to perform Inservice Inspections of Boilers and Pressure Vessels within the Commonwealth."), .withheld, 258530⟩,
  -- All Inservice Inspectors shall also hold a valid National Board Commission and appropriate endorsement.
  ⟨.inactive, "", .yes, .no, "All Inservice Inspectors shall also hold a valid National Board Commission and appropriate endorsement.", [], (.fact "All Inservice Inspectors shall also hold a valid National Board Commission and appropriate endorsement."), .withheld, 258531⟩,
  -- Authorized Manufacturer (Heating Boilers).
  ⟨.inactive, "", .yes, .no, "Authorized Manufacturer (Heating Boilers).", [], (.fact "Authorized Manufacturer (Heating Boilers)."), .withheld, 258532⟩,
  -- A Boiler manufacturer which holds a certificate of authorization to use the ASME certification mark and “H” or “U” designator.
  ⟨.inactive, "", .yes, .no, "A Boiler manufacturer which holds a certificate of authorization to use the ASME certification mark and “H” or “U” designator.", [], (.fact "A Boiler manufacturer which holds a certificate of authorization to use the ASME certification mark and “H” or “U” designator."), .withheld, 258533⟩,
  -- Authorized Manufacturer (Refrigeration and Air Conditioning Systems).
  ⟨.inactive, "", .yes, .no, "Authorized Manufacturer (Refrigeration and Air Conditioning Systems).", [], (.fact "Authorized Manufacturer (Refrigeration and Air Conditioning Systems)."), .withheld, 258534⟩,
  -- A manufacturer which holds a certificate of authorization to use the appropriate ASME certification mark to build Pressure Vessels for use in the Commonwealth of Massachusetts.
  ⟨.inactive, "", .yes, .no, "A manufacturer which holds a certificate of authorization to use the appropriate ASME certification mark to build Pressure Vessels for use in the Commonwealth of Massachusetts.", [], (.fact "A manufacturer which holds a certificate of authorization to use the appropriate ASME certification mark to build Pressure Vessels for use in the Commonwealth of Massachusetts."), .withheld, 258535⟩,
  -- Authorized Manufacturer (Steam and Hot Water Boilers and Heat Storage Sources).
  ⟨.inactive, "", .yes, .no, "Authorized Manufacturer (Steam and Hot Water Boilers and Heat Storage Sources).", [], (.fact "Authorized Manufacturer (Steam and Hot Water Boilers and Heat Storage Sources)."), .withheld, 258536⟩,
  -- A Boiler manufacturer which holds a certificate of authorization to use the ASME certification mark and “H”, “S”, or “U” designator.
  ⟨.inactive, "", .yes, .no, "A Boiler manufacturer which holds a certificate of authorization to use the ASME certification mark and “H”, “S”, or “U” designator.", [], (.fact "A Boiler manufacturer which holds a certificate of authorization to use the ASME certification mark and “H”, “S”, or “U” designator."), .withheld, 258537⟩,
  -- Authorized Nuclear Inspector. An employee of an Authorized Inspection Agencyholding a valid National Board Commission with a nuclear endorsement (N).
  ⟨.inactive, "", .yes, .no, "Authorized Nuclear Inspector. An employee of an Authorized Inspection Agencyholding a valid National Board Commission with a nuclear endorsement (N).", [], (.fact "Authorized Nuclear Inspector. An employee of an Authorized Inspection Agencyholding a valid National Board Commission with a nuclear endorsement (N)."), .withheld, 258538⟩,
  -- Authorized Nuclear Inspector (Concrete).
  ⟨.inactive, "", .yes, .no, "Authorized Nuclear Inspector (Concrete).", [], (.fact "Authorized Nuclear Inspector (Concrete)."), .withheld, 258539⟩,
  -- An employee of an Authorized Inspection Agency holding a valid National Board Commission with a nuclear endorsement (C).
  ⟨.inactive, "", .yes, .no, "An employee of an Authorized Inspection Agency holding a valid National Board Commission with a nuclear endorsement (C).", [], (.fact "An employee of an Authorized Inspection Agency holding a valid National Board Commission with a nuclear endorsement (C)."), .withheld, 258540⟩,
  -- Board. The Board of Boiler Rules appointed under M.G.L. c. 22, § 10.
  ⟨.inactive, "", .yes, .no, "Board. The Board of Boiler Rules appointed under M.G.L. c. 22, § 10.", [], (.fact "Board. The Board of Boiler Rules appointed under M.G.L. c. 22, § 10."), .withheld, 258541⟩,
  -- Boiler. A closed Pressure Vessel in which water is heated, steam is generated, steam is superheated or any combination thereof, under pressure or vacuum for use externally to itself by the direct application of heat from the combustion of fuel, or from electricity or nuclear energy. “Boiler” shall include fired units for heating or vaporizing liquids other than water where these units are separate from processing systems and are complete within themselves.
  ⟨.inactive, "", .yes, .no, "Boiler. A closed Pressure Vessel in which water is heated, steam is generated, steam is superheated or any combination thereof, under pressure or vacuum for use externally to itself by the direct application of heat from the combustion of fuel, or from electricity or nuclear energy. “Boiler” shall include fired units for heating or vaporizing liquids other than water where these units are separate from processing systems and are complete within themselves.", [], (.fact "Boiler. A closed Pressure Vessel in which water is heated, steam is generated, steam is superheated or any combination thereof, under pressure or vacuum for use externally to itself by the direct application of heat from the combustion of fuel, or from electricity or nuclear energy. “Boiler” shall include fired units for heating or vaporizing liquids other than water where these units are separate from processing systems and are complete within themselves."), .withheld, 258542⟩,
  -- Boiler External Inspection. An examination of a Boiler and Appurtenances while the unit is operating, during which, pursuant to M.G.L. c. 146, § 11, the inspector shall observe the pressure of steam carried and the general condition of each Boiler, and shall ascertain if the safety valve and the appliances for indicating the pressure of steam and level of the water in the Boiler are in proper working order.
  ⟨.inactive, "", .yes, .no, "Boiler External Inspection. An examination of a Boiler and Appurtenances while the unit is operating, during which, pursuant to M.G.L. c. 146, § 11, the inspector shall observe the pressure of steam carried and the general condition of each Boiler, and shall ascertain if the safety valve and the appliances for indicating the pressure of steam and level of the water in the Boiler are in proper working order.", [], (.fact "Boiler External Inspection. An examination of a Boiler and Appurtenances while the unit is operating, during which, pursuant to M.G.L. c. 146, § 11, the inspector shall observe the pressure of steam carried and the general condition of each Boiler, and shall ascertain if the safety valve and the appliances for indicating the pressure of steam and level of the water in the Boiler are in proper working order."), .withheld, 258543⟩,
  -- Boilers pursuant to M.G.L. c. 146, § 70 may be externally inspected when the unit is not in operation by the inspector reviewing evidence provided by the owner or user of which tests have been completed.
  ⟨.inactive, "", .yes, .no, "Boilers pursuant to M.G.L. c. 146, § 70 may be externally inspected when the unit is not in operation by the inspector reviewing evidence provided by the owner or user of which tests have been completed.", [], (.fact "Boilers pursuant to M.G.L. c. 146, § 70 may be externally inspected when the unit is not in operation by the inspector reviewing evidence provided by the owner or user of which tests have been completed."), .withheld, 258544⟩,
  -- Boiler Internal Inspection. A thorough inspection that is performed on a Boiler, water and fireside, when the Boiler is not operating and is open, in accordance with the NBIC.
  ⟨.inactive, "", .yes, .no, "Boiler Internal Inspection. A thorough inspection that is performed on a Boiler, water and fireside, when the Boiler is not operating and is open, in accordance with the NBIC.", [], (.fact "Boiler Internal Inspection. A thorough inspection that is performed on a Boiler, water and fireside, when the Boiler is not operating and is open, in accordance with the NBIC."), .withheld, 258545⟩,
  -- Certificate. A certificate of inspection issued by the Department.
  ⟨.inactive, "", .yes, .no, "Certificate. A certificate of inspection issued by the Department.", [], (.fact "Certificate. A certificate of inspection issued by the Department."), .withheld, 258546⟩,
  -- Certificate of Competency. A certificate issued to individuals pursuant to M.G.L. c. 146, § 62.
  ⟨.inactive, "", .yes, .no, "Certificate of Competency. A certificate issued to individuals pursuant to M.G.L. c. 146, § 62.", [], (.fact "Certificate of Competency. A certificate issued to individuals pursuant to M.G.L. c. 146, § 62."), .withheld, 258547⟩,
  -- Chief. The Chief of Engineering Inspections for the Division of Inspections of the Department of Fire Services.
  ⟨.inactive, "", .yes, .no, "Chief. The Chief of Engineering Inspections for the Division of Inspections of the Department of Fire Services.", [], (.fact "Chief. The Chief of Engineering Inspections for the Division of Inspections of the Department of Fire Services."), .withheld, 258548⟩,
  -- CPS. Covered Piping System. Deaerator.
  ⟨.inactive, "", .yes, .no, "CPS. Covered Piping System. Deaerator.", [], (.fact "CPS. Covered Piping System. Deaerator."), .withheld, 258549⟩
]
def art14441p2 : Array Rule := #[
  -- A Pressure Vessel classified as a Heat Storage Source that uses steam to remove oxygen and carbon dioxide from Boiler feed water.
  ⟨.inactive, "", .yes, .no, "A Pressure Vessel classified as a Heat Storage Source that uses steam to remove oxygen and carbon dioxide from Boiler feed water.", [], (.fact "A Pressure Vessel classified as a Heat Storage Source that uses steam to remove oxygen and carbon dioxide from Boiler feed water."), .withheld, 258550⟩,
  -- Decommission. The process in which a Boiler or Pressure Vessel is made inoperable or dismantled, and removed from service.
  ⟨.inactive, "", .yes, .no, "Decommission. The process in which a Boiler or Pressure Vessel is made inoperable or dismantled, and removed from service.", [], (.fact "Decommission. The process in which a Boiler or Pressure Vessel is made inoperable or dismantled, and removed from service."), .withheld, 258551⟩,
  -- Department. The Department of Fire Services.
  ⟨.inactive, "", .yes, .no, "Department. The Department of Fire Services.", [], (.fact "Department. The Department of Fire Services."), .withheld, 258552⟩,
  -- District Engineering Inspector. An inspector of the Division.
  ⟨.inactive, "", .yes, .no, "District Engineering Inspector. An inspector of the Division.", [], (.fact "District Engineering Inspector. An inspector of the Division."), .withheld, 258553⟩,
  -- Division. The Division of Inspections of the Department of Fire Services.
  ⟨.inactive, "", .yes, .no, "Division. The Division of Inspections of the Department of Fire Services.", [], (.fact "Division. The Division of Inspections of the Department of Fire Services."), .withheld, 258554⟩,
  -- Engineer in Charge. A person who holds a valid and current Massachusetts Engineer or Fireman license issued by the Department, is designated by the Owner/User as the “Engineer in Charge”, and is invested by the Owner/User with the actual authority for:
  ⟨.inactive, "", .yes, .no, "Engineer in Charge. A person who holds a valid and current Massachusetts Engineer or Fireman license issued by the Department, is designated by the Owner/User as the “Engineer in Charge”, and is invested by the Owner/User with the actual authority for:", [], (.fact "Engineer in Charge. A person who holds a valid and current Massachusetts Engineer or Fireman license issued by the Department, is designated by the Owner/User as the “Engineer in Charge”, and is invested by the Owner/User with the actual authority for:"), .withheld, 258555⟩,
  -- (a) The daily operation, maintenance, and repair of the Boilers, Pressure Vessels, engines, and Appurtenances specified;
  ⟨.inactive, "", .yes, .no, "(a) The daily operation, maintenance, and repair of the Boilers, Pressure Vessels, engines, and Appurtenances specified;", [], (.fact "(a) The daily operation, maintenance, and repair of the Boilers, Pressure Vessels, engines, and Appurtenances specified;"), .withheld, 258556⟩,
  -- and; (b) All persons operating, maintaining, or repairing these Boilers, Pressure Vessels, engines, and Appurtenances.
  ⟨.inactive, "", .yes, .no, "and; (b) All persons operating, maintaining, or repairing these Boilers, Pressure Vessels, engines, and Appurtenances.", [], (.fact "and; (b) All persons operating, maintaining, or repairing these Boilers, Pressure Vessels, engines, and Appurtenances."), .withheld, 258557⟩,
  -- First Inspection. An inspection of a Boiler, Pressure Vessel, Heat Storage Source, Refrigeration or Air Conditioning System, Air Tank that has, regardless of its age or installation date, never before been inspected by a District Engineering Inspector or an Authorized Inspector in the Commonwealth.
  ⟨.inactive, "", .yes, .no, "First Inspection. An inspection of a Boiler, Pressure Vessel, Heat Storage Source, Refrigeration or Air Conditioning System, Air Tank that has, regardless of its age or installation date, never before been inspected by a District Engineering Inspector or an Authorized Inspector in the Commonwealth.", [], (.fact "First Inspection. An inspection of a Boiler, Pressure Vessel, Heat Storage Source, Refrigeration or Air Conditioning System, Air Tank that has, regardless of its age or installation date, never before been inspected by a District Engineering Inspector or an Authorized Inspector in the Commonwealth."), .withheld, 258558⟩,
  -- The First Inspection of all steam Boilers and Pressure Vessels shall be performed by a District Engineering Inspector.
  ⟨.inactive, "", .yes, .no, "The First Inspection of all steam Boilers and Pressure Vessels shall be performed by a District Engineering Inspector.", [], (.fact "The First Inspection of all steam Boilers and Pressure Vessels shall be performed by a District Engineering Inspector."), .withheld, 258559⟩,
  -- Heat Storage Source. A potable water heater or water storage tank, deaerator or steam accumulator constructed to ASME Boiler and Pressure Vessel Code, Section IV and/or Section VIII, respectively.
  ⟨.inactive, "", .yes, .no, "Heat Storage Source. A potable water heater or water storage tank, deaerator or steam accumulator constructed to ASME Boiler and Pressure Vessel Code, Section IV and/or Section VIII, respectively.", [], (.fact "Heat Storage Source. A potable water heater or water storage tank, deaerator or steam accumulator constructed to ASME Boiler and Pressure Vessel Code, Section IV and/or Section VIII, respectively."), .withheld, 258560⟩,
  -- High Pressure/Power Boiler. A Boiler having hot water at pressures exceeding 160 PSIG, or temperatures exceeding 250EF, or steam at pressures exceeding 15 PSIG.
  ⟨.inactive, "", .yes, .no, "High Pressure/Power Boiler. A Boiler having hot water at pressures exceeding 160 PSIG, or temperatures exceeding 250EF, or steam at pressures exceeding 15 PSIG.", [], (.fact "High Pressure/Power Boiler. A Boiler having hot water at pressures exceeding 160 PSIG, or temperatures exceeding 250EF, or steam at pressures exceeding 15 PSIG."), .withheld, 258561⟩,
  -- Low Pressure/Heating Boiler. A Boiler having steam pressures not exceeding 15 PSIG, or hot water at pressures not exceeding 160 PSIG, or temperatures not exceeding 250EF.
  ⟨.inactive, "", .yes, .no, "Low Pressure/Heating Boiler. A Boiler having steam pressures not exceeding 15 PSIG, or hot water at pressures not exceeding 160 PSIG, or temperatures not exceeding 250EF.", [], (.fact "Low Pressure/Heating Boiler. A Boiler having steam pressures not exceeding 15 PSIG, or hot water at pressures not exceeding 160 PSIG, or temperatures not exceeding 250EF."), .withheld, 258562⟩,
  -- Marshal. The State Fire Marshal, appointed in accordance with the provisions of M.G.L. c. 6, § 165B.
  ⟨.inactive, "", .yes, .no, "Marshal. The State Fire Marshal, appointed in accordance with the provisions of M.G.L. c. 6, § 165B.", [], (.fact "Marshal. The State Fire Marshal, appointed in accordance with the provisions of M.G.L. c. 6, § 165B."), .withheld, 258563⟩,
  -- Massachusetts Heat Boiler. A steel plate Boiler built by an authorized manufacturer in accordance with ASME Boiler and Pressure Vessel Code Section IV, Rules for Construction of Heating Boilers, but not stamped with the Code symbol.
  ⟨.inactive, "", .yes, .no, "Massachusetts Heat Boiler. A steel plate Boiler built by an authorized manufacturer in accordance with ASME Boiler and Pressure Vessel Code Section IV, Rules for Construction of Heating Boilers, but not stamped with the Code symbol.", [], (.fact "Massachusetts Heat Boiler. A steel plate Boiler built by an authorized manufacturer in accordance with ASME Boiler and Pressure Vessel Code Section IV, Rules for Construction of Heating Boilers, but not stamped with the Code symbol."), .withheld, 258564⟩,
  -- Mass Tag. A noncorrosive metal tag attached to the vessel with a noncorrosive metal wire.
  ⟨.inactive, "", .yes, .no, "Mass Tag. A noncorrosive metal tag attached to the vessel with a noncorrosive metal wire.", [], (.fact "Mass Tag. A noncorrosive metal tag attached to the vessel with a noncorrosive metal wire."), .withheld, 258565⟩,
  -- MAWP. Maximum Allowable Working Pressure.
  ⟨.inactive, "", .yes, .no, "MAWP. Maximum Allowable Working Pressure.", [], (.fact "MAWP. Maximum Allowable Working Pressure."), .withheld, 258566⟩,
  -- Minimum Allowable Thickness. The minimum thickness permitted in accordance with the provisions of the applicable section of the original code of construction.
  ⟨.inactive, "", .yes, .no, "Minimum Allowable Thickness. The minimum thickness permitted in accordance with the provisions of the applicable section of the original code of construction.", [], (.fact "Minimum Allowable Thickness. The minimum thickness permitted in accordance with the provisions of the applicable section of the original code of construction."), .withheld, 258567⟩,
  -- National Board. The National Board of Boiler and Pressure Vessel Inspectors.
  ⟨.inactive, "", .yes, .no, "National Board. The National Board of Boiler and Pressure Vessel Inspectors.", [], (.fact "National Board. The National Board of Boiler and Pressure Vessel Inspectors."), .withheld, 258568⟩,
  -- National Board Commissioned Inspector.
  ⟨.inactive, "", .yes, .no, "National Board Commissioned Inspector.", [], (.fact "National Board Commissioned Inspector."), .withheld, 258569⟩,
  -- An inspector employed by an Authorized Inspection Agency who holds a valid National Board Commission, or such other individuals who hold a valid National Board Commission.
  ⟨.inactive, "", .yes, .no, "An inspector employed by an Authorized Inspection Agency who holds a valid National Board Commission, or such other individuals who hold a valid National Board Commission.", [], (.fact "An inspector employed by an Authorized Inspection Agency who holds a valid National Board Commission, or such other individuals who hold a valid National Board Commission."), .withheld, 258570⟩,
  -- NBIC. National Board Inspection Code.
  ⟨.inactive, "", .yes, .no, "NBIC. National Board Inspection Code.", [], (.fact "NBIC. National Board Inspection Code."), .withheld, 258571⟩,
  -- NFPA. National Fire Protection Agency.
  ⟨.inactive, "", .yes, .no, "NFPA. National Fire Protection Agency.", [], (.fact "NFPA. National Fire Protection Agency."), .withheld, 258572⟩,
  -- Operator. A person who operates a Boiler, Pressure Vessel, steam engine, and their Appurtenances.
  ⟨.inactive, "", .yes, .no, "Operator. A person who operates a Boiler, Pressure Vessel, steam engine, and their Appurtenances.", [], (.fact "Operator. A person who operates a Boiler, Pressure Vessel, steam engine, and their Appurtenances."), .withheld, 258573⟩
]
def art14441p3 : Array Rule := #[
  -- Owner/User. Any person, firm or corporation legally responsible for the safe operation and maintenance of any pressure-retaining item, steam engine or their Appurtenances pursuant to M.G.L. c. 146, and 522 CMR.
  ⟨.inactive, "", .yes, .no, "Owner/User. Any person, firm or corporation legally responsible for the safe operation and maintenance of any pressure-retaining item, steam engine or their Appurtenances pursuant to M.G.L. c. 146, and 522 CMR.", [], (.fact "Owner/User. Any person, firm or corporation legally responsible for the safe operation and maintenance of any pressure-retaining item, steam engine or their Appurtenances pursuant to M.G.L. c. 146, and 522 CMR."), .withheld, 258574⟩,
  -- Pressure Vessel. A vessel in which the pressure is obtained from an external source or by the application of heat from an indirect source or from a direct source, other than a Boiler. “R” Certificate Holder.
  ⟨.inactive, "", .yes, .no, "Pressure Vessel. A vessel in which the pressure is obtained from an external source or by the application of heat from an indirect source or from a direct source, other than a Boiler. “R” Certificate Holder.", [], (.fact "Pressure Vessel. A vessel in which the pressure is obtained from an external source or by the application of heat from an indirect source or from a direct source, other than a Boiler. “R” Certificate Holder."), .withheld, 258575⟩,
  -- An organization in possession of a valid “R” Certificate of Authorization issued by the National Board pursuant to the NBIC.
  ⟨.inactive, "", .yes, .no, "An organization in possession of a valid “R” Certificate of Authorization issued by the National Board pursuant to the NBIC.", [], (.fact "An organization in possession of a valid “R” Certificate of Authorization issued by the National Board pursuant to the NBIC."), .withheld, 258576⟩,
  -- R-1 Forms. Report of repair form provided in accordance with the NBIC.
  ⟨.inactive, "", .yes, .no, "R-1 Forms. Report of repair form provided in accordance with the NBIC.", [], (.fact "R-1 Forms. Report of repair form provided in accordance with the NBIC."), .withheld, 258577⟩,
  -- R-2 Forms. Report of alteration form provided in accordance with the NBIC.
  ⟨.inactive, "", .yes, .no, "R-2 Forms. Report of alteration form provided in accordance with the NBIC.", [], (.fact "R-2 Forms. Report of alteration form provided in accordance with the NBIC."), .withheld, 258578⟩,
  -- Refrigeration System. A combination of interconnected parts forming a closed circuit in which refrigerant is circulated for the purpose of extracting, then rejecting, heat.
  ⟨.inactive, "", .yes, .no, "Refrigeration System. A combination of interconnected parts forming a closed circuit in which refrigerant is circulated for the purpose of extracting, then rejecting, heat.", [], (.fact "Refrigeration System. A combination of interconnected parts forming a closed circuit in which refrigerant is circulated for the purpose of extracting, then rejecting, heat."), .withheld, 258579⟩,
  -- (a) Absorption System. A refrigerating system in which the gas evolved in the evaporator is taken up by an absorber or adsorber.
  ⟨.inactive, "", .yes, .no, "(a) Absorption System. A refrigerating system in which the gas evolved in the evaporator is taken up by an absorber or adsorber.", [], (.fact "(a) Absorption System. A refrigerating system in which the gas evolved in the evaporator is taken up by an absorber or adsorber."), .withheld, 258580⟩,
  -- (b) Sealed Absorption System. A unit system or Group 2 refrigerants only, in which all refrigerant-containing parts are made permanently tight by welding or brazing against refrigerant loss.
  ⟨.inactive, "", .yes, .no, "(b) Sealed Absorption System. A unit system or Group 2 refrigerants only, in which all refrigerant-containing parts are made permanently tight by welding or brazing against refrigerant loss.", [], (.fact "(b) Sealed Absorption System. A unit system or Group 2 refrigerants only, in which all refrigerant-containing parts are made permanently tight by welding or brazing against refrigerant loss."), .withheld, 258581⟩,
  -- (c) Self-contained System. A complete, factory-assembled and factory-tested system that is shipped in one or more sections, and has no refrigerant-containing parts that are joined in the field by other than companion or block valves.
  ⟨.inactive, "", .yes, .no, "(c) Self-contained System. A complete, factory-assembled and factory-tested system that is shipped in one or more sections, and has no refrigerant-containing parts that are joined in the field by other than companion or block valves.", [], (.fact "(c) Self-contained System. A complete, factory-assembled and factory-tested system that is shipped in one or more sections, and has no refrigerant-containing parts that are joined in the field by other than companion or block valves."), .withheld, 258582⟩,
  -- (d) Unit System. A self-contained system which has been assembled and tested prior to its installation, and which is installed without connecting any refrigerant-containing parts.
  ⟨.inactive, "", .yes, .no, "(d) Unit System. A self-contained system which has been assembled and tested prior to its installation, and which is installed without connecting any refrigerant-containing parts.", [], (.fact "(d) Unit System. A self-contained system which has been assembled and tested prior to its installation, and which is installed without connecting any refrigerant-containing parts."), .withheld, 258583⟩,
  -- A unit system may include factory-assembled companion or block valves.
  ⟨.inactive, "", .yes, .no, "A unit system may include factory-assembled companion or block valves.", [], (.fact "A unit system may include factory-assembled companion or block valves."), .withheld, 258584⟩,
  -- Repair. The work necessary to restore pressure-retaining items to a safe and satisfactory operating condition pursuant to the NBIC.
  ⟨.inactive, "", .yes, .no, "Repair. The work necessary to restore pressure-retaining items to a safe and satisfactory operating condition pursuant to the NBIC.", [], (.fact "Repair. The work necessary to restore pressure-retaining items to a safe and satisfactory operating condition pursuant to the NBIC."), .withheld, 258585⟩,
  -- Reportable Accidents/Incidents. Accidents or incidents that result in Serious Injury/Illness, or damage that results in the Boiler or Pressure Vessel being removed from service for work other than routine or scheduled maintenance, or Routine Repair work in accordance with the NBIC Part 3.
  ⟨.inactive, "", .yes, .no, "Reportable Accidents/Incidents. Accidents or incidents that result in Serious Injury/Illness, or damage that results in the Boiler or Pressure Vessel being removed from service for work other than routine or scheduled maintenance, or Routine Repair work in accordance with the NBIC Part 3.", [], (.fact "Reportable Accidents/Incidents. Accidents or incidents that result in Serious Injury/Illness, or damage that results in the Boiler or Pressure Vessel being removed from service for work other than routine or scheduled maintenance, or Routine Repair work in accordance with the NBIC Part 3."), .withheld, 258586⟩,
  -- Routine Repair. Repairs for which the requirement for in-process involvement by the District Engineering Inspector or Authorized Inspector and stamping by the “R” Certificate Holder may be waived as determined by the Chief and the District Engineering Inspector or Authorized Inspector in accordance with the NBIC and documented on an R-1 Form as a “Routine Repair” under the Remarks section.
  ⟨.inactive, "", .yes, .no, "Routine Repair. Repairs for which the requirement for in-process involvement by the District Engineering Inspector or Authorized Inspector and stamping by the “R” Certificate Holder may be waived as determined by the Chief and the District Engineering Inspector or Authorized Inspector in accordance with the NBIC and documented on an R-1 Form as a “Routine Repair” under the Remarks section.", [], (.fact "Routine Repair. Repairs for which the requirement for in-process involvement by the District Engineering Inspector or Authorized Inspector and stamping by the “R” Certificate Holder may be waived as determined by the Chief and the District Engineering Inspector or Authorized Inspector in accordance with the NBIC and documented on an R-1 Form as a “Routine Repair” under the Remarks section."), .withheld, 258587⟩,
  -- Serious Injury/Illness. A personal injury/illness that results in death, dismemberment, significant disfigurement, permanent loss of the use of a body organ, member, function or system, a compound fracture or other significant injury/illness that requires immediate admission and overnight hospitalization and observation by a licensed physician.
  ⟨.inactive, "", .yes, .no, "Serious Injury/Illness. A personal injury/illness that results in death, dismemberment, significant disfigurement, permanent loss of the use of a body organ, member, function or system, a compound fracture or other significant injury/illness that requires immediate admission and overnight hospitalization and observation by a licensed physician.", [], (.fact "Serious Injury/Illness. A personal injury/illness that results in death, dismemberment, significant disfigurement, permanent loss of the use of a body organ, member, function or system, a compound fracture or other significant injury/illness that requires immediate admission and overnight hospitalization and observation by a licensed physician."), .withheld, 258588⟩,
  -- Temporary Use Boiler. A portable Boiler which is installed for not more than one year.
  ⟨.inactive, "", .yes, .no, "Temporary Use Boiler. A portable Boiler which is installed for not more than one year.", [], (.fact "Temporary Use Boiler. A portable Boiler which is installed for not more than one year."), .withheld, 258589⟩,
  -- Ton of Refrigeration. The removal of heat at a rate of 12,000 Btu/hr.
  ⟨.inactive, "", .yes, .no, "Ton of Refrigeration. The removal of heat at a rate of 12,000 Btu/hr.", [], (.fact "Ton of Refrigeration. The removal of heat at a rate of 12,000 Btu/hr."), .withheld, 258590⟩
]
def art14441 : Article := ⟨14441,"522 CMR 1.01",((art14441p0 ++ art14441p1) ++ (art14441p2 ++ art14441p3))⟩

-- 522 CMR 1.02 https://www.mass.gov/regulations/522-CMR-100-general-provisions
def art14442p0 : Array Rule := #[
  -- (4) Any person aggrieved by the Board’s decision made after an adjudicatory hearing may appeal to the Superior Court in accordance with M.G.L. c. 30A, § 14.
  ⟨.inactive, "", .yes, .no, "(4) Any person aggrieved by the Board’s decision made after an adjudicatory hearing may appeal to the Superior Court in accordance with M.G.L. c. 30A, § 14.", [], (.fact "(4) Any person aggrieved by the Board’s decision made after an adjudicatory hearing may appeal to the Superior Court in accordance with M.G.L. c. 30A, § 14."), .withheld, 258591⟩,
  -- (5) All petitions and inquiries to the Board shall be submitted in writing.
  ⟨.inactive, "", .yes, .no, "(5) All petitions and inquiries to the Board shall be submitted in writing.", [], (.fact "(5) All petitions and inquiries to the Board shall be submitted in writing."), .withheld, 258592⟩,
  -- (6) All requests for extension of the inspectional requirement approved or disapproved by the Chief shall bee reviewed and entered into record bu the Board.
  ⟨.inactive, "", .yes, .no, "(6) All requests for extension of the inspectional requirement approved or disapproved by the Chief shall bee reviewed and entered into record bu the Board.", [], (.fact "(6) All requests for extension of the inspectional requirement approved or disapproved by the Chief shall bee reviewed and entered into record bu the Board."), .withheld, 258593⟩
]
def art14442 : Article := ⟨14442,"522 CMR 1.02",art14442p0⟩

-- 522 CMR 1.03 https://www.mass.gov/regulations/522-CMR-100-general-provisions
def art14443p0 : Array Rule := #[
  -- The standards listed in 522 CMR 1.03 are adopted and hereby incorporated as part of 522 CMR.
  ⟨.statement, "", .yes, .no, "The standards listed in 522 CMR 1.03 are adopted and hereby incorporated as part of 522 CMR.", [], (.fact "The standards listed in 522 CMR 1.03 are adopted and hereby incorporated as part of 522 CMR."), .nonoperative, 258594⟩,
  -- Boilers and Pressure Vessels subject to 522 CMR shall be constructed in accordance with the ASME standards, or other recognized engineering standards in effect at the time of the manufacture.
  ⟨.duty, "Boilers and Pressure Vessels", (.fact "subject to 522 CMR"), .no, "be constructed in accordance with the ASME standards, or other recognized engineering standards in effect at the time of the manufacture", [], (.fact "be constructed in accordance with the ASME standards, or other recognized engineering standards in effect at the time of the manufacture"), .review, 258595⟩,
  -- References to the external standards throughout 522 CMR shall be to the specific external standards adopted in 522 CMR 1.03, unless otherwise clearly stated.
  ⟨.duty, "References to the external standards throughout 522 CMR", .yes, (.fact "unless otherwise clearly stated"), "be to the specific external standards adopted in 522 CMR 1.03", [], (.fact "be to the specific external standards adopted in 522 CMR 1.03"), .review, 258596⟩,
  -- ANSI/ASHRAE 15-2022 Safety Standard for Refrigeration Systems 34-2022 Designation and Safety Classification of Refrigerants ANSI/IIAR 1-2022 Standards for Definitions and Terminology Used in IIAR Standards 2-2021 Standard for Design of Safe Closed-Circuit Ammonia Refrigeration Systems 4-2020 Installation of Closed-Circuit Ammonia Refrigeration Systems 6-2019 Standards for Inspection, Testing, and Maintenance of Closed-Circuit Ammonia Refrigeration Systems 9-2020 Standard for Minimum System Safety Requirements for Existing Closed-Circuit Ammonia Refrigeration Systems ASME Code for Pressure Piping, B31 B31.1-2020 Power Piping B31.3-2020 Process Piping B31.5-2019 Refrigeration Piping and Heat Transfer Components B31.9-2020 Building Service Piping ASME Boiler and Pressure Vessel Code, 2021 Section I – Rules for Construction of Power Boilers Section II – Materials !
  ⟨.statement, "", .yes, .no, "ANSI/ASHRAE 15-2022 Safety Standard for Refrigeration Systems 34-2022 Designation and Safety Classification of Refrigerants ANSI/IIAR 1-2022 Standards for Definitions and Terminology Used in IIAR Standards 2-2021 Standard for Design of Safe Closed-Circuit Ammonia Refrigeration Systems 4-2020 Installation of Closed-Circuit Ammonia Refrigeration Systems 6-2019 Standards for Inspection, Testing, and Maintenance of Closed-Circuit Ammonia Refrigeration Systems 9-2020 Standard for Minimum System Safety Requirements for Existing Closed-Circuit Ammonia Refrigeration Systems ASME Code for Pressure Piping, B31 B31.1-2020 Power Piping B31.3-2020 Process Piping B31.5-2019 Refrigeration Piping and Heat Transfer Components B31.9-2020 Building Service Piping ASME Boiler and Pressure Vessel Code, 2021 Section I – Rules for Construction of Power Boilers Section II – Materials !", [], (.fact "ANSI/ASHRAE 15-2022 Safety Standard for Refrigeration Systems 34-2022 Designation and Safety Classification of Refrigerants ANSI/IIAR 1-2022 Standards for Definitions and Terminology Used in IIAR Standards 2-2021 Standard for Design of Safe Closed-Circuit Ammonia Refrigeration Systems 4-2020 Installation of Closed-Circuit Ammonia Refrigeration Systems 6-2019 Standards for Inspection, Testing, and Maintenance of Closed-Circuit Ammonia Refrigeration Systems 9-2020 Standard for Minimum System Safety Requirements for Existing Closed-Circuit Ammonia Refrigeration Systems ASME Code for Pressure Piping, B31 B31.1-2020 Power Piping B31.3-2020 Process Piping B31.5-2019 Refrigeration Piping and Heat Transfer Components B31.9-2020 Building Service Piping ASME Boiler and Pressure Vessel Code, 2021 Section I – Rules for Construction of Power Boilers Section II – Materials !"), .nonoperative, 258597⟩,
  -- Part A – Ferrous Materials Specifications !
  ⟨.statement, "", .yes, .no, "Part A – Ferrous Materials Specifications !", [], (.fact "Part A – Ferrous Materials Specifications !"), .nonoperative, 258598⟩,
  -- Part B – Nonferrous Materials Specifications !
  ⟨.statement, "", .yes, .no, "Part B – Nonferrous Materials Specifications !", [], (.fact "Part B – Nonferrous Materials Specifications !"), .nonoperative, 258599⟩,
  -- Part C – Specifications for Welding Rods Electrodes and Filler Metals !
  ⟨.statement, "", .yes, .no, "Part C – Specifications for Welding Rods Electrodes and Filler Metals !", [], (.fact "Part C – Specifications for Welding Rods Electrodes and Filler Metals !"), .nonoperative, 258600⟩,
  -- Part D – Properties Section III – Rules for Construction of Nuclear Facility Components Section IV – Rules for Construction of Heating Boilers Section VIII – Rules for Construction of Pressure Vessels Section IX – Welding, Brazing and Fusing Qualifications Section X – Fiber-reinforced Plastic Pressure Vessels Section XI – Division 1 Rules for In-service Inspection of Nuclear Power Plant Components Section XIII – Rules for Overpressure Protection ASME CSD-1-2021 Controls and Safety Devices for Automatically Fired Boilers Part CG: General Part CM: Testing and Maintenance Part CW: Steam and Waterside Control National Board Inspection Code, 2021 Edition !
  ⟨.statement, "", .yes, .no, "Part D – Properties Section III – Rules for Construction of Nuclear Facility Components Section IV – Rules for Construction of Heating Boilers Section VIII – Rules for Construction of Pressure Vessels Section IX – Welding, Brazing and Fusing Qualifications Section X – Fiber-reinforced Plastic Pressure Vessels Section XI – Division 1 Rules for In-service Inspection of Nuclear Power Plant Components Section XIII – Rules for Overpressure Protection ASME CSD-1-2021 Controls and Safety Devices for Automatically Fired Boilers Part CG: General Part CM: Testing and Maintenance Part CW: Steam and Waterside Control National Board Inspection Code, 2021 Edition !", [], (.fact "Part D – Properties Section III – Rules for Construction of Nuclear Facility Components Section IV – Rules for Construction of Heating Boilers Section VIII – Rules for Construction of Pressure Vessels Section IX – Welding, Brazing and Fusing Qualifications Section X – Fiber-reinforced Plastic Pressure Vessels Section XI – Division 1 Rules for In-service Inspection of Nuclear Power Plant Components Section XIII – Rules for Overpressure Protection ASME CSD-1-2021 Controls and Safety Devices for Automatically Fired Boilers Part CG: General Part CM: Testing and Maintenance Part CW: Steam and Waterside Control National Board Inspection Code, 2021 Edition !"), .nonoperative, 258601⟩,
  -- Part 1 – Installation ! Part 2 – Inspection !
  ⟨.statement, "", .yes, .no, "Part 1 – Installation ! Part 2 – Inspection !", [], (.fact "Part 1 – Installation ! Part 2 – Inspection !"), .nonoperative, 258602⟩,
  -- Part 3 – Repairs and Alterations !
  ⟨.statement, "", .yes, .no, "Part 3 – Repairs and Alterations !", [], (.fact "Part 3 – Repairs and Alterations !"), .nonoperative, 258603⟩,
  -- Part 4 – Pressure Relief Devices NFPA 85 Boiler and Combustion Systems Hazards Code – 2019 Edition
  ⟨.statement, "", .yes, .no, "Part 4 – Pressure Relief Devices NFPA 85 Boiler and Combustion Systems Hazards Code – 2019 Edition", [], (.fact "Part 4 – Pressure Relief Devices NFPA 85 Boiler and Combustion Systems Hazards Code – 2019 Edition"), .nonoperative, 258604⟩
]
def art14443 : Article := ⟨14443,"522 CMR 1.03",art14443p0⟩

-- 522 CMR 1.04 https://www.mass.gov/regulations/522-CMR-100-general-provisions
def art14444p0 : Array Rule := #[
  -- (1) Enforcement. Pursuant to M.G.L. c. 146, § 5, the Division shall enforce M.G.L. 146, and 522 CMR, except when otherwise provided.
  ⟨.duty, "Enforcement. Pursuant to M.G.L. c. 146, § 5, the Division", .yes, (.fact "except when otherwise provided"), "enforce M.G.L. 146, and 522 CMR", [], (.fact "enforce M.G.L. 146, and 522 CMR"), .review, 258605⟩,
  -- (2) District Engineering Inspectors may enter any premises pursuant to M.G.L. c. 146, § 5.
  ⟨.permission, "District Engineering Inspectors", .yes, .no, "enter any premises pursuant to M.G.L. c. 146, § 5", [], (.fact "enter any premises pursuant to M.G.L. c. 146, § 5"), .review, 258606⟩,
  -- (3) Inspection. A District Engineering Inspector shall perform the First Inspection of a Boiler or Pressure Vessel as required by M.G.L. c. 146, § 6.
  ⟨.duty, "Inspection. A District Engineering Inspector", .yes, .no, "perform the First Inspection of a Boiler or Pressure Vessel as required by M.G.L. c. 146, § 6", [], (.fact "perform the First Inspection of a Boiler or Pressure Vessel as required by M.G.L. c. 146, § 6"), .review, 258607⟩,
  -- (a) Boilers. All Boilers and their Appurtenances shall be thoroughly inspected externally and internally under the specifications of 522 CMR 2.00: Power Boilers and 4.00: Heating Boilers and Other Heat Storage Sources, except those specified in M.G.L. c. 146, § 7, which includes: 1.
  ⟨.duty, "Boilers. All Boilers and their Appurtenances", .yes, (.fact "except those specified in M.G.L. c. 146, § 7, which includes: 1"), "be thoroughly inspected externally and internally under the specifications of 522 CMR 2.00: Power Boilers and 4.00: Heating Boilers and Other Heat Storage Sources", [], (.fact "be thoroughly inspected externally and internally under the specifications of 522 CMR 2.00: Power Boilers and 4.00: Heating Boilers and Other Heat Storage Sources"), .review, 258608⟩,
  -- Boilers of railroad locomotives, motor vehicles or steam fire engines brought into the Commonwealth for temporary use in times of emergency;
  ⟨.statement, "", .yes, .no, "Boilers of railroad locomotives, motor vehicles or steam fire engines brought into the Commonwealth for temporary use in times of emergency;", [], (.fact "Boilers of railroad locomotives, motor vehicles or steam fire engines brought into the Commonwealth for temporary use in times of emergency;"), .nonoperative, 258609⟩,
  -- 2. Boilers used in private residences;
  ⟨.statement, "", .yes, .no, "2. Boilers used in private residences;", [], (.fact "2. Boilers used in private residences;"), .nonoperative, 258610⟩,
  -- 3. Boilers used for heating purposes which carry pressures not exceeding 15 pounds to the square inch and have less than four square feet of grate surface;
  ⟨.statement, "", .yes, .no, "3. Boilers used for heating purposes which carry pressures not exceeding 15 pounds to the square inch and have less than four square feet of grate surface;", [⟨"not exceeding 15 pounds",.le,15,1,"pound"⟩], (.fact "3. Boilers used for heating purposes which carry pressures not exceeding 15 pounds to the square inch and have less than four square feet of grate surface;"), .nonoperative, 258611⟩,
  -- 4. Boilers of not more than three horsepower;
  ⟨.statement, "", .yes, .no, "4. Boilers of not more than three horsepower;", [], (.fact "4. Boilers of not more than three horsepower;"), .nonoperative, 258612⟩,
  -- 5. Boilers under the jurisdiction of the United States;
  ⟨.statement, "", .yes, .no, "5. Boilers under the jurisdiction of the United States;", [], (.fact "5. Boilers under the jurisdiction of the United States;"), .nonoperative, 258613⟩,
  -- and 6. Boilers used exclusively for horticultural or agricultural purposes.
  ⟨.statement, "", .yes, .no, "and 6. Boilers used exclusively for horticultural or agricultural purposes.", [], (.fact "and 6. Boilers used exclusively for horticultural or agricultural purposes."), .nonoperative, 258614⟩,
  -- (b) Air Tanks. All Air Tanks and their Appurtenances, except those specified in M.G.L. c. 146, § 34, shall be thoroughly inspected externally or internally consistent with the specifications set forth in 522 CMR 7.00: Air Tanks at least once every two years when the following criteria are met: 1. design MAWP greater than 50 PSI;
  ⟨.duty, "Air Tanks. All Air Tanks and their Appurtenances, § 34", (.fact "when the following criteria are met: 1. design MAWP greater than 50 PSI"), (.fact "except those specified in M.G.L. c. 146"), "be thoroughly inspected externally or internally consistent with the specifications set forth in 522 CMR 7.00: Air Tanks at least once every two years", [], (.fact "be thoroughly inspected externally or internally consistent with the specifications set forth in 522 CMR 7.00: Air Tanks at least once every two years"), .review, 258615⟩,
  -- and 2. greater than six inches internal diameter;
  ⟨.statement, "", .yes, .no, "and 2. greater than six inches internal diameter;", [⟨"greater than six inches",.gt,6,1,"inch"⟩], (.fact "and 2. greater than six inches internal diameter;"), .nonoperative, 258616⟩,
  -- and 3. internal volume greater than one cubic foot.
  ⟨.statement, "", .yes, .no, "and 3. internal volume greater than one cubic foot.", [], (.fact "and 3. internal volume greater than one cubic foot."), .nonoperative, 258617⟩,
  -- (c) Massachusetts Tag Number. 1. Every Boiler, Pressure Vessel, and Refrigeration and Air Conditioning System which has been inspected by the Division shall be given a registration number upon a nonferrous metal tag authorized by the Board.
  ⟨.duty, "Massachusetts Tag Number. 1. Every Boiler, Pressure Vessel, and Refrigeration and Air Conditioning System", (.both (.fact "upon a nonferrous metal tag authorized by the Board") (.fact "which has been inspected by the Division")), .no, "be given a registration number", [], (.fact "be given a registration number"), .review, 258618⟩,
  -- The tag shall be held by nonferrous wire in a conspicuous place on the unit and no person, except a District Engineering Inspector, shall remove the tag.
  ⟨.duty, "The tag", .yes, (.fact "except a District Engineering Inspector, shall remove the tag"), "be held by nonferrous wire in a conspicuous place on the unit and no person", [], (.fact "be held by nonferrous wire in a conspicuous place on the unit and no person"), .review, 258619⟩,
  -- 2. Authorized Inspection Agencies shall be furnished tag numbers by the Chief for Refrigeration and Air Conditioning systems, or hot water Boiler systems.
  ⟨.duty, "2. Authorized Inspection Agencies", .yes, .no, "be furnished tag numbers by the Chief for Refrigeration and Air Conditioning systems, or hot water Boiler systems", [], (.fact "be furnished tag numbers by the Chief for Refrigeration and Air Conditioning systems, or hot water Boiler systems"), .review, 258620⟩,
  -- The Authorized Inspection Agencies shall furnish tags, authorized by the Board, upon which shall be the tag number.
  ⟨.duty, "The Authorized Inspection Agencies", (.fact "upon which shall be the tag number"), .no, "furnish tags, authorized by the Board", [], (.fact "furnish tags, authorized by the Board"), .review, 258621⟩,
  -- The tag shall be made of non-ferrous metal and attached in a conspicuous place on the unit.
  ⟨.duty, "The tag", .yes, .no, "be made of non-ferrous metal and attached in a conspicuous place on the unit", [], (.fact "be made of non-ferrous metal and attached in a conspicuous place on the unit"), .review, 258622⟩
]
def art14444 : Article := ⟨14444,"522 CMR 1.04",art14444p0⟩

-- 522 CMR 1.05 https://www.mass.gov/regulations/522-CMR-100-general-provisions
def art14445p0 : Array Rule := #[
  -- (1) Application. An Owner/User or an Engineer in Charge may apply to the Board for a variance from 522 CMR.
  ⟨.permission, "Application. An Owner/User or an Engineer in Charge", .yes, .no, "apply to the Board for a variance from 522 CMR", [], (.fact "apply to the Board for a variance from 522 CMR"), .review, 258623⟩,
  -- In order for the Board to approve a variance, the applicant shall demonstrate that such approval would not compromise public safety or otherwise undermine the purpose of 522 CMR.
  ⟨.duty, "In order for the Board to approve a variance, the applicant", .yes, .no, "demonstrate that such approval would not compromise public safety or otherwise undermine the purpose of 522 CMR", [], (.fact "demonstrate that such approval would not compromise public safety or otherwise undermine the purpose of 522 CMR"), .review, 258624⟩,
  -- Application for a variance shall be made on a form approved by the Board for this purpose with supporting documentation and shall be signed by the applicant.
  ⟨.duty, "Application for a variance", .yes, .no, "be made on a form approved by the Board for this purpose with supporting documentation and shall be signed by the applicant", [], (.both (.fact "be made on a form approved by the Board for this purpose with supporting documentation") (.fact "be signed by the applicant")), .review, 258625⟩,
  -- (2) Upon receipt of an application for variance, the Board shall review the application with supporting documentation.
  ⟨.duty, "the Board", (.fact "Upon receipt of an application for variance"), .no, "review the application with supporting documentation", [], (.fact "review the application with supporting documentation"), .draft, 258626⟩,
  -- The Board may either: (a) Grant the variance as requested or with conditions that the Board deems appropriate;
  ⟨.permission, "The Board", .yes, .no, "either: (a) Grant the variance as requested or with conditions that the Board deems appropriate", [], (.fact "either: (a) Grant the variance as requested or with conditions that the Board deems appropriate"), .review, 258627⟩,
  -- (b) Deny the variance request; (c) Request additional information/clarification from the applicant;
  ⟨.statement, "", .yes, .no, "(b) Deny the variance request; (c) Request additional information/clarification from the applicant;", [], (.fact "(b) Deny the variance request; (c) Request additional information/clarification from the applicant;"), .nonoperative, 258628⟩,
  -- or (d) Commence an adjudicatory hearing to further review the variance request.
  ⟨.statement, "", .yes, .no, "or (d) Commence an adjudicatory hearing to further review the variance request.", [], (.fact "or (d) Commence an adjudicatory hearing to further review the variance request."), .nonoperative, 258629⟩,
  -- Hearings will be held in accordance with the provisions of M.G.L. c. 30A, and 801 CMR 1.02: Informal/Fair Hearing Rules.
  ⟨.procedure, "Hearings", .yes, .no, "be held in accordance with the provisions of M.G.L. c. 30A, and 801 CMR 1.02: Informal/Fair Hearing Rules", [], (.fact "be held in accordance with the provisions of M.G.L. c. 30A, and 801 CMR 1.02: Informal/Fair Hearing Rules"), .review, 258630⟩,
  -- (3) Appeals. Any person aggrieved by the Board’s decision made after an adjudicatory hearing may appeal to the Superior Court in accordance with M.G.L. c. 30A, § 14.
  ⟨.permission, "Appeals. Any person aggrieved by the Board’s decision made after an adjudicatory hearing", .yes, .no, "appeal to the Superior Court in accordance with M.G.L. c. 30A, § 14", [], (.fact "appeal to the Superior Court in accordance with M.G.L. c. 30A, § 14"), .review, 258631⟩
]
def art14445 : Article := ⟨14445,"522 CMR 1.05",art14445p0⟩

-- 522 CMR 1.06 https://www.mass.gov/regulations/522-CMR-100-general-provisions
def art14446p0 : Array Rule := #[
  -- (1) Application. Pursuant to M.G.L. c. 146, § 6, an Owner/User or Engineer in Charge may apply to the Chief for an extension of a Certificate prior to its expiration.
  ⟨.permission, "Application. Pursuant to M.G.L. c. 146, § 6, an Owner/User or Engineer in Charge", .yes, .no, "apply to the Chief for an extension of a Certificate prior to its expiration", [], (.fact "apply to the Chief for an extension of a Certificate prior to its expiration"), .review, 258632⟩,
  -- The extension period shall not exceed six months.
  ⟨.ban, "The extension period", .yes, .no, "exceed six months", [⟨"shall not exceed six months",.le,6,1,"month"⟩], (.fact "exceed six months"), .draft, 258633⟩,
  -- (a) Application for an inspection extension shall be made on a form approved by the Board for this purpose, shall be signed by the applicant, and shall include a letter from an Authorized Inspector or, if not insured, a letter from a District Engineering Inspector.
  ⟨.duty, "Application for an inspection extension", (.fact "if not insured, a letter from a District Engineering Inspector"), .no, "be made on a form approved by the Board for this purpose, shall be signed by the applicant, and shall include a letter from an Authorized Inspector or", [], (.fact "be made on a form approved by the Board for this purpose, shall be signed by the applicant, and shall include a letter from an Authorized Inspector or"), .review, 258634⟩,
  -- The letter shall provide guidance to the Chief on the condition of the Boiler.
  ⟨.duty, "The letter", .yes, .no, "provide guidance to the Chief on the condition of the Boiler", [], (.fact "provide guidance to the Chief on the condition of the Boiler"), .draft, 258635⟩,
  -- (b) Upon receipt of an application, the Chief shall review the request as soon as practicable and make a decision to either: 1.
  ⟨.duty, "the Chief", (.fact "Upon receipt of an application"), .no, "review the request as soon as practicable and make a decision to either: 1", [], (.both (.fact "review the request as soon as practicable") (.fact "make a decision to either: 1")), .draft, 258636⟩,
  -- Grant the extension as requested; 2.
  ⟨.statement, "", .yes, .no, "Grant the extension as requested; 2.", [], (.fact "Grant the extension as requested; 2."), .nonoperative, 258637⟩,
  -- Grant the extension with conditions;
  ⟨.statement, "", .yes, .no, "Grant the extension with conditions;", [], (.fact "Grant the extension with conditions;"), .nonoperative, 258638⟩,
  -- 3. Deny the extension request; or 4.
  ⟨.statement, "", .yes, .no, "3. Deny the extension request; or 4.", [], (.fact "3. Deny the extension request; or 4."), .nonoperative, 258639⟩,
  -- Request additional information. (2) Any person aggrieved by the Chief’s decision may file a request for review by the Board.
  ⟨.permission, "Request additional information. (2) Any person aggrieved by the Chief’s decision", .yes, .no, "file a request for review by the Board", [], (.fact "file a request for review by the Board"), .draft, 258640⟩,
  -- (3) Board Action. Upon receipt of an appeal, the Board shall review the request as soon as practicable and make a decision to either:
  ⟨.duty, "Board Action. the Board", (.fact "Upon receipt of an appeal"), .no, "review the request as soon as practicable and make a decision to either", [], (.both (.fact "review the request as soon as practicable") (.fact "make a decision to either")), .review, 258641⟩,
  -- (a) Grant the extension as requested;
  ⟨.statement, "", .yes, .no, "(a) Grant the extension as requested;", [], (.fact "(a) Grant the extension as requested;"), .nonoperative, 258642⟩,
  -- (b) Grant the extension with conditions;
  ⟨.statement, "", .yes, .no, "(b) Grant the extension with conditions;", [], (.fact "(b) Grant the extension with conditions;"), .nonoperative, 258643⟩,
  -- (c) Deny the extension request; (d) Request additional information;
  ⟨.statement, "", .yes, .no, "(c) Deny the extension request; (d) Request additional information;", [], (.fact "(c) Deny the extension request; (d) Request additional information;"), .nonoperative, 258644⟩,
  -- or (e) Commence an adjudicatory hearing to further review the extension request.
  ⟨.statement, "", .yes, .no, "or (e) Commence an adjudicatory hearing to further review the extension request.", [], (.fact "or (e) Commence an adjudicatory hearing to further review the extension request."), .nonoperative, 258645⟩,
  -- Hearings will be held in accordance with the provisions of M.G.L. c. 30A, and 801 CMR
  ⟨.procedure, "Hearings", .yes, .no, "be held in accordance with the provisions of M.G.L. c. 30A, and 801 CMR", [], (.fact "be held in accordance with the provisions of M.G.L. c. 30A, and 801 CMR"), .review, 258646⟩
]
def art14446 : Article := ⟨14446,"522 CMR 1.06",art14446p0⟩

-- 522 CMR 1.07 https://www.mass.gov/regulations/522-CMR-100-general-provisions
def art14447p0 : Array Rule := #[
  -- (1) Whenever a Boiler or Pressure Vessel is determined to be detrimental to public safety by either a District Engineering Inspector or Authorized Inservice Inspector, said Boiler or Pressure Vessel shall be removed from service and Decommissioned.
  ⟨.duty, "said Boiler or Pressure Vessel", (.fact "Whenever a Boiler or Pressure Vessel is determined to be detrimental to public safety by either a District Engineering Inspector or Authorized Inservice Inspector"), .no, "be removed from service and Decommissioned", [], (.fact "be removed from service and Decommissioned"), .review, 258647⟩,
  -- The District Engineering Inspector or Authorized Inservice Inspector shall remove the Certificate of the unsafe or dangerous Boiler or Pressure Vessel.
  ⟨.duty, "The District Engineering Inspector or Authorized Inservice Inspector", .yes, .no, "remove the Certificate of the unsafe or dangerous Boiler or Pressure Vessel", [], (.fact "remove the Certificate of the unsafe or dangerous Boiler or Pressure Vessel"), .review, 258648⟩,
  -- The Authorized Inservice Inspector shall notify the Chief within 14 days after the removal from service of the Boiler or Pressure Vessel, on a form approved by the Chief, the name of the Owner/User, location where the Boiler or Pressure Vessel was removed from service and Decommissioned, and the Mass Tag number of the Decommissioned Boiler or Pressure Vessel.
  ⟨.duty, "The Authorized Inservice Inspector", (.fact "where the Boiler or Pressure Vessel was removed from service and Decommissioned, and the Mass Tag number of the Decommissioned Boiler or Pressure Vessel"), .no, "notify the Chief within 14 days after the removal from service of the Boiler or Pressure Vessel, on a form approved by the Chief, the name of the Owner/User, location", [⟨"within 14 days",.le,14,1,"day"⟩], (.fact "notify the Chief within 14 days after the removal from service of the Boiler or Pressure Vessel, on a form approved by the Chief, the name of the Owner/User, location"), .review, 258649⟩,
  -- (2) Whenever a Boiler or Pressure Vessel has been removed from service and decommissioned it shall have had the fuel source, power, outlet and supply piping permanently disconnected from the Boiler or Pressure Vessel so that it is rendered inoperable.
  ⟨.duty, "", (.fact "Whenever a Boiler or Pressure Vessel has been removed from service and decommissioned it"), .no, "have had the fuel source, power, outlet and supply piping permanently disconnected from the Boiler or Pressure Vessel so that it is rendered inoperable", [], (.fact "have had the fuel source, power, outlet and supply piping permanently disconnected from the Boiler or Pressure Vessel so that it is rendered inoperable"), .review, 258650⟩
]
def art14447 : Article := ⟨14447,"522 CMR 1.07",art14447p0⟩

-- 522 CMR 1.08 https://www.mass.gov/regulations/522-CMR-100-general-provisions
def art14448p0 : Array Rule := #[
  -- All new Boilers, Pressure Vessels, or other pressure-retaining items installed, unless otherwise exempted, shall be designed and constructed in accordance with the ASME Code or a nationally recognized Code of Construction adopted in 522 CMR.
  ⟨.duty, "All new Boilers, Pressure Vessels, or other pressure-retaining items installed", .yes, (.fact "unless otherwise exempted"), "be designed and constructed in accordance with the ASME Code or a nationally recognized Code of Construction adopted in 522 CMR", [], (.fact "be designed and constructed in accordance with the ASME Code or a nationally recognized Code of Construction adopted in 522 CMR"), .review, 258651⟩,
  -- All new pressure-retaining items installed in this jurisdiction shall be marked in accordance with the Code of Construction and shall be registered with the National Board in accordance with NB-264, Criteria for Registration of Boilers, Pressure Vessels and Other Pressure-retaining Items.
  ⟨.duty, "All new pressure-retaining items installed in this jurisdiction", .yes, .no, "be marked in accordance with the Code of Construction and shall be registered with the National Board in accordance with NB-264, Criteria for Registration of Boilers, Pressure Vessels and Other Pressure-retaining Items", [], (.both (.fact "be marked in accordance with the Code of Construction") (.fact "be registered with the National Board in accordance with NB-264, Criteria for Registration of Boilers, Pressure Vessels and Other Pressure-retaining Items")), .review, 258652⟩,
  -- Pressure-relieving devices shall be constructed to the ASME Code and certified by the National Board in accordance with NB-500, Criteria for Certification of Pressure Relief Devices.
  ⟨.duty, "Pressure-relieving devices", .yes, .no, "be constructed to the ASME Code and certified by the National Board in accordance with NB-500, Criteria for Certification of Pressure Relief Devices", [], (.fact "be constructed to the ASME Code and certified by the National Board in accordance with NB-500, Criteria for Certification of Pressure Relief Devices"), .review, 258653⟩,
  -- These registration documents shall be kept on file at the location of the Boiler or Pressure Vessel, and shall be always accessible to the Division and Authorized Inspection Agencies.
  ⟨.duty, "These registration documents", .yes, .no, "be kept on file at the location of the Boiler or Pressure Vessel, and shall be always accessible to the Division and Authorized Inspection Agencies", [], (.both (.fact "be kept on file at the location of the Boiler or Pressure Vessel,") (.fact "be always accessible to the Division and Authorized Inspection Agencies")), .review, 258654⟩
]
def art14448 : Article := ⟨14448,"522 CMR 1.08",art14448p0⟩

-- 522 CMR 1.09 https://www.mass.gov/regulations/522-CMR-100-general-provisions
def art14449p0 : Array Rule := #[
  -- Unless specificallyprovided otherwise in this regulation, anyexisting Boiler, Pressure Vessel or Refrigeration or Air Conditioning System having met the provisions of the applicable laws, codes, rules or regulations in effect at the time such Boiler, Pressure Vessel or Refrigeration or Air Conditioning System was installed, shall be allowed to continue to be operated pursuant to its designated service, provided that the Boiler, Pressure Vessel or Refrigeration or Air Conditioning System has been maintained by the owner in accordance with applicable laws, codes, rules, regulations and manufacturers’ requirements.
  ⟨.duty, "anyexisting Boiler, Pressure Vessel or Refrigeration or Air Conditioning System having met the provisions of the applicable laws, codes, rules or regulations in effect at the time such Boiler, Pressure Vessel or Refrigeration or Air Conditioning System was installed", (.fact "provided that the Boiler, Pressure Vessel or Refrigeration or Air Conditioning System has been maintained by the owner in accordance with applicable laws, codes, rules, regulations and manufacturers’ requirements"), (.fact "Unless specificallyprovided otherwise in this regulation"), "be allowed to continue to be operated pursuant to its designated service", [], (.fact "be allowed to continue to be operated pursuant to its designated service"), .review, 258655⟩,
  -- REGULATORY AUTHORITY 522 CMR 1.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 522 CMR 1.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80.", [], (.fact "REGULATORY AUTHORITY 522 CMR 1.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80."), .nonoperative, 258656⟩
]
def art14449 : Article := ⟨14449,"522 CMR 1.09",art14449p0⟩

-- 522 CMR 10.01 https://www.mass.gov/regulations/522-CMR-1000-material-specifications
def art14450p0 : Array Rule := #[
  -- (1) In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts by reference the ASME Boiler and Pressure Vessel Code II, Materials, 2021 Section Parts A, B, C, and D.
  ⟨.statement, "", .yes, .no, "(1) In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts by reference the ASME Boiler and Pressure Vessel Code II, Materials, 2021 Section Parts A, B, C, and D.", [], (.fact "(1) In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts by reference the ASME Boiler and Pressure Vessel Code II, Materials, 2021 Section Parts A, B, C, and D."), .nonoperative, 258657⟩,
  -- (2) 522 CMR 10.00 shall be applicable to the manufacture and construction of all High Pressure/Power Boilers, nuclear vessels and piping, Low Pressure/Heating Boilers, and unfired Pressure Vessels subject to the provisions of M.G.L. c. 146.
  ⟨.duty, "522 CMR 10.00", (.fact "subject to the provisions of M.G.L. c. 146"), .no, "be applicable to the manufacture and construction of all High Pressure/Power Boilers, nuclear vessels and piping, Low Pressure/Heating Boilers, and unfired Pressure Vessels", [], (.fact "be applicable to the manufacture and construction of all High Pressure/Power Boilers, nuclear vessels and piping, Low Pressure/Heating Boilers, and unfired Pressure Vessels"), .review, 258658⟩,
  -- REGULATORY AUTHORITY 522 CMR 10.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 522 CMR 10.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80.", [], (.fact "REGULATORY AUTHORITY 522 CMR 10.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80."), .nonoperative, 258659⟩,
  -- (Mass. Register #1539, 1/17/2025)
  ⟨.statement, "", .yes, .no, "(Mass. Register #1539, 1/17/2025)", [], (.fact "(Mass. Register #1539, 1/17/2025)"), .nonoperative, 258660⟩
]
def art14450 : Article := ⟨14450,"522 CMR 10.01",art14450p0⟩

-- 522 CMR 11.01 https://www.mass.gov/regulations/522-CMR-1100-welding-specifications
def art14451p0 : Array Rule := #[
  -- (1) In accordance with the provisions of M.G.L. c. 146, §§ 2 and 35, the Board adopts by reference the 2021 ASME Boiler and Pressure Vessel Code Section IX, Welding, Brazing and Fusing Qualifications.
  ⟨.statement, "", .yes, .no, "(1) In accordance with the provisions of M.G.L. c. 146, §§ 2 and 35, the Board adopts by reference the 2021 ASME Boiler and Pressure Vessel Code Section IX, Welding, Brazing and Fusing Qualifications.", [], (.fact "(1) In accordance with the provisions of M.G.L. c. 146, §§ 2 and 35, the Board adopts by reference the 2021 ASME Boiler and Pressure Vessel Code Section IX, Welding, Brazing and Fusing Qualifications."), .nonoperative, 258661⟩,
  -- (2) 522 CMR 11.00 shall be applicable to all High Pressure/Power Boilers, nuclear vessels and piping, Low Pressure/Heating Boilers, and unfired Pressure Vessels subject to the provisions of M.G.L. c. 146.
  ⟨.duty, "522 CMR 11.00", (.fact "subject to the provisions of M.G.L. c. 146"), .no, "be applicable to all High Pressure/Power Boilers, nuclear vessels and piping, Low Pressure/Heating Boilers, and unfired Pressure Vessels", [], (.fact "be applicable to all High Pressure/Power Boilers, nuclear vessels and piping, Low Pressure/Heating Boilers, and unfired Pressure Vessels"), .review, 258662⟩,
  -- REGULATORY AUTHORITY 522 CMR 11.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 522 CMR 11.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80.", [], (.fact "REGULATORY AUTHORITY 522 CMR 11.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80."), .nonoperative, 258663⟩,
  -- (Mass. Register #1539, 1/17/2025)
  ⟨.statement, "", .yes, .no, "(Mass. Register #1539, 1/17/2025)", [], (.fact "(Mass. Register #1539, 1/17/2025)"), .nonoperative, 258664⟩
]
def art14451 : Article := ⟨14451,"522 CMR 11.01",art14451p0⟩

-- 522 CMR 12.01 https://www.mass.gov/regulations/522-CMR-1200-fiberglass-reinforced-plastic-pressure-vessels
def art14452p0 : Array Rule := #[
  -- (1) In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts by reference the ASME Boiler and Pressure Vessel Code X, Fiber-reinforced Plastic Pressure 2021 Section Vessels. (2) 522 CMR 12.00 shall be applicable to the Construction, Fabrication, Qualifying Designs and Procedures, Testing, Inspection, Marking, Stamping, and Reports of Fiberglass-reinforced Plastic Pressure Vessels as used for the storage of compressed air and gases used for refrigeration, subject to the provisions of M.G.L. c. 146.
  ⟨.duty, "In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts by reference the ASME Boiler and Pressure Vessel Code X, Fiber-reinforced Plastic Pressure 2021 Section Vessels. (2) 522 CMR 12.00", (.fact "subject to the provisions of M.G.L. c. 146"), .no, "be applicable to the Construction, Fabrication, Qualifying Designs and Procedures, Testing, Inspection, Marking, Stamping, and Reports of Fiberglass-reinforced Plastic Pressure Vessels as used for the storage of compressed air and gases used for refrigeration", [], (.fact "be applicable to the Construction, Fabrication, Qualifying Designs and Procedures, Testing, Inspection, Marking, Stamping, and Reports of Fiberglass-reinforced Plastic Pressure Vessels as used for the storage of compressed air and gases used for refrigeration"), .review, 258665⟩,
  -- REGULATORY AUTHORITY 522 CMR 12.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 522 CMR 12.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80.", [], (.fact "REGULATORY AUTHORITY 522 CMR 12.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80."), .nonoperative, 258666⟩,
  -- (Mass. Register #1539, 1/17/2025)
  ⟨.statement, "", .yes, .no, "(Mass. Register #1539, 1/17/2025)", [], (.fact "(Mass. Register #1539, 1/17/2025)"), .nonoperative, 258667⟩
]
def art14452 : Article := ⟨14452,"522 CMR 12.01",art14452p0⟩

-- 522 CMR 15.01 https://www.mass.gov/regulations/522-CMR-1500-national-board-inspection-code
def art14453p0 : Array Rule := #[
  -- (1) In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts the 2021 National Board Inspection Code (NBIC), as formulated and published, as it directly relates to Boilers, Pressure Vessels and their Appurtenances.
  ⟨.statement, "", .yes, .no, "(1) In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts the 2021 National Board Inspection Code (NBIC), as formulated and published, as it directly relates to Boilers, Pressure Vessels and their Appurtenances.", [], (.fact "(1) In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts the 2021 National Board Inspection Code (NBIC), as formulated and published, as it directly relates to Boilers, Pressure Vessels and their Appurtenances."), .nonoperative, 258668⟩,
  -- (2) The 2021 NBIC applies to the inspection, installation, and alteration or repair of Boiler and Pressure Vessels.
  ⟨.scope, "The 2021 NBIC", .yes, .no, "the inspection, installation, and alteration or repair of Boiler and Pressure Vessels", [], (.fact "the inspection, installation, and alteration or repair of Boiler and Pressure Vessels"), .review, 258669⟩,
  -- (3) Hydrostatic/Pressure Test Requirements.
  ⟨.statement, "", .yes, .no, "(3) Hydrostatic/Pressure Test Requirements.", [], (.fact "(3) Hydrostatic/Pressure Test Requirements."), .nonoperative, 258670⟩,
  -- All Repairs and Routine Repairs shall be pressure tested in accordance with the 2021 NBIC Part 3, Repairs and Alterations.
  ⟨.duty, "All Repairs and Routine Repairs", .yes, .no, "be pressure tested in accordance with the 2021 NBIC Part 3, Repairs and Alterations", [], (.fact "be pressure tested in accordance with the 2021 NBIC Part 3, Repairs and Alterations"), .review, 258671⟩,
  -- If applicable, the District Engineering Inspector or Authorized Inspector shall approve the pressure that is to be applied, in accordance with M.G.L. c. 146.
  ⟨.duty, "the District Engineering Inspector or Authorized Inspector", (.fact "If applicable"), .no, "approve the pressure that is to be applied, in accordance with M.G.L. c. 146", [], (.fact "approve the pressure that is to be applied, in accordance with M.G.L. c. 146"), .draft, 258672⟩,
  -- Air or compressed gas pressure tests shall not be acceptable without the approval of the Chief or his or her designee.
  ⟨.ban, "Air or compressed gas pressure tests", .yes, .no, "be acceptable without the approval of the Chief or his or her designee", [], (.fact "be acceptable without the approval of the Chief or his or her designee"), .review, 258673⟩,
  -- A vacuum test may be permitted if authorized by the Authorized Inspector.
  ⟨.permission, "A vacuum test", (.fact "if authorized by the Authorized Inspector"), .no, "be permitted", [], (.fact "be permitted"), .review, 258674⟩,
  -- (4) Inspector Presence. If the District Engineering Inspector or Authorized Inspector cannot be present during a Routine Repair, the District Engineering Inspector or Authorized Inspector may waive the in-process involvement provided that the repair company’s designee and the Owner/User or his or her designee shall witness and document the results of the test.
  ⟨.ban, "Inspector Presence", (.both (.fact "If the District Engineering Inspector or Authorized Inspector") (.fact "provided that the repair company’s designee and the Owner/User or his or her designee shall witness and document the results of the test")), .no, "be present during a Routine Repair, the District Engineering Inspector or Authorized Inspector may waive the in-process involvement", [], (.fact "be present during a Routine Repair, the District Engineering Inspector or Authorized Inspector may waive the in-process involvement"), .review, 258675⟩,
  -- The results of the test shall be made available upon request by the Chief or his or her designee.
  ⟨.duty, "The results of the test", (.fact "upon request by the Chief or his or her designee"), .no, "be made available", [], (.fact "be made available"), .review, 258676⟩,
  -- (5) 2021 NBIC Part I, Installation 1.6.9, Carbon Monoxide (CO) Detector/Alarm.
  ⟨.statement, "", .yes, .no, "(5) 2021 NBIC Part I, Installation 1.6.9, Carbon Monoxide (CO) Detector/Alarm.", [], (.fact "(5) 2021 NBIC Part I, Installation 1.6.9, Carbon Monoxide (CO) Detector/Alarm."), .nonoperative, 258677⟩,
  -- Where required by other specialized codes, an owner or user shall install a carbon monoxide (CO) detector/alarm in the proper location(s).
  ⟨.duty, "an owner or user", (.fact "Where required by other specialized codes"), .no, "install a carbon monoxide (CO) detector/alarm in the proper location(s)", [], (.fact "install a carbon monoxide (CO) detector/alarm in the proper location(s)"), .review, 258678⟩,
  -- Said requirements shall be enforced by the appropriate authority having jurisdiction.
  ⟨.duty, "Said requirements", .yes, .no, "be enforced by the appropriate authority having jurisdiction", [], (.fact "be enforced by the appropriate authority having jurisdiction"), .review, 258679⟩,
  -- REGULATORY AUTHORITY 522 CMR 15.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 522 CMR 15.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80.", [], (.fact "REGULATORY AUTHORITY 522 CMR 15.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80."), .nonoperative, 258680⟩,
  -- (Mass. Register #1539, 1/17/2025)
  ⟨.statement, "", .yes, .no, "(Mass. Register #1539, 1/17/2025)", [], (.fact "(Mass. Register #1539, 1/17/2025)"), .nonoperative, 258681⟩
]
def art14453 : Article := ⟨14453,"522 CMR 15.01",art14453p0⟩

-- 522 CMR 16.01 https://www.mass.gov/regulations/522-CMR-1600-controls-and-safety-devices-for-automatically-fired-boilers-asme-code-csd-1-part-cg-general-part-cm-testing-and-maintenance-part-cw-steam-and-waterside-control
def art14454p0 : Array Rule := #[
  -- (1) In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts the 2021 ASME CSD-1, Controls and Safety Devices for Automatically Fired Boilers, Part CG: General, Part CM: Testing, and Part CW: Steam and Waterside Control.
  ⟨.statement, "", .yes, .no, "(1) In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts the 2021 ASME CSD-1, Controls and Safety Devices for Automatically Fired Boilers, Part CG: General, Part CM: Testing, and Part CW: Steam and Waterside Control.", [], (.fact "(1) In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts the 2021 ASME CSD-1, Controls and Safety Devices for Automatically Fired Boilers, Part CG: General, Part CM: Testing, and Part CW: Steam and Waterside Control."), .nonoperative, 258682⟩,
  -- S
  ⟨.statement, "", .yes, .no, "S", [], (.fact "S"), .nonoperative, 258683⟩
]
def art14454 : Article := ⟨14454,"522 CMR 16.01",art14454p0⟩

-- 522 CMR 16.02 https://www.mass.gov/regulations/522-CMR-1600-controls-and-safety-devices-for-automatically-fired-boilers-asme-code-csd-1-part-cg-general-part-cm-testing-and-maintenance-part-cw-steam-and-waterside-control
def art14455p0 : Array Rule := #[
  -- (1) In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts the NFPA 85 S Boiler and Combustion Systems Hazards Code 2019.
  ⟨.statement, "", .yes, .no, "(1) In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts the NFPA 85 S Boiler and Combustion Systems Hazards Code 2019.", [], (.fact "(1) In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts the NFPA 85 S Boiler and Combustion Systems Hazards Code 2019."), .nonoperative, 258684⟩,
  -- 522 CMR 16.02 shall apply to all Boilers equal to or greater than 12.5 million Btu/hr.
  ⟨.construction, "522 CMR 16.02", .yes, .no, "apply to all Boilers equal to or greater than 12.5 million Btu/hr", [], (.fact "apply to all Boilers equal to or greater than 12.5 million Btu/hr"), .review, 258685⟩,
  -- (2) Requirements. 522 CMR 16.02 shall apply to Boilers restricted to the following services: Single burner Boilers, multiple burner Boilers, stokers, and atmospheric fluidized-bed Boilers with a fuel input rating of 12.5 million Btu/hr or greater, to pulverized fuel systems, to fired and unfired steam generators used to recover heat from combustion turbines (heat recovery steam generators (HRSGs)), and to other combustion turbine exhaust systems.
  ⟨.construction, "Requirements. 522 CMR 16.02", .yes, .no, "apply to Boilers restricted to the following services: Single burner Boilers, multiple burner Boilers, stokers, and atmospheric fluidized-bed Boilers with a fuel input rating of 12.5 million Btu/hr or greater, to pulverized fuel systems, to fired and unfired steam generators used to recover heat from combustion turbines (heat recovery steam generators (HRSGs)), and to other combustion turbine exhaust systems", [], (.fact "apply to Boilers restricted to the following services: Single burner Boilers, multiple burner Boilers, stokers, and atmospheric fluidized-bed Boilers with a fuel input rating of 12.5 million Btu/hr or greater, to pulverized fuel systems, to fired and unfired steam generators used to recover heat from combustion turbines (heat recovery steam generators (HRSGs)), and to other combustion turbine exhaust systems"), .review, 258686⟩,
  -- REGULATORY AUTHORITY 522 CMR 16.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 522 CMR 16.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80.", [], (.fact "REGULATORY AUTHORITY 522 CMR 16.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80."), .nonoperative, 258687⟩,
  -- (Mass. Register #1539, 1/17/2025)
  ⟨.statement, "", .yes, .no, "(Mass. Register #1539, 1/17/2025)", [], (.fact "(Mass. Register #1539, 1/17/2025)"), .nonoperative, 258688⟩
]
def art14455 : Article := ⟨14455,"522 CMR 16.02",art14455p0⟩

-- 522 CMR 17.01 https://www.mass.gov/regulations/522-CMR-1700-piping
def art14456p0 : Array Rule := #[
  -- 522 CMR 17.00 is necessary to protect the lives, property and public safety of the people of the Commonwealth, and to help in the conservation of our natural resources and environment, by the proper installation, modification, and disassembly for reuse of piping systems and/or equipment used to generate energy, heat, cooling, manufactured products, and for the conveyance and storage for liquids, solids, industrial gases, and chemical and petroleum products.
  ⟨.statement, "", .yes, .no, "522 CMR 17.00 is necessary to protect the lives, property and public safety of the people of the Commonwealth, and to help in the conservation of our natural resources and environment, by the proper installation, modification, and disassembly for reuse of piping systems and/or equipment used to generate energy, heat, cooling, manufactured products, and for the conveyance and storage for liquids, solids, industrial gases, and chemical and petroleum products.", [], (.fact "522 CMR 17.00 is necessary to protect the lives, property and public safety of the people of the Commonwealth, and to help in the conservation of our natural resources and environment, by the proper installation, modification, and disassembly for reuse of piping systems and/or equipment used to generate energy, heat, cooling, manufactured products, and for the conveyance and storage for liquids, solids, industrial gases, and chemical and petroleum products."), .nonoperative, 258689⟩
]
def art14456 : Article := ⟨14456,"522 CMR 17.01",art14456p0⟩

-- 522 CMR 17.02 https://www.mass.gov/regulations/522-CMR-1700-piping
def art14457p0 : Array Rule := #[
  -- All piping systems covered by 522 CMR 17.00 shall be constructed using the following standards: For Power Piping: ASME B31.1-2014 Power Piping, the American National Standard Code for Power Piping.
  ⟨.duty, "All piping systems covered by 522 CMR 17.00", .yes, .no, "be constructed using the following standards: For Power Piping: ASME B31.1-2014 Power Piping, the American National Standard Code for Power Piping", [], (.fact "be constructed using the following standards: For Power Piping: ASME B31.1-2014 Power Piping, the American National Standard Code for Power Piping"), .review, 258690⟩,
  -- This is piping typically found in electric power generating stations, industrial and institutional plants, geothermal heating systems, and central and district heating and cooling systems.
  ⟨.statement, "", .yes, .no, "This is piping typically found in electric power generating stations, industrial and institutional plants, geothermal heating systems, and central and district heating and cooling systems.", [], (.fact "This is piping typically found in electric power generating stations, industrial and institutional plants, geothermal heating systems, and central and district heating and cooling systems."), .nonoperative, 258691⟩,
  -- For Process Piping: ASME B31.3-2020 Process Piping, the American National Standard Code for Process Piping.
  ⟨.statement, "", .yes, .no, "For Process Piping: ASME B31.3-2020 Process Piping, the American National Standard Code for Process Piping.", [], (.fact "For Process Piping: ASME B31.3-2020 Process Piping, the American National Standard Code for Process Piping."), .nonoperative, 258692⟩,
  -- This piping is typically found in petroleum refineries, chemical, pharmaceutical, textile, paper, semiconductor, and cryogenic plants, and related processing plants and terminals.
  ⟨.statement, "", .yes, .no, "This piping is typically found in petroleum refineries, chemical, pharmaceutical, textile, paper, semiconductor, and cryogenic plants, and related processing plants and terminals.", [], (.fact "This piping is typically found in petroleum refineries, chemical, pharmaceutical, textile, paper, semiconductor, and cryogenic plants, and related processing plants and terminals."), .nonoperative, 258693⟩,
  -- For Refrigeration Piping and Heat Transfer Components: ASME B31.5-2013 Refrigeration Piping and Heat Transfer Components, the American National Standard Code for Refrigeration Piping and Heat Transfer Components.
  ⟨.statement, "", .yes, .no, "For Refrigeration Piping and Heat Transfer Components: ASME B31.5-2013 Refrigeration Piping and Heat Transfer Components, the American National Standard Code for Refrigeration Piping and Heat Transfer Components.", [], (.fact "For Refrigeration Piping and Heat Transfer Components: ASME B31.5-2013 Refrigeration Piping and Heat Transfer Components, the American National Standard Code for Refrigeration Piping and Heat Transfer Components."), .nonoperative, 258694⟩,
  -- This piping is typically used for piping refrigerants and secondary coolants.
  ⟨.statement, "", .yes, .no, "This piping is typically used for piping refrigerants and secondary coolants.", [], (.fact "This piping is typically used for piping refrigerants and secondary coolants."), .nonoperative, 258695⟩,
  -- For Building Services Piping: ASME B31.9-2014 Building Service Piping, the American National Standard Code for Building Service Piping.
  ⟨.statement, "", .yes, .no, "For Building Services Piping: ASME B31.9-2014 Building Service Piping, the American National Standard Code for Building Service Piping.", [], (.fact "For Building Services Piping: ASME B31.9-2014 Building Service Piping, the American National Standard Code for Building Service Piping."), .nonoperative, 258696⟩,
  -- This piping is typically found in industrial, institutional, commercial, and public buildings, and in multi-unit residences, which does not require the range of sizes, pressures, and temperatures covered in ASME B31.1-2020 Power Piping.
  ⟨.statement, "", .yes, .no, "This piping is typically found in industrial, institutional, commercial, and public buildings, and in multi-unit residences, which does not require the range of sizes, pressures, and temperatures covered in ASME B31.1-2020 Power Piping.", [], (.fact "This piping is typically found in industrial, institutional, commercial, and public buildings, and in multi-unit residences, which does not require the range of sizes, pressures, and temperatures covered in ASME B31.1-2020 Power Piping."), .nonoperative, 258697⟩
]
def art14457 : Article := ⟨14457,"522 CMR 17.02",art14457p0⟩

-- 522 CMR 17.03 https://www.mass.gov/regulations/522-CMR-1700-piping
def art14458p0 : Array Rule := #[
  -- (1) Definition. Covered piping systems (CPS) are piping systems on which condition assessments are to be conducted.
  ⟨.statement, "", .yes, .no, "(1) Definition. Covered piping systems (CPS) are piping systems on which condition assessments are to be conducted.", [], (.fact "(1) Definition. Covered piping systems (CPS) are piping systems on which condition assessments are to be conducted."), .nonoperative, 258698⟩,
  -- As a minimum for electric power generating stations, the CPS also include NPS 4 (DN 100) and larger piping in other systems that have a design temperature greater than 750EF (400EC) or a design pressure greater than 1,025 psi (7.1 MPa).
  ⟨.inclusion, "As a minimum for electric power generating stations, the CPS also", .yes, .no, "NPS 4 (DN 100) and larger piping in other systems that have a design temperature greater than 750EF (400EC) or a design pressure greater than 1,025 psi (7.1 MPa)", [], (.fact "NPS 4 (DN 100) and larger piping in other systems that have a design temperature greater than 750EF (400EC) or a design pressure greater than 1,025 psi (7.1 MPa)"), .review, 258699⟩,
  -- (2) Requirements. A program shall be established to provide for the assessment and documentation of the condition of all CPS.
  ⟨.duty, "Requirements. A program", .yes, .no, "be established to provide for the assessment and documentation of the condition of all CPS", [], (.fact "be established to provide for the assessment and documentation of the condition of all CPS"), .review, 258700⟩,
  -- A condition assessment shall be performed at periodic intervals as determined by an engineering evaluation.
  ⟨.duty, "A condition assessment", .yes, .no, "be performed at periodic intervals as determined by an engineering evaluation", [], (.fact "be performed at periodic intervals as determined by an engineering evaluation"), .review, 258701⟩,
  -- Covered piping systems (CPS) shall be included in a Condition Assessment Program as defined in ASME B31.1.
  ⟨.duty, "Covered piping systems (CPS)", .yes, .no, "be included in a Condition Assessment Program as defined in ASME B31.1", [], (.fact "be included in a Condition Assessment Program as defined in ASME B31.1"), .review, 258702⟩,
  -- Documentation shall include a statement as to anyactions necessaryfor continued safe operation.
  ⟨.inclusion, "Documentation", .yes, .no, "a statement as to anyactions necessaryfor continued safe operation", [], (.fact "a statement as to anyactions necessaryfor continued safe operation"), .draft, 258703⟩,
  -- (Mass. Register #1539, 1/17/2025)
  ⟨.statement, "", .yes, .no, "(Mass. Register #1539, 1/17/2025)", [], (.fact "(Mass. Register #1539, 1/17/2025)"), .nonoperative, 258704⟩,
  -- (3) Records. All records pertaining to the condition assessment of CPS shall be kept on file at the location of the CPS, and shall be maintained and accessible to the Division and Authorized Inspection Agencies for the life of the piping systems.
  ⟨.duty, "Records. All records pertaining to the condition assessment of CPS", .yes, .no, "be kept on file at the location of the CPS, and shall be maintained and accessible to the Division and Authorized Inspection Agencies for the life of the piping systems", [], (.both (.fact "be kept on file at the location of the CPS,") (.fact "be maintained and accessible to the Division and Authorized Inspection Agencies for the life of the piping systems")), .review, 258705⟩,
  -- The condition assessment records shall consist of, but are not limited to:
  ⟨.construction, "The condition assessment records", .yes, .no, "consist of, but are not limited to", [], (.fact "consist of, but are not limited to"), .review, 258706⟩,
  -- (a) Any procedures required by para.
  ⟨.statement, "", .yes, .no, "(a) Any procedures required by para.", [], (.fact "(a) Any procedures required by para."), .nonoperative, 258707⟩,
  -- 139; (b) Any condition assessment documentation required by para.
  ⟨.statement, "", .yes, .no, "139; (b) Any condition assessment documentation required by para.", [], (.fact "139; (b) Any condition assessment documentation required by para."), .nonoperative, 258708⟩,
  -- 140; (c) Original, as-built, as-modified. or updated piping drawings;
  ⟨.statement, "", .yes, .no, "140; (c) Original, as-built, as-modified. or updated piping drawings;", [], (.fact "140; (c) Original, as-built, as-modified. or updated piping drawings;"), .nonoperative, 258709⟩,
  -- (d) Original, as-built, as-modified, or updated pipe support drawings;
  ⟨.statement, "", .yes, .no, "(d) Original, as-built, as-modified, or updated pipe support drawings;", [], (.fact "(d) Original, as-built, as-modified, or updated pipe support drawings;"), .nonoperative, 258710⟩,
  -- (e) Results from piping stress or flexibility analysis;
  ⟨.statement, "", .yes, .no, "(e) Results from piping stress or flexibility analysis;", [], (.fact "(e) Results from piping stress or flexibility analysis;"), .nonoperative, 258711⟩,
  -- (f) Piping system diagrams (flow, piping and instrumentation, and/or process diagrams);
  ⟨.statement, "", .yes, .no, "(f) Piping system diagrams (flow, piping and instrumentation, and/or process diagrams);", [], (.fact "(f) Piping system diagrams (flow, piping and instrumentation, and/or process diagrams);"), .nonoperative, 258712⟩,
  -- (g) Valve and other inline equipment data used in original piping design stress analysis;
  ⟨.statement, "", .yes, .no, "(g) Valve and other inline equipment data used in original piping design stress analysis;", [], (.fact "(g) Valve and other inline equipment data used in original piping design stress analysis;"), .nonoperative, 258713⟩,
  -- (h) Additional documentation requirements as identified in paras.
  ⟨.statement, "", .yes, .no, "(h) Additional documentation requirements as identified in paras.", [], (.fact "(h) Additional documentation requirements as identified in paras."), .nonoperative, 258714⟩,
  -- 141.2 through 141.5; and (i) Details of specially designed components (refer to para.
  ⟨.statement, "", .yes, .no, "141.2 through 141.5; and (i) Details of specially designed components (refer to para.", [], (.fact "141.2 through 141.5; and (i) Details of specially designed components (refer to para."), .nonoperative, 258715⟩,
  -- 104.7.2), including details of the design, design method, dimensions, weight, and materials;
  ⟨.statement, "", .yes, .no, "104.7.2), including details of the design, design method, dimensions, weight, and materials;", [], (.fact "104.7.2), including details of the design, design method, dimensions, weight, and materials;"), .nonoperative, 258716⟩,
  -- details of the manufacture, fabrication, and welding;
  ⟨.statement, "", .yes, .no, "details of the manufacture, fabrication, and welding;", [], (.fact "details of the manufacture, fabrication, and welding;"), .nonoperative, 258717⟩,
  -- and details of the component examinations.
  ⟨.statement, "", .yes, .no, "and details of the component examinations.", [], (.fact "and details of the component examinations."), .nonoperative, 258718⟩,
  -- REGULATORY AUTHORITY 522 CMR 17.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 522 CMR 17.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80.", [], (.fact "REGULATORY AUTHORITY 522 CMR 17.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80."), .nonoperative, 258719⟩,
  -- (PAGES 63 AND 64 ARE RESERVED FOR FUTURE USE.)
  ⟨.statement, "", .yes, .no, "(PAGES 63 AND 64 ARE RESERVED FOR FUTURE USE.)", [], (.fact "(PAGES 63 AND 64 ARE RESERVED FOR FUTURE USE.)"), .nonoperative, 258720⟩
]
def art14458 : Article := ⟨14458,"522 CMR 17.03",art14458p0⟩

-- 522 CMR 18.01 https://www.mass.gov/regulations/522-CMR-1800-continuing-education
def art14459p0 : Array Rule := #[
  -- (1) Engineers and Firemen. In accordance with the provisions of M.G.L. c. 146, § 49, 522 CMR 18.00 requires the renewal of engineer, firemen, and special licenses every five years.
  ⟨.statement, "", .yes, .no, "(1) Engineers and Firemen. In accordance with the provisions of M.G.L. c. 146, § 49, 522 CMR 18.00 requires the renewal of engineer, firemen, and special licenses every five years.", [], (.fact "(1) Engineers and Firemen. In accordance with the provisions of M.G.L. c. 146, § 49, 522 CMR 18.00 requires the renewal of engineer, firemen, and special licenses every five years."), .nonoperative, 258721⟩,
  -- All engineers and firemen licensed by the Commonwealth to operate Boilers shall demonstrate completion of 30 hours of continuing education at or through an institution or organization approved by the Marshal, in consultation with the Chief, during each five-year period preceding each license renewal.
  ⟨.duty, "All engineers and firemen licensed by the Commonwealth to operate Boilers", .yes, .no, "demonstrate completion of 30 hours of continuing education at or through an institution or organization approved by the Marshal, in consultation with the Chief, during each five-year period preceding each license renewal", [], (.fact "demonstrate completion of 30 hours of continuing education at or through an institution or organization approved by the Marshal, in consultation with the Chief, during each five-year period preceding each license renewal"), .review, 258722⟩,
  -- All engineers and firemen shall submit to the Department a certificate of completion from any department approved institution or organization that they have completed 30 hours of continuing education, when renewing their engineer's or fireman's license.
  ⟨.duty, "All engineers and firemen", (.fact "when renewing their engineer's or fireman's license"), .no, "submit to the Department a certificate of completion from any department approved institution or organization that they have completed 30 hours of continuing education", [], (.fact "submit to the Department a certificate of completion from any department approved institution or organization that they have completed 30 hours of continuing education"), .review, 258723⟩,
  -- The 30 hours of continuing education shall be completed before an engineer or fireman licensee can renew his or her license, in an active status.
  ⟨.duty, "The 30 hours of continuing education", .yes, .no, "be completed before an engineer or fireman licensee can renew his or her license, in an active status", [], (.fact "be completed before an engineer or fireman licensee can renew his or her license, in an active status"), .review, 258724⟩,
  -- A final certificate of completion shall be from one institution or organization for all hours required by statute.
  ⟨.duty, "A final certificate of completion", .yes, .no, "be from one institution or organization for all hours required by statute", [], (.fact "be from one institution or organization for all hours required by statute"), .review, 258725⟩,
  -- Approved organizations or institutions may provide credit to individuals who wish to transfer from one organization/institution to another in the middle of a course.
  ⟨.permission, "Approved organizations or institutions", .yes, .no, "provide credit to individuals who wish to transfer from one organization/institution to another in the middle of a course", [], (.fact "provide credit to individuals who wish to transfer from one organization/institution to another in the middle of a course"), .draft, 258726⟩,
  -- The organization or institution may give credit to individuals provided they can produce verifiable proof that they participated in approved continuing education sessions.
  ⟨.permission, "The organization or institution", .yes, .no, "give credit to individuals provided they can produce verifiable proof that they participated in approved continuing education sessions", [], (.fact "give credit to individuals provided they can produce verifiable proof that they participated in approved continuing education sessions"), .draft, 258727⟩,
  -- Engineers and firemen shall complete the full 30 hours of continuing education with the same institution or organization, whether or not said institution or organization may conduct the course at different locations.
  ⟨.duty, "Engineers and firemen", .yes, .no, "complete the full 30 hours of continuing education with the same institution or organization, whether or not said institution or organization may conduct the course at different locations", [], (.fact "complete the full 30 hours of continuing education with the same institution or organization, whether or not said institution or organization may conduct the course at different locations"), .review, 258728⟩,
  -- If an institution or organization cannot provide the full 30 hours to ensure license renewal, the engineer or fireman may transfer his or her continuing education training to another institution or organization, provided they comply with 522 CMR 18.01.
  ⟨.ban, "", (.fact "If an institution or organization"), .no, "provide the full 30 hours to ensure license renewal, the engineer or fireman may transfer his or her continuing education training to another institution or organization, provided they comply with 522 CMR 18.01", [], (.fact "provide the full 30 hours to ensure license renewal, the engineer or fireman may transfer his or her continuing education training to another institution or organization, provided they comply with 522 CMR 18.01"), .review, 258729⟩,
  -- Upon transfer of continuing education training to another institution or organization, the institution or organization which provided the continuing education shall provide the individual with a certificate evidencing the number of hours successfully completed by the individual at that institution.
  ⟨.duty, "the institution or organization", (.both (.fact "Upon transfer of continuing education training to another institution or organization") (.fact "which provided the continuing education")), .no, "provide the individual with a certificate evidencing the number of hours successfully completed by the individual at that institution", [], (.fact "provide the individual with a certificate evidencing the number of hours successfully completed by the individual at that institution"), .review, 258730⟩,
  -- Other organizations or institutions shall accept this certificate as proof of the hours accumulated to date when issuing the final certificates of completion.
  ⟨.duty, "Other organizations or institutions", (.fact "when issuing the final certificates of completion"), .no, "accept this certificate as proof of the hours accumulated to date", [], (.fact "accept this certificate as proof of the hours accumulated to date"), .draft, 258731⟩,
  -- Only final certificates of completions shall be accepted by the Department.
  ⟨.duty, "Only final certificates of completions", .yes, .no, "be accepted by the Department", [], (.fact "be accepted by the Department"), .review, 258732⟩,
  -- Transfer certificates shall not be submitted to the Department.
  ⟨.ban, "Transfer certificates", .yes, .no, "be submitted to the Department", [], (.fact "be submitted to the Department"), .review, 258733⟩,
  -- Licenses not renewed by their expiration date shall become void and shall after one year be reinstated only by re-examination of the licensee.
  ⟨.duty, "Licenses not renewed by their expiration date", .yes, .no, "become void and shall after one year be reinstated only by re-examination of the licensee", [], (.both (.fact "become void") (.fact "after one year be reinstated only by re-examination of the licensee")), .review, 258734⟩,
  -- 522 CMR 18.01 does not apply to licenses renewed with an “inactive” status.
  ⟨.exceptionRule, "522 CMR 18.01", .yes, .no, "licenses renewed with an “inactive” status", [], (.fact "licenses renewed with an “inactive” status"), .review, 258735⟩,
  -- All Massachusetts Engineer and Fireman licensees, upon completion of 30 hours of continuing education, will receive from that institution or organization a uniform certificate, approved by the Marshal, which they will retain and furnish the same to the Department, if so requested.
  ⟨.procedure, "All Massachusetts Engineer and Fireman licensees", (.both (.fact "upon completion of 30 hours of continuing education") (.fact "if so requested")), .no, "receive from that institution or organization a uniform certificate, approved by the Marshal, which they will retain and furnish the same to the Department", [], (.fact "receive from that institution or organization a uniform certificate, approved by the Marshal, which they will retain and furnish the same to the Department"), .review, 258736⟩,
  -- They may also receive matter, approved by the Marshal or his or her designee, which shall be affixed to their license application upon renewal.
  ⟨.permission, "They", (.fact "upon renewal"), .no, "also receive matter, approved by the Marshal or his or her designee, which shall be affixed to their license application", [], (.fact "also receive matter, approved by the Marshal or his or her designee, which shall be affixed to their license application"), .review, 258737⟩,
  -- (2) Special-to-have-charge and Special-to-operate Licenses.
  ⟨.statement, "", .yes, .no, "(2) Special-to-have-charge and Special-to-operate Licenses.", [], (.fact "(2) Special-to-have-charge and Special-to-operate Licenses."), .nonoperative, 258738⟩,
  -- Individuals licensed to operate Boilers under a special-to-have-charge, or special-to-operate license shall demonstrate completion of six hours of continuing education at or through an institution or organization approved by the Marshal, in consultation with the Chief, during each five-year period preceding each license renewal.
  ⟨.duty, "Individuals licensed to operate Boilers under a special-to-have-charge, or special-to-operate license", .yes, .no, "demonstrate completion of six hours of continuing education at or through an institution or organization approved by the Marshal, in consultation with the Chief, during each five-year period preceding each license renewal", [], (.fact "demonstrate completion of six hours of continuing education at or through an institution or organization approved by the Marshal, in consultation with the Chief, during each five-year period preceding each license renewal"), .review, 258739⟩
]
def art14459 : Article := ⟨14459,"522 CMR 18.01",art14459p0⟩

-- 522 CMR 18.02 https://www.mass.gov/regulations/522-CMR-1800-continuing-education
def art14460p0 : Array Rule := #[
  -- The terms defined in 522 CMR 1.02: Definitions are hereby adopted and incorporated for use in 522 CMR 18.00.
  ⟨.statement, "", .yes, .no, "The terms defined in 522 CMR 1.02: Definitions are hereby adopted and incorporated for use in 522 CMR 18.00.", [], (.fact "The terms defined in 522 CMR 1.02: Definitions are hereby adopted and incorporated for use in 522 CMR 18.00."), .nonoperative, 258740⟩,
  -- In addition, the following terms as used in 522 CMR 18.00 are defined as follows: Approved.
  ⟨.definition, "In addition, the following terms as used in 522 CMR 18.00", .yes, .no, "follows: Approved", [], (.fact "follows: Approved"), .review, 258741⟩,
  -- Approved by the Marshal, in consultation with the Chief, which comply with 522 CMR 18.00.
  ⟨.statement, "", .yes, .no, "Approved by the Marshal, in consultation with the Chief, which comply with 522 CMR 18.00.", [], (.fact "Approved by the Marshal, in consultation with the Chief, which comply with 522 CMR 18.00."), .nonoperative, 258742⟩,
  -- Gas Turbine. A device using combustion gasses directly in a turbine.
  ⟨.definition, "Gas Turbine", .yes, .no, "A device using combustion gasses directly in a turbine", [], (.fact "A device using combustion gasses directly in a turbine"), .review, 258743⟩,
  -- The basic components consist of a compressor, combustor, and turbine.
  ⟨.statement, "", .yes, .no, "The basic components consist of a compressor, combustor, and turbine.", [], (.fact "The basic components consist of a compressor, combustor, and turbine."), .nonoperative, 258744⟩,
  -- Fuel used is natural gas, high-quality fuel oil, synthetic gas or liquefied coal.
  ⟨.statement, "", .yes, .no, "Fuel used is natural gas, high-quality fuel oil, synthetic gas or liquefied coal.", [], (.fact "Fuel used is natural gas, high-quality fuel oil, synthetic gas or liquefied coal."), .nonoperative, 258745⟩,
  -- Guest Speaker. Any individual who participates in the instruction of a continuing education program under the request and direct personal supervision of a duly licensed and registered Instructor or Monitor of any approved continuing education program for engineers and firemen.
  ⟨.definition, "Guest Speaker", .yes, .no, "Any individual who participates in the instruction of a continuing education program under the request and direct personal supervision of a duly licensed and registered Instructor or Monitor of any approved continuing education program for engineers and firemen", [], (.fact "Any individual who participates in the instruction of a continuing education program under the request and direct personal supervision of a duly licensed and registered Instructor or Monitor of any approved continuing education program for engineers and firemen"), .review, 258746⟩,
  -- Instructor. Any duly licensed and registered person who instructs any continuing education program for engineers or firemen.
  ⟨.definition, "Instructor", .yes, .no, "Any duly licensed and registered person who instructs any continuing education program for engineers or firemen", [], (.fact "Any duly licensed and registered person who instructs any continuing education program for engineers or firemen"), .review, 258747⟩,
  -- An Instructor shall hold the same grade of Massachusetts engineer or fireman license to the level of course he or she is instructing;
  ⟨.duty, "An Instructor", .yes, .no, "hold the same grade of Massachusetts engineer or fireman license to the level of course he or she is instructing", [], (.fact "hold the same grade of Massachusetts engineer or fireman license to the level of course he or she is instructing"), .review, 258748⟩,
  -- no credit shall be awarded for any programs or courses instructed by a person holding a lesser grade license, unless they are a guest speaker approved by the Instructor or Monitor.
  ⟨.ban, "credit", .yes, (.fact "unless they are a guest speaker approved by the Instructor or Monitor"), "be awarded for any programs or courses instructed by a person holding a lesser grade license", [], (.fact "be awarded for any programs or courses instructed by a person holding a lesser grade license"), .review, 258749⟩,
  -- Instructors shall only be credited hours for the actual nonredundant time that they have spent actively participating in the instruction of the program.
  ⟨.duty, "Instructors", .yes, .no, "only be credited hours for the actual nonredundant time that they have spent actively participating in the instruction of the program", [], (.fact "only be credited hours for the actual nonredundant time that they have spent actively participating in the instruction of the program"), .review, 258750⟩,
  -- Monitor. A Massachusetts engineer who oversees and has been appointed as the administrator for any approved continuing education program for engineers and firemen.
  ⟨.definition, "Monitor", .yes, .no, "A Massachusetts engineer who oversees and has been appointed as the administrator for any approved continuing education program for engineers and firemen", [], (.fact "A Massachusetts engineer who oversees and has been appointed as the administrator for any approved continuing education program for engineers and firemen"), .review, 258751⟩,
  -- It is not required that the Monitor be physically present in each class.
  ⟨.statement, "", .yes, .no, "It is not required that the Monitor be physically present in each class.", [], (.fact "It is not required that the Monitor be physically present in each class."), .nonoperative, 258752⟩,
  -- All Monitors shall hold a Massachusetts Engineers license of equal or greater grade of the Instructors of any approved program.
  ⟨.duty, "All Monitors", .yes, .no, "hold a Massachusetts Engineers license of equal or greater grade of the Instructors of any approved program", [], (.fact "hold a Massachusetts Engineers license of equal or greater grade of the Instructors of any approved program"), .review, 258753⟩,
  -- A Monitor shall only be credited hours for the actual nonredundant time that he or she has spent actively participating in the instruction or design of the program.
  ⟨.duty, "A Monitor", .yes, .no, "only be credited hours for the actual nonredundant time that he or she has spent actively participating in the instruction or design of the program", [], (.fact "only be credited hours for the actual nonredundant time that he or she has spent actively participating in the instruction or design of the program"), .review, 258754⟩
]
def art14460 : Article := ⟨14460,"522 CMR 18.02",art14460p0⟩

-- 522 CMR 18.03 https://www.mass.gov/regulations/522-CMR-1800-continuing-education
def art14461p0 : Array Rule := #[
  -- The following provisions shall be met for any institution or organization to have a continuing education program considered for approval:
  ⟨.duty, "The following provisions", .yes, .no, "be met for any institution or organization to have a continuing education program considered for approval", [], (.fact "be met for any institution or organization to have a continuing education program considered for approval"), .review, 258755⟩,
  -- (1) A copy of all curricula, quizzes, training material, and certificates of completion to be used shall be provided to the Department.
  ⟨.duty, "A copy of all curricula, quizzes, training material, and certificates of completion to be used", .yes, .no, "be provided to the Department", [], (.fact "be provided to the Department"), .review, 258756⟩,
  -- (2) Continuing education shall not be divided into training increments of less than two hours, unless approved by the Marshal.
  ⟨.ban, "Continuing education", .yes, (.fact "unless approved by the Marshal"), "be divided into training increments of less than two hours", [⟨"less than two hours",.lt,2,1,"hour"⟩], (.fact "be divided into training increments of less than two hours"), .review, 258757⟩,
  -- (3) Curricula shall contain the minimum topics and associated hours for those topics as listed in 522 CMR 18.04.
  ⟨.duty, "Curricula", .yes, .no, "contain the minimum topics and associated hours for those topics as listed in 522 CMR 18.04", [], (.fact "contain the minimum topics and associated hours for those topics as listed in 522 CMR 18.04"), .review, 258758⟩,
  -- (4) All courses shall be monitored by a Massachusetts engineer of equal or greater grade of Massachusetts license, who shall verify by his or her signature on each participants' certificate of completion that all persons issued such certificate have fully participated in the applicable program.
  ⟨.duty, "All courses", .yes, .no, "be monitored by a Massachusetts engineer of equal or greater grade of Massachusetts license, who shall verify by his or her signature on each participants' certificate of completion that all persons issued such certificate have fully participated in the applicable program", [], (.fact "be monitored by a Massachusetts engineer of equal or greater grade of Massachusetts license, who shall verify by his or her signature on each participants' certificate of completion that all persons issued such certificate have fully participated in the applicable program"), .review, 258759⟩,
  -- Instructors shall only be credited hours for the actual nonredundant time that they have spent actively participating in the instruction of the program.
  ⟨.duty, "Instructors", .yes, .no, "only be credited hours for the actual nonredundant time that they have spent actively participating in the instruction of the program", [], (.fact "only be credited hours for the actual nonredundant time that they have spent actively participating in the instruction of the program"), .review, 258760⟩,
  -- (5) Method of Verification. Each program shall provide a means to ensure certificate authenticity.
  ⟨.duty, "Method of Verification. Each program", .yes, .no, "provide a means to ensure certificate authenticity", [], (.fact "provide a means to ensure certificate authenticity"), .review, 258761⟩,
  -- Such means may include, but shall not be limited to:
  ⟨.definition, "Such", .yes, .no, "may include, but shall not be limited to", [], (.fact "may include, but shall not be limited to"), .review, 258762⟩,
  -- (a) Institution embossment of certificate;
  ⟨.statement, "", .yes, .no, "(a) Institution embossment of certificate;", [], (.fact "(a) Institution embossment of certificate;"), .nonoperative, 258763⟩,
  -- (b) Computer data transfer of program participants;
  ⟨.statement, "", .yes, .no, "(b) Computer data transfer of program participants;", [], (.fact "(b) Computer data transfer of program participants;"), .nonoperative, 258764⟩,
  -- (c) Signature verification; and/or
  ⟨.statement, "", .yes, .no, "(c) Signature verification; and/or", [], (.fact "(c) Signature verification; and/or"), .nonoperative, 258765⟩,
  -- (d) Numbering certificates. (6) Certificates of completion shall contain the following:
  ⟨.duty, "Numbering certificates. (6) Certificates of completion", .yes, .no, "contain the following", [], (.fact "contain the following"), .review, 258766⟩,
  -- (a) Name of participant; (b) Address of participant;
  ⟨.statement, "", .yes, .no, "(a) Name of participant; (b) Address of participant;", [], (.fact "(a) Name of participant; (b) Address of participant;"), .nonoperative, 258767⟩,
  -- (c) Massachusetts license grade and number of participant;
  ⟨.statement, "", .yes, .no, "(c) Massachusetts license grade and number of participant;", [], (.fact "(c) Massachusetts license grade and number of participant;"), .nonoperative, 258768⟩,
  -- (d) Hours of continuing education completed by participant;
  ⟨.statement, "", .yes, .no, "(d) Hours of continuing education completed by participant;", [], (.fact "(d) Hours of continuing education completed by participant;"), .nonoperative, 258769⟩,
  -- (e) Name and address of the institution or organization acting as continuing education provider;
  ⟨.statement, "", .yes, .no, "(e) Name and address of the institution or organization acting as continuing education provider;", [], (.fact "(e) Name and address of the institution or organization acting as continuing education provider;"), .nonoperative, 258770⟩,
  -- (f) Licensed Massachusetts engineer's legible signature verifying participation hours listed;
  ⟨.statement, "", .yes, .no, "(f) Licensed Massachusetts engineer's legible signature verifying participation hours listed;", [], (.fact "(f) Licensed Massachusetts engineer's legible signature verifying participation hours listed;"), .nonoperative, 258771⟩,
  -- and (g) Said licensed Massachusetts engineer's license number.
  ⟨.statement, "", .yes, .no, "and (g) Said licensed Massachusetts engineer's license number.", [], (.fact "and (g) Said licensed Massachusetts engineer's license number."), .nonoperative, 258772⟩
]
def art14461 : Article := ⟨14461,"522 CMR 18.03",art14461p0⟩

-- 522 CMR 18.04 https://www.mass.gov/regulations/522-CMR-1800-continuing-education
def art14462p0 : Array Rule := #[
  -- (1) Engineers and Firemen Requiring 30 Hours of Continuing Education.
  ⟨.statement, "", .yes, .no, "(1) Engineers and Firemen Requiring 30 Hours of Continuing Education.", [], (.fact "(1) Engineers and Firemen Requiring 30 Hours of Continuing Education."), .nonoperative, 258773⟩,
  -- The following topics shall be covered in any approved curriculum with the recommended time spent each topic:
  ⟨.duty, "The following topics", .yes, .no, "be covered in any approved curriculum with the recommended time spent each topic", [], (.fact "be covered in any approved curriculum with the recommended time spent each topic"), .review, 258774⟩,
  -- (a) M.G.L. c. 146 and 522 CMR, with particular attention to M.G.L. c. 146, §§ 46 through 56 and 522 CMR 2.00: Power Boilers.
  ⟨.statement, "", .yes, .no, "(a) M.G.L. c. 146 and 522 CMR, with particular attention to M.G.L. c. 146, §§ 46 through 56 and 522 CMR 2.00: Power Boilers.", [], (.fact "(a) M.G.L. c. 146 and 522 CMR, with particular attention to M.G.L. c. 146, §§ 46 through 56 and 522 CMR 2.00: Power Boilers."), .nonoperative, 258775⟩,
  -- 1. Topic Description. M.G.L. c. 146 as it pertains to the licensing of engineers and firemen;
  ⟨.scope, "1. Topic Description. M.G.L. c. 146 as it", .yes, .no, "the licensing of engineers and firemen", [], (.fact "the licensing of engineers and firemen"), .review, 258776⟩,
  -- operation, maintenance, inspection and repair of Boilers.
  ⟨.statement, "", .yes, .no, "operation, maintenance, inspection and repair of Boilers.", [], (.fact "operation, maintenance, inspection and repair of Boilers."), .nonoperative, 258777⟩,
  -- 2. Purpose. To ensure that all engineers and firemen have a thorough knowledge of Massachusetts General Laws and regulations as pertain to Boilers and turbines.
  ⟨.scope, "2. Purpose. To ensure", (.fact "that all engineers and firemen have a thorough knowledge of Massachusetts General Laws and regulations as"), .no, "Boilers and turbines", [], (.fact "Boilers and turbines"), .review, 258778⟩,
  -- 3. Recommended Time Allotted. Two hours.
  ⟨.statement, "", .yes, .no, "3. Recommended Time Allotted. Two hours.", [], (.fact "3. Recommended Time Allotted. Two hours."), .nonoperative, 258779⟩,
  -- 4. Recommended Instructional Methods.
  ⟨.statement, "", .yes, .no, "4. Recommended Instructional Methods.", [], (.fact "4. Recommended Instructional Methods."), .nonoperative, 258780⟩,
  -- Lectures, discussion, and test. 5.
  ⟨.statement, "", .yes, .no, "Lectures, discussion, and test. 5.", [], (.fact "Lectures, discussion, and test. 5."), .nonoperative, 258781⟩,
  -- Recommended Texts. M.G.L. c. 146 and 522 CMR.
  ⟨.statement, "", .yes, .no, "Recommended Texts. M.G.L. c. 146 and 522 CMR.", [], (.fact "Recommended Texts. M.G.L. c. 146 and 522 CMR."), .nonoperative, 258782⟩,
  -- Recommended topics, or topics as approved by the Marshal may include, but are not limited to the following:
  ⟨.permission, "Recommended topics, or topics as approved by the Marshal", .yes, .no, "include, but are not limited to the following", [], (.fact "include, but are not limited to the following"), .review, 258783⟩,
  -- (b) Steam Boiler Operation. 1. Topic Description.
  ⟨.statement, "", .yes, .no, "(b) Steam Boiler Operation. 1. Topic Description.", [], (.fact "(b) Steam Boiler Operation. 1. Topic Description."), .nonoperative, 258784⟩,
  -- Safe Boiler operation, including safe operation and maintenance practices of all Appurtenances.
  ⟨.statement, "", .yes, .no, "Safe Boiler operation, including safe operation and maintenance practices of all Appurtenances.", [], (.fact "Safe Boiler operation, including safe operation and maintenance practices of all Appurtenances."), .nonoperative, 258785⟩,
  -- 2. Purpose. To ensure that all engineers and firemen have a thorough knowledge of safe Boiler operation and maintenance of all Appurtenances.
  ⟨.statement, "", .yes, .no, "2. Purpose. To ensure that all engineers and firemen have a thorough knowledge of safe Boiler operation and maintenance of all Appurtenances.", [], (.fact "2. Purpose. To ensure that all engineers and firemen have a thorough knowledge of safe Boiler operation and maintenance of all Appurtenances."), .nonoperative, 258786⟩,
  -- 3. Recommended Time Allotted. Eight hours.
  ⟨.statement, "", .yes, .no, "3. Recommended Time Allotted. Eight hours.", [], (.fact "3. Recommended Time Allotted. Eight hours."), .nonoperative, 258787⟩,
  -- 4. Recommended Instructional Methods.
  ⟨.statement, "", .yes, .no, "4. Recommended Instructional Methods.", [], (.fact "4. Recommended Instructional Methods."), .nonoperative, 258788⟩,
  -- Lectures, discussion, and test. 5.
  ⟨.statement, "", .yes, .no, "Lectures, discussion, and test. 5.", [], (.fact "Lectures, discussion, and test. 5."), .nonoperative, 258789⟩,
  -- Recommended Texts. a. Boiler Operator’s Guide - ISBN #0-07-036574-1 b.
  ⟨.statement, "", .yes, .no, "Recommended Texts. a. Boiler Operator’s Guide - ISBN #0-07-036574-1 b.", [], (.fact "Recommended Texts. a. Boiler Operator’s Guide - ISBN #0-07-036574-1 b."), .nonoperative, 258790⟩,
  -- Stationary Engineering - ISBN #0-8269-4443-4 c. Powerplant Engineering - ISBN #0-07-019106-9 d.
  ⟨.statement, "", .yes, .no, "Stationary Engineering - ISBN #0-8269-4443-4 c. Powerplant Engineering - ISBN #0-07-019106-9 d.", [], (.fact "Stationary Engineering - ISBN #0-8269-4443-4 c. Powerplant Engineering - ISBN #0-07-019106-9 d."), .nonoperative, 258791⟩,
  -- ASME Code Section VII, Recommended Guidelines for the Care of Power Boilers e.
  ⟨.statement, "", .yes, .no, "ASME Code Section VII, Recommended Guidelines for the Care of Power Boilers e.", [], (.fact "ASME Code Section VII, Recommended Guidelines for the Care of Power Boilers e."), .nonoperative, 258792⟩,
  -- B and W “Steam” - ISBN #09634570-0-4
  ⟨.statement, "", .yes, .no, "B and W “Steam” - ISBN #09634570-0-4", [], (.fact "B and W “Steam” - ISBN #09634570-0-4"), .nonoperative, 258793⟩,
  -- (c) Steam Turbine Operation. 1. Topic Description.
  ⟨.statement, "", .yes, .no, "(c) Steam Turbine Operation. 1. Topic Description.", [], (.fact "(c) Steam Turbine Operation. 1. Topic Description."), .nonoperative, 258794⟩,
  -- Safe turbine operation, including safe operation and maintenance practices of all Appurtenances.
  ⟨.statement, "", .yes, .no, "Safe turbine operation, including safe operation and maintenance practices of all Appurtenances.", [], (.fact "Safe turbine operation, including safe operation and maintenance practices of all Appurtenances."), .nonoperative, 258795⟩,
  -- 2. Purpose. To ensure that all engineers and firemen have a thorough knowledge of safe turbine operation and maintenance of all Appurtenances.
  ⟨.statement, "", .yes, .no, "2. Purpose. To ensure that all engineers and firemen have a thorough knowledge of safe turbine operation and maintenance of all Appurtenances.", [], (.fact "2. Purpose. To ensure that all engineers and firemen have a thorough knowledge of safe turbine operation and maintenance of all Appurtenances."), .nonoperative, 258796⟩
]
def art14462p1 : Array Rule := #[
  -- 3. Recommended Time Allotted. Eight hours.
  ⟨.statement, "", .yes, .no, "3. Recommended Time Allotted. Eight hours.", [], (.fact "3. Recommended Time Allotted. Eight hours."), .nonoperative, 258797⟩,
  -- 4. Recommended Instructional Methods.
  ⟨.statement, "", .yes, .no, "4. Recommended Instructional Methods.", [], (.fact "4. Recommended Instructional Methods."), .nonoperative, 258798⟩,
  -- Lectures, discussion, and test. 5.
  ⟨.statement, "", .yes, .no, "Lectures, discussion, and test. 5.", [], (.fact "Lectures, discussion, and test. 5."), .nonoperative, 258799⟩,
  -- Recommended Texts. a. Boiler Operator’s Guide - ISBN #0-07-036574-1 b.
  ⟨.statement, "", .yes, .no, "Recommended Texts. a. Boiler Operator’s Guide - ISBN #0-07-036574-1 b.", [], (.fact "Recommended Texts. a. Boiler Operator’s Guide - ISBN #0-07-036574-1 b."), .nonoperative, 258800⟩,
  -- Stationary Engineering - ISBN #0-8269-4443-4 c. Powerplant Engineering - ISBN #0-07-019106-9 d.
  ⟨.statement, "", .yes, .no, "Stationary Engineering - ISBN #0-8269-4443-4 c. Powerplant Engineering - ISBN #0-07-019106-9 d.", [], (.fact "Stationary Engineering - ISBN #0-8269-4443-4 c. Powerplant Engineering - ISBN #0-07-019106-9 d."), .nonoperative, 258801⟩,
  -- B and W “Steam” - ISBN #09634570-0-4
  ⟨.statement, "", .yes, .no, "B and W “Steam” - ISBN #09634570-0-4", [], (.fact "B and W “Steam” - ISBN #09634570-0-4"), .nonoperative, 258802⟩,
  -- (d) NBIC; ASME Boiler and Pressure Vessel Code Sections I, IV;
  ⟨.statement, "", .yes, .no, "(d) NBIC; ASME Boiler and Pressure Vessel Code Sections I, IV;", [], (.fact "(d) NBIC; ASME Boiler and Pressure Vessel Code Sections I, IV;"), .nonoperative, 258803⟩,
  -- ASME Code for Pressure Piping B31.1 Power Piping 1.
  ⟨.statement, "", .yes, .no, "ASME Code for Pressure Piping B31.1 Power Piping 1.", [], (.fact "ASME Code for Pressure Piping B31.1 Power Piping 1."), .nonoperative, 258804⟩,
  -- Topic Description. The structure and review of the NBIC as well as the ASME Codes as it relates to Boiler construction.
  ⟨.definition, "Topic Description", .yes, .no, "The structure and review of the NBIC as well as the ASME Codes as it relates to Boiler construction", [], (.fact "The structure and review of the NBIC as well as the ASME Codes as it relates to Boiler construction"), .review, 258805⟩,
  -- 2. Purpose. To ensure that all engineers and firemen have a working knowledge of the NBIC and ASME Codes.
  ⟨.statement, "", .yes, .no, "2. Purpose. To ensure that all engineers and firemen have a working knowledge of the NBIC and ASME Codes.", [], (.fact "2. Purpose. To ensure that all engineers and firemen have a working knowledge of the NBIC and ASME Codes."), .nonoperative, 258806⟩,
  -- 3. Recommended Time Allotted. Four hours.
  ⟨.statement, "", .yes, .no, "3. Recommended Time Allotted. Four hours.", [], (.fact "3. Recommended Time Allotted. Four hours."), .nonoperative, 258807⟩,
  -- 4. Recommended Instructional Methods.
  ⟨.statement, "", .yes, .no, "4. Recommended Instructional Methods.", [], (.fact "4. Recommended Instructional Methods."), .nonoperative, 258808⟩,
  -- Lectures, discussion, and test. 5.
  ⟨.statement, "", .yes, .no, "Lectures, discussion, and test. 5.", [], (.fact "Lectures, discussion, and test. 5."), .nonoperative, 258809⟩,
  -- Recommended Texts. a. NBIC b. ASME Boiler and Pressure Vessel Code Sections I, IV c. ASME Code for Pressure Piping B31.1 Power Piping
  ⟨.statement, "", .yes, .no, "Recommended Texts. a. NBIC b. ASME Boiler and Pressure Vessel Code Sections I, IV c. ASME Code for Pressure Piping B31.1 Power Piping", [], (.fact "Recommended Texts. a. NBIC b. ASME Boiler and Pressure Vessel Code Sections I, IV c. ASME Code for Pressure Piping B31.1 Power Piping"), .nonoperative, 258810⟩,
  -- (e) Gas Turbines. 1. Topic Description.
  ⟨.statement, "", .yes, .no, "(e) Gas Turbines. 1. Topic Description.", [], (.fact "(e) Gas Turbines. 1. Topic Description."), .nonoperative, 258811⟩,
  -- Gas Turbine design and operation, including safe operation and maintenance practices of all Appurtenances.
  ⟨.statement, "", .yes, .no, "Gas Turbine design and operation, including safe operation and maintenance practices of all Appurtenances.", [], (.fact "Gas Turbine design and operation, including safe operation and maintenance practices of all Appurtenances."), .nonoperative, 258812⟩,
  -- 2. Purpose. To ensure all engineers and firemen have a working knowledge of Gas Turbine construction, operation, and maintenance, as they relate as an Appurtenance of a Boiler.
  ⟨.statement, "", .yes, .no, "2. Purpose. To ensure all engineers and firemen have a working knowledge of Gas Turbine construction, operation, and maintenance, as they relate as an Appurtenance of a Boiler.", [], (.fact "2. Purpose. To ensure all engineers and firemen have a working knowledge of Gas Turbine construction, operation, and maintenance, as they relate as an Appurtenance of a Boiler."), .nonoperative, 258813⟩,
  -- 3. Recommended Time Allotted. Four hours.
  ⟨.statement, "", .yes, .no, "3. Recommended Time Allotted. Four hours.", [], (.fact "3. Recommended Time Allotted. Four hours."), .nonoperative, 258814⟩,
  -- 4. Recommended Instructional Methods.
  ⟨.statement, "", .yes, .no, "4. Recommended Instructional Methods.", [], (.fact "4. Recommended Instructional Methods."), .nonoperative, 258815⟩,
  -- Lectures, discussion, and test. 5.
  ⟨.statement, "", .yes, .no, "Lectures, discussion, and test. 5.", [], (.fact "Lectures, discussion, and test. 5."), .nonoperative, 258816⟩,
  -- Recommended Texts: As determined by the Department.
  ⟨.statement, "", .yes, .no, "Recommended Texts: As determined by the Department.", [], (.fact "Recommended Texts: As determined by the Department."), .nonoperative, 258817⟩,
  -- (2) Special-to-have-charge and Special-to-operate Licenses Requiring Six Hours of Continuing Education.
  ⟨.statement, "", .yes, .no, "(2) Special-to-have-charge and Special-to-operate Licenses Requiring Six Hours of Continuing Education.", [], (.fact "(2) Special-to-have-charge and Special-to-operate Licenses Requiring Six Hours of Continuing Education."), .nonoperative, 258818⟩,
  -- The following topics shall be covered in any approved curriculum with the recommended time spent on each topic:
  ⟨.duty, "The following topics", .yes, .no, "be covered in any approved curriculum with the recommended time spent on each topic", [], (.fact "be covered in any approved curriculum with the recommended time spent on each topic"), .review, 258819⟩,
  -- (a) M.G.L. c. 146 and 522 CMR, with particular attention to M.G.L. c. 146, §§ 46 through 56 and 522 CMR 2.00: Power Boilers.
  ⟨.statement, "", .yes, .no, "(a) M.G.L. c. 146 and 522 CMR, with particular attention to M.G.L. c. 146, §§ 46 through 56 and 522 CMR 2.00: Power Boilers.", [], (.fact "(a) M.G.L. c. 146 and 522 CMR, with particular attention to M.G.L. c. 146, §§ 46 through 56 and 522 CMR 2.00: Power Boilers."), .nonoperative, 258820⟩
]
def art14462p2 : Array Rule := #[
  -- 1. Topic Description. M.G.L. c. 146 as it pertains to the licensing of engineers and fireman;
  ⟨.scope, "1. Topic Description. M.G.L. c. 146 as it", .yes, .no, "the licensing of engineers and fireman", [], (.fact "the licensing of engineers and fireman"), .review, 258821⟩,
  -- operation, maintenance, inspection and repair of Boilers.
  ⟨.statement, "", .yes, .no, "operation, maintenance, inspection and repair of Boilers.", [], (.fact "operation, maintenance, inspection and repair of Boilers."), .nonoperative, 258822⟩,
  -- 2. Purpose. To ensure that all engineers and fireman have a thorough knowledge of Massachusetts General Laws and regulations as pertain to the licenses they hold.
  ⟨.scope, "2. Purpose. To ensure", (.fact "that all engineers and fireman have a thorough knowledge of Massachusetts General Laws and regulations as"), .no, "the licenses they hold", [], (.fact "the licenses they hold"), .review, 258823⟩,
  -- 3. Recommended Time Allotted. Two hours.
  ⟨.statement, "", .yes, .no, "3. Recommended Time Allotted. Two hours.", [], (.fact "3. Recommended Time Allotted. Two hours."), .nonoperative, 258824⟩,
  -- 4. Recommended Instructional Methods.
  ⟨.statement, "", .yes, .no, "4. Recommended Instructional Methods.", [], (.fact "4. Recommended Instructional Methods."), .nonoperative, 258825⟩,
  -- Lectures, discussion, and test. 5.
  ⟨.statement, "", .yes, .no, "Lectures, discussion, and test. 5.", [], (.fact "Lectures, discussion, and test. 5."), .nonoperative, 258826⟩,
  -- Recommended Texts. M.G.L. c. 146 and 522 CMR.
  ⟨.statement, "", .yes, .no, "Recommended Texts. M.G.L. c. 146 and 522 CMR.", [], (.fact "Recommended Texts. M.G.L. c. 146 and 522 CMR."), .nonoperative, 258827⟩,
  -- (b) Steam Boiler Operation. 1. Topic Description.
  ⟨.statement, "", .yes, .no, "(b) Steam Boiler Operation. 1. Topic Description.", [], (.fact "(b) Steam Boiler Operation. 1. Topic Description."), .nonoperative, 258828⟩,
  -- Safe Boiler operation, including safe operation and maintenance practices of all Appurtenances.
  ⟨.statement, "", .yes, .no, "Safe Boiler operation, including safe operation and maintenance practices of all Appurtenances.", [], (.fact "Safe Boiler operation, including safe operation and maintenance practices of all Appurtenances."), .nonoperative, 258829⟩,
  -- 2. Purpose. To ensure that all engineers and fireman have a thorough knowledge of safe Boiler operation and maintenance of all Appurtenances.
  ⟨.statement, "", .yes, .no, "2. Purpose. To ensure that all engineers and fireman have a thorough knowledge of safe Boiler operation and maintenance of all Appurtenances.", [], (.fact "2. Purpose. To ensure that all engineers and fireman have a thorough knowledge of safe Boiler operation and maintenance of all Appurtenances."), .nonoperative, 258830⟩,
  -- 3. Recommended Time Allotted. Four hours.
  ⟨.statement, "", .yes, .no, "3. Recommended Time Allotted. Four hours.", [], (.fact "3. Recommended Time Allotted. Four hours."), .nonoperative, 258831⟩,
  -- 4. Recommended Instructional Methods.
  ⟨.statement, "", .yes, .no, "4. Recommended Instructional Methods.", [], (.fact "4. Recommended Instructional Methods."), .nonoperative, 258832⟩,
  -- Lectures, discussion, and test. 5.
  ⟨.statement, "", .yes, .no, "Lectures, discussion, and test. 5.", [], (.fact "Lectures, discussion, and test. 5."), .nonoperative, 258833⟩,
  -- Recommended Texts. a. Boiler Operator’s Guide - ISBN #0-07-036574-1 b.
  ⟨.statement, "", .yes, .no, "Recommended Texts. a. Boiler Operator’s Guide - ISBN #0-07-036574-1 b.", [], (.fact "Recommended Texts. a. Boiler Operator’s Guide - ISBN #0-07-036574-1 b."), .nonoperative, 258834⟩,
  -- Stationary Engineering - ISBN #0-8269-4443-4 c. ASME Code Section VII, Recommended Guidelines for the Care of Power Boilers d.
  ⟨.statement, "", .yes, .no, "Stationary Engineering - ISBN #0-8269-4443-4 c. ASME Code Section VII, Recommended Guidelines for the Care of Power Boilers d.", [], (.fact "Stationary Engineering - ISBN #0-8269-4443-4 c. ASME Code Section VII, Recommended Guidelines for the Care of Power Boilers d."), .nonoperative, 258835⟩,
  -- B and W “Steam” - ISBN #09634570-0-4
  ⟨.statement, "", .yes, .no, "B and W “Steam” - ISBN #09634570-0-4", [], (.fact "B and W “Steam” - ISBN #09634570-0-4"), .nonoperative, 258836⟩
]
def art14462 : Article := ⟨14462,"522 CMR 18.04",(art14462p0 ++ (art14462p1 ++ art14462p2))⟩

-- 522 CMR 18.05 https://www.mass.gov/regulations/522-CMR-1800-continuing-education
def art14463p0 : Array Rule := #[
  -- (1) Any Massachusetts engineer, fireman or individual with a Special-to-have-charge or Special-to-operate license who falsifies or misrepresents any certificate of completion shall be subject to a Department hearing which may result in the suspension or revocation of his or her license.
  ⟨.status, "Any Massachusetts engineer, fireman or individual with a Special-to-have-charge or Special-to-operate license", (.both (.fact "subject to a Department hearing which may result in the suspension or revocation of his or her license") (.fact "who falsifies or misrepresents any certificate of completion")), .no, "shall be", [], (.fact "shall be"), .review, 258837⟩,
  -- (2) Any Massachusetts engineer, fireman or individual with a Special-to-have-charge or Special-to-operate license may, upon written request at the time of renewal of his or her license, request that such license be placed in inactive status until such time that he or she satisfies the continuing education requirements necessary to renew his or her license.
  ⟨.permission, "Any Massachusetts engineer, fireman or individual with a Special-to-have-charge or Special-to-operate license", (.fact "upon written request at the time of renewal of his or her license"), .no, "request that such license be placed in inactive status until such time that he or she satisfies the continuing education requirements necessary to renew his or her license", [], (.fact "request that such license be placed in inactive status until such time that he or she satisfies the continuing education requirements necessary to renew his or her license"), .review, 258838⟩,
  -- Individuals making such request shall submit the renewal fee as required by statute at the time of request.
  ⟨.duty, "Individuals making such request", .yes, .no, "submit the renewal fee as required by statute at the time of request", [], (.fact "submit the renewal fee as required by statute at the time of request"), .draft, 258839⟩,
  -- (3) Inactive licenses prohibit those engineers or firemen from legally operating or to be in charge of any steam Boiler or turbine/engine so long as the license is inactive.
  ⟨.statement, "", .yes, .no, "(3) Inactive licenses prohibit those engineers or firemen from legally operating or to be in charge of any steam Boiler or turbine/engine so long as the license is inactive.", [], (.fact "(3) Inactive licenses prohibit those engineers or firemen from legally operating or to be in charge of any steam Boiler or turbine/engine so long as the license is inactive."), .nonoperative, 258840⟩,
  -- (4) Engineer, fireman, Special-to-have-charge or Special-to-operate licenses not renewed, either active or inactive, at expiration date shall become void and shall after one year be reinstated only by re-examination of the licensee.
  ⟨.duty, "Engineer, fireman, Special-to-have-charge or Special-to-operate licenses not renewed, either active or inactive, at expiration date", .yes, .no, "become void and shall after one year be reinstated only by re-examination of the licensee", [], (.both (.fact "become void") (.fact "after one year be reinstated only by re-examination of the licensee")), .review, 258841⟩,
  -- (5) Any Instructor added to a program, after a program has been approved, shall be approved by the Marshal or his or her designee.
  ⟨.duty, "Any Instructor added to a program, after a program has been approved", .yes, .no, "be approved by the Marshal or his or her designee", [], (.fact "be approved by the Marshal or his or her designee"), .review, 258842⟩,
  -- (6) Monitors and Instructors who are approved to conduct continuing education shall keep uniform records of attendance of licensees following the format provided by the Department, for a period of five years after the issuance of the licensee's certificate of completion.
  ⟨.duty, "Monitors and Instructors", (.fact "who are approved to conduct continuing education"), .no, "keep uniform records of attendance of licensees following the format provided by the Department, for a period of five years after the issuance of the licensee's certificate of completion", [], (.fact "keep uniform records of attendance of licensees following the format provided by the Department, for a period of five years after the issuance of the licensee's certificate of completion"), .review, 258843⟩,
  -- They shall be responsible for the security of all uniform certificates and other Marshal approved matter and the proper issuance thereof.
  ⟨.duty, "They", .yes, .no, "be responsible for the security of all uniform certificates and other Marshal approved matter and the proper issuance thereof", [], (.fact "be responsible for the security of all uniform certificates and other Marshal approved matter and the proper issuance thereof"), .review, 258844⟩,
  -- Strict and accurate attendance records shall be kept and submitted to the Department, at its request, for review.
  ⟨.duty, "Strict and accurate attendance records", .yes, .no, "be kept and submitted to the Department, at its request, for review", [], (.fact "be kept and submitted to the Department, at its request, for review"), .review, 258845⟩,
  -- The Department shall keep records of the issuance of uniform certificates and other matter as it relates to the approved programs.
  ⟨.duty, "The Department", .yes, .no, "keep records of the issuance of uniform certificates and other matter as it relates to the approved programs", [], (.fact "keep records of the issuance of uniform certificates and other matter as it relates to the approved programs"), .review, 258846⟩,
  -- The falsification of attendance records and the fraudulent issuance of certificates or other Department matter shall be grounds for initiating formal proceedings under M.G.L. c. 146, § 59 and c. 30A.
  ⟨.duty, "The falsification of attendance records and the fraudulent issuance of certificates or other Department matter", .yes, .no, "be grounds for initiating formal proceedings under M.G.L. c. 146, § 59 and c. 30A", [], (.fact "be grounds for initiating formal proceedings under M.G.L. c. 146, § 59 and c. 30A"), .review, 258847⟩,
  -- REGULATORY AUTHORITY 522 CMR 18.00: M.G.L. c. 146, § 49.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 522 CMR 18.00: M.G.L. c. 146, § 49.", [], (.fact "REGULATORY AUTHORITY 522 CMR 18.00: M.G.L. c. 146, § 49."), .nonoperative, 258848⟩
]
def art14463 : Article := ⟨14463,"522 CMR 18.05",art14463p0⟩

-- 522 CMR 19.01 https://www.mass.gov/regulations/522-CMR-1900-portable-boilers
def art14464p0 : Array Rule := #[
  -- 522 CMR 19.00 applies to all temporary use portable Boilers.
  ⟨.scope, "522 CMR 19.00", .yes, .no, "all temporary use portable Boilers", [], (.fact "all temporary use portable Boilers"), .review, 258849⟩,
  -- (1) The Owner/User of a portable Boiler is responsible for ensuring his or her Boiler is in compliance with 522 CMR 19.00.
  ⟨.statement, "", .yes, .no, "(1) The Owner/User of a portable Boiler is responsible for ensuring his or her Boiler is in compliance with 522 CMR 19.00.", [], (.fact "(1) The Owner/User of a portable Boiler is responsible for ensuring his or her Boiler is in compliance with 522 CMR 19.00."), .nonoperative, 258850⟩,
  -- (2) All portable Boilers covered by M.G.L. c. 146 shall conform to the construction rules of the ASME Boiler and Pressure Vessel Code Sections I and Section IV as applicable.
  ⟨.duty, "All portable Boilers covered by M.G.L. c. 146", .yes, .no, "conform to the construction rules of the ASME Boiler and Pressure Vessel Code Sections I and Section IV as applicable", [], (.fact "conform to the construction rules of the ASME Boiler and Pressure Vessel Code Sections I and Section IV as applicable"), .review, 258851⟩,
  -- (3) Any portable Boiler brought into the Commonwealth from another jurisdiction shall be inspected as follows:
  ⟨.duty, "Any portable Boiler brought into the Commonwealth from another jurisdiction", .yes, .no, "be inspected as follows", [], (.fact "be inspected as follows"), .review, 258852⟩,
  -- (a) The First Inspection for any portable steam Boiler shall be performed by a District Engineering Inspector and such Boiler shall be issued a state number from the Department.
  ⟨.duty, "The First Inspection for any portable steam Boiler", .yes, .no, "be performed by a District Engineering Inspector and such Boiler shall be issued a state number from the Department", [], (.fact "be performed by a District Engineering Inspector and such Boiler shall be issued a state number from the Department"), .review, 258853⟩,
  -- (b) Any portable Boiler which has a current valid Massachusetts Certificate shall receive prior to operation an External Inspection under pressure performed by District Engineering Inspector or an Authorized Inservice Inspector.
  ⟨.duty, "Any portable Boiler", (.fact "which has a current valid Massachusetts Certificate"), .no, "receive prior to operation an External Inspection under pressure performed by District Engineering Inspector or an Authorized Inservice Inspector", [], (.fact "receive prior to operation an External Inspection under pressure performed by District Engineering Inspector or an Authorized Inservice Inspector"), .review, 258854⟩,
  -- (4) Any portable Boiler already in the Commonwealth may be moved to another location within the Commonwealth under the following conditions:
  ⟨.permission, "Any portable Boiler already in the Commonwealth", .yes, .no, "be moved to another location within the Commonwealth under the following conditions", [], (.fact "be moved to another location within the Commonwealth under the following conditions"), .review, 258855⟩,
  -- (a) The portable Boiler has previously received a First Inspection by a District Engineering Inspector and been assigned a state boiler number;
  ⟨.statement, "", .yes, .no, "(a) The portable Boiler has previously received a First Inspection by a District Engineering Inspector and been assigned a state boiler number;", [], (.fact "(a) The portable Boiler has previously received a First Inspection by a District Engineering Inspector and been assigned a state boiler number;"), .nonoperative, 258856⟩,
  -- (b) The portable Boiler has been Internally Inspected by a District Engineering Inspector or an Authorized Inservice Inspector within the past year;
  ⟨.statement, "", .yes, .no, "(b) The portable Boiler has been Internally Inspected by a District Engineering Inspector or an Authorized Inservice Inspector within the past year;", [], (.fact "(b) The portable Boiler has been Internally Inspected by a District Engineering Inspector or an Authorized Inservice Inspector within the past year;"), .nonoperative, 258857⟩,
  -- (c) Hot water Boilers shall have been Internally Inspected within the past three years by a District Engineering Inspector or an Authorized Inservice Inspector;
  ⟨.duty, "Hot water Boilers", .yes, .no, "have been Internally Inspected within the past three years by a District Engineering Inspector or an Authorized Inservice Inspector", [], (.fact "have been Internally Inspected within the past three years by a District Engineering Inspector or an Authorized Inservice Inspector"), .review, 258858⟩,
  -- (d) An operational inspection under pressure of a Low Pressure/Heating Boiler is conducted by a District Engineering Inspector or an Authorized Inservice Inspector;
  ⟨.statement, "", .yes, .no, "(d) An operational inspection under pressure of a Low Pressure/Heating Boiler is conducted by a District Engineering Inspector or an Authorized Inservice Inspector;", [], (.fact "(d) An operational inspection under pressure of a Low Pressure/Heating Boiler is conducted by a District Engineering Inspector or an Authorized Inservice Inspector;"), .nonoperative, 258859⟩,
  -- (e) An operational inspection under pressure of a High Pressure/Power Boiler is conducted by a District Engineering Inspector or an Authorized Inservice Inspector;
  ⟨.statement, "", .yes, .no, "(e) An operational inspection under pressure of a High Pressure/Power Boiler is conducted by a District Engineering Inspector or an Authorized Inservice Inspector;", [], (.fact "(e) An operational inspection under pressure of a High Pressure/Power Boiler is conducted by a District Engineering Inspector or an Authorized Inservice Inspector;"), .nonoperative, 258860⟩,
  -- and/or (f) All engineers and firemen in charge of a portable Boiler shall notify the Department in writing, within seven days of their appointment, of the location of the portable Boiler of which they are in charge.
  ⟨.duty, "and/or (f) All engineers and firemen in charge of a portable Boiler", .yes, .no, "notify the Department in writing, within seven days of their appointment, of the location of the portable Boiler of which they are in charge", [⟨"within seven days",.le,7,1,"day"⟩], (.both (.fact "notify the Department in writing") (.quantity "elapsed | within seven days of their appointment, of the location of the portable Boiler of which they are in charge" ⟨"within seven days",.le,7,1,"day"⟩)), .review, 258861⟩,
  -- When accepting or leaving a position as an engineer or fireman in charge, the engineer or fireman shall notify the Department within seven days.
  ⟨.duty, "the engineer or fireman", (.fact "When accepting or leaving a position as an engineer or fireman in charge"), .no, "notify the Department within seven days", [⟨"within seven days",.le,7,1,"day"⟩], (.both (.fact "notify the Department") (.quantity "elapsed | within seven days" ⟨"within seven days",.le,7,1,"day"⟩)), .review, 258862⟩,
  -- (5) Hot water Low Pressure/Heating Boilers shall receive an External Inspection operating under pressure by a District Engineering Inspector or an Authorized Inservice Inspector at the location of installation.
  ⟨.duty, "Hot water Low Pressure/Heating Boilers", .yes, .no, "receive an External Inspection operating under pressure by a District Engineering Inspector or an Authorized Inservice Inspector at the location of installation", [], (.fact "receive an External Inspection operating under pressure by a District Engineering Inspector or an Authorized Inservice Inspector at the location of installation"), .review, 258863⟩,
  -- (6) The company shall notify the Division in a format approved by the Chief in advance or as soon as practicable when they are bringing a portable Boiler into the Commonwealth or moving a Boiler to a new location.
  ⟨.duty, "The company", (.fact "when they are bringing a portable Boiler into the Commonwealth or moving a Boiler to a new location"), .no, "notify the Division in a format approved by the Chief in advance or as soon as practicable", [], (.fact "notify the Division in a format approved by the Chief in advance or as soon as practicable"), .review, 258864⟩,
  -- (7) High Pressure/Power Boilers shall be trimmed to meet the following requirements: The discharge from the blowdown systems (bottom, surface, or LWCOs) shall be directed to either a blowdown tank on the portable trailer or hard piped to a blowdown tank at the location.
  ⟨.duty, "High Pressure/Power Boilers", .yes, .no, "be trimmed to meet the following requirements: The discharge from the blowdown systems (bottom, surface, or LWCOs) shall be directed to either a blowdown tank on the portable trailer or hard piped to a blowdown tank at the location", [], (.fact "be trimmed to meet the following requirements: The discharge from the blowdown systems (bottom, surface, or LWCOs) shall be directed to either a blowdown tank on the portable trailer or hard piped to a blowdown tank at the location"), .review, 258865⟩,
  -- (8) High Pressure/Power Boilers shall have certification for the Boiler external piping as ASME Boiler and Pressure Vessel Code I, Rules for Construction defined in the 2021 Section of Power Boilers.
  ⟨.duty, "High Pressure/Power Boilers", .yes, .no, "have certification for the Boiler external piping as ASME Boiler and Pressure Vessel Code I, Rules for Construction defined in the 2021 Section of Power Boilers", [], (.fact "have certification for the Boiler external piping as ASME Boiler and Pressure Vessel Code I, Rules for Construction defined in the 2021 Section of Power Boilers"), .review, 258866⟩,
  -- This shall be documented as follows:
  ⟨.duty, "This", .yes, .no, "be documented as follows", [], (.fact "be documented as follows"), .review, 258867⟩,
  -- (a) On the Boiler's ASME required manufacturer's data report forms;
  ⟨.statement, "", .yes, .no, "(a) On the Boiler's ASME required manufacturer's data report forms;", [], (.fact "(a) On the Boiler's ASME required manufacturer's data report forms;"), .nonoperative, 258868⟩,
  -- (b) Stamped on the PP Piping; (c) On a name plate attached to the Boiler or PP Piping;
  ⟨.statement, "", .yes, .no, "(b) Stamped on the PP Piping; (c) On a name plate attached to the Boiler or PP Piping;", [], (.fact "(b) Stamped on the PP Piping; (c) On a name plate attached to the Boiler or PP Piping;"), .nonoperative, 258869⟩,
  -- or (d) With manufacturer's documentation demonstrating that the piping or hoses comply with the maximum pressure and temperature ratings of the Boiler.
  ⟨.statement, "", .yes, .no, "or (d) With manufacturer's documentation demonstrating that the piping or hoses comply with the maximum pressure and temperature ratings of the Boiler.", [], (.fact "or (d) With manufacturer's documentation demonstrating that the piping or hoses comply with the maximum pressure and temperature ratings of the Boiler."), .nonoperative, 258870⟩,
  -- (Mass. Register #1539, 1/17/2025)
  ⟨.statement, "", .yes, .no, "(Mass. Register #1539, 1/17/2025)", [], (.fact "(Mass. Register #1539, 1/17/2025)"), .nonoperative, 258871⟩,
  -- (9) Low Pressure/Heating Boilers shall have the blow offs and drains discharge to a safe location.
  ⟨.duty, "Low Pressure/Heating Boilers", .yes, .no, "have the blow offs and drains discharge to a safe location", [], (.fact "have the blow offs and drains discharge to a safe location"), .review, 258872⟩
]
def art14464p1 : Array Rule := #[
  -- (10) In cases where the Boiler may be set up for multiple controls (high and low pressure operation), only one set of controls shall be physically connected to control the burner.
  ⟨.permission, "In cases", (.fact "where the Boiler"), .no, "be set up for multiple controls (high and low pressure operation), only one set of controls shall be physically connected to control the burner", [], (.fact "be set up for multiple controls (high and low pressure operation), only one set of controls shall be physically connected to control the burner"), .review, 258873⟩,
  -- All other controls shall be physically disconnected and removed.
  ⟨.duty, "All other controls", .yes, .no, "be physically disconnected and removed", [], (.fact "be physically disconnected and removed"), .review, 258874⟩,
  -- A change of service from high pressure to low pressure or low pressure to high pressure shall require a reinspection and a new Certificate, and the safety valve shall be changed to reflect the proper MAWP.
  ⟨.duty, "A change of service from high pressure to low pressure or low pressure to high pressure", .yes, .no, "require a reinspection and a new Certificate, and the safety valve shall be changed to reflect the proper MAWP", [], (.fact "require a reinspection and a new Certificate, and the safety valve shall be changed to reflect the proper MAWP"), .review, 258875⟩,
  -- (11) Installed boiler controls shall be designed for the intended range of operation.
  ⟨.duty, "Installed boiler controls", .yes, .no, "be designed for the intended range of operation", [], (.fact "be designed for the intended range of operation"), .review, 258876⟩,
  -- High pressure controls shall not be reset to function as low pressure controls.
  ⟨.ban, "High pressure controls", .yes, .no, "be reset to function as low pressure controls", [], (.fact "be reset to function as low pressure controls"), .review, 258877⟩,
  -- (12) Where required by M.G.L. c. 146, and 522 CMR, the appropriate license for the Engineer in Charge and the Operator of the portable Boiler shall be posted on site.
  ⟨.duty, "and 522 CMR, the appropriate license for the Engineer in Charge and the Operator of the portable Boiler", (.fact "Where required by M.G.L. c. 146"), .no, "be posted on site", [], (.fact "be posted on site"), .review, 258878⟩,
  -- (13) The location of installation shall be noted in the inspection form.
  ⟨.duty, "The location of installation", .yes, .no, "be noted in the inspection form", [], (.fact "be noted in the inspection form"), .review, 258879⟩,
  -- REGULATORY AUTHORITY 522 CMR 19.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 522 CMR 19.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80.", [], (.fact "REGULATORY AUTHORITY 522 CMR 19.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80."), .nonoperative, 258880⟩
]
def art14464 : Article := ⟨14464,"522 CMR 19.01",(art14464p0 ++ art14464p1)⟩

-- 522 CMR 2.01 https://www.mass.gov/regulations/522-CMR-200-power-boilers
def art14465p0 : Array Rule := #[
  -- In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts by reference the 2021 ASME Boiler and Pressure Vessel Code, Section I, Rules for Construction of Power Boilers.
  ⟨.statement, "", .yes, .no, "In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts by reference the 2021 ASME Boiler and Pressure Vessel Code, Section I, Rules for Construction of Power Boilers.", [], (.fact "In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts by reference the 2021 ASME Boiler and Pressure Vessel Code, Section I, Rules for Construction of Power Boilers."), .nonoperative, 258881⟩
]
def art14465 : Article := ⟨14465,"522 CMR 2.01",art14465p0⟩

-- 522 CMR 2.02 https://www.mass.gov/regulations/522-CMR-200-power-boilers
def art14466p0 : Array Rule := #[
  -- To ensure the proper daily inspection of steam Boilers, the following shall apply:
  ⟨.construction, "To ensure the proper daily inspection of steam Boilers, the following", .yes, .no, "apply", [], (.fact "apply"), .review, 258882⟩,
  -- (1) When an engineer or fireman is operating steam Boilers or steam engines, he or she isactually engaged as an assistant to the person in charge, and during his or her hours on duty, he or she is held responsible for the proper operation of the Boilers and engines specified, and their Appurtenances.
  ⟨.statement, "", .yes, .no, "(1) When an engineer or fireman is operating steam Boilers or steam engines, he or she isactually engaged as an assistant to the person in charge, and during his or her hours on duty, he or she is held responsible for the proper operation of the Boilers and engines specified, and their Appurtenances.", [], (.fact "(1) When an engineer or fireman is operating steam Boilers or steam engines, he or she isactually engaged as an assistant to the person in charge, and during his or her hours on duty, he or she is held responsible for the proper operation of the Boilers and engines specified, and their Appurtenances."), .nonoperative, 258883⟩,
  -- Operators of steam Boilers shall sign the Operator's Log Book, as provided for in M.G.L. c. 146, § 46A, each time they assume responsibility as the licensed operator, and make necessary entries to the Operator’s Log Book during the shift.
  ⟨.duty, "Operators of steam Boilers", .yes, .no, "sign the Operator's Log Book, as provided for in M.G.L. c. 146, § 46A, each time they assume responsibility as the licensed operator, and make necessary entries to the Operator’s Log Book during the shift", [], (.both (.fact "sign the Operator's Log Book, as provided for in M.G.L. c. 146, § 46A, each time they assume responsibility as the licensed operator,") (.fact "make necessary entries to the Operator’s Log Book during the shift")), .draft, 258884⟩,
  -- These records shall be made available to the Chief or any District Engineering Inspector upon request.
  ⟨.duty, "These records", (.fact "upon request"), .no, "be made available to the Chief or any District Engineering Inspector", [], (.fact "be made available to the Chief or any District Engineering Inspector"), .review, 258885⟩,
  -- (2) In the event of a Reportable Accident/Incident, the Owner/User or the Engineer in Charge shall notifythe Massachusetts EmergencyManagement Agencyat 508-820-2000 within 24 hours of the event.
  ⟨.duty, "In the event of a Reportable Accident/Incident, the Owner/User or the Engineer in Charge", .yes, .no, "notifythe Massachusetts EmergencyManagement Agencyat 508-820-2000 within 24 hours of the event", [⟨"within 24 hours",.le,24,1,"hour"⟩], (.both (.fact "notifythe Massachusetts EmergencyManagement Agencyat 508-820-2000") (.quantity "elapsed | within 24 hours of the event" ⟨"within 24 hours",.le,24,1,"hour"⟩)), .review, 258886⟩,
  -- (3) All Engineers and Firemen in charge of steam Boilers and/or engines shall notify the Division in a format approved by the Chief, within seven days of their appointment, of the location of the Boilers and/or engines of which they are in charge.
  ⟨.duty, "All Engineers and Firemen in charge of steam Boilers and/or engines", .yes, .no, "notify the Division in a format approved by the Chief, within seven days of their appointment, of the location of the Boilers and/or engines of which they are in charge", [⟨"within seven days",.le,7,1,"day"⟩], (.fact "notify the Division in a format approved by the Chief, within seven days of their appointment, of the location of the Boilers and/or engines of which they are in charge"), .review, 258887⟩,
  -- When accepting a position, the Engineer or Fireman must include a letter of designation as the engineer in charge, signed by the owner or owner’s representative.
  ⟨.duty, "the Engineer or Fireman", (.fact "When accepting a position"), .no, "include a letter of designation as the engineer in charge, signed by the owner or owner’s representative", [], (.fact "include a letter of designation as the engineer in charge, signed by the owner or owner’s representative"), .review, 258888⟩,
  -- When leaving a position as an Engineer or Fireman in charge, the Engineer or Fireman shall notify the Division within seven days in a format approved by the Chief.
  ⟨.duty, "the Engineer or Fireman", (.fact "When leaving a position as an Engineer or Fireman in charge"), .no, "notify the Division within seven days in a format approved by the Chief", [⟨"within seven days",.le,7,1,"day"⟩], (.both (.fact "notify the Division") (.quantity "elapsed | within seven days in a format approved by the Chief" ⟨"within seven days",.le,7,1,"day"⟩)), .review, 258889⟩,
  -- (4) The Engineer in Charge is the actual authority for the operation, maintenance, and repair of the Boilers, Pressure Vessels, engines, and their Appurtenances specified.
  ⟨.statement, "", .yes, .no, "(4) The Engineer in Charge is the actual authority for the operation, maintenance, and repair of the Boilers, Pressure Vessels, engines, and their Appurtenances specified.", [], (.fact "(4) The Engineer in Charge is the actual authority for the operation, maintenance, and repair of the Boilers, Pressure Vessels, engines, and their Appurtenances specified."), .nonoperative, 258890⟩,
  -- All persons operating, repairing or maintaining these Boilers, Pressure Vessels, engines, and their Appurtenances do so under the direct authority of the Engineer in Charge.
  ⟨.statement, "", .yes, .no, "All persons operating, repairing or maintaining these Boilers, Pressure Vessels, engines, and their Appurtenances do so under the direct authority of the Engineer in Charge.", [], (.fact "All persons operating, repairing or maintaining these Boilers, Pressure Vessels, engines, and their Appurtenances do so under the direct authority of the Engineer in Charge."), .nonoperative, 258891⟩,
  -- In order to effectively perform his or her duties, the Engineer in Charge shall make daily visits to the plant, unless an alternative schedule has been approved by the Chief.
  ⟨.duty, "In order to effectively perform his or her duties, the Engineer in Charge", .yes, (.fact "unless an alternative schedule has been approved by the Chief"), "make daily visits to the plant", [], (.fact "make daily visits to the plant"), .draft, 258892⟩,
  -- It is reasonable for the Engineer in Charge to perform their duties at the facility five working days per week.
  ⟨.statement, "", .yes, .no, "It is reasonable for the Engineer in Charge to perform their duties at the facility five working days per week.", [], (.fact "It is reasonable for the Engineer in Charge to perform their duties at the facility five working days per week."), .nonoperative, 258893⟩,
  -- Individuals performing duties as the Engineer in Charge will leave written instructions as necessary to the operating personnel;
  ⟨.procedure, "Individuals performing duties as the Engineer in Charge", .yes, .no, "leave written instructions as necessary to the operating personnel", [], (.fact "leave written instructions as necessary to the operating personnel"), .review, 258894⟩,
  -- those instructions will be made available to the District Engineering Inspector upon request.
  ⟨.procedure, "those instructions", (.fact "upon request"), .no, "be made available to the District Engineering Inspector", [], (.fact "be made available to the District Engineering Inspector"), .review, 258895⟩,
  -- The Engineer in Charge shall sign the Engineer’s Record Book, as provided for in M.G.L. c. 146, § 51 on a daily basis, and shall review the Operator’s Log Book as provided for in M.G.L. c. 146, § 46A on a daily basis.
  ⟨.duty, "The Engineer in Charge", .yes, .no, "sign the Engineer’s Record Book, as provided for in M.G.L. c. 146, § 51 on a daily basis, and shall review the Operator’s Log Book as provided for in M.G.L. c. 146, § 46A on a daily basis", [], (.both (.fact "sign the Engineer’s Record Book, as provided for in M.G.L. c. 146, § 51 on a daily basis,") (.fact "review the Operator’s Log Book as provided for in M.G.L. c. 146, § 46A on a daily basis")), .review, 258896⟩,
  -- (5) It shall be the responsibility of the Engineers in Charge to ensure that the Engineer’s Record Books and the Operator’s Log Books are maintained and kept at the location of the Boiler(s), and are retained for a minimum of seven years.
  ⟨.construction, "It", .yes, .no, "be the responsibility of the Engineers in Charge to ensure that the Engineer’s Record Books and the Operator’s Log Books are maintained and kept at the location of the Boiler(s), and are retained for a minimum of seven years", [], (.fact "be the responsibility of the Engineers in Charge to ensure that the Engineer’s Record Books and the Operator’s Log Books are maintained and kept at the location of the Boiler(s), and are retained for a minimum of seven years"), .review, 258897⟩,
  -- (Mass. Register #1539, 1/17/2025)
  ⟨.statement, "", .yes, .no, "(Mass. Register #1539, 1/17/2025)", [], (.fact "(Mass. Register #1539, 1/17/2025)"), .nonoperative, 258898⟩
]
def art14466 : Article := ⟨14466,"522 CMR 2.02",art14466p0⟩

-- 522 CMR 2.03 https://www.mass.gov/regulations/522-CMR-200-power-boilers
def art14467p0 : Array Rule := #[
  -- (1) Heat Recovery Steam Generators (HRSGs).
  ⟨.statement, "", .yes, .no, "(1) Heat Recovery Steam Generators (HRSGs).", [], (.fact "(1) Heat Recovery Steam Generators (HRSGs)."), .nonoperative, 258899⟩,
  -- All heat recovery steam generators built after May 1, 2000, shall be built to the ASME Boiler and Pressure Vessel Code Section I, Rules for Construction of Power Boilers adopted at the time of installation.
  ⟨.duty, "All heat recovery steam generators built after May 1, 2000", .yes, .no, "be built to the ASME Boiler and Pressure Vessel Code Section I, Rules for Construction of Power Boilers adopted at the time of installation", [], (.fact "be built to the ASME Boiler and Pressure Vessel Code Section I, Rules for Construction of Power Boilers adopted at the time of installation"), .review, 258900⟩,
  -- (2) Restrictions, Dual Pressure Controls, Bypass Switches.
  ⟨.statement, "", .yes, .no, "(2) Restrictions, Dual Pressure Controls, Bypass Switches.", [], (.fact "(2) Restrictions, Dual Pressure Controls, Bypass Switches."), .nonoperative, 258901⟩,
  -- (a) Steam Boilers under 522 CMR 2.03 are prohibited from having any device that enables the Boiler to operate at a pressure less than 10% of its normal operating pressure.
  ⟨.ban, "Steam Boilers under 522 CMR 2.03", .yes, .no, "having any device that enables the Boiler to operate at a pressure less than 10% of its normal operating pressure", [], (.fact "having any device that enables the Boiler to operate at a pressure less than 10% of its normal operating pressure"), .review, 258902⟩,
  -- Dual pressure controls or any similar device are prohibited from use on all steam Boilers operating above 15 PSIG.
  ⟨.ban, "Dual pressure controls or any similar device", .yes, .no, "use on all steam Boilers operating above 15 PSIG", [], (.fact "use on all steam Boilers operating above 15 PSIG"), .draft, 258903⟩,
  -- (b) Manual devices and switches that allow the bypass of any safety control are prohibited unless such device or switch is provided with a “dead-man” capability that ensures that the Operator is present and responsible when the device or switch is in use.
  ⟨.ban, "Manual devices and switches", (.fact "that allow the bypass of any safety control"), .no, "unless such device or switch is provided with a “dead-man” capability that ensures that the Operator is present and responsible when the device or switch is in use", [], (.fact "unless such device or switch is provided with a “dead-man” capability that ensures that the Operator is present and responsible when the device or switch is in use"), .review, 258904⟩,
  -- No such device or switch shall have the capability to fail in the closed position.
  ⟨.ban, "such device or switch", .yes, .no, "have the capability to fail in the closed position", [], (.fact "have the capability to fail in the closed position"), .draft, 258905⟩,
  -- (3) Remote Monitoring Systems. When remote monitoring systems on Steam Boilers are in use, they shall monitor, but not be limited to: steam pressure, and water level, and include a remote shut down switch.
  ⟨.duty, "Remote Monitoring Systems. they", (.fact "When remote monitoring systems on Steam Boilers are in use"), .no, "monitor, but not be limited to: steam pressure, and water level, and include a remote shut down switch", [], (.fact "monitor, but not be limited to: steam pressure, and water level, and include a remote shut down switch"), .review, 258906⟩,
  -- All remote monitoring systems must be installed with uninterruptible system signals and include visible alarms and annunciators.
  ⟨.duty, "All remote monitoring systems", .yes, .no, "be installed with uninterruptible system signals and include visible alarms and annunciators", [], (.fact "be installed with uninterruptible system signals and include visible alarms and annunciators"), .review, 258907⟩
]
def art14467 : Article := ⟨14467,"522 CMR 2.03",art14467p0⟩

-- 522 CMR 2.04 https://www.mass.gov/regulations/522-CMR-200-power-boilers
def art14468p0 : Array Rule := #[
  -- (1) Welded Repairs and Alterations: All welded repairs and alterations performed to the High Pressure/Power Boiler proper and the High Pressure/Power Boiler External Piping (BEP) shall be done in accordance with the provisions of M.G.L. c. 146 §2 and NBIC Part 3 Repairs and Alterations, and shall be performed by an accredited “R” Certificate Holder.
  ⟨.duty, "Welded Repairs and Alterations: All welded repairs and alterations performed to the High Pressure/Power Boiler proper and the High Pressure/Power Boiler External Piping (BEP)", .yes, .no, "be done in accordance with the provisions of M.G.L. c. 146 §2 and NBIC Part 3 Repairs and Alterations, and shall be performed by an accredited “R” Certificate Holder", [], (.both (.fact "be done in accordance with the provisions of M.G.L. c. 146 §2 and NBIC Part 3 Repairs and Alterations,") (.fact "be performed by an accredited “R” Certificate Holder")), .review, 258908⟩,
  -- It is the responsibility of the Owner/User or Engineer in Charge to ensure that all repairs and alterations are performed in accordance with 522 CMR 2.00.
  ⟨.statement, "", .yes, .no, "It is the responsibility of the Owner/User or Engineer in Charge to ensure that all repairs and alterations are performed in accordance with 522 CMR 2.00.", [], (.fact "It is the responsibility of the Owner/User or Engineer in Charge to ensure that all repairs and alterations are performed in accordance with 522 CMR 2.00."), .nonoperative, 258909⟩,
  -- Signed copies of completed Form R-1 and Form R-2, together with attachments, shall be submitted to the Division, in a format approved by the Chief.
  ⟨.duty, "Signed copies of completed Form R-1 and Form R-2, together with attachments", .yes, .no, "be submitted to the Division, in a format approved by the Chief", [], (.fact "be submitted to the Division, in a format approved by the Chief"), .review, 258910⟩,
  -- Copies, shall be made available to the Division or an Authorized Inspection Agency upon request.
  ⟨.duty, "Copies", (.fact "upon request"), .no, "be made available to the Division or an Authorized Inspection Agency", [], (.fact "be made available to the Division or an Authorized Inspection Agency"), .review, 258911⟩,
  -- Distribution of Form R-1 and Form R-2 and attachments shall be the responsibility of the organization performing the repair.
  ⟨.construction, "Distribution of Form R-1 and Form R-2 and attachments", .yes, .no, "be the responsibility of the organization performing the repair", [], (.fact "be the responsibility of the organization performing the repair"), .review, 258912⟩,
  -- (2) Mechanical Repairs to Boiler External Piping Systems (BEP).
  ⟨.statement, "", .yes, .no, "(2) Mechanical Repairs to Boiler External Piping Systems (BEP).", [], (.fact "(2) Mechanical Repairs to Boiler External Piping Systems (BEP)."), .nonoperative, 258913⟩,
  -- All mechanical repairs to Boiler External Piping of High Pressure/Power Boilers shall be performed under the supervision of the Engineer in Charge.
  ⟨.duty, "All mechanical repairs to Boiler External Piping of High Pressure/Power Boilers", .yes, .no, "be performed under the supervision of the Engineer in Charge", [], (.fact "be performed under the supervision of the Engineer in Charge"), .review, 258914⟩,
  -- The Engineer in Charge shall record all work performed on the Boiler upon forms to be obtained from the Division.
  ⟨.duty, "The Engineer in Charge", (.fact "upon forms to be obtained from the Division"), .no, "record all work performed on the Boiler", [], (.fact "record all work performed on the Boiler"), .draft, 258915⟩,
  -- These records shall be kept on file at the location of the Boiler(s), and shall be always accessible to the Division and Authorized Inspection Agencies.
  ⟨.duty, "These records", .yes, .no, "be kept on file at the location of the Boiler(s), and shall be always accessible to the Division and Authorized Inspection Agencies", [], (.both (.fact "be kept on file at the location of the Boiler(s),") (.fact "be always accessible to the Division and Authorized Inspection Agencies")), .review, 258916⟩,
  -- Design requirements for mechanical repairs are to meet the original code of construction.
  ⟨.statement, "", .yes, .no, "Design requirements for mechanical repairs are to meet the original code of construction.", [], (.fact "Design requirements for mechanical repairs are to meet the original code of construction."), .nonoperative, 258917⟩,
  -- Legible signed copies of such reports together with attachments shall be made on a form, and submitted to the Division, in a format approved by the Chief, within seven days of completion of the repair.
  ⟨.duty, "Legible signed copies of such reports together with attachments", .yes, .no, "be made on a form, and submitted to the Division, in a format approved by the Chief, within seven days of completion of the repair", [⟨"within seven days",.le,7,1,"day"⟩], (.fact "be made on a form, and submitted to the Division, in a format approved by the Chief, within seven days of completion of the repair"), .review, 258918⟩
]
def art14468 : Article := ⟨14468,"522 CMR 2.04",art14468p0⟩

-- 522 CMR 2.05 https://www.mass.gov/regulations/522-CMR-200-power-boilers
def art14469p0 : Array Rule := #[
  -- In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts the 2021 NBIC Part 1 Installation.
  ⟨.statement, "", .yes, .no, "In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts the 2021 NBIC Part 1 Installation.", [], (.fact "In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts the 2021 NBIC Part 1 Installation."), .nonoperative, 258919⟩
]
def art14469 : Article := ⟨14469,"522 CMR 2.05",art14469p0⟩

-- 522 CMR 2.06 https://www.mass.gov/regulations/522-CMR-200-power-boilers
def art14470p0 : Array Rule := #[
  -- In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts the 2021 NBIC Part 2 Installation.
  ⟨.statement, "", .yes, .no, "In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts the 2021 NBIC Part 2 Installation.", [], (.fact "In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts the 2021 NBIC Part 2 Installation."), .nonoperative, 258920⟩,
  -- (1) Application. Whoever owns or uses or causes to be used a High Pressure/Power Boiler that comes within the scope of M.G.L. c. 146, § 6, shall make application for inspection prior to installation and operation to the Division in a format approved by the Chief.
  ⟨.duty, "Application. Whoever owns or uses or causes to be used a High Pressure/Power Boiler", (.fact "that comes within the scope of M.G.L. c. 146, § 6"), .no, "make application for inspection prior to installation and operation to the Division in a format approved by the Chief", [], (.fact "make application for inspection prior to installation and operation to the Division in a format approved by the Chief"), .review, 258921⟩,
  -- (2) Field Inspection. All High Pressure/Power Boilers shall be thoroughly inspected internally and externally while under pressure at least once annually in accordance with the NBIC.
  ⟨.duty, "Field Inspection. All High Pressure/Power Boilers", .yes, .no, "be thoroughly inspected internally and externally while under pressure at least once annually in accordance with the NBIC", [], (.fact "be thoroughly inspected internally and externally while under pressure at least once annually in accordance with the NBIC"), .review, 258922⟩,
  -- The annual external inspection shall be within six months after the annual internal inspection.
  ⟨.duty, "The annual external inspection", .yes, .no, "be within six months after the annual internal inspection", [⟨"within six months",.le,6,1,"month"⟩], (.fact "be within six months after the annual internal inspection"), .review, 258923⟩,
  -- A District Engineering Inspector shall perform the First Inspection as required by M.G.L. c. 146, § 6.
  ⟨.duty, "A District Engineering Inspector", .yes, .no, "perform the First Inspection as required by M.G.L. c. 146, § 6", [], (.fact "perform the First Inspection as required by M.G.L. c. 146, § 6"), .draft, 258924⟩,
  -- Subsequent annual inspections shall be performed by a District Engineering Inspector or an Authorized Inservice Inspector.
  ⟨.duty, "Subsequent annual inspections", .yes, .no, "be performed by a District Engineering Inspector or an Authorized Inservice Inspector", [], (.fact "be performed by a District Engineering Inspector or an Authorized Inservice Inspector"), .review, 258925⟩,
  -- A thorough Internal Inspection requires the following:
  ⟨.statement, "", .yes, .no, "A thorough Internal Inspection requires the following:", [], (.fact "A thorough Internal Inspection requires the following:"), .nonoperative, 258926⟩,
  -- (a) Each space including, but not limited to, fireside and waterside spaces provided with a handhole, manhole, or other points of access such as doorways and openings into fireside and waterside spaces shall be opened and cleaned for a visual inspection.
  ⟨.duty, "Each space including, but not limited to, fireside and waterside spaces provided with a handhole, manhole, or other points of access such as doorways and openings into fireside and waterside spaces", .yes, .no, "be opened and cleaned for a visual inspection", [], (.fact "be opened and cleaned for a visual inspection"), .review, 258927⟩,
  -- (b) Pre-inspection and post-inspection activities as provided for in the NBIC shall be performed.
  ⟨.duty, "Pre-inspection and post-inspection activities as provided for in the NBIC", .yes, .no, "be performed", [], (.fact "be performed"), .review, 258928⟩,
  -- (3) Certificate to Be Posted. (a) The Department shall issue to the Owner/User of a Boiler compliant with 522 CMR a Certificate, on the condition that the appropriate fees have been paid.
  ⟨.duty, "Certificate to Be Posted. (a) The Department", .yes, .no, "issue to the Owner/User of a Boiler compliant with 522 CMR a Certificate, on the condition that the appropriate fees have been paid", [], (.fact "issue to the Owner/User of a Boiler compliant with 522 CMR a Certificate, on the condition that the appropriate fees have been paid"), .review, 258929⟩,
  -- The Certificate shall be protected from dirt, moisture, and contamination and shall be posted in a conspicuous place near where the Boiler specified therein is located, shall be kept with said Boiler, and shall be always accessible to the District Engineering Inspector or Authorized Inservice Inspector.
  ⟨.duty, "The Certificate", (.fact "where the Boiler specified therein is located, shall be kept with said Boiler, and shall be always accessible to the District Engineering Inspector or Authorized Inservice Inspector"), .no, "be protected from dirt, moisture, and contamination and shall be posted in a conspicuous place near", [], (.both (.fact "be protected from dirt, moisture, and contamination") (.fact "be posted in a conspicuous place near")), .review, 258930⟩,
  -- (b) The Certificate shall include the name of the Authorized Inspection Agency, the National Board number, the Mass Tag number, the name of the manufacturer, the name of the Owner/User, the location, size and number of the Boiler, the date of inspection and the maximum pressure at which it may be operated, with the signature of the inspector, and shall contain such extracts from the statutes as shall be deemed necessary by the board.
  ⟨.inclusion, "The Certificate", .yes, .no, "the name of the Authorized Inspection Agency, the National Board number, the Mass Tag number, the name of the manufacturer, the name of the Owner/User, the location, size and number of the Boiler, the date of inspection and the maximum pressure at which it may be operated, with the signature of the inspector, and shall contain such extracts from the statutes as shall be deemed necessary by the board", [], (.fact "the name of the Authorized Inspection Agency, the National Board number, the Mass Tag number, the name of the manufacturer, the name of the Owner/User, the location, size and number of the Boiler, the date of inspection and the maximum pressure at which it may be operated, with the signature of the inspector, and shall contain such extracts from the statutes as shall be deemed necessary by the board"), .review, 258931⟩,
  -- (c) The Certificate shall remain posted while the Certificate is in force, unless a District Engineering Inspector or an Authorized Inservice Inspector deems the Boiler or its Appurtenances unsafe or dangerous.
  ⟨.duty, "The Certificate", .yes, (.fact "unless a District Engineering Inspector or an Authorized Inservice Inspector deems the Boiler or its Appurtenances unsafe or dangerous"), "remain posted while the Certificate is in force", [], (.fact "remain posted while the Certificate is in force"), .review, 258932⟩,
  -- If a Boiler is determined to be unsafe or dangerous, the District Engineering Inspector or Authorized Inservice Inspector shall remove the Certificate, and submit such certificate to the Chief, and the Boiler or Pressure Vessel shall not be operated until such time that a valid Certificate is re-issued.
  ⟨.duty, "the District Engineering Inspector or Authorized Inservice Inspector", (.fact "If a Boiler is determined to be unsafe or dangerous"), .no, "remove the Certificate, and submit such certificate to the Chief, and the Boiler or Pressure Vessel shall not be operated until such time that a valid Certificate is re-issued", [], (.fact "remove the Certificate, and submit such certificate to the Chief, and the Boiler or Pressure Vessel shall not be operated until such time that a valid Certificate is re-issued"), .review, 258933⟩,
  -- (4) Preparation of Inspection. The Boiler shall be prepared for inspection in accordance with the NBIC.
  ⟨.duty, "Preparation of Inspection. The Boiler", .yes, .no, "be prepared for inspection in accordance with the NBIC", [], (.fact "be prepared for inspection in accordance with the NBIC"), .review, 258934⟩,
  -- The Engineer in Charge is responsible to ensure the Boiler is properly prepared for inspection.
  ⟨.statement, "", .yes, .no, "The Engineer in Charge is responsible to ensure the Boiler is properly prepared for inspection.", [], (.fact "The Engineer in Charge is responsible to ensure the Boiler is properly prepared for inspection."), .nonoperative, 258935⟩,
  -- (5) Inspection Reporting. Pursuant to M.G.L. c. 146, § 10, whoever owns, or uses or causes to be used, any Power Boiler shall report in writing to the Chief the location of such Boiler, before the work of installation of such Boiler, and annually thereafter;
  ⟨.duty, "Inspection Reporting. Pursuant to M.G.L. c. 146, § 10, whoever owns, or uses or causes to be used, any Power Boiler", .yes, .no, "report in writing to the Chief the location of such Boiler, before the work of installation of such Boiler, and annually thereafter", [], (.fact "report in writing to the Chief the location of such Boiler, before the work of installation of such Boiler, and annually thereafter"), .review, 258936⟩,
  -- provided, that the Owner/User of an insured Boiler shall report immediately in writing to the Chief whenever the Authorized Inspection Agency ceases for any cause to inspect the Boiler.
  ⟨.duty, "provided", (.both (.fact "whenever the Authorized Inspection Agency ceases for any cause to inspect the Boiler") (.fact "that the Owner/User of an insured Boiler")), .no, "report immediately in writing to the Chief", [], (.fact "report immediately in writing to the Chief"), .review, 258937⟩,
  -- (6) Reporting by Authorized Inspection Agencies.
  ⟨.statement, "", .yes, .no, "(6) Reporting by Authorized Inspection Agencies.", [], (.fact "(6) Reporting by Authorized Inspection Agencies."), .nonoperative, 258938⟩,
  -- (a) Pursuant to M.G.L. c. 146, § 18, every Authorized Inspection Agency shall forward to the Chief, within 14 days after each inspection, reports of all Boilers inspected by the Authorized Inservice Inspectors.
  ⟨.duty, "Pursuant to M.G.L. c. 146, § 18, every Authorized Inspection Agency", .yes, .no, "forward to the Chief, within 14 days after each inspection, reports of all Boilers inspected by the Authorized Inservice Inspectors", [⟨"within 14 days",.le,14,1,"day"⟩], (.both (.fact "forward to the Chief") (.quantity "elapsed | within 14 days after each inspection, reports of all Boilers inspected by the Authorized Inservice Inspectors" ⟨"within 14 days",.le,14,1,"day"⟩)), .review, 258939⟩,
  -- Such reports shall be made on a form and submitted in a format approved by the Chief, and shall contain all orders made by the company regarding such Boilers.
  ⟨.duty, "Such reports", .yes, .no, "be made on a form and submitted in a format approved by the Chief, and shall contain all orders made by the company regarding such Boilers", [], (.both (.fact "be made on a form and submitted in a format approved by the Chief,") (.fact "contain all orders made by the company regarding such Boilers")), .review, 258940⟩,
  -- (b) All Authorized Inspection Agencies shall notify the Chief, within 14 days, on a form and submitted in a format approved by the Chief, of all Boiler new business or discontinuation of business.
  ⟨.duty, "All Authorized Inspection Agencies", .yes, .no, "notify the Chief, within 14 days, on a form and submitted in a format approved by the Chief, of all Boiler new business or discontinuation of business", [⟨"within 14 days",.le,14,1,"day"⟩], (.fact "notify the Chief, within 14 days, on a form and submitted in a format approved by the Chief, of all Boiler new business or discontinuation of business"), .review, 258941⟩,
  -- All Authorized Inspection Agencies shall report immediately to the Chief in writing the name of the Owner/User and the location of every Boiler required to be inspected by M.G.L. c. 146, § 19, upon which they have cancelled or refused insurance, giving the reasons therefor.
  ⟨.duty, "All Authorized Inspection Agencies", (.fact "upon which they have cancelled or refused insurance, giving the reasons therefor"), .no, "report immediately to the Chief in writing the name of the Owner/User and the location of every Boiler required to be inspected by M.G.L. c. 146, § 19", [], (.fact "report immediately to the Chief in writing the name of the Owner/User and the location of every Boiler required to be inspected by M.G.L. c. 146, § 19"), .review, 258942⟩,
  -- (c) The Authorized Inservice Inspector shall notify the Chief or his or her designee immediately in writing if the Authorized Inservice Inspector finds that an unsafe and dangerous condition exists resulting in the removal of the Certificate.
  ⟨.duty, "The Authorized Inservice Inspector", (.fact "if the Authorized Inservice Inspector finds that an unsafe and dangerous condition exists resulting in the removal of the Certificate"), .no, "notify the Chief or his or her designee immediately in writing", [], (.fact "notify the Chief or his or her designee immediately in writing"), .review, 258943⟩
]
def art14470p1 : Array Rule := #[
  -- (7) Boiler Horsepower. (a) Pursuant to M.G.L. c. 146, § 48, when liquid or gaseous fuel, electric or atomic energy or any other source of heat is used, the horsepower of a Boiler shall be determined by either the manufacturer’s nameplate affixed to the Boiler or burner denoting horsepower, or calculated by one of the following formulae: the steam output capacity as listed on the manufacturer’s nameplate divided by 34.5;
  ⟨.duty, "Boiler Horsepower. (a) Pursuant to M.G.L. c. 146, § 48, electric or atomic energy or any other source of heat is used, the horsepower of a Boiler", (.fact "when liquid or gaseous fuel"), .no, "be determined by either the manufacturer’s nameplate affixed to the Boiler or burner denoting horsepower, or calculated by one of the following formulae: the steam output capacity as listed on the manufacturer’s nameplate divided by 34.5", [], (.fact "be determined by either the manufacturer’s nameplate affixed to the Boiler or burner denoting horsepower, or calculated by one of the following formulae: the steam output capacity as listed on the manufacturer’s nameplate divided by 34.5"), .review, 258944⟩,
  -- the Btu/hr input listed on the manufacturer’s nameplate divided by 41,840;
  ⟨.statement, "", .yes, .no, "the Btu/hr input listed on the manufacturer’s nameplate divided by 41,840;", [], (.fact "the Btu/hr input listed on the manufacturer’s nameplate divided by 41,840;"), .nonoperative, 258945⟩,
  -- or the Btu/hr output listed on the manufacturer’s nameplate divided by 33,475.
  ⟨.statement, "", .yes, .no, "or the Btu/hr output listed on the manufacturer’s nameplate divided by 33,475.", [], (.fact "or the Btu/hr output listed on the manufacturer’s nameplate divided by 33,475."), .nonoperative, 258946⟩,
  -- (b) If a manufacturer’s nameplate is missing, damaged or unclear, the licensed Engineer-in-Charge or on duty at the time shall notify the Owner/User of the Boiler.
  ⟨.duty, "damaged or unclear, the licensed Engineer-in-Charge or on duty at the time", (.fact "If a manufacturer’s nameplate is missing"), .no, "notify the Owner/User of the Boiler", [], (.fact "notify the Owner/User of the Boiler"), .review, 258947⟩,
  -- The Owner/User shall obtain a notarized letter, signed by an officer of the manufacturer of the Boiler or burner, listing the maximum capacity of the Boiler in Btu/hr.
  ⟨.duty, "The Owner/User", .yes, .no, "obtain a notarized letter, signed by an officer of the manufacturer of the Boiler or burner, listing the maximum capacity of the Boiler in Btu/hr", [], (.fact "obtain a notarized letter, signed by an officer of the manufacturer of the Boiler or burner, listing the maximum capacity of the Boiler in Btu/hr"), .review, 258948⟩,
  -- Such letter shall be an acceptable basis for calculating the horsepower of that particular Boiler.
  ⟨.construction, "Such letter", .yes, .no, "be an acceptable basis for calculating the horsepower of that particular Boiler", [], (.fact "be an acceptable basis for calculating the horsepower of that particular Boiler"), .review, 258949⟩,
  -- (c) The minimum safety valve relieving capacity shall be determined in accordance with the ASME Code.
  ⟨.duty, "The minimum safety valve relieving capacity", .yes, .no, "be determined in accordance with the ASME Code", [], (.fact "be determined in accordance with the ASME Code"), .review, 258950⟩
]
def art14470 : Article := ⟨14470,"522 CMR 2.06",(art14470p0 ++ art14470p1)⟩

-- 522 CMR 2.07 https://www.mass.gov/regulations/522-CMR-200-power-boilers
def art14471p0 : Array Rule := #[
  -- Pressure Tests. When it is unclear as to the extent of a defect or condition found in a High Pressure/Power Boiler, the District Engineering Inspector or the Authorized Inservice Inspector may require a pressure test at any time.
  ⟨.permission, "Pressure Tests. the District Engineering Inspector or the Authorized Inservice Inspector", (.fact "When it is unclear as to the extent of a defect or condition found in a High Pressure/Power Boiler"), .no, "require a pressure test at any time", [], (.fact "require a pressure test at any time"), .review, 258951⟩,
  -- Such tests shall be performed in accordance with the NBIC and the Engineer in Charge shall notify the Chief in writing of the date that such pressure test will be performed.
  ⟨.duty, "Such tests", .yes, .no, "be performed in accordance with the NBIC and the Engineer in Charge shall notify the Chief in writing of the date that such pressure test will be performed", [], (.fact "be performed in accordance with the NBIC and the Engineer in Charge shall notify the Chief in writing of the date that such pressure test will be performed"), .review, 258952⟩,
  -- REGULATORY AUTHORITY 522 CMR 2.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 522 CMR 2.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80.", [], (.fact "REGULATORY AUTHORITY 522 CMR 2.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80."), .nonoperative, 258953⟩
]
def art14471 : Article := ⟨14471,"522 CMR 2.07",art14471p0⟩

-- 522 CMR 3.01 https://www.mass.gov/regulations/522-CMR-300-power-reactor-vessels-and-piping-and-unfired-pressure-vessels-as-used-in-atomic-energy-installations
def art14472p0 : Array Rule := #[
  -- 522 CMR 3.00 applies to all nuclear power reactor vessels and piping as well as unfired vessels used in atomic energy installations.
  ⟨.scope, "522 CMR 3.00", .yes, .no, "all nuclear power reactor vessels and piping as well as unfired vessels used in atomic energy installations", [], (.fact "all nuclear power reactor vessels and piping as well as unfired vessels used in atomic energy installations"), .review, 258954⟩
]
def art14472 : Article := ⟨14472,"522 CMR 3.01",art14472p0⟩

-- 522 CMR 3.02 https://www.mass.gov/regulations/522-CMR-300-power-reactor-vessels-and-piping-and-unfired-pressure-vessels-as-used-in-atomic-energy-installations
def art14473p0 : Array Rule := #[
  -- (1) In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts by reference the 2015 ASME Boiler and Pressure Vessel Code Section III, Rules for the Construction of Nuclear Facility Components.
  ⟨.statement, "", .yes, .no, "(1) In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts by reference the 2015 ASME Boiler and Pressure Vessel Code Section III, Rules for the Construction of Nuclear Facility Components.", [], (.fact "(1) In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts by reference the 2015 ASME Boiler and Pressure Vessel Code Section III, Rules for the Construction of Nuclear Facility Components."), .nonoperative, 258955⟩,
  -- (2) 522 CMR 3.00 shall be applicable to the construction, installation, and inspection of steam Boilers, power reactor vessels, containment vessels, piping, reactor plant Appurtenances, and unfired Pressure Vessels as used in atomic energy installations subject to the provisions of M.G.L. c. 146.
  ⟨.duty, "522 CMR 3.00", (.fact "subject to the provisions of M.G.L. c. 146"), .no, "be applicable to the construction, installation, and inspection of steam Boilers, power reactor vessels, containment vessels, piping, reactor plant Appurtenances, and unfired Pressure Vessels as used in atomic energy installations", [], (.fact "be applicable to the construction, installation, and inspection of steam Boilers, power reactor vessels, containment vessels, piping, reactor plant Appurtenances, and unfired Pressure Vessels as used in atomic energy installations"), .review, 258956⟩
]
def art14473 : Article := ⟨14473,"522 CMR 3.02",art14473p0⟩

-- 522 CMR 3.03 https://www.mass.gov/regulations/522-CMR-300-power-reactor-vessels-and-piping-and-unfired-pressure-vessels-as-used-in-atomic-energy-installations
def art14474p0 : Array Rule := #[
  -- In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts the 2021 NBIC Part 1 Installation.
  ⟨.statement, "", .yes, .no, "In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts the 2021 NBIC Part 1 Installation.", [], (.fact "In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts the 2021 NBIC Part 1 Installation."), .nonoperative, 258957⟩
]
def art14474 : Article := ⟨14474,"522 CMR 3.03",art14474p0⟩

-- 522 CMR 3.04 https://www.mass.gov/regulations/522-CMR-300-power-reactor-vessels-and-piping-and-unfired-pressure-vessels-as-used-in-atomic-energy-installations
def art14475p0 : Array Rule := #[
  -- In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts the 2021 ASME Boiler and Pressure Vessel Code Section XI - Division 1, Rules for In-service Inspection of Nuclear Power Plant Components, in addition to the 2021 NBIC Part 2 Inspection, and Part 3 Repairs and Alterations.
  ⟨.statement, "", .yes, .no, "In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts the 2021 ASME Boiler and Pressure Vessel Code Section XI - Division 1, Rules for In-service Inspection of Nuclear Power Plant Components, in addition to the 2021 NBIC Part 2 Inspection, and Part 3 Repairs and Alterations.", [], (.fact "In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts the 2021 ASME Boiler and Pressure Vessel Code Section XI - Division 1, Rules for In-service Inspection of Nuclear Power Plant Components, in addition to the 2021 NBIC Part 2 Inspection, and Part 3 Repairs and Alterations."), .nonoperative, 258958⟩
]
def art14475 : Article := ⟨14475,"522 CMR 3.04",art14475p0⟩

-- 522 CMR 3.05 https://www.mass.gov/regulations/522-CMR-300-power-reactor-vessels-and-piping-and-unfired-pressure-vessels-as-used-in-atomic-energy-installations
def art14476p0 : Array Rule := #[
  -- (1) An Authorized Nuclear Inspector and Authorized Nuclear Inspector (Concrete) shall be on the site during the mechanical construction and testing phases of every nuclear reactor installation, its components, appurtenances, containment vessel, and piping systems.
  ⟨.duty, "An Authorized Nuclear Inspector and Authorized Nuclear Inspector (Concrete)", .yes, .no, "be on the site during the mechanical construction and testing phases of every nuclear reactor installation, its components, appurtenances, containment vessel, and piping systems", [], (.fact "be on the site during the mechanical construction and testing phases of every nuclear reactor installation, its components, appurtenances, containment vessel, and piping systems"), .review, 258959⟩,
  -- The District Engineering Inspector may make such inspections as deemed appropriate.
  ⟨.permission, "The District Engineering Inspector", .yes, .no, "make such inspections as deemed appropriate", [], (.fact "make such inspections as deemed appropriate"), .draft, 258960⟩,
  -- (2) The Owner/User shall keep permanent records to maintain complete traceability of all material used in the construction of any nuclear reactor plant.
  ⟨.duty, "The Owner/User", .yes, .no, "keep permanent records to maintain complete traceability of all material used in the construction of any nuclear reactor plant", [], (.fact "keep permanent records to maintain complete traceability of all material used in the construction of any nuclear reactor plant"), .draft, 258961⟩,
  -- These records shall include certificates of chemical and physical properties.
  ⟨.inclusion, "These records", .yes, .no, "certificates of chemical and physical properties", [], (.fact "certificates of chemical and physical properties"), .review, 258962⟩,
  -- (a) Permanent records shall be kept at the plant site to maintain complete traceability of all welds that fall within the limits of the 2021 ASME Boiler and Pressure Vessel Code Section III, Rules for Construction of Nuclear Facility Components.
  ⟨.duty, "Permanent records", .yes, .no, "be kept at the plant site to maintain complete traceability of all welds that fall within the limits of the 2021 ASME Boiler and Pressure Vessel Code Section III, Rules for Construction of Nuclear Facility Components", [], (.fact "be kept at the plant site to maintain complete traceability of all welds that fall within the limits of the 2021 ASME Boiler and Pressure Vessel Code Section III, Rules for Construction of Nuclear Facility Components"), .review, 258963⟩,
  -- (b) Permanent records shall be maintained identifying all welders, and their qualifications, performing welds covered in 522 CMR 3.05(2)(a).
  ⟨.duty, "Permanent records", .yes, .no, "be maintained identifying all welders, and their qualifications, performing welds covered in 522 CMR 3.05(2)(a)", [], (.fact "be maintained identifying all welders, and their qualifications, performing welds covered in 522 CMR 3.05(2)(a)"), .review, 258964⟩
]
def art14476 : Article := ⟨14476,"522 CMR 3.05",art14476p0⟩

-- 522 CMR 3.06 https://www.mass.gov/regulations/522-CMR-300-power-reactor-vessels-and-piping-and-unfired-pressure-vessels-as-used-in-atomic-energy-installations
def art14477p0 : Array Rule := #[
  -- (1) The owner of a nuclear power plant shall provide a procedure by which all agency reports and data sheets shall be coordinated to the satisfaction of the Chief or his or her designee.
  ⟨.duty, "The owner of a nuclear power plant", .yes, .no, "provide a procedure by which all agency reports and data sheets shall be coordinated to the satisfaction of the Chief or his or her designee", [], (.fact "provide a procedure by which all agency reports and data sheets shall be coordinated to the satisfaction of the Chief or his or her designee"), .review, 258965⟩,
  -- (Mass. Register #1539, 1/17/2025)
  ⟨.statement, "", .yes, .no, "(Mass. Register #1539, 1/17/2025)", [], (.fact "(Mass. Register #1539, 1/17/2025)"), .nonoperative, 258966⟩,
  -- (2) Pressure Tests. (a) An Authorized Nuclear Inspector may require a pressure test to determine the extent of a defect or detrimental condition found in a Pressure Vessel.
  ⟨.permission, "Pressure Tests. (a) An Authorized Nuclear Inspector", .yes, .no, "require a pressure test to determine the extent of a defect or detrimental condition found in a Pressure Vessel", [], (.fact "require a pressure test to determine the extent of a defect or detrimental condition found in a Pressure Vessel"), .review, 258967⟩,
  -- Such test shall be performed in accordance with the 2021 NBIC Part 2 Inspection, and 2021 ASME Boiler and Pressure Vessel Code, Section III, Rules for Construction of Nuclear Facility Components.
  ⟨.duty, "Such test", .yes, .no, "be performed in accordance with the 2021 NBIC Part 2 Inspection, and 2021 ASME Boiler and Pressure Vessel Code, Section III, Rules for Construction of Nuclear Facility Components", [], (.fact "be performed in accordance with the 2021 NBIC Part 2 Inspection, and 2021 ASME Boiler and Pressure Vessel Code, Section III, Rules for Construction of Nuclear Facility Components"), .review, 258968⟩,
  -- (b) The maximum metal temperature is not to be more than 120EF, unless the Authorized Nuclear Inspector agrees to a temperature higher than 120EF.
  ⟨.procedure, "The maximum metal temperature is not to be more than 120EF", .yes, (.fact "unless the Authorized Nuclear Inspector"), "a temperature higher than 120EF", [], (.fact "a temperature higher than 120EF"), .review, 258969⟩,
  -- (c) When the contents of the vessel prohibit contamination by any other medium or when a hydrostatic test is not possible, other testing media may be required by the Authorized Nuclear Inspector, provided that the precautionary requirements in the NBIC are followed.
  ⟨.permission, "other testing media", (.both (.either (.fact "When the contents of the vessel prohibit contamination by any other medium") (.fact "when a hydrostatic test is not possible")) (.fact "provided that the precautionary requirements in the NBIC are followed")), .no, "be required by the Authorized Nuclear Inspector", [], (.fact "be required by the Authorized Nuclear Inspector"), .review, 258970⟩,
  -- REGULATORY AUTHORITY 522 CMR 3.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 522 CMR 3.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80.", [], (.fact "REGULATORY AUTHORITY 522 CMR 3.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80."), .nonoperative, 258971⟩
]
def art14477 : Article := ⟨14477,"522 CMR 3.06",art14477p0⟩

-- 522 CMR 4.01 https://www.mass.gov/regulations/522-CMR-400-heating-boilers-and-other-heat-storage-sources
def art14478p0 : Array Rule := #[
  -- (1) In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts the 2021 ASME Boiler and Pressure Vessel Code Section IV, Rules for Construction of Heating Boilers.
  ⟨.statement, "", .yes, .no, "(1) In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts the 2021 ASME Boiler and Pressure Vessel Code Section IV, Rules for Construction of Heating Boilers.", [], (.fact "(1) In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts the 2021 ASME Boiler and Pressure Vessel Code Section IV, Rules for Construction of Heating Boilers."), .nonoperative, 258972⟩,
  -- (2) Requirements. 522 CMR 4.00 shall apply to Boilers exceeding three horsepower and restricted to the following services:
  ⟨.construction, "Requirements. 522 CMR 4.00", .yes, .no, "apply to Boilers exceeding three horsepower and restricted to the following services", [], (.fact "apply to Boilers exceeding three horsepower and restricted to the following services"), .review, 258973⟩,
  -- (a) Steam Low Pressure/Heating Boilers having a minimum safety relief valve capacity greater than 200 pounds per hour for operation at pressures not exceeding 15 PSIG (100 kPa).
  ⟨.statement, "", .yes, .no, "(a) Steam Low Pressure/Heating Boilers having a minimum safety relief valve capacity greater than 200 pounds per hour for operation at pressures not exceeding 15 PSIG (100 kPa).", [⟨"greater than 200 pounds",.gt,200,1,"pound"⟩], (.fact "(a) Steam Low Pressure/Heating Boilers having a minimum safety relief valve capacity greater than 200 pounds per hour for operation at pressures not exceeding 15 PSIG (100 kPa)."), .nonoperative, 258974⟩,
  -- (b) Hot Water Low Pressure/Heating Boilers and hot water supply Boilers having a minimum safety relief valve capacity greater than 200,000 Btu/hr for operation at pressures not exceeding 160 PSIG (1,100 kPa).
  ⟨.statement, "", .yes, .no, "(b) Hot Water Low Pressure/Heating Boilers and hot water supply Boilers having a minimum safety relief valve capacity greater than 200,000 Btu/hr for operation at pressures not exceeding 160 PSIG (1,100 kPa).", [], (.fact "(b) Hot Water Low Pressure/Heating Boilers and hot water supply Boilers having a minimum safety relief valve capacity greater than 200,000 Btu/hr for operation at pressures not exceeding 160 PSIG (1,100 kPa)."), .nonoperative, 258975⟩,
  -- (c) Hot Water Low Pressure/Heating Boilers and hot water supply Boilers having a minimum safety relief valve capacity greater than 200,000 Btu/hr for operation at temperatures not exceeding 250EF (120EC), at or near the Boiler outlet, except that when some of the wrought materials permitted by 2021 ASME Boiler and Pressure Vessel Code Section IV, Rules for Construction of Heating Boilers are used, a lower temperature is specified.
  ⟨.statement, "", .yes, .no, "(c) Hot Water Low Pressure/Heating Boilers and hot water supply Boilers having a minimum safety relief valve capacity greater than 200,000 Btu/hr for operation at temperatures not exceeding 250EF (120EC), at or near the Boiler outlet, except that when some of the wrought materials permitted by 2021 ASME Boiler and Pressure Vessel Code Section IV, Rules for Construction of Heating Boilers are used, a lower temperature is specified.", [], (.fact "(c) Hot Water Low Pressure/Heating Boilers and hot water supply Boilers having a minimum safety relief valve capacity greater than 200,000 Btu/hr for operation at temperatures not exceeding 250EF (120EC), at or near the Boiler outlet, except that when some of the wrought materials permitted by 2021 ASME Boiler and Pressure Vessel Code Section IV, Rules for Construction of Heating Boilers are used, a lower temperature is specified."), .nonoperative, 258976⟩,
  -- (d) Potable water heaters and water storage tanks for operation at pressures not exceeding 160 PSIG (1,100 kPA) and water temperatures not exceeding 210EF (99EC).
  ⟨.statement, "", .yes, .no, "(d) Potable water heaters and water storage tanks for operation at pressures not exceeding 160 PSIG (1,100 kPA) and water temperatures not exceeding 210EF (99EC).", [], (.fact "(d) Potable water heaters and water storage tanks for operation at pressures not exceeding 160 PSIG (1,100 kPA) and water temperatures not exceeding 210EF (99EC)."), .nonoperative, 258977⟩,
  -- 522 CMR 4.01(2)(d) shall not apply to units in this category when none of the following limitations is exceeded: 1.
  ⟨.exceptionRule, "522 CMR 4.01(2)(d)", (.fact "when none of the following limitations is exceeded: 1"), .no, "to units in this category", [], (.fact "to units in this category"), .review, 258978⟩,
  -- Heat input of 200,000 Btu/hr; 2. A water temperature of 210EF (99EC);
  ⟨.statement, "", .yes, .no, "Heat input of 200,000 Btu/hr; 2. A water temperature of 210EF (99EC);", [], (.fact "Heat input of 200,000 Btu/hr; 2. A water temperature of 210EF (99EC);"), .nonoperative, 258979⟩,
  -- 3. A nominal water-containing capacity of 120 gallons, except that they shall be equipped with safety devices in accordance with the requirements of the 2021 ASME Boiler and Pressure Vessel Code Section IV, Rules for Construction of Heating Boilers paragraph HLW-100.
  ⟨.duty, "3. A nominal water-containing capacity of 120 gallons", .yes, (.fact "except that they"), "be equipped with safety devices in accordance with the requirements of the 2021 ASME Boiler and Pressure Vessel Code Section IV, Rules for Construction of Heating Boilers paragraph HLW-100", [], (.fact "be equipped with safety devices in accordance with the requirements of the 2021 ASME Boiler and Pressure Vessel Code Section IV, Rules for Construction of Heating Boilers paragraph HLW-100"), .review, 258980⟩,
  -- The minimum safety valve relieving capacity for Low Pressure/Heating Boilers and other heat storage sources shall be determined in accordance with the 2021 ASME Boiler and Pressure Vessel Code Section IV, Rules for Construction of Heating Boilers.
  ⟨.duty, "The minimum safety valve relieving capacity for Low Pressure/Heating Boilers and other heat storage sources", .yes, .no, "be determined in accordance with the 2021 ASME Boiler and Pressure Vessel Code Section IV, Rules for Construction of Heating Boilers", [], (.fact "be determined in accordance with the 2021 ASME Boiler and Pressure Vessel Code Section IV, Rules for Construction of Heating Boilers"), .review, 258981⟩
]
def art14478 : Article := ⟨14478,"522 CMR 4.01",art14478p0⟩

-- 522 CMR 4.02 https://www.mass.gov/regulations/522-CMR-400-heating-boilers-and-other-heat-storage-sources
def art14479p0 : Array Rule := #[
  -- All Low Pressure/Heating Boilers under the scope of 522 CMR 4.02 shall be initially constructed in accordance with the 2021 ASME Boiler and Pressure Vessel Code, Section IV, Rules for Construction of Heating Boilers.
  ⟨.duty, "All Low Pressure/Heating Boilers under the scope of 522 CMR 4.02", .yes, .no, "be initially constructed in accordance with the 2021 ASME Boiler and Pressure Vessel Code, Section IV, Rules for Construction of Heating Boilers", [], (.fact "be initially constructed in accordance with the 2021 ASME Boiler and Pressure Vessel Code, Section IV, Rules for Construction of Heating Boilers"), .review, 258982⟩
]
def art14479 : Article := ⟨14479,"522 CMR 4.02",art14479p0⟩

-- 522 CMR 4.03 https://www.mass.gov/regulations/522-CMR-400-heating-boilers-and-other-heat-storage-sources
def art14480p0 : Array Rule := #[
  -- (1) All reconstruction, including Repairs and Alterations performed to bring the vessel to the original code of construction, as stamped on the Boiler, shall be done in accordance with the provisions of M.G.L. c. 146, § 2, 2021 NBIC Part 3, Repairs and Alterations, and the 2021 ASME Boiler and Pressure Vessel Code Section IV, Rules for Construction of Heating Boilers.
  ⟨.duty, "All reconstruction, including Repairs and Alterations performed to bring the vessel to the original code of construction, as stamped on the Boiler", .yes, .no, "be done in accordance with the provisions of M.G.L. c. 146, § 2, 2021 NBIC Part 3, Repairs and Alterations, and the 2021 ASME Boiler and Pressure Vessel Code Section IV, Rules for Construction of Heating Boilers", [], (.fact "be done in accordance with the provisions of M.G.L. c. 146, § 2, 2021 NBIC Part 3, Repairs and Alterations, and the 2021 ASME Boiler and Pressure Vessel Code Section IV, Rules for Construction of Heating Boilers"), .review, 258983⟩,
  -- (2) All welded repairs and alterations performed to the Boiler proper shall be done in accordance with the provisions of M.G.L. c. 146 §2 and NBIC Part 3 Repairs and Alterations, and shall be performed by an accredited “R” Certificate Holder.
  ⟨.duty, "All welded repairs and alterations performed to the Boiler proper", .yes, .no, "be done in accordance with the provisions of M.G.L. c. 146 §2 and NBIC Part 3 Repairs and Alterations, and shall be performed by an accredited “R” Certificate Holder", [], (.both (.fact "be done in accordance with the provisions of M.G.L. c. 146 §2 and NBIC Part 3 Repairs and Alterations,") (.fact "be performed by an accredited “R” Certificate Holder")), .review, 258984⟩,
  -- It is the responsibility of the Owner/User to ensure that all repairs and alterations are performed in accordance with 522 CMR 4.00.
  ⟨.statement, "", .yes, .no, "It is the responsibility of the Owner/User to ensure that all repairs and alterations are performed in accordance with 522 CMR 4.00.", [], (.fact "It is the responsibility of the Owner/User to ensure that all repairs and alterations are performed in accordance with 522 CMR 4.00."), .nonoperative, 258985⟩,
  -- Signed copies of completed Form R-1 and Form R-2, together with attachments, shall be submitted, in a format approved by the Chief, to the Division.
  ⟨.duty, "Signed copies of completed Form R-1 and Form R-2, together with attachments", .yes, .no, "be submitted, in a format approved by the Chief, to the Division", [], (.fact "be submitted, in a format approved by the Chief, to the Division"), .review, 258986⟩,
  -- Copies shall be made available to the Division or an Authorized Inspection Agency upon request.
  ⟨.duty, "Copies", (.fact "upon request"), .no, "be made available to the Division or an Authorized Inspection Agency", [], (.fact "be made available to the Division or an Authorized Inspection Agency"), .review, 258987⟩,
  -- Distribution of Form R-1 and Form R-2 and attachments shall be the responsibility of the organization performing the repair.
  ⟨.construction, "Distribution of Form R-1 and Form R-2 and attachments", .yes, .no, "be the responsibility of the organization performing the repair", [], (.fact "be the responsibility of the organization performing the repair"), .review, 258988⟩,
  -- (Mass. Register #1539, 1/17/2025)
  ⟨.statement, "", .yes, .no, "(Mass. Register #1539, 1/17/2025)", [], (.fact "(Mass. Register #1539, 1/17/2025)"), .nonoperative, 258989⟩
]
def art14480 : Article := ⟨14480,"522 CMR 4.03",art14480p0⟩

-- 522 CMR 4.04 https://www.mass.gov/regulations/522-CMR-400-heating-boilers-and-other-heat-storage-sources
def art14481p0 : Array Rule := #[
  -- In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts 2021 NBIC Part 1 Installation.
  ⟨.statement, "", .yes, .no, "In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts 2021 NBIC Part 1 Installation.", [], (.fact "In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts 2021 NBIC Part 1 Installation."), .nonoperative, 258990⟩
]
def art14481 : Article := ⟨14481,"522 CMR 4.04",art14481p0⟩

-- 522 CMR 4.05 https://www.mass.gov/regulations/522-CMR-400-heating-boilers-and-other-heat-storage-sources
def art14482p0 : Array Rule := #[
  -- In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts 2021 NBIC Part 2 Inspection.
  ⟨.statement, "", .yes, .no, "In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts 2021 NBIC Part 2 Inspection.", [], (.fact "In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts 2021 NBIC Part 2 Inspection."), .nonoperative, 258991⟩,
  -- (1) Field Inspection. All Low Pressure/Heating Boilers and heat storage sources, except those listed as exempt in 522 CMR 4.05(2), shall be thoroughly inspected externally at least once a year and as follows:
  ⟨.duty, "Field Inspection. All Low Pressure/Heating Boilers and heat storage sources", .yes, (.fact "except those listed as exempt in 522 CMR 4.05(2)"), "be thoroughly inspected externally at least once a year and as follows", [], (.fact "be thoroughly inspected externally at least once a year and as follows"), .review, 258992⟩,
  -- (a) Hot Water - Low Pressure/Heating Boilers constructed with manholes or hand holes shall be inspected internally at least once every three years;
  ⟨.duty, "Hot Water - Low Pressure/Heating Boilers constructed with manholes or hand holes", .yes, .no, "be inspected internally at least once every three years", [], (.fact "be inspected internally at least once every three years"), .review, 258993⟩,
  -- (b) Steam Low Pressure/Heating Boilers constructed with manholes and hand holes shall be inspected internally at least once a year.
  ⟨.duty, "Steam Low Pressure/Heating Boilers constructed with manholes and hand holes", .yes, .no, "be inspected internally at least once a year", [], (.fact "be inspected internally at least once a year"), .review, 258994⟩,
  -- The First Inspection for the installation of a Hot Water - Low Pressure/Heating Boiler or heat storage source covered by 522 CMR 4.05 may be made by either a District Engineering Inspector or by an Authorized Inservice Inspector.
  ⟨.permission, "The First Inspection for the installation of a Hot Water - Low Pressure/Heating Boiler or heat storage source covered by 522 CMR 4.05", .yes, .no, "be made by either a District Engineering Inspector or by an Authorized Inservice Inspector", [], (.fact "be made by either a District Engineering Inspector or by an Authorized Inservice Inspector"), .review, 258995⟩,
  -- The first part of the inspection on steel field-erected Boilers shall be completed before the system is filled with the fluid to be heated.
  ⟨.duty, "The first part of the inspection on steel field-erected Boilers", .yes, .no, "be completed before the system is filled with the fluid to be heated", [], (.fact "be completed before the system is filled with the fluid to be heated"), .review, 258996⟩,
  -- The First Inspection for the installation of a steam Boiler covered by 522 CMR 4.05 shall be made by a District Engineering Inspector.
  ⟨.duty, "The First Inspection for the installation of a steam Boiler covered by 522 CMR 4.05", .yes, .no, "be made by a District Engineering Inspector", [], (.fact "be made by a District Engineering Inspector"), .review, 258997⟩,
  -- (2) Exempt from Inspection. The following Low Pressure/Heating Boilers shall be constructed in accordance with 522 CMR 4.00, but are exempt from required inspections:
  ⟨.duty, "Exempt from Inspection. The following Low Pressure/Heating Boilers", .yes, .no, "be constructed in accordance with 522 CMR 4.00, but are exempt from required inspections", [], (.fact "be constructed in accordance with 522 CMR 4.00, but are exempt from required inspections"), .review, 258998⟩,
  -- (a) Boilers of railroad locomotives, motor vehicles or steam fire engines brought into the Commonwealth for temporary use in times of emergency;
  ⟨.statement, "", .yes, .no, "(a) Boilers of railroad locomotives, motor vehicles or steam fire engines brought into the Commonwealth for temporary use in times of emergency;", [], (.fact "(a) Boilers of railroad locomotives, motor vehicles or steam fire engines brought into the Commonwealth for temporary use in times of emergency;"), .nonoperative, 258999⟩,
  -- (b) Boilers used in private residences;
  ⟨.statement, "", .yes, .no, "(b) Boilers used in private residences;", [], (.fact "(b) Boilers used in private residences;"), .nonoperative, 259000⟩,
  -- (c) Boilers used for heating purposes which carry pressures not exceeding 15 PSI and have less than four square feet of grate surface;
  ⟨.statement, "", .yes, .no, "(c) Boilers used for heating purposes which carry pressures not exceeding 15 PSI and have less than four square feet of grate surface;", [], (.fact "(c) Boilers used for heating purposes which carry pressures not exceeding 15 PSI and have less than four square feet of grate surface;"), .nonoperative, 259001⟩,
  -- (d) Boilers of not more than three horsepower used for heating purposes;
  ⟨.statement, "", .yes, .no, "(d) Boilers of not more than three horsepower used for heating purposes;", [], (.fact "(d) Boilers of not more than three horsepower used for heating purposes;"), .nonoperative, 259002⟩,
  -- (e) Boilers under the jurisdiction of the United States;
  ⟨.statement, "", .yes, .no, "(e) Boilers under the jurisdiction of the United States;", [], (.fact "(e) Boilers under the jurisdiction of the United States;"), .nonoperative, 259003⟩,
  -- and (f) Boilers used exclusively for horticultural or agricultural purposes.
  ⟨.statement, "", .yes, .no, "and (f) Boilers used exclusively for horticultural or agricultural purposes.", [], (.fact "and (f) Boilers used exclusively for horticultural or agricultural purposes."), .nonoperative, 259004⟩,
  -- (3) Certificate to Be Posted. (a) The Department shall issue to the Owner/User of a Boiler compliant with 522 CMR a Certificate, on the condition that the appropriate fees have been paid.
  ⟨.duty, "Certificate to Be Posted. (a) The Department", .yes, .no, "issue to the Owner/User of a Boiler compliant with 522 CMR a Certificate, on the condition that the appropriate fees have been paid", [], (.fact "issue to the Owner/User of a Boiler compliant with 522 CMR a Certificate, on the condition that the appropriate fees have been paid"), .review, 259005⟩,
  -- The Certificate shall be protected from dirt, moisture, and contamination and shall be posted in a conspicuous place near where the Boiler specified is located and shall be kept with said Boiler and shall be always accessible to the District Engineering Inspector or Authorized Inspector.
  ⟨.duty, "The Certificate", (.fact "where the Boiler specified is located and shall be kept with said Boiler and shall be always accessible to the District Engineering Inspector or Authorized Inspector"), .no, "be protected from dirt, moisture, and contamination and shall be posted in a conspicuous place near", [], (.both (.fact "be protected from dirt, moisture, and contamination") (.fact "be posted in a conspicuous place near")), .review, 259006⟩,
  -- (b) The Certificate shall include the name of the Authorized Inspection Agency, the National Board number, the Massachusetts Tag number, the name of the manufacturer, the name of the owner or user, the location, size and number of the Boiler, the date of inspection and the maximum pressure at which it may be operated, with the signature of the inspector, and shall contain such extracts from the statutes as shall be deemed necessary by the Board.
  ⟨.inclusion, "The Certificate", .yes, .no, "the name of the Authorized Inspection Agency, the National Board number, the Massachusetts Tag number, the name of the manufacturer, the name of the owner or user, the location, size and number of the Boiler, the date of inspection and the maximum pressure at which it may be operated, with the signature of the inspector, and shall contain such extracts from the statutes as shall be deemed necessary by the Board", [], (.fact "the name of the Authorized Inspection Agency, the National Board number, the Massachusetts Tag number, the name of the manufacturer, the name of the owner or user, the location, size and number of the Boiler, the date of inspection and the maximum pressure at which it may be operated, with the signature of the inspector, and shall contain such extracts from the statutes as shall be deemed necessary by the Board"), .review, 259007⟩,
  -- (c) The Certificate shall remain posted while the Certificate is in force, unless a District Engineering Inspector or an Authorized Inspector deems the Boiler or its Appurtenances unsafe or dangerous.
  ⟨.duty, "The Certificate", .yes, (.fact "unless a District Engineering Inspector or an Authorized Inspector deems the Boiler or its Appurtenances unsafe or dangerous"), "remain posted while the Certificate is in force", [], (.fact "remain posted while the Certificate is in force"), .review, 259008⟩,
  -- If a Boiler is determined to be unsafe or dangerous, the District Engineering Inspector or Authorized Inservice Inspector shall remove the Certificate, and submit such certificate to the Chief, and the Boiler or Pressure Vessel shall not be operated until such time that a valid Certificate is re-issued.
  ⟨.duty, "the District Engineering Inspector or Authorized Inservice Inspector", (.fact "If a Boiler is determined to be unsafe or dangerous"), .no, "remove the Certificate, and submit such certificate to the Chief, and the Boiler or Pressure Vessel shall not be operated until such time that a valid Certificate is re-issued", [], (.fact "remove the Certificate, and submit such certificate to the Chief, and the Boiler or Pressure Vessel shall not be operated until such time that a valid Certificate is re-issued"), .review, 259009⟩,
  -- (4) Application. Whoever owns or uses or causes to be used a Low Pressure/Heating Boiler that comes within the scope of M.G.L. c. 146, § 6, shall make application for inspection prior to installation and operation to the Chief in a format approved by the Division.
  ⟨.duty, "Application. Whoever owns or uses or causes to be used a Low Pressure/Heating Boiler", (.fact "that comes within the scope of M.G.L. c. 146, § 6"), .no, "make application for inspection prior to installation and operation to the Chief in a format approved by the Division", [], (.fact "make application for inspection prior to installation and operation to the Chief in a format approved by the Division"), .review, 259010⟩,
  -- (5) Preparation of Inspection. The Owner/User of a Boiler which requires an Internal Inspection bya District Engineering Inspector or an Authorized Inservice Inspector shall prepare the Boiler for inspection by cooling (blanking off connections to adjacent Boilers, if necessary);
  ⟨.duty, "Preparation of Inspection. The Owner/User of a Boiler", (.both (.fact "if necessary)") (.fact "which requires an Internal Inspection bya District Engineering Inspector or an Authorized Inservice Inspector")), .no, "prepare the Boiler for inspection by cooling (blanking off connections to adjacent Boilers", [], (.fact "prepare the Boiler for inspection by cooling (blanking off connections to adjacent Boilers"), .review, 259011⟩,
  -- removing all soot and ashes from tubes, heads, shell, furnace, and combustion chamber;
  ⟨.statement, "", .yes, .no, "removing all soot and ashes from tubes, heads, shell, furnace, and combustion chamber;", [], (.fact "removing all soot and ashes from tubes, heads, shell, furnace, and combustion chamber;"), .nonoperative, 259012⟩,
  -- drawing off the water; removing the handhole and manhole plates;
  ⟨.statement, "", .yes, .no, "drawing off the water; removing the handhole and manhole plates;", [], (.fact "drawing off the water; removing the handhole and manhole plates;"), .nonoperative, 259013⟩,
  -- removing grate bars from internally fired Boilers;
  ⟨.statement, "", .yes, .no, "removing grate bars from internally fired Boilers;", [], (.fact "removing grate bars from internally fired Boilers;"), .nonoperative, 259014⟩
]
def art14482p1 : Array Rule := #[
  -- and removing the steam gauge for testing as well as following 2021 NBIC, Part 2 Inspection.
  ⟨.statement, "", .yes, .no, "and removing the steam gauge for testing as well as following 2021 NBIC, Part 2 Inspection.", [], (.fact "and removing the steam gauge for testing as well as following 2021 NBIC, Part 2 Inspection."), .nonoperative, 259015⟩,
  -- If a Boiler has not been properly cooled or otherwise prepared for inspection, the District Engineering Inspector or Authorized Insurance Inspector shall decline to inspect the Boiler until the Boiler has been properly prepared.
  ⟨.duty, "the District Engineering Inspector or Authorized Insurance Inspector", (.fact "If a Boiler has not been properly cooled or otherwise prepared for inspection"), .no, "decline to inspect the Boiler until the Boiler has been properly prepared", [], (.fact "decline to inspect the Boiler until the Boiler has been properly prepared"), .review, 259016⟩,
  -- (6) Inspection Reporting. Pursuant to M.G.L. c. 146, § 10, whoever owns, or uses or causes to be used, any Low-Pressure Heating Boiler, shall report in writing to the Chief the location of such Boiler, before the work of installation of such Boiler, and annuallythereafter;
  ⟨.duty, "Inspection Reporting. Pursuant to M.G.L. c. 146, § 10, whoever owns, or uses or causes to be used, any Low-Pressure Heating Boiler", .yes, .no, "report in writing to the Chief the location of such Boiler, before the work of installation of such Boiler, and annuallythereafter", [], (.fact "report in writing to the Chief the location of such Boiler, before the work of installation of such Boiler, and annuallythereafter"), .review, 259017⟩,
  -- provided, that the Owner/User of an insured Boiler shall report immediately in writing to the Chief whenever the Authorized Inspection Agency ceases for any cause to inspect the Boiler.
  ⟨.duty, "provided", (.both (.fact "whenever the Authorized Inspection Agency ceases for any cause to inspect the Boiler") (.fact "that the Owner/User of an insured Boiler")), .no, "report immediately in writing to the Chief", [], (.fact "report immediately in writing to the Chief"), .review, 259018⟩,
  -- (7) Reporting by Authorized Inspection Agency.
  ⟨.statement, "", .yes, .no, "(7) Reporting by Authorized Inspection Agency.", [], (.fact "(7) Reporting by Authorized Inspection Agency."), .nonoperative, 259019⟩,
  -- (a) Pursuant to M.G.L. c. 146, § 18, every Authorized Inspection Agency shall forward to the Chief, within 14 days after each inspection, reports of all Boilers inspected by the Authorized Inservice Inspectors.
  ⟨.duty, "Pursuant to M.G.L. c. 146, § 18, every Authorized Inspection Agency", .yes, .no, "forward to the Chief, within 14 days after each inspection, reports of all Boilers inspected by the Authorized Inservice Inspectors", [⟨"within 14 days",.le,14,1,"day"⟩], (.both (.fact "forward to the Chief") (.quantity "elapsed | within 14 days after each inspection, reports of all Boilers inspected by the Authorized Inservice Inspectors" ⟨"within 14 days",.le,14,1,"day"⟩)), .review, 259020⟩,
  -- Such reports shall be made on a form and submitted in a format approved by the Chief, and shall contain all orders made by the company regarding such Boilers.
  ⟨.duty, "Such reports", .yes, .no, "be made on a form and submitted in a format approved by the Chief, and shall contain all orders made by the company regarding such Boilers", [], (.both (.fact "be made on a form and submitted in a format approved by the Chief,") (.fact "contain all orders made by the company regarding such Boilers")), .review, 259021⟩,
  -- (b) All Authorized Inspection Agencies shall notify the Chief, within 14 days, on a form and submitted in a format approved by the Chief, of all Boiler new business or discontinuation of business.
  ⟨.duty, "All Authorized Inspection Agencies", .yes, .no, "notify the Chief, within 14 days, on a form and submitted in a format approved by the Chief, of all Boiler new business or discontinuation of business", [⟨"within 14 days",.le,14,1,"day"⟩], (.fact "notify the Chief, within 14 days, on a form and submitted in a format approved by the Chief, of all Boiler new business or discontinuation of business"), .review, 259022⟩,
  -- All Authorized Inspection Agencies shall report immediately to the Chief, in writing, the name of the Owner/User and the location of every Boiler required to be inspected in accordance with M.G.L. c. 146, § 70, upon which they have cancelled or refused insurance, giving the reasons therefor.
  ⟨.duty, "All Authorized Inspection Agencies", (.fact "upon which they have cancelled or refused insurance, giving the reasons therefor"), .no, "report immediately to the Chief, in writing, the name of the Owner/User and the location of every Boiler required to be inspected in accordance with M.G.L. c. 146, § 70", [], (.fact "report immediately to the Chief, in writing, the name of the Owner/User and the location of every Boiler required to be inspected in accordance with M.G.L. c. 146, § 70"), .review, 259023⟩,
  -- (c) The Authorized Inservice Inspector shall notify the Chief or his designee immediately in writing if the Authorized Inservice Inspector finds that an unsafe and dangerous condition exists resulting in the removal of the Certificate.
  ⟨.duty, "The Authorized Inservice Inspector", (.fact "if the Authorized Inservice Inspector finds that an unsafe and dangerous condition exists resulting in the removal of the Certificate"), .no, "notify the Chief or his designee immediately in writing", [], (.fact "notify the Chief or his designee immediately in writing"), .review, 259024⟩,
  -- (8) Massachusetts Heat Boilers, Inspection and Stamping.
  ⟨.statement, "", .yes, .no, "(8) Massachusetts Heat Boilers, Inspection and Stamping.", [], (.fact "(8) Massachusetts Heat Boilers, Inspection and Stamping."), .nonoperative, 259025⟩,
  -- Massachusetts Heat Boilers, Inspection and Stamping.
  ⟨.statement, "", .yes, .no, "Massachusetts Heat Boilers, Inspection and Stamping.", [], (.fact "Massachusetts Heat Boilers, Inspection and Stamping."), .nonoperative, 259026⟩,
  -- Mass. Heat Boilers shall be inspected during construction by an Authorized Inspector.
  ⟨.duty, "Mass. Heat Boilers", .yes, .no, "be inspected during construction by an Authorized Inspector", [], (.fact "be inspected during construction by an Authorized Inspector"), .review, 259027⟩,
  -- Each Boiler shall be stamped MASS.
  ⟨.duty, "Each Boiler", .yes, .no, "be stamped MASS", [], (.fact "be stamped MASS"), .review, 259028⟩,
  -- HEAT and shall display the following data:
  ⟨.duty, "HEAT and", .yes, .no, "display the following data", [], (.fact "display the following data"), .review, 259029⟩,
  -- (a) Manufacturer’s name; (b) Maximum allowable working pressure;
  ⟨.statement, "", .yes, .no, "(a) Manufacturer’s name; (b) Maximum allowable working pressure;", [], (.fact "(a) Manufacturer’s name; (b) Maximum allowable working pressure;"), .nonoperative, 259030⟩,
  -- (c) Safety valve relieving capacity (minimum) in pounds per hour;
  ⟨.statement, "", .yes, .no, "(c) Safety valve relieving capacity (minimum) in pounds per hour;", [], (.fact "(c) Safety valve relieving capacity (minimum) in pounds per hour;"), .nonoperative, 259031⟩,
  -- (d) MASS. HEAT number; and (e) Year built.
  ⟨.statement, "", .yes, .no, "(d) MASS. HEAT number; and (e) Year built.", [], (.fact "(d) MASS. HEAT number; and (e) Year built."), .nonoperative, 259032⟩,
  -- (9) Installation of Used Boilers in the Commonwealth.
  ⟨.statement, "", .yes, .no, "(9) Installation of Used Boilers in the Commonwealth.", [], (.fact "(9) Installation of Used Boilers in the Commonwealth."), .nonoperative, 259033⟩,
  -- Whoever owns and operates a Boiler not in the Commonwealth which was not shop inspected and stamped in accordance with the ASME Boiler and Pressure Vessel Code Section IV, Rules for Construction of Heating Boilers, but bears the stamping of another state or political subdivision which has adopted a standard of construction equivalent to that of Massachusetts, and wishes to operate said steam Boiler within the Commonwealth, may petition the Board for permission to do so.
  ⟨.permission, "Whoever owns and operates a Boiler not in the Commonwealth", (.fact "which was not shop inspected and stamped in accordance with the ASME Boiler and Pressure Vessel Code Section IV, Rules for Construction of Heating Boilers, but bears the stamping of another state or political subdivision which has adopted a standard of construction equivalent to that of Massachusetts, and wishes to operate said steam Boiler within the Commonwealth"), .no, "petition the Board for permission to do so", [], (.fact "petition the Board for permission to do so"), .review, 259034⟩,
  -- Such petition shall be accompanied by the following:
  ⟨.duty, "Such petition", .yes, .no, "be accompanied by the following", [], (.fact "be accompanied by the following"), .review, 259035⟩,
  -- (a) a copy of the original data report of the manufacturer of the Boiler, signed by an inspector with the appropriate commission who made the original shop inspection;
  ⟨.statement, "", .yes, .no, "(a) a copy of the original data report of the manufacturer of the Boiler, signed by an inspector with the appropriate commission who made the original shop inspection;", [], (.fact "(a) a copy of the original data report of the manufacturer of the Boiler, signed by an inspector with the appropriate commission who made the original shop inspection;"), .nonoperative, 259036⟩,
  -- and (b) the field inspection data sheet and report covering the inspection of the Boiler, signed by an inspector with the appropriate commission.
  ⟨.statement, "", .yes, .no, "and (b) the field inspection data sheet and report covering the inspection of the Boiler, signed by an inspector with the appropriate commission.", [], (.fact "and (b) the field inspection data sheet and report covering the inspection of the Boiler, signed by an inspector with the appropriate commission."), .nonoperative, 259037⟩,
  -- If upon review of this information, the Board finds that the Boiler is in compliance with the Massachusetts requirements with regard to material, construction, and workmanship, and further finds that the Boiler is in safe working condition and equipped with all necessary appendages, the Board shall issue a Certificate establishing the safe working pressure.
  ⟨.duty, "the Board finds", (.both (.fact "If upon review of this information") (.fact "that the Boiler is in compliance with the Massachusetts requirements with regard to material, construction, and workmanship, and further finds that the Boiler is in safe working condition and equipped with all necessary appendages, the Board")), .no, "issue a Certificate establishing the safe working pressure", [], (.fact "issue a Certificate establishing the safe working pressure"), .review, 259038⟩
]
def art14482p2 : Array Rule := #[
  -- (10) Atmospheric Boilers. Boilers that are vented directly to the atmosphere, where it is not possible for the Boiler to build up any pressure above atmospheric pressure, shall be exempt from 522 CMR 4.00 provided they do not have any valves, flaps, louvers or dampers in the vent line which could have the capacity to freeze in place, thereby causing the Boiler to build pressure.
  ⟨.duty, "Atmospheric Boilers. Boilers", (.both (.fact "where it is not possible for the Boiler to build up any pressure above atmospheric pressure") (.fact "that are vented directly to the atmosphere")), .no, "be exempt from 522 CMR 4.00 provided they do not have any valves, flaps, louvers or dampers in the vent line which could have the capacity to freeze in place, thereby causing the Boiler to build pressure", [], (.fact "be exempt from 522 CMR 4.00 provided they do not have any valves, flaps, louvers or dampers in the vent line which could have the capacity to freeze in place, thereby causing the Boiler to build pressure"), .review, 259039⟩,
  -- Any atmospheric boiler that has such valve, flap, louvers, dampers or any Appurtenance that can result in a blockage of the vent line shall be constructed in accordance with 2021 ASME Boiler and Pressure Vessel Code Section IV, Rules for Construction of Heating Boilers.
  ⟨.duty, "Any atmospheric boiler", (.fact "that has such valve, flap, louvers, dampers or any Appurtenance that can result in a blockage of the vent line"), .no, "be constructed in accordance with 2021 ASME Boiler and Pressure Vessel Code Section IV, Rules for Construction of Heating Boilers", [], (.fact "be constructed in accordance with 2021 ASME Boiler and Pressure Vessel Code Section IV, Rules for Construction of Heating Boilers"), .review, 259040⟩,
  -- (11) Shutdown Switches and Circuit Breakers.
  ⟨.statement, "", .yes, .no, "(11) Shutdown Switches and Circuit Breakers.", [], (.fact "(11) Shutdown Switches and Circuit Breakers."), .nonoperative, 259041⟩,
  -- A manually operated remote heating plant automatic shutdown device including, but not limited to, a shutdown switch or circuit breaker, shall be located adjacent to the boiler room door, marked for easy identification.
  ⟨.duty, "A manually operated remote heating plant automatic shutdown device including, but not limited to, a shutdown switch or circuit breaker", .yes, .no, "be located adjacent to the boiler room door, marked for easy identification", [], (.fact "be located adjacent to the boiler room door, marked for easy identification"), .review, 259042⟩,
  -- Consideration should also be given to the type and location of the switch to safeguard against tampering.
  ⟨.procedure, "Consideration", .yes, .no, "also be given to the type and location of the switch to safeguard against tampering", [], (.fact "also be given to the type and location of the switch to safeguard against tampering"), .review, 259043⟩,
  -- In the event that the boiler room door is located on the building exterior, the shutdown device shall be located adjacent to the interior of the door.
  ⟨.duty, "the shutdown device", (.fact "In the event that the boiler room door is located on the building exterior"), .no, "be located adjacent to the interior of the door", [], (.fact "be located adjacent to the interior of the door"), .review, 259044⟩,
  -- Where entrance may be gained to the boiler room through two or more separate doors, each door shall be outfitted with a shutdown device adjacent to the door.
  ⟨.permission, "", (.fact "Where entrance"), .no, "be gained to the boiler room through two or more separate doors, each door shall be outfitted with a shutdown device adjacent to the door", [], (.fact "be gained to the boiler room through two or more separate doors, each door shall be outfitted with a shutdown device adjacent to the door"), .review, 259045⟩,
  -- Alternate locations of remote emergency switch(es) may be approved by the Board through the variance process in 522 CMR 1.05: Variance Procedure.
  ⟨.permission, "Alternate locations of remote emergency switch(es)", .yes, .no, "be approved by the Board through the variance process in 522 CMR 1.05: Variance Procedure", [], (.fact "be approved by the Board through the variance process in 522 CMR 1.05: Variance Procedure"), .review, 259046⟩,
  -- REGULATORY AUTHORITY 522 CMR 4.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 522 CMR 4.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80.", [], (.fact "REGULATORY AUTHORITY 522 CMR 4.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80."), .nonoperative, 259047⟩,
  -- (PAGES 17 AND 18 ARE RESERVED FOR FUTURE USE.)
  ⟨.statement, "", .yes, .no, "(PAGES 17 AND 18 ARE RESERVED FOR FUTURE USE.)", [], (.fact "(PAGES 17 AND 18 ARE RESERVED FOR FUTURE USE.)"), .nonoperative, 259048⟩
]
def art14482 : Article := ⟨14482,"522 CMR 4.05",(art14482p0 ++ (art14482p1 ++ art14482p2))⟩

-- 522 CMR 7.01 https://www.mass.gov/regulations/522-CMR-700-air-tanks
def art14483p0 : Array Rule := #[
  -- In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts by reference the ASME Boiler and Pressure Vessel Code Rules for Construction of Pressure 2021 Section VIII, Vessels.
  ⟨.statement, "", .yes, .no, "In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts by reference the ASME Boiler and Pressure Vessel Code Rules for Construction of Pressure 2021 Section VIII, Vessels.", [], (.fact "In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts by reference the ASME Boiler and Pressure Vessel Code Rules for Construction of Pressure 2021 Section VIII, Vessels."), .nonoperative, 259049⟩,
  -- (1) 522 CMR 7.00 shall apply to all Air Tanks enumerated in M.G.L. c. 146, § 34, including: Air Tanks that meet the following criteria:
  ⟨.construction, "522 CMR 7.00", .yes, .no, "apply to all Air Tanks enumerated in M.G.L. c. 146, § 34, including: Air Tanks that meet the following criteria", [], (.fact "apply to all Air Tanks enumerated in M.G.L. c. 146, § 34, including: Air Tanks that meet the following criteria"), .review, 259050⟩,
  -- (a) design MAWP greater than 50 PSI;
  ⟨.statement, "", .yes, .no, "(a) design MAWP greater than 50 PSI;", [], (.fact "(a) design MAWP greater than 50 PSI;"), .nonoperative, 259051⟩,
  -- (b) greater than six inches internal diameter;
  ⟨.statement, "", .yes, .no, "(b) greater than six inches internal diameter;", [⟨"greater than six inches",.gt,6,1,"inch"⟩], (.fact "(b) greater than six inches internal diameter;"), .nonoperative, 259052⟩,
  -- and (c) internal volume greater than one cubic foot.
  ⟨.statement, "", .yes, .no, "and (c) internal volume greater than one cubic foot.", [], (.fact "and (c) internal volume greater than one cubic foot."), .nonoperative, 259053⟩,
  -- Note: The exemption of Air Tanks containing less than one cubic foot of air applies to each single vessel and not to an assembly of vessels.
  ⟨.scope, "Note: The exemption of Air Tanks containing less than one cubic foot of air", .yes, .no, "each single vessel and not to an assembly of vessels", [], (.fact "each single vessel and not to an assembly of vessels"), .review, 259054⟩,
  -- (2) 522 CMR 7.00 shall not apply to the exceptions enumerated in M.G.L. c. 146, § 34, including the following:
  ⟨.exceptionRule, "522 CMR 7.00", .yes, .no, "to the exceptions enumerated in M.G.L. c. 146, § 34, including the following", [], (.fact "to the exceptions enumerated in M.G.L. c. 146, § 34, including the following"), .review, 259055⟩,
  -- (a) Air Tanks subject to Federal control.
  ⟨.statement, "", .yes, .no, "(a) Air Tanks subject to Federal control.", [], (.fact "(a) Air Tanks subject to Federal control."), .nonoperative, 259056⟩,
  -- (b) Air Tanks attached to locomotives, street cars, railway cars, trackless trolley vehicles, or to motor vehicles for use in operating such vehicles or their brakes or body lifting apparatus.
  ⟨.statement, "", .yes, .no, "(b) Air Tanks attached to locomotives, street cars, railway cars, trackless trolley vehicles, or to motor vehicles for use in operating such vehicles or their brakes or body lifting apparatus.", [], (.fact "(b) Air Tanks attached to locomotives, street cars, railway cars, trackless trolley vehicles, or to motor vehicles for use in operating such vehicles or their brakes or body lifting apparatus."), .nonoperative, 259057⟩,
  -- (c) Air Tanks in which air is used solely for cushioning systems containing water or other liquids.
  ⟨.statement, "", .yes, .no, "(c) Air Tanks in which air is used solely for cushioning systems containing water or other liquids.", [], (.fact "(c) Air Tanks in which air is used solely for cushioning systems containing water or other liquids."), .nonoperative, 259058⟩,
  -- (d) Air Tanks containing air and liquids in which the pressure is maintained by pumps, for example, hydraulic elevator tanks.
  ⟨.statement, "", .yes, .no, "(d) Air Tanks containing air and liquids in which the pressure is maintained by pumps, for example, hydraulic elevator tanks.", [], (.fact "(d) Air Tanks containing air and liquids in which the pressure is maintained by pumps, for example, hydraulic elevator tanks."), .nonoperative, 259059⟩,
  -- (e) An Air Tank or other receptacle used by divers if such Air Tank or other receptacle is inspected by the refilling agency.
  ⟨.statement, "", .yes, .no, "(e) An Air Tank or other receptacle used by divers if such Air Tank or other receptacle is inspected by the refilling agency.", [], (.fact "(e) An Air Tank or other receptacle used by divers if such Air Tank or other receptacle is inspected by the refilling agency."), .nonoperative, 259060⟩,
  -- (f) Portable tanks and bottles containing compressed air as used for breathing purposes while combating fires or used in rescue operations in contaminated areas;
  ⟨.statement, "", .yes, .no, "(f) Portable tanks and bottles containing compressed air as used for breathing purposes while combating fires or used in rescue operations in contaminated areas;", [], (.fact "(f) Portable tanks and bottles containing compressed air as used for breathing purposes while combating fires or used in rescue operations in contaminated areas;"), .nonoperative, 259061⟩,
  -- and storage tanks and mechanical filling systems used to fill such portable tanks and bottles.
  ⟨.statement, "", .yes, .no, "and storage tanks and mechanical filling systems used to fill such portable tanks and bottles.", [], (.fact "and storage tanks and mechanical filling systems used to fill such portable tanks and bottles."), .nonoperative, 259062⟩,
  -- (g) Air Tanks used in and as part of electrical substations owned and operated by an electric company, as defined M.G.L. c. 164, § 1.
  ⟨.statement, "", .yes, .no, "(g) Air Tanks used in and as part of electrical substations owned and operated by an electric company, as defined M.G.L. c. 164, § 1.", [], (.fact "(g) Air Tanks used in and as part of electrical substations owned and operated by an electric company, as defined M.G.L. c. 164, § 1."), .nonoperative, 259063⟩
]
def art14483 : Article := ⟨14483,"522 CMR 7.01",art14483p0⟩

-- 522 CMR 7.02 https://www.mass.gov/regulations/522-CMR-700-air-tanks
def art14484p0 : Array Rule := #[
  -- All Air Tanks under the scope of 522 CMR 7.00 shall be initially constructed in accordance ASME Boiler and Pressure Vessel Code Rules for Construction of with the 2021 Section VIII, Pressure Vessels.
  ⟨.duty, "All Air Tanks under the scope of 522 CMR 7.00", .yes, .no, "be initially constructed in accordance ASME Boiler and Pressure Vessel Code Rules for Construction of with the 2021 Section VIII, Pressure Vessels", [], (.fact "be initially constructed in accordance ASME Boiler and Pressure Vessel Code Rules for Construction of with the 2021 Section VIII, Pressure Vessels"), .review, 259064⟩
]
def art14484 : Article := ⟨14484,"522 CMR 7.02",art14484p0⟩

-- 522 CMR 7.03 https://www.mass.gov/regulations/522-CMR-700-air-tanks
def art14485p0 : Array Rule := #[
  -- (1) All Air Tanks shall be available for complete External Inspection, and shall be so installed that there will be not less than 12 inches between the Air Tank and any floor, wall, ceiling or other obstruction, except where an Air Tank is attached to a portable compressor by means of straps and is removable for complete inspection.
  ⟨.duty, "All Air Tanks", .yes, (.fact "except where an Air Tank is attached to a portable compressor by means of straps and is removable for complete inspection"), "be available for complete External Inspection, and shall be so installed that there will be not less than 12 inches between the Air Tank and any floor, wall, ceiling or other obstruction", [⟨"not less than 12 inches",.ge,12,1,"inch"⟩], (.both (.fact "be available for complete External Inspection,") (.fact "be so installed that there will be not less than 12 inches between the Air Tank and any floor, wall, ceiling or other obstruction")), .review, 259065⟩,
  -- The 12-inch clearance may be waived by the District Engineering Inspector who shall document in their report that there was not a clearance of 12 inches, but that a complete External and Internal Inspection was made.
  ⟨.permission, "The 12-inch clearance", .yes, .no, "be waived by the District Engineering Inspector who shall document in their report that there was not a clearance of 12 inches, but that a complete External and Internal Inspection was made", [], (.fact "be waived by the District Engineering Inspector who shall document in their report that there was not a clearance of 12 inches, but that a complete External and Internal Inspection was made"), .review, 259066⟩,
  -- The name plate, safety valve, drain, pressure gauge, tank bottom, and inspection openings shall be readily visible and accessible if the clearance requirement is to be waived.
  ⟨.duty, "The name plate, safety valve, drain, pressure gauge, tank bottom, and inspection openings", (.fact "if the clearance requirement is to be waived"), .no, "be readily visible and accessible", [], (.fact "be readily visible and accessible"), .review, 259067⟩,
  -- (Mass. Register #1539, 1/17/2025)
  ⟨.statement, "", .yes, .no, "(Mass. Register #1539, 1/17/2025)", [], (.fact "(Mass. Register #1539, 1/17/2025)"), .nonoperative, 259068⟩,
  -- (2) In case of vertical Air Tanks, the bottom head if dished shall have the pressure on the concave side to ensure complete drainage.
  ⟨.duty, "In case of vertical Air Tanks, the bottom head", (.fact "if dished"), .no, "have the pressure on the concave side to ensure complete drainage", [], (.fact "have the pressure on the concave side to ensure complete drainage"), .draft, 259069⟩,
  -- (3) Vertical Air Tanks with a base ring shall have unobstructed access to the Air Tank bottom for inspection.
  ⟨.duty, "Vertical Air Tanks with a base ring", .yes, .no, "have unobstructed access to the Air Tank bottom for inspection", [], (.fact "have unobstructed access to the Air Tank bottom for inspection"), .draft, 259070⟩,
  -- (4) Air Tanks in a fixed installation shall be secured to prevent movement.
  ⟨.duty, "Air Tanks in a fixed installation", .yes, .no, "be secured to prevent movement", [], (.fact "be secured to prevent movement"), .review, 259071⟩,
  -- (5) Steel or another metallic piping and fittings shall be used from the Air Tank outlet to the first block valve and on all vessel penetrations and nozzles.
  ⟨.duty, "Steel or another metallic piping and fittings", .yes, .no, "be used from the Air Tank outlet to the first block valve and on all vessel penetrations and nozzles", [], (.fact "be used from the Air Tank outlet to the first block valve and on all vessel penetrations and nozzles"), .review, 259072⟩,
  -- (6) Air Tanks that can be isolated with block valves shall have a pressure relief valve attached to the Pressure Vessel.
  ⟨.duty, "Air Tanks", (.fact "that can be isolated with block valves"), .no, "have a pressure relief valve attached to the Pressure Vessel", [], (.fact "have a pressure relief valve attached to the Pressure Vessel"), .review, 259073⟩,
  -- (7) Air Tanks that can be isolated with block valves shall have a pressure gage attached to the Pressure Vessel per 522 CMR 7.00.
  ⟨.duty, "Air Tanks", (.fact "that can be isolated with block valves"), .no, "have a pressure gage attached to the Pressure Vessel per 522 CMR 7.00", [], (.fact "have a pressure gage attached to the Pressure Vessel per 522 CMR 7.00"), .review, 259074⟩,
  -- (8) The connection to the pressure relief valve shall be as short as possible and not reduced.
  ⟨.duty, "The connection to the pressure relief valve", .yes, .no, "be as short as possible and not reduced", [], (.fact "be as short as possible and not reduced"), .review, 259075⟩,
  -- (9) The pressure relief valve shall discharge to a safe location.
  ⟨.duty, "The pressure relief valve", .yes, .no, "discharge to a safe location", [], (.fact "discharge to a safe location"), .draft, 259076⟩,
  -- (10) The pressure relief valve shall be sized to relieve the capacity of all compressors which may operate at one time.
  ⟨.duty, "The pressure relief valve", .yes, .no, "be sized to relieve the capacity of all compressors which may operate at one time", [], (.fact "be sized to relieve the capacity of all compressors which may operate at one time"), .review, 259077⟩,
  -- (11) In systems with multiple Air Tanks, all Air Tanks shall have a safety relief valve which lifts at the pressure of that Air Tank with the lowest MAWP or other means shall be provided to prevent pressurizing any Air Tank to a pressure greater than that Air Tank’s MAWP.
  ⟨.duty, "In systems with multiple Air Tanks, all Air Tanks", .yes, .no, "have a safety relief valve which lifts at the pressure of that Air Tank with the lowest MAWP or other means shall be provided to prevent pressurizing any Air Tank to a pressure greater than that Air Tank’s MAWP", [], (.fact "have a safety relief valve which lifts at the pressure of that Air Tank with the lowest MAWP or other means shall be provided to prevent pressurizing any Air Tank to a pressure greater than that Air Tank’s MAWP"), .review, 259078⟩,
  -- (12) Air Tanks shall be protected from external corrosion.
  ⟨.duty, "Air Tanks", .yes, .no, "be protected from external corrosion", [], (.fact "be protected from external corrosion"), .review, 259079⟩,
  -- (13) Automatic drains may be used in addition to the drain required by 522 CMR 7.00, provided that there is a manual by-pass valve around the automatic drain so that verification of the automatic drain’s operation can be made.
  ⟨.permission, "Automatic drains", (.fact "provided that there is a manual by-pass valve around the automatic drain so that verification of the automatic drain’s operation can be made"), .no, "be used in addition to the drain required by 522 CMR 7.00", [], (.fact "be used in addition to the drain required by 522 CMR 7.00"), .review, 259080⟩,
  -- (14) All Air Tanks shall be protected by such safety valves and indicating and controlling devices as will ensure their safe operation.
  ⟨.duty, "All Air Tanks", .yes, .no, "be protected by such safety valves and indicating and controlling devices as will ensure their safe operation", [], (.fact "be protected by such safety valves and indicating and controlling devices as will ensure their safe operation"), .review, 259081⟩,
  -- These devices shall be so constructed, located, and installed that they cannot readily be rendered inoperative.
  ⟨.duty, "These devices", .yes, .no, "be so constructed, located, and installed that they cannot readily be rendered inoperative", [], (.fact "be so constructed, located, and installed that they cannot readily be rendered inoperative"), .review, 259082⟩
]
def art14485 : Article := ⟨14485,"522 CMR 7.03",art14485p0⟩

-- 522 CMR 7.04 https://www.mass.gov/regulations/522-CMR-700-air-tanks
def art14486p0 : Array Rule := #[
  -- (1) Application. Whoever owns or uses or causes to be used an Air Tank that comes within the scope of M.G.L. c. 146, § 34, shall make application for inspection prior to installation and operation to the Division in a format approved by the Chief.
  ⟨.duty, "Application. Whoever owns or uses or causes to be used an Air Tank", (.fact "that comes within the scope of M.G.L. c. 146, § 34"), .no, "make application for inspection prior to installation and operation to the Division in a format approved by the Chief", [], (.fact "make application for inspection prior to installation and operation to the Division in a format approved by the Chief"), .review, 259083⟩,
  -- (2) Field Inspection. (a) All First Inspections shall be performed by a District Engineering Inspector before the Air Tank is put into service.
  ⟨.duty, "Field Inspection. (a) All First Inspections", .yes, .no, "be performed by a District Engineering Inspector before the Air Tank is put into service", [], (.fact "be performed by a District Engineering Inspector before the Air Tank is put into service"), .review, 259084⟩,
  -- All Air Tanks, except those listed on 522 CMR 7.01(2), shall be inspected internally biennially thereafter either by a District Engineering Inspector or an Authorized Inspector.
  ⟨.duty, "All Air Tanks", .yes, (.fact "except those listed on 522 CMR 7.01(2)"), "be inspected internally biennially thereafter either by a District Engineering Inspector or an Authorized Inspector", [], (.fact "be inspected internally biennially thereafter either by a District Engineering Inspector or an Authorized Inspector"), .review, 259085⟩,
  -- If the installation is found to comply with 522 CMR 7.00, the Department shall issue a Certificate stating the pressure at which the Air Tank will be permitted to operate.
  ⟨.duty, "the Department", (.fact "If the installation is found to comply with 522 CMR 7.00"), .no, "issue a Certificate stating the pressure at which the Air Tank will be permitted to operate", [], (.fact "issue a Certificate stating the pressure at which the Air Tank will be permitted to operate"), .draft, 259086⟩,
  -- (b) Every Air Tank which has been inspected by a District Engineering Inspector shall be given a noncorrosive metal tag not less than one inch in height attached to the Air Tank with a noncorrosive metal wire secured with a lead seal.
  ⟨.duty, "Every Air Tank", (.fact "which has been inspected by a District Engineering Inspector"), .no, "be given a noncorrosive metal tag not less than one inch in height attached to the Air Tank with a noncorrosive metal wire secured with a lead seal", [], (.fact "be given a noncorrosive metal tag not less than one inch in height attached to the Air Tank with a noncorrosive metal wire secured with a lead seal"), .review, 259087⟩,
  -- Only a District Engineering Inspector may remove the Mass Tag.
  ⟨.permission, "Only a District Engineering Inspector", .yes, .no, "remove the Mass Tag", [], (.fact "remove the Mass Tag"), .review, 259088⟩,
  -- (3) An Air Tank which has been relocated shall require a first inspection by a District Engineering Inspector.
  ⟨.duty, "An Air Tank", (.fact "which has been relocated"), .no, "require a first inspection by a District Engineering Inspector", [], (.fact "require a first inspection by a District Engineering Inspector"), .review, 259089⟩,
  -- (4) Ultrasonic Inspections. Pursuant to M.G.L. c. 146, § 39, an ultrasonic thickness determination may be permitted in lieu of, or in conjunction with, an Internal Inspection for Air Tanks or other receptacles of 36 inches diameter or less.
  ⟨.permission, "Ultrasonic Inspections. Pursuant to M.G.L. c. 146, § 39, an ultrasonic thickness determination", .yes, .no, "be permitted in lieu of, or in conjunction with, an Internal Inspection for Air Tanks or other receptacles of 36 inches diameter or less", [], (.fact "be permitted in lieu of, or in conjunction with, an Internal Inspection for Air Tanks or other receptacles of 36 inches diameter or less"), .review, 259090⟩,
  -- Thickness measurements shall be made in at least eight areas: two on each head and two on both the top and bottom portions of the shell.
  ⟨.duty, "Thickness measurements", .yes, .no, "be made in at least eight areas: two on each head and two on both the top and bottom portions of the shell", [], (.fact "be made in at least eight areas: two on each head and two on both the top and bottom portions of the shell"), .review, 259091⟩,
  -- Thickness determinations indicating significant reduction in material thickness over a general area shall be shown on the inspection report, as well as calculations for the reduction in allowable working pressure.
  ⟨.duty, "Thickness determinations indicating significant reduction in material thickness over a general area", .yes, .no, "be shown on the inspection report, as well as calculations for the reduction in allowable working pressure", [], (.fact "be shown on the inspection report, as well as calculations for the reduction in allowable working pressure"), .review, 259092⟩,
  -- The Authorized Inservice Inspector’s employer or the Chief, as applicable, shall be responsible for the inspector’s or the ultrasonic examiner’s competency in the use of the ultrasonic thickness gauge, and the examiner’s signed report shall be attached to the District Engineering Inspector’s or the Authorized Inservice Inspector’s inspection report.
  ⟨.duty, "The Authorized Inservice Inspector’s employer or the Chief, as applicable", .yes, .no, "be responsible for the inspector’s or the ultrasonic examiner’s competency in the use of the ultrasonic thickness gauge, and the examiner’s signed report shall be attached to the District Engineering Inspector’s or the Authorized Inservice Inspector’s inspection report", [], (.fact "be responsible for the inspector’s or the ultrasonic examiner’s competency in the use of the ultrasonic thickness gauge, and the examiner’s signed report shall be attached to the District Engineering Inspector’s or the Authorized Inservice Inspector’s inspection report"), .review, 259093⟩,
  -- A hydrostatic test shall be applied if required bythe District Engineering Inspector or Authorized Inservice Inspector.
  ⟨.duty, "A hydrostatic test", (.fact "if required bythe District Engineering Inspector or Authorized Inservice Inspector"), .no, "be applied", [], (.fact "be applied"), .review, 259094⟩,
  -- The pressure applied during the test shall be equal to 1½ times the pressure allowed on the Air Tank or other receptacle.
  ⟨.duty, "The pressure applied during the test", .yes, .no, "be equal to 1½ times the pressure allowed on the Air Tank or other receptacle", [], (.fact "be equal to 1½ times the pressure allowed on the Air Tank or other receptacle"), .review, 259095⟩,
  -- A hammer test may also be applied if there is no pressure on the Air Tank or receptacle.
  ⟨.permission, "A hammer test", (.fact "if there is no pressure on the Air Tank or receptacle"), .no, "also be applied", [], (.fact "also be applied"), .review, 259096⟩,
  -- A significant reduction in material is a reduction in material to less than the minimum allowable thickness.
  ⟨.statement, "", .yes, .no, "A significant reduction in material is a reduction in material to less than the minimum allowable thickness.", [], (.fact "A significant reduction in material is a reduction in material to less than the minimum allowable thickness."), .nonoperative, 259097⟩,
  -- If the thickness is reduced below the minimum allowable thickness, the Air Tank shall be repaired to bring the Air Tank to at least the minimum thickness, or a fitness for service evaluation shall be performed to determine the maximum allowable pressure in accordance with the NBIC.
  ⟨.duty, "the Air Tank", (.fact "If the thickness is reduced below the minimum allowable thickness"), .no, "be repaired to bring the Air Tank to at least the minimum thickness, or a fitness for service evaluation shall be performed to determine the maximum allowable pressure in accordance with the NBIC", [], (.fact "be repaired to bring the Air Tank to at least the minimum thickness, or a fitness for service evaluation shall be performed to determine the maximum allowable pressure in accordance with the NBIC"), .review, 259098⟩,
  -- The examiner’s signed report and the Authorized Inservice Inspector’s inspection report shall be submitted to the Division in a format approved by the Chief.
  ⟨.duty, "The examiner’s signed report and the Authorized Inservice Inspector’s inspection report", .yes, .no, "be submitted to the Division in a format approved by the Chief", [], (.fact "be submitted to the Division in a format approved by the Chief"), .review, 259099⟩,
  -- (5) Certificate to Be Posted. (a) The Department shall issue to the Owner/User of an Air Tank compliant with 522 CMR a Certificate, on the condition that the appropriate fees have been paid.
  ⟨.duty, "Certificate to Be Posted. (a) The Department", .yes, .no, "issue to the Owner/User of an Air Tank compliant with 522 CMR a Certificate, on the condition that the appropriate fees have been paid", [], (.fact "issue to the Owner/User of an Air Tank compliant with 522 CMR a Certificate, on the condition that the appropriate fees have been paid"), .review, 259100⟩,
  -- The Certificate shall be protected from dirt, moisture, and contamination and shall be posted in a conspicuous place near where the Air Tank specified therein is located and shall be kept with said Air Tank and shall be always accessible to the District Engineering Inspector or Authorized Inservice Inspector.
  ⟨.duty, "The Certificate", (.fact "where the Air Tank specified therein is located and shall be kept with said Air Tank and shall be always accessible to the District Engineering Inspector or Authorized Inservice Inspector"), .no, "be protected from dirt, moisture, and contamination and shall be posted in a conspicuous place near", [], (.both (.fact "be protected from dirt, moisture, and contamination") (.fact "be posted in a conspicuous place near")), .review, 259101⟩,
  -- (b) The Certificate shall include the name of the Authorized Inspection Agency, the National Board number, the Mass Tag number, the name of the manufacturer, the name of the owner or user, the location, size and number of the Air Tank, the date of inspection and the maximum pressure at which it may be operated, with the signature of the inspector, and shall contain such extracts from the statutes as shall be deemed necessary by the board.
  ⟨.inclusion, "The Certificate", .yes, .no, "the name of the Authorized Inspection Agency, the National Board number, the Mass Tag number, the name of the manufacturer, the name of the owner or user, the location, size and number of the Air Tank, the date of inspection and the maximum pressure at which it may be operated, with the signature of the inspector, and shall contain such extracts from the statutes as shall be deemed necessary by the board", [], (.fact "the name of the Authorized Inspection Agency, the National Board number, the Mass Tag number, the name of the manufacturer, the name of the owner or user, the location, size and number of the Air Tank, the date of inspection and the maximum pressure at which it may be operated, with the signature of the inspector, and shall contain such extracts from the statutes as shall be deemed necessary by the board"), .review, 259102⟩,
  -- (c) The Certificate shall remain posted while the Certificate is in force, unless a District Engineering Inspector, or an Authorized Inservice Inspector deems the Air Tank or its Appurtenances unsafe or dangerous.
  ⟨.duty, "The Certificate", .yes, (.fact "unless a District Engineering Inspector, or an Authorized Inservice Inspector deems the Air Tank or its Appurtenances unsafe or dangerous"), "remain posted while the Certificate is in force", [], (.fact "remain posted while the Certificate is in force"), .review, 259103⟩,
  -- If an Air Tank is determined to be unsafe or dangerous, the District Engineering Inspector, or Authorized Inservice Inspector shall remove the Certificate, and submit such certificate to the Chief, and the Air Tank shall not be operated until such time that a valid Certificate is re-issued.
  ⟨.duty, "the District Engineering Inspector, or Authorized Inservice Inspector", (.fact "If an Air Tank is determined to be unsafe or dangerous"), .no, "remove the Certificate, and submit such certificate to the Chief, and the Air Tank shall not be operated until such time that a valid Certificate is re-issued", [], (.fact "remove the Certificate, and submit such certificate to the Chief, and the Air Tank shall not be operated until such time that a valid Certificate is re-issued"), .review, 259104⟩,
  -- (6) Inspection Reporting. Pursuant to M.G.L. c. 146, §§ 37 and 38, whoever owns, or uses or causes to be used, any Air Tank, shall report in writing to the Chief the location of such Air Tank before the work of installation of such Air Tank, and annually thereafter;
  ⟨.duty, "Inspection Reporting. Pursuant to M.G.L. c. 146, §§ 37 and 38, whoever owns, or uses or causes to be used, any Air Tank", .yes, .no, "report in writing to the Chief the location of such Air Tank before the work of installation of such Air Tank, and annually thereafter", [], (.fact "report in writing to the Chief the location of such Air Tank before the work of installation of such Air Tank, and annually thereafter"), .review, 259105⟩,
  -- provided, that the Owner/User of an insured Air Tank shall report immediately in writing to the Chief whenever the Authorized Inspection Agency ceases for any cause to inspect the Air Tank.
  ⟨.duty, "provided", (.both (.fact "whenever the Authorized Inspection Agency ceases for any cause to inspect the Air Tank") (.fact "that the Owner/User of an insured Air Tank")), .no, "report immediately in writing to the Chief", [], (.fact "report immediately in writing to the Chief"), .review, 259106⟩
]
def art14486p1 : Array Rule := #[
  -- (7) Reporting by Authorized Inspection Agency.
  ⟨.statement, "", .yes, .no, "(7) Reporting by Authorized Inspection Agency.", [], (.fact "(7) Reporting by Authorized Inspection Agency."), .nonoperative, 259107⟩,
  -- (a) Pursuant to M.G.L. c. 146, § 38, every Authorized Inspection Agency shall forward to the Chief, within 14 days after each inspection, reports of all Air Tanks inspected by Authorized Inservice Inspectors.
  ⟨.duty, "Pursuant to M.G.L. c. 146, § 38, every Authorized Inspection Agency", .yes, .no, "forward to the Chief, within 14 days after each inspection, reports of all Air Tanks inspected by Authorized Inservice Inspectors", [⟨"within 14 days",.le,14,1,"day"⟩], (.both (.fact "forward to the Chief") (.quantity "elapsed | within 14 days after each inspection, reports of all Air Tanks inspected by Authorized Inservice Inspectors" ⟨"within 14 days",.le,14,1,"day"⟩)), .review, 259108⟩,
  -- Such reports shall be made on a form, and submitted in a format approved by the Chief, and shall contain all orders made by the company regarding such Air Tanks.
  ⟨.duty, "Such reports", .yes, .no, "be made on a form, and submitted in a format approved by the Chief, and shall contain all orders made by the company regarding such Air Tanks", [], (.both (.fact "be made on a form, and submitted in a format approved by the Chief,") (.fact "contain all orders made by the company regarding such Air Tanks")), .review, 259109⟩,
  -- (b) All Authorized Inspection Agencies shall notify the Chief, within 14 days, on a form and submitted in a format approved by the Chief, of all new business or discontinuation of business regarding coverage of registered Air Tanks.
  ⟨.duty, "All Authorized Inspection Agencies", .yes, .no, "notify the Chief, within 14 days, on a form and submitted in a format approved by the Chief, of all new business or discontinuation of business regarding coverage of registered Air Tanks", [⟨"within 14 days",.le,14,1,"day"⟩], (.fact "notify the Chief, within 14 days, on a form and submitted in a format approved by the Chief, of all new business or discontinuation of business regarding coverage of registered Air Tanks"), .review, 259110⟩,
  -- All Authorized Inspection Agencies shall report immediately to the Chief in writing the name of the Owner/User and the location of every Air Tank required to be inspected by M.G.L. c. 146, § 34, upon which they have cancelled or refused insurance, giving the reasons therefor.
  ⟨.duty, "All Authorized Inspection Agencies", (.fact "upon which they have cancelled or refused insurance, giving the reasons therefor"), .no, "report immediately to the Chief in writing the name of the Owner/User and the location of every Air Tank required to be inspected by M.G.L. c. 146, § 34", [], (.fact "report immediately to the Chief in writing the name of the Owner/User and the location of every Air Tank required to be inspected by M.G.L. c. 146, § 34"), .review, 259111⟩,
  -- (c) The Authorized Inservice Inspector shall notify the Chief or his or her designee immediately in writing if the Authorized Inservice Inspector finds that an unsafe and dangerous condition exists resulting in the removal of the Certificate.
  ⟨.duty, "The Authorized Inservice Inspector", (.fact "if the Authorized Inservice Inspector finds that an unsafe and dangerous condition exists resulting in the removal of the Certificate"), .no, "notify the Chief or his or her designee immediately in writing", [], (.fact "notify the Chief or his or her designee immediately in writing"), .review, 259112⟩,
  -- (8) Riveted Air Tanks. In determining the maximum allowable working pressure on the shell of lap-riveted Air Tanks over ten years old, the lowest factor of safety to be used shall be as follows:
  ⟨.duty, "Riveted Air Tanks. In determining the maximum allowable working pressure on the shell of lap-riveted Air Tanks over ten years old, the lowest factor of safety to be used", .yes, .no, "be as follows", [], (.fact "be as follows"), .review, 259113⟩,
  -- (a) 5.5 for Air Tanks over ten and not over 15 years old;
  ⟨.statement, "", .yes, .no, "(a) 5.5 for Air Tanks over ten and not over 15 years old;", [], (.fact "(a) 5.5 for Air Tanks over ten and not over 15 years old;"), .nonoperative, 259114⟩,
  -- (b) 5.75 for Air Tanks over 15 and not over 20 years old;
  ⟨.statement, "", .yes, .no, "(b) 5.75 for Air Tanks over 15 and not over 20 years old;", [], (.fact "(b) 5.75 for Air Tanks over 15 and not over 20 years old;"), .nonoperative, 259115⟩,
  -- and (c) 6.0 for Air Tanks over 20 years old.
  ⟨.statement, "", .yes, .no, "and (c) 6.0 for Air Tanks over 20 years old.", [], (.fact "and (c) 6.0 for Air Tanks over 20 years old."), .nonoperative, 259116⟩,
  -- No piping, drains, safety valves, pressure gauges or other Appurtenances shall be connected to threaded openings required for inspection and cleanout purposes.
  ⟨.ban, "piping, drains, safety valves, pressure gauges or other Appurtenances", .yes, .no, "be connected to threaded openings required for inspection and cleanout purposes", [], (.fact "be connected to threaded openings required for inspection and cleanout purposes"), .review, 259117⟩,
  -- Flanged and/or threaded connections from which piping, instruments or similar attachments can be removed may be used ASME Boiler and in place of the required inspection openings in accordance with the 2021 Pressure Vessel Code Rules for Construction of Pressure Vessels.
  ⟨.permission, "Flanged and/or threaded connections from", (.fact "which piping, instruments or similar attachments can be removed"), .no, "be used ASME Boiler and in place of the required inspection openings in accordance with the 2021 Pressure Vessel Code Rules for Construction of Pressure Vessels", [], (.fact "be used ASME Boiler and in place of the required inspection openings in accordance with the 2021 Pressure Vessel Code Rules for Construction of Pressure Vessels"), .review, 259118⟩,
  -- Section VIII,
  ⟨.statement, "", .yes, .no, "Section VIII,", [], (.fact "Section VIII,"), .nonoperative, 259119⟩
]
def art14486 : Article := ⟨14486,"522 CMR 7.04",(art14486p0 ++ art14486p1)⟩

-- 522 CMR 7.05 https://www.mass.gov/regulations/522-CMR-700-air-tanks
def art14487p0 : Array Rule := #[
  -- (1) All pressure relief valves on Air Tanks shall conform to the ASME and National Board Codes as adopted by 522 CMR 7.00.
  ⟨.duty, "All pressure relief valves on Air Tanks", .yes, .no, "conform to the ASME and National Board Codes as adopted by 522 CMR 7.00", [], (.fact "conform to the ASME and National Board Codes as adopted by 522 CMR 7.00"), .review, 259120⟩,
  -- (2) All tanks, the contents of which are likely to cause interference with the operation of a pressure relief valve if attached directly to the Air Tank, shall have the pressure relief valve connected in such a manner as to avoid such interference.
  ⟨.duty, "All tanks, the contents of", (.both (.fact "if attached directly to the Air Tank") (.fact "which are likely to cause interference with the operation of a pressure relief valve")), .no, "have the pressure relief valve connected in such a manner as to avoid such interference", [], (.fact "have the pressure relief valve connected in such a manner as to avoid such interference"), .review, 259121⟩,
  -- Intercoolers and aftercoolers shall not be classed as primary vessels, but shall be protected by adequate pressure relief valves.
  ⟨.ban, "Intercoolers and aftercoolers", .yes, .no, "be classed as primary vessels, but shall be protected by adequate pressure relief valves", [], (.fact "be classed as primary vessels, but shall be protected by adequate pressure relief valves"), .review, 259122⟩,
  -- (3) When the pressure relief valve covered by 522 CMR 7.00 is exposed to the elements and freezing temperatures, they shall be located on the discharge pipe from the compressor as near to the Air Tank as practical.
  ⟨.duty, "they", (.fact "When the pressure relief valve covered by 522 CMR 7.00 is exposed to the elements and freezing temperatures"), .no, "be located on the discharge pipe from the compressor as near to the Air Tank as practical", [], (.fact "be located on the discharge pipe from the compressor as near to the Air Tank as practical"), .review, 259123⟩
]
def art14487 : Article := ⟨14487,"522 CMR 7.05",art14487p0⟩

-- 522 CMR 7.06 https://www.mass.gov/regulations/522-CMR-700-air-tanks
def art14488p0 : Array Rule := #[
  -- (1) Pressure Gauge. (a) Every Air Tank shall have a pressure gauge connected in a manner that the pressure gauge cannot be shut off from the Air Tank except by a cock with T or lever handle, which shall be placed on the pipe near the pressure gauge.
  ⟨.duty, "Pressure Gauge. (a) Every Air Tank", .yes, (.fact "except by a cock with T or lever handle, which shall be placed on the pipe near the pressure gauge"), "have a pressure gauge connected in a manner that the pressure gauge cannot be shut off from the Air Tank", [], (.fact "have a pressure gauge connected in a manner that the pressure gauge cannot be shut off from the Air Tank"), .review, 259124⟩,
  -- Gauge connections shall be of brass pipe and fitting or copper tubing so connected to the system that they will not be exposed to high c temperatures due to compression.
  ⟨.duty, "Gauge connections", .yes, .no, "be of brass pipe and fitting or copper tubing so connected to the system that they will not be exposed to high c temperatures due to compression", [], (.fact "be of brass pipe and fitting or copper tubing so connected to the system that they will not be exposed to high c temperatures due to compression"), .review, 259125⟩,
  -- The minimum copper tubing size used shall be inch.
  ⟨.duty, "The minimum copper tubing size used", .yes, .no, "be inch", [], (.fact "be inch"), .review, 259126⟩,
  -- (b) The dial of the pressure gauge shall be graduated to not less than 1½ times the maximum pressure allowed on the Air Tank.
  ⟨.duty, "The dial of the pressure gauge", .yes, .no, "be graduated to not less than 1½ times the maximum pressure allowed on the Air Tank", [], (.fact "be graduated to not less than 1½ times the maximum pressure allowed on the Air Tank"), .review, 259127⟩,
  -- (2) Test Gauge Connection. The Owner/User of the Air Tank shall install a test gauge connection at the request of the District Engineering Inspector or Authorized Inservice Inspector.
  ⟨.duty, "Test Gauge Connection. The Owner/User of the Air Tank", .yes, .no, "install a test gauge connection at the request of the District Engineering Inspector or Authorized Inservice Inspector", [], (.fact "install a test gauge connection at the request of the District Engineering Inspector or Authorized Inservice Inspector"), .review, 259128⟩,
  -- (3) Bottom Drain Pipe. Each Air Tank shall have a bottom drain pipe fitted with a valve or cock, of the straightway type, in direct connection with lowest water space practicable, or a pipe may be used extending inward from any other location to within ¼ inch (6 mm) of the lowest point.
  ⟨.duty, "Bottom Drain Pipe. Each Air Tank", .yes, .no, "have a bottom drain pipe fitted with a valve or cock, of the straightway type, in direct connection with lowest water space practicable, or a pipe may be used extending inward from any other location to within ¼ inch (6 mm) of the lowest point", [], (.fact "have a bottom drain pipe fitted with a valve or cock, of the straightway type, in direct connection with lowest water space practicable, or a pipe may be used extending inward from any other location to within ¼ inch (6 mm) of the lowest point"), .review, 259129⟩,
  -- The minimum size of pipe and fittings shall be ½ inch except for tanks 20 inches in diameter or less, in which the minimum size of such pipe and fitting shall be ¼ inch iron pipe size.
  ⟨.duty, "The minimum size of pipe and fittings", .yes, (.fact "except for tanks 20 inches in diameter or less, in which the minimum size of such pipe and fitting shall be ¼ inch iron pipe size"), "be ½ inch", [], (.fact "be ½ inch"), .review, 259130⟩,
  -- If a plug cock is used, the plug shall be held in place with a guard or gland.
  ⟨.duty, "the plug", (.fact "If a plug cock is used"), .no, "be held in place with a guard or gland", [], (.fact "be held in place with a guard or gland"), .review, 259131⟩
]
def art14488 : Article := ⟨14488,"522 CMR 7.06",art14488p0⟩

-- 522 CMR 7.07 https://www.mass.gov/regulations/522-CMR-700-air-tanks
def art14489p0 : Array Rule := #[
  -- All welded repairs and alterations performed to the Air Tank shall be done in accordance with the provisions of M.G.L. c. 146 §2 and NBIC Part 3 Repairs and Alterations, and shall be performed by an accredited “R” Certificate Holder.
  ⟨.duty, "All welded repairs and alterations performed to the Air Tank", .yes, .no, "be done in accordance with the provisions of M.G.L. c. 146 §2 and NBIC Part 3 Repairs and Alterations, and shall be performed by an accredited “R” Certificate Holder", [], (.both (.fact "be done in accordance with the provisions of M.G.L. c. 146 §2 and NBIC Part 3 Repairs and Alterations,") (.fact "be performed by an accredited “R” Certificate Holder")), .review, 259132⟩,
  -- It is the responsibility of the Owner/User or Engineer in Charge to ensure that all repairs and alterations are performed in accordance with 522 CMR 7.00.
  ⟨.statement, "", .yes, .no, "It is the responsibility of the Owner/User or Engineer in Charge to ensure that all repairs and alterations are performed in accordance with 522 CMR 7.00.", [], (.fact "It is the responsibility of the Owner/User or Engineer in Charge to ensure that all repairs and alterations are performed in accordance with 522 CMR 7.00."), .nonoperative, 259133⟩,
  -- Signed copies of completed Form R-1 and Form R-2, together with attachments, shall be submitted to the Division, in a format approved by the Chief.
  ⟨.duty, "Signed copies of completed Form R-1 and Form R-2, together with attachments", .yes, .no, "be submitted to the Division, in a format approved by the Chief", [], (.fact "be submitted to the Division, in a format approved by the Chief"), .review, 259134⟩,
  -- Copies shall be made available to the Division or an Authorized Inspection Agency upon request.
  ⟨.duty, "Copies", (.fact "upon request"), .no, "be made available to the Division or an Authorized Inspection Agency", [], (.fact "be made available to the Division or an Authorized Inspection Agency"), .review, 259135⟩,
  -- Distribution of Form R-1 and Form R-2 and attachments shall be the responsibility of the organization performing the repair.
  ⟨.construction, "Distribution of Form R-1 and Form R-2 and attachments", .yes, .no, "be the responsibility of the organization performing the repair", [], (.fact "be the responsibility of the organization performing the repair"), .review, 259136⟩,
  -- REGULATORY AUTHORITY 522 CMR 7.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 522 CMR 7.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80.", [], (.fact "REGULATORY AUTHORITY 522 CMR 7.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80."), .nonoperative, 259137⟩
]
def art14489 : Article := ⟨14489,"522 CMR 7.07",art14489p0⟩

-- 522 CMR 9.01 https://www.mass.gov/regulations/522-CMR-900-refrigeration-and-air-conditioning-systems
def art14490p0 : Array Rule := #[
  -- (1) Scope. The application of 522 CMR 9.00 is intended to ensure the safe design, construction, installation, operation, and inspection of every Refrigeration and Air Conditioning system that comes within scope of M.G.L. c. 146, § 45A.
  ⟨.statement, "", .yes, .no, "(1) Scope. The application of 522 CMR 9.00 is intended to ensure the safe design, construction, installation, operation, and inspection of every Refrigeration and Air Conditioning system that comes within scope of M.G.L. c. 146, § 45A.", [], (.fact "(1) Scope. The application of 522 CMR 9.00 is intended to ensure the safe design, construction, installation, operation, and inspection of every Refrigeration and Air Conditioning system that comes within scope of M.G.L. c. 146, § 45A."), .nonoperative, 259138⟩,
  -- (2) Purpose. The purpose of 522 CMR 9.00 is to provide reasonable safety for life, limb, health, and property by adopting such rules and regulations in accordance with nationally recognized standards of engineering practice which will properly influence future progress and development in Refrigeration and Air Conditioning systems.
  ⟨.purpose, "Purpose. The", .yes, .no, "522 CMR 9.00 is to provide reasonable safety for life, limb, health, and property by adopting such rules and regulations in accordance with nationally recognized standards of engineering practice which will properly influence future progress and development in Refrigeration and Air Conditioning systems", [], (.fact "522 CMR 9.00 is to provide reasonable safety for life, limb, health, and property by adopting such rules and regulations in accordance with nationally recognized standards of engineering practice which will properly influence future progress and development in Refrigeration and Air Conditioning systems"), .review, 259139⟩,
  -- (3) Requirements. The requirements of 522 CMR 9.00 shall apply to all Refrigeration and Air Conditioning Systems and Appurtenances that come within the scope of M.G.L. c. 146, § 45A excluding the following:
  ⟨.construction, "Requirements. The requirements of 522 CMR 9.00", .yes, .no, "apply to all Refrigeration and Air Conditioning Systems and Appurtenances that come within the scope of M.G.L. c. 146, § 45A excluding the following", [], (.fact "apply to all Refrigeration and Air Conditioning Systems and Appurtenances that come within the scope of M.G.L. c. 146, § 45A excluding the following"), .review, 259140⟩,
  -- (a) Systems in railway trains; (b) Systems in motor vehicles;
  ⟨.statement, "", .yes, .no, "(a) Systems in railway trains; (b) Systems in motor vehicles;", [], (.fact "(a) Systems in railway trains; (b) Systems in motor vehicles;"), .nonoperative, 259141⟩,
  -- (c) Systems in private residences;
  ⟨.statement, "", .yes, .no, "(c) Systems in private residences;", [], (.fact "(c) Systems in private residences;"), .nonoperative, 259142⟩,
  -- (d) Systems in apartment houses of less than five apartments;
  ⟨.statement, "", .yes, .no, "(d) Systems in apartment houses of less than five apartments;", [], (.fact "(d) Systems in apartment houses of less than five apartments;"), .nonoperative, 259143⟩,
  -- (e) Systems under the jurisdiction of the United States;
  ⟨.statement, "", .yes, .no, "(e) Systems under the jurisdiction of the United States;", [], (.fact "(e) Systems under the jurisdiction of the United States;"), .nonoperative, 259144⟩,
  -- (f) Agricultural, horticultural or floricultural purposes;
  ⟨.statement, "", .yes, .no, "(f) Agricultural, horticultural or floricultural purposes;", [], (.fact "(f) Agricultural, horticultural or floricultural purposes;"), .nonoperative, 259145⟩,
  -- and (g) Systems having less than 20 tons capacity.
  ⟨.statement, "", .yes, .no, "and (g) Systems having less than 20 tons capacity.", [], (.fact "and (g) Systems having less than 20 tons capacity."), .nonoperative, 259146⟩,
  -- (4) Field Inspections. All First Inspections shall be performed by a District Engineering Inspector or an Authorized Inservice Inspector before the Refrigeration or Air Conditioning Systems are put into service.
  ⟨.duty, "Field Inspections. All First Inspections", .yes, .no, "be performed by a District Engineering Inspector or an Authorized Inservice Inspector before the Refrigeration or Air Conditioning Systems are put into service", [], (.fact "be performed by a District Engineering Inspector or an Authorized Inservice Inspector before the Refrigeration or Air Conditioning Systems are put into service"), .review, 259147⟩,
  -- Field inspections of Refrigeration or Air Conditioning Systems in Massachusetts shall be made annually thereafter by a District Engineering Inspector or an Authorized Inservice Inspector.
  ⟨.duty, "Field inspections of Refrigeration or Air Conditioning Systems in Massachusetts", .yes, .no, "be made annually thereafter by a District Engineering Inspector or an Authorized Inservice Inspector", [], (.fact "be made annually thereafter by a District Engineering Inspector or an Authorized Inservice Inspector"), .review, 259148⟩
]
def art14490 : Article := ⟨14490,"522 CMR 9.01",art14490p0⟩

-- 522 CMR 9.02 https://www.mass.gov/regulations/522-CMR-900-refrigeration-and-air-conditioning-systems
def art14491p0 : Array Rule := #[
  -- All Refrigeration and Air Conditioning Systems under the scope of 522 CMR 9.00 shall be initially constructed in accordance with ASHRAE 15 Safety Standards for Refrigeration Systems and ASHRAE 34 Designation and Safety Classification of Refrigerants for the Installation of Refrigeration Systems and ANSI/IIAR 2, Standard for Equipment, Design and Installation of Closed-circuit Ammonia Mechanical Refrigerating Systems.
  ⟨.duty, "All Refrigeration and Air Conditioning Systems under the scope of 522 CMR 9.00", .yes, .no, "be initially constructed in accordance with ASHRAE 15 Safety Standards for Refrigeration Systems and ASHRAE 34 Designation and Safety Classification of Refrigerants for the Installation of Refrigeration Systems and ANSI/IIAR 2, Standard for Equipment, Design and Installation of Closed-circuit Ammonia Mechanical Refrigerating Systems", [], (.fact "be initially constructed in accordance with ASHRAE 15 Safety Standards for Refrigeration Systems and ASHRAE 34 Designation and Safety Classification of Refrigerants for the Installation of Refrigeration Systems and ANSI/IIAR 2, Standard for Equipment, Design and Installation of Closed-circuit Ammonia Mechanical Refrigerating Systems"), .review, 259149⟩
]
def art14491 : Article := ⟨14491,"522 CMR 9.02",art14491p0⟩

-- 522 CMR 9.03 https://www.mass.gov/regulations/522-CMR-900-refrigeration-and-air-conditioning-systems
def art14492p0 : Array Rule := #[
  -- In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts ASHRAE 15-2022 Safety Standards for Refrigeration Systems and ASHRAE 34-2022 Designation and Safety Classification of Refrigerants for the Installation of Refrigeration Systems and ANSI/IIAR Standard 4-2020, American National Standard for Installation of Closed-circuit Ammonia Refrigeration Systems.
  ⟨.statement, "", .yes, .no, "In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts ASHRAE 15-2022 Safety Standards for Refrigeration Systems and ASHRAE 34-2022 Designation and Safety Classification of Refrigerants for the Installation of Refrigeration Systems and ANSI/IIAR Standard 4-2020, American National Standard for Installation of Closed-circuit Ammonia Refrigeration Systems.", [], (.fact "In accordance with the provisions of M.G.L. c. 146, § 2, the Board adopts ASHRAE 15-2022 Safety Standards for Refrigeration Systems and ASHRAE 34-2022 Designation and Safety Classification of Refrigerants for the Installation of Refrigeration Systems and ANSI/IIAR Standard 4-2020, American National Standard for Installation of Closed-circuit Ammonia Refrigeration Systems."), .nonoperative, 259150⟩
]
def art14492 : Article := ⟨14492,"522 CMR 9.03",art14492p0⟩

-- 522 CMR 9.04 https://www.mass.gov/regulations/522-CMR-900-refrigeration-and-air-conditioning-systems
def art14493p0 : Array Rule := #[
  -- (1) Application. Whoever owns or uses or causes to be used a Refrigeration or Air Conditioning System that comes within the scope of M.G.L. c. 146, § 45A, shall make application for inspection prior to installation and operation to the Division in a format approved by the Chief.
  ⟨.duty, "Application. Whoever owns or uses or causes to be used a Refrigeration or Air Conditioning System", (.fact "that comes within the scope of M.G.L. c. 146, § 45A"), .no, "make application for inspection prior to installation and operation to the Division in a format approved by the Chief", [], (.fact "make application for inspection prior to installation and operation to the Division in a format approved by the Chief"), .review, 259151⟩,
  -- (Mass. Register #1539, 1/17/2025)
  ⟨.statement, "", .yes, .no, "(Mass. Register #1539, 1/17/2025)", [], (.fact "(Mass. Register #1539, 1/17/2025)"), .nonoperative, 259152⟩,
  -- (2) Annual Inspections. When a Refrigeration or Air Conditioning System is installed, a field inspection shall be performed before it is put into service, and the Refrigeration or Air Conditioning System shall be inspected annually thereafter by a District Engineering Inspector or an Authorized Inservice Inspector.
  ⟨.duty, "Annual Inspections. a field inspection", (.fact "When a Refrigeration or Air Conditioning System is installed"), .no, "be performed before it is put into service, and the Refrigeration or Air Conditioning System shall be inspected annually thereafter by a District Engineering Inspector or an Authorized Inservice Inspector", [], (.fact "be performed before it is put into service, and the Refrigeration or Air Conditioning System shall be inspected annually thereafter by a District Engineering Inspector or an Authorized Inservice Inspector"), .review, 259153⟩,
  -- Refrigerant detector(s), alarm(s) and the refrigeration mechanical room ventilating systems shall be tested annually and in accordance with manufacturer’s specifications.
  ⟨.duty, "Refrigerant detector(s), alarm(s) and the refrigeration mechanical room ventilating systems", .yes, .no, "be tested annually and in accordance with manufacturer’s specifications", [], (.fact "be tested annually and in accordance with manufacturer’s specifications"), .review, 259154⟩,
  -- Records supporting that such periodic testing was performed on Refrigeration Systems 20 tons capacity or greater shall be made available upon request by a District Engineering Inspector or an Authorized Inservice Inspector during the annual inspection.
  ⟨.duty, "Records supporting", (.both (.fact "upon request by a District Engineering Inspector or an Authorized Inservice Inspector during the annual inspection") (.fact "that such periodic testing was performed on Refrigeration Systems 20 tons capacity or greater")), .no, "be made available", [], (.fact "be made available"), .review, 259155⟩,
  -- (3) Prescribed Pressure. A refrigeration or air conditioning system shall not be operated in excess of the prescribed pressure.
  ⟨.ban, "Prescribed Pressure. A refrigeration or air conditioning system", .yes, .no, "be operated in excess of the prescribed pressure", [], (.fact "be operated in excess of the prescribed pressure"), .review, 259156⟩,
  -- If the refrigeration or air conditioning system is constructed and installed in accordance with 522 CMR prescribed by the Board, the District Engineering Inspector or Authorized Inspector shall issue a Certificate stating the maximum pressure at which the system will be permitted to operate.
  ⟨.duty, "the District Engineering Inspector or Authorized Inspector", (.fact "If the refrigeration or air conditioning system is constructed and installed in accordance with 522 CMR prescribed by the Board"), .no, "issue a Certificate stating the maximum pressure at which the system will be permitted to operate", [], (.fact "issue a Certificate stating the maximum pressure at which the system will be permitted to operate"), .review, 259157⟩,
  -- (4) Certificate to Be Posted. (a) The Department shall issue to the Owner/User of a Refrigeration or Air Conditioning System compliant with 522 CMR a Certificate, on condition that the appropriate fees have been paid.
  ⟨.duty, "Certificate to Be Posted. (a) The Department", .yes, .no, "issue to the Owner/User of a Refrigeration or Air Conditioning System compliant with 522 CMR a Certificate, on condition that the appropriate fees have been paid", [], (.fact "issue to the Owner/User of a Refrigeration or Air Conditioning System compliant with 522 CMR a Certificate, on condition that the appropriate fees have been paid"), .review, 259158⟩,
  -- The Certificate shall be protected from dirt, moisture, and contamination and shall be posted in a conspicuous place near where the Refrigeration or Air Conditioning System specified therein is located and shall be kept with said Refrigeration or Air Conditioning System, and shall be always accessible to the District Engineering Inspector or Authorized Inservice Inspector.
  ⟨.duty, "The Certificate", (.fact "where the Refrigeration or Air Conditioning System specified therein is located and shall be kept with said Refrigeration or Air Conditioning System, and shall be always accessible to the District Engineering Inspector or Authorized Inservice Inspector"), .no, "be protected from dirt, moisture, and contamination and shall be posted in a conspicuous place near", [], (.both (.fact "be protected from dirt, moisture, and contamination") (.fact "be posted in a conspicuous place near")), .review, 259159⟩,
  -- (b) The Certificate shall include the name of the Authorized Inspection Agency, the National Board number, the Mass Tag number, the name of the manufacturer, the name of the owner or user, the location, size and number of the Refrigeration or Air Conditioning System, the date of inspection and the maximum pressure at which it may be operated, with the signature of the inspector, and shall contain such extracts from the statutes as shall be deemed necessary by the board.
  ⟨.inclusion, "The Certificate", .yes, .no, "the name of the Authorized Inspection Agency, the National Board number, the Mass Tag number, the name of the manufacturer, the name of the owner or user, the location, size and number of the Refrigeration or Air Conditioning System, the date of inspection and the maximum pressure at which it may be operated, with the signature of the inspector, and shall contain such extracts from the statutes as shall be deemed necessary by the board", [], (.fact "the name of the Authorized Inspection Agency, the National Board number, the Mass Tag number, the name of the manufacturer, the name of the owner or user, the location, size and number of the Refrigeration or Air Conditioning System, the date of inspection and the maximum pressure at which it may be operated, with the signature of the inspector, and shall contain such extracts from the statutes as shall be deemed necessary by the board"), .review, 259160⟩,
  -- (c) The Certificate shall remain posted while the Certificate is in force, unless a District Engineering Inspector or an Authorized Inservice Inspector deems the Refrigeration or Air Conditioning System or its Appurtenances unsafe or dangerous.
  ⟨.duty, "The Certificate", .yes, (.fact "unless a District Engineering Inspector or an Authorized Inservice Inspector deems the Refrigeration or Air Conditioning System or its Appurtenances unsafe or dangerous"), "remain posted while the Certificate is in force", [], (.fact "remain posted while the Certificate is in force"), .review, 259161⟩,
  -- If a Refrigeration or Air Conditioning System is determined to be unsafe or dangerous, the District Engineering Inspector or Authorized Inservice Inspector shall remove the Certificate, and submit such certificate to the Chief, and the Refrigeration or Air Conditioning System shall not be operated until such time that a valid Certificate is reissued.
  ⟨.duty, "the District Engineering Inspector or Authorized Inservice Inspector", (.fact "If a Refrigeration or Air Conditioning System is determined to be unsafe or dangerous"), .no, "remove the Certificate, and submit such certificate to the Chief, and the Refrigeration or Air Conditioning System shall not be operated until such time that a valid Certificate is reissued", [], (.fact "remove the Certificate, and submit such certificate to the Chief, and the Refrigeration or Air Conditioning System shall not be operated until such time that a valid Certificate is reissued"), .review, 259162⟩,
  -- (5) Inspection Reporting. Pursuant to M.G.L. c. 146, § 45A, whoever owns, or uses or causes to be used, any Refrigeration or Air Conditioning System, shall report in writing to the Chief the location of such Refrigeration or Air Conditioning System, before the work of installation of such Refrigeration or Air Conditioning System, and annually thereafter;
  ⟨.duty, "Inspection Reporting. Pursuant to M.G.L. c. 146, § 45A, whoever owns, or uses or causes to be used, any Refrigeration or Air Conditioning System", .yes, .no, "report in writing to the Chief the location of such Refrigeration or Air Conditioning System, before the work of installation of such Refrigeration or Air Conditioning System, and annually thereafter", [], (.fact "report in writing to the Chief the location of such Refrigeration or Air Conditioning System, before the work of installation of such Refrigeration or Air Conditioning System, and annually thereafter"), .review, 259163⟩,
  -- provided, that the Owner/User of an insured Refrigeration or Air Conditioning System shall report immediately in writing to the Chief whenever the Authorized Inspection Agency ceases for any cause to inspect the Boiler.
  ⟨.duty, "provided", (.both (.fact "whenever the Authorized Inspection Agency ceases for any cause to inspect the Boiler") (.fact "that the Owner/User of an insured Refrigeration or Air Conditioning System")), .no, "report immediately in writing to the Chief", [], (.fact "report immediately in writing to the Chief"), .review, 259164⟩,
  -- (6) Reporting by Authorized Inspection Agency.
  ⟨.statement, "", .yes, .no, "(6) Reporting by Authorized Inspection Agency.", [], (.fact "(6) Reporting by Authorized Inspection Agency."), .nonoperative, 259165⟩,
  -- (a) Pursuant to M.G.L. c. 146, § 45A, every Authorized Inspection Agency shall forward to the Chief, within 14 days after each inspection, reports of all Refrigeration and Air Conditioning Systems inspected by the Authorized Inservice Inspectors.
  ⟨.duty, "Pursuant to M.G.L. c. 146, § 45A, every Authorized Inspection Agency", .yes, .no, "forward to the Chief, within 14 days after each inspection, reports of all Refrigeration and Air Conditioning Systems inspected by the Authorized Inservice Inspectors", [⟨"within 14 days",.le,14,1,"day"⟩], (.fact "forward to the Chief, within 14 days after each inspection, reports of all Refrigeration and Air Conditioning Systems inspected by the Authorized Inservice Inspectors"), .review, 259166⟩,
  -- Such reports shall be made on a form, and submitted to the Division in a format approved by the Chief and shall contain all orders made by the company regarding such Refrigeration or Air Conditioning Systems.
  ⟨.duty, "Such reports", .yes, .no, "be made on a form, and submitted to the Division in a format approved by the Chief and shall contain all orders made by the company regarding such Refrigeration or Air Conditioning Systems", [], (.both (.fact "be made on a form, and submitted to the Division in a format approved by the Chief") (.fact "contain all orders made by the company regarding such Refrigeration or Air Conditioning Systems")), .review, 259167⟩,
  -- (b) All Authorized Inspection Agencies shall notify the Chief, within 14 days, on a form and submitted in a format approved by the Chief, of all new business or discontinuation of business regarding coverage of registered Refrigeration and Air Conditioning Systems.
  ⟨.duty, "All Authorized Inspection Agencies", .yes, .no, "notify the Chief, within 14 days, on a form and submitted in a format approved by the Chief, of all new business or discontinuation of business regarding coverage of registered Refrigeration and Air Conditioning Systems", [⟨"within 14 days",.le,14,1,"day"⟩], (.fact "notify the Chief, within 14 days, on a form and submitted in a format approved by the Chief, of all new business or discontinuation of business regarding coverage of registered Refrigeration and Air Conditioning Systems"), .review, 259168⟩,
  -- All Authorized Inspection Agencies shall report immediately to the Chief in writing the name of the Owner/User and the location of every Refrigeration and Air Conditioning System required to be inspected by M.G.L. c. 146, § 45A, upon which they have cancelled or refused insurance, giving the reasons therefor.
  ⟨.duty, "All Authorized Inspection Agencies", (.fact "upon which they have cancelled or refused insurance, giving the reasons therefor"), .no, "report immediately to the Chief in writing the name of the Owner/User and the location of every Refrigeration and Air Conditioning System required to be inspected by M.G.L. c. 146, § 45A", [], (.fact "report immediately to the Chief in writing the name of the Owner/User and the location of every Refrigeration and Air Conditioning System required to be inspected by M.G.L. c. 146, § 45A"), .review, 259169⟩,
  -- (c) The Authorized Inspector shall notify the Chief or his designee immediately in writing if the Authorized Inspector finds that an unsafe and dangerous condition exists resulting in the removal of the Certificate.
  ⟨.duty, "The Authorized Inspector", (.fact "if the Authorized Inspector finds that an unsafe and dangerous condition exists resulting in the removal of the Certificate"), .no, "notify the Chief or his designee immediately in writing", [], (.fact "notify the Chief or his designee immediately in writing"), .review, 259170⟩,
  -- (d) Authorized Inspection Agencies shall report the location and owner’s information, and the type and amount (pounds) of refrigerant used for all refrigeration and air conditioning systems.
  ⟨.duty, "Authorized Inspection Agencies", .yes, .no, "report the location and owner’s information, and the type and amount (pounds) of refrigerant used for all refrigeration and air conditioning systems", [], (.fact "report the location and owner’s information, and the type and amount (pounds) of refrigerant used for all refrigeration and air conditioning systems"), .review, 259171⟩,
  -- (7) Welding. All welding done on any Refrigeration or Air Conditioning System or piping covered by 522 CMR 9.00 shall be performed by a welder qualified according to the 2021 ASME Boiler and Pressure Vessel Code Section IX, Welding, Brazing and Fusing Qualifications.
  ⟨.duty, "Welding. All welding done on any Refrigeration or Air Conditioning System or piping covered by 522 CMR 9.00", .yes, .no, "be performed by a welder qualified according to the 2021 ASME Boiler and Pressure Vessel Code Section IX, Welding, Brazing and Fusing Qualifications", [], (.fact "be performed by a welder qualified according to the 2021 ASME Boiler and Pressure Vessel Code Section IX, Welding, Brazing and Fusing Qualifications"), .review, 259172⟩,
  -- (8) Electrical. A person holding a license as a refrigeration technician may connect or disconnect for the purpose of installation, alteration, repair or replacement, any device or control required by rules and regulations of the Board to be a part of a refrigeration or air conditioning installation, or being an integral part of the refrigeration or air conditioning equipment at the connection on such device, control or part to be repaired or replaced, from the first disconnect in.
  ⟨.permission, "Electrical. A person holding a license as a refrigeration technician", .yes, .no, "connect or disconnect for the purpose of installation, alteration, repair or replacement, any device or control required by rules and regulations of the Board to be a part of a refrigeration or air conditioning installation, or being an integral part of the refrigeration or air conditioning equipment at the connection on such device, control or part to be repaired or replaced, from the first disconnect in", [], (.fact "connect or disconnect for the purpose of installation, alteration, repair or replacement, any device or control required by rules and regulations of the Board to be a part of a refrigeration or air conditioning installation, or being an integral part of the refrigeration or air conditioning equipment at the connection on such device, control or part to be repaired or replaced, from the first disconnect in"), .review, 259173⟩,
  -- The first disconnect is the wall plug or nearest electrical disconnect to the refrigeration or air conditioning equipment.
  ⟨.statement, "", .yes, .no, "The first disconnect is the wall plug or nearest electrical disconnect to the refrigeration or air conditioning equipment.", [], (.fact "The first disconnect is the wall plug or nearest electrical disconnect to the refrigeration or air conditioning equipment."), .nonoperative, 259174⟩
]
def art14493p1 : Array Rule := #[
  -- (9) Plumbing. An individual who is licensed in compliance with M.G.L. c. 146, § 85 as a refrigeration technician may connect or disconnect for the purpose of alteration, repair or replacement of controls downstream of the equipment gas shutoff valve any device or control that is regulated by 522 CMR or is an integral part of the refrigeration or air conditioning equipment.
  ⟨.permission, "Plumbing. An individual", (.fact "who is licensed in compliance with M.G.L. c. 146, § 85 as a refrigeration technician"), .no, "connect or disconnect for the purpose of alteration, repair or replacement of controls downstream of the equipment gas shutoff valve any device or control that is regulated by 522 CMR or is an integral part of the refrigeration or air conditioning equipment", [], (.fact "connect or disconnect for the purpose of alteration, repair or replacement of controls downstream of the equipment gas shutoff valve any device or control that is regulated by 522 CMR or is an integral part of the refrigeration or air conditioning equipment"), .review, 259175⟩,
  -- REGULATORY AUTHORITY 522 CMR 9.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 522 CMR 9.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80.", [], (.fact "REGULATORY AUTHORITY 522 CMR 9.00: M.G.L. c. 146, §§ 1 through 51, 56 through 64 and 66 through 80."), .nonoperative, 259176⟩
]
def art14493 : Article := ⟨14493,"522 CMR 9.04",(art14493p0 ++ art14493p1)⟩

-- 523 CMR 10.01 https://www.mass.gov/regulations/523-CMR-1000-arranging-and-promoting-programs-of-unarmed-combat
def art14494p0 : Array Rule := #[
  -- In accordance with M.G.L. c. 147, § 34, no event license shall be granted unless the promoter has executed and filed with the commission a bond in a penal sum of $50,000, with such surety or sureties as shall be satisfactory to the Commission, running to the Commission, conditioned upon the payment to the Commonwealth of Massachusetts of the sums mentioned in M.G.L. c. 147, § 40, and upon faithful compliance by the licensee with the provisions of M.G.L. c. 147, §§ 32 through 47, 523 CMR, and with such other laws of the Commonwealth as may be applicable to anything done by the licensee in pursuance of the license.
  ⟨.duty, "In accordance with M.G.L. c. 147, § 34, no event license", .yes, (.both (.fact "unless the promoter has executed and filed with the commission a bond in a penal sum of $50,000, with such surety or sureties as shall be satisfactory to the Commission, running to the Commission, conditioned upon the payment to the Commonwealth of Massachusetts of the sums mentioned in M.G.L. c. 147, § 40,") (.fact "upon faithful compliance by the licensee with the provisions of M.G.L. c. 147, §§ 32 through 47, 523 CMR, and with such other laws of the Commonwealth as may be applicable to anything done by the licensee in pursuance of the license")), "be granted", [], (.fact "be granted"), .review, 259177⟩,
  -- The bond shall also provide for forfeiture to the Commonwealth, recoverable at the suit of the attorney general, of such sum, not exceeding $10,000, as may be stipulated in the bond for each case of non-compliance.
  ⟨.duty, "The bond", .yes, .no, "also provide for forfeiture to the Commonwealth, recoverable at the suit of the attorney general, of such sum, not exceeding $10,000, as may be stipulated in the bond for each case of non-compliance", [⟨"not exceeding $10,000",.le,10000,1,"dollar"⟩], (.fact "also provide for forfeiture to the Commonwealth, recoverable at the suit of the attorney general, of such sum, not exceeding $10,000, as may be stipulated in the bond for each case of non-compliance"), .review, 259178⟩
]
def art14494 : Article := ⟨14494,"523 CMR 10.01",art14494p0⟩

-- 523 CMR 10.02 https://www.mass.gov/regulations/523-CMR-1000-arranging-and-promoting-programs-of-unarmed-combat
def art14495p0 : Array Rule := #[
  -- Cancellation of Program (1) Except as otherwise provided in 523 CMR, a promoter shall not hold a program of unarmed combat required to be licensed pursuant to M.G.L. c. 147, § 32 unless before the program is held:
  ⟨.ban, "Cancellation of Program (1) a promoter", .yes, (.either (.fact "Except as otherwise provided in 523 CMR") (.fact "unless before the program is held")), "hold a program of unarmed combat required to be licensed pursuant to M.G.L. c. 147, § 32", [], (.fact "hold a program of unarmed combat required to be licensed pursuant to M.G.L. c. 147, § 32"), .review, 259179⟩,
  -- (a) The promoter submits to the Commission an application for an event license on a form provided by the Commission;
  ⟨.statement, "", .yes, .no, "(a) The promoter submits to the Commission an application for an event license on a form provided by the Commission;", [], (.fact "(a) The promoter submits to the Commission an application for an event license on a form provided by the Commission;"), .nonoperative, 259180⟩,
  -- and (b) The Commission approves the application and the date for the program.
  ⟨.statement, "", .yes, .no, "and (b) The Commission approves the application and the date for the program.", [], (.fact "and (b) The Commission approves the application and the date for the program."), .nonoperative, 259181⟩,
  -- (2) A written request for an event license must include, without limitation:
  ⟨.duty, "A written request for an event license", .yes, .no, "include, without limitation", [], (.fact "include, without limitation"), .review, 259182⟩,
  -- (a) The proposed site for the event;
  ⟨.statement, "", .yes, .no, "(a) The proposed site for the event;", [], (.fact "(a) The proposed site for the event;"), .nonoperative, 259183⟩,
  -- (b) The proposed date of the event;
  ⟨.statement, "", .yes, .no, "(b) The proposed date of the event;", [], (.fact "(b) The proposed date of the event;"), .nonoperative, 259184⟩,
  -- (c) A copy of the certificate of inspection issued by the municipality for proposed site;
  ⟨.statement, "", .yes, .no, "(c) A copy of the certificate of inspection issued by the municipality for proposed site;", [], (.fact "(c) A copy of the certificate of inspection issued by the municipality for proposed site;"), .nonoperative, 259185⟩,
  -- (d) A copy of the certificate of insurance.
  ⟨.statement, "", .yes, .no, "(d) A copy of the certificate of insurance.", [], (.fact "(d) A copy of the certificate of insurance."), .nonoperative, 259186⟩,
  -- In accordance with M.G.L. c. 147, § 39B, the promoter of an event shall take out a policy of accident insurance on each contestant participating in the match or exhibition in the amount of $5,000 to compensate him for medical and hospital expenses incurred as the result of injuries received in such match or exhibition and a policy in the amount of $50,000 to be paid to the estate of the deceased contestant in the event of death to the contestant resulting from participation in the match or exhibition.
  ⟨.duty, "In accordance with M.G.L. c. 147, § 39B, the promoter of an event", .yes, .no, "take out a policy of accident insurance on each contestant participating in the match or exhibition in the amount of $5,000 to compensate him for medical and hospital expenses incurred as the result of injuries received in such match or exhibition and a policy in the amount of $50,000 to be paid to the estate of the deceased contestant in the event of death to the contestant resulting from participation in the match or exhibition", [], (.fact "take out a policy of accident insurance on each contestant participating in the match or exhibition in the amount of $5,000 to compensate him for medical and hospital expenses incurred as the result of injuries received in such match or exhibition and a policy in the amount of $50,000 to be paid to the estate of the deceased contestant in the event of death to the contestant resulting from participation in the match or exhibition"), .review, 259187⟩,
  -- The premiums on the policies shall be paid by the promoter.
  ⟨.duty, "The premiums on the policies", .yes, .no, "be paid by the promoter", [], (.fact "be paid by the promoter"), .review, 259188⟩,
  -- The terms of the insurance coverage must not require the contestant to pay a deductible for the medical, surgical or hospital care for injuries he sustains while engaged in a contest or exhibition.
  ⟨.ban, "The terms of the insurance coverage", .yes, .no, "require the contestant to pay a deductible for the medical, surgical or hospital care for injuries he sustains while engaged in a contest or exhibition", [], (.fact "require the contestant to pay a deductible for the medical, surgical or hospital care for injuries he sustains while engaged in a contest or exhibition"), .review, 259189⟩,
  -- (e) The name of the licensed matchmaker for the event;
  ⟨.statement, "", .yes, .no, "(e) The name of the licensed matchmaker for the event;", [], (.fact "(e) The name of the licensed matchmaker for the event;"), .nonoperative, 259190⟩,
  -- (f) Indication as to whether the program will be televised or otherwise broadcast;
  ⟨.procedure, "Indication as to whether the program", .yes, .no, "be televised or otherwise broadcast", [], (.fact "be televised or otherwise broadcast"), .review, 259191⟩,
  -- (g) The event license fee. (3) If the program is cancelled by the promoter, the application fee shall be forfeited.
  ⟨.duty, "The event license fee. (3) the application fee", (.fact "If the program is cancelled by the promoter"), .no, "be forfeited", [], (.fact "be forfeited"), .review, 259192⟩,
  -- The fee may be applied to a subsequent event if it is scheduled to be held within 30 days of the originally scheduled event.
  ⟨.permission, "The fee", (.fact "if it is scheduled to be held within 30 days of the originally scheduled event"), .no, "be applied to a subsequent event", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "be applied to a subsequent event"), .review, 259193⟩,
  -- 1/27/17 (Mass. Register #1331) (4) The promoter of a program of unarmed combat shall submit a completed application for licensure of an event in accordance with 523 CMR 10.02 at least 30 days prior to the scheduled date of the event.
  ⟨.duty, "1/27/17 (Mass. Register #1331) (4) The promoter of a program of unarmed combat", .yes, .no, "submit a completed application for licensure of an event in accordance with 523 CMR 10.02 at least 30 days prior to the scheduled date of the event", [⟨"at least 30 days",.ge,30,1,"day"⟩], (.fact "submit a completed application for licensure of an event in accordance with 523 CMR 10.02 at least 30 days prior to the scheduled date of the event"), .review, 259194⟩
]
def art14495 : Article := ⟨14495,"523 CMR 10.02",art14495p0⟩

-- 523 CMR 10.03 https://www.mass.gov/regulations/523-CMR-1000-arranging-and-promoting-programs-of-unarmed-combat
def art14496p0 : Array Rule := #[
  -- If the Commission receives more than one request for an event license submitted pursuant to 523 CMR 10.02 for the same date, the Commission may issue a license for both events provided that all applications are complete and the Commission deems it to be in the best interests of the Commonwealth of Massachusetts to license more than one event.
  ⟨.permission, "the Commission", (.both (.fact "If the Commission receives more than one request for an event license submitted pursuant to 523 CMR 10.02 for the same date") (.fact "provided that all applications are complete and the Commission deems it to be in the best interests of the Commonwealth of Massachusetts to license more than one event")), .no, "issue a license for both events", [], (.fact "issue a license for both events"), .review, 259195⟩,
  -- In making this determination, the Commission shall consider, amongst other things, the geographic locations of the proposed events and the availability of Commission staff and officials.
  ⟨.duty, "In making this determination, the Commission", .yes, .no, "consider, amongst other things, the geographic locations of the proposed events and the availability of Commission staff and officials", [], (.fact "consider, amongst other things, the geographic locations of the proposed events and the availability of Commission staff and officials"), .review, 259196⟩,
  -- In the event that it is deemed contrary to the interests of the Commonwealth of Massachusetts to license more than one event on one date, a license will be issued to the first applicant that submits a complete application.
  ⟨.construction, "", (.fact "In the event that it"), .no, "contrary to the interests of the Commonwealth of Massachusetts to license more than one event on one date, a license will be issued to the first applicant that submits a complete application", [], (.fact "contrary to the interests of the Commonwealth of Massachusetts to license more than one event on one date, a license will be issued to the first applicant that submits a complete application"), .review, 259197⟩
]
def art14496 : Article := ⟨14496,"523 CMR 10.03",art14496p0⟩

-- 523 CMR 10.04 https://www.mass.gov/regulations/523-CMR-1000-arranging-and-promoting-programs-of-unarmed-combat
def art14497p0 : Array Rule := #[
  -- A contest or exhibition may not be arranged on behalf of any promoter except by a licensed matchmaker or the promoter themselves.
  ⟨.ban, "A contest or exhibition", .yes, (.fact "except by a licensed matchmaker or the promoter themselves"), "be arranged on behalf of any promoter", [], (.fact "be arranged on behalf of any promoter"), .review, 259198⟩
]
def art14497 : Article := ⟨14497,"523 CMR 10.04",art14497p0⟩

-- 523 CMR 10.05 https://www.mass.gov/regulations/523-CMR-1000-arranging-and-promoting-programs-of-unarmed-combat
def art14498p0 : Array Rule := #[
  -- Unless otherwise approved by the Commission, a promoter shall not schedule fewer than:
  ⟨.ban, "a promoter", .yes, (.fact "Unless otherwise approved by the Commission"), "schedule fewer than", [], (.fact "schedule fewer than"), .review, 259199⟩,
  -- (1) 28 rounds of boxing, kickboxing or any other form of unarmed combat on any one fight card that consists of contests or exhibitions of boxing, kickboxing, or other forms of unarmed combat except mixed martial arts.
  ⟨.statement, "", .yes, .no, "(1) 28 rounds of boxing, kickboxing or any other form of unarmed combat on any one fight card that consists of contests or exhibitions of boxing, kickboxing, or other forms of unarmed combat except mixed martial arts.", [], (.fact "(1) 28 rounds of boxing, kickboxing or any other form of unarmed combat on any one fight card that consists of contests or exhibitions of boxing, kickboxing, or other forms of unarmed combat except mixed martial arts."), .nonoperative, 259200⟩,
  -- (2) 20 rounds of mixed martial arts on any one program of unarmed combat that consists of contests or exhibitions of mixed martial arts.
  ⟨.statement, "", .yes, .no, "(2) 20 rounds of mixed martial arts on any one program of unarmed combat that consists of contests or exhibitions of mixed martial arts.", [], (.fact "(2) 20 rounds of mixed martial arts on any one program of unarmed combat that consists of contests or exhibitions of mixed martial arts."), .nonoperative, 259201⟩
]
def art14498 : Article := ⟨14498,"523 CMR 10.05",art14498p0⟩

-- 523 CMR 10.06 https://www.mass.gov/regulations/523-CMR-1000-arranging-and-promoting-programs-of-unarmed-combat
def art14499p0 : Array Rule := #[
  -- A promoter shall not schedule any one program of unarmed combat which utilizes more than 32 unarmed combatants unless a different limit is approved by the Commission.
  ⟨.ban, "A promoter", .yes, (.fact "unless a different limit is approved by the Commission"), "schedule any one program of unarmed combat which utilizes more than 32 unarmed combatants", [], (.fact "schedule any one program of unarmed combat which utilizes more than 32 unarmed combatants"), .draft, 259202⟩
]
def art14499 : Article := ⟨14499,"523 CMR 10.06",art14499p0⟩

-- 523 CMR 10.07 https://www.mass.gov/regulations/523-CMR-1000-arranging-and-promoting-programs-of-unarmed-combat
def art14500p0 : Array Rule := #[
  -- A promoter shall not retain a person for any of the following positions unless they are licensed by the Commission:
  ⟨.ban, "A promoter", .yes, (.fact "unless they are licensed by the Commission"), "retain a person for any of the following positions", [], (.fact "retain a person for any of the following positions"), .review, 259203⟩,
  -- (1) Unarmed combatant; or (2) Matchmaker.
  ⟨.statement, "", .yes, .no, "(1) Unarmed combatant; or (2) Matchmaker.", [], (.fact "(1) Unarmed combatant; or (2) Matchmaker."), .nonoperative, 259204⟩
]
def art14500 : Article := ⟨14500,"523 CMR 10.07",art14500p0⟩

-- 523 CMR 10.08 https://www.mass.gov/regulations/523-CMR-1000-arranging-and-promoting-programs-of-unarmed-combat
def art14501p0 : Array Rule := #[
  -- (1) The Commission, or its designee, will select and approve all ring officials.
  ⟨.procedure, "The Commission, or its designee", .yes, .no, "select and approve all ring officials", [], (.fact "select and approve all ring officials"), .review, 259205⟩,
  -- (2) The promoter may select the announcer for a contest or exhibition.
  ⟨.permission, "The promoter", .yes, .no, "select the announcer for a contest or exhibition", [], (.fact "select the announcer for a contest or exhibition"), .review, 259206⟩,
  -- (3) Pursuant to M.G.L. c. 147, § 36, the Commission will set the fees that ring officials are entitled to receive unless otherwise mandated by law.
  ⟨.right, "Pursuant to M.G.L. c. 147, § 36, the Commission will set the fees", (.fact "that ring officials"), (.fact "unless otherwise mandated by law"), "receive", [], (.fact "receive"), .review, 259207⟩
]
def art14501 : Article := ⟨14501,"523 CMR 10.08",art14501p0⟩

-- 523 CMR 10.09 https://www.mass.gov/regulations/523-CMR-1000-arranging-and-promoting-programs-of-unarmed-combat
def art14502p0 : Array Rule := #[
  -- If any licensee of the Commission protests the assignment of a particular referee or judge, the protesting licensee will be given a hearing by the Commission if time permits.
  ⟨.procedure, "the protesting licensee", (.both (.fact "If any licensee of the Commission protests the assignment of a particular referee or judge") (.fact "if time permits")), .no, "be given a hearing by the Commission", [], (.fact "be given a hearing by the Commission"), .review, 259208⟩,
  -- If time does not permit, the matter will be heard by two Commissioners or a Commissioner and the Chief Deputy in order to make such disposition of the protest as the facts may justify.
  ⟨.permission, "the matter will be heard by two Commissioners or a Commissioner and the Chief Deputy in order to make such disposition of the protest as the facts", (.fact "If time does not permit"), .no, "justify", [], (.fact "justify"), .review, 259209⟩,
  -- Protests not made in a timely manner may be summarily rejected.
  ⟨.permission, "Protests not made in a timely manner", .yes, .no, "be summarily rejected", [], (.fact "be summarily rejected"), .review, 259210⟩
]
def art14502 : Article := ⟨14502,"523 CMR 10.09",art14502p0⟩

-- 523 CMR 10.10 https://www.mass.gov/regulations/523-CMR-1000-arranging-and-promoting-programs-of-unarmed-combat
def art14503p0 : Array Rule := #[
  -- Payment of Officials by Commission
  ⟨.statement, "", .yes, .no, "Payment of Officials by Commission", [], (.fact "Payment of Officials by Commission"), .nonoperative, 259211⟩,
  -- (1) For purposes of 523 CMR, ring officials shall be deemed to be independent contractors of the Commission.
  ⟨.construction, "For purposes of 523 CMR, ring officials", .yes, .no, "shall be deemed to be independent contractors of the Commission", [], (.fact "shall be deemed to be independent contractors of the Commission"), .review, 259212⟩,
  -- (2) A promoter shall pay to the Commission the total fees set by the Commission for all persons whom the Commission directs to officiate in a contest or exhibition promoted by that promoter.
  ⟨.duty, "A promoter", .yes, .no, "pay to the Commission the total fees set by the Commission for all persons whom the Commission directs to officiate in a contest or exhibition promoted by that promoter", [], (.fact "pay to the Commission the total fees set by the Commission for all persons whom the Commission directs to officiate in a contest or exhibition promoted by that promoter"), .review, 259213⟩,
  -- (3) The Commission will pay the money collected pursuant to 523 CMR 10.10 to the ring officials at the conclusion of an event.
  ⟨.procedure, "The Commission", .yes, .no, "pay the money collected pursuant to 523 CMR 10.10 to the ring officials at the conclusion of an event", [], (.fact "pay the money collected pursuant to 523 CMR 10.10 to the ring officials at the conclusion of an event"), .review, 259214⟩
]
def art14503 : Article := ⟨14503,"523 CMR 10.10",art14503p0⟩

-- 523 CMR 10.11 https://www.mass.gov/regulations/523-CMR-1000-arranging-and-promoting-programs-of-unarmed-combat
def art14504p0 : Array Rule := #[
  -- (1) The promoter of a program of unarmed combat shall submit a proposed fight card for a licensed event at least ten days prior to the scheduled date of the event.
  ⟨.duty, "The promoter of a program of unarmed combat", .yes, .no, "submit a proposed fight card for a licensed event at least ten days prior to the scheduled date of the event", [⟨"at least ten days",.ge,10,1,"day"⟩], (.fact "submit a proposed fight card for a licensed event at least ten days prior to the scheduled date of the event"), .draft, 259215⟩,
  -- The fight card, which shall be subject to the approval of the Commission, or its designee shall be submitted on a form provided by the Commission.
  ⟨.status, "The fight card", (.both (.fact "subject to the approval of the Commission, or its designee shall be submitted on a form provided by the Commission") (.fact "which")), .no, "shall be", [], (.fact "shall be"), .review, 259216⟩,
  -- The promoter or matchmaker shall notify the Commission of any proposed changes or substitutions of unarmed combatants on the approved fight card.
  ⟨.duty, "The promoter or matchmaker", .yes, .no, "notify the Commission of any proposed changes or substitutions of unarmed combatants on the approved fight card", [], (.fact "notify the Commission of any proposed changes or substitutions of unarmed combatants on the approved fight card"), .review, 259217⟩,
  -- Changes and substitutions shall be subject to approval by the Commission.
  ⟨.status, "Changes and substitutions", (.fact "subject to approval by the Commission"), .no, "shall be", [], (.fact "shall be"), .review, 259218⟩,
  -- All fighters on a proposed fight card shall either hold an unarmed combatant's license issued by the Commission or submit an application for licensure as an unarmed combatant in accordance with 523 CMR 6.00: Licensing and Registration no later than seven days prior to the scheduled event, unless a shorter time frame is approved by the Commission or its designee for just cause.
  ⟨.duty, "All fighters on a proposed fight card", .yes, (.fact "unless a shorter time frame is approved by the Commission or its designee for just cause"), "either hold an unarmed combatant's license issued by the Commission or submit an application for licensure as an unarmed combatant in accordance with 523 CMR 6.00: Licensing and Registration no later than seven days prior to the scheduled event", [⟨"no later than seven days",.le,7,1,"day"⟩], (.fact "either hold an unarmed combatant's license issued by the Commission or submit an application for licensure as an unarmed combatant in accordance with 523 CMR 6.00: Licensing and Registration no later than seven days prior to the scheduled event"), .review, 259219⟩,
  -- (2) Fights shall be put together by the matchmaker and shall be evenly matched.
  ⟨.duty, "Fights", .yes, .no, "be put together by the matchmaker and shall be evenly matched", [], (.both (.fact "be put together by the matchmaker") (.fact "be evenly matched")), .review, 259220⟩,
  -- The fight card shall be signed by the matchmaker attesting that the fights have been as evenly matched as possible to the best of their skill and ability.
  ⟨.duty, "The fight card", .yes, .no, "be signed by the matchmaker attesting that the fights have been as evenly matched as possible to the best of their skill and ability", [], (.fact "be signed by the matchmaker attesting that the fights have been as evenly matched as possible to the best of their skill and ability"), .review, 259221⟩,
  -- (3) In accordance with M.G.L. c. 147, § 39A, no unarmed combatant who has been knocked out, technically or otherwise, or lost a contest by way of submission, six or more times in the preceding 12 months shall take part in a match or exhibition until they have been examined and deemed fit to compete by a physician approved by the Commission.
  ⟨.duty, "In accordance with M.G.L. c. 147, § 39A, no unarmed combatant", (.fact "who has been knocked out, technically or otherwise, or lost a contest by way of submission, six or more times in the preceding 12 months"), .no, "take part in a match or exhibition until they have been examined and deemed fit to compete by a physician approved by the Commission", [], (.fact "take part in a match or exhibition until they have been examined and deemed fit to compete by a physician approved by the Commission"), .review, 259222⟩
]
def art14504 : Article := ⟨14504,"523 CMR 10.11",art14504p0⟩

-- 523 CMR 10.12 https://www.mass.gov/regulations/523-CMR-1000-arranging-and-promoting-programs-of-unarmed-combat
def art14505p0 : Array Rule := #[
  -- If a promoter enters into a bout agreement with an unarmed combatant for a contest or exhibition in a program of unarmed combat, but the promoter, without reasonable cause as determined by the Commission, does not use the unarmed combatant in that program, the unarmed combatant must be compensated as provided for in the bout agreement
  ⟨.duty, "but the promoter, without reasonable cause as determined by the Commission, does not use the unarmed combatant in", (.both (.fact "If a promoter enters into a bout agreement with an unarmed combatant for a contest or exhibition in a program of unarmed combat") (.fact "that program, the unarmed combatant")), .no, "be compensated as provided for in the bout agreement", [], (.fact "be compensated as provided for in the bout agreement"), .review, 259223⟩
]
def art14505 : Article := ⟨14505,"523 CMR 10.12",art14505p0⟩

-- 523 CMR 10.13 https://www.mass.gov/regulations/523-CMR-1000-arranging-and-promoting-programs-of-unarmed-combat
def art14506p0 : Array Rule := #[
  -- (1) All drinks at a program of unarmed combat must be dispensed in paper or plastic cups (or other containers that cannot reasonably be used as dangerous projectiles per the discretion of the Commission).
  ⟨.duty, "All drinks at a program of unarmed combat", .yes, .no, "be dispensed in paper or plastic cups (or other containers that cannot reasonably be used as dangerous projectiles per the discretion of the Commission)", [], (.fact "be dispensed in paper or plastic cups (or other containers that cannot reasonably be used as dangerous projectiles per the discretion of the Commission)"), .review, 259224⟩,
  -- (2) Plates provided for patrons at a program of unarmed combat must be made from lightweight, nonflammable and nontoxic materials.
  ⟨.duty, "Plates provided for patrons at a program of unarmed combat", .yes, .no, "be made from lightweight, nonflammable and nontoxic materials", [], (.fact "be made from lightweight, nonflammable and nontoxic materials"), .review, 259225⟩,
  -- REGULATORY AUTHORITY 523 CMR 10.00: M.G.L. c. 147, § 46.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 523 CMR 10.00: M.G.L. c. 147, § 46.", [], (.fact "REGULATORY AUTHORITY 523 CMR 10.00: M.G.L. c. 147, § 46."), .nonoperative, 259226⟩
]
def art14506 : Article := ⟨14506,"523 CMR 10.13",art14506p0⟩

-- 523 CMR 11.01 https://www.mass.gov/regulations/523-CMR-1100-tickets-and-admissions
def art14507p0 : Array Rule := #[
  -- (1) The right of admission to a program of unarmed combat must not be sold to a person unless that person is provided with a ticket.
  ⟨.ban, "The right of admission to a program of unarmed combat", .yes, (.fact "unless that person is provided with a ticket"), "be sold to a person", [], (.fact "be sold to a person"), .review, 259227⟩,
  -- (2) No person shall be admitted to an event unless that person is either an unarmed combatant scheduled to compete at the event or provides at the entrance to the venue either a ticket, Commission issued identification, or identification issued by the promoter indicating that the individual is an employee or independent contractor working for the promoter or a member of the media approved by the promoter to attend the program.
  ⟨.ban, "person", .yes, (.fact "unless that person is either an unarmed combatant scheduled to compete at the event or provides at the entrance to the venue either a ticket, Commission issued identification, or identification issued by the promoter indicating that the individual is an employee or independent contractor working for the promoter or a member of the media approved by the promoter to attend the program"), "be admitted to an event", [], (.fact "be admitted to an event"), .review, 259228⟩,
  -- The Commission shall station a Deputy Commissioner at all entrances to the venue to ensure compliance with 523 CMR 11.00.
  ⟨.duty, "The Commission", .yes, .no, "station a Deputy Commissioner at all entrances to the venue to ensure compliance with 523 CMR 11.00", [], (.fact "station a Deputy Commissioner at all entrances to the venue to ensure compliance with 523 CMR 11.00"), .review, 259229⟩
]
def art14507 : Article := ⟨14507,"523 CMR 11.01",art14507p0⟩

-- 523 CMR 11.02 https://www.mass.gov/regulations/523-CMR-1100-tickets-and-admissions
def art14508p0 : Array Rule := #[
  -- Every ticket must have the price, name of the promoter and date of the program of unarmed combat plainly on it and must adequately indicate that the promoter is complying with 523 CMR.
  ⟨.duty, "Every ticket", .yes, .no, "have the price, name of the promoter and date of the program of unarmed combat plainly on it and must adequately indicate that the promoter is complying with 523 CMR", [], (.both (.fact "have the price, name of the promoter and date of the program of unarmed combat plainly on it") (.fact "adequately indicate that the promoter is complying with 523 CMR")), .review, 259230⟩
]
def art14508 : Article := ⟨14508,"523 CMR 11.02",art14508p0⟩

-- 523 CMR 11.03 https://www.mass.gov/regulations/523-CMR-1100-tickets-and-admissions
def art14509p0 : Array Rule := #[
  -- Complementary tickets shall not be included in the calculation under M.G.L. c. 147, §§ 40 and 40A.
  ⟨.ban, "Complementary tickets", .yes, .no, "be included in the calculation under M.G.L. c. 147, §§ 40 and 40A", [], (.fact "be included in the calculation under M.G.L. c. 147, §§ 40 and 40A"), .review, 259231⟩,
  -- The Commission will not recognize complimentary tickets in excess of 15% of the total tickets collected at an event for the purposes of the exclusion.
  ⟨.ban, "The Commission", .yes, .no, "recognize complimentary tickets in excess of 15% of the total tickets collected at an event for the purposes of the exclusion", [], (.fact "recognize complimentary tickets in excess of 15% of the total tickets collected at an event for the purposes of the exclusion"), .review, 259232⟩
]
def art14509 : Article := ⟨14509,"523 CMR 11.03",art14509p0⟩

-- 523 CMR 11.04 https://www.mass.gov/regulations/523-CMR-1100-tickets-and-admissions
def art14510p0 : Array Rule := #[
  -- (1) Each promoter shall perform the following duties in relation to the issuance of complimentary tickets or those issued at a reduced price:
  ⟨.duty, "Each promoter", .yes, .no, "perform the following duties in relation to the issuance of complimentary tickets or those issued at a reduced price", [], (.fact "perform the following duties in relation to the issuance of complimentary tickets or those issued at a reduced price"), .review, 259233⟩,
  -- (a) Each complimentary ticket must be clearly marked “COMPLIMENTARY”.
  ⟨.duty, "Each complimentary ticket", .yes, .no, "be clearly marked “COMPLIMENTARY”", [], (.fact "be clearly marked “COMPLIMENTARY”"), .review, 259234⟩,
  -- Failure to do so will result in the full ticket price being used for purposes of computing the fee required to be paid pursuant to M.G.L. c. 147, §§ 40 and 40A.
  ⟨.procedure, "Failure to do so", .yes, .no, "result in the full ticket price being used for purposes of computing the fee required to be paid pursuant to M.G.L. c. 147, §§ 40 and 40A", [], (.fact "result in the full ticket price being used for purposes of computing the fee required to be paid pursuant to M.G.L. c. 147, §§ 40 and 40A"), .review, 259235⟩,
  -- (b) Each ticket issued to a journalist must be clearly marked “PRESS”.
  ⟨.duty, "Each ticket issued to a journalist", .yes, .no, "be clearly marked “PRESS”", [], (.fact "be clearly marked “PRESS”"), .review, 259236⟩,
  -- No more tickets may be issued to journalists than will permit comfortable seating in the press area.
  ⟨.ban, "more tickets", .yes, .no, "be issued to journalists than will permit comfortable seating in the press area", [], (.fact "be issued to journalists than will permit comfortable seating in the press area"), .review, 259237⟩,
  -- (c) Seating at the press tables or in the press area must be limited to journalists who are actually covering the contest or exhibition and to other persons designated by the Commission.
  ⟨.duty, "Seating at the press tables or in the press area", .yes, .no, "be limited to journalists who are actually covering the contest or exhibition and to other persons designated by the Commission", [], (.fact "be limited to journalists who are actually covering the contest or exhibition and to other persons designated by the Commission"), .review, 259238⟩,
  -- (d) A list of passes issued to journalists must be submitted to the Commission upon request by the Commission.
  ⟨.duty, "A list of passes issued to journalists", (.fact "upon request by the Commission"), .no, "be submitted to the Commission", [], (.fact "be submitted to the Commission"), .review, 259239⟩
]
def art14510 : Article := ⟨14510,"523 CMR 11.04",art14510p0⟩

-- 523 CMR 11.05 https://www.mass.gov/regulations/523-CMR-1100-tickets-and-admissions
def art14511p0 : Array Rule := #[
  -- to Site of Program and Dressing Rooms
  ⟨.statement, "", .yes, .no, "to Site of Program and Dressing Rooms", [], (.fact "to Site of Program and Dressing Rooms"), .nonoperative, 259240⟩,
  -- (1) The promoter of a program of unarmed combat shall only admit to such program ring official assigned by the Commission to work at the event who present their commission issued identification evidencing such status.
  ⟨.duty, "The promoter of a program of unarmed combat", .yes, .no, "only admit to such program ring official assigned by the Commission to work at the event who present their commission issued identification evidencing such status", [], (.fact "only admit to such program ring official assigned by the Commission to work at the event who present their commission issued identification evidencing such status"), .review, 259241⟩,
  -- 1/27/17 (Mass. Register #1331) (2) The promoter of a program and officials of the venue shall allow the Commission, Commission staff, and Deputy Commissioners full access to the site of the event and dressing rooms upon the showing of their commission issued identification.
  ⟨.duty, "1/27/17 (Mass. Register #1331) (2) The promoter of a program and officials of the venue", (.fact "upon the showing of their commission issued identification"), .no, "allow the Commission, Commission staff, and Deputy Commissioners full access to the site of the event and dressing rooms", [], (.fact "allow the Commission, Commission staff, and Deputy Commissioners full access to the site of the event and dressing rooms"), .review, 259242⟩
]
def art14511 : Article := ⟨14511,"523 CMR 11.05",art14511p0⟩

-- 523 CMR 11.06 https://www.mass.gov/regulations/523-CMR-1100-tickets-and-admissions
def art14512p0 : Array Rule := #[
  -- (1) For every program of unarmed combat, the promoter of the program shall reserve an area consisting of at least one whole side of the ring, from the ring apron to a reasonable distance as determined by the Commission back from the ring apron, for use by the Commission during the program.
  ⟨.duty, "For every program of unarmed combat, the promoter of the program", .yes, .no, "reserve an area consisting of at least one whole side of the ring, from the ring apron to a reasonable distance as determined by the Commission back from the ring apron, for use by the Commission during the program", [], (.fact "reserve an area consisting of at least one whole side of the ring, from the ring apron to a reasonable distance as determined by the Commission back from the ring apron, for use by the Commission during the program"), .draft, 259243⟩,
  -- (2) If a program of unarmed combat consists of contests or exhibitions of mixed martial arts held in a fenced area, the promoter shall reserve an area equivalent to the area described in 523 CMR 11.06(1) for use by the Commission during the program.
  ⟨.duty, "the promoter", (.fact "If a program of unarmed combat consists of contests or exhibitions of mixed martial arts held in a fenced area"), .no, "reserve an area equivalent to the area described in 523 CMR 11.06(1) for use by the Commission during the program", [], (.fact "reserve an area equivalent to the area described in 523 CMR 11.06(1) for use by the Commission during the program"), .review, 259244⟩
]
def art14512 : Article := ⟨14512,"523 CMR 11.06",art14512p0⟩

-- 523 CMR 11.07 https://www.mass.gov/regulations/523-CMR-1100-tickets-and-admissions
def art14513p0 : Array Rule := #[
  -- Any ticket for a program of unarmed combat sold for less than the price printed on the ticket must be overstamped with the actual price charged.
  ⟨.duty, "Any ticket for a program of unarmed combat sold for less than the price printed on the ticket", .yes, .no, "be overstamped with the actual price charged", [], (.fact "be overstamped with the actual price charged"), .review, 259245⟩,
  -- The overstamp must be placed on the printed face of the ticket as well as the stub retained by the holder of the ticket.
  ⟨.duty, "The overstamp", .yes, .no, "be placed on the printed face of the ticket as well as the stub retained by the holder of the ticket", [], (.fact "be placed on the printed face of the ticket as well as the stub retained by the holder of the ticket"), .review, 259246⟩,
  -- Failure to do so will result in the full ticket price being used for purposes of computing the fee required to be paid pursuant to M.G.L. c. 147, §§ 40 and 40A.
  ⟨.procedure, "Failure to do so", .yes, .no, "result in the full ticket price being used for purposes of computing the fee required to be paid pursuant to M.G.L. c. 147, §§ 40 and 40A", [], (.fact "result in the full ticket price being used for purposes of computing the fee required to be paid pursuant to M.G.L. c. 147, §§ 40 and 40A"), .review, 259247⟩
]
def art14513 : Article := ⟨14513,"523 CMR 11.07",art14513p0⟩

-- 523 CMR 11.08 https://www.mass.gov/regulations/523-CMR-1100-tickets-and-admissions
def art14514p0 : Array Rule := #[
  -- (1) A holder of a ticket for a program of unarmed combat must not be allowed:
  ⟨.ban, "A holder of a ticket for a program of unarmed combat", .yes, .no, "be allowed", [], (.fact "be allowed"), .review, 259248⟩,
  -- (a) To pass through the gate of the premises where the program is being held unless his or her ticket is separated from the stub or otherwise marked or inventoried as having been presented at the gate;
  ⟨.statement, "", .yes, .no, "(a) To pass through the gate of the premises where the program is being held unless his or her ticket is separated from the stub or otherwise marked or inventoried as having been presented at the gate;", [], (.fact "(a) To pass through the gate of the premises where the program is being held unless his or her ticket is separated from the stub or otherwise marked or inventoried as having been presented at the gate;"), .nonoperative, 259249⟩,
  -- or (b) To occupy a seat unless they are in possession of the stub or marked ticket.
  ⟨.statement, "", .yes, .no, "or (b) To occupy a seat unless they are in possession of the stub or marked ticket.", [], (.fact "or (b) To occupy a seat unless they are in possession of the stub or marked ticket."), .nonoperative, 259250⟩,
  -- (2) For the purposes of 523 CMR 11.08:
  ⟨.statement, "", .yes, .no, "(2) For the purposes of 523 CMR 11.08:", [], (.fact "(2) For the purposes of 523 CMR 11.08:"), .nonoperative, 259251⟩,
  -- (a) “Stub” means that part of the ticket retained by a person entering the arena after the ticket has been collected, whether paper or electronic.
  ⟨.definition, "“Stub”", .yes, .no, "that part of the ticket retained by a person entering the arena after the ticket has been collected, whether paper or electronic", [], (.fact "that part of the ticket retained by a person entering the arena after the ticket has been collected, whether paper or electronic"), .review, 259252⟩,
  -- (b) “Ticket” means that part of the ticket, actual or electronically inventoried, retained by the promoter upon a person’s entrance to the arena.
  ⟨.definition, "“Ticket”", (.fact "upon a person’s entrance to the arena"), .no, "that part of the ticket, actual or electronically inventoried, retained by the promoter", [], (.fact "that part of the ticket, actual or electronically inventoried, retained by the promoter"), .review, 259253⟩,
  -- (3) If the tickets are of the electronic variety, all tickets must be properly scanned prior to admission into the venue.
  ⟨.duty, "all tickets", (.fact "If the tickets are of the electronic variety"), .no, "be properly scanned prior to admission into the venue", [], (.fact "be properly scanned prior to admission into the venue"), .review, 259254⟩
]
def art14514 : Article := ⟨14514,"523 CMR 11.08",art14514p0⟩

-- 523 CMR 11.09 https://www.mass.gov/regulations/523-CMR-1100-tickets-and-admissions
def art14515p0 : Array Rule := #[
  -- Once an individual gains entry to a venue by way of ticket, the individual shall only be readmitted after leaving if the individual presents a ticket stub or other evidence of admission and a notation by way of hand stamp or other similar marking indicating that they have been permitted to re-enter.
  ⟨.duty, "Once an individual gains entry to a venue by way of ticket, the individual", (.fact "if the individual presents a ticket stub or other evidence of admission and a notation by way of hand stamp or other similar marking indicating that they have been permitted to re-enter"), .no, "only be readmitted after leaving", [], (.fact "only be readmitted after leaving"), .review, 259255⟩,
  -- REGULATORY AUTHORITY 523 CMR 11.00: M.G.L. c. 147, § 46.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 523 CMR 11.00: M.G.L. c. 147, § 46.", [], (.fact "REGULATORY AUTHORITY 523 CMR 11.00: M.G.L. c. 147, § 46."), .nonoperative, 259256⟩
]
def art14515 : Article := ⟨14515,"523 CMR 11.09",art14515p0⟩

-- 523 CMR 12.01 https://www.mass.gov/regulations/523-CMR-1200-facilities-equipment-and-supplies
def art14516p0 : Array Rule := #[
  -- (1) Each promoter is responsible for and must correct any violation of 523 CMR or the Department of Public Health regarding the sanitary condition of dressing rooms, showers, water bottles, towels or other equipment.
  ⟨.duty, "Each promoter is responsible for and", .yes, .no, "correct any violation of 523 CMR or the Department of Public Health regarding the sanitary condition of dressing rooms, showers, water bottles, towels or other equipment", [], (.fact "correct any violation of 523 CMR or the Department of Public Health regarding the sanitary condition of dressing rooms, showers, water bottles, towels or other equipment"), .review, 259257⟩,
  -- (2) The promoter shall be responsible to supply bio-waste disposable bags in each dressing room and ring or cage side.
  ⟨.duty, "The promoter", .yes, .no, "be responsible to supply bio-waste disposable bags in each dressing room and ring or cage side", [], (.fact "be responsible to supply bio-waste disposable bags in each dressing room and ring or cage side"), .review, 259258⟩,
  -- In addition, the promoter shall be responsible to ensure that the event venue can provide adequate running water essential to hand washing and the provision of temporary or emergency treatment as required by 523 CMR 13.07(3).
  ⟨.duty, "In addition, the promoter", .yes, .no, "be responsible to ensure that the event venue can provide adequate running water essential to hand washing and the provision of temporary or emergency treatment as required by 523 CMR 13.07(3)", [], (.fact "be responsible to ensure that the event venue can provide adequate running water essential to hand washing and the provision of temporary or emergency treatment as required by 523 CMR 13.07(3)"), .review, 259259⟩,
  -- (3) Physicians and representatives of the Commission shall make a particular examination before or during each program of unarmed combat to discover any violation of 523 CMR or obvious unsanitary condition, and any such violation must be reported to the Commission immediately.
  ⟨.duty, "Physicians and representatives of the Commission", .yes, .no, "make a particular examination before or during each program of unarmed combat to discover any violation of 523 CMR or obvious unsanitary condition, and any such violation must be reported to the Commission immediately", [], (.fact "make a particular examination before or during each program of unarmed combat to discover any violation of 523 CMR or obvious unsanitary condition, and any such violation must be reported to the Commission immediately"), .review, 259260⟩
]
def art14516 : Article := ⟨14516,"523 CMR 12.01",art14516p0⟩

-- 523 CMR 12.02 https://www.mass.gov/regulations/523-CMR-1200-facilities-equipment-and-supplies
def art14517p0 : Array Rule := #[
  -- to Emergency Services, Facilities and Personnel;
  ⟨.statement, "", .yes, .no, "to Emergency Services, Facilities and Personnel;", [], (.fact "to Emergency Services, Facilities and Personnel;"), .nonoperative, 259261⟩,
  -- Police Officers (1) A program of unarmed combat must not be held unless an ambulance and two persons certified by the Commonwealth of Massachusetts as advanced emergency medical technicians certified to provide advanced life support (ALS) are present at the site of the program and able and available to transport an unarmed combatant to a medical facility.
  ⟨.ban, "Police Officers (1) A program of unarmed combat", .yes, (.fact "unless an ambulance and two persons certified by the Commonwealth of Massachusetts as advanced emergency medical technicians certified to provide advanced life support (ALS) are present at the site of the program and able and available to transport an unarmed combatant to a medical facility"), "be held", [], (.fact "be held"), .review, 259262⟩,
  -- (2) If the ambulance or advanced emergency medical technicians leave the site of the program to transport an unarmed combatant to a medical facility, the program of unarmed combat must not continue until another ambulance or replacements for the advanced emergency medical technicians are present and available.
  ⟨.ban, "the program of unarmed combat", (.fact "If the ambulance or advanced emergency medical technicians leave the site of the program to transport an unarmed combatant to a medical facility"), .no, "continue until another ambulance or replacements for the advanced emergency medical technicians are present and available", [], (.fact "continue until another ambulance or replacements for the advanced emergency medical technicians are present and available"), .review, 259263⟩,
  -- (3) If an ambulance is not available because of the location of the site, the highest level of medical transport in that locale must be present and able and available to transport an unarmed combatant to a medical facility.
  ⟨.duty, "the highest level of medical transport in", (.both (.fact "If an ambulance is not available because of the location of the site") (.fact "that locale")), .no, "be present and able and available to transport an unarmed combatant to a medical facility", [], (.fact "be present and able and available to transport an unarmed combatant to a medical facility"), .review, 259264⟩,
  -- If the advanced emergency medical technicians are not available because of the location of the site, two persons with the highest level of training as emergency medical technicians in that locale must be present and able and available to treat an unarmed combatant.
  ⟨.duty, "two persons with the highest level of training as emergency medical technicians in", (.both (.fact "If the advanced emergency medical technicians are not available because of the location of the site") (.fact "that locale")), .no, "be present and able and available to treat an unarmed combatant", [], (.fact "be present and able and available to treat an unarmed combatant"), .review, 259265⟩,
  -- (4) The medical personnel described in 523 CMR 12.02:
  ⟨.statement, "", .yes, .no, "(4) The medical personnel described in 523 CMR 12.02:", [], (.fact "(4) The medical personnel described in 523 CMR 12.02:"), .nonoperative, 259266⟩,
  -- (a) Must be designated to render service only to the unarmed combatants in the program.
  ⟨.duty, "", .yes, .no, "be designated to render service only to the unarmed combatants in the program", [], (.fact "be designated to render service only to the unarmed combatants in the program"), .review, 259267⟩,
  -- (b) Shall position themselves and their equipment in a location at or near the ring or, if the program is being held in a fenced area, at or near the fenced area, that they and the ringside physician deem appropriate.
  ⟨.duty, "", (.fact "if the program is being held in a fenced area, at or near the fenced area, that they and the ringside physician deem appropriate"), .no, "position themselves and their equipment in a location at or near the ring or", [], (.fact "position themselves and their equipment in a location at or near the ring or"), .review, 259268⟩,
  -- (5) For purposes of 523 CMR 12.02, a program of unarmed combat begins with the commencement of the first bout and ends when the last unarmed combatant leaves the site of the program.
  ⟨.statement, "", .yes, .no, "(5) For purposes of 523 CMR 12.02, a program of unarmed combat begins with the commencement of the first bout and ends when the last unarmed combatant leaves the site of the program.", [], (.fact "(5) For purposes of 523 CMR 12.02, a program of unarmed combat begins with the commencement of the first bout and ends when the last unarmed combatant leaves the site of the program."), .nonoperative, 259269⟩,
  -- 1/27/17 (Mass. Register #1331) (6) The promoter shall arrange for the presence of at least two police officers at the event, or as otherwise directed by the Commission.
  ⟨.duty, "1/27/17 (Mass. Register #1331) (6) The promoter", .yes, .no, "arrange for the presence of at least two police officers at the event, or as otherwise directed by the Commission", [], (.fact "arrange for the presence of at least two police officers at the event, or as otherwise directed by the Commission"), .review, 259270⟩,
  -- No event may proceed or continue on once begun without the presence of the police officers.
  ⟨.ban, "event", .yes, .no, "proceed or continue on once begun without the presence of the police officers", [], (.fact "proceed or continue on once begun without the presence of the police officers"), .review, 259271⟩
]
def art14517 : Article := ⟨14517,"523 CMR 12.02",art14517p0⟩

-- 523 CMR 12.03 https://www.mass.gov/regulations/523-CMR-1200-facilities-equipment-and-supplies
def art14518p0 : Array Rule := #[
  -- Each promoter of a program of unarmed combat shall arrange to have emergency equipment on the premises where the program is to be held.
  ⟨.duty, "Each promoter of a program of unarmed combat", (.fact "where the program is to be held"), .no, "arrange to have emergency equipment on the premises", [], (.fact "arrange to have emergency equipment on the premises"), .draft, 259272⟩,
  -- The emergency equipment must include, but is not limited to:
  ⟨.duty, "The emergency equipment", .yes, .no, "include, but is not limited to", [], (.fact "include, but is not limited to"), .review, 259273⟩,
  -- (1) Blankets; (2) A stretcher; (3) A bottle of smelling salts;
  ⟨.statement, "", .yes, .no, "(1) Blankets; (2) A stretcher; (3) A bottle of smelling salts;", [], (.fact "(1) Blankets; (2) A stretcher; (3) A bottle of smelling salts;"), .nonoperative, 259274⟩,
  -- (4) Bandages; (5) Surgical tape; (6) Splints;
  ⟨.statement, "", .yes, .no, "(4) Bandages; (5) Surgical tape; (6) Splints;", [], (.fact "(4) Bandages; (5) Surgical tape; (6) Splints;"), .nonoperative, 259275⟩,
  -- (7) A pair of scissors; (8) A soft collar and a hard collar;
  ⟨.statement, "", .yes, .no, "(7) A pair of scissors; (8) A soft collar and a hard collar;", [], (.fact "(7) A pair of scissors; (8) A soft collar and a hard collar;"), .nonoperative, 259276⟩,
  -- (9) An airway; (10) Sterile surgical gloves;
  ⟨.statement, "", .yes, .no, "(9) An airway; (10) Sterile surgical gloves;", [], (.fact "(9) An airway; (10) Sterile surgical gloves;"), .nonoperative, 259277⟩,
  -- and (11) At least one one-piece warmup mat per dressing room.
  ⟨.statement, "", .yes, .no, "and (11) At least one one-piece warmup mat per dressing room.", [], (.fact "and (11) At least one one-piece warmup mat per dressing room."), .nonoperative, 259278⟩
]
def art14518 : Article := ⟨14518,"523 CMR 12.03",art14518p0⟩

-- 523 CMR 12.04 https://www.mass.gov/regulations/523-CMR-1200-facilities-equipment-and-supplies
def art14519p0 : Array Rule := #[
  -- (1) On the day of a contest or exhibition, only the following people are allowed in the dressing room of an unarmed combatant:
  ⟨.statement, "", .yes, .no, "(1) On the day of a contest or exhibition, only the following people are allowed in the dressing room of an unarmed combatant:", [], (.fact "(1) On the day of a contest or exhibition, only the following people are allowed in the dressing room of an unarmed combatant:"), .nonoperative, 259279⟩,
  -- (a) The manager of the unarmed combatant;
  ⟨.statement, "", .yes, .no, "(a) The manager of the unarmed combatant;", [], (.fact "(a) The manager of the unarmed combatant;"), .nonoperative, 259280⟩,
  -- (b) The seconds of the unarmed combatant;
  ⟨.statement, "", .yes, .no, "(b) The seconds of the unarmed combatant;", [], (.fact "(b) The seconds of the unarmed combatant;"), .nonoperative, 259281⟩,
  -- (c) Any representative of the promoter;
  ⟨.statement, "", .yes, .no, "(c) Any representative of the promoter;", [], (.fact "(c) Any representative of the promoter;"), .nonoperative, 259282⟩,
  -- and (d) Any representative of the Commission.
  ⟨.statement, "", .yes, .no, "and (d) Any representative of the Commission.", [], (.fact "and (d) Any representative of the Commission."), .nonoperative, 259283⟩,
  -- (2) The promoter shall furnish security at the entrance to the dressing rooms to enforce 523 CMR 12.04.
  ⟨.duty, "The promoter", .yes, .no, "furnish security at the entrance to the dressing rooms to enforce 523 CMR 12.04", [], (.fact "furnish security at the entrance to the dressing rooms to enforce 523 CMR 12.04"), .review, 259284⟩,
  -- (3) The promoter of a contest or exhibition between female unarmed combatants shall provide them with adequate dressing rooms separate from the male competitors.
  ⟨.duty, "The promoter of a contest or exhibition between female unarmed combatants", .yes, .no, "provide them with adequate dressing rooms separate from the male competitors", [], (.fact "provide them with adequate dressing rooms separate from the male competitors"), .draft, 259285⟩
]
def art14519 : Article := ⟨14519,"523 CMR 12.04",art14519p0⟩

-- 523 CMR 12.05 https://www.mass.gov/regulations/523-CMR-1200-facilities-equipment-and-supplies
def art14520p0 : Array Rule := #[
  -- The gloves used in a contest or exhibition must meet the following requirements and be delivered to the Commission one hour prior to the commencement of the first match of the event:
  ⟨.duty, "The gloves used in a contest or exhibition", .yes, .no, "meet the following requirements and be delivered to the Commission one hour prior to the commencement of the first match of the event", [], (.fact "meet the following requirements and be delivered to the Commission one hour prior to the commencement of the first match of the event"), .review, 259286⟩,
  -- (1) The gloves must be examined by the representative of the Commission and the referee.
  ⟨.duty, "The gloves", .yes, .no, "be examined by the representative of the Commission and the referee", [], (.fact "be examined by the representative of the Commission and the referee"), .review, 259287⟩,
  -- If padding in any glove is found to be misplaced or lumpy or if any glove is found to be imperfect, the glove must be changed before the contest or exhibition starts.
  ⟨.duty, "the glove", (.either (.fact "If padding in any glove is found to be misplaced or lumpy") (.fact "if any glove is found to be imperfect")), .no, "be changed before the contest or exhibition starts", [], (.fact "be changed before the contest or exhibition starts"), .review, 259288⟩,
  -- No breaking, roughing or twisting of gloves is permitted.
  ⟨.statement, "", .yes, .no, "No breaking, roughing or twisting of gloves is permitted.", [], (.fact "No breaking, roughing or twisting of gloves is permitted."), .nonoperative, 259289⟩,
  -- (2) If the gloves to be used have been used before, they must be whole, clean and in sanitary condition.
  ⟨.duty, "they", (.fact "If the gloves to be used have been used before"), .no, "be whole, clean and in sanitary condition", [], (.fact "be whole, clean and in sanitary condition"), .review, 259290⟩,
  -- The gloves are subject to inspection by the referee and a representative of the Commission.
  ⟨.scope, "The gloves", .yes, .no, "inspection by the referee and a representative of the Commission", [], (.fact "inspection by the referee and a representative of the Commission"), .review, 259291⟩,
  -- If a glove is found to be unfit, it must be replaced with a glove that meets the requirements of 523 CMR 12.05.
  ⟨.duty, "it", (.fact "If a glove is found to be unfit"), .no, "be replaced with a glove that meets the requirements of 523 CMR 12.05", [], (.fact "be replaced with a glove that meets the requirements of 523 CMR 12.05"), .review, 259292⟩,
  -- (3) Each promoter must have an extra set of gloves of the appropriate weight available to be used in case a glove is broken or otherwise damaged during the course of a contest or exhibition.
  ⟨.duty, "Each promoter", .yes, .no, "have an extra set of gloves of the appropriate weight available to be used in case a glove is broken or otherwise damaged during the course of a contest or exhibition", [], (.fact "have an extra set of gloves of the appropriate weight available to be used in case a glove is broken or otherwise damaged during the course of a contest or exhibition"), .review, 259293⟩,
  -- (4) In accordance with M.G.L. c. 147, § 38, for contests or exhibitions of boxing and kickboxing, whether professional or amateur, each unarmed combatant must wear gloves which weigh not less than eight ounces and not more than ten ounces, except that the Commission will set the weight of the gloves to be used in a championship contest.
  ⟨.duty, "In accordance with M.G.L. c. 147, § 38, for contests or exhibitions of boxing and kickboxing, whether professional or amateur, each unarmed combatant", .yes, (.fact "except that the Commission will set the weight of the gloves to be used in a championship contest"), "wear gloves which weigh not less than eight ounces and not more than ten ounces", [], (.fact "wear gloves which weigh not less than eight ounces and not more than ten ounces"), .review, 259294⟩,
  -- All gloves must have the distal portion of the thumb attached to the body of the glove so as to minimize the possibility of injury to an opponent's eye.
  ⟨.duty, "All gloves", .yes, .no, "have the distal portion of the thumb attached to the body of the glove so as to minimize the possibility of injury to an opponent's eye", [], (.fact "have the distal portion of the thumb attached to the body of the glove so as to minimize the possibility of injury to an opponent's eye"), .draft, 259295⟩,
  -- (5) In accordance with M.G.L. c. 147, § 38, for contests or exhibitions of mixed martial arts, professional unarmed combatants must wear gloves weighing four ounces and amateur unarmed combatants must wear gloves weighing seven ounces.
  ⟨.duty, "In accordance with M.G.L. c. 147, § 38, for contests or exhibitions of mixed martial arts, professional unarmed combatants", .yes, .no, "wear gloves weighing four ounces and amateur unarmed combatants must wear gloves weighing seven ounces", [], (.fact "wear gloves weighing four ounces and amateur unarmed combatants must wear gloves weighing seven ounces"), .review, 259296⟩
]
def art14520 : Article := ⟨14520,"523 CMR 12.05",art14520p0⟩

-- 523 CMR 12.06 https://www.mass.gov/regulations/523-CMR-1200-facilities-equipment-and-supplies
def art14521p0 : Array Rule := #[
  -- Bandages are not required, but, where employed shall meet the following requirements:
  ⟨.duty, "Bandages are not required, but", (.fact "where employed"), .no, "meet the following requirements", [], (.fact "meet the following requirements"), .review, 259297⟩,
  -- (1) Bandages on the hand of an unarmed combatant may not exceed one winding of surgeon's adhesive tape, not over two inches wide, placed directly on the hand to protect the part of the hand near the wrist.
  ⟨.ban, "Bandages on the hand of an unarmed combatant", .yes, .no, "exceed one winding of surgeon's adhesive tape, not over two inches wide, placed directly on the hand to protect the part of the hand near the wrist", [], (.fact "exceed one winding of surgeon's adhesive tape, not over two inches wide, placed directly on the hand to protect the part of the hand near the wrist"), .draft, 259298⟩,
  -- The tape shall not touch or cover the knuckles.
  ⟨.ban, "The tape", .yes, .no, "touch or cover the knuckles", [], (.fact "touch or cover the knuckles"), .review, 259299⟩,
  -- A single layer of self-adhering sports tape is allowed to secure the wrap.
  ⟨.permission, "A single layer of self-adhering sports tape", .yes, .no, "secure the wrap", [], (.fact "secure the wrap"), .review, 259300⟩,
  -- (2) A bandage shall be a soft surgical bandage not over two inches wide, held in place by not more than ten feet of surgeon's adhesive tape for each hand.
  ⟨.construction, "A bandage", .yes, .no, "be a soft surgical bandage not over two inches wide, held in place by not more than ten feet of surgeon's adhesive tape for each hand", [], (.fact "be a soft surgical bandage not over two inches wide, held in place by not more than ten feet of surgeon's adhesive tape for each hand"), .review, 259301⟩,
  -- Up to one 15-yard roll of gauze bandage may be used to complete the wrappings for each hand.
  ⟨.permission, "Up to one 15-yard roll of gauze bandage", .yes, .no, "be used to complete the wrappings for each hand", [], (.fact "be used to complete the wrappings for each hand"), .review, 259302⟩,
  -- Strips of tape may be used between the fingers to hold down the bandages.
  ⟨.permission, "Strips of tape", .yes, .no, "be used between the fingers to hold down the bandages", [], (.fact "be used between the fingers to hold down the bandages"), .review, 259303⟩,
  -- (3) Bandages must be applied in the dressing room in the presence of a representative of the Commission and both unarmed combatants.
  ⟨.duty, "Bandages", .yes, .no, "be applied in the dressing room in the presence of a representative of the Commission and both unarmed combatants", [], (.fact "be applied in the dressing room in the presence of a representative of the Commission and both unarmed combatants"), .review, 259304⟩,
  -- Either unarmed combatant may waive his or her privilege of witnessing the bandaging of his or her opponent’s hands.
  ⟨.permission, "Either unarmed combatant", .yes, .no, "waive his or her privilege of witnessing the bandaging of his or her opponent’s hands", [], (.fact "waive his or her privilege of witnessing the bandaging of his or her opponent’s hands"), .review, 259305⟩,
  -- (4) At the completion of the hand wrap, each shall be marked by a Deputy Commissioner indicating that it was performed in compliance with 523 CMR 12.06.
  ⟨.duty, "At the completion of the hand wrap, each", .yes, .no, "be marked by a Deputy Commissioner indicating that it was performed in compliance with 523 CMR 12.06", [], (.fact "be marked by a Deputy Commissioner indicating that it was performed in compliance with 523 CMR 12.06"), .review, 259306⟩
]
def art14521 : Article := ⟨14521,"523 CMR 12.06",art14521p0⟩

-- 523 CMR 12.07 https://www.mass.gov/regulations/523-CMR-1200-facilities-equipment-and-supplies
def art14522p0 : Array Rule := #[
  -- (1) The chief second shall equip themselves with:
  ⟨.duty, "The chief second", .yes, .no, "equip themselves with", [], (.fact "equip themselves with"), .review, 259307⟩,
  -- (a) A clear plastic water bottle; (b) A bucket containing ice;
  ⟨.statement, "", .yes, .no, "(a) A clear plastic water bottle; (b) A bucket containing ice;", [], (.fact "(a) A clear plastic water bottle; (b) A bucket containing ice;"), .nonoperative, 259308⟩,
  -- (c) A solution or product of a kind approved by the Commission for stopping hemorrhaging;
  ⟨.statement, "", .yes, .no, "(c) A solution or product of a kind approved by the Commission for stopping hemorrhaging;", [], (.fact "(c) A solution or product of a kind approved by the Commission for stopping hemorrhaging;"), .nonoperative, 259309⟩,
  -- (d) Adhesive tape; (e) Gauze; (f) Scissors;
  ⟨.statement, "", .yes, .no, "(d) Adhesive tape; (e) Gauze; (f) Scissors;", [], (.fact "(d) Adhesive tape; (e) Gauze; (f) Scissors;"), .nonoperative, 259310⟩,
  -- and (g) One extra mouthpiece. (2) No ammonia or other smelling salts type agents may be used in the ring.
  ⟨.permission, "and (g) One extra mouthpiece. (2) No ammonia or other smelling salts type agents", .yes, .no, "be used in the ring", [], (.fact "be used in the ring"), .review, 259311⟩,
  -- (3) The ringside physician or Commission’s representative may, at any time, inspect the contents of the chief second’s first-aid kit.
  ⟨.permission, "The ringside physician or Commission’s representative", .yes, .no, "at any time, inspect the contents of the chief second’s first-aid kit", [], (.fact "at any time, inspect the contents of the chief second’s first-aid kit"), .draft, 259312⟩
]
def art14522 : Article := ⟨14522,"523 CMR 12.07",art14522p0⟩

-- 523 CMR 12.08 https://www.mass.gov/regulations/523-CMR-1200-facilities-equipment-and-supplies
def art14523p0 : Array Rule := #[
  -- A boxing or kickboxing ring must meet the following requirements:
  ⟨.duty, "A boxing or kickboxing ring", .yes, .no, "meet the following requirements", [], (.fact "meet the following requirements"), .review, 259313⟩,
  -- (1) The ring must be 20 feet square within the ropes.
  ⟨.duty, "The ring", .yes, .no, "be 20 feet square within the ropes", [], (.fact "be 20 feet square within the ropes"), .review, 259314⟩,
  -- The ring floor must extend at least 18 inches beyond the ropes.
  ⟨.duty, "The ring floor", .yes, .no, "extend at least 18 inches beyond the ropes", [⟨"at least 18 inches",.ge,18,1,"inch"⟩], (.fact "extend at least 18 inches beyond the ropes"), .draft, 259315⟩,
  -- The ring floor must be padded with ensolite or another similar closed-cell foam.
  ⟨.duty, "The ring floor", .yes, .no, "be padded with ensolite or another similar closed-cell foam", [], (.fact "be padded with ensolite or another similar closed-cell foam"), .review, 259316⟩,
  -- Padding must extend beyond the ring ropes and over the edge of the platform, with a top covering of canvas, duck or similar material tightly stretched and laced to the ring platform.
  ⟨.duty, "Padding", .yes, .no, "extend beyond the ring ropes and over the edge of the platform, with a top covering of canvas, duck or similar material tightly stretched and laced to the ring platform", [], (.fact "extend beyond the ring ropes and over the edge of the platform, with a top covering of canvas, duck or similar material tightly stretched and laced to the ring platform"), .review, 259317⟩,
  -- Material that tends to gather in lumps or ridges must not be used.
  ⟨.ban, "Material", (.fact "that tends to gather in lumps or ridges"), .no, "be used", [], (.fact "be used"), .review, 259318⟩,
  -- (2) The ring platform must not be more than five feet above the floor of the building and must have suitable steps for the use of the unarmed combatants.
  ⟨.ban, "The ring platform", .yes, .no, "be more than five feet above the floor of the building and must have suitable steps for the use of the unarmed combatants", [⟨"more than five feet",.gt,5,1,"feet"⟩], (.fact "be more than five feet above the floor of the building and must have suitable steps for the use of the unarmed combatants"), .review, 259319⟩,
  -- Ring posts must be made of metal, not more than three inches in diameter, extending from the floor of the building to a height of 58 inches above the ring floor.
  ⟨.duty, "Ring posts", .yes, .no, "be made of metal, not more than three inches in diameter, extending from the floor of the building to a height of 58 inches above the ring floor", [⟨"not more than three inches",.le,3,1,"inch"⟩], (.fact "be made of metal, not more than three inches in diameter, extending from the floor of the building to a height of 58 inches above the ring floor"), .review, 259320⟩,
  -- Ring posts must be at least 18 inches away from the ring ropes.
  ⟨.duty, "Ring posts", .yes, .no, "be at least 18 inches away from the ring ropes", [⟨"at least 18 inches",.ge,18,1,"inch"⟩], (.fact "be at least 18 inches away from the ring ropes"), .review, 259321⟩,
  -- (3) There must be four ring ropes, not less than one inch in diameter and wrapped in soft material.
  ⟨.duty, "There", .yes, .no, "be four ring ropes, not less than one inch in diameter and wrapped in soft material", [], (.fact "be four ring ropes, not less than one inch in diameter and wrapped in soft material"), .review, 259322⟩,
  -- The lower rope must be 18 inches above the ring floor.
  ⟨.duty, "The lower rope", .yes, .no, "be 18 inches above the ring floor", [], (.fact "be 18 inches above the ring floor"), .review, 259323⟩,
  -- (4) Except as otherwise provided in 523 CMR 12.08(5), there must not be any obstruction or object, including, without limitation, a triangular border, on any part of the ring floor.
  ⟨.ban, "there", .yes, (.fact "Except as otherwise provided in 523 CMR 12.08(5)"), "be any obstruction or object, including, without limitation, a triangular border, on any part of the ring floor", [], (.fact "be any obstruction or object, including, without limitation, a triangular border, on any part of the ring floor"), .review, 259324⟩,
  -- (5) There may be one or two triangular borders on the ring apron under the following conditions:
  ⟨.permission, "There", .yes, .no, "be one or two triangular borders on the ring apron under the following conditions", [], (.fact "be one or two triangular borders on the ring apron under the following conditions"), .review, 259325⟩,
  -- (a) There must be a minimum of 24 inches from the edge of the bottom rope to the apron edge.
  ⟨.construction, "There", .yes, .no, "be a minimum of 24 inches from the edge of the bottom rope to the apron edge", [], (.fact "be a minimum of 24 inches from the edge of the bottom rope to the apron edge"), .review, 259326⟩,
  -- (b) If two triangular borders are being used, both triangular borders must be placed on the same side of the ring.
  ⟨.duty, "both triangular borders", (.fact "If two triangular borders are being used"), .no, "be placed on the same side of the ring", [], (.fact "be placed on the same side of the ring"), .review, 259327⟩,
  -- (c) The dimensions of a triangular border may not be more than five inches in height or more than 48 inches in length.
  ⟨.ban, "The dimensions of a triangular border", .yes, .no, "be more than five inches in height or more than 48 inches in length", [⟨"more than five inches",.gt,5,1,"inch"⟩, ⟨"more than 48 inches",.gt,48,1,"inch"⟩], (.fact "be more than five inches in height or more than 48 inches in length"), .review, 259328⟩,
  -- (d) The seats immediately behind a triangular border must be raised from the arena floor by an amount equal to the height of the triangular border.
  ⟨.duty, "The seats immediately behind a triangular border", .yes, .no, "be raised from the arena floor by an amount equal to the height of the triangular border", [], (.fact "be raised from the arena floor by an amount equal to the height of the triangular border"), .review, 259329⟩,
  -- (e) A triangular border must be placed at the outermost edge of the apron and secured to the apron floor by Velcro or a similar fastener.
  ⟨.duty, "A triangular border", .yes, .no, "be placed at the outermost edge of the apron and secured to the apron floor by Velcro or a similar fastener", [], (.fact "be placed at the outermost edge of the apron and secured to the apron floor by Velcro or a similar fastener"), .review, 259330⟩,
  -- (f) A triangular border must be removed immediately upon the request of a representative of the Commission.
  ⟨.duty, "A triangular border", (.fact "upon the request of a representative of the Commission"), .no, "be removed immediately", [], (.fact "be removed immediately"), .review, 259331⟩,
  -- (g) The promoter must provide the Commission with a letter from the site of the program of unarmed combat stating that the site has no objection to the use of triangular borders.
  ⟨.duty, "The promoter", .yes, .no, "provide the Commission with a letter from the site of the program of unarmed combat stating that the site has no objection to the use of triangular borders", [], (.fact "provide the Commission with a letter from the site of the program of unarmed combat stating that the site has no objection to the use of triangular borders"), .draft, 259332⟩
]
def art14523 : Article := ⟨14523,"523 CMR 12.08",art14523p0⟩

-- 523 CMR 12.09 https://www.mass.gov/regulations/523-CMR-1200-facilities-equipment-and-supplies
def art14524p0 : Array Rule := #[
  -- (1) Mixed martial arts contests and exhibitions may be held in a ring or in a fenced area.
  ⟨.permission, "Mixed martial arts contests and exhibitions", .yes, .no, "be held in a ring or in a fenced area", [], (.fact "be held in a ring or in a fenced area"), .review, 259333⟩,
  -- (2) A ring used for a contest or exhibition of mixed martial arts must meet the following requirements:
  ⟨.duty, "A ring used for a contest or exhibition of mixed martial arts", .yes, .no, "meet the following requirements", [], (.fact "meet the following requirements"), .review, 259334⟩,
  -- (a) The ring must be no smaller than 20 feet square and no larger than 32 feet square within the ropes.
  ⟨.duty, "The ring", .yes, .no, "be no smaller than 20 feet square and no larger than 32 feet square within the ropes", [], (.fact "be no smaller than 20 feet square and no larger than 32 feet square within the ropes"), .review, 259335⟩,
  -- (b) The ring floor must extend at least 18 inches beyond the ropes.
  ⟨.duty, "The ring floor", .yes, .no, "extend at least 18 inches beyond the ropes", [⟨"at least 18 inches",.ge,18,1,"inch"⟩], (.fact "extend at least 18 inches beyond the ropes"), .draft, 259336⟩,
  -- The ring floor must be padded with ensolite or another similar closed-cell foam, with at least a one-inch layer of foam padding.
  ⟨.duty, "The ring floor", .yes, .no, "be padded with ensolite or another similar closed-cell foam, with at least a one-inch layer of foam padding", [], (.fact "be padded with ensolite or another similar closed-cell foam, with at least a one-inch layer of foam padding"), .review, 259337⟩,
  -- Padding must extend beyond the ring ropes and over the edge of the platform, with a top covering of canvas, duck or similar material tightly stretched and laced to the ring platform.
  ⟨.duty, "Padding", .yes, .no, "extend beyond the ring ropes and over the edge of the platform, with a top covering of canvas, duck or similar material tightly stretched and laced to the ring platform", [], (.fact "extend beyond the ring ropes and over the edge of the platform, with a top covering of canvas, duck or similar material tightly stretched and laced to the ring platform"), .review, 259338⟩,
  -- Material that tends to gather in lumps or ridges must not be used.
  ⟨.ban, "Material", (.fact "that tends to gather in lumps or ridges"), .no, "be used", [], (.fact "be used"), .review, 259339⟩,
  -- (c) The ring platform must not be more than four feet above the floor of the building and must have suitable steps for the use of the unarmed combatants.
  ⟨.ban, "The ring platform", .yes, .no, "be more than four feet above the floor of the building and must have suitable steps for the use of the unarmed combatants", [⟨"more than four feet",.gt,4,1,"feet"⟩], (.fact "be more than four feet above the floor of the building and must have suitable steps for the use of the unarmed combatants"), .review, 259340⟩,
  -- (d) Ring posts must be made of metal, not more than three inches in diameter, extending from the floor of the building to a minimum height of 58 inches above the ring floor, and must be properly padded in a manner approved by the Commission.
  ⟨.duty, "Ring posts", .yes, .no, "be made of metal, not more than three inches in diameter, extending from the floor of the building to a minimum height of 58 inches above the ring floor, and must be properly padded in a manner approved by the Commission", [⟨"not more than three inches",.le,3,1,"inch"⟩], (.both (.fact "be made of metal, not more than three inches in diameter, extending from the floor of the building to a minimum height of 58 inches above the ring floor,") (.fact "be properly padded in a manner approved by the Commission")), .review, 259341⟩,
  -- Ring posts must be at least 18 inches away from the ring ropes.
  ⟨.duty, "Ring posts", .yes, .no, "be at least 18 inches away from the ring ropes", [⟨"at least 18 inches",.ge,18,1,"inch"⟩], (.fact "be at least 18 inches away from the ring ropes"), .review, 259342⟩,
  -- (e) There must be five ring ropes, not less than one inch in diameter and wrapped in soft material.
  ⟨.duty, "There", .yes, .no, "be five ring ropes, not less than one inch in diameter and wrapped in soft material", [], (.fact "be five ring ropes, not less than one inch in diameter and wrapped in soft material"), .review, 259343⟩,
  -- The lowest ring rope must be 12 inches above the ring floor.
  ⟨.duty, "The lowest ring rope", .yes, .no, "be 12 inches above the ring floor", [], (.fact "be 12 inches above the ring floor"), .review, 259344⟩,
  -- (f) There must not be any obstruction or object, including, without limitation, a triangular border, on any part of the ring floor.
  ⟨.ban, "There", .yes, .no, "be any obstruction or object, including, without limitation, a triangular border, on any part of the ring floor", [], (.fact "be any obstruction or object, including, without limitation, a triangular border, on any part of the ring floor"), .review, 259345⟩,
  -- (3) There may be one or two triangular borders on the ring apron under the following conditions:
  ⟨.permission, "There", .yes, .no, "be one or two triangular borders on the ring apron under the following conditions", [], (.fact "be one or two triangular borders on the ring apron under the following conditions"), .review, 259346⟩,
  -- (a) There must be a minimum of 24 inches from the edge of the bottom rope to the apron edge.
  ⟨.construction, "There", .yes, .no, "be a minimum of 24 inches from the edge of the bottom rope to the apron edge", [], (.fact "be a minimum of 24 inches from the edge of the bottom rope to the apron edge"), .review, 259347⟩,
  -- (b) If two triangular borders are being used, both triangular borders must be placed on the same side of the ring.
  ⟨.duty, "both triangular borders", (.fact "If two triangular borders are being used"), .no, "be placed on the same side of the ring", [], (.fact "be placed on the same side of the ring"), .review, 259348⟩,
  -- (c) The dimensions of a triangular border may not be more than five inches in height or more than 48 inches in length.
  ⟨.ban, "The dimensions of a triangular border", .yes, .no, "be more than five inches in height or more than 48 inches in length", [⟨"more than five inches",.gt,5,1,"inch"⟩, ⟨"more than 48 inches",.gt,48,1,"inch"⟩], (.fact "be more than five inches in height or more than 48 inches in length"), .review, 259349⟩,
  -- (d) The seats immediately behind a triangular border must be raised from the arena floor by an amount equal to the height of the triangular border.
  ⟨.duty, "The seats immediately behind a triangular border", .yes, .no, "be raised from the arena floor by an amount equal to the height of the triangular border", [], (.fact "be raised from the arena floor by an amount equal to the height of the triangular border"), .review, 259350⟩,
  -- (e) A triangular border must be placed at the outermost edge of the apron and secured to the apron floor by Velcro or a similar fastener.
  ⟨.duty, "A triangular border", .yes, .no, "be placed at the outermost edge of the apron and secured to the apron floor by Velcro or a similar fastener", [], (.fact "be placed at the outermost edge of the apron and secured to the apron floor by Velcro or a similar fastener"), .review, 259351⟩,
  -- (f) A triangular border must be removed immediately upon the request of a representative of the Commission.
  ⟨.duty, "A triangular border", (.fact "upon the request of a representative of the Commission"), .no, "be removed immediately", [], (.fact "be removed immediately"), .review, 259352⟩,
  -- (g) The promoter must provide the Commission with a letter from the site of the program of unarmed combat stating that the site has no objection to the use of triangular borders.
  ⟨.duty, "The promoter", .yes, .no, "provide the Commission with a letter from the site of the program of unarmed combat stating that the site has no objection to the use of triangular borders", [], (.fact "provide the Commission with a letter from the site of the program of unarmed combat stating that the site has no objection to the use of triangular borders"), .draft, 259353⟩
]
def art14524 : Article := ⟨14524,"523 CMR 12.09",art14524p0⟩

-- 523 CMR 12.10 https://www.mass.gov/regulations/523-CMR-1200-facilities-equipment-and-supplies
def art14525p0 : Array Rule := #[
  -- There must be a bell, gong, or airhorn at the ring or, if the contest or exhibition is held in a fenced area, at the fenced area.
  ⟨.construction, "There", (.fact "if the contest or exhibition is held in a fenced area, at the fenced area"), .no, "be a bell, gong, or airhorn at the ring or", [], (.fact "be a bell, gong, or airhorn at the ring or"), .review, 259354⟩,
  -- The bell, gong, or airhorn must produce a clear tone easily heard by the unarmed combatants.
  ⟨.duty, "The bell, gong, or airhorn", .yes, .no, "produce a clear tone easily heard by the unarmed combatants", [], (.fact "produce a clear tone easily heard by the unarmed combatants"), .draft, 259355⟩,
  -- REGULATORY AUTHORITY 523 CMR 12.00: M.G.L. c. 147, § 46.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 523 CMR 12.00: M.G.L. c. 147, § 46.", [], (.fact "REGULATORY AUTHORITY 523 CMR 12.00: M.G.L. c. 147, § 46."), .nonoperative, 259356⟩
]
def art14525 : Article := ⟨14525,"523 CMR 12.10",art14525p0⟩

-- 523 CMR 13.01 https://www.mass.gov/regulations/523-CMR-1300-weight-classes-weigh-ins-pre-and-post-fight-physical-examinations-and-medical-conditions
def art14526p0 : Array Rule := #[
  -- (1) The weight classes for boxers and the weights for each class are shown in the following schedule:
  ⟨.statement, "", .yes, .no, "(1) The weight classes for boxers and the weights for each class are shown in the following schedule:", [], (.fact "(1) The weight classes for boxers and the weights for each class are shown in the following schedule:"), .nonoperative, 259357⟩,
  -- (a) Strawweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . up to 105 lbs.
  ⟨.statement, "", .yes, .no, "(a) Strawweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . up to 105 lbs.", [], (.fact "(a) Strawweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . up to 105 lbs."), .nonoperative, 259358⟩,
  -- (b) Light-Flyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 105 to 108 lbs.
  ⟨.statement, "", .yes, .no, "(b) Light-Flyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 105 to 108 lbs.", [], (.fact "(b) Light-Flyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 105 to 108 lbs."), .nonoperative, 259359⟩,
  -- (c) Flyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 108 to 112 lbs.
  ⟨.statement, "", .yes, .no, "(c) Flyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 108 to 112 lbs.", [], (.fact "(c) Flyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 108 to 112 lbs."), .nonoperative, 259360⟩,
  -- (d) Super Flyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 112 to 115 lbs.
  ⟨.statement, "", .yes, .no, "(d) Super Flyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 112 to 115 lbs.", [], (.fact "(d) Super Flyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 112 to 115 lbs."), .nonoperative, 259361⟩,
  -- (e) Bantamweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 115 to 118 lbs.
  ⟨.statement, "", .yes, .no, "(e) Bantamweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 115 to 118 lbs.", [], (.fact "(e) Bantamweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 115 to 118 lbs."), .nonoperative, 259362⟩,
  -- (f) Super Bantamweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 118 to 122 lbs.
  ⟨.statement, "", .yes, .no, "(f) Super Bantamweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 118 to 122 lbs.", [], (.fact "(f) Super Bantamweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 118 to 122 lbs."), .nonoperative, 259363⟩,
  -- (g) Featherweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 122 to 126 lbs.
  ⟨.statement, "", .yes, .no, "(g) Featherweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 122 to 126 lbs.", [], (.fact "(g) Featherweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 122 to 126 lbs."), .nonoperative, 259364⟩,
  -- (h) Super Featherweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 126 to 130 lbs.
  ⟨.statement, "", .yes, .no, "(h) Super Featherweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 126 to 130 lbs.", [], (.fact "(h) Super Featherweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 126 to 130 lbs."), .nonoperative, 259365⟩,
  -- (i) Lightweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 130 to 135 lbs.
  ⟨.statement, "", .yes, .no, "(i) Lightweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 130 to 135 lbs.", [], (.fact "(i) Lightweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 130 to 135 lbs."), .nonoperative, 259366⟩,
  -- (j) Super Lightweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 135 to 140 lbs.
  ⟨.statement, "", .yes, .no, "(j) Super Lightweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 135 to 140 lbs.", [], (.fact "(j) Super Lightweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 135 to 140 lbs."), .nonoperative, 259367⟩,
  -- (k) Welterweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 140 to 147 lbs.
  ⟨.statement, "", .yes, .no, "(k) Welterweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 140 to 147 lbs.", [], (.fact "(k) Welterweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 140 to 147 lbs."), .nonoperative, 259368⟩,
  -- (l) Super Welterweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 147 to 154 lbs.
  ⟨.statement, "", .yes, .no, "(l) Super Welterweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 147 to 154 lbs.", [], (.fact "(l) Super Welterweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 147 to 154 lbs."), .nonoperative, 259369⟩,
  -- (m) Middleweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 154 to 160 lbs.
  ⟨.statement, "", .yes, .no, "(m) Middleweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 154 to 160 lbs.", [], (.fact "(m) Middleweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 154 to 160 lbs."), .nonoperative, 259370⟩,
  -- (n) Super Middleweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 160 to 168 lbs.
  ⟨.statement, "", .yes, .no, "(n) Super Middleweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 160 to 168 lbs.", [], (.fact "(n) Super Middleweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 160 to 168 lbs."), .nonoperative, 259371⟩,
  -- (o) Light-heavyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 168 to 175 lbs.
  ⟨.statement, "", .yes, .no, "(o) Light-heavyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 168 to 175 lbs.", [], (.fact "(o) Light-heavyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 168 to 175 lbs."), .nonoperative, 259372⟩,
  -- (p) Cruiserweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 175 to 195 lbs.
  ⟨.statement, "", .yes, .no, "(p) Cruiserweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 175 to 195 lbs.", [], (.fact "(p) Cruiserweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 175 to 195 lbs."), .nonoperative, 259373⟩,
  -- (q) Heavyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . all over 195 lbs.
  ⟨.statement, "", .yes, .no, "(q) Heavyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . all over 195 lbs.", [], (.fact "(q) Heavyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . all over 195 lbs."), .nonoperative, 259374⟩,
  -- (2) No boxing contest or exhibition may be scheduled, and no boxer may engage in a boxing contest or exhibition, without the approval of the Commission if the difference in weight between boxers exceeds the allowance shown in the following schedule:
  ⟨.ban, "boxing contest or exhibition", (.fact "if the difference in weight between boxers exceeds the allowance shown in the following schedule"), .no, "be scheduled, and no boxer may engage in a boxing contest or exhibition, without the approval of the Commission", [], (.fact "be scheduled, and no boxer may engage in a boxing contest or exhibition, without the approval of the Commission"), .review, 259375⟩,
  -- (a) up to 118 lbs . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . not more than 3 lbs.
  ⟨.statement, "", .yes, .no, "(a) up to 118 lbs . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . not more than 3 lbs.", [], (.fact "(a) up to 118 lbs . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . not more than 3 lbs."), .nonoperative, 259376⟩,
  -- (b) 118 lbs.-126 lbs . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . not more than 5 lbs.
  ⟨.statement, "", .yes, .no, "(b) 118 lbs.-126 lbs . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . not more than 5 lbs.", [], (.fact "(b) 118 lbs.-126 lbs . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . not more than 5 lbs."), .nonoperative, 259377⟩,
  -- (c) 126 lbs.-135 lbs . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . not more than 7 lbs.
  ⟨.statement, "", .yes, .no, "(c) 126 lbs.-135 lbs . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . not more than 7 lbs.", [], (.fact "(c) 126 lbs.-135 lbs . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . not more than 7 lbs."), .nonoperative, 259378⟩,
  -- (d) 135 lbs.-147 lbs . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . not more than 9 lbs.
  ⟨.statement, "", .yes, .no, "(d) 135 lbs.-147 lbs . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . not more than 9 lbs.", [], (.fact "(d) 135 lbs.-147 lbs . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . not more than 9 lbs."), .nonoperative, 259379⟩,
  -- (e) 147 lbs.-160 lbs . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . not more than 11 lbs.
  ⟨.statement, "", .yes, .no, "(e) 147 lbs.-160 lbs . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . not more than 11 lbs.", [], (.fact "(e) 147 lbs.-160 lbs . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . not more than 11 lbs."), .nonoperative, 259380⟩
]
def art14526p1 : Array Rule := #[
  -- (f) 160 lbs.-175 lbs . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . not more than 12 lbs.
  ⟨.statement, "", .yes, .no, "(f) 160 lbs.-175 lbs . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . not more than 12 lbs.", [], (.fact "(f) 160 lbs.-175 lbs . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . not more than 12 lbs."), .nonoperative, 259381⟩,
  -- (g) 175 lbs.-195 lbs . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . not more than 20 lbs.
  ⟨.statement, "", .yes, .no, "(g) 175 lbs.-195 lbs . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . not more than 20 lbs.", [], (.fact "(g) 175 lbs.-195 lbs . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . not more than 20 lbs."), .nonoperative, 259382⟩,
  -- (h) 195 lbs. and over . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . no limit.
  ⟨.statement, "", .yes, .no, "(h) 195 lbs. and over . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . no limit.", [], (.fact "(h) 195 lbs. and over . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . no limit."), .nonoperative, 259383⟩
]
def art14526 : Article := ⟨14526,"523 CMR 13.01",(art14526p0 ++ art14526p1)⟩

-- 523 CMR 13.02 https://www.mass.gov/regulations/523-CMR-1300-weight-classes-weigh-ins-pre-and-post-fight-physical-examinations-and-medical-conditions
def art14527p0 : Array Rule := #[
  -- (1) The weight classes for mixed martial arts combatants and the weights for each class are shown in the following schedule:
  ⟨.statement, "", .yes, .no, "(1) The weight classes for mixed martial arts combatants and the weights for each class are shown in the following schedule:", [], (.fact "(1) The weight classes for mixed martial arts combatants and the weights for each class are shown in the following schedule:"), .nonoperative, 259384⟩,
  -- (a) Flyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . up to 125 lbs.
  ⟨.statement, "", .yes, .no, "(a) Flyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . up to 125 lbs.", [], (.fact "(a) Flyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . up to 125 lbs."), .nonoperative, 259385⟩,
  -- (b) Bantamweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 125 to 135 lbs.
  ⟨.statement, "", .yes, .no, "(b) Bantamweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 125 to 135 lbs.", [], (.fact "(b) Bantamweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 125 to 135 lbs."), .nonoperative, 259386⟩,
  -- (c) Featherweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 135 to 145 lbs.
  ⟨.statement, "", .yes, .no, "(c) Featherweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 135 to 145 lbs.", [], (.fact "(c) Featherweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 135 to 145 lbs."), .nonoperative, 259387⟩,
  -- (d) Lightweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 145 to 155 lbs.
  ⟨.statement, "", .yes, .no, "(d) Lightweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 145 to 155 lbs.", [], (.fact "(d) Lightweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 145 to 155 lbs."), .nonoperative, 259388⟩,
  -- (e) Welterweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 155 to 170 lbs.
  ⟨.statement, "", .yes, .no, "(e) Welterweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 155 to 170 lbs.", [], (.fact "(e) Welterweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 155 to 170 lbs."), .nonoperative, 259389⟩,
  -- (f) Middleweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 170 to 185 lbs.
  ⟨.statement, "", .yes, .no, "(f) Middleweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 170 to 185 lbs.", [], (.fact "(f) Middleweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 170 to 185 lbs."), .nonoperative, 259390⟩,
  -- 1/27/17 (Mass. Register #1331) (g) Light Heavyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 185 to 205 lbs.
  ⟨.statement, "", .yes, .no, "1/27/17 (Mass. Register #1331) (g) Light Heavyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 185 to 205 lbs.", [], (.fact "1/27/17 (Mass. Register #1331) (g) Light Heavyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 185 to 205 lbs."), .nonoperative, 259391⟩,
  -- (h) Heavyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 205 to 265 lbs.
  ⟨.statement, "", .yes, .no, "(h) Heavyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 205 to 265 lbs.", [], (.fact "(h) Heavyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 205 to 265 lbs."), .nonoperative, 259392⟩,
  -- (i) Super Heavyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . all over 265 lbs.
  ⟨.statement, "", .yes, .no, "(i) Super Heavyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . all over 265 lbs.", [], (.fact "(i) Super Heavyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . all over 265 lbs."), .nonoperative, 259393⟩
]
def art14527 : Article := ⟨14527,"523 CMR 13.02",art14527p0⟩

-- 523 CMR 13.03 https://www.mass.gov/regulations/523-CMR-1300-weight-classes-weigh-ins-pre-and-post-fight-physical-examinations-and-medical-conditions
def art14528p0 : Array Rule := #[
  -- An unarmed combatant is subject to an order by the Commission to appear at any time to be:
  ⟨.scope, "An unarmed combatant", .yes, .no, "an order by the Commission to appear at any time to be", [], (.fact "an order by the Commission to appear at any time to be"), .review, 259394⟩,
  -- (1) Weighed; or (2) Examined by any physician whom the Commission may designate.
  ⟨.permission, "Weighed; or (2) Examined by any physician whom the Commission", .yes, .no, "designate", [], (.fact "designate"), .review, 259395⟩
]
def art14528 : Article := ⟨14528,"523 CMR 13.03",art14528p0⟩

-- 523 CMR 13.04 https://www.mass.gov/regulations/523-CMR-1300-weight-classes-weigh-ins-pre-and-post-fight-physical-examinations-and-medical-conditions
def art14529p0 : Array Rule := #[
  -- (1) The Commission must personally weigh-in all unarmed combatants within 36 hours of a scheduled contest.
  ⟨.duty, "The Commission", .yes, .no, "personally weigh-in all unarmed combatants within 36 hours of a scheduled contest", [⟨"within 36 hours",.le,36,1,"hour"⟩], (.both (.fact "personally weigh-in all unarmed combatants") (.quantity "elapsed | within 36 hours of a scheduled contest" ⟨"within 36 hours",.le,36,1,"hour"⟩)), .review, 259396⟩,
  -- The promoter shall schedule the site, date, and time for the weigh-in and physical examinations which shall be subject to the approval of the Commission.
  ⟨.duty, "The promoter", (.fact "subject to the approval of the Commission"), .no, "schedule the site, date, and time for the weigh-in and physical examinations which shall be", [], (.fact "schedule the site, date, and time for the weigh-in and physical examinations which shall be"), .review, 259397⟩,
  -- The unarmed combatant must have all weights stripped from their body before they are weighed in, but may wear shorts (and top for females).
  ⟨.duty, "The unarmed combatant", .yes, .no, "have all weights stripped from their body before they are weighed in, but may wear shorts (and top for females)", [], (.fact "have all weights stripped from their body before they are weighed in, but may wear shorts (and top for females)"), .review, 259398⟩,
  -- (2) An unarmed combatant who fails to make weight shall be given up to one hour after the weigh-in to lose a maximum of two pounds.
  ⟨.duty, "An unarmed combatant", (.fact "who fails to make weight"), .no, "be given up to one hour after the weigh-in to lose a maximum of two pounds", [], (.fact "be given up to one hour after the weigh-in to lose a maximum of two pounds"), .review, 259399⟩,
  -- (3) The Commission may permit a one pound allowance in the contract weight except in the case of a title fight.
  ⟨.permission, "The Commission", .yes, (.fact "except in the case of a title fight"), "permit a one pound allowance in the contract weight", [], (.fact "permit a one pound allowance in the contract weight"), .draft, 259400⟩,
  -- (4) The physician shall examine each unarmed combatant thoroughly before the contest, giving particular attention to the heart, lungs, pulse, blood pressure, eyes, and any indication of hernia.
  ⟨.duty, "The physician", .yes, .no, "examine each unarmed combatant thoroughly before the contest, giving particular attention to the heart, lungs, pulse, blood pressure, eyes, and any indication of hernia", [], (.fact "examine each unarmed combatant thoroughly before the contest, giving particular attention to the heart, lungs, pulse, blood pressure, eyes, and any indication of hernia"), .review, 259401⟩,
  -- A special in-depth examination shall be made of any symptoms of ill health or physical impairment.
  ⟨.duty, "A special in-depth examination", .yes, .no, "be made of any symptoms of ill health or physical impairment", [], (.fact "be made of any symptoms of ill health or physical impairment"), .review, 259402⟩,
  -- The physician shall ask each unarmed combatant about any previous injuries or physical problems and shall note the information obtained on the record.
  ⟨.duty, "The physician", .yes, .no, "ask each unarmed combatant about any previous injuries or physical problems and shall note the information obtained on the record", [], (.both (.fact "ask each unarmed combatant about any previous injuries or physical problems") (.fact "note the information obtained on the record")), .review, 259403⟩,
  -- The physician shall certify whether the unarmed combatant's physical condition is sufficient for them to engage in the scheduled match.
  ⟨.duty, "The physician", .yes, .no, "certify whether the unarmed combatant's physical condition is sufficient for them to engage in the scheduled match", [], (.fact "certify whether the unarmed combatant's physical condition is sufficient for them to engage in the scheduled match"), .draft, 259404⟩,
  -- If the unarmed combatant shows any signs of mental, optical, organic, or other deterioration, the physician shall advise the unarmed combatant of his or her findings and report the same to the Commission.
  ⟨.duty, "optical, organic, or other deterioration, the physician", (.fact "If the unarmed combatant shows any signs of mental"), .no, "advise the unarmed combatant of his or her findings and report the same to the Commission", [], (.fact "advise the unarmed combatant of his or her findings and report the same to the Commission"), .review, 259405⟩,
  -- Once so advised by the Commission physician, the unarmed combatant shall not participate in any exhibition until the Commission approves their resumption of unarmed combat.
  ⟨.ban, "Once so advised by the Commission physician, the unarmed combatant", .yes, .no, "participate in any exhibition until the Commission approves their resumption of unarmed combat", [], (.fact "participate in any exhibition until the Commission approves their resumption of unarmed combat"), .draft, 259406⟩,
  -- (5) If an unarmed combatant fails to appear for the required weigh-in and physical examination, the Commission may deem it sufficient cause for suspending the unarmed combatant's license.
  ⟨.permission, "the Commission", (.fact "If an unarmed combatant fails to appear for the required weigh-in and physical examination"), .no, "deem it sufficient cause for suspending the unarmed combatant's license", [], (.fact "deem it sufficient cause for suspending the unarmed combatant's license"), .review, 259407⟩,
  -- Further, if an unarmed combatant does not appear on time for a scheduled weigh in, he or she may be disciplined.
  ⟨.permission, "Further, he or she", (.fact "if an unarmed combatant does not appear on time for a scheduled weigh in"), .no, "be disciplined", [], (.fact "be disciplined"), .review, 259408⟩,
  -- (6) The Commission may require unarmed combatants to be weighed more than once for any cause deemed sufficient by the Commission.
  ⟨.permission, "The Commission", .yes, .no, "require unarmed combatants to be weighed more than once for any cause deemed sufficient by the Commission", [], (.fact "require unarmed combatants to be weighed more than once for any cause deemed sufficient by the Commission"), .draft, 259409⟩,
  -- (7) A referee assigned to officiate at an event shall undergo a prefight physical examination by a ringside physician assigned to the event prior to the commencement of the first match.
  ⟨.duty, "A referee assigned to officiate at an event", .yes, .no, "undergo a prefight physical examination by a ringside physician assigned to the event prior to the commencement of the first match", [], (.fact "undergo a prefight physical examination by a ringside physician assigned to the event prior to the commencement of the first match"), .draft, 259410⟩,
  -- The physician shall examine the referee giving particular attention to the heart, lungs, pulse, blood pressure, and eyes.
  ⟨.duty, "The physician", .yes, .no, "examine the referee giving particular attention to the heart, lungs, pulse, blood pressure, and eyes", [], (.fact "examine the referee giving particular attention to the heart, lungs, pulse, blood pressure, and eyes"), .review, 259411⟩,
  -- After the examination, the referee will only be allowed to officiate if cleared by the physician.
  ⟨.procedure, "the referee", (.both (.fact "After the examination") (.fact "if cleared by the physician")), .no, "only be allowed to officiate", [], (.fact "only be allowed to officiate"), .review, 259412⟩
]
def art14529 : Article := ⟨14529,"523 CMR 13.04",art14529p0⟩

-- 523 CMR 13.05 https://www.mass.gov/regulations/523-CMR-1300-weight-classes-weigh-ins-pre-and-post-fight-physical-examinations-and-medical-conditions
def art14530p0 : Array Rule := #[
  -- After every exhibition, a Commission assigned physician shall examine each unarmed combatant as soon as possible following the fight and before they leave the site of the contest.
  ⟨.duty, "a Commission assigned physician", (.fact "After every exhibition"), .no, "examine each unarmed combatant as soon as possible following the fight and before they leave the site of the contest", [], (.fact "examine each unarmed combatant as soon as possible following the fight and before they leave the site of the contest"), .review, 259413⟩,
  -- If it appears that a unarmed combatant is injured, the physician shall attend to the injuries.
  ⟨.duty, "the physician", (.fact "If it appears that a unarmed combatant is injured"), .no, "attend to the injuries", [], (.fact "attend to the injuries"), .draft, 259414⟩,
  -- The physician shall also recommend and arrange for immediate hospitalization whenever deemed necessary.
  ⟨.duty, "The physician", (.fact "whenever deemed necessary"), .no, "also recommend and arrange for immediate hospitalization", [], (.fact "also recommend and arrange for immediate hospitalization"), .review, 259415⟩,
  -- The physician shall report all injuries disclosed in the post-fight examination to the Commission.
  ⟨.duty, "The physician", .yes, .no, "report all injuries disclosed in the post-fight examination to the Commission", [], (.fact "report all injuries disclosed in the post-fight examination to the Commission"), .draft, 259416⟩
]
def art14530 : Article := ⟨14530,"523 CMR 13.05",art14530p0⟩

-- 523 CMR 13.06 https://www.mass.gov/regulations/523-CMR-1300-weight-classes-weigh-ins-pre-and-post-fight-physical-examinations-and-medical-conditions
def art14531p0 : Array Rule := #[
  -- (1) An unarmed combatant who fails to make the weight may, subject to the agreement of his or her opponent, participate in the bout.
  ⟨.permission, "An unarmed combatant", (.both (.fact "subject to the agreement of his or her opponent") (.fact "who fails to make the weight")), .no, "participate in the bout", [], (.fact "participate in the bout"), .review, 259417⟩,
  -- For professionals, the unarmed combatant who fails to make weight but participates with the opponent's agreement is subject to 25% forfeiture of his or her purse.
  ⟨.scope, "For professionals, the unarmed combatant", (.fact "who fails to make weight but participates with the opponent's agreement"), .no, "25% forfeiture of his or her purse", [], (.fact "25% forfeiture of his or her purse"), .review, 259418⟩,
  -- (2) for professionals, failure to make weight by ten pounds or more cancels the bout;
  ⟨.repeal, "for professionals, failure to make weight by ten pounds or more", .yes, .no, "the bout", [], (.fact "the bout"), .review, 259419⟩,
  -- (3) for amateurs, failure to make weight by five pounds or more cancels the bout.
  ⟨.repeal, "for amateurs, failure to make weight by five pounds or more", .yes, .no, "the bout", [], (.fact "the bout"), .review, 259420⟩,
  -- (4) Except as otherwise provided in 523 CMR, during the one hour following the time of weighing in, if an unarmed combatant is able to make the weight or weighs one pound or less outside the agreed limits, no forfeit may be imposed or fine assessed upon him or her.
  ⟨.permission, "during the one hour following the time of weighing in, no forfeit", (.both (.fact "if an unarmed combatant is able to make the weight or weighs one pound or less outside the agreed limits") (.fact "upon him or her")), (.fact "Except as otherwise provided in 523 CMR"), "be imposed or fine assessed", [], (.fact "be imposed or fine assessed"), .review, 259421⟩
]
def art14531 : Article := ⟨14531,"523 CMR 13.06",art14531p0⟩

-- 523 CMR 13.07 https://www.mass.gov/regulations/523-CMR-1300-weight-classes-weigh-ins-pre-and-post-fight-physical-examinations-and-medical-conditions
def art14532p0 : Array Rule := #[
  -- Temporary or Emergency Treatment to Unarmed Combatant
  ⟨.statement, "", .yes, .no, "Temporary or Emergency Treatment to Unarmed Combatant", [], (.fact "Temporary or Emergency Treatment to Unarmed Combatant"), .nonoperative, 259422⟩,
  -- (1) The promoter shall provide the physician designated by the Commission with a suitable place to examine each unarmed combatant at the weigh in.
  ⟨.duty, "The promoter", .yes, .no, "provide the physician designated by the Commission with a suitable place to examine each unarmed combatant at the weigh in", [], (.fact "provide the physician designated by the Commission with a suitable place to examine each unarmed combatant at the weigh in"), .draft, 259423⟩,
  -- (2) The physician is entitled to receive a fee for their services at a contest, exhibition and weigh in as determined by the Commission.
  ⟨.right, "The physician", .yes, .no, "receive a fee for their services at a contest, exhibition and weigh in as determined by the Commission", [], (.fact "receive a fee for their services at a contest, exhibition and weigh in as determined by the Commission"), .review, 259424⟩,
  -- (3) The physician shall give any injured unarmed combatant temporary or emergency treatment in the arena or dressing room, and no additional fee may be charged.
  ⟨.duty, "The physician", .yes, .no, "give any injured unarmed combatant temporary or emergency treatment in the arena or dressing room, and no additional fee may be charged", [], (.fact "give any injured unarmed combatant temporary or emergency treatment in the arena or dressing room, and no additional fee may be charged"), .review, 259425⟩,
  -- Application of sutures is beyond the scope of duties expected of a ringside physician and is not considered temporary or emergency treatment under the provisions of 523 CMR 13.07.
  ⟨.statement, "", .yes, .no, "Application of sutures is beyond the scope of duties expected of a ringside physician and is not considered temporary or emergency treatment under the provisions of 523 CMR 13.07.", [], (.fact "Application of sutures is beyond the scope of duties expected of a ringside physician and is not considered temporary or emergency treatment under the provisions of 523 CMR 13.07."), .nonoperative, 259426⟩
]
def art14532 : Article := ⟨14532,"523 CMR 13.07",art14532p0⟩

-- 523 CMR 13.08 https://www.mass.gov/regulations/523-CMR-1300-weight-classes-weigh-ins-pre-and-post-fight-physical-examinations-and-medical-conditions
def art14533p0 : Array Rule := #[
  -- Payment of Physician (1) When an unarmed combatant is unable to take part in a contest or exhibition for which he or she has entered into a bout agreement because of his or her injury or illness, they shall immediately report the fact to the Commission and shall submit to an examination by a physician designated by the Commission, if requested.
  ⟨.duty, "Payment of Physician (1) they", (.both (.fact "When an unarmed combatant is unable to take part in a contest or exhibition for which he or she has entered into a bout agreement because of his or her injury or illness") (.fact "if requested")), .no, "immediately report the fact to the Commission and shall submit to an examination by a physician designated by the Commission", [], (.both (.fact "immediately report the fact to the Commission") (.fact "submit to an examination by a physician designated by the Commission")), .review, 259427⟩,
  -- (2) The fee for the physician’s examination must be paid by the promoter if they requested the examination.
  ⟨.duty, "The fee for the physician’s examination", (.fact "if they requested the examination"), .no, "be paid by the promoter", [], (.fact "be paid by the promoter"), .review, 259428⟩,
  -- Otherwise, the fee must be paid by the unarmed combatant.
  ⟨.duty, "Otherwise, the fee", .yes, .no, "be paid by the unarmed combatant", [], (.fact "be paid by the unarmed combatant"), .review, 259429⟩,
  -- 13.09 Suspension of Licensee for Medical Reason
  ⟨.statement, "", .yes, .no, "13.09 Suspension of Licensee for Medical Reason", [], (.fact "13.09 Suspension of Licensee for Medical Reason"), .nonoperative, 259430⟩,
  -- (1) A licensee who is determined by a physician to be unfit to compete or officiate must be suspended until it is shown that they are fit for further competition or officiating.
  ⟨.duty, "A licensee", (.fact "who is determined by a physician to be unfit to compete or officiate"), .no, "be suspended until it is shown that they are fit for further competition or officiating", [], (.fact "be suspended until it is shown that they are fit for further competition or officiating"), .review, 259431⟩,
  -- (2) An unarmed combatant suspended for their medical protection shall take a medical examination upon the direction of the Commission or the Commission’s representative.
  ⟨.duty, "An unarmed combatant suspended for their medical protection", (.fact "upon the direction of the Commission or the Commission’s representative"), .no, "take a medical examination", [], (.fact "take a medical examination"), .review, 259432⟩,
  -- The examining physician may require any procedures deemed appropriate during the medical examination.
  ⟨.permission, "The examining physician", .yes, .no, "require any procedures deemed appropriate during the medical examination", [], (.fact "require any procedures deemed appropriate during the medical examination"), .draft, 259433⟩,
  -- REGULATORY AUTHORITY 523 CMR 13.00: M.G.L. c. 147, § 46.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 523 CMR 13.00: M.G.L. c. 147, § 46.", [], (.fact "REGULATORY AUTHORITY 523 CMR 13.00: M.G.L. c. 147, § 46."), .nonoperative, 259434⟩
]
def art14533 : Article := ⟨14533,"523 CMR 13.08",art14533p0⟩

-- 523 CMR 13.09 https://www.mass.gov/doc/523-cmr-13-weight-classes-weigh-ins-pre-and-post-fight-physical-examinations-and-medical-conditions/download
def art14534p0 : Array Rule := #[
  -- (1) A licensee who is determined by a physician to be unfit to compete or officiate must be suspended until it is shown that they are fit for further competition or officiating.
  ⟨.duty, "A licensee", (.fact "who is determined by a physician to be unfit to compete or officiate"), .no, "be suspended until it is shown that they are fit for further competition or officiating", [], (.fact "be suspended until it is shown that they are fit for further competition or officiating"), .review, 259435⟩,
  -- (2) An unarmed combatant suspended for their medical protection shall take a medical examination upon the direction of the Commission or the Commission’s representative.
  ⟨.duty, "An unarmed combatant suspended for their medical protection", (.fact "upon the direction of the Commission or the Commission’s representative"), .no, "take a medical examination", [], (.fact "take a medical examination"), .review, 259436⟩,
  -- The examining physician may require any procedures deemed appropriate during the medical examination.
  ⟨.permission, "The examining physician", .yes, .no, "require any procedures deemed appropriate during the medical examination", [], (.fact "require any procedures deemed appropriate during the medical examination"), .draft, 259437⟩
]
def art14534 : Article := ⟨14534,"523 CMR 13.09",art14534p0⟩

-- 523 CMR 14.01 https://www.mass.gov/regulations/523-CMR-1400-general-requirements-for-all-unarmed-combat-contests-and-exhibitions
def art14535p0 : Array Rule := #[
  -- Each unarmed combatant must report to the representative of the Commission in charge of dressing rooms before the scheduled time of the first contest or exhibition of a program of unarmed combat.
  ⟨.duty, "Each unarmed combatant", .yes, .no, "report to the representative of the Commission in charge of dressing rooms before the scheduled time of the first contest or exhibition of a program of unarmed combat", [], (.fact "report to the representative of the Commission in charge of dressing rooms before the scheduled time of the first contest or exhibition of a program of unarmed combat"), .review, 259438⟩
]
def art14535 : Article := ⟨14535,"523 CMR 14.01",art14535p0⟩

-- 523 CMR 14.02 https://www.mass.gov/regulations/523-CMR-1400-general-requirements-for-all-unarmed-combat-contests-and-exhibitions
def art14536p0 : Array Rule := #[
  -- (1) Each unarmed combatant must provide themselves with a costume, including shorts without pockets or openings, which is subject to the approval of the Commission or its representative.
  ⟨.duty, "Each unarmed combatant", (.fact "subject to the approval of the Commission or its representative"), .no, "provide themselves with a costume, including shorts without pockets or openings, which is", [], (.fact "provide themselves with a costume, including shorts without pockets or openings, which is"), .review, 259439⟩,
  -- (2) Each unarmed combatant must appear in proper attire.
  ⟨.duty, "Each unarmed combatant", .yes, .no, "appear in proper attire", [], (.fact "appear in proper attire"), .draft, 259440⟩,
  -- The unarmed combatants may not wear the same colors in the ring or, if the contest or exhibition is being held in a fenced area, in the fenced area, without the approval of the Commission’s representative.
  ⟨.ban, "The unarmed combatants", (.fact "if the contest or exhibition is being held in a fenced area, in the fenced area, without the approval of the Commission’s representative"), .no, "wear the same colors in the ring or", [], (.fact "wear the same colors in the ring or"), .review, 259441⟩,
  -- (3) The belt of the shorts must not extend above the waist line.
  ⟨.ban, "The belt of the shorts", .yes, .no, "extend above the waist line", [], (.fact "extend above the waist line"), .draft, 259442⟩,
  -- (4) (a) Each unarmed combatant must wear a mouthpiece which has been individually fitted.
  ⟨.duty, "Each unarmed combatant", .yes, .no, "wear a mouthpiece which has been individually fitted", [], (.fact "wear a mouthpiece which has been individually fitted"), .draft, 259443⟩,
  -- (b) Each boxer must wear an abdominal protector which will protect him or her against injury from a foul blow.
  ⟨.duty, "Each boxer", .yes, .no, "wear an abdominal protector which will protect him or her against injury from a foul blow", [], (.fact "wear an abdominal protector which will protect him or her against injury from a foul blow"), .review, 259444⟩,
  -- The abdominal protector must not cover or extend above the umbilicus.
  ⟨.ban, "The abdominal protector", .yes, .no, "cover or extend above the umbilicus", [], (.fact "cover or extend above the umbilicus"), .review, 259445⟩,
  -- (5) Mixed Martial Arts combatants may not wear shoes or any padding on their feet during the contest.
  ⟨.ban, "Mixed Martial Arts combatants", .yes, .no, "wear shoes or any padding on their feet during the contest", [], (.fact "wear shoes or any padding on their feet during the contest"), .review, 259446⟩,
  -- (6) Mixed Martial Arts combatants may not wear anything on the legs, including but not limited to braces or sleeves on the knees or ankles, or tape.
  ⟨.ban, "Mixed Martial Arts combatants", .yes, .no, "wear anything on the legs, including but not limited to braces or sleeves on the knees or ankles, or tape", [], (.fact "wear anything on the legs, including but not limited to braces or sleeves on the knees or ankles, or tape"), .review, 259447⟩,
  -- (7) For boxers only, soft braces or sleeves on the knees or ankles may be used with the approval of the Commission.
  ⟨.permission, "For boxers only, soft braces or sleeves on the knees or ankles", .yes, .no, "be used with the approval of the Commission", [], (.fact "be used with the approval of the Commission"), .review, 259448⟩,
  -- (8) All male combatants must wear appropriate groin protections.
  ⟨.duty, "All male combatants", .yes, .no, "wear appropriate groin protections", [], (.fact "wear appropriate groin protections"), .draft, 259449⟩,
  -- (9) All female combatants must wear a form-fitting short sleeve rash guard and/or sports bra, and groin protections are prohibited.
  ⟨.duty, "All female combatants", .yes, .no, "wear a form-fitting short sleeve rash guard and/or sports bra, and groin protections are prohibited", [], (.fact "wear a form-fitting short sleeve rash guard and/or sports bra, and groin protections are prohibited"), .review, 259450⟩,
  -- 1/27/17 (Mass. Register #1331)
  ⟨.statement, "", .yes, .no, "1/27/17 (Mass. Register #1331)", [], (.fact "1/27/17 (Mass. Register #1331)"), .nonoperative, 259451⟩
]
def art14536 : Article := ⟨14536,"523 CMR 14.02",art14536p0⟩

-- 523 CMR 14.03 https://www.mass.gov/regulations/523-CMR-1400-general-requirements-for-all-unarmed-combat-contests-and-exhibitions
def art14537p0 : Array Rule := #[
  -- (1) A light layer of grease and nothing else may be used on a combatant’s face, not to extend behind the ears.
  ⟨.permission, "A light layer of grease and nothing else", .yes, .no, "be used on a combatant’s face, not to extend behind the ears", [], (.fact "be used on a combatant’s face, not to extend behind the ears"), .review, 259452⟩,
  -- Grease may not be used anywhere else on the combatant’s body.
  ⟨.ban, "Grease", .yes, .no, "be used anywhere else on the combatant’s body", [], (.fact "be used anywhere else on the combatant’s body"), .review, 259453⟩,
  -- The referees or the Commission’s representative in charge shall cause any excessive grease or foreign substance to be removed.
  ⟨.duty, "The referees or the Commission’s representative in charge", .yes, .no, "cause any excessive grease or foreign substance to be removed", [], (.fact "cause any excessive grease or foreign substance to be removed"), .review, 259454⟩,
  -- Combatants shall be examined by a referee or Deputy Commissioner prior to entering the ring or cage to ensure that improper or excessive amounts of grease are not present.
  ⟨.duty, "Combatants", .yes, .no, "be examined by a referee or Deputy Commissioner prior to entering the ring or cage to ensure that improper or excessive amounts of grease are not present", [], (.fact "be examined by a referee or Deputy Commissioner prior to entering the ring or cage to ensure that improper or excessive amounts of grease are not present"), .review, 259455⟩,
  -- (2) The Commission’s representative shall determine whether head or facial hair presents any hazard to the safety of the unarmed combatant or his or her opponent or will interfere with the supervision and conduct of the contest or exhibition.
  ⟨.duty, "The Commission’s representative", .yes, .no, "determine whether head or facial hair presents any hazard to the safety of the unarmed combatant or his or her opponent or will interfere with the supervision and conduct of the contest or exhibition", [], (.fact "determine whether head or facial hair presents any hazard to the safety of the unarmed combatant or his or her opponent or will interfere with the supervision and conduct of the contest or exhibition"), .review, 259456⟩,
  -- If the head or facial hair of an unarmed combatant presents such a hazard or will interfere with the supervision and conduct of the contest or exhibition, the unarmed combatant may not compete unless the circumstances creating the hazard or potential interference are corrected to the satisfaction of the Commission’s representative.
  ⟨.ban, "the unarmed combatant", (.fact "If the head or facial hair of an unarmed combatant presents such a hazard or will interfere with the supervision and conduct of the contest or exhibition"), (.fact "unless the circumstances creating the hazard or potential interference are corrected to the satisfaction of the Commission’s representative"), "compete", [], (.fact "compete"), .review, 259457⟩,
  -- (3) An unarmed combatant may not wear any jewelry or other piercing accessories while competing.
  ⟨.ban, "An unarmed combatant", .yes, .no, "wear any jewelry or other piercing accessories while competing", [], (.fact "wear any jewelry or other piercing accessories while competing"), .review, 259458⟩,
  -- (4) Finger nails shall be of a length so as not to be able to inflict injury to an opponent.
  ⟨.duty, "Finger nails", .yes, .no, "be of a length so as not to be able to inflict injury to an opponent", [], (.fact "be of a length so as not to be able to inflict injury to an opponent"), .review, 259459⟩
]
def art14537 : Article := ⟨14537,"523 CMR 14.03",art14537p0⟩

-- 523 CMR 14.04 https://www.mass.gov/regulations/523-CMR-1400-general-requirements-for-all-unarmed-combat-contests-and-exhibitions
def art14538p0 : Array Rule := #[
  -- (1) With respect to contests or exhibitions of unarmed combat, except for mixed martial arts, without the special permission of the Commission, an unarmed combatant may not compete unless:
  ⟨.ban, "With respect to contests or exhibitions of unarmed combat, without the special permission of the Commission, an unarmed combatant", .yes, (.either (.fact "except for mixed martial arts") (.fact "unless")), "compete", [], (.fact "compete"), .review, 259460⟩,
  -- (a) Four days have elapsed since their last contest or exhibition if the contest or exhibition lasted not more than four rounds.
  ⟨.statement, "", .yes, .no, "(a) Four days have elapsed since their last contest or exhibition if the contest or exhibition lasted not more than four rounds.", [], (.fact "(a) Four days have elapsed since their last contest or exhibition if the contest or exhibition lasted not more than four rounds."), .nonoperative, 259461⟩,
  -- (b) Seven days have elapsed since their last contest or exhibition if the contest or exhibition lasted five or six rounds.
  ⟨.statement, "", .yes, .no, "(b) Seven days have elapsed since their last contest or exhibition if the contest or exhibition lasted five or six rounds.", [], (.fact "(b) Seven days have elapsed since their last contest or exhibition if the contest or exhibition lasted five or six rounds."), .nonoperative, 259462⟩,
  -- (c) 14 days have elapsed since their last contest or exhibition if the contest or exhibition lasted seven or eight rounds.
  ⟨.statement, "", .yes, .no, "(c) 14 days have elapsed since their last contest or exhibition if the contest or exhibition lasted seven or eight rounds.", [], (.fact "(c) 14 days have elapsed since their last contest or exhibition if the contest or exhibition lasted seven or eight rounds."), .nonoperative, 259463⟩,
  -- (d) 21 days have elapsed since their last contest or exhibition if the contest or exhibition lasted nine or ten rounds.
  ⟨.statement, "", .yes, .no, "(d) 21 days have elapsed since their last contest or exhibition if the contest or exhibition lasted nine or ten rounds.", [], (.fact "(d) 21 days have elapsed since their last contest or exhibition if the contest or exhibition lasted nine or ten rounds."), .nonoperative, 259464⟩,
  -- (e) 30 days have elapsed since their last contest or exhibition if the contest or exhibition lasted 11 or 12 rounds.
  ⟨.statement, "", .yes, .no, "(e) 30 days have elapsed since their last contest or exhibition if the contest or exhibition lasted 11 or 12 rounds.", [], (.fact "(e) 30 days have elapsed since their last contest or exhibition if the contest or exhibition lasted 11 or 12 rounds."), .nonoperative, 259465⟩,
  -- (2) With respect to mixed martial arts contests or exhibitions, without the special permission of the Commission, an unarmed combatant may not compete unless four days have elapsed for each round completed in their last competition.
  ⟨.ban, "With respect to mixed martial arts contests or exhibitions, without the special permission of the Commission, an unarmed combatant", .yes, (.fact "unless four days have elapsed for each round completed in their last competition"), "compete", [], (.fact "compete"), .review, 259466⟩
]
def art14538 : Article := ⟨14538,"523 CMR 14.04",art14538p0⟩

-- 523 CMR 14.05 https://www.mass.gov/regulations/523-CMR-1400-general-requirements-for-all-unarmed-combat-contests-and-exhibitions
def art14539p0 : Array Rule := #[
  -- (1) The Commission or Commission's representative shall give scorecards to each judge, before the start of the contest or exhibition,.
  ⟨.duty, "The Commission or Commission's representative", .yes, .no, "give scorecards to each judge, before the start of the contest or exhibition", [], (.fact "give scorecards to each judge, before the start of the contest or exhibition"), .review, 259467⟩,
  -- There shall be one card for each scheduled round of the bout.
  ⟨.duty, "There", .yes, .no, "be one card for each scheduled round of the bout", [], (.fact "be one card for each scheduled round of the bout"), .review, 259468⟩,
  -- Each card shall identify the unarmed combatant and the corner they are assigned to.
  ⟨.duty, "Each card", .yes, .no, "identify the unarmed combatant and the corner they are assigned to", [], (.fact "identify the unarmed combatant and the corner they are assigned to"), .review, 259469⟩,
  -- (2) The judges shall score each round of the contest or exhibition on an individual scorecard and sign it.
  ⟨.duty, "The judges", .yes, .no, "score each round of the contest or exhibition on an individual scorecard and sign it", [], (.fact "score each round of the contest or exhibition on an individual scorecard and sign it"), .review, 259470⟩,
  -- The Commission or its designee shall pick up the scorecard from each judge and turn in the scorecards at the Commission’s desk following the completion of each round.
  ⟨.duty, "The Commission or its designee", .yes, .no, "pick up the scorecard from each judge and turn in the scorecards at the Commission’s desk following the completion of each round", [], (.fact "pick up the scorecard from each judge and turn in the scorecards at the Commission’s desk following the completion of each round"), .review, 259471⟩,
  -- (3) Reports of each contest or exhibition will be kept on file in the office of the Commission.
  ⟨.procedure, "Reports of each contest or exhibition", .yes, .no, "be kept on file in the office of the Commission", [], (.fact "be kept on file in the office of the Commission"), .review, 259472⟩
]
def art14539 : Article := ⟨14539,"523 CMR 14.05",art14539p0⟩

-- 523 CMR 14.06 https://www.mass.gov/regulations/523-CMR-1400-general-requirements-for-all-unarmed-combat-contests-and-exhibitions
def art14540p0 : Array Rule := #[
  -- The referee shall, before starting a contest or exhibition, ascertain from each unarmed combatant the name of their chief second, and shall hold the chief second responsible for the conduct of the assistant seconds during the contest or exhibition.
  ⟨.duty, "The referee", .yes, .no, "before starting a contest or exhibition, ascertain from each unarmed combatant the name of their chief second, and shall hold the chief second responsible for the conduct of the assistant seconds during the contest or exhibition", [], (.both (.fact "before starting a contest or exhibition, ascertain from each unarmed combatant the name of their chief second,") (.fact "hold the chief second responsible for the conduct of the assistant seconds during the contest or exhibition")), .review, 259473⟩
]
def art14540 : Article := ⟨14540,"523 CMR 14.06",art14540p0⟩

-- 523 CMR 14.07 https://www.mass.gov/regulations/523-CMR-1400-general-requirements-for-all-unarmed-combat-contests-and-exhibitions
def art14541p0 : Array Rule := #[
  -- (1) No unarmed combatant may have more than three seconds except that in a contest for a world title or in a special event the Commission may authorize four seconds.
  ⟨.ban, "unarmed combatant", .yes, (.fact "except that in a contest for a world title or in a special event the Commission may authorize four seconds"), "have more than three seconds", [], (.fact "have more than three seconds"), .review, 259474⟩,
  -- (2) For boxing, only one of the seconds may be inside the ring ropes during a period of rest.
  ⟨.permission, "For boxing, only one of the seconds", .yes, .no, "be inside the ring ropes during a period of rest", [], (.fact "be inside the ring ropes during a period of rest"), .review, 259475⟩,
  -- In mixed martial arts and other unarmed combative sports, two of the seconds may be inside the ring ropes or fenced area during a period of rest unless the services of a cutman are required during the period of rest.
  ⟨.permission, "In mixed martial arts and other unarmed combative sports, two of the seconds", .yes, (.fact "unless the services of a cutman are required during the period of rest"), "be inside the ring ropes or fenced area during a period of rest", [], (.fact "be inside the ring ropes or fenced area during a period of rest"), .review, 259476⟩,
  -- In that case, only one of the seconds may be inside the ring ropes or fenced area during the period of rest.
  ⟨.permission, "In", (.fact "that case, only one of the seconds"), .no, "be inside the ring ropes or fenced area during the period of rest", [], (.fact "be inside the ring ropes or fenced area during the period of rest"), .review, 259477⟩,
  -- (3) A second may not coach excessively from the corners during a period of unarmed combat and must remain in their assigned corner area during the period of the contest.
  ⟨.ban, "A second", .yes, .no, "coach excessively from the corners during a period of unarmed combat and must remain in their assigned corner area during the period of the contest", [], (.fact "coach excessively from the corners during a period of unarmed combat and must remain in their assigned corner area during the period of the contest"), .review, 259478⟩,
  -- (4) Any excessive or undue spraying or throwing of water on an unarmed combatant by a second during a period of rest is prohibited.
  ⟨.ban, "Any excessive or undue spraying or throwing of water on an unarmed combatant by a second during a period of rest", .yes, .no, "(4) Any excessive or undue spraying or throwing of water on an unarmed combatant by a second during a period of rest is prohibited.", [], (.fact "(4) Any excessive or undue spraying or throwing of water on an unarmed combatant by a second during a period of rest is prohibited."), .review, 259479⟩
]
def art14541 : Article := ⟨14541,"523 CMR 14.07",art14541p0⟩

-- 523 CMR 14.08 https://www.mass.gov/regulations/523-CMR-1400-general-requirements-for-all-unarmed-combat-contests-and-exhibitions
def art14542p0 : Array Rule := #[
  -- (1) There shall be at least two physicians present at all programs of unarmed combat.
  ⟨.duty, "There", .yes, .no, "be at least two physicians present at all programs of unarmed combat", [], (.fact "be at least two physicians present at all programs of unarmed combat"), .review, 259480⟩,
  -- (2) One of the two physicians designated by the Commission shall sit at the immediate ringside at every contest or exhibition.
  ⟨.duty, "One of the two physicians designated by the Commission", .yes, .no, "sit at the immediate ringside at every contest or exhibition", [], (.fact "sit at the immediate ringside at every contest or exhibition"), .review, 259481⟩,
  -- A contest or exhibition may not proceed unless one ringside physician is in their seat at ringside.
  ⟨.ban, "A contest or exhibition", .yes, (.fact "unless one ringside physician is in their seat at ringside"), "proceed", [], (.fact "proceed"), .review, 259482⟩,
  -- The ringside physician shall not leave until after the decision in the final contest or exhibition.
  ⟨.ban, "The ringside physician", .yes, .no, "leave until after the decision in the final contest or exhibition", [], (.fact "leave until after the decision in the final contest or exhibition"), .review, 259483⟩,
  -- They shall be prepared to assist if any serious emergency arises and shall render temporary or emergency treatments for cuts and minor injuries sustained by the unarmed combatants.
  ⟨.duty, "They", (.fact "if any serious emergency arises and shall render temporary or emergency treatments for cuts and minor injuries sustained by the unarmed combatants"), .no, "be prepared to assist", [], (.fact "be prepared to assist"), .review, 259484⟩,
  -- (3) If an unarmed combatant appears to have been injured during a period of unarmed combat, their manager or second shall not attempt to render aid to him before the ringside physician has had an opportunity to examine them.
  ⟨.ban, "their manager or second", (.fact "If an unarmed combatant appears to have been injured during a period of unarmed combat"), .no, "attempt to render aid to him before the ringside physician has had an opportunity to examine them", [], (.fact "attempt to render aid to him before the ringside physician has had an opportunity to examine them"), .draft, 259485⟩,
  -- (4) A physician shall examine each unarmed combatant contemporaneously with the weigh in for the scheduled match and following the match.
  ⟨.duty, "A physician", .yes, .no, "examine each unarmed combatant contemporaneously with the weigh in for the scheduled match and following the match", [], (.fact "examine each unarmed combatant contemporaneously with the weigh in for the scheduled match and following the match"), .review, 259486⟩,
  -- An evaluation form provided by the Commission shall be completed for each examination and returned to the Commission.
  ⟨.duty, "An evaluation form provided by the Commission", .yes, .no, "be completed for each examination and returned to the Commission", [], (.fact "be completed for each examination and returned to the Commission"), .review, 259487⟩
]
def art14542 : Article := ⟨14542,"523 CMR 14.08",art14542p0⟩

-- 523 CMR 14.09 https://www.mass.gov/regulations/523-CMR-1400-general-requirements-for-all-unarmed-combat-contests-and-exhibitions
def art14543p0 : Array Rule := #[
  -- Ten seconds before the beginning of each round the timekeeper shall give warning to the seconds of the unarmed combatants by blowing a whistle or by utilizing some other type of audible device approved by the Commission.
  ⟨.duty, "Ten seconds before the beginning of each round the timekeeper", .yes, .no, "give warning to the seconds of the unarmed combatants by blowing a whistle or by utilizing some other type of audible device approved by the Commission", [], (.fact "give warning to the seconds of the unarmed combatants by blowing a whistle or by utilizing some other type of audible device approved by the Commission"), .review, 259488⟩
]
def art14543 : Article := ⟨14543,"523 CMR 14.09",art14543p0⟩

-- 523 CMR 14.10 https://www.mass.gov/regulations/523-CMR-1400-general-requirements-for-all-unarmed-combat-contests-and-exhibitions
def art14544p0 : Array Rule := #[
  -- (1) A round of unarmed combat, other than the final round, includes a period of unarmed combat followed by a period of rest.
  ⟨.inclusion, "A round of unarmed combat", .yes, (.fact "other than the final round"), "a period of unarmed combat followed by a period of rest", [], (.fact "a period of unarmed combat followed by a period of rest"), .review, 259489⟩,
  -- The final round of unarmed combat includes only a period of unarmed combat.
  ⟨.inclusion, "The final round of unarmed combat", .yes, .no, "only a period of unarmed combat", [], (.fact "only a period of unarmed combat"), .review, 259490⟩,
  -- (2) For boxing and amateur mixed martial arts contests or exhibitions, a period of unarmed combat must be three minutes in duration, and a period of rest following a period of unarmed combat must be one minute in duration.
  ⟨.duty, "For boxing and amateur mixed martial arts contests or exhibitions, a period of unarmed combat", .yes, .no, "be three minutes in duration, and a period of rest following a period of unarmed combat must be one minute in duration", [], (.fact "be three minutes in duration, and a period of rest following a period of unarmed combat must be one minute in duration"), .review, 259491⟩,
  -- The Commission may approve a different duration for either period.
  ⟨.permission, "The Commission", .yes, .no, "approve a different duration for either period", [], (.fact "approve a different duration for either period"), .draft, 259492⟩,
  -- (3) For professional mixed martial arts contests or exhibitions, a period of unarmed combat must be five minutes in duration, and a period of rest following a period of unarmed combat must be one minute in duration.
  ⟨.duty, "For professional mixed martial arts contests or exhibitions, a period of unarmed combat", .yes, .no, "be five minutes in duration, and a period of rest following a period of unarmed combat must be one minute in duration", [], (.fact "be five minutes in duration, and a period of rest following a period of unarmed combat must be one minute in duration"), .review, 259493⟩,
  -- The Commission may approve a different duration for either period.
  ⟨.permission, "The Commission", .yes, .no, "approve a different duration for either period", [], (.fact "approve a different duration for either period"), .draft, 259494⟩,
  -- (4) A round of unarmed combat does not begin or end until the bell, gong, airhorn or other audible device approved by the Commission sounds.
  ⟨.statement, "", .yes, .no, "(4) A round of unarmed combat does not begin or end until the bell, gong, airhorn or other audible device approved by the Commission sounds.", [], (.fact "(4) A round of unarmed combat does not begin or end until the bell, gong, airhorn or other audible device approved by the Commission sounds."), .nonoperative, 259495⟩
]
def art14544 : Article := ⟨14544,"523 CMR 14.10",art14544p0⟩

-- 523 CMR 14.11 https://www.mass.gov/regulations/523-CMR-1400-general-requirements-for-all-unarmed-combat-contests-and-exhibitions
def art14545p0 : Array Rule := #[
  -- (1) No persons other than the unarmed combatants and the referee may be in the ring or fenced area during a period of unarmed combat.
  ⟨.ban, "persons", .yes, (.fact "other than the unarmed combatants and the referee"), "be in the ring or fenced area during a period of unarmed combat", [], (.fact "be in the ring or fenced area during a period of unarmed combat"), .review, 259496⟩,
  -- (2) The referee may stop a contest or exhibition if an unauthorized person enters the ring or fenced area during a round.
  ⟨.permission, "The referee", (.fact "if an unauthorized person enters the ring or fenced area during a round"), .no, "stop a contest or exhibition", [], (.fact "stop a contest or exhibition"), .review, 259497⟩
]
def art14545 : Article := ⟨14545,"523 CMR 14.11",art14545p0⟩

-- 523 CMR 14.12 https://www.mass.gov/regulations/523-CMR-1400-general-requirements-for-all-unarmed-combat-contests-and-exhibitions
def art14546p0 : Array Rule := #[
  -- An unarmed combatant guilty of a foul may be disqualified by the referee and, in the case of professional contests, their purse may be withheld by the Commission.
  ⟨.permission, "An unarmed combatant guilty of a foul", .yes, .no, "be disqualified by the referee and, in the case of professional contests, their purse may be withheld by the Commission", [], (.fact "be disqualified by the referee and, in the case of professional contests, their purse may be withheld by the Commission"), .review, 259498⟩,
  -- Disposition of the purse and the penalty to be imposed upon the unarmed combatant will be determined by the Commission.
  ⟨.procedure, "Disposition of the purse and the penalty to be imposed", (.fact "upon the unarmed combatant"), .no, "be determined by the Commission", [], (.fact "be determined by the Commission"), .review, 259499⟩
]
def art14546 : Article := ⟨14546,"523 CMR 14.12",art14546p0⟩

-- 523 CMR 14.13 https://www.mass.gov/regulations/523-CMR-1400-general-requirements-for-all-unarmed-combat-contests-and-exhibitions
def art14547p0 : Array Rule := #[
  -- (1) If the referee determines that a contest or exhibition may not continue because of an injury caused by an intentional foul, the unarmed combatant who committed the intentional foul loses by disqualification.
  ⟨.ban, "", (.fact "If the referee determines that a contest or exhibition"), .no, "continue because of an injury caused by an intentional foul, the unarmed combatant who committed the intentional foul loses by disqualification", [], (.fact "continue because of an injury caused by an intentional foul, the unarmed combatant who committed the intentional foul loses by disqualification"), .review, 259500⟩,
  -- (2) If the referee determines that a contest or exhibition may continue despite an injury caused by an intentional foul, the referee shall immediately inform the Commission’s representative and the judges and shall deduct two points in boxing or one point in mixed martial arts from the score of the unarmed combatant who committed the intentional foul.
  ⟨.permission, "", (.fact "If the referee determines that a contest or exhibition"), .no, "continue despite an injury caused by an intentional foul, the referee shall immediately inform the Commission’s representative and the judges and shall deduct two points in boxing or one point in mixed martial arts from the score of the unarmed combatant who committed the intentional foul", [], (.fact "continue despite an injury caused by an intentional foul, the referee shall immediately inform the Commission’s representative and the judges and shall deduct two points in boxing or one point in mixed martial arts from the score of the unarmed combatant who committed the intentional foul"), .review, 259501⟩,
  -- (3) In boxing only, if an injury caused by intentional foul results in the contest or exhibition being stopped in a later round:
  ⟨.statement, "", .yes, .no, "(3) In boxing only, if an injury caused by intentional foul results in the contest or exhibition being stopped in a later round:", [], (.fact "(3) In boxing only, if an injury caused by intentional foul results in the contest or exhibition being stopped in a later round:"), .nonoperative, 259502⟩,
  -- (a) The injured unarmed combatant wins by technical decision, if they are ahead on the scorecards;
  ⟨.statement, "", .yes, .no, "(a) The injured unarmed combatant wins by technical decision, if they are ahead on the scorecards;", [], (.fact "(a) The injured unarmed combatant wins by technical decision, if they are ahead on the scorecards;"), .nonoperative, 259503⟩,
  -- or (b) The contest or exhibition must be declared a technical draw, if the injured unarmed combatant is behind or even on the scorecards.
  ⟨.duty, "or (b) The contest or exhibition", (.fact "if the injured unarmed combatant is behind or even on the scorecards"), .no, "be declared a technical draw", [], (.fact "be declared a technical draw"), .review, 259504⟩,
  -- (4) If an unarmed combatant injures themselves while attempting to foul his opponent, the referee shall not take any action in their favor and the injury must be treated the same as an injury produced by a fair blow.
  ⟨.ban, "the referee", (.fact "If an unarmed combatant injures themselves while attempting to foul his opponent"), .no, "take any action in their favor and the injury must be treated the same as an injury produced by a fair blow", [], (.fact "take any action in their favor and the injury must be treated the same as an injury produced by a fair blow"), .review, 259505⟩
]
def art14547 : Article := ⟨14547,"523 CMR 14.13",art14547p0⟩

-- 523 CMR 14.14 https://www.mass.gov/regulations/523-CMR-1400-general-requirements-for-all-unarmed-combat-contests-and-exhibitions
def art14548p0 : Array Rule := #[
  -- The referee shall determine whether a contest or exhibition should be stopped because of an injury to an unarmed combatant.
  ⟨.duty, "The referee", .yes, .no, "determine whether a contest or exhibition should be stopped because of an injury to an unarmed combatant", [], (.fact "determine whether a contest or exhibition should be stopped because of an injury to an unarmed combatant"), .review, 259506⟩
]
def art14548 : Article := ⟨14548,"523 CMR 14.14",art14548p0⟩

-- 523 CMR 14.15 https://www.mass.gov/regulations/523-CMR-1400-general-requirements-for-all-unarmed-combat-contests-and-exhibitions
def art14549p0 : Array Rule := #[
  -- Injury (1) The referee may stop a contest or exhibition at any stage if the referee determines that the contest or exhibition is too one-sided or if either unarmed combatant is in such a condition that to continue might subject the unarmed combatant to serious injury.
  ⟨.permission, "Injury (1) The referee", (.either (.fact "if the referee determines that the contest or exhibition is too one-sided") (.fact "if either unarmed combatant is in such a condition that to continue might subject the unarmed combatant to serious injury")), .no, "stop a contest or exhibition at any stage", [], (.fact "stop a contest or exhibition at any stage"), .review, 259507⟩,
  -- (2) The referee shall stop a contest or exhibition of unarmed combat at any stage if the referee determines that both unarmed combatants are in such a condition that to continue might subject the unarmed combatants to serious injury.
  ⟨.duty, "The referee", (.fact "if the referee determines that both unarmed combatants are in such a condition that to continue might subject the unarmed combatants to serious injury"), .no, "stop a contest or exhibition of unarmed combat at any stage", [], (.fact "stop a contest or exhibition of unarmed combat at any stage"), .review, 259508⟩,
  -- If a contest or exhibition is stopped pursuant to 523 CMR 14.16(2), the decision shall be deemed to be a technical draw.
  ⟨.construction, "the decision", (.fact "If a contest or exhibition is stopped pursuant to 523 CMR 14.16(2)"), .no, "shall be deemed to be a technical draw", [], (.fact "shall be deemed to be a technical draw"), .review, 259509⟩
]
def art14549 : Article := ⟨14549,"523 CMR 14.15",art14549p0⟩

-- 523 CMR 14.16 https://www.mass.gov/regulations/523-CMR-1400-general-requirements-for-all-unarmed-combat-contests-and-exhibitions
def art14550p0 : Array Rule := #[
  -- If the referee decides that an unarmed combatant is not honestly competing, they may stop the contest or exhibition before its scheduled completion, disqualify the unarmed combatant and recommend the purse of that unarmed combatant be withheld in whole or in part.
  ⟨.permission, "they", (.fact "If the referee decides that an unarmed combatant is not honestly competing"), .no, "stop the contest or exhibition before its scheduled completion, disqualify the unarmed combatant and recommend the purse of that unarmed combatant be withheld in whole or in part", [], (.fact "stop the contest or exhibition before its scheduled completion, disqualify the unarmed combatant and recommend the purse of that unarmed combatant be withheld in whole or in part"), .review, 259510⟩
]
def art14550 : Article := ⟨14550,"523 CMR 14.16",art14550p0⟩

-- 523 CMR 14.17 https://www.mass.gov/regulations/523-CMR-1400-general-requirements-for-all-unarmed-combat-contests-and-exhibitions
def art14551p0 : Array Rule := #[
  -- An unarmed combatant shall not leave the ring or, if the contest or exhibition is being held in a fenced area, the fenced area, during any period of rest that follows a period of unarmed combat.
  ⟨.ban, "An unarmed combatant", (.fact "if the contest or exhibition is being held in a fenced area, the fenced area, during any period of rest that follows a period of unarmed combat"), .no, "leave the ring or", [], (.fact "leave the ring or"), .review, 259511⟩,
  -- If an unarmed combatant fails or refuses to resume competing when the bell sounds signaling the commencement of the next round, the referee shall award a decision of technical knockout to their opponent as of the round which has last been finished, unless the circumstances indicate to the Commission the need for investigation or punitive action, in which event the referee shall not give a decision and shall recommend that the purse or purses of either or both unarmed combatants be withheld.
  ⟨.duty, "the referee", (.fact "If an unarmed combatant fails or refuses to resume competing when the bell sounds signaling the commencement of the next round"), (.fact "unless the circumstances indicate to the Commission the need for investigation or punitive action, in which event the referee shall not give a decision and shall recommend that the purse or purses of either or both unarmed combatants be withheld"), "award a decision of technical knockout to their opponent as of the round which has last been finished", [], (.fact "award a decision of technical knockout to their opponent as of the round which has last been finished"), .review, 259512⟩
]
def art14551 : Article := ⟨14551,"523 CMR 14.17",art14551p0⟩

-- 523 CMR 14.18 https://www.mass.gov/regulations/523-CMR-1400-general-requirements-for-all-unarmed-combat-contests-and-exhibitions
def art14552p0 : Array Rule := #[
  -- (1) An unarmed combatant who has been knocked or has fallen through the ropes and over the edge of the ring platform during a contest or exhibition:
  ⟨.statement, "", .yes, .no, "(1) An unarmed combatant who has been knocked or has fallen through the ropes and over the edge of the ring platform during a contest or exhibition:", [], (.fact "(1) An unarmed combatant who has been knocked or has fallen through the ropes and over the edge of the ring platform during a contest or exhibition:"), .nonoperative, 259513⟩,
  -- (a) May be helped back by anyone except his or her seconds or manager;
  ⟨.permission, "", .yes, (.fact "except his or her seconds or manager"), "be helped back by anyone", [], (.fact "be helped back by anyone"), .review, 259514⟩,
  -- and the referee will stop the clock, assess the combatant’s condition, and resume time once the combatant is able to safely re-enter the ring.
  ⟨.procedure, "and the referee", .yes, .no, "stop the clock, assess the combatant’s condition, and resume time once the combatant is able to safely re-enter the ring", [], (.fact "stop the clock, assess the combatant’s condition, and resume time once the combatant is able to safely re-enter the ring"), .review, 259515⟩,
  -- (b) Will be given 20 seconds to return to the ring.
  ⟨.procedure, "", .yes, .no, "be given 20 seconds to return to the ring", [], (.fact "be given 20 seconds to return to the ring"), .review, 259516⟩,
  -- (2) An unarmed combatant who has been knocked or has fallen on the ring platform outside the ropes, but not over the edge of the ring platform:
  ⟨.statement, "", .yes, .no, "(2) An unarmed combatant who has been knocked or has fallen on the ring platform outside the ropes, but not over the edge of the ring platform:", [], (.fact "(2) An unarmed combatant who has been knocked or has fallen on the ring platform outside the ropes, but not over the edge of the ring platform:"), .nonoperative, 259517⟩,
  -- (a) May not be helped back by anyone, including, without limitation, his or her seconds or manager;
  ⟨.ban, "", .yes, .no, "be helped back by anyone, including, without limitation, his or her seconds or manager", [], (.fact "be helped back by anyone, including, without limitation, his or her seconds or manager"), .review, 259518⟩,
  -- and the referee may stop the clock and assess the situation until the combatant is able to return to the ring.
  ⟨.permission, "and the referee", .yes, .no, "stop the clock and assess the situation until the combatant is able to return to the ring", [], (.fact "stop the clock and assess the situation until the combatant is able to return to the ring"), .review, 259519⟩,
  -- (b) Will be given ten seconds to regain his or her feet and get back into the ring.
  ⟨.procedure, "", .yes, .no, "be given ten seconds to regain his or her feet and get back into the ring", [], (.fact "be given ten seconds to regain his or her feet and get back into the ring"), .review, 259520⟩,
  -- (3) If the seconds or manager of the unarmed combatant who has been knocked or has fallen pursuant to 523 CMR 14.18(1) and (2) helps the unarmed combatant back into the ring, such help may be cause for disqualification.
  ⟨.permission, "such help", (.fact "If the seconds or manager of the unarmed combatant who has been knocked or has fallen pursuant to 523 CMR 14.18(1) and (2) helps the unarmed combatant back into the ring"), .no, "be cause for disqualification", [], (.fact "be cause for disqualification"), .review, 259521⟩,
  -- (4) When one unarmed combatant has fallen through the ropes, the other unarmed combatant shall retire to the farthest corner and stay there until ordered to continue the contest or exhibition by the referee.
  ⟨.duty, "the other unarmed combatant", (.fact "When one unarmed combatant has fallen through the ropes"), .no, "retire to the farthest corner and stay there until ordered to continue the contest or exhibition by the referee", [], (.fact "retire to the farthest corner and stay there until ordered to continue the contest or exhibition by the referee"), .review, 259522⟩,
  -- (5) An unarmed combatant who deliberately wrestles or throws an opponent from the ring, or who hits him or her when he or she is partly out of the ring and is prevented by the ropes from assuming a position of defense, may be penalized.
  ⟨.permission, "An unarmed combatant", (.both (.fact "when he or she is partly out of the ring and is prevented by the ropes from assuming a position of defense") (.fact "who deliberately wrestles or throws an opponent from the ring, or who hits him or her")), .no, "be penalized", [], (.fact "be penalized"), .review, 259523⟩
]
def art14552 : Article := ⟨14552,"523 CMR 14.18",art14552p0⟩

-- 523 CMR 14.19 https://www.mass.gov/regulations/523-CMR-1400-general-requirements-for-all-unarmed-combat-contests-and-exhibitions
def art14553p0 : Array Rule := #[
  -- At the termination of each contest, the announcer shall announce the winner and the referee shall raise the hand of the winner.
  ⟨.duty, "At the termination of each contest, the announcer", .yes, .no, "announce the winner and the referee shall raise the hand of the winner", [], (.fact "announce the winner and the referee shall raise the hand of the winner"), .review, 259524⟩
]
def art14553 : Article := ⟨14553,"523 CMR 14.19",art14553p0⟩

-- 523 CMR 14.20 https://www.mass.gov/regulations/523-CMR-1400-general-requirements-for-all-unarmed-combat-contests-and-exhibitions
def art14554p0 : Array Rule := #[
  -- (1) A request for change of decision after a contest or exhibition must be in writing, and the Commission may, in its discretion, refuse the request without reviewing details of the fight or holding a hearing.
  ⟨.duty, "A request for change of decision after a contest or exhibition", .yes, .no, "be in writing, and the Commission may, in its discretion, refuse the request without reviewing details of the fight or holding a hearing", [], (.fact "be in writing, and the Commission may, in its discretion, refuse the request without reviewing details of the fight or holding a hearing"), .review, 259525⟩,
  -- (2) The Commission will not exercise its discretion to review a decision unless it receives compelling and plausible allegations of:
  ⟨.ban, "The Commission", .yes, (.fact "unless it receives compelling and plausible allegations of"), "exercise its discretion to review a decision", [], (.fact "exercise its discretion to review a decision"), .review, 259526⟩,
  -- (a) Collusion or fraud affecting the result of a contest or exhibition;
  ⟨.statement, "", .yes, .no, "(a) Collusion or fraud affecting the result of a contest or exhibition;", [], (.fact "(a) Collusion or fraud affecting the result of a contest or exhibition;"), .nonoperative, 259527⟩,
  -- or (b) Scoring error resulting in a decision given to the wrong unarmed combatant;
  ⟨.statement, "", .yes, .no, "or (b) Scoring error resulting in a decision given to the wrong unarmed combatant;", [], (.fact "or (b) Scoring error resulting in a decision given to the wrong unarmed combatant;"), .nonoperative, 259528⟩,
  -- or (c) Flagrant referee error resulting in a decision given to the wrong unarmed combatant.
  ⟨.statement, "", .yes, .no, "or (c) Flagrant referee error resulting in a decision given to the wrong unarmed combatant.", [], (.fact "or (c) Flagrant referee error resulting in a decision given to the wrong unarmed combatant."), .nonoperative, 259529⟩,
  -- (3) The Commission will hold a hearing to review a decision only if it believes there is the potential for licensee discipline, or if in its judgment testimony is required.
  ⟨.procedure, "The Commission", (.either (.fact "only if it believes there is the potential for licensee discipline,") (.fact "if in its judgment testimony is required")), .no, "hold a hearing to review a decision", [], (.fact "hold a hearing to review a decision"), .review, 259530⟩,
  -- In the case of allegations addressed in 523 CMR 14.20(2)(a) and (b), review of the decision will generally be limited to scoring records and / or video of the fight in question.
  ⟨.procedure, "review of the decision", (.fact "In the case of allegations addressed in 523 CMR 14.20(2)(a) and (b)"), .no, "generally be limited to scoring records and / or video of the fight in question", [], (.fact "generally be limited to scoring records and / or video of the fight in question"), .review, 259531⟩,
  -- (4) The Commission will not change a decision unless collusion or error directly affected the outcome of the fight.
  ⟨.ban, "The Commission", .yes, (.fact "unless collusion or error directly affected the outcome of the fight"), "change a decision", [], (.fact "change a decision"), .review, 259532⟩
]
def art14554 : Article := ⟨14554,"523 CMR 14.20",art14554p0⟩

-- 523 CMR 14.21 https://www.mass.gov/regulations/523-CMR-1400-general-requirements-for-all-unarmed-combat-contests-and-exhibitions
def art14555p0 : Array Rule := #[
  -- The physician designated by the Commission shall conduct a post fight examination of each combatant and file a report after a contest or exhibition.
  ⟨.duty, "The physician designated by the Commission", .yes, .no, "conduct a post fight examination of each combatant and file a report after a contest or exhibition", [], (.fact "conduct a post fight examination of each combatant and file a report after a contest or exhibition"), .review, 259533⟩,
  -- The report must list, at a minimum, each case in which an unarmed combatant:
  ⟨.duty, "The report", .yes, .no, "list, at a minimum, each case in which an unarmed combatant", [], (.fact "list, at a minimum, each case in which an unarmed combatant"), .review, 259534⟩,
  -- (1) Was injured during the contest or exhibition;
  ⟨.statement, "", .yes, .no, "(1) Was injured during the contest or exhibition;", [], (.fact "(1) Was injured during the contest or exhibition;"), .nonoperative, 259535⟩,
  -- or (2) Applied for medical aid after the contest or exhibition.
  ⟨.statement, "", .yes, .no, "or (2) Applied for medical aid after the contest or exhibition.", [], (.fact "or (2) Applied for medical aid after the contest or exhibition."), .nonoperative, 259536⟩,
  -- REGULATORY AUTHORITY 523 CMR 14.00: M.G.L. c. 147, § 46.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 523 CMR 14.00: M.G.L. c. 147, § 46.", [], (.fact "REGULATORY AUTHORITY 523 CMR 14.00: M.G.L. c. 147, § 46."), .nonoperative, 259537⟩
]
def art14555 : Article := ⟨14555,"523 CMR 14.21",art14555p0⟩

-- 523 CMR 15.01 https://www.mass.gov/regulations/523-CMR-1500-boxing-contests-and-exhibitions
def art14556p0 : Array Rule := #[
  -- (1) In accordance with M.G.L. c. 147, § 36, each bout shall be judged by three judges.
  ⟨.duty, "In accordance with M.G.L. c. 147, § 36, each bout", .yes, .no, "be judged by three judges", [], (.fact "be judged by three judges"), .review, 259538⟩,
  -- Each judge of a boxing contest or exhibition that is being judged shall score the contest or exhibition and determine the winner through the use of the 10 Points Must System as follows:
  ⟨.duty, "Each judge of a boxing contest or exhibition", (.fact "that is being judged"), .no, "score the contest or exhibition and determine the winner through the use of the 10 Points Must System as follows", [], (.fact "score the contest or exhibition and determine the winner through the use of the 10 Points Must System as follows"), .review, 259539⟩,
  -- (a) The better boxer of a round receives ten points and their opponent proportionately less.
  ⟨.statement, "", .yes, .no, "(a) The better boxer of a round receives ten points and their opponent proportionately less.", [], (.fact "(a) The better boxer of a round receives ten points and their opponent proportionately less."), .nonoperative, 259540⟩,
  -- (b) If the round is even, each boxer receives ten points.
  ⟨.statement, "", .yes, .no, "(b) If the round is even, each boxer receives ten points.", [], (.fact "(b) If the round is even, each boxer receives ten points."), .nonoperative, 259541⟩,
  -- (c) No fraction of points may be given.
  ⟨.ban, "fraction of points", .yes, .no, "be given", [], (.fact "be given"), .review, 259542⟩,
  -- (d) Points for each round must be awarded immediately after the end of the period of unarmed combat in the round.
  ⟨.duty, "Points for each round", .yes, .no, "be awarded immediately after the end of the period of unarmed combat in the round", [], (.fact "be awarded immediately after the end of the period of unarmed combat in the round"), .review, 259543⟩,
  -- (2) After the end of the boxing contest or exhibition, the announcer shall pick up the scores of the judges from the Commission’s desk.
  ⟨.duty, "the announcer", (.fact "After the end of the boxing contest or exhibition"), .no, "pick up the scores of the judges from the Commission’s desk", [], (.fact "pick up the scores of the judges from the Commission’s desk"), .review, 259544⟩,
  -- The majority opinion is conclusive and, if there is no majority, the decision is a draw.
  ⟨.statement, "", .yes, .no, "The majority opinion is conclusive and, if there is no majority, the decision is a draw.", [], (.fact "The majority opinion is conclusive and, if there is no majority, the decision is a draw."), .nonoperative, 259545⟩,
  -- (3) When the Commission has checked the scores, they shall inform the announcer of the decision and the announcer shall inform the audience of the decision over the speaker system.
  ⟨.duty, "they", (.fact "When the Commission has checked the scores"), .no, "inform the announcer of the decision and the announcer shall inform the audience of the decision over the speaker system", [], (.fact "inform the announcer of the decision and the announcer shall inform the audience of the decision over the speaker system"), .review, 259546⟩,
  -- (4) Incomplete rounds shall be scored by the judges.
  ⟨.duty, "Incomplete rounds", .yes, .no, "be scored by the judges", [], (.fact "be scored by the judges"), .review, 259547⟩,
  -- If the referee penalizes either unarmed combatant in an incomplete round, the appropriate points shall be deducted.
  ⟨.duty, "the appropriate points", (.fact "If the referee penalizes either unarmed combatant in an incomplete round"), .no, "be deducted", [], (.fact "be deducted"), .review, 259548⟩
]
def art14556 : Article := ⟨14556,"523 CMR 15.01",art14556p0⟩

-- 523 CMR 15.02 https://www.mass.gov/regulations/523-CMR-1500-boxing-contests-and-exhibitions
def art14557p0 : Array Rule := #[
  -- A fair blow in boxing is one delivered with the padded knuckle part of the glove on the front or side of the head or the front or side of the body above the belt.
  ⟨.statement, "", .yes, .no, "A fair blow in boxing is one delivered with the padded knuckle part of the glove on the front or side of the head or the front or side of the body above the belt.", [], (.fact "A fair blow in boxing is one delivered with the padded knuckle part of the glove on the front or side of the head or the front or side of the body above the belt."), .nonoperative, 259549⟩
]
def art14557 : Article := ⟨14557,"523 CMR 15.02",art14557p0⟩

-- 523 CMR 15.03 https://www.mass.gov/regulations/523-CMR-1500-boxing-contests-and-exhibitions
def art14558p0 : Array Rule := #[
  -- The following acts constitute fouls in boxing:
  ⟨.statement, "", .yes, .no, "The following acts constitute fouls in boxing:", [], (.fact "The following acts constitute fouls in boxing:"), .nonoperative, 259550⟩,
  -- (1) Hitting below the belt. (2) Hitting an opponent who is down or is getting up after being down.
  ⟨.statement, "", .yes, .no, "(1) Hitting below the belt. (2) Hitting an opponent who is down or is getting up after being down.", [], (.fact "(1) Hitting below the belt. (2) Hitting an opponent who is down or is getting up after being down."), .nonoperative, 259551⟩,
  -- (3) Holding an opponent with one hand and hitting with the other.
  ⟨.statement, "", .yes, .no, "(3) Holding an opponent with one hand and hitting with the other.", [], (.fact "(3) Holding an opponent with one hand and hitting with the other."), .nonoperative, 259552⟩,
  -- (4) Holding or deliberately maintaining a clinch.
  ⟨.statement, "", .yes, .no, "(4) Holding or deliberately maintaining a clinch.", [], (.fact "(4) Holding or deliberately maintaining a clinch."), .nonoperative, 259553⟩,
  -- (5) Wrestling or kicking. (6) If the referee has signaled that the opponent has been knocked out, striking an opponent who is helpless as a result of previous blows and so supported by the ropes that he or she does not fall.
  ⟨.statement, "", .yes, .no, "(5) Wrestling or kicking. (6) If the referee has signaled that the opponent has been knocked out, striking an opponent who is helpless as a result of previous blows and so supported by the ropes that he or she does not fall.", [], (.fact "(5) Wrestling or kicking. (6) If the referee has signaled that the opponent has been knocked out, striking an opponent who is helpless as a result of previous blows and so supported by the ropes that he or she does not fall."), .nonoperative, 259554⟩,
  -- 1/27/17 (Mass. Register #1331) (7) Butting with the head or shoulder or using the knee.
  ⟨.statement, "", .yes, .no, "1/27/17 (Mass. Register #1331) (7) Butting with the head or shoulder or using the knee.", [], (.fact "1/27/17 (Mass. Register #1331) (7) Butting with the head or shoulder or using the knee."), .nonoperative, 259555⟩,
  -- (8) Hitting with the open glove, the butt of the hand, the wrist or the elbow, and all backhand blows.
  ⟨.statement, "", .yes, .no, "(8) Hitting with the open glove, the butt of the hand, the wrist or the elbow, and all backhand blows.", [], (.fact "(8) Hitting with the open glove, the butt of the hand, the wrist or the elbow, and all backhand blows."), .nonoperative, 259556⟩,
  -- (9) Purposely going down without being hit.
  ⟨.statement, "", .yes, .no, "(9) Purposely going down without being hit.", [], (.fact "(9) Purposely going down without being hit."), .nonoperative, 259557⟩,
  -- (10) Striking deliberately at that part of the body over the kidneys.
  ⟨.statement, "", .yes, .no, "(10) Striking deliberately at that part of the body over the kidneys.", [], (.fact "(10) Striking deliberately at that part of the body over the kidneys."), .nonoperative, 259558⟩,
  -- (11) Deliberately using the rabbit punch.
  ⟨.statement, "", .yes, .no, "(11) Deliberately using the rabbit punch.", [], (.fact "(11) Deliberately using the rabbit punch."), .nonoperative, 259559⟩,
  -- (12) Jabbing the opponent’s eyes with the thumb of the glove.
  ⟨.statement, "", .yes, .no, "(12) Jabbing the opponent’s eyes with the thumb of the glove.", [], (.fact "(12) Jabbing the opponent’s eyes with the thumb of the glove."), .nonoperative, 259560⟩,
  -- (13) Using abusive language in the ring.
  ⟨.statement, "", .yes, .no, "(13) Using abusive language in the ring.", [], (.fact "(13) Using abusive language in the ring."), .nonoperative, 259561⟩,
  -- (14) Engaging in any unsportsmanlike trick or action which causes injury to an opponent.
  ⟨.statement, "", .yes, .no, "(14) Engaging in any unsportsmanlike trick or action which causes injury to an opponent.", [], (.fact "(14) Engaging in any unsportsmanlike trick or action which causes injury to an opponent."), .nonoperative, 259562⟩,
  -- (15) Hitting on the break. (16) Hitting after the bell has sounded the end of the period of unarmed combat.
  ⟨.statement, "", .yes, .no, "(15) Hitting on the break. (16) Hitting after the bell has sounded the end of the period of unarmed combat.", [], (.fact "(15) Hitting on the break. (16) Hitting after the bell has sounded the end of the period of unarmed combat."), .nonoperative, 259563⟩,
  -- (17) Hitting an opponent whose head is between and outside of the ropes.
  ⟨.statement, "", .yes, .no, "(17) Hitting an opponent whose head is between and outside of the ropes.", [], (.fact "(17) Hitting an opponent whose head is between and outside of the ropes."), .nonoperative, 259564⟩,
  -- (18) Pushing an opponent about the ring or into the ropes.
  ⟨.statement, "", .yes, .no, "(18) Pushing an opponent about the ring or into the ropes.", [], (.fact "(18) Pushing an opponent about the ring or into the ropes."), .nonoperative, 259565⟩
]
def art14558 : Article := ⟨14558,"523 CMR 15.03",art14558p0⟩

-- 523 CMR 15.04 https://www.mass.gov/regulations/523-CMR-1500-boxing-contests-and-exhibitions
def art14559p0 : Array Rule := #[
  -- (1) A referee is the sole arbiter of a bout and is the only individual authorized to stop a contest.
  ⟨.statement, "", .yes, .no, "(1) A referee is the sole arbiter of a bout and is the only individual authorized to stop a contest.", [], (.fact "(1) A referee is the sole arbiter of a bout and is the only individual authorized to stop a contest."), .nonoperative, 259566⟩,
  -- A referee is responsible for enforcing the rules of the contest or exhibition.
  ⟨.statement, "", .yes, .no, "A referee is responsible for enforcing the rules of the contest or exhibition.", [], (.fact "A referee is responsible for enforcing the rules of the contest or exhibition."), .nonoperative, 259567⟩,
  -- They shall not permit unfair practices that may cause injuries to an unarmed combatant.
  ⟨.ban, "They", .yes, .no, "permit unfair practices that may cause injuries to an unarmed combatant", [], (.fact "permit unfair practices that may cause injuries to an unarmed combatant"), .review, 259568⟩,
  -- (2) The referee shall warn the unarmed combatants whenever they are committing fouls.
  ⟨.duty, "The referee", (.fact "whenever they are committing fouls"), .no, "warn the unarmed combatants", [], (.fact "warn the unarmed combatants"), .draft, 259569⟩,
  -- (3) If a boxer commits a foul, the referee may deduct points from them or disqualify them.
  ⟨.permission, "the referee", (.fact "If a boxer commits a foul"), .no, "deduct points from them or disqualify them", [], (.fact "deduct points from them or disqualify them"), .review, 259570⟩
]
def art14559 : Article := ⟨14559,"523 CMR 15.04",art14559p0⟩

-- 523 CMR 15.05 https://www.mass.gov/regulations/523-CMR-1500-boxing-contests-and-exhibitions
def art14560p0 : Array Rule := #[
  -- (1) If a boxer fouls their opponent during a contest or exhibition or commits any other infraction, the referee may penalize them by deducting points from their score, whether or not the foul or infraction was intentional.
  ⟨.permission, "the referee", (.fact "If a boxer fouls their opponent during a contest or exhibition or commits any other infraction"), .no, "penalize them by deducting points from their score, whether or not the foul or infraction was intentional", [], (.fact "penalize them by deducting points from their score, whether or not the foul or infraction was intentional"), .review, 259571⟩,
  -- The referee may determine the number of points to be deducted in each instance and shall base their determination on the severity of the foul or infraction and its effect upon the opponent.
  ⟨.permission, "The referee", (.fact "upon the opponent"), .no, "determine the number of points to be deducted in each instance and shall base their determination on the severity of the foul or infraction and its effect", [], (.fact "determine the number of points to be deducted in each instance and shall base their determination on the severity of the foul or infraction and its effect"), .review, 259572⟩,
  -- (1) When the referee determines that it is necessary to deduct a point or points because of a foul or infraction, they shall warn the offender of the penalty to be assessed.
  ⟨.duty, "they", (.fact "When the referee determines that it is necessary to deduct a point or points because of a foul or infraction"), .no, "warn the offender of the penalty to be assessed", [], (.fact "warn the offender of the penalty to be assessed"), .review, 259573⟩,
  -- (3) The referee shall, as soon as is practical after the foul, notify the judges and both unarmed combatants of the number of points, if any, to be deducted from the score of the offender.
  ⟨.duty, "The referee", (.fact "if any, to be deducted from the score of the offender"), .no, "as soon as is practical after the foul, notify the judges and both unarmed combatants of the number of points", [], (.fact "as soon as is practical after the foul, notify the judges and both unarmed combatants of the number of points"), .review, 259574⟩,
  -- (4) Any point or points to be deducted for any foul or infraction must be deducted in the round in which the foul or infraction occurred, and may not be deducted from the score of any subsequent round.
  ⟨.duty, "Any point or points to be deducted for any foul or infraction", .yes, .no, "be deducted in the round in which the foul or infraction occurred, and may not be deducted from the score of any subsequent round", [], (.fact "be deducted in the round in which the foul or infraction occurred, and may not be deducted from the score of any subsequent round"), .review, 259575⟩,
  -- (5) A boxer may not be declared the winner of a contest or exhibition on the basis of their claim that his or her opponent committed a foul by hitting him or her below the belt.
  ⟨.ban, "A boxer", .yes, .no, "be declared the winner of a contest or exhibition on the basis of their claim that his or her opponent committed a foul by hitting him or her below the belt", [], (.fact "be declared the winner of a contest or exhibition on the basis of their claim that his or her opponent committed a foul by hitting him or her below the belt"), .review, 259576⟩,
  -- If a boxer falls to the floor of the ring or otherwise indicates that they are unwilling to continue because of a claim of a low blow, the contest or exhibition must be declared to be a technical knockout in favor of the boxer who is willing to continue.
  ⟨.duty, "the contest or exhibition", (.fact "If a boxer falls to the floor of the ring or otherwise indicates that they are unwilling to continue because of a claim of a low blow"), .no, "be declared to be a technical knockout in favor of the boxer who is willing to continue", [], (.fact "be declared to be a technical knockout in favor of the boxer who is willing to continue"), .review, 259577⟩
]
def art14560 : Article := ⟨14560,"523 CMR 15.05",art14560p0⟩

-- 523 CMR 15.06 https://www.mass.gov/regulations/523-CMR-1500-boxing-contests-and-exhibitions
def art14561p0 : Array Rule := #[
  -- A boxer guilty of a foul in a contest or exhibition may be disqualified by the referee and their purse ordered withheld by the Commission.
  ⟨.permission, "A boxer guilty of a foul in a contest or exhibition", .yes, .no, "be disqualified by the referee and their purse ordered withheld by the Commission", [], (.fact "be disqualified by the referee and their purse ordered withheld by the Commission"), .review, 259578⟩,
  -- Disposition of the purse and the penalty to be imposed upon the boxer will be determined by the Commission.
  ⟨.procedure, "Disposition of the purse and the penalty to be imposed", (.fact "upon the boxer"), .no, "be determined by the Commission", [], (.fact "be determined by the Commission"), .review, 259579⟩
]
def art14561 : Article := ⟨14561,"523 CMR 15.06",art14561p0⟩

-- 523 CMR 15.07 https://www.mass.gov/regulations/523-CMR-1500-boxing-contests-and-exhibitions
def art14562p0 : Array Rule := #[
  -- (1) If the referee determines that a contest or exhibition may not continue because of an injury caused by an intentional foul, the unarmed combatant who committed the intentional foul loses by disqualification.
  ⟨.ban, "", (.fact "If the referee determines that a contest or exhibition"), .no, "continue because of an injury caused by an intentional foul, the unarmed combatant who committed the intentional foul loses by disqualification", [], (.fact "continue because of an injury caused by an intentional foul, the unarmed combatant who committed the intentional foul loses by disqualification"), .review, 259580⟩,
  -- (2) If the referee determines that a contest or exhibition may continue despite an injury caused by an intentional foul, the referee shall immediately inform the Commission’s representative and the judges and shall deduct two points from the score of the unarmed combatant who committed the intentional foul.
  ⟨.permission, "", (.fact "If the referee determines that a contest or exhibition"), .no, "continue despite an injury caused by an intentional foul, the referee shall immediately inform the Commission’s representative and the judges and shall deduct two points from the score of the unarmed combatant who committed the intentional foul", [], (.fact "continue despite an injury caused by an intentional foul, the referee shall immediately inform the Commission’s representative and the judges and shall deduct two points from the score of the unarmed combatant who committed the intentional foul"), .review, 259581⟩,
  -- (3) If an injury caused by an intentional foul results in the contest or exhibition being stopped in a later round:
  ⟨.statement, "", .yes, .no, "(3) If an injury caused by an intentional foul results in the contest or exhibition being stopped in a later round:", [], (.fact "(3) If an injury caused by an intentional foul results in the contest or exhibition being stopped in a later round:"), .nonoperative, 259582⟩,
  -- (a) The injured unarmed combatant wins by technical decision, if they are ahead on the scorecards;
  ⟨.statement, "", .yes, .no, "(a) The injured unarmed combatant wins by technical decision, if they are ahead on the scorecards;", [], (.fact "(a) The injured unarmed combatant wins by technical decision, if they are ahead on the scorecards;"), .nonoperative, 259583⟩,
  -- or (b) The contest or exhibition must be declared a technical draw, if the injured unarmed combatant is behind or even on the scorecards.
  ⟨.duty, "or (b) The contest or exhibition", (.fact "if the injured unarmed combatant is behind or even on the scorecards"), .no, "be declared a technical draw", [], (.fact "be declared a technical draw"), .review, 259584⟩,
  -- (4) If an unarmed combatant injures themselves while attempting to foul his or her opponent, the referee shall not take any action in their favor and the injury must be treated the same as an injury produced by a fair blow.
  ⟨.ban, "the referee", (.fact "If an unarmed combatant injures themselves while attempting to foul his or her opponent"), .no, "take any action in their favor and the injury must be treated the same as an injury produced by a fair blow", [], (.fact "take any action in their favor and the injury must be treated the same as an injury produced by a fair blow"), .review, 259585⟩
]
def art14562 : Article := ⟨14562,"523 CMR 15.07",art14562p0⟩

-- 523 CMR 15.08 https://www.mass.gov/regulations/523-CMR-1500-boxing-contests-and-exhibitions
def art14563p0 : Array Rule := #[
  -- (1) If a contest or exhibition is stopped because of an accidental foul, the referee shall determine whether the boxer who has been fouled can continue or not.
  ⟨.duty, "the referee", (.fact "If a contest or exhibition is stopped because of an accidental foul"), .no, "determine whether the boxer who has been fouled can continue or not", [], (.fact "determine whether the boxer who has been fouled can continue or not"), .review, 259586⟩,
  -- If the boxer’s chance of winning has not been seriously jeopardized as a result of a foul and if the foul did not involve a concussive impact to the head of the unarmed combatant who was fouled, the referee may order the contest or exhibition continued after a reasonable interval.
  ⟨.permission, "the referee", (.both (.fact "If the boxer’s chance of winning has not been seriously jeopardized as a result of a foul") (.fact "if the foul did not involve a concussive impact to the head of the unarmed combatant who was fouled")), .no, "order the contest or exhibition continued after a reasonable interval", [], (.fact "order the contest or exhibition continued after a reasonable interval"), .review, 259587⟩,
  -- Before the contest or exhibition begins again, the referee shall inform the Commission’s representative of his determination that the foul was accidental.
  ⟨.duty, "the referee", (.fact "Before the contest or exhibition begins again"), .no, "inform the Commission’s representative of his determination that the foul was accidental", [], (.fact "inform the Commission’s representative of his determination that the foul was accidental"), .review, 259588⟩,
  -- (2) If the referee determines that the contest or exhibition may not continue because of an injury suffered as the result of an accidental foul, the contest or exhibition must be declared a no decision if the foul occurs during:
  ⟨.ban, "", (.both (.fact "If the referee determines that the contest or exhibition") (.fact "if the foul occurs during")), .no, "continue because of an injury suffered as the result of an accidental foul, the contest or exhibition must be declared a no decision", [], (.fact "continue because of an injury suffered as the result of an accidental foul, the contest or exhibition must be declared a no decision"), .review, 259589⟩,
  -- (a) The first three rounds of a contest or exhibition that is scheduled for six rounds or less;
  ⟨.statement, "", .yes, .no, "(a) The first three rounds of a contest or exhibition that is scheduled for six rounds or less;", [], (.fact "(a) The first three rounds of a contest or exhibition that is scheduled for six rounds or less;"), .nonoperative, 259590⟩,
  -- or (b) The first four rounds of a contest or exhibition that is scheduled for more than six rounds.
  ⟨.statement, "", .yes, .no, "or (b) The first four rounds of a contest or exhibition that is scheduled for more than six rounds.", [], (.fact "or (b) The first four rounds of a contest or exhibition that is scheduled for more than six rounds."), .nonoperative, 259591⟩,
  -- (3) If an accidental foul renders an unarmed combatant unable to continue the contest or exhibition after:
  ⟨.statement, "", .yes, .no, "(3) If an accidental foul renders an unarmed combatant unable to continue the contest or exhibition after:", [], (.fact "(3) If an accidental foul renders an unarmed combatant unable to continue the contest or exhibition after:"), .nonoperative, 259592⟩,
  -- (a) The completed third round of a contest or exhibition that is scheduled for six rounds or less;
  ⟨.statement, "", .yes, .no, "(a) The completed third round of a contest or exhibition that is scheduled for six rounds or less;", [], (.fact "(a) The completed third round of a contest or exhibition that is scheduled for six rounds or less;"), .nonoperative, 259593⟩,
  -- or (b) The completed fourth round of a contest or exhibition that is scheduled for more than six rounds, the outcome must be determined by scoring the completed rounds and the round during which the referee stops the contest or exhibition.
  ⟨.duty, "or (b) The completed fourth round of a contest or exhibition", (.fact "that is scheduled for more than six rounds, the outcome"), .no, "be determined by scoring the completed rounds and the round during which the referee stops the contest or exhibition", [], (.fact "be determined by scoring the completed rounds and the round during which the referee stops the contest or exhibition"), .review, 259594⟩,
  -- (4) If an injury inflicted by an accidental foul later becomes aggravated by fair blows and the referee orders the contest or exhibition stopped because of the injury, the outcome must be determined by scoring the completed rounds and the round during which the referee stops the contest or exhibition.
  ⟨.duty, "the outcome", (.fact "If an injury inflicted by an accidental foul later becomes aggravated by fair blows and the referee orders the contest or exhibition stopped because of the injury"), .no, "be determined by scoring the completed rounds and the round during which the referee stops the contest or exhibition", [], (.fact "be determined by scoring the completed rounds and the round during which the referee stops the contest or exhibition"), .review, 259595⟩
]
def art14563 : Article := ⟨14563,"523 CMR 15.08",art14563p0⟩

-- 523 CMR 15.09 https://www.mass.gov/regulations/523-CMR-1500-boxing-contests-and-exhibitions
def art14564p0 : Array Rule := #[
  -- Before an unarmed combatant may resume competing after having been knocked or having fallen or slipped to the floor of the ring, the referee shall wipe the gloves of the unarmed combatant with a damp towel or the referee’s shirt.
  ⟨.permission, "Before an unarmed combatant", .yes, .no, "resume competing after having been knocked or having fallen or slipped to the floor of the ring, the referee shall wipe the gloves of the unarmed combatant with a damp towel or the referee’s shirt", [], (.fact "resume competing after having been knocked or having fallen or slipped to the floor of the ring, the referee shall wipe the gloves of the unarmed combatant with a damp towel or the referee’s shirt"), .review, 259596⟩
]
def art14564 : Article := ⟨14564,"523 CMR 15.09",art14564p0⟩

-- 523 CMR 15.10 https://www.mass.gov/regulations/523-CMR-1500-boxing-contests-and-exhibitions
def art14565p0 : Array Rule := #[
  -- (1) When a boxer is knocked down, the referee shall order the opponent to retire to the farthest neutral corner of the ring, by pointing to the corner, and shall immediately begin the count over the unarmed combatant who is down.
  ⟨.duty, "the referee", (.fact "When a boxer is knocked down"), .no, "order the opponent to retire to the farthest neutral corner of the ring, by pointing to the corner, and shall immediately begin the count over the unarmed combatant who is down", [], (.both (.fact "order the opponent to retire to the farthest neutral corner of the ring, by pointing to the corner,") (.fact "immediately begin the count over the unarmed combatant who is down")), .review, 259597⟩,
  -- The referee shall audibly announce the passing of the seconds, accompanying the count with motions of his or her arm, with the downward motion indicating the end of each second.
  ⟨.duty, "The referee", .yes, .no, "audibly announce the passing of the seconds, accompanying the count with motions of his or her arm, with the downward motion indicating the end of each second", [], (.fact "audibly announce the passing of the seconds, accompanying the count with motions of his or her arm, with the downward motion indicating the end of each second"), .review, 259598⟩,
  -- (2) The timekeeper, by effective signaling, shall give the referee the correct one-second interval for their count.
  ⟨.duty, "The timekeeper, by effective signaling", .yes, .no, "give the referee the correct one-second interval for their count", [], (.fact "give the referee the correct one-second interval for their count"), .draft, 259599⟩,
  -- The referee’s count is the official count.
  ⟨.statement, "", .yes, .no, "The referee’s count is the official count.", [], (.fact "The referee’s count is the official count."), .nonoperative, 259600⟩,
  -- Once the referee picks up the count from the timekeeper, the timekeeper shall cease counting.
  ⟨.duty, "Once the referee picks up the count from the timekeeper, the timekeeper", .yes, .no, "cease counting", [], (.fact "cease counting"), .draft, 259601⟩,
  -- No boxer who is knocked down may be allowed to resume competing until the referee has finished counting to eight.
  ⟨.ban, "boxer", (.fact "who is knocked down"), .no, "be allowed to resume competing until the referee has finished counting to eight", [], (.fact "be allowed to resume competing until the referee has finished counting to eight"), .review, 259602⟩,
  -- The boxer may take the count either on the floor or standing.
  ⟨.permission, "The boxer", .yes, .no, "take the count either on the floor or standing", [], (.fact "take the count either on the floor or standing"), .review, 259603⟩,
  -- (3) If the opponent fails to stay in the farthest corner, the referee shall cease counting until they have returned to their corner and shall then go on with the count from the point at which it was interrupted.
  ⟨.duty, "the referee", (.fact "If the opponent fails to stay in the farthest corner"), .no, "cease counting until they have returned to their corner and shall then go on with the count from the point at which it was interrupted", [], (.both (.fact "cease counting until they have returned to their corner") (.fact "then go on with the count from the point at which it was interrupted")), .review, 259604⟩,
  -- If the boxer who is down arises before the count of ten, the referee may step between the unarmed combatants long enough to assure themselves that the unarmed combatant who has just arisen is in condition to continue.
  ⟨.permission, "the referee", (.fact "If the boxer who is down arises before the count of ten"), .no, "step between the unarmed combatants long enough to assure themselves that the unarmed combatant who has just arisen is in condition to continue", [], (.fact "step between the unarmed combatants long enough to assure themselves that the unarmed combatant who has just arisen is in condition to continue"), .draft, 259605⟩,
  -- If so assured, they shall, without loss of time, order both unarmed combatants to go on with the contest or exhibition.
  ⟨.duty, "they", (.fact "If so assured"), .no, "without loss of time, order both unarmed combatants to go on with the contest or exhibition", [], (.fact "without loss of time, order both unarmed combatants to go on with the contest or exhibition"), .review, 259606⟩,
  -- During the intervention by the referee, the striking of a blow by either unarmed combatant may be ruled a foul.
  ⟨.permission, "the striking of a blow by either unarmed combatant", (.fact "During the intervention by the referee"), .no, "be ruled a foul", [], (.fact "be ruled a foul"), .review, 259607⟩,
  -- (4) When a boxer is knocked out, the referee shall perform a full ten-second count unless, in the judgment of the referee, the safety of the boxer would be jeopardized by such a count.
  ⟨.duty, "the referee", (.fact "When a boxer is knocked out"), (.fact "unless, in the judgment of the referee, the safety of the boxer would be jeopardized by such a count"), "perform a full ten-second count", [], (.fact "perform a full ten-second count"), .draft, 259608⟩,
  -- If the boxer who is knocked down is still down when the referee calls the count of ten, the referee shall wave both arms to indicate that he or she has been knocked out.
  ⟨.duty, "the referee", (.fact "If the boxer who is knocked down is still down when the referee calls the count of ten"), .no, "wave both arms to indicate that he or she has been knocked out", [], (.fact "wave both arms to indicate that he or she has been knocked out"), .review, 259609⟩,
  -- (5) If both boxers go down at the same time, the count must be continued as long as one is still down.
  ⟨.duty, "the count", (.fact "If both boxers go down at the same time"), .no, "be continued as long as one is still down", [], (.fact "be continued as long as one is still down"), .review, 259610⟩,
  -- If both boxers remain down until the count of ten, the contest or exhibition must be stopped and the decision is a technical draw.
  ⟨.duty, "the contest or exhibition", (.fact "If both boxers remain down until the count of ten"), .no, "be stopped and the decision is a technical draw", [], (.fact "be stopped and the decision is a technical draw"), .review, 259611⟩,
  -- (6) If a boxer is down and the referee is in the course of counting at the end of a period of unarmed combat, the bell indicating the end of the period of unarmed combat must not be sounded, but the bell must be sounded as soon as the downed unarmed combatant regains his or her feet.
  ⟨.ban, "the bell indicating the end of the period of unarmed combat", (.fact "If a boxer is down and the referee is in the course of counting at the end of a period of unarmed combat"), .no, "be sounded, but the bell must be sounded as soon as the downed unarmed combatant regains his or her feet", [], (.fact "be sounded, but the bell must be sounded as soon as the downed unarmed combatant regains his or her feet"), .review, 259612⟩,
  -- (7) When a boxer has been knocked down before the normal termination of a period of unarmed combat and the period of unarmed combat terminates before he has arisen from the floor of the ring, the referee’s count must be continued.
  ⟨.duty, "the referee’s count", (.fact "When a boxer has been knocked down before the normal termination of a period of unarmed combat and the period of unarmed combat terminates before he has arisen from the floor of the ring"), .no, "be continued", [], (.fact "be continued"), .review, 259613⟩,
  -- If the boxer who is down fails to arise before the count of ten, they are considered to have lost the contest or exhibition by a knockout in the round containing the period of unarmed combat that was just concluded.
  ⟨.statement, "", .yes, .no, "If the boxer who is down fails to arise before the count of ten, they are considered to have lost the contest or exhibition by a knockout in the round containing the period of unarmed combat that was just concluded.", [], (.fact "If the boxer who is down fails to arise before the count of ten, they are considered to have lost the contest or exhibition by a knockout in the round containing the period of unarmed combat that was just concluded."), .nonoperative, 259614⟩,
  -- (8) If a legal blow struck in the final seconds of a period of unarmed combat causes a boxer to go down after the bell has sounded, that knockdown must be regarded as having occurred during the period of unarmed combat just ended and the appropriate count must continue.
  ⟨.duty, "that knockdown", (.fact "If a legal blow struck in the final seconds of a period of unarmed combat causes a boxer to go down after the bell has sounded"), .no, "be regarded as having occurred during the period of unarmed combat just ended and the appropriate count must continue", [], (.fact "be regarded as having occurred during the period of unarmed combat just ended and the appropriate count must continue"), .review, 259615⟩
]
def art14565 : Article := ⟨14565,"523 CMR 15.10",art14565p0⟩

-- 523 CMR 15.11 https://www.mass.gov/regulations/523-CMR-1500-boxing-contests-and-exhibitions
def art14566p0 : Array Rule := #[
  -- If a knockdown occurs before the normal termination of a period of unarmed combat and the unarmed combatant who is down stands up before the count of ten is reached and then falls down immediately without being struck, the referee shall resume the count where it was left off.
  ⟨.duty, "the referee", (.both (.fact "If a knockdown occurs before the normal termination of a period of unarmed combat and the unarmed combatant who is down stands up before the count of ten is reached and then falls down immediately without being struck") (.fact "where it was left off")), .no, "resume the count", [], (.fact "resume the count"), .review, 259616⟩
]
def art14566 : Article := ⟨14566,"523 CMR 15.11",art14566p0⟩

-- 523 CMR 15.12 https://www.mass.gov/regulations/523-CMR-1500-boxing-contests-and-exhibitions
def art14567p0 : Array Rule := #[
  -- (1) If a contest or exhibition is terminated because a boxer is:
  ⟨.statement, "", .yes, .no, "(1) If a contest or exhibition is terminated because a boxer is:", [], (.fact "(1) If a contest or exhibition is terminated because a boxer is:"), .nonoperative, 259617⟩,
  -- (a) Unable to continue; (b) Not honestly competing;
  ⟨.statement, "", .yes, .no, "(a) Unable to continue; (b) Not honestly competing;", [], (.fact "(a) Unable to continue; (b) Not honestly competing;"), .nonoperative, 259618⟩,
  -- (c) Injured; or (d) Disqualified, it may be adjudged a technical knockout to the credit of the winner.
  ⟨.permission, "Injured; or (d) Disqualified, it", .yes, .no, "be adjudged a technical knockout to the credit of the winner", [], (.fact "be adjudged a technical knockout to the credit of the winner"), .review, 259619⟩,
  -- (2) A contest or exhibition which is won by other than a full count of ten or the scoring of the judges must be adjudged a technical knockout to the credit of the winner.
  ⟨.duty, "A contest or exhibition", (.fact "which is won by"), (.fact "other than a full count of ten or the scoring of the judges"), "be adjudged a technical knockout to the credit of the winner", [], (.fact "be adjudged a technical knockout to the credit of the winner"), .review, 259620⟩
]
def art14567 : Article := ⟨14567,"523 CMR 15.12",art14567p0⟩

-- 523 CMR 15.13 https://www.mass.gov/regulations/523-CMR-1500-boxing-contests-and-exhibitions
def art14568p0 : Array Rule := #[
  -- (1) A boxer shall be deemed to be down when:
  ⟨.construction, "A boxer", (.fact "when"), .no, "shall be deemed to be down", [], (.fact "shall be deemed to be down"), .review, 259621⟩,
  -- (a) Any part of their body other than their feet are on the floor;
  ⟨.statement, "", .yes, .no, "(a) Any part of their body other than their feet are on the floor;", [], (.fact "(a) Any part of their body other than their feet are on the floor;"), .nonoperative, 259622⟩,
  -- or (b) They are hanging over the ropes without the ability to protect themselves and they cannot fall to the floor.
  ⟨.ban, "or (b) They are hanging over the ropes without the ability to protect themselves and they", .yes, .no, "fall to the floor", [], (.fact "fall to the floor"), .review, 259623⟩,
  -- (2) A referee may count a boxer out if the boxer is on the floor or is being held up by the ropes.
  ⟨.permission, "A referee", (.fact "if the boxer is on the floor or is being held up by the ropes"), .no, "count a boxer out", [], (.fact "count a boxer out"), .review, 259624⟩,
  -- REGULATORY AUTHORITY 523 CMR 15.00: M.G.L. c. 147, § 46.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 523 CMR 15.00: M.G.L. c. 147, § 46.", [], (.fact "REGULATORY AUTHORITY 523 CMR 15.00: M.G.L. c. 147, § 46."), .nonoperative, 259625⟩
]
def art14568 : Article := ⟨14568,"523 CMR 15.13",art14568p0⟩

-- 523 CMR 16.01 https://www.mass.gov/regulations/523-CMR-1600-mixed-martial-arts-contests-and-exhibitions
def art14569p0 : Array Rule := #[
  -- In accordance with M.G.L. c. 147, § 38, the following limitations shall apply except as otherwise approved by the Commission:
  ⟨.construction, "In accordance with M.G.L. c. 147, § 38, the following limitations", .yes, (.fact "except as otherwise approved by the Commission"), "apply", [], (.fact "apply"), .review, 259626⟩,
  -- (1) A non-championship contest or exhibition of mixed martial arts must not exceed three rounds in duration.
  ⟨.ban, "A non-championship contest or exhibition of mixed martial arts", .yes, .no, "exceed three rounds in duration", [], (.fact "exceed three rounds in duration"), .draft, 259627⟩,
  -- (2) A championship contest of mixed martial arts may be five rounds in duration.
  ⟨.permission, "A championship contest of mixed martial arts", .yes, .no, "be five rounds in duration", [], (.fact "be five rounds in duration"), .review, 259628⟩,
  -- (3) A period of unarmed combat in a contest or exhibition of mixed martial arts must be five minutes in duration.
  ⟨.duty, "A period of unarmed combat in a contest or exhibition of mixed martial arts", .yes, .no, "be five minutes in duration", [], (.fact "be five minutes in duration"), .review, 259629⟩,
  -- A period of rest following a period of unarmed combat in a contest or exhibition of mixed martial arts must be one minute in duration.
  ⟨.duty, "A period of rest following a period of unarmed combat in a contest or exhibition of mixed martial arts", .yes, .no, "be one minute in duration", [], (.fact "be one minute in duration"), .review, 259630⟩
]
def art14569 : Article := ⟨14569,"523 CMR 16.01",art14569p0⟩

-- 523 CMR 16.02 https://www.mass.gov/regulations/523-CMR-1600-mixed-martial-arts-contests-and-exhibitions
def art14570p0 : Array Rule := #[
  -- (1) In accordance with M.G.L. c. 147, § 36, each bout shall be judged by three judges.
  ⟨.duty, "In accordance with M.G.L. c. 147, § 36, each bout", .yes, .no, "be judged by three judges", [], (.fact "be judged by three judges"), .review, 259631⟩,
  -- Each judge of a contest or exhibition of mixed martial arts shall score the contest or exhibition and determine the winner through the use of the 10 Points Must System as follows:
  ⟨.duty, "Each judge of a contest or exhibition of mixed martial arts", .yes, .no, "score the contest or exhibition and determine the winner through the use of the 10 Points Must System as follows", [], (.fact "score the contest or exhibition and determine the winner through the use of the 10 Points Must System as follows"), .review, 259632⟩,
  -- (a) The better unarmed combatant of a round receives ten points and their opponent proportionately less.
  ⟨.statement, "", .yes, .no, "(a) The better unarmed combatant of a round receives ten points and their opponent proportionately less.", [], (.fact "(a) The better unarmed combatant of a round receives ten points and their opponent proportionately less."), .nonoperative, 259633⟩,
  -- (b) No fraction of points may be given.
  ⟨.ban, "fraction of points", .yes, .no, "be given", [], (.fact "be given"), .review, 259634⟩,
  -- (c) Points for each round must be awarded immediately after the end of the period of unarmed combat in the round.
  ⟨.duty, "Points for each round", .yes, .no, "be awarded immediately after the end of the period of unarmed combat in the round", [], (.fact "be awarded immediately after the end of the period of unarmed combat in the round"), .review, 259635⟩,
  -- (2) In determining a score, the judges shall consider and give weight to mixed martial arts techniques, in the following order: effective striking/grappling, effective aggressiveness, and fighting area control.
  ⟨.duty, "In determining a score, the judges", .yes, .no, "consider and give weight to mixed martial arts techniques, in the following order: effective striking/grappling, effective aggressiveness, and fighting area control", [], (.fact "consider and give weight to mixed martial arts techniques, in the following order: effective striking/grappling, effective aggressiveness, and fighting area control"), .review, 259636⟩,
  -- The default scoring criteria shall be that which is promulgated by the Association of Boxing Commissions, except for any specific criteria the Commission may amend, remove, or add for use in Massachusetts.
  ⟨.duty, "The default scoring criteria", .yes, (.fact "except for any specific criteria the Commission may amend, remove, or add for use in Massachusetts"), "be that which is promulgated by the Association of Boxing Commissions", [], (.fact "be that which is promulgated by the Association of Boxing Commissions"), .review, 259637⟩,
  -- (3) The majority opinion is conclusive and, if there is no majority, the decision is a draw.
  ⟨.statement, "", .yes, .no, "(3) The majority opinion is conclusive and, if there is no majority, the decision is a draw.", [], (.fact "(3) The majority opinion is conclusive and, if there is no majority, the decision is a draw."), .nonoperative, 259638⟩,
  -- Use of an overtime round must be approved by the Commission prior to the event and should be requested contemporaneously upon the filing of the fight card.
  ⟨.duty, "Use of an overtime round", (.fact "upon the filing of the fight card"), .no, "be approved by the Commission prior to the event and should be requested contemporaneously", [], (.fact "be approved by the Commission prior to the event and should be requested contemporaneously"), .review, 259639⟩,
  -- In order for use of an overtime round to be approved, a provision agreeing to such must be contained in the bout agreement of the combatants.
  ⟨.duty, "In order for use of an overtime round to be approved, a provision agreeing to such", .yes, .no, "be contained in the bout agreement of the combatants", [], (.fact "be contained in the bout agreement of the combatants"), .review, 259640⟩,
  -- (4) When the Commission’s representative has checked the scores, they shall inform the announcer of the decision.
  ⟨.duty, "they", (.fact "When the Commission’s representative has checked the scores"), .no, "inform the announcer of the decision", [], (.fact "inform the announcer of the decision"), .review, 259641⟩,
  -- The announcer shall inform the audience of the decision over the speaker system.
  ⟨.duty, "The announcer", .yes, .no, "inform the audience of the decision over the speaker system", [], (.fact "inform the audience of the decision over the speaker system"), .draft, 259642⟩,
  -- (5) If a fight is stopped due to an injury caused by an accidental foul, or for any other unforeseen circumstance, the round of the stoppage shall be scored and counted using the 10 Point Must System if the round is at least half way complete.
  ⟨.duty, "or for any other unforeseen circumstance, the round of the stoppage", (.both (.fact "If a fight is stopped due to an injury caused by an accidental foul") (.fact "if the round is at least half way complete")), .no, "be scored and counted using the 10 Point Must System", [], (.fact "be scored and counted using the 10 Point Must System"), .review, 259643⟩,
  -- If the referee penalizes either unarmed combatant in an incomplete round, the appropriate points shall be deducted.
  ⟨.duty, "the appropriate points", (.fact "If the referee penalizes either unarmed combatant in an incomplete round"), .no, "be deducted", [], (.fact "be deducted"), .review, 259644⟩,
  -- 1/27/17 (Mass. Register #1331)
  ⟨.statement, "", .yes, .no, "1/27/17 (Mass. Register #1331)", [], (.fact "1/27/17 (Mass. Register #1331)"), .nonoperative, 259645⟩
]
def art14570 : Article := ⟨14570,"523 CMR 16.02",art14570p0⟩

-- 523 CMR 16.03 https://www.mass.gov/regulations/523-CMR-1600-mixed-martial-arts-contests-and-exhibitions
def art14571p0 : Array Rule := #[
  -- The following acts constitute fouls in a contest or exhibition of mixed martial arts, the details of which default to the Association of Boxing Commissions' Unified Rules of MMA "FOULS":
  ⟨.statement, "", .yes, .no, "The following acts constitute fouls in a contest or exhibition of mixed martial arts, the details of which default to the Association of Boxing Commissions' Unified Rules of MMA \"FOULS\":", [], (.fact "The following acts constitute fouls in a contest or exhibition of mixed martial arts, the details of which default to the Association of Boxing Commissions' Unified Rules of MMA \"FOULS\":"), .nonoperative, 259646⟩,
  -- (1) Butting with the head. (2) Eye gouging of any kind.
  ⟨.statement, "", .yes, .no, "(1) Butting with the head. (2) Eye gouging of any kind.", [], (.fact "(1) Butting with the head. (2) Eye gouging of any kind."), .nonoperative, 259647⟩,
  -- (3) Biting. (4) Hair pulling. (5) Fishhooking.
  ⟨.statement, "", .yes, .no, "(3) Biting. (4) Hair pulling. (5) Fishhooking.", [], (.fact "(3) Biting. (4) Hair pulling. (5) Fishhooking."), .nonoperative, 259648⟩,
  -- (6) Groin attacks of any kind. (7) Putting a finger into any orifice or into any cut or laceration on an opponent.
  ⟨.statement, "", .yes, .no, "(6) Groin attacks of any kind. (7) Putting a finger into any orifice or into any cut or laceration on an opponent.", [], (.fact "(6) Groin attacks of any kind. (7) Putting a finger into any orifice or into any cut or laceration on an opponent."), .nonoperative, 259649⟩,
  -- (8) Small joint manipulation. (9) Striking to the spine or the back of the head.
  ⟨.statement, "", .yes, .no, "(8) Small joint manipulation. (9) Striking to the spine or the back of the head.", [], (.fact "(8) Small joint manipulation. (9) Striking to the spine or the back of the head."), .nonoperative, 259650⟩,
  -- (10) Striking downward using the point of the elbow.
  ⟨.statement, "", .yes, .no, "(10) Striking downward using the point of the elbow.", [], (.fact "(10) Striking downward using the point of the elbow."), .nonoperative, 259651⟩,
  -- (11) Throat strikes of any kind, including, without limitation, grabbing the trachea.
  ⟨.statement, "", .yes, .no, "(11) Throat strikes of any kind, including, without limitation, grabbing the trachea.", [], (.fact "(11) Throat strikes of any kind, including, without limitation, grabbing the trachea."), .nonoperative, 259652⟩,
  -- (12) Clawing, pinching or twisting the flesh.
  ⟨.statement, "", .yes, .no, "(12) Clawing, pinching or twisting the flesh.", [], (.fact "(12) Clawing, pinching or twisting the flesh."), .nonoperative, 259653⟩,
  -- (13) Kicking the head of a grounded opponent.
  ⟨.statement, "", .yes, .no, "(13) Kicking the head of a grounded opponent.", [], (.fact "(13) Kicking the head of a grounded opponent."), .nonoperative, 259654⟩,
  -- (14) Kneeing the head of a grounded opponent.
  ⟨.statement, "", .yes, .no, "(14) Kneeing the head of a grounded opponent.", [], (.fact "(14) Kneeing the head of a grounded opponent."), .nonoperative, 259655⟩,
  -- (15) Stomping a grounded opponent.
  ⟨.statement, "", .yes, .no, "(15) Stomping a grounded opponent.", [], (.fact "(15) Stomping a grounded opponent."), .nonoperative, 259656⟩,
  -- (16) Spiking an opponent to the canvas on his head or neck.
  ⟨.statement, "", .yes, .no, "(16) Spiking an opponent to the canvas on his head or neck.", [], (.fact "(16) Spiking an opponent to the canvas on his head or neck."), .nonoperative, 259657⟩,
  -- (17) Throwing an opponent out of the ring or fenced area.
  ⟨.statement, "", .yes, .no, "(17) Throwing an opponent out of the ring or fenced area.", [], (.fact "(17) Throwing an opponent out of the ring or fenced area."), .nonoperative, 259658⟩,
  -- (18) Holding the shorts or gloves of an opponent.
  ⟨.statement, "", .yes, .no, "(18) Holding the shorts or gloves of an opponent.", [], (.fact "(18) Holding the shorts or gloves of an opponent."), .nonoperative, 259659⟩,
  -- (19) Spitting at an opponent. (20) Engaging in any unsportsmanlike conduct that causes an injury to an opponent.
  ⟨.statement, "", .yes, .no, "(19) Spitting at an opponent. (20) Engaging in any unsportsmanlike conduct that causes an injury to an opponent.", [], (.fact "(19) Spitting at an opponent. (20) Engaging in any unsportsmanlike conduct that causes an injury to an opponent."), .nonoperative, 259660⟩,
  -- (21) Holding the ropes or the fence.
  ⟨.statement, "", .yes, .no, "(21) Holding the ropes or the fence.", [], (.fact "(21) Holding the ropes or the fence."), .nonoperative, 259661⟩,
  -- (22) Using abusive language in the ring or fenced area.
  ⟨.statement, "", .yes, .no, "(22) Using abusive language in the ring or fenced area.", [], (.fact "(22) Using abusive language in the ring or fenced area."), .nonoperative, 259662⟩,
  -- (23) Attacking an opponent on or during the break.
  ⟨.statement, "", .yes, .no, "(23) Attacking an opponent on or during the break.", [], (.fact "(23) Attacking an opponent on or during the break."), .nonoperative, 259663⟩,
  -- (24) Attacking an opponent who is under the care of the referee.
  ⟨.statement, "", .yes, .no, "(24) Attacking an opponent who is under the care of the referee.", [], (.fact "(24) Attacking an opponent who is under the care of the referee."), .nonoperative, 259664⟩,
  -- (25) Attacking an opponent after the bell has sounded the end of the period of unarmed combat.
  ⟨.statement, "", .yes, .no, "(25) Attacking an opponent after the bell has sounded the end of the period of unarmed combat.", [], (.fact "(25) Attacking an opponent after the bell has sounded the end of the period of unarmed combat."), .nonoperative, 259665⟩,
  -- (26) Flagrantly disregarding the instructions of the referee.
  ⟨.statement, "", .yes, .no, "(26) Flagrantly disregarding the instructions of the referee.", [], (.fact "(26) Flagrantly disregarding the instructions of the referee."), .nonoperative, 259666⟩,
  -- (27) Timidity, including, without limitation, avoiding contact with an opponent, intentionally or consistently dropping the mouthpiece or faking an injury.
  ⟨.statement, "", .yes, .no, "(27) Timidity, including, without limitation, avoiding contact with an opponent, intentionally or consistently dropping the mouthpiece or faking an injury.", [], (.fact "(27) Timidity, including, without limitation, avoiding contact with an opponent, intentionally or consistently dropping the mouthpiece or faking an injury."), .nonoperative, 259667⟩,
  -- (28) Interference by the corner. (29) For amateur contests only:
  ⟨.statement, "", .yes, .no, "(28) Interference by the corner. (29) For amateur contests only:", [], (.fact "(28) Interference by the corner. (29) For amateur contests only:"), .nonoperative, 259668⟩,
  -- (a) Elbowing; (b) Kneeing to the head while standing;
  ⟨.statement, "", .yes, .no, "(a) Elbowing; (b) Kneeing to the head while standing;", [], (.fact "(a) Elbowing; (b) Kneeing to the head while standing;"), .nonoperative, 259669⟩
]
def art14571p1 : Array Rule := #[
  -- and (c) Heel hooks.
  ⟨.statement, "", .yes, .no, "and (c) Heel hooks.", [], (.fact "and (c) Heel hooks."), .nonoperative, 259670⟩
]
def art14571 : Article := ⟨14571,"523 CMR 16.03",(art14571p0 ++ art14571p1)⟩

-- 523 CMR 16.04 https://www.mass.gov/regulations/523-CMR-1600-mixed-martial-arts-contests-and-exhibitions
def art14572p0 : Array Rule := #[
  -- (1) If an unarmed combatant fouls their opponent during a contest or exhibition of mixed martial arts, the referee may penalize them by deducting points from their score, whether or not the foul was intentional.
  ⟨.permission, "the referee", (.fact "If an unarmed combatant fouls their opponent during a contest or exhibition of mixed martial arts"), .no, "penalize them by deducting points from their score, whether or not the foul was intentional", [], (.fact "penalize them by deducting points from their score, whether or not the foul was intentional"), .review, 259671⟩,
  -- The referee may determine the number of points to be deducted in each instance and shall base their determination on the severity of the foul and its effect upon the opponent except that in the case of an intentional foul inflicting injury, as determined solely by the referee, one point must be deducted in accordance with 523 CMR 14.14(2).
  ⟨.permission, "The referee", (.fact "upon the opponent except that in the case of an intentional foul inflicting injury, as determined solely by the referee, one point must be deducted in accordance with 523 CMR 14.14(2)"), .no, "determine the number of points to be deducted in each instance and shall base their determination on the severity of the foul and its effect", [], (.fact "determine the number of points to be deducted in each instance and shall base their determination on the severity of the foul and its effect"), .review, 259672⟩,
  -- (2) The referee shall, as soon as is practical after the foul, notify the judges and both unarmed combatants of the number of points, if any, to be deducted from the score of the offender.
  ⟨.duty, "The referee", (.fact "if any, to be deducted from the score of the offender"), .no, "as soon as is practical after the foul, notify the judges and both unarmed combatants of the number of points", [], (.fact "as soon as is practical after the foul, notify the judges and both unarmed combatants of the number of points"), .review, 259673⟩,
  -- (3) Any point or points to be deducted for any foul must be deducted in the round in which the foul occurred and may not be deducted from the score of any subsequent round.
  ⟨.duty, "Any point or points to be deducted for any foul", .yes, .no, "be deducted in the round in which the foul occurred and may not be deducted from the score of any subsequent round", [], (.fact "be deducted in the round in which the foul occurred and may not be deducted from the score of any subsequent round"), .review, 259674⟩
]
def art14572 : Article := ⟨14572,"523 CMR 16.04",art14572p0⟩

-- 523 CMR 16.05 https://www.mass.gov/regulations/523-CMR-1600-mixed-martial-arts-contests-and-exhibitions
def art14573p0 : Array Rule := #[
  -- (1) If a contest or exhibition of mixed martial arts is stopped because of an accidental foul, the referee shall determine whether the unarmed combatant who has been fouled can continue or not.
  ⟨.duty, "the referee", (.fact "If a contest or exhibition of mixed martial arts is stopped because of an accidental foul"), .no, "determine whether the unarmed combatant who has been fouled can continue or not", [], (.fact "determine whether the unarmed combatant who has been fouled can continue or not"), .review, 259675⟩,
  -- A recuperative interval of not more than five minutes is allowed for groin fouls only.
  ⟨.statement, "", .yes, .no, "A recuperative interval of not more than five minutes is allowed for groin fouls only.", [⟨"not more than five minutes",.le,5,1,"minute"⟩], (.fact "A recuperative interval of not more than five minutes is allowed for groin fouls only."), .nonoperative, 259676⟩,
  -- Immediately after separating the unarmed combatants, the referee shall inform the Commission of his determination that the foul was accidental.
  ⟨.duty, "Immediately after separating the unarmed combatants, the referee", .yes, .no, "inform the Commission of his determination that the foul was accidental", [], (.fact "inform the Commission of his determination that the foul was accidental"), .draft, 259677⟩,
  -- (2) If the referee determines that a contest or exhibition of mixed martial arts may not continue because of an injury suffered as the result of an accidental foul, the contest or exhibition must be declared a no decision if the foul occurs during:
  ⟨.ban, "", (.both (.fact "If the referee determines that a contest or exhibition of mixed martial arts") (.fact "if the foul occurs during")), .no, "continue because of an injury suffered as the result of an accidental foul, the contest or exhibition must be declared a no decision", [], (.fact "continue because of an injury suffered as the result of an accidental foul, the contest or exhibition must be declared a no decision"), .review, 259678⟩,
  -- (a) The first two rounds of a contest or exhibition that is scheduled for three rounds or less;
  ⟨.statement, "", .yes, .no, "(a) The first two rounds of a contest or exhibition that is scheduled for three rounds or less;", [], (.fact "(a) The first two rounds of a contest or exhibition that is scheduled for three rounds or less;"), .nonoperative, 259679⟩,
  -- or (b) The first three rounds of a contest or exhibition that is scheduled for more than three rounds.
  ⟨.statement, "", .yes, .no, "or (b) The first three rounds of a contest or exhibition that is scheduled for more than three rounds.", [], (.fact "or (b) The first three rounds of a contest or exhibition that is scheduled for more than three rounds."), .nonoperative, 259680⟩,
  -- (3) If an accidental foul renders an unarmed combatant unable to continue the contest or exhibition after:
  ⟨.statement, "", .yes, .no, "(3) If an accidental foul renders an unarmed combatant unable to continue the contest or exhibition after:", [], (.fact "(3) If an accidental foul renders an unarmed combatant unable to continue the contest or exhibition after:"), .nonoperative, 259681⟩,
  -- (a) The completed second round of a contest or exhibition that is scheduled for three rounds or less;
  ⟨.statement, "", .yes, .no, "(a) The completed second round of a contest or exhibition that is scheduled for three rounds or less;", [], (.fact "(a) The completed second round of a contest or exhibition that is scheduled for three rounds or less;"), .nonoperative, 259682⟩,
  -- or (b) The completed third round of a contest or exhibition that is scheduled for more than three rounds, the outcome must be determined by scoring the completed rounds and the round during which the referee stops the contest or exhibition if that round is more than half way complete.
  ⟨.duty, "or (b) The completed third round of a contest or exhibition", (.both (.fact "if that round is more than half way complete") (.fact "that is scheduled for more than three rounds, the outcome")), .no, "be determined by scoring the completed rounds and the round during which the referee stops the contest or exhibition", [], (.fact "be determined by scoring the completed rounds and the round during which the referee stops the contest or exhibition"), .review, 259683⟩,
  -- (4) If an injury inflicted by an accidental foul later becomes aggravated by fair blows and the referee orders the contest or exhibition stopped because of the injury, the outcome must be determined by scoring the completed rounds and the round during which the referee stops the contest or exhibition.
  ⟨.duty, "the outcome", (.fact "If an injury inflicted by an accidental foul later becomes aggravated by fair blows and the referee orders the contest or exhibition stopped because of the injury"), .no, "be determined by scoring the completed rounds and the round during which the referee stops the contest or exhibition", [], (.fact "be determined by scoring the completed rounds and the round during which the referee stops the contest or exhibition"), .review, 259684⟩
]
def art14573 : Article := ⟨14573,"523 CMR 16.05",art14573p0⟩

-- Check artificial fact patterns against the actual declarations above.
#eval Bench.checkAll #[art14440, art14441, art14442, art14443, art14444, art14445, art14446, art14447, art14448, art14449, art14450, art14451, art14452, art14453, art14454, art14455, art14456, art14457, art14458, art14459, art14460, art14461, art14462, art14463, art14464, art14465, art14466, art14467, art14468, art14469, art14470, art14471, art14472, art14473, art14474, art14475, art14476, art14477, art14478, art14479, art14480, art14481, art14482, art14483, art14484, art14485, art14486, art14487, art14488, art14489, art14490, art14491, art14492, art14493, art14494, art14495, art14496, art14497, art14498, art14499, art14500, art14501, art14502, art14503, art14504, art14505, art14506, art14507, art14508, art14509, art14510, art14511, art14512, art14513, art14514, art14515, art14516, art14517, art14518, art14519, art14520, art14521, art14522, art14523, art14524, art14525, art14526, art14527, art14528, art14529, art14530, art14531, art14532, art14533, art14534, art14535, art14536, art14537, art14538, art14539, art14540, art14541, art14542, art14543, art14544, art14545, art14546, art14547, art14548, art14549, art14550, art14551, art14552, art14553, art14554, art14555, art14556, art14557, art14558, art14559, art14560, art14561, art14562, art14563, art14564, art14565, art14566, art14567, art14568, art14569, art14570, art14571, art14572, art14573]
