import Bench
open MADepth
namespace MADepth.Library
set_option maxRecDepth 8000
set_option maxHeartbeats 5000000

-- 103 CMR 471.09 https://www.mass.gov/regulations/103-CMR-47100-religious-programs-and-services
def art1062p0 : Array Rule := #[
  -- (1) General. Clergy visits shall take place during normal visiting hours.
  ⟨.duty, "General. Clergy visits", .yes, .no, "take place during normal visiting hours", [], (.fact "take place during normal visiting hours"), .review, 17596⟩,
  -- However, under extenuating circumstances, special visits with clergy may be permitted for any reasonable purpose with the authorization of the Superintendent or designee.
  ⟨.permission, "However, under extenuating circumstances, special visits with clergy", .yes, .no, "be permitted for any reasonable purpose with the authorization of the Superintendent or designee", [], (.fact "be permitted for any reasonable purpose with the authorization of the Superintendent or designee"), .review, 17597⟩,
  -- When special visits are scheduled outside normal circumstances, they shall be scheduled in the IMS Inmate Schedule screen utilizing the activity type of "visit" and a notation of "clergy" in the description field.
  ⟨.duty, "they", (.fact "When special visits are scheduled outside normal circumstances"), .no, "be scheduled in the IMS Inmate Schedule screen utilizing the activity type of \"visit\" and a notation of \"clergy\" in the description field", [], (.fact "be scheduled in the IMS Inmate Schedule screen utilizing the activity type of \"visit\" and a notation of \"clergy\" in the description field"), .review, 17598⟩,
  -- (2) Special Visiting Areas. Clergy visits shall normally be held in approved visiting areas.
  ⟨.duty, "Special Visiting Areas. Clergy visits", .yes, .no, "normally be held in approved visiting areas", [], (.fact "normally be held in approved visiting areas"), .review, 17599⟩,
  -- However, if these areas do not provide the degree of privacy that the clergy member deems appropriate for the purpose of the visit, the clergy member may request that a special visiting area be provided, subject to the Superintendent's approval.
  ⟨.permission, "However, the clergy member", (.both (.fact "if these areas do not provide the degree of privacy that the clergy member deems appropriate for the purpose of the visit") (.fact "subject to the Superintendent's approval")), .no, "request that a special visiting area be provided", [], (.fact "request that a special visiting area be provided"), .review, 17600⟩,
  -- The Superintendent of the institution or designee may identify any area of the institution as a special visiting area for clergy visits.
  ⟨.permission, "The Superintendent of the institution or designee", .yes, .no, "identify any area of the institution as a special visiting area for clergy visits", [], (.fact "identify any area of the institution as a special visiting area for clergy visits"), .draft, 17601⟩,
  -- (3) Visiting clergy may be permitted to meet with more than one inmate at a time where the following procedure is utilized:
  ⟨.permission, "Visiting clergy", (.fact "where the following procedure is utilized"), .no, "be permitted to meet with more than one inmate at a time", [], (.fact "be permitted to meet with more than one inmate at a time"), .review, 17602⟩,
  -- (a) Any requests by visiting clergy to meet with more than one inmate at a time shall be referred to an Institution Chaplain.
  ⟨.duty, "Any requests by visiting clergy to meet with more than one inmate at a time", .yes, .no, "be referred to an Institution Chaplain", [], (.fact "be referred to an Institution Chaplain"), .review, 17603⟩,
  -- (b) The Institution Chaplain shall verify, on a case-by-case basis, the status of the inquiring clergy.
  ⟨.duty, "The Institution Chaplain", .yes, .no, "verify, on a case-by-case basis, the status of the inquiring clergy", [], (.fact "verify, on a case-by-case basis, the status of the inquiring clergy"), .draft, 17604⟩,
  -- If the Institution Chaplain verifies that the visiting clergy is in good standing, he or she shall notify the Director of Treatment or the Superintendent's designee.
  ⟨.duty, "he or she", (.fact "If the Institution Chaplain verifies that the visiting clergy is in good standing"), .no, "notify the Director of Treatment or the Superintendent's designee", [], (.fact "notify the Director of Treatment or the Superintendent's designee"), .review, 17605⟩,
  -- (c) Upon approval by the Superintendent, visiting clergy may then schedule visits with more than one inmate as allowed, on conditions set forth by the Superintendent.
  ⟨.permission, "visiting clergy", (.fact "Upon approval by the Superintendent"), .no, "then schedule visits with more than one inmate as allowed, on conditions set forth by the Superintendent", [], (.fact "then schedule visits with more than one inmate as allowed, on conditions set forth by the Superintendent"), .draft, 17606⟩
]
def art1062 : Article := ⟨1062,"103 CMR 471.09",art1062p0⟩

-- 103 CMR 471.10 https://www.mass.gov/regulations/103-CMR-47100-religious-programs-and-services
def art1063p0 : Array Rule := #[
  -- (1) General. Each institution will actively encourage clergy and other members of community religious organizations to become involved in the inmate religious activities.
  ⟨.procedure, "General. Each institution", .yes, .no, "actively encourage clergy and other members of community religious organizations to become involved in the inmate religious activities", [], (.fact "actively encourage clergy and other members of community religious organizations to become involved in the inmate religious activities"), .review, 17607⟩,
  -- (2) Community Religious Volunteers.
  ⟨.statement, "", .yes, .no, "(2) Community Religious Volunteers.", [], (.fact "(2) Community Religious Volunteers."), .nonoperative, 17608⟩,
  -- Any member of the community who is interested in acting as a volunteer in the inmate religious program shall initially be directed to the Institution Chaplain.
  ⟨.duty, "Any member of the community", (.fact "who is interested in acting as a volunteer in the inmate religious program"), .no, "initially be directed to the Institution Chaplain", [], (.fact "initially be directed to the Institution Chaplain"), .review, 17609⟩,
  -- Each person shall also be reviewed for volunteer status pursuant to 103 CMR 485.00: Volunteers and Volunteer Programs.
  ⟨.duty, "Each person", .yes, .no, "also be reviewed for volunteer status pursuant to 103 CMR 485.00: Volunteers and Volunteer Programs", [], (.fact "also be reviewed for volunteer status pursuant to 103 CMR 485.00: Volunteers and Volunteer Programs"), .review, 17610⟩
]
def art1063 : Article := ⟨1063,"103 CMR 471.10",art1063p0⟩

-- 103 CMR 471.11 https://www.mass.gov/regulations/103-CMR-47100-religious-programs-and-services
def art1064p0 : Array Rule := #[
  -- Volunteer chaplains’ access shall be limited to the needs of the religious program or activity in which they are participating.
  ⟨.duty, "Volunteer chaplains’ access", .yes, .no, "be limited to the needs of the religious program or activity in which they are participating", [], (.fact "be limited to the needs of the religious program or activity in which they are participating"), .review, 17611⟩
]
def art1064 : Article := ⟨1064,"103 CMR 471.11",art1064p0⟩

-- 103 CMR 471.12 https://www.mass.gov/regulations/103-CMR-47100-religious-programs-and-services
def art1065p0 : Array Rule := #[
  -- (1) General. Each institution shall monitor its religious programs on an on-going basis and conduct periodic assessments.
  ⟨.duty, "General. Each institution", .yes, .no, "monitor its religious programs on an on-going basis and conduct periodic assessments", [], (.fact "monitor its religious programs on an on-going basis and conduct periodic assessments"), .review, 17612⟩,
  -- (2) Program Monitoring. The Superintendent or a designee shall develop a monitoring system that provides an on-going review of all religious activities and services and be responsible for maintaining all records related to program monitoring.
  ⟨.duty, "Program Monitoring. The Superintendent or a designee", .yes, .no, "develop a monitoring system that provides an on-going review of all religious activities and services and be responsible for maintaining all records related to program monitoring", [], (.fact "develop a monitoring system that provides an on-going review of all religious activities and services and be responsible for maintaining all records related to program monitoring"), .review, 17613⟩,
  -- The monitoring system shall include:
  ⟨.inclusion, "The monitoring system", .yes, .no, "The monitoring system shall include:", [], (.fact "The monitoring system shall include:"), .review, 17614⟩,
  -- (a) The estimated number of inmates affiliated with each religious group or denomination.
  ⟨.statement, "", .yes, .no, "(a) The estimated number of inmates affiliated with each religious group or denomination.", [], (.fact "(a) The estimated number of inmates affiliated with each religious group or denomination."), .nonoperative, 17615⟩,
  -- (b) Results of meetings with other institution staff and their suggestions on existing or proposed religious programs and services.
  ⟨.statement, "", .yes, .no, "(b) Results of meetings with other institution staff and their suggestions on existing or proposed religious programs and services.", [], (.fact "(b) Results of meetings with other institution staff and their suggestions on existing or proposed religious programs and services."), .nonoperative, 17616⟩,
  -- (c) Individual program evaluations.
  ⟨.statement, "", .yes, .no, "(c) Individual program evaluations.", [], (.fact "(c) Individual program evaluations."), .nonoperative, 17617⟩,
  -- (3) Quarterly and Annual Reports. The information gathered through the monitoring process shall be incorporated into the institution quarterly and annual reports.
  ⟨.duty, "Quarterly and Annual Reports. The information gathered through the monitoring process", .yes, .no, "be incorporated into the institution quarterly and annual reports", [], (.fact "be incorporated into the institution quarterly and annual reports"), .review, 17618⟩
]
def art1065 : Article := ⟨1065,"103 CMR 471.12",art1065p0⟩

-- 103 CMR 471.13 https://www.mass.gov/regulations/103-CMR-47100-religious-programs-and-services
def art1066p0 : Array Rule := #[
  -- (1) General. Inmates of pre-release centers should use program related activity time to participate in community religious activities.
  ⟨.procedure, "General. Inmates of pre-release centers", .yes, .no, "use program related activity time to participate in community religious activities", [], (.fact "use program related activity time to participate in community religious activities"), .review, 17619⟩,
  -- (2) Cadre. Superintendents of pre-release centers who have cadre positions shall make special arrangements to meet these inmates’ religious needs in accordance with established Department policy and statutory requirements.
  ⟨.duty, "Cadre. Superintendents of pre-release centers", (.fact "who have cadre positions"), .no, "make special arrangements to meet these inmates’ religious needs in accordance with established Department policy and statutory requirements", [], (.fact "make special arrangements to meet these inmates’ religious needs in accordance with established Department policy and statutory requirements"), .review, 17620⟩
]
def art1066 : Article := ⟨1066,"103 CMR 471.13",art1066p0⟩

-- 103 CMR 471.14 https://www.mass.gov/regulations/103-CMR-47100-religious-programs-and-services
def art1067p0 : Array Rule := #[
  -- 103 CMR 471.00 shall be reviewed at least annually by the Commissioner or a designee.
  ⟨.duty, "103 CMR 471.00", .yes, .no, "be reviewed at least annually by the Commissioner or a designee", [], (.fact "be reviewed at least annually by the Commissioner or a designee"), .review, 17621⟩,
  -- The party or parties conducting the review shall develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner's written approval and shall become effective pursuant to applicable law.
  ⟨.duty, "The party or parties conducting the review", .yes, .no, "develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner's written approval and shall become effective pursuant to applicable law", [], (.fact "develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner's written approval and shall become effective pursuant to applicable law"), .review, 17622⟩
]
def art1067 : Article := ⟨1067,"103 CMR 471.14",art1067p0⟩

-- 103 CMR 471.15 https://www.mass.gov/regulations/103-CMR-47100-religious-programs-and-services
def art1068p0 : Array Rule := #[
  -- If any article, section, subsection, sentence, clause or phrase of 103 CMR 471.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decision will not affect the validity of any other article, section, subsection, sentence, clause, or phrase of 103 CMR 471.00.
  ⟨.ban, "section, subsection, sentence, clause or phrase of 103 CMR 471.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decision", (.fact "If any article"), .no, "affect the validity of any other article, section, subsection, sentence, clause, or phrase of 103 CMR 471.00", [], (.fact "affect the validity of any other article, section, subsection, sentence, clause, or phrase of 103 CMR 471.00"), .review, 17623⟩
]
def art1068 : Article := ⟨1068,"103 CMR 471.15",art1068p0⟩

-- 103 CMR 471.16 https://www.mass.gov/regulations/103-CMR-47100-religious-programs-and-services
def art1069p0 : Array Rule := #[
  -- Whenever, in the opinion of the Commissioner or designee, or the superintendent of a state correctional institution, an emergency exists which requires suspension of all or part of 103 CMR 471.00, the Commissioner or designee or the superintendent may authorize such suspension, provided that any suspension lasting more than 48 hours shall be approved by the Commissioner
  ⟨.permission, "in the opinion of the Commissioner or designee, or the superintendent of a state correctional institution, an emergency exists", (.both (.fact "Whenever") (.both (.fact "provided that any suspension lasting more than 48 hours shall be approved by the Commissioner") (.fact "which requires suspension of all or part of 103 CMR 471.00, the Commissioner or designee or the superintendent"))), .no, "authorize such suspension", [⟨"more than 48 hours",.gt,48,1,"hour"⟩], (.fact "authorize such suspension"), .review, 17624⟩,
  -- REGULATORY AUTHORITY 103 CMR 471.00: 42 U.S.C. §§ 2000cc, et seq.;
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 471.00: 42 U.S.C. §§ 2000cc, et seq.;", [], (.fact "REGULATORY AUTHORITY 103 CMR 471.00: 42 U.S.C. §§ 2000cc, et seq.;"), .nonoperative, 17625⟩,
  -- M.G.L. c. 124, §§ 1(c) and (q) and c. 127, §§ 88 through 90.
  ⟨.statement, "", .yes, .no, "M.G.L. c. 124, §§ 1(c) and (q) and c. 127, §§ 88 through 90.", [], (.fact "M.G.L. c. 124, §§ 1(c) and (q) and c. 127, §§ 88 through 90."), .nonoperative, 17626⟩
]
def art1069 : Article := ⟨1069,"103 CMR 471.16",art1069p0⟩

-- 103 CMR 477.01 https://www.mass.gov/regulations/103-CMR-47700-avocation-programs
def art1070p0 : Array Rule := #[
  -- 477.02: Authorization 477.03: Cancellation 477.04: Applicability 477.05: Access to Policy 477.06: Definitions 477.07: General Policy 477.08: Institution Regulations 477.09: Sale/Transfer of an Avocation 477.10: General Provisions 477.11: Responsible Staff 477.12: Review Date 477.13: Severability Clause
  ⟨.statement, "", .yes, .no, "477.02: Authorization 477.03: Cancellation 477.04: Applicability 477.05: Access to Policy 477.06: Definitions 477.07: General Policy 477.08: Institution Regulations 477.09: Sale/Transfer of an Avocation 477.10: General Provisions 477.11: Responsible Staff 477.12: Review Date 477.13: Severability Clause", [], (.fact "477.02: Authorization 477.03: Cancellation 477.04: Applicability 477.05: Access to Policy 477.06: Definitions 477.07: General Policy 477.08: Institution Regulations 477.09: Sale/Transfer of an Avocation 477.10: General Provisions 477.11: Responsible Staff 477.12: Review Date 477.13: Severability Clause"), .nonoperative, 17627⟩
]
def art1070 : Article := ⟨1070,"103 CMR 477.01",art1070p0⟩

-- 103 CMR 477.02 https://www.mass.gov/regulations/103-CMR-47700-avocation-programs
def art1071p0 : Array Rule := #[
  -- This policy is issued pursuant to M.G.L. c. 124, § 1(c) and (q).
  ⟨.statement, "", .yes, .no, "This policy is issued pursuant to M.G.L. c. 124, § 1(c) and (q).", [], (.fact "This policy is issued pursuant to M.G.L. c. 124, § 1(c) and (q)."), .nonoperative, 17628⟩
]
def art1071 : Article := ⟨1071,"103 CMR 477.02",art1071p0⟩

-- 103 CMR 477.03 https://www.mass.gov/regulations/103-CMR-47700-avocation-programs
def art1072p0 : Array Rule := #[
  -- 103 CMR 477.00 cancels all previous department policy statements, bulletins, directives, orders, notices, rules or regulations regarding inmate avocations to the extent they are inconsistent with 103 CMR 477.00.
  ⟨.repeal, "103 CMR 477.00", .yes, .no, "all previous department policy statements, bulletins, directives, orders, notices, rules or regulations regarding inmate avocations to the extent they are inconsistent with 103 CMR 477.00", [], (.fact "all previous department policy statements, bulletins, directives, orders, notices, rules or regulations regarding inmate avocations to the extent they are inconsistent with 103 CMR 477.00"), .review, 17629⟩
]
def art1072 : Article := ⟨1072,"103 CMR 477.03",art1072p0⟩

-- 103 CMR 477.04 https://www.mass.gov/regulations/103-CMR-47700-avocation-programs
def art1073p0 : Array Rule := #[
  -- 103 CMR 477.00 applies to all department employees and inmates within the Department of Correction.
  ⟨.scope, "103 CMR 477.00", .yes, .no, "all department employees and inmates within the Department of Correction", [], (.fact "all department employees and inmates within the Department of Correction"), .review, 17630⟩
]
def art1073 : Article := ⟨1073,"103 CMR 477.04",art1073p0⟩

-- 103 CMR 477.05 https://www.mass.gov/regulations/103-CMR-47700-avocation-programs
def art1074p0 : Array Rule := #[
  -- 103 CMR 477.05 shall be maintained within the central policy file of the department and will be accessible to all department employees and inmates.
  ⟨.duty, "103 CMR 477.05", .yes, .no, "be maintained within the central policy file of the department and will be accessible to all department employees and inmates", [], (.fact "be maintained within the central policy file of the department and will be accessible to all department employees and inmates"), .review, 17631⟩,
  -- A copy of 103 CMR 477.00 shall also be maintained in each superintendent's file and inmate library.
  ⟨.duty, "A copy of 103 CMR 477.00", .yes, .no, "also be maintained in each superintendent's file and inmate library", [], (.fact "also be maintained in each superintendent's file and inmate library"), .review, 17632⟩
]
def art1074 : Article := ⟨1074,"103 CMR 477.05",art1074p0⟩

-- 103 CMR 477.06 https://www.mass.gov/regulations/103-CMR-47700-avocation-programs
def art1075p0 : Array Rule := #[
  -- Avocation - Any activity authorized by the Commissioner or his designee, which allows an inmate to use his leisure time and skills for pleasure and/or hobby.
  ⟨.statement, "", .yes, .no, "Avocation - Any activity authorized by the Commissioner or his designee, which allows an inmate to use his leisure time and skills for pleasure and/or hobby.", [], (.fact "Avocation - Any activity authorized by the Commissioner or his designee, which allows an inmate to use his leisure time and skills for pleasure and/or hobby."), .nonoperative, 17633⟩,
  -- This activity shall normally take place only after an inmate has completed his regular work assignment.
  ⟨.duty, "This activity", .yes, .no, "normally take place only after an inmate has completed his regular work assignment", [], (.fact "normally take place only after an inmate has completed his regular work assignment"), .review, 17634⟩,
  -- Avocation Area - Any area designated for avocation purposes.
  ⟨.statement, "", .yes, .no, "Avocation Area - Any area designated for avocation purposes.", [], (.fact "Avocation Area - Any area designated for avocation purposes."), .nonoperative, 17635⟩,
  -- Each avocation and avocation area must be authorized by the Commissioner or his designee.
  ⟨.duty, "Each avocation and avocation area", .yes, .no, "be authorized by the Commissioner or his designee", [], (.fact "be authorized by the Commissioner or his designee"), .review, 17636⟩,
  -- AvocationMaterials - Any equipment, goods, or tools furnished by an inmate for use inthe operation of that inmate's avocation.
  ⟨.statement, "", .yes, .no, "AvocationMaterials - Any equipment, goods, or tools furnished by an inmate for use inthe operation of that inmate's avocation.", [], (.fact "AvocationMaterials - Any equipment, goods, or tools furnished by an inmate for use inthe operation of that inmate's avocation."), .nonoperative, 17637⟩,
  -- Avocation Officer - The security staff person selected by the superintendent or his designee to supervise, monitor, and report on the avocation program(s).
  ⟨.statement, "", .yes, .no, "Avocation Officer - The security staff person selected by the superintendent or his designee to supervise, monitor, and report on the avocation program(s).", [], (.fact "Avocation Officer - The security staff person selected by the superintendent or his designee to supervise, monitor, and report on the avocation program(s)."), .nonoperative, 17638⟩,
  -- Commissioner - The Commissioner of the Department of Correction.
  ⟨.statement, "", .yes, .no, "Commissioner - The Commissioner of the Department of Correction.", [], (.fact "Commissioner - The Commissioner of the Department of Correction."), .nonoperative, 17639⟩,
  -- Department - The Department of Correction.
  ⟨.statement, "", .yes, .no, "Department - The Department of Correction.", [], (.fact "Department - The Department of Correction."), .nonoperative, 17640⟩,
  -- Superintendent - The chief administrative officer of a correctional institution.
  ⟨.statement, "", .yes, .no, "Superintendent - The chief administrative officer of a correctional institution.", [], (.fact "Superintendent - The chief administrative officer of a correctional institution."), .nonoperative, 17641⟩
]
def art1075 : Article := ⟨1075,"103 CMR 477.06",art1075p0⟩

-- 103 CMR 477.07 https://www.mass.gov/regulations/103-CMR-47700-avocation-programs
def art1076p0 : Array Rule := #[
  -- (1) The Commissioner or his designee may in his discretion provide designated inmates of a correctional institution with the opportunity to work at an approved hobby or craft consistent with security and safety considerations within the institution.
  ⟨.permission, "The Commissioner or his designee", .yes, .no, "in his discretion provide designated inmates of a correctional institution with the opportunity to work at an approved hobby or craft consistent with security and safety considerations within the institution", [], (.fact "in his discretion provide designated inmates of a correctional institution with the opportunity to work at an approved hobby or craft consistent with security and safety considerations within the institution"), .review, 17642⟩,
  -- (2) Ifsuch an opportunity has been provided to designated inmates of an institution pursuant to 103 CMR 477.07(1), the superintendent of that institution shalldevelop writtenguidelines settingforth the management procedure for avocations within the institution.
  ⟨.statement, "", .yes, .no, "(2) Ifsuch an opportunity has been provided to designated inmates of an institution pursuant to 103 CMR 477.07(1), the superintendent of that institution shalldevelop writtenguidelines settingforth the management procedure for avocations within the institution.", [], (.fact "(2) Ifsuch an opportunity has been provided to designated inmates of an institution pursuant to 103 CMR 477.07(1), the superintendent of that institution shalldevelop writtenguidelines settingforth the management procedure for avocations within the institution."), .nonoperative, 17643⟩,
  -- Such guidelines shall conform to the requirements set forth in 103 CMR 477.00 and shall be subject to the written approval of the Commissioner or his designee.
  ⟨.duty, "Such guidelines", (.fact "subject to the written approval of the Commissioner or his designee"), .no, "conform to the requirements set forth in 103 CMR 477.00 and shall be", [], (.both (.fact "conform to the requirements set forth in 103 CMR 477.00") (.fact "be")), .review, 17644⟩,
  -- Such written approval shall constitute authorization of the superintendent as the Commissioner's designee.
  ⟨.construction, "Such written approval", .yes, .no, "constitute authorization of the superintendent as the Commissioner's designee", [], (.fact "constitute authorization of the superintendent as the Commissioner's designee"), .review, 17645⟩,
  -- (3) Such management guidelines shall be developed and utilized for the purpose of interpreting and definingthe operational details of 103 CMR 477.00 and shall not be used to effect a materialchange in the basic policy of the Department of Correction regarding inmate avocations.
  ⟨.duty, "Such management guidelines", .yes, .no, "be developed and utilized for the purpose of interpreting and definingthe operational details of 103 CMR 477.00 and shall not be used to effect a materialchange in the basic policy of the Department of Correction regarding inmate avocations", [], (.fact "be developed and utilized for the purpose of interpreting and definingthe operational details of 103 CMR 477.00 and shall not be used to effect a materialchange in the basic policy of the Department of Correction regarding inmate avocations"), .review, 17646⟩
]
def art1076 : Article := ⟨1076,"103 CMR 477.07",art1076p0⟩

-- 103 CMR 477.08 https://www.mass.gov/regulations/103-CMR-47700-avocation-programs
def art1077p0 : Array Rule := #[
  -- Institution/facility management guidelines shall include but not be limited to:
  ⟨.inclusion, "Institution/facility management guidelines", .yes, .no, "but not be limited to", [], (.fact "but not be limited to"), .review, 17647⟩,
  -- (1) A method of determining inmate eligibility for an avocationprogram.
  ⟨.statement, "", .yes, .no, "(1) A method of determining inmate eligibility for an avocationprogram.", [], (.fact "(1) A method of determining inmate eligibility for an avocationprogram."), .nonoperative, 17648⟩,
  -- Newinmates should not be eligible until they have completed institution orientation.
  ⟨.procedure, "Newinmates", .yes, .no, "be eligible until they have completed institution orientation", [], (.fact "be eligible until they have completed institution orientation"), .review, 17649⟩,
  -- (2) A description of the types of avocations allowed by the Commissioner or his designee and areas/times where such activities will take place.
  ⟨.procedure, "A description of the types of avocations allowed by the Commissioner or his designee and areas/times", (.fact "where such activities"), .no, "take place", [], (.fact "take place"), .review, 17650⟩,
  -- (3) A process whereby an inmate may make application to operate an avocation.
  ⟨.permission, "A process whereby an inmate", .yes, .no, "make application to operate an avocation", [], (.fact "make application to operate an avocation"), .draft, 17651⟩,
  -- All avocation requests must be approved by the Superintendent or his designee in consultation with the avocation officer.
  ⟨.duty, "All avocation requests", .yes, .no, "be approved by the Superintendent or his designee in consultation with the avocation officer", [], (.fact "be approved by the Superintendent or his designee in consultation with the avocation officer"), .review, 17652⟩,
  -- (4) No inmate shall be allowed to work in another inmate's approved avocation.
  ⟨.ban, "inmate", .yes, .no, "be allowed to work in another inmate's approved avocation", [], (.fact "be allowed to work in another inmate's approved avocation"), .review, 17653⟩,
  -- (5) A method of control of all avocation tools and materials, consistent with the Department Tool Control Policy, 103 DOC 511.
  ⟨.statement, "", .yes, .no, "(5) A method of control of all avocation tools and materials, consistent with the Department Tool Control Policy, 103 DOC 511.", [], (.fact "(5) A method of control of all avocation tools and materials, consistent with the Department Tool Control Policy, 103 DOC 511."), .nonoperative, 17654⟩,
  -- (6) A method of purchase and delivery of all avocation supplies.
  ⟨.statement, "", .yes, .no, "(6) A method of purchase and delivery of all avocation supplies.", [], (.fact "(6) A method of purchase and delivery of all avocation supplies."), .nonoperative, 17655⟩,
  -- All deliveries must be supervised by a member of the security staff.
  ⟨.duty, "All deliveries", .yes, .no, "be supervised by a member of the security staff", [], (.fact "be supervised by a member of the security staff"), .review, 17656⟩,
  -- (7) All payment of materials purchased for inmate avocations must be made by check.
  ⟨.duty, "All payment of materials purchased for inmate avocations", .yes, .no, "be made by check", [], (.fact "be made by check"), .review, 17657⟩,
  -- (8) Amethod to ensure that all combustible/toxic/caustic materials are secured inlocked areas when not in use, and that all use of such materials conforms to applicable municipal, county, state and federal minimum safety standards.
  ⟨.statement, "", .yes, .no, "(8) Amethod to ensure that all combustible/toxic/caustic materials are secured inlocked areas when not in use, and that all use of such materials conforms to applicable municipal, county, state and federal minimum safety standards.", [], (.fact "(8) Amethod to ensure that all combustible/toxic/caustic materials are secured inlocked areas when not in use, and that all use of such materials conforms to applicable municipal, county, state and federal minimum safety standards."), .nonoperative, 17658⟩,
  -- (9) Any area where approved avocation products may be displayed shall be determined by the superintendent and/or his designee.
  ⟨.permission, "Any area", (.fact "where approved avocation products"), .no, "be displayed shall be determined by the superintendent and/or his designee", [], (.fact "be displayed shall be determined by the superintendent and/or his designee"), .review, 17659⟩,
  -- (10) A description of the process whereby all sales of avocation articles/materials within or without the institution must beapproved bytheCommissioneror his designee.
  ⟨.duty, "A description of the process whereby all sales of avocation articles/materials within or without the institution", .yes, .no, "beapproved bytheCommissioneror his designee", [], (.fact "beapproved bytheCommissioneror his designee"), .review, 17660⟩,
  -- Where such sales are approved, inmates may request a fair market price for their products, subject to any limitations imposed by the institution on the price chargeable for any one product and/or the maximum income an inmate may earn in one year.
  ⟨.permission, "inmates", (.both (.fact "Where such sales are approved") (.fact "subject to any limitations imposed by the institution on the price chargeable for any one product and/or the maximum income an inmate may earn in one year")), .no, "request a fair market price for their products", [], (.fact "request a fair market price for their products"), .review, 17661⟩,
  -- However, all sale prices shall be increased by 5% to allow for the Massachusetts sales tax.
  ⟨.duty, "However, all sale prices", .yes, .no, "be increased by 5% to allow for the Massachusetts sales tax", [], (.fact "be increased by 5% to allow for the Massachusetts sales tax"), .review, 17662⟩,
  -- Inmates shall receive receipts for items sold.
  ⟨.duty, "Inmates", .yes, .no, "receive receipts for items sold", [], (.fact "receive receipts for items sold"), .draft, 17663⟩
]
def art1077 : Article := ⟨1077,"103 CMR 477.08",art1077p0⟩

-- 103 CMR 477.09 https://www.mass.gov/regulations/103-CMR-47700-avocation-programs
def art1078p0 : Array Rule := #[
  -- (1) Sale or transfer of an avocation between inmates of an institution shall not be allowed.
  ⟨.ban, "Sale or transfer of an avocation between inmates of an institution", .yes, .no, "be allowed", [], (.fact "be allowed"), .review, 17664⟩,
  -- (2) All inmate avocations shall be owned and controlled by the Department of Correction.
  ⟨.duty, "All inmate avocations", .yes, .no, "be owned and controlled by the Department of Correction", [], (.fact "be owned and controlled by the Department of Correction"), .review, 17665⟩,
  -- All avocation materials provided by the inmate at his expense shall remain the property of the inmate.
  ⟨.duty, "All avocation materials provided by the inmate at his expense", .yes, .no, "remain the property of the inmate", [], (.fact "remain the property of the inmate"), .draft, 17666⟩,
  -- If the inmate no longer wishes or is no longer permitted to operate his avocation, the Commissioner or his designee shall determine if the Department of Correction wishes to purchase all or part of such materials.
  ⟨.duty, "the Commissioner or his designee", (.both (.fact "If the inmate no longer wishes or is no longer permitted to operate his avocation") (.fact "if the Department of Correction wishes to purchase all or part of such materials")), .no, "determine", [], (.fact "determine"), .review, 17667⟩,
  -- If the department does not wish to purchase such materials, or the inmate does not wish to sell them, the inmate shall have them picked up or sent out of the institution in which the avocation is being operated.
  ⟨.duty, "or the inmate does not wish to sell them, the inmate", (.fact "If the department does not wish to purchase such materials"), .no, "have them picked up or sent out of the institution in which the avocation is being operated", [], (.fact "have them picked up or sent out of the institution in which the avocation is being operated"), .review, 17668⟩,
  -- Department property regulations relating to the disposal of contraband shall apply to any materials not picked up or sent out of the institution within a reasonable period of time.
  ⟨.construction, "Department property regulations relating to the disposal of contraband", .yes, .no, "apply to any materials not picked up or sent out of the institution within a reasonable period of time", [], (.fact "apply to any materials not picked up or sent out of the institution within a reasonable period of time"), .review, 17669⟩,
  -- Sale of any avocation materials shall be based upon the value of such materials at fair market value.
  ⟨.duty, "Sale of any avocation materials", (.fact "upon the value of such materials at fair market value"), .no, "be based", [], (.fact "be based"), .review, 17670⟩,
  -- (3) The avocation officer or staff person designed by the superintendent shall maintain a record of each purchase of avocation materials.
  ⟨.duty, "The avocation officer or staff person designed by the superintendent", .yes, .no, "maintain a record of each purchase of avocation materials", [], (.fact "maintain a record of each purchase of avocation materials"), .draft, 17671⟩,
  -- A record of each such purchase shall also be kept by the Commissioner or his designee.
  ⟨.duty, "A record of each such purchase", .yes, .no, "also be kept by the Commissioner or his designee", [], (.fact "also be kept by the Commissioner or his designee"), .review, 17672⟩
]
def art1078 : Article := ⟨1078,"103 CMR 477.09",art1078p0⟩

-- 103 CMR 477.10 https://www.mass.gov/regulations/103-CMR-47700-avocation-programs
def art1079p0 : Array Rule := #[
  -- (1) Each institution should normally provide basic utilities such as heat, electricity, and running water, within reason.
  ⟨.procedure, "Each institution", .yes, .no, "normally provide basic utilities such as heat, electricity, and running water, within reason", [], (.fact "normally provide basic utilities such as heat, electricity, and running water, within reason"), .review, 17673⟩,
  -- Inmates involved in avocation must supply their own tool and materials.
  ⟨.duty, "Inmates involved in avocation", .yes, .no, "supply their own tool and materials", [], (.fact "supply their own tool and materials"), .review, 17674⟩,
  -- Unless otherwise authorized by the Commissioner or his designee, all avocation tools shall be maintained pursuant to the Department Tool Control Policy, 103 DOC 511.
  ⟨.duty, "all avocation tools", .yes, (.fact "Unless otherwise authorized by the Commissioner or his designee"), "be maintained pursuant to the Department Tool Control Policy, 103 DOC 511", [], (.fact "be maintained pursuant to the Department Tool Control Policy, 103 DOC 511"), .review, 17675⟩,
  -- (2) The Commissioner, his designee or the superintendent of the institution shall have the right, at any time, with or without notice, to terminate any, or all, of the avocations at any, or all, institution(s), for any reason whatsoever.
  ⟨.duty, "The Commissioner, his designee or the superintendent of the institution", .yes, .no, "have the right, at any time, with or without notice, to terminate any, or all, of the avocations at any, or all, institution(s), for any reason whatsoever", [], (.fact "have the right, at any time, with or without notice, to terminate any, or all, of the avocations at any, or all, institution(s), for any reason whatsoever"), .review, 17676⟩,
  -- (3) The Commissioner, his designee or the superintendent of the institution, shallreserve the right to revoke an inmate's privilege to operate an avocation for any reason whatsoever, including but not limited to failure to comply with department regulations, rules and/or institution rules or guidelines.
  ⟨.statement, "", .yes, .no, "(3) The Commissioner, his designee or the superintendent of the institution, shallreserve the right to revoke an inmate's privilege to operate an avocation for any reason whatsoever, including but not limited to failure to comply with department regulations, rules and/or institution rules or guidelines.", [], (.fact "(3) The Commissioner, his designee or the superintendent of the institution, shallreserve the right to revoke an inmate's privilege to operate an avocation for any reason whatsoever, including but not limited to failure to comply with department regulations, rules and/or institution rules or guidelines."), .nonoperative, 17677⟩,
  -- Violation of department of institution rules shall also be grounds for disciplinary action.
  ⟨.duty, "Violation of department of institution rules", .yes, .no, "also be grounds for disciplinary action", [], (.fact "also be grounds for disciplinary action"), .draft, 17678⟩
]
def art1079 : Article := ⟨1079,"103 CMR 477.10",art1079p0⟩

-- 103 CMR 477.11 https://www.mass.gov/regulations/103-CMR-47700-avocation-programs
def art1080p0 : Array Rule := #[
  -- Each superintendent shall be responsible for supervising the operational details of any avocation program within his institution and for developing necessary and appropriate management guidelines for the operation of that program.
  ⟨.duty, "Each superintendent", .yes, .no, "be responsible for supervising the operational details of any avocation program within his institution and for developing necessary and appropriate management guidelines for the operation of that program", [], (.fact "be responsible for supervising the operational details of any avocation program within his institution and for developing necessary and appropriate management guidelines for the operation of that program"), .review, 17679⟩
]
def art1080 : Article := ⟨1080,"103 CMR 477.11",art1080p0⟩

-- 103 CMR 477.12 https://www.mass.gov/regulations/103-CMR-47700-avocation-programs
def art1081p0 : Array Rule := #[
  -- 103 CMR 477.00 shall be reviewed annually from the effective date by the Commissioner or his designee.
  ⟨.duty, "103 CMR 477.00", .yes, .no, "be reviewed annually from the effective date by the Commissioner or his designee", [], (.fact "be reviewed annually from the effective date by the Commissioner or his designee"), .review, 17680⟩,
  -- The party or parties conducting the review shall develop a memorandum to the Commissioner with a copy to the central policy file indicating that the review has been completed.
  ⟨.duty, "The party or parties conducting the review", .yes, .no, "develop a memorandum to the Commissioner with a copy to the central policy file indicating that the review has been completed", [], (.fact "develop a memorandum to the Commissioner with a copy to the central policy file indicating that the review has been completed"), .draft, 17681⟩,
  -- Recommendations for revisions, additions or deletions shall be included.
  ⟨.duty, "Recommendations for revisions, additions or deletions", .yes, .no, "be included", [], (.fact "be included"), .review, 17682⟩
]
def art1081 : Article := ⟨1081,"103 CMR 477.12",art1081p0⟩

-- 103 CMR 477.13 https://www.mass.gov/regulations/103-CMR-47700-avocation-programs
def art1082p0 : Array Rule := #[
  -- Ifanyarticle, section, subsection, sentence, clause or phrase of 103 CMR 477.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decision shall not affect the validity of any other article, section, subsection, clause or phrase of 103 CMR 477.00.
  ⟨.ban, "Ifanyarticle, section, subsection, sentence, clause or phrase of 103 CMR 477.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decision", .yes, .no, "affect the validity of any other article, section, subsection, clause or phrase of 103 CMR 477.00", [], (.fact "affect the validity of any other article, section, subsection, clause or phrase of 103 CMR 477.00"), .review, 17683⟩,
  -- REGULATORY AUTHORITY 103 CMR 477.00: M.G.L. c. 124, § 1(c) and (q).
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 477.00: M.G.L. c. 124, § 1(c) and (q).", [], (.fact "REGULATORY AUTHORITY 103 CMR 477.00: M.G.L. c. 124, § 1(c) and (q)."), .nonoperative, 17684⟩
]
def art1082 : Article := ⟨1082,"103 CMR 477.13",art1082p0⟩

-- 103 CMR 477.14 https://www.mass.gov/regulations/103-CMR-47700-avocation-programs
def art1083p0 : Array Rule := #[
  -- 471.01: Purpose Thepurposeof103 CMR 477.00 is to establish Department of Correction policy regarding inmate avocations.
  ⟨.statement, "", .yes, .no, "471.01: Purpose Thepurposeof103 CMR 477.00 is to establish Department of Correction policy regarding inmate avocations.", [], (.fact "471.01: Purpose Thepurposeof103 CMR 477.00 is to establish Department of Correction policy regarding inmate avocations."), .nonoperative, 17685⟩,
  -- 103 CMR 477.00 is not intended to confer any procedural or substantive rights or any private cause of action not otherwise granted by state or federal law.
  ⟨.statement, "", .yes, .no, "103 CMR 477.00 is not intended to confer any procedural or substantive rights or any private cause of action not otherwise granted by state or federal law.", [], (.fact "103 CMR 477.00 is not intended to confer any procedural or substantive rights or any private cause of action not otherwise granted by state or federal law."), .nonoperative, 17686⟩
]
def art1083 : Article := ⟨1083,"103 CMR 477.14",art1083p0⟩

-- 103 CMR 478.01 https://www.mass.gov/regulations/103-CMR-47800-library-services
def art1084p0 : Array Rule := #[
  -- The purpose of 103 CMR 478.00 is to establish Department policy regarding library services.
  ⟨.purpose, "The", .yes, .no, "103 CMR 478.00 is to establish Department policy regarding library services", [], (.fact "103 CMR 478.00 is to establish Department policy regarding library services"), .review, 17687⟩,
  -- The objective of 103 CMR 478.00 is to provide a guide for the planning, implementation and evaluation of library services in all state correctional institutions.
  ⟨.purpose, "The", .yes, .no, "103 CMR 478.00 is to provide a guide for the planning, implementation and evaluation of library services in all state correctional institutions", [], (.fact "103 CMR 478.00 is to provide a guide for the planning, implementation and evaluation of library services in all state correctional institutions"), .review, 17688⟩
]
def art1084 : Article := ⟨1084,"103 CMR 478.01",art1084p0⟩

-- 103 CMR 478.02 https://www.mass.gov/regulations/103-CMR-47800-library-services
def art1085p0 : Array Rule := #[
  -- 103 CMR 478.00 cancels all previous Department policy statements, bulletins, directives, orders, notices, rules or regulations regarding Library Services.
  ⟨.repeal, "103 CMR 478.00", .yes, .no, "all previous Department policy statements, bulletins, directives, orders, notices, rules or regulations regarding Library Services", [], (.fact "all previous Department policy statements, bulletins, directives, orders, notices, rules or regulations regarding Library Services"), .review, 17689⟩
]
def art1085 : Article := ⟨1085,"103 CMR 478.02",art1085p0⟩

-- 103 CMR 478.03 https://www.mass.gov/regulations/103-CMR-47800-library-services
def art1086p0 : Array Rule := #[
  -- 103 CMR 478.00 is applicable to all employees and inmates at all correctional institutions within the Department of Correction.
  ⟨.scope, "103 CMR 478.00", .yes, .no, "to all employees and inmates at all correctional institutions within the Department of Correction", [], (.fact "to all employees and inmates at all correctional institutions within the Department of Correction"), .review, 17690⟩
]
def art1086 : Article := ⟨1086,"103 CMR 478.03",art1086p0⟩

-- 103 CMR 478.04 https://www.mass.gov/regulations/103-CMR-47800-library-services
def art1087p0 : Array Rule := #[
  -- 103 CMR 478.00 shall be maintained within the Central Policy File of the Department and will be accessible to all Department employees.
  ⟨.duty, "103 CMR 478.00", .yes, .no, "be maintained within the Central Policy File of the Department and will be accessible to all Department employees", [], (.fact "be maintained within the Central Policy File of the Department and will be accessible to all Department employees"), .review, 17691⟩,
  -- A copy of 103 CMR 478.00 shall also be maintained in each Superintendent's Central Policy File and in each inmate library.
  ⟨.duty, "A copy of 103 CMR 478.00", .yes, .no, "also be maintained in each Superintendent's Central Policy File and in each inmate library", [], (.fact "also be maintained in each Superintendent's Central Policy File and in each inmate library"), .review, 17692⟩
]
def art1087 : Article := ⟨1087,"103 CMR 478.04",art1087p0⟩

-- 103 CMR 478.05 https://www.mass.gov/regulations/103-CMR-47800-library-services
def art1088p0 : Array Rule := #[
  -- Access. Use of general and law library services on a scheduled basis.
  ⟨.statement, "", .yes, .no, "Access. Use of general and law library services on a scheduled basis.", [], (.fact "Access. Use of general and law library services on a scheduled basis."), .nonoperative, 17693⟩,
  -- Assistant Deputy Commissioner of Reentry.
  ⟨.statement, "", .yes, .no, "Assistant Deputy Commissioner of Reentry.", [], (.fact "Assistant Deputy Commissioner of Reentry."), .nonoperative, 17694⟩,
  -- The senior staff person whose duties include, but are not limited to, the management of classification, programs, education, reentry and reintegration.
  ⟨.inclusion, "The senior staff person", (.fact "whose duties"), .no, "but are not limited to, the management of classification, programs, education, reentry and reintegration", [], (.fact "but are not limited to, the management of classification, programs, education, reentry and reintegration"), .review, 17695⟩,
  -- Audio-visual Equipment. Any equipment needed to facilitate the use of non-print library material, such as films, filmstrips, slides, recordings, videos, CDs, CD players, etc.
  ⟨.definition, "Audio-visual Equipment", .yes, .no, "Any equipment needed to facilitate the use of non-print library material, such as films, filmstrips, slides, recordings, videos, CDs, CD players, etc", [], (.fact "Any equipment needed to facilitate the use of non-print library material, such as films, filmstrips, slides, recordings, videos, CDs, CD players, etc"), .review, 17696⟩,
  -- Board of Library Commissioners. The state agency responsible for the establishment and development of library media centers in state institutions.
  ⟨.definition, "Board of Library Commissioners", .yes, .no, "The state agency responsible for the establishment and development of library media centers in state institutions", [], (.fact "The state agency responsible for the establishment and development of library media centers in state institutions"), .review, 17697⟩,
  -- Circulation. The activity of a library in lending books and other materials to borrowers and keeping records of the loans.
  ⟨.definition, "Circulation", .yes, .no, "The activity of a library in lending books and other materials to borrowers and keeping records of the loans", [], (.fact "The activity of a library in lending books and other materials to borrowers and keeping records of the loans"), .review, 17698⟩,
  -- Collection. The total accumulation of all library materials provided by the library for its users, also called resources or holdings.
  ⟨.definition, "Collection", .yes, .no, "The total accumulation of all library materials provided by the library for its users, also called resources or holdings", [], (.fact "The total accumulation of all library materials provided by the library for its users, also called resources or holdings"), .review, 17699⟩,
  -- It may consist of books, periodicals, pamphlets, records or tapes, filmstrips, slides, pictures, games, etc.
  ⟨.permission, "It", .yes, .no, "consist of books, periodicals, pamphlets, records or tapes, filmstrips, slides, pictures, games, etc", [], (.fact "consist of books, periodicals, pamphlets, records or tapes, filmstrips, slides, pictures, games, etc"), .review, 17700⟩,
  -- (MA REG. # 1338, Dated 5-5-17) Commissioner.
  ⟨.statement, "", .yes, .no, "(MA REG. # 1338, Dated 5-5-17) Commissioner.", [], (.fact "(MA REG. # 1338, Dated 5-5-17) Commissioner."), .nonoperative, 17701⟩,
  -- The Commissioner of Correction. Inmate Management System (IMS).
  ⟨.statement, "", .yes, .no, "The Commissioner of Correction. Inmate Management System (IMS).", [], (.fact "The Commissioner of Correction. Inmate Management System (IMS)."), .nonoperative, 17702⟩,
  -- The Department of Correction’s automated information system that provides processing, storage and retrieval of inmate related information needed by Department personnel and other authorized users within the criminal justice system.
  ⟨.statement, "", .yes, .no, "The Department of Correction’s automated information system that provides processing, storage and retrieval of inmate related information needed by Department personnel and other authorized users within the criminal justice system.", [], (.fact "The Department of Correction’s automated information system that provides processing, storage and retrieval of inmate related information needed by Department personnel and other authorized users within the criminal justice system."), .nonoperative, 17703⟩,
  -- Inter-library Loan. A cooperative arrangement amonglibraries bywhich one library may borrow material from another.
  ⟨.permission, "Inter-library Loan. A cooperative arrangement amonglibraries bywhich one library", .yes, .no, "borrow material from another", [], (.fact "borrow material from another"), .review, 17704⟩,
  -- Library Materials. The total bibliographic holdings or resources of the library consisting of books, periodicals, pamphlets, records, tapes, filmstrips, slides, pictures, games, etc.
  ⟨.definition, "Library Materials", .yes, .no, "The total bibliographic holdings or resources of the library consisting of books, periodicals, pamphlets, records, tapes, filmstrips, slides, pictures, games, etc", [], (.fact "The total bibliographic holdings or resources of the library consisting of books, periodicals, pamphlets, records, tapes, filmstrips, slides, pictures, games, etc"), .review, 17705⟩,
  -- Library Services. The total services rendered by the library to its users, including provision of information, reference, bibliographic aid, lending materials, reading guidance, etc.
  ⟨.definition, "Library Services", .yes, .no, "The total services rendered by the library to its users, including provision of information, reference, bibliographic aid, lending materials, reading guidance, etc", [], (.fact "The total services rendered by the library to its users, including provision of information, reference, bibliographic aid, lending materials, reading guidance, etc"), .review, 17706⟩,
  -- Media. Printed and audiovisual forms of communication and any necessary equipment required to make them usable.
  ⟨.statement, "", .yes, .no, "Media. Printed and audiovisual forms of communication and any necessary equipment required to make them usable.", [], (.fact "Media. Printed and audiovisual forms of communication and any necessary equipment required to make them usable."), .nonoperative, 17707⟩,
  -- Network. A cooperative organization formed to provide services to members.
  ⟨.definition, "Network", .yes, .no, "A cooperative organization formed to provide services to members", [], (.fact "A cooperative organization formed to provide services to members"), .review, 17708⟩,
  -- Original Legal Documents. Original documents to be filed with the Courts in support of criminal litigation challenging the inmate's sentence, directly or collaterally, or in support of civil litigation challenging the conditions of his or her confinement.
  ⟨.statement, "", .yes, .no, "Original Legal Documents. Original documents to be filed with the Courts in support of criminal litigation challenging the inmate's sentence, directly or collaterally, or in support of civil litigation challenging the conditions of his or her confinement.", [], (.fact "Original Legal Documents. Original documents to be filed with the Courts in support of criminal litigation challenging the inmate's sentence, directly or collaterally, or in support of civil litigation challenging the conditions of his or her confinement."), .nonoperative, 17709⟩,
  -- Superintendent. The Chief Administrative Officer of a state correctional institution.
  ⟨.definition, "Superintendent", .yes, .no, "The Chief Administrative Officer of a state correctional institution", [], (.fact "The Chief Administrative Officer of a state correctional institution"), .review, 17710⟩,
  -- Technical Services. All activities concerned with obtaining, organizing and processing library materials for use.
  ⟨.statement, "", .yes, .no, "Technical Services. All activities concerned with obtaining, organizing and processing library materials for use.", [], (.fact "Technical Services. All activities concerned with obtaining, organizing and processing library materials for use."), .nonoperative, 17711⟩
]
def art1088 : Article := ⟨1088,"103 CMR 478.05",art1088p0⟩

-- 103 CMR 478.06 https://www.mass.gov/regulations/103-CMR-47800-library-services
def art1089p0 : Array Rule := #[
  -- (1) Institution Librarian. A full time staff member holding a Master's Degree in Library Science and a Certification as a Professional Librarian.
  ⟨.statement, "", .yes, .no, "(1) Institution Librarian. A full time staff member holding a Master's Degree in Library Science and a Certification as a Professional Librarian.", [], (.fact "(1) Institution Librarian. A full time staff member holding a Master's Degree in Library Science and a Certification as a Professional Librarian."), .nonoperative, 17712⟩,
  -- Institution Librarians shall be selected in accordance with 103 DOC 201: Selection and Hiring.
  ⟨.duty, "Institution Librarians", .yes, .no, "be selected in accordance with 103 DOC 201: Selection and Hiring", [], (.fact "be selected in accordance with 103 DOC 201: Selection and Hiring"), .review, 17713⟩,
  -- Institution Librarians shall be made available to train, coordinate, and supervise services in libraries that do not have a full time Institution Librarian assigned.
  ⟨.duty, "Institution Librarians", .yes, .no, "be made available to train, coordinate, and supervise services in libraries that do not have a full time Institution Librarian assigned", [], (.fact "be made available to train, coordinate, and supervise services in libraries that do not have a full time Institution Librarian assigned"), .review, 17714⟩,
  -- (2) Library Aide. A staff member with either prior library experience or professional library experience assigned by the Superintendent to coordinate library services under the supervision of the Director of Treatment and the Institution Librarian.
  ⟨.statement, "", .yes, .no, "(2) Library Aide. A staff member with either prior library experience or professional library experience assigned by the Superintendent to coordinate library services under the supervision of the Director of Treatment and the Institution Librarian.", [], (.fact "(2) Library Aide. A staff member with either prior library experience or professional library experience assigned by the Superintendent to coordinate library services under the supervision of the Director of Treatment and the Institution Librarian."), .nonoperative, 17715⟩,
  -- (3) Institution Librarians shall meet regularly to form and maintain a network for the purpose of communication, resource sharing, continuing education and training, and the development of cooperative projects and/or grant proposals.
  ⟨.duty, "Institution Librarians", .yes, .no, "meet regularly to form and maintain a network for the purpose of communication, resource sharing, continuing education and training, and the development of cooperative projects and/or grant proposals", [], (.fact "meet regularly to form and maintain a network for the purpose of communication, resource sharing, continuing education and training, and the development of cooperative projects and/or grant proposals"), .review, 17716⟩,
  -- Librarians shall maintain communications and establish liaisons with their counterparts in similar institutions and in all types of libraries outside the institution.
  ⟨.duty, "Librarians", .yes, .no, "maintain communications and establish liaisons with their counterparts in similar institutions and in all types of libraries outside the institution", [], (.fact "maintain communications and establish liaisons with their counterparts in similar institutions and in all types of libraries outside the institution"), .review, 17717⟩,
  -- (4) Specifications for library personnel shall be completed pursuant to 103 DOC 205: Position Classification to the extent feasible, in consultation with the Consultant for Services to Institutions from the Massachusetts Board of Library Commissioners.
  ⟨.duty, "Specifications for library personnel", .yes, .no, "be completed pursuant to 103 DOC 205: Position Classification to the extent feasible, in consultation with the Consultant for Services to Institutions from the Massachusetts Board of Library Commissioners", [], (.fact "be completed pursuant to 103 DOC 205: Position Classification to the extent feasible, in consultation with the Consultant for Services to Institutions from the Massachusetts Board of Library Commissioners"), .review, 17718⟩,
  -- (5) Institutions may use inmates as library clerks, subject to the approval of the Superintendent and the Institution Librarian.
  ⟨.permission, "Institutions", (.fact "subject to the approval of the Superintendent and the Institution Librarian"), .no, "use inmates as library clerks", [], (.fact "use inmates as library clerks"), .review, 17719⟩,
  -- Each institution shall develop procedures for the selection of inmate library clerks.
  ⟨.duty, "Each institution", .yes, .no, "develop procedures for the selection of inmate library clerks", [], (.fact "develop procedures for the selection of inmate library clerks"), .draft, 17720⟩,
  -- This procedure shall include an application process through which each inmate is screened for eligibility as a library clerk.
  ⟨.inclusion, "This procedure", .yes, .no, "an application process through which each inmate is screened for eligibility as a library clerk", [], (.fact "an application process through which each inmate is screened for eligibility as a library clerk"), .draft, 17721⟩,
  -- All inmate applicants must demonstrate basic literacy skills.
  ⟨.duty, "All inmate applicants", .yes, .no, "demonstrate basic literacy skills", [], (.fact "demonstrate basic literacy skills"), .draft, 17722⟩,
  -- Inmates must complete the approved training course prior to selection as a law library clerk.
  ⟨.duty, "Inmates", .yes, .no, "complete the approved training course prior to selection as a law library clerk", [], (.fact "complete the approved training course prior to selection as a law library clerk"), .draft, 17723⟩,
  -- (6) The Institution Librarian shall be responsible for training inmates as general and law library clerks.
  ⟨.duty, "The Institution Librarian", .yes, .no, "be responsible for training inmates as general and law library clerks", [], (.fact "be responsible for training inmates as general and law library clerks"), .review, 17724⟩,
  -- Each institution shall develop procedures to ensure that general and law library clerks are trained to perform routine library duties as circulation and technical services assistants.
  ⟨.duty, "Each institution", .yes, .no, "develop procedures to ensure that general and law library clerks are trained to perform routine library duties as circulation and technical services assistants", [], (.fact "develop procedures to ensure that general and law library clerks are trained to perform routine library duties as circulation and technical services assistants"), .review, 17725⟩,
  -- No inmate will be hired as a law library clerk without passing a qualifying exam.
  ⟨.procedure, "No inmate", .yes, .no, "be hired as a law library clerk without passing a qualifying exam", [], (.fact "be hired as a law library clerk without passing a qualifying exam"), .review, 17726⟩,
  -- Each institution shall develop procedures for the delivery of the approved training course to train potential law library clerks.
  ⟨.duty, "Each institution", .yes, .no, "develop procedures for the delivery of the approved training course to train potential law library clerks", [], (.fact "develop procedures for the delivery of the approved training course to train potential law library clerks"), .draft, 17727⟩
]
def art1089 : Article := ⟨1089,"103 CMR 478.06",art1089p0⟩

-- 103 CMR 478.07 https://www.mass.gov/regulations/103-CMR-47800-library-services
def art1090p0 : Array Rule := #[
  -- Each Institution Librarian or library aide shall make annual budget recommendations to the Superintendent and the Director of Treatment.
  ⟨.duty, "Each Institution Librarian or library aide", .yes, .no, "make annual budget recommendations to the Superintendent and the Director of Treatment", [], (.fact "make annual budget recommendations to the Superintendent and the Director of Treatment"), .review, 17728⟩
]
def art1090 : Article := ⟨1090,"103 CMR 478.07",art1090p0⟩

-- 103 CMR 478.08 https://www.mass.gov/regulations/103-CMR-47800-library-services
def art1091p0 : Array Rule := #[
  -- It is recommended that the correctional library be functional in design and inviting in appearance.
  ⟨.statement, "", .yes, .no, "It is recommended that the correctional library be functional in design and inviting in appearance.", [], (.fact "It is recommended that the correctional library be functional in design and inviting in appearance."), .nonoperative, 17729⟩,
  -- The types of equipment and machinery will vary depending upon the services and programs of the institution and its library.
  ⟨.procedure, "The types of equipment and machinery", (.fact "upon the services and programs of the institution and its library"), .no, "vary depending", [], (.fact "vary depending"), .review, 17730⟩,
  -- All libraries should have typewriters, copying equipment, and audio-visual equipment.
  ⟨.procedure, "All libraries", .yes, .no, "have typewriters, copying equipment, and audio-visual equipment", [], (.fact "have typewriters, copying equipment, and audio-visual equipment"), .review, 17731⟩
]
def art1091 : Article := ⟨1091,"103 CMR 478.08",art1091p0⟩

-- 103 CMR 478.09 https://www.mass.gov/regulations/103-CMR-47800-library-services
def art1092p0 : Array Rule := #[
  -- (1) Purpose. The library is an information center for the institution.
  ⟨.statement, "", .yes, .no, "(1) Purpose. The library is an information center for the institution.", [], (.fact "(1) Purpose. The library is an information center for the institution."), .nonoperative, 17732⟩,
  -- Library services support, broaden and strengthen the institution's program.
  ⟨.statement, "", .yes, .no, "Library services support, broaden and strengthen the institution's program.", [], (.fact "Library services support, broaden and strengthen the institution's program."), .nonoperative, 17733⟩,
  -- The library provides a variety of services, materials and programs comparable to a public library.
  ⟨.statement, "", .yes, .no, "The library provides a variety of services, materials and programs comparable to a public library.", [], (.fact "The library provides a variety of services, materials and programs comparable to a public library."), .nonoperative, 17734⟩,
  -- (2) The library should encompass a variety of services, materials, and programs.
  ⟨.procedure, "The library", .yes, .no, "encompass a variety of services, materials, and programs", [], (.fact "encompass a variety of services, materials, and programs"), .review, 17735⟩,
  -- These should include but not be limited to:
  ⟨.procedure, "These", .yes, .no, "include but not be limited to", [], (.fact "include but not be limited to"), .review, 17736⟩,
  -- (a) planned and continuous acquisition of materials;
  ⟨.statement, "", .yes, .no, "(a) planned and continuous acquisition of materials;", [], (.fact "(a) planned and continuous acquisition of materials;"), .nonoperative, 17737⟩,
  -- (b) logical organization of materials for convenient use;
  ⟨.statement, "", .yes, .no, "(b) logical organization of materials for convenient use;", [], (.fact "(b) logical organization of materials for convenient use;"), .nonoperative, 17738⟩,
  -- (c) circulation of materials to maximize use and satisfy informational, educational and recreational needs of users;
  ⟨.statement, "", .yes, .no, "(c) circulation of materials to maximize use and satisfy informational, educational and recreational needs of users;", [], (.fact "(c) circulation of materials to maximize use and satisfy informational, educational and recreational needs of users;"), .nonoperative, 17739⟩,
  -- (d) reference and information services;
  ⟨.statement, "", .yes, .no, "(d) reference and information services;", [], (.fact "(d) reference and information services;"), .nonoperative, 17740⟩,
  -- (e) reader's advisory services; (f) promotional activities to publicize the library's resources;
  ⟨.statement, "", .yes, .no, "(e) reader's advisory services; (f) promotional activities to publicize the library's resources;", [], (.fact "(e) reader's advisory services; (f) promotional activities to publicize the library's resources;"), .nonoperative, 17741⟩,
  -- (g) audio-visual programs; (h) motivational programs to attract users, encourage activities and participation in a variety of projects;
  ⟨.statement, "", .yes, .no, "(g) audio-visual programs; (h) motivational programs to attract users, encourage activities and participation in a variety of projects;", [], (.fact "(g) audio-visual programs; (h) motivational programs to attract users, encourage activities and participation in a variety of projects;"), .nonoperative, 17742⟩,
  -- and (i) materials that meet the needs of inmates who are visually impaired (e.g., large print books).
  ⟨.statement, "", .yes, .no, "and (i) materials that meet the needs of inmates who are visually impaired (e.g., large print books).", [], (.fact "and (i) materials that meet the needs of inmates who are visually impaired (e.g., large print books)."), .nonoperative, 17743⟩,
  -- (3) The library should have cooperative inter-library loan affiliations with various segments of the library community to supplement its own print and non-print resources.
  ⟨.procedure, "The library", .yes, .no, "have cooperative inter-library loan affiliations with various segments of the library community to supplement its own print and non-print resources", [], (.fact "have cooperative inter-library loan affiliations with various segments of the library community to supplement its own print and non-print resources"), .review, 17744⟩,
  -- (4) In institutions without a full time Institution Librarian, the Director of Treatment and an institutional staff member assigned by the Superintendent shall be responsible for library services and shall determine the best method for providing those services.
  ⟨.duty, "In institutions without a full time Institution Librarian, the Director of Treatment and an institutional staff member assigned by the Superintendent", .yes, .no, "be responsible for library services and shall determine the best method for providing those services", [], (.both (.fact "be responsible for library services") (.fact "determine the best method for providing those services")), .review, 17745⟩,
  -- (5) Thelibraryshall have copies of all unrestricted Department and institution policies available for the staff and inmates.
  ⟨.statement, "", .yes, .no, "(5) Thelibraryshall have copies of all unrestricted Department and institution policies available for the staff and inmates.", [], (.fact "(5) Thelibraryshall have copies of all unrestricted Department and institution policies available for the staff and inmates."), .nonoperative, 17746⟩
]
def art1092 : Article := ⟨1092,"103 CMR 478.09",art1092p0⟩

-- 103 CMR 478.10 https://www.mass.gov/regulations/103-CMR-47800-library-services
def art1093p0 : Array Rule := #[
  -- (1) General. The constitutional right of access to the courts requires that, when requested, inmates receive assistance in preparing and filing legal papers.
  ⟨.statement, "", .yes, .no, "(1) General. The constitutional right of access to the courts requires that, when requested, inmates receive assistance in preparing and filing legal papers.", [], (.fact "(1) General. The constitutional right of access to the courts requires that, when requested, inmates receive assistance in preparing and filing legal papers."), .nonoperative, 17747⟩,
  -- This assistance may include access to law library facilities, instruction in the use of legal materials and reference assistance.
  ⟨.permission, "This assistance", .yes, .no, "include access to law library facilities, instruction in the use of legal materials and reference assistance", [], (.fact "include access to law library facilities, instruction in the use of legal materials and reference assistance"), .review, 17748⟩,
  -- However, such assistance shall not include legal advice or direction of legal research on the part of library personnel.
  ⟨.ban, "However, such assistance", .yes, .no, "include legal advice or direction of legal research on the part of library personnel", [], (.fact "include legal advice or direction of legal research on the part of library personnel"), .review, 17749⟩,
  -- (2) Law Collection. Every Inmate shall have access to legal materials.
  ⟨.duty, "Law Collection. Every Inmate", .yes, .no, "have access to legal materials", [], (.fact "have access to legal materials"), .review, 17750⟩,
  -- As suggested by federal and state court rulings and national standards, legal materials should include at a minimum: state and federal constitutions, state statutes, state decisions, procedural rules and decisions and related commentaries, federal case law, court rules, practice treatises, citators, and legal periodicals.
  ⟨.procedure, "As suggested by federal and state court rulings and national standards, legal materials", .yes, .no, "include at a minimum: state and federal constitutions, state statutes, state decisions, procedural rules and decisions and related commentaries, federal case law, court rules, practice treatises, citators, and legal periodicals", [], (.fact "include at a minimum: state and federal constitutions, state statutes, state decisions, procedural rules and decisions and related commentaries, federal case law, court rules, practice treatises, citators, and legal periodicals"), .review, 17751⟩,
  -- (a) The Institution Librarian shall ensure that the law collection is maintained and updated.
  ⟨.duty, "The Institution Librarian", .yes, .no, "ensure that the law collection is maintained and updated", [], (.fact "ensure that the law collection is maintained and updated"), .review, 17752⟩,
  -- (b) Legal materials shall not be circulated.
  ⟨.ban, "Legal materials", .yes, .no, "be circulated", [], (.fact "be circulated"), .review, 17753⟩,
  -- (c) The Institution Librarian shall make reasonable efforts to secure materials not in an institution's collection but available through established inter-library loan procedures.
  ⟨.duty, "The Institution Librarian", .yes, .no, "make reasonable efforts to secure materials not in an institution's collection but available through established inter-library loan procedures", [], (.fact "make reasonable efforts to secure materials not in an institution's collection but available through established inter-library loan procedures"), .draft, 17754⟩,
  -- (3) Access. Library access shall be scheduled and coordinated by the Librarian and shall be provided to all inmates within the institution.
  ⟨.duty, "Access. Library access", .yes, .no, "be scheduled and coordinated by the Librarian and shall be provided to all inmates within the institution", [], (.both (.fact "be scheduled and coordinated by the Librarian") (.fact "be provided to all inmates within the institution")), .review, 17755⟩,
  -- The law collection may be made available to inmates online.
  ⟨.permission, "The law collection", .yes, .no, "be made available to inmates online", [], (.fact "be made available to inmates online"), .review, 17756⟩,
  -- An inmate of any state correctional institution without an adequate law collection may request transportation to an institution with a law collection for the purpose of conducting legal research.
  ⟨.permission, "An inmate of any state correctional institution without an adequate law collection", .yes, .no, "request transportation to an institution with a law collection for the purpose of conducting legal research", [], (.fact "request transportation to an institution with a law collection for the purpose of conducting legal research"), .review, 17757⟩,
  -- This request shall be made in writing to the Superintendent or a designee.
  ⟨.duty, "This request", .yes, .no, "be made in writing to the Superintendent or a designee", [], (.fact "be made in writing to the Superintendent or a designee"), .review, 17758⟩,
  -- The Superintendent may provide access to legal assistance in lieu of the law collection as deemed appropriate.
  ⟨.permission, "The Superintendent", .yes, .no, "provide access to legal assistance in lieu of the law collection as deemed appropriate", [], (.fact "provide access to legal assistance in lieu of the law collection as deemed appropriate"), .review, 17759⟩,
  -- (4) Photocopies. (a) Photocopying services shall be for the purpose of duplicating original legal documents.
  ⟨.duty, "Photocopies. (a) Photocopying services", .yes, .no, "be for the purpose of duplicating original legal documents", [], (.fact "be for the purpose of duplicating original legal documents"), .review, 17760⟩,
  -- The Superintendent shall designate the staff members responsible for photocopying legal documents.
  ⟨.duty, "The Superintendent", .yes, .no, "designate the staff members responsible for photocopying legal documents", [], (.fact "designate the staff members responsible for photocopying legal documents"), .draft, 17761⟩,
  -- (b) All approved photocopy requests shall be compiled within reasonable amounts at no charge.
  ⟨.duty, "All approved photocopy requests", .yes, .no, "be compiled within reasonable amounts at no charge", [], (.fact "be compiled within reasonable amounts at no charge"), .review, 17762⟩,
  -- In order to provide photocopying services to all inmates, the Superintendent may establish guidelines and limits, subject to the review of the Commissioner or a designee.
  ⟨.permission, "In order to provide photocopying services to all inmates, the Superintendent", (.fact "subject to the review of the Commissioner or a designee"), .no, "establish guidelines and limits", [], (.fact "establish guidelines and limits"), .review, 17763⟩,
  -- (c) No photocopy request shall be processed unless a Legal Photocopying Request Form, available at all institution libraries, is completed and attached to the original legal document to be copied.
  ⟨.ban, "photocopy request", .yes, (.fact "unless a Legal Photocopying Request Form, available at all institution libraries, is completed and attached to the original legal document to be copied"), "be processed", [], (.fact "be processed"), .review, 17764⟩,
  -- (5) Supplies. (a) The institution shall make reasonable efforts to assist inmates in the preparation and processing of their original legal documents.
  ⟨.duty, "Supplies. (a) The institution", .yes, .no, "make reasonable efforts to assist inmates in the preparation and processing of their original legal documents", [], (.fact "make reasonable efforts to assist inmates in the preparation and processing of their original legal documents"), .review, 17765⟩,
  -- Reasonable amounts of items such as paper, pencils, envelopes and typewriters shall be provided to all inmates who request them and should be available free of charge.
  ⟨.duty, "Reasonable amounts of items such as paper, pencils, envelopes and typewriters", .yes, .no, "be provided to all inmates who request them and should be available free of charge", [], (.fact "be provided to all inmates who request them and should be available free of charge"), .review, 17766⟩,
  -- The Superintendent may establish guidelines and limits for such services.
  ⟨.permission, "The Superintendent", .yes, .no, "establish guidelines and limits for such services", [], (.fact "establish guidelines and limits for such services"), .review, 17767⟩,
  -- (b) Records shall be kept of access, photocopy use and supplies dispersed, including to whom supplies were dispersed.
  ⟨.duty, "Records", .yes, .no, "be kept of access, photocopy use and supplies dispersed, including to whom supplies were dispersed", [], (.fact "be kept of access, photocopy use and supplies dispersed, including to whom supplies were dispersed"), .review, 17768⟩
]
def art1093 : Article := ⟨1093,"103 CMR 478.10",art1093p0⟩

-- 103 CMR 478.11 https://www.mass.gov/regulations/103-CMR-47800-library-services
def art1094p0 : Array Rule := #[
  -- (1) Library Services staff with the approval of the Superintendent, shall post a schedule of library hours and activities.
  ⟨.duty, "Library Services staff with the approval of the Superintendent", .yes, .no, "post a schedule of library hours and activities", [], (.fact "post a schedule of library hours and activities"), .review, 17769⟩,
  -- (2) Written procedures regarding dailyoperating procedures shall be established bythe librarian with the approval of the Superintendent.
  ⟨.duty, "Written procedures regarding dailyoperating procedures", .yes, .no, "be established bythe librarian with the approval of the Superintendent", [], (.fact "be established bythe librarian with the approval of the Superintendent"), .review, 17770⟩,
  -- (3) An inventory of equipment and material shall be conducted annually by the librarian.
  ⟨.duty, "An inventory of equipment and material", .yes, .no, "be conducted annually by the librarian", [], (.fact "be conducted annually by the librarian"), .review, 17771⟩,
  -- (4) Each Superintendent, in cooperation with the librarian, should establish procedures to ensure the security of the library and the library collection.
  ⟨.procedure, "Each Superintendent, in cooperation with the librarian", .yes, .no, "establish procedures to ensure the security of the library and the library collection", [], (.fact "establish procedures to ensure the security of the library and the library collection"), .review, 17772⟩
]
def art1094 : Article := ⟨1094,"103 CMR 478.11",art1094p0⟩

-- 103 CMR 478.12 https://www.mass.gov/regulations/103-CMR-47800-library-services
def art1095p0 : Array Rule := #[
  -- Library materials should be selected to meet the educational, informational, legal, cultural and recreational needs of its users.
  ⟨.procedure, "Library materials", .yes, .no, "be selected to meet the educational, informational, legal, cultural and recreational needs of its users", [], (.fact "be selected to meet the educational, informational, legal, cultural and recreational needs of its users"), .review, 17773⟩,
  -- These materials should be relevant to the needs and interests of the population, reflect different reading levels, languages, special interest and ethnicity of inmates.
  ⟨.procedure, "These materials", .yes, .no, "be relevant to the needs and interests of the population, reflect different reading levels, languages, special interest and ethnicity of inmates", [], (.fact "be relevant to the needs and interests of the population, reflect different reading levels, languages, special interest and ethnicity of inmates"), .review, 17774⟩,
  -- To ensure that materials meet these needs, each library should have a written statement of policy which defines the principles, purposes and criteria to be considered in the selection and maintenance of library materials.
  ⟨.procedure, "To ensure", (.fact "that materials meet these needs, each library"), .no, "have a written statement of policy which defines the principles, purposes and criteria to be considered in the selection and maintenance of library materials", [], (.fact "have a written statement of policy which defines the principles, purposes and criteria to be considered in the selection and maintenance of library materials"), .review, 17775⟩,
  -- This statement should apply to gifts and donations as well as to purchased items.
  ⟨.procedure, "This statement", .yes, .no, "apply to gifts and donations as well as to purchased items", [], (.fact "apply to gifts and donations as well as to purchased items"), .review, 17776⟩,
  -- In addition, inmates may make suggestions for acquisitions to the librarian.
  ⟨.permission, "In addition, inmates", .yes, .no, "make suggestions for acquisitions to the librarian", [], (.fact "make suggestions for acquisitions to the librarian"), .draft, 17777⟩
]
def art1095 : Article := ⟨1095,"103 CMR 478.12",art1095p0⟩

-- 103 CMR 478.13 https://www.mass.gov/regulations/103-CMR-47800-library-services
def art1096p0 : Array Rule := #[
  -- (1) The Institution Librarians and Directors of Treatment, under the direction of the Assistant Deputy Commissioner of Reentry, are responsible for coordinating all programs and services for libraries within the Department of Correction.
  ⟨.statement, "", .yes, .no, "(1) The Institution Librarians and Directors of Treatment, under the direction of the Assistant Deputy Commissioner of Reentry, are responsible for coordinating all programs and services for libraries within the Department of Correction.", [], (.fact "(1) The Institution Librarians and Directors of Treatment, under the direction of the Assistant Deputy Commissioner of Reentry, are responsible for coordinating all programs and services for libraries within the Department of Correction."), .nonoperative, 17778⟩,
  -- The Division of Inmate Training and Education is responsible for monitoring and reviewing 103 CMR 478.00.
  ⟨.statement, "", .yes, .no, "The Division of Inmate Training and Education is responsible for monitoring and reviewing 103 CMR 478.00.", [], (.fact "The Division of Inmate Training and Education is responsible for monitoring and reviewing 103 CMR 478.00."), .nonoperative, 17779⟩,
  -- (2) The Superintendent of each institution, in conjunction with the Library Services staff, is responsible for implementing 103 CMR 478.00 and for developing procedures pursuant to its application.
  ⟨.statement, "", .yes, .no, "(2) The Superintendent of each institution, in conjunction with the Library Services staff, is responsible for implementing 103 CMR 478.00 and for developing procedures pursuant to its application.", [], (.fact "(2) The Superintendent of each institution, in conjunction with the Library Services staff, is responsible for implementing 103 CMR 478.00 and for developing procedures pursuant to its application."), .nonoperative, 17780⟩
]
def art1096 : Article := ⟨1096,"103 CMR 478.13",art1096p0⟩

-- 103 CMR 478.14 https://www.mass.gov/regulations/103-CMR-47800-library-services
def art1097p0 : Array Rule := #[
  -- 103 CMR 478.00 shall be reviewed at least annually by the Commissioner or his or her designee.
  ⟨.duty, "103 CMR 478.00", .yes, .no, "be reviewed at least annually by the Commissioner or his or her designee", [], (.fact "be reviewed at least annually by the Commissioner or his or her designee"), .review, 17781⟩,
  -- The party or parties conducting the review shall develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner's written approval and shall become effective pursuant to applicable law.
  ⟨.duty, "The party or parties conducting the review", .yes, .no, "develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner's written approval and shall become effective pursuant to applicable law", [], (.fact "develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner's written approval and shall become effective pursuant to applicable law"), .review, 17782⟩
]
def art1097 : Article := ⟨1097,"103 CMR 478.14",art1097p0⟩

-- 103 CMR 478.15 https://www.mass.gov/regulations/103-CMR-47800-library-services
def art1098p0 : Array Rule := #[
  -- If any article, section, subsection, sentence, clause or phrase of 103 CMR 478.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decision shall not affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 478.00.
  ⟨.ban, "section, subsection, sentence, clause or phrase of 103 CMR 478.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decision", (.fact "If any article"), .no, "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 478.00", [], (.fact "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 478.00"), .review, 17783⟩,
  -- REGULATORY AUTHORITY 103 CMR 478.00: M.G.L. c. 124, § 1(c) and (q).
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 478.00: M.G.L. c. 124, § 1(c) and (q).", [], (.fact "REGULATORY AUTHORITY 103 CMR 478.00: M.G.L. c. 124, § 1(c) and (q)."), .nonoperative, 17784⟩
]
def art1098 : Article := ⟨1098,"103 CMR 478.15",art1098p0⟩

-- 103 CMR 481.01 https://www.mass.gov/regulations/103-CMR-48100-inmate-mail
def art1099p0 : Array Rule := #[
  -- The purpose of 103 CMR 481.00 is to establish rules governing the sending and receiving of mail by inmates confined in state correctional institutions.
  ⟨.purpose, "The", .yes, .no, "103 CMR 481.00 is to establish rules governing the sending and receiving of mail by inmates confined in state correctional institutions", [], (.fact "103 CMR 481.00 is to establish rules governing the sending and receiving of mail by inmates confined in state correctional institutions"), .review, 17785⟩,
  -- The Department of Correction (Department or DOC) recognizes the importance of the use of mail by inmates to maintain appropriate contact with the community.
  ⟨.statement, "", .yes, .no, "The Department of Correction (Department or DOC) recognizes the importance of the use of mail by inmates to maintain appropriate contact with the community.", [], (.fact "The Department of Correction (Department or DOC) recognizes the importance of the use of mail by inmates to maintain appropriate contact with the community."), .nonoperative, 17786⟩
]
def art1099 : Article := ⟨1099,"103 CMR 481.01",art1099p0⟩

-- 103 CMR 481.02 https://www.mass.gov/regulations/103-CMR-48100-inmate-mail
def art1100p0 : Array Rule := #[
  -- 103 CMR 481.00 cancels all previous Department and institutional policy statements, bulletins, directives, orders, notices, rules or regulations regarding inmate mail or correspondence, which are inconsistent with 103 CMR 481.00.
  ⟨.repeal, "103 CMR 481.00", .yes, .no, "all previous Department and institutional policy statements, bulletins, directives, orders, notices, rules or regulations regarding inmate mail or correspondence, which are inconsistent with 103 CMR 481.00", [], (.fact "all previous Department and institutional policy statements, bulletins, directives, orders, notices, rules or regulations regarding inmate mail or correspondence, which are inconsistent with 103 CMR 481.00"), .review, 17787⟩
]
def art1100 : Article := ⟨1100,"103 CMR 481.02",art1100p0⟩

-- 103 CMR 481.03 https://www.mass.gov/regulations/103-CMR-48100-inmate-mail
def art1101p0 : Array Rule := #[
  -- 103 CMR 481.00 is applicable to all employees and inmates at all state correctional institutions within the Department;
  ⟨.scope, "103 CMR 481.00", .yes, .no, "to all employees and inmates at all state correctional institutions within the Department", [], (.fact "to all employees and inmates at all state correctional institutions within the Department"), .review, 17788⟩,
  -- however, the Superintendent of MASAC may waive the applicability of 103 CMR 481.00 in whole or in part.
  ⟨.permission, "however, the Superintendent of MASAC", .yes, .no, "waive the applicability of 103 CMR 481.00 in whole or in part", [], (.fact "waive the applicability of 103 CMR 481.00 in whole or in part"), .review, 17789⟩
]
def art1101 : Article := ⟨1101,"103 CMR 481.03",art1101p0⟩

-- 103 CMR 481.04 https://www.mass.gov/regulations/103-CMR-48100-inmate-mail
def art1102p0 : Array Rule := #[
  -- 103 CMR 481.00 shall be maintained within the Central Policy File of the Department and shall be accessible to all Department employees.
  ⟨.duty, "103 CMR 481.00", .yes, .no, "be maintained within the Central Policy File of the Department and shall be accessible to all Department employees", [], (.both (.fact "be maintained within the Central Policy File of the Department") (.fact "be accessible to all Department employees")), .review, 17790⟩,
  -- A copy of 103 CMR 481.00 shall also be maintained in each Superintendent's Central Policy File and at each inmate library.
  ⟨.duty, "A copy of 103 CMR 481.00", .yes, .no, "also be maintained in each Superintendent's Central Policy File and at each inmate library", [], (.fact "also be maintained in each Superintendent's Central Policy File and at each inmate library"), .review, 17791⟩
]
def art1102 : Article := ⟨1102,"103 CMR 481.04",art1102p0⟩

-- 103 CMR 481.05 https://www.mass.gov/regulations/103-CMR-48100-inmate-mail
def art1103p0 : Array Rule := #[
  -- Attorney Verification System (AVS).
  ⟨.statement, "", .yes, .no, "Attorney Verification System (AVS).", [], (.fact "Attorney Verification System (AVS)."), .nonoperative, 17792⟩,
  -- System consisting of numerical codes and/or individualized stickers, which is utilized to verify legitimate privileged mail.
  ⟨.statement, "", .yes, .no, "System consisting of numerical codes and/or individualized stickers, which is utilized to verify legitimate privileged mail.", [], (.fact "System consisting of numerical codes and/or individualized stickers, which is utilized to verify legitimate privileged mail."), .nonoperative, 17793⟩,
  -- (Mass. Register #1483, 11/25/2022) Commissioner.
  ⟨.statement, "", .yes, .no, "(Mass. Register #1483, 11/25/2022) Commissioner.", [], (.fact "(Mass. Register #1483, 11/25/2022) Commissioner."), .nonoperative, 17794⟩,
  -- The chief executive officer of the Department of Correction.
  ⟨.statement, "", .yes, .no, "The chief executive officer of the Department of Correction.", [], (.fact "The chief executive officer of the Department of Correction."), .nonoperative, 17795⟩,
  -- Court Official. A judge, court or an employee of a court of the United States or of the Commonwealth of Massachusetts, or an attorney employed by a state or federal governmental agency.
  ⟨.definition, "Court Official", .yes, .no, "A judge, court or an employee of a court of the United States or of the Commonwealth of Massachusetts, or an attorney employed by a state or federal governmental agency", [], (.fact "A judge, court or an employee of a court of the United States or of the Commonwealth of Massachusetts, or an attorney employed by a state or federal governmental agency"), .review, 17796⟩,
  -- Deputy Superintendent. A deputy administrative officer of a state correctional institution.
  ⟨.definition, "Deputy Superintendent", .yes, .no, "A deputy administrative officer of a state correctional institution", [], (.fact "A deputy administrative officer of a state correctional institution"), .review, 17797⟩,
  -- Excess Pages. Excess pages include any portion extracted, photocopied, or clipped from a non- privileged publication, provided, however, that an inmate may receive a maximum of five pages per day, except Sundays and postal holidays, of a portion extracted, photocopied, or clipped from such items as an attachment to non-privileged personal mail.
  ⟨.permission, "Excess Pages. Excess pages include any portion extracted, photocopied, or clipped from a non- privileged publication", (.fact "provided, however, that an inmate"), (.fact "except Sundays and postal holidays, of a portion extracted, photocopied, or clipped from such items as an attachment to non-privileged personal mail"), "receive a maximum of five pages per day", [], (.fact "receive a maximum of five pages per day"), .review, 17798⟩,
  -- Nothing in Excess Pages shall be construed to limit the number of pages attached to, or enclosed with, privileged mail.
  ⟨.construction, "Nothing in Excess Pages", .yes, .no, "shall be construed to limit the number of pages attached to, or enclosed with, privileged mail", [], (.fact "shall be construed to limit the number of pages attached to, or enclosed with, privileged mail"), .review, 17799⟩,
  -- Indigent Inmate. Upon request for waiver of fees or cost, an inmate may be declared indigent if:
  ⟨.permission, "Indigent Inmate. an inmate", (.both (.fact "Upon request for waiver of fees or cost") (.fact "if")), .no, "be declared indigent", [], (.fact "be declared indigent"), .review, 17800⟩,
  -- (a) At the time of the request, the inmate has, in all accounts to which the inmate has access, a total amount less than or equal to $10.00 plus the cost or fees sought to be waived;
  ⟨.statement, "", .yes, .no, "(a) At the time of the request, the inmate has, in all accounts to which the inmate has access, a total amount less than or equal to $10.00 plus the cost or fees sought to be waived;", [], (.fact "(a) At the time of the request, the inmate has, in all accounts to which the inmate has access, a total amount less than or equal to $10.00 plus the cost or fees sought to be waived;"), .nonoperative, 17801⟩,
  -- and (b) At no time for the 60 days immediately preceding said request, have the inmate's accounts contained more than $10.00 plus the cost or fees sought to be waived.
  ⟨.statement, "", .yes, .no, "and (b) At no time for the 60 days immediately preceding said request, have the inmate's accounts contained more than $10.00 plus the cost or fees sought to be waived.", [], (.fact "and (b) At no time for the 60 days immediately preceding said request, have the inmate's accounts contained more than $10.00 plus the cost or fees sought to be waived."), .nonoperative, 17802⟩,
  -- (e.g. request to waiver $5.00 on July 1, 2015;
  ⟨.statement, "", .yes, .no, "(e.g. request to waiver $5.00 on July 1, 2015;", [], (.fact "(e.g. request to waiver $5.00 on July 1, 2015;"), .nonoperative, 17803⟩,
  -- indigent if, at no time since May 1, 2015, total in accounts has been more than $15.00).
  ⟨.statement, "", .yes, .no, "indigent if, at no time since May 1, 2015, total in accounts has been more than $15.00).", [], (.fact "indigent if, at no time since May 1, 2015, total in accounts has been more than $15.00)."), .nonoperative, 17804⟩,
  -- In addition to 103 CMR 481.05: Indigent Inmate(a) or (b), the Superintendent may in the Superintendent’s discretion, designate an inmate as indigent if the inmate has less than $2.00 in their account at the time of the request, or in other circumstances as the Superintendent deems appropriate.
  ⟨.permission, "In addition to 103 CMR 481.05: Indigent Inmate(a) or (b), the Superintendent", (.fact "if the inmate has less than $2.00 in their account at the time of the request, or in other circumstances as the Superintendent deems appropriate"), .no, "in the Superintendent’s discretion, designate an inmate as indigent", [], (.fact "in the Superintendent’s discretion, designate an inmate as indigent"), .review, 17805⟩,
  -- Inmate. For the purposes of 103 CMR 481.00 only, an individual, whether in pretrial, unsentenced, or sentenced status, who is confined in a correctional institution, including those individuals admitted for evaluation or commitment to the Bridgewater State Hospital, and at the Massachusetts Treatment Center.
  ⟨.statement, "", .yes, .no, "Inmate. For the purposes of 103 CMR 481.00 only, an individual, whether in pretrial, unsentenced, or sentenced status, who is confined in a correctional institution, including those individuals admitted for evaluation or commitment to the Bridgewater State Hospital, and at the Massachusetts Treatment Center.", [], (.fact "Inmate. For the purposes of 103 CMR 481.00 only, an individual, whether in pretrial, unsentenced, or sentenced status, who is confined in a correctional institution, including those individuals admitted for evaluation or commitment to the Bridgewater State Hospital, and at the Massachusetts Treatment Center."), .nonoperative, 17806⟩,
  -- Mail. The term "mail" in this policy refers to correspondence, packages, or other physical mailings sent via the United States Postal System, or other authorized carrier.
  ⟨.definition, "Mail", .yes, .no, "The term \"mail\" in this policy refers to correspondence, packages, or other physical mailings sent via the United States Postal System, or other authorized carrier", [], (.fact "The term \"mail\" in this policy refers to correspondence, packages, or other physical mailings sent via the United States Postal System, or other authorized carrier"), .review, 17807⟩,
  -- Mail Officer. The employee at a correctional institution whose duties include the processing of mail.
  ⟨.definition, "Mail Officer", .yes, .no, "The employee at a correctional institution whose duties include the processing of mail", [], (.fact "The employee at a correctional institution whose duties include the processing of mail"), .review, 17808⟩,
  -- Nudity. A pictorial depiction where genitalia, buttocks or breasts of individuals identifying as female are exposed.
  ⟨.definition, "Nudity", (.fact "where genitalia, buttocks or breasts of individuals identifying as female are exposed"), .no, "A pictorial depiction", [], (.fact "A pictorial depiction"), .review, 17809⟩,
  -- Publications containing nudity illustrative of medical, educational, or anthropological content may be excluded from this definition.
  ⟨.permission, "Publications containing nudity illustrative of medical, educational, or anthropological content", .yes, .no, "be excluded from this definition", [], (.fact "be excluded from this definition"), .review, 17810⟩,
  -- Privileged Mail Logbook. A logbook utilized to document the inmate’s receipt of privileged mail.
  ⟨.definition, "Privileged Mail Logbook", .yes, .no, "A logbook utilized to document the inmate’s receipt of privileged mail", [], (.fact "A logbook utilized to document the inmate’s receipt of privileged mail"), .review, 17811⟩,
  -- Publication. Any non-privileged book, booklet, pamphlet, magazine, periodical, newsletter, newspaper, or self-published document, published by any individual, organization, company, or corporation, or governmental entity, which is generally available to the public through any means or media in printed or electronic form.
  ⟨.definition, "Publication. Any non-privileged book, booklet, pamphlet, magazine, periodical, newsletter, newspaper, or self-published document, published by any individual, organization, company, or corporation, or governmental entity", (.fact "which is generally available to the public through any"), .no, "or media in printed or electronic form", [], (.fact "or media in printed or electronic form"), .review, 17812⟩,
  -- Sexually Explicit. A pictorial depiction of actual or simulated sexual acts, including sexual intercourse, anal or oral sex, or masturbation or material which promotes itself based upon such depictions on a routine or regular basis or in individual one-time issues.
  ⟨.definition, "Sexually Explicit", (.fact "upon such depictions on a routine or regular basis or in individual one-time issues"), .no, "A pictorial depiction of actual or simulated sexual acts, including sexual intercourse, anal or oral sex, or masturbation or material which promotes itself based", [], (.fact "A pictorial depiction of actual or simulated sexual acts, including sexual intercourse, anal or oral sex, or masturbation or material which promotes itself based"), .review, 17813⟩,
  -- Superintendent. The chief administrative officer of a state correctional institution.
  ⟨.definition, "Superintendent", .yes, .no, "The chief administrative officer of a state correctional institution", [], (.fact "The chief administrative officer of a state correctional institution"), .review, 17814⟩,
  -- 481.06 Institutional Procedures The Superintendent at each correctional institution shall develop written institutional policies designed to implement 103 CMR 481.00.
  ⟨.duty, "481.06 Institutional Procedures The Superintendent at each correctional institution", .yes, .no, "develop written institutional policies designed to implement 103 CMR 481.00", [], (.fact "develop written institutional policies designed to implement 103 CMR 481.00"), .review, 17815⟩
]
def art1103p1 : Array Rule := #[
  -- Institutional policies regarding mail shall conform to the requirements set forth in 103 CMR 481.00 and shall be subject to the approval of the Commissioner or a designee.
  ⟨.duty, "Institutional policies regarding mail", (.fact "subject to the approval of the Commissioner or a designee"), .no, "conform to the requirements set forth in 103 CMR 481.00 and shall be", [], (.both (.fact "conform to the requirements set forth in 103 CMR 481.00") (.fact "be")), .review, 17816⟩,
  -- 481.07 Collection and Distribution of Mail
  ⟨.statement, "", .yes, .no, "481.07 Collection and Distribution of Mail", [], (.fact "481.07 Collection and Distribution of Mail"), .nonoperative, 17817⟩,
  -- (1) Outgoing mail shall be collected directly from a locked mail box by a Department employee, in accordance with an established schedule, at least once each day, except Sundays and postal holidays.
  ⟨.duty, "Outgoing mail", .yes, (.fact "except Sundays and postal holidays"), "be collected directly from a locked mail box by a Department employee, in accordance with an established schedule, at least once each day", [], (.fact "be collected directly from a locked mail box by a Department employee, in accordance with an established schedule, at least once each day"), .review, 17818⟩,
  -- Prior to outgoing mail being placed in the locked mailbox, staff shall verify that the inmate depositing mail into the box is in fact the inmate whose name and return address appear on the envelope and that the envelope is sealed.
  ⟨.duty, "Prior to outgoing mail being placed in the locked mailbox, staff", .yes, .no, "verify that the inmate depositing mail into the box is in fact the inmate whose name and return address appear on the envelope and that the envelope is sealed", [], (.fact "verify that the inmate depositing mail into the box is in fact the inmate whose name and return address appear on the envelope and that the envelope is sealed"), .review, 17819⟩,
  -- All outgoing mail shall be stamped on the reverse side of the envelope with language indicating that the correspondence is sent from a correctional institution.
  ⟨.duty, "All outgoing mail", .yes, .no, "be stamped on the reverse side of the envelope with language indicating that the correspondence is sent from a correctional institution", [], (.fact "be stamped on the reverse side of the envelope with language indicating that the correspondence is sent from a correctional institution"), .review, 17820⟩,
  -- Mail shall be stamped in blue ink only;
  ⟨.duty, "Mail", .yes, .no, "be stamped in blue ink only", [], (.fact "be stamped in blue ink only"), .review, 17821⟩,
  -- the stamp shall read as follows: "This correspondence is forwarded from a Massachusetts Correctional Institution.
  ⟨.duty, "the stamp", .yes, .no, "read as follows: \"This correspondence is forwarded from a Massachusetts Correctional Institution", [], (.fact "read as follows: \"This correspondence is forwarded from a Massachusetts Correctional Institution"), .review, 17822⟩,
  -- The contents may not have been evaluated and the Department is not responsible for the substance or content of the enclosed material.
  ⟨.ban, "The contents", .yes, .no, "have been evaluated and the Department is not responsible for the substance or content of the enclosed material", [], (.fact "have been evaluated and the Department is not responsible for the substance or content of the enclosed material"), .review, 17823⟩,
  -- If you have received unwanted correspondence from this inmate, call 1-866-684-2846 to stop future correspondence." At no time shall outgoing mail be collected or otherwise handled by an inmate.
  ⟨.duty, "call 1-866-684-2846 to stop future correspondence.\" At no time", (.fact "If you have received unwanted correspondence from this inmate"), .no, "outgoing mail be collected or otherwise handled by an inmate", [], (.fact "outgoing mail be collected or otherwise handled by an inmate"), .review, 17824⟩,
  -- All outgoing mail, including inter and intra-office mail, shall be processed through the institutional mailroom.
  ⟨.duty, "All outgoing mail, including inter and intra-office mail", .yes, .no, "be processed through the institutional mailroom", [], (.fact "be processed through the institutional mailroom"), .review, 17825⟩,
  -- (2) Incoming mail shall be distributed to the receiving inmate by a DOC employee or electonically in accordance with an established schedule, at least once every day except Sundays and postal holidays, unless an article of mail is held pursuant to the provisions of 103 CMR 481.15 and 481.16.
  ⟨.duty, "Incoming mail", .yes, (.fact "except Sundays and postal holidays, unless an article of mail is held pursuant to the provisions of 103 CMR 481.15 and 481.16"), "be distributed to the receiving inmate by a DOC employee or electonically in accordance with an established schedule, at least once every day", [], (.fact "be distributed to the receiving inmate by a DOC employee or electonically in accordance with an established schedule, at least once every day"), .review, 17826⟩,
  -- At no time shall incoming mail be distributed or otherwise handled by an inmate nor shall mail be left by the distributing employee in a commonly accessible place.
  ⟨.duty, "At no time", .yes, .no, "incoming mail be distributed or otherwise handled by an inmate nor shall mail be left by the distributing employee in a commonly accessible place", [], (.fact "incoming mail be distributed or otherwise handled by an inmate nor shall mail be left by the distributing employee in a commonly accessible place"), .review, 17827⟩,
  -- Nothing in 103 CMR 481.00 shall limit the right of a Superintendent to withhold delivery of Publications from an inmate serving disciplinary detention.
  ⟨.duty, "Nothing in 103 CMR 481.00", .yes, .no, "limit the right of a Superintendent to withhold delivery of Publications from an inmate serving disciplinary detention", [], (.fact "limit the right of a Superintendent to withhold delivery of Publications from an inmate serving disciplinary detention"), .review, 17828⟩,
  -- (3) Outgoing mail shall be collected from the inmates and delivered to the post office, and incoming mail shall be picked up from the post office and processed in accordance with 103 CMR 481.07(2), except when an article of mail is held pursuant to the provisions of 103 CMR 481.16 and 481.17.
  ⟨.duty, "Outgoing mail", .yes, (.fact "except when an article of mail is held pursuant to the provisions of 103 CMR 481.16 and 481.17"), "be collected from the inmates and delivered to the post office, and incoming mail shall be picked up from the post office and processed in accordance with 103 CMR 481.07(2)", [], (.fact "be collected from the inmates and delivered to the post office, and incoming mail shall be picked up from the post office and processed in accordance with 103 CMR 481.07(2)"), .review, 17829⟩
]
def art1103 : Article := ⟨1103,"103 CMR 481.05",(art1103p0 ++ art1103p1)⟩

-- 103 CMR 481.06 https://www.mass.gov/doc/103-cmr-481-inmate-mail-0/download
def art1104p0 : Array Rule := #[
  -- The Superintendent at each correctional institution shall develop written institutional policies designed to implement 103 CMR 481.00.
  ⟨.duty, "The Superintendent at each correctional institution", .yes, .no, "develop written institutional policies designed to implement 103 CMR 481.00", [], (.fact "develop written institutional policies designed to implement 103 CMR 481.00"), .review, 17830⟩,
  -- Institutional policies regarding mail shall conform to the requirements set forth in 103 CMR 481.00 and shall be subject to the approval of the Commissioner or a designee.
  ⟨.duty, "Institutional policies regarding mail", (.fact "subject to the approval of the Commissioner or a designee"), .no, "conform to the requirements set forth in 103 CMR 481.00 and shall be", [], (.both (.fact "conform to the requirements set forth in 103 CMR 481.00") (.fact "be")), .review, 17831⟩
]
def art1104 : Article := ⟨1104,"103 CMR 481.06",art1104p0⟩

-- 103 CMR 481.07 https://www.mass.gov/regulations/103-CMR-48100-inmate-mail
def art1105p0 : Array Rule := #[
  -- 481.08: Amount of Mail 481.09: Free Postage for Indigent Inmates 481.10: Privileged Mail 481.11: Identification and Processing of Privileged Mail 481.12: Inspection of Non-privileged Mail 481.13: Reading/Censoring/Disapproval of Incoming Non-privileged Mail/Publications/Excess Pages 481.14: Reading/Disapproval of Outgoing Non-privileged Mail/Publications/Excess Pages 481.15: Procedural Requirements for Disapproval of Incoming Non-privileged Mail/Publications/Excess Pages 481.16: Procedural Requirements for Disapproval of Outgoing Mail 481.17: Return Address on Outgoing Mail 481.18: COD Mail Prohibited 481.19: Prohibited Non-privileged Mail 481.20: Prohibition on Inmate-to-inmate Non-privileged Mail 481.21: Forwarding Mail 481.22: Time Limits 481.23: Emergencies 481.24: Responsible Staff 481.25: Annual Review 481.26: Severability Clause
  ⟨.statement, "", .yes, .no, "481.08: Amount of Mail 481.09: Free Postage for Indigent Inmates 481.10: Privileged Mail 481.11: Identification and Processing of Privileged Mail 481.12: Inspection of Non-privileged Mail 481.13: Reading/Censoring/Disapproval of Incoming Non-privileged Mail/Publications/Excess Pages 481.14: Reading/Disapproval of Outgoing Non-privileged Mail/Publications/Excess Pages 481.15: Procedural Requirements for Disapproval of Incoming Non-privileged Mail/Publications/Excess Pages 481.16: Procedural Requirements for Disapproval of Outgoing Mail 481.17: Return Address on Outgoing Mail 481.18: COD Mail Prohibited 481.19: Prohibited Non-privileged Mail 481.20: Prohibition on Inmate-to-inmate Non-privileged Mail 481.21: Forwarding Mail 481.22: Time Limits 481.23: Emergencies 481.24: Responsible Staff 481.25: Annual Review 481.26: Severability Clause", [], (.fact "481.08: Amount of Mail 481.09: Free Postage for Indigent Inmates 481.10: Privileged Mail 481.11: Identification and Processing of Privileged Mail 481.12: Inspection of Non-privileged Mail 481.13: Reading/Censoring/Disapproval of Incoming Non-privileged Mail/Publications/Excess Pages 481.14: Reading/Disapproval of Outgoing Non-privileged Mail/Publications/Excess Pages 481.15: Procedural Requirements for Disapproval of Incoming Non-privileged Mail/Publications/Excess Pages 481.16: Procedural Requirements for Disapproval of Outgoing Mail 481.17: Return Address on Outgoing Mail 481.18: COD Mail Prohibited 481.19: Prohibited Non-privileged Mail 481.20: Prohibition on Inmate-to-inmate Non-privileged Mail 481.21: Forwarding Mail 481.22: Time Limits 481.23: Emergencies 481.24: Responsible Staff 481.25: Annual Review 481.26: Severability Clause"), .nonoperative, 17832⟩
]
def art1105 : Article := ⟨1105,"103 CMR 481.07",art1105p0⟩

-- 103 CMR 481.08 https://www.mass.gov/regulations/103-CMR-48100-inmate-mail
def art1106p0 : Array Rule := #[
  -- Except as provided in 103 CMR 481.09, there shall be no limitation placed on the number of persons with whom an inmate may correspond, nor shall there be any limitation on the separate mailings an inmate may send or receive.
  ⟨.duty, "there", .yes, (.fact "Except as provided in 103 CMR 481.09"), "be no limitation placed on the number of persons with whom an inmate may correspond, nor shall there be any limitation on the separate mailings an inmate may send or receive", [], (.fact "be no limitation placed on the number of persons with whom an inmate may correspond, nor shall there be any limitation on the separate mailings an inmate may send or receive"), .review, 17833⟩
]
def art1106 : Article := ⟨1106,"103 CMR 481.08",art1106p0⟩

-- 103 CMR 481.09 https://www.mass.gov/regulations/103-CMR-48100-inmate-mail
def art1107p0 : Array Rule := #[
  -- Indigent inmates shall be permitted to mail three letters first class weighing one ounce or less each week at institution expense.
  ⟨.duty, "Indigent inmates", .yes, .no, "be permitted to mail three letters first class weighing one ounce or less each week at institution expense", [], (.fact "be permitted to mail three letters first class weighing one ounce or less each week at institution expense"), .review, 17834⟩,
  -- In addition, an indigent inmate shall be permitted, where necessary, to send an unlimited number of letters of any weight to any court official at institution expense.
  ⟨.duty, "In addition, an indigent inmate", (.fact "where necessary, to send an unlimited number of letters of any weight to any court official at institution expense"), .no, "be permitted", [], (.fact "be permitted"), .review, 17835⟩,
  -- A charge shall not be placed against future deposits to an inmate's account for the cost of postage and materials supplied in accordance with 103 CMR 481.10.
  ⟨.ban, "A charge", .yes, .no, "be placed against future deposits to an inmate's account for the cost of postage and materials supplied in accordance with 103 CMR 481.10", [], (.fact "be placed against future deposits to an inmate's account for the cost of postage and materials supplied in accordance with 103 CMR 481.10"), .review, 17836⟩
]
def art1107 : Article := ⟨1107,"103 CMR 481.09",art1107p0⟩

-- 103 CMR 481.10 https://www.mass.gov/regulations/103-CMR-48100-inmate-mail
def art1108p0 : Array Rule := #[
  -- (1) Mail sent by the following persons shall be considered privileged mail, and inmates shall be permitted to send and receive mail from the following persons in accordance with the procedures set forth in 103 CMR 481.11:
  ⟨.construction, "Mail sent by the following persons", .yes, .no, "be considered privileged mail, and inmates shall be permitted to send and receive mail from the following persons in accordance with the procedures set forth in 103 CMR 481.11", [], (.fact "be considered privileged mail, and inmates shall be permitted to send and receive mail from the following persons in accordance with the procedures set forth in 103 CMR 481.11"), .review, 17837⟩,
  -- (a) Any officer of a court of the United States, of the Commonwealth of Massachusetts, or of any court of any state of the United States (e.g., judge, government attorney, court clerk, parole board members, probation or parole officers);
  ⟨.statement, "", .yes, .no, "(a) Any officer of a court of the United States, of the Commonwealth of Massachusetts, or of any court of any state of the United States (e.g., judge, government attorney, court clerk, parole board members, probation or parole officers);", [], (.fact "(a) Any officer of a court of the United States, of the Commonwealth of Massachusetts, or of any court of any state of the United States (e.g., judge, government attorney, court clerk, parole board members, probation or parole officers);"), .nonoperative, 17838⟩,
  -- (b) The President or Vice President of the United States or the Governor of the Commonwealth of Massachusetts;
  ⟨.statement, "", .yes, .no, "(b) The President or Vice President of the United States or the Governor of the Commonwealth of Massachusetts;", [], (.fact "(b) The President or Vice President of the United States or the Governor of the Commonwealth of Massachusetts;"), .nonoperative, 17839⟩,
  -- (c) Any member of the Congress of the United States or any member (e.g., legislator) of the General Court of the Commonwealth of Massachusetts;
  ⟨.statement, "", .yes, .no, "(c) Any member of the Congress of the United States or any member (e.g., legislator) of the General Court of the Commonwealth of Massachusetts;", [], (.fact "(c) Any member of the Congress of the United States or any member (e.g., legislator) of the General Court of the Commonwealth of Massachusetts;"), .nonoperative, 17840⟩,
  -- (d) The Attorney General of the United States or the Attorney General of the Commonwealth of Massachusetts;
  ⟨.statement, "", .yes, .no, "(d) The Attorney General of the United States or the Attorney General of the Commonwealth of Massachusetts;", [], (.fact "(d) The Attorney General of the United States or the Attorney General of the Commonwealth of Massachusetts;"), .nonoperative, 17841⟩,
  -- (e) The Director or any agent of the Federal Bureau of Investigation;
  ⟨.statement, "", .yes, .no, "(e) The Director or any agent of the Federal Bureau of Investigation;", [], (.fact "(e) The Director or any agent of the Federal Bureau of Investigation;"), .nonoperative, 17842⟩,
  -- and (f) The Superintendent of the state correctional institution in which the inmate is confined, an Assistant Deputy Commissioner or Deputy Commissioner of Correction, or the Commissioner of the Massachusetts Department of Correction.
  ⟨.statement, "", .yes, .no, "and (f) The Superintendent of the state correctional institution in which the inmate is confined, an Assistant Deputy Commissioner or Deputy Commissioner of Correction, or the Commissioner of the Massachusetts Department of Correction.", [], (.fact "and (f) The Superintendent of the state correctional institution in which the inmate is confined, an Assistant Deputy Commissioner or Deputy Commissioner of Correction, or the Commissioner of the Massachusetts Department of Correction."), .nonoperative, 17843⟩,
  -- (2) Inmates and persons with whom inmates may correspond as provided in 103 CMR 481.10(1) shall not use or permit others to use authorized privileged mail for personal, non-legal or non-official correspondence, the transmission of contraband, or the transmittal of communications to be given or forwarded to persons not specified in 103 CMR 481.10(1).
  ⟨.permission, "Inmates and persons with whom inmates", .yes, .no, "correspond as provided in 103 CMR 481.10(1) shall not use or permit others to use authorized privileged mail for personal, non-legal or non-official correspondence, the transmission of contraband, or the transmittal of communications to be given or forwarded to persons not specified in 103 CMR 481.10(1)", [], (.fact "correspond as provided in 103 CMR 481.10(1) shall not use or permit others to use authorized privileged mail for personal, non-legal or non-official correspondence, the transmission of contraband, or the transmittal of communications to be given or forwarded to persons not specified in 103 CMR 481.10(1)"), .review, 17844⟩,
  -- Persons receiving unauthorized privileged mail, intended for a party other than the addressee, or privileged mail for forwarding, shall submit such mail to the Superintendent of the institution in which the inmate is confined.
  ⟨.duty, "Persons receiving unauthorized privileged mail, intended for a party or privileged mail for forwarding", .yes, (.fact "other than the addressee"), "submit such mail to the Superintendent of the institution in which the inmate is confined", [], (.fact "submit such mail to the Superintendent of the institution in which the inmate is confined"), .review, 17845⟩,
  -- Inmates who fail to submit such mail to the Superintendent shall be subjected to disciplinary action.
  ⟨.duty, "Inmates", (.fact "who fail to submit such mail to the Superintendent"), .no, "be subjected to disciplinary action", [], (.fact "be subjected to disciplinary action"), .review, 17846⟩,
  -- (3) Attorneys shall be allowed to provide self-addressed, meter-stamped envelopes to their inmate clients.
  ⟨.duty, "Attorneys", .yes, .no, "be allowed to provide self-addressed, meter-stamped envelopes to their inmate clients", [], (.fact "be allowed to provide self-addressed, meter-stamped envelopes to their inmate clients"), .review, 17847⟩,
  -- The envelope should be addressed to the law firm or to the individual attorney, contain only a meter-stamp (not a postage stamp) and may not be altered in any way.
  ⟨.ban, "The envelope should be addressed to the law firm or to the individual attorney, contain only a meter-stamp (not a postage stamp) and", .yes, .no, "be altered in any way", [], (.fact "be altered in any way"), .review, 17848⟩,
  -- Should an inmate alter or attempt to utilize the meter-stamped envelope to send mail to anyone other than the original addressee, a disciplinary report shall be issued.
  ⟨.duty, "Should an inmate alter or attempt to utilize the meter-stamped envelope to send mail to anyone a disciplinary report", .yes, (.fact "other than the original addressee"), "be issued", [], (.fact "be issued"), .review, 17849⟩
]
def art1108 : Article := ⟨1108,"103 CMR 481.10",art1108p0⟩

-- 103 CMR 481.11 https://www.mass.gov/regulations/103-CMR-48100-inmate-mail
def art1109p0 : Array Rule := #[
  -- (1) Outgoing privileged mail shall not be opened for inspection or any other purpose or otherwise impeded in its transmission, if it meets the following requirements:
  ⟨.ban, "Outgoing privileged mail", (.fact "if it meets the following requirements"), .no, "be opened for inspection or any other purpose or otherwise impeded in its transmission", [], (.fact "be opened for inspection or any other purpose or otherwise impeded in its transmission"), .review, 17850⟩,
  -- (a) it is addressed to a person listed in 103 CMR 481.10(1);
  ⟨.statement, "", .yes, .no, "(a) it is addressed to a person listed in 103 CMR 481.10(1);", [], (.fact "(a) it is addressed to a person listed in 103 CMR 481.10(1);"), .nonoperative, 17851⟩,
  -- (b) if the inmate acknowledges that they aree the sender of the correspondence or package, the inmate will be asked to open the correspondence or package for inspection;
  ⟨.procedure, "the inmate", (.fact "if the inmate acknowledges that they aree the sender of the correspondence or package"), .no, "be asked to open the correspondence or package for inspection", [], (.fact "be asked to open the correspondence or package for inspection"), .review, 17852⟩,
  -- (c) it has been marked by the institution to indicate to the addressee that it has not been inspected or opened;
  ⟨.statement, "", .yes, .no, "(c) it has been marked by the institution to indicate to the addressee that it has not been inspected or opened;", [], (.fact "(c) it has been marked by the institution to indicate to the addressee that it has not been inspected or opened;"), .nonoperative, 17853⟩,
  -- and (d) it successfully passes a fluoroscope examination for contraband material if mailed from a medium or maximum security level facility, or, if mailed from a minimum or prerelease security level facility, it successfully passes a fluoroscope examination for contraband material when requested by the Superintendent and approved by the Commissioner.
  ⟨.statement, "", .yes, .no, "and (d) it successfully passes a fluoroscope examination for contraband material if mailed from a medium or maximum security level facility, or, if mailed from a minimum or prerelease security level facility, it successfully passes a fluoroscope examination for contraband material when requested by the Superintendent and approved by the Commissioner.", [], (.fact "and (d) it successfully passes a fluoroscope examination for contraband material if mailed from a medium or maximum security level facility, or, if mailed from a minimum or prerelease security level facility, it successfully passes a fluoroscope examination for contraband material when requested by the Superintendent and approved by the Commissioner."), .nonoperative, 17854⟩,
  -- (2) Outgoing privileged mail that does not successfully pass a fluoroscope examination shall be processed as follows:
  ⟨.duty, "Outgoing privileged mail", (.fact "that does not successfully pass a fluoroscope examination"), .no, "be processed as follows", [], (.fact "be processed as follows"), .review, 17855⟩,
  -- (a) the inmate whose name appears on the return address shall be notified of the unsuccessful fluoroscope examination of the privileged mail;
  ⟨.duty, "the inmate", (.fact "whose name appears on the return address"), .no, "be notified of the unsuccessful fluoroscope examination of the privileged mail", [], (.fact "be notified of the unsuccessful fluoroscope examination of the privileged mail"), .review, 17856⟩,
  -- (b) if the inmate acknowledges that they are the sender of the privileged mail, the inmate will be asked to open the privileged mail for inspection;
  ⟨.procedure, "the inmate", (.fact "if the inmate acknowledges that they are the sender of the privileged mail"), .no, "be asked to open the privileged mail for inspection", [], (.fact "be asked to open the privileged mail for inspection"), .review, 17857⟩,
  -- and (c) if an inmate refuses to open such privileged mail for inspection upon request, the addressee’s permission to open and inspect the privileged mail will be sought unless circumstances require the matter to be referred to the appropriate law enforcement agency by the Superintendent (e.g., U.S.
  ⟨.procedure, "and (c) the addressee’s permission to open and inspect the privileged mail", (.fact "if an inmate refuses to open such privileged mail for inspection upon request"), (.fact "unless circumstances require the matter to be referred to the appropriate law enforcement agency by the Superintendent (e.g., U.S"), "be sought", [], (.fact "be sought"), .review, 17858⟩,
  -- Postal Service, State Police, Federal Bureau of Investigation, District Attorney) for handling as appropriate, and the Commissioner shall be notified.
  ⟨.duty, "Postal Service, State Police, Federal Bureau of Investigation, District Attorney) for handling as appropriate, and the Commissioner", .yes, .no, "be notified", [], (.fact "be notified"), .review, 17859⟩,
  -- (3) Incoming privileged mail may be required to successfully pass a fluoroscope examination for contraband material but shall not be opened by a DOC employee except in the presence of the addressee inmate.
  ⟨.permission, "Incoming privileged mail", .yes, (.fact "except in the presence of the addressee inmate"), "be required to successfully pass a fluoroscope examination for contraband material but shall not be opened by a DOC employee", [], (.fact "be required to successfully pass a fluoroscope examination for contraband material but shall not be opened by a DOC employee"), .review, 17860⟩,
  -- A Privileged Mail Logbook shall be utilized to document the inmate’s receipt of the privileged mail.
  ⟨.duty, "A Privileged Mail Logbook", .yes, .no, "be utilized to document the inmate’s receipt of the privileged mail", [], (.fact "be utilized to document the inmate’s receipt of the privileged mail"), .review, 17861⟩,
  -- The purpose of the inspection will be to receive and receipt any funds enclosed for the inmate, and/or to prevent the transmission of contraband to the inmate.
  ⟨.purpose, "The", .yes, .no, "the inspection will be to receive and receipt any funds enclosed for the inmate, and/or to prevent the transmission of contraband to the inmate", [], (.fact "the inspection will be to receive and receipt any funds enclosed for the inmate, and/or to prevent the transmission of contraband to the inmate"), .review, 17862⟩,
  -- The processing of funds, and/or contraband found in mail shall be in accordance with 103 CMR 403.00: Inmate Property and 103 CMR 481.00.
  ⟨.duty, "The processing of funds, and/or contraband found in mail", .yes, .no, "be in accordance with 103 CMR 403.00: Inmate Property and 103 CMR 481.00", [], (.fact "be in accordance with 103 CMR 403.00: Inmate Property and 103 CMR 481.00"), .review, 17863⟩,
  -- (4) In order to prevent fraudulent privileged mail from entering DOC facilities, the DOC may implement an Attorney Verification System (AVS).
  ⟨.permission, "In order to prevent fraudulent privileged mail from entering DOC facilities, the DOC", .yes, .no, "implement an Attorney Verification System (AVS)", [], (.fact "implement an Attorney Verification System (AVS)"), .review, 17864⟩,
  -- If an AVS is established, the Department shall create internal procedures, that at a minimum, consist of the following:
  ⟨.duty, "the Department", (.fact "If an AVS is established"), .no, "create internal procedures, that at a minimum, consist of the following", [], (.fact "create internal procedures, that at a minimum, consist of the following"), .review, 17865⟩,
  -- (a) Any attorney wishing to send privileged mail must attempt to participate in the AVS;
  ⟨.duty, "Any attorney wishing to send privileged mail", .yes, .no, "attempt to participate in the AVS", [], (.fact "attempt to participate in the AVS"), .review, 17866⟩,
  -- (b) Forms/applications to participate in the AVS must be completed in their entirety;
  ⟨.duty, "Forms/applications to participate in the AVS", .yes, .no, "be completed in their entirety", [], (.fact "be completed in their entirety"), .review, 17867⟩,
  -- (c) Procedures to process mail from an attorney who does not attempt to comply with the AVS, or if the Department is not able to verify the privileged mail through the AVS;
  ⟨.statement, "", .yes, .no, "(c) Procedures to process mail from an attorney who does not attempt to comply with the AVS, or if the Department is not able to verify the privileged mail through the AVS;", [], (.fact "(c) Procedures to process mail from an attorney who does not attempt to comply with the AVS, or if the Department is not able to verify the privileged mail through the AVS;"), .nonoperative, 17868⟩,
  -- (d) Incoming privileged mail may not be opened by a Department employee except in the presence of the addressee inmate and for the purpose of receiving and receipting of any funds enclosed for the inmate and/or ascertaining that its contents are free of contraband.
  ⟨.ban, "Incoming privileged mail", .yes, (.fact "except in the presence of the addressee inmate and for the purpose of receiving and receipting of any funds enclosed for the inmate and/or ascertaining that its contents are free of contraband"), "be opened by a Department employee", [], (.fact "be opened by a Department employee"), .review, 17869⟩,
  -- Privileged mail which complies with the AVS is presumed to have no contraband.
  ⟨.statement, "", .yes, .no, "Privileged mail which complies with the AVS is presumed to have no contraband.", [], (.fact "Privileged mail which complies with the AVS is presumed to have no contraband."), .nonoperative, 17870⟩,
  -- Notwithstanding the use of an AVS, the Department retains and reserves the right to employ in its discretion internal procedures including, but not limited to, the use of K-9 Units, fluoroscopes, photocopying, and field testing, to ensure that the mail is legitimate privileged correspondence, and does not include contraband, and to conduct further investigation as warranted.
  ⟨.exclusion, "the Department retains and reserves the right to employ in its discretion internal procedures including, but not limited to, the use of K-9 Units, fluoroscopes, photocopying, and field testing, to ensure", (.both (.fact "Notwithstanding the use of an AVS") (.fact "that the mail is legitimate privileged correspondence, and")), .no, "contraband, and to conduct further investigation as warranted", [], (.fact "contraband, and to conduct further investigation as warranted"), .review, 17871⟩,
  -- (e) Nothing in 103 CMR 481.11 shall prohibit the Department from developing an additional system for delivery of privileged mail through electronic mail.
  ⟨.duty, "Nothing in 103 CMR 481.11", .yes, .no, "prohibit the Department from developing an additional system for delivery of privileged mail through electronic mail", [], (.fact "prohibit the Department from developing an additional system for delivery of privileged mail through electronic mail"), .review, 17872⟩
]
def art1109 : Article := ⟨1109,"103 CMR 481.11",art1109p0⟩

-- 103 CMR 481.12 https://www.mass.gov/regulations/103-CMR-48100-inmate-mail
def art1110p0 : Array Rule := #[
  -- (1) Processing of Non-privileged Mail.
  ⟨.statement, "", .yes, .no, "(1) Processing of Non-privileged Mail.", [], (.fact "(1) Processing of Non-privileged Mail."), .nonoperative, 17873⟩,
  -- (a) All outgoing, non-privileged mail being sent from a maximum or medium security level facility shall be required to successfully pass a fluoroscope examination for contraband materials.
  ⟨.duty, "All outgoing, non-privileged mail being sent from a maximum or medium security level facility", .yes, .no, "be required to successfully pass a fluoroscope examination for contraband materials", [], (.fact "be required to successfully pass a fluoroscope examination for contraband materials"), .review, 17874⟩,
  -- All outgoing non-privileged mail being sent from a minimum or pre-release security level facility may be required to successfully pass a fluoroscope examination for contraband materials when requested by the Superintendent and approved by the Commissioner.
  ⟨.permission, "All outgoing non-privileged mail being sent from a minimum or pre-release security level facility", (.fact "when requested by the Superintendent and approved by the Commissioner"), .no, "be required to successfully pass a fluoroscope examination for contraband materials", [], (.fact "be required to successfully pass a fluoroscope examination for contraband materials"), .review, 17875⟩,
  -- The opening and inspection of outgoing non-privileged mail at all security level facilities shall be at the discretion of the Superintendent to prevent the transmission of materials and/or information which represents a threat to security, order, rehabilitation or public safety, or appears to contain material not addressed to the addressee, but rather, material intended for other parties.
  ⟨.duty, "The opening and inspection of outgoing non-privileged mail at all security level facilities", .yes, .no, "be at the discretion of the Superintendent to prevent the transmission of materials and/or information which represents a threat to security, order, rehabilitation or public safety, or appears to contain material not addressed to the addressee, but rather, material intended for other parties", [], (.fact "be at the discretion of the Superintendent to prevent the transmission of materials and/or information which represents a threat to security, order, rehabilitation or public safety, or appears to contain material not addressed to the addressee, but rather, material intended for other parties"), .review, 17876⟩,
  -- (b) All incoming non-privileged mail may be required to successfully pass a fluoroscope examination for contraband materials, and shall be opened and inspected before delivery to the inmate.
  ⟨.permission, "All incoming non-privileged mail", .yes, .no, "be required to successfully pass a fluoroscope examination for contraband materials, and shall be opened and inspected before delivery to the inmate", [], (.fact "be required to successfully pass a fluoroscope examination for contraband materials, and shall be opened and inspected before delivery to the inmate"), .review, 17877⟩,
  -- The purpose of inspection will be to receive and receipt any funds enclosed for the inmate;
  ⟨.purpose, "The", .yes, .no, "inspection will be to receive and receipt any funds enclosed for the inmate", [], (.fact "inspection will be to receive and receipt any funds enclosed for the inmate"), .review, 17878⟩,
  -- to verify and record the receipt of permitted personal property;
  ⟨.statement, "", .yes, .no, "to verify and record the receipt of permitted personal property;", [], (.fact "to verify and record the receipt of permitted personal property;"), .nonoperative, 17879⟩,
  -- and/or to prevent the transmission of contraband to the inmate.
  ⟨.statement, "", .yes, .no, "and/or to prevent the transmission of contraband to the inmate.", [], (.fact "and/or to prevent the transmission of contraband to the inmate."), .nonoperative, 17880⟩,
  -- The processing of funds, permitted personal property and contraband found in mail shall be in accordance with 103 CMR 403.00: Inmate Property.
  ⟨.duty, "The processing of funds, permitted personal property and contraband found in mail", .yes, .no, "be in accordance with 103 CMR 403.00: Inmate Property", [], (.fact "be in accordance with 103 CMR 403.00: Inmate Property"), .review, 17881⟩,
  -- (c) Notice shall be sent to the sender and the addressee, for both outgoing and incoming non-privileged mail, whenever contraband is confiscated, provided that the address is known.
  ⟨.duty, "Notice", (.fact "whenever contraband is confiscated, provided that the address is known"), .no, "be sent to the sender and the addressee, for both outgoing and incoming non-privileged mail", [], (.fact "be sent to the sender and the addressee, for both outgoing and incoming non-privileged mail"), .review, 17882⟩,
  -- Such notice shall satisfy the requirements of 103 CMR 481.15 and 481.16.
  ⟨.duty, "Such notice", .yes, .no, "satisfy the requirements of 103 CMR 481.15 and 481.16", [], (.fact "satisfy the requirements of 103 CMR 481.15 and 481.16"), .review, 17883⟩,
  -- Any money order, cash, or check(s), confiscated as contraband shall be processed pursuant to 103 CMR 403.17(2).
  ⟨.duty, "Any money order, cash, or check(s), confiscated as contraband", .yes, .no, "be processed pursuant to 103 CMR 403.17(2)", [], (.fact "be processed pursuant to 103 CMR 403.17(2)"), .review, 17884⟩,
  -- (2) Mail Monitoring of Non-privileged Mail.
  ⟨.statement, "", .yes, .no, "(2) Mail Monitoring of Non-privileged Mail.", [], (.fact "(2) Mail Monitoring of Non-privileged Mail."), .nonoperative, 17885⟩,
  -- (a) The Superintendent may authorize the reading or censoring of an individual inmate’s incoming and outgoing non-privileged mail only to prevent interference with institutional goals of security, order, discipline, or if it might facilitate, encourage or instruct in criminal activity.
  ⟨.permission, "The Superintendent", (.fact "if it might facilitate, encourage or instruct in criminal activity"), .no, "authorize the reading or censoring of an individual inmate’s incoming and outgoing non-privileged mail only to prevent interference with institutional goals of security, order, discipline, or", [], (.fact "authorize the reading or censoring of an individual inmate’s incoming and outgoing non-privileged mail only to prevent interference with institutional goals of security, order, discipline, or"), .review, 17886⟩,
  -- Authorization for reading mail shall never be based upon an employee's personal views or for retaliation against an inmate.
  ⟨.duty, "Authorization for reading mail", (.fact "upon an employee's personal views or for retaliation against an inmate"), .no, "never be based", [], (.fact "never be based"), .review, 17887⟩,
  -- (b) In circumstances where staff has received specific information that a particular inmate's mail contains information which jeopardizes institutional security in accordance with the categories listed in 103 CMR 481.13(2)(a) through (j): 1.
  ⟨.statement, "", .yes, .no, "(b) In circumstances where staff has received specific information that a particular inmate's mail contains information which jeopardizes institutional security in accordance with the categories listed in 103 CMR 481.13(2)(a) through (j): 1.", [], (.fact "(b) In circumstances where staff has received specific information that a particular inmate's mail contains information which jeopardizes institutional security in accordance with the categories listed in 103 CMR 481.13(2)(a) through (j): 1."), .nonoperative, 17888⟩,
  -- Staff shall submit a Request for Inmate Mail Monitor form via Inmate Management System (IMS) to the Superintendent, which will include a detailed explanation as to the reason for the request in accordance with 103 CMR 481.13(2) and 481.14(2).
  ⟨.duty, "Staff", .yes, .no, "submit a Request for Inmate Mail Monitor form via Inmate Management System (IMS) to the Superintendent, which will include a detailed explanation as to the reason for the request in accordance with 103 CMR 481.13(2) and 481.14(2)", [], (.fact "submit a Request for Inmate Mail Monitor form via Inmate Management System (IMS) to the Superintendent, which will include a detailed explanation as to the reason for the request in accordance with 103 CMR 481.13(2) and 481.14(2)"), .review, 17889⟩,
  -- 2. The Superintendent will approve or deny said request via IMS.
  ⟨.procedure, "2. The Superintendent", .yes, .no, "approve or deny said request via IMS", [], (.fact "approve or deny said request via IMS"), .review, 17890⟩,
  -- The mail monitor will expire 90 days from the date of approval.
  ⟨.procedure, "The mail monitor", .yes, .no, "expire 90 days from the date of approval", [], (.fact "expire 90 days from the date of approval"), .review, 17891⟩,
  -- 3. A one-time extension may be granted by the Superintendent for monitoring beyond the 90 days contingent upon a substantial belief that the initial condition under which the mail monitor was initially approved still exists.
  ⟨.permission, "3. A one-time extension", (.fact "upon a substantial belief that the initial condition under which the mail monitor was initially approved still exists"), .no, "be granted by the Superintendent for monitoring beyond the 90 days contingent", [], (.fact "be granted by the Superintendent for monitoring beyond the 90 days contingent"), .review, 17892⟩,
  -- The request for this extension will be completed via the extension tab located on the original mail monitor request form that was submitted via IMS.
  ⟨.procedure, "The request for this extension", .yes, .no, "be completed via the extension tab located on the original mail monitor request form that was submitted via IMS", [], (.fact "be completed via the extension tab located on the original mail monitor request form that was submitted via IMS"), .review, 17893⟩,
  -- 4. If additional time is requested, the Superintendent shall be prudent and exercise conservative judgment when determining the necessity to continue the mail monitor.
  ⟨.duty, "4. the Superintendent", (.both (.fact "If additional time is requested") (.fact "when determining the necessity to continue the mail monitor")), .no, "be prudent and exercise conservative judgment", [], (.fact "be prudent and exercise conservative judgment"), .review, 17894⟩,
  -- In this case, a new request via IMS will need to be initiated and approved for an additional 90 days.
  ⟨.procedure, "In this case, a new request via IMS", .yes, .no, "need to be initiated and approved for an additional 90 days", [], (.fact "need to be initiated and approved for an additional 90 days"), .review, 17895⟩,
  -- (3) Upon approval of a mail monitor by the Superintendent, the following recordkeeping and oversight will be established:
  ⟨.procedure, "the following recordkeeping and oversight", (.fact "Upon approval of a mail monitor by the Superintendent"), .no, "be established", [], (.fact "be established"), .review, 17896⟩
]
def art1110p1 : Array Rule := #[
  -- (a) An approved mail monitor should not in any way delay delivery of incoming mail to the inmate or outgoing mail to the post office.
  ⟨.procedure, "An approved mail monitor", .yes, .no, "in any way delay delivery of incoming mail to the inmate or outgoing mail to the post office", [], (.fact "in any way delay delivery of incoming mail to the inmate or outgoing mail to the post office"), .review, 17897⟩,
  -- The only exception to this time frame should be in those instances where mail is confiscated in accordance with 103 CMR 481.15 and 481.16.
  ⟨.procedure, "The only exception to this time frame", (.fact "where mail is confiscated in accordance with 103 CMR 481.15 and 481.16"), .no, "be in those instances", [], (.fact "be in those instances"), .review, 17898⟩,
  -- (b) A central file shall be established and maintained by the Inner Perimeter Security (IPS).
  ⟨.duty, "A central file", .yes, .no, "be established and maintained by the Inner Perimeter Security (IPS)", [], (.fact "be established and maintained by the Inner Perimeter Security (IPS)"), .review, 17899⟩,
  -- This file shall include copies of any mail that included information supporting the original request.
  ⟨.inclusion, "This file", .yes, .no, "copies of any mail that included information supporting the original request", [], (.fact "copies of any mail that included information supporting the original request"), .draft, 17900⟩,
  -- (c) An electronic log shall be maintained in IMS to be used whenever a staff member reads inmate mail pursuant to an approved mail monitor.
  ⟨.duty, "An electronic log", (.fact "whenever a staff member reads inmate mail pursuant to an approved mail monitor"), .no, "be maintained in IMS to be used", [], (.fact "be maintained in IMS to be used"), .review, 17901⟩,
  -- Content of the log will include, but is not limited to:
  ⟨.procedure, "Content of the log", .yes, .no, "include, but is not limited to", [], (.fact "include, but is not limited to"), .review, 17902⟩,
  -- (1) Inmate name and commitment number;
  ⟨.statement, "", .yes, .no, "(1) Inmate name and commitment number;", [], (.fact "(1) Inmate name and commitment number;"), .nonoperative, 17903⟩,
  -- (2) Name of staff reviewing mail and date reviewed;
  ⟨.statement, "", .yes, .no, "(2) Name of staff reviewing mail and date reviewed;", [], (.fact "(2) Name of staff reviewing mail and date reviewed;"), .nonoperative, 17904⟩,
  -- (3) Dates of monitor approval and expiration;
  ⟨.statement, "", .yes, .no, "(3) Dates of monitor approval and expiration;", [], (.fact "(3) Dates of monitor approval and expiration;"), .nonoperative, 17905⟩,
  -- (4) Type of mail, i.e., incoming/outgoing;
  ⟨.statement, "", .yes, .no, "(4) Type of mail, i.e., incoming/outgoing;", [], (.fact "(4) Type of mail, i.e., incoming/outgoing;"), .nonoperative, 17906⟩,
  -- (5) Name and address of sender/receiver;
  ⟨.statement, "", .yes, .no, "(5) Name and address of sender/receiver;", [], (.fact "(5) Name and address of sender/receiver;"), .nonoperative, 17907⟩,
  -- (6) Type of intelligence received;
  ⟨.statement, "", .yes, .no, "(6) Type of intelligence received;", [], (.fact "(6) Type of intelligence received;"), .nonoperative, 17908⟩,
  -- and (7) Superintendent review. (d) The electronic mail monitor log shall be reviewed by the Superintendent every 90 days and documented in the mail monitor log.
  ⟨.duty, "and (7) Superintendent review. (d) The electronic mail monitor log", .yes, .no, "be reviewed by the Superintendent every 90 days and documented in the mail monitor log", [], (.fact "be reviewed by the Superintendent every 90 days and documented in the mail monitor log"), .review, 17909⟩,
  -- (4) Photocopying of Incoming Non-privileged Inmate Mail.
  ⟨.statement, "", .yes, .no, "(4) Photocopying of Incoming Non-privileged Inmate Mail.", [], (.fact "(4) Photocopying of Incoming Non-privileged Inmate Mail."), .nonoperative, 17910⟩,
  -- (a) In the event that all incoming inmate non-privileged mail at a particular institution creates an unacceptable risk for introduction of contraband, the Commissioner may authorize that all incoming non-privileged inmate mail at that institution shall be photocopied prior to distribution to inmates, and all newly received non-privileged paper mail shall be deemed contraband unless otherwise provided for in 103 CMR 481.00.
  ⟨.permission, "the Commissioner", (.fact "In the event that all incoming inmate non-privileged mail at a particular institution creates an unacceptable risk for introduction of contraband"), (.fact "unless otherwise provided for in 103 CMR 481.00"), "authorize that all incoming non-privileged inmate mail at that institution shall be photocopied prior to distribution to inmates, and all newly received non-privileged paper mail shall be deemed contraband", [], (.fact "authorize that all incoming non-privileged inmate mail at that institution shall be photocopied prior to distribution to inmates, and all newly received non-privileged paper mail shall be deemed contraband"), .review, 17911⟩,
  -- When all incoming non-privileged inmate mail at an institution is photocopied, the Superintendent shall ensure that the following directives are followed: 1.
  ⟨.duty, "the Superintendent", (.fact "When all incoming non-privileged inmate mail at an institution is photocopied"), .no, "ensure that the following directives are followed: 1", [], (.fact "ensure that the following directives are followed: 1"), .review, 17912⟩,
  -- All inmates shall receive a photocopy of all authorized, non-privileged mail addressed to them.
  ⟨.duty, "All inmates", .yes, .no, "receive a photocopy of all authorized, non-privileged mail addressed to them", [], (.fact "receive a photocopy of all authorized, non-privileged mail addressed to them"), .draft, 17913⟩,
  -- An electronic copy of the photocopy shall be sufficient if the inmate possesses an electronic tablet which permits the inmate to read and store the mail.
  ⟨.duty, "An electronic copy of the photocopy", (.fact "if the inmate possesses an electronic tablet which permits the inmate to read and store the mail"), .no, "be sufficient", [], (.fact "be sufficient"), .review, 17914⟩,
  -- 2. All inmates shall receive a photocopy of authorized photographs mailed to them.
  ⟨.duty, "2. All inmates", .yes, .no, "receive a photocopy of authorized photographs mailed to them", [], (.fact "receive a photocopy of authorized photographs mailed to them"), .review, 17915⟩,
  -- Multiple pictures may be fitted to a standard size copy paper.
  ⟨.permission, "Multiple pictures", .yes, .no, "be fitted to a standard size copy paper", [], (.fact "be fitted to a standard size copy paper"), .review, 17916⟩,
  -- 3. In most instances, photocopies will be black/white photocopies of incoming non-privileged inmate mail.
  ⟨.procedure, "3. In most instances, photocopies", .yes, .no, "be black/white photocopies of incoming non-privileged inmate mail", [], (.fact "be black/white photocopies of incoming non-privileged inmate mail"), .review, 17917⟩,
  -- Color photocopies should be utilized for incoming non-privileged mail consisting of colored or crayon drawings, color photographs/pictures and greeting cards utilizing color.
  ⟨.procedure, "Color photocopies", .yes, .no, "be utilized for incoming non-privileged mail consisting of colored or crayon drawings, color photographs/pictures and greeting cards utilizing color", [], (.fact "be utilized for incoming non-privileged mail consisting of colored or crayon drawings, color photographs/pictures and greeting cards utilizing color"), .review, 17918⟩,
  -- Color photocopies should not be used to photocopy colored paper or envelopes, yellow lined paper, letterhead, return address labels, signatures or postmarks appearing in color.
  ⟨.procedure, "Color photocopies", .yes, .no, "be used to photocopy colored paper or envelopes, yellow lined paper, letterhead, return address labels, signatures or postmarks appearing in color", [], (.fact "be used to photocopy colored paper or envelopes, yellow lined paper, letterhead, return address labels, signatures or postmarks appearing in color"), .review, 17919⟩,
  -- 4. Photographs emanating from verifiable photo-printing companies do not need to be photocopied.
  ⟨.statement, "", .yes, .no, "4. Photographs emanating from verifiable photo-printing companies do not need to be photocopied.", [], (.fact "4. Photographs emanating from verifiable photo-printing companies do not need to be photocopied."), .nonoperative, 17920⟩
]
def art1110p2 : Array Rule := #[
  -- If the recipient inmate is housed at an institution for which the Commissioner has authorized incoming inmate non-privileged mail to be photocopied, photographs from a verifiable photo printing company may be sent directly to the institution 5 Publications sent directly from publishers, shall not be photocopied or deemed Excess Pages when sent to an institution which is authorized by the Commissioner to photocopy all incoming inmate non-privileged mail;
  ⟨.permission, "photographs from a verifiable photo printing company", (.both (.fact "If the recipient inmate is housed at an institution for which the Commissioner has authorized incoming inmate non-privileged mail to be photocopied") (.fact "when sent to an institution which is authorized by the Commissioner to photocopy all incoming inmate non-privileged mail")), .no, "be sent directly to the institution 5 Publications sent directly from publishers, shall not be photocopied or deemed Excess Pages", [], (.fact "be sent directly to the institution 5 Publications sent directly from publishers, shall not be photocopied or deemed Excess Pages"), .review, 17921⟩,
  -- however any inserts, flyers and/or advertising materials included within said Publication, as well as any correspondence from publishers which includes all envelopes, may be photocopied.
  ⟨.permission, "however any inserts, flyers and/or advertising materials included within said Publication, as well as any correspondence from publishers", (.fact "which includes all envelopes"), .no, "be photocopied", [], (.fact "be photocopied"), .review, 17922⟩,
  -- At institutions for which the Commissioner has authorized photocopying of all incoming inmate non- privileged mail, the Superintendent may provide either the original Publication, work with the sender to obtain a digital copy of the Publication, or create a single digital copy to forward to the recipient inmate electronically.
  ⟨.permission, "At institutions for", (.fact "which the Commissioner has authorized photocopying of all incoming inmate non- privileged mail, the Superintendent"), .no, "provide either the original Publication, work with the sender to obtain a digital copy of the Publication, or create a single digital copy to forward to the recipient inmate electronically", [], (.fact "provide either the original Publication, work with the sender to obtain a digital copy of the Publication, or create a single digital copy to forward to the recipient inmate electronically"), .review, 17923⟩,
  -- (b) In the Event that the Commissioner does not authorize the photocopying of non- privileged mail at an institution, the Superintendent reserves the right to authorize the photocopying of individual pieces of mail that are suspected of contraband.
  ⟨.exclusion, "", (.fact "In the Event that the Commissioner"), .no, "the photocopying of non- privileged mail at an institution, the Superintendent reserves the right to authorize the photocopying of individual pieces of mail that are suspected of contraband", [], (.fact "the photocopying of non- privileged mail at an institution, the Superintendent reserves the right to authorize the photocopying of individual pieces of mail that are suspected of contraband"), .review, 17924⟩,
  -- (c) Contraband mail shall be processed in accordance with 103 CMR 403.15(1)(b).
  ⟨.duty, "Contraband mail", .yes, .no, "be processed in accordance with 103 CMR 403.15(1)(b)", [], (.fact "be processed in accordance with 103 CMR 403.15(1)(b)"), .review, 17925⟩,
  -- Photocopies of contraband items may be made.
  ⟨.permission, "Photocopies of contraband items", .yes, .no, "be made", [], (.fact "be made"), .review, 17926⟩,
  -- An inmate shall receive notices of contraband as required by 103 CMR 403.15: Disposal of Inmate Property, by way of paper or electronic notice, or paper or electronic posting.
  ⟨.duty, "An inmate", .yes, .no, "receive notices of contraband as required by 103 CMR 403.15: Disposal of Inmate Property, by way of paper or electronic notice, or paper or electronic posting", [], (.fact "receive notices of contraband as required by 103 CMR 403.15: Disposal of Inmate Property, by way of paper or electronic notice, or paper or electronic posting"), .review, 17927⟩,
  -- The inmate may choose to have the original mail sent to a designated person at the inmate’s expense.
  ⟨.permission, "The inmate", .yes, .no, "choose to have the original mail sent to a designated person at the inmate’s expense", [], (.fact "choose to have the original mail sent to a designated person at the inmate’s expense"), .draft, 17928⟩,
  -- (d) If an inmate is transferred to a Department institution that is photocopying non-privileged inmate mail, photocopied mail and digital mail shall be transferred along with the inmate.
  ⟨.duty, "photocopied mail and digital mail", (.fact "If an inmate is transferred to a Department institution that is photocopying non-privileged inmate mail"), .no, "be transferred along with the inmate", [], (.fact "be transferred along with the inmate"), .review, 17929⟩,
  -- Any original paper mail that the inmate has within /their possession shall be deemed contraband and treated in accordance with 103 CMR 403.15: Disposal of Inmate Property, with the exception of previously authorized photographs (which the inmate may retain).
  ⟨.construction, "Any original paper mail", (.fact "that the inmate has within /their possession"), .no, "shall be deemed contraband and treated in accordance with 103 CMR 403.15: Disposal of Inmate Property, with the exception of previously authorized photographs (which the inmate may retain)", [], (.fact "shall be deemed contraband and treated in accordance with 103 CMR 403.15: Disposal of Inmate Property, with the exception of previously authorized photographs (which the inmate may retain)"), .review, 17930⟩,
  -- The inmate may request that any original paper correspondence, previously approved for cell retention, be photocopied and transferred at the Department's expense (up to the amount that the inmate is authorized to maintain in cell).
  ⟨.permission, "The inmate", .yes, .no, "request that any original paper correspondence, previously approved for cell retention, be photocopied and transferred at the Department's expense (up to the amount that the inmate is authorized to maintain in cell)", [], (.fact "request that any original paper correspondence, previously approved for cell retention, be photocopied and transferred at the Department's expense (up to the amount that the inmate is authorized to maintain in cell)"), .review, 17931⟩,
  -- (e) For inmates being transferred to another jurisdiction that does not support digital mail, the inmate may request that digital mail and/or photographs be downloaded and printed at the Department's expense in order to allow for transfer of such mail.
  ⟨.permission, "For inmates being transferred to another jurisdiction", (.fact "that does not support digital mail, the inmate"), .no, "request that digital mail and/or photographs be downloaded and printed at the Department's expense in order to allow for transfer of such mail", [], (.fact "request that digital mail and/or photographs be downloaded and printed at the Department's expense in order to allow for transfer of such mail"), .review, 17932⟩,
  -- (f) Department institutions which photocopy non-privileged mail shall ensure that the time frames set forth in 103 CMR 481.07(3) are adhered to, specifically: “Outgoing mail shall be collected from the inmates and delivered to the post office, and incoming mail shall be picked up from the post office and processed in accordance with 103 CMR 481.07(2), except when an article of mail is held pursuant to the provisions of 103 CMR 481.14 and 481.15.”
  ⟨.duty, "Department institutions", (.fact "which photocopy non-privileged mail"), (.fact "except when an article of mail is held pursuant to the provisions of 103 CMR 481.14 and 481.15.”"), "ensure that the time frames set forth in 103 CMR 481.07(3) are adhered to, specifically: “Outgoing mail shall be collected from the inmates and delivered to the post office, and incoming mail shall be picked up from the post office and processed in accordance with 103 CMR 481.07(2)", [], (.fact "ensure that the time frames set forth in 103 CMR 481.07(3) are adhered to, specifically: “Outgoing mail shall be collected from the inmates and delivered to the post office, and incoming mail shall be picked up from the post office and processed in accordance with 103 CMR 481.07(2)"), .review, 17933⟩
]
def art1110 : Article := ⟨1110,"103 CMR 481.12",(art1110p0 ++ (art1110p1 ++ art1110p2))⟩

-- 103 CMR 481.13 https://www.mass.gov/regulations/103-CMR-48100-inmate-mail
def art1111p0 : Array Rule := #[
  -- (1) Incoming Mail. 00It is the policy of the Department not to read, censor, or disapprove incoming mail, except where necessary to protect legitimate governmental interests.
  ⟨.statement, "", .yes, .no, "(1) Incoming Mail. 00It is the policy of the Department not to read, censor, or disapprove incoming mail, except where necessary to protect legitimate governmental interests.", [], (.fact "(1) Incoming Mail. 00It is the policy of the Department not to read, censor, or disapprove incoming mail, except where necessary to protect legitimate governmental interests."), .nonoperative, 17934⟩,
  -- (2) The Superintendent may authorize the reading, censoring or disapproval of incoming non-privileged mail only to prevent interference with institutional goals of security, order, discipline, or if the non-privileged mail might facilitate, encourage, or instruct in, criminal activity.
  ⟨.permission, "The Superintendent", (.fact "if the non-privileged mail might facilitate, encourage, or instruct in, criminal activity"), .no, "authorize the reading, censoring or disapproval of incoming non-privileged mail only to prevent interference with institutional goals of security, order, discipline, or", [], (.fact "authorize the reading, censoring or disapproval of incoming non-privileged mail only to prevent interference with institutional goals of security, order, discipline, or"), .review, 17935⟩,
  -- Disapproval of incoming, non-privileged mail shall not be based upon an employee's personal views about the mail.
  ⟨.ban, "Disapproval of incoming, non-privileged mail", (.fact "upon an employee's personal views about the mail"), .no, "be based", [], (.fact "be based"), .review, 17936⟩,
  -- The Deputy Superintendent or designee may disapprove receipt by an inmate of non-privileged mail, the contents of which fall as a whole or in significant part into any one of the following categories:
  ⟨.permission, "The Deputy Superintendent or designee", .yes, .no, "disapprove receipt by an inmate of non-privileged mail, the contents of which fall as a whole or in significant part into any one of the following categories", [], (.fact "disapprove receipt by an inmate of non-privileged mail, the contents of which fall as a whole or in significant part into any one of the following categories"), .review, 17937⟩,
  -- (a) The non-privileged mail contains depictions or descriptions of procedures for the construction or use of weapons, ammunition, bombs or incendiary devices;
  ⟨.statement, "", .yes, .no, "(a) The non-privileged mail contains depictions or descriptions of procedures for the construction or use of weapons, ammunition, bombs or incendiary devices;", [], (.fact "(a) The non-privileged mail contains depictions or descriptions of procedures for the construction or use of weapons, ammunition, bombs or incendiary devices;"), .nonoperative, 17938⟩,
  -- (b) The non-privileged mail contains depictions, descriptions or encouragement of methods of escape from correctional facilities, or contains blueprints, drawings or similar descriptions of any correctional institution within the Commonwealth;
  ⟨.statement, "", .yes, .no, "(b) The non-privileged mail contains depictions, descriptions or encouragement of methods of escape from correctional facilities, or contains blueprints, drawings or similar descriptions of any correctional institution within the Commonwealth;", [], (.fact "(b) The non-privileged mail contains depictions, descriptions or encouragement of methods of escape from correctional facilities, or contains blueprints, drawings or similar descriptions of any correctional institution within the Commonwealth;"), .nonoperative, 17939⟩,
  -- (c) The non-privileged mail contains depictions or descriptions of procedures for the brewing of alcoholic beverages, or the manufacture of drugs;
  ⟨.statement, "", .yes, .no, "(c) The non-privileged mail contains depictions or descriptions of procedures for the brewing of alcoholic beverages, or the manufacture of drugs;", [], (.fact "(c) The non-privileged mail contains depictions or descriptions of procedures for the brewing of alcoholic beverages, or the manufacture of drugs;"), .nonoperative, 17940⟩,
  -- (d) The non-privileged mail is written, in whole or in part, in code;
  ⟨.statement, "", .yes, .no, "(d) The non-privileged mail is written, in whole or in part, in code;", [], (.fact "(d) The non-privileged mail is written, in whole or in part, in code;"), .nonoperative, 17941⟩,
  -- (e) The non-privileged mail contains depictions, descriptions or encouragement of activities that may lead to the use of physical violence or group disruption;
  ⟨.permission, "The non-privileged mail contains depictions, descriptions or encouragement of activities", (.fact "that"), .no, "lead to the use of physical violence or group disruption", [], (.fact "lead to the use of physical violence or group disruption"), .review, 17942⟩,
  -- (f) The non-privileged mail contains encouragements or instructions in the commission of criminal activity;
  ⟨.statement, "", .yes, .no, "(f) The non-privileged mail contains encouragements or instructions in the commission of criminal activity;", [], (.fact "(f) The non-privileged mail contains encouragements or instructions in the commission of criminal activity;"), .nonoperative, 17943⟩,
  -- (g) The non-privileged mail contains sexually explicit pictorial material or material which features nudity which, by its nature or content, poses a threat to the security, good order, or discipline of the institution;
  ⟨.statement, "", .yes, .no, "(g) The non-privileged mail contains sexually explicit pictorial material or material which features nudity which, by its nature or content, poses a threat to the security, good order, or discipline of the institution;", [], (.fact "(g) The non-privileged mail contains sexually explicit pictorial material or material which features nudity which, by its nature or content, poses a threat to the security, good order, or discipline of the institution;"), .nonoperative, 17944⟩,
  -- and (h) The non-privileged mail facilitates the introduction of contraband drugs and other contraband.
  ⟨.statement, "", .yes, .no, "and (h) The non-privileged mail facilitates the introduction of contraband drugs and other contraband.", [], (.fact "and (h) The non-privileged mail facilitates the introduction of contraband drugs and other contraband."), .nonoperative, 17945⟩,
  -- (i) The non-privileged mail, including any attachments or enclosures, contains Excess Pages.
  ⟨.statement, "", .yes, .no, "(i) The non-privileged mail, including any attachments or enclosures, contains Excess Pages.", [], (.fact "(i) The non-privileged mail, including any attachments or enclosures, contains Excess Pages."), .nonoperative, 17946⟩,
  -- (3) Incoming Publications. (a) The Deputy Superintendent may reject a Publication within a reasonable time of receipt to prevent interference with institutional goals of security, order, rehabilitation, or if the Publication facilitates, encourages, and/or instructs in criminal activity.
  ⟨.permission, "Incoming Publications. (a) The Deputy Superintendent", (.fact "if the Publication facilitates, encourages, and/or instructs in criminal activity"), .no, "reject a Publication within a reasonable time of receipt to prevent interference with institutional goals of security, order, rehabilitation, or", [], (.fact "reject a Publication within a reasonable time of receipt to prevent interference with institutional goals of security, order, rehabilitation, or"), .review, 17947⟩,
  -- The Deputy Superintendent may not reject a Publication solely because its content is religious, philosophical, political, social, or because its content is unpopular or repugnant.
  ⟨.ban, "The Deputy Superintendent", .yes, .no, "reject a Publication solely because its content is religious, philosophical, political, social, or because its content is unpopular or repugnant", [], (.fact "reject a Publication solely because its content is religious, philosophical, political, social, or because its content is unpopular or repugnant"), .review, 17948⟩,
  -- Publications which may be rejected by a Deputy Superintendent include, but are not limited to, Publications which fall within one of the categories listed in 103 CMR 481.14(2)(a) through (i).
  ⟨.permission, "Publications", (.fact "which"), .no, "be rejected by a Deputy Superintendent include, but are not limited to, Publications which fall within one of the categories listed in 103 CMR 481.14(2)(a) through (i)", [], (.fact "be rejected by a Deputy Superintendent include, but are not limited to, Publications which fall within one of the categories listed in 103 CMR 481.14(2)(a) through (i)"), .review, 17949⟩,
  -- An inmate may not receive more than one copy of a particular issue of a Publication.
  ⟨.ban, "An inmate", .yes, .no, "receive more than one copy of a particular issue of a Publication", [], (.fact "receive more than one copy of a particular issue of a Publication"), .draft, 17950⟩,
  -- (b) Publications may be excluded solely because they contain sexually explicit material or feature nudity as defined in 103 CMR 481.05.
  ⟨.permission, "Publications", .yes, .no, "be excluded solely because they contain sexually explicit material or feature nudity as defined in 103 CMR 481.05", [], (.fact "be excluded solely because they contain sexually explicit material or feature nudity as defined in 103 CMR 481.05"), .review, 17951⟩,
  -- In addition, the Deputy Superintendent of the Treatment Center, with the approval of the Commissioner, may exclude additional types of material that may interfere with the treatment and rehabilitation process at that institution.
  ⟨.permission, "In addition, the Deputy Superintendent of the Treatment Center, with the approval of the Commissioner", .yes, .no, "exclude additional types of material that may interfere with the treatment and rehabilitation process at that institution", [], (.fact "exclude additional types of material that may interfere with the treatment and rehabilitation process at that institution"), .review, 17952⟩,
  -- (c) It is the Deputy Superintendent's decision as to whether or not a Publication should be excluded.
  ⟨.procedure, "It is the Deputy Superintendent's decision as to whether or not a Publication", .yes, .no, "be excluded", [], (.fact "be excluded"), .review, 17953⟩,
  -- (d) Sexually explicit material does not include material of a news or information type, or material illustrative of medical, educational, or anthropological content.
  ⟨.exclusion, "Sexually explicit material", .yes, .no, "material of a news or information type, or material illustrative of medical, educational, or anthropological content", [], (.fact "material of a news or information type, or material illustrative of medical, educational, or anthropological content"), .review, 17954⟩,
  -- (e) Deputy Superintendents may not establish an excluded list of Publications.
  ⟨.ban, "Deputy Superintendents", .yes, .no, "establish an excluded list of Publications", [], (.fact "establish an excluded list of Publications"), .draft, 17955⟩,
  -- Deputy Superintendents should review each issue of a subscription Publication prior to rejection of the issue.
  ⟨.procedure, "Deputy Superintendents", .yes, .no, "review each issue of a subscription Publication prior to rejection of the issue", [], (.fact "review each issue of a subscription Publication prior to rejection of the issue"), .review, 17956⟩,
  -- Rejection of several issues of a subscription Publication is not sufficient reason to reject the subscription in its entirety.
  ⟨.statement, "", .yes, .no, "Rejection of several issues of a subscription Publication is not sufficient reason to reject the subscription in its entirety.", [], (.fact "Rejection of several issues of a subscription Publication is not sufficient reason to reject the subscription in its entirety."), .nonoperative, 17957⟩
]
def art1111p1 : Array Rule := #[
  -- (f) Where a Publication is rejected, the procedural requirements of 103 CMR 481.15 shall be followed.
  ⟨.duty, "the procedural requirements of 103 CMR 481.15", (.fact "Where a Publication is rejected"), .no, "be followed", [], (.fact "be followed"), .review, 17958⟩,
  -- The notice required by 103 CMR 481.15 shall contain reference to the specific article(s) or material(s) considered objectionable.
  ⟨.duty, "The notice required by 103 CMR 481.15", .yes, .no, "contain reference to the specific article(s) or material(s) considered objectionable", [], (.fact "contain reference to the specific article(s) or material(s) considered objectionable"), .review, 17959⟩,
  -- (4) Any employee reading inmate incoming mail pursuant to the Superintendent's authorization shall record such action in a logbook maintained for such purpose.
  ⟨.duty, "Any employee reading inmate incoming mail pursuant to the Superintendent's authorization", .yes, .no, "record such action in a logbook maintained for such purpose", [], (.fact "record such action in a logbook maintained for such purpose"), .review, 17960⟩
]
def art1111 : Article := ⟨1111,"103 CMR 481.13",(art1111p0 ++ art1111p1)⟩

-- 103 CMR 481.14 https://www.mass.gov/regulations/103-CMR-48100-inmate-mail
def art1112p0 : Array Rule := #[
  -- It is the policy of the Massachusetts Department of Correction not to read or censor outgoing mail, except where necessary to protect legitimate governmental interests.
  ⟨.statement, "", .yes, .no, "It is the policy of the Massachusetts Department of Correction not to read or censor outgoing mail, except where necessary to protect legitimate governmental interests.", [], (.fact "It is the policy of the Massachusetts Department of Correction not to read or censor outgoing mail, except where necessary to protect legitimate governmental interests."), .nonoperative, 17961⟩,
  -- (1) The Superintendent may authorize the reading of outgoing non-privileged mail when in the Superintendent’s opinion such action is necessary to prevent the transmission of materials and/or information which represents a threat to security, order, rehabilitation or to the public safety.
  ⟨.permission, "The Superintendent", (.fact "when in the Superintendent’s opinion such action is necessary to prevent the transmission of materials and/or information which represents a threat to security, order, rehabilitation or to the public safety"), .no, "authorize the reading of outgoing non-privileged mail", [], (.fact "authorize the reading of outgoing non-privileged mail"), .review, 17962⟩,
  -- (2) For outgoing mail, such authorization may be granted when the Superintendent has received specific information that mail contains information which may jeopardize security, order, rehabilitation or the public safety.
  ⟨.permission, "For outgoing mail, such authorization", (.fact "when the Superintendent has received specific information that mail contains information which may jeopardize security, order, rehabilitation or the public safety"), .no, "be granted", [], (.fact "be granted"), .review, 17963⟩,
  -- Ordinarily, such specific information shall indicate that the contents of the outgoing non-privileged mail fall as a whole or in significant part into any one of the following categories:
  ⟨.duty, "Ordinarily, such specific information", .yes, .no, "indicate that the contents of the outgoing non-privileged mail fall as a whole or in significant part into any one of the following categories", [], (.fact "indicate that the contents of the outgoing non-privileged mail fall as a whole or in significant part into any one of the following categories"), .review, 17964⟩,
  -- (a) The non-privileged mail contains a transmittal of plans for escape or to introduce contraband into the prison;
  ⟨.statement, "", .yes, .no, "(a) The non-privileged mail contains a transmittal of plans for escape or to introduce contraband into the prison;", [], (.fact "(a) The non-privileged mail contains a transmittal of plans for escape or to introduce contraband into the prison;"), .nonoperative, 17965⟩,
  -- (b) The non-privileged mail contains plans for criminal activity or any activity which violates any Departmental or institutional rule, regulation, order or policy;
  ⟨.statement, "", .yes, .no, "(b) The non-privileged mail contains plans for criminal activity or any activity which violates any Departmental or institutional rule, regulation, order or policy;", [], (.fact "(b) The non-privileged mail contains plans for criminal activity or any activity which violates any Departmental or institutional rule, regulation, order or policy;"), .nonoperative, 17966⟩,
  -- (c) The non-privileged mail is written, in whole or in part, in code;
  ⟨.statement, "", .yes, .no, "(c) The non-privileged mail is written, in whole or in part, in code;", [], (.fact "(c) The non-privileged mail is written, in whole or in part, in code;"), .nonoperative, 17967⟩,
  -- (d) The non-privileged mail contains threatening or harassing language or material, including sexually explicit material, intended for unwilling recipients;
  ⟨.statement, "", .yes, .no, "(d) The non-privileged mail contains threatening or harassing language or material, including sexually explicit material, intended for unwilling recipients;", [], (.fact "(d) The non-privileged mail contains threatening or harassing language or material, including sexually explicit material, intended for unwilling recipients;"), .nonoperative, 17968⟩,
  -- (e) The non-privileged mail contains or appears to contain unsanitary or hazardous material (e.g. feces, insects, dirt, debris);
  ⟨.statement, "", .yes, .no, "(e) The non-privileged mail contains or appears to contain unsanitary or hazardous material (e.g. feces, insects, dirt, debris);", [], (.fact "(e) The non-privileged mail contains or appears to contain unsanitary or hazardous material (e.g. feces, insects, dirt, debris);"), .nonoperative, 17969⟩,
  -- (f) The non-privileged mail contains an extortion demand(s);
  ⟨.statement, "", .yes, .no, "(f) The non-privileged mail contains an extortion demand(s);", [], (.fact "(f) The non-privileged mail contains an extortion demand(s);"), .nonoperative, 17970⟩,
  -- (g) The non-privileged mail contains cash, drugs, jewelry or other contraband for transmittal outside the prison;
  ⟨.statement, "", .yes, .no, "(g) The non-privileged mail contains cash, drugs, jewelry or other contraband for transmittal outside the prison;", [], (.fact "(g) The non-privileged mail contains cash, drugs, jewelry or other contraband for transmittal outside the prison;"), .nonoperative, 17971⟩,
  -- (h) The non-privileged mail is addressed to a recipient who has previously requested not to receive correspondence from the inmate pursuant to 103 CMR 481.19;
  ⟨.statement, "", .yes, .no, "(h) The non-privileged mail is addressed to a recipient who has previously requested not to receive correspondence from the inmate pursuant to 103 CMR 481.19;", [], (.fact "(h) The non-privileged mail is addressed to a recipient who has previously requested not to receive correspondence from the inmate pursuant to 103 CMR 481.19;"), .nonoperative, 17972⟩,
  -- (i) The non-privileged mail has an improper or no return address;
  ⟨.statement, "", .yes, .no, "(i) The non-privileged mail has an improper or no return address;", [], (.fact "(i) The non-privileged mail has an improper or no return address;"), .nonoperative, 17973⟩,
  -- or (j) The non-privileged mail contains material not intended for the addressee, but rather, material intended for other parties.
  ⟨.statement, "", .yes, .no, "or (j) The non-privileged mail contains material not intended for the addressee, but rather, material intended for other parties.", [], (.fact "or (j) The non-privileged mail contains material not intended for the addressee, but rather, material intended for other parties."), .nonoperative, 17974⟩,
  -- Where outgoing mail is read pursuant to 103 CMR 481.14, and prohibited information is found, the mail or relevant portion thereof may be confiscated or copied in the furtherance of an investigation.
  ⟨.permission, "and prohibited information is found, the mail or relevant portion thereof", (.fact "Where outgoing mail is read pursuant to 103 CMR 481.14"), .no, "be confiscated or copied in the furtherance of an investigation", [], (.fact "be confiscated or copied in the furtherance of an investigation"), .review, 17975⟩,
  -- Notice of a confiscation shall be given to the inmate in accordance with 103 CMR 481.16.
  ⟨.duty, "Notice of a confiscation", .yes, .no, "be given to the inmate in accordance with 103 CMR 481.16", [], (.fact "be given to the inmate in accordance with 103 CMR 481.16"), .review, 17976⟩,
  -- (3) No employee may read outgoing non-privileged inmate mail, unless such reading is done in accordance with 103 CMR 481.14(1) and (2).
  ⟨.ban, "employee", .yes, (.fact "unless such reading is done in accordance with 103 CMR 481.14(1) and (2)"), "read outgoing non-privileged inmate mail", [], (.fact "read outgoing non-privileged inmate mail"), .review, 17977⟩,
  -- (4) Any employee reading inmate outgoing non-privileged mail pursuant to the Superintendent's authorization shall record such action in a log book maintained for such purpose.
  ⟨.duty, "Any employee reading inmate outgoing non-privileged mail pursuant to the Superintendent's authorization", .yes, .no, "record such action in a log book maintained for such purpose", [], (.fact "record such action in a log book maintained for such purpose"), .review, 17978⟩
]
def art1112 : Article := ⟨1112,"103 CMR 481.14",art1112p0⟩

-- 103 CMR 481.15 https://www.mass.gov/regulations/103-CMR-48100-inmate-mail
def art1113p0 : Array Rule := #[
  -- Pages (1) Incoming Non-privileged Mail.
  ⟨.statement, "", .yes, .no, "Pages (1) Incoming Non-privileged Mail.", [], (.fact "Pages (1) Incoming Non-privileged Mail."), .nonoperative, 17979⟩,
  -- When any non-privileged mail or portion thereof, addressed to an inmate, is received at the institution, but is not delivered to the inmate for any reason set forth in 103 CMR 481.13, the inmate, and the sender when identifiable, shall be promptly notified, in writing, of the following:
  ⟨.duty, "addressed to an inmate, is received at the institution, but is not delivered to the inmate for any reason set forth in 103 CMR 481.13, the inmate, and the sender", (.both (.fact "When any non-privileged mail or portion thereof") (.fact "when identifiable")), .no, "be promptly notified, in writing, of the following", [], (.fact "be promptly notified, in writing, of the following"), .review, 17980⟩,
  -- (a) the reason(s) for refusing to deliver the non-privileged mail or a portion thereof to an inmate;
  ⟨.statement, "", .yes, .no, "(a) the reason(s) for refusing to deliver the non-privileged mail or a portion thereof to an inmate;", [], (.fact "(a) the reason(s) for refusing to deliver the non-privileged mail or a portion thereof to an inmate;"), .nonoperative, 17981⟩,
  -- and (b) the fact that a written appeal may be submitted by the inmate or sender to the Superintendent.
  ⟨.permission, "and (b) the fact", (.fact "that a written appeal"), .no, "be submitted by the inmate or sender to the Superintendent", [], (.fact "be submitted by the inmate or sender to the Superintendent"), .review, 17982⟩,
  -- (2) Publications. When any Publication addressed to an inmate is received at the institution, but is not delivered to an inmate for any reason set forth in 103 CMR 481.13, the inmate, and the publisher when identifiable, shall be promptly notified, in writing, of the following:
  ⟨.duty, "Publications. but is not delivered to an inmate for any reason set forth in 103 CMR 481.13, the inmate, and the publisher", (.both (.fact "When any Publication addressed to an inmate is received at the institution") (.fact "when identifiable")), .no, "be promptly notified, in writing, of the following", [], (.fact "be promptly notified, in writing, of the following"), .review, 17983⟩,
  -- (a) the reason(s) for refusing to deliver the Publication to an inmate(s);
  ⟨.statement, "", .yes, .no, "(a) the reason(s) for refusing to deliver the Publication to an inmate(s);", [], (.fact "(a) the reason(s) for refusing to deliver the Publication to an inmate(s);"), .nonoperative, 17984⟩,
  -- and (b) the fact that a written appeal may be submitted by the inmate or publisher to the Superintendent.
  ⟨.permission, "and (b) the fact", (.fact "that a written appeal"), .no, "be submitted by the inmate or publisher to the Superintendent", [], (.fact "be submitted by the inmate or publisher to the Superintendent"), .review, 17985⟩,
  -- (3) A single notice of rejection to the publisher from a particular institution or the Department shall be sufficient where more than one inmate at the institution or within the Department receives the subscription Publication.
  ⟨.duty, "A single notice of rejection to the publisher from a particular institution or the Department", (.fact "where more than one inmate at the institution or within the Department receives the subscription Publication"), .no, "be sufficient", [], (.fact "be sufficient"), .review, 17986⟩,
  -- (4) The Deputy Superintendent may permit an inmate an opportunity to inspect, in the presence of correctional personnel, any disapproved material for purposes of filing an appeal, unless such review may provide the inmate with information of a nature which is deemed a threat or detriment to the security, good order or discipline of the institution or which might encourage or instruct in criminal activity.
  ⟨.permission, "The Deputy Superintendent", .yes, (.fact "unless such review may provide the inmate with information of a nature which is deemed a threat or detriment to the security, good order or discipline of the institution or which might encourage or instruct in criminal activity"), "permit an inmate an opportunity to inspect, in the presence of correctional personnel, any disapproved material for purposes of filing an appeal", [], (.fact "permit an inmate an opportunity to inspect, in the presence of correctional personnel, any disapproved material for purposes of filing an appeal"), .review, 17987⟩,
  -- An inmate has the right to appeal the disapproval to the Superintendent by submission of a written appeal within seven calendar days of receipt of the Disapproved Mail/Publication/Excess Pages and Contraband Notice.
  ⟨.right, "An inmate", .yes, .no, "appeal the disapproval to the Superintendent by submission of a written appeal within seven calendar days of receipt of the Disapproved Mail/Publication/Excess Pages and Contraband Notice", [⟨"within seven calendar days",.le,7,1,"calendar day"⟩], (.fact "appeal the disapproval to the Superintendent by submission of a written appeal within seven calendar days of receipt of the Disapproved Mail/Publication/Excess Pages and Contraband Notice"), .review, 17988⟩,
  -- (5) The Superintendent shall, within a reasonable time from receipt of such an appeal, make a decision and notify the inmate.
  ⟨.duty, "The Superintendent", .yes, .no, "within a reasonable time from receipt of such an appeal, make a decision and notify the inmate", [], (.fact "within a reasonable time from receipt of such an appeal, make a decision and notify the inmate"), .review, 17989⟩,
  -- (6) Where criminal activity is suspected, in addition to the foregoing procedures, the matter shall be referred to the appropriate law enforcement agency by the Superintendent (e.g., U.S.
  ⟨.duty, "in addition to the foregoing procedures, the matter", (.fact "Where criminal activity is suspected"), .no, "be referred to the appropriate law enforcement agency by the Superintendent (e.g., U.S", [], (.fact "be referred to the appropriate law enforcement agency by the Superintendent (e.g., U.S"), .review, 17990⟩,
  -- Postal Service, FBI, State Police, district attorney), and the Commissioner shall be promptly notified.
  ⟨.duty, "Postal Service, FBI, State Police, district attorney), and the Commissioner", .yes, .no, "be promptly notified", [], (.fact "be promptly notified"), .review, 17991⟩
]
def art1113 : Article := ⟨1113,"103 CMR 481.15",art1113p0⟩

-- 103 CMR 481.16 https://www.mass.gov/regulations/103-CMR-48100-inmate-mail
def art1114p0 : Array Rule := #[
  -- (1) When any mail, or a portion thereof, whether privileged or non-privileged, is not mailed either because it fails to successfully pass a fluoroscope examination or its contents fall as a whole or in significant part into any one of the categories listed in 103 CMR 481.14(2)(a) through (j), the inmate shall be promptly notified in writing of the following:
  ⟨.duty, "or a portion thereof, whether privileged or non-privileged, is not mailed either because it fails to successfully pass a fluoroscope examination or its contents fall as a whole or in significant part into any one of the categories listed in 103 CMR 481.14(2)(a) through (j), the inmate", (.fact "When any mail"), .no, "be promptly notified in writing of the following", [], (.fact "be promptly notified in writing of the following"), .review, 17992⟩,
  -- (a) the reason for the refusal; and
  ⟨.statement, "", .yes, .no, "(a) the reason for the refusal; and", [], (.fact "(a) the reason for the refusal; and"), .nonoperative, 17993⟩,
  -- (b) notice that a written appeal may be submitted by the inmate to the Superintendent or designee.
  ⟨.permission, "notice", (.fact "that a written appeal"), .no, "be submitted by the inmate to the Superintendent or designee", [], (.fact "be submitted by the inmate to the Superintendent or designee"), .review, 17994⟩,
  -- (2) The Superintendent or designee shall, within a reasonable time of the receipt of such an appeal, make a decision and notify the inmate.
  ⟨.duty, "The Superintendent or designee", .yes, .no, "within a reasonable time of the receipt of such an appeal, make a decision and notify the inmate", [], (.fact "within a reasonable time of the receipt of such an appeal, make a decision and notify the inmate"), .review, 17995⟩,
  -- (3) Where criminal activity is suspected, in addition to the foregoing procedures, the matter shall be referred to the appropriate law enforcement agency by the Superintendent (e.g., U.S.
  ⟨.duty, "in addition to the foregoing procedures, the matter", (.fact "Where criminal activity is suspected"), .no, "be referred to the appropriate law enforcement agency by the Superintendent (e.g., U.S", [], (.fact "be referred to the appropriate law enforcement agency by the Superintendent (e.g., U.S"), .review, 17996⟩,
  -- Postal Service, Federal Bureau of Investigation, State Police, District Attorney), and the Commissioner shall be notified.
  ⟨.duty, "Postal Service, Federal Bureau of Investigation, State Police, District Attorney), and the Commissioner", .yes, .no, "be notified", [], (.fact "be notified"), .review, 17997⟩
]
def art1114 : Article := ⟨1114,"103 CMR 481.16",art1114p0⟩

-- 103 CMR 481.17 https://www.mass.gov/regulations/103-CMR-48100-inmate-mail
def art1115p0 : Array Rule := #[
  -- (1) It shall be the inmate's responsibility to place their return address on the outside of all outgoing mail.
  ⟨.construction, "It", .yes, .no, "be the inmate's responsibility to place their return address on the outside of all outgoing mail", [], (.fact "be the inmate's responsibility to place their return address on the outside of all outgoing mail"), .review, 17998⟩,
  -- The return address shall include the inmate's name and the address designated by the institution for inmate non-privileged mail.
  ⟨.inclusion, "The return address", .yes, .no, "the inmate's name and the address designated by the institution for inmate non-privileged mail", [], (.fact "the inmate's name and the address designated by the institution for inmate non-privileged mail"), .review, 17999⟩,
  -- Mail without a return address, or where the inmate denies that they are the sender of outgoing non-privileged mail bearing their name, will not be forwarded to the post office.
  ⟨.procedure, "Mail without a return address, or", (.fact "where the inmate denies that they are the sender of outgoing non-privileged mail bearing their name"), .no, "not be forwarded to the post office", [], (.fact "not be forwarded to the post office"), .review, 18000⟩,
  -- (2) In addition, all outgoing mail shall be stamped on the reverse side of the envelope with language indicating that the mail is sent from a correctional institution.
  ⟨.duty, "In addition, all outgoing mail", .yes, .no, "be stamped on the reverse side of the envelope with language indicating that the mail is sent from a correctional institution", [], (.fact "be stamped on the reverse side of the envelope with language indicating that the mail is sent from a correctional institution"), .review, 18001⟩,
  -- Mail shall be stamped in blue ink only;
  ⟨.duty, "Mail", .yes, .no, "be stamped in blue ink only", [], (.fact "be stamped in blue ink only"), .review, 18002⟩,
  -- the stamp shall read as follows: "This correspondence is forwarded from a Massachusetts Correctional Institution.
  ⟨.duty, "the stamp", .yes, .no, "read as follows: \"This correspondence is forwarded from a Massachusetts Correctional Institution", [], (.fact "read as follows: \"This correspondence is forwarded from a Massachusetts Correctional Institution"), .review, 18003⟩,
  -- The contents may not have been evaluated and the Department of Correction is not responsible for the substance or content of the enclosed material.
  ⟨.ban, "The contents", .yes, .no, "have been evaluated and the Department of Correction is not responsible for the substance or content of the enclosed material", [], (.fact "have been evaluated and the Department of Correction is not responsible for the substance or content of the enclosed material"), .review, 18004⟩,
  -- If you have received unwanted correspondence from this inmate, call 1-866-684-2846 to stop future correspondence."
  ⟨.statement, "", .yes, .no, "If you have received unwanted correspondence from this inmate, call 1-866-684-2846 to stop future correspondence.\"", [], (.fact "If you have received unwanted correspondence from this inmate, call 1-866-684-2846 to stop future correspondence.\""), .nonoperative, 18005⟩
]
def art1115 : Article := ⟨1115,"103 CMR 481.17",art1115p0⟩

-- 103 CMR 481.18 https://www.mass.gov/regulations/103-CMR-48100-inmate-mail
def art1116p0 : Array Rule := #[
  -- No collect-on-delivery (COD) mail of any kind shall be sent or accepted for an inmate, except with the approval of the Superintendent or designee.
  ⟨.ban, "collect-on-delivery (COD) mail of any kind", .yes, (.fact "except with the approval of the Superintendent or designee"), "be sent or accepted for an inmate", [], (.fact "be sent or accepted for an inmate"), .review, 18006⟩
]
def art1116 : Article := ⟨1116,"103 CMR 481.18",art1116p0⟩

-- 103 CMR 481.19 https://www.mass.gov/regulations/103-CMR-48100-inmate-mail
def art1117p0 : Array Rule := #[
  -- Notwithstanding any other provisions of 103 CMR 481.00, an inmate may be prohibited by the Superintendent from corresponding with a particular person if that person, or the person's parent or legal guardian in the case of a minor, has requested in writing that such non-privileged mail from the inmate be terminated.
  ⟨.permission, "an inmate", (.both (.fact "Notwithstanding any other provisions of 103 CMR 481.00") (.fact "if that person, or the person's parent or legal guardian in the case of a minor, has requested in writing that such non-privileged mail from the inmate be terminated")), .no, "be prohibited by the Superintendent from corresponding with a particular person", [], (.fact "be prohibited by the Superintendent from corresponding with a particular person"), .review, 18007⟩,
  -- Whenever such non-privileged mail is not mailed, the inmate shall be notified.
  ⟨.duty, "the inmate", (.fact "Whenever such non-privileged mail is not mailed"), .no, "be notified", [], (.fact "be notified"), .review, 18008⟩,
  -- Such notice shall satisfy the requirements of 103 CMR 481.16
  ⟨.duty, "Such notice", .yes, .no, "satisfy the requirements of 103 CMR 481.16", [], (.fact "satisfy the requirements of 103 CMR 481.16"), .review, 18009⟩
]
def art1117 : Article := ⟨1117,"103 CMR 481.19",art1117p0⟩

-- 103 CMR 481.20 https://www.mass.gov/regulations/103-CMR-48100-inmate-mail
def art1118p0 : Array Rule := #[
  -- An inmate may be permitted to send mail to an inmate confined in any other correctional or penal institution in the Commonwealth only if the other inmate is either a member of the inmate’s immediate family or is a party in a legal action in which both inmates are parties representing themselves.
  ⟨.permission, "An inmate", (.fact "only if the other inmate is either a member of the inmate’s immediate family or is a party in a legal action in which both inmates are parties representing themselves"), .no, "be permitted to send mail to an inmate confined in any other correctional or penal institution in the Commonwealth", [], (.fact "be permitted to send mail to an inmate confined in any other correctional or penal institution in the Commonwealth"), .review, 18010⟩,
  -- The Superintendent may approve such mail in other exceptional circumstances, with particular regard to the nature of the relationship between the two inmates, and the security level of the institution.
  ⟨.permission, "The Superintendent", .yes, .no, "approve such mail in other exceptional circumstances, with particular regard to the nature of the relationship between the two inmates, and the security level of the institution", [], (.fact "approve such mail in other exceptional circumstances, with particular regard to the nature of the relationship between the two inmates, and the security level of the institution"), .review, 18011⟩,
  -- The following additional limitations apply:
  ⟨.statement, "", .yes, .no, "The following additional limitations apply:", [], (.fact "The following additional limitations apply:"), .nonoperative, 18012⟩,
  -- (1) The Superintendents at both the sending and receiving institutions must approve of the mail;
  ⟨.duty, "The Superintendents at both the sending and receiving institutions", .yes, .no, "approve of the mail", [], (.fact "approve of the mail"), .review, 18013⟩,
  -- (2) Such incoming or outgoing mail at institutions of all security levels may, for reasons of safety or security, be inspected and read by staff at either the sending and/or receiving institution pursuant to the authorization of the Commissioner or institution Superintendent in accordance with applicable guidelines and requirements set forth in 103 CMR 481.12, 481.13 and 481.14.
  ⟨.permission, "Such incoming or outgoing mail at institutions of all security levels", .yes, .no, "for reasons of safety or security, be inspected and read by staff at either the sending and/or receiving institution pursuant to the authorization of the Commissioner or institution Superintendent in accordance with applicable guidelines and requirements set forth in 103 CMR 481.12, 481.13 and 481.14", [], (.fact "for reasons of safety or security, be inspected and read by staff at either the sending and/or receiving institution pursuant to the authorization of the Commissioner or institution Superintendent in accordance with applicable guidelines and requirements set forth in 103 CMR 481.12, 481.13 and 481.14"), .review, 18014⟩,
  -- (3) When an inmate’s request to send inmate-to-inmate mail is approved by both Superintendents, a copy of the approval document(s) shall be placed in each inmate’s six-part folder, and a copy shall be maintained in the mail room of both institutions.
  ⟨.duty, "a copy of the approval document(s)", (.fact "When an inmate’s request to send inmate-to-inmate mail is approved by both Superintendents"), .no, "be placed in each inmate’s six-part folder, and a copy shall be maintained in the mail room of both institutions", [], (.fact "be placed in each inmate’s six-part folder, and a copy shall be maintained in the mail room of both institutions"), .review, 18015⟩,
  -- (4) Superintendents shall develop a logging process to show approvals and disapprovals for inmate-to-inmate mail.
  ⟨.duty, "Superintendents", .yes, .no, "develop a logging process to show approvals and disapprovals for inmate-to-inmate mail", [], (.fact "develop a logging process to show approvals and disapprovals for inmate-to-inmate mail"), .review, 18016⟩,
  -- Approved inmate-to-inmate non-privileged mail shall be reviewed every 90 days.
  ⟨.duty, "Approved inmate-to-inmate non-privileged mail", .yes, .no, "be reviewed every 90 days", [], (.fact "be reviewed every 90 days"), .review, 18017⟩,
  -- (5) The prohibition on inmate-to-inmate mail applies only to Department of Correction inmates incarcerated in a Department of Correction or county facility in Massachusetts.
  ⟨.statement, "", .yes, .no, "(5) The prohibition on inmate-to-inmate mail applies only to Department of Correction inmates incarcerated in a Department of Correction or county facility in Massachusetts.", [], (.fact "(5) The prohibition on inmate-to-inmate mail applies only to Department of Correction inmates incarcerated in a Department of Correction or county facility in Massachusetts."), .nonoperative, 18018⟩
]
def art1118 : Article := ⟨1118,"103 CMR 481.20",art1118p0⟩

-- 103 CMR 481.21 https://www.mass.gov/regulations/103-CMR-48100-inmate-mail
def art1119p0 : Array Rule := #[
  -- (1) Mail received for an inmate who has been transferred or released from the institution where the mail is received shall be forwarded promptly, whenever possible, or returned to the sender.
  ⟨.duty, "Mail received for an inmate", (.both (.fact "where the mail is received") (.both (.fact "whenever possible, or returned to the sender") (.fact "who has been transferred or released from the institution"))), .no, "be forwarded promptly", [], (.fact "be forwarded promptly"), .review, 18019⟩,
  -- (2) Change of address cards shall be readily available at each institution for issue to inmates, upon request, who are scheduled for transfer or release from the institution.
  ⟨.duty, "Change of address cards", (.fact "upon request, who are scheduled for transfer or release from the institution"), .no, "be readily available at each institution for issue to inmates", [], (.fact "be readily available at each institution for issue to inmates"), .review, 18020⟩,
  -- Inmates shall be responsible for notifying their correspondents and the publishers of their subscriptions of any change of address.
  ⟨.duty, "Inmates", .yes, .no, "be responsible for notifying their correspondents and the publishers of their subscriptions of any change of address", [], (.fact "be responsible for notifying their correspondents and the publishers of their subscriptions of any change of address"), .review, 18021⟩,
  -- (3) Mail for inmates who are on escape status shall have their mail marked "Return to Sender" and returned to the post office.
  ⟨.duty, "Mail for inmates", (.fact "who are on escape status"), .no, "have their mail marked \"Return to Sender\" and returned to the post office", [], (.fact "have their mail marked \"Return to Sender\" and returned to the post office"), .review, 18022⟩,
  -- Where appropriate, return may be delayed until such time as appropriate law enforcement officials are notified.
  ⟨.permission, "return", (.fact "Where appropriate"), .no, "be delayed until such time as appropriate law enforcement officials are notified", [], (.fact "be delayed until such time as appropriate law enforcement officials are notified"), .review, 18023⟩
]
def art1119 : Article := ⟨1119,"103 CMR 481.21",art1119p0⟩

-- 103 CMR 481.22 https://www.mass.gov/regulations/103-CMR-48100-inmate-mail
def art1120p0 : Array Rule := #[
  -- Time limits set forth in 103 CMR 481.15 and 481.16 are directory and may be modified by the Superintendent or the Commissioner, under appropriate circumstances.
  ⟨.permission, "Time limits set forth in 103 CMR 481.15 and 481.16 are directory and", .yes, .no, "be modified by the Superintendent or the Commissioner, under appropriate circumstances", [], (.fact "be modified by the Superintendent or the Commissioner, under appropriate circumstances"), .review, 18024⟩
]
def art1120 : Article := ⟨1120,"103 CMR 481.22",art1120p0⟩

-- 103 CMR 481.23 https://www.mass.gov/regulations/103-CMR-48100-inmate-mail
def art1121p0 : Array Rule := #[
  -- Whenever in the opinion of the Commissioner, Deputy Commissioner or the Superintendent of a state correctional institution, an emergency exists which requires suspension of all or part of 103 CMR 481.00, they may order such suspension, except that any such suspension lasting beyond 48 hours must be authorized by the Commissioner.
  ⟨.permission, "Deputy Commissioner or the Superintendent of a state correctional institution, an emergency exists", (.both (.fact "Whenever in the opinion of the Commissioner") (.fact "which requires suspension of all or part of 103 CMR 481.00, they")), (.fact "except that any such suspension lasting beyond 48 hours must be authorized by the Commissioner"), "order such suspension", [], (.fact "order such suspension"), .review, 18025⟩
]
def art1121 : Article := ⟨1121,"103 CMR 481.23",art1121p0⟩

-- 103 CMR 481.24 https://www.mass.gov/regulations/103-CMR-48100-inmate-mail
def art1122p0 : Array Rule := #[
  -- The Superintendent of each institution shall be responsible for implementing and monitoring 103 CMR 481.00.
  ⟨.duty, "The Superintendent of each institution", .yes, .no, "be responsible for implementing and monitoring 103 CMR 481.00", [], (.fact "be responsible for implementing and monitoring 103 CMR 481.00"), .review, 18026⟩
]
def art1122 : Article := ⟨1122,"103 CMR 481.24",art1122p0⟩

-- 103 CMR 481.25 https://www.mass.gov/regulations/103-CMR-48100-inmate-mail
def art1123p0 : Array Rule := #[
  -- 103 CMR 481.00 shall be reviewed at least annually by the Commissioner or a designee.
  ⟨.duty, "103 CMR 481.00", .yes, .no, "be reviewed at least annually by the Commissioner or a designee", [], (.fact "be reviewed at least annually by the Commissioner or a designee"), .review, 18027⟩,
  -- The party or parties conducting the review shall develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner's written approval and shall become effective pursuant to applicable law.
  ⟨.duty, "The party or parties conducting the review", .yes, .no, "develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner's written approval and shall become effective pursuant to applicable law", [], (.fact "develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner's written approval and shall become effective pursuant to applicable law"), .review, 18028⟩
]
def art1123 : Article := ⟨1123,"103 CMR 481.25",art1123p0⟩

-- 103 CMR 481.26 https://www.mass.gov/regulations/103-CMR-48100-inmate-mail
def art1124p0 : Array Rule := #[
  -- If any article, section, subsection, sentence, clause or phrase of 103 CMR 481.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decision shall not affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 481.00.
  ⟨.ban, "section, subsection, sentence, clause or phrase of 103 CMR 481.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decision", (.fact "If any article"), .no, "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 481.00", [], (.fact "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 481.00"), .review, 18029⟩,
  -- REGULATORY AUTHORITY 103 CMR 481.00: M.G.L. c. 124, § 1(b), 1(c), 1(q), and M.G.L. c. 127, § 87.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 481.00: M.G.L. c. 124, § 1(b), 1(c), 1(q), and M.G.L. c. 127, § 87.", [], (.fact "REGULATORY AUTHORITY 103 CMR 481.00: M.G.L. c. 124, § 1(b), 1(c), 1(q), and M.G.L. c. 127, § 87."), .nonoperative, 18030⟩
]
def art1124 : Article := ⟨1124,"103 CMR 481.26",art1124p0⟩

-- 103 CMR 482.01 https://www.mass.gov/regulations/103-CMR-48200-telephone-access-and-use
def art1125p0 : Array Rule := #[
  -- The purpose of 103 CMR 482.00 is to establish Department procedures regarding access to, use of, and the monitoring and/or recording of, inmate telephones and telephone calls.
  ⟨.purpose, "The", .yes, .no, "103 CMR 482.00 is to establish Department procedures regarding access to, use of, and the monitoring and/or recording of, inmate telephones and telephone calls", [], (.fact "103 CMR 482.00 is to establish Department procedures regarding access to, use of, and the monitoring and/or recording of, inmate telephones and telephone calls"), .review, 18031⟩,
  -- Inmates shall have access to reasonably priced telephone services.
  ⟨.duty, "Inmates", .yes, .no, "have access to reasonably priced telephone services", [], (.fact "have access to reasonably priced telephone services"), .draft, 18032⟩,
  -- Contracts for services shall provide the broadest range of calling options consistent with the requirements of sound correctional management and comply with all applicable state and federal rules and regulations.
  ⟨.duty, "Contracts for services", .yes, .no, "provide the broadest range of calling options consistent with the requirements of sound correctional management and comply with all applicable state and federal rules and regulations", [], (.fact "provide the broadest range of calling options consistent with the requirements of sound correctional management and comply with all applicable state and federal rules and regulations"), .review, 18033⟩,
  -- 103 CMR 482.00 is not intended to confer any procedural or substantive rights or any private cause of action not otherwise granted by state or federal law.
  ⟨.statement, "", .yes, .no, "103 CMR 482.00 is not intended to confer any procedural or substantive rights or any private cause of action not otherwise granted by state or federal law.", [], (.fact "103 CMR 482.00 is not intended to confer any procedural or substantive rights or any private cause of action not otherwise granted by state or federal law."), .nonoperative, 18034⟩
]
def art1125 : Article := ⟨1125,"103 CMR 482.01",art1125p0⟩

-- 103 CMR 482.02 https://www.mass.gov/regulations/103-CMR-48200-telephone-access-and-use
def art1126p0 : Array Rule := #[
  -- 103 CMR 482.00 cancels all previous Departmental and institutional policy statements, bulletins, directives, orders, notices, rules and regulations regarding inmate telephone calls, as well as inmate telephone access and use, which are inconsistent with 103 CMR 482.00.
  ⟨.repeal, "103 CMR 482.00", .yes, .no, "all previous Departmental and institutional policy statements, bulletins, directives, orders, notices, rules and regulations regarding inmate telephone calls, as well as inmate telephone access and use, which are inconsistent with 103 CMR 482.00", [], (.fact "all previous Departmental and institutional policy statements, bulletins, directives, orders, notices, rules and regulations regarding inmate telephone calls, as well as inmate telephone access and use, which are inconsistent with 103 CMR 482.00"), .review, 18035⟩
]
def art1126 : Article := ⟨1126,"103 CMR 482.02",art1126p0⟩

-- 103 CMR 482.03 https://www.mass.gov/regulations/103-CMR-48200-telephone-access-and-use
def art1127p0 : Array Rule := #[
  -- 103 CMR 482.00 is applicable to all inmates in all Department institutions and facilities.
  ⟨.scope, "103 CMR 482.00", .yes, .no, "to all inmates in all Department institutions and facilities", [], (.fact "to all inmates in all Department institutions and facilities"), .review, 18036⟩
]
def art1127 : Article := ⟨1127,"103 CMR 482.03",art1127p0⟩

-- 103 CMR 482.04 https://www.mass.gov/regulations/103-CMR-48200-telephone-access-and-use
def art1128p0 : Array Rule := #[
  -- 103 CMR 482.00 shall be maintained in the central policy file of the Department and shall be accessible to all Department employees.
  ⟨.duty, "103 CMR 482.00", .yes, .no, "be maintained in the central policy file of the Department and shall be accessible to all Department employees", [], (.both (.fact "be maintained in the central policy file of the Department") (.fact "be accessible to all Department employees")), .review, 18037⟩,
  -- A copy of 103 CMR 482.00 shall also be maintained in each Superintendent's Central Policy File and at each inmate library.
  ⟨.duty, "A copy of 103 CMR 482.00", .yes, .no, "also be maintained in each Superintendent's Central Policy File and at each inmate library", [], (.fact "also be maintained in each Superintendent's Central Policy File and at each inmate library"), .review, 18038⟩
]
def art1128 : Article := ⟨1128,"103 CMR 482.04",art1128p0⟩

-- 103 CMR 482.05 https://www.mass.gov/regulations/103-CMR-48200-telephone-access-and-use
def art1129p0 : Array Rule := #[
  -- Call Detail. Information concerning a telephone number called, including, but not limited to, the PIN of the caller, the number called, the duration of the call, the detection of three-way switching, and the date and time of the call.
  ⟨.statement, "", .yes, .no, "Call Detail. Information concerning a telephone number called, including, but not limited to, the PIN of the caller, the number called, the duration of the call, the detection of three-way switching, and the date and time of the call.", [], (.fact "Call Detail. Information concerning a telephone number called, including, but not limited to, the PIN of the caller, the number called, the duration of the call, the detection of three-way switching, and the date and time of the call."), .nonoperative, 18039⟩,
  -- Commissioner. The chief executive officer of the Department of Correction.
  ⟨.definition, "Commissioner", .yes, .no, "The chief executive officer of the Department of Correction", [], (.fact "The chief executive officer of the Department of Correction"), .review, 18040⟩,
  -- Consular Officer/Consul. A citizen of a foreign country employed by a foreign government and authorized to provide assistance on behalf of that government to that government’s citizens in a foreign country.
  ⟨.definition, "Consular Officer/Consul", .yes, .no, "A citizen of a foreign country employed by a foreign government and authorized to provide assistance on behalf of that government to that government’s citizens in a foreign country", [], (.fact "A citizen of a foreign country employed by a foreign government and authorized to provide assistance on behalf of that government to that government’s citizens in a foreign country"), .review, 18041⟩,
  -- Department. Department of Correction.
  ⟨.statement, "", .yes, .no, "Department. Department of Correction.", [], (.fact "Department. Department of Correction."), .nonoperative, 18042⟩,
  -- Diplomat. An official of a foreign government assigned to an embassy in Washington, D.C. Diplomats may also perform consular functions and should be treated the same as a consular officer.
  ⟨.permission, "Diplomat. An official of a foreign government assigned to an embassy in Washington, D.C. Diplomats", .yes, .no, "also perform consular functions and should be treated the same as a consular officer", [], (.fact "also perform consular functions and should be treated the same as a consular officer"), .review, 18043⟩,
  -- (MA REG. # 1338, Dated 5-5-17) Foreign National.
  ⟨.statement, "", .yes, .no, "(MA REG. # 1338, Dated 5-5-17) Foreign National.", [], (.fact "(MA REG. # 1338, Dated 5-5-17) Foreign National."), .nonoperative, 18044⟩,
  -- Any person who is not a U.S. citizen, including resident aliens who have a resident alien registration card.
  ⟨.statement, "", .yes, .no, "Any person who is not a U.S. citizen, including resident aliens who have a resident alien registration card.", [], (.fact "Any person who is not a U.S. citizen, including resident aliens who have a resident alien registration card."), .nonoperative, 18045⟩,
  -- Global Access Number. A telephone number, designated by the Deputy Commissioner of the Prison Division, and available for use by all inmates housed within the Department of Correction.
  ⟨.definition, "Global Access Number", .yes, .no, "A telephone number, designated by the Deputy Commissioner of the Prison Division, and available for use by all inmates housed within the Department of Correction", [], (.fact "A telephone number, designated by the Deputy Commissioner of the Prison Division, and available for use by all inmates housed within the Department of Correction"), .review, 18046⟩,
  -- Inmate Telephones. Telephones designated for the exclusive use of inmates.
  ⟨.statement, "", .yes, .no, "Inmate Telephones. Telephones designated for the exclusive use of inmates.", [], (.fact "Inmate Telephones. Telephones designated for the exclusive use of inmates."), .nonoperative, 18047⟩,
  -- PIN Number. An authorized personal identification number (PIN) assigned to each inmate for use with inmate telephones.
  ⟨.definition, "PIN Number", .yes, .no, "An authorized personal identification number (PIN) assigned to each inmate for use with inmate telephones", [], (.fact "An authorized personal identification number (PIN) assigned to each inmate for use with inmate telephones"), .review, 18048⟩,
  -- Special Status Inmates. Inmates, detainees and/or civil commitments held with special, specific conditions of custody, which statuses include, but are not limited to, disciplinary detention, administrative segregation, protective custody/special housing unit, a Departmental disciplinary unit, or inmates on awaiting action status.
  ⟨.inclusion, "Special Status Inmates. Inmates, detainees and/or civil commitments held with special, specific conditions of custody", (.fact "which statuses"), .no, "but are not limited to, disciplinary detention, administrative segregation, protective custody/special housing unit, a Departmental disciplinary unit, or inmates on awaiting action status", [], (.fact "but are not limited to, disciplinary detention, administrative segregation, protective custody/special housing unit, a Departmental disciplinary unit, or inmates on awaiting action status"), .review, 18049⟩,
  -- Said inmates may be housed in general population, depending on the custody conditions under which he or she is being held.
  ⟨.permission, "Said inmates", .yes, .no, "be housed in general population, depending on the custody conditions under which he or she is being held", [], (.fact "be housed in general population, depending on the custody conditions under which he or she is being held"), .review, 18050⟩,
  -- Superintendent. The chief administrative officer of a correctional institution.
  ⟨.definition, "Superintendent", .yes, .no, "The chief administrative officer of a correctional institution", [], (.fact "The chief administrative officer of a correctional institution"), .review, 18051⟩,
  -- Telephone Monitoring. The monitoring and/or recording of telephone conversations of an inmate.
  ⟨.definition, "Telephone Monitoring", .yes, .no, "The monitoring and/or recording of telephone conversations of an inmate", [], (.fact "The monitoring and/or recording of telephone conversations of an inmate"), .review, 18052⟩
]
def art1129 : Article := ⟨1129,"103 CMR 482.05",art1129p0⟩

-- 103 CMR 482.06 https://www.mass.gov/regulations/103-CMR-48200-telephone-access-and-use
def art1130p0 : Array Rule := #[
  -- (1) General. Each Superintendent shall develop procedures to insure that inmates have access to telephones.
  ⟨.duty, "General. Each Superintendent", .yes, .no, "develop procedures to insure that inmates have access to telephones", [], (.fact "develop procedures to insure that inmates have access to telephones"), .review, 18053⟩,
  -- Access should be regulated in such a manner as to provide for the orderly and safe use of telephones by inmates.
  ⟨.procedure, "Access", .yes, .no, "be regulated in such a manner as to provide for the orderly and safe use of telephones by inmates", [], (.fact "be regulated in such a manner as to provide for the orderly and safe use of telephones by inmates"), .review, 18054⟩,
  -- (2) Inmate Telephone Use. Each Superintendent shall make arrangements to have an adequate number of inmate telephones available for inmate use.
  ⟨.duty, "Inmate Telephone Use. Each Superintendent", .yes, .no, "make arrangements to have an adequate number of inmate telephones available for inmate use", [], (.fact "make arrangements to have an adequate number of inmate telephones available for inmate use"), .review, 18055⟩,
  -- Institution business telephones shall not be used for inmate telephone contact except in emergency or unusual situations (e.g., seriously ill family member or oral arguments for Court hearings) and then only with the permission of the Superintendent or a designee.
  ⟨.ban, "Institution business telephones", .yes, (.fact "except in emergency or unusual situations (e.g., seriously ill family member or oral arguments for Court hearings) and then only with the permission of the Superintendent or a designee"), "be used for inmate telephone contact", [], (.fact "be used for inmate telephone contact"), .review, 18056⟩,
  -- Outgoing telephone calls only shall be allowed, subject to the conditions authorized by 103 CMR 482.00.
  ⟨.duty, "Outgoing telephone calls only", (.fact "subject to the conditions authorized by 103 CMR 482.00"), .no, "be allowed", [], (.fact "be allowed"), .review, 18057⟩,
  -- (3) Inmate Telephone Restrictions.
  ⟨.statement, "", .yes, .no, "(3) Inmate Telephone Restrictions.", [], (.fact "(3) Inmate Telephone Restrictions."), .nonoperative, 18058⟩,
  -- (a) Inmate telephone calls shall be placed as either a collect call or a pre-paid debit call, all utilizing an automated operator.
  ⟨.duty, "Inmate telephone calls", .yes, .no, "be placed as either a collect call or a pre-paid debit call, all utilizing an automated operator", [], (.fact "be placed as either a collect call or a pre-paid debit call, all utilizing an automated operator"), .review, 18059⟩,
  -- A transfer of money from personal funds to a debit phone account must be done prior to making debit calls.
  ⟨.duty, "A transfer of money from personal funds to a debit phone account", .yes, .no, "be done prior to making debit calls", [], (.fact "be done prior to making debit calls"), .review, 18060⟩,
  -- All international calls shall be debit calls.
  ⟨.duty, "All international calls", .yes, .no, "be debit calls", [], (.fact "be debit calls"), .review, 18061⟩,
  -- (b) Direct dialed calls, three way or conference calling and calls to 411, 800, 900, 550, 976 or other multiple long distance carriers are prohibited, except upon the approval of the Commissioner.
  ⟨.ban, "Direct dialed calls, three way or conference calling and calls to 411, 800, 900, 550, 976 or other multiple long distance carriers", .yes, .no, "except upon the approval of the Commissioner", [], (.fact "except upon the approval of the Commissioner"), .review, 18062⟩,
  -- (c) Inmates may be allowed a total of 15 telephone numbers authorized for use in conjunction with the inmate’s PIN.
  ⟨.permission, "Inmates", .yes, .no, "be allowed a total of 15 telephone numbers authorized for use in conjunction with the inmate’s PIN", [], (.fact "be allowed a total of 15 telephone numbers authorized for use in conjunction with the inmate’s PIN"), .review, 18063⟩,
  -- Five of these numbers shall be reserved for attorney telephone numbers.
  ⟨.duty, "Five of these numbers", .yes, .no, "be reserved for attorney telephone numbers", [], (.fact "be reserved for attorney telephone numbers"), .review, 18064⟩,
  -- (d) All inmate telephone calls, except calls to pre-authorized attorney telephone numbers, a foreign national’s pre-authorized telephone number for his or her consular officer or diplomat, pre-authorized clergy telephone numbers and pre-authorized licensed psychologist, social worker and/or mental health professional telephone numbers are subject to telephone monitoring.
  ⟨.scope, "All inmate telephone calls, a foreign national’s pre-authorized telephone number for his or her consular officer or diplomat, pre-authorized clergy telephone numbers and pre-authorized licensed psychologist, social worker and/or mental health professional telephone numbers", .yes, (.fact "except calls to pre-authorized attorney telephone numbers"), "telephone monitoring", [], (.fact "telephone monitoring"), .review, 18065⟩,
  -- (e) All inmate telephone calls are subject to duration limits, or other restrictions such as authorized calling hours as determined by procedures developed by the Superintendent of each institution.
  ⟨.scope, "All inmate telephone calls", .yes, .no, "duration limits, or other restrictions such as authorized calling hours as determined by procedures developed by the Superintendent of each institution", [], (.fact "duration limits, or other restrictions such as authorized calling hours as determined by procedures developed by the Superintendent of each institution"), .review, 18066⟩,
  -- (f) All inmate telephone calls require positive call acceptance by the called party prior to the call being connected.
  ⟨.statement, "", .yes, .no, "(f) All inmate telephone calls require positive call acceptance by the called party prior to the call being connected.", [], (.fact "(f) All inmate telephone calls require positive call acceptance by the called party prior to the call being connected."), .nonoperative, 18067⟩,
  -- Passive acceptance of inmate calls may be allowed with the approval of the Deputy Commissioner of the Prison Division, Director of Administrative Services, or Superintendent.
  ⟨.permission, "Passive acceptance of inmate calls", .yes, .no, "be allowed with the approval of the Deputy Commissioner of the Prison Division, Director of Administrative Services, or Superintendent", [], (.fact "be allowed with the approval of the Deputy Commissioner of the Prison Division, Director of Administrative Services, or Superintendent"), .review, 18068⟩,
  -- The telephone system shall use a pre-recorded name to announce who the call is from.
  ⟨.duty, "The telephone system", .yes, .no, "use a pre-recorded name to announce who the call is from", [], (.fact "use a pre-recorded name to announce who the call is from"), .draft, 18069⟩,
  -- (g) All inmate telephone calls to the North American Dialing Plan shall contain a pre­ recorded announcement identifying that the collect call is originating from an inmate at a Massachusetts Department of Correction (institution) shall indicate that the call is subject to being recorded, and shall indicate that any attempt to access a three-party line or conference call will cause the system to immediately disconnect the call.
  ⟨.duty, "All inmate telephone calls to the North American Dialing Plan", (.fact "subject to being recorded, and shall indicate that any attempt to access a three-party line or conference call will cause the system to immediately disconnect the call"), .no, "contain a pre­ recorded announcement identifying that the collect call is originating from an inmate at a Massachusetts Department of Correction (institution) shall indicate that the call is", [], (.fact "contain a pre­ recorded announcement identifying that the collect call is originating from an inmate at a Massachusetts Department of Correction (institution) shall indicate that the call is"), .review, 18070⟩,
  -- This announcement may be played at various intervals during all telephone calls subject to monitoring and/or recording.
  ⟨.permission, "This announcement", (.fact "subject to monitoring and/or recording"), .no, "be played at various intervals during all telephone calls", [], (.fact "be played at various intervals during all telephone calls"), .review, 18071⟩,
  -- (h) An inmate’s telephone privileges, with the exception of attorney telephone calls or a foreign national’s call to his or her consular officer or diplomat, may be suspended or curtailed pending either disciplinary action, administrative action, or as part of a disciplinary sanction.
  ⟨.permission, "An inmate’s telephone privileges, with the exception of attorney telephone calls or a foreign national’s call to his or her consular officer or diplomat", .yes, .no, "be suspended or curtailed pending either disciplinary action, administrative action, or as part of a disciplinary sanction", [], (.fact "be suspended or curtailed pending either disciplinary action, administrative action, or as part of a disciplinary sanction"), .review, 18072⟩,
  -- (4) Suspension of Inmate Telephone Use.
  ⟨.statement, "", .yes, .no, "(4) Suspension of Inmate Telephone Use.", [], (.fact "(4) Suspension of Inmate Telephone Use."), .nonoperative, 18073⟩,
  -- A Superintendent or a designee may suspend telephone usage by the inmate population on an emergency basis when, in the Superintendent's opinion, telephone use by the entire inmate population presents a threat to the institution's security.
  ⟨.permission, "A Superintendent or a designee", (.fact "when, in the Superintendent's opinion, telephone use by the entire inmate population presents a threat to the institution's security"), .no, "suspend telephone usage by the inmate population on an emergency basis", [], (.fact "suspend telephone usage by the inmate population on an emergency basis"), .draft, 18074⟩,
  -- After 24 hours, the Superintendent or designee, if necessary, shall authorize a continuation of the suspension of telephone use, to be reviewed every 24 hours thereafter and reauthorized as necessary.
  ⟨.duty, "the Superintendent or designee", (.both (.fact "After 24 hours") (.fact "if necessary")), .no, "authorize a continuation of the suspension of telephone use, to be reviewed every 24 hours thereafter and reauthorized as necessary", [], (.fact "authorize a continuation of the suspension of telephone use, to be reviewed every 24 hours thereafter and reauthorized as necessary"), .review, 18075⟩,
  -- (5) International Debit Calling. Inmates shall be allowed to call five international numbers in addition to the ten personal numbers that can be called collect/debit.
  ⟨.duty, "International Debit Calling. Inmates", .yes, .no, "be allowed to call five international numbers in addition to the ten personal numbers that can be called collect/debit", [], (.fact "be allowed to call five international numbers in addition to the ten personal numbers that can be called collect/debit"), .review, 18076⟩
]
def art1130p1 : Array Rule := #[
  -- International debit calling is permitted to areas where North American Dialing Plan collect calls cannot be completed.
  ⟨.ban, "International debit calling is permitted to areas", (.fact "where North American Dialing Plan collect calls"), .no, "be completed", [], (.fact "be completed"), .review, 18077⟩,
  -- Prior to placing any international calls, the inmate must complete an Inmate International Debit Request Form to transfer money from his/her personal account to a debit account for the purpose of placing an international telephone call.
  ⟨.duty, "Prior to placing any international calls, the inmate", .yes, .no, "complete an Inmate International Debit Request Form to transfer money from his/her personal account to a debit account for the purpose of placing an international telephone call", [], (.fact "complete an Inmate International Debit Request Form to transfer money from his/her personal account to a debit account for the purpose of placing an international telephone call"), .draft, 18078⟩,
  -- The inmate is responsible to pay for the call prior to the call being completed.
  ⟨.statement, "", .yes, .no, "The inmate is responsible to pay for the call prior to the call being completed.", [], (.fact "The inmate is responsible to pay for the call prior to the call being completed."), .nonoperative, 18079⟩,
  -- (6) Commissions. All Commissions received that are derived from inmate calling shall be returned to the General Fund of the Commonwealth.
  ⟨.duty, "Commissions. All Commissions received", (.fact "that are derived from inmate calling"), .no, "be returned to the General Fund of the Commonwealth", [], (.fact "be returned to the General Fund of the Commonwealth"), .review, 18080⟩,
  -- This shall be done on a monthly basis by the Director of Administrative Services.
  ⟨.duty, "This", .yes, .no, "be done on a monthly basis by the Director of Administrative Services", [], (.fact "be done on a monthly basis by the Director of Administrative Services"), .review, 18081⟩,
  -- (7) Reports detailing all receipts and expenditures of inmate telephone commissions shall be kept on file by the Director of Administrative Services.
  ⟨.duty, "Reports detailing all receipts and expenditures of inmate telephone commissions", .yes, .no, "be kept on file by the Director of Administrative Services", [], (.fact "be kept on file by the Director of Administrative Services"), .review, 18082⟩
]
def art1130 : Article := ⟨1130,"103 CMR 482.06",(art1130p0 ++ art1130p1)⟩

-- 103 CMR 482.07 https://www.mass.gov/regulations/103-CMR-48200-telephone-access-and-use
def art1131p0 : Array Rule := #[
  -- Pre-aproved Ordained Clergymen Contact, and Licensed Psychologist, Social Worker, and/or Mental Health and Human Service Professionals Contact
  ⟨.statement, "", .yes, .no, "Pre-aproved Ordained Clergymen Contact, and Licensed Psychologist, Social Worker, and/or Mental Health and Human Service Professionals Contact", [], (.fact "Pre-aproved Ordained Clergymen Contact, and Licensed Psychologist, Social Worker, and/or Mental Health and Human Service Professionals Contact"), .nonoperative, 18083⟩,
  -- (1) Telephone calls to pre-authorized attorney, consular officer/diplomat numbers, or the Global Access numbers, shall not be suspended or curtailed except in accordance with 103 CMR 482.06(4) or 482.08.
  ⟨.ban, "Telephone calls to pre-authorized attorney, consular officer/diplomat numbers, or the Global Access numbers", .yes, (.fact "except in accordance with 103 CMR 482.06(4) or 482.08"), "be suspended or curtailed", [], (.fact "be suspended or curtailed"), .review, 18084⟩,
  -- Telephone calls to pre-authorized attorney numbers, consular officer/ diplomat numbers, or the Global Access numbers, shall not be subject to telephone monitoring or recording.
  ⟨.ban, "Telephone calls to pre-authorized attorney numbers, consular officer/ diplomat numbers, or the Global Access numbers", (.fact "subject to telephone monitoring or recording"), .no, "be", [], (.fact "be"), .review, 18085⟩,
  -- (2) Inmates shall be allowed to make unmonitored and unrecorded collect/debit telephone calls to their designated and pre-approved ordained clergymen, pre-approved and licensed psychologists, social workers, and/or mental health and human service professionals.
  ⟨.duty, "Inmates", .yes, .no, "be allowed to make unmonitored and unrecorded collect/debit telephone calls to their designated and pre-approved ordained clergymen, pre-approved and licensed psychologists, social workers, and/or mental health and human service professionals", [], (.fact "be allowed to make unmonitored and unrecorded collect/debit telephone calls to their designated and pre-approved ordained clergymen, pre-approved and licensed psychologists, social workers, and/or mental health and human service professionals"), .review, 18086⟩,
  -- No clergyperson employed by the Department of Correction and no professional employed by the Department, or contracting to provide services on behalf of the Department, may be designated by an inmate, nor shall such individuals be pre-approved for Pin number purposes.
  ⟨.ban, "clergyperson employed by the Department of Correction and no professional employed by the Department, or contracting to provide services on behalf of the Department", .yes, .no, "be designated by an inmate, nor shall such individuals be pre-approved for Pin number purposes", [], (.fact "be designated by an inmate, nor shall such individuals be pre-approved for Pin number purposes"), .review, 18087⟩,
  -- In order to complete the pre-approval process, the inmate must provide a designation of the clergyperson or professional and a letter from the clergyperson or professional attesting to the professional relationship that exists with the inmate.
  ⟨.duty, "In order to complete the pre-approval process, the inmate", .yes, .no, "provide a designation of the clergyperson or professional and a letter from the clergyperson or professional attesting to the professional relationship that exists with the inmate", [], (.fact "provide a designation of the clergyperson or professional and a letter from the clergyperson or professional attesting to the professional relationship that exists with the inmate"), .review, 18088⟩,
  -- The Superintendent may require additional documentation as necessary.
  ⟨.permission, "The Superintendent", .yes, .no, "require additional documentation as necessary", [], (.fact "require additional documentation as necessary"), .draft, 18089⟩
]
def art1131 : Article := ⟨1131,"103 CMR 482.07",art1131p0⟩

-- 103 CMR 482.08 https://www.mass.gov/regulations/103-CMR-48200-telephone-access-and-use
def art1132p0 : Array Rule := #[
  -- (1) Disciplinary Detention. Inmates confined in disciplinary detention shall not have access to a telephone, except to directly contact a court, an attorney, or a consular officer/diplomat, unless authorized by the Superintendent or a designee.
  ⟨.ban, "Disciplinary Detention. Inmates confined in disciplinary detention", .yes, (.fact "except to directly contact a court, an attorney, or a consular officer/diplomat, unless authorized by the Superintendent or a designee"), "have access to a telephone", [], (.fact "have access to a telephone"), .review, 18090⟩,
  -- Inmates placed in disciplinary awaiting action status shall have telephone access to include two personal telephone calls per week lasting 15 minutes in duration.
  ⟨.duty, "Inmates placed in disciplinary awaiting action status", .yes, .no, "have telephone access to include two personal telephone calls per week lasting 15 minutes in duration", [], (.fact "have telephone access to include two personal telephone calls per week lasting 15 minutes in duration"), .draft, 18091⟩,
  -- In addition, disciplinary awaiting action inmates shall have access to a telephone to directly contact a court, attorney or his/her consular officer or diplomat.
  ⟨.duty, "In addition, disciplinary awaiting action inmates", .yes, .no, "have access to a telephone to directly contact a court, attorney or his/her consular officer or diplomat", [], (.fact "have access to a telephone to directly contact a court, attorney or his/her consular officer or diplomat"), .review, 18092⟩,
  -- (2) Awaiting Action Status. Institution policy shall provide for the manner and extent of telephone access for inmates confined in administrative segregation and administrative segregation awaiting action status.
  ⟨.duty, "Awaiting Action Status. Institution policy", .yes, .no, "provide for the manner and extent of telephone access for inmates confined in administrative segregation and administrative segregation awaiting action status", [], (.fact "provide for the manner and extent of telephone access for inmates confined in administrative segregation and administrative segregation awaiting action status"), .review, 18093⟩,
  -- (3) Protective Custody/Special Housing Unit and Protective Custody/Special Housing Unit Awaiting Action Status.
  ⟨.statement, "", .yes, .no, "(3) Protective Custody/Special Housing Unit and Protective Custody/Special Housing Unit Awaiting Action Status.", [], (.fact "(3) Protective Custody/Special Housing Unit and Protective Custody/Special Housing Unit Awaiting Action Status."), .nonoperative, 18094⟩,
  -- Institution policy shall provide for the manner and extent of telephone access for inmates confined in protective custody/special housing unit or protective custody/special housing unit awaiting action status.
  ⟨.duty, "Institution policy", .yes, .no, "provide for the manner and extent of telephone access for inmates confined in protective custody/special housing unit or protective custody/special housing unit awaiting action status", [], (.fact "provide for the manner and extent of telephone access for inmates confined in protective custody/special housing unit or protective custody/special housing unit awaiting action status"), .review, 18095⟩,
  -- (4) Department Disciplinary Unit. Inmates housed in the Department Disciplinary Unit shall have telephone privileges as authorized by the Superintendent.
  ⟨.duty, "Department Disciplinary Unit. Inmates housed in the Department Disciplinary Unit", .yes, .no, "have telephone privileges as authorized by the Superintendent", [], (.fact "have telephone privileges as authorized by the Superintendent"), .review, 18096⟩,
  -- (5) Mental Health Watch Inmates. Inmates on mental health watch status pursuant to 103 DOC 650.09: Mental Health Consultation in the Disciplinary Process shall have telephone privileges as authorized by the Superintendent, but only to the extent that said privileges are not contraindicated in the inmate's mental health treatment plan developed pursuant to 103 DOC 650: Mental Health Services.
  ⟨.duty, "Mental Health Watch Inmates. Inmates on mental health watch status pursuant to 103 DOC 650.09: Mental Health Consultation in the Disciplinary Process", .yes, .no, "have telephone privileges as authorized by the Superintendent, but only to the extent that said privileges are not contraindicated in the inmate's mental health treatment plan developed pursuant to 103 DOC 650: Mental Health Services", [], (.fact "have telephone privileges as authorized by the Superintendent, but only to the extent that said privileges are not contraindicated in the inmate's mental health treatment plan developed pursuant to 103 DOC 650: Mental Health Services"), .review, 18097⟩,
  -- (6) Other Special Status. Other special status inmates may be permitted to make emergency telephone calls (in addition to calls permitted under 103 CMR 482.07), upon the approval of the Superintendent.
  ⟨.permission, "Other Special Status. Other special status inmates", (.fact "upon the approval of the Superintendent"), .no, "be permitted to make emergency telephone calls (in addition to calls permitted under 103 CMR 482.07)", [], (.fact "be permitted to make emergency telephone calls (in addition to calls permitted under 103 CMR 482.07)"), .review, 18098⟩
]
def art1132 : Article := ⟨1132,"103 CMR 482.08",art1132p0⟩

-- 103 CMR 482.09 https://www.mass.gov/regulations/103-CMR-48200-telephone-access-and-use
def art1133p0 : Array Rule := #[
  -- (1) Inmate acceptance of a PIN and use of inmate telephones shall be deemed as consent to the conditions and restrictions placed upon inmate telephone calls, including call monitoring, recording, call detail, and pre-recorded announcements.
  ⟨.construction, "Inmate acceptance of a PIN and use of inmate telephones", (.fact "upon inmate telephone calls, including call monitoring, recording, call detail, and pre-recorded announcements"), .no, "shall be deemed as consent to the conditions and restrictions placed", [], (.fact "shall be deemed as consent to the conditions and restrictions placed"), .review, 18099⟩,
  -- (2) Procedures for the authorization and changing of inmate pre-authorized telephone numbers shall be developed to occur no less than on a quarterly basis and as outlined in institutional procedures authorized by the Superintendent.
  ⟨.duty, "Procedures for the authorization and changing of inmate pre-authorized telephone numbers", .yes, .no, "be developed to occur no less than on a quarterly basis and as outlined in institutional procedures authorized by the Superintendent", [], (.fact "be developed to occur no less than on a quarterly basis and as outlined in institutional procedures authorized by the Superintendent"), .review, 18100⟩,
  -- (3) Access to a particular telephone number, including pre-authorized numbers, may be blocked at the discretion of the Superintendent.
  ⟨.permission, "Access to a particular telephone number, including pre-authorized numbers", .yes, .no, "be blocked at the discretion of the Superintendent", [], (.fact "be blocked at the discretion of the Superintendent"), .review, 18101⟩
]
def art1133 : Article := ⟨1133,"103 CMR 482.09",art1133p0⟩

-- 103 CMR 482.10 https://www.mass.gov/regulations/103-CMR-48200-telephone-access-and-use
def art1134p0 : Array Rule := #[
  -- All downloading of recorded voice conversations to compact discs (CDs) or other recording media must be done by Department staff.
  ⟨.duty, "All downloading of recorded voice conversations to compact discs (CDs) or other recording media", .yes, .no, "be done by Department staff", [], (.fact "be done by Department staff"), .review, 18102⟩,
  -- This pertains to downloading of voice conversations for Department investigations or relative to any request received by any other law enforcement agency.
  ⟨.scope, "This", .yes, .no, "downloading of voice conversations for Department investigations or relative to any request received by any other law enforcement agency", [], (.fact "downloading of voice conversations for Department investigations or relative to any request received by any other law enforcement agency"), .review, 18103⟩
]
def art1134 : Article := ⟨1134,"103 CMR 482.10",art1134p0⟩

-- 103 CMR 482.11 https://www.mass.gov/regulations/103-CMR-48200-telephone-access-and-use
def art1135p0 : Array Rule := #[
  -- The Superintendent of each institution shall be responsible for developing related institutional procedures, in addition to implementing and monitoring 103 CMR 482.00.
  ⟨.duty, "The Superintendent of each institution", .yes, .no, "be responsible for developing related institutional procedures, in addition to implementing and monitoring 103 CMR 482.00", [], (.fact "be responsible for developing related institutional procedures, in addition to implementing and monitoring 103 CMR 482.00"), .review, 18104⟩
]
def art1135 : Article := ⟨1135,"103 CMR 482.11",art1135p0⟩

-- 103 CMR 482.12 https://www.mass.gov/regulations/103-CMR-48200-telephone-access-and-use
def art1136p0 : Array Rule := #[
  -- 103 CMR 482.00 shall be reviewed at least annually by the Commissioner or a designee.
  ⟨.duty, "103 CMR 482.00", .yes, .no, "be reviewed at least annually by the Commissioner or a designee", [], (.fact "be reviewed at least annually by the Commissioner or a designee"), .review, 18105⟩,
  -- The party or parties conducting the review shall develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner's written approval and shall become effective pursuant to applicable law.
  ⟨.duty, "The party or parties conducting the review", .yes, .no, "develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner's written approval and shall become effective pursuant to applicable law", [], (.fact "develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner's written approval and shall become effective pursuant to applicable law"), .review, 18106⟩
]
def art1136 : Article := ⟨1136,"103 CMR 482.12",art1136p0⟩

-- 103 CMR 482.13 https://www.mass.gov/regulations/103-CMR-48200-telephone-access-and-use
def art1137p0 : Array Rule := #[
  -- If any article, section, subsection, sentence, clause or phrase of 103 CMR 482.000 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decision shall not affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 482.00.
  ⟨.ban, "section, subsection, sentence, clause or phrase of 103 CMR 482.000 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decision", (.fact "If any article"), .no, "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 482.00", [], (.fact "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 482.00"), .review, 18107⟩,
  -- REGULATORY AUTHORITY 103 CMR 482.00: M.G.L. c. 124, § 1 (b), (c) and (q) and c. 272, § 99.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 482.00: M.G.L. c. 124, § 1 (b), (c) and (q) and c. 272, § 99.", [], (.fact "REGULATORY AUTHORITY 103 CMR 482.00: M.G.L. c. 124, § 1 (b), (c) and (q) and c. 272, § 99."), .nonoperative, 18108⟩
]
def art1137 : Article := ⟨1137,"103 CMR 482.13",art1137p0⟩

-- 103 CMR 483.01 https://www.mass.gov/regulations/103-CMR-48300-visiting-procedures
def art1138p0 : Array Rule := #[
  -- The purpose of 103 CMR 483.00 is to establish rules and regulations governing visitation at state correctional institutions which reflect the importance of maintaining contact with family and the community, as well as the need for safety, security, and order in administering visitation.
  ⟨.purpose, "The", .yes, .no, "103 CMR 483.00 is to establish rules and regulations governing visitation at state correctional institutions which reflect the importance of maintaining contact with family and the community, as well as the need for safety, security, and order in administering visitation", [], (.fact "103 CMR 483.00 is to establish rules and regulations governing visitation at state correctional institutions which reflect the importance of maintaining contact with family and the community, as well as the need for safety, security, and order in administering visitation"), .review, 18109⟩,
  -- Massachusetts Department of Correction (Department or DOC) staff shall treat visitors with dignity and respect while maintaining proper safety, security, and order.
  ⟨.duty, "Massachusetts Department of Correction (Department or DOC) staff", .yes, .no, "treat visitors with dignity and respect while maintaining proper safety, security, and order", [], (.fact "treat visitors with dignity and respect while maintaining proper safety, security, and order"), .review, 18110⟩,
  -- The Department recognizes the importance of ongoing visitation between incarcerated and civilly committed individuals and their family members, especially children, to help promote successful community reentry of its incarcerated and civilly committed population.
  ⟨.statement, "", .yes, .no, "The Department recognizes the importance of ongoing visitation between incarcerated and civilly committed individuals and their family members, especially children, to help promote successful community reentry of its incarcerated and civilly committed population.", [], (.fact "The Department recognizes the importance of ongoing visitation between incarcerated and civilly committed individuals and their family members, especially children, to help promote successful community reentry of its incarcerated and civilly committed population."), .nonoperative, 18111⟩,
  -- The Department welcomes and encourages families to visit on a regular basis.
  ⟨.statement, "", .yes, .no, "The Department welcomes and encourages families to visit on a regular basis.", [], (.fact "The Department welcomes and encourages families to visit on a regular basis."), .nonoperative, 18112⟩,
  -- The Department shall make every effort to ensure that visits are conducted in a safe and respectful atmosphere.
  ⟨.duty, "The Department", .yes, .no, "make every effort to ensure that visits are conducted in a safe and respectful atmosphere", [], (.fact "make every effort to ensure that visits are conducted in a safe and respectful atmosphere"), .review, 18113⟩,
  -- 103 CMR 483.00 is not intended to confer any private right of action or any procedural or substantive rights not otherwise granted by state or federal law.
  ⟨.statement, "", .yes, .no, "103 CMR 483.00 is not intended to confer any private right of action or any procedural or substantive rights not otherwise granted by state or federal law.", [], (.fact "103 CMR 483.00 is not intended to confer any private right of action or any procedural or substantive rights not otherwise granted by state or federal law."), .nonoperative, 18114⟩
]
def art1138 : Article := ⟨1138,"103 CMR 483.01",art1138p0⟩

-- 103 CMR 483.02 https://www.mass.gov/regulations/103-CMR-48300-visiting-procedures
def art1139p0 : Array Rule := #[
  -- 103 CMR 483.00 cancels all previous Department policy statements, bulletins, directives, orders, notices, rules or regulations regarding visitation to the extent they are inconsistent with 103 CMR 483.00, except that they do not cancel 103 CMR 131.00: News Media Relations, 103 CMR 421.00: Department Segregation Units, 103 CMR 485.00: Volunteers and Volunteer Programs, or 103 CMR 486.00: Attorney Access at Massachusetts Correctional Institutions.
  ⟨.repeal, "103 CMR 483.00", .yes, (.fact "except that they do not cancel 103 CMR 131.00: News Media Relations, 103 CMR 421.00: Department Segregation Units, 103 CMR 485.00: Volunteers and Volunteer Programs, or 103 CMR 486.00: Attorney Access at Massachusetts Correctional Institutions"), "all previous Department policy statements, bulletins, directives, orders, notices, rules or regulations regarding visitation to the extent they are inconsistent with 103 CMR 483.00", [], (.fact "all previous Department policy statements, bulletins, directives, orders, notices, rules or regulations regarding visitation to the extent they are inconsistent with 103 CMR 483.00"), .review, 18115⟩
]
def art1139 : Article := ⟨1139,"103 CMR 483.02",art1139p0⟩

-- 103 CMR 483.03 https://www.mass.gov/regulations/103-CMR-48300-visiting-procedures
def art1140p0 : Array Rule := #[
  -- 103 CMR 483.00 is applicable to all employees, visitors, incarcerated individuals, and civilly committed individuals at all state correctional institutions.
  ⟨.scope, "103 CMR 483.00", .yes, .no, "to all employees, visitors, incarcerated individuals, and civilly committed individuals at all state correctional institutions", [], (.fact "to all employees, visitors, incarcerated individuals, and civilly committed individuals at all state correctional institutions"), .review, 18116⟩,
  -- 103 CMR 483.00 applies to all visits, including those by tour groups, and to special events at correctional institutions, in which outsiders are allowed to participate, except where 103 CMR 483.00 specifically provides otherwise.
  ⟨.scope, "103 CMR 483.00", .yes, (.fact "except where 103 CMR 483.00 specifically provides otherwise"), "all visits, including those by tour groups, and to special events at correctional institutions, in which outsiders are allowed to participate", [], (.fact "all visits, including those by tour groups, and to special events at correctional institutions, in which outsiders are allowed to participate"), .review, 18117⟩,
  -- 103 CMR 483.00 shall not apply to Lemuel Shattuck Hospital, the Bridgewater State Hospital, or the Massachusetts Alcohol and Substance Abuse Center at Plymouth which shall create and maintain separate and distinct visiting procedures for their respective institutions.
  ⟨.exceptionRule, "103 CMR 483.00", .yes, .no, "to Lemuel Shattuck Hospital, the Bridgewater State Hospital, or the Massachusetts Alcohol and Substance Abuse Center at Plymouth which shall create and maintain separate and distinct visiting procedures for their respective institutions", [], (.fact "to Lemuel Shattuck Hospital, the Bridgewater State Hospital, or the Massachusetts Alcohol and Substance Abuse Center at Plymouth which shall create and maintain separate and distinct visiting procedures for their respective institutions"), .review, 18118⟩,
  -- (Mass. Register #1581, 08/28/2026)
  ⟨.statement, "", .yes, .no, "(Mass. Register #1581, 08/28/2026)", [], (.fact "(Mass. Register #1581, 08/28/2026)"), .nonoperative, 18119⟩
]
def art1140 : Article := ⟨1140,"103 CMR 483.03",art1140p0⟩

-- 103 CMR 483.04 https://www.mass.gov/regulations/103-CMR-48300-visiting-procedures
def art1141p0 : Array Rule := #[
  -- The Department shall maintain 103 CMR 483.00 within the Central Policy File and it shall be accessible to all Department employees.
  ⟨.duty, "The Department", .yes, .no, "maintain 103 CMR 483.00 within the Central Policy File and it shall be accessible to all Department employees", [], (.fact "maintain 103 CMR 483.00 within the Central Policy File and it shall be accessible to all Department employees"), .review, 18120⟩,
  -- Each Superintendent shall maintain a copy of 103 CMR 483.00 in their institution's Central Policy File and in each institution's library.
  ⟨.duty, "Each Superintendent", .yes, .no, "maintain a copy of 103 CMR 483.00 in their institution's Central Policy File and in each institution's library", [], (.fact "maintain a copy of 103 CMR 483.00 in their institution's Central Policy File and in each institution's library"), .review, 18121⟩
]
def art1141 : Article := ⟨1141,"103 CMR 483.04",art1141p0⟩

-- 103 CMR 483.05 https://www.mass.gov/regulations/103-CMR-48300-visiting-procedures
def art1142p0 : Array Rule := #[
  -- Assistant Deputy Commissioner of North/South.
  ⟨.statement, "", .yes, .no, "Assistant Deputy Commissioner of North/South.", [], (.fact "Assistant Deputy Commissioner of North/South."), .nonoperative, 18122⟩,
  -- A senior level manager who reports to the Deputy Commissioner of the Prison Division and is responsible for ensuring policy compliance and standardization of procedures, for institutions under their supervision (divided by northern and southern sectors), in such areas as staff development, labor management, disorder management, and overall operations.
  ⟨.statement, "", .yes, .no, "A senior level manager who reports to the Deputy Commissioner of the Prison Division and is responsible for ensuring policy compliance and standardization of procedures, for institutions under their supervision (divided by northern and southern sectors), in such areas as staff development, labor management, disorder management, and overall operations.", [], (.fact "A senior level manager who reports to the Deputy Commissioner of the Prison Division and is responsible for ensuring policy compliance and standardization of procedures, for institutions under their supervision (divided by northern and southern sectors), in such areas as staff development, labor management, disorder management, and overall operations."), .nonoperative, 18123⟩,
  -- Chief of Staff. As one of the agency's second in command, the Chief of Staff reports directly to the Commissioner of Correction.
  ⟨.statement, "", .yes, .no, "Chief of Staff. As one of the agency's second in command, the Chief of Staff reports directly to the Commissioner of Correction.", [], (.fact "Chief of Staff. As one of the agency's second in command, the Chief of Staff reports directly to the Commissioner of Correction."), .nonoperative, 18124⟩,
  -- The Chief of Staff collaborates closely with the Commissioner to ensure the Department's mission and vision are carried out and provides direction to senior level management regarding policy changes and updates.
  ⟨.statement, "", .yes, .no, "The Chief of Staff collaborates closely with the Commissioner to ensure the Department's mission and vision are carried out and provides direction to senior level management regarding policy changes and updates.", [], (.fact "The Chief of Staff collaborates closely with the Commissioner to ensure the Department's mission and vision are carried out and provides direction to senior level management regarding policy changes and updates."), .nonoperative, 18125⟩,
  -- Child. For the purposes of 103 CMR 483.00 only, any person younger than 18 years old requiring a minor consent form to gain entrance into the institution.
  ⟨.statement, "", .yes, .no, "Child. For the purposes of 103 CMR 483.00 only, any person younger than 18 years old requiring a minor consent form to gain entrance into the institution.", [], (.fact "Child. For the purposes of 103 CMR 483.00 only, any person younger than 18 years old requiring a minor consent form to gain entrance into the institution."), .nonoperative, 18126⟩,
  -- All persons meeting this criterion shall fall under all provisions of this policy.
  ⟨.duty, "All persons meeting this criterion", .yes, .no, "fall under all provisions of this policy", [], (.fact "fall under all provisions of this policy"), .draft, 18127⟩,
  -- Commissioner. The Commissioner of Correction.
  ⟨.definition, "Commissioner", .yes, .no, "The Commissioner of Correction", [], (.fact "The Commissioner of Correction"), .review, 18128⟩,
  -- Director of Security. The individual responsible for the overall security within a correctional institution through formulation and enforcement of rules and regulations and by overseeing the performance of security staff.
  ⟨.definition, "Director of Security", .yes, .no, "The individual responsible for the overall security within a correctional institution through formulation and enforcement of rules and regulations and by overseeing the performance of security staff", [], (.fact "The individual responsible for the overall security within a correctional institution through formulation and enforcement of rules and regulations and by overseeing the performance of security staff"), .review, 18129⟩,
  -- Dress Code for Incarcerated and Civilly Committed Individuals on Visit.
  ⟨.statement, "", .yes, .no, "Dress Code for Incarcerated and Civilly Committed Individuals on Visit.", [], (.fact "Dress Code for Incarcerated and Civilly Committed Individuals on Visit."), .nonoperative, 18130⟩,
  -- Clothing worn by the incarcerated and civilly committed individual while the individual is on a visit.
  ⟨.statement, "", .yes, .no, "Clothing worn by the incarcerated and civilly committed individual while the individual is on a visit.", [], (.fact "Clothing worn by the incarcerated and civilly committed individual while the individual is on a visit."), .nonoperative, 18131⟩,
  -- Each Superintendent shall describe the dress code for visits in their institution's orientation manual.
  ⟨.duty, "Each Superintendent", .yes, .no, "describe the dress code for visits in their institution's orientation manual", [], (.fact "describe the dress code for visits in their institution's orientation manual"), .draft, 18132⟩,
  -- General Counsel. The executive staff person who reports to the Commissioner, and is the chief legal counsel for the agency.
  ⟨.definition, "General Counsel", .yes, .no, "The executive staff person who reports to the Commissioner, and is the chief legal counsel for the agency", [], (.fact "The executive staff person who reports to the Commissioner, and is the chief legal counsel for the agency"), .review, 18133⟩,
  -- Holiday. Those legal holidays set forth in M.G.L. c. 4, § 7.
  ⟨.statement, "", .yes, .no, "Holiday. Those legal holidays set forth in M.G.L. c. 4, § 7.", [], (.fact "Holiday. Those legal holidays set forth in M.G.L. c. 4, § 7."), .nonoperative, 18134⟩,
  -- Immediate Family. Mother, father, spouse, children, grandchildren, brother, sister, grandmother, grandfather, half siblings, son-in-law, daughter-in-law, sister-in-law, brother-in-law, mother-in-law, father-in-law, mother or father of an incarcerated or civilly committed individual's child if documented by a birth certificate or other government-issued identification, and if they currently have physical custody of the child.
  ⟨.statement, "", .yes, .no, "Immediate Family. Mother, father, spouse, children, grandchildren, brother, sister, grandmother, grandfather, half siblings, son-in-law, daughter-in-law, sister-in-law, brother-in-law, mother-in-law, father-in-law, mother or father of an incarcerated or civilly committed individual's child if documented by a birth certificate or other government-issued identification, and if they currently have physical custody of the child.", [], (.fact "Immediate Family. Mother, father, spouse, children, grandchildren, brother, sister, grandmother, grandfather, half siblings, son-in-law, daughter-in-law, sister-in-law, brother-in-law, mother-in-law, father-in-law, mother or father of an incarcerated or civilly committed individual's child if documented by a birth certificate or other government-issued identification, and if they currently have physical custody of the child."), .nonoperative, 18135⟩,
  -- A stepparent is considered within immediate family.
  ⟨.statement, "", .yes, .no, "A stepparent is considered within immediate family.", [], (.fact "A stepparent is considered within immediate family."), .nonoperative, 18136⟩,
  -- Stepchildren may also be considered immediate family if the incarcerated or civilly committed individual and their spouse were married prior to the current incarceration.
  ⟨.permission, "Stepchildren", (.fact "if the incarcerated or civilly committed individual and their spouse were married prior to the current incarceration"), .no, "also be considered immediate family", [], (.fact "also be considered immediate family"), .review, 18137⟩,
  -- Passive Detection Canine. A canine that is trained exclusively for contraband detection and to passively indicate the detection (i.e., by sitting or lying down).
  ⟨.definition, "Passive Detection Canine", .yes, .no, "A canine that is trained exclusively for contraband detection and to passively indicate the detection (i.e., by sitting or lying down)", [], (.fact "A canine that is trained exclusively for contraband detection and to passively indicate the detection (i.e., by sitting or lying down)"), .review, 18138⟩,
  -- Personal Search. A clothed search of an individual limited to the pressing of palms of the hand against the outer surface of an individual's clothing, and examination of all pockets, shoes, caps and hairpieces.
  ⟨.definition, "Personal Search", .yes, .no, "A clothed search of an individual limited to the pressing of palms of the hand against the outer surface of an individual's clothing, and examination of all pockets, shoes, caps and hairpieces", [], (.fact "A clothed search of an individual limited to the pressing of palms of the hand against the outer surface of an individual's clothing, and examination of all pockets, shoes, caps and hairpieces"), .review, 18139⟩,
  -- It does not include the removal of any of the person's clothing except removable outer garments (e.g., sweaters, blazers, suit jackets, coats and sweatshirts).
  ⟨.exclusion, "It", .yes, (.fact "except removable outer garments (e.g., sweaters, blazers, suit jackets, coats and sweatshirts)"), "the removal of any of the person's clothing", [], (.fact "the removal of any of the person's clothing"), .review, 18140⟩,
  -- Probable Cause. Facts and circumstances which would lead a reasonable and prudent person to believe that:
  ⟨.statement, "", .yes, .no, "Probable Cause. Facts and circumstances which would lead a reasonable and prudent person to believe that:", [], (.fact "Probable Cause. Facts and circumstances which would lead a reasonable and prudent person to believe that:"), .nonoperative, 18141⟩,
  -- (a) A crime has been committed, is being committed, or is about to be committed;
  ⟨.statement, "", .yes, .no, "(a) A crime has been committed, is being committed, or is about to be committed;", [], (.fact "(a) A crime has been committed, is being committed, or is about to be committed;"), .nonoperative, 18142⟩,
  -- (b) A particular item or items of physical evidence of that crime presently exists;
  ⟨.statement, "", .yes, .no, "(b) A particular item or items of physical evidence of that crime presently exists;", [], (.fact "(b) A particular item or items of physical evidence of that crime presently exists;"), .nonoperative, 18143⟩,
  -- and (c) The item or items are presently in the location to be searched.
  ⟨.statement, "", .yes, .no, "and (c) The item or items are presently in the location to be searched.", [], (.fact "and (c) The item or items are presently in the location to be searched."), .nonoperative, 18144⟩,
  -- Special Visiting Populations. Incarcerated and civilly committed individuals who, due to special conditions of custody, may receive visits in locations other than the general visiting room, or in the general visiting room but only at specified times and/or under specified conditions.
  ⟨.permission, "Special Visiting Populations. Incarcerated and civilly committed individuals", (.fact "who, due to special conditions of custody"), (.fact "other than the general visiting room, or in the general visiting room but only at specified times and/or under specified conditions"), "receive visits in locations", [], (.fact "receive visits in locations"), .review, 18145⟩
]
def art1142p1 : Array Rule := #[
  -- Superintendent. The Chief Administrative Officer of a state correctional institution.
  ⟨.definition, "Superintendent", .yes, .no, "The Chief Administrative Officer of a state correctional institution", [], (.fact "The Chief Administrative Officer of a state correctional institution"), .review, 18146⟩,
  -- Video Communication Services. The transmission, conveyance, or routing of real-time, two-way communications, via video, to a point or between or among points by or through any electronic, radio, satellite, cable, optical, microwave, wireline, wireless, or other medium or method, regardless of the protocol used.
  ⟨.definition, "Video Communication Services", .yes, .no, "The transmission, conveyance, or routing of real-time, two-way communications, via video, to a point or between or among points by or through any electronic, radio, satellite, cable, optical, microwave, wireline, wireless, or other medium or method, regardless of the protocol used", [], (.fact "The transmission, conveyance, or routing of real-time, two-way communications, via video, to a point or between or among points by or through any electronic, radio, satellite, cable, optical, microwave, wireline, wireless, or other medium or method, regardless of the protocol used"), .review, 18147⟩,
  -- This shall include, but not be limited to, any transfer of signs, signals, writing, images, sounds, spoken word, data, information, or intelligence, in whole or in part, via video on a computer, tablet, video kiosk, cell phone, or similar electronic device.
  ⟨.inclusion, "This", .yes, .no, "but not be limited to, any transfer of signs, signals, writing, images, sounds, spoken word, data, information, or intelligence, in whole or in part, via video on a computer, tablet, video kiosk, cell phone, or similar electronic device", [], (.fact "but not be limited to, any transfer of signs, signals, writing, images, sounds, spoken word, data, information, or intelligence, in whole or in part, via video on a computer, tablet, video kiosk, cell phone, or similar electronic device"), .review, 18148⟩,
  -- Video Communication shall not include audio-only communication.
  ⟨.ban, "Video Communication", .yes, .no, "include audio-only communication", [], (.fact "include audio-only communication"), .review, 18149⟩,
  -- Visiting Area. That area within an institution which is designated for visits between incarcerated or civilly committed individuals and visitors.
  ⟨.statement, "", .yes, .no, "Visiting Area. That area within an institution which is designated for visits between incarcerated or civilly committed individuals and visitors.", [], (.fact "Visiting Area. That area within an institution which is designated for visits between incarcerated or civilly committed individuals and visitors."), .nonoperative, 18150⟩,
  -- Visiting Area Officer(s). The officer(s) assigned to the visiting area to maintain security and supervision.
  ⟨.definition, "Visiting Area Officer(s)", .yes, .no, "The officer(s) assigned to the visiting area to maintain security and supervision", [], (.fact "The officer(s) assigned to the visiting area to maintain security and supervision"), .review, 18151⟩,
  -- Visiting Period. A three-to-four-hour block of time provided by each institution, except as outlined in 103 CMR 483.09.
  ⟨.definition, "Visiting Period", .yes, (.fact "except as outlined in 103 CMR 483.09"), "A three-to-four-hour block of time provided by each institution", [], (.fact "A three-to-four-hour block of time provided by each institution"), .review, 18152⟩,
  -- Visiting Periods are set by the Superintendent or designee, in their discretion, based upon the safety, security and/or order of the institution.
  ⟨.definition, "Visiting Periods", (.fact "upon the safety, security and/or order of the institution"), .no, "the Superintendent or designee, in their discretion, based", [], (.fact "the Superintendent or designee, in their discretion, based"), .review, 18153⟩,
  -- The Department shall provide incarcerated individuals and visitors with as much time spent visiting as reasonably possible within prescribed Visiting Periods, with the understanding that visits lasting the entire length of a Visiting Period may not be possible due to factors, including, but not limited to: staffing limitations;
  ⟨.duty, "The Department", .yes, .no, "provide incarcerated individuals and visitors with as much time spent visiting as reasonably possible within prescribed Visiting Periods, with the understanding that visits lasting the entire length of a Visiting Period may not be possible due to factors, including, but not limited to: staffing limitations", [], (.fact "provide incarcerated individuals and visitors with as much time spent visiting as reasonably possible within prescribed Visiting Periods, with the understanding that visits lasting the entire length of a Visiting Period may not be possible due to factors, including, but not limited to: staffing limitations"), .review, 18154⟩,
  -- visitor time of arrival at the institution;
  ⟨.statement, "", .yes, .no, "visitor time of arrival at the institution;", [], (.fact "visitor time of arrival at the institution;"), .nonoperative, 18155⟩,
  -- the number of visitors arriving to an institution in a given timeframe;
  ⟨.statement, "", .yes, .no, "the number of visitors arriving to an institution in a given timeframe;", [], (.fact "the number of visitors arriving to an institution in a given timeframe;"), .nonoperative, 18156⟩,
  -- infrastructure constraints; visiting area capacity;
  ⟨.statement, "", .yes, .no, "infrastructure constraints; visiting area capacity;", [], (.fact "infrastructure constraints; visiting area capacity;"), .nonoperative, 18157⟩,
  -- and other institutional safety, security, order, and operational needs and considerations.
  ⟨.statement, "", .yes, .no, "and other institutional safety, security, order, and operational needs and considerations.", [], (.fact "and other institutional safety, security, order, and operational needs and considerations."), .nonoperative, 18158⟩,
  -- Visitor (Incarcerated and Civilly Committed Individual).
  ⟨.statement, "", .yes, .no, "Visitor (Incarcerated and Civilly Committed Individual).", [], (.fact "Visitor (Incarcerated and Civilly Committed Individual)."), .nonoperative, 18159⟩,
  -- Any person requesting entrance into a correctional institution's visiting room or other approved visiting area for the sole purpose of conducting a social/family visit with an incarcerated or civilly committed individual within any state correctional institution.
  ⟨.purpose, "Any person requesting entrance into a correctional institution's visiting room or other approved visiting area for the sole", .yes, .no, "conducting a social/family visit with an incarcerated or civilly committed individual within any state correctional institution", [], (.fact "conducting a social/family visit with an incarcerated or civilly committed individual within any state correctional institution"), .review, 18160⟩,
  -- Visitor Processing. The process of a prospective visitor entering the lobby (or similar area) of an institution and beginning an institution-specific check-in process, such as completing and submitting a visitor processing form.
  ⟨.definition, "Visitor Processing", .yes, .no, "The process of a prospective visitor entering the lobby (or similar area) of an institution and beginning an institution-specific check-in process, such as completing and submitting a visitor processing form", [], (.fact "The process of a prospective visitor entering the lobby (or similar area) of an institution and beginning an institution-specific check-in process, such as completing and submitting a visitor processing form"), .review, 18161⟩,
  -- Visitor processing shall begin 30 minutes prior to the Visiting Period, unless inconsistent with the safety, security, and/or orderly operation of the institution.
  ⟨.duty, "Visitor processing", .yes, (.fact "unless inconsistent with the safety, security, and/or orderly operation of the institution"), "begin 30 minutes prior to the Visiting Period", [], (.fact "begin 30 minutes prior to the Visiting Period"), .review, 18162⟩,
  -- Visitor Processing does not include the search of visitors.
  ⟨.exclusion, "Visitor Processing", .yes, .no, "the search of visitors", [], (.fact "the search of visitors"), .review, 18163⟩
]
def art1142 : Article := ⟨1142,"103 CMR 483.05",(art1142p0 ++ art1142p1)⟩

-- 103 CMR 483.06 https://www.mass.gov/regulations/103-CMR-48300-visiting-procedures
def art1143p0 : Array Rule := #[
  -- (1) Each Superintendent shall develop written institution visiting rules and procedures which, although tailored to the particular institution, and/or to specific populations within that institution, are consistent with 103 CMR 483.00.
  ⟨.duty, "Each Superintendent", .yes, .no, "develop written institution visiting rules and procedures which, although tailored to the particular institution, and/or to specific populations within that institution, are consistent with 103 CMR 483.00", [], (.fact "develop written institution visiting rules and procedures which, although tailored to the particular institution, and/or to specific populations within that institution, are consistent with 103 CMR 483.00"), .review, 18164⟩,
  -- At a minimum, institution rules shall specify the following aspects of visiting at the institution:
  ⟨.duty, "At a minimum, institution rules", .yes, .no, "specify the following aspects of visiting at the institution", [], (.fact "specify the following aspects of visiting at the institution"), .review, 18165⟩,
  -- (a) Institution address/phone number, directions to the institution and information about all local transportation;
  ⟨.statement, "", .yes, .no, "(a) Institution address/phone number, directions to the institution and information about all local transportation;", [], (.fact "(a) Institution address/phone number, directions to the institution and information about all local transportation;"), .nonoperative, 18166⟩,
  -- (b) Procedures for checking personal effects before entering the visiting area;
  ⟨.statement, "", .yes, .no, "(b) Procedures for checking personal effects before entering the visiting area;", [], (.fact "(b) Procedures for checking personal effects before entering the visiting area;"), .nonoperative, 18167⟩,
  -- (c) Any security precautions that visitors are required to take (e.g., locking cars, locking up items in lockers);
  ⟨.duty, "Any security precautions", (.fact "that visitors"), .no, "take (e.g., locking cars, locking up items in lockers)", [], (.fact "take (e.g., locking cars, locking up items in lockers)"), .review, 18168⟩,
  -- (d) A statement that the carrying of guns or other weapons, controlled substances, alcohol, cellphones, electronic devices, or any other article into or out of the institution may result in loss of visiting privileges as well as criminal prosecution.
  ⟨.permission, "A statement", (.fact "that the carrying of guns or other weapons, controlled substances, alcohol, cellphones, electronic devices, or any other article into or out of the institution"), .no, "result in loss of visiting privileges as well as criminal prosecution", [], (.fact "result in loss of visiting privileges as well as criminal prosecution"), .review, 18169⟩,
  -- This statement shall appear in the institution's rules and procedures and shall be posted on a sign in English and in Spanish, conspicuously displayed in the institution lobby or other entrance;
  ⟨.duty, "This statement", .yes, .no, "appear in the institution's rules and procedures and shall be posted on a sign in English and in Spanish, conspicuously displayed in the institution lobby or other entrance", [], (.both (.fact "appear in the institution's rules and procedures") (.fact "be posted on a sign in English and in Spanish, conspicuously displayed in the institution lobby or other entrance")), .review, 18170⟩,
  -- (e) A statement regarding the prohibition of smoking on state property or possession of tobacco and tobacco related products within a correctional institution;
  ⟨.statement, "", .yes, .no, "(e) A statement regarding the prohibition of smoking on state property or possession of tobacco and tobacco related products within a correctional institution;", [], (.fact "(e) A statement regarding the prohibition of smoking on state property or possession of tobacco and tobacco related products within a correctional institution;"), .nonoperative, 18171⟩,
  -- (f) Designation of an area where incarcerated and civilly committed individuals have access to counsel and confidential contact with attorneys and/or legal professionals, in accordance with 103 CMR 486.00: Attorney Access at Massachusetts Correctional Institutions;
  ⟨.statement, "", .yes, .no, "(f) Designation of an area where incarcerated and civilly committed individuals have access to counsel and confidential contact with attorneys and/or legal professionals, in accordance with 103 CMR 486.00: Attorney Access at Massachusetts Correctional Institutions;", [], (.fact "(f) Designation of an area where incarcerated and civilly committed individuals have access to counsel and confidential contact with attorneys and/or legal professionals, in accordance with 103 CMR 486.00: Attorney Access at Massachusetts Correctional Institutions;"), .nonoperative, 18172⟩,
  -- and (g) Designation of a private and separate area away from the visiting area in order to reasonably accommodate a visitor's request to nurse their infant child.
  ⟨.statement, "", .yes, .no, "and (g) Designation of a private and separate area away from the visiting area in order to reasonably accommodate a visitor's request to nurse their infant child.", [], (.fact "and (g) Designation of a private and separate area away from the visiting area in order to reasonably accommodate a visitor's request to nurse their infant child."), .nonoperative, 18173⟩,
  -- Upon conclusion of breast feeding, an appropriate search shall be conducted in accordance with 103 CMR 483.07(4)(t).
  ⟨.duty, "an appropriate search", (.fact "Upon conclusion of breast feeding"), .no, "be conducted in accordance with 103 CMR 483.07(4)(t)", [], (.fact "be conducted in accordance with 103 CMR 483.07(4)(t)"), .review, 18174⟩,
  -- (2) A copy of the institution's visiting rules and procedures shall be made available to any visitor who requests one.
  ⟨.duty, "A copy of the institution's visiting rules and procedures", .yes, .no, "be made available to any visitor who requests one", [], (.fact "be made available to any visitor who requests one"), .review, 18175⟩
]
def art1143 : Article := ⟨1143,"103 CMR 483.06",art1143p0⟩

-- 103 CMR 483.07 https://www.mass.gov/regulations/103-CMR-48300-visiting-procedures
def art1144p0 : Array Rule := #[
  -- (1) Each institution shall provide, at a minimum, three Visiting Periods per week, with at least one Visiting Period on a weekday evening, and at least one Visiting Period on the weekend.
  ⟨.duty, "Each institution", .yes, .no, "provide, at a minimum, three Visiting Periods per week, with at least one Visiting Period on a weekday evening, and at least one Visiting Period on the weekend", [], (.fact "provide, at a minimum, three Visiting Periods per week, with at least one Visiting Period on a weekday evening, and at least one Visiting Period on the weekend"), .review, 18176⟩,
  -- At least one Visiting Period shall be provided on any Holiday.
  ⟨.duty, "At least one Visiting Period", .yes, .no, "be provided on any Holiday", [], (.fact "be provided on any Holiday"), .review, 18177⟩,
  -- 103 CMR 483.07(1) shall not apply to visitation for maximum security and special visiting populations, which is governed by 103 CMR 483.09.
  ⟨.exceptionRule, "103 CMR 483.07(1)", .yes, .no, "to visitation for maximum security and special visiting populations, which is governed by 103 CMR 483.09", [], (.fact "to visitation for maximum security and special visiting populations, which is governed by 103 CMR 483.09"), .review, 18178⟩,
  -- (2) The Commissioner may require that visitors schedule visits in advance to enhance the safety, security, and/or order of any institution.
  ⟨.permission, "The Commissioner", .yes, .no, "require that visitors schedule visits in advance to enhance the safety, security, and/or order of any institution", [], (.fact "require that visitors schedule visits in advance to enhance the safety, security, and/or order of any institution"), .review, 18179⟩,
  -- If the Commissioner decides, in their discretion, to implement advance scheduling of visits at institutions, the reason(s) for such determination shall be documented in writing and placed on file in the office of the Superintendent of each institution.
  ⟨.duty, "in their discretion, to implement advance scheduling of visits at institutions, the reason(s) for such determination", (.fact "If the Commissioner decides"), .no, "be documented in writing and placed on file in the office of the Superintendent of each institution", [], (.fact "be documented in writing and placed on file in the office of the Superintendent of each institution"), .review, 18180⟩,
  -- Reasons for this requirement may include, but are not limited to, preventing overcrowding of institution visiting areas and/or lobbies, maximizing the length of visits between visitors and incarcerated individuals;
  ⟨.permission, "Reasons for this requirement", .yes, .no, "include, but are not limited to, preventing overcrowding of institution visiting areas and/or lobbies, maximizing the length of visits between visitors and incarcerated individuals", [], (.fact "include, but are not limited to, preventing overcrowding of institution visiting areas and/or lobbies, maximizing the length of visits between visitors and incarcerated individuals"), .review, 18181⟩,
  -- preventing the introduction of contraband;
  ⟨.statement, "", .yes, .no, "preventing the introduction of contraband;", [], (.fact "preventing the introduction of contraband;"), .nonoperative, 18182⟩,
  -- and/or other reasons related to the security, safety, and/or orderly operation of the institution(s).
  ⟨.statement, "", .yes, .no, "and/or other reasons related to the security, safety, and/or orderly operation of the institution(s).", [], (.fact "and/or other reasons related to the security, safety, and/or orderly operation of the institution(s)."), .nonoperative, 18183⟩,
  -- (3) A maximum of two adults shall be permitted to visit an incarcerated or civilly committed individual at the same time during any Visiting Period.
  ⟨.duty, "A maximum of two adults", .yes, .no, "be permitted to visit an incarcerated or civilly committed individual at the same time during any Visiting Period", [], (.fact "be permitted to visit an incarcerated or civilly committed individual at the same time during any Visiting Period"), .review, 18184⟩,
  -- Minimum and Prerelease institutions may allow up to four adults.
  ⟨.permission, "Minimum and Prerelease institutions", .yes, .no, "allow up to four adults", [], (.fact "allow up to four adults"), .draft, 18185⟩,
  -- There shall be no limitations on the number of children.
  ⟨.duty, "There", .yes, .no, "be no limitations on the number of children", [], (.fact "be no limitations on the number of children"), .review, 18186⟩,
  -- However, the number of children accompanying any parent/guardian must be of a number that can be adequately supervised by the parent/guardian in the institution and a number that can be accommodated by the institution's visiting area(s).
  ⟨.duty, "However, the number of children accompanying any parent/guardian", .yes, .no, "be of a number that can be adequately supervised by the parent/guardian in the institution and a number that can be accommodated by the institution's visiting area(s)", [], (.fact "be of a number that can be adequately supervised by the parent/guardian in the institution and a number that can be accommodated by the institution's visiting area(s)"), .review, 18187⟩,
  -- (4) Visitors and incarcerated and civilly committed individuals shall adhere to the following conduct guidelines while in the visiting room:
  ⟨.duty, "Visitors and incarcerated and civilly committed individuals", .yes, .no, "adhere to the following conduct guidelines while in the visiting room", [], (.fact "adhere to the following conduct guidelines while in the visiting room"), .review, 18188⟩,
  -- (a) Excessive familiarity, profanity, offensive behavior, or serious deviation from appropriate standards of behavior in a public place, may result in administrative action, such as verbal warning, termination of a visit, or loss of visiting privileges;
  ⟨.permission, "Excessive familiarity, profanity, offensive behavior, or serious deviation from appropriate standards of behavior in a public place", .yes, .no, "result in administrative action, such as verbal warning, termination of a visit, or loss of visiting privileges", [], (.fact "result in administrative action, such as verbal warning, termination of a visit, or loss of visiting privileges"), .review, 18189⟩,
  -- (b) Commonly accepted public displays of affection shall be allowed, which include one closed mouth kiss/hug upon inception and conclusion.
  ⟨.duty, "Commonly accepted public displays of affection", (.fact "upon inception and conclusion"), .no, "be allowed, which include one closed mouth kiss/hug", [], (.fact "be allowed, which include one closed mouth kiss/hug"), .review, 18190⟩,
  -- Anything that exceeds this standard, shall receive a notice of discretionary caution;
  ⟨.duty, "Anything", (.fact "that exceeds this standard"), .no, "receive a notice of discretionary caution", [], (.fact "receive a notice of discretionary caution"), .review, 18191⟩,
  -- (c) Disruptive behavior of any kind will not be tolerated;
  ⟨.ban, "Disruptive behavior of any kind", .yes, .no, "be tolerated", [], (.fact "be tolerated"), .review, 18192⟩,
  -- (d) No straddling chairs. Furniture is not to be rearranged;
  ⟨.statement, "", .yes, .no, "(d) No straddling chairs. Furniture is not to be rearranged;", [], (.fact "(d) No straddling chairs. Furniture is not to be rearranged;"), .nonoperative, 18193⟩,
  -- (e) No sitting with one person's legs crossed over another person's legs;
  ⟨.statement, "", .yes, .no, "(e) No sitting with one person's legs crossed over another person's legs;", [], (.fact "(e) No sitting with one person's legs crossed over another person's legs;"), .nonoperative, 18194⟩,
  -- (f) Feet shall remain visible at all times;
  ⟨.duty, "Feet", .yes, .no, "remain visible at all times", [], (.fact "remain visible at all times"), .review, 18195⟩,
  -- (g) No lying across or sitting on another's lap.
  ⟨.statement, "", .yes, .no, "(g) No lying across or sitting on another's lap.", [], (.fact "(g) No lying across or sitting on another's lap."), .nonoperative, 18196⟩,
  -- Exceptions shall be made for children younger than eight years old, who shall be allowed to sit on the accompanying and /or incarcerated parent/guardian's lap;
  ⟨.duty, "Exceptions", .yes, .no, "be made for children younger than eight years old, who shall be allowed to sit on the accompanying and /or incarcerated parent/guardian's lap", [], (.fact "be made for children younger than eight years old, who shall be allowed to sit on the accompanying and /or incarcerated parent/guardian's lap"), .review, 18197⟩,
  -- (h) When sitting, hands shall be in plain sight at all times;
  ⟨.duty, "hands", (.fact "When sitting"), .no, "be in plain sight at all times", [], (.fact "be in plain sight at all times"), .review, 18198⟩,
  -- (i) Incarcerated or civilly committed individuals and adult visitors shall sit across from one another, not side-by-side, at all medium and maximum-security institutions.
  ⟨.duty, "Incarcerated or civilly committed individuals and adult visitors", .yes, .no, "sit across from one another, not side-by-side, at all medium and maximum-security institutions", [], (.fact "sit across from one another, not side-by-side, at all medium and maximum-security institutions"), .review, 18199⟩
]
def art1144p1 : Array Rule := #[
  -- Exceptions shall be made for children’s visiting areas.
  ⟨.duty, "Exceptions", .yes, .no, "be made for children’s visiting areas", [], (.fact "be made for children’s visiting areas"), .review, 18200⟩,
  -- (j) Incarcerated or civilly committed individuals and visitors shall not be allowed to put their arms around each other when sitting or standing.
  ⟨.ban, "Incarcerated or civilly committed individuals and visitors", (.fact "when sitting or standing"), .no, "be allowed to put their arms around each other", [], (.fact "be allowed to put their arms around each other"), .review, 18201⟩,
  -- The only exceptions shall be once at the inception of the visit (greeting) and once at the conclusion of the visit during departure;
  ⟨.duty, "The only exceptions", .yes, .no, "be once at the inception of the visit (greeting) and once at the conclusion of the visit during departure", [], (.fact "be once at the inception of the visit (greeting) and once at the conclusion of the visit during departure"), .review, 18202⟩,
  -- (k) Incarcerated or civilly committed individuals and visitors shall follow the orders of the officers assigned to the visiting room and its related areas;
  ⟨.duty, "Incarcerated or civilly committed individuals and visitors", .yes, .no, "follow the orders of the officers assigned to the visiting room and its related areas", [], (.fact "follow the orders of the officers assigned to the visiting room and its related areas"), .review, 18203⟩,
  -- (l) No article(s), with the exception of food and beverage items as described in 103 CMR 483.07(4)(o), shall be passed between visitors and incarcerated or civilly committed individuals;
  ⟨.ban, "article(s), with the exception of food and beverage items as described in 103 CMR 483.07(4)(o)", .yes, .no, "be passed between visitors and incarcerated or civilly committed individuals", [], (.fact "be passed between visitors and incarcerated or civilly committed individuals"), .review, 18204⟩,
  -- (m) Incarcerated or civilly committed individuals and visitors are responsible for cleaning up and throwing away trash, leftover vending machine items, or wrappers or purchased items during the visit;
  ⟨.statement, "", .yes, .no, "(m) Incarcerated or civilly committed individuals and visitors are responsible for cleaning up and throwing away trash, leftover vending machine items, or wrappers or purchased items during the visit;", [], (.fact "(m) Incarcerated or civilly committed individuals and visitors are responsible for cleaning up and throwing away trash, leftover vending machine items, or wrappers or purchased items during the visit;"), .nonoperative, 18205⟩,
  -- (n) No cross visiting (visiting an incarcerated or civilly committed individual other than the specifically approved incarcerated or civilly committed individual) is permitted between incarcerated or civilly committed individuals and visitors;
  ⟨.statement, "", .yes, .no, "(n) No cross visiting (visiting an incarcerated or civilly committed individual other than the specifically approved incarcerated or civilly committed individual) is permitted between incarcerated or civilly committed individuals and visitors;", [], (.fact "(n) No cross visiting (visiting an incarcerated or civilly committed individual other than the specifically approved incarcerated or civilly committed individual) is permitted between incarcerated or civilly committed individuals and visitors;"), .nonoperative, 18206⟩,
  -- (o) If available, visitors may purchase a beverage or food item and deliver it to the incarcerated or civilly committed individual they are visiting.
  ⟨.permission, "visitors", (.fact "If available"), .no, "purchase a beverage or food item and deliver it to the incarcerated or civilly committed individual they are visiting", [], (.fact "purchase a beverage or food item and deliver it to the incarcerated or civilly committed individual they are visiting"), .review, 18207⟩,
  -- The visitor and incarcerated or civilly committed individual shall not be permitted to share any beverage or food item at any time;
  ⟨.ban, "The visitor and incarcerated or civilly committed individual", .yes, .no, "be permitted to share any beverage or food item at any time", [], (.fact "be permitted to share any beverage or food item at any time"), .review, 18208⟩,
  -- (p) At no time shall visitors and/or incarcerated or civilly committed individuals be allowed to change seats, unless directed to or given permission by a visiting room staff member;
  ⟨.duty, "At no time", .yes, (.fact "unless directed to or given permission by a visiting room staff member"), "visitors and/or incarcerated or civilly committed individuals be allowed to change seats", [], (.fact "visitors and/or incarcerated or civilly committed individuals be allowed to change seats"), .review, 18209⟩,
  -- (q) Interactions between an incarcerated or civilly committed individual and the visitor of another incarcerated or civilly committed individual or between visitors are not allowed;
  ⟨.ban, "Interactions between an incarcerated or civilly committed individual and the visitor of another incarcerated or civilly committed individual or between visitors", .yes, .no, "(q) Interactions between an incarcerated or civilly committed individual and the visitor of another incarcerated or civilly committed individual or between visitors are not allowed;", [], (.fact "(q) Interactions between an incarcerated or civilly committed individual and the visitor of another incarcerated or civilly committed individual or between visitors are not allowed;"), .review, 18210⟩,
  -- (r) Possession or use of tobacco or alcohol products or unauthorized controlled substances is prohibited;
  ⟨.ban, "Possession or use of tobacco or alcohol products or unauthorized controlled substances", .yes, .no, "(r) Possession or use of tobacco or alcohol products or unauthorized controlled substances is prohibited;", [], (.fact "(r) Possession or use of tobacco or alcohol products or unauthorized controlled substances is prohibited;"), .review, 18211⟩,
  -- (s) Parents or legal guardians shall be responsible for an accompanying child's actions and behavior at all times.
  ⟨.duty, "Parents or legal guardians", .yes, .no, "be responsible for an accompanying child's actions and behavior at all times", [], (.fact "be responsible for an accompanying child's actions and behavior at all times"), .review, 18212⟩,
  -- Children shall not be allowed to engage in disruptive behavior or to roam the visiting room or lobby unattended.
  ⟨.ban, "Children", .yes, .no, "be allowed to engage in disruptive behavior or to roam the visiting room or lobby unattended", [], (.fact "be allowed to engage in disruptive behavior or to roam the visiting room or lobby unattended"), .review, 18213⟩,
  -- This type of behavior may be grounds for termination of the visit;
  ⟨.permission, "This type of behavior", .yes, .no, "be grounds for termination of the visit", [], (.fact "be grounds for termination of the visit"), .review, 18214⟩,
  -- (t) Visitors utilizing the restroom facilities or designated nursing areas may be subject to a personal search prior to and upon reentering the visiting room area.
  ⟨.permission, "Visitors utilizing the restroom facilities or designated nursing areas", (.both (.fact "subject to a personal search prior to") (.fact "upon reentering the visiting room area")), .no, "be", [], (.fact "be"), .review, 18215⟩,
  -- Failure to comply shall result in termination of the visit and may result in the suspension of visiting privileges upon review by the Superintendent.
  ⟨.duty, "Failure to comply", (.fact "upon review by the Superintendent"), .no, "result in termination of the visit and may result in the suspension of visiting privileges", [], (.fact "result in termination of the visit and may result in the suspension of visiting privileges"), .review, 18216⟩,
  -- (5) Any disruptive action which threatens the security of the institution shall result in termination of the visit upon approval by the Shift Commander.
  ⟨.duty, "Any disruptive action", (.both (.fact "upon approval by the Shift Commander") (.fact "which threatens the security of the institution")), .no, "result in termination of the visit", [], (.fact "result in termination of the visit"), .review, 18217⟩,
  -- Following such incidents, each visiting area officer(s) shall submit a written report to the Superintendent before completing their tour of duty at that post.
  ⟨.duty, "Following such incidents, each visiting area officer(s)", .yes, .no, "submit a written report to the Superintendent before completing their tour of duty at that post", [], (.fact "submit a written report to the Superintendent before completing their tour of duty at that post"), .draft, 18218⟩,
  -- All details concerning the reason(s) for termination of the visit shall be noted.
  ⟨.duty, "All details concerning the reason(s) for termination of the visit", .yes, .no, "be noted", [], (.fact "be noted"), .review, 18219⟩,
  -- (6) All institution visiting rules shall be enforced.
  ⟨.duty, "All institution visiting rules", .yes, .no, "be enforced", [], (.fact "be enforced"), .review, 18220⟩,
  -- (7) Each Superintendent shall post available forms of nearby public transportation, such as specific MBTA lines and busses, in a conspicuous location at the entrance or lobby of the institution.
  ⟨.duty, "Each Superintendent", .yes, .no, "post available forms of nearby public transportation, such as specific MBTA lines and busses, in a conspicuous location at the entrance or lobby of the institution", [], (.fact "post available forms of nearby public transportation, such as specific MBTA lines and busses, in a conspicuous location at the entrance or lobby of the institution"), .review, 18221⟩
]
def art1144 : Article := ⟨1144,"103 CMR 483.07",(art1144p0 ++ art1144p1)⟩

-- 103 CMR 483.08 https://www.mass.gov/regulations/103-CMR-48300-visiting-procedures
def art1145p0 : Array Rule := #[
  -- The responsibilities of the visiting area officer shall include, but are not limited to:
  ⟨.inclusion, "The responsibilities of the visiting area officer", .yes, .no, "but are not limited to", [], (.fact "but are not limited to"), .review, 18222⟩,
  -- (1) Maintaining safety and security;
  ⟨.statement, "", .yes, .no, "(1) Maintaining safety and security;", [], (.fact "(1) Maintaining safety and security;"), .nonoperative, 18223⟩,
  -- (2) Enforcing 103 CMR 483.00 and the institution's procedures on visiting;
  ⟨.statement, "", .yes, .no, "(2) Enforcing 103 CMR 483.00 and the institution's procedures on visiting;", [], (.fact "(2) Enforcing 103 CMR 483.00 and the institution's procedures on visiting;"), .nonoperative, 18224⟩,
  -- (3) Maintaining cleanliness and sanitation in the visiting room;
  ⟨.statement, "", .yes, .no, "(3) Maintaining cleanliness and sanitation in the visiting room;", [], (.fact "(3) Maintaining cleanliness and sanitation in the visiting room;"), .nonoperative, 18225⟩,
  -- (4) Appropriately processing and providing all required information to visitors;
  ⟨.statement, "", .yes, .no, "(4) Appropriately processing and providing all required information to visitors;", [], (.fact "(4) Appropriately processing and providing all required information to visitors;"), .nonoperative, 18226⟩,
  -- and (5) Supervising the incarcerated or civilly committed individuals and visitors.
  ⟨.statement, "", .yes, .no, "and (5) Supervising the incarcerated or civilly committed individuals and visitors.", [], (.fact "and (5) Supervising the incarcerated or civilly committed individuals and visitors."), .nonoperative, 18227⟩
]
def art1145 : Article := ⟨1145,"103 CMR 483.08",art1145p0⟩

-- 103 CMR 483.09 https://www.mass.gov/regulations/103-CMR-48300-visiting-procedures
def art1146p0 : Array Rule := #[
  -- Each Superintendent shall develop institution procedures as required for incarcerated individuals in maximum security and incarcerated and civilly committed individuals in a special visiting population under their jurisdiction, which shall include but not be limited to:
  ⟨.duty, "Each Superintendent", .yes, .no, "develop institution procedures as required for incarcerated individuals in maximum security and incarcerated and civilly committed individuals in a special visiting population under their jurisdiction, which shall include but not be limited to", [], (.fact "develop institution procedures as required for incarcerated individuals in maximum security and incarcerated and civilly committed individuals in a special visiting population under their jurisdiction, which shall include but not be limited to"), .review, 18228⟩,
  -- (1) Designation of an area for visiting;
  ⟨.statement, "", .yes, .no, "(1) Designation of an area for visiting;", [], (.fact "(1) Designation of an area for visiting;"), .nonoperative, 18229⟩,
  -- (2) Provision for devices, if any, to preclude physical contact, which may be necessary to satisfy security requirements;
  ⟨.permission, "Provision for devices, to preclude physical contact", (.both (.fact "if any") (.fact "which")), .no, "be necessary to satisfy security requirements", [], (.fact "be necessary to satisfy security requirements"), .review, 18230⟩,
  -- (3) Provisions for special visits with attorneys, law students, paralegals, private investigators, and members of the clergy;
  ⟨.statement, "", .yes, .no, "(3) Provisions for special visits with attorneys, law students, paralegals, private investigators, and members of the clergy;", [], (.fact "(3) Provisions for special visits with attorneys, law students, paralegals, private investigators, and members of the clergy;"), .nonoperative, 18231⟩,
  -- (4) Incarcerated and civilly committed individuals in a special visiting population shall be afforded three visiting periods per week, with at least one period on a weekday evening, and at least one period on the weekend (unless serving a sanction of loss of visits).
  ⟨.duty, "Incarcerated and civilly committed individuals in a special visiting population", .yes, (.fact "unless serving a sanction of loss of visits)"), "be afforded three visiting periods per week, with at least one period on a weekday evening, and at least one period on the weekend (", [], (.fact "be afforded three visiting periods per week, with at least one period on a weekday evening, and at least one period on the weekend ("), .review, 18232⟩,
  -- At least one visiting period shall be provided on any Holiday.
  ⟨.duty, "At least one visiting period", .yes, .no, "be provided on any Holiday", [], (.fact "be provided on any Holiday"), .review, 18233⟩,
  -- The Superintendent shall determine the time and duration of visiting periods, commensurate with the safety and security needs of the institution and special visiting population.
  ⟨.duty, "The Superintendent", .yes, .no, "determine the time and duration of visiting periods, commensurate with the safety and security needs of the institution and special visiting population", [], (.fact "determine the time and duration of visiting periods, commensurate with the safety and security needs of the institution and special visiting population"), .review, 18234⟩,
  -- (5) Incarcerated and civilly committed individuals in maximum security shall be afforded three visiting periods per week, with at least one period on a weekday evening, and at least one period on the weekend (unless serving a sanction of loss of visits).
  ⟨.duty, "Incarcerated and civilly committed individuals in maximum security", .yes, (.fact "unless serving a sanction of loss of visits)"), "be afforded three visiting periods per week, with at least one period on a weekday evening, and at least one period on the weekend (", [], (.fact "be afforded three visiting periods per week, with at least one period on a weekday evening, and at least one period on the weekend ("), .review, 18235⟩,
  -- The Superintendent shall allow for at least one visiting period to be provided on any Holiday.
  ⟨.duty, "The Superintendent", .yes, .no, "allow for at least one visiting period to be provided on any Holiday", [], (.fact "allow for at least one visiting period to be provided on any Holiday"), .draft, 18236⟩,
  -- The Superintendent shall, on such Holidays, determine the time and duration of visiting periods, commensurate with the safety and security needs of the institution.
  ⟨.duty, "The Superintendent", .yes, .no, "on such Holidays, determine the time and duration of visiting periods, commensurate with the safety and security needs of the institution", [], (.fact "on such Holidays, determine the time and duration of visiting periods, commensurate with the safety and security needs of the institution"), .review, 18237⟩
]
def art1146 : Article := ⟨1146,"103 CMR 483.09",art1146p0⟩

-- 103 CMR 483.10 https://www.mass.gov/regulations/103-CMR-48300-visiting-procedures
def art1147p0 : Array Rule := #[
  -- Each Superintendent shall develop institution procedures to ensure a systematic approach to the requests and approval process of visitors.
  ⟨.duty, "Each Superintendent", .yes, .no, "develop institution procedures to ensure a systematic approach to the requests and approval process of visitors", [], (.fact "develop institution procedures to ensure a systematic approach to the requests and approval process of visitors"), .review, 18238⟩,
  -- The Commissioner may authorize an additional system for the delivery of requests and visitor approval process through electronic means.
  ⟨.permission, "The Commissioner", .yes, .no, "authorize an additional system for the delivery of requests and visitor approval process through electronic means", [], (.fact "authorize an additional system for the delivery of requests and visitor approval process through electronic means"), .review, 18239⟩,
  -- It is the Department's policy not to restrict visiting to prescribed classes of persons such as incarcerated or civilly committed individuals' relatives or friends, or prior acquaintances.
  ⟨.statement, "", .yes, .no, "It is the Department's policy not to restrict visiting to prescribed classes of persons such as incarcerated or civilly committed individuals' relatives or friends, or prior acquaintances.", [], (.fact "It is the Department's policy not to restrict visiting to prescribed classes of persons such as incarcerated or civilly committed individuals' relatives or friends, or prior acquaintances."), .nonoperative, 18240⟩,
  -- Each incarcerated or civilly committed individual shall be allowed a maximum of 20 preapproved adult visitors.
  ⟨.duty, "Each incarcerated or civilly committed individual", .yes, .no, "be allowed a maximum of 20 preapproved adult visitors", [], (.fact "be allowed a maximum of 20 preapproved adult visitors"), .review, 18241⟩,
  -- Although minors do not require preapproval, the guidelines outlined in 103 CMR 483.10(10) must be met prior to the allowance of minor visitation.
  ⟨.duty, "Although minors do not require preapproval, the guidelines outlined in 103 CMR 483.10(10)", .yes, .no, "be met prior to the allowance of minor visitation", [], (.fact "be met prior to the allowance of minor visitation"), .review, 18242⟩,
  -- The preapproved visitors may consist of a combination of immediate family members and/or friends.
  ⟨.permission, "The preapproved visitors", .yes, .no, "consist of a combination of immediate family members and/or friends", [], (.fact "consist of a combination of immediate family members and/or friends"), .review, 18243⟩,
  -- This list may be revised upon an incarcerated or civilly committed individual's request four times per year.
  ⟨.permission, "This list", (.fact "upon an incarcerated or civilly committed individual's request four times per year"), .no, "be revised", [], (.fact "be revised"), .review, 18244⟩,
  -- Requests for changes shall be submitted on the Incarcerated/Civilly Committed Individual Visitor Listing Form available at each institution's library, and attached as Attachment #3 to 103 CMR 483.00: Visiting Procedures at each institution.
  ⟨.duty, "Requests for changes", .yes, .no, "be submitted on the Incarcerated/Civilly Committed Individual Visitor Listing Form available at each institution's library, and attached as Attachment #3 to 103 CMR 483.00: Visiting Procedures at each institution", [], (.fact "be submitted on the Incarcerated/Civilly Committed Individual Visitor Listing Form available at each institution's library, and attached as Attachment #3 to 103 CMR 483.00: Visiting Procedures at each institution"), .review, 18245⟩,
  -- Requests for changes shall be submitted to the Director of Security for processing during the months of February, May, August, and November.
  ⟨.duty, "Requests for changes", .yes, .no, "be submitted to the Director of Security for processing during the months of February, May, August, and November", [], (.fact "be submitted to the Director of Security for processing during the months of February, May, August, and November"), .review, 18246⟩,
  -- The Superintendent, in their discretion, may permit incarcerated or civilly committed individuals to submit change requests at other times and shall permit submission of such change requests where a compelling need has been demonstrated.
  ⟨.permission, "The Superintendent, in their discretion", (.fact "where a compelling need has been demonstrated"), .no, "permit incarcerated or civilly committed individuals to submit change requests at other times and shall permit submission of such change requests", [], (.fact "permit incarcerated or civilly committed individuals to submit change requests at other times and shall permit submission of such change requests"), .review, 18247⟩,
  -- The Director of Security shall process change requests within 30 days of receiving the request.
  ⟨.duty, "The Director of Security", .yes, .no, "process change requests within 30 days of receiving the request", [⟨"within 30 days",.le,30,1,"day"⟩], (.both (.fact "process change requests") (.quantity "elapsed | within 30 days of receiving the request" ⟨"within 30 days",.le,30,1,"day"⟩)), .review, 18248⟩,
  -- NOTE: If an incarcerated or civilly committed individual's immediate family exceeds 20 and the incarcerated or civilly committed individual only has immediate family on their list, then exceptions may be made to exceed this number, upon the written approval of the Superintendent.
  ⟨.permission, "NOTE: then exceptions", (.both (.fact "If an incarcerated or civilly committed individual's immediate family exceeds 20 and the incarcerated or civilly committed individual only has immediate family on their list") (.fact "upon the written approval of the Superintendent")), .no, "be made to exceed this number", [], (.fact "be made to exceed this number"), .review, 18249⟩,
  -- (1) The following restrictions on who may visit do apply:
  ⟨.permission, "The following restrictions on", (.fact "who"), .no, "visit do apply", [], (.fact "visit do apply"), .review, 18250⟩,
  -- (a) By statute (M.G.L. c. 127, § 36), no person except the Governor, a Member of the Governor's Council, a Member of the General Court, a Justice of the Supreme Judicial, Superior or District Court, the Attorney General, a District Attorney, the Commissioner, a Deputy Commissioner of Correction, a Member of the Parole Board, or a Parole or Probation Officer may visit a state correctional institution without the permission of the Superintendent or the Commissioner.
  ⟨.permission, "By statute (M.G.L. c. 127, § 36), no person a Member of the Governor's Council, a Member of the General Court, a Justice of the Supreme Judicial, Superior or District Court, the Attorney General, a District Attorney, the Commissioner, a Deputy Commissioner of Correction, a Member of the Parole Board, or a Parole or Probation Officer", .yes, (.fact "except the Governor"), "visit a state correctional institution without the permission of the Superintendent or the Commissioner", [], (.fact "visit a state correctional institution without the permission of the Superintendent or the Commissioner"), .review, 18251⟩,
  -- (b) By statute (M.G.L. c. 127, § 37) the Superintendent may refuse admission to a person who has permission to visit if, in the Superintendent's opinion, such admission would be injurious to the best interests of the institution.
  ⟨.permission, "By statute (M.G.L. c. 127, § 37) the Superintendent", (.fact "if, in the Superintendent's opinion, such admission would be injurious to the best interests of the institution"), .no, "refuse admission to a person who has permission to visit", [], (.fact "refuse admission to a person who has permission to visit"), .draft, 18252⟩,
  -- (c) Generally, no one may visit an incarcerated or civilly committed individual who is temporarily confined in an outside hospital (other than the Lemuel Shattuck Hospital Correctional Unit, which shall maintain its own visiting procedures).
  ⟨.permission, "Generally, no one", .yes, (.fact "other than the Lemuel Shattuck Hospital Correctional Unit, which shall maintain its own visiting procedures)"), "visit an incarcerated or civilly committed individual who is temporarily confined in an outside hospital (", [], (.fact "visit an incarcerated or civilly committed individual who is temporarily confined in an outside hospital ("), .review, 18253⟩,
  -- Incarcerated or civilly committed individuals who are admitted to an outside hospital and medically determined to be in critical condition or in imminent danger of death may be allowed to have visits if the Superintendent of the parent institution has provided written authorization, subject to the visiting policies and procedures of the outside hospital.
  ⟨.permission, "Incarcerated or civilly committed individuals", (.both (.fact "if the Superintendent of the parent institution has provided written authorization, subject to the visiting policies and procedures of the outside hospital") (.fact "who are admitted to an outside hospital and medically determined to be in critical condition or in imminent danger of death")), .no, "be allowed to have visits", [], (.fact "be allowed to have visits"), .review, 18254⟩,
  -- (d) Incarcerated or civilly committed individuals who have been medically paroled, but remain in Department custody, shall be allowed to have visits unless there is a compelling safety, security, and/or clinical contraindication to the visit.
  ⟨.duty, "Incarcerated or civilly committed individuals", (.fact "who have been medically paroled, but remain in Department custody"), (.fact "unless there is a compelling safety, security, and/or clinical contraindication to the visit"), "be allowed to have visits", [], (.fact "be allowed to have visits"), .review, 18255⟩,
  -- (e) Except for the officials listed in 103 CMR 483.10(1)(a), and except as provided by 103 CMR 486.00: Attorney Access at Massachusetts Correctional Institutions, persons wishing to visit a correctional institution to provide services to incarcerated or civilly committed individuals or to examine or report on incarcerated or civilly committed individuals or conditions must obtain prior permission to visit.
  ⟨.duty, "and persons wishing to visit a correctional institution to provide services to incarcerated or civilly committed individuals or to examine or report on incarcerated or civilly committed individuals or conditions", .yes, (.either (.fact "Except for the officials listed in 103 CMR 483.10(1)(a)") (.fact "except as provided by 103 CMR 486.00: Attorney Access at Massachusetts Correctional Institutions")), "obtain prior permission to visit", [], (.fact "obtain prior permission to visit"), .review, 18256⟩,
  -- Unless a Department regulation (e.g., 103 CMR 131.00: News Media Relations;
  ⟨.statement, "", .yes, .no, "Unless a Department regulation (e.g., 103 CMR 131.00: News Media Relations;", [], (.fact "Unless a Department regulation (e.g., 103 CMR 131.00: News Media Relations;"), .nonoperative, 18257⟩,
  -- 485.00: Volunteers and Volunteer Programs;
  ⟨.statement, "", .yes, .no, "485.00: Volunteers and Volunteer Programs;", [], (.fact "485.00: Volunteers and Volunteer Programs;"), .nonoperative, 18258⟩,
  -- 486.00: Attorney Access at Massachusetts Correctional Institutions) establishes a particular procedure for obtaining permission, such visitors shall apply to the Superintendent.
  ⟨.construction, "486.00: Attorney Access at Massachusetts Correctional Institutions) establishes a particular procedure for obtaining permission, such visitors", .yes, .no, "apply to the Superintendent", [], (.fact "apply to the Superintendent"), .review, 18259⟩,
  -- (f) Special Visits. Exceptions to the visiting schedule, duration of visits, the number of persons allowed to visit at one time, and/or other requests, may be considered under special circumstances (e.g., visitors who have traveled over 75 miles one way).
  ⟨.permission, "Special Visits. Exceptions to the visiting schedule, duration of visits, the number of persons allowed to visit at one time, and/or other requests", .yes, .no, "be considered under special circumstances (e.g., visitors who have traveled over 75 miles one way)", [], (.fact "be considered under special circumstances (e.g., visitors who have traveled over 75 miles one way)"), .review, 18260⟩,
  -- Such requests must be submitted in writing to the Superintendent or a designee.
  ⟨.duty, "Such requests", .yes, .no, "be submitted in writing to the Superintendent or a designee", [], (.fact "be submitted in writing to the Superintendent or a designee"), .review, 18261⟩
]
def art1147p1 : Array Rule := #[
  -- Special visit approval shall be documented, in writing, and a copy shall be sent to the requesting visitor, the incarcerated or civilly committed individual, the visitor processing area and outer control.
  ⟨.duty, "Special visit approval", .yes, .no, "be documented, in writing, and a copy shall be sent to the requesting visitor, the incarcerated or civilly committed individual, the visitor processing area and outer control", [], (.fact "be documented, in writing, and a copy shall be sent to the requesting visitor, the incarcerated or civilly committed individual, the visitor processing area and outer control"), .review, 18262⟩,
  -- Consideration for a special visit shall be at the Superintendent's discretion.
  ⟨.duty, "Consideration for a special visit", .yes, .no, "be at the Superintendent's discretion", [], (.fact "be at the Superintendent's discretion"), .review, 18263⟩,
  -- All visitors approved through such requests shall be subject to the preapproval process outlined in 103 CMR 483.10(1)(f) prior to entry into a Department institution.
  ⟨.status, "All visitors approved through such requests", (.fact "subject to the preapproval process outlined in 103 CMR 483.10(1)(f) prior to entry into a Department institution"), .no, "shall be", [], (.fact "shall be"), .review, 18264⟩,
  -- Upon commitment to a Department institution, an incarcerated or civilly committed individual shall be allowed to have two visitors and a reasonable number of visiting children pending the visitor pre approval process.
  ⟨.duty, "an incarcerated or civilly committed individual", (.fact "Upon commitment to a Department institution"), .no, "be allowed to have two visitors and a reasonable number of visiting children pending the visitor pre approval process", [], (.fact "be allowed to have two visitors and a reasonable number of visiting children pending the visitor pre approval process"), .review, 18265⟩,
  -- Incarcerated or civilly committed individuals shall submit an Incarcerated/Civilly Committed Individual Visitor Listing within 30 days of admission to the Department.
  ⟨.duty, "Incarcerated or civilly committed individuals", .yes, .no, "submit an Incarcerated/Civilly Committed Individual Visitor Listing within 30 days of admission to the Department", [⟨"within 30 days",.le,30,1,"day"⟩], (.both (.fact "submit an Incarcerated/Civilly Committed Individual Visitor Listing") (.quantity "elapsed | within 30 days of admission to the Department" ⟨"within 30 days",.le,30,1,"day"⟩)), .review, 18266⟩,
  -- However, visitors who are added to any subsequent Incarcerated/Civilly Committed Individual Visitor Lists shall not be allowed to visit until approved.
  ⟨.ban, "However, visitors", (.fact "who are added to any subsequent Incarcerated/Civilly Committed Individual Visitor Lists"), .no, "be allowed to visit until approved", [], (.fact "be allowed to visit until approved"), .review, 18267⟩,
  -- The two visitors allowed to visit pending the approval process shall become inactive after 40 business days if not properly approved through the application process.
  ⟨.duty, "The two visitors allowed to visit pending the approval process", (.fact "if not properly approved through the application process"), .no, "become inactive after 40 business days", [], (.fact "become inactive after 40 business days"), .draft, 18268⟩,
  -- Incarcerated/Civilly Committed Individual Visitor Listing shall be provided to each incarcerated or civilly committed individual at orientation.
  ⟨.duty, "Incarcerated/Civilly Committed Individual Visitor Listing", .yes, .no, "be provided to each incarcerated or civilly committed individual at orientation", [], (.fact "be provided to each incarcerated or civilly committed individual at orientation"), .review, 18269⟩,
  -- Prospective visitors shall complete and return the forms with a copy of current photo identification to the institution's Director of Security by mail or by submitting through an electronic application process if one becomes available.
  ⟨.duty, "Prospective visitors", (.fact "if one becomes available"), .no, "complete and return the forms with a copy of current photo identification to the institution's Director of Security by mail or by submitting through an electronic application process", [], (.fact "complete and return the forms with a copy of current photo identification to the institution's Director of Security by mail or by submitting through an electronic application process"), .review, 18270⟩,
  -- Where required per 103 CMR 483.13(2)(b) or (9), the prospective visitor shall also include medical documentation.
  ⟨.duty, "the prospective visitor", (.fact "Where required per 103 CMR 483.13(2)(b) or (9)"), .no, "also include medical documentation", [], (.fact "also include medical documentation"), .review, 18271⟩,
  -- The Director of Security or their designee shall approve or deny completed applications within 20 business days and thereafter mail their decision to the applicant.
  ⟨.duty, "The Director of Security or their designee", .yes, .no, "approve or deny completed applications within 20 business days and thereafter mail their decision to the applicant", [⟨"within 20 business days",.le,20,1,"business day"⟩], (.fact "approve or deny completed applications within 20 business days and thereafter mail their decision to the applicant"), .review, 18272⟩,
  -- (3) Prior to submitting the application to the Director of Security for final approval/disapproval, institution staff shall complete the following Criminal Justice Information System (CJIS) checks for potential visitors who submit a Visiting Application:
  ⟨.duty, "Prior to submitting the application to the Director of Security for final approval/disapproval, institution staff", .yes, .no, "complete the following Criminal Justice Information System (CJIS) checks for potential visitors who submit a Visiting Application", [], (.fact "complete the following Criminal Justice Information System (CJIS) checks for potential visitors who submit a Visiting Application"), .review, 18273⟩,
  -- (a) Board of Probation (BOP) report;
  ⟨.statement, "", .yes, .no, "(a) Board of Probation (BOP) report;", [], (.fact "(a) Board of Probation (BOP) report;"), .nonoperative, 18274⟩,
  -- (b) Warrant Management System (WMS) warrant check;
  ⟨.statement, "", .yes, .no, "(b) Warrant Management System (WMS) warrant check;", [], (.fact "(b) Warrant Management System (WMS) warrant check;"), .nonoperative, 18275⟩,
  -- (c) Wanted/Missing Person/Vehicle (QWA) warrant check (also known as NCIC).
  ⟨.statement, "", .yes, .no, "(c) Wanted/Missing Person/Vehicle (QWA) warrant check (also known as NCIC).", [], (.fact "(c) Wanted/Missing Person/Vehicle (QWA) warrant check (also known as NCIC)."), .nonoperative, 18276⟩,
  -- (4) Victim Notification Registry (VNR) checks of the potential visitor will be completed by the Victim Services Unit.
  ⟨.procedure, "Victim Notification Registry (VNR) checks of the potential visitor", .yes, .no, "be completed by the Victim Services Unit", [], (.fact "be completed by the Victim Services Unit"), .review, 18277⟩,
  -- (5) Upon receipt of a Visitor Application, the Director of Security shall review the application.
  ⟨.duty, "the Director of Security", (.fact "Upon receipt of a Visitor Application"), .no, "review the application", [], (.fact "review the application"), .draft, 18278⟩,
  -- An improper and/or incomplete application shall be returned to the individual submitting the application.
  ⟨.duty, "An improper and/or incomplete application", .yes, .no, "be returned to the individual submitting the application", [], (.fact "be returned to the individual submitting the application"), .review, 18279⟩,
  -- The reason for the returned application shall be included as well as the need for resubmittal.
  ⟨.duty, "The reason for the returned application", .yes, .no, "be included as well as the need for resubmittal", [], (.fact "be included as well as the need for resubmittal"), .review, 18280⟩,
  -- After consulting with any necessary staff, the Director of Security shall make the final decision.
  ⟨.duty, "the Director of Security", (.fact "After consulting with any necessary staff"), .no, "make the final decision", [], (.fact "make the final decision"), .review, 18281⟩,
  -- The Superintendent shall designate a staff member to complete random subsequent checks at least quarterly.
  ⟨.duty, "The Superintendent", .yes, .no, "designate a staff member to complete random subsequent checks at least quarterly", [], (.fact "designate a staff member to complete random subsequent checks at least quarterly"), .draft, 18282⟩,
  -- (6) If the application is approved or denied, the visitor's name and status shall be entered on the Incarcerated/Civilly Committed Individual Visitor Listing which shall be maintained at a central location as determined by the Superintendent.
  ⟨.duty, "the visitor's name and status", (.fact "If the application is approved or denied"), .no, "be entered on the Incarcerated/Civilly Committed Individual Visitor Listing which shall be maintained at a central location as determined by the Superintendent", [], (.fact "be entered on the Incarcerated/Civilly Committed Individual Visitor Listing which shall be maintained at a central location as determined by the Superintendent"), .review, 18283⟩,
  -- This location shall be accessible to staff processing visits.
  ⟨.duty, "This location", .yes, .no, "be accessible to staff processing visits", [], (.fact "be accessible to staff processing visits"), .review, 18284⟩,
  -- (7) The prospective visitor shall be notified in writing of an approval or, in the case of a denial, the reason(s) for a denial, through the Visitor Status Notification Form (available at www.mass.gov/doc, and at each institution's library, attached as Attachment #4 to 103 CMR 483.00) The prospective visitor may appeal a denial in writing to the Superintendent.
  ⟨.duty, "The prospective visitor", .yes, .no, "be notified in writing of an approval or, in the case of a denial, the reason(s) for a denial, through the Visitor Status Notification Form (available at www.mass.gov/doc, and at each institution's library, attached as Attachment #4 to 103 CMR 483.00) The prospective visitor may appeal a denial in writing to the Superintendent", [], (.fact "be notified in writing of an approval or, in the case of a denial, the reason(s) for a denial, through the Visitor Status Notification Form (available at www.mass.gov/doc, and at each institution's library, attached as Attachment #4 to 103 CMR 483.00) The prospective visitor may appeal a denial in writing to the Superintendent"), .review, 18285⟩
]
def art1147p2 : Array Rule := #[
  -- The incarcerated or civilly committed individual shall be notified in writing whether the visitor has been approved or denied.
  ⟨.duty, "The incarcerated or civilly committed individual", .yes, .no, "be notified in writing whether the visitor has been approved or denied", [], (.fact "be notified in writing whether the visitor has been approved or denied"), .review, 18286⟩,
  -- (8) Reasons for denial may include, but are not limited to the following:
  ⟨.permission, "Reasons for denial", .yes, .no, "include, but are not limited to the following", [], (.fact "include, but are not limited to the following"), .review, 18287⟩,
  -- (a) The prospective visitor poses a direct threat to the safety, security and/or orderly operation of the institution;
  ⟨.statement, "", .yes, .no, "(a) The prospective visitor poses a direct threat to the safety, security and/or orderly operation of the institution;", [], (.fact "(a) The prospective visitor poses a direct threat to the safety, security and/or orderly operation of the institution;"), .nonoperative, 18288⟩,
  -- (b) If the prospective visitor is a victim of the incarcerated or civilly committed individual or a family member of the victim, the guidelines outlined in 103 CMR 483.10(10)(f) shall be followed prior to rendering of a final decision;
  ⟨.duty, "the guidelines outlined in 103 CMR 483.10(10)(f)", (.fact "If the prospective visitor is a victim of the incarcerated or civilly committed individual or a family member of the victim"), .no, "be followed prior to rendering of a final decision", [], (.fact "be followed prior to rendering of a final decision"), .review, 18289⟩,
  -- (c) The prospective visitor is discovered to have a previously disclosed felony conviction or is convicted of a new felony.
  ⟨.statement, "", .yes, .no, "(c) The prospective visitor is discovered to have a previously disclosed felony conviction or is convicted of a new felony.", [], (.fact "(c) The prospective visitor is discovered to have a previously disclosed felony conviction or is convicted of a new felony."), .nonoperative, 18290⟩,
  -- However, the Superintendent has the discretion to approve a visitor based on the severity and date of previous felony convictions in accordance with 103 CMR 483.10;
  ⟨.statement, "", .yes, .no, "However, the Superintendent has the discretion to approve a visitor based on the severity and date of previous felony convictions in accordance with 103 CMR 483.10;", [], (.fact "However, the Superintendent has the discretion to approve a visitor based on the severity and date of previous felony convictions in accordance with 103 CMR 483.10;"), .nonoperative, 18291⟩,
  -- (d) The prospective visitor has previously introduced contraband into a correctional institution;
  ⟨.statement, "", .yes, .no, "(d) The prospective visitor has previously introduced contraband into a correctional institution;", [], (.fact "(d) The prospective visitor has previously introduced contraband into a correctional institution;"), .nonoperative, 18292⟩,
  -- (e) The prospective visitor is listed as an approved visitor on another incarcerated or civilly committed individual's visitation list within the Department, except where a prospective visitor requests to visit multiple immediate family members who are incarcerated;
  ⟨.statement, "", .yes, .no, "(e) The prospective visitor is listed as an approved visitor on another incarcerated or civilly committed individual's visitation list within the Department, except where a prospective visitor requests to visit multiple immediate family members who are incarcerated;", [], (.fact "(e) The prospective visitor is listed as an approved visitor on another incarcerated or civilly committed individual's visitation list within the Department, except where a prospective visitor requests to visit multiple immediate family members who are incarcerated;"), .nonoperative, 18293⟩,
  -- (f) The prospective visitor has active felony charges or warrants pending;
  ⟨.statement, "", .yes, .no, "(f) The prospective visitor has active felony charges or warrants pending;", [], (.fact "(f) The prospective visitor has active felony charges or warrants pending;"), .nonoperative, 18294⟩,
  -- (g) The prospective visitor provides false information on the visitation application;
  ⟨.statement, "", .yes, .no, "(g) The prospective visitor provides false information on the visitation application;", [], (.fact "(g) The prospective visitor provides false information on the visitation application;"), .nonoperative, 18295⟩,
  -- (h) The prospective visitor is currently barred from entering any Department institution;
  ⟨.statement, "", .yes, .no, "(h) The prospective visitor is currently barred from entering any Department institution;", [], (.fact "(h) The prospective visitor is currently barred from entering any Department institution;"), .nonoperative, 18296⟩,
  -- (i) The prospective visitor has an active restraining order (209A) against the incarcerated or civilly committed individual or the incarcerated or civilly committed individual has an active restraining order against the prospective visitor;
  ⟨.statement, "", .yes, .no, "(i) The prospective visitor has an active restraining order (209A) against the incarcerated or civilly committed individual or the incarcerated or civilly committed individual has an active restraining order against the prospective visitor;", [], (.fact "(i) The prospective visitor has an active restraining order (209A) against the incarcerated or civilly committed individual or the incarcerated or civilly committed individual has an active restraining order against the prospective visitor;"), .nonoperative, 18297⟩,
  -- (j) The prospective visitor has previously assisted an incarcerated or civilly committed individual in a violation of institutional rules and regulations (e.g., violations of mail regulations, financial transactions regulations, and/or telephone access regulations, such as facilitating three-way telephone calls).
  ⟨.statement, "", .yes, .no, "(j) The prospective visitor has previously assisted an incarcerated or civilly committed individual in a violation of institutional rules and regulations (e.g., violations of mail regulations, financial transactions regulations, and/or telephone access regulations, such as facilitating three-way telephone calls).", [], (.fact "(j) The prospective visitor has previously assisted an incarcerated or civilly committed individual in a violation of institutional rules and regulations (e.g., violations of mail regulations, financial transactions regulations, and/or telephone access regulations, such as facilitating three-way telephone calls)."), .nonoperative, 18298⟩,
  -- (9) If an incarcerated or civilly committed individual requests to delete a visitor from their visitor listing, the Incarcerated/Civilly Committed Individual Visitor Listing shall be completed and submitted to the Director of Security.
  ⟨.duty, "the Incarcerated/Civilly Committed Individual Visitor Listing", (.fact "If an incarcerated or civilly committed individual requests to delete a visitor from their visitor listing"), .no, "be completed and submitted to the Director of Security", [], (.fact "be completed and submitted to the Director of Security"), .review, 18299⟩,
  -- A Visitor Status Notification shall be completed and a copy forwarded to both the visitor and incarcerated or civilly committed individual.
  ⟨.duty, "A Visitor Status Notification", .yes, .no, "be completed and a copy forwarded to both the visitor and incarcerated or civilly committed individual", [], (.fact "be completed and a copy forwarded to both the visitor and incarcerated or civilly committed individual"), .review, 18300⟩,
  -- (10) Approval of visitors shall be at the Superintendent or designee's discretion, in accordance with the following guidelines:
  ⟨.duty, "Approval of visitors", .yes, .no, "be at the Superintendent or designee's discretion, in accordance with the following guidelines", [], (.fact "be at the Superintendent or designee's discretion, in accordance with the following guidelines"), .review, 18301⟩,
  -- (a) Children younger than 18 years old may visit without being on the incarcerated or civilly committed individual's approved visitor list, provided they are accompanied by a parent, legal guardian having physical custody and who is on the incarcerated or civilly committed individual's approved visiting list.
  ⟨.permission, "Children younger than 18 years old", .yes, .no, "visit without being on the incarcerated or civilly committed individual's approved visitor list, provided they are accompanied by a parent, legal guardian having physical custody and who is on the incarcerated or civilly committed individual's approved visiting list", [], (.fact "visit without being on the incarcerated or civilly committed individual's approved visitor list, provided they are accompanied by a parent, legal guardian having physical custody and who is on the incarcerated or civilly committed individual's approved visiting list"), .review, 18302⟩,
  -- Originals or copies of birth certificates or of official hospital records or other government-issued identification verifying the birth of the child, the date of birth of the child, and parent information, are required for children younger than 18 years old;
  ⟨.statement, "", .yes, .no, "Originals or copies of birth certificates or of official hospital records or other government-issued identification verifying the birth of the child, the date of birth of the child, and parent information, are required for children younger than 18 years old;", [], (.fact "Originals or copies of birth certificates or of official hospital records or other government-issued identification verifying the birth of the child, the date of birth of the child, and parent information, are required for children younger than 18 years old;"), .nonoperative, 18303⟩,
  -- (b) An adult who is not the parent or guardian having physical custody of the minor must submit a completed Minor Consent Form (available at www.mass.gov/doc, and at each institution's library, attached as Attachment #2 to 103 CMR 483.00).
  ⟨.duty, "An adult", (.fact "who is not the parent or guardian having physical custody of the minor"), .no, "submit a completed Minor Consent Form (available at www.mass.gov/doc, and at each institution's library, attached as Attachment #2 to 103 CMR 483.00)", [], (.fact "submit a completed Minor Consent Form (available at www.mass.gov/doc, and at each institution's library, attached as Attachment #2 to 103 CMR 483.00)"), .review, 18304⟩,
  -- The adult shall also provide the Superintendent copies of the minor's birth certificate or of an official hospital record or other government-issued identification verifying the birth of the child, the date of birth of the child, and parent information and obtain the Superintendent's approval prior to visiting with the minor.
  ⟨.duty, "The adult", .yes, .no, "also provide the Superintendent copies of the minor's birth certificate or of an official hospital record or other government-issued identification verifying the birth of the child, the date of birth of the child, and parent information and obtain the Superintendent's approval prior to visiting with the minor", [], (.fact "also provide the Superintendent copies of the minor's birth certificate or of an official hospital record or other government-issued identification verifying the birth of the child, the date of birth of the child, and parent information and obtain the Superintendent's approval prior to visiting with the minor"), .review, 18305⟩,
  -- Minor Consent Forms shall not need to be resubmitted upon the incarcerated individuals transfer to another Department institution;
  ⟨.ban, "Minor Consent Forms", (.fact "upon the incarcerated individuals transfer to another Department institution"), .no, "need to be resubmitted", [], (.fact "need to be resubmitted"), .review, 18306⟩,
  -- (c) Adults entering with a minor shall have the minor's original or a copy of the minor's birth certificate or an official hospital record or other government-issued identification verifying the birth of the child, the date of birth of the child, and parent information, and if the adult is not the parent or guardian, a copy of the approved Minor Consent Form with them each time they visit.
  ⟨.duty, "Adults entering with a minor", (.fact "if the adult is not the parent or guardian, a copy of the approved Minor Consent Form with them each time they visit"), .no, "have the minor's original or a copy of the minor's birth certificate or an official hospital record or other government-issued identification verifying the birth of the child, the date of birth of the child, and parent information, and", [], (.fact "have the minor's original or a copy of the minor's birth certificate or an official hospital record or other government-issued identification verifying the birth of the child, the date of birth of the child, and parent information, and"), .review, 18307⟩,
  -- An incarcerated or civilly committed individual may sign the Minor Consent Form if they are noted as the parent on the child's birth certificate;
  ⟨.permission, "An incarcerated or civilly committed individual", (.fact "if they are noted as the parent on the child's birth certificate"), .no, "sign the Minor Consent Form", [], (.fact "sign the Minor Consent Form"), .review, 18308⟩,
  -- (d) Members of the clergy, as authorized by the Chaplain or Superintendent, need not be placed on the Approved Visitors List;
  ⟨.statement, "", .yes, .no, "(d) Members of the clergy, as authorized by the Chaplain or Superintendent, need not be placed on the Approved Visitors List;", [], (.fact "(d) Members of the clergy, as authorized by the Chaplain or Superintendent, need not be placed on the Approved Visitors List;"), .nonoperative, 18309⟩
]
def art1147p3 : Array Rule := #[
  -- (e) Attorneys, law students, paralegals and/or private investigators need not be placed on the Approved Visitors List;
  ⟨.statement, "", .yes, .no, "(e) Attorneys, law students, paralegals and/or private investigators need not be placed on the Approved Visitors List;", [], (.fact "(e) Attorneys, law students, paralegals and/or private investigators need not be placed on the Approved Visitors List;"), .nonoperative, 18310⟩,
  -- (f) If the prospective visitor has been approved or denied, the name shall be entered on the incarcerated or civilly committed individual's visitor listing.
  ⟨.duty, "the name", (.fact "If the prospective visitor has been approved or denied"), .no, "be entered on the incarcerated or civilly committed individual's visitor listing", [], (.fact "be entered on the incarcerated or civilly committed individual's visitor listing"), .review, 18311⟩,
  -- If the prospective visitor is the victim, family member of a victim, or registered to receive notification concerning an incarcerated or civilly committed individual currently incarcerated, the Victim Services Unit shall be informed to provide additional information and guidance on the proper course of action.
  ⟨.duty, "family member of a victim, or registered to receive notification concerning an incarcerated or civilly committed individual currently incarcerated, the Victim Services Unit", (.fact "If the prospective visitor is the victim"), .no, "be informed to provide additional information and guidance on the proper course of action", [], (.fact "be informed to provide additional information and guidance on the proper course of action"), .review, 18312⟩,
  -- The Superintendent or designee shall make the final decision when a prospective visitor is initially denied.
  ⟨.duty, "The Superintendent or designee", (.fact "when a prospective visitor is initially denied"), .no, "make the final decision", [], (.fact "make the final decision"), .draft, 18313⟩,
  -- (11) The following shall apply for persons with past criminal felony convictions:
  ⟨.construction, "The following", .yes, .no, "apply for persons with past criminal felony convictions", [], (.fact "apply for persons with past criminal felony convictions"), .review, 18314⟩,
  -- (a) A visitor who is paroled or otherwise released from Department custody must obtain the permission of the Superintendent before visiting an incarcerated or civilly committed individual who is still confined.
  ⟨.duty, "A visitor", (.fact "who is paroled or otherwise released from Department custody"), .no, "obtain the permission of the Superintendent before visiting an incarcerated or civilly committed individual who is still confined", [], (.fact "obtain the permission of the Superintendent before visiting an incarcerated or civilly committed individual who is still confined"), .review, 18315⟩,
  -- (b) Incarcerated or civilly committed individual family members recently released from a correctional institution may not be considered for visitation approval for six months following release from incarceration;
  ⟨.construction, "Incarcerated or civilly committed individual family members recently released from a correctional institution", .yes, .no, "be considered for visitation approval for six months following release from incarceration", [], (.fact "be considered for visitation approval for six months following release from incarceration"), .review, 18316⟩,
  -- (c) Other visitor applicants with prior incarcerations who are not immediate family members may apply for visitation one year after release from confinement;
  ⟨.permission, "Other visitor applicants with prior incarcerations", (.fact "who are not immediate family members"), .no, "apply for visitation one year after release from confinement", [], (.fact "apply for visitation one year after release from confinement"), .review, 18317⟩,
  -- (d) The Superintendent or designee may deny the visitation applications of anyone with felony convictions if it is believed that the security of the institution or safety of individuals could be jeopardized.
  ⟨.permission, "The Superintendent or designee", (.fact "if it is believed that the security of the institution or safety of individuals could be jeopardized"), .no, "deny the visitation applications of anyone with felony convictions", [], (.fact "deny the visitation applications of anyone with felony convictions"), .review, 18318⟩,
  -- (12) The following shall also apply to current/former employees, contract staff, interns, and volunteers:
  ⟨.duty, "The following", .yes, .no, "also apply to current/former employees, contract staff, interns, and volunteers", [], (.fact "also apply to current/former employees, contract staff, interns, and volunteers"), .review, 18319⟩,
  -- (a) Current or former employees of the Department, of contract agencies, and former Department interns shall not be approved to visit an incarcerated or civilly committed individual unless they are immediate family members of the incarcerated or civilly committed individual or if they left their service to the Department in good standing.
  ⟨.ban, "Current or former employees of the Department, of contract agencies, and former Department interns", .yes, (.either (.fact "unless they are immediate family members of the incarcerated or civilly committed individual") (.fact "if they left their service to the Department in good standing")), "be approved to visit an incarcerated or civilly committed individual", [], (.fact "be approved to visit an incarcerated or civilly committed individual"), .review, 18320⟩,
  -- In such cases, the Superintendent, in their discretion, may grant approval.
  ⟨.permission, "In such cases, the Superintendent, in their discretion", .yes, .no, "grant approval", [], (.fact "grant approval"), .draft, 18321⟩,
  -- If further extenuating circumstances exist, a request may be submitted in writing to the Superintendent;
  ⟨.permission, "a request", (.fact "If further extenuating circumstances exist"), .no, "be submitted in writing to the Superintendent", [], (.fact "be submitted in writing to the Superintendent"), .review, 18322⟩,
  -- (b) If the prospective visitor's separation from the Department was due to a violation of Department policy or state law, whether or not prosecution occurred, visitation requests shall not be considered for at least a minimum period of one year, depending on the severity of the violation;
  ⟨.construction, "whether or not prosecution occurred, visitation requests", (.fact "If the prospective visitor's separation from the Department was due to a violation of Department policy or state law"), .no, "be considered for at least a minimum period of one year, depending on the severity of the violation", [], (.fact "be considered for at least a minimum period of one year, depending on the severity of the violation"), .review, 18323⟩,
  -- (c) Prospective visitors who are or have been volunteers may be considered for visitation approval upon written authorization from the Superintendent.
  ⟨.permission, "Prospective visitors", (.both (.fact "upon written authorization from the Superintendent") (.fact "who are or have been volunteers")), .no, "be considered for visitation approval", [], (.fact "be considered for visitation approval"), .review, 18324⟩,
  -- (13) Visitors may not be placed on more than one incarcerated or civilly committed individual's visiting list at the same institution or visit an incarcerated or civilly committed individual at another institution unless the incarcerated or civilly committed individual(s) are immediate family members of the visitor.
  ⟨.ban, "Visitors", .yes, (.fact "unless the incarcerated or civilly committed individual(s) are immediate family members of the visitor"), "be placed on more than one incarcerated or civilly committed individual's visiting list at the same institution or visit an incarcerated or civilly committed individual at another institution", [], (.fact "be placed on more than one incarcerated or civilly committed individual's visiting list at the same institution or visit an incarcerated or civilly committed individual at another institution"), .review, 18325⟩,
  -- All other visitors must submit a request, in writing.
  ⟨.duty, "All other visitors", .yes, .no, "submit a request, in writing", [], (.fact "submit a request, in writing"), .draft, 18326⟩,
  -- The Superintendent may approve or deny the request in writing based on the safety, security, and /or order of the institution.
  ⟨.permission, "The Superintendent", .yes, .no, "approve or deny the request in writing based on the safety, security, and /or order of the institution", [], (.fact "approve or deny the request in writing based on the safety, security, and /or order of the institution"), .review, 18327⟩,
  -- (14) No child who was a victim of the incarcerated or civilly committed individual's offense shall be authorized to visit without the authorization of the Commissioner or a designee.
  ⟨.ban, "child", (.fact "who was a victim of the incarcerated or civilly committed individual's offense"), .no, "be authorized to visit without the authorization of the Commissioner or a designee", [], (.fact "be authorized to visit without the authorization of the Commissioner or a designee"), .review, 18328⟩,
  -- (15) All copies of visitor applications shall be maintained in the institutional visitation file or electronically, clearly marked "approved" or "denied" with the signature of the Superintendent or a designee in accordance with the Massachusetts State wide Record Retention Schedule.
  ⟨.duty, "All copies of visitor applications", .yes, .no, "be maintained in the institutional visitation file or electronically, clearly marked \"approved\" or \"denied\" with the signature of the Superintendent or a designee in accordance with the Massachusetts State wide Record Retention Schedule", [], (.fact "be maintained in the institutional visitation file or electronically, clearly marked \"approved\" or \"denied\" with the signature of the Superintendent or a designee in accordance with the Massachusetts State wide Record Retention Schedule"), .review, 18329⟩,
  -- (16) Each institution shall maintain an electronic record of the names of all visitors admitted to the institution to visit incarcerated or civilly committed individuals through the Department's electronic information system .
  ⟨.duty, "Each institution", .yes, .no, "maintain an electronic record of the names of all visitors admitted to the institution to visit incarcerated or civilly committed individuals through the Department's electronic information system", [], (.fact "maintain an electronic record of the names of all visitors admitted to the institution to visit incarcerated or civilly committed individuals through the Department's electronic information system"), .review, 18330⟩
]
def art1147 : Article := ⟨1147,"103 CMR 483.10",((art1147p0 ++ art1147p1) ++ (art1147p2 ++ art1147p3))⟩

-- 103 CMR 483.11 https://www.mass.gov/regulations/103-CMR-48300-visiting-procedures
def art1148p0 : Array Rule := #[
  -- (1) Visitor processing shall begin 30 minutes before the start of the scheduled Visiting Period.
  ⟨.duty, "Visitor processing", .yes, .no, "begin 30 minutes before the start of the scheduled Visiting Period", [], (.fact "begin 30 minutes before the start of the scheduled Visiting Period"), .draft, 18331⟩,
  -- Deviations of this time frame must be approved by an Assistant Deputy Commissioner.
  ⟨.duty, "Deviations of this time frame", .yes, .no, "be approved by an Assistant Deputy Commissioner", [], (.fact "be approved by an Assistant Deputy Commissioner"), .review, 18332⟩,
  -- (2) Before being admitted to an institution, a visitor shall be required to produce identification which, in the opinion of the admitting officer(s), is adequate.
  ⟨.duty, "a visitor", (.fact "Before being admitted to an institution"), .no, "be required to produce identification which, in the opinion of the admitting officer(s), is adequate", [], (.fact "be required to produce identification which, in the opinion of the admitting officer(s), is adequate"), .review, 18333⟩,
  -- Acceptable identification for adult visitors shall include a current photographic identification, such as a valid state driver's license, a passport, a military identification card or official photographic identification cards originating from any state or federal agency, including government employee identification cards and Immigration and Customs Enforcement documents.
  ⟨.inclusion, "Acceptable identification for adult visitors", .yes, .no, "a current photographic identification, such as a valid state driver's license, a passport, a military identification card or official photographic identification cards originating from any state or federal agency, including government employee identification cards and Immigration and Customs Enforcement documents", [], (.fact "a current photographic identification, such as a valid state driver's license, a passport, a military identification card or official photographic identification cards originating from any state or federal agency, including government employee identification cards and Immigration and Customs Enforcement documents"), .review, 18334⟩,
  -- Prior to denying a visitor visiting privileges, or in cases in which the visitor's identification is questioned, the admitting officer shall notify the Shift Commander for final determination.
  ⟨.duty, "Prior to denying a visitor visiting privileges, or in cases in", (.fact "which the visitor's identification is questioned, the admitting officer"), .no, "notify the Shift Commander for final determination", [], (.fact "notify the Shift Commander for final determination"), .review, 18335⟩,
  -- Exceptions may be made by the Superintendent or a designee.
  ⟨.permission, "Exceptions", .yes, .no, "be made by the Superintendent or a designee", [], (.fact "be made by the Superintendent or a designee"), .review, 18336⟩,
  -- (3) The visitor shall be checked for pre approval against the incarcerated or civilly committed individual's visitor listing.
  ⟨.duty, "The visitor", .yes, .no, "be checked for pre approval against the incarcerated or civilly committed individual's visitor listing", [], (.fact "be checked for pre approval against the incarcerated or civilly committed individual's visitor listing"), .review, 18337⟩
]
def art1148 : Article := ⟨1148,"103 CMR 483.11",art1148p0⟩

-- 103 CMR 483.12 https://www.mass.gov/regulations/103-CMR-48300-visiting-procedures
def art1149p0 : Array Rule := #[
  -- (1) It is a felony in Massachusetts (M.G.L. c. 268, § 28) for any person to deliver any article to an incarcerated or civilly committed individual, procure any article to be delivered to an incarcerated or civilly committed individual, possess any article with intent to deliver it to an incarcerated or civilly committed individual, or to deposit or conceal any article with intent that an incarcerated or civilly committed individual shall obtain it, without the permission of the Superintendent or Commissioner.
  ⟨.duty, "It is a felony in Massachusetts (M.G.L. c. 268, § 28) for any person to deliver any article to an incarcerated or civilly committed individual, procure any article to be delivered to an incarcerated or civilly committed individual, possess any article with intent to deliver it to an incarcerated or civilly committed individual, or to deposit or conceal any article with intent", (.fact "that an incarcerated or civilly committed individual"), .no, "obtain it, without the permission of the Superintendent or Commissioner", [], (.fact "obtain it, without the permission of the Superintendent or Commissioner"), .review, 18338⟩,
  -- (2) Upon entering, visitors must disclose to the admitting or searching officer(s) any article they are carrying on their person except the clothes that they are wearing.
  ⟨.duty, "visitors", (.fact "Upon entering"), (.fact "except the clothes that they are wearing"), "disclose to the admitting or searching officer(s) any article they are carrying on their person", [], (.fact "disclose to the admitting or searching officer(s) any article they are carrying on their person"), .review, 18339⟩,
  -- Anyone who attempts to carry in or out of the institution any article without the knowledge of the admitting or searching officer(s) may be subject to arrest and loss of visiting privileges.
  ⟨.permission, "Anyone", (.both (.fact "subject to arrest and loss of visiting privileges") (.fact "who attempts to carry in or out of the institution any article without the knowledge of the admitting or searching officer(s)")), .no, "be", [], (.fact "be"), .review, 18340⟩,
  -- (3) Each visitor shall be asked by the admitting officer, before entrance into the institution, if they have any weapons, cuff keys, medication, cell phones, electronic devices, pagers or other contraband.
  ⟨.duty, "Each visitor", (.fact "if they have any weapons, cuff keys, medication, cell phones, electronic devices, pagers or other contraband"), .no, "be asked by the admitting officer, before entrance into the institution", [], (.fact "be asked by the admitting officer, before entrance into the institution"), .review, 18341⟩,
  -- All weapons shall be given to the officer prior to entry to the institution.
  ⟨.duty, "All weapons", .yes, .no, "be given to the officer prior to entry to the institution", [], (.fact "be given to the officer prior to entry to the institution"), .review, 18342⟩,
  -- No weapon requiring a license in order to be lawfully possessed shall be returned to the visitor unless the visitor can show proof of license.
  ⟨.ban, "weapon requiring a license in order to be lawfully possessed", .yes, (.fact "unless the visitor can show proof of license"), "be returned to the visitor", [], (.fact "be returned to the visitor"), .review, 18343⟩,
  -- (4) The provisions of 103 CMR 483.12(1) and (2) shall be posted at the entrance of the institution.
  ⟨.duty, "The provisions of 103 CMR 483.12(1) and (2)", .yes, .no, "be posted at the entrance of the institution", [], (.fact "be posted at the entrance of the institution"), .review, 18344⟩
]
def art1149 : Article := ⟨1149,"103 CMR 483.12",art1149p0⟩

-- 103 CMR 483.13 https://www.mass.gov/regulations/103-CMR-48300-visiting-procedures
def art1150p0 : Array Rule := #[
  -- (1) Each Superintendent shall have posted in the lobby or other entrance a large sign which reads "ALL VISITORS ARE SUBJECT TO BEING SEARCHED," and containing the same wording in Spanish, "TODAS LAS VISITAS ESTAN SUJETAS A REVISION."
  ⟨.duty, "Each Superintendent", (.fact "SUBJECT TO BEING SEARCHED,\" and containing the same wording in Spanish, \"TODAS LAS VISITAS ESTAN SUJETAS A REVISION.\""), .no, "have posted in the lobby or other entrance a large sign which reads \"ALL VISITORS ARE", [], (.fact "have posted in the lobby or other entrance a large sign which reads \"ALL VISITORS ARE"), .review, 18345⟩,
  -- (2) Visitors are allowed to bring in the following item(s) but must declare them to the processing officer.
  ⟨.duty, "Visitors are allowed to bring in the following item(s) but", .yes, .no, "declare them to the processing officer", [], (.fact "declare them to the processing officer"), .draft, 18346⟩,
  -- Items are to be carried in hand or in a clear plastic bag.
  ⟨.statement, "", .yes, .no, "Items are to be carried in hand or in a clear plastic bag.", [], (.fact "Items are to be carried in hand or in a clear plastic bag."), .nonoperative, 18347⟩,
  -- (a) Engagement rings, wedding rings/band, one religious medallion, and medical alert jewelry;
  ⟨.statement, "", .yes, .no, "(a) Engagement rings, wedding rings/band, one religious medallion, and medical alert jewelry;", [], (.fact "(a) Engagement rings, wedding rings/band, one religious medallion, and medical alert jewelry;"), .nonoperative, 18348⟩,
  -- (b) Visitors who are required to maintain life saving medication on their person (e.g., nitroglycerine, inhalers, and glucose tablets) shall obtain prior approval from the Superintendent to visit with such medication.
  ⟨.duty, "Visitors", (.fact "who"), .no, "maintain life saving medication on their person (e.g., nitroglycerine, inhalers, and glucose tablets) shall obtain prior approval from the Superintendent to visit with such medication", [], (.fact "maintain life saving medication on their person (e.g., nitroglycerine, inhalers, and glucose tablets) shall obtain prior approval from the Superintendent to visit with such medication"), .review, 18349⟩,
  -- The visitor shall submit to the Superintendent for review written evidence, signed by a health care professional, documenting the need for such medication.
  ⟨.duty, "The visitor", .yes, .no, "submit to the Superintendent for review written evidence, signed by a health care professional, documenting the need for such medication", [], (.fact "submit to the Superintendent for review written evidence, signed by a health care professional, documenting the need for such medication"), .draft, 18350⟩,
  -- Once substantiated, the Superintendent shall provide written approval to allow the visitor to enter the institution with the medication.
  ⟨.duty, "Once substantiated, the Superintendent", .yes, .no, "provide written approval to allow the visitor to enter the institution with the medication", [], (.fact "provide written approval to allow the visitor to enter the institution with the medication"), .draft, 18351⟩,
  -- The visitor shall be required to declare this medication and produce the Superintendent's written approval to the officer in charge of the visitor processing area prior to entering the pedestrian trap every time they visit.
  ⟨.duty, "The visitor", .yes, .no, "be required to declare this medication and produce the Superintendent's written approval to the officer in charge of the visitor processing area prior to entering the pedestrian trap every time they visit", [], (.fact "be required to declare this medication and produce the Superintendent's written approval to the officer in charge of the visitor processing area prior to entering the pedestrian trap every time they visit"), .review, 18352⟩,
  -- If this is the visitor's first time visiting a Department institution, the Shift Commander shall be notified for authorization to enter with the necessary medication.
  ⟨.duty, "the Shift Commander", (.fact "If this is the visitor's first time visiting a Department institution"), .no, "be notified for authorization to enter with the necessary medication", [], (.fact "be notified for authorization to enter with the necessary medication"), .review, 18353⟩,
  -- This one time approval shall be documented via an incident report and made available to processing staff.
  ⟨.duty, "This one time approval", .yes, .no, "be documented via an incident report and made available to processing staff", [], (.fact "be documented via an incident report and made available to processing staff"), .review, 18354⟩,
  -- The visitor shall be advised that they must obtain the required approval prior to their next visit.
  ⟨.duty, "The visitor", .yes, .no, "be advised that they must obtain the required approval prior to their next visit", [], (.fact "be advised that they must obtain the required approval prior to their next visit"), .review, 18355⟩,
  -- Visitors who have life saving medication shall keep it on their person at all times;
  ⟨.duty, "Visitors", (.fact "who have life saving medication"), .no, "keep it on their person at all times", [], (.fact "keep it on their person at all times"), .review, 18356⟩,
  -- (c) Items for Infants. Two plastic bottles with either formula, milk, water or juice, one empty sippy cup, two infant diapers and infant wipes in a clear plastic bag, one blanket, one pacifier, two clear plastic sealed containers of baby food, one plastic spoon and one bib;
  ⟨.statement, "", .yes, .no, "(c) Items for Infants. Two plastic bottles with either formula, milk, water or juice, one empty sippy cup, two infant diapers and infant wipes in a clear plastic bag, one blanket, one pacifier, two clear plastic sealed containers of baby food, one plastic spoon and one bib;", [], (.fact "(c) Items for Infants. Two plastic bottles with either formula, milk, water or juice, one empty sippy cup, two infant diapers and infant wipes in a clear plastic bag, one blanket, one pacifier, two clear plastic sealed containers of baby food, one plastic spoon and one bib;"), .nonoperative, 18357⟩,
  -- (d) A handkerchief; (e) Prescription eyeglasses (no case) and hearing aids.
  ⟨.statement, "", .yes, .no, "(d) A handkerchief; (e) Prescription eyeglasses (no case) and hearing aids.", [], (.fact "(d) A handkerchief; (e) Prescription eyeglasses (no case) and hearing aids."), .nonoperative, 18358⟩,
  -- ALL OTHER ITEMS REQUIRE PRIOR APPROVAL.
  ⟨.statement, "", .yes, .no, "ALL OTHER ITEMS REQUIRE PRIOR APPROVAL.", [], (.fact "ALL OTHER ITEMS REQUIRE PRIOR APPROVAL."), .nonoperative, 18359⟩,
  -- (3) Upon entering the pedestrian trap/processing area, the visitor must remove all outer garments, belt, shoes, etc., to be searched.
  ⟨.duty, "the visitor", (.fact "Upon entering the pedestrian trap/processing area"), .no, "remove all outer garments, belt, shoes, etc., to be searched", [], (.fact "remove all outer garments, belt, shoes, etc., to be searched"), .draft, 18360⟩,
  -- The visitor shall also remove all items in their pockets.
  ⟨.duty, "The visitor", .yes, .no, "also remove all items in their pockets", [], (.fact "also remove all items in their pockets"), .draft, 18361⟩,
  -- The officer assigned to the area shall inspect all items for contraband.
  ⟨.duty, "The officer assigned to the area", .yes, .no, "inspect all items for contraband", [], (.fact "inspect all items for contraband"), .draft, 18362⟩,
  -- (4) All visitors shall be searched at medium and maximum-security level institutions and may be searched at minimum/pre-release security levels prior to entering the visiting room.
  ⟨.duty, "All visitors", .yes, .no, "be searched at medium and maximum-security level institutions and may be searched at minimum/pre-release security levels prior to entering the visiting room", [], (.fact "be searched at medium and maximum-security level institutions and may be searched at minimum/pre-release security levels prior to entering the visiting room"), .review, 18363⟩,
  -- A search of non-attorney visitors may be conducted by a canine officer utilizing a passive drug detection canine.
  ⟨.permission, "A search of non-attorney visitors", .yes, .no, "be conducted by a canine officer utilizing a passive drug detection canine", [], (.fact "be conducted by a canine officer utilizing a passive drug detection canine"), .review, 18364⟩,
  -- Visitors may also be subject to scanning or inspection by a walk-through metal detector, handheld wand, and/or other similar equipment, devices, or tools.
  ⟨.permission, "Visitors", (.fact "subject to scanning or inspection by a walk-through metal detector, handheld wand, and/or other similar equipment, devices, or tools"), .no, "also be", [], (.fact "also be"), .review, 18365⟩,
  -- If a visitor fails the metal detector or other search, an additional search (e.g. personal search, hand-held wand, etc.) shall then be required prior to any entrance.
  ⟨.duty, "an additional search (e.g. personal search, hand-held wand, etc.)", (.fact "If a visitor fails the metal detector or other search"), .no, "then be required prior to any entrance", [], (.fact "then be required prior to any entrance"), .review, 18366⟩,
  -- Prior to the additional search, the officer in charge of the visitor processing area must be notified for approval.
  ⟨.duty, "Prior to the additional search, the officer in charge of the visitor processing area", .yes, .no, "be notified for approval", [], (.fact "be notified for approval"), .review, 18367⟩,
  -- (5) In addition to the metal detector search, medium and maximum-security institutions shall also require a personal search of the day in a sequence to be determined by the Shift Commander.
  ⟨.duty, "In addition to the metal detector search, medium and maximum-security institutions", .yes, .no, "also require a personal search of the day in a sequence to be determined by the Shift Commander", [], (.fact "also require a personal search of the day in a sequence to be determined by the Shift Commander"), .draft, 18368⟩
]
def art1150p1 : Array Rule := #[
  -- Visitors shall be granted the opportunity to leave the institution rather than submit to a personal search unless:
  ⟨.duty, "Visitors", .yes, (.fact "unless"), "be granted the opportunity to leave the institution rather than submit to a personal search", [], (.fact "be granted the opportunity to leave the institution rather than submit to a personal search"), .review, 18369⟩,
  -- (a) The employee has those arrest powers granted by the authority of M.G.L. c. 127, § 127 and;
  ⟨.statement, "", .yes, .no, "(a) The employee has those arrest powers granted by the authority of M.G.L. c. 127, § 127 and;", [], (.fact "(a) The employee has those arrest powers granted by the authority of M.G.L. c. 127, § 127 and;"), .nonoperative, 18370⟩,
  -- (b) The employee has probable cause to believe that the visitor has committed an arrestable offense;
  ⟨.statement, "", .yes, .no, "(b) The employee has probable cause to believe that the visitor has committed an arrestable offense;", [], (.fact "(b) The employee has probable cause to believe that the visitor has committed an arrestable offense;"), .nonoperative, 18371⟩,
  -- and, (c) The employee has probable cause to believe that the visitor has physical evidence concealed on their person.
  ⟨.statement, "", .yes, .no, "and, (c) The employee has probable cause to believe that the visitor has physical evidence concealed on their person.", [], (.fact "and, (c) The employee has probable cause to believe that the visitor has physical evidence concealed on their person."), .nonoperative, 18372⟩,
  -- Under these conditions, a personal search incident to arrest may be conducted.
  ⟨.permission, "Under these conditions, a personal search incident to arrest", .yes, .no, "be conducted", [], (.fact "be conducted"), .review, 18373⟩,
  -- (6) If during any search contraband is found, the Shift Commander shall be notified immediately for appropriate action.
  ⟨.duty, "the Shift Commander", (.fact "If during any search contraband is found"), .no, "be notified immediately for appropriate action", [], (.fact "be notified immediately for appropriate action"), .review, 18374⟩,
  -- Based on the circumstances and type of contraband found, the Shift Commander may either allow the visit to proceed or bar the visitor from entry into the institution.
  ⟨.permission, "Based on the circumstances and type of contraband found, the Shift Commander", .yes, .no, "either allow the visit to proceed or bar the visitor from entry into the institution", [], (.fact "either allow the visit to proceed or bar the visitor from entry into the institution"), .review, 18375⟩,
  -- (7) If the contraband is of a criminal nature (e.g., weapons, drugs):
  ⟨.statement, "", .yes, .no, "(7) If the contraband is of a criminal nature (e.g., weapons, drugs):", [], (.fact "(7) If the contraband is of a criminal nature (e.g., weapons, drugs):"), .nonoperative, 18376⟩,
  -- (a) The Shift Commander may temporarily detain the visitor(s) until the police arrive and take any further action deemed necessary;
  ⟨.permission, "The Shift Commander", .yes, .no, "temporarily detain the visitor(s) until the police arrive and take any further action deemed necessary", [], (.fact "temporarily detain the visitor(s) until the police arrive and take any further action deemed necessary"), .review, 18377⟩,
  -- (b) The Shift Commander may, with the approval of the Superintendent, contact the state or local police immediately for arrest, transportation, booking and processing;
  ⟨.permission, "The Shift Commander", .yes, .no, "with the approval of the Superintendent, contact the state or local police immediately for arrest, transportation, booking and processing", [], (.fact "with the approval of the Superintendent, contact the state or local police immediately for arrest, transportation, booking and processing"), .review, 18378⟩,
  -- (c) An incident report shall be generated by the processing officer and a copy provided to the responding police agency as soon as possible, but before the end of the officer's shift;
  ⟨.duty, "An incident report", .yes, .no, "be generated by the processing officer and a copy provided to the responding police agency as soon as possible, but before the end of the officer's shift", [], (.fact "be generated by the processing officer and a copy provided to the responding police agency as soon as possible, but before the end of the officer's shift"), .review, 18379⟩,
  -- (d) Any contraband found by the processing officer on the visitor shall be seized by the officer, bagged and labeled with the officer's name, institution, identity of the visitor and the date the contraband was seized.
  ⟨.duty, "Any contraband found by the processing officer on the visitor", .yes, .no, "be seized by the officer, bagged and labeled with the officer's name, institution, identity of the visitor and the date the contraband was seized", [], (.fact "be seized by the officer, bagged and labeled with the officer's name, institution, identity of the visitor and the date the contraband was seized"), .review, 18380⟩,
  -- The processing officer shall sign a statement verifying the contents and the chain of custody.
  ⟨.duty, "The processing officer", .yes, .no, "sign a statement verifying the contents and the chain of custody", [], (.fact "sign a statement verifying the contents and the chain of custody"), .review, 18381⟩,
  -- The evidence and the chain of custody statement shall be given to the responding police officer, who must sign and date a receipt for the evidence;
  ⟨.duty, "The evidence and the chain of custody statement", .yes, .no, "be given to the responding police officer, who must sign and date a receipt for the evidence", [], (.fact "be given to the responding police officer, who must sign and date a receipt for the evidence"), .review, 18382⟩,
  -- (e) If the state or local police do not respond to the institution after a one hour time period, the detained visitor(s) shall be released and a criminal complaint filed with the court upon approval of the Superintendent.
  ⟨.duty, "the detained visitor(s)", (.both (.fact "If the state or local police do not respond to the institution after a one hour time period") (.fact "upon approval of the Superintendent")), .no, "be released and a criminal complaint filed with the court", [], (.fact "be released and a criminal complaint filed with the court"), .review, 18383⟩,
  -- (8) Visitors who appear to be under the influence of drugs or alcohol or have the odor of what appears to be alcohol on their breath shall be refused entrance to the institution.
  ⟨.duty, "Visitors", (.fact "who appear to be under the influence of drugs or alcohol or have the odor of what appears to be alcohol on their breath"), .no, "be refused entrance to the institution", [], (.fact "be refused entrance to the institution"), .review, 18384⟩,
  -- The Shift Commander shall be notified immediately.
  ⟨.duty, "The Shift Commander", .yes, .no, "be notified immediately", [], (.fact "be notified immediately"), .review, 18385⟩,
  -- In cases in which it appears a visitor has operated or may operate a motor vehicle while under the influence of alcohol and/or drugs, upon the Superintendent's approval, an officer or the Shift Commander shall contact state or local police prior to the visitor leaving state property.
  ⟨.permission, "In cases in", (.both (.fact "upon the Superintendent's approval, an officer or the Shift Commander shall contact state or local police prior to the visitor leaving state property") (.fact "which it appears a visitor has operated or")), .no, "operate a motor vehicle while under the influence of alcohol and/or drugs", [], (.fact "operate a motor vehicle while under the influence of alcohol and/or drugs"), .review, 18386⟩,
  -- In such an instance, an incident report shall be generated by the processing officer.
  ⟨.duty, "In such an instance, an incident report", .yes, .no, "be generated by the processing officer", [], (.fact "be generated by the processing officer"), .review, 18387⟩,
  -- (9) Staff shall use the utmost tact and dignity when dealing with individuals with disabilities.
  ⟨.duty, "Staff", (.fact "when dealing with individuals with disabilities"), .no, "use the utmost tact and dignity", [], (.fact "use the utmost tact and dignity"), .review, 18388⟩,
  -- Visitors who utilize medical devices such as an automatic implantable cardioverter/defibrillator and/or pacemaker, wheelchairs, prosthetic devices, insulin pumps, casts, braces, medically necessary shoes, canes, walkers, guide dogs, etc., or requiring the use of oxygen tanks, shall obtain the Superintendent's prior approval to visit with such device(s).
  ⟨.duty, "Visitors", (.fact "who utilize medical devices such as an automatic implantable cardioverter/defibrillator and/or pacemaker, wheelchairs, prosthetic devices, insulin pumps, casts, braces, medically necessary shoes, canes, walkers, guide dogs, etc., or requiring the use of oxygen tanks"), .no, "obtain the Superintendent's prior approval to visit with such device(s)", [], (.fact "obtain the Superintendent's prior approval to visit with such device(s)"), .review, 18389⟩,
  -- The visitor shall submit to the Superintendent written evidence signed by a health care professional documenting the need for such device(s).
  ⟨.duty, "The visitor", .yes, .no, "submit to the Superintendent written evidence signed by a health care professional documenting the need for such device(s)", [], (.fact "submit to the Superintendent written evidence signed by a health care professional documenting the need for such device(s)"), .review, 18390⟩,
  -- In circumstances where the medical condition is temporary, the written evidence shall include an anticipated end date for the use of all devices that are necessary for a limited time period (e.g., cane, cast).
  ⟨.inclusion, "In circumstances the written evidence", (.fact "where the medical condition is temporary"), .no, "an anticipated end date for the use of all devices that are necessary for a limited time period (e.g., cane, cast)", [], (.fact "an anticipated end date for the use of all devices that are necessary for a limited time period (e.g., cane, cast)"), .review, 18391⟩,
  -- Once substantiated, the Superintendent shall provide written approval to allow the visitor to enter the institution with the device(s);
  ⟨.duty, "Once substantiated, the Superintendent", .yes, .no, "provide written approval to allow the visitor to enter the institution with the device(s)", [], (.fact "provide written approval to allow the visitor to enter the institution with the device(s)"), .review, 18392⟩
]
def art1150p2 : Array Rule := #[
  -- if applicable, the Superintendent shall authorize an alternate search whenever the visitor is unable to submit to a metal detector search due to physical limitations or the presence of the device(s).
  ⟨.duty, "the Superintendent", (.both (.fact "if applicable") (.fact "whenever the visitor is unable to submit to a metal detector search due to physical limitations or the presence of the device(s)")), .no, "authorize an alternate search", [], (.fact "authorize an alternate search"), .review, 18393⟩,
  -- The visitor shall be required to declare the device(s) and produce the written approval by the Superintendent each time they visit.
  ⟨.duty, "The visitor", .yes, .no, "be required to declare the device(s) and produce the written approval by the Superintendent each time they visit", [], (.fact "be required to declare the device(s) and produce the written approval by the Superintendent each time they visit"), .review, 18394⟩,
  -- If an alternative search is approved, the visitor shall be subject to a personal search every time they visit the institution.
  ⟨.status, "the visitor", (.both (.fact "If an alternative search is approved") (.fact "subject to a personal search every time they visit the institution")), .no, "shall be", [], (.fact "shall be"), .review, 18395⟩,
  -- If this is a first time visit to a correctional institution by the visitor, the Shift Commander shall be notified for authorization to enter with the necessary device(s) provided the visitor has agreed to a personal search prior to entering.
  ⟨.duty, "the Shift Commander", (.fact "If this is a first time visit to a correctional institution by the visitor"), .no, "be notified for authorization to enter with the necessary device(s) provided the visitor has agreed to a personal search prior to entering", [], (.fact "be notified for authorization to enter with the necessary device(s) provided the visitor has agreed to a personal search prior to entering"), .review, 18396⟩,
  -- This one time approval shall be documented via an incident report and made available to processing staff.
  ⟨.duty, "This one time approval", .yes, .no, "be documented via an incident report and made available to processing staff", [], (.fact "be documented via an incident report and made available to processing staff"), .review, 18397⟩,
  -- The visitor shall be advised that they must obtain the required approval prior to their next visit.
  ⟨.duty, "The visitor", .yes, .no, "be advised that they must obtain the required approval prior to their next visit", [], (.fact "be advised that they must obtain the required approval prior to their next visit"), .review, 18398⟩,
  -- The officer shall note all medical devices upon entry and verify upon exit of the visiting room.
  ⟨.duty, "The officer", (.fact "upon entry and verify upon exit of the visiting room"), .no, "note all medical devices", [], (.fact "note all medical devices"), .review, 18399⟩,
  -- Additionally, a tool control inventory sheet shall be completed for all oxygen tanks that enter the institution.
  ⟨.duty, "Additionally, a tool control inventory sheet", .yes, .no, "be completed for all oxygen tanks that enter the institution", [], (.fact "be completed for all oxygen tanks that enter the institution"), .review, 18400⟩,
  -- (10) Visitors at all institutions may be stamped with the stamp of the day on the hand designated by the Shift Commander, when applicable.
  ⟨.permission, "Visitors at all institutions", (.fact "when applicable"), .no, "be stamped with the stamp of the day on the hand designated by the Shift Commander", [], (.fact "be stamped with the stamp of the day on the hand designated by the Shift Commander"), .review, 18401⟩,
  -- (11) Employees conducting searches shall do so in a professional and courteous manner.
  ⟨.duty, "Employees conducting searches", .yes, .no, "do so in a professional and courteous manner", [], (.fact "do so in a professional and courteous manner"), .review, 18402⟩,
  -- (12) Personal searches shall be conducted by a correctional employee of the same sex as the visitor.
  ⟨.duty, "Personal searches", .yes, .no, "be conducted by a correctional employee of the same sex as the visitor", [], (.fact "be conducted by a correctional employee of the same sex as the visitor"), .review, 18403⟩,
  -- Upon request by the visitor, personal searches shall be conducted by a correctional employee of the same gender as the one with which the visitor identifies.
  ⟨.duty, "personal searches", (.fact "Upon request by the visitor"), .no, "be conducted by a correctional employee of the same gender as the one with which the visitor identifies", [], (.fact "be conducted by a correctional employee of the same gender as the one with which the visitor identifies"), .review, 18404⟩,
  -- (13) Papers and documents carried in or out by any judge, attorney, law student, paralegal, the Governor, any legislator or member of the Parole Board may be inspected for concealed articles but shall not be read.
  ⟨.permission, "Papers and documents carried in or out by any judge, attorney, law student, paralegal, the Governor, any legislator or member of the Parole Board", .yes, .no, "be inspected for concealed articles but shall not be read", [], (.fact "be inspected for concealed articles but shall not be read"), .review, 18405⟩
]
def art1150 : Article := ⟨1150,"103 CMR 483.13",(art1150p0 ++ (art1150p1 ++ art1150p2))⟩

-- 103 CMR 483.14 https://www.mass.gov/regulations/103-CMR-48300-visiting-procedures
def art1151p0 : Array Rule := #[
  -- Visitors are expected to conduct and dress themselves in a manner that is appropriate for a public place.
  ⟨.statement, "", .yes, .no, "Visitors are expected to conduct and dress themselves in a manner that is appropriate for a public place.", [], (.fact "Visitors are expected to conduct and dress themselves in a manner that is appropriate for a public place."), .nonoperative, 18406⟩,
  -- No visitor may give or exchange any article of clothing or any other items with an incarcerated or civilly committed individual during a visit.
  ⟨.ban, "visitor", .yes, .no, "give or exchange any article of clothing or any other items with an incarcerated or civilly committed individual during a visit", [], (.fact "give or exchange any article of clothing or any other items with an incarcerated or civilly committed individual during a visit"), .review, 18407⟩,
  -- The Department's Visitor Dress Code applies to all visitors (adults and children) and is available at www.mass.gov/doc and in Attachment #6.
  ⟨.scope, "The Department's Visitor Dress Code", .yes, .no, "all visitors (adults and children) and is available at www.mass.gov/doc and in Attachment #6", [], (.fact "all visitors (adults and children) and is available at www.mass.gov/doc and in Attachment #6"), .review, 18408⟩,
  -- If an admitting officer deems a prospective visitor to be in violation of the Visitor Dress Code, the officer shall immediately refer the matter to the Shift Commander for evaluation and a determination as to compliance.
  ⟨.duty, "the officer", (.fact "If an admitting officer deems a prospective visitor to be in violation of the Visitor Dress Code"), .no, "immediately refer the matter to the Shift Commander for evaluation and a determination as to compliance", [], (.fact "immediately refer the matter to the Shift Commander for evaluation and a determination as to compliance"), .review, 18409⟩,
  -- If the Shift Commander determines that the prospective visitor is in violation of the Visitor Dress Code, they may deny the visitor's entrance into the institution.
  ⟨.permission, "they", (.fact "If the Shift Commander determines that the prospective visitor is in violation of the Visitor Dress Code"), .no, "deny the visitor's entrance into the institution", [], (.fact "deny the visitor's entrance into the institution"), .review, 18410⟩,
  -- The Shift Commander shall be the only staff member who may deny visitor entrance into an institution based upon a visitor's conduct or a violation of the Visitor Dress Code.
  ⟨.construction, "The Shift Commander", (.fact "upon a visitor's conduct or a violation of the Visitor Dress Code"), .no, "be the only staff member who may deny visitor entrance into an institution based", [], (.fact "be the only staff member who may deny visitor entrance into an institution based"), .review, 18411⟩
]
def art1151 : Article := ⟨1151,"103 CMR 483.14",art1151p0⟩

-- 103 CMR 483.15 https://www.mass.gov/regulations/103-CMR-48300-visiting-procedures
def art1152p0 : Array Rule := #[
  -- (1) Any visitor, even one who has obtained prior permission to visit, may be denied entrance to the institution or required to terminate a visit and leave the premises.
  ⟨.permission, "Any visitor, even one", (.fact "who has obtained prior permission to visit"), .no, "be denied entrance to the institution or required to terminate a visit and leave the premises", [], (.fact "be denied entrance to the institution or required to terminate a visit and leave the premises"), .review, 18412⟩,
  -- M.G.L. c. 266, § 123 makes it a criminal trespass to refuse to leave an institution after being ordered by an officer to do so.
  ⟨.statement, "", .yes, .no, "M.G.L. c. 266, § 123 makes it a criminal trespass to refuse to leave an institution after being ordered by an officer to do so.", [], (.fact "M.G.L. c. 266, § 123 makes it a criminal trespass to refuse to leave an institution after being ordered by an officer to do so."), .nonoperative, 18413⟩,
  -- (2) If an officer determines a visit should be denied, barred or terminated, the Shift Commander shall be notified for approval.
  ⟨.duty, "barred or terminated, the Shift Commander", (.fact "If an officer determines a visit should be denied"), .no, "be notified for approval", [], (.fact "be notified for approval"), .review, 18414⟩,
  -- The Shift Commander shall then make the decision as to whether or not the visit shall be denied, barred or terminated.
  ⟨.duty, "The Shift Commander", .yes, .no, "then make the decision as to whether or not the visit shall be denied, barred or terminated", [], (.fact "then make the decision as to whether or not the visit shall be denied, barred or terminated"), .review, 18415⟩,
  -- (3) Before any attorney is denied, barred or terminated, the Superintendent shall be consulted.
  ⟨.duty, "barred or terminated, the Superintendent", (.fact "Before any attorney is denied"), .no, "be consulted", [], (.fact "be consulted"), .review, 18416⟩,
  -- In accordance with 103 CMR 486.00: Attorney Access at Massachusetts Correctional Institutions, the Commissioner and/or the General Counsel shall be notified of such action by the institution Superintendent or a designee within 24 hours of the incident.
  ⟨.duty, "In accordance with 103 CMR 486.00: Attorney Access at Massachusetts Correctional Institutions, the Commissioner and/or the General Counsel", .yes, .no, "be notified of such action by the institution Superintendent or a designee within 24 hours of the incident", [⟨"within 24 hours",.le,24,1,"hour"⟩], (.fact "be notified of such action by the institution Superintendent or a designee within 24 hours of the incident"), .review, 18417⟩,
  -- Within 15 business days of any such action, the Superintendent shall take any of the actions listed in 103 CMR 483.15(8).
  ⟨.duty, "the Superintendent", (.fact "Within 15 business days of any such action"), .no, "take any of the actions listed in 103 CMR 483.15(8)", [⟨"Within 15 business days",.le,15,1,"business day"⟩], (.fact "take any of the actions listed in 103 CMR 483.15(8)"), .review, 18418⟩,
  -- In addition to the right to seek reconsideration or review by the Superintendent, pursuant to 103 CMR 483.15(9), the attorney may immediately appeal any exclusion to the Commissioner.
  ⟨.permission, "In addition to the right to seek reconsideration or review by the Superintendent, pursuant to 103 CMR 483.15(9), the attorney", .yes, .no, "immediately appeal any exclusion to the Commissioner", [], (.fact "immediately appeal any exclusion to the Commissioner"), .review, 18419⟩,
  -- (4) Before any of the Officials listed in 103 CMR 483.10(1)(a), are denied, barred or terminated, the Superintendent shall be notified and shall then consult with the Assistant Deputy Commissioner, Chief of Staff and, when appropriate, the Director of Legislative Affairs.
  ⟨.duty, "are denied, barred or terminated, the Superintendent", (.both (.fact "Before any of the Officials listed in 103 CMR 483.10(1)(a)") (.fact "when appropriate, the Director of Legislative Affairs")), .no, "be notified and shall then consult with the Assistant Deputy Commissioner, Chief of Staff and", [], (.both (.fact "be notified") (.fact "then consult with the Assistant Deputy Commissioner, Chief of Staff and")), .review, 18420⟩,
  -- The Superintendent shall then make the decision as to whether the denial, bar or termination is appropriate.
  ⟨.duty, "The Superintendent", .yes, .no, "then make the decision as to whether the denial, bar or termination is appropriate", [], (.fact "then make the decision as to whether the denial, bar or termination is appropriate"), .review, 18421⟩,
  -- Within 15 business days of any such action, the Superintendent shall take any of the actions listed 103 CMR 483.15(8).
  ⟨.duty, "the Superintendent", (.fact "Within 15 business days of any such action"), .no, "take any of the actions listed 103 CMR 483.15(8)", [⟨"Within 15 business days",.le,15,1,"business day"⟩], (.fact "take any of the actions listed 103 CMR 483.15(8)"), .review, 18422⟩,
  -- In addition to the right to seek reconsideration or review by the Superintendent, pursuant to 103 CMR 483.15(9), the official may immediately appeal any exclusion to the Commissioner.
  ⟨.permission, "In addition to the right to seek reconsideration or review by the Superintendent, pursuant to 103 CMR 483.15(9), the official", .yes, .no, "immediately appeal any exclusion to the Commissioner", [], (.fact "immediately appeal any exclusion to the Commissioner"), .review, 18423⟩,
  -- (5) A visitor who is denied entrance or asked to leave shall be told the reason for such action, except when it is deemed that to specify the reason might jeopardize security interests or the safety of any person.
  ⟨.duty, "A visitor", (.fact "who is denied entrance or asked to leave"), (.fact "except when it is deemed that to specify the reason might jeopardize security interests or the safety of any person"), "be told the reason for such action", [], (.fact "be told the reason for such action"), .review, 18424⟩,
  -- (6) Where the problem is something that clearly may be remedied, the visitor may be told that they may return to the institution at some specified time in the near future (such as the next day or the next Visiting Period) or upon satisfaction of some stated condition (such as having sufficient identification or being improperly dressed).
  ⟨.permission, "", (.both (.fact "Where the problem is something that clearly") (.fact "upon satisfaction of some stated condition (such as having sufficient identification or being improperly dressed)")), .no, "be remedied, the visitor may be told that they may return to the institution at some specified time in the near future (such as the next day or the next Visiting Period) or", [], (.fact "be remedied, the visitor may be told that they may return to the institution at some specified time in the near future (such as the next day or the next Visiting Period) or"), .review, 18425⟩,
  -- In cases where this is not appropriate, the visitor shall be told to await notification from the Superintendent before returning to the institution.
  ⟨.duty, "In cases the visitor", (.fact "where this is not appropriate"), .no, "be told to await notification from the Superintendent before returning to the institution", [], (.fact "be told to await notification from the Superintendent before returning to the institution"), .review, 18426⟩,
  -- (7) Whenever a visitor is denied entrance, is barred, or a visit is terminated, except where such denial or termination is based on a prior order of the Superintendent, on a reason other than misconduct (e.g., visiting room reaching capacity), or on a failure to obtain prior permission to visit where such permission is required by 103 CMR 483.10, the Shift Commander shall file an incident report prior to the end of the shift.
  ⟨.duty, "is barred, or a visit is terminated, on a reason visiting room reaching capacity), or on a failure to obtain prior permission to visit the Shift Commander", (.both (.fact "Whenever a visitor is denied entrance") (.fact "where such permission is required by 103 CMR 483.10")), (.either (.fact "except where such denial or termination is based on a prior order of the Superintendent") (.fact "other than misconduct (e.g")), "file an incident report prior to the end of the shift", [], (.fact "file an incident report prior to the end of the shift"), .review, 18427⟩,
  -- This report shall include the name of the visitor and the incarcerated or civilly committed individual visited, the time of the denial or termination and the reasons therefore.
  ⟨.inclusion, "This report", .yes, .no, "the name of the visitor and the incarcerated or civilly committed individual visited, the time of the denial or termination and the reasons therefore", [], (.fact "the name of the visitor and the incarcerated or civilly committed individual visited, the time of the denial or termination and the reasons therefore"), .review, 18428⟩,
  -- If the visitor has been informed that they may return at some specified time in the near future or upon satisfaction of some condition, the report shall so indicate.
  ⟨.permission, "", (.both (.fact "If the visitor has been informed that they") (.fact "upon satisfaction of some condition, the report shall so indicate")), .no, "return at some specified time in the near future or", [], (.fact "return at some specified time in the near future or"), .review, 18429⟩,
  -- (8) The Superintendent or a designee shall promptly review all visitor incident reports and conduct whatever factual investigation they deem necessary.
  ⟨.duty, "The Superintendent or a designee", .yes, .no, "promptly review all visitor incident reports and conduct whatever factual investigation they deem necessary", [], (.fact "promptly review all visitor incident reports and conduct whatever factual investigation they deem necessary"), .review, 18430⟩,
  -- After such review, and within one week of receipt of the incident report, one of the following shall occur:
  ⟨.duty, "and within one week of receipt of the incident report, one of the following", (.fact "After such review"), .no, "occur", [⟨"within one week",.le,1,1,"week"⟩], (.fact "occur"), .review, 18431⟩,
  -- (a) In a case where the visitor has been told that they may return to the institution at some specified time or upon the satisfaction of some stated condition, the Superintendent may take no action, thus allowing the resumption of visits to occur;
  ⟨.permission, "In a case", (.both (.fact "where the visitor has been told that they") (.fact "upon the satisfaction of some stated condition, the Superintendent may take no action, thus allowing the resumption of visits to occur")), .no, "return to the institution at some specified time or", [], (.fact "return to the institution at some specified time or"), .review, 18432⟩,
  -- (b) The Superintendent may notify the visitor that they may return to the institution to resume visiting;
  ⟨.permission, "The Superintendent", .yes, .no, "notify the visitor that they may return to the institution to resume visiting", [], (.fact "notify the visitor that they may return to the institution to resume visiting"), .review, 18433⟩,
  -- (c) The Superintendent may notify the visitor in writing that they may resume visiting under specified conditions;
  ⟨.permission, "The Superintendent", .yes, .no, "notify the visitor in writing that they may resume visiting under specified conditions", [], (.fact "notify the visitor in writing that they may resume visiting under specified conditions"), .review, 18434⟩,
  -- (d) The Superintendent may notify the visitor in writing that visiting privileges are suspended for a specified period of time, up to one year, and that they may reapply for admission at the end of the period.
  ⟨.permission, "The Superintendent", .yes, .no, "notify the visitor in writing that visiting privileges are suspended for a specified period of time, up to one year, and that they may reapply for admission at the end of the period", [], (.fact "notify the visitor in writing that visiting privileges are suspended for a specified period of time, up to one year, and that they may reapply for admission at the end of the period"), .review, 18435⟩
]
def art1152p1 : Array Rule := #[
  -- (e) If a barred visitor applies for reinstatement following the end date of the visitor's bar, and the Superintendent determines it necessary to extend the bar for an additional period of time up to one year, the Superintendent may enact such an extension only with the approval of the Commissioner.
  ⟨.permission, "and the Superintendent determines it necessary to extend the bar for an additional period of time up to one year, the Superintendent", (.fact "If a barred visitor applies for reinstatement following the end date of the visitor's bar"), .no, "enact such an extension only with the approval of the Commissioner", [], (.fact "enact such an extension only with the approval of the Commissioner"), .review, 18436⟩,
  -- The visitor may again apply for reinstatement at the conclusion of any additional bar period and the Superintendent may only further extend the bar for a period of up to one year with the approval of the Commissioner.
  ⟨.permission, "The visitor", .yes, .no, "again apply for reinstatement at the conclusion of any additional bar period and the Superintendent may only further extend the bar for a period of up to one year with the approval of the Commissioner", [], (.fact "again apply for reinstatement at the conclusion of any additional bar period and the Superintendent may only further extend the bar for a period of up to one year with the approval of the Commissioner"), .review, 18437⟩,
  -- This procedure does not apply to permanent visitor bars for the attempted introduction of drug contraband or weapons.
  ⟨.exceptionRule, "This procedure", .yes, .no, "permanent visitor bars for the attempted introduction of drug contraband or weapons", [], (.fact "permanent visitor bars for the attempted introduction of drug contraband or weapons"), .review, 18438⟩,
  -- (f) Any visitor who is barred from visiting due to the attempted introduction of drug contraband or weapons shall not be eligible to visit a correctional institution again under any circumstances.
  ⟨.ban, "Any visitor", (.fact "who is barred from visiting due to the attempted introduction of drug contraband or weapons"), .no, "be eligible to visit a correctional institution again under any circumstances", [], (.fact "be eligible to visit a correctional institution again under any circumstances"), .review, 18439⟩,
  -- (g) A copy of each such notice shall be sent forthwith to the Commissioner or designee, Chief of Staff, and the respective Assistant Deputy Commissioner, and a copy shall be given to the incarcerated or civilly committed individual.
  ⟨.duty, "A copy of each such notice", .yes, .no, "be sent forthwith to the Commissioner or designee, Chief of Staff, and the respective Assistant Deputy Commissioner, and a copy shall be given to the incarcerated or civilly committed individual", [], (.fact "be sent forthwith to the Commissioner or designee, Chief of Staff, and the respective Assistant Deputy Commissioner, and a copy shall be given to the incarcerated or civilly committed individual"), .review, 18440⟩,
  -- (9) Every Superintendent's notice pursuant to 103 CMR 483.15(8), shall advise the visitor that they may seek a review or reconsideration of the barring, suspension or restrictions by the Superintendent by sending them a letter within 15 business days.
  ⟨.duty, "Every Superintendent's notice pursuant to 103 CMR 483.15(8)", .yes, .no, "advise the visitor that they may seek a review or reconsideration of the barring, suspension or restrictions by the Superintendent by sending them a letter within 15 business days", [⟨"within 15 business days",.le,15,1,"business day"⟩], (.fact "advise the visitor that they may seek a review or reconsideration of the barring, suspension or restrictions by the Superintendent by sending them a letter within 15 business days"), .review, 18441⟩,
  -- The visitor's letter shall include a detailed narrative describing the incident and setting forth the reason the visitor feels the bar, suspension or restriction should be lifted.
  ⟨.inclusion, "The visitor's letter", .yes, .no, "a detailed narrative describing the incident and setting forth the reason the visitor feels the bar, suspension or restriction should be lifted", [], (.fact "a detailed narrative describing the incident and setting forth the reason the visitor feels the bar, suspension or restriction should be lifted"), .review, 18442⟩,
  -- The visitor may also request a meeting with the Superintendent or a designee.
  ⟨.permission, "The visitor", .yes, .no, "also request a meeting with the Superintendent or a designee", [], (.fact "also request a meeting with the Superintendent or a designee"), .review, 18443⟩,
  -- (10) The Superintendent shall review any visitor's letter seeking review or reconsideration of any bar, suspension or restriction still in effect.
  ⟨.duty, "The Superintendent", .yes, .no, "review any visitor's letter seeking review or reconsideration of any bar, suspension or restriction still in effect", [], (.fact "review any visitor's letter seeking review or reconsideration of any bar, suspension or restriction still in effect"), .review, 18444⟩,
  -- The Superintendent may take any action they deem necessary to resolve questions raised by a visitor's letter including, but not limited to, additional investigation of the facts, consultation with the Commissioner and/or the Department's Legal Division, or the conducting of an informal meeting or conference.
  ⟨.permission, "The Superintendent", .yes, .no, "take any action they deem necessary to resolve questions raised by a visitor's letter including, but not limited to, additional investigation of the facts, consultation with the Commissioner and/or the Department's Legal Division, or the conducting of an informal meeting or conference", [], (.fact "take any action they deem necessary to resolve questions raised by a visitor's letter including, but not limited to, additional investigation of the facts, consultation with the Commissioner and/or the Department's Legal Division, or the conducting of an informal meeting or conference"), .review, 18445⟩,
  -- After review, the Superintendent may eliminate, reduce or modify the specific limitations on visiting and shall respond within 30 business days.
  ⟨.permission, "the Superintendent", (.fact "After review"), .no, "eliminate, reduce or modify the specific limitations on visiting and shall respond within 30 business days", [⟨"within 30 business days",.le,30,1,"business day"⟩], (.fact "eliminate, reduce or modify the specific limitations on visiting and shall respond within 30 business days"), .review, 18446⟩,
  -- If additional time is required to make a determination, the Superintendent shall advise the visitor in writing, noting the reason(s) additional time is needed and an anticipated response date and/or timeline.
  ⟨.duty, "", (.fact "If additional time"), .no, "make a determination, the Superintendent shall advise the visitor in writing, noting the reason(s) additional time is needed and an anticipated response date and/or timeline", [], (.fact "make a determination, the Superintendent shall advise the visitor in writing, noting the reason(s) additional time is needed and an anticipated response date and/or timeline"), .review, 18447⟩,
  -- No person shall be penalized for exercising the rights of appeal provided by 103 CMR 483.00.
  ⟨.ban, "person", .yes, .no, "be penalized for exercising the rights of appeal provided by 103 CMR 483.00", [], (.fact "be penalized for exercising the rights of appeal provided by 103 CMR 483.00"), .review, 18448⟩,
  -- (11) Once an incarcerated individual transfers to a different institution, any suspended visitor may apply to the Superintendent of the new institution for permission to visit upon conclusion of the original suspension time frame by submitting a new visitor application.
  ⟨.permission, "Once an incarcerated individual transfers to a different institution, any suspended visitor", (.fact "upon conclusion of the original suspension time frame by submitting a new visitor application"), .no, "apply to the Superintendent of the new institution for permission to visit", [], (.fact "apply to the Superintendent of the new institution for permission to visit"), .draft, 18449⟩,
  -- The Superintendent shall consult with the barring Superintendent and ensure that a background check pursuant to 103 CMR 483.10(3) is completed.
  ⟨.duty, "The Superintendent", .yes, .no, "consult with the barring Superintendent and ensure that a background check pursuant to 103 CMR 483.10(3) is completed", [], (.fact "consult with the barring Superintendent and ensure that a background check pursuant to 103 CMR 483.10(3) is completed"), .review, 18450⟩,
  -- (12) Nothing in 103 CMR 483.00 shall limit a Superintendent's authority pursuant to M.G.L. c. 127, § 37 to exclude a visitor whenever, in their opinion, admitting that person to visit would be injurious to the best interests of the institution, or limit the Superintendent's and Commissioner's authority pursuant to M.G.L. c. 127, § 36 to deny permission to visit.
  ⟨.duty, "Nothing in 103 CMR 483.00", (.fact "whenever, in their opinion, admitting that person to visit would be injurious to the best interests of the institution, or limit the Superintendent's and Commissioner's authority pursuant to M.G.L. c. 127, § 36 to deny permission to visit"), .no, "limit a Superintendent's authority pursuant to M.G.L. c. 127, § 37 to exclude a visitor", [], (.fact "limit a Superintendent's authority pursuant to M.G.L. c. 127, § 37 to exclude a visitor"), .review, 18451⟩
]
def art1152 : Article := ⟨1152,"103 CMR 483.15",(art1152p0 ++ art1152p1)⟩

-- 103 CMR 483.16 https://www.mass.gov/regulations/103-CMR-48300-visiting-procedures
def art1153p0 : Array Rule := #[
  -- (1) A record shall be kept and stored in accordance with the Massachusetts State wide Record Retention Schedule for every incarcerated or civilly committed individual on which shall be recorded the name of every person who visits that incarcerated or civilly committed individual and the dates on which those visits occur.
  ⟨.duty, "A record", .yes, .no, "be kept and stored in accordance with the Massachusetts State wide Record Retention Schedule for every incarcerated or civilly committed individual on which shall be recorded the name of every person who visits that incarcerated or civilly committed individual and the dates on which those visits occur", [], (.fact "be kept and stored in accordance with the Massachusetts State wide Record Retention Schedule for every incarcerated or civilly committed individual on which shall be recorded the name of every person who visits that incarcerated or civilly committed individual and the dates on which those visits occur"), .review, 18452⟩,
  -- (2) Each institution shall keep and store in accordance with the Massachusetts State wide Record Retention Schedule all Visitor Application Forms.
  ⟨.duty, "Each institution", .yes, .no, "keep and store in accordance with the Massachusetts State wide Record Retention Schedule all Visitor Application Forms", [], (.fact "keep and store in accordance with the Massachusetts State wide Record Retention Schedule all Visitor Application Forms"), .review, 18453⟩
]
def art1153 : Article := ⟨1153,"103 CMR 483.16",art1153p0⟩

-- 103 CMR 483.17 https://www.mass.gov/regulations/103-CMR-48300-visiting-procedures
def art1154p0 : Array Rule := #[
  -- The Department may, in its discretion, offer the opportunity for incarcerated individuals to engage in Video Communication Services with individuals who are not incarcerated.
  ⟨.permission, "The Department", .yes, .no, "in its discretion, offer the opportunity for incarcerated individuals to engage in Video Communication Services with individuals who are not incarcerated", [], (.fact "in its discretion, offer the opportunity for incarcerated individuals to engage in Video Communication Services with individuals who are not incarcerated"), .draft, 18454⟩,
  -- If the Department chooses to offer Video Communication Services to incarcerated individuals:
  ⟨.statement, "", .yes, .no, "If the Department chooses to offer Video Communication Services to incarcerated individuals:", [], (.fact "If the Department chooses to offer Video Communication Services to incarcerated individuals:"), .nonoperative, 18455⟩,
  -- (a) The Department shall create written guidelines for the administration, monitoring, and oversight of Video Communication Services;
  ⟨.duty, "The Department", .yes, .no, "create written guidelines for the administration, monitoring, and oversight of Video Communication Services", [], (.fact "create written guidelines for the administration, monitoring, and oversight of Video Communication Services"), .review, 18456⟩,
  -- (b) Video Communication Services may be offered in addition to, and not in place of, in-person visitation as described in 103 CMR 483;
  ⟨.permission, "Video Communication Services", .yes, .no, "be offered in addition to, and not in place of, in-person visitation as described in 103 CMR 483", [], (.fact "be offered in addition to, and not in place of, in-person visitation as described in 103 CMR 483"), .review, 18457⟩,
  -- (c) Use of Video Communication Services shall not be considered to be a "visit" for purposes of 103 CMR 430, Inmate Discipline, and each and every use is subject to administrative monitoring and oversight;
  ⟨.construction, "Use of Video Communication Services", (.fact "subject to administrative monitoring and oversight"), .no, "be considered to be a \"visit\" for purposes of 103 CMR 430, Inmate Discipline, and each and every use is", [], (.fact "be considered to be a \"visit\" for purposes of 103 CMR 430, Inmate Discipline, and each and every use is"), .review, 18458⟩,
  -- (d) Video Communication Services may be offered only if and when consistent with the safety, security, and orderly operation of Department institutions.
  ⟨.permission, "Video Communication Services", (.both (.fact "only if") (.fact "when consistent with the safety, security, and orderly operation of Department institutions")), .no, "be offered", [], (.fact "be offered"), .review, 18459⟩,
  -- Nothing in this section is intended to confer any procedural or substantive right to any individual to engage in Video Communication Services.
  ⟨.statement, "", .yes, .no, "Nothing in this section is intended to confer any procedural or substantive right to any individual to engage in Video Communication Services.", [], (.fact "Nothing in this section is intended to confer any procedural or substantive right to any individual to engage in Video Communication Services."), .nonoperative, 18460⟩
]
def art1154 : Article := ⟨1154,"103 CMR 483.17",art1154p0⟩

-- 103 CMR 483.18 https://www.mass.gov/regulations/103-CMR-48300-visiting-procedures
def art1155p0 : Array Rule := #[
  -- All procedural time limits set forth in 103 CMR 483.00 are directory and may be modified by the Superintendent or Commissioner.
  ⟨.permission, "All procedural time limits set forth in 103 CMR 483.00 are directory and", .yes, .no, "be modified by the Superintendent or Commissioner", [], (.fact "be modified by the Superintendent or Commissioner"), .review, 18461⟩
]
def art1155 : Article := ⟨1155,"103 CMR 483.18",art1155p0⟩

-- 103 CMR 483.19 https://www.mass.gov/regulations/103-CMR-48300-visiting-procedures
def art1156p0 : Array Rule := #[
  -- Whenever in the opinion of the Commissioner, Deputy Commissioner, Chief of Staff, Assistant Deputy Commissioner or the Superintendent of a state correctional institution, an emergency exists which requires suspension of all or part of 103 CMR 483.00, the Superintendent may order such suspension except that any such suspension lasting beyond 48 hours may be authorized by the Commissioner.
  ⟨.permission, "Deputy Commissioner, Chief of Staff, Assistant Deputy Commissioner or the Superintendent of a state correctional institution, an emergency exists", (.both (.fact "Whenever in the opinion of the Commissioner") (.fact "which requires suspension of all or part of 103 CMR 483.00, the Superintendent")), (.fact "except that any such suspension lasting beyond 48 hours may be authorized by the Commissioner"), "order such suspension", [], (.fact "order such suspension"), .review, 18462⟩
]
def art1156 : Article := ⟨1156,"103 CMR 483.19",art1156p0⟩

-- 103 CMR 483.20 https://www.mass.gov/regulations/103-CMR-48300-visiting-procedures
def art1157p0 : Array Rule := #[
  -- The Superintendent of each institution shall implement and monitor 103 CMR 483.00 within their respective institution.
  ⟨.duty, "The Superintendent of each institution", .yes, .no, "implement and monitor 103 CMR 483.00 within their respective institution", [], (.fact "implement and monitor 103 CMR 483.00 within their respective institution"), .review, 18463⟩
]
def art1157 : Article := ⟨1157,"103 CMR 483.20",art1157p0⟩

-- 103 CMR 483.21 https://www.mass.gov/regulations/103-CMR-48300-visiting-procedures
def art1158p0 : Array Rule := #[
  -- 103 CMR 483.00 shall be reviewed at least annually by the Commissioner or designee.
  ⟨.duty, "103 CMR 483.00", .yes, .no, "be reviewed at least annually by the Commissioner or designee", [], (.fact "be reviewed at least annually by the Commissioner or designee"), .review, 18464⟩,
  -- The party or parties conducting the review shall outline any recommended revisions, additions, or deletions, which shall be included for the Commissioner's approval and shall become effective pursuant to applicable law.
  ⟨.duty, "The party or parties conducting the review", .yes, .no, "outline any recommended revisions, additions, or deletions, which shall be included for the Commissioner's approval and shall become effective pursuant to applicable law", [], (.fact "outline any recommended revisions, additions, or deletions, which shall be included for the Commissioner's approval and shall become effective pursuant to applicable law"), .review, 18465⟩
]
def art1158 : Article := ⟨1158,"103 CMR 483.21",art1158p0⟩

-- 103 CMR 483.22 https://www.mass.gov/regulations/103-CMR-48300-visiting-procedures
def art1159p0 : Array Rule := #[
  -- If any article, section, subsection, sentence, clause or phrase of 103 CMR 483.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decision shall not affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 483.00.
  ⟨.ban, "section, subsection, sentence, clause or phrase of 103 CMR 483.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decision", (.fact "If any article"), .no, "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 483.00", [], (.fact "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 483.00"), .review, 18466⟩,
  -- REGULATORY AUTHORITY 103 CMR 483.00: M.G.L. c. 124, § 1 (b), (c), and (q);
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 483.00: M.G.L. c. 124, § 1 (b), (c), and (q);", [], (.fact "REGULATORY AUTHORITY 103 CMR 483.00: M.G.L. c. 124, § 1 (b), (c), and (q);"), .nonoperative, 18467⟩,
  -- M.G.L. c. 127, §§ 36 and 37 and M.G.L. c. 268, § 31.
  ⟨.statement, "", .yes, .no, "M.G.L. c. 127, §§ 36 and 37 and M.G.L. c. 268, § 31.", [], (.fact "M.G.L. c. 127, §§ 36 and 37 and M.G.L. c. 268, § 31."), .nonoperative, 18468⟩
]
def art1159 : Article := ⟨1159,"103 CMR 483.22",art1159p0⟩

-- 103 CMR 485.01 https://www.mass.gov/regulations/103-CMR-48500-volunteers-and-volunteer-programs
def art1160p0 : Array Rule := #[
  -- 103 CMR 485.00 establishes rules and regulations for the overall management of volunteer services within the Department of Correction (Department).
  ⟨.purpose, "103 CMR 485.00", .yes, .no, "rules and regulations for the overall management of volunteer services within the Department of Correction (Department)", [], (.fact "rules and regulations for the overall management of volunteer services within the Department of Correction (Department)"), .review, 18469⟩,
  -- The Department recognizes that volunteers perform an integral role in facilitating an offender's reentry by providing a wide range of programming and services designed to reduce recidivism.
  ⟨.purpose, "The Department recognizes", (.fact "that volunteers perform an integral role in facilitating an offender's reentry by providing a wide range of programming and services"), .no, "reduce recidivism", [], (.fact "reduce recidivism"), .review, 18470⟩,
  -- Volunteer services augment existing Department programs and assist in the establishment and maintenance of community ties.
  ⟨.statement, "", .yes, .no, "Volunteer services augment existing Department programs and assist in the establishment and maintenance of community ties.", [], (.fact "Volunteer services augment existing Department programs and assist in the establishment and maintenance of community ties."), .nonoperative, 18471⟩,
  -- 103 CMR 485.00 provides guidelines to state correctional institutions for inmate access to volunteers and volunteer programs, and reflects the Department's obligation to maintain security, safety and order in all state correctional facilities.
  ⟨.statement, "", .yes, .no, "103 CMR 485.00 provides guidelines to state correctional institutions for inmate access to volunteers and volunteer programs, and reflects the Department's obligation to maintain security, safety and order in all state correctional facilities.", [], (.fact "103 CMR 485.00 provides guidelines to state correctional institutions for inmate access to volunteers and volunteer programs, and reflects the Department's obligation to maintain security, safety and order in all state correctional facilities."), .nonoperative, 18472⟩,
  -- Additionally, 103 CMR 485.00 provides guidelines for volunteers and volunteer programs.
  ⟨.statement, "", .yes, .no, "Additionally, 103 CMR 485.00 provides guidelines for volunteers and volunteer programs.", [], (.fact "Additionally, 103 CMR 485.00 provides guidelines for volunteers and volunteer programs."), .nonoperative, 18473⟩
]
def art1160 : Article := ⟨1160,"103 CMR 485.01",art1160p0⟩

-- 103 CMR 485.02 https://www.mass.gov/regulations/103-CMR-48500-volunteers-and-volunteer-programs
def art1161p0 : Array Rule := #[
  -- 103 CMR 485.00 cancels all previous Departmental and institutional policy statements, bulletins, directives, orders, notices, rules, and regulations regarding volunteers and volunteer programs.
  ⟨.repeal, "103 CMR 485.00", .yes, .no, "all previous Departmental and institutional policy statements, bulletins, directives, orders, notices, rules, and regulations regarding volunteers and volunteer programs", [], (.fact "all previous Departmental and institutional policy statements, bulletins, directives, orders, notices, rules, and regulations regarding volunteers and volunteer programs"), .review, 18474⟩
]
def art1161 : Article := ⟨1161,"103 CMR 485.02",art1161p0⟩

-- 103 CMR 485.03 https://www.mass.gov/regulations/103-CMR-48500-volunteers-and-volunteer-programs
def art1162p0 : Array Rule := #[
  -- 103 CMR 485.00 is applicable to all employees, inmates, vendors and volunteers at all correctional institutions within the Department.
  ⟨.scope, "103 CMR 485.00", .yes, .no, "to all employees, inmates, vendors and volunteers at all correctional institutions within the Department", [], (.fact "to all employees, inmates, vendors and volunteers at all correctional institutions within the Department"), .review, 18475⟩
]
def art1162 : Article := ⟨1162,"103 CMR 485.03",art1162p0⟩

-- 103 CMR 485.04 https://www.mass.gov/regulations/103-CMR-48500-volunteers-and-volunteer-programs
def art1163p0 : Array Rule := #[
  -- 103 CMR 485.00 shall be maintained within the Department's Central Policy File and accessible to all Department employees.
  ⟨.duty, "103 CMR 485.00", .yes, .no, "be maintained within the Department's Central Policy File and accessible to all Department employees", [], (.fact "be maintained within the Department's Central Policy File and accessible to all Department employees"), .review, 18476⟩,
  -- A copy of 103 CMR 485.00 shall also be maintained in each Superintendent's Central Policy File and at each inmate library.
  ⟨.duty, "A copy of 103 CMR 485.00", .yes, .no, "also be maintained in each Superintendent's Central Policy File and at each inmate library", [], (.fact "also be maintained in each Superintendent's Central Policy File and at each inmate library"), .review, 18477⟩
]
def art1163 : Article := ⟨1163,"103 CMR 485.04",art1163p0⟩

-- 103 CMR 485.05 https://www.mass.gov/regulations/103-CMR-48500-volunteers-and-volunteer-programs
def art1164p0 : Array Rule := #[
  -- Assistant Deputy Commissioner of Reentry.
  ⟨.statement, "", .yes, .no, "Assistant Deputy Commissioner of Reentry.", [], (.fact "Assistant Deputy Commissioner of Reentry."), .nonoperative, 18478⟩,
  -- A senior level manager who reports to the Deputy Commissioner of Clinical Services and Reentry, and is responsible for ensuring policy compliance and standardization of procedures in such areas as classification, date computation, victim services, inmate records, inmate programs and reentry, and inmate training and education.
  ⟨.statement, "", .yes, .no, "A senior level manager who reports to the Deputy Commissioner of Clinical Services and Reentry, and is responsible for ensuring policy compliance and standardization of procedures in such areas as classification, date computation, victim services, inmate records, inmate programs and reentry, and inmate training and education.", [], (.fact "A senior level manager who reports to the Deputy Commissioner of Clinical Services and Reentry, and is responsible for ensuring policy compliance and standardization of procedures in such areas as classification, date computation, victim services, inmate records, inmate programs and reentry, and inmate training and education."), .nonoperative, 18479⟩,
  -- (MA REG. # 1338, Dated 5-5-17) Commissioner.
  ⟨.statement, "", .yes, .no, "(MA REG. # 1338, Dated 5-5-17) Commissioner.", [], (.fact "(MA REG. # 1338, Dated 5-5-17) Commissioner."), .nonoperative, 18480⟩,
  -- The Commissioner of the Department of Correction.
  ⟨.statement, "", .yes, .no, "The Commissioner of the Department of Correction.", [], (.fact "The Commissioner of the Department of Correction."), .nonoperative, 18481⟩,
  -- Deputy Commissioner of Clinical Services and Reentry.
  ⟨.statement, "", .yes, .no, "Deputy Commissioner of Clinical Services and Reentry.", [], (.fact "Deputy Commissioner of Clinical Services and Reentry."), .nonoperative, 18482⟩,
  -- A Department Deputy Commissioner whose duties include, but are not limited to, the management of the Classification Division, Inmate Education and Training Division, Reentry and Program Services Division, and the Health Services Division.
  ⟨.inclusion, "A Department Deputy Commissioner", (.fact "whose duties"), .no, "but are not limited to, the management of the Classification Division, Inmate Education and Training Division, Reentry and Program Services Division, and the Health Services Division", [], (.fact "but are not limited to, the management of the Classification Division, Inmate Education and Training Division, Reentry and Program Services Division, and the Health Services Division"), .review, 18483⟩,
  -- Director of Program Services. A program manager responsible for ensuring compliance with Departmental program policies and procedures and the development, implementation and quality control of the Department's reentry continuum.
  ⟨.definition, "Director of Program Services", .yes, .no, "A program manager responsible for ensuring compliance with Departmental program policies and procedures and the development, implementation and quality control of the Department's reentry continuum", [], (.fact "A program manager responsible for ensuring compliance with Departmental program policies and procedures and the development, implementation and quality control of the Department's reentry continuum"), .review, 18484⟩,
  -- Institutional Volunteer Services Coordinator.
  ⟨.statement, "", .yes, .no, "Institutional Volunteer Services Coordinator.", [], (.fact "Institutional Volunteer Services Coordinator."), .nonoperative, 18485⟩,
  -- An employee who is designated by the Superintendent to coordinate volunteers and volunteer programs at an institutional level.
  ⟨.statement, "", .yes, .no, "An employee who is designated by the Superintendent to coordinate volunteers and volunteer programs at an institutional level.", [], (.fact "An employee who is designated by the Superintendent to coordinate volunteers and volunteer programs at an institutional level."), .nonoperative, 18486⟩,
  -- Permanent Volunteer. Any person from the community, 21 years of age or older, and approved via the volunteer application process, to provide services/programming to inmates.
  ⟨.definition, "Permanent Volunteer", .yes, .no, "Any person from the community, 21 years of age or older, and approved via the volunteer application process, to provide services/programming to inmates", [], (.fact "Any person from the community, 21 years of age or older, and approved via the volunteer application process, to provide services/programming to inmates"), .review, 18487⟩,
  -- Reentry Volunteer. An active, permanent Department volunteer who also provides supportive services to, and/or mentors, released offenders as part of his or her affiliation with a community based organization which provides reentry services.
  ⟨.definition, "Reentry Volunteer", .yes, .no, "An active, permanent Department volunteer who also provides supportive services to, and/or mentors, released offenders as part of his or her affiliation with a community based organization which provides reentry services", [], (.fact "An active, permanent Department volunteer who also provides supportive services to, and/or mentors, released offenders as part of his or her affiliation with a community based organization which provides reentry services"), .review, 18488⟩,
  -- Special Activity. A faith based, educational, cultural or reentry related activity occurring for a limited or fixed duration (one-time, annually, weekend).
  ⟨.definition, "Special Activity", .yes, .no, "A faith based, educational, cultural or reentry related activity occurring for a limited or fixed duration (one-time, annually, weekend)", [], (.fact "A faith based, educational, cultural or reentry related activity occurring for a limited or fixed duration (one-time, annually, weekend)"), .review, 18489⟩,
  -- Superintendent. The chief administrative officer of a correctional institution.
  ⟨.definition, "Superintendent", .yes, .no, "The chief administrative officer of a correctional institution", [], (.fact "The chief administrative officer of a correctional institution"), .review, 18490⟩,
  -- Temporary Volunteer. Any person from the community who is 21 years of age or older, and who has been recruited for, or is requesting, volunteer status within the Department for a limited and/or specific purpose.
  ⟨.definition, "Temporary Volunteer", .yes, .no, "Any person from the community who is 21 years of age or older, and who has been recruited for, or is requesting, volunteer status within the Department for a limited and/or specific purpose", [], (.fact "Any person from the community who is 21 years of age or older, and who has been recruited for, or is requesting, volunteer status within the Department for a limited and/or specific purpose"), .review, 18491⟩
]
def art1164 : Article := ⟨1164,"103 CMR 485.05",art1164p0⟩

-- 103 CMR 485.06 https://www.mass.gov/regulations/103-CMR-48500-volunteers-and-volunteer-programs
def art1165p0 : Array Rule := #[
  -- (1) The Director of Program Services, or his or her designee, shall coordinate all volunteer services.
  ⟨.duty, "The Director of Program Services, or his or her designee", .yes, .no, "coordinate all volunteer services", [], (.fact "coordinate all volunteer services"), .draft, 18492⟩,
  -- Duties shall include, but not be limited to:
  ⟨.inclusion, "Duties", .yes, .no, "but not be limited to", [], (.fact "but not be limited to"), .review, 18493⟩,
  -- (a) Identifying and recruiting volunteers and volunteer programs;
  ⟨.statement, "", .yes, .no, "(a) Identifying and recruiting volunteers and volunteer programs;", [], (.fact "(a) Identifying and recruiting volunteers and volunteer programs;"), .nonoperative, 18494⟩,
  -- (b) Developing and implementing volunteer and staff training;
  ⟨.statement, "", .yes, .no, "(b) Developing and implementing volunteer and staff training;", [], (.fact "(b) Developing and implementing volunteer and staff training;"), .nonoperative, 18495⟩,
  -- (c) Updating volunteer opportunities on volunteer web portals;
  ⟨.statement, "", .yes, .no, "(c) Updating volunteer opportunities on volunteer web portals;", [], (.fact "(c) Updating volunteer opportunities on volunteer web portals;"), .nonoperative, 18496⟩,
  -- (d) Assessing and evaluating volunteer services;
  ⟨.statement, "", .yes, .no, "(d) Assessing and evaluating volunteer services;", [], (.fact "(d) Assessing and evaluating volunteer services;"), .nonoperative, 18497⟩,
  -- and (e) Submitting the volunteer annual report to the Deputy Commissioner of Clinical Services and Reentry.
  ⟨.statement, "", .yes, .no, "and (e) Submitting the volunteer annual report to the Deputy Commissioner of Clinical Services and Reentry.", [], (.fact "and (e) Submitting the volunteer annual report to the Deputy Commissioner of Clinical Services and Reentry."), .nonoperative, 18498⟩,
  -- (2) The Director of Program Services, or his or her designee, shall solicit feedback from volunteers annually via an on-line volunteer satisfaction survey which is available on the Department's home page.
  ⟨.duty, "The Director of Program Services, or his or her designee", .yes, .no, "solicit feedback from volunteers annually via an on-line volunteer satisfaction survey which is available on the Department's home page", [], (.fact "solicit feedback from volunteers annually via an on-line volunteer satisfaction survey which is available on the Department's home page"), .draft, 18499⟩,
  -- The completed surveys shall be compiled annually by the Director of Program Services, or his or her designee, into a single report and forwarded to the Deputy Commissioner of Clinical Services and Reentry.
  ⟨.duty, "The completed surveys", .yes, .no, "be compiled annually by the Director of Program Services, or his or her designee, into a single report and forwarded to the Deputy Commissioner of Clinical Services and Reentry", [], (.fact "be compiled annually by the Director of Program Services, or his or her designee, into a single report and forwarded to the Deputy Commissioner of Clinical Services and Reentry"), .review, 18500⟩,
  -- (3) Each Superintendent shall designate an Institutional Volunteer Services Coordinator who shall be responsible for all aspects of volunteer services at his or her institution.
  ⟨.duty, "Each Superintendent", .yes, .no, "designate an Institutional Volunteer Services Coordinator who shall be responsible for all aspects of volunteer services at his or her institution", [], (.fact "designate an Institutional Volunteer Services Coordinator who shall be responsible for all aspects of volunteer services at his or her institution"), .review, 18501⟩,
  -- The Institutional Volunteer Services Coordinator's duties shall include, but are not limited to:
  ⟨.inclusion, "The Institutional Volunteer Services Coordinator's duties", .yes, .no, "but are not limited to", [], (.fact "but are not limited to"), .review, 18502⟩,
  -- (a) Identifying and recruiting volunteers and volunteer programs;
  ⟨.statement, "", .yes, .no, "(a) Identifying and recruiting volunteers and volunteer programs;", [], (.fact "(a) Identifying and recruiting volunteers and volunteer programs;"), .nonoperative, 18503⟩,
  -- (b) Coordinating the volunteer programs and volunteer application process;
  ⟨.statement, "", .yes, .no, "(b) Coordinating the volunteer programs and volunteer application process;", [], (.fact "(b) Coordinating the volunteer programs and volunteer application process;"), .nonoperative, 18504⟩,
  -- (c) Maintaining and updating the designated volunteer database;
  ⟨.statement, "", .yes, .no, "(c) Maintaining and updating the designated volunteer database;", [], (.fact "(c) Maintaining and updating the designated volunteer database;"), .nonoperative, 18505⟩,
  -- (d) Recommending the approval, denial, or rescission of volunteers or volunteer programs;
  ⟨.statement, "", .yes, .no, "(d) Recommending the approval, denial, or rescission of volunteers or volunteer programs;", [], (.fact "(d) Recommending the approval, denial, or rescission of volunteers or volunteer programs;"), .nonoperative, 18506⟩,
  -- (e) Developing and disseminating volunteer program material, information and schedules;
  ⟨.statement, "", .yes, .no, "(e) Developing and disseminating volunteer program material, information and schedules;", [], (.fact "(e) Developing and disseminating volunteer program material, information and schedules;"), .nonoperative, 18507⟩,
  -- (f) Scheduling and coordinating an annual volunteer appreciation event;
  ⟨.statement, "", .yes, .no, "(f) Scheduling and coordinating an annual volunteer appreciation event;", [], (.fact "(f) Scheduling and coordinating an annual volunteer appreciation event;"), .nonoperative, 18508⟩,
  -- (g) Scheduling and coordinating the registration and facilitation of the annual volunteer orientation and re-certification process.
  ⟨.statement, "", .yes, .no, "(g) Scheduling and coordinating the registration and facilitation of the annual volunteer orientation and re-certification process.", [], (.fact "(g) Scheduling and coordinating the registration and facilitation of the annual volunteer orientation and re-certification process."), .nonoperative, 18509⟩,
  -- (4) Each institution shall maintain and update the designated volunteer database.
  ⟨.duty, "Each institution", .yes, .no, "maintain and update the designated volunteer database", [], (.fact "maintain and update the designated volunteer database"), .review, 18510⟩,
  -- The database shall include, but not be limited to, the following:
  ⟨.inclusion, "The database", .yes, .no, "but not be limited to, the following", [], (.fact "but not be limited to, the following"), .review, 18511⟩,
  -- (a) Digital photograph; (b) Identifying information of the volunteer;
  ⟨.statement, "", .yes, .no, "(a) Digital photograph; (b) Identifying information of the volunteer;", [], (.fact "(a) Digital photograph; (b) Identifying information of the volunteer;"), .nonoperative, 18512⟩,
  -- (c) Type of volunteer services provided;
  ⟨.statement, "", .yes, .no, "(c) Type of volunteer services provided;", [], (.fact "(c) Type of volunteer services provided;"), .nonoperative, 18513⟩,
  -- (d) Volunteer program schedule; (e) Dates and time of entrance and egress;
  ⟨.statement, "", .yes, .no, "(d) Volunteer program schedule; (e) Dates and time of entrance and egress;", [], (.fact "(d) Volunteer program schedule; (e) Dates and time of entrance and egress;"), .nonoperative, 18514⟩,
  -- (f) Date of initial approval of volunteer status;
  ⟨.statement, "", .yes, .no, "(f) Date of initial approval of volunteer status;", [], (.fact "(f) Date of initial approval of volunteer status;"), .nonoperative, 18515⟩
]
def art1165p1 : Array Rule := #[
  -- (g) Date(s) of criminal record checks;
  ⟨.statement, "", .yes, .no, "(g) Date(s) of criminal record checks;", [], (.fact "(g) Date(s) of criminal record checks;"), .nonoperative, 18516⟩,
  -- (h) Date of initial certification and re-certification and;
  ⟨.statement, "", .yes, .no, "(h) Date of initial certification and re-certification and;", [], (.fact "(h) Date of initial certification and re-certification and;"), .nonoperative, 18517⟩,
  -- (i) Emergency contact information.
  ⟨.statement, "", .yes, .no, "(i) Emergency contact information.", [], (.fact "(i) Emergency contact information."), .nonoperative, 18518⟩
]
def art1165 : Article := ⟨1165,"103 CMR 485.06",(art1165p0 ++ art1165p1)⟩

-- 103 CMR 485.07 https://www.mass.gov/regulations/103-CMR-48500-volunteers-and-volunteer-programs
def art1166p0 : Array Rule := #[
  -- The Department shall recruit volunteers from all cultural and socioeconomic segments of the community.
  ⟨.duty, "The Department", .yes, .no, "recruit volunteers from all cultural and socioeconomic segments of the community", [], (.fact "recruit volunteers from all cultural and socioeconomic segments of the community"), .review, 18519⟩,
  -- The Department shall recruit volunteers through such methods as the use of the internet and community-based speaking engagements.
  ⟨.duty, "The Department", .yes, .no, "recruit volunteers through such methods as the use of the internet and community-based speaking engagements", [], (.fact "recruit volunteers through such methods as the use of the internet and community-based speaking engagements"), .review, 18520⟩
]
def art1166 : Article := ⟨1166,"103 CMR 485.07",art1166p0⟩

-- 103 CMR 485.08 https://www.mass.gov/regulations/103-CMR-48500-volunteers-and-volunteer-programs
def art1167p0 : Array Rule := #[
  -- (1) Any person seeking to volunteer in a specific state correctional institution shall submit a completed standard volunteer application to that institution's Volunteer Services Coordinator.
  ⟨.duty, "Any person seeking to volunteer in a specific state correctional institution", .yes, .no, "submit a completed standard volunteer application to that institution's Volunteer Services Coordinator", [], (.fact "submit a completed standard volunteer application to that institution's Volunteer Services Coordinator"), .draft, 18521⟩,
  -- The standard volunteer application may be obtained from the Institutional Volunteer Services Coordinator, Director of Program Services, or his or her designee, or the Department's website at http://www.mass.gov/doc/policy.
  ⟨.permission, "The standard volunteer application", .yes, .no, "be obtained from the Institutional Volunteer Services Coordinator, Director of Program Services, or his or her designee, or the Department's website at http://www.mass.gov/doc/policy", [], (.fact "be obtained from the Institutional Volunteer Services Coordinator, Director of Program Services, or his or her designee, or the Department's website at http://www.mass.gov/doc/policy"), .review, 18522⟩,
  -- (2) The Institutional Volunteer Services Coordinator shall review the application to determine the applicant's suitability and eligibility, taking into consideration experience, qualifications, and rationale for volunteering.
  ⟨.duty, "The Institutional Volunteer Services Coordinator", .yes, .no, "review the application to determine the applicant's suitability and eligibility, taking into consideration experience, qualifications, and rationale for volunteering", [], (.fact "review the application to determine the applicant's suitability and eligibility, taking into consideration experience, qualifications, and rationale for volunteering"), .review, 18523⟩,
  -- The Institutional Volunteer Services Coordinator shall consider whether the volunteer service proposed by the applicant is consistent with the identified needs of the institution and the inmate population.
  ⟨.duty, "The Institutional Volunteer Services Coordinator", .yes, .no, "consider whether the volunteer service proposed by the applicant is consistent with the identified needs of the institution and the inmate population", [], (.fact "consider whether the volunteer service proposed by the applicant is consistent with the identified needs of the institution and the inmate population"), .review, 18524⟩,
  -- Any applicant seeking to provide professional services shall be qualified, certified, or licensed to provide such services.
  ⟨.duty, "Any applicant seeking to provide professional services", .yes, .no, "be qualified, certified, or licensed to provide such services", [], (.fact "be qualified, certified, or licensed to provide such services"), .review, 18525⟩,
  -- (3) A criminal record check shall be completed as part of the application process to identify whether there are criminal convictions that have a specific relationship to the volunteer job performance in accordance with State and Federal statutes.
  ⟨.duty, "A criminal record check", .yes, .no, "be completed as part of the application process to identify whether there are criminal convictions that have a specific relationship to the volunteer job performance in accordance with State and Federal statutes", [], (.fact "be completed as part of the application process to identify whether there are criminal convictions that have a specific relationship to the volunteer job performance in accordance with State and Federal statutes"), .review, 18526⟩,
  -- This record will include comprehensive identifier information to be collected and run against law enforcement indices.
  ⟨.procedure, "This record", .yes, .no, "include comprehensive identifier information to be collected and run against law enforcement indices", [], (.fact "include comprehensive identifier information to be collected and run against law enforcement indices"), .review, 18527⟩,
  -- If suspect information on matters with potential terrorism connections is returned on any candidate, it shall be forwarded to the local Joint Terrorism Task Force or another similar agency.
  ⟨.duty, "it", (.fact "If suspect information on matters with potential terrorism connections is returned on any candidate"), .no, "be forwarded to the local Joint Terrorism Task Force or another similar agency", [], (.fact "be forwarded to the local Joint Terrorism Task Force or another similar agency"), .review, 18528⟩,
  -- (4) The completed application shall be forwarded to the Superintendent's designee, who shall make a determination on the application and return the application to the Institutional Volunteer Services Coordinator.
  ⟨.duty, "The completed application", .yes, .no, "be forwarded to the Superintendent's designee, who shall make a determination on the application and return the application to the Institutional Volunteer Services Coordinator", [], (.fact "be forwarded to the Superintendent's designee, who shall make a determination on the application and return the application to the Institutional Volunteer Services Coordinator"), .review, 18529⟩,
  -- The Institutional Volunteer Services Coordinator shall input approved applications in the designated volunteer database and notify the applicant of the approval in writing.
  ⟨.duty, "The Institutional Volunteer Services Coordinator", .yes, .no, "input approved applications in the designated volunteer database and notify the applicant of the approval in writing", [], (.fact "input approved applications in the designated volunteer database and notify the applicant of the approval in writing"), .review, 18530⟩,
  -- (5) The Institutional Volunteer Services Coordinator shall also notify the applicant in writing if the application is denied.
  ⟨.duty, "The Institutional Volunteer Services Coordinator", (.fact "if the application is denied"), .no, "also notify the applicant in writing", [], (.fact "also notify the applicant in writing"), .draft, 18531⟩,
  -- The notification shall include the reason(s) for the denial.
  ⟨.inclusion, "The notification", .yes, .no, "the reason(s) for the denial", [], (.fact "the reason(s) for the denial"), .review, 18532⟩,
  -- The Institutional Volunteer Services Coordinator shall maintain a copy of the denied application and notification.
  ⟨.duty, "The Institutional Volunteer Services Coordinator", .yes, .no, "maintain a copy of the denied application and notification", [], (.fact "maintain a copy of the denied application and notification"), .review, 18533⟩,
  -- (6) The applicant may submit a request in writing to the Superintendent for reconsideration.
  ⟨.permission, "The applicant", .yes, .no, "submit a request in writing to the Superintendent for reconsideration", [], (.fact "submit a request in writing to the Superintendent for reconsideration"), .draft, 18534⟩,
  -- The applicant shall be notified in writing of the Superintendent's final determination.
  ⟨.duty, "The applicant", .yes, .no, "be notified in writing of the Superintendent's final determination", [], (.fact "be notified in writing of the Superintendent's final determination"), .review, 18535⟩,
  -- The notification shall include the reason(s) for the final determination.
  ⟨.inclusion, "The notification", .yes, .no, "the reason(s) for the final determination", [], (.fact "the reason(s) for the final determination"), .review, 18536⟩,
  -- The Institutional Volunteer Services Coordinator shall maintain a copy of the request and Superintendent's final determination on file.
  ⟨.duty, "The Institutional Volunteer Services Coordinator", .yes, .no, "maintain a copy of the request and Superintendent's final determination on file", [], (.fact "maintain a copy of the request and Superintendent's final determination on file"), .review, 18537⟩,
  -- (7) A permanent volunteer may request volunteer status at additional sites by contacting the Institutional Volunteer Services Coordinator at the additional institution(s).
  ⟨.permission, "A permanent volunteer", .yes, .no, "request volunteer status at additional sites by contacting the Institutional Volunteer Services Coordinator at the additional institution(s)", [], (.fact "request volunteer status at additional sites by contacting the Institutional Volunteer Services Coordinator at the additional institution(s)"), .review, 18538⟩,
  -- The Institutional Volunteer Services Coordinator shall review and update the designated volunteer database.
  ⟨.duty, "The Institutional Volunteer Services Coordinator", .yes, .no, "review and update the designated volunteer database", [], (.fact "review and update the designated volunteer database"), .review, 18539⟩
]
def art1167 : Article := ⟨1167,"103 CMR 485.08",art1167p0⟩

-- 103 CMR 485.09 https://www.mass.gov/regulations/103-CMR-48500-volunteers-and-volunteer-programs
def art1168p0 : Array Rule := #[
  -- (1) The Department recognizes that ex-offenders who have successfully transitioned to the community can serve as positive role models and utilize their unique experience and perspective to facilitate a wide variety of reentry related services.
  ⟨.statement, "", .yes, .no, "(1) The Department recognizes that ex-offenders who have successfully transitioned to the community can serve as positive role models and utilize their unique experience and perspective to facilitate a wide variety of reentry related services.", [], (.fact "(1) The Department recognizes that ex-offenders who have successfully transitioned to the community can serve as positive role models and utilize their unique experience and perspective to facilitate a wide variety of reentry related services."), .nonoperative, 18540⟩,
  -- Ex-offenders seeking to volunteer in a state correctional institution may submit a completed standard volunteer application to that institution's Volunteer Services Coordinator.
  ⟨.permission, "Ex-offenders seeking to volunteer in a state correctional institution", .yes, .no, "submit a completed standard volunteer application to that institution's Volunteer Services Coordinator", [], (.fact "submit a completed standard volunteer application to that institution's Volunteer Services Coordinator"), .draft, 18541⟩,
  -- (2) If an applicant has a criminal history, the application may only be considered after at least six months since discharge from a correctional facility with no subsequent criminal convictions.
  ⟨.permission, "the application", (.fact "If an applicant has a criminal history"), .no, "only be considered after at least six months since discharge from a correctional facility with no subsequent criminal convictions", [⟨"at least six months",.ge,6,1,"month"⟩], (.fact "only be considered after at least six months since discharge from a correctional facility with no subsequent criminal convictions"), .review, 18542⟩,
  -- Ex-offenders with post release supervision shall submit a letter of support from the supervising agency with the standard volunteer application.
  ⟨.duty, "Ex-offenders with post release supervision", .yes, .no, "submit a letter of support from the supervising agency with the standard volunteer application", [], (.fact "submit a letter of support from the supervising agency with the standard volunteer application"), .draft, 18543⟩,
  -- (3) Applicants must not be on the visiting card of any offender;
  ⟨.ban, "Applicants", .yes, .no, "be on the visiting card of any offender", [], (.fact "be on the visiting card of any offender"), .review, 18544⟩,
  -- the prospective volunteer must have been off the visiting card of any offender for a minimum of one year.
  ⟨.duty, "the prospective volunteer", .yes, .no, "have been off the visiting card of any offender for a minimum of one year", [], (.fact "have been off the visiting card of any offender for a minimum of one year"), .review, 18545⟩,
  -- (4) The Institutional Volunteer Services Coordinator shall review the application to determine the applicant's suitability and eligibility, taking into consideration such factors as the applicant's experience, qualifications, rationale for volunteering and commitment to a law-abiding lifestyle.
  ⟨.duty, "The Institutional Volunteer Services Coordinator", .yes, .no, "review the application to determine the applicant's suitability and eligibility, taking into consideration such factors as the applicant's experience, qualifications, rationale for volunteering and commitment to a law-abiding lifestyle", [], (.fact "review the application to determine the applicant's suitability and eligibility, taking into consideration such factors as the applicant's experience, qualifications, rationale for volunteering and commitment to a law-abiding lifestyle"), .review, 18546⟩,
  -- The Institutional Volunteer Services Coordinator shall consider whether any proposed volunteer service is consistent with the identified needs of the institution and the offender population.
  ⟨.duty, "The Institutional Volunteer Services Coordinator", .yes, .no, "consider whether any proposed volunteer service is consistent with the identified needs of the institution and the offender population", [], (.fact "consider whether any proposed volunteer service is consistent with the identified needs of the institution and the offender population"), .review, 18547⟩,
  -- Any applicant seeking to provide professional services shall be qualified, certified or licensed to provide such services.
  ⟨.duty, "Any applicant seeking to provide professional services", .yes, .no, "be qualified, certified or licensed to provide such services", [], (.fact "be qualified, certified or licensed to provide such services"), .review, 18548⟩,
  -- (5) All applications shall be processed in accordance with 103 CMR 485.09.
  ⟨.duty, "All applications", .yes, .no, "be processed in accordance with 103 CMR 485.09", [], (.fact "be processed in accordance with 103 CMR 485.09"), .review, 18549⟩
]
def art1168 : Article := ⟨1168,"103 CMR 485.09",art1168p0⟩

-- 103 CMR 485.10 https://www.mass.gov/regulations/103-CMR-48500-volunteers-and-volunteer-programs
def art1169p0 : Array Rule := #[
  -- (1) Any person from the community who has requested to participate in a specific program or has been recruited as a guest speaker for a limited and/or specific purpose may enter each correctional institution via the authorization to enter process a maximum of two times within a calendar year without acquiring permanent volunteer status.
  ⟨.permission, "Any person from the community", (.fact "who has requested to participate in a specific program or has been recruited as a guest speaker for a limited and/or specific purpose"), .no, "enter each correctional institution via the authorization to enter process a maximum of two times within a calendar year without acquiring permanent volunteer status", [], (.fact "enter each correctional institution via the authorization to enter process a maximum of two times within a calendar year without acquiring permanent volunteer status"), .review, 18550⟩,
  -- (2) The Shift Commander may authorize the entrance of a temporary volunteer when the information is not available in advance.
  ⟨.permission, "The Shift Commander", (.fact "when the information is not available in advance"), .no, "authorize the entrance of a temporary volunteer", [], (.fact "authorize the entrance of a temporary volunteer"), .draft, 18551⟩,
  -- The Shift Commander shall ensure that a criminal background check is completed and the information is entered in the designated volunteer database prior to the temporary volunteer entering the institution.
  ⟨.duty, "The Shift Commander", .yes, .no, "ensure that a criminal background check is completed and the information is entered in the designated volunteer database prior to the temporary volunteer entering the institution", [], (.fact "ensure that a criminal background check is completed and the information is entered in the designated volunteer database prior to the temporary volunteer entering the institution"), .review, 18552⟩,
  -- (3) Temporary volunteers shall remain under the escort of a staff member or permanent volunteer at all times.
  ⟨.duty, "Temporary volunteers", .yes, .no, "remain under the escort of a staff member or permanent volunteer at all times", [], (.fact "remain under the escort of a staff member or permanent volunteer at all times"), .review, 18553⟩
]
def art1169 : Article := ⟨1169,"103 CMR 485.10",art1169p0⟩

-- 103 CMR 485.11 https://www.mass.gov/regulations/103-CMR-48500-volunteers-and-volunteer-programs
def art1170p0 : Array Rule := #[
  -- (1) The Department recognizes that permanent volunteers who work within the Department and seek to provide supportive services to, and/or to mentor, released offenders as part of their affiliation with a community based, reentry related organization, can serve as positive role models and ensure continuity of care and successful reintegration.
  ⟨.statement, "", .yes, .no, "(1) The Department recognizes that permanent volunteers who work within the Department and seek to provide supportive services to, and/or to mentor, released offenders as part of their affiliation with a community based, reentry related organization, can serve as positive role models and ensure continuity of care and successful reintegration.", [], (.fact "(1) The Department recognizes that permanent volunteers who work within the Department and seek to provide supportive services to, and/or to mentor, released offenders as part of their affiliation with a community based, reentry related organization, can serve as positive role models and ensure continuity of care and successful reintegration."), .nonoperative, 18554⟩,
  -- Community based, reentry related organizations shall include, but not be limited to, the following:
  ⟨.inclusion, "Community based, reentry related organizations", .yes, .no, "but not be limited to, the following", [], (.fact "but not be limited to, the following"), .review, 18555⟩,
  -- (a) Faith based organizations; (b) Behavioral health, (i.e., substance abuse treatment, medical, and mental health based organizations);
  ⟨.statement, "", .yes, .no, "(a) Faith based organizations; (b) Behavioral health, (i.e., substance abuse treatment, medical, and mental health based organizations);", [], (.fact "(a) Faith based organizations; (b) Behavioral health, (i.e., substance abuse treatment, medical, and mental health based organizations);"), .nonoperative, 18556⟩,
  -- (c) Veteran groups; (d) Human service organizations;
  ⟨.statement, "", .yes, .no, "(c) Veteran groups; (d) Human service organizations;", [], (.fact "(c) Veteran groups; (d) Human service organizations;"), .nonoperative, 18557⟩,
  -- (e) Career and employment organizations.
  ⟨.statement, "", .yes, .no, "(e) Career and employment organizations.", [], (.fact "(e) Career and employment organizations."), .nonoperative, 18558⟩,
  -- (2) Permanent volunteers seeking to serve as Reentry Volunteers shall submit a Reentry Volunteer Application to their Institutional Volunteer Services Coordinator.
  ⟨.duty, "Permanent volunteers seeking to serve as Reentry Volunteers", .yes, .no, "submit a Reentry Volunteer Application to their Institutional Volunteer Services Coordinator", [], (.fact "submit a Reentry Volunteer Application to their Institutional Volunteer Services Coordinator"), .draft, 18559⟩,
  -- The applicant shall also submit a letter of support from the identified community based, reentry related organization.
  ⟨.duty, "The applicant", .yes, .no, "also submit a letter of support from the identified community based, reentry related organization", [], (.fact "also submit a letter of support from the identified community based, reentry related organization"), .draft, 18560⟩,
  -- Applicants may obtain a Reentry Volunteer Application from their Institutional Volunteer Services Coordinator, Director of Program Services or his or her designee or the Department's website http://www.mass.gov/doc/policy.
  ⟨.permission, "Applicants", .yes, .no, "obtain a Reentry Volunteer Application from their Institutional Volunteer Services Coordinator, Director of Program Services or his or her designee or the Department's website http://www.mass.gov/doc/policy", [], (.fact "obtain a Reentry Volunteer Application from their Institutional Volunteer Services Coordinator, Director of Program Services or his or her designee or the Department's website http://www.mass.gov/doc/policy"), .review, 18561⟩,
  -- (3) Permanent volunteers shall not be considered for reentry volunteer status until they have provided at least one year of active volunteer services with positive evaluations.
  ⟨.construction, "Permanent volunteers", .yes, .no, "be considered for reentry volunteer status until they have provided at least one year of active volunteer services with positive evaluations", [⟨"at least one year",.ge,1,1,"year"⟩], (.fact "be considered for reentry volunteer status until they have provided at least one year of active volunteer services with positive evaluations"), .review, 18562⟩,
  -- (4) The Institutional Volunteer Services Coordinator shall review the application to determine the applicant's suitability and eligibility, taking into consideration such factors as experience, qualifications, rationale for requesting to serve as a reentry volunteer, and affiliation with the named community based, reentry related organization.
  ⟨.duty, "The Institutional Volunteer Services Coordinator", .yes, .no, "review the application to determine the applicant's suitability and eligibility, taking into consideration such factors as experience, qualifications, rationale for requesting to serve as a reentry volunteer, and affiliation with the named community based, reentry related organization", [], (.fact "review the application to determine the applicant's suitability and eligibility, taking into consideration such factors as experience, qualifications, rationale for requesting to serve as a reentry volunteer, and affiliation with the named community based, reentry related organization"), .review, 18563⟩,
  -- (5) The completed application shall be forwarded to the Superintendent's designee, who shall make a determination on the application and return the application to the Institutional Volunteer Services Coordinator.
  ⟨.duty, "The completed application", .yes, .no, "be forwarded to the Superintendent's designee, who shall make a determination on the application and return the application to the Institutional Volunteer Services Coordinator", [], (.fact "be forwarded to the Superintendent's designee, who shall make a determination on the application and return the application to the Institutional Volunteer Services Coordinator"), .review, 18564⟩,
  -- The Institutional Volunteer Services Coordinator shall input approved applications in the designated volunteer database.
  ⟨.duty, "The Institutional Volunteer Services Coordinator", .yes, .no, "input approved applications in the designated volunteer database", [], (.fact "input approved applications in the designated volunteer database"), .draft, 18565⟩,
  -- The Institutional Volunteer Services Coordinator shall notify the applicant in writing if his or her application is approved.
  ⟨.duty, "The Institutional Volunteer Services Coordinator", (.fact "if his or her application is approved"), .no, "notify the applicant in writing", [], (.fact "notify the applicant in writing"), .review, 18566⟩,
  -- (6) The Institutional Volunteer Services Coordinator shall also notify the applicant in writing if the application is denied.
  ⟨.duty, "The Institutional Volunteer Services Coordinator", (.fact "if the application is denied"), .no, "also notify the applicant in writing", [], (.fact "also notify the applicant in writing"), .draft, 18567⟩,
  -- The notification shall include the reason(s) for the denial.
  ⟨.inclusion, "The notification", .yes, .no, "the reason(s) for the denial", [], (.fact "the reason(s) for the denial"), .review, 18568⟩,
  -- The Institutional Volunteer Services Coordinator shall maintain a copy of the denied application and notification.
  ⟨.duty, "The Institutional Volunteer Services Coordinator", .yes, .no, "maintain a copy of the denied application and notification", [], (.fact "maintain a copy of the denied application and notification"), .review, 18569⟩,
  -- (7) The applicant may submit a request in writing to the Director of Program Services for reconsideration.
  ⟨.permission, "The applicant", .yes, .no, "submit a request in writing to the Director of Program Services for reconsideration", [], (.fact "submit a request in writing to the Director of Program Services for reconsideration"), .draft, 18570⟩,
  -- The applicant shall be notified in writing of the final determination.
  ⟨.duty, "The applicant", .yes, .no, "be notified in writing of the final determination", [], (.fact "be notified in writing of the final determination"), .review, 18571⟩,
  -- The notification shall include the reasons for the final determination.
  ⟨.inclusion, "The notification", .yes, .no, "the reasons for the final determination", [], (.fact "the reasons for the final determination"), .draft, 18572⟩,
  -- The Institutional Volunteer Services Coordinator shall maintain a copy of the request and final determination on file.
  ⟨.duty, "The Institutional Volunteer Services Coordinator", .yes, .no, "maintain a copy of the request and final determination on file", [], (.fact "maintain a copy of the request and final determination on file"), .review, 18573⟩,
  -- (8) Applicants shall complete 103 DOC 225: Professional Boundaries training prior to final approval.
  ⟨.duty, "Applicants", .yes, .no, "complete 103 DOC 225: Professional Boundaries training prior to final approval", [], (.fact "complete 103 DOC 225: Professional Boundaries training prior to final approval"), .draft, 18574⟩
]
def art1170 : Article := ⟨1170,"103 CMR 485.11",art1170p0⟩

-- 103 CMR 485.12 https://www.mass.gov/regulations/103-CMR-48500-volunteers-and-volunteer-programs
def art1171p0 : Array Rule := #[
  -- (1) Any person or group seeking to establish a volunteer program or special activity in a specific state correctional institution shall submit a completed standard volunteer program application or special activity application to that institution's Volunteer Services Coordinator.
  ⟨.duty, "Any person or group seeking to establish a volunteer program or special activity in a specific state correctional institution", .yes, .no, "submit a completed standard volunteer program application or special activity application to that institution's Volunteer Services Coordinator", [], (.fact "submit a completed standard volunteer program application or special activity application to that institution's Volunteer Services Coordinator"), .review, 18575⟩,
  -- (2) The Institutional Volunteer Services Coordinator shall review the application to determine if it is consistent with the identified needs of the institution and the inmate population and submit a recommendation to the Superintendent.
  ⟨.duty, "The Institutional Volunteer Services Coordinator", (.fact "if it is consistent with the identified needs of the institution and the inmate population and submit a recommendation to the Superintendent"), .no, "review the application to determine", [], (.fact "review the application to determine"), .review, 18576⟩,
  -- (3) Approved applications shall be forwarded by the Superintendent to the Director of Program Services for further review.
  ⟨.duty, "Approved applications", .yes, .no, "be forwarded by the Superintendent to the Director of Program Services for further review", [], (.fact "be forwarded by the Superintendent to the Director of Program Services for further review"), .review, 18577⟩,
  -- (4) The Director of Program Services shall notify the Superintendent in writing of approved applications.
  ⟨.duty, "The Director of Program Services", .yes, .no, "notify the Superintendent in writing of approved applications", [], (.fact "notify the Superintendent in writing of approved applications"), .draft, 18578⟩,
  -- Applications denied by the Director of Program Services shall be forwarded to the Assistant Deputy Commissioner of Reentry for a final determination.
  ⟨.duty, "Applications denied by the Director of Program Services", .yes, .no, "be forwarded to the Assistant Deputy Commissioner of Reentry for a final determination", [], (.fact "be forwarded to the Assistant Deputy Commissioner of Reentry for a final determination"), .review, 18579⟩,
  -- (5) Applications denied by the Superintendent shall be returned to the Institutional Volunteer Services Coordinator.
  ⟨.duty, "Applications denied by the Superintendent", .yes, .no, "be returned to the Institutional Volunteer Services Coordinator", [], (.fact "be returned to the Institutional Volunteer Services Coordinator"), .review, 18580⟩,
  -- The Institutional Volunteer Services Coordinator shall notify the applicant in writing detailing the reason(s) for the denial and reconsideration process and shall maintain a copy on file.
  ⟨.duty, "The Institutional Volunteer Services Coordinator", .yes, .no, "notify the applicant in writing detailing the reason(s) for the denial and reconsideration process and shall maintain a copy on file", [], (.both (.fact "notify the applicant in writing detailing the reason(s) for the denial and reconsideration process") (.fact "maintain a copy on file")), .review, 18581⟩,
  -- (6) The applicant may submit a request in writing to the Superintendent for reconsideration.
  ⟨.permission, "The applicant", .yes, .no, "submit a request in writing to the Superintendent for reconsideration", [], (.fact "submit a request in writing to the Superintendent for reconsideration"), .draft, 18582⟩,
  -- The Superintendent shall forward the request for reconsideration with a recommendation to the Director of Program Services for final determination.
  ⟨.duty, "The Superintendent", .yes, .no, "forward the request for reconsideration with a recommendation to the Director of Program Services for final determination", [], (.fact "forward the request for reconsideration with a recommendation to the Director of Program Services for final determination"), .draft, 18583⟩,
  -- (7) The Director of Program Services shall notify the Superintendent in writing of the final determination detailing the reason(s) for the decision.
  ⟨.duty, "The Director of Program Services", .yes, .no, "notify the Superintendent in writing of the final determination detailing the reason(s) for the decision", [], (.fact "notify the Superintendent in writing of the final determination detailing the reason(s) for the decision"), .review, 18584⟩,
  -- The Superintendent shall notify the applicant of the final determination detailing the reason(s) for the decision.
  ⟨.duty, "The Superintendent", .yes, .no, "notify the applicant of the final determination detailing the reason(s) for the decision", [], (.fact "notify the applicant of the final determination detailing the reason(s) for the decision"), .review, 18585⟩,
  -- (8) No program or special activity shall be implemented prior to the authorization of the Director of Program Services.
  ⟨.ban, "program or special activity", .yes, .no, "be implemented prior to the authorization of the Director of Program Services", [], (.fact "be implemented prior to the authorization of the Director of Program Services"), .review, 18586⟩,
  -- (9) The Institutional Volunteer Services Coordinator shall maintain a file of all completed program applications and special activity applications.
  ⟨.duty, "The Institutional Volunteer Services Coordinator", .yes, .no, "maintain a file of all completed program applications and special activity applications", [], (.fact "maintain a file of all completed program applications and special activity applications"), .review, 18587⟩
]
def art1171 : Article := ⟨1171,"103 CMR 485.12",art1171p0⟩

-- 103 CMR 485.13 https://www.mass.gov/regulations/103-CMR-48500-volunteers-and-volunteer-programs
def art1172p0 : Array Rule := #[
  -- (1) Volunteers shall be informed that the Department welcomes their suggestions regarding establishing policy and procedure related to volunteer programs and the process by which to make such contributions.
  ⟨.duty, "Volunteers", .yes, .no, "be informed that the Department welcomes their suggestions regarding establishing policy and procedure related to volunteer programs and the process by which to make such contributions", [], (.fact "be informed that the Department welcomes their suggestions regarding establishing policy and procedure related to volunteer programs and the process by which to make such contributions"), .review, 18588⟩,
  -- (2) All persons who have been approved as volunteers shall participate in an orientation program which shall include, but not be limited to, the following:
  ⟨.duty, "All persons", (.fact "who have been approved as volunteers"), .no, "participate in an orientation program which shall include, but not be limited to, the following", [], (.fact "participate in an orientation program which shall include, but not be limited to, the following"), .review, 18589⟩,
  -- (a) 103 CMR 131.00: News Media Relations;
  ⟨.statement, "", .yes, .no, "(a) 103 CMR 131.00: News Media Relations;", [], (.fact "(a) 103 CMR 131.00: News Media Relations;"), .nonoperative, 18590⟩,
  -- (b) 103 DOC 153: CORI Regulations;
  ⟨.statement, "", .yes, .no, "(b) 103 DOC 153: CORI Regulations;", [], (.fact "(b) 103 DOC 153: CORI Regulations;"), .nonoperative, 18591⟩,
  -- (c) 103 DOC 215: American Correctional Association Code of Ethics;
  ⟨.statement, "", .yes, .no, "(c) 103 DOC 215: American Correctional Association Code of Ethics;", [], (.fact "(c) 103 DOC 215: American Correctional Association Code of Ethics;"), .nonoperative, 18592⟩,
  -- (d) 103 DOC 225: Professional Boundaries Policy;
  ⟨.statement, "", .yes, .no, "(d) 103 DOC 225: Professional Boundaries Policy;", [], (.fact "(d) 103 DOC 225: Professional Boundaries Policy;"), .nonoperative, 18593⟩,
  -- (e) 103 DOC 237: Prevention and Elimination of Workplace Violence;
  ⟨.statement, "", .yes, .no, "(e) 103 DOC 237: Prevention and Elimination of Workplace Violence;", [], (.fact "(e) 103 DOC 237: Prevention and Elimination of Workplace Violence;"), .nonoperative, 18594⟩,
  -- (f) 103 CMR 485.00; (g) 103 CMR 483.00: Visiting Procedures, including the dress code;
  ⟨.statement, "", .yes, .no, "(f) 103 CMR 485.00; (g) 103 CMR 483.00: Visiting Procedures, including the dress code;", [], (.fact "(f) 103 CMR 485.00; (g) 103 CMR 483.00: Visiting Procedures, including the dress code;"), .nonoperative, 18595⟩,
  -- (h) 103 DOC 519: Sexually Abusive Behavior Prevention and Intervention Policy;
  ⟨.statement, "", .yes, .no, "(h) 103 DOC 519: Sexually Abusive Behavior Prevention and Intervention Policy;", [], (.fact "(h) 103 DOC 519: Sexually Abusive Behavior Prevention and Intervention Policy;"), .nonoperative, 18596⟩,
  -- (i) Prison Rape Elimination Act (PREA);
  ⟨.statement, "", .yes, .no, "(i) Prison Rape Elimination Act (PREA);", [], (.fact "(i) Prison Rape Elimination Act (PREA);"), .nonoperative, 18597⟩,
  -- (j) Emergency Procedures; (k) Conflict of Interest Acknowledgment of Receipt;
  ⟨.statement, "", .yes, .no, "(j) Emergency Procedures; (k) Conflict of Interest Acknowledgment of Receipt;", [], (.fact "(j) Emergency Procedures; (k) Conflict of Interest Acknowledgment of Receipt;"), .nonoperative, 18598⟩,
  -- (l) Rules and Regulations Governing All Employees of the Massachusetts Department of Correction.
  ⟨.statement, "", .yes, .no, "(l) Rules and Regulations Governing All Employees of the Massachusetts Department of Correction.", [], (.fact "(l) Rules and Regulations Governing All Employees of the Massachusetts Department of Correction."), .nonoperative, 18599⟩,
  -- (3) All volunteers shall be held to the same rules, regulations and standards of propriety as employees of the Department of Correction.
  ⟨.duty, "All volunteers", .yes, .no, "be held to the same rules, regulations and standards of propriety as employees of the Department of Correction", [], (.fact "be held to the same rules, regulations and standards of propriety as employees of the Department of Correction"), .review, 18600⟩,
  -- (4) The Institutional Volunteer Services Coordinator shall document completion of the orientation program in the designated volunteer database.
  ⟨.duty, "The Institutional Volunteer Services Coordinator", .yes, .no, "document completion of the orientation program in the designated volunteer database", [], (.fact "document completion of the orientation program in the designated volunteer database"), .draft, 18601⟩,
  -- (5) Volunteers shall sign both a release form and the rules agreement form prior to their initial entrance to the correctional institution.
  ⟨.duty, "Volunteers", .yes, .no, "sign both a release form and the rules agreement form prior to their initial entrance to the correctional institution", [], (.fact "sign both a release form and the rules agreement form prior to their initial entrance to the correctional institution"), .review, 18602⟩,
  -- These forms shall be kept on file by the Institutional Volunteer Services Coordinator.
  ⟨.duty, "These forms", .yes, .no, "be kept on file by the Institutional Volunteer Services Coordinator", [], (.fact "be kept on file by the Institutional Volunteer Services Coordinator"), .review, 18603⟩,
  -- (6) Permanent volunteers shall complete an annual re- certification process which shall include, but not be limited to, the following:
  ⟨.duty, "Permanent volunteers", .yes, .no, "complete an annual re- certification process which shall include, but not be limited to, the following", [], (.fact "complete an annual re- certification process which shall include, but not be limited to, the following"), .review, 18604⟩,
  -- (a) Volunteer Training and Acknowledgment of PREA;
  ⟨.statement, "", .yes, .no, "(a) Volunteer Training and Acknowledgment of PREA;", [], (.fact "(a) Volunteer Training and Acknowledgment of PREA;"), .nonoperative, 18605⟩,
  -- (b) Standard Volunteer Renewal Form;
  ⟨.statement, "", .yes, .no, "(b) Standard Volunteer Renewal Form;", [], (.fact "(b) Standard Volunteer Renewal Form;"), .nonoperative, 18606⟩,
  -- (c) Conflict of Interest Acknowledgment of Receipt;
  ⟨.statement, "", .yes, .no, "(c) Conflict of Interest Acknowledgment of Receipt;", [], (.fact "(c) Conflict of Interest Acknowledgment of Receipt;"), .nonoperative, 18607⟩,
  -- (d) Emergency Personal Information;
  ⟨.statement, "", .yes, .no, "(d) Emergency Personal Information;", [], (.fact "(d) Emergency Personal Information;"), .nonoperative, 18608⟩,
  -- (e) Volunteer Recertification Quiz;
  ⟨.statement, "", .yes, .no, "(e) Volunteer Recertification Quiz;", [], (.fact "(e) Volunteer Recertification Quiz;"), .nonoperative, 18609⟩,
  -- (f) Volunteer Survey; (g) Review of Massachusetts Department of Correction Summary Rules for Volunteers.
  ⟨.statement, "", .yes, .no, "(f) Volunteer Survey; (g) Review of Massachusetts Department of Correction Summary Rules for Volunteers.", [], (.fact "(f) Volunteer Survey; (g) Review of Massachusetts Department of Correction Summary Rules for Volunteers."), .nonoperative, 18610⟩
]
def art1172 : Article := ⟨1172,"103 CMR 485.13",art1172p0⟩

-- 103 CMR 485.14 https://www.mass.gov/regulations/103-CMR-48500-volunteers-and-volunteer-programs
def art1173p0 : Array Rule := #[
  -- (1) All volunteers shall, upon entering the institution, complete the visitor's log in full and then present a valid driver's license or similar photo identification to the Shift Commander or the Officer in Charge.
  ⟨.duty, "All volunteers", (.fact "upon entering the institution"), .no, "complete the visitor's log in full and then present a valid driver's license or similar photo identification to the Shift Commander or the Officer in Charge", [], (.fact "complete the visitor's log in full and then present a valid driver's license or similar photo identification to the Shift Commander or the Officer in Charge"), .review, 18611⟩,
  -- (2) Applicable laws, rules, and regulations governing the entrance of a person to a correctional institution shall be applicable to volunteers.
  ⟨.duty, "Applicable laws, rules, and regulations governing the entrance of a person to a correctional institution", .yes, .no, "be applicable to volunteers", [], (.fact "be applicable to volunteers"), .review, 18612⟩,
  -- (3) Any questions by institutional personnel regarding the entrance of a volunteer or volunteer program into the correctional institution shall be immediately referred to their Institutional Volunteer Services Coordinator.
  ⟨.duty, "Any questions by institutional personnel regarding the entrance of a volunteer or volunteer program into the correctional institution", .yes, .no, "be immediately referred to their Institutional Volunteer Services Coordinator", [], (.fact "be immediately referred to their Institutional Volunteer Services Coordinator"), .review, 18613⟩,
  -- The Institutional Volunteer Services Coordinator shall attempt to resolve any concerns as soon as possible.
  ⟨.duty, "The Institutional Volunteer Services Coordinator", .yes, .no, "attempt to resolve any concerns as soon as possible", [], (.fact "attempt to resolve any concerns as soon as possible"), .draft, 18614⟩
]
def art1173 : Article := ⟨1173,"103 CMR 485.14",art1173p0⟩

-- 103 CMR 485.15 https://www.mass.gov/regulations/103-CMR-48500-volunteers-and-volunteer-programs
def art1174p0 : Array Rule := #[
  -- (1) The Superintendent or a designee may assign such institutional personnel as deemed appropriate to volunteers and volunteer programs.
  ⟨.permission, "The Superintendent or a designee", .yes, .no, "assign such institutional personnel as deemed appropriate to volunteers and volunteer programs", [], (.fact "assign such institutional personnel as deemed appropriate to volunteers and volunteer programs"), .review, 18615⟩,
  -- (2) Applicable laws, rules, and regulations governing persons employed by or visiting a state correctional institution shall be applicable to all volunteers.
  ⟨.duty, "Applicable laws, rules, and regulations governing persons employed by or visiting a state correctional institution", .yes, .no, "be applicable to all volunteers", [], (.fact "be applicable to all volunteers"), .review, 18616⟩,
  -- (3) In an emergency, or where there is an alleged violation of a rule or regulation of the correctional institution or of a criminal statute, an officer may, with the approval of the Shift Commander or OIC, order that a volunteer temporarily leave the correctional institution.
  ⟨.permission, "In an emergency, or an officer", (.fact "where there is an alleged violation of a rule or regulation of the correctional institution or of a criminal statute"), .no, "with the approval of the Shift Commander or OIC, order that a volunteer temporarily leave the correctional institution", [], (.fact "with the approval of the Shift Commander or OIC, order that a volunteer temporarily leave the correctional institution"), .review, 18617⟩,
  -- In such cases, the Institutional Volunteer Services Coordinator or a designee shall notify the volunteer, or the coordinator of the volunteer program, as soon as possible regarding the status of said volunteer or volunteer program.
  ⟨.duty, "In such cases, the Institutional Volunteer Services Coordinator or a designee", .yes, .no, "notify the volunteer, or the coordinator of the volunteer program, as soon as possible regarding the status of said volunteer or volunteer program", [], (.fact "notify the volunteer, or the coordinator of the volunteer program, as soon as possible regarding the status of said volunteer or volunteer program"), .review, 18618⟩,
  -- The Institutional Volunteer Services Coordinator shall also submit a written recommendation to the Superintendent regarding the continued presence of the volunteer or volunteer program in the correctional institution as soon as possible.
  ⟨.duty, "The Institutional Volunteer Services Coordinator", .yes, .no, "also submit a written recommendation to the Superintendent regarding the continued presence of the volunteer or volunteer program in the correctional institution as soon as possible", [], (.fact "also submit a written recommendation to the Superintendent regarding the continued presence of the volunteer or volunteer program in the correctional institution as soon as possible"), .review, 18619⟩,
  -- (4) Where the Superintendent or a designee, after reviewing the recommendation of the Institutional Volunteer Services Coordinator, rescinds the approval of the volunteer or volunteer program, 103 CMR 485.08 shall be fully applicable.
  ⟨.duty, "after reviewing the recommendation of the Institutional Volunteer Services Coordinator, rescinds the approval of the volunteer or volunteer program, 103 CMR 485.08", (.fact "Where the Superintendent or a designee"), .no, "be fully applicable", [], (.fact "be fully applicable"), .review, 18620⟩
]
def art1174 : Article := ⟨1174,"103 CMR 485.15",art1174p0⟩

-- 103 CMR 485.16 https://www.mass.gov/regulations/103-CMR-48500-volunteers-and-volunteer-programs
def art1175p0 : Array Rule := #[
  -- (1) A Superintendent or a designee may deny any volunteer or volunteer program entrance to the facility.
  ⟨.permission, "A Superintendent or a designee", .yes, .no, "deny any volunteer or volunteer program entrance to the facility", [], (.fact "deny any volunteer or volunteer program entrance to the facility"), .review, 18621⟩,
  -- A Superintendent or a designee may rescind the approval of a volunteer or a volunteer program under circumstances that include, but are not limited to, the following:
  ⟨.permission, "A Superintendent or a designee", .yes, .no, "rescind the approval of a volunteer or a volunteer program under circumstances that include, but are not limited to, the following", [], (.fact "rescind the approval of a volunteer or a volunteer program under circumstances that include, but are not limited to, the following"), .review, 18622⟩,
  -- (a) When the volunteer or a volunteer program does not adequately fulfill his/her/its stated purposes;
  ⟨.statement, "", .yes, .no, "(a) When the volunteer or a volunteer program does not adequately fulfill his/her/its stated purposes;", [], (.fact "(a) When the volunteer or a volunteer program does not adequately fulfill his/her/its stated purposes;"), .nonoperative, 18623⟩,
  -- (b) When a rule or regulation of the correctional institution or a criminal statute or a court order has been violated;
  ⟨.statement, "", .yes, .no, "(b) When a rule or regulation of the correctional institution or a criminal statute or a court order has been violated;", [], (.fact "(b) When a rule or regulation of the correctional institution or a criminal statute or a court order has been violated;"), .nonoperative, 18624⟩,
  -- (c) When there is reliable evidence that the continued presence of the volunteer or the volunteer program in the correctional institution would present a threat to the security or orderly running of the institution.
  ⟨.statement, "", .yes, .no, "(c) When there is reliable evidence that the continued presence of the volunteer or the volunteer program in the correctional institution would present a threat to the security or orderly running of the institution.", [], (.fact "(c) When there is reliable evidence that the continued presence of the volunteer or the volunteer program in the correctional institution would present a threat to the security or orderly running of the institution."), .nonoperative, 18625⟩,
  -- (2) When a Superintendent or a designee rescinds the approval of a volunteer or a volunteer program, the volunteer or volunteer program shall be notified of the reasons in writing.
  ⟨.duty, "the volunteer or volunteer program", (.fact "When a Superintendent or a designee rescinds the approval of a volunteer or a volunteer program"), .no, "be notified of the reasons in writing", [], (.fact "be notified of the reasons in writing"), .review, 18626⟩,
  -- (3) The Superintendent shall notify the Assistant Deputy Commissioner of Reentry of such rescission, and detail the reason for the rescission, utilizing the Barred Volunteer Notification form.
  ⟨.duty, "The Superintendent", .yes, .no, "notify the Assistant Deputy Commissioner of Reentry of such rescission, and detail the reason for the rescission, utilizing the Barred Volunteer Notification form", [], (.fact "notify the Assistant Deputy Commissioner of Reentry of such rescission, and detail the reason for the rescission, utilizing the Barred Volunteer Notification form"), .review, 18627⟩,
  -- The Assistant Deputy Commissioner of Reentry shall ensure that Department-wide notification is made of the rescission.
  ⟨.duty, "The Assistant Deputy Commissioner of Reentry", .yes, .no, "ensure that Department-wide notification is made of the rescission", [], (.fact "ensure that Department-wide notification is made of the rescission"), .draft, 18628⟩,
  -- (4) The Institutional Volunteer Services Coordinator shall be responsible for notifying the volunteer or the coordinator of the volunteer program, in writing, in the event that the Superintendent rescinds the approval of a volunteer or a volunteer program.
  ⟨.duty, "The Institutional Volunteer Services Coordinator", (.fact "in the event that the Superintendent rescinds the approval of a volunteer or a volunteer program"), .no, "be responsible for notifying the volunteer or the coordinator of the volunteer program, in writing", [], (.fact "be responsible for notifying the volunteer or the coordinator of the volunteer program, in writing"), .review, 18629⟩,
  -- (5) The Deputy Commissioner of Clinical Services and Reentry may deny entrance of any volunteer or volunteer program to any or all sites and shall notify the appropriate Superintendent(s) of such denial and the reasons for it as soon as is practical.
  ⟨.permission, "The Deputy Commissioner of Clinical Services and Reentry", .yes, .no, "deny entrance of any volunteer or volunteer program to any or all sites and shall notify the appropriate Superintendent(s) of such denial and the reasons for it as soon as is practical", [], (.fact "deny entrance of any volunteer or volunteer program to any or all sites and shall notify the appropriate Superintendent(s) of such denial and the reasons for it as soon as is practical"), .review, 18630⟩,
  -- The Deputy Commissioner of Clinical Services and Reentry shall ensure that Department-wide notification is made of the denial.
  ⟨.duty, "The Deputy Commissioner of Clinical Services and Reentry", .yes, .no, "ensure that Department-wide notification is made of the denial", [], (.fact "ensure that Department-wide notification is made of the denial"), .draft, 18631⟩,
  -- (6) The Superintendent shall take such steps as are necessary to prevent a volunteer or a volunteer program, whose approval has been rescinded, from entering the correctional institution pending final determination.
  ⟨.duty, "The Superintendent", .yes, .no, "take such steps as are necessary to prevent a volunteer or a volunteer program, whose approval has been rescinded, from entering the correctional institution pending final determination", [], (.fact "take such steps as are necessary to prevent a volunteer or a volunteer program, whose approval has been rescinded, from entering the correctional institution pending final determination"), .review, 18632⟩,
  -- (7) The volunteer or the coordinator of the volunteer program may request reconsideration, in writing, as follows:
  ⟨.permission, "The volunteer or the coordinator of the volunteer program", .yes, .no, "request reconsideration, in writing, as follows", [], (.fact "request reconsideration, in writing, as follows"), .review, 18633⟩,
  -- (a) If approval has been rescinded by the Superintendent's designee, by requesting that the Superintendent reconsider that decision.
  ⟨.statement, "", .yes, .no, "(a) If approval has been rescinded by the Superintendent's designee, by requesting that the Superintendent reconsider that decision.", [], (.fact "(a) If approval has been rescinded by the Superintendent's designee, by requesting that the Superintendent reconsider that decision."), .nonoperative, 18634⟩,
  -- (b) If approval has been rescinded by the Superintendent, by requesting that the Director of Program Services reconsider that decision;
  ⟨.statement, "", .yes, .no, "(b) If approval has been rescinded by the Superintendent, by requesting that the Director of Program Services reconsider that decision;", [], (.fact "(b) If approval has been rescinded by the Superintendent, by requesting that the Director of Program Services reconsider that decision;"), .nonoperative, 18635⟩,
  -- (c) If approval has been rescinded by the Director of Program Services, by requesting that the Assistant Deputy Commissioner of Reentry reconsider that decision.
  ⟨.statement, "", .yes, .no, "(c) If approval has been rescinded by the Director of Program Services, by requesting that the Assistant Deputy Commissioner of Reentry reconsider that decision.", [], (.fact "(c) If approval has been rescinded by the Director of Program Services, by requesting that the Assistant Deputy Commissioner of Reentry reconsider that decision."), .nonoperative, 18636⟩,
  -- (8) If the Superintendent or Assistant Deputy Commissioner of Reentry affirms the decision to rescind, the volunteer or the coordinator of the volunteer program shall be notified, in writing, and as soon as possible, of the determination, detailing the reasons.
  ⟨.duty, "the volunteer or the coordinator of the volunteer program", (.fact "If the Superintendent or Assistant Deputy Commissioner of Reentry affirms the decision to rescind"), .no, "be notified, in writing, and as soon as possible, of the determination, detailing the reasons", [], (.fact "be notified, in writing, and as soon as possible, of the determination, detailing the reasons"), .review, 18637⟩,
  -- (9) The Superintendent shall notify the Assistant Deputy Commissioner of Reentry when a volunteer is reinstated.
  ⟨.duty, "The Superintendent", (.fact "when a volunteer is reinstated"), .no, "notify the Assistant Deputy Commissioner of Reentry", [], (.fact "notify the Assistant Deputy Commissioner of Reentry"), .draft, 18638⟩,
  -- It is the responsibility of the Assistant Deputy Commissioner of Reentry to ensure that Department-wide notification is made of the reinstatement.
  ⟨.statement, "", .yes, .no, "It is the responsibility of the Assistant Deputy Commissioner of Reentry to ensure that Department-wide notification is made of the reinstatement.", [], (.fact "It is the responsibility of the Assistant Deputy Commissioner of Reentry to ensure that Department-wide notification is made of the reinstatement."), .nonoperative, 18639⟩
]
def art1175 : Article := ⟨1175,"103 CMR 485.16",art1175p0⟩

-- 103 CMR 485.17 https://www.mass.gov/regulations/103-CMR-48500-volunteers-and-volunteer-programs
def art1176p0 : Array Rule := #[
  -- (1) The Deputy Commissioner of Clinical Services and Reentry is the reviewing authority for 103 CMR 485.17 and shall ensure that all volunteer programs are reviewed and evaluated annually.
  ⟨.duty, "The Deputy Commissioner of Clinical Services and Reentry is the reviewing authority for 103 CMR 485.17 and", .yes, .no, "ensure that all volunteer programs are reviewed and evaluated annually", [], (.fact "ensure that all volunteer programs are reviewed and evaluated annually"), .review, 18640⟩,
  -- (2) The Director of Program Services shall be responsible for the implementation and monitoring of 103 CMR 485.00 throughout the Department.
  ⟨.duty, "The Director of Program Services", .yes, .no, "be responsible for the implementation and monitoring of 103 CMR 485.00 throughout the Department", [], (.fact "be responsible for the implementation and monitoring of 103 CMR 485.00 throughout the Department"), .review, 18641⟩,
  -- (3) Each Institutional Volunteer Services Coordinator, under the supervision of the Superintendent, shall be responsible for the implementation and monitoring of 103 CMR 485.00 at the institution.
  ⟨.duty, "Each Institutional Volunteer Services Coordinator, under the supervision of the Superintendent", .yes, .no, "be responsible for the implementation and monitoring of 103 CMR 485.00 at the institution", [], (.fact "be responsible for the implementation and monitoring of 103 CMR 485.00 at the institution"), .review, 18642⟩
]
def art1176 : Article := ⟨1176,"103 CMR 485.17",art1176p0⟩

-- 103 CMR 485.18 https://www.mass.gov/regulations/103-CMR-48500-volunteers-and-volunteer-programs
def art1177p0 : Array Rule := #[
  -- 103 CMR 485.00 shall be reviewed at least annually from the effective date by the Commissioner or a designee.
  ⟨.duty, "103 CMR 485.00", .yes, .no, "be reviewed at least annually from the effective date by the Commissioner or a designee", [], (.fact "be reviewed at least annually from the effective date by the Commissioner or a designee"), .review, 18643⟩,
  -- The party or parties conducting the review shall develop a memorandum to the Commissioner, with a copy to the central policy file, indicating the revisions, additions, or deletions which shall be included for the Commissioner's written approval and shall become effective pursuant to applicable law.
  ⟨.duty, "The party or parties conducting the review", .yes, .no, "develop a memorandum to the Commissioner, with a copy to the central policy file, indicating the revisions, additions, or deletions which shall be included for the Commissioner's written approval and shall become effective pursuant to applicable law", [], (.fact "develop a memorandum to the Commissioner, with a copy to the central policy file, indicating the revisions, additions, or deletions which shall be included for the Commissioner's written approval and shall become effective pursuant to applicable law"), .review, 18644⟩
]
def art1177 : Article := ⟨1177,"103 CMR 485.18",art1177p0⟩

-- 103 CMR 485.19 https://www.mass.gov/regulations/103-CMR-48500-volunteers-and-volunteer-programs
def art1178p0 : Array Rule := #[
  -- If any article, section, subsection, sentence, clause or phrase, of 103 CMR 485.00 is for any reason held to be unconstitutional, contrary to state, in excess of the authority of the Commissioner or otherwise inoperative, such decision shall not affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 485.00.
  ⟨.ban, "section, subsection, sentence, clause or phrase, of 103 CMR 485.00 is for any reason held to be unconstitutional, contrary to state, in excess of the authority of the Commissioner or otherwise inoperative, such decision", (.fact "If any article"), .no, "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 485.00", [], (.fact "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 485.00"), .review, 18645⟩,
  -- REGULATORY AUTHORITY 103 CMR 485.00: M.G.L. c. 124, § 1(q) and c. 127, § 36.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 485.00: M.G.L. c. 124, § 1(q) and c. 127, § 36.", [], (.fact "REGULATORY AUTHORITY 103 CMR 485.00: M.G.L. c. 124, § 1(q) and c. 127, § 36."), .nonoperative, 18646⟩
]
def art1178 : Article := ⟨1178,"103 CMR 485.19",art1178p0⟩

-- 103 CMR 486.01 https://www.mass.gov/regulations/103-CMR-48600-attorney-access-at-massachusetts-correctional-institutions
def art1179p0 : Array Rule := #[
  -- 103 CMR 486.00 is designed to facilitate inmate access to legal counsel.
  ⟨.purpose, "103 CMR 486.00 is", .yes, .no, "facilitate inmate access to legal counsel", [], (.fact "facilitate inmate access to legal counsel"), .review, 18647⟩,
  -- 103 CMR 486.00 sets forth standards for access to inmates afforded to attorneys, law students, paralegals, private investigators and interpreters and shall not be construed to prohibit the superintendent of any state correctional facility from granting additional access under appropriate circumstances.
  ⟨.construction, "103 CMR 486.00 sets forth standards for access to inmates afforded to attorneys, law students, paralegals, private investigators and interpreters and", .yes, .no, "shall not be construed to prohibit the superintendent of any state correctional facility from granting additional access under appropriate circumstances", [], (.fact "shall not be construed to prohibit the superintendent of any state correctional facility from granting additional access under appropriate circumstances"), .review, 18648⟩
]
def art1179 : Article := ⟨1179,"103 CMR 486.01",art1179p0⟩

-- 103 CMR 486.02 https://www.mass.gov/regulations/103-CMR-48600-attorney-access-at-massachusetts-correctional-institutions
def art1180p0 : Array Rule := #[
  -- 103 CMR 486.00 cancels all previous Department of Correction (Department) or institution policy statements, rules or regulations relating to access to inmates by attorneys, law students, paralegals, private investigators or interpreters if such policy statements, rules or regulations are inconsistent with 103 CMR 486.00.
  ⟨.repeal, "103 CMR 486.00", (.fact "if such policy statements, rules or regulations are inconsistent with 103 CMR 486.00"), .no, "all previous Department of Correction (Department) or institution policy statements, rules or regulations relating to access to inmates by attorneys, law students, paralegals, private investigators or interpreters", [], (.fact "all previous Department of Correction (Department) or institution policy statements, rules or regulations relating to access to inmates by attorneys, law students, paralegals, private investigators or interpreters"), .review, 18649⟩
]
def art1180 : Article := ⟨1180,"103 CMR 486.02",art1180p0⟩

-- 103 CMR 486.03 https://www.mass.gov/regulations/103-CMR-48600-attorney-access-at-massachusetts-correctional-institutions
def art1181p0 : Array Rule := #[
  -- 103 CMR 486.00 is applicable to all employees and inmates at all state correctional institutions within the Department.
  ⟨.scope, "103 CMR 486.00", .yes, .no, "to all employees and inmates at all state correctional institutions within the Department", [], (.fact "to all employees and inmates at all state correctional institutions within the Department"), .review, 18650⟩
]
def art1181 : Article := ⟨1181,"103 CMR 486.03",art1181p0⟩

-- 103 CMR 486.04 https://www.mass.gov/regulations/103-CMR-48600-attorney-access-at-massachusetts-correctional-institutions
def art1182p0 : Array Rule := #[
  -- 103 CMR 486.00 shall be maintained in the central policy file of the Department and shall be accessible to all Department employees.
  ⟨.duty, "103 CMR 486.00", .yes, .no, "be maintained in the central policy file of the Department and shall be accessible to all Department employees", [], (.both (.fact "be maintained in the central policy file of the Department") (.fact "be accessible to all Department employees")), .review, 18651⟩,
  -- A copy of 103 CMR 486.00 shall also be maintained in each superintendent's central policy file, in each inmate library, and available upon request at the lobby of each correctional institution.
  ⟨.duty, "A copy of 103 CMR 486.00", (.fact "upon request at the lobby of each correctional institution"), .no, "also be maintained in each superintendent's central policy file, in each inmate library, and available", [], (.fact "also be maintained in each superintendent's central policy file, in each inmate library, and available"), .review, 18652⟩
]
def art1182 : Article := ⟨1182,"103 CMR 486.04",art1182p0⟩

-- 103 CMR 486.05 https://www.mass.gov/regulations/103-CMR-48600-attorney-access-at-massachusetts-correctional-institutions
def art1183p0 : Array Rule := #[
  -- Attorney. Any active member of the bar of Massachusetts or any other jurisdiction, state or federal, who is in good standing, or any law school graduate who is practicing pursuant to Massachusetts Supreme Judicial Court Rule 3:03, and who represents, seeks to represent, or wishes to meet with, an inmate at a Massachusetts Correctional Institution for pending or potential litigation purposes or for the purposes of an administrative hearing.
  ⟨.definition, "Attorney", .yes, .no, "Any active member of the bar of Massachusetts or any other jurisdiction, state or federal, who is in good standing, or any law school graduate who is practicing pursuant to Massachusetts Supreme Judicial Court Rule 3:03, and who represents, seeks to represent, or wishes to meet with, an inmate at a Massachusetts Correctional Institution for pending or potential litigation purposes or for the purposes of an administrative hearing", [], (.fact "Any active member of the bar of Massachusetts or any other jurisdiction, state or federal, who is in good standing, or any law school graduate who is practicing pursuant to Massachusetts Supreme Judicial Court Rule 3:03, and who represents, seeks to represent, or wishes to meet with, an inmate at a Massachusetts Correctional Institution for pending or potential litigation purposes or for the purposes of an administrative hearing"), .review, 18653⟩,
  -- Inmates Housed Apart from the General Population.
  ⟨.statement, "", .yes, .no, "Inmates Housed Apart from the General Population.", [], (.fact "Inmates Housed Apart from the General Population."), .nonoperative, 18654⟩,
  -- Any inmate in administrative separate confinement or segregation as a result of Departmental classification or hospital confinement.
  ⟨.statement, "", .yes, .no, "Any inmate in administrative separate confinement or segregation as a result of Departmental classification or hospital confinement.", [], (.fact "Any inmate in administrative separate confinement or segregation as a result of Departmental classification or hospital confinement."), .nonoperative, 18655⟩,
  -- Interpreter. Any person screened and/or certified by the Massachusetts Trial Court Office of Court Interpreter Services who converts spoken, written or sign language statements from one language to another.
  ⟨.definition, "Interpreter", .yes, .no, "Any person screened and/or certified by the Massachusetts Trial Court Office of Court Interpreter Services who converts spoken, written or sign language statements from one language to another", [], (.fact "Any person screened and/or certified by the Massachusetts Trial Court Office of Court Interpreter Services who converts spoken, written or sign language statements from one language to another"), .review, 18656⟩,
  -- Law Student. Any person enrolled in an accredited law school.
  ⟨.definition, "Law Student", .yes, .no, "Any person enrolled in an accredited law school", [], (.fact "Any person enrolled in an accredited law school"), .review, 18657⟩,
  -- (MA REG. # 1296, Dated 9-25-15) Non-contact Visit.
  ⟨.statement, "", .yes, .no, "(MA REG. # 1296, Dated 9-25-15) Non-contact Visit.", [], (.fact "(MA REG. # 1296, Dated 9-25-15) Non-contact Visit."), .nonoperative, 18658⟩,
  -- A one-on-one meeting between an attorney and an inmate with an opportunity for conversational privacy, eye-contact, and the ability to exchange court documents and legal materials with the assistance of correctional staff, but without an opportunity for physical contact.
  ⟨.statement, "", .yes, .no, "A one-on-one meeting between an attorney and an inmate with an opportunity for conversational privacy, eye-contact, and the ability to exchange court documents and legal materials with the assistance of correctional staff, but without an opportunity for physical contact.", [], (.fact "A one-on-one meeting between an attorney and an inmate with an opportunity for conversational privacy, eye-contact, and the ability to exchange court documents and legal materials with the assistance of correctional staff, but without an opportunity for physical contact."), .nonoperative, 18659⟩,
  -- Paralegal. Any person who works on legal and related matters under the authorization and supervision of an attorney as defined in 103 CMR 486.05: Attorney.
  ⟨.definition, "Paralegal", .yes, .no, "Any person who works on legal and related matters under the authorization and supervision of an attorney as defined in 103 CMR 486.05: Attorney", [], (.fact "Any person who works on legal and related matters under the authorization and supervision of an attorney as defined in 103 CMR 486.05: Attorney"), .review, 18660⟩,
  -- Pat Down Search. A clothed search of an individual limited to the pressing of hands against the outer surface of an individual's clothing, including the interior of pockets, as well as inspection of an individual's hair or hairpiece.
  ⟨.definition, "Pat Down Search", .yes, .no, "A clothed search of an individual limited to the pressing of hands against the outer surface of an individual's clothing, including the interior of pockets, as well as inspection of an individual's hair or hairpiece", [], (.fact "A clothed search of an individual limited to the pressing of hands against the outer surface of an individual's clothing, including the interior of pockets, as well as inspection of an individual's hair or hairpiece"), .review, 18661⟩,
  -- It does not include the removal of any of the person's clothing except footwear, accessories (e.g., belts, scarves, etc.) and outer garments (e.g., sweaters, blazers, suit jackets, coats, hats, etc.), which may be inspected upon such removal.
  ⟨.permission, "It does not include the removal of any of the person's clothing accessories (e.g., belts, scarves, etc.) and outer garments (e.g., sweaters, blazers, suit jackets, coats, hats, etc.)", (.both (.fact "upon such removal") (.fact "which")), (.fact "except footwear"), "be inspected", [], (.fact "be inspected"), .review, 18662⟩,
  -- Private Investigator. A person who is licensed pursuant to M.G.L. c. 147, § 25 or is exempt from said licensing requirements pursuant to M.G.L. c. 147, § 23, and is engaged in business as a private detective, private investigator, or investigator, and who is either working under the authorization and supervision of an attorney, or on a verified pro se litigation, or has been appointed to an active legal matter by a court of competent jurisdiction.
  ⟨.exceptionRule, "Private Investigator. A person", (.fact "who is licensed pursuant to M.G.L. c. 147, § 25 or"), .no, "said licensing requirements pursuant to M.G.L. c. 147, § 23, and is engaged in business as a private detective, private investigator, or investigator, and who is either working under the authorization and supervision of an attorney, or on a verified pro se litigation, or has been appointed to an active legal matter by a court of competent jurisdiction", [], (.fact "said licensing requirements pursuant to M.G.L. c. 147, § 23, and is engaged in business as a private detective, private investigator, or investigator, and who is either working under the authorization and supervision of an attorney, or on a verified pro se litigation, or has been appointed to an active legal matter by a court of competent jurisdiction"), .review, 18663⟩,
  -- Reasonable Suspicion. Specific, articulable facts and circumstances that warrant a rational inference by a person with correctional experience that a visitor may be engaged in, attempting to engage in, or about to engage in, criminal or other prohibited activity.
  ⟨.permission, "Reasonable Suspicion. Specific, articulable facts and circumstances", (.fact "that warrant a rational inference by a person with correctional experience that a visitor"), .no, "be engaged in, attempting to engage in, or about to engage in, criminal or other prohibited activity", [], (.fact "be engaged in, attempting to engage in, or about to engage in, criminal or other prohibited activity"), .review, 18664⟩,
  -- Triggering a metal detection device alone, does not create reasonable suspicion, but may be considered in determining whether reasonable suspicion exists.
  ⟨.permission, "Triggering a metal detection device alone, does not create reasonable suspicion, but", .yes, .no, "be considered in determining whether reasonable suspicion exists", [], (.fact "be considered in determining whether reasonable suspicion exists"), .review, 18665⟩
]
def art1183 : Article := ⟨1183,"103 CMR 486.05",art1183p0⟩

-- 103 CMR 486.06 https://www.mass.gov/regulations/103-CMR-48600-attorney-access-at-massachusetts-correctional-institutions
def art1184p0 : Array Rule := #[
  -- (1) An attorney shall be entitled to access as provided in 103 CMR 486.00 for the purpose of establishing or furthering an attorney/client relationship or for the purpose of interviewing a witness for pending or potential litigation or an administrative hearing in which the attorney represents a party, in each case if the inmate with whom he or she wishes to visit agrees to such a visit.
  ⟨.right, "An attorney", (.fact "if the inmate with whom he or she wishes to visit agrees to such a visit"), .no, "access as provided in 103 CMR 486.00 for the purpose of establishing or furthering an attorney/client relationship or for the purpose of interviewing a witness for pending or potential litigation or an administrative hearing in which the attorney represents a party, in each case", [], (.fact "access as provided in 103 CMR 486.00 for the purpose of establishing or furthering an attorney/client relationship or for the purpose of interviewing a witness for pending or potential litigation or an administrative hearing in which the attorney represents a party, in each case"), .review, 18666⟩,
  -- An attorney may be required to identify the purpose of a visit as conforming to the specifications of the foregoing sentence but shall not be required to disclose the purpose of a visit or the nature of his or her business in any greater detail.
  ⟨.permission, "An attorney", .yes, .no, "be required to identify the purpose of a visit as conforming to the specifications of the foregoing sentence but shall not be required to disclose the purpose of a visit or the nature of his or her business in any greater detail", [], (.fact "be required to identify the purpose of a visit as conforming to the specifications of the foregoing sentence but shall not be required to disclose the purpose of a visit or the nature of his or her business in any greater detail"), .review, 18667⟩,
  -- (2) A law student shall be entitled to access as provided in 103 CMR 486.00 for the purposes specified in 103 CMR 486.06(1), if the law student is working under the authorization and supervision of an attorney, provided:
  ⟨.right, "A law student", (.fact "if the law student is working under the authorization and supervision of an attorney, provided"), .no, "access as provided in 103 CMR 486.00 for the purposes specified in 103 CMR 486.06(1)", [], (.fact "access as provided in 103 CMR 486.00 for the purposes specified in 103 CMR 486.06(1)"), .review, 18668⟩,
  -- (a) that said law student has at least three business days prior to the first intended visit to an institution, supplied to the institution a letter signed by the dean, a member of the dean's staff, the registrar or a member of the registrar's staff, of the student's law school identifying the student as enrolled at that law school;
  ⟨.statement, "", .yes, .no, "(a) that said law student has at least three business days prior to the first intended visit to an institution, supplied to the institution a letter signed by the dean, a member of the dean's staff, the registrar or a member of the registrar's staff, of the student's law school identifying the student as enrolled at that law school;", [], (.fact "(a) that said law student has at least three business days prior to the first intended visit to an institution, supplied to the institution a letter signed by the dean, a member of the dean's staff, the registrar or a member of the registrar's staff, of the student's law school identifying the student as enrolled at that law school;"), .nonoperative, 18669⟩,
  -- and (b) the dean, a member of the dean's staff, the registrar or a member of the registrar's staff, has confirmed the letter when telephoned by an employee of the institution.
  ⟨.statement, "", .yes, .no, "and (b) the dean, a member of the dean's staff, the registrar or a member of the registrar's staff, has confirmed the letter when telephoned by an employee of the institution.", [], (.fact "and (b) the dean, a member of the dean's staff, the registrar or a member of the registrar's staff, has confirmed the letter when telephoned by an employee of the institution."), .nonoperative, 18670⟩,
  -- (3) A paralegal shall be entitled to access as provided in 103 CMR 486.00 for the purposes specified in 103 CMR 486.06(1) if the paralegal is working under the authorization and supervision of an attorney, provided:
  ⟨.right, "A paralegal", (.fact "if the paralegal is working under the authorization and supervision of an attorney, provided"), .no, "access as provided in 103 CMR 486.00 for the purposes specified in 103 CMR 486.06(1)", [], (.fact "access as provided in 103 CMR 486.00 for the purposes specified in 103 CMR 486.06(1)"), .review, 18671⟩,
  -- (a) that said paralegal has at least three business days prior to the first intended visit to an institution, supplied to the institution, a letter signed by the attorney which identifies the paralegal as working under the authorization and supervision of the attorney;
  ⟨.statement, "", .yes, .no, "(a) that said paralegal has at least three business days prior to the first intended visit to an institution, supplied to the institution, a letter signed by the attorney which identifies the paralegal as working under the authorization and supervision of the attorney;", [], (.fact "(a) that said paralegal has at least three business days prior to the first intended visit to an institution, supplied to the institution, a letter signed by the attorney which identifies the paralegal as working under the authorization and supervision of the attorney;"), .nonoperative, 18672⟩,
  -- and (b) that the attorney or a member of the attorney's staff has confirmed the letter when telephoned by an employee of the institution.
  ⟨.statement, "", .yes, .no, "and (b) that the attorney or a member of the attorney's staff has confirmed the letter when telephoned by an employee of the institution.", [], (.fact "and (b) that the attorney or a member of the attorney's staff has confirmed the letter when telephoned by an employee of the institution."), .nonoperative, 18673⟩,
  -- No provision in 103 CMR 486.00 shall be interpreted to permit representation of an inmate by a paralegal at a Department of Correction disciplinary or classification hearing.
  ⟨.ban, "provision in 103 CMR 486.00", .yes, .no, "be interpreted to permit representation of an inmate by a paralegal at a Department of Correction disciplinary or classification hearing", [], (.fact "be interpreted to permit representation of an inmate by a paralegal at a Department of Correction disciplinary or classification hearing"), .review, 18674⟩,
  -- (4) A private investigator who is licensed pursuant to M.G.L. c. 147, § 25, or is exempt from said licensing requirements pursuant to M.G.L. c. 147, § 23, and is working under the authorization and supervision of an attorney or a pro se litigant, or has been appointed by a court of competent jurisdiction to an active legal matter, shall be entitled to access as provided in 103 CMR 486.00 for the purposes specified in 103 CMR 486.06(1), provided:
  ⟨.exceptionRule, "A private investigator", (.fact "who is licensed pursuant to M.G.L. c. 147, § 25, or"), .no, "said licensing requirements pursuant to M.G.L. c. 147, § 23, and is working under the authorization and supervision of an attorney or a pro se litigant, or has been appointed by a court of competent jurisdiction to an active legal matter, shall be entitled to access as provided in 103 CMR 486.00 for the purposes specified in 103 CMR 486.06(1), provided", [], (.fact "said licensing requirements pursuant to M.G.L. c. 147, § 23, and is working under the authorization and supervision of an attorney or a pro se litigant, or has been appointed by a court of competent jurisdiction to an active legal matter, shall be entitled to access as provided in 103 CMR 486.00 for the purposes specified in 103 CMR 486.06(1), provided"), .review, 18675⟩,
  -- (a) When the private investigator is working under attorney supervision: 1. the private investigator is accompanied by the attorney;
  ⟨.statement, "", .yes, .no, "(a) When the private investigator is working under attorney supervision: 1. the private investigator is accompanied by the attorney;", [], (.fact "(a) When the private investigator is working under attorney supervision: 1. the private investigator is accompanied by the attorney;"), .nonoperative, 18676⟩,
  -- or 2. the private investigator has, at least three business days prior to the intended visit, supplied to the institution, a letter signed by the attorney which identifies the private investigator as working under the authorization and supervision of the attorney;
  ⟨.statement, "", .yes, .no, "or 2. the private investigator has, at least three business days prior to the intended visit, supplied to the institution, a letter signed by the attorney which identifies the private investigator as working under the authorization and supervision of the attorney;", [], (.fact "or 2. the private investigator has, at least three business days prior to the intended visit, supplied to the institution, a letter signed by the attorney which identifies the private investigator as working under the authorization and supervision of the attorney;"), .nonoperative, 18677⟩,
  -- and the attorney or a member of the attorney's staff has confirmed the letter when telephoned by an employee of the institution;
  ⟨.statement, "", .yes, .no, "and the attorney or a member of the attorney's staff has confirmed the letter when telephoned by an employee of the institution;", [], (.fact "and the attorney or a member of the attorney's staff has confirmed the letter when telephoned by an employee of the institution;"), .nonoperative, 18678⟩,
  -- or (b) When the inmate is not represented by counsel: the private investigator has provided a valid Court Order of appointment to an active legal matter or verification of an active pro se litigation.
  ⟨.statement, "", .yes, .no, "or (b) When the inmate is not represented by counsel: the private investigator has provided a valid Court Order of appointment to an active legal matter or verification of an active pro se litigation.", [], (.fact "or (b) When the inmate is not represented by counsel: the private investigator has provided a valid Court Order of appointment to an active legal matter or verification of an active pro se litigation."), .nonoperative, 18679⟩,
  -- Law student, paralegals, and private investigators shall have access to the attorney/client rooms, provided one is available for use.
  ⟨.duty, "Law student, paralegals, and private investigators", .yes, .no, "have access to the attorney/client rooms, provided one is available for use", [], (.fact "have access to the attorney/client rooms, provided one is available for use"), .draft, 18680⟩,
  -- Attorneys shall be given priority when requesting use of attorney/client rooms should there be limited availability.
  ⟨.duty, "Attorneys", (.fact "when requesting use of attorney/client rooms should there be limited availability"), .no, "be given priority", [], (.fact "be given priority"), .review, 18681⟩,
  -- (5) Interpreters shall be entitled to access as provided in 103 CMR 486.00 for the purposes of assisting an attorney, and shall not have access under 103 CMR 486.00 unless accompanied by an attorney.
  ⟨.right, "Interpreters", .yes, (.fact "unless accompanied by an attorney"), "access as provided in 103 CMR 486.00 for the purposes of assisting an attorney, and shall not have access under 103 CMR 486.00", [], (.fact "access as provided in 103 CMR 486.00 for the purposes of assisting an attorney, and shall not have access under 103 CMR 486.00"), .review, 18682⟩
]
def art1184 : Article := ⟨1184,"103 CMR 486.06",art1184p0⟩

-- 103 CMR 486.07 https://www.mass.gov/regulations/103-CMR-48600-attorney-access-at-massachusetts-correctional-institutions
def art1185p0 : Array Rule := #[
  -- (1) Upon entry into an institution, an attorney shall be required to present a valid bar membership card and one other piece of government-issued photographic identification if requested to do so by institution personnel.
  ⟨.duty, "an attorney", (.both (.fact "Upon entry into an institution") (.fact "if requested to do so by institution personnel")), .no, "be required to present a valid bar membership card and one other piece of government-issued photographic identification", [], (.fact "be required to present a valid bar membership card and one other piece of government-issued photographic identification"), .review, 18683⟩,
  -- No other identification shall be required.
  ⟨.ban, "other identification", .yes, .no, "be required", [], (.fact "be required"), .review, 18684⟩,
  -- When completing the Massachusetts Department of Correction Request to Visit Inmate Form, an attorney may provide his/her office address, in place of a home address.
  ⟨.permission, "an attorney", (.fact "When completing the Massachusetts Department of Correction Request to Visit Inmate Form"), .no, "provide his/her office address, in place of a home address", [], (.fact "provide his/her office address, in place of a home address"), .draft, 18685⟩,
  -- (2) Upon entry into an institution, a law student, paralegal, private investigator and/or interpreter shall be required to present identification if requested to do so by institutional personnel.
  ⟨.duty, "a law student, paralegal, private investigator and/or interpreter", (.both (.fact "Upon entry into an institution") (.fact "if requested to do so by institutional personnel")), .no, "be required to present identification", [], (.fact "be required to present identification"), .review, 18686⟩,
  -- That identification shall include one piece of government-issued photographic identification.
  ⟨.inclusion, "That identification", .yes, .no, "one piece of government-issued photographic identification", [], (.fact "one piece of government-issued photographic identification"), .draft, 18687⟩,
  -- In addition, an interpreter shall provide verification of being screened and/or certified by the Massachusetts Trial Court Office of Court Interpreter Services.
  ⟨.duty, "In addition, an interpreter", .yes, .no, "provide verification of being screened and/or certified by the Massachusetts Trial Court Office of Court Interpreter Services", [], (.fact "provide verification of being screened and/or certified by the Massachusetts Trial Court Office of Court Interpreter Services"), .review, 18688⟩,
  -- A private investigator shall provide verification of his or her active licensing or, verification of employment if exempt from said licensing requirements pursuant to M.G.L. c. 147, § 23.
  ⟨.duty, "A private investigator", (.fact "if exempt from said licensing requirements pursuant to M.G.L. c. 147, § 23"), .no, "provide verification of his or her active licensing or, verification of employment", [], (.fact "provide verification of his or her active licensing or, verification of employment"), .review, 18689⟩,
  -- A law student, paralegal or private investigator who is not accompanying an attorney shall also provide a letter of introduction from his or her supervising attorney or, in the case of a private investigator, verification of pro se litigation, or a Court Order of appointment.
  ⟨.duty, "A law student, paralegal or private investigator", (.fact "who is not accompanying an attorney"), .no, "also provide a letter of introduction from his or her supervising attorney or, in the case of a private investigator, verification of pro se litigation, or a Court Order of appointment", [], (.fact "also provide a letter of introduction from his or her supervising attorney or, in the case of a private investigator, verification of pro se litigation, or a Court Order of appointment"), .review, 18690⟩,
  -- The letter of introduction shall include the full name and office or school address of the law student, paralegal, or private investigator, and the supervising attorney's business name, office address, Board of Bar Overseers number, and telephone number.
  ⟨.inclusion, "The letter of introduction", .yes, .no, "the full name and office or school address of the law student, paralegal, or private investigator, and the supervising attorney's business name, office address, Board of Bar Overseers number, and telephone number", [], (.fact "the full name and office or school address of the law student, paralegal, or private investigator, and the supervising attorney's business name, office address, Board of Bar Overseers number, and telephone number"), .review, 18691⟩,
  -- The Court Order shall have the court name, a legal caption and docket number.
  ⟨.duty, "The Court Order", .yes, .no, "have the court name, a legal caption and docket number", [], (.fact "have the court name, a legal caption and docket number"), .review, 18692⟩,
  -- No other identification shall be required.
  ⟨.ban, "other identification", .yes, .no, "be required", [], (.fact "be required"), .review, 18693⟩,
  -- (3) Attorneys, law students, paralegals, private investigators, and interpreters shall be subject to all Departmental regulations and institutional policies governing visitors, not directly in conflict with 103 CMR 486.00.
  ⟨.status, "Attorneys, law students, paralegals, private investigators, and interpreters", (.fact "subject to all Departmental regulations and institutional policies governing visitors, not directly in conflict with 103 CMR 486.00"), .no, "shall be", [], (.fact "shall be"), .review, 18694⟩,
  -- (4) All attorneys entering an institution shall be subject to a metal detection scan.
  ⟨.status, "All attorneys entering an institution", (.fact "subject to a metal detection scan"), .no, "shall be", [], (.fact "shall be"), .review, 18695⟩,
  -- Such a scan shall initially consist of passing through a fixed metal detector or hand-held scanner depending upon which is in use by the particular institution.
  ⟨.duty, "Such a scan", (.fact "upon which is in use by the particular institution"), .no, "initially consist of passing through a fixed metal detector or hand-held scanner depending", [], (.fact "initially consist of passing through a fixed metal detector or hand-held scanner depending"), .review, 18696⟩,
  -- If the attorney successfully passes through the metal detector or hand-held scanner, he or she shall be allowed to enter the institution without further search.
  ⟨.duty, "he or she", (.fact "If the attorney successfully passes through the metal detector or hand-held scanner"), .no, "be allowed to enter the institution without further search", [], (.fact "be allowed to enter the institution without further search"), .review, 18697⟩,
  -- (5) Should an attorney fail to pass through a fixed metal detector or hand-held scanner successfully, he or she shall be subject to a second scan by a fixed metal detector or hand-held scanner.
  ⟨.status, "Should an attorney fail to pass through a fixed metal detector or hand-held scanner successfully, he or she", (.fact "subject to a second scan by a fixed metal detector or hand-held scanner"), .no, "shall be", [], (.fact "shall be"), .review, 18698⟩,
  -- If the attorney successfully passes this second scan, he or she shall be allowed to enter the institution without further search.
  ⟨.duty, "he or she", (.fact "If the attorney successfully passes this second scan"), .no, "be allowed to enter the institution without further search", [], (.fact "be allowed to enter the institution without further search"), .review, 18699⟩,
  -- (6) Should a secondary metal detection scan performed under 103 CMR 486.07(5) continue to indicate the presence of a metal object on the attorney's person, the correction officer conducting the scan shall inquire as to the cause of the interference.
  ⟨.duty, "Should a secondary metal detection scan performed under 103 CMR 486.07(5) continue to indicate the presence of a metal object on the attorney's person, the correction officer conducting the scan", .yes, .no, "inquire as to the cause of the interference", [], (.fact "inquire as to the cause of the interference"), .review, 18700⟩,
  -- After the inquiry, the attorney shall be allowed to enter without further search, unless the correction officer has a reasonable suspicion of the presence of contraband on the attorney's person.
  ⟨.duty, "the attorney", (.fact "After the inquiry"), (.fact "unless the correction officer has a reasonable suspicion of the presence of contraband on the attorney's person"), "be allowed to enter without further search", [], (.fact "be allowed to enter without further search"), .review, 18701⟩,
  -- If the correction officer has a reasonable suspicion of the presence of contraband the attorney shall be afforded the opportunity to consent in writing to a pat down search, to leave the institution, or to request a non-contact visit with the inmate.
  ⟨.duty, "", (.fact "If the correction officer has a reasonable suspicion of the presence of contraband the attorney"), .no, "be afforded the opportunity to consent in writing to a pat down search, to leave the institution, or to request a non-contact visit with the inmate", [], (.fact "be afforded the opportunity to consent in writing to a pat down search, to leave the institution, or to request a non-contact visit with the inmate"), .review, 18702⟩,
  -- If requested, a non-contact visit shall be afforded.
  ⟨.duty, "a non-contact visit", (.fact "If requested"), .no, "be afforded", [], (.fact "be afforded"), .review, 18703⟩,
  -- (7) Before any pat down search of an attorney is performed, a correction officer shall communicate to the shift commander the reasons for requesting the search.
  ⟨.duty, "a correction officer", (.fact "Before any pat down search of an attorney is performed"), .no, "communicate to the shift commander the reasons for requesting the search", [], (.fact "communicate to the shift commander the reasons for requesting the search"), .review, 18704⟩,
  -- Pat down searches may take place only with the approval of the shift commander or such other person as the superintendent may designate.
  ⟨.permission, "Pat down searches", .yes, .no, "take place only with the approval of the shift commander or such other person as the superintendent may designate", [], (.fact "take place only with the approval of the shift commander or such other person as the superintendent may designate"), .review, 18705⟩,
  -- (8) Whenever a correction officer requests a pat down search of an attorney the correction officer shall file, prior to the end of the officer's shift, an incident report citing the specific, articulable facts and circumstances supporting the request and the results of the request.
  ⟨.duty, "", (.fact "Whenever a correction officer requests a pat down search of an attorney the correction officer"), .no, "file, prior to the end of the officer's shift, an incident report citing the specific, articulable facts and circumstances supporting the request and the results of the request", [], (.fact "file, prior to the end of the officer's shift, an incident report citing the specific, articulable facts and circumstances supporting the request and the results of the request"), .review, 18706⟩
]
def art1185p1 : Array Rule := #[
  -- If a pat down search of the individual occurs, the consent shall be recorded by the attorney signing a log book kept for that purpose.
  ⟨.duty, "the consent", (.fact "If a pat down search of the individual occurs"), .no, "be recorded by the attorney signing a log book kept for that purpose", [], (.fact "be recorded by the attorney signing a log book kept for that purpose"), .review, 18707⟩,
  -- The attorney shall also be provided with a written receipt documenting his/her consent to a pat down search, which receipt shall be signed and dated by both the attorney and the correction officer.
  ⟨.duty, "The attorney", .yes, .no, "also be provided with a written receipt documenting his/her consent to a pat down search, which receipt shall be signed and dated by both the attorney and the correction officer", [], (.fact "also be provided with a written receipt documenting his/her consent to a pat down search, which receipt shall be signed and dated by both the attorney and the correction officer"), .review, 18708⟩,
  -- A copy of said receipt shall be kept by the institution.
  ⟨.duty, "A copy of said receipt", .yes, .no, "be kept by the institution", [], (.fact "be kept by the institution"), .review, 18709⟩,
  -- In addition, the details of the pat down search shall be included in the incident report filed pursuant to 103 CMR 486.07(6), and shall also be filed with the superintendent prior to the end of the officer's shift.
  ⟨.duty, "In addition, the details of the pat down search", .yes, .no, "be included in the incident report filed pursuant to 103 CMR 486.07(6), and shall also be filed with the superintendent prior to the end of the officer's shift", [], (.both (.fact "be included in the incident report filed pursuant to 103 CMR 486.07(6),") (.fact "also be filed with the superintendent prior to the end of the officer's shift")), .review, 18710⟩,
  -- Said details shall include, but not be limited to: the name of the attorney searched;
  ⟨.inclusion, "Said details", .yes, .no, "but not be limited to: the name of the attorney searched", [], (.fact "but not be limited to: the name of the attorney searched"), .review, 18711⟩,
  -- the name of the searching officer and of the shift commander or superintendent's designee who approved the search;
  ⟨.statement, "", .yes, .no, "the name of the searching officer and of the shift commander or superintendent's designee who approved the search;", [], (.fact "the name of the searching officer and of the shift commander or superintendent's designee who approved the search;"), .nonoperative, 18712⟩,
  -- the extent of the search; what, if anything, was found;
  ⟨.statement, "", .yes, .no, "the extent of the search; what, if anything, was found;", [], (.fact "the extent of the search; what, if anything, was found;"), .nonoperative, 18713⟩,
  -- and any subsequent action taken based on the results of the search.
  ⟨.statement, "", .yes, .no, "and any subsequent action taken based on the results of the search.", [], (.fact "and any subsequent action taken based on the results of the search."), .nonoperative, 18714⟩,
  -- (9) Where probable cause exists to believe that a crime has been or is being committed by an attorney, law student, paralegal, private investigator, or interpreter on the grounds of an institution, arrest and prosecution of the suspected offender may be initiated pursuant to usual criminal procedure.
  ⟨.permission, "law student, paralegal, private investigator, or interpreter on the grounds of an institution, arrest and prosecution of the suspected offender", (.fact "Where probable cause exists to believe that a crime has been or is being committed by an attorney"), .no, "be initiated pursuant to usual criminal procedure", [], (.fact "be initiated pursuant to usual criminal procedure"), .review, 18715⟩,
  -- (10) Whenever an attorney is refused permission to enter an institution, the Commissioner and/or the General Counsel shall be notified of such action by the institution superintendent or a designee within 24 hours of the incident.
  ⟨.duty, "the Commissioner and/or the General Counsel", (.fact "Whenever an attorney is refused permission to enter an institution"), .no, "be notified of such action by the institution superintendent or a designee within 24 hours of the incident", [⟨"within 24 hours",.le,24,1,"hour"⟩], (.fact "be notified of such action by the institution superintendent or a designee within 24 hours of the incident"), .review, 18716⟩
]
def art1185 : Article := ⟨1185,"103 CMR 486.07",(art1185p0 ++ art1185p1)⟩

-- 103 CMR 486.08 https://www.mass.gov/regulations/103-CMR-48600-attorney-access-at-massachusetts-correctional-institutions
def art1186p0 : Array Rule := #[
  -- (1) Requirements for Visiting Inmates Housed in the General Population.
  ⟨.statement, "", .yes, .no, "(1) Requirements for Visiting Inmates Housed in the General Population.", [], (.fact "(1) Requirements for Visiting Inmates Housed in the General Population."), .nonoperative, 18717⟩,
  -- (a) Attorneys shall be permitted to visit inmates housed in the general population during institutional visiting hours for inmates and upon one hour notice at any other time between the hours of 9:00 A.M. and 8:30 P.M.
  ⟨.duty, "Attorneys", (.fact "upon one hour notice at any other time between the hours of 9:00 A.M. and 8:30 P.M"), .no, "be permitted to visit inmates housed in the general population during institutional visiting hours for inmates and", [], (.fact "be permitted to visit inmates housed in the general population during institutional visiting hours for inmates and"), .review, 18718⟩,
  -- (b) If not accompanied by an attorney, law students, paralegals, and private investigators shall be permitted to visit inmates housed in the general population during institutional visiting hours for those inmates.
  ⟨.duty, "law students, paralegals, and private investigators", (.fact "If not accompanied by an attorney"), .no, "be permitted to visit inmates housed in the general population during institutional visiting hours for those inmates", [], (.fact "be permitted to visit inmates housed in the general population during institutional visiting hours for those inmates"), .review, 18719⟩,
  -- (2) Requirements for Visiting Inmates Housed Apart from the General Population.
  ⟨.statement, "", .yes, .no, "(2) Requirements for Visiting Inmates Housed Apart from the General Population.", [], (.fact "(2) Requirements for Visiting Inmates Housed Apart from the General Population."), .nonoperative, 18720⟩,
  -- (a) Attorneys shall be permitted to visit inmates housed apart from the general population between 9:00 A.M. and 8:30 P.M. and during other institutional visiting hours for those inmates.
  ⟨.duty, "Attorneys", .yes, .no, "be permitted to visit inmates housed apart from the general population between 9:00 A.M. and 8:30 P.M. and during other institutional visiting hours for those inmates", [], (.fact "be permitted to visit inmates housed apart from the general population between 9:00 A.M. and 8:30 P.M. and during other institutional visiting hours for those inmates"), .review, 18721⟩,
  -- (b) If not accompanied by an attorney, law students, paralegals, and private investigators shall be permitted to visit inmates housed apart from the general population during institutional visiting hours for those inmates.
  ⟨.duty, "law students, paralegals, and private investigators", (.fact "If not accompanied by an attorney"), .no, "be permitted to visit inmates housed apart from the general population during institutional visiting hours for those inmates", [], (.fact "be permitted to visit inmates housed apart from the general population during institutional visiting hours for those inmates"), .review, 18722⟩,
  -- (c) Law students, paralegals, and private investigators who wish to visit an inmate housed apart from the general population should normallygive the institution advance notice at least one day prior to the proposed visit but the Department of Correction shall make reasonable efforts to accommodate such visits where prior notification was not practicable.
  ⟨.duty, "Law students, paralegals, and private investigators", (.both (.fact "where prior notification was not practicable") (.fact "who wish to visit an inmate housed apart from the general population should normallygive the institution advance notice at least one day prior to the proposed visit but the Department of Correction")), .no, "make reasonable efforts to accommodate such visits", [⟨"at least one day",.ge,1,1,"day"⟩], (.fact "make reasonable efforts to accommodate such visits"), .review, 18723⟩,
  -- (3) Requirements for Visit with More than One Inmate.
  ⟨.statement, "", .yes, .no, "(3) Requirements for Visit with More than One Inmate.", [], (.fact "(3) Requirements for Visit with More than One Inmate."), .nonoperative, 18724⟩,
  -- An attorney, law student, paralegal, or private investigator who intends to visit more than one inmate simultaneously shall request permission from the superintendent 24 hours in advance of such visit.
  ⟨.duty, "An attorney, law student, paralegal, or private investigator", (.fact "who intends to visit more than one inmate simultaneously"), .no, "request permission from the superintendent 24 hours in advance of such visit", [], (.fact "request permission from the superintendent 24 hours in advance of such visit"), .review, 18725⟩,
  -- Approval shall not be unreasonably withheld.
  ⟨.ban, "Approval", .yes, .no, "be unreasonably withheld", [], (.fact "be unreasonably withheld"), .review, 18726⟩,
  -- (4) Delays. Where a delay occurs in providing an attorney, law student, paralegal, or private investigator access to an inmate, the attorney, law student, paralegal, or private investigator affected shall be promptly informed of the expected duration of the delay.
  ⟨.duty, "Delays. law student, paralegal, or private investigator access to an inmate, the attorney, law student, paralegal, or private investigator affected", (.fact "Where a delay occurs in providing an attorney"), .no, "be promptly informed of the expected duration of the delay", [], (.fact "be promptly informed of the expected duration of the delay"), .review, 18727⟩,
  -- (5) In emergency situations, and upon 24 hours notice, the Superintendent may grant extended visitation hours.
  ⟨.permission, "In emergency situations, and the Superintendent", (.fact "upon 24 hours notice"), .no, "grant extended visitation hours", [], (.fact "grant extended visitation hours"), .review, 18728⟩
]
def art1186 : Article := ⟨1186,"103 CMR 486.08",art1186p0⟩

-- 103 CMR 486.09 https://www.mass.gov/regulations/103-CMR-48600-attorney-access-at-massachusetts-correctional-institutions
def art1187p0 : Array Rule := #[
  -- (1) Attorneys, law students, paralegals, and private investigators shall be permitted to carry legal papers and legal writing materials into the attorney/inmate interview area.
  ⟨.duty, "Attorneys, law students, paralegals, and private investigators", .yes, .no, "be permitted to carry legal papers and legal writing materials into the attorney/inmate interview area", [], (.fact "be permitted to carry legal papers and legal writing materials into the attorney/inmate interview area"), .review, 18729⟩,
  -- Said legal papers and materials shall be subject to inspection for contraband by institutional personnel but shall not be read or copied.
  ⟨.status, "Said legal papers and materials", (.fact "subject to inspection for contraband by institutional personnel but shall not be read or copied"), .no, "shall be", [], (.fact "shall be"), .review, 18730⟩,
  -- (2) Attorneys, law students, paralegals, or private investigators shall be permitted to leave legal papers or legal documents with inmates;
  ⟨.duty, "Attorneys, law students, paralegals, or private investigators", .yes, .no, "be permitted to leave legal papers or legal documents with inmates", [], (.fact "be permitted to leave legal papers or legal documents with inmates"), .review, 18731⟩,
  -- however, excessive amounts of legal papers or legal documents may be required to be processed through the institutional property office.
  ⟨.permission, "however, excessive amounts of legal papers or legal documents", .yes, .no, "be required to be processed through the institutional property office", [], (.fact "be required to be processed through the institutional property office"), .review, 18732⟩,
  -- Legal papers or legal documents given to an attorney, law student or a paralegal by an inmate shall be subject to inspection for contraband by institutional personnel following the visit but shall not be read or copied.
  ⟨.status, "Legal papers or legal documents given to an attorney, law student or a paralegal by an inmate", (.fact "subject to inspection for contraband by institutional personnel following the visit but shall not be read or copied"), .no, "shall be", [], (.fact "shall be"), .review, 18733⟩,
  -- (3) Attorneys, law students, paralegals, and private investigators shall be permitted to carry cameras, tape recorders and tapes, CDs and DVDs into the attorney/inmate interview area for use during an interview.
  ⟨.duty, "Attorneys, law students, paralegals, and private investigators", .yes, .no, "be permitted to carry cameras, tape recorders and tapes, CDs and DVDs into the attorney/inmate interview area for use during an interview", [], (.fact "be permitted to carry cameras, tape recorders and tapes, CDs and DVDs into the attorney/inmate interview area for use during an interview"), .review, 18734⟩,
  -- All such audio/video playback equipment shall be subject to inspection for contraband by institutional personnel.
  ⟨.status, "All such audio/video playback equipment", (.fact "subject to inspection for contraband by institutional personnel"), .no, "shall be", [], (.fact "shall be"), .review, 18735⟩,
  -- Attorneys, law students, paralegals, and private investigators shall take all tapes, CDs and/or DVDs out of the institution with them.
  ⟨.duty, "Attorneys, law students, paralegals, and private investigators", .yes, .no, "take all tapes, CDs and/or DVDs out of the institution with them", [], (.fact "take all tapes, CDs and/or DVDs out of the institution with them"), .review, 18736⟩,
  -- State-issued laptops for institutional use may be made available upon request with advance notice to, and approval by, the superintendent or his or her designee.
  ⟨.permission, "State-issued laptops for institutional use", (.fact "upon request with advance notice to, and approval by, the superintendent or his or her designee"), .no, "be made available", [], (.fact "be made available"), .review, 18737⟩,
  -- Audio and/or video recording is prohibited.
  ⟨.statement, "", .yes, .no, "Audio and/or video recording is prohibited.", [], (.fact "Audio and/or video recording is prohibited."), .nonoperative, 18738⟩
]
def art1187 : Article := ⟨1187,"103 CMR 486.09",art1187p0⟩

-- 103 CMR 486.10 https://www.mass.gov/regulations/103-CMR-48600-attorney-access-at-massachusetts-correctional-institutions
def art1188p0 : Array Rule := #[
  -- (1) When an emergency exists within an institution, the superintendent or his or her designee may temporarily terminate visits by attorneys, law students, paralegals and private investigators.
  ⟨.permission, "the superintendent or his or her designee", (.fact "When an emergency exists within an institution"), .no, "temporarily terminate visits by attorneys, law students, paralegals and private investigators", [], (.fact "temporarily terminate visits by attorneys, law students, paralegals and private investigators"), .review, 18739⟩,
  -- (2) When visits are temporarily terminated, in accordance with 103 CMR 486.10(1), attorneys, law students, paralegals and private investigators shall be informed as soon as possible of the expected duration of the emergency.
  ⟨.duty, "in accordance with 103 CMR 486.10(1), attorneys, law students, paralegals and private investigators", (.fact "When visits are temporarily terminated"), .no, "be informed as soon as possible of the expected duration of the emergency", [], (.fact "be informed as soon as possible of the expected duration of the emergency"), .review, 18740⟩
]
def art1188 : Article := ⟨1188,"103 CMR 486.10",art1188p0⟩

-- 103 CMR 486.11 https://www.mass.gov/regulations/103-CMR-48600-attorney-access-at-massachusetts-correctional-institutions
def art1189p0 : Array Rule := #[
  -- 103 CMR 486.00 shall be reviewed at least annually by the Commissioner or his or her designee.
  ⟨.duty, "103 CMR 486.00", .yes, .no, "be reviewed at least annually by the Commissioner or his or her designee", [], (.fact "be reviewed at least annually by the Commissioner or his or her designee"), .review, 18741⟩,
  -- The party or parties conducting the review shall develop a memorandum to the Commissioner with a copy to the Central Policy File recommending revisions, additions, or deletions.
  ⟨.duty, "The party or parties conducting the review", .yes, .no, "develop a memorandum to the Commissioner with a copy to the Central Policy File recommending revisions, additions, or deletions", [], (.fact "develop a memorandum to the Commissioner with a copy to the Central Policy File recommending revisions, additions, or deletions"), .review, 18742⟩
]
def art1189 : Article := ⟨1189,"103 CMR 486.11",art1189p0⟩

-- 103 CMR 486.12 https://www.mass.gov/regulations/103-CMR-48600-attorney-access-at-massachusetts-correctional-institutions
def art1190p0 : Array Rule := #[
  -- If any article, section, subsection, sentence, clause or phrase of 103 CMR 486.00 is for any reason held by a court of competent jurisdiction to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decision shall not affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 486.00.
  ⟨.ban, "section, subsection, sentence, clause or phrase of 103 CMR 486.00 is for any reason held by a court of competent jurisdiction to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decision", (.fact "If any article"), .no, "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 486.00", [], (.fact "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 486.00"), .review, 18743⟩,
  -- REGULATORY AUTHORITY 103 CMR 486.00: M.G.L. c. 124, § 1(q) and M.G.L. c. 127, § 36A.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 486.00: M.G.L. c. 124, § 1(q) and M.G.L. c. 127, § 36A.", [], (.fact "REGULATORY AUTHORITY 103 CMR 486.00: M.G.L. c. 124, § 1(q) and M.G.L. c. 127, § 36A."), .nonoperative, 18744⟩
]
def art1190 : Article := ⟨1190,"103 CMR 486.12",art1190p0⟩

-- 103 CMR 491.01 https://www.mass.gov/regulations/103-CMR-49100-inmate-grievances
def art1191p0 : Array Rule := #[
  -- The purpose of 103 CMR 491.00 is to establish rules and procedures governing the filing and resolution of inmate grievances.
  ⟨.purpose, "The", .yes, .no, "103 CMR 491.00 is to establish rules and procedures governing the filing and resolution of inmate grievances", [], (.fact "103 CMR 491.00 is to establish rules and procedures governing the filing and resolution of inmate grievances"), .review, 18745⟩,
  -- It is the policy of the Department of Correction (Department) that every individual committed to its custody shall have access to an internal grievance mechanism that provides a forum for the fair and impartial resolution of legitimate inmate complaints.
  ⟨.duty, "It is the policy of the Department of Correction (Department)", (.fact "that every individual committed to its custody"), .no, "have access to an internal grievance mechanism that provides a forum for the fair and impartial resolution of legitimate inmate complaints", [], (.fact "have access to an internal grievance mechanism that provides a forum for the fair and impartial resolution of legitimate inmate complaints"), .review, 18746⟩,
  -- The inmate grievance process is a non-adversarial administrative process which promotes problem resolution and provides inmates with a means to address their concerns in a responsible manner, thus enhancing skills for successful reentry.
  ⟨.definition, "The inmate grievance process is a non-adversarial administrative process", (.fact "which promotes problem resolution and provides inmates with a"), .no, "to address their concerns in a responsible manner, thus enhancing skills for successful reentry", [], (.fact "to address their concerns in a responsible manner, thus enhancing skills for successful reentry"), .review, 18747⟩,
  -- The grievance process also provides Department administrators with a vital management tool by enhancing awareness of developing trends and specific problems, thus providing an opportunity to improve institutional functions affecting the prison environment.
  ⟨.statement, "", .yes, .no, "The grievance process also provides Department administrators with a vital management tool by enhancing awareness of developing trends and specific problems, thus providing an opportunity to improve institutional functions affecting the prison environment.", [], (.fact "The grievance process also provides Department administrators with a vital management tool by enhancing awareness of developing trends and specific problems, thus providing an opportunity to improve institutional functions affecting the prison environment."), .nonoperative, 18748⟩,
  -- 103 CMR 491.00 is not intended to confer any procedural or substantive rights or any private cause of action not otherwise granted by state or federal law.
  ⟨.statement, "", .yes, .no, "103 CMR 491.00 is not intended to confer any procedural or substantive rights or any private cause of action not otherwise granted by state or federal law.", [], (.fact "103 CMR 491.00 is not intended to confer any procedural or substantive rights or any private cause of action not otherwise granted by state or federal law."), .nonoperative, 18749⟩
]
def art1191 : Article := ⟨1191,"103 CMR 491.01",art1191p0⟩

-- 103 CMR 491.02 https://www.mass.gov/regulations/103-CMR-49100-inmate-grievances
def art1192p0 : Array Rule := #[
  -- 103 CMR 491.00 cancels all previous Department and institution policy statements, bulletins, directives, orders, notices, rules or regulations regarding inmate grievances.
  ⟨.repeal, "103 CMR 491.00", .yes, .no, "all previous Department and institution policy statements, bulletins, directives, orders, notices, rules or regulations regarding inmate grievances", [], (.fact "all previous Department and institution policy statements, bulletins, directives, orders, notices, rules or regulations regarding inmate grievances"), .review, 18750⟩
]
def art1192 : Article := ⟨1192,"103 CMR 491.02",art1192p0⟩

-- 103 CMR 491.03 https://www.mass.gov/regulations/103-CMR-49100-inmate-grievances
def art1193p0 : Array Rule := #[
  -- 103 CMR 491.00 is applicable to all employees and inmates at all state correctional institutions.
  ⟨.scope, "103 CMR 491.00", .yes, .no, "to all employees and inmates at all state correctional institutions", [], (.fact "to all employees and inmates at all state correctional institutions"), .review, 18751⟩
]
def art1193 : Article := ⟨1193,"103 CMR 491.03",art1193p0⟩

-- 103 CMR 491.04 https://www.mass.gov/regulations/103-CMR-49100-inmate-grievances
def art1194p0 : Array Rule := #[
  -- (1) 103 CMR 491.00 shall be maintained within the Central Policy File and shall be accessible to all Department employees.
  ⟨.duty, "103 CMR 491.00", .yes, .no, "be maintained within the Central Policy File and shall be accessible to all Department employees", [], (.both (.fact "be maintained within the Central Policy File") (.fact "be accessible to all Department employees")), .review, 18752⟩,
  -- A copy of 103 CMR 491.00 shall also be maintained in each Superintendent's Central Policy File and at each inmate library, including all inmate law libraries.
  ⟨.duty, "A copy of 103 CMR 491.00", .yes, .no, "also be maintained in each Superintendent's Central Policy File and at each inmate library, including all inmate law libraries", [], (.fact "also be maintained in each Superintendent's Central Policy File and at each inmate library, including all inmate law libraries"), .review, 18753⟩,
  -- (MA REG. # 1338, Dated 5-5-17) (2) Appropriate Department personnel shall verbally notify each new inmate commitment and incoming inmate transfer of Department and Institution Grievance and Step 1 Complaint Resolution Procedures during the inmate's orientation.
  ⟨.duty, "(MA REG. # 1338, Dated 5-5-17) (2) Appropriate Department personnel", .yes, .no, "verbally notify each new inmate commitment and incoming inmate transfer of Department and Institution Grievance and Step 1 Complaint Resolution Procedures during the inmate's orientation", [], (.fact "verbally notify each new inmate commitment and incoming inmate transfer of Department and Institution Grievance and Step 1 Complaint Resolution Procedures during the inmate's orientation"), .review, 18754⟩,
  -- Moreover, appropriate Department personnel shall notify each new inmate commitment and incoming inmate transfer of Department and Institution Grievances and Informal Complaint procedures in writing through the orientation handbook in accordance with 103 DOC 401: Booking and Admissions.
  ⟨.duty, "Moreover, appropriate Department personnel", .yes, .no, "notify each new inmate commitment and incoming inmate transfer of Department and Institution Grievances and Informal Complaint procedures in writing through the orientation handbook in accordance with 103 DOC 401: Booking and Admissions", [], (.fact "notify each new inmate commitment and incoming inmate transfer of Department and Institution Grievances and Informal Complaint procedures in writing through the orientation handbook in accordance with 103 DOC 401: Booking and Admissions"), .review, 18755⟩,
  -- Written notification shall include, but is not limited to, location where 103 CMR 491.00, is maintained, the location where grievance and grievance appeal forms may be obtained, and the location to deposit/mail grievances.
  ⟨.inclusion, "Written notification", (.fact "where 103 CMR 491.00, is maintained, the location where grievance and grievance appeal forms may be obtained, and the location to deposit/mail grievances"), .no, "but is not limited to, location", [], (.fact "but is not limited to, location"), .review, 18756⟩,
  -- 103 CMR 491.00 grievance forms, institution procedures, and orientation handbooks shall be available in both English and Spanish.
  ⟨.duty, "103 CMR 491.00 grievance forms, institution procedures, and orientation handbooks", .yes, .no, "be available in both English and Spanish", [], (.fact "be available in both English and Spanish"), .review, 18757⟩
]
def art1194 : Article := ⟨1194,"103 CMR 491.04",art1194p0⟩

-- 103 CMR 491.05 https://www.mass.gov/regulations/103-CMR-49100-inmate-grievances
def art1195p0 : Array Rule := #[
  -- Abuse of the Grievance Process. Abuse of the grievance process includes, but is not limited to, the filing of repetitive grievances addressing the same issue where the required time frames have not elapsed or where a final decision has already been rendered;
  ⟨.inclusion, "Abuse of the Grievance Process. Abuse of the grievance process", (.either (.fact "where the required time frames have not elapsed") (.fact "where a final decision has already been rendered")), .no, "but is not limited to, the filing of repetitive grievances addressing the same issue", [], (.fact "but is not limited to, the filing of repetitive grievances addressing the same issue"), .review, 18758⟩,
  -- the filing of an excessive number of frivolous grievances;
  ⟨.statement, "", .yes, .no, "the filing of an excessive number of frivolous grievances;", [], (.fact "the filing of an excessive number of frivolous grievances;"), .nonoperative, 18759⟩,
  -- the appeal of a grievance settled in the inmate's favor;
  ⟨.statement, "", .yes, .no, "the appeal of a grievance settled in the inmate's favor;", [], (.fact "the appeal of a grievance settled in the inmate's favor;"), .nonoperative, 18760⟩,
  -- the submission of knowingly false documents;
  ⟨.statement, "", .yes, .no, "the submission of knowingly false documents;", [], (.fact "the submission of knowingly false documents;"), .nonoperative, 18761⟩,
  -- the intentional filing of emergency grievances that are not emergencies;
  ⟨.statement, "", .yes, .no, "the intentional filing of emergency grievances that are not emergencies;", [], (.fact "the intentional filing of emergency grievances that are not emergencies;"), .nonoperative, 18762⟩,
  -- or repetitive grievances concerning issues not grievable under 103 CMR 491.00.
  ⟨.statement, "", .yes, .no, "or repetitive grievances concerning issues not grievable under 103 CMR 491.00.", [], (.fact "or repetitive grievances concerning issues not grievable under 103 CMR 491.00."), .nonoperative, 18763⟩,
  -- Appellate Authority. Staff members responsible for rendering grievance appeal decisions.
  ⟨.statement, "", .yes, .no, "Appellate Authority. Staff members responsible for rendering grievance appeal decisions.", [], (.fact "Appellate Authority. Staff members responsible for rendering grievance appeal decisions."), .nonoperative, 18764⟩,
  -- Assistant Deputy Commissioner of Communications.
  ⟨.statement, "", .yes, .no, "Assistant Deputy Commissioner of Communications.", [], (.fact "Assistant Deputy Commissioner of Communications."), .nonoperative, 18765⟩,
  -- The administrator appointed by the Commissioner who is responsible for overseeing the inmate complaint and grievance processes.
  ⟨.statement, "", .yes, .no, "The administrator appointed by the Commissioner who is responsible for overseeing the inmate complaint and grievance processes.", [], (.fact "The administrator appointed by the Commissioner who is responsible for overseeing the inmate complaint and grievance processes."), .nonoperative, 18766⟩,
  -- Business Day. Monday through Friday, excluding holidays.
  ⟨.statement, "", .yes, .no, "Business Day. Monday through Friday, excluding holidays.", [], (.fact "Business Day. Monday through Friday, excluding holidays."), .nonoperative, 18767⟩,
  -- Department Grievance Manager. The staff person who oversees the daily management and operation of the inmate grievance process and who may act as an appellate authority for grievances.
  ⟨.permission, "Department Grievance Manager. The staff person", (.fact "who oversees the daily management and operation of the inmate grievance process and who"), .no, "act as an appellate authority for grievances", [], (.fact "act as an appellate authority for grievances"), .review, 18768⟩,
  -- The Department Grievance Manager shall report directly to the Assistant Deputy Commissioner of Communications.
  ⟨.duty, "The Department Grievance Manager", .yes, .no, "report directly to the Assistant Deputy Commissioner of Communications", [], (.fact "report directly to the Assistant Deputy Commissioner of Communications"), .draft, 18769⟩,
  -- Emergency Grievance. Grievance processed in an expedited mannerto resolve an issue in which a delay may cause substantial risk of personal injury or other damages.
  ⟨.permission, "Emergency Grievance. Grievance processed in an expedited mannerto resolve an issue in", (.fact "which a delay"), .no, "cause substantial risk of personal injury or other damages", [], (.fact "cause substantial risk of personal injury or other damages"), .review, 18770⟩,
  -- Grievance. A written complaint filed by an inmate on the inmate's own behalf on the prescribed form in accordance with 103 CMR 491.00.
  ⟨.definition, "Grievance", .yes, .no, "A written complaint filed by an inmate on the inmate's own behalf on the prescribed form in accordance with 103 CMR 491.00", [], (.fact "A written complaint filed by an inmate on the inmate's own behalf on the prescribed form in accordance with 103 CMR 491.00"), .review, 18771⟩,
  -- Grievant. Any Department inmate who files a grievance on his or her own behalf in accordance with 103 CMR 491.00.
  ⟨.definition, "Grievant", .yes, .no, "Any Department inmate who files a grievance on his or her own behalf in accordance with 103 CMR 491.00", [], (.fact "Any Department inmate who files a grievance on his or her own behalf in accordance with 103 CMR 491.00"), .review, 18772⟩,
  -- Inmate Management System (IMS). The Department's automated information system that provides processing, storage, and retrieval of inmate-related information needed by the Department.
  ⟨.definition, "Inmate Management System (IMS)", .yes, .no, "The Department's automated information system that provides processing, storage, and retrieval of inmate-related information needed by the Department", [], (.fact "The Department's automated information system that provides processing, storage, and retrieval of inmate-related information needed by the Department"), .review, 18773⟩,
  -- Institutional Grievance Coordinator (IGC).
  ⟨.statement, "", .yes, .no, "Institutional Grievance Coordinator (IGC).", [], (.fact "Institutional Grievance Coordinator (IGC)."), .nonoperative, 18774⟩,
  -- Staff persons responsible for rendering grievance decisions, and for coordinating the operation of the grievance procedure, at the institutional level.
  ⟨.statement, "", .yes, .no, "Staff persons responsible for rendering grievance decisions, and for coordinating the operation of the grievance procedure, at the institutional level.", [], (.fact "Staff persons responsible for rendering grievance decisions, and for coordinating the operation of the grievance procedure, at the institutional level."), .nonoperative, 18775⟩,
  -- Step 1 Informal Complaint Form. A form utilized in the informal resolution process by which inmates may make a request or complaint to staff.
  ⟨.permission, "Step 1 Informal Complaint Form. A form utilized in the informal resolution process by", (.fact "which inmates"), .no, "make a request or complaint to staff", [], (.fact "make a request or complaint to staff"), .review, 18776⟩,
  -- Step 1 Informal Complaint Resolution Process.
  ⟨.statement, "", .yes, .no, "Step 1 Informal Complaint Resolution Process.", [], (.fact "Step 1 Informal Complaint Resolution Process."), .nonoperative, 18777⟩,
  -- The process inmates must utilize as a first step to resolve their complaints prior to submitting a formal grievance.
  ⟨.duty, "The process inmates", .yes, .no, "utilize as a first step to resolve their complaints prior to submitting a formal grievance", [], (.fact "utilize as a first step to resolve their complaints prior to submitting a formal grievance"), .draft, 18778⟩
]
def art1195 : Article := ⟨1195,"103 CMR 491.05",art1195p0⟩

-- 103 CMR 491.06 https://www.mass.gov/regulations/103-CMR-49100-inmate-grievances
def art1196p0 : Array Rule := #[
  -- The Superintendent of each institution shall develop and implement written institutional procedures in accordance with 103 CMR 491.00.
  ⟨.duty, "The Superintendent of each institution", .yes, .no, "develop and implement written institutional procedures in accordance with 103 CMR 491.00", [], (.fact "develop and implement written institutional procedures in accordance with 103 CMR 491.00"), .review, 18779⟩,
  -- Procedures shall specifically address 103 CMR 491.04, 491.07, 491.09, 491.12(4), and 491.20(2)(a).
  ⟨.duty, "Procedures", .yes, .no, "specifically address 103 CMR 491.04, 491.07, 491.09, 491.12(4), and 491.20(2)(a)", [], (.fact "specifically address 103 CMR 491.04, 491.07, 491.09, 491.12(4), and 491.20(2)(a)"), .review, 18780⟩
]
def art1196 : Article := ⟨1196,"103 CMR 491.06",art1196p0⟩

-- 103 CMR 491.07 https://www.mass.gov/regulations/103-CMR-49100-inmate-grievances
def art1197p0 : Array Rule := #[
  -- (1) All inmates shall have equal access to the grievance process.
  ⟨.duty, "All inmates", .yes, .no, "have equal access to the grievance process", [], (.fact "have equal access to the grievance process"), .draft, 18781⟩,
  -- Whenever necessary, provisions shall be made to ensure access for the impaired or disabled, illiterate, and/or those with language barriers.
  ⟨.duty, "provisions", (.fact "Whenever necessary"), .no, "be made to ensure access for the impaired or disabled, illiterate, and/or those with language barriers", [], (.fact "be made to ensure access for the impaired or disabled, illiterate, and/or those with language barriers"), .review, 18782⟩,
  -- Appropriate provisions, including, but not limited to, the use of a staff interpreter shall be made for those inmates who do not adequately read, speak, or understand English.
  ⟨.duty, "Appropriate provisions, including, but not limited to, the use of a staff interpreter", .yes, .no, "be made for those inmates who do not adequately read, speak, or understand English", [], (.fact "be made for those inmates who do not adequately read, speak, or understand English"), .review, 18783⟩,
  -- Inmates may utilize the telephone interpreter service in accordance with 103 DOC 488: Telephonic Interpreter Service, available at each inmate library and on the Department's website at http://www.mass.gov/doc/policy.
  ⟨.permission, "Inmates", .yes, .no, "utilize the telephone interpreter service in accordance with 103 DOC 488: Telephonic Interpreter Service, available at each inmate library and on the Department's website at http://www.mass.gov/doc/policy", [], (.fact "utilize the telephone interpreter service in accordance with 103 DOC 488: Telephonic Interpreter Service, available at each inmate library and on the Department's website at http://www.mass.gov/doc/policy"), .review, 18784⟩,
  -- Inmates shall not be utilized as translators.
  ⟨.ban, "Inmates", .yes, .no, "be utilized as translators", [], (.fact "be utilized as translators"), .review, 18785⟩,
  -- Use of an interpreter or any other provisions shall be documented in the applicable IMS Grievance screen.
  ⟨.duty, "Use of an interpreter or any other provisions", .yes, .no, "be documented in the applicable IMS Grievance screen", [], (.fact "be documented in the applicable IMS Grievance screen"), .review, 18786⟩,
  -- Whenever an extension of a time frame is necessary to secure the services and accommodations of 103 CMR 491.00, it shall be granted in accordance with 103 CMR 491.17.
  ⟨.duty, "it", (.fact "Whenever an extension of a time frame is necessary to secure the services and accommodations of 103 CMR 491.00"), .no, "be granted in accordance with 103 CMR 491.17", [], (.fact "be granted in accordance with 103 CMR 491.17"), .review, 18787⟩,
  -- (2) Inmates shall have unimpeded access to grievance and appeal forms.
  ⟨.duty, "Inmates", .yes, .no, "have unimpeded access to grievance and appeal forms", [], (.fact "have unimpeded access to grievance and appeal forms"), .review, 18788⟩,
  -- Forms shall be readily available to all inmates, regardless of housing unit.
  ⟨.duty, "Forms", .yes, .no, "be readily available to all inmates, regardless of housing unit", [], (.fact "be readily available to all inmates, regardless of housing unit"), .review, 18789⟩,
  -- Inmates may obtain a grievance or appeal form from locations and staff designated by the superintendent.
  ⟨.permission, "Inmates", .yes, .no, "obtain a grievance or appeal form from locations and staff designated by the superintendent", [], (.fact "obtain a grievance or appeal form from locations and staff designated by the superintendent"), .review, 18790⟩,
  -- The superintendent shall ensure that grievance and appeal forms are available in all general population housing units.
  ⟨.duty, "The superintendent", .yes, .no, "ensure that grievance and appeal forms are available in all general population housing units", [], (.fact "ensure that grievance and appeal forms are available in all general population housing units"), .review, 18791⟩,
  -- Inmates housed elsewhere shall be provided forms upon request.
  ⟨.duty, "Inmates housed elsewhere", (.fact "upon request"), .no, "be provided forms", [], (.fact "be provided forms"), .review, 18792⟩,
  -- Additionally, inmates on a mental health watch shall be provided forms upon request, provided there is no contraindication pursuant to the mental health watch order.
  ⟨.duty, "Additionally, inmates on a mental health watch", (.fact "upon request, provided there is no contraindication pursuant to the mental health watch order"), .no, "be provided forms", [], (.fact "be provided forms"), .review, 18793⟩,
  -- Under no circumstances shall a grievance or appeal form be withheld from an inmate.
  ⟨.duty, "Under no circumstances", .yes, .no, "a grievance or appeal form be withheld from an inmate", [], (.fact "a grievance or appeal form be withheld from an inmate"), .review, 18794⟩
]
def art1197 : Article := ⟨1197,"103 CMR 491.07",art1197p0⟩

-- 103 CMR 491.08 https://www.mass.gov/regulations/103-CMR-49100-inmate-grievances
def art1198p0 : Array Rule := #[
  -- Inmates shall have the right to utilize the grievance process without fear of reprisal.
  ⟨.duty, "Inmates", .yes, .no, "have the right to utilize the grievance process without fear of reprisal", [], (.fact "have the right to utilize the grievance process without fear of reprisal"), .review, 18795⟩,
  -- Retaliation against, or harassment of, anyone participating in the resolution or investigation of a grievance, by anyone, including, but not limited to, a staff member, contract staff member, a vendor, volunteer, and/or inmate, shall not be tolerated.
  ⟨.ban, "Retaliation against, or harassment of, anyone participating in the resolution or investigation of a grievance, by anyone, including, but not limited to, a staff member, contract staff member, a vendor, volunteer, and/or inmate", .yes, .no, "be tolerated", [], (.fact "be tolerated"), .review, 18796⟩
]
def art1198 : Article := ⟨1198,"103 CMR 491.08",art1198p0⟩

-- 103 CMR 491.09 https://www.mass.gov/regulations/103-CMR-49100-inmate-grievances
def art1199p0 : Array Rule := #[
  -- (1) The grievance process is a mechanism to address complaints and is not the appropriate forum to make routine requests.
  ⟨.statement, "", .yes, .no, "(1) The grievance process is a mechanism to address complaints and is not the appropriate forum to make routine requests.", [], (.fact "(1) The grievance process is a mechanism to address complaints and is not the appropriate forum to make routine requests."), .nonoperative, 18797⟩,
  -- (2) The Step 1 Informal Complaint Resolution Process is the preferred mechanism for the resolution of inmate complaints.
  ⟨.statement, "", .yes, .no, "(2) The Step 1 Informal Complaint Resolution Process is the preferred mechanism for the resolution of inmate complaints.", [], (.fact "(2) The Step 1 Informal Complaint Resolution Process is the preferred mechanism for the resolution of inmate complaints."), .nonoperative, 18798⟩,
  -- Effective communication between institution staff and inmates is essential.
  ⟨.statement, "", .yes, .no, "Effective communication between institution staff and inmates is essential.", [], (.fact "Effective communication between institution staff and inmates is essential."), .nonoperative, 18799⟩,
  -- Most requests and complaints can be addressed easily and quickly through direct communication.
  ⟨.statement, "", .yes, .no, "Most requests and complaints can be addressed easily and quickly through direct communication.", [], (.fact "Most requests and complaints can be addressed easily and quickly through direct communication."), .nonoperative, 18800⟩,
  -- Inmates shall attempt to address issues at the lowest institutional level possible.
  ⟨.duty, "Inmates", .yes, .no, "attempt to address issues at the lowest institutional level possible", [], (.fact "attempt to address issues at the lowest institutional level possible"), .draft, 18801⟩,
  -- Inmates shall express their complaints in a respectful, constructive manner.
  ⟨.duty, "Inmates", .yes, .no, "express their complaints in a respectful, constructive manner", [], (.fact "express their complaints in a respectful, constructive manner"), .draft, 18802⟩,
  -- Staff awareness as to the need for prompt attention and response to these issues is essential and will minimize the use of formal grievance procedures.
  ⟨.procedure, "Staff awareness as to the need for prompt attention and response to these issues is essential and", .yes, .no, "minimize the use of formal grievance procedures", [], (.fact "minimize the use of formal grievance procedures"), .review, 18803⟩,
  -- (3) Pursuant to the Department Step 1 Informal Complaint Resolution Standard Operating Procedures, each institution shall maintain an informal complaint resolution process which shall include, but not be limited to, the utilization of the standardized informal complaint form.
  ⟨.duty, "Pursuant to the Department Step 1 Informal Complaint Resolution Standard Operating Procedures, each institution", .yes, .no, "maintain an informal complaint resolution process which shall include, but not be limited to, the utilization of the standardized informal complaint form", [], (.fact "maintain an informal complaint resolution process which shall include, but not be limited to, the utilization of the standardized informal complaint form"), .review, 18804⟩,
  -- The Step 1 Informal Complaint Resolution Standard Operating Procedures is available at each inmate library and on the Department's website at http://www.gov/doc/policy, attached to 103 CMR 491.00.
  ⟨.statement, "", .yes, .no, "The Step 1 Informal Complaint Resolution Standard Operating Procedures is available at each inmate library and on the Department's website at http://www.gov/doc/policy, attached to 103 CMR 491.00.", [], (.fact "The Step 1 Informal Complaint Resolution Standard Operating Procedures is available at each inmate library and on the Department's website at http://www.gov/doc/policy, attached to 103 CMR 491.00."), .nonoperative, 18805⟩,
  -- (4) While inmates are encouraged to utilize various available avenues for addressing complaints before submitting an informal complaint form, as indicated in the Step 1 Informal Complaint Resolution Standard Operating Procedures, they shall not be penalized for failing to do so.
  ⟨.ban, "While inmates are encouraged to utilize various available avenues for addressing complaints before submitting an informal complaint form, as indicated in the Step 1 Informal Complaint Resolution Standard Operating Procedures, they", .yes, .no, "be penalized for failing to do so", [], (.fact "be penalized for failing to do so"), .review, 18806⟩,
  -- Inmates are required, however, to utilize the Step 1 Informal Complaint Form process before filing a grievance.
  ⟨.statement, "", .yes, .no, "Inmates are required, however, to utilize the Step 1 Informal Complaint Form process before filing a grievance.", [], (.fact "Inmates are required, however, to utilize the Step 1 Informal Complaint Form process before filing a grievance."), .nonoperative, 18807⟩,
  -- (5) Utilization of the Step 1 Informal Complaint Resolution process is not required for:
  ⟨.statement, "", .yes, .no, "(5) Utilization of the Step 1 Informal Complaint Resolution process is not required for:", [], (.fact "(5) Utilization of the Step 1 Informal Complaint Resolution process is not required for:"), .nonoperative, 18808⟩,
  -- (a) Emergency grievances, which shall be submitted and processed pursuant to 103 CMR 491.16.
  ⟨.duty, "Emergency grievances", (.fact "which"), .no, "be submitted and processed pursuant to 103 CMR 491.16", [], (.fact "be submitted and processed pursuant to 103 CMR 491.16"), .review, 18809⟩,
  -- (b) Staff misconduct allegations, which shall be filed and reviewed administratively pursuant to the 103 DOC 522: Internal Affairs Unit Policy.
  ⟨.duty, "Staff misconduct allegations", (.fact "which"), .no, "be filed and reviewed administratively pursuant to the 103 DOC 522: Internal Affairs Unit Policy", [], (.fact "be filed and reviewed administratively pursuant to the 103 DOC 522: Internal Affairs Unit Policy"), .review, 18810⟩
]
def art1199 : Article := ⟨1199,"103 CMR 491.09",art1199p0⟩

-- 103 CMR 491.10 https://www.mass.gov/regulations/103-CMR-49100-inmate-grievances
def art1200p0 : Array Rule := #[
  -- (1) The Institution Grievance Coordinator shall be impartial and may not simultaneously hold any other position that may present a potential conflict of interest, including, but not limited to, property or mail officer.
  ⟨.duty, "The Institution Grievance Coordinator", .yes, .no, "be impartial and may not simultaneously hold any other position that may present a potential conflict of interest, including, but not limited to, property or mail officer", [], (.fact "be impartial and may not simultaneously hold any other position that may present a potential conflict of interest, including, but not limited to, property or mail officer"), .review, 18811⟩,
  -- (2) The Superintendent, in consultation with the Department Grievance Manager, shall appoint the Institution Grievance Coordinator.
  ⟨.duty, "The Superintendent, in consultation with the Department Grievance Manager", .yes, .no, "appoint the Institution Grievance Coordinator", [], (.fact "appoint the Institution Grievance Coordinator"), .draft, 18812⟩,
  -- The Institution Grievance Coordinator shall report directly to the Superintendent.
  ⟨.duty, "The Institution Grievance Coordinator", .yes, .no, "report directly to the Superintendent", [], (.fact "report directly to the Superintendent"), .draft, 18813⟩
]
def art1200 : Article := ⟨1200,"103 CMR 491.10",art1200p0⟩

-- 103 CMR 491.11 https://www.mass.gov/regulations/103-CMR-49100-inmate-grievances
def art1201p0 : Array Rule := #[
  -- (1) The following issues are not grievable under 103 CMR 491.00:
  ⟨.statement, "", .yes, .no, "(1) The following issues are not grievable under 103 CMR 491.00:", [], (.fact "(1) The following issues are not grievable under 103 CMR 491.00:"), .nonoperative, 18814⟩,
  -- (a) Any decision or recommendation for which there is an existing appeal mechanism, including, but not limited to, classification, disciplinary decisions and recommendations, observation of behavior report decisions and recommendations, decisions and recommendations concerning therapeutic diets, religious practices, and medical or clinical decisions related to an inmate's physical or mental condition, as the medical contractor is required to maintain its own grievance procedure, however, matters concerning access to medical or mental health care are grievable.
  ⟨.duty, "Any decision or recommendation for", (.fact "which there is an existing appeal mechanism, including, but not limited to, classification, disciplinary decisions and recommendations, observation of behavior report decisions and recommendations, decisions and recommendations concerning therapeutic diets, religious practices, and medical or clinical decisions related to an inmate's physical or mental condition, as the medical contractor"), .no, "maintain its own grievance procedure, however, matters concerning access to medical or mental health care are grievable", [], (.fact "maintain its own grievance procedure, however, matters concerning access to medical or mental health care are grievable"), .review, 18815⟩,
  -- (b) Requests for reasonable accommodations, as they may be requested pursuant to 103 DOC 408: Special Accommodations for Inmates, available at each inmate library and on the Department's website at http://mass.gov/doc/policy.
  ⟨.permission, "Requests for reasonable accommodations, as they", .yes, .no, "be requested pursuant to 103 DOC 408: Special Accommodations for Inmates, available at each inmate library and on the Department's website at http://mass.gov/doc/policy", [], (.fact "be requested pursuant to 103 DOC 408: Special Accommodations for Inmates, available at each inmate library and on the Department's website at http://mass.gov/doc/policy"), .review, 18816⟩,
  -- However, matters concerning access to approved reasonable accommodations are grievable;
  ⟨.statement, "", .yes, .no, "However, matters concerning access to approved reasonable accommodations are grievable;", [], (.fact "However, matters concerning access to approved reasonable accommodations are grievable;"), .nonoperative, 18817⟩,
  -- (c) Specific incidents that have already been grieved and where a final decision has been rendered;
  ⟨.statement, "", .yes, .no, "(c) Specific incidents that have already been grieved and where a final decision has been rendered;", [], (.fact "(c) Specific incidents that have already been grieved and where a final decision has been rendered;"), .nonoperative, 18818⟩,
  -- (d) Matters that are in the course of litigation are not grievable;
  ⟨.statement, "", .yes, .no, "(d) Matters that are in the course of litigation are not grievable;", [], (.fact "(d) Matters that are in the course of litigation are not grievable;"), .nonoperative, 18819⟩,
  -- (2) A grievance may only be filed if an inmate is personally affected by a Department of Correction or institution action or policy.
  ⟨.permission, "A grievance", (.fact "if an inmate is personally affected by a Department of Correction or institution action or policy"), .no, "only be filed", [], (.fact "only be filed"), .review, 18820⟩,
  -- Inmates may not grieve matters outside the purview of the Department;
  ⟨.ban, "Inmates", .yes, .no, "grieve matters outside the purview of the Department", [], (.fact "grieve matters outside the purview of the Department"), .review, 18821⟩,
  -- (3) Allegations of employee misconduct, as defined in the 103 DOC 522: Internal Affairs Unit policy, (available at each inmate library and on the Department's website at http://www.mass.gov/doc/policy) shall be filed and reviewed administratively pursuant to the 103 DOC 522: Internal Affairs Unit policy.
  ⟨.duty, "Allegations of employee misconduct, as defined in the 103 DOC 522: Internal Affairs Unit policy, (available at each inmate library and on the Department's website at http://www.mass.gov/doc/policy)", .yes, .no, "be filed and reviewed administratively pursuant to the 103 DOC 522: Internal Affairs Unit policy", [], (.fact "be filed and reviewed administratively pursuant to the 103 DOC 522: Internal Affairs Unit policy"), .review, 18822⟩,
  -- If such allegations are reported via the grievance process, the complaint shall be logged in by the IGC and the matter referred to the Superintendent for possible referral to the Internal Affairs Unit.
  ⟨.duty, "the complaint", (.fact "If such allegations are reported via the grievance process"), .no, "be logged in by the IGC and the matter referred to the Superintendent for possible referral to the Internal Affairs Unit", [], (.fact "be logged in by the IGC and the matter referred to the Superintendent for possible referral to the Internal Affairs Unit"), .review, 18823⟩,
  -- If the matter is referred to the Internal Affairs Unit then the IGC shall utilize the IMS decision screen indicating that the grievance has been referred to the Internal Affairs Unit.
  ⟨.duty, "", (.fact "If the matter is referred to the Internal Affairs Unit then the IGC"), .no, "utilize the IMS decision screen indicating that the grievance has been referred to the Internal Affairs Unit", [], (.fact "utilize the IMS decision screen indicating that the grievance has been referred to the Internal Affairs Unit"), .review, 18824⟩,
  -- In the rationale box inmates shall be provided the Internal Affairs' reference/intake number.
  ⟨.duty, "In the rationale box inmates", .yes, .no, "be provided the Internal Affairs' reference/intake number", [], (.fact "be provided the Internal Affairs' reference/intake number"), .review, 18825⟩,
  -- For those allegations not referred by the Superintendent to the Internal Affairs Unit, the IGC shall collaborate with the institutional investigatory staff in the investigation of the allegations in order to respond to the inmate's grievance.
  ⟨.duty, "For those allegations not referred by the Superintendent to the Internal Affairs Unit, the IGC", .yes, .no, "collaborate with the institutional investigatory staff in the investigation of the allegations in order to respond to the inmate's grievance", [], (.fact "collaborate with the institutional investigatory staff in the investigation of the allegations in order to respond to the inmate's grievance"), .draft, 18826⟩,
  -- (4) Grievances filed by a group or on behalf of a group of inmates shall not be accepted.
  ⟨.ban, "Grievances filed by a group or on behalf of a group of inmates", .yes, .no, "be accepted", [], (.fact "be accepted"), .review, 18827⟩,
  -- (5) A grievance may only be filed concerning one subject matter.
  ⟨.permission, "A grievance", .yes, .no, "only be filed concerning one subject matter", [], (.fact "only be filed concerning one subject matter"), .review, 18828⟩,
  -- Grievances and appeals based on different events shall be presented separately unless it is necessary to combine the issues to support the claim.
  ⟨.duty, "Grievances and appeals based on different events", .yes, (.fact "unless it is necessary to combine the issues to support the claim"), "be presented separately", [], (.fact "be presented separately"), .review, 18829⟩,
  -- (6) A grievance shall be submitted to and processed by the institution where the incident occurred.
  ⟨.duty, "A grievance", (.fact "where the incident occurred"), .no, "be submitted to and processed by the institution", [], (.fact "be submitted to and processed by the institution"), .review, 18830⟩,
  -- If an inmate transfers before the resolution of the grievance, the receiving institution shall assist the sending institution by interviewing the inmate as necessary and provide any information that is not available at the sending institution.
  ⟨.duty, "the receiving institution", (.fact "If an inmate transfers before the resolution of the grievance"), .no, "assist the sending institution by interviewing the inmate as necessary and provide any information that is not available at the sending institution", [], (.fact "assist the sending institution by interviewing the inmate as necessary and provide any information that is not available at the sending institution"), .review, 18831⟩,
  -- The grievance shall be decided by the institution where the incident occurred.
  ⟨.duty, "The grievance", (.fact "where the incident occurred"), .no, "be decided by the institution", [], (.fact "be decided by the institution"), .review, 18832⟩
]
def art1201 : Article := ⟨1201,"103 CMR 491.11",art1201p0⟩

-- 103 CMR 491.12 https://www.mass.gov/regulations/103-CMR-49100-inmate-grievances
def art1202p0 : Array Rule := #[
  -- The IGC shall render decisions on grievances.
  ⟨.duty, "The IGC", .yes, .no, "render decisions on grievances", [], (.fact "render decisions on grievances"), .draft, 18833⟩,
  -- The Superintendent shall serve as the appellate authority.
  ⟨.duty, "The Superintendent", .yes, .no, "serve as the appellate authority", [], (.fact "serve as the appellate authority"), .draft, 18834⟩,
  -- When a grievance pertains to the grievance policy, institution grievance procedures, application of the grievance process, or other matters that, in the opinion of the Superintendent, present a potential conflict of interest, the Superintendent may designate an alternate IGC to investigate and/or render the grievance decision.
  ⟨.permission, "institution grievance procedures, application of the grievance process, or other matters", (.both (.fact "When a grievance pertains to the grievance policy") (.fact "that, in the opinion of the Superintendent, present a potential conflict of interest, the Superintendent")), .no, "designate an alternate IGC to investigate and/or render the grievance decision", [], (.fact "designate an alternate IGC to investigate and/or render the grievance decision"), .review, 18835⟩
]
def art1202 : Article := ⟨1202,"103 CMR 491.12",art1202p0⟩

-- 103 CMR 491.13 https://www.mass.gov/regulations/103-CMR-49100-inmate-grievances
def art1203p0 : Array Rule := #[
  -- (1) Time limits established in 103 CMR 491.14(1) shall not apply to grievances alleging sexual abuse.
  ⟨.exceptionRule, "Time limits established in 103 CMR 491.14(1)", .yes, .no, "to grievances alleging sexual abuse", [], (.fact "to grievances alleging sexual abuse"), .review, 18836⟩,
  -- (2) Inmates shall not be required to exhaust informal processes with regard to allegations of sexual abuse.
  ⟨.ban, "Inmates", .yes, .no, "be required to exhaust informal processes with regard to allegations of sexual abuse", [], (.fact "be required to exhaust informal processes with regard to allegations of sexual abuse"), .review, 18837⟩,
  -- (3) Inmates shall submit grievances regarding sexual assault/abuse in accordance with 103 CMR 491.13(4).
  ⟨.duty, "Inmates", .yes, .no, "submit grievances regarding sexual assault/abuse in accordance with 103 CMR 491.13(4)", [], (.fact "submit grievances regarding sexual assault/abuse in accordance with 103 CMR 491.13(4)"), .review, 18838⟩,
  -- An inmate shall not be required to submit their grievance to a staff member who is the subject of the grievance.
  ⟨.ban, "An inmate", .yes, .no, "be required to submit their grievance to a staff member who is the subject of the grievance", [], (.fact "be required to submit their grievance to a staff member who is the subject of the grievance"), .review, 18839⟩,
  -- (4) All grievances containing allegations of sexual assault/abuse for inmate on inmate allegations will be investigated in accordance with 103 DOC 519: Sexually Abusive Behavior Prevention and Intervention.
  ⟨.procedure, "All grievances containing allegations of sexual assault/abuse for inmate on inmate allegations", .yes, .no, "be investigated in accordance with 103 DOC 519: Sexually Abusive Behavior Prevention and Intervention", [], (.fact "be investigated in accordance with 103 DOC 519: Sexually Abusive Behavior Prevention and Intervention"), .review, 18840⟩,
  -- Staff on inmate allegations will be addressed in accordance with 103 DOC 522: Internal Affairs Unit, and/or 103 DOC 519.
  ⟨.procedure, "Staff on inmate allegations", .yes, .no, "be addressed in accordance with 103 DOC 522: Internal Affairs Unit, and/or 103 DOC 519", [], (.fact "be addressed in accordance with 103 DOC 522: Internal Affairs Unit, and/or 103 DOC 519"), .review, 18841⟩,
  -- Additionally, whenever a grievance pertaining to sexual abuse has been referred for investigation, inmates will be notified of the action taken within the grievance decision.
  ⟨.procedure, "Additionally, inmates", (.fact "whenever a grievance pertaining to sexual abuse has been referred for investigation"), .no, "be notified of the action taken within the grievance decision", [], (.fact "be notified of the action taken within the grievance decision"), .review, 18842⟩,
  -- A separate response from the Commissioner's designee will be provided upon conclusion of the indicated investigation.
  ⟨.procedure, "A separate response from the Commissioner's designee", (.fact "upon conclusion of the indicated investigation"), .no, "be provided", [], (.fact "be provided"), .review, 18843⟩,
  -- (5) Allegations of sexual abuse reported by third parties, including, but not limited to, other inmates, staff members, family members, attorneys, and outside advocates, shall be addressed in accordance with 103 DOC 519: Sexually Abusive Behavior Prevention and Intervention and/or 103 DOC 522: Internal Affairs Unit.
  ⟨.duty, "Allegations of sexual abuse reported by third parties, including, but not limited to, other inmates, staff members, family members, attorneys, and outside advocates", .yes, .no, "be addressed in accordance with 103 DOC 519: Sexually Abusive Behavior Prevention and Intervention and/or 103 DOC 522: Internal Affairs Unit", [], (.fact "be addressed in accordance with 103 DOC 519: Sexually Abusive Behavior Prevention and Intervention and/or 103 DOC 522: Internal Affairs Unit"), .review, 18844⟩,
  -- The Department of Correction shall document if an inmate declines to have the request processed on his or her behalf.
  ⟨.duty, "The Department of Correction", (.fact "if an inmate declines to have the request processed on his or her behalf"), .no, "document", [], (.fact "document"), .review, 18845⟩,
  -- (6) Whenever an inmate files an emergency grievance alleging that he or she is at a substantial risk of imminent sexual abuse, the grievance shall be responded to within 48 hours of receipt.
  ⟨.duty, "the grievance", (.fact "Whenever an inmate files an emergency grievance alleging that he or she is at a substantial risk of imminent sexual abuse"), .no, "be responded to within 48 hours of receipt", [⟨"within 48 hours",.le,48,1,"hour"⟩], (.fact "be responded to within 48 hours of receipt"), .review, 18846⟩,
  -- Emergency grievance appeals shall be responded to within five calendar days of receipt.
  ⟨.duty, "Emergency grievance appeals", .yes, .no, "be responded to within five calendar days of receipt", [⟨"within five calendar days",.le,5,1,"calendar day"⟩], (.fact "be responded to within five calendar days of receipt"), .review, 18847⟩,
  -- Responding staff should take into consideration weekends and holidays and shall respond on the business day prior to the weekend and/or holiday when necessary to ensure timely response.
  ⟨.duty, "Responding staff should take into consideration weekends and holidays and", (.fact "when necessary to ensure timely response"), .no, "respond on the business day prior to the weekend and/or holiday", [], (.fact "respond on the business day prior to the weekend and/or holiday"), .review, 18848⟩,
  -- No timeframe extensions shall be authorized for grievance and grievance appeal responses for sexual abuse grievances.
  ⟨.ban, "timeframe extensions", .yes, .no, "be authorized for grievance and grievance appeal responses for sexual abuse grievances", [], (.fact "be authorized for grievance and grievance appeal responses for sexual abuse grievances"), .review, 18849⟩,
  -- (7) During non-business hours, inmates shall report allegations of sexual abuse verbally to institution staff, who shall promptly report the allegations to the Shift Commander.
  ⟨.duty, "inmates", (.fact "During non-business hours"), .no, "report allegations of sexual abuse verbally to institution staff, who shall promptly report the allegations to the Shift Commander", [], (.fact "report allegations of sexual abuse verbally to institution staff, who shall promptly report the allegations to the Shift Commander"), .review, 18850⟩,
  -- Upon receipt of information that an inmate has been sexually abused, the Shift Commander shall ensure that proper protocol is followed in order to protect the potential victim and preserve any evidence.
  ⟨.duty, "the Shift Commander", (.fact "Upon receipt of information that an inmate has been sexually abused"), .no, "ensure that proper protocol is followed in order to protect the potential victim and preserve any evidence", [], (.both (.fact "ensure that proper protocol is followed in order to protect the potential victim") (.fact "preserve any evidence")), .draft, 18851⟩,
  -- (8) The absence of a grievance response after six months shall be deemed a denial of the grievance.
  ⟨.construction, "The absence of a grievance response after six months", .yes, .no, "shall be deemed a denial of the grievance", [], (.fact "shall be deemed a denial of the grievance"), .review, 18852⟩
]
def art1203 : Article := ⟨1203,"103 CMR 491.13",art1203p0⟩

-- 103 CMR 491.14 https://www.mass.gov/regulations/103-CMR-49100-inmate-grievances
def art1204p0 : Array Rule := #[
  -- (1) An inmate shall file a grievance within ten business days of the receipt of the step 1 informal complaint decision.
  ⟨.duty, "An inmate", .yes, .no, "file a grievance within ten business days of the receipt of the step 1 informal complaint decision", [⟨"within ten business days",.le,10,1,"business day"⟩], (.both (.fact "file a grievance") (.quantity "elapsed | within ten business days of the receipt of the step 1 informal complaint decision" ⟨"within ten business days",.le,10,1,"business day"⟩)), .review, 18853⟩,
  -- (2) Inmates shall submit grievances by utilizing the designated form.
  ⟨.duty, "Inmates", .yes, .no, "submit grievances by utilizing the designated form", [], (.fact "submit grievances by utilizing the designated form"), .draft, 18854⟩,
  -- Forms should be legible, presented in a courteous manner and should include:
  ⟨.procedure, "Forms", .yes, .no, "be legible, presented in a courteous manner and should include", [], (.fact "be legible, presented in a courteous manner and should include"), .review, 18855⟩,
  -- (a) the date submitted; (b) the date the incident occurred;
  ⟨.statement, "", .yes, .no, "(a) the date submitted; (b) the date the incident occurred;", [], (.fact "(a) the date submitted; (b) the date the incident occurred;"), .nonoperative, 18856⟩,
  -- (c) the name of the institution where the incident occurred;
  ⟨.statement, "", .yes, .no, "(c) the name of the institution where the incident occurred;", [], (.fact "(c) the name of the institution where the incident occurred;"), .nonoperative, 18857⟩,
  -- (d) a complete statement of the facts relevant to the grievance.
  ⟨.statement, "", .yes, .no, "(d) a complete statement of the facts relevant to the grievance.", [], (.fact "(d) a complete statement of the facts relevant to the grievance."), .nonoperative, 18858⟩,
  -- Statements should be brief and include only that information that is necessary to support the grievance;
  ⟨.procedure, "Statements", .yes, .no, "be brief and include only that information that is necessary to support the grievance", [], (.fact "be brief and include only that information that is necessary to support the grievance"), .review, 18859⟩,
  -- (e) the remedy being requested; (f) the inmate's signature;
  ⟨.statement, "", .yes, .no, "(e) the remedy being requested; (f) the inmate's signature;", [], (.fact "(e) the remedy being requested; (f) the inmate's signature;"), .nonoperative, 18860⟩,
  -- and (g) the step 1 informal complaint form.
  ⟨.statement, "", .yes, .no, "and (g) the step 1 informal complaint form.", [], (.fact "and (g) the step 1 informal complaint form."), .nonoperative, 18861⟩,
  -- (3) Inmates are encouraged to include the names of any witnesses or persons who may have information relevant to the grievance.
  ⟨.permission, "Inmates are encouraged to include the names of any witnesses or persons", (.fact "who"), .no, "have information relevant to the grievance", [], (.fact "have information relevant to the grievance"), .review, 18862⟩,
  -- (4) Inmates shall submit completed grievance and appeal forms to the IGC or Superintendent in hand delivery, via institution mail, or in a locked box designated for grievance appeals and step 1 informal complaint forms.
  ⟨.duty, "Inmates", .yes, .no, "submit completed grievance and appeal forms to the IGC or Superintendent in hand delivery, via institution mail, or in a locked box designated for grievance appeals and step 1 informal complaint forms", [], (.fact "submit completed grievance and appeal forms to the IGC or Superintendent in hand delivery, via institution mail, or in a locked box designated for grievance appeals and step 1 informal complaint forms"), .review, 18863⟩,
  -- Institutions shall maintain a locked drop box/mailbox that is accessible to inmates who choose this method of delivery.
  ⟨.duty, "Institutions", .yes, .no, "maintain a locked drop box/mailbox that is accessible to inmates who choose this method of delivery", [], (.fact "maintain a locked drop box/mailbox that is accessible to inmates who choose this method of delivery"), .draft, 18864⟩,
  -- Inmates in segregated units or hospital units shall deliver their grievances to staff, who shall immediately forward the grievance(s) to the IGC.
  ⟨.duty, "Inmates in segregated units or hospital units", .yes, .no, "deliver their grievances to staff, who shall immediately forward the grievance(s) to the IGC", [], (.fact "deliver their grievances to staff, who shall immediately forward the grievance(s) to the IGC"), .review, 18865⟩,
  -- (5) The IGC or a superintendent's designee shall open all locked drop boxes identified for inmate step 1 informal complaint, grievance and appeal forms at least once each business day.
  ⟨.duty, "The IGC or a superintendent's designee", .yes, .no, "open all locked drop boxes identified for inmate step 1 informal complaint, grievance and appeal forms at least once each business day", [], (.fact "open all locked drop boxes identified for inmate step 1 informal complaint, grievance and appeal forms at least once each business day"), .review, 18866⟩,
  -- (6) All grievances submitted via a method other than the locked drop box pursuant to 103 CMR 491.14(4) shall be forwarded on the business date received to the IGC.
  ⟨.duty, "All grievances submitted via a method", .yes, (.fact "other than the locked drop box pursuant to 103 CMR 491.14(4)"), "be forwarded on the business date received to the IGC", [], (.fact "be forwarded on the business date received to the IGC"), .review, 18867⟩,
  -- (7) When applicable, grievances and appeals filed pursuant to 103 CMR 491.10 may be submitted via US mail or in accordance with 103 CMR 491.14(4) and (6).
  ⟨.permission, "grievances and appeals filed pursuant to 103 CMR 491.10", (.fact "When applicable"), .no, "be submitted via US mail or in accordance with 103 CMR 491.14(4) and (6)", [], (.fact "be submitted via US mail or in accordance with 103 CMR 491.14(4) and (6)"), .review, 18868⟩,
  -- Grievances and appeals submitted via this method shall be forwarded by the IGC at the receiving institution to the IGC at the institution where the incident occurred.
  ⟨.duty, "Grievances and appeals submitted via this method", (.fact "where the incident occurred"), .no, "be forwarded by the IGC at the receiving institution to the IGC at the institution", [], (.fact "be forwarded by the IGC at the receiving institution to the IGC at the institution"), .review, 18869⟩,
  -- (8) Whenever a grievance is returned for non-compliance pursuant to 103 CMR 491.15(3)(a), the inmate shall have an additional three business days from the date of the inmate's receipt of the returned grievance to file a grievance in proper format.
  ⟨.duty, "the inmate", (.fact "Whenever a grievance is returned for non-compliance pursuant to 103 CMR 491.15(3)(a)"), .no, "have an additional three business days from the date of the inmate's receipt of the returned grievance to file a grievance in proper format", [], (.fact "have an additional three business days from the date of the inmate's receipt of the returned grievance to file a grievance in proper format"), .draft, 18870⟩,
  -- (9) The absence of a grievance response after six months shall be deemed a denial of the grievance.
  ⟨.construction, "The absence of a grievance response after six months", .yes, .no, "shall be deemed a denial of the grievance", [], (.fact "shall be deemed a denial of the grievance"), .review, 18871⟩
]
def art1204 : Article := ⟨1204,"103 CMR 491.14",art1204p0⟩

-- 103 CMR 491.15 https://www.mass.gov/regulations/103-CMR-49100-inmate-grievances
def art1205p0 : Array Rule := #[
  -- (1) Employees named in a grievance shall not participate in any capacity in the processing, investigation, or decision of the grievance.
  ⟨.ban, "Employees named in a grievance", .yes, .no, "participate in any capacity in the processing, investigation, or decision of the grievance", [], (.fact "participate in any capacity in the processing, investigation, or decision of the grievance"), .review, 18872⟩,
  -- (2) The Superintendent or IGC may designate another staff member to perform duties defined in 103 CMR 491.14.
  ⟨.permission, "The Superintendent or IGC", .yes, .no, "designate another staff member to perform duties defined in 103 CMR 491.14", [], (.fact "designate another staff member to perform duties defined in 103 CMR 491.14"), .review, 18873⟩,
  -- (3) Within one business day of receipt of an inmate's grievance, the IGC shall:
  ⟨.duty, "the IGC", (.fact "Within one business day of receipt of an inmate's grievance"), .no, "(3) Within one business day of receipt of an inmate's grievance, the IGC shall:", [⟨"Within one business day",.le,1,1,"business day"⟩], (.fact "(3) Within one business day of receipt of an inmate's grievance, the IGC shall:"), .review, 18874⟩,
  -- (a) Ensure that the grievance complies with 103 CMR 491.15(2) and if not, return the grievance to the inmate on the applicable form with a written explanation noted on the form.
  ⟨.statement, "", .yes, .no, "(a) Ensure that the grievance complies with 103 CMR 491.15(2) and if not, return the grievance to the inmate on the applicable form with a written explanation noted on the form.", [], (.fact "(a) Ensure that the grievance complies with 103 CMR 491.15(2) and if not, return the grievance to the inmate on the applicable form with a written explanation noted on the form."), .nonoperative, 18875⟩,
  -- A copy of the return form shall be kept on file for future reference if needed.
  ⟨.duty, "A copy of the return form", (.fact "if needed"), .no, "be kept on file for future reference", [], (.fact "be kept on file for future reference"), .review, 18876⟩,
  -- (b) Within one business day of receipt of a properly filed grievance, record receipt of the grievance, the description of complaint, the remedy requested, grievance type and all other relevant information in the IMS Grievance Details/Decision screen.
  ⟨.statement, "", .yes, .no, "(b) Within one business day of receipt of a properly filed grievance, record receipt of the grievance, the description of complaint, the remedy requested, grievance type and all other relevant information in the IMS Grievance Details/Decision screen.", [], (.fact "(b) Within one business day of receipt of a properly filed grievance, record receipt of the grievance, the description of complaint, the remedy requested, grievance type and all other relevant information in the IMS Grievance Details/Decision screen."), .nonoperative, 18877⟩,
  -- If space permits, the description and requested remedy shall be entered as written by the inmate.
  ⟨.duty, "the description and requested remedy", (.fact "If space permits"), .no, "be entered as written by the inmate", [], (.fact "be entered as written by the inmate"), .review, 18878⟩,
  -- If the written grievance exceeds the available space, the description shall be entered up until the point that IMS will not accept any additional characters.
  ⟨.duty, "the description", (.fact "If the written grievance exceeds the available space"), .no, "be entered up until the point that IMS will not accept any additional characters", [], (.fact "be entered up until the point that IMS will not accept any additional characters"), .review, 18879⟩,
  -- For the purpose of record keeping only, all grievances shall be entered into IMS regardless of timeliness or merit unless 103 CMR 491.13 applies.
  ⟨.duty, "For the purpose of record keeping only, all grievances", .yes, (.fact "unless 103 CMR 491.13 applies"), "be entered into IMS regardless of timeliness or merit", [], (.fact "be entered into IMS regardless of timeliness or merit"), .review, 18880⟩,
  -- (c) Print the grievance form from IMS and provide it to the inmate as acknowledgement of receipt of the grievance.
  ⟨.statement, "", .yes, .no, "(c) Print the grievance form from IMS and provide it to the inmate as acknowledgement of receipt of the grievance.", [], (.fact "(c) Print the grievance form from IMS and provide it to the inmate as acknowledgement of receipt of the grievance."), .nonoperative, 18881⟩,
  -- (d) With the exception of grievances that are deemed non-grievable, withdrawn, referred to Internal Affairs Unit, or exceed the required time frames for submission, thoroughly investigate the factual basis of the grievance and exhaust all efforts to resolve the grievance.
  ⟨.construction, "With the exception of grievances", (.fact "that"), .no, "non-grievable, withdrawn, referred to Internal Affairs Unit, or exceed the required time frames for submission, thoroughly investigate the factual basis of the grievance and exhaust all efforts to resolve the grievance", [], (.fact "non-grievable, withdrawn, referred to Internal Affairs Unit, or exceed the required time frames for submission, thoroughly investigate the factual basis of the grievance and exhaust all efforts to resolve the grievance"), .review, 18882⟩,
  -- The investigation shall include, but not be limited to the following steps: 1.
  ⟨.inclusion, "The investigation", .yes, .no, "but not be limited to the following steps: 1", [], (.fact "but not be limited to the following steps: 1"), .review, 18883⟩,
  -- Interview the inmate and, if appropriate, the staff person responsible for the area where the problem occurred.
  ⟨.statement, "", .yes, .no, "Interview the inmate and, if appropriate, the staff person responsible for the area where the problem occurred.", [], (.fact "Interview the inmate and, if appropriate, the staff person responsible for the area where the problem occurred."), .nonoperative, 18884⟩,
  -- Interview as many individuals as necessary identified through the interview or investigation process who might have information relevant to the claim.
  ⟨.statement, "", .yes, .no, "Interview as many individuals as necessary identified through the interview or investigation process who might have information relevant to the claim.", [], (.fact "Interview as many individuals as necessary identified through the interview or investigation process who might have information relevant to the claim."), .nonoperative, 18885⟩,
  -- If upon initial review of the grievance or during the course of the investigation, it is determined that the complaint has merit and the grievance remedy is to be fully approved, it is not necessary to interview the inmate or other individuals.
  ⟨.statement, "", .yes, .no, "If upon initial review of the grievance or during the course of the investigation, it is determined that the complaint has merit and the grievance remedy is to be fully approved, it is not necessary to interview the inmate or other individuals.", [], (.fact "If upon initial review of the grievance or during the course of the investigation, it is determined that the complaint has merit and the grievance remedy is to be fully approved, it is not necessary to interview the inmate or other individuals."), .nonoperative, 18886⟩,
  -- 2. Review staff efforts to resolve the issue informally.
  ⟨.statement, "", .yes, .no, "2. Review staff efforts to resolve the issue informally.", [], (.fact "2. Review staff efforts to resolve the issue informally."), .nonoperative, 18887⟩,
  -- 3. Obtain all related documentation, including any relevant policies and procedures, and review them along with any documentation submitted by the inmate.
  ⟨.statement, "", .yes, .no, "3. Obtain all related documentation, including any relevant policies and procedures, and review them along with any documentation submitted by the inmate.", [], (.fact "3. Obtain all related documentation, including any relevant policies and procedures, and review them along with any documentation submitted by the inmate."), .nonoperative, 18888⟩,
  -- 4. When appropriate, consult with institution and Departmental division heads responsible for the area involved.
  ⟨.statement, "", .yes, .no, "4. When appropriate, consult with institution and Departmental division heads responsible for the area involved.", [], (.fact "4. When appropriate, consult with institution and Departmental division heads responsible for the area involved."), .nonoperative, 18889⟩,
  -- 5. Investigate and respond to all relevant issues raised in the grievance.
  ⟨.statement, "", .yes, .no, "5. Investigate and respond to all relevant issues raised in the grievance.", [], (.fact "5. Investigate and respond to all relevant issues raised in the grievance."), .nonoperative, 18890⟩,
  -- 6. Take any other steps deemed necessary to investigate and/or resolve the grievance, including the determination of an appropriate remedy.
  ⟨.statement, "", .yes, .no, "6. Take any other steps deemed necessary to investigate and/or resolve the grievance, including the determination of an appropriate remedy.", [], (.fact "6. Take any other steps deemed necessary to investigate and/or resolve the grievance, including the determination of an appropriate remedy."), .nonoperative, 18891⟩,
  -- (e) When a requested remedy is approved, partially approved and/or an alternate remedy is offered, the specific corrective action taken shall be documented.
  ⟨.duty, "partially approved and/or an alternate remedy is offered, the specific corrective action taken", (.fact "When a requested remedy is approved"), .no, "be documented", [], (.fact "be documented"), .review, 18892⟩,
  -- When a grievance is denied or is non-grievable the reason shall be clearly documented.
  ⟨.duty, "", (.fact "When a grievance is denied or is non-grievable the reason"), .no, "be clearly documented", [], (.fact "be clearly documented"), .review, 18893⟩,
  -- Applicable policies and procedures shall be cited when appropriate, including the process to be utilized to address non-grievable issues.
  ⟨.duty, "Applicable policies and procedures", (.fact "when appropriate, including the process to be utilized to address non-grievable issues"), .no, "be cited", [], (.fact "be cited"), .review, 18894⟩,
  -- All decision information shall be entered in the IMS Grievance Decision/Details screen.
  ⟨.duty, "All decision information", .yes, .no, "be entered in the IMS Grievance Decision/Details screen", [], (.fact "be entered in the IMS Grievance Decision/Details screen"), .review, 18895⟩
]
def art1205p1 : Array Rule := #[
  -- (f) Print the grievance form from IMS and provide it to the inmate in order to inform the inmate of the decision.
  ⟨.statement, "", .yes, .no, "(f) Print the grievance form from IMS and provide it to the inmate in order to inform the inmate of the decision.", [], (.fact "(f) Print the grievance form from IMS and provide it to the inmate in order to inform the inmate of the decision."), .nonoperative, 18896⟩,
  -- (g) The IGC shall respond to the grievance within ten business days from receipt of the grievance unless the inmate has been provided a written extension of time periods in accordance with 103 CMR 491.17.
  ⟨.duty, "The IGC", .yes, (.fact "unless the inmate has been provided a written extension of time periods in accordance with 103 CMR 491.17"), "respond to the grievance within ten business days from receipt of the grievance", [⟨"within ten business days",.le,10,1,"business day"⟩], (.both (.fact "respond to the grievance") (.quantity "elapsed | within ten business days from receipt of the grievance" ⟨"within ten business days",.le,10,1,"business day"⟩)), .review, 18897⟩
]
def art1205 : Article := ⟨1205,"103 CMR 491.15",(art1205p0 ++ art1205p1)⟩

-- 103 CMR 491.16 https://www.mass.gov/regulations/103-CMR-49100-inmate-grievances
def art1206p0 : Array Rule := #[
  -- (1) Upon receipt of the grievance decision, the inmate may appeal the decision to the appellate authority within ten business days, unless 103 CMR 491.13 is applicable.
  ⟨.permission, "the inmate", (.fact "Upon receipt of the grievance decision"), (.fact "unless 103 CMR 491.13 is applicable"), "appeal the decision to the appellate authority within ten business days", [⟨"within ten business days",.le,10,1,"business day"⟩], (.fact "appeal the decision to the appellate authority within ten business days"), .draft, 18898⟩,
  -- The grounds for the appeal must be consistent with the issues raised in the original grievance.
  ⟨.duty, "The grounds for the appeal", .yes, .no, "be consistent with the issues raised in the original grievance", [], (.fact "be consistent with the issues raised in the original grievance"), .review, 18899⟩,
  -- The remedy requested on appeal cannot exceed what was originally requested through the grievance.
  ⟨.ban, "The remedy requested on appeal", .yes, .no, "exceed what was originally requested through the grievance", [], (.fact "exceed what was originally requested through the grievance"), .draft, 18900⟩,
  -- (2) No other level of appeal or review shall be allowed, including attempts to have the matter reconsidered in another forum, as the decision of the appellate authority shall stand as the final decision.
  ⟨.ban, "other level of appeal or review", .yes, .no, "be allowed, including attempts to have the matter reconsidered in another forum, as the decision of the appellate authority shall stand as the final decision", [], (.fact "be allowed, including attempts to have the matter reconsidered in another forum, as the decision of the appellate authority shall stand as the final decision"), .review, 18901⟩,
  -- (3) If any grievance is ruled non-grievable it may not be appealed substantively.
  ⟨.ban, "", (.fact "If any grievance is ruled non-grievable it"), .no, "be appealed substantively", [], (.fact "be appealed substantively"), .review, 18902⟩,
  -- (4) Inmates may not appeal a grievance decision where the decision is that the complaint is approved and the requested remedy is fully approved or when the grievance was withdrawn.
  ⟨.ban, "Inmates", (.either (.fact "where the decision is that the complaint is approved and the requested remedy is fully approved") (.fact "when the grievance was withdrawn")), .no, "appeal a grievance decision", [], (.fact "appeal a grievance decision"), .review, 18903⟩,
  -- (5) Inmates may not appeal grievances that exceed the required time frames for submission.
  ⟨.ban, "Inmates", .yes, .no, "appeal grievances that exceed the required time frames for submission", [], (.fact "appeal grievances that exceed the required time frames for submission"), .draft, 18904⟩,
  -- (6) When the inmate signs a Resolution Agreement form in accordance with 103 CMR 491.20, the decision shall be considered final and may not be appealed.
  ⟨.construction, "the decision", (.fact "When the inmate signs a Resolution Agreement form in accordance with 103 CMR 491.20"), .no, "be considered final and may not be appealed", [], (.fact "be considered final and may not be appealed"), .review, 18905⟩,
  -- (7) Inmate shall file appeals by completing and submitting the designated appeal form to the appellate authority.
  ⟨.duty, "Inmate", .yes, .no, "file appeals by completing and submitting the designated appeal form to the appellate authority", [], (.fact "file appeals by completing and submitting the designated appeal form to the appellate authority"), .review, 18906⟩,
  -- The form should be legible, presented in a courteous manner and should include the grievance number, date submitted, a brief statement of the facts regarding the grounds for the appeal, remedy requested, and the inmate's signature.
  ⟨.procedure, "The form", .yes, .no, "be legible, presented in a courteous manner and should include the grievance number, date submitted, a brief statement of the facts regarding the grounds for the appeal, remedy requested, and the inmate's signature", [], (.fact "be legible, presented in a courteous manner and should include the grievance number, date submitted, a brief statement of the facts regarding the grounds for the appeal, remedy requested, and the inmate's signature"), .review, 18907⟩,
  -- Statements should include only that information which is necessary to support the grounds for the appeal.
  ⟨.procedure, "Statements", .yes, .no, "include only that information which is necessary to support the grounds for the appeal", [], (.fact "include only that information which is necessary to support the grounds for the appeal"), .review, 18908⟩,
  -- (8) Whenever an appeal is returned pursuant to 103 CMR 491.16(12)(a), the inmate shall have an additional three business days from the date of the inmate's receipt of the returned appeal to file an appeal in the proper format.
  ⟨.duty, "the inmate", (.fact "Whenever an appeal is returned pursuant to 103 CMR 491.16(12)(a)"), .no, "have an additional three business days from the date of the inmate's receipt of the returned appeal to file an appeal in the proper format", [], (.fact "have an additional three business days from the date of the inmate's receipt of the returned appeal to file an appeal in the proper format"), .draft, 18909⟩,
  -- (9) The individual who rendered the grievance decision shall forward the grievance file, including all non-IMS documents utilized in the investigation, to the appellate authority.
  ⟨.duty, "The individual", (.fact "who rendered the grievance decision"), .no, "forward the grievance file, including all non-IMS documents utilized in the investigation, to the appellate authority", [], (.fact "forward the grievance file, including all non-IMS documents utilized in the investigation, to the appellate authority"), .review, 18910⟩,
  -- The individual who rendered the grievance decision shall not be further involved in the appeal process.
  ⟨.ban, "The individual", (.fact "who rendered the grievance decision"), .no, "be further involved in the appeal process", [], (.fact "be further involved in the appeal process"), .review, 18911⟩,
  -- He or she may, however, at the discretion of the appellate authority, conduct further investigation and document it in IMS if additional facts or information is needed, providing that no recommendations or decisions are made by the IGC.
  ⟨.permission, "He or she", (.fact "if additional facts or information is needed, providing that no recommendations or decisions are made by the IGC"), .no, "however, at the discretion of the appellate authority, conduct further investigation and document it in IMS", [], (.fact "however, at the discretion of the appellate authority, conduct further investigation and document it in IMS"), .review, 18912⟩,
  -- (10) Employees named in a grievance or appeal shall not participate in any capacity in the processing, investigation, or decision, of the appeal, except as may be required pursuant to 103 CMR 491.15(3)(d)1. or 491.16(12)(f).
  ⟨.ban, "Employees named in a grievance or appeal", .yes, (.fact "except as may be required pursuant to 103 CMR 491.15(3)(d)1. or 491.16(12)(f)"), "participate in any capacity in the processing, investigation, or decision, of the appeal", [], (.fact "participate in any capacity in the processing, investigation, or decision, of the appeal"), .review, 18913⟩,
  -- (11) The appellate authority may choose to designate another staff member to perform duties defined in 103 CMR 491.14(12)(a) through (f) and (h).
  ⟨.permission, "The appellate authority", .yes, .no, "choose to designate another staff member to perform duties defined in 103 CMR 491.14(12)(a) through (f) and (h)", [], (.fact "choose to designate another staff member to perform duties defined in 103 CMR 491.14(12)(a) through (f) and (h)"), .review, 18914⟩,
  -- The designee may also perform data entry pursuant to 103 CMR 491.14(12)(g).
  ⟨.permission, "The designee", .yes, .no, "also perform data entry pursuant to 103 CMR 491.14(12)(g)", [], (.fact "also perform data entry pursuant to 103 CMR 491.14(12)(g)"), .review, 18915⟩,
  -- The appellate authority shall, however, make an independent decision regarding the grievance appeal.
  ⟨.duty, "The appellate authority", .yes, .no, "however, make an independent decision regarding the grievance appeal", [], (.fact "however, make an independent decision regarding the grievance appeal"), .draft, 18916⟩,
  -- (12) Within one business day of receipt of an inmate's grievance appeal the appellate authority shall:
  ⟨.duty, "Within one business day of receipt of an inmate's grievance appeal the appellate authority", .yes, .no, "(12) Within one business day of receipt of an inmate's grievance appeal the appellate authority shall:", [⟨"Within one business day",.le,1,1,"business day"⟩], (.fact "(12) Within one business day of receipt of an inmate's grievance appeal the appellate authority shall:"), .review, 18917⟩,
  -- (a) Ensure that the appeal complies with 103 CMR 491.16(4), (6), and (7) and, if not, return the appeal to the inmate on the applicable form with a written explanation noted on the form, indicating the reason the appeal has not been accepted.
  ⟨.statement, "", .yes, .no, "(a) Ensure that the appeal complies with 103 CMR 491.16(4), (6), and (7) and, if not, return the appeal to the inmate on the applicable form with a written explanation noted on the form, indicating the reason the appeal has not been accepted.", [], (.fact "(a) Ensure that the appeal complies with 103 CMR 491.16(4), (6), and (7) and, if not, return the appeal to the inmate on the applicable form with a written explanation noted on the form, indicating the reason the appeal has not been accepted."), .nonoperative, 18918⟩,
  -- A copy of the returned form shall be kept on file for future reference if needed.
  ⟨.duty, "A copy of the returned form", (.fact "if needed"), .no, "be kept on file for future reference", [], (.fact "be kept on file for future reference"), .review, 18919⟩,
  -- Additionally, a reference shall be made in IMS to document the return.
  ⟨.duty, "Additionally, a reference", .yes, .no, "be made in IMS to document the return", [], (.fact "be made in IMS to document the return"), .review, 18920⟩,
  -- (b) Within one business day of receipt of a properly filed appeal, record receipt of the appeal, the description of the appeal and all other relevant information in the IMS Grievance Appeal/Decision screen.
  ⟨.statement, "", .yes, .no, "(b) Within one business day of receipt of a properly filed appeal, record receipt of the appeal, the description of the appeal and all other relevant information in the IMS Grievance Appeal/Decision screen.", [], (.fact "(b) Within one business day of receipt of a properly filed appeal, record receipt of the appeal, the description of the appeal and all other relevant information in the IMS Grievance Appeal/Decision screen."), .nonoperative, 18921⟩
]
def art1206p1 : Array Rule := #[
  -- If space permits in IMS, the description shall be entered as written by the inmate.
  ⟨.duty, "the description", (.fact "If space permits in IMS"), .no, "be entered as written by the inmate", [], (.fact "be entered as written by the inmate"), .review, 18922⟩,
  -- If the written appeal exceeds the available space, the description shall be entered up until the point that IMS will not accept any additional characters.
  ⟨.duty, "the description", (.fact "If the written appeal exceeds the available space"), .no, "be entered up until the point that IMS will not accept any additional characters", [], (.fact "be entered up until the point that IMS will not accept any additional characters"), .review, 18923⟩,
  -- (c) Print the appeal form from IMS and provide it to the inmate as acknowledgement of receipt of the grievance appeal.
  ⟨.statement, "", .yes, .no, "(c) Print the appeal form from IMS and provide it to the inmate as acknowledgement of receipt of the grievance appeal.", [], (.fact "(c) Print the appeal form from IMS and provide it to the inmate as acknowledgement of receipt of the grievance appeal."), .nonoperative, 18924⟩,
  -- (d) Review all grievance information directly in IMS as well as any non-IMS documents included in the investigation.
  ⟨.statement, "", .yes, .no, "(d) Review all grievance information directly in IMS as well as any non-IMS documents included in the investigation.", [], (.fact "(d) Review all grievance information directly in IMS as well as any non-IMS documents included in the investigation."), .nonoperative, 18925⟩,
  -- (e) Ensure that the grievance was thoroughly investigated and appropriately documented in IMS.
  ⟨.statement, "", .yes, .no, "(e) Ensure that the grievance was thoroughly investigated and appropriately documented in IMS.", [], (.fact "(e) Ensure that the grievance was thoroughly investigated and appropriately documented in IMS."), .nonoperative, 18926⟩,
  -- (f) Conduct additional investigation as needed, taking into consideration the basis of the appeal.
  ⟨.statement, "", .yes, .no, "(f) Conduct additional investigation as needed, taking into consideration the basis of the appeal.", [], (.fact "(f) Conduct additional investigation as needed, taking into consideration the basis of the appeal."), .nonoperative, 18927⟩,
  -- (g) Make a determination that takes into consideration the content of the appeal and the remedy requested.
  ⟨.statement, "", .yes, .no, "(g) Make a determination that takes into consideration the content of the appeal and the remedy requested.", [], (.fact "(g) Make a determination that takes into consideration the content of the appeal and the remedy requested."), .nonoperative, 18928⟩,
  -- The rationale for the decision shall be clearly documented into the decision comments, and applicable policies and procedures shall be cited when appropriate.
  ⟨.duty, "The rationale for the decision", (.fact "when appropriate"), .no, "be clearly documented into the decision comments, and applicable policies and procedures shall be cited", [], (.fact "be clearly documented into the decision comments, and applicable policies and procedures shall be cited"), .review, 18929⟩,
  -- The appellate authority shall clearly document what specific corrective action will be taken when appropriate.
  ⟨.duty, "The appellate authority", (.fact "when appropriate"), .no, "clearly document what specific corrective action will be taken", [], (.fact "clearly document what specific corrective action will be taken"), .draft, 18930⟩,
  -- All decision information shall be entered in the IMS Grievance Appeal/Decision screen.
  ⟨.duty, "All decision information", .yes, .no, "be entered in the IMS Grievance Appeal/Decision screen", [], (.fact "be entered in the IMS Grievance Appeal/Decision screen"), .review, 18931⟩,
  -- (h) Print the grievance appeal form from IMS and provide it to the inmate to inform the inmate of the decision.
  ⟨.statement, "", .yes, .no, "(h) Print the grievance appeal form from IMS and provide it to the inmate to inform the inmate of the decision.", [], (.fact "(h) Print the grievance appeal form from IMS and provide it to the inmate to inform the inmate of the decision."), .nonoperative, 18932⟩,
  -- (13) The appellate authority shall respond to the grievant within 30 business days from receipt of the grievance appeal unless the inmate has been provided a written extension of time periods in accordance with 103 CMR 491.17.
  ⟨.duty, "The appellate authority", .yes, (.fact "unless the inmate has been provided a written extension of time periods in accordance with 103 CMR 491.17"), "respond to the grievant within 30 business days from receipt of the grievance appeal", [⟨"within 30 business days",.le,30,1,"business day"⟩], (.both (.fact "respond to the grievant") (.quantity "elapsed | within 30 business days from receipt of the grievance appeal" ⟨"within 30 business days",.le,30,1,"business day"⟩)), .review, 18933⟩
]
def art1206 : Article := ⟨1206,"103 CMR 491.16",(art1206p0 ++ art1206p1)⟩

-- 103 CMR 491.17 https://www.mass.gov/regulations/103-CMR-49100-inmate-grievances
def art1207p0 : Array Rule := #[
  -- (1) The time periods for filing a grievance may be extended by ten business days and the time period for responding to a grievance may be extended by ten business days if the IGC or superintendent determines that the initial period is insufficient to make an appropriate decision or if the inmate presents a legitimate reason for requesting an extension.
  ⟨.permission, "The time periods for filing a grievance", (.either (.fact "if the IGC or superintendent determines that the initial period is insufficient to make an appropriate decision") (.fact "if the inmate presents a legitimate reason for requesting an extension")), .no, "be extended by ten business days and the time period for responding to a grievance may be extended by ten business days", [], (.fact "be extended by ten business days and the time period for responding to a grievance may be extended by ten business days"), .review, 18934⟩,
  -- Unless extenuating circumstances exist, the time frame for filing a grievance shall not exceed 20 business days and the time frame for responding to a grievance shall not exceed 30 business days.
  ⟨.ban, "the time frame for filing a grievance", .yes, (.fact "Unless extenuating circumstances exist"), "exceed 20 business days and the time frame for responding to a grievance shall not exceed 30 business days", [], (.fact "exceed 20 business days and the time frame for responding to a grievance shall not exceed 30 business days"), .review, 18935⟩,
  -- (2) The time period for filing an appeal may be extended by ten business days and the time period for responding to an appeal may be extended by 30 business days if the appellate authority determines that the initial period is insufficient to make an appropriate decision or if the inmate presents a legitimate reason for requesting an extension.
  ⟨.permission, "The time period for filing an appeal", (.either (.fact "if the appellate authority determines that the initial period is insufficient to make an appropriate decision") (.fact "if the inmate presents a legitimate reason for requesting an extension")), .no, "be extended by ten business days and the time period for responding to an appeal may be extended by 30 business days", [], (.fact "be extended by ten business days and the time period for responding to an appeal may be extended by 30 business days"), .review, 18936⟩,
  -- Unless extenuating circumstances exist, the time frame for filing an appeal shall not exceed 20 business days and the time frame for responding to an appeal shall not exceed 60 business days.
  ⟨.ban, "the time frame for filing an appeal", .yes, (.fact "Unless extenuating circumstances exist"), "exceed 20 business days and the time frame for responding to an appeal shall not exceed 60 business days", [], (.fact "exceed 20 business days and the time frame for responding to an appeal shall not exceed 60 business days"), .review, 18937⟩,
  -- (3) The extension periods for responding to emergency grievances and appeals may be extended by a like period of time if the individual responsible for rendering the decision determines that the initial period is insufficient to make an appropriate decision or if the inmate presents a legitimate reason for requesting an extension.
  ⟨.permission, "The extension periods for responding to emergency grievances and appeals", (.either (.fact "if the individual responsible for rendering the decision determines that the initial period is insufficient to make an appropriate decision") (.fact "if the inmate presents a legitimate reason for requesting an extension")), .no, "be extended by a like period of time", [], (.fact "be extended by a like period of time"), .review, 18938⟩,
  -- Unless extenuating circumstances exist, one additional extension may be granted at the expiration of the initial extension period if the need still exists.
  ⟨.permission, "one additional extension", (.fact "if the need still exists"), (.fact "Unless extenuating circumstances exist"), "be granted at the expiration of the initial extension period", [], (.fact "be granted at the expiration of the initial extension period"), .review, 18939⟩,
  -- Due to the nature of emergency grievances, every effort shall be made to file and respond to emergency grievances within the timeframes outlined in 103 CMR 491.00.
  ⟨.duty, "Due to the nature of emergency grievances, every effort", .yes, .no, "be made to file and respond to emergency grievances within the timeframes outlined in 103 CMR 491.00", [], (.fact "be made to file and respond to emergency grievances within the timeframes outlined in 103 CMR 491.00"), .review, 18940⟩,
  -- (4) Extension information shall be documented in the applicable IMS Grievance screen and a written notice of all extensions shall be provided to the grievant on the applicable form.
  ⟨.duty, "Extension information", .yes, .no, "be documented in the applicable IMS Grievance screen and a written notice of all extensions shall be provided to the grievant on the applicable form", [], (.fact "be documented in the applicable IMS Grievance screen and a written notice of all extensions shall be provided to the grievant on the applicable form"), .review, 18941⟩,
  -- (5) An inmate's request for an extension shall be submitted in writing.
  ⟨.duty, "An inmate's request for an extension", .yes, .no, "be submitted in writing", [], (.fact "be submitted in writing"), .review, 18942⟩
]
def art1207 : Article := ⟨1207,"103 CMR 491.17",art1207p0⟩

-- 103 CMR 491.18 https://www.mass.gov/regulations/103-CMR-49100-inmate-grievances
def art1208p0 : Array Rule := #[
  -- (1) The inmate grievance process is intended to address a wide range of issues, however, it is not meant to address safety issues of immediate and urgent concern.
  ⟨.statement, "", .yes, .no, "(1) The inmate grievance process is intended to address a wide range of issues, however, it is not meant to address safety issues of immediate and urgent concern.", [], (.fact "(1) The inmate grievance process is intended to address a wide range of issues, however, it is not meant to address safety issues of immediate and urgent concern."), .nonoperative, 18943⟩,
  -- When faced with a serious incident of this nature, the inmate should contact the nearest staff member for immediate assistance.
  ⟨.procedure, "the inmate", (.fact "When faced with a serious incident of this nature"), .no, "contact the nearest staff member for immediate assistance", [], (.fact "contact the nearest staff member for immediate assistance"), .review, 18944⟩,
  -- (2) An inmate may, however, file an emergency grievance when the inmate believes the grievance involves an issue for which a delay in resolution may cause a substantial risk of immediate harm to any person or destruction of personal property.
  ⟨.permission, "An inmate", (.fact "when the inmate believes the grievance involves an issue for which a delay in resolution may cause a substantial risk of immediate harm to any person or destruction of personal property"), .no, "however, file an emergency grievance", [], (.fact "however, file an emergency grievance"), .review, 18945⟩,
  -- Emergency grievances shall be plainly marked on the grievance form as "EMERGENCY".
  ⟨.duty, "Emergency grievances", .yes, .no, "be plainly marked on the grievance form as \"EMERGENCY\"", [], (.fact "be plainly marked on the grievance form as \"EMERGENCY\""), .review, 18946⟩,
  -- (3) An inmate shall not be required to submit a step 1 informal complaint form prior to filing an emergency grievance.
  ⟨.ban, "An inmate", .yes, .no, "be required to submit a step 1 informal complaint form prior to filing an emergency grievance", [], (.fact "be required to submit a step 1 informal complaint form prior to filing an emergency grievance"), .review, 18947⟩,
  -- (4) Upon receipt of an emergency grievance, the IGC shall immediately contact the Superintendent or designee, as indicated in institution procedures, who shall evaluate the grievance to determine whether an emergency exists.
  ⟨.duty, "the IGC", (.fact "Upon receipt of an emergency grievance"), .no, "immediately contact the Superintendent or designee, as indicated in institution procedures, who shall evaluate the grievance to determine whether an emergency exists", [], (.fact "immediately contact the Superintendent or designee, as indicated in institution procedures, who shall evaluate the grievance to determine whether an emergency exists"), .review, 18948⟩,
  -- When a grievance is marked "EMERGENCY" the inmate shall be notified via the applicable form if the matter is determined not be an emergency.
  ⟨.duty, "", (.both (.fact "When a grievance is marked \"EMERGENCY\" the inmate") (.fact "if the matter is determined not be an emergency")), .no, "be notified via the applicable form", [], (.fact "be notified via the applicable form"), .review, 18949⟩,
  -- Unless the inmate is suspended from filing grievances pursuant to 103 CMR 491.21, the inmate shall be advised that the grievance may be processed pursuant to 103 CMR 491.15.
  ⟨.duty, "the inmate", .yes, (.fact "Unless the inmate is suspended from filing grievances pursuant to 103 CMR 491.21"), "be advised that the grievance may be processed pursuant to 103 CMR 491.15", [], (.fact "be advised that the grievance may be processed pursuant to 103 CMR 491.15"), .review, 18950⟩,
  -- (5) Emergency grievances shall be processed in the same manner as other grievances, except that the decision shall be rendered within three business days of the filing of the grievance.
  ⟨.duty, "Emergency grievances", .yes, (.fact "except that the decision shall be rendered within three business days of the filing of the grievance"), "be processed in the same manner as other grievances", [⟨"within three business days",.le,3,1,"business day"⟩], (.fact "be processed in the same manner as other grievances"), .review, 18951⟩,
  -- The emergency designation shall be documented in the IMS grievance Decision/Details screen.
  ⟨.duty, "The emergency designation", .yes, .no, "be documented in the IMS grievance Decision/Details screen", [], (.fact "be documented in the IMS grievance Decision/Details screen"), .review, 18952⟩,
  -- (6) Emergency grievance appeals shall be reviewed by the appellate authority in accordance with 103 CMR 491.16.
  ⟨.duty, "Emergency grievance appeals", .yes, .no, "be reviewed by the appellate authority in accordance with 103 CMR 491.16", [], (.fact "be reviewed by the appellate authority in accordance with 103 CMR 491.16"), .review, 18953⟩,
  -- The appellate authority shall respond to emergency grievance appeals within five business days from the receipt of the appeal.
  ⟨.duty, "The appellate authority", .yes, .no, "respond to emergency grievance appeals within five business days from the receipt of the appeal", [⟨"within five business days",.le,5,1,"business day"⟩], (.both (.fact "respond to emergency grievance appeals") (.quantity "elapsed | within five business days from the receipt of the appeal" ⟨"within five business days",.le,5,1,"business day"⟩)), .review, 18954⟩
]
def art1208 : Article := ⟨1208,"103 CMR 491.18",art1208p0⟩

-- 103 CMR 491.19 https://www.mass.gov/regulations/103-CMR-49100-inmate-grievances
def art1209p0 : Array Rule := #[
  -- Inmates wishing to withdraw a grievance or grievance appeal before a decision is rendered, should submit a grievance/appeal withdrawal form to the IGC or appellate authority indicating why they have withdrawn their grievance or grievance appeal.
  ⟨.procedure, "Inmates wishing to withdraw a grievance or grievance appeal before a decision is rendered", .yes, .no, "submit a grievance/appeal withdrawal form to the IGC or appellate authority indicating why they have withdrawn their grievance or grievance appeal", [], (.fact "submit a grievance/appeal withdrawal form to the IGC or appellate authority indicating why they have withdrawn their grievance or grievance appeal"), .review, 18955⟩,
  -- All withdrawals shall be voluntary.
  ⟨.duty, "All withdrawals", .yes, .no, "be voluntary", [], (.fact "be voluntary"), .review, 18956⟩,
  -- The withdrawal shall be documented in the IMS Grievance Details/Decision or Grievance Appeal/Decision screen.
  ⟨.duty, "The withdrawal", .yes, .no, "be documented in the IMS Grievance Details/Decision or Grievance Appeal/Decision screen", [], (.fact "be documented in the IMS Grievance Details/Decision or Grievance Appeal/Decision screen"), .review, 18957⟩,
  -- The original withdrawal form shall be maintained on file by the IGC.
  ⟨.duty, "The original withdrawal form", .yes, .no, "be maintained on file by the IGC", [], (.fact "be maintained on file by the IGC"), .review, 18958⟩
]
def art1209 : Article := ⟨1209,"103 CMR 491.19",art1209p0⟩

-- 103 CMR 491.20 https://www.mass.gov/regulations/103-CMR-49100-inmate-grievances
def art1210p0 : Array Rule := #[
  -- (1) All proposed property or monetary resolutions resulting from grievances or appeals are to be approved by the Superintendent or Department Grievance Manager on the appropriate Resolution Agreement form before offering the inmate a resolution.
  ⟨.statement, "", .yes, .no, "(1) All proposed property or monetary resolutions resulting from grievances or appeals are to be approved by the Superintendent or Department Grievance Manager on the appropriate Resolution Agreement form before offering the inmate a resolution.", [], (.fact "(1) All proposed property or monetary resolutions resulting from grievances or appeals are to be approved by the Superintendent or Department Grievance Manager on the appropriate Resolution Agreement form before offering the inmate a resolution."), .nonoperative, 18959⟩,
  -- The IGC shall ensure that the physical description and monetary value is noted on the form prior to proposing the settlement to the Superintendent or Department Grievance Manager.
  ⟨.duty, "The IGC", .yes, .no, "ensure that the physical description and monetary value is noted on the form prior to proposing the settlement to the Superintendent or Department Grievance Manager", [], (.fact "ensure that the physical description and monetary value is noted on the form prior to proposing the settlement to the Superintendent or Department Grievance Manager"), .review, 18960⟩,
  -- (2) When an inmate accepts a resolution offer, the inmate shall sign the Resolution Agreement form acknowledging same.
  ⟨.duty, "the inmate", (.fact "When an inmate accepts a resolution offer"), .no, "sign the Resolution Agreement form acknowledging same", [], (.fact "sign the Resolution Agreement form acknowledging same"), .draft, 18961⟩,
  -- Once signed, the decision shall be considered final and may not be appealed.
  ⟨.construction, "Once signed, the decision", .yes, .no, "be considered final and may not be appealed", [], (.fact "be considered final and may not be appealed"), .review, 18962⟩,
  -- All settlements shall be documented in the IMS Grievance Details/Decision screen.
  ⟨.duty, "All settlements", .yes, .no, "be documented in the IMS Grievance Details/Decision screen", [], (.fact "be documented in the IMS Grievance Details/Decision screen"), .review, 18963⟩,
  -- (3) An inmate's refusal to sign the form shall be documented on the Resolution Agreement and in the applicable IMS Grievance Details/Decision screen, and the resolution offered shall be considered withdrawn.
  ⟨.duty, "An inmate's refusal to sign the form", .yes, .no, "be documented on the Resolution Agreement and in the applicable IMS Grievance Details/Decision screen, and the resolution offered shall be considered withdrawn", [], (.fact "be documented on the Resolution Agreement and in the applicable IMS Grievance Details/Decision screen, and the resolution offered shall be considered withdrawn"), .review, 18964⟩
]
def art1210 : Article := ⟨1210,"103 CMR 491.20",art1210p0⟩

-- 103 CMR 491.21 https://www.mass.gov/regulations/103-CMR-49100-inmate-grievances
def art1211p0 : Array Rule := #[
  -- (1) All grievances must be presented in good faith and for good cause.
  ⟨.duty, "All grievances", .yes, .no, "be presented in good faith and for good cause", [], (.fact "be presented in good faith and for good cause"), .review, 18965⟩,
  -- Inmates shall not deliberately misuse the grievance process.
  ⟨.ban, "Inmates", .yes, .no, "deliberately misuse the grievance process", [], (.fact "deliberately misuse the grievance process"), .draft, 18966⟩,
  -- (2) Inmates who misuse the grievance process by filing any combination of five or more non-grievable, clearly frivolous, and/or repetitious grievances in 180 consecutive day period are subject to suspension of grievance privileges and/or disciplinary action.
  ⟨.statement, "", .yes, .no, "(2) Inmates who misuse the grievance process by filing any combination of five or more non-grievable, clearly frivolous, and/or repetitious grievances in 180 consecutive day period are subject to suspension of grievance privileges and/or disciplinary action.", [], (.fact "(2) Inmates who misuse the grievance process by filing any combination of five or more non-grievable, clearly frivolous, and/or repetitious grievances in 180 consecutive day period are subject to suspension of grievance privileges and/or disciplinary action."), .nonoperative, 18967⟩,
  -- (3) Inmates who misuse the grievance process by knowingly submitting false documents, intentionally and in bad faith misrepresenting or omitting material information or utilizing threatening or abusive language or language that otherwise constitutes a violation of 103 CMR 430.00: Inmate Discipline, are subject to suspension of grievance privileges and/or disciplinary action.
  ⟨.scope, "Inmates", (.fact "who misuse the grievance process by knowingly submitting false documents, intentionally and in bad faith misrepresenting or omitting material information or utilizing threatening or abusive language or language that otherwise constitutes a violation of 103 CMR 430.00: Inmate Discipline"), .no, "suspension of grievance privileges and/or disciplinary action", [], (.fact "suspension of grievance privileges and/or disciplinary action"), .review, 18968⟩,
  -- (4) An inmate who files five or more grievances in a week or 20 or more grievances in any 180 consecutive day period may be determined to be abusing the grievance procedure.
  ⟨.permission, "An inmate", (.fact "who files five or more grievances in a week or 20 or more grievances in any 180 consecutive day period"), .no, "be determined to be abusing the grievance procedure", [], (.fact "be determined to be abusing the grievance procedure"), .review, 18969⟩,
  -- However, abuse shall not be determined solely on the number of grievances.
  ⟨.ban, "However, abuse", .yes, .no, "be determined solely on the number of grievances", [], (.fact "be determined solely on the number of grievances"), .review, 18970⟩,
  -- The assessment shall also take into consideration the nature of the grievances and whether or not any other abuse factors identified in 103 CMR 491.21 exist.
  ⟨.duty, "The assessment", .yes, .no, "also take into consideration the nature of the grievances and whether or not any other abuse factors identified in 103 CMR 491.21 exist", [], (.fact "also take into consideration the nature of the grievances and whether or not any other abuse factors identified in 103 CMR 491.21 exist"), .review, 18971⟩,
  -- (5) An inmate may be limited to not more than ten active grievances that are pending decision at any level at any one time, not including any emergency grievances.
  ⟨.permission, "An inmate", .yes, .no, "be limited to not more than ten active grievances that are pending decision at any level at any one time, not including any emergency grievances", [], (.fact "be limited to not more than ten active grievances that are pending decision at any level at any one time, not including any emergency grievances"), .review, 18972⟩,
  -- (6) Abuse of the grievance process shall be determined by the Superintendent where the inmate is housed.
  ⟨.duty, "Abuse of the grievance process", (.fact "where the inmate is housed"), .no, "be determined by the Superintendent", [], (.fact "be determined by the Superintendent"), .review, 18973⟩,
  -- Upon a determination of abuse, limitations on the inmate's ability to file grievances may be imposed as follows:
  ⟨.permission, "limitations on the inmate's ability to file grievances", (.fact "Upon a determination of abuse"), .no, "be imposed as follows", [], (.fact "be imposed as follows"), .review, 18974⟩,
  -- (a) Suspension of the inmate's ability to file grievances for a length of time commensurate with the degree of abuse.
  ⟨.statement, "", .yes, .no, "(a) Suspension of the inmate's ability to file grievances for a length of time commensurate with the degree of abuse.", [], (.fact "(a) Suspension of the inmate's ability to file grievances for a length of time commensurate with the degree of abuse."), .nonoperative, 18975⟩,
  -- (b) The length of suspension may be up to six months and may be increased for second and subsequent offenses in increments not to exceed six months.
  ⟨.permission, "The length of suspension", .yes, .no, "be up to six months and may be increased for second and subsequent offenses in increments not to exceed six months", [⟨"not to exceed six months",.le,6,1,"month"⟩], (.fact "be up to six months and may be increased for second and subsequent offenses in increments not to exceed six months"), .review, 18976⟩,
  -- (c) Inmates under suspension shall normally be allowed to file emergency grievances.
  ⟨.duty, "Inmates under suspension", .yes, .no, "normally be allowed to file emergency grievances", [], (.fact "normally be allowed to file emergency grievances"), .draft, 18977⟩,
  -- (7) Abuse of the emergency grievance procedures may lead to suspension of the ability to file emergency grievances and may also lead to an extension of the original suspension period.
  ⟨.permission, "Abuse of the emergency grievance procedures", .yes, .no, "lead to suspension of the ability to file emergency grievances and may also lead to an extension of the original suspension period", [], (.fact "lead to suspension of the ability to file emergency grievances and may also lead to an extension of the original suspension period"), .review, 18978⟩,
  -- (8) Inmates shall receive a grievance suspension notification form if the superintendent deems the suspension appropriate.
  ⟨.duty, "Inmates", (.fact "if the superintendent deems the suspension appropriate"), .no, "receive a grievance suspension notification form", [], (.fact "receive a grievance suspension notification form"), .draft, 18979⟩,
  -- (9) In the event that an inmate transfers to another institution, the suspension shall remain in effect.
  ⟨.construction, "the suspension", (.fact "In the event that an inmate transfers to another institution"), .no, "remain in effect", [], (.fact "remain in effect"), .review, 18980⟩
]
def art1211 : Article := ⟨1211,"103 CMR 491.21",art1211p0⟩

-- Check artificial fact patterns against the actual declarations above.
#eval Bench.checkAll #[art1062, art1063, art1064, art1065, art1066, art1067, art1068, art1069, art1070, art1071, art1072, art1073, art1074, art1075, art1076, art1077, art1078, art1079, art1080, art1081, art1082, art1083, art1084, art1085, art1086, art1087, art1088, art1089, art1090, art1091, art1092, art1093, art1094, art1095, art1096, art1097, art1098, art1099, art1100, art1101, art1102, art1103, art1104, art1105, art1106, art1107, art1108, art1109, art1110, art1111, art1112, art1113, art1114, art1115, art1116, art1117, art1118, art1119, art1120, art1121, art1122, art1123, art1124, art1125, art1126, art1127, art1128, art1129, art1130, art1131, art1132, art1133, art1134, art1135, art1136, art1137, art1138, art1139, art1140, art1141, art1142, art1143, art1144, art1145, art1146, art1147, art1148, art1149, art1150, art1151, art1152, art1153, art1154, art1155, art1156, art1157, art1158, art1159, art1160, art1161, art1162, art1163, art1164, art1165, art1166, art1167, art1168, art1169, art1170, art1171, art1172, art1173, art1174, art1175, art1176, art1177, art1178, art1179, art1180, art1181, art1182, art1183, art1184, art1185, art1186, art1187, art1188, art1189, art1190, art1191, art1192, art1193, art1194, art1195, art1196, art1197, art1198, art1199, art1200, art1201, art1202, art1203, art1204, art1205, art1206, art1207, art1208, art1209, art1210, art1211]
