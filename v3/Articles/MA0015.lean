import Bench
open MADepth
namespace MADepth.Library
set_option maxRecDepth 8000
set_option maxHeartbeats 5000000

-- 103 CMR 491.22 https://www.mass.gov/regulations/103-CMR-49100-inmate-grievances
def art1212p0 : Array Rule := #[
  -- (1) Reporting Requirements. (a) The superintendent of each institution shall ensure that monthly and annual reports are submitted to the Department Grievance Manager.
  ⟨.duty, "Reporting Requirements. (a) The superintendent of each institution", .yes, .no, "ensure that monthly and annual reports are submitted to the Department Grievance Manager", [], (.fact "ensure that monthly and annual reports are submitted to the Department Grievance Manager"), .review, 18981⟩,
  -- The reports shall include statistical information as well as evaluative comments regarding the grievance process at the institution.
  ⟨.inclusion, "The reports", .yes, .no, "statistical information as well as evaluative comments regarding the grievance process at the institution", [], (.fact "statistical information as well as evaluative comments regarding the grievance process at the institution"), .draft, 18982⟩,
  -- (b) The Department Grievance Manager shall collect and analyze the quantity and nature of all grievances filed departmentally on a monthly and annual basis in order to evaluate the effectiveness of the inmate grievance process.
  ⟨.duty, "The Department Grievance Manager", .yes, .no, "collect and analyze the quantity and nature of all grievances filed departmentally on a monthly and annual basis in order to evaluate the effectiveness of the inmate grievance process", [], (.fact "collect and analyze the quantity and nature of all grievances filed departmentally on a monthly and annual basis in order to evaluate the effectiveness of the inmate grievance process"), .review, 18983⟩,
  -- The report shall include statistical information as well as evaluative comments and shall be submitted to the Assistant Deputy Commissioner of Communications.
  ⟨.inclusion, "The report", .yes, .no, "statistical information as well as evaluative comments and shall be submitted to the Assistant Deputy Commissioner of Communications", [], (.fact "statistical information as well as evaluative comments and shall be submitted to the Assistant Deputy Commissioner of Communications"), .review, 18984⟩,
  -- The Assistant Deputy Commissioner of Communications shall review the reports to identify trends or emerging problems and determine if any corrective action is needed.
  ⟨.duty, "The Assistant Deputy Commissioner of Communications", (.fact "if any corrective action is needed"), .no, "review the reports to identify trends or emerging problems and determine", [], (.fact "review the reports to identify trends or emerging problems and determine"), .review, 18985⟩,
  -- (2) Audit Requirements. (a) Each Superintendent shall designate a staff person who is not an IGC, to randomly audit 10% or a maximum of ten grievances semi-annually to assess adherence to policy, quality of investigations, decisions and IMS data entry requirements.
  ⟨.duty, "Audit Requirements. (a) Each Superintendent", .yes, .no, "designate a staff person who is not an IGC, to randomly audit 10% or a maximum of ten grievances semi-annually to assess adherence to policy, quality of investigations, decisions and IMS data entry requirements", [], (.fact "designate a staff person who is not an IGC, to randomly audit 10% or a maximum of ten grievances semi-annually to assess adherence to policy, quality of investigations, decisions and IMS data entry requirements"), .review, 18986⟩,
  -- Corrective action shall be taken when deficiencies are identified.
  ⟨.duty, "Corrective action", (.fact "when deficiencies are identified"), .no, "be taken", [], (.fact "be taken"), .review, 18987⟩,
  -- Different grievances shall be audited each period.
  ⟨.duty, "Different grievances", .yes, .no, "be audited each period", [], (.fact "be audited each period"), .review, 18988⟩,
  -- The results of such audits shall be submitted to the Department Grievance Manager for appropriate review.
  ⟨.duty, "The results of such audits", .yes, .no, "be submitted to the Department Grievance Manager for appropriate review", [], (.fact "be submitted to the Department Grievance Manager for appropriate review"), .review, 18989⟩,
  -- (b) An audit of each institution shall be conducted annually to assess compliance with policy objectives, quality of investigations, decisions, and IMS data entry requirements.
  ⟨.duty, "An audit of each institution", .yes, .no, "be conducted annually to assess compliance with policy objectives, quality of investigations, decisions, and IMS data entry requirements", [], (.fact "be conducted annually to assess compliance with policy objectives, quality of investigations, decisions, and IMS data entry requirements"), .review, 18990⟩,
  -- The audit shall consist of a random sample of grievances from each institution.
  ⟨.construction, "The audit", .yes, .no, "consist of a random sample of grievances from each institution", [], (.fact "consist of a random sample of grievances from each institution"), .review, 18991⟩,
  -- The Department Grievance Manager shall review the audit results and notify the Assistant Deputy Commissioner of Communications of any identified trends or emerging problems.
  ⟨.duty, "The Department Grievance Manager", .yes, .no, "review the audit results and notify the Assistant Deputy Commissioner of Communications of any identified trends or emerging problems", [], (.fact "review the audit results and notify the Assistant Deputy Commissioner of Communications of any identified trends or emerging problems"), .review, 18992⟩,
  -- The Assistant Deputy Commissioner of Communications may request additional corrective action as needed.
  ⟨.permission, "The Assistant Deputy Commissioner of Communications", .yes, .no, "request additional corrective action as needed", [], (.fact "request additional corrective action as needed"), .draft, 18993⟩,
  -- (3) Monitoring Requirements. (a) The Superintendent shall actively monitor the grievance process at the institution.
  ⟨.duty, "Monitoring Requirements. (a) The Superintendent", .yes, .no, "actively monitor the grievance process at the institution", [], (.fact "actively monitor the grievance process at the institution"), .draft, 18994⟩,
  -- The Superintendent or designee shall run IMS queries as needed to identify any areas that may require attention or corrective action, including but not limited to, data quality.
  ⟨.duty, "The Superintendent or designee", .yes, .no, "run IMS queries as needed to identify any areas that may require attention or corrective action, including but not limited to, data quality", [], (.fact "run IMS queries as needed to identify any areas that may require attention or corrective action, including but not limited to, data quality"), .review, 18995⟩,
  -- (b) The Department Grievance Manager shall actively monitor the grievance process at all the institutions and run IMS queries as needed or directed by the Assistant Deputy Commissioner of Communications to identify any areas that may require attention.
  ⟨.duty, "The Department Grievance Manager", .yes, .no, "actively monitor the grievance process at all the institutions and run IMS queries as needed or directed by the Assistant Deputy Commissioner of Communications to identify any areas that may require attention", [], (.fact "actively monitor the grievance process at all the institutions and run IMS queries as needed or directed by the Assistant Deputy Commissioner of Communications to identify any areas that may require attention"), .review, 18996⟩,
  -- The Department Grievance Manager shall take corrective action as needed or directed.
  ⟨.duty, "The Department Grievance Manager", .yes, .no, "take corrective action as needed or directed", [], (.fact "take corrective action as needed or directed"), .review, 18997⟩,
  -- (c) The Department Grievance Manager may conduct a review of any appellate decisions and, if deemed appropriate, may take any action that the Superintendent is authorized to take pursuant to 103 CMR 491.16.
  ⟨.permission, "The Department Grievance Manager", (.fact "if deemed appropriate, may take any action that the Superintendent is authorized to take pursuant to 103 CMR 491.16"), .no, "conduct a review of any appellate decisions and", [], (.fact "conduct a review of any appellate decisions and"), .review, 18998⟩,
  -- Institution staff shall not interfere with or otherwise attempt to influence the review and decision of the Department Grievance Manager.
  ⟨.ban, "Institution staff", .yes, .no, "interfere with or otherwise attempt to influence the review and decision of the Department Grievance Manager", [], (.fact "interfere with or otherwise attempt to influence the review and decision of the Department Grievance Manager"), .review, 18999⟩,
  -- When any decision is overturned, the Department Grievance Manager shall advise the superintendent of the findings.
  ⟨.duty, "the Department Grievance Manager", (.fact "When any decision is overturned"), .no, "advise the superintendent of the findings", [], (.fact "advise the superintendent of the findings"), .draft, 19000⟩
]
def art1212 : Article := ⟨1212,"103 CMR 491.22",art1212p0⟩

-- 103 CMR 491.23 https://www.mass.gov/regulations/103-CMR-49100-inmate-grievances
def art1213p0 : Array Rule := #[
  -- (1) All grievance records shall be considered confidential and shall not be filed in the inmate's six-part folder.
  ⟨.construction, "All grievance records", .yes, .no, "be considered confidential and shall not be filed in the inmate's six-part folder", [], (.fact "be considered confidential and shall not be filed in the inmate's six-part folder"), .review, 19001⟩,
  -- (2) IMS is the primary, permanent record of inmate grievances.
  ⟨.statement, "", .yes, .no, "(2) IMS is the primary, permanent record of inmate grievances.", [], (.fact "(2) IMS is the primary, permanent record of inmate grievances."), .nonoperative, 19002⟩,
  -- The assignment of profiles and access to the Grievance module screens shall be limited and based on a need to know basis.
  ⟨.duty, "The assignment of profiles and access to the Grievance module screens", .yes, .no, "be limited and based on a need to know basis", [], (.fact "be limited and based on a need to know basis"), .review, 19003⟩,
  -- Access and use shall be in accordance with 103 DOC 751: Information Technology and Security.
  ⟨.duty, "Access and use", .yes, .no, "be in accordance with 103 DOC 751: Information Technology and Security", [], (.fact "be in accordance with 103 DOC 751: Information Technology and Security"), .review, 19004⟩,
  -- (3) The original handwritten grievance and appeal forms submitted by the inmate and all non-IMS supporting documents shall be maintained in the IGC's file.
  ⟨.duty, "The original handwritten grievance and appeal forms submitted by the inmate and all non-IMS supporting documents", .yes, .no, "be maintained in the IGC's file", [], (.fact "be maintained in the IGC's file"), .review, 19005⟩
]
def art1213 : Article := ⟨1213,"103 CMR 491.23",art1213p0⟩

-- 103 CMR 491.24 https://www.mass.gov/regulations/103-CMR-49100-inmate-grievances
def art1214p0 : Array Rule := #[
  -- Whenever, in the opinion of the Commissioner, Deputy Commissioner or the Superintendent of a state correctional institution, an emergency exists which requires suspension of all or part of 103 CMR 491.00, a suspension may be ordered, except that any such suspension lasting beyond 48 hours must be authorized by the Commissioner.
  ⟨.permission, "in the opinion of the Commissioner, Deputy Commissioner or the Superintendent of a state correctional institution, an emergency exists", (.both (.fact "Whenever") (.fact "which requires suspension of all or part of 103 CMR 491.00, a suspension")), (.fact "except that any such suspension lasting beyond 48 hours must be authorized by the Commissioner"), "be ordered", [], (.fact "be ordered"), .review, 19006⟩
]
def art1214 : Article := ⟨1214,"103 CMR 491.24",art1214p0⟩

-- 103 CMR 491.25 https://www.mass.gov/regulations/103-CMR-49100-inmate-grievances
def art1215p0 : Array Rule := #[
  -- The Superintendent of each institution, the Assistant Deputy Commissioner of Communications and the Department Grievance Manager shall implement and monitor 103 CMR 491.00.
  ⟨.duty, "The Superintendent of each institution, the Assistant Deputy Commissioner of Communications and the Department Grievance Manager", .yes, .no, "implement and monitor 103 CMR 491.00", [], (.fact "implement and monitor 103 CMR 491.00"), .review, 19007⟩
]
def art1215 : Article := ⟨1215,"103 CMR 491.25",art1215p0⟩

-- 103 CMR 491.26 https://www.mass.gov/regulations/103-CMR-49100-inmate-grievances
def art1216p0 : Array Rule := #[
  -- The Commissioner or a designee shall review at least annually 103 CMR 491.00.
  ⟨.duty, "The Commissioner or a designee", .yes, .no, "review at least annually 103 CMR 491.00", [], (.fact "review at least annually 103 CMR 491.00"), .review, 19008⟩,
  -- The party or parties conducting the review shall develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions, or deletions which shall be included for the Commissioner's written approval, and shall become effective pursuant to applicable law.
  ⟨.duty, "The party or parties conducting the review", .yes, .no, "develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions, or deletions which shall be included for the Commissioner's written approval, and shall become effective pursuant to applicable law", [], (.fact "develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions, or deletions which shall be included for the Commissioner's written approval, and shall become effective pursuant to applicable law"), .review, 19009⟩
]
def art1216 : Article := ⟨1216,"103 CMR 491.26",art1216p0⟩

-- 103 CMR 491.27 https://www.mass.gov/regulations/103-CMR-49100-inmate-grievances
def art1217p0 : Array Rule := #[
  -- If any article, section, subsection, sentence, clause or phrase of 103 CMR 491.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the commissioner or otherwise inoperative, such decision shall not affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 491.00.
  ⟨.ban, "section, subsection, sentence, clause or phrase of 103 CMR 491.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the commissioner or otherwise inoperative, such decision", (.fact "If any article"), .no, "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 491.00", [], (.fact "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 491.00"), .review, 19010⟩,
  -- REGULATORY AUTHORITY 103 CMR 491.00: M.G.L. c. 124, § 1(i) and (q) and c.127, § 38E.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 491.00: M.G.L. c. 124, § 1(i) and (q) and c.127, § 38E.", [], (.fact "REGULATORY AUTHORITY 103 CMR 491.00: M.G.L. c. 124, § 1(i) and (q) and c.127, § 38E."), .nonoperative, 19011⟩
]
def art1217 : Article := ⟨1217,"103 CMR 491.27",art1217p0⟩

-- 103 CMR 505.01 https://www.mass.gov/regulations/103-CMR-50500-use-of-force
def art1218p0 : Array Rule := #[
  -- The purpose of 103 CMR 505.00 is to establish principles and rules governing the use of force by Department of Correction (Department or DOC) employees.
  ⟨.purpose, "The", .yes, .no, "103 CMR 505.00 is to establish principles and rules governing the use of force by Department of Correction (Department or DOC) employees", [], (.fact "103 CMR 505.00 is to establish principles and rules governing the use of force by Department of Correction (Department or DOC) employees"), .review, 19012⟩
]
def art1218 : Article := ⟨1218,"103 CMR 505.01",art1218p0⟩

-- 103 CMR 505.02 https://www.mass.gov/regulations/103-CMR-50500-use-of-force
def art1219p0 : Array Rule := #[
  -- 103 CMR 505.00 cancels all previous Department policy statements, bulletins, directives, orders, notices, or regulations on the use of force to the extent they are inconsistent with 103 CMR 505.00.
  ⟨.repeal, "103 CMR 505.00", .yes, .no, "all previous Department policy statements, bulletins, directives, orders, notices, or regulations on the use of force to the extent they are inconsistent with 103 CMR 505.00", [], (.fact "all previous Department policy statements, bulletins, directives, orders, notices, or regulations on the use of force to the extent they are inconsistent with 103 CMR 505.00"), .review, 19013⟩
]
def art1219 : Article := ⟨1219,"103 CMR 505.02",art1219p0⟩

-- 103 CMR 505.03 https://www.mass.gov/regulations/103-CMR-50500-use-of-force
def art1220p0 : Array Rule := #[
  -- 103 CMR 505.00 is applicable to all employees of the Department, and all Department institutions;
  ⟨.scope, "103 CMR 505.00", .yes, .no, "to all employees of the Department, and all Department institutions", [], (.fact "to all employees of the Department, and all Department institutions"), .review, 19014⟩,
  -- however, 103 CMR 505.00 shall not apply to the Bridgewater State Hospital (BSH) or the Massachusetts Alcohol and Substance Abuse Center (MASAC).
  ⟨.exceptionRule, "however, 103 CMR 505.00", .yes, .no, "to the Bridgewater State Hospital (BSH) or the Massachusetts Alcohol and Substance Abuse Center (MASAC)", [], (.fact "to the Bridgewater State Hospital (BSH) or the Massachusetts Alcohol and Substance Abuse Center (MASAC)"), .review, 19015⟩
]
def art1220 : Article := ⟨1220,"103 CMR 505.03",art1220p0⟩

-- 103 CMR 505.04 https://www.mass.gov/regulations/103-CMR-50500-use-of-force
def art1221p0 : Array Rule := #[
  -- 103 CMR 505.00 shall be maintained within the Central Policy File of the Department and shall be accessible to all Department employees.
  ⟨.duty, "103 CMR 505.00", .yes, .no, "be maintained within the Central Policy File of the Department and shall be accessible to all Department employees", [], (.both (.fact "be maintained within the Central Policy File of the Department") (.fact "be accessible to all Department employees")), .review, 19016⟩,
  -- A copy of 103 CMR 505.00 shall also be maintained in each Superintendent's Central Policy File and at each inmate library and shall be accessible to all inmates.
  ⟨.duty, "A copy of 103 CMR 505.00", .yes, .no, "also be maintained in each Superintendent's Central Policy File and at each inmate library and shall be accessible to all inmates", [], (.both (.fact "also be maintained in each Superintendent's Central Policy File and at each inmate library") (.fact "be accessible to all inmates")), .review, 19017⟩,
  -- (Mass. Register #1486, 1/06/2023)
  ⟨.statement, "", .yes, .no, "(Mass. Register #1486, 1/06/2023)", [], (.fact "(Mass. Register #1486, 1/06/2023)"), .nonoperative, 19018⟩
]
def art1221 : Article := ⟨1221,"103 CMR 505.04",art1221p0⟩

-- 103 CMR 505.05 https://www.mass.gov/regulations/103-CMR-50500-use-of-force
def art1222p0 : Array Rule := #[
  -- The staff responsible for monitoring and implementing 103 CMR 505.00 are:
  ⟨.statement, "", .yes, .no, "The staff responsible for monitoring and implementing 103 CMR 505.00 are:", [], (.fact "The staff responsible for monitoring and implementing 103 CMR 505.00 are:"), .nonoperative, 19019⟩,
  -- (a) Commissioner; (b) Deputy Commissioners;
  ⟨.statement, "", .yes, .no, "(a) Commissioner; (b) Deputy Commissioners;", [], (.fact "(a) Commissioner; (b) Deputy Commissioners;"), .nonoperative, 19020⟩,
  -- (c) Assistant Deputy Commissioners;
  ⟨.statement, "", .yes, .no, "(c) Assistant Deputy Commissioners;", [], (.fact "(c) Assistant Deputy Commissioners;"), .nonoperative, 19021⟩,
  -- (d) Superintendents; (e) Division Heads.
  ⟨.statement, "", .yes, .no, "(d) Superintendents; (e) Division Heads.", [], (.fact "(d) Superintendents; (e) Division Heads."), .nonoperative, 19022⟩
]
def art1222 : Article := ⟨1222,"103 CMR 505.05",art1222p0⟩

-- 103 CMR 505.07 https://www.mass.gov/regulations/103-CMR-50500-use-of-force
def art1223p0 : Array Rule := #[
  -- Administrative Review. Review of use of force matters submitted to the Director of Operational Services, or another designated individual, as determined by the Commissioner.
  ⟨.statement, "", .yes, .no, "Administrative Review. Review of use of force matters submitted to the Director of Operational Services, or another designated individual, as determined by the Commissioner.", [], (.fact "Administrative Review. Review of use of force matters submitted to the Director of Operational Services, or another designated individual, as determined by the Commissioner."), .nonoperative, 19023⟩,
  -- Ammunition. The projectile(s), along with the casing and primer that can be fired from a firearm.
  ⟨.definition, "Ammunition", .yes, .no, "The projectile(s), along with the casing and primer that can be fired from a firearm", [], (.fact "The projectile(s), along with the casing and primer that can be fired from a firearm"), .review, 19024⟩,
  -- Business Hours. Monday through Friday, 9:00 A.M. to 5:00 P.M., excluding holidays.
  ⟨.statement, "", .yes, .no, "Business Hours. Monday through Friday, 9:00 A.M. to 5:00 P.M., excluding holidays.", [], (.fact "Business Hours. Monday through Friday, 9:00 A.M. to 5:00 P.M., excluding holidays."), .nonoperative, 19025⟩,
  -- Cell/Area Extraction. A pre-planned, organized process for gaining cell/area entry to remove disruptive or non-compliant inmate(s) utilizing physical force.
  ⟨.statement, "", .yes, .no, "Cell/Area Extraction. A pre-planned, organized process for gaining cell/area entry to remove disruptive or non-compliant inmate(s) utilizing physical force.", [], (.fact "Cell/Area Extraction. A pre-planned, organized process for gaining cell/area entry to remove disruptive or non-compliant inmate(s) utilizing physical force."), .nonoperative, 19026⟩,
  -- Cell/Area Extraction Team. A team of staff members who have been trained in Cell/Area Extractions.
  ⟨.statement, "", .yes, .no, "Cell/Area Extraction Team. A team of staff members who have been trained in Cell/Area Extractions.", [], (.fact "Cell/Area Extraction Team. A team of staff members who have been trained in Cell/Area Extractions."), .nonoperative, 19027⟩,
  -- If necessitated by the number of inmates in a cell or area, the Shift Commander may increase the number of staff members necessary for the team.
  ⟨.permission, "the Shift Commander", (.fact "If necessitated by the number of inmates in a cell or area"), .no, "increase the number of staff members necessary for the team", [], (.fact "increase the number of staff members necessary for the team"), .review, 19028⟩,
  -- Chemical Agent. A chemical compound designed to secure inmate compliance with orders, that may cause tearing of the eyes, and involuntary eye closure.
  ⟨.permission, "Chemical Agent. A chemical compound designed to secure inmate compliance with orders", (.fact "that"), .no, "cause tearing of the eyes, and involuntary eye closure", [], (.fact "cause tearing of the eyes, and involuntary eye closure"), .review, 19029⟩,
  -- Chief of the Office of Investigative Services.
  ⟨.statement, "", .yes, .no, "Chief of the Office of Investigative Services.", [], (.fact "Chief of the Office of Investigative Services."), .nonoperative, 19030⟩,
  -- A senior level manager who reports to the Assistant Deputy Commissioner of Field Services, and whose duties include, but are not limited to the management of the Office of Investigative Services.
  ⟨.inclusion, "A senior level manager", (.fact "who reports to the Assistant Deputy Commissioner of Field Services, and whose duties"), .no, "but are not limited to the management of the Office of Investigative Services", [], (.fact "but are not limited to the management of the Office of Investigative Services"), .review, 19031⟩,
  -- Chief of the Professional Standards Unit.
  ⟨.statement, "", .yes, .no, "Chief of the Professional Standards Unit.", [], (.fact "Chief of the Professional Standards Unit."), .nonoperative, 19032⟩,
  -- A senior level manager under the direction of the Commissioner whose duties include, but are not limited to, the management of the Professional Standards Unit.
  ⟨.inclusion, "A senior level manager under the direction of the Commissioner", (.fact "whose duties"), .no, "but are not limited to, the management of the Professional Standards Unit", [], (.fact "but are not limited to, the management of the Professional Standards Unit"), .review, 19033⟩,
  -- Chlorobenzylidene Malononitrile (CS).
  ⟨.statement, "", .yes, .no, "Chlorobenzylidene Malononitrile (CS).", [], (.fact "Chlorobenzylidene Malononitrile (CS)."), .nonoperative, 19034⟩,
  -- A chemical agent commonly referred to as “tear gas” which is designed to be an irritant agent that can be deployed in several forms, including but not limited to canisters and aerosols.
  ⟨.purpose, "A chemical agent commonly referred to as “tear gas”", (.fact "which is"), .no, "be an irritant agent that can be deployed in several forms, including but not limited to canisters and aerosols", [], (.fact "be an irritant agent that can be deployed in several forms, including but not limited to canisters and aerosols"), .review, 19035⟩,
  -- Commissioner. The Commissioner of the Massachusetts Department of Correction.
  ⟨.definition, "Commissioner", .yes, .no, "The Commissioner of the Massachusetts Department of Correction", [], (.fact "The Commissioner of the Massachusetts Department of Correction"), .review, 19036⟩,
  -- Contraindication. A documented medical condition which may present an unreasonable hazard to the health or safety of an inmate if chemical agents are used.
  ⟨.permission, "Contraindication. A documented medical condition", (.both (.fact "if chemical agents are used") (.fact "which")), .no, "present an unreasonable hazard to the health or safety of an inmate", [], (.fact "present an unreasonable hazard to the health or safety of an inmate"), .review, 19037⟩,
  -- Debriefing. A discussion facilitated by the Shift Commander after a use of force focused on gaining understanding and insight regarding specific actions taken during the use of force.
  ⟨.definition, "Debriefing", .yes, .no, "A discussion facilitated by the Shift Commander after a use of force focused on gaining understanding and insight regarding specific actions taken during the use of force", [], (.fact "A discussion facilitated by the Shift Commander after a use of force focused on gaining understanding and insight regarding specific actions taken during the use of force"), .review, 19038⟩,
  -- De-escalation. Use of proactive tactics, communication skills, and other interventions with the goals of achieving voluntary compliance and the reduction or elimination of the need to use force.
  ⟨.statement, "", .yes, .no, "De-escalation. Use of proactive tactics, communication skills, and other interventions with the goals of achieving voluntary compliance and the reduction or elimination of the need to use force.", [], (.fact "De-escalation. Use of proactive tactics, communication skills, and other interventions with the goals of achieving voluntary compliance and the reduction or elimination of the need to use force."), .nonoperative, 19039⟩,
  -- De-escalation techniques may include verbal persuasion, warnings, slowing down the pace of an incident, waiting out a person, creating distance between a correction officer and a threat, and requesting additional resources to resolve a situation.
  ⟨.permission, "De-escalation techniques", .yes, .no, "include verbal persuasion, warnings, slowing down the pace of an incident, waiting out a person, creating distance between a correction officer and a threat, and requesting additional resources to resolve a situation", [], (.fact "include verbal persuasion, warnings, slowing down the pace of an incident, waiting out a person, creating distance between a correction officer and a threat, and requesting additional resources to resolve a situation"), .review, 19040⟩,
  -- Department. The Massachusetts Department of Correction.
  ⟨.definition, "Department", .yes, .no, "The Massachusetts Department of Correction", [], (.fact "The Massachusetts Department of Correction"), .review, 19041⟩,
  -- Deputy Commissioner of the Prison Division.
  ⟨.statement, "", .yes, .no, "Deputy Commissioner of the Prison Division.", [], (.fact "Deputy Commissioner of the Prison Division."), .nonoperative, 19042⟩,
  -- The executive staff person who reports to the Commissioner, and whose duties include, but are not limited to, the management of Assistant Deputy Commissioner(s) of the Prison and Field Services Divisions.
  ⟨.inclusion, "The executive staff person", (.fact "who reports to the Commissioner, and whose duties"), .no, "but are not limited to, the management of Assistant Deputy Commissioner(s) of the Prison and Field Services Divisions", [], (.fact "but are not limited to, the management of Assistant Deputy Commissioner(s) of the Prison and Field Services Divisions"), .review, 19043⟩,
  -- Director of Operational Services. The Department staff person responsible for the daily operations of the Special Operations Division and Inmate Transportation/Vehicle Maintenance Unit.
  ⟨.definition, "Director of Operational Services", .yes, .no, "The Department staff person responsible for the daily operations of the Special Operations Division and Inmate Transportation/Vehicle Maintenance Unit", [], (.fact "The Department staff person responsible for the daily operations of the Special Operations Division and Inmate Transportation/Vehicle Maintenance Unit"), .review, 19044⟩,
  -- Division Head. The administrative head of each of the following units:
  ⟨.definition, "Division Head", .yes, .no, "The administrative head of each of the following units", [], (.fact "The administrative head of each of the following units"), .review, 19045⟩,
  -- (a) The Office of Investigative Services;
  ⟨.statement, "", .yes, .no, "(a) The Office of Investigative Services;", [], (.fact "(a) The Office of Investigative Services;"), .nonoperative, 19046⟩
]
def art1223p1 : Array Rule := #[
  -- (b) The Division of Staff Development;
  ⟨.statement, "", .yes, .no, "(b) The Division of Staff Development;", [], (.fact "(b) The Division of Staff Development;"), .nonoperative, 19047⟩,
  -- (c) The Inmate Transportation/Vehicle Maintenance Unit;
  ⟨.statement, "", .yes, .no, "(c) The Inmate Transportation/Vehicle Maintenance Unit;", [], (.fact "(c) The Inmate Transportation/Vehicle Maintenance Unit;"), .nonoperative, 19048⟩,
  -- (d) The Special Operations Division;
  ⟨.statement, "", .yes, .no, "(d) The Special Operations Division;", [], (.fact "(d) The Special Operations Division;"), .nonoperative, 19049⟩,
  -- (e) The Central Inmate Disciplinary Unit;
  ⟨.statement, "", .yes, .no, "(e) The Central Inmate Disciplinary Unit;", [], (.fact "(e) The Central Inmate Disciplinary Unit;"), .nonoperative, 19050⟩,
  -- and (f) The Community Work Crew Division.
  ⟨.statement, "", .yes, .no, "and (f) The Community Work Crew Division.", [], (.fact "and (f) The Community Work Crew Division."), .nonoperative, 19051⟩,
  -- Division of Staff Development. The office, under the Deputy Commissioner of Career and Professional Development, responsible for employee training.
  ⟨.definition, "Division of Staff Development", .yes, .no, "The office, under the Deputy Commissioner of Career and Professional Development, responsible for employee training", [], (.fact "The office, under the Deputy Commissioner of Career and Professional Development, responsible for employee training"), .review, 19052⟩,
  -- Duty to Intervene. An employee’s responsibility to intervene to the extent possible when they reasonably believe they are observing another staff member using excessive force.
  ⟨.definition, "Duty to Intervene", (.fact "when they reasonably believe they are observing another staff member using excessive force"), .no, "An employee’s responsibility to intervene to the extent possible", [], (.fact "An employee’s responsibility to intervene to the extent possible"), .review, 19053⟩,
  -- Employees shall intervene to the extent possible, based upon the totality of circumstances, to stop the use of excessive force.
  ⟨.duty, "Employees", (.fact "upon the totality of circumstances, to stop the use of excessive force"), .no, "intervene to the extent possible, based", [], (.fact "intervene to the extent possible, based"), .draft, 19054⟩,
  -- Electronic Control Devices (ECD). A device that uses electricity to override voluntary motor responses or applies pain in order to gain compliance or overcome resistance.
  ⟨.definition, "Electronic Control Devices (ECD)", .yes, .no, "A device that uses electricity to override voluntary motor responses or applies pain in order to gain compliance or overcome resistance", [], (.fact "A device that uses electricity to override voluntary motor responses or applies pain in order to gain compliance or overcome resistance"), .review, 19055⟩,
  -- ECDs are designed to incapacitate without causing serious physical injury or death.
  ⟨.purpose, "ECDs are", .yes, .no, "incapacitate without causing serious physical injury or death", [], (.fact "incapacitate without causing serious physical injury or death"), .review, 19056⟩,
  -- Emergency. Any situation where the failure of an individual to take immediate action would place that individual or another at imminent risk of death or serious bodily injury.
  ⟨.definition, "Emergency", (.fact "where the failure of an individual to take immediate action would place that individual or another at imminent risk of death or serious bodily injury"), .no, "Any situation", [], (.fact "Any situation"), .review, 19057⟩,
  -- Employee. An employee/staff member of the Department of Correction.
  ⟨.definition, "Employee", .yes, .no, "An employee/staff member of the Department of Correction", [], (.fact "An employee/staff member of the Department of Correction"), .review, 19058⟩,
  -- For the purposes of 103 CMR 505.00 only, employee shall also refer to individuals paid for services performed within a correctional institution for or through a contracted service or agency.
  ⟨.duty, "For the purposes of 103 CMR 505.00 only, employee", .yes, .no, "also refer to individuals paid for services performed within a correctional institution for or through a contracted service or agency", [], (.fact "also refer to individuals paid for services performed within a correctional institution for or through a contracted service or agency"), .review, 19059⟩,
  -- Excessive Force. Force applied that exceeds objectively reasonable force, or force which was reasonable and/or proportionate at the time its use began but was then used beyond the need for its application.
  ⟨.statement, "", .yes, .no, "Excessive Force. Force applied that exceeds objectively reasonable force, or force which was reasonable and/or proportionate at the time its use began but was then used beyond the need for its application.", [], (.fact "Excessive Force. Force applied that exceeds objectively reasonable force, or force which was reasonable and/or proportionate at the time its use began but was then used beyond the need for its application."), .nonoperative, 19060⟩,
  -- Exigent Circumstances. Circumstances that create an unacceptable risk to the safety of any person.
  ⟨.statement, "", .yes, .no, "Exigent Circumstances. Circumstances that create an unacceptable risk to the safety of any person.", [], (.fact "Exigent Circumstances. Circumstances that create an unacceptable risk to the safety of any person."), .nonoperative, 19061⟩,
  -- Firearm. A pistol, revolver, or other weapon of any description, loaded or unloaded, from which ammunition can be fired.
  ⟨.definition, "Firearm", .yes, .no, "A pistol, revolver, or other weapon of any description, loaded or unloaded, from which ammunition can be fired", [], (.fact "A pistol, revolver, or other weapon of any description, loaded or unloaded, from which ammunition can be fired"), .review, 19062⟩,
  -- Electronic Controlled Devices, Pepper Ball and Specialty Impact Munitions are explicitly excluded from this definition.
  ⟨.statement, "", .yes, .no, "Electronic Controlled Devices, Pepper Ball and Specialty Impact Munitions are explicitly excluded from this definition.", [], (.fact "Electronic Controlled Devices, Pepper Ball and Specialty Impact Munitions are explicitly excluded from this definition."), .nonoperative, 19063⟩,
  -- Force. The imposition of one’s physical will upon another person to compel, restrain, protect, impede or otherwise subdue a person.
  ⟨.definition, "Force", (.fact "upon another person to compel, restrain, protect, impede or otherwise subdue a person"), .no, "The imposition of one’s physical will", [], (.fact "The imposition of one’s physical will"), .review, 19064⟩,
  -- Joint Triage Committee (JTC). A Committee consisting of the following individuals or their designee: Chief of Staff, Chief of the PSU, Director of the Policy Development and Compliance Unit (PDCU), Director of the Division of Staff Development (DSD), Director of Operational Services, and the responsible Assistant Deputy Commissioner (for the purpose of the JTC, only an ADC or higher may be considered as an ADC’s designee).
  ⟨.permission, "Joint Triage Committee (JTC). A Committee consisting of the following individuals or their designee: Chief of Staff, Chief of the PSU, Director of the Policy Development and Compliance Unit (PDCU), Director of the Division of Staff Development (DSD), Director of Operational Services, and the responsible Assistant Deputy Commissioner (for the purpose of the JTC, only an ADC or higher", .yes, .no, "be considered as an ADC’s designee)", [], (.fact "be considered as an ADC’s designee)"), .review, 19065⟩,
  -- Impartial Staff Member. Preferably a staff member trained in crisis intervention and de- escalation techniques;
  ⟨.statement, "", .yes, .no, "Impartial Staff Member. Preferably a staff member trained in crisis intervention and de- escalation techniques;", [], (.fact "Impartial Staff Member. Preferably a staff member trained in crisis intervention and de- escalation techniques;"), .nonoperative, 19066⟩,
  -- however, may be any staff member who is not immediately involved in the use of force who engages an inmate in de-escalation/dialogue in an attempt to gain voluntary compliance and avoid the use of force.
  ⟨.permission, "however", .yes, .no, "be any staff member who is not immediately involved in the use of force who engages an inmate in de-escalation/dialogue in an attempt to gain voluntary compliance and avoid the use of force", [], (.fact "be any staff member who is not immediately involved in the use of force who engages an inmate in de-escalation/dialogue in an attempt to gain voluntary compliance and avoid the use of force"), .review, 19067⟩,
  -- Inmate. For the purposes of 103 CMR 505.00 only, an individual confined at or committed to a correctional institution, excluding patients admitted to the Bridgewater State Hospital and the Massachusetts Alcohol and Substance Abuse Center.
  ⟨.statement, "", .yes, .no, "Inmate. For the purposes of 103 CMR 505.00 only, an individual confined at or committed to a correctional institution, excluding patients admitted to the Bridgewater State Hospital and the Massachusetts Alcohol and Substance Abuse Center.", [], (.fact "Inmate. For the purposes of 103 CMR 505.00 only, an individual confined at or committed to a correctional institution, excluding patients admitted to the Bridgewater State Hospital and the Massachusetts Alcohol and Substance Abuse Center."), .nonoperative, 19068⟩,
  -- Institution Duty Officer. A rotating staff person assigned specific duties as institution duty officer by the Superintendent, usually assigned for a two-week period.
  ⟨.definition, "Institution Duty Officer", .yes, .no, "A rotating staff person assigned specific duties as institution duty officer by the Superintendent, usually assigned for a two-week period", [], (.fact "A rotating staff person assigned specific duties as institution duty officer by the Superintendent, usually assigned for a two-week period"), .review, 19069⟩,
  -- Instruments of Restraint. Equipment authorized for use to prevent escape, during the transportation of inmates, or to prevent injury to self, others, or property.
  ⟨.statement, "", .yes, .no, "Instruments of Restraint. Equipment authorized for use to prevent escape, during the transportation of inmates, or to prevent injury to self, others, or property.", [], (.fact "Instruments of Restraint. Equipment authorized for use to prevent escape, during the transportation of inmates, or to prevent injury to self, others, or property."), .nonoperative, 19070⟩
]
def art1223p2 : Array Rule := #[
  -- Instruments of Restraint shall include, but not be limited to: handcuffs, waist chains, leg restraints, soft restraints, flexible restraints, or any other device or equipment authorized by the Commissioner.
  ⟨.inclusion, "Instruments of Restraint", .yes, .no, "but not be limited to: handcuffs, waist chains, leg restraints, soft restraints, flexible restraints, or any other device or equipment authorized by the Commissioner", [], (.fact "but not be limited to: handcuffs, waist chains, leg restraints, soft restraints, flexible restraints, or any other device or equipment authorized by the Commissioner"), .review, 19071⟩,
  -- K-9 Unit. A unit consisting of canines and a K-9 Handler.
  ⟨.statement, "", .yes, .no, "K-9 Unit. A unit consisting of canines and a K-9 Handler.", [], (.fact "K-9 Unit. A unit consisting of canines and a K-9 Handler."), .nonoperative, 19072⟩,
  -- Canines as used in this CMR, does not include any canine that is used for programming and/or therapy purposes.
  ⟨.inclusion, "Canines as used in this CMR, does not", .yes, .no, "any canine that is used for programming and/or therapy purposes", [], (.fact "any canine that is used for programming and/or therapy purposes"), .review, 19073⟩,
  -- Medical Director. Physician designated by the Contractual Medical Provider with supervisory authority for health services and medical judgments at each Department institution.
  ⟨.statement, "", .yes, .no, "Medical Director. Physician designated by the Contractual Medical Provider with supervisory authority for health services and medical judgments at each Department institution.", [], (.fact "Medical Director. Physician designated by the Contractual Medical Provider with supervisory authority for health services and medical judgments at each Department institution."), .nonoperative, 19074⟩,
  -- Objectively Reasonable. For the purpose of 103 CMR 505.00, objectively reasonable is the review standard applied to each use of force.
  ⟨.purpose, "Objectively Reasonable. For the", .yes, .no, "103 CMR 505.00, objectively reasonable is the review standard applied to each use of force", [], (.fact "103 CMR 505.00, objectively reasonable is the review standard applied to each use of force"), .review, 19075⟩,
  -- This means that, the force is reasonable and proportionate given the totality of the circumstances.
  ⟨.definition, "This", .yes, .no, "that, the force is reasonable and proportionate given the totality of the circumstances", [], (.fact "that, the force is reasonable and proportionate given the totality of the circumstances"), .review, 19076⟩,
  -- In determining the necessity for and appropriate level of force, reviewers shall evaluate each situation in light of the known circumstances to the staff member using force, including, but not limited to, the seriousness of the infraction, the level of threat or resistance presented by the inmate, and the danger to staff members, inmate and/or community.
  ⟨.duty, "In determining the necessity for and appropriate level of force, reviewers", .yes, .no, "evaluate each situation in light of the known circumstances to the staff member using force, including, but not limited to, the seriousness of the infraction, the level of threat or resistance presented by the inmate, and the danger to staff members, inmate and/or community", [], (.fact "evaluate each situation in light of the known circumstances to the staff member using force, including, but not limited to, the seriousness of the infraction, the level of threat or resistance presented by the inmate, and the danger to staff members, inmate and/or community"), .review, 19077⟩,
  -- The reasonableness of a particular use of force must be judged from the perspective of a reasonable staff member on scene.
  ⟨.duty, "The reasonableness of a particular use of force", .yes, .no, "be judged from the perspective of a reasonable staff member on scene", [], (.fact "be judged from the perspective of a reasonable staff member on scene"), .review, 19078⟩,
  -- Determining reasonableness of force must allow for the fact that staff members are forced to make split second judgments in circumstances that are tense, uncertain, and rapidly evolving.
  ⟨.duty, "Determining reasonableness of force", .yes, .no, "allow for the fact that staff members are forced to make split second judgments in circumstances that are tense, uncertain, and rapidly evolving", [], (.fact "allow for the fact that staff members are forced to make split second judgments in circumstances that are tense, uncertain, and rapidly evolving"), .review, 19079⟩,
  -- Office of Investigative Services (OIS).
  ⟨.statement, "", .yes, .no, "Office of Investigative Services (OIS).", [], (.fact "Office of Investigative Services (OIS)."), .nonoperative, 19080⟩,
  -- The office, under the Office of the Deputy Commissioner of Field Services Division, which provides centralized investigative support and services throughout the Department.
  ⟨.statement, "", .yes, .no, "The office, under the Office of the Deputy Commissioner of Field Services Division, which provides centralized investigative support and services throughout the Department.", [], (.fact "The office, under the Office of the Deputy Commissioner of Field Services Division, which provides centralized investigative support and services throughout the Department."), .nonoperative, 19081⟩,
  -- Officer in Charge. Ranking staff member who assumes control and supervisory responsibilities of all staff at a scene.
  ⟨.statement, "", .yes, .no, "Officer in Charge. Ranking staff member who assumes control and supervisory responsibilities of all staff at a scene.", [], (.fact "Officer in Charge. Ranking staff member who assumes control and supervisory responsibilities of all staff at a scene."), .nonoperative, 19082⟩,
  -- If no supervisor is present, the correction officer with the most seniority shall be designated as the Officer in Charge.
  ⟨.duty, "the correction officer with the most seniority", (.fact "If no supervisor is present"), .no, "be designated as the Officer in Charge", [], (.fact "be designated as the Officer in Charge"), .review, 19083⟩,
  -- Oleoresin Capsicum (OC). OC is a natural, oily resin derived from capsicums and designed to be an inflammatory agent that can be deployed in several forms, including but not limited to canisters, aerosols, and projectiles.
  ⟨.purpose, "Oleoresin Capsicum (OC). OC is a natural, oily resin derived from capsicums and", .yes, .no, "be an inflammatory agent that can be deployed in several forms, including but not limited to canisters, aerosols, and projectiles", [], (.fact "be an inflammatory agent that can be deployed in several forms, including but not limited to canisters, aerosols, and projectiles"), .review, 19084⟩,
  -- OC is designed to cause tearing of the eyes, and involuntary eye closure Planned Use of Force.
  ⟨.purpose, "OC is", .yes, .no, "cause tearing of the eyes, and involuntary eye closure Planned Use of Force", [], (.fact "cause tearing of the eyes, and involuntary eye closure Planned Use of Force"), .review, 19085⟩,
  -- A planned use of force is the extraction of an inmate from a cell, exercise yard, or other area where the inmate presents no immediate threat to staff.
  ⟨.statement, "", .yes, .no, "A planned use of force is the extraction of an inmate from a cell, exercise yard, or other area where the inmate presents no immediate threat to staff.", [], (.fact "A planned use of force is the extraction of an inmate from a cell, exercise yard, or other area where the inmate presents no immediate threat to staff."), .nonoperative, 19086⟩,
  -- Professional Standards Unit. The investigative unit under the direction of the Commissioner which is responsible for investigating allegations of staff misconduct.
  ⟨.definition, "Professional Standards Unit", .yes, .no, "The investigative unit under the direction of the Commissioner which is responsible for investigating allegations of staff misconduct", [], (.fact "The investigative unit under the direction of the Commissioner which is responsible for investigating allegations of staff misconduct"), .review, 19087⟩,
  -- Qualified Mental Health Professional.
  ⟨.statement, "", .yes, .no, "Qualified Mental Health Professional.", [], (.fact "Qualified Mental Health Professional."), .nonoperative, 19088⟩,
  -- Treatment providers who are psychiatrists, psychologists, psychiatric social workers, psychiatric nurses, and others who by virtue of their education, credentials and experience are permitted by law to evaluate and care for the mental health needs of inmates.
  ⟨.statement, "", .yes, .no, "Treatment providers who are psychiatrists, psychologists, psychiatric social workers, psychiatric nurses, and others who by virtue of their education, credentials and experience are permitted by law to evaluate and care for the mental health needs of inmates.", [], (.fact "Treatment providers who are psychiatrists, psychologists, psychiatric social workers, psychiatric nurses, and others who by virtue of their education, credentials and experience are permitted by law to evaluate and care for the mental health needs of inmates."), .nonoperative, 19089⟩,
  -- Qualified Healthcare Professional.
  ⟨.statement, "", .yes, .no, "Qualified Healthcare Professional.", [], (.fact "Qualified Healthcare Professional."), .nonoperative, 19090⟩,
  -- Professionals include physicians, advanced practitioners, nurses, dentists, and others who by virtue of their education, credentials, and experience are permitted by law to evaluate and care for inmates.
  ⟨.inclusion, "Professionals", .yes, .no, "physicians, advanced practitioners, nurses, dentists, and others who by virtue of their education, credentials, and experience are permitted by law to evaluate and care for inmates", [], (.fact "physicians, advanced practitioners, nurses, dentists, and others who by virtue of their education, credentials, and experience are permitted by law to evaluate and care for inmates"), .review, 19091⟩,
  -- Reasonable Force. The amount of force that is proportionate to subdue an attacker, protect another person, overcome resistance, effect custody, or gain compliance with a lawful order, given the totality of the circumstances as experienced by an objective, trained, and competent correctional employee, faced with particular facts and circumstances.
  ⟨.definition, "Reasonable Force", .yes, .no, "The amount of force that is proportionate to subdue an attacker, protect another person, overcome resistance, effect custody, or gain compliance with a lawful order, given the totality of the circumstances as experienced by an objective, trained, and competent correctional employee, faced with particular facts and circumstances", [], (.fact "The amount of force that is proportionate to subdue an attacker, protect another person, overcome resistance, effect custody, or gain compliance with a lawful order, given the totality of the circumstances as experienced by an objective, trained, and competent correctional employee, faced with particular facts and circumstances"), .review, 19092⟩,
  -- Serious Bodily Injury. Any injury which creates a substantial risk of death or any injury which is likely to cause serious permanent disfigurement, or the loss or extended impairment of any limb, organ, or other part of the body.
  ⟨.definition, "Serious Bodily Injury", .yes, .no, "Any injury which creates a substantial risk of death or any injury which is likely to cause serious permanent disfigurement, or the loss or extended impairment of any limb, organ, or other part of the body", [], (.fact "Any injury which creates a substantial risk of death or any injury which is likely to cause serious permanent disfigurement, or the loss or extended impairment of any limb, organ, or other part of the body"), .review, 19093⟩,
  -- Shift Commander. The staff member responsible for the supervision of all security staff during a given tour of duty, ensuring that staff maintain the safety and security of the institution, and provide for the care and custody of all inmates housed within the institution, in accordance with all Department policy statements, bulletins, directives, orders, notices, rules, and/or regulations.
  ⟨.definition, "Shift Commander", .yes, .no, "The staff member responsible for the supervision of all security staff during a given tour of duty, ensuring that staff maintain the safety and security of the institution, and provide for the care and custody of all inmates housed within the institution, in accordance with all Department policy statements, bulletins, directives, orders, notices, rules, and/or regulations", [], (.fact "The staff member responsible for the supervision of all security staff during a given tour of duty, ensuring that staff maintain the safety and security of the institution, and provide for the care and custody of all inmates housed within the institution, in accordance with all Department policy statements, bulletins, directives, orders, notices, rules, and/or regulations"), .review, 19094⟩
]
def art1223p3 : Array Rule := #[
  -- The Shift Commander may also be responsible for institutional operations during the absence of higher-ranking staff.
  ⟨.permission, "The Shift Commander", .yes, .no, "also be responsible for institutional operations during the absence of higher-ranking staff", [], (.fact "also be responsible for institutional operations during the absence of higher-ranking staff"), .draft, 19095⟩,
  -- Specialty Impact Device. Any device or munitions authorized by the Commissioner designed to deliver enough energy to cause sufficient discomfort to gain voluntary compliance, mental distraction, or temporary incapacitation.
  ⟨.definition, "Specialty Impact Device", .yes, .no, "Any device or munitions authorized by the Commissioner designed to deliver enough energy to cause sufficient discomfort to gain voluntary compliance, mental distraction, or temporary incapacitation", [], (.fact "Any device or munitions authorized by the Commissioner designed to deliver enough energy to cause sufficient discomfort to gain voluntary compliance, mental distraction, or temporary incapacitation"), .review, 19096⟩,
  -- Spontaneous Use of Force. A spontaneous use of force occurs when there is an immediate need to control or restrain a person for the protection and safety of all concerned.
  ⟨.definition, "Spontaneous Use of Force", (.fact "when there is an immediate need to control or restrain a person for the protection and safety of all concerned"), .no, "A spontaneous use of force occurs", [], (.fact "A spontaneous use of force occurs"), .review, 19097⟩,
  -- Superintendent. The chief executive officer of a Department of Correction institution.
  ⟨.definition, "Superintendent", .yes, .no, "The chief executive officer of a Department of Correction institution", [], (.fact "The chief executive officer of a Department of Correction institution"), .review, 19098⟩,
  -- Team Leader. A staff member, preferably of supervisory rank, assigned to supervise a Cell/Area Extraction team and is responsible for giving all verbal commands to the team and inmate, briefing the team, and deployment of lachrymatory agents.
  ⟨.definition, "Team Leader", .yes, .no, "A staff member, preferably of supervisory rank, assigned to supervise a Cell/Area Extraction team and is responsible for giving all verbal commands to the team and inmate, briefing the team, and deployment of lachrymatory agents", [], (.fact "A staff member, preferably of supervisory rank, assigned to supervise a Cell/Area Extraction team and is responsible for giving all verbal commands to the team and inmate, briefing the team, and deployment of lachrymatory agents"), .review, 19099⟩,
  -- Use of Force Pyramid. A visual training tool used to assist staff in assessing situations to determine perceived circumstances, perceived subject actions, and reasonable officer response(s).
  ⟨.definition, "Use of Force Pyramid", .yes, .no, "A visual training tool used to assist staff in assessing situations to determine perceived circumstances, perceived subject actions, and reasonable officer response(s)", [], (.fact "A visual training tool used to assist staff in assessing situations to determine perceived circumstances, perceived subject actions, and reasonable officer response(s)"), .review, 19100⟩,
  -- The Department shall maintain a Use of Force Pyramid consistent with that used by the Massachusetts Municipal Police Training Committee.
  ⟨.duty, "The Department", .yes, .no, "maintain a Use of Force Pyramid consistent with that used by the Massachusetts Municipal Police Training Committee", [], (.fact "maintain a Use of Force Pyramid consistent with that used by the Massachusetts Municipal Police Training Committee"), .draft, 19101⟩,
  -- Video Operator. A staff member trained in the operation of video recording equipment who is responsible for recording all aspects of a Cell/Area Extraction.
  ⟨.definition, "Video Operator", .yes, .no, "A staff member trained in the operation of video recording equipment who is responsible for recording all aspects of a Cell/Area Extraction", [], (.fact "A staff member trained in the operation of video recording equipment who is responsible for recording all aspects of a Cell/Area Extraction"), .review, 19102⟩
]
def art1223 : Article := ⟨1223,"103 CMR 505.07",((art1223p0 ++ art1223p1) ++ (art1223p2 ++ art1223p3))⟩

-- 103 CMR 505.08 https://www.mass.gov/regulations/103-CMR-50500-use-of-force
def art1224p0 : Array Rule := #[
  -- (1) De-escalation Requirement. It is the Department’s philosophy and practice to train staff to attempt to de-escalate any situation involving conflict where the need for use of force may arise.
  ⟨.permission, "De-escalation Requirement. It is the Department’s philosophy and practice to train staff to attempt to de-escalate any situation involving conflict", (.fact "where the need for use of force"), .no, "arise", [], (.fact "arise"), .review, 19103⟩,
  -- Staff shall attempt to employ de-escalation techniques prior to any use of force.
  ⟨.duty, "Staff", .yes, .no, "attempt to employ de-escalation techniques prior to any use of force", [], (.fact "attempt to employ de-escalation techniques prior to any use of force"), .draft, 19104⟩,
  -- Staff shall only use the amount of reasonable and proportionate force, given the totality of the circumstances, necessary to gain control of an inmate;
  ⟨.duty, "Staff", .yes, .no, "only use the amount of reasonable and proportionate force, given the totality of the circumstances, necessary to gain control of an inmate", [], (.fact "only use the amount of reasonable and proportionate force, given the totality of the circumstances, necessary to gain control of an inmate"), .review, 19105⟩,
  -- protect and ensure the safety of all inmates, staff, and others;
  ⟨.statement, "", .yes, .no, "protect and ensure the safety of all inmates, staff, and others;", [], (.fact "protect and ensure the safety of all inmates, staff, and others;"), .nonoperative, 19106⟩,
  -- prevent significant property damage;
  ⟨.statement, "", .yes, .no, "prevent significant property damage;", [], (.fact "prevent significant property damage;"), .nonoperative, 19107⟩,
  -- and ensure institution safety, security, and good order.
  ⟨.statement, "", .yes, .no, "and ensure institution safety, security, and good order.", [], (.fact "and ensure institution safety, security, and good order."), .nonoperative, 19108⟩,
  -- Force shall never be used as a form of punishment.
  ⟨.duty, "Force", .yes, .no, "never be used as a form of punishment", [], (.fact "never be used as a form of punishment"), .draft, 19109⟩,
  -- Staff shall be trained in methods of de-escalation, and instructed that force may only be used as a last resort.
  ⟨.duty, "Staff", .yes, .no, "be trained in methods of de-escalation, and instructed that force may only be used as a last resort", [], (.fact "be trained in methods of de-escalation, and instructed that force may only be used as a last resort"), .review, 19110⟩,
  -- By using de-escalation techniques, the Department recognizes that safer alternatives to force may be available, which in turn may prevent injuries to staff and inmates.
  ⟨.permission, "By using de-escalation techniques, the Department recognizes", (.fact "that safer alternatives to force"), .no, "be available, which in turn may prevent injuries to staff and inmates", [], (.fact "be available, which in turn may prevent injuries to staff and inmates"), .review, 19111⟩,
  -- (2) Scope. The application of Oleoresin Capsicum (OC) and chemical agents, and use of firearms, electronic control devices, instruments of restraint equipment (when force is used to apply restraints), and canines (when used to physically apprehend, impede, or subdue an inmate) shall constitute a use of force and are therefore subject to 103 CMR 505.00.
  ⟨.construction, "Scope. The application of Oleoresin Capsicum (OC) and chemical agents, and use of firearms, electronic control devices, instruments of restraint equipment ( and canines ( impede, or subdue an inmate)", (.both (.fact "when force is used to apply restraints)") (.both (.fact "when used to physically apprehend") (.fact "subject to 103 CMR 505.00"))), .no, "constitute a use of force and are therefore", [], (.fact "constitute a use of force and are therefore"), .review, 19112⟩,
  -- The Department shall develop internal policies and requirements consistent with 103 CMR 505.00 for the purpose of internal management, establishing administrative procedures, and providing more detailed guidance for employees.
  ⟨.duty, "The Department", .yes, .no, "develop internal policies and requirements consistent with 103 CMR 505.00 for the purpose of internal management, establishing administrative procedures, and providing more detailed guidance for employees", [], (.fact "develop internal policies and requirements consistent with 103 CMR 505.00 for the purpose of internal management, establishing administrative procedures, and providing more detailed guidance for employees"), .review, 19113⟩,
  -- The policies are available to the public upon request.
  ⟨.statement, "", .yes, .no, "The policies are available to the public upon request.", [], (.fact "The policies are available to the public upon request."), .nonoperative, 19114⟩
]
def art1224 : Article := ⟨1224,"103 CMR 505.08",art1224p0⟩

-- 103 CMR 505.09 https://www.mass.gov/regulations/103-CMR-50500-use-of-force
def art1225p0 : Array Rule := #[
  -- (1) Staff shall attempt to use De-Escalation tactics prior to any use of force.
  ⟨.duty, "Staff", .yes, .no, "attempt to use De-Escalation tactics prior to any use of force", [], (.fact "attempt to use De-Escalation tactics prior to any use of force"), .draft, 19115⟩,
  -- Where De- Escalation tactics are unsuccessful or are not possible, an employee may use reasonable and proportionate force in the manner stated in the Use of Force Pyramid, and given the totality of the circumstances, when it is necessary to do the following:
  ⟨.permission, "an employee", (.both (.fact "Where De- Escalation tactics are unsuccessful or are not possible") (.fact "when it is necessary to do the following")), .no, "use reasonable and proportionate force in the manner stated in the Use of Force Pyramid, and given the totality of the circumstances", [], (.fact "use reasonable and proportionate force in the manner stated in the Use of Force Pyramid, and given the totality of the circumstances"), .review, 19116⟩,
  -- (a) prevent an act which could result in death or serious bodily injury to themselves or another person;
  ⟨.statement, "", .yes, .no, "(a) prevent an act which could result in death or serious bodily injury to themselves or another person;", [], (.fact "(a) prevent an act which could result in death or serious bodily injury to themselves or another person;"), .nonoperative, 19117⟩,
  -- (b) defend themselves or another against a physical assault;
  ⟨.statement, "", .yes, .no, "(b) defend themselves or another against a physical assault;", [], (.fact "(b) defend themselves or another against a physical assault;"), .nonoperative, 19118⟩,
  -- (c) prevent or control a riot or disturbance
  ⟨.statement, "", .yes, .no, "(c) prevent or control a riot or disturbance", [], (.fact "(c) prevent or control a riot or disturbance"), .nonoperative, 19119⟩,
  -- (d) prevent an escape or apprehend an escaped inmate;
  ⟨.statement, "", .yes, .no, "(d) prevent an escape or apprehend an escaped inmate;", [], (.fact "(d) prevent an escape or apprehend an escaped inmate;"), .nonoperative, 19120⟩,
  -- (e) preserve the overall order and security of the institution, or preserve the safety of any employee, inmate, or visitor;
  ⟨.statement, "", .yes, .no, "(e) preserve the overall order and security of the institution, or preserve the safety of any employee, inmate, or visitor;", [], (.fact "(e) preserve the overall order and security of the institution, or preserve the safety of any employee, inmate, or visitor;"), .nonoperative, 19121⟩,
  -- (f) prevent significant damage to property;
  ⟨.statement, "", .yes, .no, "(f) prevent significant damage to property;", [], (.fact "(f) prevent significant damage to property;"), .nonoperative, 19122⟩,
  -- (g) conduct a search of an inmate who has refused an employee’s order to submit to said search;
  ⟨.statement, "", .yes, .no, "(g) conduct a search of an inmate who has refused an employee’s order to submit to said search;", [], (.fact "(g) conduct a search of an inmate who has refused an employee’s order to submit to said search;"), .nonoperative, 19123⟩,
  -- or (h) move an inmate who has refused an employee’s order to move.
  ⟨.statement, "", .yes, .no, "or (h) move an inmate who has refused an employee’s order to move.", [], (.fact "or (h) move an inmate who has refused an employee’s order to move."), .nonoperative, 19124⟩,
  -- (2) Whenever possible, any staff member involved in a use of force that results in injury to that staff member, should be removed from the situation as soon as possible, either voluntarily or by the Officer-in-Charge (OIC), Team Leader, or any other supervisory personnel.
  ⟨.procedure, "any staff member involved in a use of force", (.both (.fact "Whenever possible") (.fact "that results in injury to that staff member")), .no, "be removed from the situation as soon as possible, either voluntarily or by the Officer-in-Charge (OIC), Team Leader, or any other supervisory personnel", [], (.fact "be removed from the situation as soon as possible, either voluntarily or by the Officer-in-Charge (OIC), Team Leader, or any other supervisory personnel"), .review, 19125⟩,
  -- (3) Where feasible, any spontaneous Use of Force will be videotaped.
  ⟨.procedure, "any spontaneous Use of Force", (.fact "Where feasible"), .no, "be videotaped", [], (.fact "be videotaped"), .review, 19126⟩
]
def art1225 : Article := ⟨1225,"103 CMR 505.09",art1225p0⟩

-- 103 CMR 505.10 https://www.mass.gov/regulations/103-CMR-50500-use-of-force
def art1226p0 : Array Rule := #[
  -- Any staff person who reasonably believes they are observing another staff member using excessive force has a duty to intervene to the extent possible to stop the use of excessive force.
  ⟨.statement, "", .yes, .no, "Any staff person who reasonably believes they are observing another staff member using excessive force has a duty to intervene to the extent possible to stop the use of excessive force.", [], (.fact "Any staff person who reasonably believes they are observing another staff member using excessive force has a duty to intervene to the extent possible to stop the use of excessive force."), .nonoperative, 19127⟩,
  -- The level of such intervention shall be dependent on the totality of the circumstances known to the staff member observing excessive force.
  ⟨.duty, "The level of such intervention", .yes, .no, "be dependent on the totality of the circumstances known to the staff member observing excessive force", [], (.fact "be dependent on the totality of the circumstances known to the staff member observing excessive force"), .review, 19128⟩
]
def art1226 : Article := ⟨1226,"103 CMR 505.10",art1226p0⟩

-- 103 CMR 505.11 https://www.mass.gov/regulations/103-CMR-50500-use-of-force
def art1227p0 : Array Rule := #[
  -- (1) Prior to a Planned Use of Force, staff shall use all available means to find an alternative to a use of force in order to gain the inmate’s voluntary compliance to a lawful order.
  ⟨.duty, "Prior to a Planned Use of Force, staff", .yes, .no, "use all available means to find an alternative to a use of force in order to gain the inmate’s voluntary compliance to a lawful order", [], (.fact "use all available means to find an alternative to a use of force in order to gain the inmate’s voluntary compliance to a lawful order"), .review, 19129⟩,
  -- (2) Prior to a Planned Use of Force, the Superintendent/designee shall ensure that an Impartial Staff Member speaks with the inmate in an attempt to achieve voluntary compliance and avoid the use of force.
  ⟨.duty, "Prior to a Planned Use of Force, the Superintendent/designee", .yes, .no, "ensure that an Impartial Staff Member speaks with the inmate in an attempt to achieve voluntary compliance and avoid the use of force", [], (.fact "ensure that an Impartial Staff Member speaks with the inmate in an attempt to achieve voluntary compliance and avoid the use of force"), .review, 19130⟩,
  -- Whenever possible, this staff member shall be someone who was not involved in the situation with the inmate with the goal of de-escalating the situation without using force.
  ⟨.duty, "this staff member", (.fact "Whenever possible"), .no, "be someone who was not involved in the situation with the inmate with the goal of de-escalating the situation without using force", [], (.fact "be someone who was not involved in the situation with the inmate with the goal of de-escalating the situation without using force"), .review, 19131⟩,
  -- (3) A Planned Use of Force should only be conducted when the Shift Commander has assembled and outfitted the designated Cell/Area Extraction Team and developed and communicated a strategy for the Cell/Area Extraction, assigned a Team Leader, and ensured that a Qualified Health Care Professional is present.
  ⟨.procedure, "A Planned Use of Force", (.fact "when the Shift Commander has assembled and outfitted the designated Cell/Area Extraction Team and developed and communicated a strategy for the Cell/Area Extraction, assigned a Team Leader, and ensured that a Qualified Health Care Professional is present"), .no, "only be conducted", [], (.fact "only be conducted"), .review, 19132⟩,
  -- (4) The Team Leader shall communicate the appropriate course of action for the Cell/Area Extraction to the Team.
  ⟨.duty, "The Team Leader", .yes, .no, "communicate the appropriate course of action for the Cell/Area Extraction to the Team", [], (.fact "communicate the appropriate course of action for the Cell/Area Extraction to the Team"), .draft, 19133⟩,
  -- Procedures shall be developed to ensure that the briefing of all team members is video recorded.
  ⟨.duty, "Procedures", .yes, .no, "be developed to ensure that the briefing of all team members is video recorded", [], (.fact "be developed to ensure that the briefing of all team members is video recorded"), .review, 19134⟩,
  -- (5) All planned Cell/Area Extractions shall be video recorded.
  ⟨.duty, "All planned Cell/Area Extractions", .yes, .no, "be video recorded", [], (.fact "be video recorded"), .review, 19135⟩
]
def art1227 : Article := ⟨1227,"103 CMR 505.11",art1227p0⟩

-- 103 CMR 505.12 https://www.mass.gov/regulations/103-CMR-50500-use-of-force
def art1228p0 : Array Rule := #[
  -- In a Planned Use of Force situation involving an inmate who is on Therapeutic Supervision, or who is in a specialized unit for inmates with mental health needs, such as the Secure Treatment Program or Behavioral Management Unit, the Superintendent/designee shall ensure that a Qualified Mental Health Professional (QMHP) or an Impartial Staff Member if a QMHP is not available, and it is deemed safe to do so, speaks with the inmate prior to a Cell/Area Extraction in an attempt to achieve voluntary compliance and avoid the use of force.
  ⟨.duty, "In a Planned Use of Force situation involving an inmate", (.both (.fact "if a QMHP is not available, and it is deemed safe to do so, speaks with the inmate prior to a Cell/Area Extraction in an attempt to achieve voluntary compliance and avoid the use of force") (.fact "who is on Therapeutic Supervision, or who is in a specialized unit for inmates with mental health needs, such as the Secure Treatment Program or Behavioral Management Unit, the Superintendent/designee")), .no, "ensure that a Qualified Mental Health Professional (QMHP) or an Impartial Staff Member", [], (.fact "ensure that a Qualified Mental Health Professional (QMHP) or an Impartial Staff Member"), .review, 19136⟩,
  -- The goal is de-escalation of the situation without using force.
  ⟨.statement, "", .yes, .no, "The goal is de-escalation of the situation without using force.", [], (.fact "The goal is de-escalation of the situation without using force."), .nonoperative, 19137⟩
]
def art1228 : Article := ⟨1228,"103 CMR 505.12",art1228p0⟩

-- 103 CMR 505.13 https://www.mass.gov/regulations/103-CMR-50500-use-of-force
def art1229p0 : Array Rule := #[
  -- (1) A staff person shall not use or permit the use of excessive force.
  ⟨.ban, "A staff person", .yes, .no, "use or permit the use of excessive force", [], (.fact "use or permit the use of excessive force"), .review, 19138⟩,
  -- (2) A staff person shall not use or permit the use of force as inmate punishment or discipline.
  ⟨.ban, "A staff person", .yes, .no, "use or permit the use of force as inmate punishment or discipline", [], (.fact "use or permit the use of force as inmate punishment or discipline"), .review, 19139⟩,
  -- (3) Any staff person who observes excessive force shall submit a comprehensive incident report which sets forth their observations and the nature of their intervention to the supervisor or Shift Commander using the fastest means available.
  ⟨.duty, "Any staff person", (.fact "who observes excessive force"), .no, "submit a comprehensive incident report which sets forth their observations and the nature of their intervention to the supervisor or Shift Commander using the fastest means available", [], (.fact "submit a comprehensive incident report which sets forth their observations and the nature of their intervention to the supervisor or Shift Commander using the fastest means available"), .review, 19140⟩,
  -- Such report shall be consistent with the requirements of 103 CMR 505.17.
  ⟨.duty, "Such report", .yes, .no, "be consistent with the requirements of 103 CMR 505.17", [], (.fact "be consistent with the requirements of 103 CMR 505.17"), .review, 19141⟩,
  -- (4) A failure to comply with the following requirements shall be considered excessive force:
  ⟨.construction, "A failure to comply with the following requirements", .yes, .no, "be considered excessive force", [], (.fact "be considered excessive force"), .review, 19142⟩,
  -- (a) Staff members shall not use their body weight for longer than necessary to gain control of and/or restrain the inmate in situations involving an unrestrained inmate who is resisting efforts of staff members to gain control.
  ⟨.ban, "Staff members", .yes, .no, "use their body weight for longer than necessary to gain control of and/or restrain the inmate in situations involving an unrestrained inmate who is resisting efforts of staff members to gain control", [], (.fact "use their body weight for longer than necessary to gain control of and/or restrain the inmate in situations involving an unrestrained inmate who is resisting efforts of staff members to gain control"), .review, 19143⟩,
  -- (b) Staff members shall never sit or put their body weight on an inmate’s back, chest, or abdomen once an inmate is secured in restraints.
  ⟨.duty, "Staff members", .yes, .no, "never sit or put their body weight on an inmate’s back, chest, or abdomen once an inmate is secured in restraints", [], (.fact "never sit or put their body weight on an inmate’s back, chest, or abdomen once an inmate is secured in restraints"), .review, 19144⟩,
  -- (c) Staff members shall never connect handcuffs to leg restraints.
  ⟨.duty, "Staff members", .yes, .no, "never connect handcuffs to leg restraints", [], (.fact "never connect handcuffs to leg restraints"), .draft, 19145⟩,
  -- (d) Staff members shall not intentionally sit, kneel, or stand on an inmate’s chest or spine, and shall not force an inmate to lie on their stomach except when necessary to gain, regain, or maintain control of an inmate and apply restraints.
  ⟨.ban, "Staff members", .yes, (.fact "except when necessary to gain, regain, or maintain control of an inmate and apply restraints"), "intentionally sit, kneel, or stand on an inmate’s chest or spine, and shall not force an inmate to lie on their stomach", [], (.fact "intentionally sit, kneel, or stand on an inmate’s chest or spine, and shall not force an inmate to lie on their stomach"), .review, 19146⟩,
  -- Staff members shall not intentionally sit, kneel, or stand on an inmate’s neck or head.
  ⟨.ban, "Staff members", .yes, .no, "intentionally sit, kneel, or stand on an inmate’s neck or head", [], (.fact "intentionally sit, kneel, or stand on an inmate’s neck or head"), .review, 19147⟩,
  -- (5) Lethal Force shall never be used except to prevent imminent death or serious bodily injury to any person.
  ⟨.duty, "Lethal Force", .yes, (.fact "except to prevent imminent death or serious bodily injury to any person"), "never be used", [], (.fact "never be used"), .review, 19148⟩
]
def art1229 : Article := ⟨1229,"103 CMR 505.13",art1229p0⟩

-- 103 CMR 505.14 https://www.mass.gov/regulations/103-CMR-50500-use-of-force
def art1230p0 : Array Rule := #[
  -- Devices, Batons, and Electronic Control Devices
  ⟨.statement, "", .yes, .no, "Devices, Batons, and Electronic Control Devices", [], (.fact "Devices, Batons, and Electronic Control Devices"), .nonoperative, 19149⟩,
  -- (1) The Department shall maintain a public policy, consistent with 103 CMR 505.00, containing the requirements governing the use of OC, Chemical Agents, Specialty Impact Devices, Distraction Devices, Batons, and ECDs, titled 103 DOC 509, Chemical Agents, Specialty Impact Munitions/Distraction Devices, Batons, and ECDs.
  ⟨.duty, "The Department", .yes, .no, "maintain a public policy, consistent with 103 CMR 505.00, containing the requirements governing the use of OC, Chemical Agents, Specialty Impact Devices, Distraction Devices, Batons, and ECDs, titled 103 DOC 509, Chemical Agents, Specialty Impact Munitions/Distraction Devices, Batons, and ECDs", [], (.fact "maintain a public policy, consistent with 103 CMR 505.00, containing the requirements governing the use of OC, Chemical Agents, Specialty Impact Devices, Distraction Devices, Batons, and ECDs, titled 103 DOC 509, Chemical Agents, Specialty Impact Munitions/Distraction Devices, Batons, and ECDs"), .review, 19150⟩,
  -- (2) The successful application of OC, Chemical Agents, Specialty Impact Munitions, Batons, or ECDs shall be considered a use of force and the reporting requirements of 103 CMR 505.18 shall be followed.
  ⟨.construction, "The successful application of OC, Chemical Agents, Specialty Impact Munitions, Batons, or ECDs", .yes, .no, "be considered a use of force and the reporting requirements of 103 CMR 505.18 shall be followed", [], (.fact "be considered a use of force and the reporting requirements of 103 CMR 505.18 shall be followed"), .review, 19151⟩,
  -- Only OC, Chemical Agents, Specialty Impact Munitions, Distraction Devices, Batons, and ECDs approved by the Commissioner and issued by the Department shall be used.
  ⟨.duty, "Only OC, Chemical Agents, Specialty Impact Munitions, Distraction Devices, Batons, and ECDs approved by the Commissioner and issued by the Department", .yes, .no, "be used", [], (.fact "be used"), .review, 19152⟩,
  -- (3) Specialty Impact Munitions, Distraction Devices, Batons, and ECDs shall not be used as a prod;
  ⟨.ban, "Specialty Impact Munitions, Distraction Devices, Batons, and ECDs", .yes, .no, "be used as a prod", [], (.fact "be used as a prod"), .review, 19153⟩,
  -- to rouse an unconscious, impaired, or intoxicated inmate;
  ⟨.statement, "", .yes, .no, "to rouse an unconscious, impaired, or intoxicated inmate;", [], (.fact "to rouse an unconscious, impaired, or intoxicated inmate;"), .nonoperative, 19154⟩,
  -- against any inmate using passive resistance when there is no immediate threat of bodily harm;
  ⟨.statement, "", .yes, .no, "against any inmate using passive resistance when there is no immediate threat of bodily harm;", [], (.fact "against any inmate using passive resistance when there is no immediate threat of bodily harm;"), .nonoperative, 19155⟩,
  -- or to enforce an order after an inmate has been immobilized or a threat has been neutralized.
  ⟨.statement, "", .yes, .no, "or to enforce an order after an inmate has been immobilized or a threat has been neutralized.", [], (.fact "or to enforce an order after an inmate has been immobilized or a threat has been neutralized."), .nonoperative, 19156⟩
]
def art1230 : Article := ⟨1230,"103 CMR 505.14",art1230p0⟩

-- 103 CMR 505.15 https://www.mass.gov/regulations/103-CMR-50500-use-of-force
def art1231p0 : Array Rule := #[
  -- (1) The Department shall maintain a public policy, consistent with 103 CMR 505.00, containing the requirements governing the use of Instruments of Restraint, titled 103 DOC 520, Instruments of Restraint.
  ⟨.duty, "The Department", .yes, .no, "maintain a public policy, consistent with 103 CMR 505.00, containing the requirements governing the use of Instruments of Restraint, titled 103 DOC 520, Instruments of Restraint", [], (.fact "maintain a public policy, consistent with 103 CMR 505.00, containing the requirements governing the use of Instruments of Restraint, titled 103 DOC 520, Instruments of Restraint"), .review, 19157⟩,
  -- (2) The use of Instruments of Restraint shall only be considered a use of force when force is required by an employee to apply said restraints, in which case the reporting requirements of 103 CMR 505.18 shall apply.
  ⟨.duty, "The use of Instruments of Restraint", (.fact "when force is required by an employee to apply said restraints, in which case the reporting requirements of 103 CMR 505.18 shall apply"), .no, "only be considered a use of force", [], (.fact "only be considered a use of force"), .review, 19158⟩,
  -- (3) The use of instruments of restraint may only be used to control an inmate who presents an immediate risk of self-injury or injury to others, to prevent serious property damage, or when necessary, as a security precaution, or during transfer or transport.
  ⟨.permission, "The use of instruments of restraint", (.fact "when necessary, as a security precaution, or during transfer or transport"), .no, "only be used to control an inmate who presents an immediate risk of self-injury or injury to others, to prevent serious property damage, or", [], (.fact "only be used to control an inmate who presents an immediate risk of self-injury or injury to others, to prevent serious property damage, or"), .review, 19159⟩,
  -- (4) The use of Instruments of Restraint shall not be used as a form of punishment or retaliation and an inmate should not be restrained in any manner that causes unnecessary physical pain or extreme discomfort, or that restricts the inmate’s blood circulation or obstructs the inmate’s breathing or airways.
  ⟨.ban, "The use of Instruments of Restraint", .yes, .no, "be used as a form of punishment or retaliation and an inmate should not be restrained in any manner that causes unnecessary physical pain or extreme discomfort, or that restricts the inmate’s blood circulation or obstructs the inmate’s breathing or airways", [], (.fact "be used as a form of punishment or retaliation and an inmate should not be restrained in any manner that causes unnecessary physical pain or extreme discomfort, or that restricts the inmate’s blood circulation or obstructs the inmate’s breathing or airways"), .review, 19160⟩,
  -- Inmates should not be hog-tied or restrained in a fetal or prone position.
  ⟨.procedure, "Inmates", .yes, .no, "be hog-tied or restrained in a fetal or prone position", [], (.fact "be hog-tied or restrained in a fetal or prone position"), .review, 19161⟩,
  -- (5) The manner and method of restraint shall take account of the known special needs of inmates who have physical or mental disabilities, and of inmates who are under the age of eighteen or are geriatric, as well as the limitations of pregnant inmates or those who have recently given birth, consistent with M.G.L. c. 127, § 118.
  ⟨.duty, "The manner and method of restraint", .yes, .no, "take account of the known special needs of inmates who have physical or mental disabilities, and of inmates who are under the age of eighteen or are geriatric, as well as the limitations of pregnant inmates or those who have recently given birth, consistent with M.G.L. c. 127, § 118", [], (.fact "take account of the known special needs of inmates who have physical or mental disabilities, and of inmates who are under the age of eighteen or are geriatric, as well as the limitations of pregnant inmates or those who have recently given birth, consistent with M.G.L. c. 127, § 118"), .review, 19162⟩,
  -- (6) Only Instruments of Restraint approved by the Commissioner and issued by the Department shall be used.
  ⟨.duty, "Only Instruments of Restraint approved by the Commissioner and issued by the Department", .yes, .no, "be used", [], (.fact "be used"), .review, 19163⟩
]
def art1231 : Article := ⟨1231,"103 CMR 505.15",art1231p0⟩

-- 103 CMR 505.16 https://www.mass.gov/regulations/103-CMR-50500-use-of-force
def art1232p0 : Array Rule := #[
  -- (1) The Department shall maintain a public policy, consistent with 103 CMR 505.00, containing the requirements governing the use of Firearms, titled 103 DOC 508, Firearms.
  ⟨.duty, "The Department", .yes, .no, "maintain a public policy, consistent with 103 CMR 505.00, containing the requirements governing the use of Firearms, titled 103 DOC 508, Firearms", [], (.fact "maintain a public policy, consistent with 103 CMR 505.00, containing the requirements governing the use of Firearms, titled 103 DOC 508, Firearms"), .review, 19164⟩,
  -- (2) The use of a Firearm shall be considered a use of Lethal Force and the reporting requirements of 103 CMR 505.17 shall be followed.
  ⟨.construction, "The use of a Firearm", .yes, .no, "be considered a use of Lethal Force and the reporting requirements of 103 CMR 505.17 shall be followed", [], (.fact "be considered a use of Lethal Force and the reporting requirements of 103 CMR 505.17 shall be followed"), .review, 19165⟩,
  -- Only Firearms approved by the Commissioner and issued by the Department shall be used.
  ⟨.duty, "Only Firearms approved by the Commissioner and issued by the Department", .yes, .no, "be used", [], (.fact "be used"), .review, 19166⟩,
  -- (3) An employee qualified to use a Firearm may use a Firearm only when all other means have been attempted or it is reasonable to believe that they would be ineffective, and only under the limited circumstances specified in the Department’s policy governing use of Firearms.
  ⟨.permission, "An employee qualified to use a Firearm", (.fact "when all other means have been attempted or it is reasonable to believe that they would be ineffective, and only under the limited circumstances specified in the Department’s policy governing use of Firearms"), .no, "use a Firearm only", [], (.fact "use a Firearm only"), .review, 19167⟩,
  -- (4) Firearms shall not be used without the prior authorization of the Commissioner, or a designee;
  ⟨.ban, "Firearms", .yes, .no, "be used without the prior authorization of the Commissioner, or a designee", [], (.fact "be used without the prior authorization of the Commissioner, or a designee"), .review, 19168⟩,
  -- the Superintendent, or a designee;
  ⟨.statement, "", .yes, .no, "the Superintendent, or a designee;", [], (.fact "the Superintendent, or a designee;"), .nonoperative, 19169⟩,
  -- the Division Head, or a designee; unless an emergency exists requiring the immediate use of Firearms.
  ⟨.statement, "", .yes, .no, "the Division Head, or a designee; unless an emergency exists requiring the immediate use of Firearms.", [], (.fact "the Division Head, or a designee; unless an emergency exists requiring the immediate use of Firearms."), .nonoperative, 19170⟩,
  -- (5) Anyone who is injured because of the discharge of a Firearm shall receive immediate medical care.
  ⟨.duty, "Anyone", (.fact "who is injured because of the discharge of a Firearm"), .no, "receive immediate medical care", [], (.fact "receive immediate medical care"), .review, 19171⟩,
  -- Such care shall be documented.
  ⟨.duty, "Such care", .yes, .no, "be documented", [], (.fact "be documented"), .review, 19172⟩
]
def art1232 : Article := ⟨1232,"103 CMR 505.16",art1232p0⟩

-- 103 CMR 505.17 https://www.mass.gov/regulations/103-CMR-50500-use-of-force
def art1233p0 : Array Rule := #[
  -- (1) The Department shall maintain a public policy, consistent with 103 CMR 505.00, containing the requirements governing the use of K-9 Units, titled 103 DOC 558, K-9 Units.
  ⟨.duty, "The Department", .yes, .no, "maintain a public policy, consistent with 103 CMR 505.00, containing the requirements governing the use of K-9 Units, titled 103 DOC 558, K-9 Units", [], (.fact "maintain a public policy, consistent with 103 CMR 505.00, containing the requirements governing the use of K-9 Units, titled 103 DOC 558, K-9 Units"), .review, 19173⟩,
  -- (2) The Department utilizes specially trained canines, working with trained K-9 officers who are subject to the supervision of the K-9 Unit Commander.
  ⟨.scope, "The Department utilizes specially trained canines, working with trained K-9 officers", (.fact "who"), .no, "the supervision of the K-9 Unit Commander", [], (.fact "the supervision of the K-9 Unit Commander"), .review, 19174⟩,
  -- There are several K-9 Units and, with the exception of the K-9 Patrol Unit, they are used for contraband detection.
  ⟨.statement, "", .yes, .no, "There are several K-9 Units and, with the exception of the K-9 Patrol Unit, they are used for contraband detection.", [], (.fact "There are several K-9 Units and, with the exception of the K-9 Patrol Unit, they are used for contraband detection."), .nonoperative, 19175⟩,
  -- The use of canines is governed by the Department’s K-9 policy.
  ⟨.scope, "The use of canines", .yes, .no, "the Department’s K-9 policy", [], (.fact "the Department’s K-9 policy"), .review, 19176⟩,
  -- (3) Canines, when used to physically apprehend, impede, or subdue an inmate, shall constitute a use of force.
  ⟨.construction, "Canines, impede, or subdue an inmate", (.fact "when used to physically apprehend"), .no, "constitute a use of force", [], (.fact "constitute a use of force"), .review, 19177⟩,
  -- (4) The K-9 Patrol Unit shall not enter a correctional institution without prior permission from the Commissioner and may only be used in order to regain control during a major disorder.
  ⟨.ban, "The K-9 Patrol Unit", .yes, .no, "enter a correctional institution without prior permission from the Commissioner and may only be used in order to regain control during a major disorder", [], (.fact "enter a correctional institution without prior permission from the Commissioner and may only be used in order to regain control during a major disorder"), .review, 19178⟩,
  -- The Commissioner’s permission shall not preclude an inmate from filing a complaint alleging excessive force, which shall be investigated by the Professional Standards Unit under 505.21(3).
  ⟨.ban, "The Commissioner’s permission", .yes, .no, "preclude an inmate from filing a complaint alleging excessive force, which shall be investigated by the Professional Standards Unit under 505.21(3)", [], (.fact "preclude an inmate from filing a complaint alleging excessive force, which shall be investigated by the Professional Standards Unit under 505.21(3)"), .review, 19179⟩,
  -- (5) Only K-9 Units approved by the Commissioner shall be used within any correctional institution.
  ⟨.duty, "Only K-9 Units approved by the Commissioner", .yes, .no, "be used within any correctional institution", [], (.fact "be used within any correctional institution"), .review, 19180⟩
]
def art1233 : Article := ⟨1233,"103 CMR 505.17",art1233p0⟩

-- 103 CMR 505.18 https://www.mass.gov/regulations/103-CMR-50500-use-of-force
def art1234p0 : Array Rule := #[
  -- (1) After an employee uses force, the Superintendent/designee, or the Division Head/designee shall be notified immediately.
  ⟨.duty, "the Superintendent/designee, or the Division Head/designee", (.fact "After an employee uses force"), .no, "be notified immediately", [], (.fact "be notified immediately"), .review, 19181⟩,
  -- In addition, the employee and any witnesses shall submit a comprehensive written report to the Superintendent or the Division Head, as soon as possible, and in no event later than the end of the employee’s tour of duty, unless otherwise authorized by the Superintendent/designee or Division Head/designee.
  ⟨.duty, "In addition, the employee and any witnesses", .yes, (.fact "unless otherwise authorized by the Superintendent/designee or Division Head/designee"), "submit a comprehensive written report to the Superintendent or the Division Head, as soon as possible, and in no event later than the end of the employee’s tour of duty", [], (.fact "submit a comprehensive written report to the Superintendent or the Division Head, as soon as possible, and in no event later than the end of the employee’s tour of duty"), .review, 19182⟩,
  -- Such authorization shall be documented in the Superintendent’s/Division Head’s Cover Letter.
  ⟨.duty, "Such authorization", .yes, .no, "be documented in the Superintendent’s/Division Head’s Cover Letter", [], (.fact "be documented in the Superintendent’s/Division Head’s Cover Letter"), .review, 19183⟩,
  -- The report shall include the following:
  ⟨.inclusion, "The report", .yes, .no, "the following", [], (.fact "the following"), .review, 19184⟩,
  -- (a) An accounting of the events leading up to the use of force;
  ⟨.statement, "", .yes, .no, "(a) An accounting of the events leading up to the use of force;", [], (.fact "(a) An accounting of the events leading up to the use of force;"), .nonoperative, 19185⟩,
  -- (b) The threat perceived by the reporting officer and the need for force as the appropriate response to the perceived threat;
  ⟨.statement, "", .yes, .no, "(b) The threat perceived by the reporting officer and the need for force as the appropriate response to the perceived threat;", [], (.fact "(b) The threat perceived by the reporting officer and the need for force as the appropriate response to the perceived threat;"), .nonoperative, 19186⟩,
  -- (c) A precise description of the type of force used, amount of force used, and how force was used;
  ⟨.statement, "", .yes, .no, "(c) A precise description of the type of force used, amount of force used, and how force was used;", [], (.fact "(c) A precise description of the type of force used, amount of force used, and how force was used;"), .nonoperative, 19187⟩,
  -- (d) A precise description of any de-escalation technique(s) utilized, and efforts made to temper the severity of the forceful response;
  ⟨.statement, "", .yes, .no, "(d) A precise description of any de-escalation technique(s) utilized, and efforts made to temper the severity of the forceful response;", [], (.fact "(d) A precise description of any de-escalation technique(s) utilized, and efforts made to temper the severity of the forceful response;"), .nonoperative, 19188⟩,
  -- (e) A description of the injuries suffered, if any, and the treatment given, if known, along with attached photographs, if any;
  ⟨.statement, "", .yes, .no, "(e) A description of the injuries suffered, if any, and the treatment given, if known, along with attached photographs, if any;", [], (.fact "(e) A description of the injuries suffered, if any, and the treatment given, if known, along with attached photographs, if any;"), .nonoperative, 19189⟩,
  -- (f) An assessment of the severity of the security problem at issue when force was used;
  ⟨.statement, "", .yes, .no, "(f) An assessment of the severity of the security problem at issue when force was used;", [], (.fact "(f) An assessment of the severity of the security problem at issue when force was used;"), .nonoperative, 19190⟩,
  -- (g) A description of the inmate’s actions that are interpreted by the staff member as resistance;
  ⟨.statement, "", .yes, .no, "(g) A description of the inmate’s actions that are interpreted by the staff member as resistance;", [], (.fact "(g) A description of the inmate’s actions that are interpreted by the staff member as resistance;"), .nonoperative, 19191⟩,
  -- and (h) A list of all participants and witnesses involved in the incident known to the reporting officer.
  ⟨.statement, "", .yes, .no, "and (h) A list of all participants and witnesses involved in the incident known to the reporting officer.", [], (.fact "and (h) A list of all participants and witnesses involved in the incident known to the reporting officer."), .nonoperative, 19192⟩,
  -- The designee for the Superintendent for the purposes of 103 CMR 505.17 shall be either a Deputy Superintendent or the Director of Security.
  ⟨.duty, "The designee for the Superintendent for the purposes of 103 CMR 505.17", .yes, .no, "be either a Deputy Superintendent or the Director of Security", [], (.fact "be either a Deputy Superintendent or the Director of Security"), .review, 19193⟩,
  -- The designee for the Division Head shall be a Deputy Director or Captain.
  ⟨.construction, "The designee for the Division Head", .yes, .no, "be a Deputy Director or Captain", [], (.fact "be a Deputy Director or Captain"), .review, 19194⟩,
  -- (2) Once all use/assisted/witness use of force reports have been reviewed and signed-off on by the Shift Commander, which shall be within five business days of the incident, staff shall have the opportunity to review available video recording(s) associated with the use of force.
  ⟨.duty, "Once all use/assisted/witness use of force reports have been reviewed and signed-off on by the Shift Commander", (.fact "which"), .no, "be within five business days of the incident, staff shall have the opportunity to review available video recording(s) associated with the use of force", [⟨"within five business days",.le,5,1,"business day"⟩], (.fact "be within five business days of the incident, staff shall have the opportunity to review available video recording(s) associated with the use of force"), .review, 19195⟩,
  -- The reports authored before video recording review shall never be re-opened under any circumstances.
  ⟨.duty, "The reports authored before video recording review", .yes, .no, "never be re-opened under any circumstances", [], (.fact "never be re-opened under any circumstances"), .draft, 19196⟩,
  -- Staff who wish to clarify or provide additional information shall do so via an addendum to their original incident report.
  ⟨.duty, "Staff", (.fact "who wish to clarify or provide additional information"), .no, "do so via an addendum to their original incident report", [], (.fact "do so via an addendum to their original incident report"), .review, 19197⟩,
  -- (3) All reports relating to a use of force, including witness reports, as well as any corresponding audio and video recording(s), shall be reviewed by the Superintendent/designee or Division Head/designee within five business days following receipt, absent exigent circumstances.
  ⟨.duty, "All reports relating to a use of force, including witness reports, as well as any corresponding audio and video recording(s)", .yes, .no, "be reviewed by the Superintendent/designee or Division Head/designee within five business days following receipt, absent exigent circumstances", [⟨"within five business days",.le,5,1,"business day"⟩], (.fact "be reviewed by the Superintendent/designee or Division Head/designee within five business days following receipt, absent exigent circumstances"), .review, 19198⟩,
  -- Any exigent circumstances shall be documented in the Superintendent’s/Division Head’s Cover Letter.
  ⟨.duty, "Any exigent circumstances", .yes, .no, "be documented in the Superintendent’s/Division Head’s Cover Letter", [], (.fact "be documented in the Superintendent’s/Division Head’s Cover Letter"), .review, 19199⟩,
  -- The designee for the Superintendent for the purposes of 103 CMR 505.17 shall be either a Deputy Superintendent or Director of Security.
  ⟨.duty, "The designee for the Superintendent for the purposes of 103 CMR 505.17", .yes, .no, "be either a Deputy Superintendent or Director of Security", [], (.fact "be either a Deputy Superintendent or Director of Security"), .review, 19200⟩,
  -- The designee for the Division Head shall be a Deputy Director or Captain.
  ⟨.construction, "The designee for the Division Head", .yes, .no, "be a Deputy Director or Captain", [], (.fact "be a Deputy Director or Captain"), .review, 19201⟩,
  -- The Superintendent may utilize an additional ten days to obtain further information and to review any other materials which have been completed after the submission of the reports by the Shift Commander to the Superintendent.
  ⟨.permission, "The Superintendent", .yes, .no, "utilize an additional ten days to obtain further information and to review any other materials which have been completed after the submission of the reports by the Shift Commander to the Superintendent", [], (.fact "utilize an additional ten days to obtain further information and to review any other materials which have been completed after the submission of the reports by the Shift Commander to the Superintendent"), .review, 19202⟩
]
def art1234 : Article := ⟨1234,"103 CMR 505.18",art1234p0⟩

-- 103 CMR 505.19 https://www.mass.gov/regulations/103-CMR-50500-use-of-force
def art1235p0 : Array Rule := #[
  -- (1) The Use of Force Package, which shall be compiled by the Superintendent or designee, must be completed and forwarded to the Special Operations Division (SOD) within 20 business days of the date of the incident.
  ⟨.duty, "The Use of Force Package", (.fact "which"), .no, "be compiled by the Superintendent or designee, must be completed and forwarded to the Special Operations Division (SOD) within 20 business days of the date of the incident", [⟨"within 20 business days",.le,20,1,"business day"⟩], (.fact "be compiled by the Superintendent or designee, must be completed and forwarded to the Special Operations Division (SOD) within 20 business days of the date of the incident"), .review, 19203⟩,
  -- In addition, an electronic notification shall be sent to the Professional Standards Unit.
  ⟨.duty, "In addition, an electronic notification", .yes, .no, "be sent to the Professional Standards Unit", [], (.fact "be sent to the Professional Standards Unit"), .review, 19204⟩,
  -- The Use of Force Package shall include:
  ⟨.inclusion, "The Use of Force Package", .yes, .no, "The Use of Force Package shall include:", [], (.fact "The Use of Force Package shall include:"), .review, 19205⟩,
  -- (a) A Cover Letter authored by the Shift Commander;
  ⟨.scope, "A", .yes, .no, "Letter authored by the Shift Commander", [], (.fact "Letter authored by the Shift Commander"), .review, 19206⟩,
  -- (b) A Cover Letter authored by the Superintendent or Division Head, or in their absence a designee (designee for the purpose of 103 CMR 505.18 shall be a Deputy Superintendent or Deputy Director);
  ⟨.construction, "A Cover Letter authored by the Superintendent or Division Head, or in their absence a designee (designee for the purpose of 103 CMR 505.18", .yes, .no, "be a Deputy Superintendent or Deputy Director)", [], (.fact "be a Deputy Superintendent or Deputy Director)"), .review, 19207⟩,
  -- (c) The completed Electronic Summary Reporting Form from the Use of Force Database;
  ⟨.statement, "", .yes, .no, "(c) The completed Electronic Summary Reporting Form from the Use of Force Database;", [], (.fact "(c) The completed Electronic Summary Reporting Form from the Use of Force Database;"), .nonoperative, 19208⟩,
  -- (d) All relevant employee incident reports reviewed by the Shift Commander;
  ⟨.statement, "", .yes, .no, "(d) All relevant employee incident reports reviewed by the Shift Commander;", [], (.fact "(d) All relevant employee incident reports reviewed by the Shift Commander;"), .nonoperative, 19209⟩,
  -- (e) Video recording(s) (if available), necessary to assist with determining the reasonableness of a use of force, which may include video recording(s) before, and/or during a use of force;
  ⟨.permission, "Video recording(s) ( necessary to assist with determining the reasonableness of a use of force", (.both (.fact "if available)") (.fact "which")), .no, "include video recording(s) before, and/or during a use of force", [], (.fact "include video recording(s) before, and/or during a use of force"), .review, 19210⟩,
  -- (f) Photographs (if available); and
  ⟨.statement, "", .yes, .no, "(f) Photographs (if available); and", [], (.fact "(f) Photographs (if available); and"), .nonoperative, 19211⟩,
  -- (g) Any additional documentation the Superintendent or Division Head determines is necessary for a complete review of the incident.
  ⟨.statement, "", .yes, .no, "(g) Any additional documentation the Superintendent or Division Head determines is necessary for a complete review of the incident.", [], (.fact "(g) Any additional documentation the Superintendent or Division Head determines is necessary for a complete review of the incident."), .nonoperative, 19212⟩,
  -- (2) The Shift Commander’s Cover Letter shall include the following:
  ⟨.inclusion, "The Shift Commander’s Cover Letter", .yes, .no, "the following", [], (.fact "the following"), .review, 19213⟩,
  -- (a) The date, time, location, inmate(s), and employee(s) involved (using or witnessing) in the use of force;
  ⟨.statement, "", .yes, .no, "(a) The date, time, location, inmate(s), and employee(s) involved (using or witnessing) in the use of force;", [], (.fact "(a) The date, time, location, inmate(s), and employee(s) involved (using or witnessing) in the use of force;"), .nonoperative, 19214⟩,
  -- (b) A brief synopsis of the incident, as summarized through employee written reports, video recording(s) (when available), and photographs (when available);
  ⟨.statement, "", .yes, .no, "(b) A brief synopsis of the incident, as summarized through employee written reports, video recording(s) (when available), and photographs (when available);", [], (.fact "(b) A brief synopsis of the incident, as summarized through employee written reports, video recording(s) (when available), and photographs (when available);"), .nonoperative, 19215⟩,
  -- (c) Injuries to inmates (if any) and treatment provided/refused;
  ⟨.statement, "", .yes, .no, "(c) Injuries to inmates (if any) and treatment provided/refused;", [], (.fact "(c) Injuries to inmates (if any) and treatment provided/refused;"), .nonoperative, 19216⟩,
  -- (d) Injuries to employees (if any) and treatment provided/refused;
  ⟨.statement, "", .yes, .no, "(d) Injuries to employees (if any) and treatment provided/refused;", [], (.fact "(d) Injuries to employees (if any) and treatment provided/refused;"), .nonoperative, 19217⟩,
  -- (e) Decontamination protocols for Chemical Agents/OC (if applicable);
  ⟨.statement, "", .yes, .no, "(e) Decontamination protocols for Chemical Agents/OC (if applicable);", [], (.fact "(e) Decontamination protocols for Chemical Agents/OC (if applicable);"), .nonoperative, 19218⟩,
  -- (f) Documentation pertaining to a debriefing with employees, to include any corrective action discussed;
  ⟨.inclusion, "Documentation pertaining to a debriefing with employees, to", .yes, .no, "any corrective action discussed", [], (.fact "any corrective action discussed"), .review, 19219⟩,
  -- (g) A statement regarding what the Shift Commander reviewed relative to the use of force incident;
  ⟨.statement, "", .yes, .no, "(g) A statement regarding what the Shift Commander reviewed relative to the use of force incident;", [], (.fact "(g) A statement regarding what the Shift Commander reviewed relative to the use of force incident;"), .nonoperative, 19220⟩,
  -- and (h) Identification of any discrepancies the Shift Commander believes should be reviewed further by the Superintendent or Division Head.
  ⟨.procedure, "and (h) Identification of any discrepancies the Shift Commander believes", .yes, .no, "be reviewed further by the Superintendent or Division Head", [], (.fact "be reviewed further by the Superintendent or Division Head"), .review, 19221⟩,
  -- (3) The Superintendent’s or Division Head’s Cover Letter shall include the following:
  ⟨.inclusion, "The Superintendent’s or Division Head’s Cover Letter", .yes, .no, "the following", [], (.fact "the following"), .review, 19222⟩,
  -- (a) The date, time, location, inmate(s), and employee(s) involved in the use of force;
  ⟨.statement, "", .yes, .no, "(a) The date, time, location, inmate(s), and employee(s) involved in the use of force;", [], (.fact "(a) The date, time, location, inmate(s), and employee(s) involved in the use of force;"), .nonoperative, 19223⟩,
  -- (b) A statement regarding what the Superintendent or Division Head reviewed relative to the use of force incident;
  ⟨.statement, "", .yes, .no, "(b) A statement regarding what the Superintendent or Division Head reviewed relative to the use of force incident;", [], (.fact "(b) A statement regarding what the Superintendent or Division Head reviewed relative to the use of force incident;"), .nonoperative, 19224⟩,
  -- (c) Documentation regarding any corrective action taken as a result of the use of force incident;
  ⟨.statement, "", .yes, .no, "(c) Documentation regarding any corrective action taken as a result of the use of force incident;", [], (.fact "(c) Documentation regarding any corrective action taken as a result of the use of force incident;"), .nonoperative, 19225⟩,
  -- (d) Documentation regarding whether the inmate filed a complaint, the outcome of an inquiry and/or whether the use of force incident has been submitted for further investigation via intake (including intake number);
  ⟨.statement, "", .yes, .no, "(d) Documentation regarding whether the inmate filed a complaint, the outcome of an inquiry and/or whether the use of force incident has been submitted for further investigation via intake (including intake number);", [], (.fact "(d) Documentation regarding whether the inmate filed a complaint, the outcome of an inquiry and/or whether the use of force incident has been submitted for further investigation via intake (including intake number);"), .nonoperative, 19226⟩
]
def art1235p1 : Array Rule := #[
  -- and (e) Identification of any discrepancies the Superintendent or Division Head believes should be reviewed further by the Director of Operational Services.
  ⟨.procedure, "and (e) Identification of any discrepancies the Superintendent or Division Head believes", .yes, .no, "be reviewed further by the Director of Operational Services", [], (.fact "be reviewed further by the Director of Operational Services"), .review, 19227⟩,
  -- (4) Upon receipt of a Use of Force package, the Director of Operational Services shall complete a substantive review of the Use of Force Package within 90 business days of receipt which will determine if the Use of Force was:
  ⟨.duty, "the Director of Operational Services", (.both (.fact "Upon receipt of a Use of Force package") (.fact "if the Use of Force was")), .no, "complete a substantive review of the Use of Force Package within 90 business days of receipt which will determine", [⟨"within 90 business days",.le,90,1,"business day"⟩], (.both (.fact "complete a substantive review of the Use of Force Package") (.quantity "elapsed | within 90 business days of receipt which will determine" ⟨"within 90 business days",.le,90,1,"business day"⟩)), .review, 19228⟩,
  -- (a) Reasonable with No Further Action, where the force used is objectively reasonable and proportionate considering the totality of the circumstances.
  ⟨.statement, "", .yes, .no, "(a) Reasonable with No Further Action, where the force used is objectively reasonable and proportionate considering the totality of the circumstances.", [], (.fact "(a) Reasonable with No Further Action, where the force used is objectively reasonable and proportionate considering the totality of the circumstances."), .nonoperative, 19229⟩,
  -- (b) Reasonable with Further Action, where force used is objectively reasonable and proportionate considering the totality of the circumstances, but there are components that require additional attention, e.g., the UOF package was submitted one day late without an approved extension request.
  ⟨.statement, "", .yes, .no, "(b) Reasonable with Further Action, where force used is objectively reasonable and proportionate considering the totality of the circumstances, but there are components that require additional attention, e.g., the UOF package was submitted one day late without an approved extension request.", [], (.fact "(b) Reasonable with Further Action, where force used is objectively reasonable and proportionate considering the totality of the circumstances, but there are components that require additional attention, e.g., the UOF package was submitted one day late without an approved extension request."), .nonoperative, 19230⟩,
  -- Where the Director of Operational Services has determined that the Use of Force Package is Reasonable with Further Action, the Director shall further specify the further action to be taken.
  ⟨.duty, "the Director", (.fact "Where the Director of Operational Services has determined that the Use of Force Package is Reasonable with Further Action"), .no, "further specify the further action to be taken", [], (.fact "further specify the further action to be taken"), .draft, 19231⟩,
  -- (c) Excessive, where force used is not objectively reasonable or proportionate considering the totality of the circumstances;
  ⟨.statement, "", .yes, .no, "(c) Excessive, where force used is not objectively reasonable or proportionate considering the totality of the circumstances;", [], (.fact "(c) Excessive, where force used is not objectively reasonable or proportionate considering the totality of the circumstances;"), .nonoperative, 19232⟩,
  -- or (d) Administratively Closed, where any of the above findings cannot be made due to missing information affecting a final determination of reasonableness (e.g., witness unavailability).
  ⟨.ban, "or (d) Administratively Closed", (.fact "where any of the above findings"), .no, "be made due to missing information affecting a final determination of reasonableness (e.g., witness unavailability)", [], (.fact "be made due to missing information affecting a final determination of reasonableness (e.g., witness unavailability)"), .review, 19233⟩,
  -- (5) In the event the Director of Operational Services requires more than 90 business days, they shall submit a Request for Extension Form to the Deputy Commissioner of the Prison Division.
  ⟨.duty, "In the event the Director of Operational Services requires more than 90 business days, they", .yes, .no, "submit a Request for Extension Form to the Deputy Commissioner of the Prison Division", [], (.fact "submit a Request for Extension Form to the Deputy Commissioner of the Prison Division"), .draft, 19234⟩,
  -- The request shall state the reason(s) for the request and the expected time of completion.
  ⟨.duty, "The request", .yes, .no, "state the reason(s) for the request and the expected time of completion", [], (.fact "state the reason(s) for the request and the expected time of completion"), .review, 19235⟩,
  -- All approvals/denials shall be included with the Use of Force Package.
  ⟨.duty, "All approvals/denials", .yes, .no, "be included with the Use of Force Package", [], (.fact "be included with the Use of Force Package"), .review, 19236⟩
]
def art1235 : Article := ⟨1235,"103 CMR 505.19",(art1235p0 ++ art1235p1)⟩

-- 103 CMR 505.20 https://www.mass.gov/regulations/103-CMR-50500-use-of-force
def art1236p0 : Array Rule := #[
  -- (1) Whenever a use of force results in serious bodily injury or the death of an inmate, the Superintendent or Division Head shall immediately notify the Chief of the Office of Investigative Services and the Commissioner by the fastest means available.
  ⟨.duty, "the Superintendent or Division Head", (.fact "Whenever a use of force results in serious bodily injury or the death of an inmate"), .no, "immediately notify the Chief of the Office of Investigative Services and the Commissioner by the fastest means available", [], (.fact "immediately notify the Chief of the Office of Investigative Services and the Commissioner by the fastest means available"), .review, 19237⟩,
  -- The Chief of the Office of Investigative Services or designee shall notify the applicable District Attorney’s Office by the fastest means available.
  ⟨.duty, "The Chief of the Office of Investigative Services or designee", .yes, .no, "notify the applicable District Attorney’s Office by the fastest means available", [], (.fact "notify the applicable District Attorney’s Office by the fastest means available"), .review, 19238⟩,
  -- (2) Whenever a use of force results in a serious bodily injury or death, the Use of Force package shall be submitted to the Joint Triage Committee (JTC) for review to determine whether the Use of Force should be Cleared, Closed, and Filed, or referred to as “Reasonable with Further Action”, or referred to the Professional Standards Unit for a full investigation.
  ⟨.duty, "the Use of Force package", (.fact "Whenever a use of force results in a serious bodily injury or death"), .no, "be submitted to the Joint Triage Committee (JTC) for review to determine whether the Use of Force should be Cleared, Closed, and Filed, or referred to as “Reasonable with Further Action”, or referred to the Professional Standards Unit for a full investigation", [], (.fact "be submitted to the Joint Triage Committee (JTC) for review to determine whether the Use of Force should be Cleared, Closed, and Filed, or referred to as “Reasonable with Further Action”, or referred to the Professional Standards Unit for a full investigation"), .review, 19239⟩
]
def art1236 : Article := ⟨1236,"103 CMR 505.20",art1236p0⟩

-- 103 CMR 505.21 https://www.mass.gov/regulations/103-CMR-50500-use-of-force
def art1237p0 : Array Rule := #[
  -- (1) Staff misconduct discovered during the review of a use of force incident shall be documented and reported immediately to the responsible Assistant Deputy Commissioner or supervisor, and the Professional Standards Unit.
  ⟨.duty, "Staff misconduct discovered during the review of a use of force incident", .yes, .no, "be documented and reported immediately to the responsible Assistant Deputy Commissioner or supervisor, and the Professional Standards Unit", [], (.fact "be documented and reported immediately to the responsible Assistant Deputy Commissioner or supervisor, and the Professional Standards Unit"), .review, 19240⟩,
  -- In the case of a Division Head, the matter shall be referred to their supervisor.
  ⟨.duty, "the matter", (.fact "In the case of a Division Head"), .no, "be referred to their supervisor", [], (.fact "be referred to their supervisor"), .review, 19241⟩,
  -- An intake for a formal investigation shall be submitted to the Professional Standards Unit.
  ⟨.duty, "An intake for a formal investigation", .yes, .no, "be submitted to the Professional Standards Unit", [], (.fact "be submitted to the Professional Standards Unit"), .review, 19242⟩,
  -- (2) Any retaliation against persons who report an incident of excessive force shall be governed by Department policies, including not but limited to 103 DOC 522, Professional Standards Unit, and 103 DOC 239, Prevention and Elimination of Workplace Violence.
  ⟨.duty, "Any retaliation against persons", (.fact "who report an incident of excessive force"), .no, "be governed by Department policies, including not but limited to 103 DOC 522, Professional Standards Unit, and 103 DOC 239, Prevention and Elimination of Workplace Violence", [], (.fact "be governed by Department policies, including not but limited to 103 DOC 522, Professional Standards Unit, and 103 DOC 239, Prevention and Elimination of Workplace Violence"), .review, 19243⟩,
  -- (3) Any allegations or complaints filed by an inmate or on behalf of an inmate regarding a use of force shall be investigated in accordance with the Professional Standards Unit's procedures.
  ⟨.duty, "Any allegations or complaints filed by an inmate or on behalf of an inmate regarding a use of force", .yes, .no, "be investigated in accordance with the Professional Standards Unit's procedures", [], (.fact "be investigated in accordance with the Professional Standards Unit's procedures"), .review, 19244⟩,
  -- Such investigation shall include interviews with participants, and witnesses, including inmates.
  ⟨.inclusion, "Such investigation", .yes, .no, "interviews with participants, and witnesses, including inmates", [], (.fact "interviews with participants, and witnesses, including inmates"), .review, 19245⟩,
  -- (4) The Professional Standards Unit shall have access to the Use of Force database.
  ⟨.duty, "The Professional Standards Unit", .yes, .no, "have access to the Use of Force database", [], (.fact "have access to the Use of Force database"), .draft, 19246⟩
]
def art1237 : Article := ⟨1237,"103 CMR 505.21",art1237p0⟩

-- 103 CMR 505.22 https://www.mass.gov/regulations/103-CMR-50500-use-of-force
def art1238p0 : Array Rule := #[
  -- (1) The Shift Commander and the Team Leader/OIC, including any Impartial Staff Member used, shall hold a debriefing for all staff members involved in a use of force by the end of the shift.
  ⟨.duty, "The Shift Commander and the Team Leader/OIC, including any Impartial Staff Member used", .yes, .no, "hold a debriefing for all staff members involved in a use of force by the end of the shift", [], (.fact "hold a debriefing for all staff members involved in a use of force by the end of the shift"), .draft, 19247⟩,
  -- The debriefing shall be documented in the Shift Commander’s Cover Letter.
  ⟨.duty, "The debriefing", .yes, .no, "be documented in the Shift Commander’s Cover Letter", [], (.fact "be documented in the Shift Commander’s Cover Letter"), .review, 19248⟩,
  -- In exigent circumstances, if a debriefing cannot be held before the end of the shift, the Superintendent/designee or Division Head/designee may authorize the debriefing to take place at a later date, provided that the debriefing take place before the submission of the Use of Force Package (designee for the purpose of 103 CMR 505.21 shall be a Deputy Superintendent or Deputy Director).
  ⟨.ban, "In exigent circumstances", (.both (.fact "if a debriefing") (.fact "provided that the debriefing take place before the submission of the Use of Force Package (designee for the purpose of 103 CMR 505.21 shall be a Deputy Superintendent or Deputy Director)")), .no, "be held before the end of the shift, the Superintendent/designee or Division Head/designee may authorize the debriefing to take place at a later date", [], (.fact "be held before the end of the shift, the Superintendent/designee or Division Head/designee may authorize the debriefing to take place at a later date"), .review, 19249⟩,
  -- Such circumstances and authorization shall be documented in the Shift Commander’s and Superintendent’s/Division Head’s Cover Letters.
  ⟨.duty, "Such circumstances and authorization", .yes, .no, "be documented in the Shift Commander’s and Superintendent’s/Division Head’s Cover Letters", [], (.fact "be documented in the Shift Commander’s and Superintendent’s/Division Head’s Cover Letters"), .review, 19250⟩,
  -- (2) Staff members involved in a use of force (use/assisted/witness) shall have the opportunity to review the video recording(s) with the Shift Commander and Team Leader/Officer in Charge to evaluate their performance in accordance with 103 CMR 505.18(2).
  ⟨.duty, "Staff members involved in a use of force (use/assisted/witness)", .yes, .no, "have the opportunity to review the video recording(s) with the Shift Commander and Team Leader/Officer in Charge to evaluate their performance in accordance with 103 CMR 505.18(2)", [], (.fact "have the opportunity to review the video recording(s) with the Shift Commander and Team Leader/Officer in Charge to evaluate their performance in accordance with 103 CMR 505.18(2)"), .review, 19251⟩,
  -- (3) A summary of the debriefing, with any corresponding recommendations of corrective action (if applicable), including training, shall be submitted to the Superintendent/Division Head by the Shift Commander via the Shift Commander’s Cover Letter.
  ⟨.duty, "A summary of the debriefing, with any corresponding recommendations of corrective action ( including training", (.fact "if applicable)"), .no, "be submitted to the Superintendent/Division Head by the Shift Commander via the Shift Commander’s Cover Letter", [], (.fact "be submitted to the Superintendent/Division Head by the Shift Commander via the Shift Commander’s Cover Letter"), .review, 19252⟩,
  -- Any immediate concerns shall be reported to the Superintendent/Division Head or designee by the Shift Commander via the fastest means available and later documented in the Shift Commander’s Cover Letter.
  ⟨.duty, "Any immediate concerns", .yes, .no, "be reported to the Superintendent/Division Head or designee by the Shift Commander via the fastest means available and later documented in the Shift Commander’s Cover Letter", [], (.fact "be reported to the Superintendent/Division Head or designee by the Shift Commander via the fastest means available and later documented in the Shift Commander’s Cover Letter"), .review, 19253⟩,
  -- The designee for the Superintendent for the purposes of 103 CMR 505.21 shall be either a Deputy Superintendent or Director of Security.
  ⟨.duty, "The designee for the Superintendent for the purposes of 103 CMR 505.21", .yes, .no, "be either a Deputy Superintendent or Director of Security", [], (.fact "be either a Deputy Superintendent or Director of Security"), .review, 19254⟩,
  -- The designee for the Division Head shall be a Deputy Director or the Shift Commander’s immediate supervisor.
  ⟨.construction, "The designee for the Division Head", .yes, .no, "be a Deputy Director or the Shift Commander’s immediate supervisor", [], (.fact "be a Deputy Director or the Shift Commander’s immediate supervisor"), .review, 19255⟩
]
def art1238 : Article := ⟨1238,"103 CMR 505.22",art1238p0⟩

-- 103 CMR 505.23 https://www.mass.gov/regulations/103-CMR-50500-use-of-force
def art1239p0 : Array Rule := #[
  -- (1) Qualified Healthcare Professionals shall examine any inmate involved in a use of force as soon as possible and, if feasible, outside the presence of any correctional officer involved in the use of force.
  ⟨.duty, "Qualified Healthcare Professionals", (.fact "if feasible, outside the presence of any correctional officer involved in the use of force"), .no, "examine any inmate involved in a use of force as soon as possible and", [], (.fact "examine any inmate involved in a use of force as soon as possible and"), .review, 19256⟩,
  -- Where the inmate has sustained an injury, such examination shall include, photographs of such injury.
  ⟨.inclusion, "such examination", (.fact "Where the inmate has sustained an injury"), .no, "photographs of such injury", [], (.fact "photographs of such injury"), .draft, 19257⟩,
  -- This examination, treatment performed, or refusal shall be communicated directly to a Qualified Healthcare Professional and shall be documented in an inmate's medical file as well as in an incident report.
  ⟨.duty, "This examination, treatment performed, or refusal", .yes, .no, "be communicated directly to a Qualified Healthcare Professional and shall be documented in an inmate's medical file as well as in an incident report", [], (.both (.fact "be communicated directly to a Qualified Healthcare Professional") (.fact "be documented in an inmate's medical file as well as in an incident report")), .review, 19258⟩,
  -- Medical examinations that take place more than 30 minutes from the time force was last utilized will require an explanation in the Shift Commander's and Superintendent's Cover Letters to determine if such a delay was reasonable.
  ⟨.procedure, "Medical examinations", (.both (.fact "if such a delay was reasonable") (.fact "that take place more than 30 minutes from the time force was last utilized")), .no, "require an explanation in the Shift Commander's and Superintendent's Cover Letters to determine", [], (.fact "require an explanation in the Shift Commander's and Superintendent's Cover Letters to determine"), .review, 19259⟩,
  -- (2) In the case of a use of force involving an inmate who is on Therapeutic Supervision, or who is in a specialized unit for inmates with mental health needs, such as the Secure Treatment Program or Behavioral Management Unit, a Qualified Mental Health Professional (QMHP) shall examine the inmate as soon as practicable.
  ⟨.duty, "or", (.both (.fact "In the case of a use of force involving an inmate who is on Therapeutic Supervision") (.fact "who is in a specialized unit for inmates with mental health needs, such as the Secure Treatment Program or Behavioral Management Unit, a Qualified Mental Health Professional (QMHP)")), .no, "examine the inmate as soon as practicable", [], (.fact "examine the inmate as soon as practicable"), .review, 19260⟩,
  -- (3) Any employee injured during a use of force shall be examined as soon as possible by a Qualified Healthcare Professional.
  ⟨.duty, "Any employee injured during a use of force", .yes, .no, "be examined as soon as possible by a Qualified Healthcare Professional", [], (.fact "be examined as soon as possible by a Qualified Healthcare Professional"), .review, 19261⟩,
  -- Such care, treatment or refusal shall be made directly to a Qualified Healthcare Professional and shall be documented in an incident report by the Qualified Healthcare Professional.
  ⟨.duty, "Such care, treatment or refusal", .yes, .no, "be made directly to a Qualified Healthcare Professional and shall be documented in an incident report by the Qualified Healthcare Professional", [], (.both (.fact "be made directly to a Qualified Healthcare Professional") (.fact "be documented in an incident report by the Qualified Healthcare Professional")), .review, 19262⟩,
  -- These reports shall be marked as confidential and may only be disseminated in accordance with state or federal laws.
  ⟨.duty, "These reports", .yes, .no, "be marked as confidential and may only be disseminated in accordance with state or federal laws", [], (.fact "be marked as confidential and may only be disseminated in accordance with state or federal laws"), .review, 19263⟩
]
def art1239 : Article := ⟨1239,"103 CMR 505.23",art1239p0⟩

-- 103 CMR 505.24 https://www.mass.gov/regulations/103-CMR-50500-use-of-force
def art1240p0 : Array Rule := #[
  -- Any employee who violates the provisions of 103 CMR 505.00 and/or any of the policies referenced in this regulation shall be subject to disciplinary action up to and including termination.
  ⟨.status, "Any employee", (.both (.fact "subject to disciplinary action up to and including termination") (.fact "who violates the provisions of 103 CMR 505.00 and/or any of the policies referenced in this regulation")), .no, "shall be", [], (.fact "shall be"), .review, 19264⟩
]
def art1240 : Article := ⟨1240,"103 CMR 505.24",art1240p0⟩

-- 103 CMR 505.25 https://www.mass.gov/regulations/103-CMR-50500-use-of-force
def art1241p0 : Array Rule := #[
  -- The Department shall provide all employees with standardized training in approved methods of using physical force, and de-escalation techniques.
  ⟨.duty, "The Department", .yes, .no, "provide all employees with standardized training in approved methods of using physical force, and de-escalation techniques", [], (.fact "provide all employees with standardized training in approved methods of using physical force, and de-escalation techniques"), .review, 19265⟩,
  -- The Department shall utilize training materials consistent with those used by the Massachusetts Municipal Police Training Committee.
  ⟨.duty, "The Department", .yes, .no, "utilize training materials consistent with those used by the Massachusetts Municipal Police Training Committee", [], (.fact "utilize training materials consistent with those used by the Massachusetts Municipal Police Training Committee"), .draft, 19266⟩,
  -- The Department shall also provide all employees charged with the care and custody of inmates with standardized training in the use of Instruments of Restraint, OC or Chemical Agents, and firearms, to control inmates where necessary.
  ⟨.duty, "The Department", (.fact "where necessary"), .no, "also provide all employees charged with the care and custody of inmates with standardized training in the use of Instruments of Restraint, OC or Chemical Agents, and firearms, to control inmates", [], (.fact "also provide all employees charged with the care and custody of inmates with standardized training in the use of Instruments of Restraint, OC or Chemical Agents, and firearms, to control inmates"), .review, 19267⟩,
  -- In addition, each Superintendent/ Division Head shall identify staff members from each shift who shall also receive standardized training in video recording.
  ⟨.duty, "In addition, each Superintendent/ Division Head", .yes, .no, "identify staff members from each shift who shall also receive standardized training in video recording", [], (.fact "identify staff members from each shift who shall also receive standardized training in video recording"), .review, 19268⟩,
  -- Any of the above-mentioned training received shall be documented in each employee’s permanent training file as maintained by the Division of Staff Development.
  ⟨.duty, "Any of the above-mentioned training received", .yes, .no, "be documented in each employee’s permanent training file as maintained by the Division of Staff Development", [], (.fact "be documented in each employee’s permanent training file as maintained by the Division of Staff Development"), .review, 19269⟩
]
def art1241 : Article := ⟨1241,"103 CMR 505.25",art1241p0⟩

-- 103 CMR 505.26 https://www.mass.gov/regulations/103-CMR-50500-use-of-force
def art1242p0 : Array Rule := #[
  -- (1) All uses of force occurring throughout the Department of Correction shall be entered into a Use of Force Database.
  ⟨.duty, "All uses of force occurring throughout the Department of Correction", .yes, .no, "be entered into a Use of Force Database", [], (.fact "be entered into a Use of Force Database"), .review, 19270⟩,
  -- The information shall be tracked to promote compliance with 103 CMR 505.00 and consistency in the reporting of these incidents.
  ⟨.duty, "The information", .yes, .no, "be tracked to promote compliance with 103 CMR 505.00 and consistency in the reporting of these incidents", [], (.fact "be tracked to promote compliance with 103 CMR 505.00 and consistency in the reporting of these incidents"), .review, 19271⟩,
  -- (2) The Director of Operational Services and Professional Standards Unit shall conduct an analysis of all uses of force which occur within the Department when requested by the Commissioner and generate reports to measure the Department’s performance against benchmarks as determined by the Commissioner.
  ⟨.duty, "The Director of Operational Services and Professional Standards Unit", (.fact "when requested by the Commissioner and generate reports to measure the Department’s performance against benchmarks as determined by the Commissioner"), .no, "conduct an analysis of all uses of force which occur within the Department", [], (.fact "conduct an analysis of all uses of force which occur within the Department"), .review, 19272⟩
]
def art1242 : Article := ⟨1242,"103 CMR 505.26",art1242p0⟩

-- 103 CMR 505.27 https://www.mass.gov/regulations/103-CMR-50500-use-of-force
def art1243p0 : Array Rule := #[
  -- 103 CMR 505.00 shall be reviewed at least annually by the Commissioner or a designee.
  ⟨.duty, "103 CMR 505.00", .yes, .no, "be reviewed at least annually by the Commissioner or a designee", [], (.fact "be reviewed at least annually by the Commissioner or a designee"), .review, 19273⟩,
  -- The party or parties conducting the review shall develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner’s written approval and shall become effective pursuant to applicable law.
  ⟨.duty, "The party or parties conducting the review", .yes, .no, "develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner’s written approval and shall become effective pursuant to applicable law", [], (.fact "develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner’s written approval and shall become effective pursuant to applicable law"), .review, 19274⟩
]
def art1243 : Article := ⟨1243,"103 CMR 505.27",art1243p0⟩

-- 103 CMR 505.28 https://www.mass.gov/regulations/103-CMR-50500-use-of-force
def art1244p0 : Array Rule := #[
  -- If any article, section, subsection, sentence, clause or phrase of 103 CMR 505.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner, or otherwise inoperative, such decision shall not affect the validity of any other article, section, subsection, sentence, clause, or phrase of 103 CMR 505.00.
  ⟨.ban, "section, subsection, sentence, clause or phrase of 103 CMR 505.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner, or otherwise inoperative, such decision", (.fact "If any article"), .no, "affect the validity of any other article, section, subsection, sentence, clause, or phrase of 103 CMR 505.00", [], (.fact "affect the validity of any other article, section, subsection, sentence, clause, or phrase of 103 CMR 505.00"), .review, 19275⟩,
  -- REGULATORY AUTHORITY 103 CMR 505.00: M.G.L. c. 123, M.G.L. c. 124, §§ 1(b), (c) and (q);
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 505.00: M.G.L. c. 123, M.G.L. c. 124, §§ 1(b), (c) and (q);", [], (.fact "REGULATORY AUTHORITY 103 CMR 505.00: M.G.L. c. 123, M.G.L. c. 124, §§ 1(b), (c) and (q);"), .nonoperative, 19276⟩,
  -- M.G.L. c. 127, §§ 33 and 118; M.G.L. c. 140, § 131J;
  ⟨.statement, "", .yes, .no, "M.G.L. c. 127, §§ 33 and 118; M.G.L. c. 140, § 131J;", [], (.fact "M.G.L. c. 127, §§ 33 and 118; M.G.L. c. 140, § 131J;"), .nonoperative, 19277⟩,
  -- M.G.L. c. 268; and St. 2018, c. 69.
  ⟨.statement, "", .yes, .no, "M.G.L. c. 268; and St. 2018, c. 69.", [], (.fact "M.G.L. c. 268; and St. 2018, c. 69."), .nonoperative, 19278⟩
]
def art1244 : Article := ⟨1244,"103 CMR 505.28",art1244p0⟩

-- 103 CMR 761.01 https://www.mass.gov/regulations/103-CMR-76100-access-to-therapeutic-diets-and-medical-care
def art1245p0 : Array Rule := #[
  -- The purpose of 103 CMR 761.00 is to establish consistent guidelines and procedures for ensuring access to therapeutic diets and appropriate medical care for all inmates who require such diets.
  ⟨.purpose, "The", .yes, .no, "103 CMR 761.00 is to establish consistent guidelines and procedures for ensuring access to therapeutic diets and appropriate medical care for all inmates who require such diets", [], (.fact "103 CMR 761.00 is to establish consistent guidelines and procedures for ensuring access to therapeutic diets and appropriate medical care for all inmates who require such diets"), .review, 19279⟩
]
def art1245 : Article := ⟨1245,"103 CMR 761.01",art1245p0⟩

-- 103 CMR 761.02 https://www.mass.gov/regulations/103-CMR-76100-access-to-therapeutic-diets-and-medical-care
def art1246p0 : Array Rule := #[
  -- 103 CMR 761.00 cancels all previous Department of Correction (Department) policy statements, bulletins, directives, orders, notices, rules and regulations regarding access to therapeutic diets which are inconsistent with 103 CMR 761.00.
  ⟨.repeal, "103 CMR 761.00", .yes, .no, "all previous Department of Correction (Department) policy statements, bulletins, directives, orders, notices, rules and regulations regarding access to therapeutic diets which are inconsistent with 103 CMR 761.00", [], (.fact "all previous Department of Correction (Department) policy statements, bulletins, directives, orders, notices, rules and regulations regarding access to therapeutic diets which are inconsistent with 103 CMR 761.00"), .review, 19280⟩
]
def art1246 : Article := ⟨1246,"103 CMR 761.02",art1246p0⟩

-- 103 CMR 761.03 https://www.mass.gov/regulations/103-CMR-76100-access-to-therapeutic-diets-and-medical-care
def art1247p0 : Array Rule := #[
  -- 103 CMR 761.00 applies to all inmates and Department employees.
  ⟨.scope, "103 CMR 761.00", .yes, .no, "all inmates and Department employees", [], (.fact "all inmates and Department employees"), .review, 19281⟩
]
def art1247 : Article := ⟨1247,"103 CMR 761.03",art1247p0⟩

-- 103 CMR 761.04 https://www.mass.gov/regulations/103-CMR-76100-access-to-therapeutic-diets-and-medical-care
def art1248p0 : Array Rule := #[
  -- 103 CMR 761.00 shall be maintained in the Department’s Central Policy File, in each superintendent's Central Policy File and in each inmate library.
  ⟨.duty, "103 CMR 761.00", .yes, .no, "be maintained in the Department’s Central Policy File, in each superintendent's Central Policy File and in each inmate library", [], (.fact "be maintained in the Department’s Central Policy File, in each superintendent's Central Policy File and in each inmate library"), .review, 19282⟩,
  -- Copies of 103 CMR 761.00 shall be accessible to all Department employees and inmates.
  ⟨.duty, "Copies of 103 CMR 761.00", .yes, .no, "be accessible to all Department employees and inmates", [], (.fact "be accessible to all Department employees and inmates"), .review, 19283⟩,
  -- This includes Bridgewater State Hospital and it is understood that the term "inmate" as used in 103 CMR 761.00 shall be replaced with patient, where applicable.
  ⟨.duty, "This includes Bridgewater State Hospital and it is understood", (.both (.fact "where applicable") (.fact "that the term \"inmate\" as used in 103 CMR 761.00")), .no, "be replaced with patient", [], (.fact "be replaced with patient"), .review, 19284⟩
]
def art1248 : Article := ⟨1248,"103 CMR 761.04",art1248p0⟩

-- 103 CMR 761.05 https://www.mass.gov/regulations/103-CMR-76100-access-to-therapeutic-diets-and-medical-care
def art1249p0 : Array Rule := #[
  -- Assistant Deputy Commissioner of Clinical Services.
  ⟨.statement, "", .yes, .no, "Assistant Deputy Commissioner of Clinical Services.", [], (.fact "Assistant Deputy Commissioner of Clinical Services."), .nonoperative, 19285⟩,
  -- The chief executive officer of the Department's Health Services Division.
  ⟨.statement, "", .yes, .no, "The chief executive officer of the Department's Health Services Division.", [], (.fact "The chief executive officer of the Department's Health Services Division."), .nonoperative, 19286⟩,
  -- Business Day. Monday through Friday, exclusive of state or federal holidays.
  ⟨.statement, "", .yes, .no, "Business Day. Monday through Friday, exclusive of state or federal holidays.", [], (.fact "Business Day. Monday through Friday, exclusive of state or federal holidays."), .nonoperative, 19287⟩,
  -- Commissioner. The chief executive officer of the Department of Correction.
  ⟨.definition, "Commissioner", .yes, .no, "The chief executive officer of the Department of Correction", [], (.fact "The chief executive officer of the Department of Correction"), .review, 19288⟩,
  -- Complaint. A written complaint by an inmate submitted to the superintendent in accordance with 103 CMR 761.00.
  ⟨.definition, "Complaint", .yes, .no, "A written complaint by an inmate submitted to the superintendent in accordance with 103 CMR 761.00", [], (.fact "A written complaint by an inmate submitted to the superintendent in accordance with 103 CMR 761.00"), .review, 19289⟩,
  -- Contractual Medical Provider. Any provider of medical, dental, mental health treatment who is not an employee of the Department and who provides services through a contractual agreement.
  ⟨.definition, "Contractual Medical Provider", .yes, .no, "Any provider of medical, dental, mental health treatment who is not an employee of the Department and who provides services through a contractual agreement", [], (.fact "Any provider of medical, dental, mental health treatment who is not an employee of the Department and who provides services through a contractual agreement"), .review, 19290⟩,
  -- Department. Department of Correction.
  ⟨.statement, "", .yes, .no, "Department. Department of Correction.", [], (.fact "Department. Department of Correction."), .nonoperative, 19291⟩,
  -- Deputy Commissioner of the Administrative Services Division.
  ⟨.statement, "", .yes, .no, "Deputy Commissioner of the Administrative Services Division.", [], (.fact "Deputy Commissioner of the Administrative Services Division."), .nonoperative, 19292⟩,
  -- The executive staff person whose duties include, but are not limited to the management of the Department’s Food Services Division.
  ⟨.inclusion, "The executive staff person", (.fact "whose duties"), .no, "but are not limited to the management of the Department’s Food Services Division", [], (.fact "but are not limited to the management of the Department’s Food Services Division"), .review, 19293⟩,
  -- Dietician. A registered dietician employed by the Contractual Medical Provider, or if no contractual medical provider, by the Department.
  ⟨.definition, "Dietician", (.fact "if no contractual medical provider, by the Department"), .no, "A registered dietician employed by the Contractual Medical Provider, or", [], (.fact "A registered dietician employed by the Contractual Medical Provider, or"), .review, 19294⟩,
  -- Food Service. All kitchen personnel employed by the Department, equipment and area where food is stored, prepared, and/or consumed.
  ⟨.statement, "", .yes, .no, "Food Service. All kitchen personnel employed by the Department, equipment and area where food is stored, prepared, and/or consumed.", [], (.fact "Food Service. All kitchen personnel employed by the Department, equipment and area where food is stored, prepared, and/or consumed."), .nonoperative, 19295⟩,
  -- Food Service Manager/Supervisor. The person designated by the superintendent whose duties include, but are not limited to, the daily management of the food service operation within the institution.
  ⟨.definition, "Food Service Manager/Supervisor", .yes, .no, "The person designated by the superintendent whose duties include, but are not limited to, the daily management of the food service operation within the institution", [], (.fact "The person designated by the superintendent whose duties include, but are not limited to, the daily management of the food service operation within the institution"), .review, 19296⟩,
  -- Health Services Administrator. The individual designated by the Contractual Medical Provider, or if no contractual medical provider, by the Department, to oversee and manage one or more institutional Health Services Units and associated treatment areas.
  ⟨.definition, "Health Services Administrator", (.fact "if no contractual medical provider, by the Department, to oversee and manage one or more institutional Health Services Units and associated treatment areas"), .no, "The individual designated by the Contractual Medical Provider, or", [], (.fact "The individual designated by the Contractual Medical Provider, or"), .review, 19297⟩,
  -- Health Services Unit. The health care units located in any Department institution.
  ⟨.definition, "Health Services Unit", .yes, .no, "The health care units located in any Department institution", [], (.fact "The health care units located in any Department institution"), .review, 19298⟩,
  -- Institution. Any correctional facility operated by the Department.
  ⟨.definition, "Institution", .yes, .no, "Any correctional facility operated by the Department", [], (.fact "Any correctional facility operated by the Department"), .review, 19299⟩,
  -- Program Medical Director. Contractual Medical Provider staff member responsible for clinical supervision Contractual Medical Provider staff.
  ⟨.statement, "", .yes, .no, "Program Medical Director. Contractual Medical Provider staff member responsible for clinical supervision Contractual Medical Provider staff.", [], (.fact "Program Medical Director. Contractual Medical Provider staff member responsible for clinical supervision Contractual Medical Provider staff."), .nonoperative, 19300⟩,
  -- R.D.A. Recommended daily allowance regarding meal nutrition as prescribed by the National Academy of Sciences.
  ⟨.statement, "", .yes, .no, "R.D.A. Recommended daily allowance regarding meal nutrition as prescribed by the National Academy of Sciences.", [], (.fact "R.D.A. Recommended daily allowance regarding meal nutrition as prescribed by the National Academy of Sciences."), .nonoperative, 19301⟩,
  -- Superintendent. The chief administrative officer of a correctional institution.
  ⟨.definition, "Superintendent", .yes, .no, "The chief administrative officer of a correctional institution", [], (.fact "The chief administrative officer of a correctional institution"), .review, 19302⟩,
  -- Therapeutic Diet. A diet prescribed by a physician or dentist employed by the Contractual Medical Provider, or if no contractual medical provider, by the Department.
  ⟨.definition, "Therapeutic Diet", (.fact "if no contractual medical provider, by the Department"), .no, "A diet prescribed by a physician or dentist employed by the Contractual Medical Provider, or", [], (.fact "A diet prescribed by a physician or dentist employed by the Contractual Medical Provider, or"), .review, 19303⟩
]
def art1249 : Article := ⟨1249,"103 CMR 761.05",art1249p0⟩

-- 103 CMR 761.06 https://www.mass.gov/regulations/103-CMR-76100-access-to-therapeutic-diets-and-medical-care
def art1250p0 : Array Rule := #[
  -- Each superintendent shall develop written procedures regarding the preparation and provision of therapeutic diets, which shall be consistent with 103 CMR 761.00.
  ⟨.duty, "Each superintendent", .yes, .no, "develop written procedures regarding the preparation and provision of therapeutic diets, which shall be consistent with 103 CMR 761.00", [], (.fact "develop written procedures regarding the preparation and provision of therapeutic diets, which shall be consistent with 103 CMR 761.00"), .review, 19304⟩,
  -- (1) All therapeutic diets shall be consistent with national standards developed by the American Dietetic Association.
  ⟨.duty, "All therapeutic diets", .yes, .no, "be consistent with national standards developed by the American Dietetic Association", [], (.fact "be consistent with national standards developed by the American Dietetic Association"), .review, 19305⟩,
  -- (2) Menus for the types of therapeutic diets required shall be developed by the dieticians.
  ⟨.duty, "Menus for the types of therapeutic diets required", .yes, .no, "be developed by the dieticians", [], (.fact "be developed by the dieticians"), .review, 19306⟩,
  -- These menus should conform as closely as possible to the Department's cycle menu, consistent with 103 CMR 761.06(1).
  ⟨.procedure, "These menus", .yes, .no, "conform as closely as possible to the Department's cycle menu, consistent with 103 CMR 761.06(1)", [], (.fact "conform as closely as possible to the Department's cycle menu, consistent with 103 CMR 761.06(1)"), .review, 19307⟩,
  -- (3) Food Services Departments at each institution shall follow the therapeutic menus developed by the dietician when preparing all therapeutic diet orders.
  ⟨.duty, "Food Services Departments at each institution", (.fact "when preparing all therapeutic diet orders"), .no, "follow the therapeutic menus developed by the dietician", [], (.fact "follow the therapeutic menus developed by the dietician"), .draft, 19308⟩,
  -- Any substitutions made in the therapeutic meals shall be documented and be in accordance with the substitution guidelines approved by the dieticians for therapeutic diets.
  ⟨.duty, "Any substitutions made in the therapeutic meals", .yes, .no, "be documented and be in accordance with the substitution guidelines approved by the dieticians for therapeutic diets", [], (.fact "be documented and be in accordance with the substitution guidelines approved by the dieticians for therapeutic diets"), .review, 19309⟩,
  -- Copies of all therapeutic diet menus shall be retained by the institution for the dietician's review.
  ⟨.duty, "Copies of all therapeutic diet menus", .yes, .no, "be retained by the institution for the dietician's review", [], (.fact "be retained by the institution for the dietician's review"), .review, 19310⟩,
  -- (4) Therapeutic diets menus shall be reviewed by the dieticians at least every six months or whenever there is a substantial change in the Department's cycle menus.
  ⟨.duty, "Therapeutic diets menus", (.fact "whenever there is a substantial change in the Department's cycle menus"), .no, "be reviewed by the dieticians at least every six months or", [], (.fact "be reviewed by the dieticians at least every six months or"), .review, 19311⟩
]
def art1250 : Article := ⟨1250,"103 CMR 761.06",art1250p0⟩

-- 103 CMR 761.07 https://www.mass.gov/regulations/103-CMR-76100-access-to-therapeutic-diets-and-medical-care
def art1251p0 : Array Rule := #[
  -- (1) Therapeutic diets shall be available to all inmates upon the written prescription of a physician or dentist employed by the Department or by its Contractual Medical Provider.
  ⟨.duty, "Therapeutic diets", (.fact "upon the written prescription of a physician or dentist employed by the Department or by its Contractual Medical Provider"), .no, "be available to all inmates", [], (.fact "be available to all inmates"), .review, 19312⟩,
  -- (2) Health Services Unit staff promptly shall transmit a Diet Order Form to the Food Services manager/supervisor, providing notification of the inmate's therapeutic dietary needs, the type of diet, the duration and, if applicable, any special dietary or preparation instructions.
  ⟨.duty, "Health Services Unit staff promptly", (.fact "if applicable, any special dietary or preparation instructions"), .no, "transmit a Diet Order Form to the Food Services manager/supervisor, providing notification of the inmate's therapeutic dietary needs, the type of diet, the duration and", [], (.fact "transmit a Diet Order Form to the Food Services manager/supervisor, providing notification of the inmate's therapeutic dietary needs, the type of diet, the duration and"), .review, 19313⟩,
  -- Health Services Unit staff shall also enter the information into the Inmate Management System (IMS) Medical Orders screen, thus generating an electronic notification to food services staff.
  ⟨.duty, "Health Services Unit staff", .yes, .no, "also enter the information into the Inmate Management System (IMS) Medical Orders screen, thus generating an electronic notification to food services staff", [], (.fact "also enter the information into the Inmate Management System (IMS) Medical Orders screen, thus generating an electronic notification to food services staff"), .review, 19314⟩,
  -- The food services manager/supervisor shall view the IMS Notifications screen on a daily basis in order to identify new and changed diet orders.
  ⟨.duty, "The food services manager/supervisor", .yes, .no, "view the IMS Notifications screen on a daily basis in order to identify new and changed diet orders", [], (.fact "view the IMS Notifications screen on a daily basis in order to identify new and changed diet orders"), .review, 19315⟩,
  -- The IMS Medical Issues report may also be utilized to identify inmates with therapeutic diet orders.
  ⟨.permission, "The IMS Medical Issues report", .yes, .no, "also be utilized to identify inmates with therapeutic diet orders", [], (.fact "also be utilized to identify inmates with therapeutic diet orders"), .draft, 19316⟩,
  -- (3) The on-site Food Service manager/supervisor shall ensure that the appropriate therapeutic diet is provided to the inmate and that the meal is of comparable palatability to regular meals.
  ⟨.duty, "The on-site Food Service manager/supervisor", .yes, .no, "ensure that the appropriate therapeutic diet is provided to the inmate and that the meal is of comparable palatability to regular meals", [], (.fact "ensure that the appropriate therapeutic diet is provided to the inmate and that the meal is of comparable palatability to regular meals"), .review, 19317⟩,
  -- The Department's Food Services staff shall weigh or measure meal portions if required by the type of therapeutic diet.
  ⟨.duty, "The Department's Food Services staff", (.fact "if required by the type of therapeutic diet"), .no, "weigh or measure meal portions", [], (.fact "weigh or measure meal portions"), .review, 19318⟩,
  -- (4) Upon presentation of his or her identification card, an inmate in general population shall be given the appropriate therapeutic diet.
  ⟨.duty, "an inmate in general population", (.fact "Upon presentation of his or her identification card"), .no, "be given the appropriate therapeutic diet", [], (.fact "be given the appropriate therapeutic diet"), .review, 19319⟩,
  -- The inmate shall sign a diet roster upon receipt of the diet meal.
  ⟨.duty, "The inmate", (.fact "upon receipt of the diet meal"), .no, "sign a diet roster", [], (.fact "sign a diet roster"), .draft, 19320⟩,
  -- (5) Therapeutic diet orders shall be reviewed at least every 120 days by a physician or dentist employed by the Department or its contractual medical provider and shall not be altered or discontinued unless by order of these medical providers.
  ⟨.duty, "Therapeutic diet orders", .yes, (.fact "unless by order of these medical providers"), "be reviewed at least every 120 days by a physician or dentist employed by the Department or its contractual medical provider and shall not be altered or discontinued", [], (.fact "be reviewed at least every 120 days by a physician or dentist employed by the Department or its contractual medical provider and shall not be altered or discontinued"), .review, 19321⟩,
  -- Any changes to the order shall be entered in the IMS Medical Orders screen.
  ⟨.duty, "Any changes to the order", .yes, .no, "be entered in the IMS Medical Orders screen", [], (.fact "be entered in the IMS Medical Orders screen"), .review, 19322⟩,
  -- (6) Reasonable variances from institutional rules shall be authorized, in accordance with institutional procedures, when necessary to ensure that prisoners on therapeutic diets have access to these diets and to health care for their dietary and/or medical needs.
  ⟨.duty, "Reasonable variances from institutional rules", (.fact "when necessary to ensure that prisoners on therapeutic diets have access to these diets and to health care for their dietary and/or medical needs"), .no, "be authorized, in accordance with institutional procedures", [], (.fact "be authorized, in accordance with institutional procedures"), .review, 19323⟩,
  -- Such variances shall include, but shall not be limited to, accommodations necessary to ensure that inmates with diabetes are permitted sufficient time in which to monitor their blood sugar levels, to receive insulin, and to receive appropriate meals on a timely basis.
  ⟨.inclusion, "Such variances", .yes, .no, "but shall not be limited to, accommodations necessary to ensure that inmates with diabetes are permitted sufficient time in which to monitor their blood sugar levels, to receive insulin, and to receive appropriate meals on a timely basis", [], (.fact "but shall not be limited to, accommodations necessary to ensure that inmates with diabetes are permitted sufficient time in which to monitor their blood sugar levels, to receive insulin, and to receive appropriate meals on a timely basis"), .review, 19324⟩,
  -- (7) Requests for medical attention shall be assessed and processed in accordance with guidelines established by the National Commission on Correctional Health Care and according to American Correctional Association standards and Department guidelines.
  ⟨.duty, "Requests for medical attention", .yes, .no, "be assessed and processed in accordance with guidelines established by the National Commission on Correctional Health Care and according to American Correctional Association standards and Department guidelines", [], (.fact "be assessed and processed in accordance with guidelines established by the National Commission on Correctional Health Care and according to American Correctional Association standards and Department guidelines"), .review, 19325⟩,
  -- (8) Physician orders for consultations with specialized care providers shall be reviewed for authorization by the Program Medical Director of the Contractual Medical Provider within seven days of the order, and, if not denied, arrangements for the consultation shall be made within seven days of the Medical Director's review and the consultation shall occur within a reasonable time.
  ⟨.duty, "Physician orders for consultations with specialized care providers", (.fact "if not denied, arrangements for the consultation shall be made within seven days of the Medical Director's review and the consultation shall occur within a reasonable time"), .no, "be reviewed for authorization by the Program Medical Director of the Contractual Medical Provider within seven days of the order, and", [⟨"within seven days",.le,7,1,"day"⟩], (.fact "be reviewed for authorization by the Program Medical Director of the Contractual Medical Provider within seven days of the order, and"), .review, 19326⟩,
  -- (9) Prescribed specialized equipment shall be reviewed for authorization by the Medical Director of the Contract Medical Provider within seven days of the medical order.
  ⟨.duty, "Prescribed specialized equipment", .yes, .no, "be reviewed for authorization by the Medical Director of the Contract Medical Provider within seven days of the medical order", [⟨"within seven days",.le,7,1,"day"⟩], (.both (.fact "be reviewed for authorization by the Medical Director of the Contract Medical Provider") (.quantity "elapsed | within seven days of the medical order" ⟨"within seven days",.le,7,1,"day"⟩)), .review, 19327⟩,
  -- If the order is not denied and further testing is not required, the equipment shall be ordered within seven days of the Medical Director's review.
  ⟨.duty, "the equipment", (.fact "If the order is not denied and further testing is not required"), .no, "be ordered within seven days of the Medical Director's review", [⟨"within seven days",.le,7,1,"day"⟩], (.both (.fact "be ordered") (.quantity "elapsed | within seven days of the Medical Director's review" ⟨"within seven days",.le,7,1,"day"⟩)), .review, 19328⟩,
  -- The equipment shall be provided to the inmate within a reasonable time.
  ⟨.duty, "The equipment", .yes, .no, "be provided to the inmate within a reasonable time", [], (.fact "be provided to the inmate within a reasonable time"), .review, 19329⟩,
  -- (10) Correction officers and other staff shall not interfere with medical orders.
  ⟨.ban, "Correction officers and other staff", .yes, .no, "interfere with medical orders", [], (.fact "interfere with medical orders"), .draft, 19330⟩
]
def art1251 : Article := ⟨1251,"103 CMR 761.07",art1251p0⟩

-- 103 CMR 761.08 https://www.mass.gov/regulations/103-CMR-76100-access-to-therapeutic-diets-and-medical-care
def art1252p0 : Array Rule := #[
  -- (1) Therapeutic diets shall be automatically continued when an inmate is transferred to a different facility, unless the receiving facility's physician determines otherwise.
  ⟨.duty, "Therapeutic diets", (.fact "when an inmate is transferred to a different facility, unless the receiving facility's physician determines otherwise"), .no, "be automatically continued", [], (.fact "be automatically continued"), .review, 19331⟩,
  -- (2) An Intrasystem Transfer Form which specifies the type of therapeutic diet and medications required, shall be forwarded to the receiving Health Services Unit upon an inmate's transfer.
  ⟨.duty, "An Intrasystem Transfer Form", (.both (.fact "upon an inmate's transfer") (.fact "which specifies the type of therapeutic diet and medications required")), .no, "be forwarded to the receiving Health Services Unit", [], (.fact "be forwarded to the receiving Health Services Unit"), .review, 19332⟩,
  -- The Health Services administrator shall promptly notify the Food Service manager/supervisor of the transferred inmate's dietary requirements by transmitting a Diet Order Form to the Food Service manager/supervisor.
  ⟨.duty, "The Health Services administrator", .yes, .no, "promptly notify the Food Service manager/supervisor of the transferred inmate's dietary requirements by transmitting a Diet Order Form to the Food Service manager/supervisor", [], (.fact "promptly notify the Food Service manager/supervisor of the transferred inmate's dietary requirements by transmitting a Diet Order Form to the Food Service manager/supervisor"), .draft, 19333⟩,
  -- Health Services Unit staff shall also enter the information into the IMS Medical Orders screen, thus generating an electronic notification to food services staff.
  ⟨.duty, "Health Services Unit staff", .yes, .no, "also enter the information into the IMS Medical Orders screen, thus generating an electronic notification to food services staff", [], (.fact "also enter the information into the IMS Medical Orders screen, thus generating an electronic notification to food services staff"), .draft, 19334⟩,
  -- The food services manager/supervisor shall view the IMS Notifications screen on a daily basis in order to identify new and changed diet orders.
  ⟨.duty, "The food services manager/supervisor", .yes, .no, "view the IMS Notifications screen on a daily basis in order to identify new and changed diet orders", [], (.fact "view the IMS Notifications screen on a daily basis in order to identify new and changed diet orders"), .review, 19335⟩,
  -- (3) Each superintendent shall develop written procedures to ensure that therapeutic diets and prescribed medications are continued if an inmate is placed in segregation, on awaiting action status, on alternate feeding status, or during institutional lockdowns, except when access to the inmate for the provision of diet and medications is precluded due to emergency circumstances.
  ⟨.duty, "Each superintendent", (.fact "if an inmate is placed in segregation, on awaiting action status, on alternate feeding status, or during institutional lockdowns, except when access to the inmate for the provision of diet and medications is precluded due to emergency circumstances"), .no, "develop written procedures to ensure that therapeutic diets and prescribed medications are continued", [], (.fact "develop written procedures to ensure that therapeutic diets and prescribed medications are continued"), .review, 19336⟩,
  -- In situations where an emergency has been declared every effort shall be made to address the critical needs of an inmate as related to the provision of therapeutic diets and prescribed medications.
  ⟨.duty, "In situations", (.fact "where an emergency has been declared every effort"), .no, "be made to address the critical needs of an inmate as related to the provision of therapeutic diets and prescribed medications", [], (.fact "be made to address the critical needs of an inmate as related to the provision of therapeutic diets and prescribed medications"), .review, 19337⟩
]
def art1252 : Article := ⟨1252,"103 CMR 761.08",art1252p0⟩

-- 103 CMR 761.09 https://www.mass.gov/regulations/103-CMR-76100-access-to-therapeutic-diets-and-medical-care
def art1253p0 : Array Rule := #[
  -- (1) Informal Processing of Inmate Complaints.
  ⟨.statement, "", .yes, .no, "(1) Informal Processing of Inmate Complaints.", [], (.fact "(1) Informal Processing of Inmate Complaints."), .nonoperative, 19338⟩,
  -- (a) Each institution shall develop informal measures for resolving inmate complaints whereby inmates are encouraged to communicate their problem to the staff person responsible in the particular area of the problem, their counselor or case manager, the appropriate Department head or other institutional and medical provider staff.
  ⟨.duty, "Each institution", .yes, .no, "develop informal measures for resolving inmate complaints whereby inmates are encouraged to communicate their problem to the staff person responsible in the particular area of the problem, their counselor or case manager, the appropriate Department head or other institutional and medical provider staff", [], (.fact "develop informal measures for resolving inmate complaints whereby inmates are encouraged to communicate their problem to the staff person responsible in the particular area of the problem, their counselor or case manager, the appropriate Department head or other institutional and medical provider staff"), .review, 19339⟩,
  -- Staff awareness as to the need for prompt attention and response to these complaints will minimize the use of formal complaint procedures.
  ⟨.procedure, "Staff awareness as to the need for prompt attention and response to these complaints", .yes, .no, "minimize the use of formal complaint procedures", [], (.fact "minimize the use of formal complaint procedures"), .review, 19340⟩,
  -- (b) No disciplinary action shall be taken against an inmate as a result of communication of a complaint, unless the complaint is knowingly false or misleading or the inmate’s conduct otherwise gives rise to a disciplinary infraction.
  ⟨.ban, "disciplinary action", .yes, (.fact "unless the complaint is knowingly false or misleading or the inmate’s conduct otherwise gives rise to a disciplinary infraction"), "be taken against an inmate as a result of communication of a complaint", [], (.fact "be taken against an inmate as a result of communication of a complaint"), .review, 19341⟩,
  -- (2) Formal Processing of Inmate Complaints.
  ⟨.statement, "", .yes, .no, "(2) Formal Processing of Inmate Complaints.", [], (.fact "(2) Formal Processing of Inmate Complaints."), .nonoperative, 19342⟩,
  -- (a) After all efforts to resolve a complaint through informal resolution have been exhausted, and the inmate is dissatisfied with the informal resolution of the issue, the inmate may file a formal complaint directed to the superintendent's office.
  ⟨.permission, "and the inmate is dissatisfied with the informal resolution of the issue, the inmate", (.fact "After all efforts to resolve a complaint through informal resolution have been exhausted"), .no, "file a formal complaint directed to the superintendent's office", [], (.fact "file a formal complaint directed to the superintendent's office"), .review, 19343⟩,
  -- (b) The superintendent or his designee shall respond to the complaint within five business days.
  ⟨.duty, "The superintendent or his designee", .yes, .no, "respond to the complaint within five business days", [⟨"within five business days",.le,5,1,"business day"⟩], (.both (.fact "respond to the complaint") (.quantity "elapsed | within five business days" ⟨"within five business days",.le,5,1,"business day"⟩)), .review, 19344⟩,
  -- (c) An inmate dissatisfied with the superintendent’s decision may appeal, within ten days of receipt of such decision, to the Deputy Commissioner of the Administrative Services Division, or his/her designee, who may take such action as deemed appropriate, including a referral of the matter to an outside consultant with specialized knowledge of the issues involved in providing access to therapeutic diets.
  ⟨.permission, "An inmate dissatisfied with the superintendent’s decision", .yes, .no, "appeal, within ten days of receipt of such decision, to the Deputy Commissioner of the Administrative Services Division, or his/her designee, who may take such action as deemed appropriate, including a referral of the matter to an outside consultant with specialized knowledge of the issues involved in providing access to therapeutic diets", [⟨"within ten days",.le,10,1,"day"⟩], (.fact "appeal, within ten days of receipt of such decision, to the Deputy Commissioner of the Administrative Services Division, or his/her designee, who may take such action as deemed appropriate, including a referral of the matter to an outside consultant with specialized knowledge of the issues involved in providing access to therapeutic diets"), .review, 19345⟩,
  -- (d) If the issue involves a medical complaint, the inmate may file a medical grievance with the medical provider.
  ⟨.permission, "the inmate", (.fact "If the issue involves a medical complaint"), .no, "file a medical grievance with the medical provider", [], (.fact "file a medical grievance with the medical provider"), .draft, 19346⟩
]
def art1253 : Article := ⟨1253,"103 CMR 761.09",art1253p0⟩

-- 103 CMR 761.10 https://www.mass.gov/regulations/103-CMR-76100-access-to-therapeutic-diets-and-medical-care
def art1254p0 : Array Rule := #[
  -- (1) The Food Service Division shall maintain daily records of inmate compliance with a diet.
  ⟨.duty, "The Food Service Division", .yes, .no, "maintain daily records of inmate compliance with a diet", [], (.fact "maintain daily records of inmate compliance with a diet"), .draft, 19347⟩,
  -- A copy of all compliance records shall be given to the dieticians on a monthly basis.
  ⟨.duty, "A copy of all compliance records", .yes, .no, "be given to the dieticians on a monthly basis", [], (.fact "be given to the dieticians on a monthly basis"), .review, 19348⟩,
  -- (2) When an inmate fails to take a diet meal for seven out of 21 meals, the Food Service director may notify the Health Services administrator who shall arrange for the inmate to be seen by a member of the medical staff, within a reasonable time, for consultation and counseling.
  ⟨.permission, "the Food Service director", (.fact "When an inmate fails to take a diet meal for seven out of 21 meals"), .no, "notify the Health Services administrator who shall arrange for the inmate to be seen by a member of the medical staff, within a reasonable time, for consultation and counseling", [], (.fact "notify the Health Services administrator who shall arrange for the inmate to be seen by a member of the medical staff, within a reasonable time, for consultation and counseling"), .review, 19349⟩,
  -- (3) Should an inmate continue to refuse to take the diet meal, the Food Service director may notify the Health Services administrator who shall make arrangements for the inmate to be seen by a dietician, within a reasonable time, for consultation and counseling.
  ⟨.permission, "Should an inmate continue to refuse to take the diet meal, the Food Service director", .yes, .no, "notify the Health Services administrator who shall make arrangements for the inmate to be seen by a dietician, within a reasonable time, for consultation and counseling", [], (.fact "notify the Health Services administrator who shall make arrangements for the inmate to be seen by a dietician, within a reasonable time, for consultation and counseling"), .review, 19350⟩,
  -- (4) If an inmate continues to refuse diet meals which comply with 103 CMR 761.06(1) after the above steps are taken or attempted, the Food Service director shall notify the Health Services administrator, who shall make arrangements for the inmate to sign a Refusal of Treatment Form.
  ⟨.duty, "the Food Service director", (.fact "If an inmate continues to refuse diet meals which comply with 103 CMR 761.06(1) after the above steps are taken or attempted"), .no, "notify the Health Services administrator, who shall make arrangements for the inmate to sign a Refusal of Treatment Form", [], (.fact "notify the Health Services administrator, who shall make arrangements for the inmate to sign a Refusal of Treatment Form"), .review, 19351⟩,
  -- In the event that the inmate refuses to sign this form, two Department or Contractual Medical Provider staff members, at least one of whom shall be a medical professional, shall sign the form as witnesses to the inmate's refusal.
  ⟨.construction, "two Department or Contractual Medical Provider staff members, at least one of whom", (.fact "In the event that the inmate refuses to sign this form"), .no, "be a medical professional, shall sign the form as witnesses to the inmate's refusal", [], (.fact "be a medical professional, shall sign the form as witnesses to the inmate's refusal"), .review, 19352⟩,
  -- (5) An inmate shall resume a therapeutic diet upon request, if still medically required by contacting the Health Services administrator who shall follow the procedures for access to special diets.
  ⟨.duty, "An inmate", (.fact "upon request, if still medically required by contacting the Health Services administrator who shall follow the procedures for access to special diets"), .no, "resume a therapeutic diet", [], (.fact "resume a therapeutic diet"), .review, 19353⟩,
  -- (6) Inmates shall not be subject to disciplinary proceedings solely for non-compliance with therapeutic meals.
  ⟨.ban, "Inmates", (.fact "subject to disciplinary proceedings solely for non-compliance with therapeutic meals"), .no, "be", [], (.fact "be"), .review, 19354⟩,
  -- However, inmates on therapeutic diets shall be subject to disciplinary proceedings, similar to all other inmates, for giving away any portion of their meals to other inmates.
  ⟨.status, "However, inmates on therapeutic diets", (.fact "subject to disciplinary proceedings, similar to all other inmates, for giving away any portion of their meals to other inmates"), .no, "shall be", [], (.fact "shall be"), .review, 19355⟩,
  -- Any staff member that observes an inmate giving a diet meal to another inmate shall document this incident via an incident report.
  ⟨.duty, "Any staff member", (.fact "that observes an inmate giving a diet meal to another inmate"), .no, "document this incident via an incident report", [], (.fact "document this incident via an incident report"), .review, 19356⟩,
  -- This incident report shall be forwarded to the institution Food Service director who shall forward the incident report to the medical provider’s dietician for the institution.
  ⟨.duty, "This incident report", .yes, .no, "be forwarded to the institution Food Service director who shall forward the incident report to the medical provider’s dietician for the institution", [], (.fact "be forwarded to the institution Food Service director who shall forward the incident report to the medical provider’s dietician for the institution"), .review, 19357⟩
]
def art1254 : Article := ⟨1254,"103 CMR 761.10",art1254p0⟩

-- 103 CMR 761.11 https://www.mass.gov/regulations/103-CMR-76100-access-to-therapeutic-diets-and-medical-care
def art1255p0 : Array Rule := #[
  -- (1) In-service training of Food Service staff and correctional staff shall promote awareness of the importance of compliance with prescribed dietary and medical regimens.
  ⟨.duty, "In-service training of Food Service staff and correctional staff", .yes, .no, "promote awareness of the importance of compliance with prescribed dietary and medical regimens", [], (.fact "promote awareness of the importance of compliance with prescribed dietary and medical regimens"), .review, 19358⟩,
  -- (2) Basic training shall focus on developing staff sensitivity to the importance of therapeutic diets and unimpeded access to medical care.
  ⟨.duty, "Basic training", .yes, .no, "focus on developing staff sensitivity to the importance of therapeutic diets and unimpeded access to medical care", [], (.fact "focus on developing staff sensitivity to the importance of therapeutic diets and unimpeded access to medical care"), .review, 19359⟩,
  -- (3) In-service training shall include a specialized program for food service staff designed to promote awareness of the importance of compliance with prescribed dietary and medical regimens.
  ⟨.inclusion, "In-service training", .yes, .no, "a specialized program for food service staff designed to promote awareness of the importance of compliance with prescribed dietary and medical regimens", [], (.fact "a specialized program for food service staff designed to promote awareness of the importance of compliance with prescribed dietary and medical regimens"), .review, 19360⟩
]
def art1255 : Article := ⟨1255,"103 CMR 761.11",art1255p0⟩

-- 103 CMR 761.12 https://www.mass.gov/regulations/103-CMR-76100-access-to-therapeutic-diets-and-medical-care
def art1256p0 : Array Rule := #[
  -- (1) The Deputy Commissioner of the Administrative Services Division or his/her designee shall implement 103 CMR 761.00 as it relates to food services.
  ⟨.duty, "The Deputy Commissioner of the Administrative Services Division or his/her designee", .yes, .no, "implement 103 CMR 761.00 as it relates to food services", [], (.fact "implement 103 CMR 761.00 as it relates to food services"), .review, 19361⟩,
  -- (2) The Assistant Deputy Commissioner of Clinical Services or his/her designee shall implement 103 CMR 761.00 as it relates to health services.
  ⟨.duty, "The Assistant Deputy Commissioner of Clinical Services or his/her designee", .yes, .no, "implement 103 CMR 761.00 as it relates to health services", [], (.fact "implement 103 CMR 761.00 as it relates to health services"), .review, 19362⟩,
  -- (3) Each superintendent shall implement this policy and develop any and all necessary institutional procedures and policies.
  ⟨.duty, "Each superintendent", .yes, .no, "implement this policy and develop any and all necessary institutional procedures and policies", [], (.fact "implement this policy and develop any and all necessary institutional procedures and policies"), .review, 19363⟩
]
def art1256 : Article := ⟨1256,"103 CMR 761.12",art1256p0⟩

-- 103 CMR 761.13 https://www.mass.gov/regulations/103-CMR-76100-access-to-therapeutic-diets-and-medical-care
def art1257p0 : Array Rule := #[
  -- 103 CMR 761.00 shall be reviewed annually by the Commissioner or a designee.
  ⟨.inactive, "", .yes, .no, "103 CMR 761.00 shall be reviewed annually by the Commissioner or a designee.", [], (.fact "103 CMR 761.00 shall be reviewed annually by the Commissioner or a designee."), .withheld, 19364⟩,
  -- 761.14 Severability If an article, section, subsection, sentence, clause or phrase of 103 CMR 761.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner, or otherwise inoperative, such decision shall not affect the validity of any other article, section, subsection, clause or phrase of 103 CMR 761.00.
  ⟨.inactive, "", .yes, .no, "761.14 Severability If an article, section, subsection, sentence, clause or phrase of 103 CMR 761.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner, or otherwise inoperative, such decision shall not affect the validity of any other article, section, subsection, clause or phrase of 103 CMR 761.00.", [], (.fact "761.14 Severability If an article, section, subsection, sentence, clause or phrase of 103 CMR 761.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner, or otherwise inoperative, such decision shall not affect the validity of any other article, section, subsection, clause or phrase of 103 CMR 761.00."), .withheld, 19365⟩,
  -- REGULATORY AUTHORITY 103 CMR 761.00: M.G.L. c. 124, § 1(c), (i) and (q).
  ⟨.inactive, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 761.00: M.G.L. c. 124, § 1(c), (i) and (q).", [], (.fact "REGULATORY AUTHORITY 103 CMR 761.00: M.G.L. c. 124, § 1(c), (i) and (q)."), .withheld, 19366⟩
]
def art1257 : Article := ⟨1257,"103 CMR 761.13",art1257p0⟩

-- 103 CMR 761.14 https://www.mass.gov/doc/103-cmr-761-access-to-therapeutic-diets-and-medical-care/download
def art1258p0 : Array Rule := #[
  -- If an article, section, subsection, sentence, clause or phrase of 103 CMR 761.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner, or otherwise inoperative, such decision shall not affect the validity of any other article, section, subsection, clause or phrase of 103 CMR 761.00.
  ⟨.ban, "section, subsection, sentence, clause or phrase of 103 CMR 761.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner, or otherwise inoperative, such decision", (.fact "If an article"), .no, "affect the validity of any other article, section, subsection, clause or phrase of 103 CMR 761.00", [], (.fact "affect the validity of any other article, section, subsection, clause or phrase of 103 CMR 761.00"), .review, 19367⟩
]
def art1258 : Article := ⟨1258,"103 CMR 761.14",art1258p0⟩

-- 103 CMR 900.01 https://www.mass.gov/regulations/103-CMR-90000-county-correctional-facilities-general-provisions
def art1259p0 : Array Rule := #[
  -- 103 CMR 900.00 through 979.00 establish standards for the care and custody of all persons committed to any county correctional facility and provisions for enforcement of such standards.
  ⟨.statement, "", .yes, .no, "103 CMR 900.00 through 979.00 establish standards for the care and custody of all persons committed to any county correctional facility and provisions for enforcement of such standards.", [], (.fact "103 CMR 900.00 through 979.00 establish standards for the care and custody of all persons committed to any county correctional facility and provisions for enforcement of such standards."), .nonoperative, 19368⟩
]
def art1259 : Article := ⟨1259,"103 CMR 900.01",art1259p0⟩

-- 103 CMR 900.02 https://www.mass.gov/regulations/103-CMR-90000-county-correctional-facilities-general-provisions
def art1260p0 : Array Rule := #[
  -- 103 CMR 900.00 through 979.00 cancel all previous CMR rules and regulations, policy statements, bulletins, directives, orders and notices regarding standards for the care and custody of all persons committed/housed in any county correctional facility which are inconsistent with 103 CMR 900.00 through 979.00.
  ⟨.statement, "", .yes, .no, "103 CMR 900.00 through 979.00 cancel all previous CMR rules and regulations, policy statements, bulletins, directives, orders and notices regarding standards for the care and custody of all persons committed/housed in any county correctional facility which are inconsistent with 103 CMR 900.00 through 979.00.", [], (.fact "103 CMR 900.00 through 979.00 cancel all previous CMR rules and regulations, policy statements, bulletins, directives, orders and notices regarding standards for the care and custody of all persons committed/housed in any county correctional facility which are inconsistent with 103 CMR 900.00 through 979.00."), .nonoperative, 19369⟩
]
def art1260 : Article := ⟨1260,"103 CMR 900.02",art1260p0⟩

-- 103 CMR 900.03 https://www.mass.gov/regulations/103-CMR-90000-county-correctional-facilities-general-provisions
def art1261p0 : Array Rule := #[
  -- 103 CMR 900.00 through 979.00 are issued pursuant to M.G.L. c. 124, §§ 1(d) and (q) and c. 127, §§ 1A and 1B, and are not intended to confer any procedural or substantive rights not otherwise granted by state or federal law, nor any private cause of action.
  ⟨.statement, "", .yes, .no, "103 CMR 900.00 through 979.00 are issued pursuant to M.G.L. c. 124, §§ 1(d) and (q) and c. 127, §§ 1A and 1B, and are not intended to confer any procedural or substantive rights not otherwise granted by state or federal law, nor any private cause of action.", [], (.fact "103 CMR 900.00 through 979.00 are issued pursuant to M.G.L. c. 124, §§ 1(d) and (q) and c. 127, §§ 1A and 1B, and are not intended to confer any procedural or substantive rights not otherwise granted by state or federal law, nor any private cause of action."), .nonoperative, 19370⟩
]
def art1261 : Article := ⟨1261,"103 CMR 900.03",art1261p0⟩

-- 103 CMR 900.04 https://www.mass.gov/regulations/103-CMR-90000-county-correctional-facilities-general-provisions
def art1262p0 : Array Rule := #[
  -- If any article, section, subsection, sentence, clause, or phrase of 103 CMR 900.00 through 979.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decisions shall not affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 900.00 through 979.00.
  ⟨.ban, "section, subsection, sentence, clause, or phrase of 103 CMR 900.00 through 979.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decisions", (.fact "If any article"), .no, "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 900.00 through 979.00", [], (.fact "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 900.00 through 979.00"), .review, 19371⟩
]
def art1262 : Article := ⟨1262,"103 CMR 900.04",art1262p0⟩

-- 103 CMR 900.05 https://www.mass.gov/regulations/103-CMR-90000-county-correctional-facilities-general-provisions
def art1263p0 : Array Rule := #[
  -- All new and existing county correctional facilities shall conform to state and local fire, health, safety and building codes as required by statute, as long as compliance would not interfere with the facility maintaining the security and confinement of the detainees and/or sentenced inmates.
  ⟨.duty, "All new and existing county correctional facilities", .yes, .no, "conform to state and local fire, health, safety and building codes as required by statute, as long as compliance would not interfere with the facility maintaining the security and confinement of the detainees and/or sentenced inmates", [], (.fact "conform to state and local fire, health, safety and building codes as required by statute, as long as compliance would not interfere with the facility maintaining the security and confinement of the detainees and/or sentenced inmates"), .review, 19372⟩
]
def art1263 : Article := ⟨1263,"103 CMR 900.05",art1263p0⟩

-- 103 CMR 900.06 https://www.mass.gov/regulations/103-CMR-90000-county-correctional-facilities-general-provisions
def art1264p0 : Array Rule := #[
  -- Nothing contained in 103 CMR 900.00 through 979.00 shall prohibit the Sheriff/county officials operating county correctional facilities from adopting standards and requirements governing their own employees and facilities, provided such standards and requirements are not inconsistent with 103 CMR 900.00 through 979.00 or other applicable law.
  ⟨.duty, "Nothing contained in 103 CMR 900.00 through 979.00", .yes, .no, "prohibit the Sheriff/county officials operating county correctional facilities from adopting standards and requirements governing their own employees and facilities, provided such standards and requirements are not inconsistent with 103 CMR 900.00 through 979.00 or other applicable law", [], (.fact "prohibit the Sheriff/county officials operating county correctional facilities from adopting standards and requirements governing their own employees and facilities, provided such standards and requirements are not inconsistent with 103 CMR 900.00 through 979.00 or other applicable law"), .review, 19373⟩
]
def art1264 : Article := ⟨1264,"103 CMR 900.06",art1264p0⟩

-- 103 CMR 900.07 https://www.mass.gov/regulations/103-CMR-90000-county-correctional-facilities-general-provisions
def art1265p0 : Array Rule := #[
  -- No person confined at any county correctional facility shall be denied the equal protection of the law nor shall be subject to discriminatory treatment on the basis of race, religion, creed, sex, sexual orientation, handicap or national origin.
  ⟨.ban, "person confined at any county correctional facility", (.fact "subject to discriminatory treatment on the basis of race, religion, creed, sex, sexual orientation, handicap or national origin"), .no, "be denied the equal protection of the law nor shall be", [], (.fact "be denied the equal protection of the law nor shall be"), .review, 19374⟩
]
def art1265 : Article := ⟨1265,"103 CMR 900.07",art1265p0⟩

-- 103 CMR 900.08 https://www.mass.gov/regulations/103-CMR-90000-county-correctional-facilities-general-provisions
def art1266p0 : Array Rule := #[
  -- 103 CMR 900.00 through 979.00 apply to all county correctional facilities and employees.
  ⟨.scope, "103 CMR 900.00 through 979.00", .yes, .no, "all county correctional facilities and employees", [], (.fact "all county correctional facilities and employees"), .review, 19375⟩
]
def art1266 : Article := ⟨1266,"103 CMR 900.08",art1266p0⟩

-- 103 CMR 900.09 https://www.mass.gov/regulations/103-CMR-90000-county-correctional-facilities-general-provisions
def art1267p0 : Array Rule := #[
  -- 103 CMR 900.00 through 979.00 shall be maintained at each county correctional facility and shall be accessible to all employees.
  ⟨.duty, "103 CMR 900.00 through 979.00", .yes, .no, "be maintained at each county correctional facility and shall be accessible to all employees", [], (.both (.fact "be maintained at each county correctional facility") (.fact "be accessible to all employees")), .review, 19376⟩,
  -- When appropriate and applicable, 103 CMR 900.00 through 979.00 are to be accessible to inmates.
  ⟨.statement, "", .yes, .no, "When appropriate and applicable, 103 CMR 900.00 through 979.00 are to be accessible to inmates.", [], (.fact "When appropriate and applicable, 103 CMR 900.00 through 979.00 are to be accessible to inmates."), .nonoperative, 19377⟩
]
def art1267 : Article := ⟨1267,"103 CMR 900.09",art1267p0⟩

-- 103 CMR 900.10 https://www.mass.gov/regulations/103-CMR-90000-county-correctional-facilities-general-provisions
def art1268p0 : Array Rule := #[
  -- (1) The Sheriff shall implement and monitor 103 CMR 900.00 through 979.00 throughout each county correctional system.
  ⟨.duty, "The Sheriff", .yes, .no, "implement and monitor 103 CMR 900.00 through 979.00 throughout each county correctional system", [], (.fact "implement and monitor 103 CMR 900.00 through 979.00 throughout each county correctional system"), .review, 19378⟩,
  -- (2) Each Sheriff or facility administrator shall implement and monitor 103 CMR 900.00 through 979.00 at his/her facility.
  ⟨.duty, "Each Sheriff or facility administrator", .yes, .no, "implement and monitor 103 CMR 900.00 through 979.00 at his/her facility", [], (.fact "implement and monitor 103 CMR 900.00 through 979.00 at his/her facility"), .review, 19379⟩
]
def art1268 : Article := ⟨1268,"103 CMR 900.10",art1268p0⟩

-- 103 CMR 900.11 https://www.mass.gov/regulations/103-CMR-90000-county-correctional-facilities-general-provisions
def art1269p0 : Array Rule := #[
  -- 103 CMR 900.00 through 979.00 shall be reviewed at least annually from the effective date by the Commissioner or designee.
  ⟨.duty, "103 CMR 900.00 through 979.00", .yes, .no, "be reviewed at least annually from the effective date by the Commissioner or designee", [], (.fact "be reviewed at least annually from the effective date by the Commissioner or designee"), .review, 19380⟩,
  -- The party or parties shall conduct the review, in cooperation with the Massachusetts Sheriffs' Association, and shall develop a memorandum to the Commissioner with a copy to the Central Policy file indicating revisions, additions or deletions, and recommend actions for the Commissioner's written approval.
  ⟨.duty, "The party or parties", .yes, .no, "conduct the review, in cooperation with the Massachusetts Sheriffs' Association, and shall develop a memorandum to the Commissioner with a copy to the Central Policy file indicating revisions, additions or deletions, and recommend actions for the Commissioner's written approval", [], (.both (.fact "conduct the review, in cooperation with the Massachusetts Sheriffs' Association,") (.fact "develop a memorandum to the Commissioner with a copy to the Central Policy file indicating revisions, additions or deletions, and recommend actions for the Commissioner's written approval")), .review, 19381⟩,
  -- A Massachusetts Sheriffs’ Association (MSA) position statement on any matter included in the review shall, upon request of the MSA, be included with the memorandum to the Commissioner.
  ⟨.duty, "A Massachusetts Sheriffs’ Association (MSA) position statement on any matter included in the review", (.fact "upon request of the MSA"), .no, "be included with the memorandum to the Commissioner", [], (.fact "be included with the memorandum to the Commissioner"), .review, 19382⟩,
  -- REGULATORY AUTHORITY 103 CMR 900.00: M.G.L. c. 124, § (1), (c), (d) and (q);
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 900.00: M.G.L. c. 124, § (1), (c), (d) and (q);", [], (.fact "REGULATORY AUTHORITY 103 CMR 900.00: M.G.L. c. 124, § (1), (c), (d) and (q);"), .nonoperative, 19383⟩,
  -- c. 127, §§ 1A and 1B.
  ⟨.statement, "", .yes, .no, "c. 127, §§ 1A and 1B.", [], (.fact "c. 127, §§ 1A and 1B."), .nonoperative, 19384⟩
]
def art1269 : Article := ⟨1269,"103 CMR 900.11",art1269p0⟩

-- 103 CMR 901.01 https://www.mass.gov/regulations/103-CMR-90100-county-correctional-facilities-application-of-standards
def art1270p0 : Array Rule := #[
  -- 103 CMR 900.00 through 979.00 shall applyto anycorrectional facility subject to the control of a sheriff.
  ⟨.duty, "103 CMR 900.00 through 979.00", (.fact "subject to the control of a sheriff"), .no, "applyto anycorrectional facility", [], (.fact "applyto anycorrectional facility"), .review, 19385⟩,
  -- 103 CMR 900.00 through 979.00 shall not apply to police station houses or lock-ups which provide brief pre-arraignment custody.
  ⟨.exceptionRule, "103 CMR 900.00 through 979.00", .yes, .no, "to police station houses or lock-ups which provide brief pre-arraignment custody", [], (.fact "to police station houses or lock-ups which provide brief pre-arraignment custody"), .review, 19386⟩
]
def art1270 : Article := ⟨1270,"103 CMR 901.01",art1270p0⟩

-- 103 CMR 901.02 https://www.mass.gov/regulations/103-CMR-90100-county-correctional-facilities-application-of-standards
def art1271p0 : Array Rule := #[
  -- The Commissioner or designee shall visit and inspect each county correctional facility to determine compliance with 103 CMR 900.00 through 979.00 at least once every six months.
  ⟨.duty, "The Commissioner or designee", .yes, .no, "visit and inspect each county correctional facility to determine compliance with 103 CMR 900.00 through 979.00 at least once every six months", [], (.fact "visit and inspect each county correctional facility to determine compliance with 103 CMR 900.00 through 979.00 at least once every six months"), .review, 19387⟩,
  -- The results of the inspection shall be documented in a draft audit report, which shall be sent from the Commissioner to the Sheriff.
  ⟨.duty, "The results of the inspection", .yes, .no, "be documented in a draft audit report, which shall be sent from the Commissioner to the Sheriff", [], (.fact "be documented in a draft audit report, which shall be sent from the Commissioner to the Sheriff"), .review, 19388⟩,
  -- The draft report shall be followed by the final audit report.
  ⟨.duty, "The draft report", .yes, .no, "be followed by the final audit report", [], (.fact "be followed by the final audit report"), .review, 19389⟩
]
def art1271 : Article := ⟨1271,"103 CMR 901.02",art1271p0⟩

-- 103 CMR 901.03 https://www.mass.gov/regulations/103-CMR-90100-county-correctional-facilities-application-of-standards
def art1272p0 : Array Rule := #[
  -- Each standard has a weight of either "required" or "recommended".
  ⟨.statement, "", .yes, .no, "Each standard has a weight of either \"required\" or \"recommended\".", [], (.fact "Each standard has a weight of either \"required\" or \"recommended\"."), .nonoperative, 19390⟩,
  -- Required standards, noted by the term "Required" in text, are directly related to conditions or situations of life, health, and safety of any sentenced individual or pre-trial detainee housed in a county correctional facility, employees or the public.
  ⟨.statement, "", .yes, .no, "Required standards, noted by the term \"Required\" in text, are directly related to conditions or situations of life, health, and safety of any sentenced individual or pre-trial detainee housed in a county correctional facility, employees or the public.", [], (.fact "Required standards, noted by the term \"Required\" in text, are directly related to conditions or situations of life, health, and safety of any sentenced individual or pre-trial detainee housed in a county correctional facility, employees or the public."), .nonoperative, 19391⟩,
  -- There are 34 required standards and without exception, efforts shall be made to meet and maintain these standards.
  ⟨.duty, "There are 34 required standards and without exception, efforts", .yes, .no, "be made to meet and maintain these standards", [], (.fact "be made to meet and maintain these standards"), .review, 19392⟩,
  -- The remaining standards are recommended and the facility should strive to comply.
  ⟨.procedure, "The remaining standards are recommended and the facility", .yes, .no, "strive to comply", [], (.fact "strive to comply"), .review, 19393⟩,
  -- Every effort shall be made to maintain compliance at the level designated by the standards.
  ⟨.duty, "Every effort", .yes, .no, "be made to maintain compliance at the level designated by the standards", [], (.fact "be made to maintain compliance at the level designated by the standards"), .review, 19394⟩
]
def art1272 : Article := ⟨1272,"103 CMR 901.03",art1272p0⟩

-- 103 CMR 901.04 https://www.mass.gov/regulations/103-CMR-90100-county-correctional-facilities-application-of-standards
def art1273p0 : Array Rule := #[
  -- (1) Any Sheriff or facility administrator of a county correctional facility in existence on the effective date of 103 CMR 900.00 through 979.00 may apply in writing to the Commissioner for a waiver of one or more standards of 103 CMR 900.00 through 979.00, where existing facilities prevent compliance, and when the following conditions exist:
  ⟨.permission, "Any Sheriff or facility administrator of a county correctional facility in existence on the effective date of 103 CMR 900.00 through 979.00", (.both (.fact "where existing facilities prevent compliance,") (.fact "when the following conditions exist")), .no, "apply in writing to the Commissioner for a waiver of one or more standards of 103 CMR 900.00 through 979.00", [], (.fact "apply in writing to the Commissioner for a waiver of one or more standards of 103 CMR 900.00 through 979.00"), .review, 19395⟩,
  -- (a) non-compliance with the standard does not adversely affect the life, health and safety of staff or inmates or the constitutional operation of the facility;
  ⟨.statement, "", .yes, .no, "(a) non-compliance with the standard does not adversely affect the life, health and safety of staff or inmates or the constitutional operation of the facility;", [], (.fact "(a) non-compliance with the standard does not adversely affect the life, health and safety of staff or inmates or the constitutional operation of the facility;"), .nonoperative, 19396⟩,
  -- and, (b) overall facility programming compensates for conditions resulting in non-compliance with the standard.
  ⟨.statement, "", .yes, .no, "and, (b) overall facility programming compensates for conditions resulting in non-compliance with the standard.", [], (.fact "and, (b) overall facility programming compensates for conditions resulting in non-compliance with the standard."), .nonoperative, 19397⟩,
  -- (2) The application for waiver shall cite each standard requested to be waived, state the reasons why compliance cannot be achieved, and describe steps to be taken to achieve as nearly as possible through alternative means the purpose of each standard requested to be waived.
  ⟨.duty, "The application for waiver", .yes, .no, "cite each standard requested to be waived, state the reasons why compliance cannot be achieved, and describe steps to be taken to achieve as nearly as possible through alternative means the purpose of each standard requested to be waived", [], (.fact "cite each standard requested to be waived, state the reasons why compliance cannot be achieved, and describe steps to be taken to achieve as nearly as possible through alternative means the purpose of each standard requested to be waived"), .review, 19398⟩,
  -- (3) Upon receipt of a written application for waiver, the Commissioner shall by written decision expeditiously grant or deny said application.
  ⟨.duty, "the Commissioner", (.fact "Upon receipt of a written application for waiver"), .no, "by written decision expeditiously grant or deny said application", [], (.fact "by written decision expeditiously grant or deny said application"), .review, 19399⟩,
  -- The Commissioner shall grant an application for waiver only where it is found that compliance cannot be achieved and that feasible steps have been designed to achieve as nearly as possible through alternative means the purpose of the standard.
  ⟨.duty, "The Commissioner", (.fact "where it is found that compliance cannot be achieved and that feasible steps have been designed to achieve as nearly as possible through alternative means the purpose of the standard"), .no, "grant an application for waiver only", [], (.fact "grant an application for waiver only"), .review, 19400⟩,
  -- (4) Granted waivers shall be reviewed at least annually by the Commissioner or designee to determine if conditions and circumstances are still existing to justify the waiver.
  ⟨.duty, "Granted waivers", (.fact "if conditions and circumstances are still existing to justify the waiver"), .no, "be reviewed at least annually by the Commissioner or designee to determine", [], (.fact "be reviewed at least annually by the Commissioner or designee to determine"), .review, 19401⟩
]
def art1273 : Article := ⟨1273,"103 CMR 901.04",art1273p0⟩

-- 103 CMR 901.05 https://www.mass.gov/regulations/103-CMR-90100-county-correctional-facilities-application-of-standards
def art1274p0 : Array Rule := #[
  -- Any Sheriff of any existing, new, or proposed county correctional facility in which increases in inmate population may prevent compliance with one or more sections of 103 CMR 900.00 through 979.00 may apply in writing to the Commissioner for a waiver of such regulations.
  ⟨.permission, "Any Sheriff of any existing, new, or proposed county correctional facility in", (.fact "which increases in inmate population"), .no, "prevent compliance with one or more sections of 103 CMR 900.00 through 979.00 may apply in writing to the Commissioner for a waiver of such regulations", [], (.fact "prevent compliance with one or more sections of 103 CMR 900.00 through 979.00 may apply in writing to the Commissioner for a waiver of such regulations"), .review, 19402⟩,
  -- (1) The application for such a waiver shall conform with the requirements set forth in 103 CMR 901.04(2).
  ⟨.duty, "The application for such a waiver", .yes, .no, "conform with the requirements set forth in 103 CMR 901.04(2)", [], (.fact "conform with the requirements set forth in 103 CMR 901.04(2)"), .review, 19403⟩,
  -- (2) The granting or denial of such a waiver shall be governed by the procedures set forth in 103 CMR 901.04(3).
  ⟨.duty, "The granting or denial of such a waiver", .yes, .no, "be governed by the procedures set forth in 103 CMR 901.04(3)", [], (.fact "be governed by the procedures set forth in 103 CMR 901.04(3)"), .review, 19404⟩,
  -- The duration of such a waiver shall be at the discretion of the Commissioner.
  ⟨.duty, "The duration of such a waiver", .yes, .no, "be at the discretion of the Commissioner", [], (.fact "be at the discretion of the Commissioner"), .review, 19405⟩
]
def art1274 : Article := ⟨1274,"103 CMR 901.05",art1274p0⟩

-- 103 CMR 901.06 https://www.mass.gov/regulations/103-CMR-90100-county-correctional-facilities-application-of-standards
def art1275p0 : Array Rule := #[
  -- The Sheriff or facility administrator shall have the power to suspend any of 103 CMR 900.00 through 979.00 in the event of an emergency for the duration of said emergency;
  ⟨.duty, "The Sheriff or facility administrator", .yes, .no, "have the power to suspend any of 103 CMR 900.00 through 979.00 in the event of an emergency for the duration of said emergency", [], (.fact "have the power to suspend any of 103 CMR 900.00 through 979.00 in the event of an emergency for the duration of said emergency"), .review, 19406⟩,
  -- provided, that: (1) Only such sections as are directly affected by the emergency may be suspended;
  ⟨.permission, "provided", (.fact "that: (1) Only such sections as are directly affected by the emergency"), .no, "be suspended", [], (.fact "be suspended"), .review, 19407⟩,
  -- (2) The suspension shall continue no longer than is required by the emergency;
  ⟨.duty, "The suspension", .yes, .no, "continue no longer than is required by the emergency", [], (.fact "continue no longer than is required by the emergency"), .review, 19408⟩,
  -- (3) The Sheriff or facility administrator shall immediately notify the Commissioner of the suspension of any regulations;
  ⟨.duty, "The Sheriff or facility administrator", .yes, .no, "immediately notify the Commissioner of the suspension of any regulations", [], (.fact "immediately notify the Commissioner of the suspension of any regulations"), .review, 19409⟩,
  -- and, (4) The Sheriff or facility administrator shall within a reasonable period of time send to the Commissioner, or designee, written notification of the suspension of any regulations setting forth the reasons for the suspension.
  ⟨.duty, "and, (4) The Sheriff or facility administrator", .yes, .no, "within a reasonable period of time send to the Commissioner, or designee, written notification of the suspension of any regulations setting forth the reasons for the suspension", [], (.fact "within a reasonable period of time send to the Commissioner, or designee, written notification of the suspension of any regulations setting forth the reasons for the suspension"), .review, 19410⟩,
  -- In no event shall such a suspension continue more than five days without a review by the Commissioner, who shall specify a time limitation.
  ⟨.duty, "In no event", .yes, .no, "such a suspension continue more than five days without a review by the Commissioner, who shall specify a time limitation", [⟨"more than five days",.gt,5,1,"day"⟩], (.fact "such a suspension continue more than five days without a review by the Commissioner, who shall specify a time limitation"), .review, 19411⟩,
  -- REGULATORY AUTHORITY 103 CMR 901.00: M.G.L. c. 124, § (1), (c), (d) and (q);
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 901.00: M.G.L. c. 124, § (1), (c), (d) and (q);", [], (.fact "REGULATORY AUTHORITY 103 CMR 901.00: M.G.L. c. 124, § (1), (c), (d) and (q);"), .nonoperative, 19412⟩,
  -- c. 127, §§ 1A and 1B.
  ⟨.statement, "", .yes, .no, "c. 127, §§ 1A and 1B.", [], (.fact "c. 127, §§ 1A and 1B."), .nonoperative, 19413⟩
]
def art1275 : Article := ⟨1275,"103 CMR 901.06",art1275p0⟩

-- 103 CMR 902.01 https://www.mass.gov/regulations/103-CMR-90200-county-correctional-facilities-definitions
def art1276p0 : Array Rule := #[
  -- As used throughout the 103 CMR 900 through 979.00, unless the context otherwise requires, the following words shall have the following meanings.
  ⟨.duty, "As used throughout the 103 CMR 900 through 979.00, the following words", .yes, (.fact "unless the context otherwise requires"), "have the following meanings", [], (.fact "have the following meanings"), .review, 19414⟩,
  -- Additions. A constructed addition that increases the rated capacity of a correctional facility in operation on the effective date of 103 CMR 900.00 through 979.00.
  ⟨.definition, "Additions", .yes, .no, "A constructed addition that increases the rated capacity of a correctional facility in operation on the effective date of 103 CMR 900.00 through 979.00", [], (.fact "A constructed addition that increases the rated capacity of a correctional facility in operation on the effective date of 103 CMR 900.00 through 979.00"), .review, 19415⟩,
  -- Administrative Segregation. A form of segregation from the general population administered by a classification committee or other authorized group or authority, when the continued presence of the inmate in general population would pose a serious threat to life, property, self, staff or other inmates, or to the security or orderly running of the facility.
  ⟨.definition, "Administrative Segregation", (.fact "when the continued presence of the inmate in general population would pose a serious threat to life, property, self, staff or other inmates, or to the security or orderly running of the facility"), .no, "A form of segregation from the general population administered by a classification committee or other authorized group or authority", [], (.fact "A form of segregation from the general population administered by a classification committee or other authorized group or authority"), .review, 19416⟩,
  -- Audit Report. The second of two written reports to be completed by the auditors after conducting a county facility audit.
  ⟨.definition, "Audit Report", .yes, .no, "The second of two written reports to be completed by the auditors after conducting a county facility audit", [], (.fact "The second of two written reports to be completed by the auditors after conducting a county facility audit"), .review, 19417⟩,
  -- The audit report is disseminated to the Sheriff of the audited facility by the Commissioner.
  ⟨.statement, "", .yes, .no, "The audit report is disseminated to the Sheriff of the audited facility by the Commissioner.", [], (.fact "The audit report is disseminated to the Sheriff of the audited facility by the Commissioner."), .nonoperative, 19418⟩,
  -- Appeal. A mechanism for inmates to request review of a decision to a higher authority.
  ⟨.definition, "Appeal", .yes, .no, "A mechanism for inmates to request review of a decision to a higher authority", [], (.fact "A mechanism for inmates to request review of a decision to a higher authority"), .review, 19419⟩,
  -- Audio/Visual Electronic Surveillance.
  ⟨.statement, "", .yes, .no, "Audio/Visual Electronic Surveillance.", [], (.fact "Audio/Visual Electronic Surveillance."), .nonoperative, 19420⟩,
  -- Electronic equipment that allow an individual to listen or view an activity utilizing closed circuit television or audio listening equipment.
  ⟨.statement, "", .yes, .no, "Electronic equipment that allow an individual to listen or view an activity utilizing closed circuit television or audio listening equipment.", [], (.fact "Electronic equipment that allow an individual to listen or view an activity utilizing closed circuit television or audio listening equipment."), .nonoperative, 19421⟩,
  -- Authority Having Jurisdiction (AHJ).
  ⟨.statement, "", .yes, .no, "Authority Having Jurisdiction (AHJ).", [], (.fact "Authority Having Jurisdiction (AHJ)."), .nonoperative, 19422⟩,
  -- An agency or a representative of any agency, that has authority to regulate or inspect a specific functional activity or an operation of a county correctional facility.
  ⟨.scope, "An agency or a representative of any agency", (.fact "that has authority to"), .no, "or inspect a specific functional activity or an operation of a county correctional facility", [], (.fact "or inspect a specific functional activity or an operation of a county correctional facility"), .review, 19423⟩,
  -- The authority having jurisdiction may be a state or local fire authority, a state or local health authority, the Massachusetts Department of Labor, state or local building and utility inspectors, or other statutory authorities.
  ⟨.permission, "The authority having jurisdiction", .yes, .no, "be a state or local fire authority, a state or local health authority, the Massachusetts Department of Labor, state or local building and utility inspectors, or other statutory authorities", [], (.fact "be a state or local fire authority, a state or local health authority, the Massachusetts Department of Labor, state or local building and utility inspectors, or other statutory authorities"), .review, 19424⟩,
  -- Awaiting Action Status. The confinement of an inmate in an individual cell, which may be in the inmate's designated housing unit or in a special management unit, until an investigation is completed or hearing is held relative to a disciplinary, administrative, or classification matter, including protective custody issues.
  ⟨.permission, "Awaiting Action Status. The confinement of an inmate in an individual cell", (.fact "which"), .no, "be in the inmate's designated housing unit or in a special management unit, until an investigation is completed or hearing is held relative to a disciplinary, administrative, or classification matter, including protective custody issues", [], (.fact "be in the inmate's designated housing unit or in a special management unit, until an investigation is completed or hearing is held relative to a disciplinary, administrative, or classification matter, including protective custody issues"), .review, 19425⟩,
  -- Such confinement shall not be punitive and should only be used when necessary to ensure the safety of the inmate, staff or other inmates, or the security of the correctional facility.
  ⟨.ban, "Such confinement", (.fact "when necessary to ensure the safety of the inmate, staff or other inmates, or the security of the correctional facility"), .no, "be punitive and should only be used", [], (.fact "be punitive and should only be used"), .review, 19426⟩,
  -- Building Code. Code regulating all buildings and structures in the Commonwealth as established in 780 CMR: Massachusetts State Building Code.
  ⟨.statement, "", .yes, .no, "Building Code. Code regulating all buildings and structures in the Commonwealth as established in 780 CMR: Massachusetts State Building Code.", [], (.fact "Building Code. Code regulating all buildings and structures in the Commonwealth as established in 780 CMR: Massachusetts State Building Code."), .nonoperative, 19427⟩,
  -- The Code is administered by inspectors of the Department of Public Safety or local building inspectors according to jurisdictional authority.
  ⟨.statement, "", .yes, .no, "The Code is administered by inspectors of the Department of Public Safety or local building inspectors according to jurisdictional authority.", [], (.fact "The Code is administered by inspectors of the Department of Public Safety or local building inspectors according to jurisdictional authority."), .nonoperative, 19428⟩,
  -- Caustic Material. A substance capable of destroying or eating away by chemical reaction (e.g.: lye, caustic soda, sulfuric acid).
  ⟨.definition, "Caustic Material", .yes, .no, "A substance capable of destroying or eating away by chemical reaction (e.g.: lye, caustic soda, sulfuric acid)", [], (.fact "A substance capable of destroying or eating away by chemical reaction (e.g.: lye, caustic soda, sulfuric acid)"), .review, 19429⟩,
  -- Certification/Certified. A process by which an individual has specifically trained to administer a specific task or activity based on established criteria (e.g.: CPR certification, K-9 dog certification, training certification, certified clergy).
  ⟨.statement, "", .yes, .no, "Certification/Certified. A process by which an individual has specifically trained to administer a specific task or activity based on established criteria (e.g.: CPR certification, K-9 dog certification, training certification, certified clergy).", [], (.fact "Certification/Certified. A process by which an individual has specifically trained to administer a specific task or activity based on established criteria (e.g.: CPR certification, K-9 dog certification, training certification, certified clergy)."), .nonoperative, 19430⟩,
  -- Chief Custody Officer. The highest ranking security officer on a specific shift.
  ⟨.definition, "Chief Custody Officer", .yes, .no, "The highest ranking security officer on a specific shift", [], (.fact "The highest ranking security officer on a specific shift"), .review, 19431⟩,
  -- Citizen Initiated Petition. A special certification under M.G.L. c. 6, § 172(c) which allows “persons with an articulated fear of physical harm” from a specific offender to receive notice of that offender’s release.
  ⟨.definition, "Citizen Initiated Petition", .yes, .no, "A special certification under M.G.L. c. 6, § 172(c) which allows “persons with an articulated fear of physical harm” from a specific offender to receive notice of that offender’s release", [], (.fact "A special certification under M.G.L. c. 6, § 172(c) which allows “persons with an articulated fear of physical harm” from a specific offender to receive notice of that offender’s release"), .review, 19432⟩,
  -- Classification. A system by which the security and program needs of each individual for whom confinement was ordered is determined.
  ⟨.definition, "Classification", .yes, .no, "A system by which the security and program needs of each individual for whom confinement was ordered is determined", [], (.fact "A system by which the security and program needs of each individual for whom confinement was ordered is determined"), .review, 19433⟩,
  -- These needs are regularly assessed and monitored.
  ⟨.statement, "", .yes, .no, "These needs are regularly assessed and monitored.", [], (.fact "These needs are regularly assessed and monitored."), .nonoperative, 19434⟩,
  -- Combustible Material. A substance with a flash point at or above 100°F classified as a class II or III substance by National Fire Protection Association (NFPA) (e.g.: diesel fuel, motor oil, cleaning solvents, paints, mineral oil, sunray conditioner).
  ⟨.definition, "Combustible Material", .yes, .no, "A substance with a flash point at or above 100°F classified as a class II or III substance by National Fire Protection Association (NFPA) (e.g.: diesel fuel, motor oil, cleaning solvents, paints, mineral oil, sunray conditioner)", [], (.fact "A substance with a flash point at or above 100°F classified as a class II or III substance by National Fire Protection Association (NFPA) (e.g.: diesel fuel, motor oil, cleaning solvents, paints, mineral oil, sunray conditioner)"), .review, 19435⟩,
  -- Commissioner. The commissioner of correction.
  ⟨.definition, "Commissioner", .yes, .no, "The commissioner of correction", [], (.fact "The commissioner of correction"), .review, 19436⟩,
  -- Community Release. An inmate’s release into the community in order to participate in work release, educational/vocational release, or the furlough program in accordance with the Massachusetts General Laws and/or applicable regulations contained in 103 CMR 900.000 through 979.000.
  ⟨.definition, "Community Release", .yes, .no, "An inmate’s release into the community in order to participate in work release, educational/vocational release, or the furlough program in accordance with the Massachusetts General Laws and/or applicable regulations contained in 103 CMR 900.000 through 979.000", [], (.fact "An inmate’s release into the community in order to participate in work release, educational/vocational release, or the furlough program in accordance with the Massachusetts General Laws and/or applicable regulations contained in 103 CMR 900.000 through 979.000"), .review, 19437⟩
]
def art1276p1 : Array Rule := #[
  -- Community Release Facility. A county correctional facility that provides housing and programming for participants of Work Release, Pre-release, or Alcohol Treatment Programs.
  ⟨.definition, "Community Release Facility", .yes, .no, "A county correctional facility that provides housing and programming for participants of Work Release, Pre-release, or Alcohol Treatment Programs", [], (.fact "A county correctional facility that provides housing and programming for participants of Work Release, Pre-release, or Alcohol Treatment Programs"), .review, 19438⟩,
  -- Confidentiality Of Records (Inmate, Medical, Personnel).
  ⟨.statement, "", .yes, .no, "Confidentiality Of Records (Inmate, Medical, Personnel).", [], (.fact "Confidentiality Of Records (Inmate, Medical, Personnel)."), .nonoperative, 19439⟩,
  -- Information concerning an individual staff member or inmate (e.g.: medical, criminal, legal, application, pay status (not confidential unless employee was the victim of an adjudicated crime or a victim of domestic violence, sexual assault or rape, and has asked for an exemption), classification.) that must be secured in a proper fire-proof cabinet with limited access in order to protect from theft, loss, tampering and destruction.
  ⟨.duty, "Information concerning an individual staff member or inmate (e.g.: medical, criminal, legal, application, pay status (not confidential sexual assault or rape, and has asked for an exemption), classification.)", (.fact "that"), (.fact "unless employee was the victim of an adjudicated crime or a victim of domestic violence"), "be secured in a proper fire-proof cabinet with limited access in order to protect from theft, loss, tampering and destruction", [], (.fact "be secured in a proper fire-proof cabinet with limited access in order to protect from theft, loss, tampering and destruction"), .review, 19440⟩,
  -- Policy should specify both those persons authorized to use records and the purpose for such use.
  ⟨.procedure, "Policy", .yes, .no, "specify both those persons authorized to use records and the purpose for such use", [], (.fact "specify both those persons authorized to use records and the purpose for such use"), .review, 19441⟩,
  -- Continuous Access. Inmate access to a specified area at all times without staff assistance.
  ⟨.statement, "", .yes, .no, "Continuous Access. Inmate access to a specified area at all times without staff assistance.", [], (.fact "Continuous Access. Inmate access to a specified area at all times without staff assistance."), .nonoperative, 19442⟩,
  -- Contraband. Any item(s) not approved for retention by an inmate at a county correctional facility.
  ⟨.definition, "Contraband", .yes, .no, "Any item(s) not approved for retention by an inmate at a county correctional facility", [], (.fact "Any item(s) not approved for retention by an inmate at a county correctional facility"), .review, 19443⟩,
  -- Correspondence. Any form of written communication mailed to or from an individual committed to a county correctional facility.
  ⟨.definition, "Correspondence", .yes, .no, "Any form of written communication mailed to or from an individual committed to a county correctional facility", [], (.fact "Any form of written communication mailed to or from an individual committed to a county correctional facility"), .review, 19444⟩,
  -- County Correctional Facility. Any building, enclosure, space or structure that is owned, operated, administered or subject to the control of a county of the commonwealth, used for the custody, control and rehabilitation of committed offenders and of such other persons as may be placed in custody therein in accordance with law.
  ⟨.permission, "County Correctional Facility. Any building, enclosure, space or structure", (.both (.fact "subject to the control of a county of the commonwealth") (.fact "that is owned, operated, administered or used for the custody, control and rehabilitation of committed offenders and of such other persons as")), .no, "be placed in custody therein in accordance with law", [], (.fact "be placed in custody therein in accordance with law"), .review, 19445⟩,
  -- Criminal Offender Record Information (CORI).
  ⟨.statement, "", .yes, .no, "Criminal Offender Record Information (CORI).", [], (.fact "Criminal Offender Record Information (CORI)."), .nonoperative, 19446⟩,
  -- Records or data in any communicable form compiled by a criminal justice agency which concerns an identifiable individual and relates to the nature or disposition of a criminal charge, an arrest, a pre-trial proceeding, other judicial proceeding, sentencing, incarceration, rehabilitation, or release (not to include evaluative information, intelligence or investigative information or statistical reports where individuals are not identified).
  ⟨.inclusion, "Records or data in any communicable form compiled by a criminal justice agency", (.both (.fact "where individuals are not identified)") (.fact "which concerns an identifiable individual and relates to the nature or disposition of a criminal charge, an arrest, a pre-trial proceeding, other judicial proceeding, sentencing, incarceration, rehabilitation, or release (not to")), .no, "evaluative information, intelligence or investigative information or statistical reports", [], (.fact "evaluative information, intelligence or investigative information or statistical reports"), .review, 19447⟩,
  -- Decibels (db). Unit of measure requirements to determine sound levels.
  ⟨.statement, "", .yes, .no, "Decibels (db). Unit of measure requirements to determine sound levels.", [], (.fact "Decibels (db). Unit of measure requirements to determine sound levels."), .nonoperative, 19448⟩,
  -- Department/Division Head. A staff person in a management/supervisory position who is responsible for overseeing a specific function/operation within a facility (e.g.: security, food services, classification).
  ⟨.statement, "", .yes, .no, "Department/Division Head. A staff person in a management/supervisory position who is responsible for overseeing a specific function/operation within a facility (e.g.: security, food services, classification).", [], (.fact "Department/Division Head. A staff person in a management/supervisory position who is responsible for overseeing a specific function/operation within a facility (e.g.: security, food services, classification)."), .nonoperative, 19449⟩,
  -- Designated Holding Area. Area(s) designated by a Sheriff/facility administrator to provide a safe and secure place(s) to evacuate inmates during an emergency.
  ⟨.statement, "", .yes, .no, "Designated Holding Area. Area(s) designated by a Sheriff/facility administrator to provide a safe and secure place(s) to evacuate inmates during an emergency.", [], (.fact "Designated Holding Area. Area(s) designated by a Sheriff/facility administrator to provide a safe and secure place(s) to evacuate inmates during an emergency."), .nonoperative, 19450⟩,
  -- Designee/Designated Staff. A staff person named by a higher authority to be responsible for the performance of a specific task or to oversee a specific function.
  ⟨.statement, "", .yes, .no, "Designee/Designated Staff. A staff person named by a higher authority to be responsible for the performance of a specific task or to oversee a specific function.", [], (.fact "Designee/Designated Staff. A staff person named by a higher authority to be responsible for the performance of a specific task or to oversee a specific function."), .nonoperative, 19451⟩,
  -- Disabled Person. Any individual with a disability or who has a physical or mental impairment which substantially limits one or more “major life activities”;
  ⟨.definition, "Disabled Person", .yes, .no, "Any individual with a disability or who has a physical or mental impairment which substantially limits one or more “major life activities”", [], (.fact "Any individual with a disability or who has a physical or mental impairment which substantially limits one or more “major life activities”"), .review, 19452⟩,
  -- has a record of such an impairment;
  ⟨.statement, "", .yes, .no, "has a record of such an impairment;", [], (.fact "has a record of such an impairment;"), .nonoperative, 19453⟩,
  -- or is regarded as having such an impairment.
  ⟨.statement, "", .yes, .no, "or is regarded as having such an impairment.", [], (.fact "or is regarded as having such an impairment."), .nonoperative, 19454⟩,
  -- Major life activities include: caring for oneself, performing manual tasks, walking, seeing, hearing, speaking, breathing, learning and working.
  ⟨.inclusion, "Major life activities", .yes, .no, "caring for oneself, performing manual tasks, walking, seeing, hearing, speaking, breathing, learning and working", [], (.fact "caring for oneself, performing manual tasks, walking, seeing, hearing, speaking, breathing, learning and working"), .review, 19455⟩,
  -- A qualified individual with a disability meets the essential eligibility requirements for the receipt of services or participation in programs offered by a public entity;
  ⟨.statement, "", .yes, .no, "A qualified individual with a disability meets the essential eligibility requirements for the receipt of services or participation in programs offered by a public entity;", [], (.fact "A qualified individual with a disability meets the essential eligibility requirements for the receipt of services or participation in programs offered by a public entity;"), .nonoperative, 19456⟩,
  -- or is able to perform the essential functions of the job with or without reasonable accommodations.
  ⟨.statement, "", .yes, .no, "or is able to perform the essential functions of the job with or without reasonable accommodations.", [], (.fact "or is able to perform the essential functions of the job with or without reasonable accommodations."), .nonoperative, 19457⟩,
  -- Disciplinary Detention. The separation from the general population of an inmate found guilty of committing a rule violation by a disciplinary officer/committee, are confined for short periods of time, not to exceed ten days per infraction or 30 days per incident, to their cells within their assigned housing unit or to a special housing unit.
  ⟨.definition, "Disciplinary Detention", .yes, .no, "The separation from the general population of an inmate found guilty of committing a rule violation by a disciplinary officer/committee, are confined for short periods of time, not to exceed ten days per infraction or 30 days per incident, to their cells within their assigned housing unit or to a special housing unit", [⟨"not to exceed ten days",.le,10,1,"day"⟩], (.fact "The separation from the general population of an inmate found guilty of committing a rule violation by a disciplinary officer/committee, are confined for short periods of time, not to exceed ten days per infraction or 30 days per incident, to their cells within their assigned housing unit or to a special housing unit"), .review, 19458⟩,
  -- Such placement may result in the loss of all privileges for the duration of the sanction.
  ⟨.permission, "Such placement", .yes, .no, "result in the loss of all privileges for the duration of the sanction", [], (.fact "result in the loss of all privileges for the duration of the sanction"), .draft, 19459⟩,
  -- (See 103 CMR 926.00 and 943.00 for details.) Draft Audit Report.
  ⟨.statement, "", .yes, .no, "(See 103 CMR 926.00 and 943.00 for details.) Draft Audit Report.", [], (.fact "(See 103 CMR 926.00 and 943.00 for details.) Draft Audit Report."), .nonoperative, 19460⟩,
  -- The first of two written reports to be completed by the auditors after conducting a county audit.
  ⟨.statement, "", .yes, .no, "The first of two written reports to be completed by the auditors after conducting a county audit.", [], (.fact "The first of two written reports to be completed by the auditors after conducting a county audit."), .nonoperative, 19461⟩
]
def art1276p2 : Array Rule := #[
  -- The report may include, in addition to matters of non-compliance, comments on administrative or operational revisions which may enhance a policy, procedure or practice already found to be in compliance.
  ⟨.permission, "The report", .yes, .no, "include, in addition to matters of non-compliance, comments on administrative or operational revisions which may enhance a policy, procedure or practice already found to be in compliance", [], (.fact "include, in addition to matters of non-compliance, comments on administrative or operational revisions which may enhance a policy, procedure or practice already found to be in compliance"), .review, 19462⟩,
  -- The draft report, which shall be watermarked, is disseminated to the Sheriff of the audited facility by the Commissioner.
  ⟨.duty, "The draft report", (.fact "which"), .no, "be watermarked, is disseminated to the Sheriff of the audited facility by the Commissioner", [], (.fact "be watermarked, is disseminated to the Sheriff of the audited facility by the Commissioner"), .review, 19463⟩,
  -- Education Release. Any program approved by the parent agency pursuant to M.G.L. c. 127, § 48, that is designed to provide academic training, vocational training or counseling outside the confines of the facility.
  ⟨.definition, "Education Release", .yes, .no, "Any program approved by the parent agency pursuant to M.G.L. c. 127, § 48, that is designed to provide academic training, vocational training or counseling outside the confines of the facility", [], (.fact "Any program approved by the parent agency pursuant to M.G.L. c. 127, § 48, that is designed to provide academic training, vocational training or counseling outside the confines of the facility"), .review, 19464⟩,
  -- Eligible Inmate. Inmates that meet established criteria (length of stay, time prior to release, determination of need and suitability) required to participate in a specific program (e.g.: Education, Furlough, Work Release).
  ⟨.statement, "", .yes, .no, "Eligible Inmate. Inmates that meet established criteria (length of stay, time prior to release, determination of need and suitability) required to participate in a specific program (e.g.: Education, Furlough, Work Release).", [], (.fact "Eligible Inmate. Inmates that meet established criteria (length of stay, time prior to release, determination of need and suitability) required to participate in a specific program (e.g.: Education, Furlough, Work Release)."), .nonoperative, 19465⟩,
  -- Emergency. Any significant disruption of normal facility procedure, policy or activity caused by riot, escape, fire, natural disaster, employee action, threat of disruption, or other serious incident.
  ⟨.definition, "Emergency", .yes, .no, "Any significant disruption of normal facility procedure, policy or activity caused by riot, escape, fire, natural disaster, employee action, threat of disruption, or other serious incident", [], (.fact "Any significant disruption of normal facility procedure, policy or activity caused by riot, escape, fire, natural disaster, employee action, threat of disruption, or other serious incident"), .review, 19466⟩,
  -- Emergency Escorted Trip. An approved temportary release authorized by the Sheriff/designee from any county correctional facility for the purposes of attending a funeral of a relative or to visit a critically ill relative.
  ⟨.definition, "Emergency Escorted Trip", .yes, .no, "An approved temportary release authorized by the Sheriff/designee from any county correctional facility for the purposes of attending a funeral of a relative or to visit a critically ill relative", [], (.fact "An approved temportary release authorized by the Sheriff/designee from any county correctional facility for the purposes of attending a funeral of a relative or to visit a critically ill relative"), .review, 19467⟩,
  -- Such afforts shall be conducted by staff members who have care and custody responsibilities and the transportation requirements shall be consistnt with the level of inmate security.
  ⟨.duty, "Such afforts", .yes, .no, "be conducted by staff members who have care and custody responsibilities and the transportation requirements shall be consistnt with the level of inmate security", [], (.fact "be conducted by staff members who have care and custody responsibilities and the transportation requirements shall be consistnt with the level of inmate security"), .review, 19468⟩,
  -- Emergency Health Care. Care for an acute illness or unexpected health care need that cannot be deferred until the next scheduled sick call.
  ⟨.ban, "Emergency Health Care. Care for an acute illness or unexpected health care need", (.fact "that"), .no, "be deferred until the next scheduled sick call", [], (.fact "be deferred until the next scheduled sick call"), .review, 19469⟩,
  -- Such care shall be provided by the medical director, medical doctor, trained health care staff, health-trained staff, local ambulance service, or hospital emergency room.
  ⟨.duty, "Such care", .yes, .no, "be provided by the medical director, medical doctor, trained health care staff, health-trained staff, local ambulance service, or hospital emergency room", [], (.fact "be provided by the medical director, medical doctor, trained health care staff, health-trained staff, local ambulance service, or hospital emergency room"), .review, 19470⟩,
  -- Facility Administrator. Any official, regardless of title (e.g.: Sheriff, superintendent, deputy superintendent, director) who has the ultimate responsibility for the day-to-day operations of the facility.
  ⟨.definition, "Facility Administrator", .yes, .no, "Any official, regardless of title (e.g.: Sheriff, superintendent, deputy superintendent, director) who has the ultimate responsibility for the day-to-day operations of the facility", [], (.fact "Any official, regardless of title (e.g.: Sheriff, superintendent, deputy superintendent, director) who has the ultimate responsibility for the day-to-day operations of the facility"), .review, 19471⟩,
  -- Fire Alarm/Automatic Detection System.
  ⟨.statement, "", .yes, .no, "Fire Alarm/Automatic Detection System.", [], (.fact "Fire Alarm/Automatic Detection System."), .nonoperative, 19472⟩,
  -- A system primarily intended to provide the indication and warning of abnormal conditions (fire/smoke) and the summoning of appropriate aid.
  ⟨.statement, "", .yes, .no, "A system primarily intended to provide the indication and warning of abnormal conditions (fire/smoke) and the summoning of appropriate aid.", [], (.fact "A system primarily intended to provide the indication and warning of abnormal conditions (fire/smoke) and the summoning of appropriate aid."), .nonoperative, 19473⟩,
  -- Fire Retardant Furnishings. Furnishings in a facility of a material that is resistant to flame or consists of a coating that is flame retardant as approved by the authority having jurisdiction.
  ⟨.statement, "", .yes, .no, "Fire Retardant Furnishings. Furnishings in a facility of a material that is resistant to flame or consists of a coating that is flame retardant as approved by the authority having jurisdiction.", [], (.fact "Fire Retardant Furnishings. Furnishings in a facility of a material that is resistant to flame or consists of a coating that is flame retardant as approved by the authority having jurisdiction."), .nonoperative, 19474⟩,
  -- (527 CMR 21.00: Decorations, Curtains, Draperies, Blinds and Other Window Treatments;
  ⟨.statement, "", .yes, .no, "(527 CMR 21.00: Decorations, Curtains, Draperies, Blinds and Other Window Treatments;", [], (.fact "(527 CMR 21.00: Decorations, Curtains, Draperies, Blinds and Other Window Treatments;"), .nonoperative, 19475⟩,
  -- 527 CMR 29.00: Upholstered Furniture, Molded Seating and Re-upholstered Furniture;
  ⟨.statement, "", .yes, .no, "527 CMR 29.00: Upholstered Furniture, Molded Seating and Re-upholstered Furniture;", [], (.fact "527 CMR 29.00: Upholstered Furniture, Molded Seating and Re-upholstered Furniture;"), .nonoperative, 19476⟩,
  -- 105 CMR 451.00: Minimum Health and Sanitation Standards and Inspection Procedures for Correctional Facilities.).
  ⟨.statement, "", .yes, .no, "105 CMR 451.00: Minimum Health and Sanitation Standards and Inspection Procedures for Correctional Facilities.).", [], (.fact "105 CMR 451.00: Minimum Health and Sanitation Standards and Inspection Procedures for Correctional Facilities.)."), .nonoperative, 19477⟩,
  -- Flammable Material. A substance with a flash point below 100°F (37.8°C), a Class I liquid as defined by NFPA (e.g.: gasoline, lacquer, contact cement, ethyl alcohol).
  ⟨.definition, "Flammable Material", .yes, .no, "A substance with a flash point below 100°F (37.8°C), a Class I liquid as defined by NFPA (e.g.: gasoline, lacquer, contact cement, ethyl alcohol)", [], (.fact "A substance with a flash point below 100°F (37.8°C), a Class I liquid as defined by NFPA (e.g.: gasoline, lacquer, contact cement, ethyl alcohol)"), .review, 19478⟩,
  -- Foot Candle. A unit of measuring the intensity of illumination.
  ⟨.definition, "Foot Candle", .yes, .no, "A unit of measuring the intensity of illumination", [], (.fact "A unit of measuring the intensity of illumination"), .review, 19479⟩,
  -- The amount of light thrown on a surface one foot away from the light source.
  ⟨.statement, "", .yes, .no, "The amount of light thrown on a surface one foot away from the light source.", [], (.fact "The amount of light thrown on a surface one foot away from the light source."), .nonoperative, 19480⟩,
  -- Grievance. A written complaint by an inmate concerning an incident, a condition of confinement, or application of a facility policy, rule or regulation for which redress is sought.
  ⟨.definition, "Grievance", .yes, .no, "A written complaint by an inmate concerning an incident, a condition of confinement, or application of a facility policy, rule or regulation for which redress is sought", [], (.fact "A written complaint by an inmate concerning an incident, a condition of confinement, or application of a facility policy, rule or regulation for which redress is sought"), .review, 19481⟩,
  -- (Classification and disciplinary decisions are not subject to grievance as there are existing appeal mechanisms.
  ⟨.exceptionRule, "(Classification and disciplinary decisions", .yes, .no, "grievance as there are existing appeal mechanisms", [], (.fact "grievance as there are existing appeal mechanisms"), .review, 19482⟩,
  -- Medical decisions shall not be subject to grievance).
  ⟨.ban, "Medical decisions", (.fact "subject to grievance)"), .no, "be", [], (.fact "be"), .review, 19483⟩,
  -- Handicapped Person. See Disabled Person.
  ⟨.statement, "", .yes, .no, "Handicapped Person. See Disabled Person.", [], (.fact "Handicapped Person. See Disabled Person."), .nonoperative, 19484⟩,
  -- Health Authority. A physician or qualified health administrator who is responsible for the provision of health care services at a facility or satellite of the agency.
  ⟨.definition, "Health Authority", .yes, .no, "A physician or qualified health administrator who is responsible for the provision of health care services at a facility or satellite of the agency", [], (.fact "A physician or qualified health administrator who is responsible for the provision of health care services at a facility or satellite of the agency"), .review, 19485⟩
]
def art1276p3 : Array Rule := #[
  -- Health Care. The sum of all action taken, preventive, diagnostic and therapeutic, to provide for the physical and mental well being of a population.
  ⟨.definition, "Health Care", .yes, .no, "The sum of all action taken, preventive, diagnostic and therapeutic, to provide for the physical and mental well being of a population", [], (.fact "The sum of all action taken, preventive, diagnostic and therapeutic, to provide for the physical and mental well being of a population"), .review, 19486⟩,
  -- Health care includes medical and dental services, mental health services, nursing, personal hygiene, dietary services and environmental conditions.
  ⟨.inclusion, "Health care", .yes, .no, "medical and dental services, mental health services, nursing, personal hygiene, dietary services and environmental conditions", [], (.fact "medical and dental services, mental health services, nursing, personal hygiene, dietary services and environmental conditions"), .review, 19487⟩,
  -- Health Care Personnel. Individuals whose primary duties are to provide health services to inmates in keeping with their respective levels of health care training and experience.
  ⟨.statement, "", .yes, .no, "Health Care Personnel. Individuals whose primary duties are to provide health services to inmates in keeping with their respective levels of health care training and experience.", [], (.fact "Health Care Personnel. Individuals whose primary duties are to provide health services to inmates in keeping with their respective levels of health care training and experience."), .nonoperative, 19488⟩,
  -- Such personnel shall be licensed, registered, or certified as appropriate to their qualification to practice.
  ⟨.duty, "Such personnel", .yes, .no, "be licensed, registered, or certified as appropriate to their qualification to practice", [], (.fact "be licensed, registered, or certified as appropriate to their qualification to practice"), .review, 19489⟩,
  -- Health Trained Employee/Personnel.
  ⟨.statement, "", .yes, .no, "Health Trained Employee/Personnel.", [], (.fact "Health Trained Employee/Personnel."), .nonoperative, 19490⟩,
  -- Correctional officers or other facility personnel who are trained by health care personnel or other qualified staff (e.g., CPR, First Aid/First Responder), and who are appropriately supervised to carry out certain specific duties with regard to the administration of health care.
  ⟨.statement, "", .yes, .no, "Correctional officers or other facility personnel who are trained by health care personnel or other qualified staff (e.g., CPR, First Aid/First Responder), and who are appropriately supervised to carry out certain specific duties with regard to the administration of health care.", [], (.fact "Correctional officers or other facility personnel who are trained by health care personnel or other qualified staff (e.g., CPR, First Aid/First Responder), and who are appropriately supervised to carry out certain specific duties with regard to the administration of health care."), .nonoperative, 19491⟩,
  -- Housekeeping/Maintenance Plan. A written plan which outlines specific tasks to be performed, in order to maintain a safe and sanitary environment throughout the facility.
  ⟨.statement, "", .yes, .no, "Housekeeping/Maintenance Plan. A written plan which outlines specific tasks to be performed, in order to maintain a safe and sanitary environment throughout the facility.", [], (.fact "Housekeeping/Maintenance Plan. A written plan which outlines specific tasks to be performed, in order to maintain a safe and sanitary environment throughout the facility."), .nonoperative, 19492⟩,
  -- Indigency. Upon request for a waiver of fees or costs an inmate may be declared indigent if, at the time of the request, the inmate has in all accounts to which he has access, a total amount less than or equal to $10 plus the cost or fees sought to be waived and at no time for the 60 days immediately preceding said request had the inmate's accounts contained more than the $10 plus the cost or fees sought to be waived.
  ⟨.permission, "Indigency", (.both (.fact "Upon request for a waiver of fees or costs an inmate") (.fact "if, at the time of the request, the inmate has in all accounts to which he has access, a total amount less than or equal to $10 plus the cost or fees sought to be waived and at no time for the 60 days immediately preceding said request had the inmate's accounts contained more than the $10 plus the cost or fees sought to be waived")), .no, "be declared indigent", [], (.fact "be declared indigent"), .review, 19493⟩,
  -- However, the Sheriff/facility administrator may designate an inmate as indigent as deemed appropriate.
  ⟨.permission, "However, the Sheriff/facility administrator", .yes, .no, "designate an inmate as indigent as deemed appropriate", [], (.fact "designate an inmate as indigent as deemed appropriate"), .draft, 19494⟩,
  -- Industries Program. An activity managed by facility personnel that uses inmate labor to produce goods or services for sale.
  ⟨.definition, "Industries Program", .yes, .no, "An activity managed by facility personnel that uses inmate labor to produce goods or services for sale", [], (.fact "An activity managed by facility personnel that uses inmate labor to produce goods or services for sale"), .review, 19495⟩,
  -- These goods or services supplied by the facility to the Commonwealth, other counties, cities, and towns, shall conform as nearly as may be possible to the wholesale market rates for similar goods manufactured outside the facility.
  ⟨.duty, "These goods or services supplied by the facility to the Commonwealth, other counties, cities, and towns", .yes, .no, "conform as nearly as may be possible to the wholesale market rates for similar goods manufactured outside the facility", [], (.fact "conform as nearly as may be possible to the wholesale market rates for similar goods manufactured outside the facility"), .review, 19496⟩,
  -- Informed Consent. The agreement by the patient to a treatment, examination, or procedure after the patient receives the material facts regarding the nature, consequences, risks and alternatives concerning the proposed treatment, examination and procedures.
  ⟨.definition, "Informed Consent", .yes, .no, "The agreement by the patient to a treatment, examination, or procedure after the patient receives the material facts regarding the nature, consequences, risks and alternatives concerning the proposed treatment, examination and procedures", [], (.fact "The agreement by the patient to a treatment, examination, or procedure after the patient receives the material facts regarding the nature, consequences, risks and alternatives concerning the proposed treatment, examination and procedures"), .review, 19497⟩,
  -- Inspection. A systemic examination of a facility operation to ensure compliance with statutory regulations, policy and procedures, life safety codes, or professional standards.
  ⟨.definition, "Inspection", .yes, .no, "A systemic examination of a facility operation to ensure compliance with statutory regulations, policy and procedures, life safety codes, or professional standards", [], (.fact "A systemic examination of a facility operation to ensure compliance with statutory regulations, policy and procedures, life safety codes, or professional standards"), .review, 19498⟩,
  -- K-9. A dog trained and certified by a certified trainer, accompanied by a trained handler, for use in activities such as but not limited to: K-9 patrol activities, inmate movement, apprehensions, crowd control, detection of drugs, explosives, and other contraband.
  ⟨.statement, "", .yes, .no, "K-9. A dog trained and certified by a certified trainer, accompanied by a trained handler, for use in activities such as but not limited to: K-9 patrol activities, inmate movement, apprehensions, crowd control, detection of drugs, explosives, and other contraband.", [], (.fact "K-9. A dog trained and certified by a certified trainer, accompanied by a trained handler, for use in activities such as but not limited to: K-9 patrol activities, inmate movement, apprehensions, crowd control, detection of drugs, explosives, and other contraband."), .nonoperative, 19499⟩,
  -- Massachusetts Sheriffs' Association.
  ⟨.statement, "", .yes, .no, "Massachusetts Sheriffs' Association.", [], (.fact "Massachusetts Sheriffs' Association."), .nonoperative, 19500⟩,
  -- Organization of 14 Sheriffs for the counties of the Commonwealth.
  ⟨.statement, "", .yes, .no, "Organization of 14 Sheriffs for the counties of the Commonwealth.", [], (.fact "Organization of 14 Sheriffs for the counties of the Commonwealth."), .nonoperative, 19501⟩,
  -- Multiple Occupancy Rooms. A room in a county correctional facility that houses no fewer than two and no more than 64 inmates who have been screened for suitability to group living.
  ⟨.definition, "Multiple Occupancy Rooms", .yes, .no, "A room in a county correctional facility that houses no fewer than two and no more than 64 inmates who have been screened for suitability to group living", [], (.fact "A room in a county correctional facility that houses no fewer than two and no more than 64 inmates who have been screened for suitability to group living"), .review, 19502⟩,
  -- Multipurpose Room. A room in a county correctional facility that may be used for inmate activities such as religious services, educational programs or other inmate services.
  ⟨.permission, "Multipurpose Room. A room in a county correctional facility", (.fact "that"), .no, "be used for inmate activities such as religious services, educational programs or other inmate services", [], (.fact "be used for inmate activities such as religious services, educational programs or other inmate services"), .review, 19503⟩,
  -- Natural Lighting. Lighting available either by cell or room windows to exterior, or from a source within 20 feet of the room or cell.
  ⟨.statement, "", .yes, .no, "Natural Lighting. Lighting available either by cell or room windows to exterior, or from a source within 20 feet of the room or cell.", [], (.fact "Natural Lighting. Lighting available either by cell or room windows to exterior, or from a source within 20 feet of the room or cell."), .nonoperative, 19504⟩,
  -- New Facility. A facility which is constructed, or for which plans are approved, after January 1, 1992.
  ⟨.definition, "New Facility", .yes, .no, "A facility which is constructed, or for which plans are approved, after January 1, 1992", [], (.fact "A facility which is constructed, or for which plans are approved, after January 1, 1992"), .review, 19505⟩,
  -- National Fire Protection Association (NFPA).
  ⟨.statement, "", .yes, .no, "National Fire Protection Association (NFPA).", [], (.fact "National Fire Protection Association (NFPA)."), .nonoperative, 19506⟩,
  -- A nonprofit organization whose mission is to reduce the worldwide burden of fire and other hazards on the quality of life by providing and advocating consensus codes and standards, research, training, and education.
  ⟨.statement, "", .yes, .no, "A nonprofit organization whose mission is to reduce the worldwide burden of fire and other hazards on the quality of life by providing and advocating consensus codes and standards, research, training, and education.", [], (.fact "A nonprofit organization whose mission is to reduce the worldwide burden of fire and other hazards on the quality of life by providing and advocating consensus codes and standards, research, training, and education."), .nonoperative, 19507⟩,
  -- The NFPA publishes the "Life Safety Code".
  ⟨.statement, "", .yes, .no, "The NFPA publishes the \"Life Safety Code\".", [], (.fact "The NFPA publishes the \"Life Safety Code\"."), .nonoperative, 19508⟩,
  -- Nudity. A pictorial depiction where genitalia, buttocks or female breasts are exposed.
  ⟨.definition, "Nudity", (.fact "where genitalia, buttocks or female breasts are exposed"), .no, "A pictorial depiction", [], (.fact "A pictorial depiction"), .review, 19509⟩
]
def art1276p4 : Array Rule := #[
  -- Publications containing nudity illustrative of medical, educational or anthropological content may be excluded from 103 CMR 902.01: Nudity.
  ⟨.permission, "Publications containing nudity illustrative of medical, educational or anthropological content", .yes, .no, "be excluded from 103 CMR 902.01: Nudity", [], (.fact "be excluded from 103 CMR 902.01: Nudity"), .review, 19510⟩,
  -- Offender. An individual convicted or adjudicated of a criminal offense.
  ⟨.definition, "Offender", .yes, .no, "An individual convicted or adjudicated of a criminal offense", [], (.fact "An individual convicted or adjudicated of a criminal offense"), .review, 19511⟩,
  -- Parent Agency. The administrative department within the Sheriff's Department to whom the facility administrator reports.
  ⟨.definition, "Parent Agency", .yes, .no, "The administrative department within the Sheriff's Department to whom the facility administrator reports", [], (.fact "The administrative department within the Sheriff's Department to whom the facility administrator reports"), .review, 19512⟩,
  -- Permanent Written Log. A permanent recording where the daily activities, post assignment, routine and emergency situations, unusual occurrences, visitors to area and inmate information are recorded by the staff person responsible.
  ⟨.definition, "Permanent Written Log", (.fact "where the daily activities, post assignment, routine and emergency situations, unusual occurrences, visitors to area and inmate information are recorded by the staff person responsible"), .no, "A permanent recording", [], (.fact "A permanent recording"), .review, 19513⟩,
  -- Policy. A policy is a course of action adopted and pursued by the agency that guides and determines present and future decisions and actions.
  ⟨.definition, "Policy", .yes, .no, "A policy is a course of action adopted and pursued by the agency that guides and determines present and future decisions and actions", [], (.fact "A policy is a course of action adopted and pursued by the agency that guides and determines present and future decisions and actions"), .review, 19514⟩,
  -- Policies indicate the general course or direction of an organization within which the activities of the personnel and units must operate.
  ⟨.duty, "Policies indicate the general course or direction of an organization within", (.fact "which the activities of the personnel and units"), .no, "operate", [], (.fact "operate"), .review, 19515⟩,
  -- They are statements or guiding principles that should be followed in directing activities toward the attainment of objectives.
  ⟨.procedure, "They are statements or guiding principles", (.fact "that"), .no, "be followed in directing activities toward the attainment of objectives", [], (.fact "be followed in directing activities toward the attainment of objectives"), .review, 19516⟩,
  -- Pre-institutional Assessment Information.
  ⟨.statement, "", .yes, .no, "Pre-institutional Assessment Information.", [], (.fact "Pre-institutional Assessment Information."), .nonoperative, 19517⟩,
  -- Information concerning an inmate committed to a county correctional facility to include, but not be limited to, local and state police reports, FBI reports, probation reports, court proceedings, previous commitment documents,, medical, mental health and family history.
  ⟨.inclusion, "Information concerning an inmate committed to a county correctional facility to", .yes, .no, "but not be limited to, local and state police reports, FBI reports, probation reports, court proceedings, previous commitment documents,, medical, mental health and family history", [], (.fact "but not be limited to, local and state police reports, FBI reports, probation reports, court proceedings, previous commitment documents,, medical, mental health and family history"), .review, 19518⟩,
  -- Procedure. The detailed and sequential set of actions that must be executed to ensure that a policy or regulation is fully implemented.
  ⟨.duty, "Procedure. The detailed and sequential set of actions", (.fact "that"), .no, "be executed to ensure that a policy or regulation is fully implemented", [], (.fact "be executed to ensure that a policy or regulation is fully implemented"), .review, 19519⟩,
  -- It is the method of performing an operation, or a manner of proceeding on a course of action.
  ⟨.statement, "", .yes, .no, "It is the method of performing an operation, or a manner of proceeding on a course of action.", [], (.fact "It is the method of performing an operation, or a manner of proceeding on a course of action."), .nonoperative, 19520⟩,
  -- It differs from a policy or a regulation in that it directs action in a particular situation to perform specific tasks within the guidelines of the policy or regulation.
  ⟨.statement, "", .yes, .no, "It differs from a policy or a regulation in that it directs action in a particular situation to perform specific tasks within the guidelines of the policy or regulation.", [], (.fact "It differs from a policy or a regulation in that it directs action in a particular situation to perform specific tasks within the guidelines of the policy or regulation."), .nonoperative, 19521⟩,
  -- Protective Custody. A form of separation from the general population for inmates requesting or requiring protection from other inmates for reasons of health or safety.
  ⟨.definition, "Protective Custody", .yes, .no, "A form of separation from the general population for inmates requesting or requiring protection from other inmates for reasons of health or safety", [], (.fact "A form of separation from the general population for inmates requesting or requiring protection from other inmates for reasons of health or safety"), .review, 19522⟩,
  -- Qualified Employee. A facility staff member who has received training in and is familiar with the specific regulatory requirements of a jurisdiction or a county correctional facility operation (e.g.: fire safety, environmental health, or training).
  ⟨.definition, "Qualified Employee", .yes, .no, "A facility staff member who has received training in and is familiar with the specific regulatory requirements of a jurisdiction or a county correctional facility operation (e.g.: fire safety, environmental health, or training)", [], (.fact "A facility staff member who has received training in and is familiar with the specific regulatory requirements of a jurisdiction or a county correctional facility operation (e.g.: fire safety, environmental health, or training)"), .review, 19523⟩,
  -- At a minimum, on-the-job training, from the facility specialist or other authority having jurisdiction, regarding applicable regulations is expected, including use of checklists and methods of documentation.
  ⟨.statement, "", .yes, .no, "At a minimum, on-the-job training, from the facility specialist or other authority having jurisdiction, regarding applicable regulations is expected, including use of checklists and methods of documentation.", [], (.fact "At a minimum, on-the-job training, from the facility specialist or other authority having jurisdiction, regarding applicable regulations is expected, including use of checklists and methods of documentation."), .nonoperative, 19524⟩,
  -- Qualified Fire Safety Officer/Environmental Health Officer (Safety/Sanitation Specialist).
  ⟨.statement, "", .yes, .no, "Qualified Fire Safety Officer/Environmental Health Officer (Safety/Sanitation Specialist).", [], (.fact "Qualified Fire Safety Officer/Environmental Health Officer (Safety/Sanitation Specialist)."), .nonoperative, 19525⟩,
  -- A county correctional facility staff person or persons trained in the application of jurisdictional codes and regulations.
  ⟨.statement, "", .yes, .no, "A county correctional facility staff person or persons trained in the application of jurisdictional codes and regulations.", [], (.fact "A county correctional facility staff person or persons trained in the application of jurisdictional codes and regulations."), .nonoperative, 19526⟩,
  -- The training of the individual may be provided by the applicable jurisdictional agency or other training agency (e.g., department of correction training academy or sheriff’s academy).
  ⟨.permission, "The training of the individual", .yes, .no, "be provided by the applicable jurisdictional agency or other training agency (e.g., department of correction training academy or sheriff’s academy)", [], (.fact "be provided by the applicable jurisdictional agency or other training agency (e.g., department of correction training academy or sheriff’s academy)"), .review, 19527⟩,
  -- The individual may receive assistance from the applicable jurisdictional agency in interpretation of and methods of documentation of specific requirements.
  ⟨.permission, "The individual", .yes, .no, "receive assistance from the applicable jurisdictional agency in interpretation of and methods of documentation of specific requirements", [], (.fact "receive assistance from the applicable jurisdictional agency in interpretation of and methods of documentation of specific requirements"), .review, 19528⟩,
  -- Qualified Food Service Personnel. A facility staff person trained in food service supervision and management, who has the resources, authority, and responsibility to provide for the facility's complete food service.
  ⟨.definition, "Qualified Food Service Personnel", .yes, .no, "A facility staff person trained in food service supervision and management, who has the resources, authority, and responsibility to provide for the facility's complete food service", [], (.fact "A facility staff person trained in food service supervision and management, who has the resources, authority, and responsibility to provide for the facility's complete food service"), .review, 19529⟩,
  -- Qualified Health Care Personnel. Physicians, dentists and other professional technical workers who by state law engage in activities that support, complement, or supplement the functions of the physicians or dentists and who are licensed, registered or certified as appropriate to their qualifications to practice.
  ⟨.statement, "", .yes, .no, "Qualified Health Care Personnel. Physicians, dentists and other professional technical workers who by state law engage in activities that support, complement, or supplement the functions of the physicians or dentists and who are licensed, registered or certified as appropriate to their qualifications to practice.", [], (.fact "Qualified Health Care Personnel. Physicians, dentists and other professional technical workers who by state law engage in activities that support, complement, or supplement the functions of the physicians or dentists and who are licensed, registered or certified as appropriate to their qualifications to practice."), .nonoperative, 19530⟩,
  -- Reaction Plan. Written plans that specify the procedures to be followed in any type of disorder situation to include designating who should implement what, what personnel should be involved, when and which authorities should be notified, how the problem should be contained and what should be done after the incident is quelled.
  ⟨.inclusion, "Reaction Plan. Written plans", (.both (.fact "when and which authorities should be notified, how the problem should be contained and what should be done after the incident is quelled") (.fact "that specify the procedures to be followed in any type of disorder situation to")), .no, "designating who should implement what, what personnel should be involved", [], (.fact "designating who should implement what, what personnel should be involved"), .review, 19531⟩,
  -- Relative. Relative shall mean the committed offender's father, mother, child, brother, sister, spouse and, if a grandparent, uncle, aunt or foster parent who acted as the parent in rearing such committed offender, it shall also mean such grandparent, uncle, aunt or foster parent.
  ⟨.definition, "Relative. Relative", (.fact "if a grandparent, uncle, aunt or foster parent who acted as the parent in rearing such committed offender, it shall also mean such grandparent, uncle, aunt or foster parent"), .no, "the committed offender's father, mother, child, brother, sister, spouse and", [], (.fact "the committed offender's father, mother, child, brother, sister, spouse and"), .review, 19532⟩,
  -- Renovated Facility. A facility that has had significant structural or design change in the physical plant after the effective date of 103 CMR 900.00.
  ⟨.definition, "Renovated Facility", .yes, .no, "A facility that has had significant structural or design change in the physical plant after the effective date of 103 CMR 900.00", [], (.fact "A facility that has had significant structural or design change in the physical plant after the effective date of 103 CMR 900.00"), .review, 19533⟩
]
def art1276p5 : Array Rule := #[
  -- Research. Research shall include, but not be limited to, studies involving the use of interviewers, questionnaires, participant observation and review of case records.
  ⟨.inclusion, "Research. Research", .yes, .no, "but not be limited to, studies involving the use of interviewers, questionnaires, participant observation and review of case records", [], (.fact "but not be limited to, studies involving the use of interviewers, questionnaires, participant observation and review of case records"), .review, 19534⟩,
  -- Room Confinement. A disciplinary sanction imposed as a result of an informal process.
  ⟨.definition, "Room Confinement", .yes, .no, "A disciplinary sanction imposed as a result of an informal process", [], (.fact "A disciplinary sanction imposed as a result of an informal process"), .review, 19535⟩,
  -- Such room confinement may last up to, but not exceed, one 72 hour period.
  ⟨.permission, "Such room confinement", .yes, .no, "last up to, but not exceed, one 72 hour period", [], (.fact "last up to, but not exceed, one 72 hour period"), .draft, 19536⟩,
  -- It differs from disciplinary detention in that a hearing is not required prior to imposition and it is served in the inmate’s housing unit, and the inmate shall retain at least one of the privileges usually suspended, e.g., television, radio or telephone access, in-cell program activities, reading materials, visitation.
  ⟨.duty, "It differs from disciplinary detention in", (.fact "that a hearing is not required prior to imposition and it is served in the inmate’s housing unit, and the inmate"), .no, "retain at least one of the privileges usually suspended, e.g., television, radio or telephone access, in-cell program activities, reading materials, visitation", [], (.fact "retain at least one of the privileges usually suspended, e.g., television, radio or telephone access, in-cell program activities, reading materials, visitation"), .review, 19537⟩,
  -- The imposition of room confinement does not, by itself, require the reclassification of the inmate as a special management inmate for the period of the sanction, although the provisions of 103 CMR 926.04 shall apply.
  ⟨.construction, "The imposition of room confinement does not, by itself, require the reclassification of the inmate as a special management inmate for the period of the sanction, although the provisions of 103 CMR 926.04", .yes, .no, "apply", [], (.fact "apply"), .review, 19538⟩,
  -- Safety Equipment. Equipment, this includes emergency fire equipment, i.e., portable extinguishers, water supply, alarm systems, sprinkler systems, self-contained breathing apparatuses, gas masks, fans, first aid kits, stretchers and emergency alarms.
  ⟨.inclusion, "Safety Equipment. Equipment, this", .yes, .no, "emergency fire equipment, i.e., portable extinguishers, water supply, alarm systems, sprinkler systems, self-contained breathing apparatuses, gas masks, fans, first aid kits, stretchers and emergency alarms", [], (.fact "emergency fire equipment, i.e., portable extinguishers, water supply, alarm systems, sprinkler systems, self-contained breathing apparatuses, gas masks, fans, first aid kits, stretchers and emergency alarms"), .review, 19539⟩,
  -- Sally Port. An enclosure situated in the perimeter wall or fence of the institution containing gates or doors at both ends, only one of which opens at a time.
  ⟨.definition, "Sally Port", .yes, .no, "An enclosure situated in the perimeter wall or fence of the institution containing gates or doors at both ends, only one of which opens at a time", [], (.fact "An enclosure situated in the perimeter wall or fence of the institution containing gates or doors at both ends, only one of which opens at a time"), .review, 19540⟩,
  -- This method of entry and exit ensures there shall be no breach in the perimeter security of the facility.
  ⟨.duty, "This method of entry and exit ensures there", .yes, .no, "be no breach in the perimeter security of the facility", [], (.fact "be no breach in the perimeter security of the facility"), .review, 19541⟩,
  -- The sally port may handle either pedestrian or vehicular traffic.
  ⟨.permission, "The sally port", .yes, .no, "handle either pedestrian or vehicular traffic", [], (.fact "handle either pedestrian or vehicular traffic"), .review, 19542⟩,
  -- Security Devices. Locks, gates, doors, bars, fences, screens, ceilings, floors, walls, and barriers used to confine and control detained persons.
  ⟨.statement, "", .yes, .no, "Security Devices. Locks, gates, doors, bars, fences, screens, ceilings, floors, walls, and barriers used to confine and control detained persons.", [], (.fact "Security Devices. Locks, gates, doors, bars, fences, screens, ceilings, floors, walls, and barriers used to confine and control detained persons."), .nonoperative, 19543⟩,
  -- Also included are electronic monitoring equipment, security alarm systems, security light units, auxiliary power supplies and other equipment used to maintain facility security.
  ⟨.statement, "", .yes, .no, "Also included are electronic monitoring equipment, security alarm systems, security light units, auxiliary power supplies and other equipment used to maintain facility security.", [], (.fact "Also included are electronic monitoring equipment, security alarm systems, security light units, auxiliary power supplies and other equipment used to maintain facility security."), .nonoperative, 19544⟩,
  -- Segregation. The confinement of an inmate to an individual cell that is separated from general population.
  ⟨.definition, "Segregation", .yes, .no, "The confinement of an inmate to an individual cell that is separated from general population", [], (.fact "The confinement of an inmate to an individual cell that is separated from general population"), .review, 19545⟩,
  -- There are three forms of segregation: administrative, disciplinary detention and protective custody.
  ⟨.statement, "", .yes, .no, "There are three forms of segregation: administrative, disciplinary detention and protective custody.", [], (.fact "There are three forms of segregation: administrative, disciplinary detention and protective custody."), .nonoperative, 19546⟩,
  -- Separate and Distinct Exits. Two means of egress shall be provided in all living areas and places of assembly and be arranged to minimize the possibility that both may be impassable by the same fire or emergency condition.
  ⟨.definition, "Separate and Distinct Exits. Two", .yes, .no, "of egress shall be provided in all living areas and places of assembly and be arranged to minimize the possibility that both may be impassable by the same fire or emergency condition", [], (.fact "of egress shall be provided in all living areas and places of assembly and be arranged to minimize the possibility that both may be impassable by the same fire or emergency condition"), .review, 19547⟩,
  -- Exits shall be remote enough from each other and so arranged and constructed as to minimize any possibility that more than one may be blocked off by any one fire or other emergency condition.
  ⟨.duty, "Exits", .yes, .no, "be remote enough from each other and so arranged and constructed as to minimize any possibility that more than one may be blocked off by any one fire or other emergency condition", [], (.fact "be remote enough from each other and so arranged and constructed as to minimize any possibility that more than one may be blocked off by any one fire or other emergency condition"), .review, 19548⟩,
  -- Sexually Explicit. A pictorial depiction of actual or simulated sexual acts including sexual intercourse, anal or oral sex, or masturbation or material which promotes itself based upon such depictions on a routine or regular basis or in individual one-time issues.
  ⟨.definition, "Sexually Explicit", (.fact "upon such depictions on a routine or regular basis or in individual one-time issues"), .no, "A pictorial depiction of actual or simulated sexual acts including sexual intercourse, anal or oral sex, or masturbation or material which promotes itself based", [], (.fact "A pictorial depiction of actual or simulated sexual acts including sexual intercourse, anal or oral sex, or masturbation or material which promotes itself based"), .review, 19549⟩,
  -- Shall. The word "shall" is used throughout 103 CMR 900.00 through 979.00.
  ⟨.duty, "", .yes, .no, "The word \"shall\" is used throughout 103 CMR 900.00 through 979.00", [], (.fact "The word \"shall\" is used throughout 103 CMR 900.00 through 979.00"), .review, 19550⟩,
  -- However, since the standards contained herein are designated as either "required" or "recommended", the word "shall" when used in required standards indicates an obligation to act;
  ⟨.duty, "However, since the standards contained herein are designated as either \"required\" or \"recommended\", the word \"", (.fact "when used in required standards indicates an obligation to act"), .no, "\"", [], (.fact "\""), .review, 19551⟩,
  -- and the word "shall" when used in recommended standards indicates an intention to act.
  ⟨.duty, "and the word \"", (.fact "when used in recommended standards indicates an intention to act"), .no, "\"", [], (.fact "\""), .review, 19552⟩,
  -- Special Management Unit. A separate housing area from general population within institutions in which inmates may be confined for reasons of administrative segregation, protective custody, or disciplinary detention.
  ⟨.permission, "Special Management Unit. A separate housing area from general population within institutions in", (.fact "which inmates"), .no, "be confined for reasons of administrative segregation, protective custody, or disciplinary detention", [], (.fact "be confined for reasons of administrative segregation, protective custody, or disciplinary detention"), .review, 19553⟩,
  -- Temporary Release. In accordance with statute, a period of time during which an inmate is allowed to leave the program or county correctional facility and go into the community supervised or unsupervised for various purposes consistent with public interest (e.g.: furlough, work release, educational release).
  ⟨.statement, "", .yes, .no, "Temporary Release. In accordance with statute, a period of time during which an inmate is allowed to leave the program or county correctional facility and go into the community supervised or unsupervised for various purposes consistent with public interest (e.g.: furlough, work release, educational release).", [], (.fact "Temporary Release. In accordance with statute, a period of time during which an inmate is allowed to leave the program or county correctional facility and go into the community supervised or unsupervised for various purposes consistent with public interest (e.g.: furlough, work release, educational release)."), .nonoperative, 19554⟩,
  -- Toxic Material. A substance or material in any form or quantity that poses an unreasonable risk to the health and safety of staff or inmates as defined by federal, state or local regulations.
  ⟨.definition, "Toxic Material", .yes, .no, "A substance or material in any form or quantity that poses an unreasonable risk to the health and safety of staff or inmates as defined by federal, state or local regulations", [], (.fact "A substance or material in any form or quantity that poses an unreasonable risk to the health and safety of staff or inmates as defined by federal, state or local regulations"), .review, 19555⟩,
  -- Unencumbered Space. Usable space that is not encumbered by furnishings or fixtures.
  ⟨.statement, "", .yes, .no, "Unencumbered Space. Usable space that is not encumbered by furnishings or fixtures.", [], (.fact "Unencumbered Space. Usable space that is not encumbered by furnishings or fixtures."), .nonoperative, 19556⟩,
  -- At least one dimension of the unencumbered space is no less than seven feet.
  ⟨.statement, "", .yes, .no, "At least one dimension of the unencumbered space is no less than seven feet.", [⟨"no less than seven feet",.ge,7,1,"feet"⟩], (.fact "At least one dimension of the unencumbered space is no less than seven feet."), .nonoperative, 19557⟩
]
def art1276p6 : Array Rule := #[
  -- Unencumbered space is determined by multiplying the length and width of the cell-room and subtracting from that figure the total number of square feet encumbered bybed(s), plumbing fixtures, desk(s), and other fixed equipment.
  ⟨.statement, "", .yes, .no, "Unencumbered space is determined by multiplying the length and width of the cell-room and subtracting from that figure the total number of square feet encumbered bybed(s), plumbing fixtures, desk(s), and other fixed equipment.", [], (.fact "Unencumbered space is determined by multiplying the length and width of the cell-room and subtracting from that figure the total number of square feet encumbered bybed(s), plumbing fixtures, desk(s), and other fixed equipment."), .nonoperative, 19558⟩,
  -- Measurements shall be made with equipment and furnishings in their normal use position.
  ⟨.duty, "Measurements", .yes, .no, "be made with equipment and furnishings in their normal use position", [], (.fact "be made with equipment and furnishings in their normal use position"), .review, 19559⟩,
  -- Training. An organized, planned, and evaluated activity designed to achieve specific learning objectives and enhance job performance of personnel.
  ⟨.definition, "Training", .yes, .no, "An organized, planned, and evaluated activity designed to achieve specific learning objectives and enhance job performance of personnel", [], (.fact "An organized, planned, and evaluated activity designed to achieve specific learning objectives and enhance job performance of personnel"), .review, 19560⟩,
  -- Training may occur on site, at an academy or training center, at an institution of higher learning, through contract services, at professional meetings, or through closely supervised on-the-job training.
  ⟨.permission, "Training", .yes, .no, "occur on site, at an academy or training center, at an institution of higher learning, through contract services, at professional meetings, or through closely supervised on-the-job training", [], (.fact "occur on site, at an academy or training center, at an institution of higher learning, through contract services, at professional meetings, or through closely supervised on-the-job training"), .review, 19561⟩,
  -- It includes a formal agenda and instruction by a teacher, manager or official, physical training, or other instructional programs that include a trainer/trainee relationship.
  ⟨.inclusion, "It", .yes, .no, "a formal agenda and instruction by a teacher, manager or official, physical training, or other instructional programs that include a trainer/trainee relationship", [], (.fact "a formal agenda and instruction by a teacher, manager or official, physical training, or other instructional programs that include a trainer/trainee relationship"), .review, 19562⟩,
  -- Training programs usually include requirements for completion, attendance, recording and a system for recognition of completion.
  ⟨.inclusion, "Training programs usually", .yes, .no, "requirements for completion, attendance, recording and a system for recognition of completion", [], (.fact "requirements for completion, attendance, recording and a system for recognition of completion"), .review, 19563⟩,
  -- Meetings of professional associations are considered training where there is clear recognition of completion.
  ⟨.statement, "", .yes, .no, "Meetings of professional associations are considered training where there is clear recognition of completion.", [], (.fact "Meetings of professional associations are considered training where there is clear recognition of completion."), .nonoperative, 19564⟩,
  -- Vehicle Trap. See sally port. Volunteer.
  ⟨.statement, "", .yes, .no, "Vehicle Trap. See sally port. Volunteer.", [], (.fact "Vehicle Trap. See sally port. Volunteer."), .nonoperative, 19565⟩,
  -- Any person from the community who is over 18 years of age and on a voluntary basis, works with inmates or staff, individually or in groups, in a volunteer program.
  ⟨.statement, "", .yes, .no, "Any person from the community who is over 18 years of age and on a voluntary basis, works with inmates or staff, individually or in groups, in a volunteer program.", [], (.fact "Any person from the community who is over 18 years of age and on a voluntary basis, works with inmates or staff, individually or in groups, in a volunteer program."), .nonoperative, 19566⟩,
  -- Waiver. A request to be temporarily excused from compliance with a standard due to limited resources, physical plant or staffing deficiencies.
  ⟨.definition, "Waiver", .yes, .no, "A request to be temporarily excused from compliance with a standard due to limited resources, physical plant or staffing deficiencies", [], (.fact "A request to be temporarily excused from compliance with a standard due to limited resources, physical plant or staffing deficiencies"), .review, 19567⟩,
  -- Such request must be documented with supporting information.
  ⟨.duty, "Such request", .yes, .no, "be documented with supporting information", [], (.fact "be documented with supporting information"), .review, 19568⟩,
  -- Work Release. A formal arrangement sanctioned by M.G.L. c. 127, §§ 48, 49, 49A, and 86F whereby an inmate is permitted to maintain approved and regular employment in the community.
  ⟨.definition, "Work Release", .yes, .no, "A formal arrangement sanctioned by M.G.L. c. 127, §§ 48, 49, 49A, and 86F whereby an inmate is permitted to maintain approved and regular employment in the community", [], (.fact "A formal arrangement sanctioned by M.G.L. c. 127, §§ 48, 49, 49A, and 86F whereby an inmate is permitted to maintain approved and regular employment in the community"), .review, 19569⟩,
  -- Work Days. Monday through Friday, excluding holidays and weekends.
  ⟨.statement, "", .yes, .no, "Work Days. Monday through Friday, excluding holidays and weekends.", [], (.fact "Work Days. Monday through Friday, excluding holidays and weekends."), .nonoperative, 19570⟩,
  -- Written Plan. A detailed and sequential set of tasks that shall be executed to obtain the desired results or objective.
  ⟨.duty, "Written Plan. A detailed and sequential set of tasks", (.fact "that"), .no, "be executed to obtain the desired results or objective", [], (.fact "be executed to obtain the desired results or objective"), .review, 19571⟩,
  -- It is the method of performing an operation or a manner of proceeding on a course of action (e.g.: housekeeping plan, preventive maintenance plan, emergency medical care plan).
  ⟨.statement, "", .yes, .no, "It is the method of performing an operation or a manner of proceeding on a course of action (e.g.: housekeeping plan, preventive maintenance plan, emergency medical care plan).", [], (.fact "It is the method of performing an operation or a manner of proceeding on a course of action (e.g.: housekeeping plan, preventive maintenance plan, emergency medical care plan)."), .nonoperative, 19572⟩,
  -- REGULATORY AUTHORITY 103 CMR 902.00: M.G.L. c. 124, § (1) (c), (d) and (q);
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 902.00: M.G.L. c. 124, § (1) (c), (d) and (q);", [], (.fact "REGULATORY AUTHORITY 103 CMR 902.00: M.G.L. c. 124, § (1) (c), (d) and (q);"), .nonoperative, 19573⟩,
  -- c. 127, §§ 1A and 1B.
  ⟨.statement, "", .yes, .no, "c. 127, §§ 1A and 1B.", [], (.fact "c. 127, §§ 1A and 1B."), .nonoperative, 19574⟩
]
def art1276 : Article := ⟨1276,"103 CMR 902.01",((art1276p0 ++ (art1276p1 ++ art1276p2)) ++ ((art1276p3 ++ art1276p4) ++ (art1276p5 ++ art1276p6)))⟩

-- 103 CMR 903.01 https://www.mass.gov/regulations/103-CMR-90300-county-correctional-facilities-administration-of-standards
def art1277p0 : Array Rule := #[
  -- The Commissioner shall: (1) Provide consultation services for the design and construction of county correctional facilities, studies and surveys of programs and administration, and any other technical assistance deemed proper and necessary;
  ⟨.duty, "The Commissioner", .yes, .no, "(1) Provide consultation services for the design and construction of county correctional facilities, studies and surveys of programs and administration, and any other technical assistance deemed proper and necessary", [], (.fact "(1) Provide consultation services for the design and construction of county correctional facilities, studies and surveys of programs and administration, and any other technical assistance deemed proper and necessary"), .review, 19575⟩,
  -- (2) Assist in developing and administering programs of grants-in-aid or subsidies for any county correctional facility;
  ⟨.statement, "", .yes, .no, "(2) Assist in developing and administering programs of grants-in-aid or subsidies for any county correctional facility;", [], (.fact "(2) Assist in developing and administering programs of grants-in-aid or subsidies for any county correctional facility;"), .nonoperative, 19576⟩,
  -- (3) Visit and inspect each county correctional facility at least once each six months and as often as deemed necessary;
  ⟨.statement, "", .yes, .no, "(3) Visit and inspect each county correctional facility at least once each six months and as often as deemed necessary;", [], (.fact "(3) Visit and inspect each county correctional facility at least once each six months and as often as deemed necessary;"), .nonoperative, 19577⟩,
  -- (4) Advise appropriate agencies and officials of any deficiencies in any county correctional facility, and to make recommendations for the improvement of such facilities;
  ⟨.statement, "", .yes, .no, "(4) Advise appropriate agencies and officials of any deficiencies in any county correctional facility, and to make recommendations for the improvement of such facilities;", [], (.fact "(4) Advise appropriate agencies and officials of any deficiencies in any county correctional facility, and to make recommendations for the improvement of such facilities;"), .nonoperative, 19578⟩,
  -- (5) Submit written reports of such inspections to appropriate agencies and officials;
  ⟨.statement, "", .yes, .no, "(5) Submit written reports of such inspections to appropriate agencies and officials;", [], (.fact "(5) Submit written reports of such inspections to appropriate agencies and officials;"), .nonoperative, 19579⟩,
  -- (6) Review, comment upon, and approve or disapprove plans for the construction and major modification or renovation of county correctional facilities;
  ⟨.statement, "", .yes, .no, "(6) Review, comment upon, and approve or disapprove plans for the construction and major modification or renovation of county correctional facilities;", [], (.fact "(6) Review, comment upon, and approve or disapprove plans for the construction and major modification or renovation of county correctional facilities;"), .nonoperative, 19580⟩,
  -- (7) Develop, revise, or alter in cooperation with the Sheriffs, standards for the construction, maintenance, and operation of county correctional facilities;
  ⟨.statement, "", .yes, .no, "(7) Develop, revise, or alter in cooperation with the Sheriffs, standards for the construction, maintenance, and operation of county correctional facilities;", [], (.fact "(7) Develop, revise, or alter in cooperation with the Sheriffs, standards for the construction, maintenance, and operation of county correctional facilities;"), .nonoperative, 19581⟩,
  -- (8) Ensure compliance with 103 CMR 900.00 through 979.00;
  ⟨.statement, "", .yes, .no, "(8) Ensure compliance with 103 CMR 900.00 through 979.00;", [], (.fact "(8) Ensure compliance with 103 CMR 900.00 through 979.00;"), .nonoperative, 19582⟩,
  -- and, (9) Perform such other duties as may be necessary to carry out his statutory responsibilities and the policies of the Department of Correction.
  ⟨.permission, "and, (9) Perform such other duties as", .yes, .no, "be necessary to carry out his statutory responsibilities and the policies of the Department of Correction", [], (.fact "be necessary to carry out his statutory responsibilities and the policies of the Department of Correction"), .review, 19583⟩
]
def art1277 : Article := ⟨1277,"103 CMR 903.01",art1277p0⟩

-- 103 CMR 903.02 https://www.mass.gov/regulations/103-CMR-90300-county-correctional-facilities-administration-of-standards
def art1278p0 : Array Rule := #[
  -- The Commissioner may employ such personnel as deemed necessary to carry out the powers, functions and duties as set forth in 103 CMR 900.00 through 979.00, and may delegate any of such powers, functions and duties.
  ⟨.permission, "The Commissioner", .yes, .no, "employ such personnel as deemed necessary to carry out the powers, functions and duties as set forth in 103 CMR 900.00 through 979.00, and may delegate any of such powers, functions and duties", [], (.fact "employ such personnel as deemed necessary to carry out the powers, functions and duties as set forth in 103 CMR 900.00 through 979.00, and may delegate any of such powers, functions and duties"), .review, 19584⟩
]
def art1278 : Article := ⟨1278,"103 CMR 903.02",art1278p0⟩

-- 103 CMR 903.03 https://www.mass.gov/regulations/103-CMR-90300-county-correctional-facilities-administration-of-standards
def art1279p0 : Array Rule := #[
  -- The Commissioner may designate a person or persons within the Department to act as county correctional standards administrator to carry out the duties and responsibilities of the Commissioner pursuant to 103 CMR 900.00 through 979.00.
  ⟨.permission, "The Commissioner", .yes, .no, "designate a person or persons within the Department to act as county correctional standards administrator to carry out the duties and responsibilities of the Commissioner pursuant to 103 CMR 900.00 through 979.00", [], (.fact "designate a person or persons within the Department to act as county correctional standards administrator to carry out the duties and responsibilities of the Commissioner pursuant to 103 CMR 900.00 through 979.00"), .review, 19585⟩
]
def art1279 : Article := ⟨1279,"103 CMR 903.03",art1279p0⟩

-- 103 CMR 903.04 https://www.mass.gov/regulations/103-CMR-90300-county-correctional-facilities-administration-of-standards
def art1280p0 : Array Rule := #[
  -- The Commissioner may designate a person or persons within the Department of Correction to act as county correctional standards auditor, who shall be admitted to visit and inspect any county correctional facility as required for the purposes of 103 CMR 900.00 through 979.00.
  ⟨.permission, "The Commissioner", .yes, .no, "designate a person or persons within the Department of Correction to act as county correctional standards auditor, who shall be admitted to visit and inspect any county correctional facility as required for the purposes of 103 CMR 900.00 through 979.00", [], (.fact "designate a person or persons within the Department of Correction to act as county correctional standards auditor, who shall be admitted to visit and inspect any county correctional facility as required for the purposes of 103 CMR 900.00 through 979.00"), .review, 19586⟩,
  -- Additionally, an employee(s) of a Sheriff’s Office(s) may act as a county correctional standards auditor with the approval of the Commissioner.
  ⟨.permission, "Additionally, an employee(s) of a Sheriff’s Office(s)", .yes, .no, "act as a county correctional standards auditor with the approval of the Commissioner", [], (.fact "act as a county correctional standards auditor with the approval of the Commissioner"), .draft, 19587⟩
]
def art1280 : Article := ⟨1280,"103 CMR 903.04",art1280p0⟩

-- 103 CMR 903.05 https://www.mass.gov/regulations/103-CMR-90300-county-correctional-facilities-administration-of-standards
def art1281p0 : Array Rule := #[
  -- (1) In conducting standards audits of county correctional facilities, standards auditors shall:
  ⟨.duty, "In conducting standards audits of county correctional facilities, standards auditors", .yes, .no, "(1) In conducting standards audits of county correctional facilities, standards auditors shall:", [], (.fact "(1) In conducting standards audits of county correctional facilities, standards auditors shall:"), .review, 19588⟩,
  -- (a) evaluate each facility’s policies, procedures, and practice in accordance with 103 CMR 900.00 through 979.00.
  ⟨.statement, "", .yes, .no, "(a) evaluate each facility’s policies, procedures, and practice in accordance with 103 CMR 900.00 through 979.00.", [], (.fact "(a) evaluate each facility’s policies, procedures, and practice in accordance with 103 CMR 900.00 through 979.00."), .nonoperative, 19589⟩,
  -- Each evaluated regulation shall be determined into one of three categories: compliance, non-compliance, or valid waiver obtained;
  ⟨.duty, "Each evaluated regulation", .yes, .no, "be determined into one of three categories: compliance, non-compliance, or valid waiver obtained", [], (.fact "be determined into one of three categories: compliance, non-compliance, or valid waiver obtained"), .review, 19590⟩,
  -- and (b) clearly apply with equity and reliability the specific language of each standard in context and subject matter.
  ⟨.statement, "", .yes, .no, "and (b) clearly apply with equity and reliability the specific language of each standard in context and subject matter.", [], (.fact "and (b) clearly apply with equity and reliability the specific language of each standard in context and subject matter."), .nonoperative, 19591⟩,
  -- (2) Standards auditors may comment on administrative or operational revisions which may further improve a policy, procedure or practice already found to be in compliance.
  ⟨.permission, "Standards auditors", .yes, .no, "comment on administrative or operational revisions which may further improve a policy, procedure or practice already found to be in compliance", [], (.fact "comment on administrative or operational revisions which may further improve a policy, procedure or practice already found to be in compliance"), .review, 19592⟩,
  -- REGULATORY AUTHORITY 103 CMR 903.00: M.G.L. c. 124, § (1), (c), (d) and (q);
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 903.00: M.G.L. c. 124, § (1), (c), (d) and (q);", [], (.fact "REGULATORY AUTHORITY 103 CMR 903.00: M.G.L. c. 124, § (1), (c), (d) and (q);"), .nonoperative, 19593⟩,
  -- c. 127, §§ 1A and 1B.
  ⟨.statement, "", .yes, .no, "c. 127, §§ 1A and 1B.", [], (.fact "c. 127, §§ 1A and 1B."), .nonoperative, 19594⟩
]
def art1281 : Article := ⟨1281,"103 CMR 903.05",art1281p0⟩

-- 103 CMR 904.01 https://www.mass.gov/regulations/103-CMR-90400-county-correctional-facilities-enforcement-procedures
def art1282p0 : Array Rule := #[
  -- (1) If, in the opinion of the Commissioner, any county correctional facility does not comply with 103 CMR 900.00 through 979.00, the Commissioner shall give notice in writing of the alleged non-compliance to the Sheriff.
  ⟨.duty, "in the opinion of the Commissioner, any county correctional facility does not comply with 103 CMR 900.00 through 979.00, the Commissioner", (.fact "If"), .no, "give notice in writing of the alleged non-compliance to the Sheriff", [], (.fact "give notice in writing of the alleged non-compliance to the Sheriff"), .review, 19595⟩,
  -- (2) The notice of non-compliance shall be delivered by mailing, postage prepaid, to the Sheriff.
  ⟨.duty, "The notice of non-compliance", .yes, .no, "be delivered by mailing, postage prepaid, to the Sheriff", [], (.fact "be delivered by mailing, postage prepaid, to the Sheriff"), .review, 19596⟩,
  -- (3) The notice of non-compliance shall specify the section, or sections, of 103 CMR 900.00 through 979.00 with which the county correctional facility has allegedly failed to comply.
  ⟨.duty, "The notice of non-compliance", .yes, .no, "specify the section, or sections, of 103 CMR 900.00 through 979.00 with which the county correctional facility has allegedly failed to comply", [], (.fact "specify the section, or sections, of 103 CMR 900.00 through 979.00 with which the county correctional facility has allegedly failed to comply"), .review, 19597⟩
]
def art1282 : Article := ⟨1282,"103 CMR 904.01",art1282p0⟩

-- 103 CMR 904.02 https://www.mass.gov/regulations/103-CMR-90400-county-correctional-facilities-enforcement-procedures
def art1283p0 : Array Rule := #[
  -- Within 60 days of receipt of the notice of non-compliance, the Sheriff/facility administrator shall file with the Commissioner, a response admitting or denying each allegation of non-compliance contained therein.
  ⟨.duty, "the Sheriff/facility administrator", (.fact "Within 60 days of receipt of the notice of non-compliance"), .no, "file with the Commissioner, a response admitting or denying each allegation of non-compliance contained therein", [⟨"Within 60 days",.le,60,1,"day"⟩], (.fact "file with the Commissioner, a response admitting or denying each allegation of non-compliance contained therein"), .review, 19598⟩,
  -- For each allegation of non-compliance denied, the response shall set forth an explanation of how the county correctional facility in question meets the relevant requirements of 103 CMR 900.00 through 979.00.
  ⟨.duty, "For each allegation of non-compliance denied, the response", .yes, .no, "set forth an explanation of how the county correctional facility in question meets the relevant requirements of 103 CMR 900.00 through 979.00", [], (.fact "set forth an explanation of how the county correctional facility in question meets the relevant requirements of 103 CMR 900.00 through 979.00"), .review, 19599⟩,
  -- For each allegation of non-compliance admitted, the response shall set forth a plan to remedy such non-compliance within a reasonable time.
  ⟨.duty, "For each allegation of non-compliance admitted, the response", .yes, .no, "set forth a plan to remedy such non-compliance within a reasonable time", [], (.fact "set forth a plan to remedy such non-compliance within a reasonable time"), .draft, 19600⟩
]
def art1283 : Article := ⟨1283,"103 CMR 904.02",art1283p0⟩

-- 103 CMR 904.03 https://www.mass.gov/regulations/103-CMR-90400-county-correctional-facilities-enforcement-procedures
def art1284p0 : Array Rule := #[
  -- (1) The Sheriff/facility administrator served with a notice of non-compliance in accordance with 103 CMR 904.01 shall have a right to a hearing before the Commissioner or his designee regarding the contents of such notice.
  ⟨.duty, "The Sheriff/facility administrator served with a notice of non-compliance in accordance with 103 CMR 904.01", .yes, .no, "have a right to a hearing before the Commissioner or his designee regarding the contents of such notice", [], (.fact "have a right to a hearing before the Commissioner or his designee regarding the contents of such notice"), .review, 19601⟩,
  -- The request for a hearing shall be filed within 30 days after receipt of the notice of non-compliance, and may be included in the response to such notice required by 103 CMR 904.02.
  ⟨.duty, "The request for a hearing", .yes, .no, "be filed within 30 days after receipt of the notice of non-compliance, and may be included in the response to such notice required by 103 CMR 904.02", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "be filed within 30 days after receipt of the notice of non-compliance, and may be included in the response to such notice required by 103 CMR 904.02"), .review, 19602⟩,
  -- (2) The Commissioner may schedule a hearing regarding a notice of non-compliance at which time the Sheriff/facility administrator may present evidence regarding the contents of the notice of non-compliance.
  ⟨.permission, "The Commissioner", .yes, .no, "schedule a hearing regarding a notice of non-compliance at which time the Sheriff/facility administrator may present evidence regarding the contents of the notice of non-compliance", [], (.fact "schedule a hearing regarding a notice of non-compliance at which time the Sheriff/facility administrator may present evidence regarding the contents of the notice of non-compliance"), .review, 19603⟩,
  -- The Commissioner may include a notice of scheduling of a hearing in the notice of non-compliance, and shall serve a notice of such hearing to the Sheriff either within ten working days of service of the notice of non-compliance, or within ten working days following receipt of the response required by 103 CMR 904.02.
  ⟨.permission, "The Commissioner", .yes, .no, "include a notice of scheduling of a hearing in the notice of non-compliance, and shall serve a notice of such hearing to the Sheriff either within ten working days of service of the notice of non-compliance, or within ten working days following receipt of the response required by 103 CMR 904.02", [⟨"within ten working days",.le,10,1,"working day"⟩], (.fact "include a notice of scheduling of a hearing in the notice of non-compliance, and shall serve a notice of such hearing to the Sheriff either within ten working days of service of the notice of non-compliance, or within ten working days following receipt of the response required by 103 CMR 904.02"), .review, 19604⟩,
  -- (3) The hearing shall be scheduled on a date not more than 30 days following a request thereof or notice thereof in accordance with 103 CMR 904.01 and 904.02.
  ⟨.duty, "The hearing", .yes, .no, "be scheduled on a date not more than 30 days following a request thereof or notice thereof in accordance with 103 CMR 904.01 and 904.02", [⟨"not more than 30 days",.le,30,1,"day"⟩], (.fact "be scheduled on a date not more than 30 days following a request thereof or notice thereof in accordance with 103 CMR 904.01 and 904.02"), .review, 19605⟩,
  -- (4) Hearings may be continued by stipulation or for good cause, in the Commissioner's discretion.
  ⟨.permission, "Hearings", .yes, .no, "be continued by stipulation or for good cause, in the Commissioner's discretion", [], (.fact "be continued by stipulation or for good cause, in the Commissioner's discretion"), .review, 19606⟩
]
def art1284 : Article := ⟨1284,"103 CMR 904.03",art1284p0⟩

-- 103 CMR 904.04 https://www.mass.gov/regulations/103-CMR-90400-county-correctional-facilities-enforcement-procedures
def art1285p0 : Array Rule := #[
  -- (1) The compliance hearing shall be conducted by a hearing officer designated by the Commissioner.
  ⟨.duty, "The compliance hearing", .yes, .no, "be conducted by a hearing officer designated by the Commissioner", [], (.fact "be conducted by a hearing officer designated by the Commissioner"), .review, 19607⟩,
  -- The hearing officer shall govern all aspects of the hearing.
  ⟨.duty, "The hearing officer", .yes, .no, "govern all aspects of the hearing", [], (.fact "govern all aspects of the hearing"), .draft, 19608⟩,
  -- (2) The Sheriff/facility administrator shall first make a presentation regarding each item contained in the notice of non-compliance that is the predicate for the hearing.
  ⟨.duty, "The Sheriff/facility administrator", .yes, .no, "first make a presentation regarding each item contained in the notice of non-compliance that is the predicate for the hearing", [], (.fact "first make a presentation regarding each item contained in the notice of non-compliance that is the predicate for the hearing"), .draft, 19609⟩,
  -- Such presentation shall include, but shall not be limited to, evidence of:
  ⟨.inclusion, "Such presentation", .yes, .no, "but shall not be limited to, evidence of", [], (.fact "but shall not be limited to, evidence of"), .review, 19610⟩,
  -- (a) compliance with 103 CMR 900.00 through 979.00;
  ⟨.statement, "", .yes, .no, "(a) compliance with 103 CMR 900.00 through 979.00;", [], (.fact "(a) compliance with 103 CMR 900.00 through 979.00;"), .nonoperative, 19611⟩,
  -- (b) circumstances giving rise to any instance of non-compliance with 103 CMR 900.00 through 979.00;
  ⟨.statement, "", .yes, .no, "(b) circumstances giving rise to any instance of non-compliance with 103 CMR 900.00 through 979.00;", [], (.fact "(b) circumstances giving rise to any instance of non-compliance with 103 CMR 900.00 through 979.00;"), .nonoperative, 19612⟩,
  -- (c) explanation of any failure or inability to comply with 103 CMR 900.00 through 979.00;
  ⟨.statement, "", .yes, .no, "(c) explanation of any failure or inability to comply with 103 CMR 900.00 through 979.00;", [], (.fact "(c) explanation of any failure or inability to comply with 103 CMR 900.00 through 979.00;"), .nonoperative, 19613⟩,
  -- and, (d) explanation of plans to remedy any instances of non-compliance.
  ⟨.statement, "", .yes, .no, "and, (d) explanation of plans to remedy any instances of non-compliance.", [], (.fact "and, (d) explanation of plans to remedy any instances of non-compliance."), .nonoperative, 19614⟩,
  -- (3) The Commissioner may designate a Department of Correction employee, someone other than the hearing officer to make a presentation regarding each item contained in the notice of non-compliance that is the predicate for the hearing.
  ⟨.permission, "The Commissioner", .yes, (.fact "other than the hearing officer to make a presentation regarding each item contained in the notice of non-compliance that is the predicate for the hearing"), "designate a Department of Correction employee, someone", [], (.fact "designate a Department of Correction employee, someone"), .draft, 19615⟩,
  -- Said employee may present any evidence relevant to the contents of the notice of non-compliance and response thereto, including but not necessarily limited to, evidence of:
  ⟨.permission, "Said employee", .yes, .no, "present any evidence relevant to the contents of the notice of non-compliance and response thereto, including but not necessarily limited to, evidence of", [], (.fact "present any evidence relevant to the contents of the notice of non-compliance and response thereto, including but not necessarily limited to, evidence of"), .review, 19616⟩,
  -- (a) compliance with 103 CMR 900.00 through 979.00;
  ⟨.statement, "", .yes, .no, "(a) compliance with 103 CMR 900.00 through 979.00;", [], (.fact "(a) compliance with 103 CMR 900.00 through 979.00;"), .nonoperative, 19617⟩,
  -- (b) circumstances giving rise to any instance of non-compliance with 103 CMR 900.00 through 979.00;
  ⟨.statement, "", .yes, .no, "(b) circumstances giving rise to any instance of non-compliance with 103 CMR 900.00 through 979.00;", [], (.fact "(b) circumstances giving rise to any instance of non-compliance with 103 CMR 900.00 through 979.00;"), .nonoperative, 19618⟩,
  -- (c) explanation of any failure or inability to comply with 103 CMR 900.00 through 979.00;
  ⟨.statement, "", .yes, .no, "(c) explanation of any failure or inability to comply with 103 CMR 900.00 through 979.00;", [], (.fact "(c) explanation of any failure or inability to comply with 103 CMR 900.00 through 979.00;"), .nonoperative, 19619⟩,
  -- (d) commentary upon and explanation of any plans to remedy any instances of non­ compliance;
  ⟨.statement, "", .yes, .no, "(d) commentary upon and explanation of any plans to remedy any instances of non­ compliance;", [], (.fact "(d) commentary upon and explanation of any plans to remedy any instances of non­ compliance;"), .nonoperative, 19620⟩,
  -- and, (e) recommended disposition.
  ⟨.statement, "", .yes, .no, "and, (e) recommended disposition.", [], (.fact "and, (e) recommended disposition."), .nonoperative, 19621⟩,
  -- (4) The hearing officer may thereafter, in his/her discretion, hear testimony or take other relevant evidence from any person;
  ⟨.permission, "The hearing officer", .yes, .no, "thereafter, in his/her discretion, hear testimony or take other relevant evidence from any person", [], (.fact "thereafter, in his/her discretion, hear testimony or take other relevant evidence from any person"), .review, 19622⟩,
  -- provided, that such person has filed a notice of intervention at or prior to the hearing, in which is set forth identification of the proposed intervener, a statement of the issues on which he/she wishes to be heard, and a summary of the evidence to be presented on each issue.
  ⟨.statement, "", .yes, .no, "provided, that such person has filed a notice of intervention at or prior to the hearing, in which is set forth identification of the proposed intervener, a statement of the issues on which he/she wishes to be heard, and a summary of the evidence to be presented on each issue.", [], (.fact "provided, that such person has filed a notice of intervention at or prior to the hearing, in which is set forth identification of the proposed intervener, a statement of the issues on which he/she wishes to be heard, and a summary of the evidence to be presented on each issue."), .nonoperative, 19623⟩,
  -- Where necessary the hearing officer may continue the hearing to a subsequent date to permit reception of third party evidence.
  ⟨.permission, "", (.fact "Where necessary the hearing officer"), .no, "continue the hearing to a subsequent date to permit reception of third party evidence", [], (.fact "continue the hearing to a subsequent date to permit reception of third party evidence"), .review, 19624⟩
]
def art1285 : Article := ⟨1285,"103 CMR 904.04",art1285p0⟩

-- 103 CMR 904.05 https://www.mass.gov/regulations/103-CMR-90400-county-correctional-facilities-enforcement-procedures
def art1286p0 : Array Rule := #[
  -- (1) The hearing officer shall not be bound by the rules of evidence observed by courts.
  ⟨.ban, "The hearing officer", .yes, .no, "be bound by the rules of evidence observed by courts", [], (.fact "be bound by the rules of evidence observed by courts"), .review, 19625⟩,
  -- The hearing officer may admit and give probative effect only to evidence on which reasonable persons are accustomed to rely in the conduct of serious affairs.
  ⟨.permission, "The hearing officer", .yes, .no, "admit and give probative effect only to evidence on which reasonable persons are accustomed to rely in the conduct of serious affairs", [], (.fact "admit and give probative effect only to evidence on which reasonable persons are accustomed to rely in the conduct of serious affairs"), .review, 19626⟩,
  -- (2) The hearing officer may take administrative notice of matters which could be judicially noticed by courts, and of technical or general facts within the specialized knowledge of the Department of Correction.
  ⟨.permission, "The hearing officer", .yes, .no, "take administrative notice of matters which could be judicially noticed by courts, and of technical or general facts within the specialized knowledge of the Department of Correction", [], (.fact "take administrative notice of matters which could be judicially noticed by courts, and of technical or general facts within the specialized knowledge of the Department of Correction"), .review, 19627⟩
]
def art1286 : Article := ⟨1286,"103 CMR 904.05",art1286p0⟩

-- 103 CMR 904.06 https://www.mass.gov/regulations/103-CMR-90400-county-correctional-facilities-enforcement-procedures
def art1287p0 : Array Rule := #[
  -- All parties, counsel, witnesses and other persons present at a hearing shall conduct themselves in a manner consistent with the standards of decorum commonly observed in the courts of the Commonwealth.
  ⟨.duty, "All parties, counsel, witnesses and other persons present at a hearing", .yes, .no, "conduct themselves in a manner consistent with the standards of decorum commonly observed in the courts of the Commonwealth", [], (.fact "conduct themselves in a manner consistent with the standards of decorum commonly observed in the courts of the Commonwealth"), .draft, 19628⟩,
  -- The hearing officer may take whatever appropriate actions are necessary to conduct a hearing where such standards are not observed by any person.
  ⟨.permission, "The hearing officer", (.fact "where such standards are not observed by any person"), .no, "take whatever appropriate actions are necessary to conduct a hearing", [], (.fact "take whatever appropriate actions are necessary to conduct a hearing"), .draft, 19629⟩
]
def art1287 : Article := ⟨1287,"103 CMR 904.06",art1287p0⟩

-- 103 CMR 904.07 https://www.mass.gov/regulations/103-CMR-90400-county-correctional-facilities-enforcement-procedures
def art1288p0 : Array Rule := #[
  -- Testimony offered at a compliance hearing shall be transcribed by tape recorder or stenographer.
  ⟨.duty, "Testimony offered at a compliance hearing", .yes, .no, "be transcribed by tape recorder or stenographer", [], (.fact "be transcribed by tape recorder or stenographer"), .review, 19630⟩,
  -- The record shall consist of the transcript, notice of non-compliance, response, stipulations, exhibits in evidence, and any other docketed documents.
  ⟨.construction, "The record", .yes, .no, "consist of the transcript, notice of non-compliance, response, stipulations, exhibits in evidence, and any other docketed documents", [], (.fact "consist of the transcript, notice of non-compliance, response, stipulations, exhibits in evidence, and any other docketed documents"), .review, 19631⟩
]
def art1288 : Article := ⟨1288,"103 CMR 904.07",art1288p0⟩

-- 103 CMR 904.08 https://www.mass.gov/regulations/103-CMR-90400-county-correctional-facilities-enforcement-procedures
def art1289p0 : Array Rule := #[
  -- (1) The hearing officer may in his discretion allow a reasonable time to the parties for oral argument.
  ⟨.permission, "The hearing officer", .yes, .no, "in his discretion allow a reasonable time to the parties for oral argument", [], (.fact "in his discretion allow a reasonable time to the parties for oral argument"), .draft, 19632⟩,
  -- (2) Briefs or proposed findings of fact may be filed by parties or by an interested person before or during the course of a hearing, or within such time thereafter as the hearing officer may designate.
  ⟨.permission, "Briefs or proposed findings of fact", .yes, .no, "be filed by parties or by an interested person before or during the course of a hearing, or within such time thereafter as the hearing officer may designate", [], (.fact "be filed by parties or by an interested person before or during the course of a hearing, or within such time thereafter as the hearing officer may designate"), .review, 19633⟩
]
def art1289 : Article := ⟨1289,"103 CMR 904.08",art1289p0⟩

-- 103 CMR 904.09 https://www.mass.gov/regulations/103-CMR-90400-county-correctional-facilities-enforcement-procedures
def art1290p0 : Array Rule := #[
  -- Following the close of the compliance hearing, the hearing officer shall within 30 days issue a finding and report in writing, which shall determine, as to each instance of alleged non-compliance in controversy:
  ⟨.duty, "Following the close of the compliance hearing, the hearing officer", .yes, .no, "within 30 days issue a finding and report in writing, which shall determine, as to each instance of alleged non-compliance in controversy", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "within 30 days issue a finding and report in writing, which shall determine, as to each instance of alleged non-compliance in controversy"), .review, 19634⟩,
  -- (1) whether the county correctional facility is in compliance with 103 CMR 900.00 through 979.00;
  ⟨.statement, "", .yes, .no, "(1) whether the county correctional facility is in compliance with 103 CMR 900.00 through 979.00;", [], (.fact "(1) whether the county correctional facility is in compliance with 103 CMR 900.00 through 979.00;"), .nonoperative, 19635⟩,
  -- (2) if non-compliance is found, whether the plan of remedy, if any, offered by the Sheriff/facility administrator is adequate to secure compliance within a reasonable time;
  ⟨.statement, "", .yes, .no, "(2) if non-compliance is found, whether the plan of remedy, if any, offered by the Sheriff/facility administrator is adequate to secure compliance within a reasonable time;", [], (.fact "(2) if non-compliance is found, whether the plan of remedy, if any, offered by the Sheriff/facility administrator is adequate to secure compliance within a reasonable time;"), .nonoperative, 19636⟩,
  -- (3) what other steps, if any, need to be taken to secure compliance;
  ⟨.statement, "", .yes, .no, "(3) what other steps, if any, need to be taken to secure compliance;", [], (.fact "(3) what other steps, if any, need to be taken to secure compliance;"), .nonoperative, 19637⟩,
  -- and, (4) what period of time shall reasonably be allowed for remedying any instance of non-compliance.
  ⟨.duty, "and, (4) what period of time", .yes, .no, "reasonably be allowed for remedying any instance of non-compliance", [], (.fact "reasonably be allowed for remedying any instance of non-compliance"), .review, 19638⟩,
  -- The finding and report of the hearing officer shall contain all findings of fact and conclusions of law necessary to support its determinations and shall, upon completion, be delivered to the Commissioner.
  ⟨.duty, "The finding and report of the hearing officer", (.fact "upon completion, be delivered to the Commissioner"), .no, "contain all findings of fact and conclusions of law necessary to support its determinations and shall", [], (.fact "contain all findings of fact and conclusions of law necessary to support its determinations and shall"), .review, 19639⟩
]
def art1290 : Article := ⟨1290,"103 CMR 904.09",art1290p0⟩

-- 103 CMR 904.10 https://www.mass.gov/regulations/103-CMR-90400-county-correctional-facilities-enforcement-procedures
def art1291p0 : Array Rule := #[
  -- (1) The Commissioner shall make the final decision in any compliance proceeding.
  ⟨.duty, "The Commissioner", .yes, .no, "make the final decision in any compliance proceeding", [], (.fact "make the final decision in any compliance proceeding"), .draft, 19640⟩,
  -- (2) In cases where a compliance hearing has not been held, the Commissioner may, after review of the notice of non-compliance, the response thereto, and all other relevant materials, issue a written compliance order.
  ⟨.permission, "In cases the Commissioner", (.fact "where a compliance hearing has not been held"), .no, "after review of the notice of non-compliance, the response thereto, and all other relevant materials, issue a written compliance order", [], (.fact "after review of the notice of non-compliance, the response thereto, and all other relevant materials, issue a written compliance order"), .review, 19641⟩,
  -- The compliance order shall contain determinations of:
  ⟨.duty, "The compliance order", .yes, .no, "contain determinations of", [], (.fact "contain determinations of"), .review, 19642⟩,
  -- (a) instances of non-compliance; (b) what steps need to be taken to secure compliance;
  ⟨.statement, "", .yes, .no, "(a) instances of non-compliance; (b) what steps need to be taken to secure compliance;", [], (.fact "(a) instances of non-compliance; (b) what steps need to be taken to secure compliance;"), .nonoperative, 19643⟩,
  -- and, (c) what period of time shall be allowed for remedying all instances of non-compliance.
  ⟨.duty, "and, (c) what period of time", .yes, .no, "be allowed for remedying all instances of non-compliance", [], (.fact "be allowed for remedying all instances of non-compliance"), .review, 19644⟩,
  -- The compliance order shall also contain all findings of fact and conclusions of law necessary to support its determinations.
  ⟨.duty, "The compliance order", .yes, .no, "also contain all findings of fact and conclusions of law necessary to support its determinations", [], (.fact "also contain all findings of fact and conclusions of law necessary to support its determinations"), .review, 19645⟩,
  -- A copy of the compliance order shall be served upon the Sheriff/facility administrator, and if applicable, each other party to the proceedings and/or each attorney of record for a party.
  ⟨.duty, "A copy of the compliance order", (.both (.fact "upon the Sheriff/facility administrator,") (.fact "if applicable, each other party to the proceedings and/or each attorney of record for a party")), .no, "be served", [], (.fact "be served"), .review, 19646⟩,
  -- (3) In cases where a compliance hearing has been held, the Commissioner shall, after review of the finding and report of the hearing officer and all other relevant materials, issue a written compliance order.
  ⟨.duty, "In cases the Commissioner", (.fact "where a compliance hearing has been held"), .no, "after review of the finding and report of the hearing officer and all other relevant materials, issue a written compliance order", [], (.fact "after review of the finding and report of the hearing officer and all other relevant materials, issue a written compliance order"), .review, 19647⟩,
  -- The compliance order shall contain determinations of:
  ⟨.duty, "The compliance order", .yes, .no, "contain determinations of", [], (.fact "contain determinations of"), .review, 19648⟩,
  -- (a) instances of non-compliance; (b) what steps need to be taken to secure compliance;
  ⟨.statement, "", .yes, .no, "(a) instances of non-compliance; (b) what steps need to be taken to secure compliance;", [], (.fact "(a) instances of non-compliance; (b) what steps need to be taken to secure compliance;"), .nonoperative, 19649⟩,
  -- and, (c) what period of time shall be allowed for remedying all instances of non-compliance.
  ⟨.duty, "and, (c) what period of time", .yes, .no, "be allowed for remedying all instances of non-compliance", [], (.fact "be allowed for remedying all instances of non-compliance"), .review, 19650⟩,
  -- The compliance order shall also contain all findings of fact and conclusions of law necessary to support its determinations.
  ⟨.duty, "The compliance order", .yes, .no, "also contain all findings of fact and conclusions of law necessary to support its determinations", [], (.fact "also contain all findings of fact and conclusions of law necessary to support its determinations"), .review, 19651⟩,
  -- A copy of the compliance order shall be served upon the Sheriff/facility administrator, and if applicable each other party to the proceedings and/or each attorney of record for a party.
  ⟨.duty, "A copy of the compliance order", (.both (.fact "upon the Sheriff/facility administrator,") (.fact "if applicable each other party to the proceedings and/or each attorney of record for a party")), .no, "be served", [], (.fact "be served"), .review, 19652⟩
]
def art1291 : Article := ⟨1291,"103 CMR 904.10",art1291p0⟩

-- 103 CMR 904.11 https://www.mass.gov/regulations/103-CMR-90400-county-correctional-facilities-enforcement-procedures
def art1292p0 : Array Rule := #[
  -- The Sheriff/facility administrator of a county correctional facility which is the subject of a compliance order may apply in writing to the Commissioner for an extension of the time specified in the compliance order for remedying all instances of non-compliance, provided, that the application for extension is filed prior to the expiration of the time period specified in the compliance order or any previous extension thereof.
  ⟨.permission, "The Sheriff/facility administrator of a county correctional facility", (.fact "which is the subject of a compliance order"), .no, "apply in writing to the Commissioner for an extension of the time specified in the compliance order for remedying all instances of non-compliance, provided, that the application for extension is filed prior to the expiration of the time period specified in the compliance order or any previous extension thereof", [], (.fact "apply in writing to the Commissioner for an extension of the time specified in the compliance order for remedying all instances of non-compliance, provided, that the application for extension is filed prior to the expiration of the time period specified in the compliance order or any previous extension thereof"), .review, 19653⟩,
  -- The Commissioner may in his discretion grant such extensions of time for good cause shown.
  ⟨.permission, "The Commissioner", .yes, .no, "in his discretion grant such extensions of time for good cause shown", [], (.fact "in his discretion grant such extensions of time for good cause shown"), .draft, 19654⟩
]
def art1292 : Article := ⟨1292,"103 CMR 904.11",art1292p0⟩

-- 103 CMR 904.12 https://www.mass.gov/regulations/103-CMR-90400-county-correctional-facilities-enforcement-procedures
def art1293p0 : Array Rule := #[
  -- If the time for remedying all instances of non-compliance specified in a compliance order, including all proper extensions thereof, has expired, and if in the opinion of the Commissioner the facility has not been brought into compliance with 103 CMR 900.00 through 979.00, the Commissioner may, with the approval of the Attorney General, petition the Superior Court in equity in the county in which such facility is located for an order to close the facility or for other appropriate relief.
  ⟨.permission, "including all proper extensions thereof, has expired, and the Commissioner", (.both (.fact "If the time for remedying all instances of non-compliance specified in a compliance order") (.fact "if in the opinion of the Commissioner the facility has not been brought into compliance with 103 CMR 900.00 through 979.00")), .no, "with the approval of the Attorney General, petition the Superior Court in equity in the county in which such facility is located for an order to close the facility or for other appropriate relief", [], (.fact "with the approval of the Attorney General, petition the Superior Court in equity in the county in which such facility is located for an order to close the facility or for other appropriate relief"), .review, 19655⟩,
  -- If the Commissioner does decide to petition the Court, following the approval of the Attorney General, he/she shall notify the Sheriff/facility administrator five days prior to said petitioning.
  ⟨.duty, "following the approval of the Attorney General, he/she", (.fact "If the Commissioner does decide to petition the Court"), .no, "notify the Sheriff/facility administrator five days prior to said petitioning", [], (.fact "notify the Sheriff/facility administrator five days prior to said petitioning"), .review, 19656⟩,
  -- REGULATORY AUTHORITY 103 CMR 904.00: M.G.L. c. 12, § 3;
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 904.00: M.G.L. c. 12, § 3;", [], (.fact "REGULATORY AUTHORITY 103 CMR 904.00: M.G.L. c. 12, § 3;"), .nonoperative, 19657⟩,
  -- c. 124, § (1), (c), (d) and (q); c. 127, §§ 1A and 1B.
  ⟨.statement, "", .yes, .no, "c. 124, § (1), (c), (d) and (q); c. 127, §§ 1A and 1B.", [], (.fact "c. 124, § (1), (c), (d) and (q); c. 127, §§ 1A and 1B."), .nonoperative, 19658⟩
]
def art1293 : Article := ⟨1293,"103 CMR 904.12",art1293p0⟩

-- 103 CMR 907.01 https://www.mass.gov/regulations/103-CMR-90700-county-correctional-facilities-planning-procedure-for-new-construction-and-renovation
def art1294p0 : Array Rule := #[
  -- Whenever the Sheriff/Parent Agency of any county has, by resolution or other formal action, indicated an intent to build, remodel or repair any county correctional facility, and the estimated aggregate cost of such work totals $200,000 or more, a letter of intent shall be filed with the Commissioner within 30 days.
  ⟨.duty, "by resolution or other formal action, indicated an intent to build, remodel or repair any county correctional facility, and the estimated aggregate cost of such work totals $200,000 or more, a letter of intent", (.fact "Whenever the Sheriff/Parent Agency of any county has"), .no, "be filed with the Commissioner within 30 days", [⟨"within 30 days",.le,30,1,"day"⟩], (.both (.fact "be filed with the Commissioner") (.quantity "elapsed | within 30 days" ⟨"within 30 days",.le,30,1,"day"⟩)), .review, 19659⟩,
  -- The letter of intent shall specify the county correctional facility involved, the intended building, remodeling or repair, a copy of the architect's plans or drawings, and the estimated cost thereof.
  ⟨.duty, "The letter of intent", .yes, .no, "specify the county correctional facility involved, the intended building, remodeling or repair, a copy of the architect's plans or drawings, and the estimated cost thereof", [], (.fact "specify the county correctional facility involved, the intended building, remodeling or repair, a copy of the architect's plans or drawings, and the estimated cost thereof"), .review, 19660⟩
]
def art1294 : Article := ⟨1294,"103 CMR 907.01",art1294p0⟩

-- 103 CMR 907.02 https://www.mass.gov/regulations/103-CMR-90700-county-correctional-facilities-planning-procedure-for-new-construction-and-renovation
def art1295p0 : Array Rule := #[
  -- (1) New Facilities. As soon as practicable after the filing of the letter of intent, the Sheriff/facility administrator and the architect shall develop a facility program statement as part of the preliminaryplanningphasefor construction ofa new facility.
  ⟨.duty, "New Facilities. As soon as practicable after the filing of the letter of intent, the Sheriff/facility administrator and the architect", .yes, .no, "develop a facility program statement as part of the preliminaryplanningphasefor construction ofa new facility", [], (.fact "develop a facility program statement as part of the preliminaryplanningphasefor construction ofa new facility"), .review, 19661⟩,
  -- The program statement shall include, but not be limited to, a description of the following:
  ⟨.inclusion, "The program statement", .yes, .no, "but not be limited to, a description of the following", [], (.fact "but not be limited to, a description of the following"), .review, 19662⟩,
  -- (a) type of facility needed; (b) maximum rated capacity of facility based on project needs;
  ⟨.statement, "", .yes, .no, "(a) type of facility needed; (b) maximum rated capacity of facility based on project needs;", [], (.fact "(a) type of facility needed; (b) maximum rated capacity of facility based on project needs;"), .nonoperative, 19663⟩,
  -- (c) types of inmates to be housed;
  ⟨.statement, "", .yes, .no, "(c) types of inmates to be housed;", [], (.fact "(c) types of inmates to be housed;"), .nonoperative, 19664⟩,
  -- (d) inmate movement within the facility and entry and exit from security areas;
  ⟨.statement, "", .yes, .no, "(d) inmate movement within the facility and entry and exit from security areas;", [], (.fact "(d) inmate movement within the facility and entry and exit from security areas;"), .nonoperative, 19665⟩,
  -- (e) description of living units; (f) food preparation and serving;
  ⟨.statement, "", .yes, .no, "(e) description of living units; (f) food preparation and serving;", [], (.fact "(e) description of living units; (f) food preparation and serving;"), .nonoperative, 19666⟩,
  -- (g) intake and booking area; (h) visiting attorney interview area;
  ⟨.statement, "", .yes, .no, "(g) intake and booking area; (h) visiting attorney interview area;", [], (.fact "(g) intake and booking area; (h) visiting attorney interview area;"), .nonoperative, 19667⟩,
  -- (i) medical and psychological examination area;
  ⟨.statement, "", .yes, .no, "(i) medical and psychological examination area;", [], (.fact "(i) medical and psychological examination area;"), .nonoperative, 19668⟩,
  -- (j) activities area for exercise and rehabilitation programs;
  ⟨.statement, "", .yes, .no, "(j) activities area for exercise and rehabilitation programs;", [], (.fact "(j) activities area for exercise and rehabilitation programs;"), .nonoperative, 19669⟩,
  -- (k) cleaning and laundering area.
  ⟨.statement, "", .yes, .no, "(k) cleaning and laundering area.", [], (.fact "(k) cleaning and laundering area."), .nonoperative, 19670⟩,
  -- (2) Renovations. Where renovation, repair or remodeling is contemplated, the program statement may omit description of any of 103 CMR 907.02(1)(a) through (k) unaffected by the contemplated work.
  ⟨.permission, "Renovations. repair or remodeling is contemplated, the program statement", (.fact "Where renovation"), .no, "omit description of any of 103 CMR 907.02(1)(a) through (k) unaffected by the contemplated work", [], (.fact "omit description of any of 103 CMR 907.02(1)(a) through (k) unaffected by the contemplated work"), .review, 19671⟩
]
def art1295 : Article := ⟨1295,"103 CMR 907.02",art1295p0⟩

-- 103 CMR 907.03 https://www.mass.gov/regulations/103-CMR-90700-county-correctional-facilities-planning-procedure-for-new-construction-and-renovation
def art1296p0 : Array Rule := #[
  -- After the initial planning phase, each subsequent set of plans and specifications, including the final working plans and specifications, shall be submitted in duplicate to the Commissioner.
  ⟨.duty, "each subsequent set of plans and specifications, including the final working plans and specifications", (.fact "After the initial planning phase"), .no, "be submitted in duplicate to the Commissioner", [], (.fact "be submitted in duplicate to the Commissioner"), .review, 19672⟩
]
def art1296 : Article := ⟨1296,"103 CMR 907.03",art1296p0⟩

-- 103 CMR 907.04 https://www.mass.gov/regulations/103-CMR-90700-county-correctional-facilities-planning-procedure-for-new-construction-and-renovation
def art1297p0 : Array Rule := #[
  -- The Commissioner shall review, comment upon, and approve or disapprove all plans for the renovation, remodeling or repair of existing facilities where it is anticipated that such work will cost $200,000 or more, and for the construction of new facilities.
  ⟨.duty, "The Commissioner", (.fact "upon, and approve or disapprove all plans for the renovation, remodeling or repair of existing facilities where it is anticipated that such work will cost $200,000 or more, and for the construction of new facilities"), .no, "review, comment", [], (.fact "review, comment"), .review, 19673⟩
]
def art1297 : Article := ⟨1297,"103 CMR 907.04",art1297p0⟩

-- 103 CMR 907.05 https://www.mass.gov/regulations/103-CMR-90700-county-correctional-facilities-planning-procedure-for-new-construction-and-renovation
def art1298p0 : Array Rule := #[
  -- The Commissioner shall provide consultation services for the design and construction of facilities, studies and surveys of program and administration, and other technical assistance throughout the planning and construction or renovation of county correctional facilities.
  ⟨.duty, "The Commissioner", .yes, .no, "provide consultation services for the design and construction of facilities, studies and surveys of program and administration, and other technical assistance throughout the planning and construction or renovation of county correctional facilities", [], (.fact "provide consultation services for the design and construction of facilities, studies and surveys of program and administration, and other technical assistance throughout the planning and construction or renovation of county correctional facilities"), .review, 19674⟩
]
def art1298 : Article := ⟨1298,"103 CMR 907.05",art1298p0⟩

-- 103 CMR 907.06 https://www.mass.gov/regulations/103-CMR-90700-county-correctional-facilities-planning-procedure-for-new-construction-and-renovation
def art1299p0 : Array Rule := #[
  -- The Commissioner shall develop and administer, in cooperation with the County Commissioners and Sheriff/facility administrators, programs of grants-in-aid or subsidies for constriction or renovation of county correctional facilities, whenever the Commissioner deems it feasible.
  ⟨.duty, "The Commissioner", (.fact "whenever the Commissioner deems it feasible"), .no, "develop and administer, in cooperation with the County Commissioners and Sheriff/facility administrators, programs of grants-in-aid or subsidies for constriction or renovation of county correctional facilities", [], (.fact "develop and administer, in cooperation with the County Commissioners and Sheriff/facility administrators, programs of grants-in-aid or subsidies for constriction or renovation of county correctional facilities"), .review, 19675⟩,
  -- REGULATORY AUTHORITY 103 CMR 907.000: M.G.L. c. 124, § (1), (c), (d) and (q);
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 907.000: M.G.L. c. 124, § (1), (c), (d) and (q);", [], (.fact "REGULATORY AUTHORITY 103 CMR 907.000: M.G.L. c. 124, § (1), (c), (d) and (q);"), .nonoperative, 19676⟩,
  -- c. 127, §§ 1A and 1B.
  ⟨.statement, "", .yes, .no, "c. 127, §§ 1A and 1B.", [], (.fact "c. 127, §§ 1A and 1B."), .nonoperative, 19677⟩
]
def art1299 : Article := ⟨1299,"103 CMR 907.06",art1299p0⟩

-- 103 CMR 910.01 https://www.mass.gov/regulations/103-CMR-91000-county-correctional-facilities-administration-and-management
def art1300p0 : Array Rule := #[
  -- The Sheriff/facility administrator shall develop a written document delineating the mission of the county correctional facility.
  ⟨.duty, "The Sheriff/facility administrator", .yes, .no, "develop a written document delineating the mission of the county correctional facility", [], (.fact "develop a written document delineating the mission of the county correctional facility"), .draft, 19678⟩,
  -- This document shall include the philosophy and goals of the facility and shall be reviewed annually and updated as necessary.
  ⟨.inclusion, "This document", .yes, .no, "the philosophy and goals of the facility and shall be reviewed annually and updated as necessary", [], (.fact "the philosophy and goals of the facility and shall be reviewed annually and updated as necessary"), .review, 19679⟩,
  -- This document shall be made available to staff.
  ⟨.duty, "This document", .yes, .no, "be made available to staff", [], (.fact "be made available to staff"), .review, 19680⟩
]
def art1300 : Article := ⟨1300,"103 CMR 910.01",art1300p0⟩

-- 103 CMR 910.02 https://www.mass.gov/regulations/103-CMR-91000-county-correctional-facilities-administration-and-management
def art1301p0 : Array Rule := #[
  -- The Sheriff/facility administrator shall develop written policy and procedure that formulate goals and measurable objectives.
  ⟨.duty, "The Sheriff/facility administrator", .yes, .no, "develop written policy and procedure that formulate goals and measurable objectives", [], (.fact "develop written policy and procedure that formulate goals and measurable objectives"), .review, 19681⟩,
  -- Such goals and measurable objectives shall be reviewed annually by the Sheriff/facility administrator.
  ⟨.duty, "Such goals and measurable objectives", .yes, .no, "be reviewed annually by the Sheriff/facility administrator", [], (.fact "be reviewed annually by the Sheriff/facility administrator"), .review, 19682⟩
]
def art1301 : Article := ⟨1301,"103 CMR 910.02",art1301p0⟩

-- 103 CMR 910.03 https://www.mass.gov/regulations/103-CMR-91000-county-correctional-facilities-administration-and-management
def art1302p0 : Array Rule := #[
  -- The Sheriff/facility administrator shall develop a written description and organizational chart that reflects the current structure of authority, responsibility, and accountability within the county correctional facility.
  ⟨.duty, "The Sheriff/facility administrator", .yes, .no, "develop a written description and organizational chart that reflects the current structure of authority, responsibility, and accountability within the county correctional facility", [], (.fact "develop a written description and organizational chart that reflects the current structure of authority, responsibility, and accountability within the county correctional facility"), .review, 19683⟩,
  -- Such written descriptions and organizational charts shall be reviewed at least annually and updated as needed by the Sheriff/Facility Administrator.
  ⟨.duty, "Such written descriptions and organizational charts", .yes, .no, "be reviewed at least annually and updated as needed by the Sheriff/Facility Administrator", [], (.fact "be reviewed at least annually and updated as needed by the Sheriff/Facility Administrator"), .review, 19684⟩
]
def art1302 : Article := ⟨1302,"103 CMR 910.03",art1302p0⟩

-- 103 CMR 910.04 https://www.mass.gov/regulations/103-CMR-91000-county-correctional-facilities-administration-and-management
def art1303p0 : Array Rule := #[
  -- (1) Policies, procedures and plans for operating and maintaining the county correctional facility shall be specified in a manual.
  ⟨.duty, "Policies, procedures and plans for operating and maintaining the county correctional facility", .yes, .no, "be specified in a manual", [], (.fact "be specified in a manual"), .review, 19685⟩,
  -- (2) The policies, procedures, and plans for operating and maintaining the facility shall be accessible and available to all employees and a system developed for policy dissemination to staff.
  ⟨.duty, "The policies, procedures, and plans for operating and maintaining the facility", .yes, .no, "be accessible and available to all employees and a system developed for policy dissemination to staff", [], (.fact "be accessible and available to all employees and a system developed for policy dissemination to staff"), .review, 19686⟩,
  -- (3) The manual shall be reviewed at least annually and updated as needed.
  ⟨.duty, "The manual", .yes, .no, "be reviewed at least annually and updated as needed", [], (.fact "be reviewed at least annually and updated as needed"), .review, 19687⟩,
  -- (4) The manual shall include, but not be limited to, written policies and procedures in the general topic areas of:
  ⟨.inclusion, "The manual", .yes, .no, "but not be limited to, written policies and procedures in the general topic areas of", [], (.fact "but not be limited to, written policies and procedures in the general topic areas of"), .review, 19688⟩,
  -- (a) management and administration;
  ⟨.statement, "", .yes, .no, "(a) management and administration;", [], (.fact "(a) management and administration;"), .nonoperative, 19689⟩,
  -- (b) business and fiscal management;
  ⟨.statement, "", .yes, .no, "(b) business and fiscal management;", [], (.fact "(b) business and fiscal management;"), .nonoperative, 19690⟩,
  -- (c) personnel, labor relations and training;
  ⟨.statement, "", .yes, .no, "(c) personnel, labor relations and training;", [], (.fact "(c) personnel, labor relations and training;"), .nonoperative, 19691⟩,
  -- (d) security management; (e) safety and emergency management;
  ⟨.statement, "", .yes, .no, "(d) security management; (e) safety and emergency management;", [], (.fact "(d) security management; (e) safety and emergency management;"), .nonoperative, 19692⟩,
  -- (f) facility maintenance, sanitation, and hygiene;
  ⟨.statement, "", .yes, .no, "(f) facility maintenance, sanitation, and hygiene;", [], (.fact "(f) facility maintenance, sanitation, and hygiene;"), .nonoperative, 19693⟩,
  -- (g) facilities planning and capital management;
  ⟨.statement, "", .yes, .no, "(g) facilities planning and capital management;", [], (.fact "(g) facilities planning and capital management;"), .nonoperative, 19694⟩,
  -- (h) inmate programs, services and classification;
  ⟨.statement, "", .yes, .no, "(h) inmate programs, services and classification;", [], (.fact "(h) inmate programs, services and classification;"), .nonoperative, 19695⟩,
  -- (i) inmate rights; (j) rules and discipline;
  ⟨.statement, "", .yes, .no, "(i) inmate rights; (j) rules and discipline;", [], (.fact "(i) inmate rights; (j) rules and discipline;"), .nonoperative, 19696⟩,
  -- (k) medical and health care; (l) food services.
  ⟨.statement, "", .yes, .no, "(k) medical and health care; (l) food services.", [], (.fact "(k) medical and health care; (l) food services."), .nonoperative, 19697⟩
]
def art1303 : Article := ⟨1303,"103 CMR 910.04",art1303p0⟩

-- 103 CMR 910.05 https://www.mass.gov/regulations/103-CMR-91000-county-correctional-facilities-administration-and-management
def art1304p0 : Array Rule := #[
  -- When the county correctional facility is physically separate from the parent agency, the facility administrator shall submit quarterly reports to the parent agency which include, but are not limited to: information on major developments, population data, staff and inmate morale, major problems, and plans for resolving them.
  ⟨.duty, "the facility administrator", (.fact "When the county correctional facility is physically separate from the parent agency"), .no, "submit quarterly reports to the parent agency which include, but are not limited to: information on major developments, population data, staff and inmate morale, major problems, and plans for resolving them", [], (.fact "submit quarterly reports to the parent agency which include, but are not limited to: information on major developments, population data, staff and inmate morale, major problems, and plans for resolving them"), .review, 19698⟩
]
def art1304 : Article := ⟨1304,"103 CMR 910.05",art1304p0⟩

-- 103 CMR 910.06 https://www.mass.gov/regulations/103-CMR-91000-county-correctional-facilities-administration-and-management
def art1305p0 : Array Rule := #[
  -- (1) Written policy and procedure shall provide that requests from federal, state, and local legislative and executive bodies for information concerning programs and specific cases are responded to promptly and fully by facility staff or the parent agency in accordance with policy and procedure and provisions relevant to rights of privacy.
  ⟨.duty, "Written policy and procedure", .yes, .no, "provide that requests from federal, state, and local legislative and executive bodies for information concerning programs and specific cases are responded to promptly and fully by facility staff or the parent agency in accordance with policy and procedure and provisions relevant to rights of privacy", [], (.fact "provide that requests from federal, state, and local legislative and executive bodies for information concerning programs and specific cases are responded to promptly and fully by facility staff or the parent agency in accordance with policy and procedure and provisions relevant to rights of privacy"), .review, 19699⟩,
  -- (2) Written policy and procedure shall grant representatives of the media access to the facility for purposes of reporting items of public interest, consistent with the preservation of inmate privacy and the maintenance of order and security in the facility.
  ⟨.duty, "Written policy and procedure", .yes, .no, "grant representatives of the media access to the facility for purposes of reporting items of public interest, consistent with the preservation of inmate privacy and the maintenance of order and security in the facility", [], (.fact "grant representatives of the media access to the facility for purposes of reporting items of public interest, consistent with the preservation of inmate privacy and the maintenance of order and security in the facility"), .review, 19700⟩,
  -- The procedures are to include, but not be limited to, the following:
  ⟨.inclusion, "The procedures are to", .yes, .no, "but not be limited to, the following", [], (.fact "but not be limited to, the following"), .review, 19701⟩,
  -- (a) a media representative shall obtain a written and signed waiver of privacy rights from each inmate whom he intends to film, tape, interview or otherwise record.
  ⟨.duty, "a media representative", .yes, .no, "obtain a written and signed waiver of privacy rights from each inmate whom he intends to film, tape, interview or otherwise record", [], (.fact "obtain a written and signed waiver of privacy rights from each inmate whom he intends to film, tape, interview or otherwise record"), .review, 19702⟩,
  -- The waiver must be given voluntarily and competently and on a form which clearly states that the inmate has the right to refuse to be filmed, recorded, or interviewed.
  ⟨.duty, "The waiver", .yes, .no, "be given voluntarily and competently and on a form which clearly states that the inmate has the right to refuse to be filmed, recorded, or interviewed", [], (.fact "be given voluntarily and competently and on a form which clearly states that the inmate has the right to refuse to be filmed, recorded, or interviewed"), .review, 19703⟩,
  -- The signed waiver form shall be submitted to the facility administrator for review and maintained in the inmate case record.
  ⟨.duty, "The signed waiver form", .yes, .no, "be submitted to the facility administrator for review and maintained in the inmate case record", [], (.fact "be submitted to the facility administrator for review and maintained in the inmate case record"), .review, 19704⟩,
  -- (b) films, photographs and video/audio recordings to be publicly shown or aired shall be edited to delete any identifiable representations of inmates who have not signed privacy waiver forms.
  ⟨.duty, "films, photographs and video/audio recordings to be publicly shown or aired", .yes, .no, "be edited to delete any identifiable representations of inmates who have not signed privacy waiver forms", [], (.fact "be edited to delete any identifiable representations of inmates who have not signed privacy waiver forms"), .review, 19705⟩,
  -- (c) media representatives shall be informed that the use of a film or tape without the consent of identifiable inmates may lead to liability in tort and/or forfeiture of the privilege to enter the facility, and may constitute a violation of the Criminal Offender Record Information statute, M.G.L. c. 6, §§ 167 through 178.
  ⟨.duty, "media representatives", .yes, .no, "be informed that the use of a film or tape without the consent of identifiable inmates may lead to liability in tort and/or forfeiture of the privilege to enter the facility, and may constitute a violation of the Criminal Offender Record Information statute, M.G.L. c. 6, §§ 167 through 178", [], (.fact "be informed that the use of a film or tape without the consent of identifiable inmates may lead to liability in tort and/or forfeiture of the privilege to enter the facility, and may constitute a violation of the Criminal Offender Record Information statute, M.G.L. c. 6, §§ 167 through 178"), .review, 19706⟩
]
def art1305 : Article := ⟨1305,"103 CMR 910.06",art1305p0⟩

-- 103 CMR 910.07 https://www.mass.gov/regulations/103-CMR-91000-county-correctional-facilities-administration-and-management
def art1306p0 : Array Rule := #[
  -- Written policy and procedure shall provide for a system of communication within the county correctional facility and shall include, but not be limited to, the following;
  ⟨.duty, "Written policy and procedure", .yes, .no, "provide for a system of communication within the county correctional facility and shall include, but not be limited to, the following", [], (.both (.fact "provide for a system of communication within the county correctional facility") (.fact "include, but not be limited to, the following")), .review, 19707⟩,
  -- (1) Monthly meetings between the facility administrator and all department/division heads, or monthly meetings between the Administrator and all facility personnel;
  ⟨.statement, "", .yes, .no, "(1) Monthly meetings between the facility administrator and all department/division heads, or monthly meetings between the Administrator and all facility personnel;", [], (.fact "(1) Monthly meetings between the facility administrator and all department/division heads, or monthly meetings between the Administrator and all facility personnel;"), .nonoperative, 19708⟩,
  -- (2) Monthly meetings between department/division heads and their staff;
  ⟨.statement, "", .yes, .no, "(2) Monthly meetings between department/division heads and their staff;", [], (.fact "(2) Monthly meetings between department/division heads and their staff;"), .nonoperative, 19709⟩,
  -- and, (3) A system of two-way communication between all levels of staff and inmates.
  ⟨.statement, "", .yes, .no, "and, (3) A system of two-way communication between all levels of staff and inmates.", [], (.fact "and, (3) A system of two-way communication between all levels of staff and inmates."), .nonoperative, 19710⟩
]
def art1306 : Article := ⟨1306,"103 CMR 910.07",art1306p0⟩

-- 103 CMR 910.08 https://www.mass.gov/regulations/103-CMR-91000-county-correctional-facilities-administration-and-management
def art1307p0 : Array Rule := #[
  -- The county correctional facility's policy manual shall include a code of ethics conforming to governmental statutes and regulations relating to conflict of interest, campaigning, lobbying and political practices.
  ⟨.inclusion, "The county correctional facility's policy manual", .yes, .no, "a code of ethics conforming to governmental statutes and regulations relating to conflict of interest, campaigning, lobbying and political practices", [], (.fact "a code of ethics conforming to governmental statutes and regulations relating to conflict of interest, campaigning, lobbying and political practices"), .review, 19711⟩,
  -- It shall include, but not be limited to, the following provisions:
  ⟨.inclusion, "It", .yes, .no, "but not be limited to, the following provisions", [], (.fact "but not be limited to, the following provisions"), .review, 19712⟩,
  -- (a) conflict of interest; (b) gifts from inmates;
  ⟨.statement, "", .yes, .no, "(a) conflict of interest; (b) gifts from inmates;", [], (.fact "(a) conflict of interest; (b) gifts from inmates;"), .nonoperative, 19713⟩,
  -- and (c) gifts from contractors. REGULATORY AUTHORITY 103 CMR 910.00: M.G.L. c. 124, § (1), (c), (d) and (q);
  ⟨.statement, "", .yes, .no, "and (c) gifts from contractors. REGULATORY AUTHORITY 103 CMR 910.00: M.G.L. c. 124, § (1), (c), (d) and (q);", [], (.fact "and (c) gifts from contractors. REGULATORY AUTHORITY 103 CMR 910.00: M.G.L. c. 124, § (1), (c), (d) and (q);"), .nonoperative, 19714⟩,
  -- c. 127, §§ 1A and 1B.
  ⟨.statement, "", .yes, .no, "c. 127, §§ 1A and 1B.", [], (.fact "c. 127, §§ 1A and 1B."), .nonoperative, 19715⟩
]
def art1307 : Article := ⟨1307,"103 CMR 910.08",art1307p0⟩

-- 103 CMR 911.01 https://www.mass.gov/regulations/103-CMR-91100-county-correctional-facilities-budget-and-fiscal-management
def art1308p0 : Array Rule := #[
  -- The Sheriff/facility administrator shall prepare, submit, and justify a budget that provides the necessary resources for county correctional facility operations and programming.
  ⟨.duty, "The Sheriff/facility administrator", .yes, .no, "prepare, submit, and justify a budget that provides the necessary resources for county correctional facility operations and programming", [], (.fact "prepare, submit, and justify a budget that provides the necessary resources for county correctional facility operations and programming"), .review, 19716⟩,
  -- Facility staff shall participate in the preparation of the written budget request.
  ⟨.duty, "Facility staff", .yes, .no, "participate in the preparation of the written budget request", [], (.fact "participate in the preparation of the written budget request"), .draft, 19717⟩
]
def art1308 : Article := ⟨1308,"103 CMR 911.01",art1308p0⟩

-- 103 CMR 911.02 https://www.mass.gov/regulations/103-CMR-91100-county-correctional-facilities-budget-and-fiscal-management
def art1309p0 : Array Rule := #[
  -- There shall be an accounting system, consistent with M.G.L. c. 127, §§ 8 and 9, designed to show the current status of appropriations and expenditures, and which records essential financial information.
  ⟨.construction, "There", .yes, .no, "be an accounting system, consistent with M.G.L. c. 127, §§ 8 and 9, designed to show the current status of appropriations and expenditures, and which records essential financial information", [], (.fact "be an accounting system, consistent with M.G.L. c. 127, §§ 8 and 9, designed to show the current status of appropriations and expenditures, and which records essential financial information"), .review, 19718⟩
]
def art1309 : Article := ⟨1309,"103 CMR 911.02",art1309p0⟩

-- 103 CMR 911.03 https://www.mass.gov/regulations/103-CMR-91100-county-correctional-facilities-budget-and-fiscal-management
def art1310p0 : Array Rule := #[
  -- Written policy and procedure shall specify the methods used for the collection, safeguarding and disbursement of monies that comply with accepted accounting procedures established by the parent agency or other authority having jurisdiction.
  ⟨.duty, "Written policy and procedure", .yes, .no, "specify the methods used for the collection, safeguarding and disbursement of monies that comply with accepted accounting procedures established by the parent agency or other authority having jurisdiction", [], (.fact "specify the methods used for the collection, safeguarding and disbursement of monies that comply with accepted accounting procedures established by the parent agency or other authority having jurisdiction"), .review, 19719⟩,
  -- Procedures shall include, but not be limited to:
  ⟨.inclusion, "Procedures", .yes, .no, "but not be limited to", [], (.fact "but not be limited to"), .review, 19720⟩,
  -- (1) internal controls; (2) petty cash procedures;
  ⟨.statement, "", .yes, .no, "(1) internal controls; (2) petty cash procedures;", [], (.fact "(1) internal controls; (2) petty cash procedures;"), .nonoperative, 19721⟩,
  -- (3) bonding of appropriate staff;
  ⟨.statement, "", .yes, .no, "(3) bonding of appropriate staff;", [], (.fact "(3) bonding of appropriate staff;"), .nonoperative, 19722⟩,
  -- (4) signature control on checks; (5) handling of inmate funds, including accrual of interest;
  ⟨.statement, "", .yes, .no, "(4) signature control on checks; (5) handling of inmate funds, including accrual of interest;", [], (.fact "(4) signature control on checks; (5) handling of inmate funds, including accrual of interest;"), .nonoperative, 19723⟩,
  -- (6) employee expense reimbursement;
  ⟨.statement, "", .yes, .no, "(6) employee expense reimbursement;", [], (.fact "(6) employee expense reimbursement;"), .nonoperative, 19724⟩,
  -- (7) requisition and purchase of supplies and equipment;
  ⟨.statement, "", .yes, .no, "(7) requisition and purchase of supplies and equipment;", [], (.fact "(7) requisition and purchase of supplies and equipment;"), .nonoperative, 19725⟩,
  -- (8) issuance or use of vouchers.
  ⟨.statement, "", .yes, .no, "(8) issuance or use of vouchers.", [], (.fact "(8) issuance or use of vouchers."), .nonoperative, 19726⟩
]
def art1310 : Article := ⟨1310,"103 CMR 911.03",art1310p0⟩

-- 103 CMR 911.04 https://www.mass.gov/regulations/103-CMR-91100-county-correctional-facilities-budget-and-fiscal-management
def art1311p0 : Array Rule := #[
  -- (1) Written policy and procedure shall govern inventory control of property stores and other assets.
  ⟨.duty, "Written policy and procedure", .yes, .no, "govern inventory control of property stores and other assets", [], (.fact "govern inventory control of property stores and other assets"), .review, 19727⟩,
  -- (2) Inventories shall be conducted at least annually or at times stipulated by applicable statutes or the appropriate regulations of the parent agency or other authority having jurisdiction.
  ⟨.duty, "Inventories", .yes, .no, "be conducted at least annually or at times stipulated by applicable statutes or the appropriate regulations of the parent agency or other authority having jurisdiction", [], (.fact "be conducted at least annually or at times stipulated by applicable statutes or the appropriate regulations of the parent agency or other authority having jurisdiction"), .review, 19728⟩
]
def art1311 : Article := ⟨1311,"103 CMR 911.04",art1311p0⟩

-- 103 CMR 911.05 https://www.mass.gov/regulations/103-CMR-91100-county-correctional-facilities-budget-and-fiscal-management
def art1312p0 : Array Rule := #[
  -- Written policy, procedure and practice shall provide for an independent financial audit of the facility to be conducted once every two years.
  ⟨.duty, "Written policy, procedure and practice", .yes, .no, "provide for an independent financial audit of the facility to be conducted once every two years", [], (.fact "provide for an independent financial audit of the facility to be conducted once every two years"), .draft, 19729⟩
]
def art1312 : Article := ⟨1312,"103 CMR 911.05",art1312p0⟩

-- 103 CMR 911.06 https://www.mass.gov/regulations/103-CMR-91100-county-correctional-facilities-budget-and-fiscal-management
def art1313p0 : Array Rule := #[
  -- (1) Written policy and procedure shall allow for inmate purchase of approved items not furnished by the facility.
  ⟨.duty, "Written policy and procedure", .yes, .no, "allow for inmate purchase of approved items not furnished by the facility", [], (.fact "allow for inmate purchase of approved items not furnished by the facility"), .draft, 19730⟩,
  -- (2) If an inmate commissary or canteen is established, there shall be procedures for strict control of its operation, the use of accepted accounting procedures, and an independent audit conducted in accordance with applicable statutes and the appropriate regulations of the parent agency or other authority having jurisdiction.
  ⟨.duty, "there", (.fact "If an inmate commissary or canteen is established"), .no, "be procedures for strict control of its operation, the use of accepted accounting procedures, and an independent audit conducted in accordance with applicable statutes and the appropriate regulations of the parent agency or other authority having jurisdiction", [], (.fact "be procedures for strict control of its operation, the use of accepted accounting procedures, and an independent audit conducted in accordance with applicable statutes and the appropriate regulations of the parent agency or other authority having jurisdiction"), .review, 19731⟩
]
def art1313 : Article := ⟨1313,"103 CMR 911.06",art1313p0⟩

-- 103 CMR 911.07 https://www.mass.gov/regulations/103-CMR-91100-county-correctional-facilities-budget-and-fiscal-management
def art1314p0 : Array Rule := #[
  -- If an industries program exists at the facility, in accordance with M.G.L. c. 127, § 51, the number of inmates employed, the kind and quantity of goods manufactured, the amount of goods sold and monies received shall be conducted in accordance with applicable statutes and the appropriate regulations established by the parent agency or other authority having jurisdiction.
  ⟨.duty, "in accordance with M.G.L. c. 127, § 51, the number of inmates employed, the kind and quantity of goods manufactured, the amount of goods sold and monies received", (.fact "If an industries program exists at the facility"), .no, "be conducted in accordance with applicable statutes and the appropriate regulations established by the parent agency or other authority having jurisdiction", [], (.fact "be conducted in accordance with applicable statutes and the appropriate regulations established by the parent agency or other authority having jurisdiction"), .review, 19732⟩
]
def art1314 : Article := ⟨1314,"103 CMR 911.07",art1314p0⟩

-- 103 CMR 911.08 https://www.mass.gov/regulations/103-CMR-91100-county-correctional-facilities-budget-and-fiscal-management
def art1315p0 : Array Rule := #[
  -- Written policy and procedure regarding inmate funds shall be established and include the following:
  ⟨.duty, "Written policy and procedure regarding inmate funds", .yes, .no, "be established and include the following", [], (.fact "be established and include the following"), .review, 19733⟩,
  -- (1) Upon receipt of an outstanding victim and witness assessment from a court, the Sheriff/facility administrator shall transmit to the court any part or all of the monies earned or received by the inmate and held by the county correctional facility, except monies derived from interest earned upon such deposits.
  ⟨.duty, "the Sheriff/facility administrator", (.fact "Upon receipt of an outstanding victim and witness assessment from a court"), (.fact "except monies derived from interest earned upon such deposits"), "transmit to the court any part or all of the monies earned or received by the inmate and held by the county correctional facility", [], (.fact "transmit to the court any part or all of the monies earned or received by the inmate and held by the county correctional facility"), .review, 19734⟩,
  -- (2) Any monies derived from interest earned upon the deposit of such monies and revenue generated by the sale or purchase of goods or services to persons in county correctional facilities may be expended for the general welfare of all the inmates at the discretion of the Sheriff/facility administrator.
  ⟨.permission, "Any monies derived from interest earned", (.fact "upon the deposit of such monies and revenue generated by the sale or purchase of goods or services to persons in county correctional facilities"), .no, "be expended for the general welfare of all the inmates at the discretion of the Sheriff/facility administrator", [], (.fact "be expended for the general welfare of all the inmates at the discretion of the Sheriff/facility administrator"), .review, 19735⟩,
  -- (3) When transactions between inmates are permitted, staff approval shall be necessary for such transactions.
  ⟨.duty, "staff approval", (.fact "When transactions between inmates are permitted"), .no, "be necessary for such transactions", [], (.fact "be necessary for such transactions"), .review, 19736⟩,
  -- REGULATORY AUTHORITY 103 CMR 911.00: M.G.L. c. 124, § (1), (c), (d) and (q);
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 911.00: M.G.L. c. 124, § (1), (c), (d) and (q);", [], (.fact "REGULATORY AUTHORITY 103 CMR 911.00: M.G.L. c. 124, § (1), (c), (d) and (q);"), .nonoperative, 19737⟩,
  -- c. 127, §§ 1A and 1B.
  ⟨.statement, "", .yes, .no, "c. 127, §§ 1A and 1B.", [], (.fact "c. 127, §§ 1A and 1B."), .nonoperative, 19738⟩
]
def art1315 : Article := ⟨1315,"103 CMR 911.08",art1315p0⟩

-- 103 CMR 914.01 https://www.mass.gov/regulations/103-CMR-91400-county-correctional-facilities-personnel
def art1316p0 : Array Rule := #[
  -- (1) Each county correctional facility shall provide a personnel manual which includes, but is not limited to, policy and procedure for the following areas:
  ⟨.duty, "Each county correctional facility", .yes, .no, "provide a personnel manual which includes, but is not limited to, policy and procedure for the following areas", [], (.fact "provide a personnel manual which includes, but is not limited to, policy and procedure for the following areas"), .review, 19739⟩,
  -- (a) organizational structure; (b) recruitment and selection;
  ⟨.statement, "", .yes, .no, "(a) organizational structure; (b) recruitment and selection;", [], (.fact "(a) organizational structure; (b) recruitment and selection;"), .nonoperative, 19740⟩,
  -- (c) equal employment opportunity provisions;
  ⟨.statement, "", .yes, .no, "(c) equal employment opportunity provisions;", [], (.fact "(c) equal employment opportunity provisions;"), .nonoperative, 19741⟩,
  -- (d) reasonable accommodation to the known impairments of an employee or applicant having a disability;
  ⟨.statement, "", .yes, .no, "(d) reasonable accommodation to the known impairments of an employee or applicant having a disability;", [], (.fact "(d) reasonable accommodation to the known impairments of an employee or applicant having a disability;"), .nonoperative, 19742⟩,
  -- (e) job qualifications, descriptions and responsibilities;
  ⟨.statement, "", .yes, .no, "(e) job qualifications, descriptions and responsibilities;", [], (.fact "(e) job qualifications, descriptions and responsibilities;"), .nonoperative, 19743⟩,
  -- (f) job classification plan; (g) wage and benefit plan;
  ⟨.statement, "", .yes, .no, "(f) job classification plan; (g) wage and benefit plan;", [], (.fact "(f) job classification plan; (g) wage and benefit plan;"), .nonoperative, 19744⟩,
  -- (h) holidays, leaves and work hours;
  ⟨.statement, "", .yes, .no, "(h) holidays, leaves and work hours;", [], (.fact "(h) holidays, leaves and work hours;"), .nonoperative, 19745⟩,
  -- (i) personnel records; (j) performance evaluations;
  ⟨.statement, "", .yes, .no, "(i) personnel records; (j) performance evaluations;", [], (.fact "(i) personnel records; (j) performance evaluations;"), .nonoperative, 19746⟩,
  -- (k) promotions, retirements, resignations, layoffs and terminations;
  ⟨.statement, "", .yes, .no, "(k) promotions, retirements, resignations, layoffs and terminations;", [], (.fact "(k) promotions, retirements, resignations, layoffs and terminations;"), .nonoperative, 19747⟩,
  -- (l) employee-management relations;
  ⟨.statement, "", .yes, .no, "(l) employee-management relations;", [], (.fact "(l) employee-management relations;"), .nonoperative, 19748⟩,
  -- (m) physical fitness; (n) employee discipline;
  ⟨.statement, "", .yes, .no, "(m) physical fitness; (n) employee discipline;", [], (.fact "(m) physical fitness; (n) employee discipline;"), .nonoperative, 19749⟩,
  -- (o) grievances and appeals; (p) insurance and professional liability provisions;
  ⟨.statement, "", .yes, .no, "(o) grievances and appeals; (p) insurance and professional liability provisions;", [], (.fact "(o) grievances and appeals; (p) insurance and professional liability provisions;"), .nonoperative, 19750⟩,
  -- (q) code of ethics to include statement regarding conflict of interest;
  ⟨.inclusion, "code of ethics to", .yes, .no, "statement regarding conflict of interest", [], (.fact "statement regarding conflict of interest"), .review, 19751⟩,
  -- (r) drug-free workplace (s) sexual harassment prohibition;
  ⟨.statement, "", .yes, .no, "(r) drug-free workplace (s) sexual harassment prohibition;", [], (.fact "(r) drug-free workplace (s) sexual harassment prohibition;"), .nonoperative, 19752⟩,
  -- (t) sexual misconduct; and (u) domestic violence.
  ⟨.statement, "", .yes, .no, "(t) sexual misconduct; and (u) domestic violence.", [], (.fact "(t) sexual misconduct; and (u) domestic violence."), .nonoperative, 19753⟩,
  -- (2) A copy of the personnel manual shall be accessible to each employee and its contents shall be explained at employee orientation.
  ⟨.duty, "A copy of the personnel manual", .yes, .no, "be accessible to each employee and its contents shall be explained at employee orientation", [], (.fact "be accessible to each employee and its contents shall be explained at employee orientation"), .review, 19754⟩
]
def art1316 : Article := ⟨1316,"103 CMR 914.01",art1316p0⟩

-- 103 CMR 914.02 https://www.mass.gov/regulations/103-CMR-91400-county-correctional-facilities-personnel
def art1317p0 : Array Rule := #[
  -- (1) Written policy and procedure shall specify that the selection, retention, and promotion of all personnel is on the basis of merit and specified qualifications to include the following:
  ⟨.duty, "Written policy and procedure", .yes, .no, "specify that the selection, retention, and promotion of all personnel is on the basis of merit and specified qualifications to include the following", [], (.fact "specify that the selection, retention, and promotion of all personnel is on the basis of merit and specified qualifications to include the following"), .review, 19755⟩,
  -- (a) eligibility for appointment as a correction officer or other security employee a person shall be at least 19 years old, have a high school diploma or its equivalent, and be physically fit;
  ⟨.duty, "eligibility for appointment as a correction officer or other security employee a person", .yes, .no, "be at least 19 years old, have a high school diploma or its equivalent, and be physically fit", [⟨"at least 19 years",.ge,19,1,"year"⟩], (.fact "be at least 19 years old, have a high school diploma or its equivalent, and be physically fit"), .review, 19756⟩,
  -- and, (b) eligibility requirements for professional, treatment, administrative and other positions shall be established by the Sheriff/facility administrator in accordance with the duties and responsibilities of the position and with any legal requirements for certification, licensing or training.
  ⟨.duty, "and, (b) eligibility requirements for professional, treatment, administrative and other positions", .yes, .no, "be established by the Sheriff/facility administrator in accordance with the duties and responsibilities of the position and with any legal requirements for certification, licensing or training", [], (.fact "be established by the Sheriff/facility administrator in accordance with the duties and responsibilities of the position and with any legal requirements for certification, licensing or training"), .review, 19757⟩,
  -- (2) Written policy and procedure shall encourage promotion from within the organization.
  ⟨.duty, "Written policy and procedure", .yes, .no, "encourage promotion from within the organization", [], (.fact "encourage promotion from within the organization"), .draft, 19758⟩,
  -- (3) Written policy and procedure shall specify that equal employment opportunity exists for all positions.
  ⟨.duty, "Written policy and procedure", .yes, .no, "specify that equal employment opportunity exists for all positions", [], (.fact "specify that equal employment opportunity exists for all positions"), .draft, 19759⟩,
  -- There shall be no discrimination in hiring on the grounds of race, color, religion, national origin, handicap, creed or sex.
  ⟨.duty, "There", .yes, .no, "be no discrimination in hiring on the grounds of race, color, religion, national origin, handicap, creed or sex", [], (.fact "be no discrimination in hiring on the grounds of race, color, religion, national origin, handicap, creed or sex"), .review, 19760⟩,
  -- (4) In accordance with state and federal statutes, the county correctional facility shall conduct a criminal record check on all new employees to ascertain whether there are criminal convictions which may have a specific relationship to job performance.
  ⟨.duty, "In accordance with state and federal statutes, the county correctional facility", .yes, .no, "conduct a criminal record check on all new employees to ascertain whether there are criminal convictions which may have a specific relationship to job performance", [], (.fact "conduct a criminal record check on all new employees to ascertain whether there are criminal convictions which may have a specific relationship to job performance"), .review, 19761⟩,
  -- (5) Written policy and procedure shall provide that all employees who have daily direct contact with inmates receive a physical examination prior to job assignment.
  ⟨.duty, "Written policy and procedure", .yes, .no, "provide that all employees who have daily direct contact with inmates receive a physical examination prior to job assignment", [], (.fact "provide that all employees who have daily direct contact with inmates receive a physical examination prior to job assignment"), .draft, 19762⟩,
  -- All other employees shall receive a medical screening prior to job assignment.
  ⟨.duty, "All other employees", .yes, .no, "receive a medical screening prior to job assignment", [], (.fact "receive a medical screening prior to job assignment"), .draft, 19763⟩,
  -- Provisions shall exist for re-examination when necessary.
  ⟨.duty, "Provisions", (.fact "when necessary"), .no, "exist for re-examination", [], (.fact "exist for re-examination"), .draft, 19764⟩
]
def art1317 : Article := ⟨1317,"103 CMR 914.02",art1317p0⟩

-- 103 CMR 914.03 https://www.mass.gov/regulations/103-CMR-91400-county-correctional-facilities-personnel
def art1318p0 : Array Rule := #[
  -- (1) Written policy and procedure shall specify that permanent employees are appointed initially for a probationary term of not less than six months but not more than one year.
  ⟨.duty, "Written policy and procedure", .yes, .no, "specify that permanent employees are appointed initially for a probationary term of not less than six months but not more than one year", [⟨"not less than six months",.ge,6,1,"month"⟩, ⟨"not more than one year",.le,1,1,"year"⟩], (.fact "specify that permanent employees are appointed initially for a probationary term of not less than six months but not more than one year"), .draft, 19765⟩,
  -- (2) Written policy and procedure shall require that a written performance evaluation of all employees is completed at the end of the probationary period and at least annually thereafter, and shall be based on defined criteria related to job performance.
  ⟨.duty, "Written policy and procedure", .yes, .no, "require that a written performance evaluation of all employees is completed at the end of the probationary period and at least annually thereafter, and shall be based on defined criteria related to job performance", [], (.both (.fact "require that a written performance evaluation of all employees is completed at the end of the probationary period and at least annually thereafter,") (.fact "be based on defined criteria related to job performance")), .review, 19766⟩,
  -- The evaluation shall bear a direct relationship to the skills, knowledge areas, aptitudes and personal characteristics defined in the job analysis and the duties and responsibilities listed in the job description.
  ⟨.duty, "The evaluation", .yes, .no, "bear a direct relationship to the skills, knowledge areas, aptitudes and personal characteristics defined in the job analysis and the duties and responsibilities listed in the job description", [], (.fact "bear a direct relationship to the skills, knowledge areas, aptitudes and personal characteristics defined in the job analysis and the duties and responsibilities listed in the job description"), .review, 19767⟩,
  -- The employee shall have the opportunity to review and discuss the evaluation with the individual who completes the form.
  ⟨.duty, "The employee", .yes, .no, "have the opportunity to review and discuss the evaluation with the individual who completes the form", [], (.fact "have the opportunity to review and discuss the evaluation with the individual who completes the form"), .review, 19768⟩,
  -- This evaluation shall be signed by both parties indicating a review has been completed.
  ⟨.duty, "This evaluation", .yes, .no, "be signed by both parties indicating a review has been completed", [], (.fact "be signed by both parties indicating a review has been completed"), .review, 19769⟩,
  -- If the employee disagrees with the evaluation, he/she shall have the right to express his/her opinions in writing without concern of reprisal.
  ⟨.duty, "he/she", (.fact "If the employee disagrees with the evaluation"), .no, "have the right to express his/her opinions in writing without concern of reprisal", [], (.fact "have the right to express his/her opinions in writing without concern of reprisal"), .review, 19770⟩,
  -- This statement shall be included with the evaluation in the personnel file.
  ⟨.duty, "This statement", .yes, .no, "be included with the evaluation in the personnel file", [], (.fact "be included with the evaluation in the personnel file"), .review, 19771⟩,
  -- (3) Written policy and procedure shall specify that selection, assignment, or transfer of an employee is based on facility need and the ability of the employee to perform the job.
  ⟨.duty, "Written policy and procedure", .yes, .no, "specify that selection, assignment, or transfer of an employee is based on facility need and the ability of the employee to perform the job", [], (.fact "specify that selection, assignment, or transfer of an employee is based on facility need and the ability of the employee to perform the job"), .review, 19772⟩
]
def art1318 : Article := ⟨1318,"103 CMR 914.03",art1318p0⟩

-- 103 CMR 914.04 https://www.mass.gov/regulations/103-CMR-91400-county-correctional-facilities-personnel
def art1319p0 : Array Rule := #[
  -- (1) A written compensation and benefit plan and a written job classification plan shall exist within the Personnel Manual.
  ⟨.duty, "A written compensation and benefit plan and a written job classification plan", .yes, .no, "exist within the Personnel Manual", [], (.fact "exist within the Personnel Manual"), .draft, 19773⟩,
  -- Employees shall have access to information on compensation and benefits and receive this information during new employee orientation.
  ⟨.duty, "Employees", .yes, .no, "have access to information on compensation and benefits and receive this information during new employee orientation", [], (.fact "have access to information on compensation and benefits and receive this information during new employee orientation"), .review, 19774⟩,
  -- (2) Written policy and procedure shall provide for an employee assistance program approved by the Sheriff.
  ⟨.duty, "Written policy and procedure", .yes, .no, "provide for an employee assistance program approved by the Sheriff", [], (.fact "provide for an employee assistance program approved by the Sheriff"), .draft, 19775⟩
]
def art1319 : Article := ⟨1319,"103 CMR 914.04",art1319p0⟩

-- 103 CMR 914.05 https://www.mass.gov/regulations/103-CMR-91400-county-correctional-facilities-personnel
def art1320p0 : Array Rule := #[
  -- (1) The Sheriff/facility administrator shall systematically determine the workload requirements for all categories of personnel and review them on an ongoing basis in order to ensure inmate access to staff, availability of support services and adequate security supervision of the inmates, staff, and the facility.
  ⟨.duty, "The Sheriff/facility administrator", .yes, .no, "systematically determine the workload requirements for all categories of personnel and review them on an ongoing basis in order to ensure inmate access to staff, availability of support services and adequate security supervision of the inmates, staff, and the facility", [], (.fact "systematically determine the workload requirements for all categories of personnel and review them on an ongoing basis in order to ensure inmate access to staff, availability of support services and adequate security supervision of the inmates, staff, and the facility"), .review, 19776⟩,
  -- A Security Staff Post Analysis, to include the calculation of a shift relief factor, shall be conducted, reviewed annually and updated as necessary.
  ⟨.duty, "A Security Staff Post Analysis, to include the calculation of a shift relief factor", .yes, .no, "be conducted, reviewed annually and updated as necessary", [], (.fact "be conducted, reviewed annually and updated as necessary"), .review, 19777⟩,
  -- (2) Written policy, procedure and practice shall require that when both males and females are incarcerated in the county correctional facility at least one male and one female staff members is on duty at all times.
  ⟨.duty, "Written policy, procedure and practice", (.fact "when both males and females are incarcerated in the county correctional facility at least one male and one female staff members is on duty at all times"), .no, "require that", [], (.fact "require that"), .review, 19778⟩,
  -- (3) Written policy and procedure shall provide for provisional appointments or reserve security staff to ensure the availability of trained personnel for short-term, full-time or part-time work in special or emergency situations.
  ⟨.duty, "Written policy and procedure", .yes, .no, "provide for provisional appointments or reserve security staff to ensure the availability of trained personnel for short-term, full-time or part-time work in special or emergency situations", [], (.fact "provide for provisional appointments or reserve security staff to ensure the availability of trained personnel for short-term, full-time or part-time work in special or emergency situations"), .review, 19779⟩
]
def art1320 : Article := ⟨1320,"103 CMR 914.05",art1320p0⟩

-- 103 CMR 914.06 https://www.mass.gov/regulations/103-CMR-91400-county-correctional-facilities-personnel
def art1321p0 : Array Rule := #[
  -- (1) The Sheriff/facility administrator shall maintain a current, accurate and confidential personnel record for each employee.
  ⟨.duty, "The Sheriff/facility administrator", .yes, .no, "maintain a current, accurate and confidential personnel record for each employee", [], (.fact "maintain a current, accurate and confidential personnel record for each employee"), .review, 19780⟩,
  -- (2) Written policy and procedure shall specify the confidentiality of the personnel record and restrict the record's availability to the employee who is the subject of the record, to administrators and supervisors directly responsible for the employee, and to other personnel who need the information for the performance of their duties, in accordance with the Fair Information Practices Act, M.G.L. c. 66A and 501 CMR 3.00: Privacy and Confidentiality.
  ⟨.duty, "Written policy and procedure", .yes, .no, "specify the confidentiality of the personnel record and restrict the record's availability to the employee who is the subject of the record, to administrators and supervisors directly responsible for the employee, and to other personnel who need the information for the performance of their duties, in accordance with the Fair Information Practices Act, M.G.L. c. 66A and 501 CMR 3.00: Privacy and Confidentiality", [], (.fact "specify the confidentiality of the personnel record and restrict the record's availability to the employee who is the subject of the record, to administrators and supervisors directly responsible for the employee, and to other personnel who need the information for the performance of their duties, in accordance with the Fair Information Practices Act, M.G.L. c. 66A and 501 CMR 3.00: Privacy and Confidentiality"), .review, 19781⟩,
  -- (3) Written policy and procedure shall make provision for employees to challenge all information in their personnel file and establish a process for correction or removal of inaccuracies.
  ⟨.duty, "Written policy and procedure", .yes, .no, "make provision for employees to challenge all information in their personnel file and establish a process for correction or removal of inaccuracies", [], (.fact "make provision for employees to challenge all information in their personnel file and establish a process for correction or removal of inaccuracies"), .review, 19782⟩,
  -- REGULATORY AUTHORITY 103 CMR 914.00: M.G.L. c. 124, § (1), (c), (d) and (q);
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 914.00: M.G.L. c. 124, § (1), (c), (d) and (q);", [], (.fact "REGULATORY AUTHORITY 103 CMR 914.00: M.G.L. c. 124, § (1), (c), (d) and (q);"), .nonoperative, 19783⟩,
  -- c. 127, §§ 1A and 1B.
  ⟨.statement, "", .yes, .no, "c. 127, §§ 1A and 1B.", [], (.fact "c. 127, §§ 1A and 1B."), .nonoperative, 19784⟩
]
def art1321 : Article := ⟨1321,"103 CMR 914.06",art1321p0⟩

-- 103 CMR 915.01 https://www.mass.gov/regulations/103-CMR-91500-county-correctional-facilities-training-and-staff-development
def art1322p0 : Array Rule := #[
  -- The Sheriff/facility administrator shall develop guidelines for training and staff development including, but not limited to, the following areas:
  ⟨.duty, "The Sheriff/facility administrator", .yes, .no, "develop guidelines for training and staff development including, but not limited to, the following areas", [], (.fact "develop guidelines for training and staff development including, but not limited to, the following areas"), .review, 19785⟩,
  -- (1) Written policy and procedure shall require training programs for all employees, which are specifically planned, coordinated and supervised by a qualified employee at the supervisory level.
  ⟨.duty, "Written policy and procedure", .yes, .no, "require training programs for all employees, which are specifically planned, coordinated and supervised by a qualified employee at the supervisory level", [], (.fact "require training programs for all employees, which are specifically planned, coordinated and supervised by a qualified employee at the supervisory level"), .review, 19786⟩,
  -- If the facility has more than 100 employees, one full-time person or full-time equivalent position shall be provided to coordinate and supervise a training program.
  ⟨.duty, "one full-time person or full-time equivalent position", (.fact "If the facility has more than 100 employees"), .no, "be provided to coordinate and supervise a training program", [⟨"more than 100 employees",.gt,100,1,"employee"⟩], (.fact "be provided to coordinate and supervise a training program"), .review, 19787⟩,
  -- The individual coordinating and supervising the program shall be certified at a Trainer II level or equivalent;
  ⟨.duty, "The individual coordinating and supervising the program", .yes, .no, "be certified at a Trainer II level or equivalent", [], (.fact "be certified at a Trainer II level or equivalent"), .review, 19788⟩,
  -- (2) Written policy and procedure shall require as a part of orientation, that every employee shall be required to read and understand the county correctional facility's policies and procedures applicable to the employee’s position, and that every employee receive an overview of the operation of each of the facility’s units, as well as the mission and goals of the county correctional facility.
  ⟨.duty, "Written policy and procedure", .yes, .no, "require as a part of orientation, that every employee shall be required to read and understand the county correctional facility's policies and procedures applicable to the employee’s position, and that every employee receive an overview of the operation of each of the facility’s units, as well as the mission and goals of the county correctional facility", [], (.fact "require as a part of orientation, that every employee shall be required to read and understand the county correctional facility's policies and procedures applicable to the employee’s position, and that every employee receive an overview of the operation of each of the facility’s units, as well as the mission and goals of the county correctional facility"), .review, 19789⟩,
  -- (3) Written policy and procedure shall provide that the training curriculum and plan is developed, evaluated and updated based on an annual needs assessment that identifies current job-related training needs;
  ⟨.duty, "Written policy and procedure", .yes, .no, "provide that the training curriculum and plan is developed, evaluated and updated based on an annual needs assessment that identifies current job-related training needs", [], (.fact "provide that the training curriculum and plan is developed, evaluated and updated based on an annual needs assessment that identifies current job-related training needs"), .review, 19790⟩,
  -- (4) Each county correctional facility with more than 100 employees, shall establish an Advisory Training Committee (ATC) composed of the facility training officer and representative staff.
  ⟨.duty, "Each county correctional facility with more than 100 employees", .yes, .no, "establish an Advisory Training Committee (ATC) composed of the facility training officer and representative staff", [⟨"more than 100 employees",.gt,100,1,"employee"⟩], (.fact "establish an Advisory Training Committee (ATC) composed of the facility training officer and representative staff"), .review, 19791⟩,
  -- The ATC shall assist in the development of training plans, identify needs, assess and implement training plans and evaluate and review training programs as required.
  ⟨.duty, "The ATC", .yes, .no, "assist in the development of training plans, identify needs, assess and implement training plans and evaluate and review training programs as required", [], (.fact "assist in the development of training plans, identify needs, assess and implement training plans and evaluate and review training programs as required"), .review, 19792⟩,
  -- This committee shall meet quarterly and report in writing to the Sheriff/facility administrator;
  ⟨.duty, "This committee", .yes, .no, "meet quarterly and report in writing to the Sheriff/facility administrator", [], (.fact "meet quarterly and report in writing to the Sheriff/facility administrator"), .review, 19793⟩,
  -- (5) The use of available resources of other public or private agencies, private industry, colleges and libraries to complement the county correctional facility's training and staff development program.
  ⟨.statement, "", .yes, .no, "(5) The use of available resources of other public or private agencies, private industry, colleges and libraries to complement the county correctional facility's training and staff development program.", [], (.fact "(5) The use of available resources of other public or private agencies, private industry, colleges and libraries to complement the county correctional facility's training and staff development program."), .nonoperative, 19794⟩
]
def art1322 : Article := ⟨1322,"103 CMR 915.01",art1322p0⟩

-- 103 CMR 915.02 https://www.mass.gov/regulations/103-CMR-91500-county-correctional-facilities-training-and-staff-development
def art1323p0 : Array Rule := #[
  -- The Sheriff/facility administrator shall ensure that all county correctional facility personnel are trained in the implementation of written emergency plans, to include:
  ⟨.duty, "The Sheriff/facility administrator", .yes, .no, "ensure that all county correctional facility personnel are trained in the implementation of written emergency plans, to include", [], (.fact "ensure that all county correctional facility personnel are trained in the implementation of written emergency plans, to include"), .review, 19795⟩,
  -- (1) Requiring all new employees to be familiar with the written emergency plans prior to permanent work assignment;
  ⟨.statement, "", .yes, .no, "(1) Requiring all new employees to be familiar with the written emergency plans prior to permanent work assignment;", [], (.fact "(1) Requiring all new employees to be familiar with the written emergency plans prior to permanent work assignment;"), .nonoperative, 19796⟩,
  -- (2) Requiring a review of all plans as an element of the in-service training program;
  ⟨.statement, "", .yes, .no, "(2) Requiring a review of all plans as an element of the in-service training program;", [], (.fact "(2) Requiring a review of all plans as an element of the in-service training program;"), .nonoperative, 19797⟩,
  -- and (3) Work stoppage and riot/disturbance plans are communicated only to appropriate supervisory or other personnel directly involved in the implementation of those plans.
  ⟨.statement, "", .yes, .no, "and (3) Work stoppage and riot/disturbance plans are communicated only to appropriate supervisory or other personnel directly involved in the implementation of those plans.", [], (.fact "and (3) Work stoppage and riot/disturbance plans are communicated only to appropriate supervisory or other personnel directly involved in the implementation of those plans."), .nonoperative, 19798⟩
]
def art1323 : Article := ⟨1323,"103 CMR 915.02",art1323p0⟩

-- 103 CMR 915.03 https://www.mass.gov/regulations/103-CMR-91500-county-correctional-facilities-training-and-staff-development
def art1324p0 : Array Rule := #[
  -- (1) Written policy and procedure shall provide that all new correctional officer personnel receive 160 hours of orientation and training during their first year of employment;
  ⟨.duty, "Written policy and procedure", .yes, .no, "provide that all new correctional officer personnel receive 160 hours of orientation and training during their first year of employment", [], (.fact "provide that all new correctional officer personnel receive 160 hours of orientation and training during their first year of employment"), .review, 19799⟩,
  -- 40 of these hours shall be completed prior to an officer being independently assigned to a particular post.
  ⟨.duty, "40 of these hours", .yes, .no, "be completed prior to an officer being independently assigned to a particular post", [], (.fact "be completed prior to an officer being independently assigned to a particular post"), .review, 19800⟩,
  -- At a minimum, this training shall cover the following areas:
  ⟨.duty, "At a minimum, this training", .yes, .no, "cover the following areas", [], (.fact "cover the following areas"), .review, 19801⟩,
  -- (a) security and search procedures;
  ⟨.statement, "", .yes, .no, "(a) security and search procedures;", [], (.fact "(a) security and search procedures;"), .nonoperative, 19802⟩,
  -- (b) use of force regulations and tactics;
  ⟨.statement, "", .yes, .no, "(b) use of force regulations and tactics;", [], (.fact "(b) use of force regulations and tactics;"), .nonoperative, 19803⟩,
  -- (c) supervision of inmates; (d) report writing;
  ⟨.statement, "", .yes, .no, "(c) supervision of inmates; (d) report writing;", [], (.fact "(c) supervision of inmates; (d) report writing;"), .nonoperative, 19804⟩,
  -- (e) inmate and staff rules and regulations;
  ⟨.statement, "", .yes, .no, "(e) inmate and staff rules and regulations;", [], (.fact "(e) inmate and staff rules and regulations;"), .nonoperative, 19805⟩,
  -- (f) rights and responsibilities of inmates;
  ⟨.statement, "", .yes, .no, "(f) rights and responsibilities of inmates;", [], (.fact "(f) rights and responsibilities of inmates;"), .nonoperative, 19806⟩,
  -- (g) emergency procedures; (h) interpersonal relations;
  ⟨.statement, "", .yes, .no, "(g) emergency procedures; (h) interpersonal relations;", [], (.fact "(g) emergency procedures; (h) interpersonal relations;"), .nonoperative, 19807⟩,
  -- (i) social/cultural life styles of the inmate population;
  ⟨.statement, "", .yes, .no, "(i) social/cultural life styles of the inmate population;", [], (.fact "(i) social/cultural life styles of the inmate population;"), .nonoperative, 19808⟩,
  -- (j) communication skills; (k) first aid and CPR;
  ⟨.statement, "", .yes, .no, "(j) communication skills; (k) first aid and CPR;", [], (.fact "(j) communication skills; (k) first aid and CPR;"), .nonoperative, 19809⟩,
  -- (l) key control; (m) firearms training;
  ⟨.statement, "", .yes, .no, "(l) key control; (m) firearms training;", [], (.fact "(l) key control; (m) firearms training;"), .nonoperative, 19810⟩,
  -- (n) PREA; (o) ADA; and (p) suicide prevention.
  ⟨.statement, "", .yes, .no, "(n) PREA; (o) ADA; and (p) suicide prevention.", [], (.fact "(n) PREA; (o) ADA; and (p) suicide prevention."), .nonoperative, 19811⟩,
  -- All correction officers shall be given an additional 40 hours of training each year thereafter.
  ⟨.duty, "All correction officers", .yes, .no, "be given an additional 40 hours of training each year thereafter", [], (.fact "be given an additional 40 hours of training each year thereafter"), .review, 19812⟩,
  -- (2) Written policy and procedure shall provide that the county correctional facility's administrative and managerial staff receive at least 40 hours of orientation if they are new to the facility and at least 24 hours of management training each year thereafter, which shall include, but not be limited to, the following areas:
  ⟨.duty, "Written policy and procedure", (.fact "if they are new to the facility and at least 24 hours of management training each year thereafter, which shall include, but not be limited to, the following areas"), .no, "provide that the county correctional facility's administrative and managerial staff receive at least 40 hours of orientation", [⟨"at least 40 hours",.ge,40,1,"hour"⟩, ⟨"at least 24 hours",.ge,24,1,"hour"⟩], (.fact "provide that the county correctional facility's administrative and managerial staff receive at least 40 hours of orientation"), .review, 19813⟩,
  -- (a) general management and related subjects;
  ⟨.statement, "", .yes, .no, "(a) general management and related subjects;", [], (.fact "(a) general management and related subjects;"), .nonoperative, 19814⟩,
  -- (b) decision-making processes; (c) labor law;
  ⟨.statement, "", .yes, .no, "(b) decision-making processes; (c) labor law;", [], (.fact "(b) decision-making processes; (c) labor law;"), .nonoperative, 19815⟩,
  -- (d) employee-management relations;
  ⟨.statement, "", .yes, .no, "(d) employee-management relations;", [], (.fact "(d) employee-management relations;"), .nonoperative, 19816⟩,
  -- (e) the interaction of elements of the criminal justice system;
  ⟨.statement, "", .yes, .no, "(e) the interaction of elements of the criminal justice system;", [], (.fact "(e) the interaction of elements of the criminal justice system;"), .nonoperative, 19817⟩,
  -- and, (f) relationships with other service agencies.
  ⟨.statement, "", .yes, .no, "and, (f) relationships with other service agencies.", [], (.fact "and, (f) relationships with other service agencies."), .nonoperative, 19818⟩,
  -- (3) Written policy and procedure shall provide that all new support employees who have direct inmate contact receive 80 hours of orientation and training during their first year of employment.
  ⟨.duty, "Written policy and procedure", .yes, .no, "provide that all new support employees who have direct inmate contact receive 80 hours of orientation and training during their first year of employment", [], (.fact "provide that all new support employees who have direct inmate contact receive 80 hours of orientation and training during their first year of employment"), .review, 19819⟩,
  -- Of these hours, 40 shall be completed prior to being independently assigned to a particular job.
  ⟨.duty, "Of these hours, 40", .yes, .no, "be completed prior to being independently assigned to a particular job", [], (.fact "be completed prior to being independently assigned to a particular job"), .review, 19820⟩,
  -- Support employees shall receive an additional 40 hours of training during each subsequent year of employment.
  ⟨.duty, "Support employees", .yes, .no, "receive an additional 40 hours of training during each subsequent year of employment", [], (.fact "receive an additional 40 hours of training during each subsequent year of employment"), .draft, 19821⟩,
  -- At a minimum, this training shall cover the following areas:
  ⟨.duty, "At a minimum, this training", .yes, .no, "cover the following areas", [], (.fact "cover the following areas"), .review, 19822⟩
]
def art1324p1 : Array Rule := #[
  -- (a) security procedures and regulations;
  ⟨.statement, "", .yes, .no, "(a) security procedures and regulations;", [], (.fact "(a) security procedures and regulations;"), .nonoperative, 19823⟩,
  -- (b) rights and responsibilities of inmates;
  ⟨.statement, "", .yes, .no, "(b) rights and responsibilities of inmates;", [], (.fact "(b) rights and responsibilities of inmates;"), .nonoperative, 19824⟩,
  -- (c) emergency procedures; (d) interpersonal relations;
  ⟨.statement, "", .yes, .no, "(c) emergency procedures; (d) interpersonal relations;", [], (.fact "(c) emergency procedures; (d) interpersonal relations;"), .nonoperative, 19825⟩,
  -- (e) communication skills; (f) first aid and CPR;
  ⟨.statement, "", .yes, .no, "(e) communication skills; (f) first aid and CPR;", [], (.fact "(e) communication skills; (f) first aid and CPR;"), .nonoperative, 19826⟩,
  -- (g) PREA; (h) ADA; and (i) suicide prevention.
  ⟨.statement, "", .yes, .no, "(g) PREA; (h) ADA; and (i) suicide prevention.", [], (.fact "(g) PREA; (h) ADA; and (i) suicide prevention."), .nonoperative, 19827⟩,
  -- (4) Written policy and procedure shall provide that all new clerical/support employees who have minimal inmate contact;
  ⟨.duty, "Written policy and procedure", .yes, .no, "provide that all new clerical/support employees who have minimal inmate contact", [], (.fact "provide that all new clerical/support employees who have minimal inmate contact"), .review, 19828⟩,
  -- receive 40 hours of orientation and training during their first year of employment;
  ⟨.statement, "", .yes, .no, "receive 40 hours of orientation and training during their first year of employment;", [], (.fact "receive 40 hours of orientation and training during their first year of employment;"), .nonoperative, 19829⟩,
  -- 24 of these hours shall be completed prior to being independently assigned to a particular job.
  ⟨.duty, "24 of these hours", .yes, .no, "be completed prior to being independently assigned to a particular job", [], (.fact "be completed prior to being independently assigned to a particular job"), .review, 19830⟩,
  -- All clerical/support employees shall be given an additional 16 hours of training during each subsequent year of employment.
  ⟨.duty, "All clerical/support employees", .yes, .no, "be given an additional 16 hours of training during each subsequent year of employment", [], (.fact "be given an additional 16 hours of training during each subsequent year of employment"), .review, 19831⟩,
  -- (5) When a county correctional facility maintains an emergency response unit, written policy and procedure shall provide that all assigned personnel have appropriate experience and receive 40 hours of relevant training prior to assignment, and at least 16 of the 40 hours of annual training be specifically related to emergency unit assignments.
  ⟨.duty, "written policy and procedure", (.fact "When a county correctional facility maintains an emergency response unit"), .no, "provide that all assigned personnel have appropriate experience and receive 40 hours of relevant training prior to assignment, and at least 16 of the 40 hours of annual training be specifically related to emergency unit assignments", [], (.fact "provide that all assigned personnel have appropriate experience and receive 40 hours of relevant training prior to assignment, and at least 16 of the 40 hours of annual training be specifically related to emergency unit assignments"), .review, 19832⟩,
  -- (6) All personnel authorized to use firearms shall receive appropriate firearm training.
  ⟨.duty, "All personnel authorized to use firearms", .yes, .no, "receive appropriate firearm training", [], (.fact "receive appropriate firearm training"), .draft, 19833⟩,
  -- This training shall cover the use, safety, care, and constraints in the use of firearms.
  ⟨.duty, "This training", .yes, .no, "cover the use, safety, care, and constraints in the use of firearms", [], (.fact "cover the use, safety, care, and constraints in the use of firearms"), .review, 19834⟩,
  -- All authorized personnel shall be required to demonstrate competency on at least an annual basis.
  ⟨.duty, "All authorized personnel", .yes, .no, "be required to demonstrate competency on at least an annual basis", [], (.fact "be required to demonstrate competency on at least an annual basis"), .review, 19835⟩,
  -- (7) All personnel authorized to use chemical agents shall be thoroughly trained in their use and the treatment of individuals exposed to the chemical agent from a qualified instructor at least every two years.
  ⟨.duty, "All personnel authorized to use chemical agents", .yes, .no, "be thoroughly trained in their use and the treatment of individuals exposed to the chemical agent from a qualified instructor at least every two years", [], (.fact "be thoroughly trained in their use and the treatment of individuals exposed to the chemical agent from a qualified instructor at least every two years"), .review, 19836⟩,
  -- (8) All security personnel shall be trained in approved methods of defensive tactics and the use of force to control inmates.
  ⟨.duty, "All security personnel", .yes, .no, "be trained in approved methods of defensive tactics and the use of force to control inmates", [], (.fact "be trained in approved methods of defensive tactics and the use of force to control inmates"), .review, 19837⟩,
  -- (9) All part-time staff, consultants, and contractual personnel shall receive formal orientation appropriate to their assignments, and shall agree in writing to abide by all facility policies and procedures, particularly those relating to security, and the confidentiality of information.
  ⟨.duty, "All part-time staff, consultants, and contractual personnel", .yes, .no, "receive formal orientation appropriate to their assignments, and shall agree in writing to abide by all facility policies and procedures, particularly those relating to security, and the confidentiality of information", [], (.both (.fact "receive formal orientation appropriate to their assignments,") (.fact "agree in writing to abide by all facility policies and procedures, particularly those relating to security, and the confidentiality of information")), .review, 19838⟩
]
def art1324 : Article := ⟨1324,"103 CMR 915.03",(art1324p0 ++ art1324p1)⟩

-- 103 CMR 915.04 https://www.mass.gov/regulations/103-CMR-91500-county-correctional-facilities-training-and-staff-development
def art1325p0 : Array Rule := #[
  -- The Sheriff/facility administrator shall require that designated staff responsible for training maintain the following records:
  ⟨.duty, "The Sheriff/facility administrator", .yes, .no, "require that designated staff responsible for training maintain the following records", [], (.fact "require that designated staff responsible for training maintain the following records"), .review, 19839⟩,
  -- (1) Training records of all staff, and
  ⟨.statement, "", .yes, .no, "(1) Training records of all staff, and", [], (.fact "(1) Training records of all staff, and"), .nonoperative, 19840⟩,
  -- (2) Submission of quarterly written status reports to the Sheriff/facility administrator on all training activities.
  ⟨.statement, "", .yes, .no, "(2) Submission of quarterly written status reports to the Sheriff/facility administrator on all training activities.", [], (.fact "(2) Submission of quarterly written status reports to the Sheriff/facility administrator on all training activities."), .nonoperative, 19841⟩
]
def art1325 : Article := ⟨1325,"103 CMR 915.04",art1325p0⟩

-- 103 CMR 915.05 https://www.mass.gov/regulations/103-CMR-91500-county-correctional-facilities-training-and-staff-development
def art1326p0 : Array Rule := #[
  -- The Sheriff/facility administrator shall encourage employees to continue their education, and within available budgetary resources and subject to provisions of collective bargaining agreements, may provide reimbursement or administrative leave to employees attending approved professional meetings, seminars and similar work-related activities.
  ⟨.duty, "The Sheriff/facility administrator", (.fact "subject to provisions of collective bargaining agreements, may provide reimbursement or administrative leave to employees attending approved professional meetings, seminars and similar work-related activities"), .no, "encourage employees to continue their education, and within available budgetary resources and", [], (.fact "encourage employees to continue their education, and within available budgetary resources and"), .review, 19842⟩
]
def art1326 : Article := ⟨1326,"103 CMR 915.05",art1326p0⟩

-- 103 CMR 915.06 https://www.mass.gov/regulations/103-CMR-91500-county-correctional-facilities-training-and-staff-development
def art1327p0 : Array Rule := #[
  -- Hours in accordance with 103 CMR 915.03 TITLE POSITION Prior First Year Each Year to Job Thereafter CORRECTIONAL All staff assigned 40 120 40 OFFICERS: to full-time custodial and/or security posts.
  ⟨.statement, "", .yes, .no, "Hours in accordance with 103 CMR 915.03 TITLE POSITION Prior First Year Each Year to Job Thereafter CORRECTIONAL All staff assigned 40 120 40 OFFICERS: to full-time custodial and/or security posts.", [], (.fact "Hours in accordance with 103 CMR 915.03 TITLE POSITION Prior First Year Each Year to Job Thereafter CORRECTIONAL All staff assigned 40 120 40 OFFICERS: to full-time custodial and/or security posts."), .nonoperative, 19843⟩,
  -- ADMINISTRATIVE/ Facility Administra­ -­ 40 24 MANAGEMENT tors, Business Mana- PERSONNEL: gers, Personnel Direct­ (Additional ors, or other Super- Training) visors.
  ⟨.statement, "", .yes, .no, "ADMINISTRATIVE/ Facility Administra­ -­ 40 24 MANAGEMENT tors, Business Mana- PERSONNEL: gers, Personnel Direct­ (Additional ors, or other Super- Training) visors.", [], (.fact "ADMINISTRATIVE/ Facility Administra­ -­ 40 24 MANAGEMENT tors, Business Mana- PERSONNEL: gers, Personnel Direct­ (Additional ors, or other Super- Training) visors."), .nonoperative, 19844⟩,
  -- SUPPORT: Food Service, Industry 40 40 40 (Regular or Daily Work Supervisors, Farm Contact) Work Supervisors, Maint­ enance Work Supervisors, Social Service, Case Management CLERICAL/SUPPORT: Secretaries, Clerks 24 16 16 (Minimum Inmate Typist, PBX Operators, Contact) Computer & Warehouse Personnel, Accountants, Personnel Staff.
  ⟨.statement, "", .yes, .no, "SUPPORT: Food Service, Industry 40 40 40 (Regular or Daily Work Supervisors, Farm Contact) Work Supervisors, Maint­ enance Work Supervisors, Social Service, Case Management CLERICAL/SUPPORT: Secretaries, Clerks 24 16 16 (Minimum Inmate Typist, PBX Operators, Contact) Computer & Warehouse Personnel, Accountants, Personnel Staff.", [], (.fact "SUPPORT: Food Service, Industry 40 40 40 (Regular or Daily Work Supervisors, Farm Contact) Work Supervisors, Maint­ enance Work Supervisors, Social Service, Case Management CLERICAL/SUPPORT: Secretaries, Clerks 24 16 16 (Minimum Inmate Typist, PBX Operators, Contact) Computer & Warehouse Personnel, Accountants, Personnel Staff."), .nonoperative, 19845⟩,
  -- EMERGENCY UNIT Members of emergency *40 -­ **16 STAFF: or confrontation units.
  ⟨.statement, "", .yes, .no, "EMERGENCY UNIT Members of emergency *40 -­ **16 STAFF: or confrontation units.", [], (.fact "EMERGENCY UNIT Members of emergency *40 -­ **16 STAFF: or confrontation units."), .nonoperative, 19846⟩,
  -- PART-TIME EMPLOYEES & VOLUNTEERS: Appropriate to Assignments * May be part of 120 hours of on-the-job training required in first year as a correctional officer. ** May be part of 40 hours of required annual training.
  ⟨.permission, "PART-TIME EMPLOYEES & VOLUNTEERS: Appropriate to Assignments *", .yes, .no, "be part of 120 hours of on-the-job training required in first year as a correctional officer. ** May be part of 40 hours of required annual training", [], (.fact "be part of 120 hours of on-the-job training required in first year as a correctional officer. ** May be part of 40 hours of required annual training"), .review, 19847⟩,
  -- REGULATORY AUTHORITY 103 CMR 915.00: M.G.L. c. 124, § (1), (c), (d) and (q);
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 915.00: M.G.L. c. 124, § (1), (c), (d) and (q);", [], (.fact "REGULATORY AUTHORITY 103 CMR 915.00: M.G.L. c. 124, § (1), (c), (d) and (q);"), .nonoperative, 19848⟩,
  -- c. 127, §§ 1A and 1B.
  ⟨.statement, "", .yes, .no, "c. 127, §§ 1A and 1B.", [], (.fact "c. 127, §§ 1A and 1B."), .nonoperative, 19849⟩
]
def art1327 : Article := ⟨1327,"103 CMR 915.06",art1327p0⟩

-- 103 CMR 916.01 https://www.mass.gov/regulations/103-CMR-91600-county-correctional-facilities-management-information-system
def art1328p0 : Array Rule := #[
  -- The Sheriff/facility administrator shall provide guidelines for an organized information system which is part of overall research and decision making.
  ⟨.duty, "The Sheriff/facility administrator", .yes, .no, "provide guidelines for an organized information system which is part of overall research and decision making", [], (.fact "provide guidelines for an organized information system which is part of overall research and decision making"), .review, 19850⟩,
  -- Such guidelines shall include the following:
  ⟨.inclusion, "Such guidelines", .yes, .no, "the following", [], (.fact "the following"), .review, 19851⟩,
  -- (1) Written policy and procedure governing:
  ⟨.statement, "", .yes, .no, "(1) Written policy and procedure governing:", [], (.fact "(1) Written policy and procedure governing:"), .nonoperative, 19852⟩,
  -- (a) data collection; (b) access to data;
  ⟨.statement, "", .yes, .no, "(a) data collection; (b) access to data;", [], (.fact "(a) data collection; (b) access to data;"), .nonoperative, 19853⟩,
  -- (c) retrieval of data; (d) review of data;
  ⟨.statement, "", .yes, .no, "(c) retrieval of data; (d) review of data;", [], (.fact "(c) retrieval of data; (d) review of data;"), .nonoperative, 19854⟩,
  -- (e) use of data and relativity to both inmate and management (operational) needs;
  ⟨.statement, "", .yes, .no, "(e) use of data and relativity to both inmate and management (operational) needs;", [], (.fact "(e) use of data and relativity to both inmate and management (operational) needs;"), .nonoperative, 19855⟩,
  -- (f) storage of data; (g) security of information;
  ⟨.statement, "", .yes, .no, "(f) storage of data; (g) security of information;", [], (.fact "(f) storage of data; (g) security of information;"), .nonoperative, 19856⟩,
  -- (h) verification of data; and (i) adherence to Criminal Offender Record Information Statute (CORI) (M.G.L. c. 6, §§ 167 through 172), and in accordance with relevant requirements imposed by regulations of the Department of Criminal Justice Information Services (DCJIS) (803 CMR 2.00: General Information).
  ⟨.statement, "", .yes, .no, "(h) verification of data; and (i) adherence to Criminal Offender Record Information Statute (CORI) (M.G.L. c. 6, §§ 167 through 172), and in accordance with relevant requirements imposed by regulations of the Department of Criminal Justice Information Services (DCJIS) (803 CMR 2.00: General Information).", [], (.fact "(h) verification of data; and (i) adherence to Criminal Offender Record Information Statute (CORI) (M.G.L. c. 6, §§ 167 through 172), and in accordance with relevant requirements imposed by regulations of the Department of Criminal Justice Information Services (DCJIS) (803 CMR 2.00: General Information)."), .nonoperative, 19857⟩,
  -- (2) Written policy and procedure providing for an inmate population accounting system which shall include records on the following:
  ⟨.inclusion, "Written policy and procedure providing for an inmate population accounting system", (.fact "which"), .no, "records on the following", [], (.fact "records on the following"), .review, 19858⟩,
  -- (a) inmate admissions; (b) movement of inmates;
  ⟨.statement, "", .yes, .no, "(a) inmate admissions; (b) movement of inmates;", [], (.fact "(a) inmate admissions; (b) movement of inmates;"), .nonoperative, 19859⟩,
  -- and, (c) release of inmates. (3) The Sheriff/facility administrator shall encourage collaboration with criminal justice and service agencies in information gathering, exchange and standardization.
  ⟨.duty, "and, (c) release of inmates. (3) The Sheriff/facility administrator", .yes, .no, "encourage collaboration with criminal justice and service agencies in information gathering, exchange and standardization", [], (.fact "encourage collaboration with criminal justice and service agencies in information gathering, exchange and standardization"), .review, 19860⟩
]
def art1328 : Article := ⟨1328,"103 CMR 916.01",art1328p0⟩

-- 103 CMR 916.02 https://www.mass.gov/regulations/103-CMR-91600-county-correctional-facilities-management-information-system
def art1329p0 : Array Rule := #[
  -- The Sheriff/facility administrator shall make a monthly report to the Commissioner of all admissions and releases on a form designated by the Commissioner.
  ⟨.duty, "The Sheriff/facility administrator", .yes, .no, "make a monthly report to the Commissioner of all admissions and releases on a form designated by the Commissioner", [], (.fact "make a monthly report to the Commissioner of all admissions and releases on a form designated by the Commissioner"), .review, 19861⟩
]
def art1329 : Article := ⟨1329,"103 CMR 916.02",art1329p0⟩

-- 103 CMR 916.03 https://www.mass.gov/regulations/103-CMR-91600-county-correctional-facilities-management-information-system
def art1330p0 : Array Rule := #[
  -- The Sheriff/facility administrator of each county correctional facility shall cause to be maintained, consistent with M.G.L. c. 127, § 5, a calendar of all prisoners committed, in which shall be recorded the names of all prisoners, their places of abode, the time, cause and authority of each commitment, and, if they have been committed upon a sentence on conviction of crime, a description of their persons.
  ⟨.duty, "The Sheriff/facility administrator of each county correctional facility", (.fact "if they have been committed upon a sentence on conviction of crime, a description of their persons"), .no, "cause to be maintained, consistent with M.G.L. c. 127, § 5, a calendar of all prisoners committed, in which shall be recorded the names of all prisoners, their places of abode, the time, cause and authority of each commitment, and", [], (.fact "cause to be maintained, consistent with M.G.L. c. 127, § 5, a calendar of all prisoners committed, in which shall be recorded the names of all prisoners, their places of abode, the time, cause and authority of each commitment, and"), .review, 19862⟩,
  -- The calendar of inmates shall further record the time and authority for the release of every prisoner released and the time and manner of the escape of any prisoner who escapes.
  ⟨.duty, "The calendar of inmates", .yes, .no, "further record the time and authority for the release of every prisoner released and the time and manner of the escape of any prisoner who escapes", [], (.fact "further record the time and authority for the release of every prisoner released and the time and manner of the escape of any prisoner who escapes"), .review, 19863⟩,
  -- REGULATORY AUTHORITY 103 CMR 916.00: M.G.L. c. 124, § (1), (c), (d) and (q);
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 916.00: M.G.L. c. 124, § (1), (c), (d) and (q);", [], (.fact "REGULATORY AUTHORITY 103 CMR 916.00: M.G.L. c. 124, § (1), (c), (d) and (q);"), .nonoperative, 19864⟩,
  -- c. 127, §§ 1A and 1B. (MA REG. # 1334, Dated 3-10-17)
  ⟨.statement, "", .yes, .no, "c. 127, §§ 1A and 1B. (MA REG. # 1334, Dated 3-10-17)", [], (.fact "c. 127, §§ 1A and 1B. (MA REG. # 1334, Dated 3-10-17)"), .nonoperative, 19865⟩
]
def art1330 : Article := ⟨1330,"103 CMR 916.03",art1330p0⟩

-- 103 CMR 917.01 https://www.mass.gov/regulations/103-CMR-91700-county-correctional-facilities-research
def art1331p0 : Array Rule := #[
  -- The Sheriff/facility administrator shall develop guidelines governing the conduct of research.
  ⟨.duty, "The Sheriff/facility administrator", .yes, .no, "develop guidelines governing the conduct of research", [], (.fact "develop guidelines governing the conduct of research"), .draft, 19866⟩,
  -- Research shall include, but not be limited to, studies involving the use of interviews, questionnaires, and reviews of case records.
  ⟨.inclusion, "Research", .yes, .no, "but not be limited to, studies involving the use of interviews, questionnaires, and reviews of case records", [], (.fact "but not be limited to, studies involving the use of interviews, questionnaires, and reviews of case records"), .review, 19867⟩,
  -- It may not include any study which will expose research subjects to the possibility of physical, psychological or other harm as a consequence of their participation in the study.
  ⟨.ban, "It", .yes, .no, "include any study which will expose research subjects to the possibility of physical, psychological or other harm as a consequence of their participation in the study", [], (.fact "include any study which will expose research subjects to the possibility of physical, psychological or other harm as a consequence of their participation in the study"), .review, 19868⟩,
  -- Biomedical research and experimentation using inmate subjects is specifically prohibited under 103 CMR 932.19: Medical Experimentation and Research (Required).
  ⟨.statement, "", .yes, .no, "Biomedical research and experimentation using inmate subjects is specifically prohibited under 103 CMR 932.19: Medical Experimentation and Research (Required).", [], (.fact "Biomedical research and experimentation using inmate subjects is specifically prohibited under 103 CMR 932.19: Medical Experimentation and Research (Required)."), .nonoperative, 19869⟩
]
def art1331 : Article := ⟨1331,"103 CMR 917.01",art1331p0⟩

-- 103 CMR 917.02 https://www.mass.gov/regulations/103-CMR-91700-county-correctional-facilities-research
def art1332p0 : Array Rule := #[
  -- (1) The Sheriff/facility administrator shall in conformity with the parent agency's policy review and approve all facility research projects prior to implementation.
  ⟨.duty, "The Sheriff/facility administrator", .yes, .no, "in conformity with the parent agency's policy review and approve all facility research projects prior to implementation", [], (.fact "in conformity with the parent agency's policy review and approve all facility research projects prior to implementation"), .review, 19870⟩,
  -- (2) The Sheriff/facility administrator shall require, at a minimum, that the following information be provided in any application to conduct research in the facility:
  ⟨.duty, "The Sheriff/facility administrator", .yes, .no, "require, at a minimum, that the following information be provided in any application to conduct research in the facility", [], (.fact "require, at a minimum, that the following information be provided in any application to conduct research in the facility"), .review, 19871⟩,
  -- (a) the name, address, and telephone number of the principal researcher and of all research staff;
  ⟨.statement, "", .yes, .no, "(a) the name, address, and telephone number of the principal researcher and of all research staff;", [], (.fact "(a) the name, address, and telephone number of the principal researcher and of all research staff;"), .nonoperative, 19872⟩,
  -- (b) an endorsement by a recognized research organization, such as a university, private foundation, consulting firm or public agency certifying that the research is for valid scientific, educational, or other public purposes;
  ⟨.statement, "", .yes, .no, "(b) an endorsement by a recognized research organization, such as a university, private foundation, consulting firm or public agency certifying that the research is for valid scientific, educational, or other public purposes;", [], (.fact "(b) an endorsement by a recognized research organization, such as a university, private foundation, consulting firm or public agency certifying that the research is for valid scientific, educational, or other public purposes;"), .nonoperative, 19873⟩,
  -- (c) a summary of the goals of the study;
  ⟨.statement, "", .yes, .no, "(c) a summary of the goals of the study;", [], (.fact "(c) a summary of the goals of the study;"), .nonoperative, 19874⟩,
  -- (d) a description of the research design including procedures for data collection, procedures which will be followed to protect inmate privacy, details of any compensation to be paid to inmates;
  ⟨.procedure, "a description of the research design including procedures for data collection, procedures", (.fact "which"), .no, "be followed to protect inmate privacy, details of any compensation to be paid to inmates", [], (.fact "be followed to protect inmate privacy, details of any compensation to be paid to inmates"), .review, 19875⟩,
  -- and (e) when a study requires access to criminal offender record information (CORI), the researcher shall apply for access to the Department of Criminal Justice Information Services
  ⟨.construction, "and (e) the researcher", (.fact "when a study requires access to criminal offender record information (CORI)"), .no, "apply for access to the Department of Criminal Justice Information Services", [], (.fact "apply for access to the Department of Criminal Justice Information Services"), .review, 19876⟩,
  -- (DCJIS) and shall provide the Sheriff/facility administrator with a copy of the DCJIS' letter of approval before being allowed to begin the research.
  ⟨.duty, "and", .yes, .no, "provide the Sheriff/facility administrator with a copy of the DCJIS' letter of approval before being allowed to begin the research", [], (.fact "provide the Sheriff/facility administrator with a copy of the DCJIS' letter of approval before being allowed to begin the research"), .review, 19877⟩,
  -- (Refer to M.G.L. c. 6, § 173.)
  ⟨.statement, "", .yes, .no, "(Refer to M.G.L. c. 6, § 173.)", [], (.fact "(Refer to M.G.L. c. 6, § 173.)"), .nonoperative, 19878⟩
]
def art1332 : Article := ⟨1332,"103 CMR 917.02",art1332p0⟩

-- 103 CMR 917.03 https://www.mass.gov/regulations/103-CMR-91700-county-correctional-facilities-research
def art1333p0 : Array Rule := #[
  -- (1) Written policy and procedure shall govern the conduct of research to comply with state and federal guidelines for the use and dissemination of research findings and with accepted professional and scientific ethics.
  ⟨.duty, "Written policy and procedure", .yes, .no, "govern the conduct of research to comply with state and federal guidelines for the use and dissemination of research findings and with accepted professional and scientific ethics", [], (.fact "govern the conduct of research to comply with state and federal guidelines for the use and dissemination of research findings and with accepted professional and scientific ethics"), .review, 19879⟩,
  -- Research involving criminal offender record information
  ⟨.statement, "", .yes, .no, "Research involving criminal offender record information", [], (.fact "Research involving criminal offender record information"), .nonoperative, 19880⟩,
  -- (CORI) shall be conducted in accordance with regulations promulgated by DCJIS.
  ⟨.duty, "", .yes, .no, "be conducted in accordance with regulations promulgated by DCJIS", [], (.fact "be conducted in accordance with regulations promulgated by DCJIS"), .review, 19881⟩,
  -- (2) All inmates shall be informed that any participation in the research is purely voluntary and shall not affect the terms or length of their confinement.
  ⟨.duty, "All inmates", .yes, .no, "be informed that any participation in the research is purely voluntary and shall not affect the terms or length of their confinement", [], (.fact "be informed that any participation in the research is purely voluntary and shall not affect the terms or length of their confinement"), .review, 19882⟩,
  -- (3) The researcher shall provide a clear and comprehensible explanation of the study to all potential participants.
  ⟨.duty, "The researcher", .yes, .no, "provide a clear and comprehensible explanation of the study to all potential participants", [], (.fact "provide a clear and comprehensible explanation of the study to all potential participants"), .review, 19883⟩,
  -- (4) The name or other information which might lead to identification of a particular subject may not be used in any report of research results.
  ⟨.ban, "The name or other information", (.fact "which might lead to identification of a particular subject"), .no, "be used in any report of research results", [], (.fact "be used in any report of research results"), .review, 19884⟩,
  -- REGULATORY AUTHORITY 103 CMR 917.00: M.G.L. c. 124, § (1), (c), (d) and (q);
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 917.00: M.G.L. c. 124, § (1), (c), (d) and (q);", [], (.fact "REGULATORY AUTHORITY 103 CMR 917.00: M.G.L. c. 124, § (1), (c), (d) and (q);"), .nonoperative, 19885⟩,
  -- c. 127, §§ 1A and 1B. (MA REG. # 1334, Dated 3-10-17)
  ⟨.statement, "", .yes, .no, "c. 127, §§ 1A and 1B. (MA REG. # 1334, Dated 3-10-17)", [], (.fact "c. 127, §§ 1A and 1B. (MA REG. # 1334, Dated 3-10-17)"), .nonoperative, 19886⟩
]
def art1333 : Article := ⟨1333,"103 CMR 917.03",art1333p0⟩

-- 103 CMR 918.01 https://www.mass.gov/regulations/103-CMR-91800-county-correctional-facilities-inmate-records
def art1334p0 : Array Rule := #[
  -- (1) Written policy and procedure shall be developed governing case record management for inmate records which shall include, but not be limited to, the following:
  ⟨.duty, "Written policy and procedure", .yes, .no, "be developed governing case record management for inmate records which shall include, but not be limited to, the following", [], (.fact "be developed governing case record management for inmate records which shall include, but not be limited to, the following"), .review, 19887⟩,
  -- (a) establishment; (b) utilization;
  ⟨.statement, "", .yes, .no, "(a) establishment; (b) utilization;", [], (.fact "(a) establishment; (b) utilization;"), .nonoperative, 19888⟩,
  -- (c) content; (d) security and safety of all inmate case records;
  ⟨.statement, "", .yes, .no, "(c) content; (d) security and safety of all inmate case records;", [], (.fact "(c) content; (d) security and safety of all inmate case records;"), .nonoperative, 19889⟩,
  -- (e) privacy and security of legally privileged or confidential information;
  ⟨.statement, "", .yes, .no, "(e) privacy and security of legally privileged or confidential information;", [], (.fact "(e) privacy and security of legally privileged or confidential information;"), .nonoperative, 19890⟩,
  -- and (f) a schedule for the preservation, retirement or destruction of inactive case records.
  ⟨.statement, "", .yes, .no, "and (f) a schedule for the preservation, retirement or destruction of inactive case records.", [], (.fact "and (f) a schedule for the preservation, retirement or destruction of inactive case records."), .nonoperative, 19891⟩,
  -- (2) All inmate records shall be handled strictly in accordance with the relevant requirements imposed by the regulations of the Department of Criminal Justice Information Services (DCJIS) (M.G.L. c. 6, §§ 167 through 178;
  ⟨.duty, "All inmate records", .yes, .no, "be handled strictly in accordance with the relevant requirements imposed by the regulations of the Department of Criminal Justice Information Services (DCJIS) (M.G.L. c. 6, §§ 167 through 178", [], (.fact "be handled strictly in accordance with the relevant requirements imposed by the regulations of the Department of Criminal Justice Information Services (DCJIS) (M.G.L. c. 6, §§ 167 through 178"), .review, 19892⟩,
  -- 803 CMR 2.00: Criminal Offender Record Information
  ⟨.statement, "", .yes, .no, "803 CMR 2.00: Criminal Offender Record Information", [], (.fact "803 CMR 2.00: Criminal Offender Record Information"), .nonoperative, 19893⟩,
  -- (CORI)).
  ⟨.statement, "", .yes, .no, "(CORI)).", [], (.fact "(CORI))."), .nonoperative, 19894⟩
]
def art1334 : Article := ⟨1334,"103 CMR 918.01",art1334p0⟩

-- 103 CMR 918.02 https://www.mass.gov/regulations/103-CMR-91800-county-correctional-facilities-inmate-records
def art1335p0 : Array Rule := #[
  -- Written policy and procedure shall identify those persons within the county correctional facility, and other authorized persons, who shall have direct access to inmate records.
  ⟨.duty, "Written policy and procedure", .yes, .no, "identify those persons within the county correctional facility, and other authorized persons, who shall have direct access to inmate records", [], (.fact "identify those persons within the county correctional facility, and other authorized persons, who shall have direct access to inmate records"), .review, 19895⟩
]
def art1335 : Article := ⟨1335,"103 CMR 918.02",art1335p0⟩

-- 103 CMR 918.03 https://www.mass.gov/regulations/103-CMR-91800-county-correctional-facilities-inmate-records
def art1336p0 : Array Rule := #[
  -- (1) Written policy and procedure shall provide that the county correctional facility shall maintain an individual facility case record on all inmates committed, assigned or incarcerated in the facility.
  ⟨.duty, "Written policy and procedure", .yes, .no, "provide that the county correctional facility shall maintain an individual facility case record on all inmates committed, assigned or incarcerated in the facility", [], (.fact "provide that the county correctional facility shall maintain an individual facility case record on all inmates committed, assigned or incarcerated in the facility"), .review, 19896⟩,
  -- (2) The format of inmate case records shall be determined by the Sheriff/facility administrator, and the contents shall include, as applicable and appropriate, the following information:
  ⟨.duty, "The format of inmate case records", .yes, .no, "be determined by the Sheriff/facility administrator, and the contents shall include, as applicable and appropriate, the following information", [], (.fact "be determined by the Sheriff/facility administrator, and the contents shall include, as applicable and appropriate, the following information"), .review, 19897⟩,
  -- (a) Legal Data - the information to be included shall be related to the intake record, all data related to courts, administrative chronology, sentence and identification;
  ⟨.duty, "Legal Data - the information to be included", .yes, .no, "be related to the intake record, all data related to courts, administrative chronology, sentence and identification", [], (.fact "be related to the intake record, all data related to courts, administrative chronology, sentence and identification"), .review, 19898⟩,
  -- (b) Classification Data - including all information on the classification and progress of the inmate;
  ⟨.statement, "", .yes, .no, "(b) Classification Data - including all information on the classification and progress of the inmate;", [], (.fact "(b) Classification Data - including all information on the classification and progress of the inmate;"), .nonoperative, 19899⟩,
  -- (c) Facility Programming Data - material related to the facility adjustment and program participation including disciplinary reports, disciplinary chronology, facility work assignments, grievances, etc.
  ⟨.statement, "", .yes, .no, "(c) Facility Programming Data - material related to the facility adjustment and program participation including disciplinary reports, disciplinary chronology, facility work assignments, grievances, etc.", [], (.fact "(c) Facility Programming Data - material related to the facility adjustment and program participation including disciplinary reports, disciplinary chronology, facility work assignments, grievances, etc."), .nonoperative, 19900⟩,
  -- (d) Community Programming Data - materials related to participation on furloughs, hospital programs, and community work crews;
  ⟨.statement, "", .yes, .no, "(d) Community Programming Data - materials related to participation on furloughs, hospital programs, and community work crews;", [], (.fact "(d) Community Programming Data - materials related to participation on furloughs, hospital programs, and community work crews;"), .nonoperative, 19901⟩,
  -- (e) Parole Data - any appropriate information on parole consideration, pre-parole reports, violation reports, or progress reports.
  ⟨.statement, "", .yes, .no, "(e) Parole Data - any appropriate information on parole consideration, pre-parole reports, violation reports, or progress reports.", [], (.fact "(e) Parole Data - any appropriate information on parole consideration, pre-parole reports, violation reports, or progress reports."), .nonoperative, 19902⟩
]
def art1336 : Article := ⟨1336,"103 CMR 918.03",art1336p0⟩

-- 103 CMR 918.04 https://www.mass.gov/regulations/103-CMR-91800-county-correctional-facilities-inmate-records
def art1337p0 : Array Rule := #[
  -- (1) Written policy and procedure shall provide that intake booking information is recorded for every person admitted to the facility and includes the following data:
  ⟨.duty, "Written policy and procedure", .yes, .no, "provide that intake booking information is recorded for every person admitted to the facility and includes the following data", [], (.fact "provide that intake booking information is recorded for every person admitted to the facility and includes the following data"), .review, 19903⟩,
  -- (a) photograph; (b) booking number;
  ⟨.statement, "", .yes, .no, "(a) photograph; (b) booking number;", [], (.fact "(a) photograph; (b) booking number;"), .nonoperative, 19904⟩,
  -- (c) name and aliases of person; (d) current address (or last known address);
  ⟨.statement, "", .yes, .no, "(c) name and aliases of person; (d) current address (or last known address);", [], (.fact "(c) name and aliases of person; (d) current address (or last known address);"), .nonoperative, 19905⟩,
  -- (MA REG. # 1334, Dated 3-10-17) (e) date, duration of confinement;
  ⟨.statement, "", .yes, .no, "(MA REG. # 1334, Dated 3-10-17) (e) date, duration of confinement;", [], (.fact "(MA REG. # 1334, Dated 3-10-17) (e) date, duration of confinement;"), .nonoperative, 19906⟩,
  -- (f) copy of the court order or other legal basis for commitment and sentence or bail status;
  ⟨.statement, "", .yes, .no, "(f) copy of the court order or other legal basis for commitment and sentence or bail status;", [], (.fact "(f) copy of the court order or other legal basis for commitment and sentence or bail status;"), .nonoperative, 19907⟩,
  -- (g) name, title and signature of delivering officer(s) and receiving officer(s);
  ⟨.statement, "", .yes, .no, "(g) name, title and signature of delivering officer(s) and receiving officer(s);", [], (.fact "(g) name, title and signature of delivering officer(s) and receiving officer(s);"), .nonoperative, 19908⟩,
  -- (h) specific charge(s), with statutory authorization;
  ⟨.statement, "", .yes, .no, "(h) specific charge(s), with statutory authorization;", [], (.fact "(h) specific charge(s), with statutory authorization;"), .nonoperative, 19909⟩,
  -- (i) sex; (j) age; (k) date of birth;
  ⟨.statement, "", .yes, .no, "(i) sex; (j) age; (k) date of birth;", [], (.fact "(i) sex; (j) age; (k) date of birth;"), .nonoperative, 19910⟩,
  -- (l) place of birth; (m) race; (n) fingerprints;
  ⟨.statement, "", .yes, .no, "(l) place of birth; (m) race; (n) fingerprints;", [], (.fact "(l) place of birth; (m) race; (n) fingerprints;"), .nonoperative, 19911⟩,
  -- (o) present or last place of employment;
  ⟨.statement, "", .yes, .no, "(o) present or last place of employment;", [], (.fact "(o) present or last place of employment;"), .nonoperative, 19912⟩,
  -- (p) health status, including any current medical or mental health needs;
  ⟨.statement, "", .yes, .no, "(p) health status, including any current medical or mental health needs;", [], (.fact "(p) health status, including any current medical or mental health needs;"), .nonoperative, 19913⟩,
  -- (q) emergency contact (name, relation, address and phone numbers);
  ⟨.statement, "", .yes, .no, "(q) emergency contact (name, relation, address and phone numbers);", [], (.fact "(q) emergency contact (name, relation, address and phone numbers);"), .nonoperative, 19914⟩,
  -- (r) driver's license and social security number(s);
  ⟨.statement, "", .yes, .no, "(r) driver's license and social security number(s);", [], (.fact "(r) driver's license and social security number(s);"), .nonoperative, 19915⟩,
  -- (s) notation of cash and all property;
  ⟨.statement, "", .yes, .no, "(s) notation of cash and all property;", [], (.fact "(s) notation of cash and all property;"), .nonoperative, 19916⟩,
  -- (t) general description, including height, weight, physical build, hair and eye color, and complexion;
  ⟨.statement, "", .yes, .no, "(t) general description, including height, weight, physical build, hair and eye color, and complexion;", [], (.fact "(t) general description, including height, weight, physical build, hair and eye color, and complexion;"), .nonoperative, 19917⟩,
  -- and (u) additional information concerning special custody requirements, service needs or other identifying information such as birthmark or tattoos.
  ⟨.statement, "", .yes, .no, "and (u) additional information concerning special custody requirements, service needs or other identifying information such as birthmark or tattoos.", [], (.fact "and (u) additional information concerning special custody requirements, service needs or other identifying information such as birthmark or tattoos."), .nonoperative, 19918⟩,
  -- (2) In the case of an inmate held solely in pre-arraignment custody, the intake record may omit 103 CMR 918.04(1)(a), (f), and (n), and shall indicate pre-arraignment status.
  ⟨.permission, "the intake record", (.fact "In the case of an inmate held solely in pre-arraignment custody"), .no, "omit 103 CMR 918.04(1)(a), (f), and (n), and shall indicate pre-arraignment status", [], (.fact "omit 103 CMR 918.04(1)(a), (f), and (n), and shall indicate pre-arraignment status"), .review, 19919⟩,
  -- In the case of an inmate held in pre-trial custody, the intake record may omit 103 CMR 918.04(1)(n).
  ⟨.permission, "the intake record", (.fact "In the case of an inmate held in pre-trial custody"), .no, "omit 103 CMR 918.04(1)(n)", [], (.fact "omit 103 CMR 918.04(1)(n)"), .review, 19920⟩,
  -- (3) The photograph and other identifying matter contained in the intake record of sentenced inmates shall be transmitted forthwith to the Colonel of the State Police.
  ⟨.duty, "The photograph and other identifying matter contained in the intake record of sentenced inmates", .yes, .no, "be transmitted forthwith to the Colonel of the State Police", [], (.fact "be transmitted forthwith to the Colonel of the State Police"), .review, 19921⟩,
  -- (4) The complete intake record shall be maintained in the inmate's individual case record and a copy shall accompany the inmate upon transfer to another facility.
  ⟨.duty, "The complete intake record", (.fact "upon transfer to another facility"), .no, "be maintained in the inmate's individual case record and a copy shall accompany the inmate", [], (.fact "be maintained in the inmate's individual case record and a copy shall accompany the inmate"), .review, 19922⟩,
  -- The transferring county correctional facility shall provide, in writing, known medical and mental health information about the inmate to the receiving facility.
  ⟨.duty, "The transferring county correctional facility", .yes, .no, "provide, in writing, known medical and mental health information about the inmate to the receiving facility", [], (.fact "provide, in writing, known medical and mental health information about the inmate to the receiving facility"), .review, 19923⟩,
  -- The content of this written form shall include, but not be limited to, the following:
  ⟨.inclusion, "The content of this written form", .yes, .no, "but not be limited to, the following", [], (.fact "but not be limited to, the following"), .review, 19924⟩,
  -- (a) Mental health history/concerns;
  ⟨.statement, "", .yes, .no, "(a) Mental health history/concerns;", [], (.fact "(a) Mental health history/concerns;"), .nonoperative, 19925⟩,
  -- (b) History of suicide attempts; (c) Acute medical concerns;
  ⟨.statement, "", .yes, .no, "(b) History of suicide attempts; (c) Acute medical concerns;", [], (.fact "(b) History of suicide attempts; (c) Acute medical concerns;"), .nonoperative, 19926⟩
]
def art1337p1 : Array Rule := #[
  -- (d) Name(s) and dosage(s) of current medications;
  ⟨.statement, "", .yes, .no, "(d) Name(s) and dosage(s) of current medications;", [], (.fact "(d) Name(s) and dosage(s) of current medications;"), .nonoperative, 19927⟩,
  -- (e) Substance abuse history; and (f) Allergies/dietary restrictions.
  ⟨.statement, "", .yes, .no, "(e) Substance abuse history; and (f) Allergies/dietary restrictions.", [], (.fact "(e) Substance abuse history; and (f) Allergies/dietary restrictions."), .nonoperative, 19928⟩,
  -- In circumstances where an emergency transfer is required, such records may be forwarded within 24 hours of transfer.
  ⟨.permission, "In circumstances such records", (.fact "where an emergency transfer is required"), .no, "be forwarded within 24 hours of transfer", [⟨"within 24 hours",.le,24,1,"hour"⟩], (.fact "be forwarded within 24 hours of transfer"), .review, 19929⟩
]
def art1337 : Article := ⟨1337,"103 CMR 918.04",(art1337p0 ++ art1337p1)⟩

-- 103 CMR 918.05 https://www.mass.gov/regulations/103-CMR-91800-county-correctional-facilities-inmate-records
def art1338p0 : Array Rule := #[
  -- The county correctional facility shall maintain a file of attested copies of all warrants, mittimuses, processes and other official papers by which an inmate is committed or released.
  ⟨.duty, "The county correctional facility", .yes, .no, "maintain a file of attested copies of all warrants, mittimuses, processes and other official papers by which an inmate is committed or released", [], (.fact "maintain a file of attested copies of all warrants, mittimuses, processes and other official papers by which an inmate is committed or released"), .review, 19930⟩,
  -- Each such document shall be properly secured, preserved and protected with respect to privacy rights.
  ⟨.duty, "Each such document", .yes, .no, "be properly secured, preserved and protected with respect to privacy rights", [], (.fact "be properly secured, preserved and protected with respect to privacy rights"), .review, 19931⟩
]
def art1338 : Article := ⟨1338,"103 CMR 918.05",art1338p0⟩

-- 103 CMR 918.06 https://www.mass.gov/regulations/103-CMR-91800-county-correctional-facilities-inmate-records
def art1339p0 : Array Rule := #[
  -- Prior to the release of inmate information, other than that required or permitted by law, the inmate shall sign a "Release of Information Consent Form" (which complies with 803 CMR 2.00: Criminal Offender Record Information (CORI)).
  ⟨.duty, "Prior to the release of inmate information, the inmate", .yes, (.fact "other than that required or permitted by law"), "sign a \"Release of Information Consent Form\" (which complies with 803 CMR 2.00: Criminal Offender Record Information (CORI))", [], (.fact "sign a \"Release of Information Consent Form\" (which complies with 803 CMR 2.00: Criminal Offender Record Information (CORI))"), .review, 19932⟩,
  -- A copy of this form shall be maintained in the inmate's record.
  ⟨.duty, "A copy of this form", .yes, .no, "be maintained in the inmate's record", [], (.fact "be maintained in the inmate's record"), .review, 19933⟩,
  -- REGULATORY AUTHORITY 103 CMR 918.00: M.G.L. c. 124, § (1), (c), (d) and (q);
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 918.00: M.G.L. c. 124, § (1), (c), (d) and (q);", [], (.fact "REGULATORY AUTHORITY 103 CMR 918.00: M.G.L. c. 124, § (1), (c), (d) and (q);"), .nonoperative, 19934⟩,
  -- c. 127, §§ 1A and 1B.
  ⟨.statement, "", .yes, .no, "c. 127, §§ 1A and 1B.", [], (.fact "c. 127, §§ 1A and 1B."), .nonoperative, 19935⟩
]
def art1339 : Article := ⟨1339,"103 CMR 918.06",art1339p0⟩

-- 103 CMR 920.01 https://www.mass.gov/regulations/103-CMR-92000-county-correctional-facilities-physical-plant
def art1340p0 : Array Rule := #[
  -- The standards set forth in 103 CMR 920.02 through 920.23 with the exception of 103 CMR 920.02: Building Code and 103 CMR 920.03: Fire Safety Code Standards which are required, are recommended standards.
  ⟨.statement, "", .yes, .no, "The standards set forth in 103 CMR 920.02 through 920.23 with the exception of 103 CMR 920.02: Building Code and 103 CMR 920.03: Fire Safety Code Standards which are required, are recommended standards.", [], (.fact "The standards set forth in 103 CMR 920.02 through 920.23 with the exception of 103 CMR 920.02: Building Code and 103 CMR 920.03: Fire Safety Code Standards which are required, are recommended standards."), .nonoperative, 19936⟩,
  -- While they are recognized as being those which county correctional facilities should strive to meet, unforeseen circumstances may impact a facility's level of compliance.
  ⟨.permission, "While they are recognized as being those", (.fact "which county correctional facilities should strive to meet, unforeseen circumstances"), .no, "impact a facility's level of compliance", [], (.fact "impact a facility's level of compliance"), .review, 19937⟩,
  -- Therefore, the provisions for waivers, waiver in the event of overcrowding emergency, and emergency suspension of regulations contained in 103 CMR 901.04, 901.05, and 901.06 respectively, are particularly applicable to the standards regarding physical plant, except 103 CMR 920.03: Fire Safety Code Regulations, and shall be applied in such a manner so as to enable the county correctional system to carry out its paramount function of protecting the safety of the public while providing for safe and secure custody of persons committed to the system.
  ⟨.duty, "Therefore, the provisions for waivers, waiver in the event of overcrowding emergency, and emergency suspension of regulations contained in 103 CMR 901.04, 901.05, and 901.06 respectively, are particularly applicable to the standards regarding physical plant, and", .yes, (.fact "except 103 CMR 920.03: Fire Safety Code Regulations"), "be applied in such a manner so as to enable the county correctional system to carry out its paramount function of protecting the safety of the public while providing for safe and secure custody of persons committed to the system", [], (.fact "be applied in such a manner so as to enable the county correctional system to carry out its paramount function of protecting the safety of the public while providing for safe and secure custody of persons committed to the system"), .review, 19938⟩
]
def art1340 : Article := ⟨1340,"103 CMR 920.01",art1340p0⟩

-- 103 CMR 920.02 https://www.mass.gov/regulations/103-CMR-92000-county-correctional-facilities-physical-plant
def art1341p0 : Array Rule := #[
  -- Each county correctional facility shall maintain updated documentation that the physical plant is in conformance with state and local building codes as required by statute and to the extent that such compliance is not inconsistent with essential security requirements.
  ⟨.duty, "Each county correctional facility", .yes, .no, "maintain updated documentation that the physical plant is in conformance with state and local building codes as required by statute and to the extent that such compliance is not inconsistent with essential security requirements", [], (.fact "maintain updated documentation that the physical plant is in conformance with state and local building codes as required by statute and to the extent that such compliance is not inconsistent with essential security requirements"), .review, 19939⟩
]
def art1341 : Article := ⟨1341,"103 CMR 920.02",art1341p0⟩

-- 103 CMR 920.03 https://www.mass.gov/regulations/103-CMR-92000-county-correctional-facilities-physical-plant
def art1342p0 : Array Rule := #[
  -- (1) Each county correctional facility shall obtain and maintain documentation by an authority having jurisdiction that the interior finishing material in inmate living areas, exit areas, and places of public assembly are in accordance with recognized national fire safety codes.
  ⟨.duty, "Each county correctional facility", .yes, .no, "obtain and maintain documentation by an authority having jurisdiction that the interior finishing material in inmate living areas, exit areas, and places of public assembly are in accordance with recognized national fire safety codes", [], (.fact "obtain and maintain documentation by an authority having jurisdiction that the interior finishing material in inmate living areas, exit areas, and places of public assembly are in accordance with recognized national fire safety codes"), .review, 19940⟩,
  -- This requirement shall apply only to renovated and new facilities.
  ⟨.construction, "This requirement", .yes, .no, "apply only to renovated and new facilities", [], (.fact "apply only to renovated and new facilities"), .review, 19941⟩,
  -- (2) Each county correctional facility shall provide exits that are properly positioned, clear, and distinctly and permanently marked in order to ensure the timely evacuation of inmates and staff in the event of fire or other emergency.
  ⟨.duty, "Each county correctional facility", .yes, .no, "provide exits that are properly positioned, clear, and distinctly and permanently marked in order to ensure the timely evacuation of inmates and staff in the event of fire or other emergency", [], (.fact "provide exits that are properly positioned, clear, and distinctly and permanently marked in order to ensure the timely evacuation of inmates and staff in the event of fire or other emergency"), .review, 19942⟩,
  -- All housing areas and places of assembly for 50 or more persons shall have two exits.
  ⟨.duty, "All housing areas and places of assembly for 50 or more persons", .yes, .no, "have two exits", [], (.fact "have two exits"), .draft, 19943⟩
]
def art1342 : Article := ⟨1342,"103 CMR 920.03",art1342p0⟩

-- 103 CMR 920.04 https://www.mass.gov/regulations/103-CMR-92000-county-correctional-facilities-physical-plant
def art1343p0 : Array Rule := #[
  -- (1) The county correctional facility perimeter shall be controlled by appropriate means to provide that inmates remain within the perimeter and to prevent access by the general public without proper authorization.
  ⟨.duty, "The county correctional facility perimeter", .yes, .no, "be controlled by appropriate means to provide that inmates remain within the perimeter and to prevent access by the general public without proper authorization", [], (.fact "be controlled by appropriate means to provide that inmates remain within the perimeter and to prevent access by the general public without proper authorization"), .review, 19944⟩,
  -- 103 CMR 920.04 shall not be applicable to community release facilities.
  ⟨.ban, "103 CMR 920.04", .yes, .no, "be applicable to community release facilities", [], (.fact "be applicable to community release facilities"), .review, 19945⟩,
  -- (2) The county correctional facility shall have pedestrian sally ports between inmate areas and areas providing access to the public including a secure holding area for persons awaiting entrance within the secure perimeter of the facility.
  ⟨.duty, "The county correctional facility", .yes, .no, "have pedestrian sally ports between inmate areas and areas providing access to the public including a secure holding area for persons awaiting entrance within the secure perimeter of the facility", [], (.fact "have pedestrian sally ports between inmate areas and areas providing access to the public including a secure holding area for persons awaiting entrance within the secure perimeter of the facility"), .review, 19946⟩,
  -- In a new facility, such holding areas shall have remote control doors and locks.
  ⟨.duty, "In a new facility, such holding areas", .yes, .no, "have remote control doors and locks", [], (.fact "have remote control doors and locks"), .review, 19947⟩,
  -- 103 CMR 920.04 shall not be applicable to community release facilities.
  ⟨.ban, "103 CMR 920.04", .yes, .no, "be applicable to community release facilities", [], (.fact "be applicable to community release facilities"), .review, 19948⟩,
  -- (3) The county correctional facility shall have a vehicle sally port, including a secure holding area for vehicles awaiting entrance within the secure perimeter of the facility.
  ⟨.duty, "The county correctional facility", .yes, .no, "have a vehicle sally port, including a secure holding area for vehicles awaiting entrance within the secure perimeter of the facility", [], (.fact "have a vehicle sally port, including a secure holding area for vehicles awaiting entrance within the secure perimeter of the facility"), .draft, 19949⟩,
  -- In a new facility, such holding areas shall have remote control doors or gates and locks.
  ⟨.duty, "In a new facility, such holding areas", .yes, .no, "have remote control doors or gates and locks", [], (.fact "have remote control doors or gates and locks"), .review, 19950⟩,
  -- 103 CMR 920.04 shall not be applicable to community release facilities.
  ⟨.ban, "103 CMR 920.04", .yes, .no, "be applicable to community release facilities", [], (.fact "be applicable to community release facilities"), .review, 19951⟩,
  -- (4) If the county correctional facility has watchtowers, they shall be placed so that an unobstructed view of the grounds and perimeter is permitted, and shall have the equipment necessary for effective operation of their function.
  ⟨.duty, "they", (.fact "If the county correctional facility has watchtowers"), .no, "be placed so that an unobstructed view of the grounds and perimeter is permitted, and shall have the equipment necessary for effective operation of their function", [], (.both (.fact "be placed so that an unobstructed view of the grounds and perimeter is permitted,") (.fact "have the equipment necessary for effective operation of their function")), .review, 19952⟩
]
def art1343 : Article := ⟨1343,"103 CMR 920.04",art1343p0⟩

-- 103 CMR 920.05 https://www.mass.gov/regulations/103-CMR-92000-county-correctional-facilities-physical-plant
def art1344p0 : Array Rule := #[
  -- Each countycorrectional facilityshall have an intake/booking and release area that is located inside the security perimeter, but outside inmate living quarters.
  ⟨.statement, "", .yes, .no, "Each countycorrectional facilityshall have an intake/booking and release area that is located inside the security perimeter, but outside inmate living quarters.", [], (.fact "Each countycorrectional facilityshall have an intake/booking and release area that is located inside the security perimeter, but outside inmate living quarters."), .nonoperative, 19953⟩,
  -- This area shall provide for the following components:
  ⟨.duty, "This area", .yes, .no, "provide for the following components", [], (.fact "provide for the following components"), .review, 19954⟩,
  -- (1) booking area; (2) access to drinking water;
  ⟨.statement, "", .yes, .no, "(1) booking area; (2) access to drinking water;", [], (.fact "(1) booking area; (2) access to drinking water;"), .nonoperative, 19955⟩,
  -- (3) shower facilities; (4) secure storage for inmates' personal property;
  ⟨.statement, "", .yes, .no, "(3) shower facilities; (4) secure storage for inmates' personal property;", [], (.fact "(3) shower facilities; (4) secure storage for inmates' personal property;"), .nonoperative, 19956⟩,
  -- (5) telephone facilities; (6) private interview space(s);
  ⟨.statement, "", .yes, .no, "(5) telephone facilities; (6) private interview space(s);", [], (.fact "(5) telephone facilities; (6) private interview space(s);"), .nonoperative, 19957⟩,
  -- (7) temporary holding areas with sufficient seating;
  ⟨.statement, "", .yes, .no, "(7) temporary holding areas with sufficient seating;", [], (.fact "(7) temporary holding areas with sufficient seating;"), .nonoperative, 19958⟩,
  -- and, (8) operable toilets and wash basins with hot and cold running water.
  ⟨.statement, "", .yes, .no, "and, (8) operable toilets and wash basins with hot and cold running water.", [], (.fact "and, (8) operable toilets and wash basins with hot and cold running water."), .nonoperative, 19959⟩,
  -- 103 CMR 920.05(1) through (8) shall not apply to community release facilities.
  ⟨.exceptionRule, "103 CMR 920.05(1) through (8)", .yes, .no, "to community release facilities", [], (.fact "to community release facilities"), .review, 19960⟩
]
def art1344 : Article := ⟨1344,"103 CMR 920.05",art1344p0⟩

-- 103 CMR 920.06 https://www.mass.gov/regulations/103-CMR-92000-county-correctional-facilities-physical-plant
def art1345p0 : Array Rule := #[
  -- The county correctional facility shall have a control center which shall:
  ⟨.duty, "The county correctional facility", .yes, .no, "have a control center which shall", [], (.fact "have a control center which shall"), .review, 19961⟩,
  -- (1) Be centrally located, with good visibility and controlled limited access;
  ⟨.statement, "", .yes, .no, "(1) Be centrally located, with good visibility and controlled limited access;", [], (.fact "(1) Be centrally located, with good visibility and controlled limited access;"), .nonoperative, 19962⟩,
  -- (2) Have adequate space and equipment to monitor and control all day-to-day facility operations;
  ⟨.statement, "", .yes, .no, "(2) Have adequate space and equipment to monitor and control all day-to-day facility operations;", [], (.fact "(2) Have adequate space and equipment to monitor and control all day-to-day facility operations;"), .nonoperative, 19963⟩,
  -- (3) Have a communications system operated from the control center and connected to the inmate living areas;
  ⟨.statement, "", .yes, .no, "(3) Have a communications system operated from the control center and connected to the inmate living areas;", [], (.fact "(3) Have a communications system operated from the control center and connected to the inmate living areas;"), .nonoperative, 19964⟩,
  -- (4) Be linked to a facility emergency alarm system or to portable two-way radio units equipped with duress alarm linked to the control center;
  ⟨.statement, "", .yes, .no, "(4) Be linked to a facility emergency alarm system or to portable two-way radio units equipped with duress alarm linked to the control center;", [], (.fact "(4) Be linked to a facility emergency alarm system or to portable two-way radio units equipped with duress alarm linked to the control center;"), .nonoperative, 19965⟩,
  -- and (5) Have the ability to monitor audio or visual electronic surveillance equipment.
  ⟨.statement, "", .yes, .no, "and (5) Have the ability to monitor audio or visual electronic surveillance equipment.", [], (.fact "and (5) Have the ability to monitor audio or visual electronic surveillance equipment."), .nonoperative, 19966⟩,
  -- Electronic monitoring or surveillance devices shall only be deployed to supplement custodial personnel.
  ⟨.duty, "Electronic monitoring or surveillance devices", .yes, .no, "only be deployed to supplement custodial personnel", [], (.fact "only be deployed to supplement custodial personnel"), .review, 19967⟩
]
def art1345 : Article := ⟨1345,"103 CMR 920.06",art1345p0⟩

-- 103 CMR 920.07 https://www.mass.gov/regulations/103-CMR-92000-county-correctional-facilities-physical-plant
def art1346p0 : Array Rule := #[
  -- (1) Only one inmate should occupy each cell designed for single occupancy, except in the event of an overcrowding emergency (See 103 CMR 901.05).
  ⟨.procedure, "Only one inmate", .yes, (.fact "except in the event of an overcrowding emergency (See 103 CMR 901.05)"), "occupy each cell designed for single occupancy", [], (.fact "occupy each cell designed for single occupancy"), .review, 19968⟩,
  -- Single occupancy cells/rooms are provided when indicated for the following: • Maximum and close custody • Inmates with severe medical disabilities • Inmates suffering from serious mental illness • Sexual predators • Inmates likely to be exploited or victimized by others • Inmates who have other special needs for single-occupancy housing All general housing cells or sleeping areas designed for single occupancy shall contain 35 square feet of unencumbered space.
  ⟨.duty, "Single occupancy cells/rooms are provided", (.fact "when indicated for the following: • Maximum and close custody • Inmates with severe medical disabilities • Inmates suffering from serious mental illness • Sexual predators • Inmates likely to be exploited or victimized by others • Inmates who have other special needs for single-occupancy housing All general housing cells or sleeping areas designed for single occupancy"), .no, "contain 35 square feet of unencumbered space", [], (.fact "contain 35 square feet of unencumbered space"), .review, 19969⟩,
  -- (2) Under normal operations when confinement exceeds ten hours per day (excluding a normal eight-hour sleep period) there is at least 70 square feet total floor space per occupant.
  ⟨.statement, "", .yes, .no, "(2) Under normal operations when confinement exceeds ten hours per day (excluding a normal eight-hour sleep period) there is at least 70 square feet total floor space per occupant.", [], (.fact "(2) Under normal operations when confinement exceeds ten hours per day (excluding a normal eight-hour sleep period) there is at least 70 square feet total floor space per occupant."), .nonoperative, 19970⟩,
  -- (3) In general population housing, each inmate shall have access to, at a minimum, the following facilities and conditions:
  ⟨.duty, "In general population housing, each inmate", .yes, .no, "have access to, at a minimum, the following facilities and conditions", [], (.fact "have access to, at a minimum, the following facilities and conditions"), .review, 19971⟩,
  -- (a) sanitation facilities, including access to: 1. a toilet above floor level that is available for use without staff assistance 24 hours a day;
  ⟨.statement, "", .yes, .no, "(a) sanitation facilities, including access to: 1. a toilet above floor level that is available for use without staff assistance 24 hours a day;", [], (.fact "(a) sanitation facilities, including access to: 1. a toilet above floor level that is available for use without staff assistance 24 hours a day;"), .nonoperative, 19972⟩,
  -- 2. a washbasin with hot and cold running water;
  ⟨.statement, "", .yes, .no, "2. a washbasin with hot and cold running water;", [], (.fact "2. a washbasin with hot and cold running water;"), .nonoperative, 19973⟩,
  -- (b) a bed at above floor level, a writing surface and proximate area to sit, storage for personal items and a place to suspend clothes.
  ⟨.statement, "", .yes, .no, "(b) a bed at above floor level, a writing surface and proximate area to sit, storage for personal items and a place to suspend clothes.", [], (.fact "(b) a bed at above floor level, a writing surface and proximate area to sit, storage for personal items and a place to suspend clothes."), .nonoperative, 19974⟩,
  -- (c) natural light. (4) When both males and females are housed in the same building, the county correctional facility shall provide separate sleeping quarters and sanitation facilities, which shall be separated visually and acoustically.
  ⟨.duty, "natural light. (4) the county correctional facility", (.fact "When both males and females are housed in the same building"), .no, "provide separate sleeping quarters and sanitation facilities, which shall be separated visually and acoustically", [], (.fact "provide separate sleeping quarters and sanitation facilities, which shall be separated visually and acoustically"), .review, 19975⟩,
  -- (5) The county correctional facility shall be designed and constructed so that inmates can be separated according to 103 CMR 942.00, and to the facility's classification plan.
  ⟨.duty, "The county correctional facility", .yes, .no, "be designed and constructed so that inmates can be separated according to 103 CMR 942.00, and to the facility's classification plan", [], (.fact "be designed and constructed so that inmates can be separated according to 103 CMR 942.00, and to the facility's classification plan"), .review, 19976⟩,
  -- This requirement applies only to additions and new facilities.
  ⟨.statement, "", .yes, .no, "This requirement applies only to additions and new facilities.", [], (.fact "This requirement applies only to additions and new facilities."), .nonoperative, 19977⟩,
  -- 103 CMR 920.07 shall not apply to community release facilities.
  ⟨.exceptionRule, "103 CMR 920.07", .yes, .no, "to community release facilities", [], (.fact "to community release facilities"), .review, 19978⟩
]
def art1346 : Article := ⟨1346,"103 CMR 920.07",art1346p0⟩

-- 103 CMR 920.08 https://www.mass.gov/regulations/103-CMR-92000-county-correctional-facilities-physical-plant
def art1347p0 : Array Rule := #[
  -- (1) When used for minimum or medium security inmates multiple occupancy rooms house no less than two and no more than 64 inmates each who are screened prior to admission for suitability to group living.
  ⟨.statement, "", .yes, .no, "(1) When used for minimum or medium security inmates multiple occupancy rooms house no less than two and no more than 64 inmates each who are screened prior to admission for suitability to group living.", [], (.fact "(1) When used for minimum or medium security inmates multiple occupancy rooms house no less than two and no more than 64 inmates each who are screened prior to admission for suitability to group living."), .nonoperative, 19979⟩,
  -- (2) The rooms provide 25 square feet of unencumbered space per occupant. "Unencumbered space" is usable space that is not encumbered by furnishings or fixtures.
  ⟨.statement, "", .yes, .no, "(2) The rooms provide 25 square feet of unencumbered space per occupant. \"Unencumbered space\" is usable space that is not encumbered by furnishings or fixtures.", [], (.fact "(2) The rooms provide 25 square feet of unencumbered space per occupant. \"Unencumbered space\" is usable space that is not encumbered by furnishings or fixtures."), .nonoperative, 19980⟩,
  -- At least one dimension of the unencumbered space is no less than seven feet.
  ⟨.statement, "", .yes, .no, "At least one dimension of the unencumbered space is no less than seven feet.", [⟨"no less than seven feet",.ge,7,1,"feet"⟩], (.fact "At least one dimension of the unencumbered space is no less than seven feet."), .nonoperative, 19981⟩,
  -- (3) When confinement exceeds ten hours per day (excluding a normal eight hour sleep period) there is at least 35 square feet of total floor space per occupant.
  ⟨.statement, "", .yes, .no, "(3) When confinement exceeds ten hours per day (excluding a normal eight hour sleep period) there is at least 35 square feet of total floor space per occupant.", [], (.fact "(3) When confinement exceeds ten hours per day (excluding a normal eight hour sleep period) there is at least 35 square feet of total floor space per occupant."), .nonoperative, 19982⟩,
  -- (4) The rooms shall provide the following:
  ⟨.duty, "The rooms", .yes, .no, "provide the following", [], (.fact "provide the following"), .review, 19983⟩,
  -- (a) ability for continuing observation by staff;
  ⟨.statement, "", .yes, .no, "(a) ability for continuing observation by staff;", [], (.fact "(a) ability for continuing observation by staff;"), .nonoperative, 19984⟩,
  -- (b) access to toilet and wash basin with hot and cold running water, a minimum of one operable toilet for every eight females, one operable toilet for every 12 males (a of required toilets may be urinals), and one operable wash basin for every 12 occupants;
  ⟨.permission, "access to toilet and wash basin with hot and cold running water, a minimum of one operable toilet for every eight females, one operable toilet for every 12 males (a of required toilets", .yes, .no, "be urinals), and one operable wash basin for every 12 occupants", [], (.fact "be urinals), and one operable wash basin for every 12 occupants"), .review, 19985⟩,
  -- (c) access to one operable shower with hot and cold running water for every 12 occupants in community release facilities, showers shall be available at a ratio of one for every eight occupants;
  ⟨.duty, "access to one operable shower with hot and cold running water for every 12 occupants in community release facilities, showers", .yes, .no, "be available at a ratio of one for every eight occupants", [], (.fact "be available at a ratio of one for every eight occupants"), .review, 19986⟩,
  -- (d) natural light; (e) beds above floor level;
  ⟨.statement, "", .yes, .no, "(d) natural light; (e) beds above floor level;", [], (.fact "(d) natural light; (e) beds above floor level;"), .nonoperative, 19987⟩,
  -- and, (f) a storage container for each occupant.
  ⟨.statement, "", .yes, .no, "and, (f) a storage container for each occupant.", [], (.fact "and, (f) a storage container for each occupant."), .nonoperative, 19988⟩,
  -- (5) Planning the use of multiple occupancy areas for inmate housing in new/additional medium facilities shall ensure that the areas are programmed for lower or minimum security areas within the facility only, and that inmates are screened for group living prior to assignment.
  ⟨.duty, "Planning the use of multiple occupancy areas for inmate housing in new/additional medium facilities", .yes, .no, "ensure that the areas are programmed for lower or minimum security areas within the facility only, and that inmates are screened for group living prior to assignment", [], (.fact "ensure that the areas are programmed for lower or minimum security areas within the facility only, and that inmates are screened for group living prior to assignment"), .review, 19989⟩,
  -- Planning the use of such areas in new/additional maximum facilities is precluded.
  ⟨.statement, "", .yes, .no, "Planning the use of such areas in new/additional maximum facilities is precluded.", [], (.fact "Planning the use of such areas in new/additional maximum facilities is precluded."), .nonoperative, 19990⟩
]
def art1347 : Article := ⟨1347,"103 CMR 920.08",art1347p0⟩

-- 103 CMR 920.09 https://www.mass.gov/regulations/103-CMR-92000-county-correctional-facilities-physical-plant
def art1348p0 : Array Rule := #[
  -- (1) The county correctional facility shall provide special management rooms with living conditions that approximate those of the general inmate population.
  ⟨.duty, "The county correctional facility", .yes, .no, "provide special management rooms with living conditions that approximate those of the general inmate population", [], (.fact "provide special management rooms with living conditions that approximate those of the general inmate population"), .draft, 19991⟩,
  -- Special management housing units shall provide the following:
  ⟨.duty, "Special management housing units", .yes, .no, "provide the following", [], (.fact "provide the following"), .review, 19992⟩,
  -- (a) single occupancy rooms or cells with a floor area of at least 70 square feet where confinement exceeds ten hours per day (excluding a normal eight hour sleep period), this requirement applies only to renovations and new facilities;
  ⟨.statement, "", .yes, .no, "(a) single occupancy rooms or cells with a floor area of at least 70 square feet where confinement exceeds ten hours per day (excluding a normal eight hour sleep period), this requirement applies only to renovations and new facilities;", [], (.fact "(a) single occupancy rooms or cells with a floor area of at least 70 square feet where confinement exceeds ten hours per day (excluding a normal eight hour sleep period), this requirement applies only to renovations and new facilities;"), .nonoperative, 19993⟩,
  -- (b) a bed at above floor level, desk or writing surface and proximate area to sit;
  ⟨.statement, "", .yes, .no, "(b) a bed at above floor level, desk or writing surface and proximate area to sit;", [], (.fact "(b) a bed at above floor level, desk or writing surface and proximate area to sit;"), .nonoperative, 19994⟩,
  -- and, (c) continuous access to the following: 1. above-floor toilet facilities;
  ⟨.statement, "", .yes, .no, "and, (c) continuous access to the following: 1. above-floor toilet facilities;", [], (.fact "and, (c) continuous access to the following: 1. above-floor toilet facilities;"), .nonoperative, 19995⟩,
  -- 2. hot and cold running water; and, 3. natural light
  ⟨.statement, "", .yes, .no, "2. hot and cold running water; and, 3. natural light", [], (.fact "2. hot and cold running water; and, 3. natural light"), .nonoperative, 19996⟩,
  -- (2) Special management rooms shall have doors which provide staff with the ability to observe within the room and inmates with the ability to communicate with staff outside the room.
  ⟨.duty, "Special management rooms", .yes, .no, "have doors which provide staff with the ability to observe within the room and inmates with the ability to communicate with staff outside the room", [], (.fact "have doors which provide staff with the ability to observe within the room and inmates with the ability to communicate with staff outside the room"), .review, 19997⟩,
  -- 103 CMR 920.11 shall not apply to community release facilities.
  ⟨.exceptionRule, "103 CMR 920.11", .yes, .no, "to community release facilities", [], (.fact "to community release facilities"), .review, 19998⟩
]
def art1348 : Article := ⟨1348,"103 CMR 920.09",art1348p0⟩

-- 103 CMR 920.10 https://www.mass.gov/regulations/103-CMR-92000-county-correctional-facilities-physical-plant
def art1349p0 : Array Rule := #[
  -- At least every three years, an independent, qualified source shall document that all living areas have:
  ⟨.duty, "an independent, qualified source", (.fact "At least every three years"), .no, "document that all living areas have", [], (.fact "document that all living areas have"), .review, 19999⟩,
  -- (1) Lighting of at least 20 foot candles at desk level and in the personal grooming areas;
  ⟨.statement, "", .yes, .no, "(1) Lighting of at least 20 foot candles at desk level and in the personal grooming areas;", [], (.fact "(1) Lighting of at least 20 foot candles at desk level and in the personal grooming areas;"), .nonoperative, 20000⟩,
  -- (2) Circulation of at least ten cubic feet of outside or recirculated filtered air per minute;
  ⟨.statement, "", .yes, .no, "(2) Circulation of at least ten cubic feet of outside or recirculated filtered air per minute;", [], (.fact "(2) Circulation of at least ten cubic feet of outside or recirculated filtered air per minute;"), .nonoperative, 20001⟩,
  -- (3) Temperatures appropriate to summer and winter comfort zones;
  ⟨.statement, "", .yes, .no, "(3) Temperatures appropriate to summer and winter comfort zones;", [], (.fact "(3) Temperatures appropriate to summer and winter comfort zones;"), .nonoperative, 20002⟩,
  -- and, (4) Noise levels that do not exceed 70 decibels in daytime or 45 decibels at night.
  ⟨.statement, "", .yes, .no, "and, (4) Noise levels that do not exceed 70 decibels in daytime or 45 decibels at night.", [], (.fact "and, (4) Noise levels that do not exceed 70 decibels in daytime or 45 decibels at night."), .nonoperative, 20003⟩
]
def art1349 : Article := ⟨1349,"103 CMR 920.10",art1349p0⟩

-- 103 CMR 920.11 https://www.mass.gov/regulations/103-CMR-92000-county-correctional-facilities-physical-plant
def art1350p0 : Array Rule := #[
  -- (1) The county correctional facility shall provide a separate day room/leisure time space for each cell block or general population housing unit.
  ⟨.duty, "The county correctional facility", .yes, .no, "provide a separate day room/leisure time space for each cell block or general population housing unit", [], (.fact "provide a separate day room/leisure time space for each cell block or general population housing unit"), .review, 20004⟩,
  -- In new county correctional facilities, a day room shall contain at least 35 square feet of floor space per inmate, for the maximum number of inmates who use the day room at any one time.
  ⟨.duty, "In new county correctional facilities, a day room", .yes, .no, "contain at least 35 square feet of floor space per inmate, for the maximum number of inmates who use the day room at any one time", [], (.fact "contain at least 35 square feet of floor space per inmate, for the maximum number of inmates who use the day room at any one time"), .draft, 20005⟩,
  -- (2) The county correctional facility shall provide space outside the cell or room for inmate exercise.
  ⟨.duty, "The county correctional facility", .yes, .no, "provide space outside the cell or room for inmate exercise", [], (.fact "provide space outside the cell or room for inmate exercise"), .review, 20006⟩,
  -- (3) The county correctional facility shall provide at least one multipurpose room available for inmate activities such as religious services or educational programs.
  ⟨.duty, "The county correctional facility", .yes, .no, "provide at least one multipurpose room available for inmate activities such as religious services or educational programs", [], (.fact "provide at least one multipurpose room available for inmate activities such as religious services or educational programs"), .review, 20007⟩,
  -- (4) All activity areas shall have toilets and wash basins which are reasonably accessible to persons using the area.
  ⟨.duty, "All activity areas", .yes, .no, "have toilets and wash basins which are reasonably accessible to persons using the area", [], (.fact "have toilets and wash basins which are reasonably accessible to persons using the area"), .review, 20008⟩,
  -- (5) The county correctional facility shall provide a separate indoor space for vigorous exercise in inclement weather;
  ⟨.duty, "The county correctional facility", .yes, .no, "provide a separate indoor space for vigorous exercise in inclement weather", [], (.fact "provide a separate indoor space for vigorous exercise in inclement weather"), .review, 20009⟩,
  -- this space shall be no less than 60 by 100 feet with a ceiling height of no less than 22 feet.
  ⟨.duty, "this space", .yes, .no, "be no less than 60 by 100 feet with a ceiling height of no less than 22 feet", [], (.fact "be no less than 60 by 100 feet with a ceiling height of no less than 22 feet"), .review, 20010⟩,
  -- This requirement applies only to renovations and new facilities.
  ⟨.statement, "", .yes, .no, "This requirement applies only to renovations and new facilities.", [], (.fact "This requirement applies only to renovations and new facilities."), .nonoperative, 20011⟩
]
def art1350 : Article := ⟨1350,"103 CMR 920.11",art1350p0⟩

-- 103 CMR 920.12 https://www.mass.gov/regulations/103-CMR-92000-county-correctional-facilities-physical-plant
def art1351p0 : Array Rule := #[
  -- (1) In county correctional facilities offering academic and vocational training programs, all areas shall be consistent with 103 CMR 936.02.
  ⟨.duty, "In county correctional facilities offering academic and vocational training programs, all areas", .yes, .no, "be consistent with 103 CMR 936.02", [], (.fact "be consistent with 103 CMR 936.02"), .review, 20012⟩,
  -- (2) The county facility shall maintain an area to provide for a general inmate library.
  ⟨.duty, "The county facility", .yes, .no, "maintain an area to provide for a general inmate library", [], (.fact "maintain an area to provide for a general inmate library"), .draft, 20013⟩
]
def art1351 : Article := ⟨1351,"103 CMR 920.12",art1351p0⟩

-- 103 CMR 920.13 https://www.mass.gov/regulations/103-CMR-92000-county-correctional-facilities-physical-plant
def art1352p0 : Array Rule := #[
  -- For inmates who do not represent a substantial security risk, the facility shall provide a visiting room or area which permits informal communication.
  ⟨.duty, "For inmates", (.fact "who do not represent a substantial security risk, the facility"), .no, "provide a visiting room or area which permits informal communication", [], (.fact "provide a visiting room or area which permits informal communication"), .review, 20014⟩
]
def art1352 : Article := ⟨1352,"103 CMR 920.13",art1352p0⟩

-- 103 CMR 920.14 https://www.mass.gov/regulations/103-CMR-92000-county-correctional-facilities-physical-plant
def art1353p0 : Array Rule := #[
  -- (1) Each county correctional facility shall provide a food preparation area and appropriate equipment based on population size, type of food preparation and method of service.
  ⟨.duty, "Each county correctional facility", .yes, .no, "provide a food preparation area and appropriate equipment based on population size, type of food preparation and method of service", [], (.fact "provide a food preparation area and appropriate equipment based on population size, type of food preparation and method of service"), .review, 20015⟩,
  -- (2) Each county correctional facility shall provide a dining area equipped for cafeteria style or other group dining service.
  ⟨.duty, "Each county correctional facility", .yes, .no, "provide a dining area equipped for cafeteria style or other group dining service", [], (.fact "provide a dining area equipped for cafeteria style or other group dining service"), .review, 20016⟩
]
def art1353 : Article := ⟨1353,"103 CMR 920.14",art1353p0⟩

-- 103 CMR 920.15 https://www.mass.gov/regulations/103-CMR-92000-county-correctional-facilities-physical-plant
def art1354p0 : Array Rule := #[
  -- Each county correctional facility shall provide secure storage space for the following items:
  ⟨.duty, "Each county correctional facility", .yes, .no, "provide secure storage space for the following items", [], (.fact "provide secure storage space for the following items"), .review, 20017⟩,
  -- (1) Clothing, bedding and facility supplies;
  ⟨.statement, "", .yes, .no, "(1) Clothing, bedding and facility supplies;", [], (.fact "(1) Clothing, bedding and facility supplies;"), .nonoperative, 20018⟩,
  -- (2) Inmates' personal property and clothing;
  ⟨.statement, "", .yes, .no, "(2) Inmates' personal property and clothing;", [], (.fact "(2) Inmates' personal property and clothing;"), .nonoperative, 20019⟩,
  -- (3) Chemical agents, restraining devices and related security equipment, which is located in an area which is readily accessible to authorized persons only;
  ⟨.statement, "", .yes, .no, "(3) Chemical agents, restraining devices and related security equipment, which is located in an area which is readily accessible to authorized persons only;", [], (.fact "(3) Chemical agents, restraining devices and related security equipment, which is located in an area which is readily accessible to authorized persons only;"), .nonoperative, 20020⟩,
  -- (4) Equipment and tools necessary for the maintenance and housekeeping of the building and grounds.
  ⟨.statement, "", .yes, .no, "(4) Equipment and tools necessary for the maintenance and housekeeping of the building and grounds.", [], (.fact "(4) Equipment and tools necessary for the maintenance and housekeeping of the building and grounds."), .nonoperative, 20021⟩
]
def art1354 : Article := ⟨1354,"103 CMR 920.15",art1354p0⟩

-- 103 CMR 920.16 https://www.mass.gov/regulations/103-CMR-92000-county-correctional-facilities-physical-plant
def art1355p0 : Array Rule := #[
  -- The county correctional facility shall provide space for administrative, professional and clerical staff, including conference rooms, storage rooms for records, public lobby and toilet facilities.
  ⟨.duty, "The county correctional facility", .yes, .no, "provide space for administrative, professional and clerical staff, including conference rooms, storage rooms for records, public lobby and toilet facilities", [], (.fact "provide space for administrative, professional and clerical staff, including conference rooms, storage rooms for records, public lobby and toilet facilities"), .review, 20022⟩
]
def art1355 : Article := ⟨1355,"103 CMR 920.16",art1355p0⟩

-- 103 CMR 920.17 https://www.mass.gov/regulations/103-CMR-92000-county-correctional-facilities-physical-plant
def art1356p0 : Array Rule := #[
  -- (1) The Sheriff/facility administrator shall provide that all parts of the county correctional facility which are accessible to the public are accessible to and usable by handicapped persons.
  ⟨.duty, "The Sheriff/facility administrator", .yes, .no, "provide that all parts of the county correctional facility which are accessible to the public are accessible to and usable by handicapped persons", [], (.fact "provide that all parts of the county correctional facility which are accessible to the public are accessible to and usable by handicapped persons"), .review, 20023⟩,
  -- (2) Each county correctional facility shall provide that handicapped person(s) are housed in a manner which provides for their safety and security, including the following provisions:
  ⟨.duty, "Each county correctional facility", .yes, .no, "provide that handicapped person(s) are housed in a manner which provides for their safety and security, including the following provisions", [], (.fact "provide that handicapped person(s) are housed in a manner which provides for their safety and security, including the following provisions"), .review, 20024⟩,
  -- (a) cells or housing units used by handicapped person(s) are designed for their use, and provide the maximum possible integration with the general population;
  ⟨.statement, "", .yes, .no, "(a) cells or housing units used by handicapped person(s) are designed for their use, and provide the maximum possible integration with the general population;", [], (.fact "(a) cells or housing units used by handicapped person(s) are designed for their use, and provide the maximum possible integration with the general population;"), .nonoperative, 20025⟩,
  -- and, (b) appropriate facility programs and activities are accessible to handicapped person(s) confined in the facility.
  ⟨.statement, "", .yes, .no, "and, (b) appropriate facility programs and activities are accessible to handicapped person(s) confined in the facility.", [], (.fact "and, (b) appropriate facility programs and activities are accessible to handicapped person(s) confined in the facility."), .nonoperative, 20026⟩,
  -- This requirement shall apply only to renovations, additions and new facilities.
  ⟨.construction, "This requirement", .yes, .no, "apply only to renovations, additions and new facilities", [], (.fact "apply only to renovations, additions and new facilities"), .review, 20027⟩
]
def art1356 : Article := ⟨1356,"103 CMR 920.17",art1356p0⟩

-- 103 CMR 920.18 https://www.mass.gov/regulations/103-CMR-92000-county-correctional-facilities-physical-plant
def art1357p0 : Array Rule := #[
  -- The county correctional facility shall provide separate and adequate space for all mechanical equipment needed for heating, ventilation, water supply, waste removal and other activities for operating the institution.
  ⟨.duty, "The county correctional facility", .yes, .no, "provide separate and adequate space for all mechanical equipment needed for heating, ventilation, water supply, waste removal and other activities for operating the institution", [], (.fact "provide separate and adequate space for all mechanical equipment needed for heating, ventilation, water supply, waste removal and other activities for operating the institution"), .review, 20028⟩,
  -- This requirement applies only to additions and new facilities.
  ⟨.statement, "", .yes, .no, "This requirement applies only to additions and new facilities.", [], (.fact "This requirement applies only to additions and new facilities."), .nonoperative, 20029⟩
]
def art1357 : Article := ⟨1357,"103 CMR 920.18",art1357p0⟩

-- 103 CMR 920.19 https://www.mass.gov/regulations/103-CMR-92000-county-correctional-facilities-physical-plant
def art1358p0 : Array Rule := #[
  -- Space shall be provided for an inmate commissary or canteen, or provisions shall be made for a mobile commissary service and shall be in accordance with 105 CMR 590.00: State Sanitary Code Chapter X: Minimum Sanitation Standards for Food Establishments.
  ⟨.duty, "Space", .yes, .no, "be provided for an inmate commissary or canteen, or provisions shall be made for a mobile commissary service and shall be in accordance with 105 CMR 590.00: State Sanitary Code Chapter X: Minimum Sanitation Standards for Food Establishments", [], (.fact "be provided for an inmate commissary or canteen, or provisions shall be made for a mobile commissary service and shall be in accordance with 105 CMR 590.00: State Sanitary Code Chapter X: Minimum Sanitation Standards for Food Establishments"), .review, 20030⟩
]
def art1358 : Article := ⟨1358,"103 CMR 920.19",art1358p0⟩

-- 103 CMR 920.20 https://www.mass.gov/regulations/103-CMR-92000-county-correctional-facilities-physical-plant
def art1359p0 : Array Rule := #[
  -- Each county correctional facility not contracting with an outside agency for laundry services shall have sufficient space and equipment for the cleaning of personal clothing and facility clothing and linens.
  ⟨.duty, "Each county correctional facility not contracting with an outside agency for laundry services", .yes, .no, "have sufficient space and equipment for the cleaning of personal clothing and facility clothing and linens", [], (.fact "have sufficient space and equipment for the cleaning of personal clothing and facility clothing and linens"), .review, 20031⟩
]
def art1359 : Article := ⟨1359,"103 CMR 920.20",art1359p0⟩

-- 103 CMR 920.21 https://www.mass.gov/regulations/103-CMR-92000-county-correctional-facilities-physical-plant
def art1360p0 : Array Rule := #[
  -- The county correctional facility shall develop and implement a written plan for the preventive maintenance of the physical plant with provisions for emergency repairs or replacement of equipment.
  ⟨.duty, "The county correctional facility", .yes, .no, "develop and implement a written plan for the preventive maintenance of the physical plant with provisions for emergency repairs or replacement of equipment", [], (.fact "develop and implement a written plan for the preventive maintenance of the physical plant with provisions for emergency repairs or replacement of equipment"), .review, 20032⟩,
  -- REGULATORY AUTHORITY 103 CMR 920.00: M.G.L. c. 124, § (1), (c), (d) and (q);
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 920.00: M.G.L. c. 124, § (1), (c), (d) and (q);", [], (.fact "REGULATORY AUTHORITY 103 CMR 920.00: M.G.L. c. 124, § (1), (c), (d) and (q);"), .nonoperative, 20033⟩,
  -- c. 127, §§ 1A and 1B.
  ⟨.statement, "", .yes, .no, "c. 127, §§ 1A and 1B.", [], (.fact "c. 127, §§ 1A and 1B."), .nonoperative, 20034⟩
]
def art1360 : Article := ⟨1360,"103 CMR 920.21",art1360p0⟩

-- 103 CMR 924.01 https://www.mass.gov/regulations/103-CMR-92400-county-correctional-facilities-security-and-control
def art1361p0 : Array Rule := #[
  -- In order to maintain physical security at the county correctional facility, written policy and procedure shall require:
  ⟨.duty, "In order to maintain physical security at the county correctional facility, written policy and procedure", .yes, .no, "require", [], (.fact "require"), .review, 20035⟩,
  -- (1) A control center to be manned 24 hours per day and monitor and control all day-to-day facility operations, including the facility’s security, life safety, and communications systems.
  ⟨.statement, "", .yes, .no, "(1) A control center to be manned 24 hours per day and monitor and control all day-to-day facility operations, including the facility’s security, life safety, and communications systems.", [], (.fact "(1) A control center to be manned 24 hours per day and monitor and control all day-to-day facility operations, including the facility’s security, life safety, and communications systems."), .nonoperative, 20036⟩,
  -- (2) All security perimeter entrances, control center doors, cell block doors and all doors opening into an unsecured corridor are kept locked, except when used for admission or exit of employees, inmates or visitors, and in emergencies.
  ⟨.statement, "", .yes, .no, "(2) All security perimeter entrances, control center doors, cell block doors and all doors opening into an unsecured corridor are kept locked, except when used for admission or exit of employees, inmates or visitors, and in emergencies.", [], (.fact "(2) All security perimeter entrances, control center doors, cell block doors and all doors opening into an unsecured corridor are kept locked, except when used for admission or exit of employees, inmates or visitors, and in emergencies."), .nonoperative, 20037⟩,
  -- This requirement shall not apply to community release facilities.
  ⟨.exceptionRule, "This requirement", .yes, .no, "to community release facilities", [], (.fact "to community release facilities"), .draft, 20038⟩,
  -- (3) A plan of perimeter security, which includes perimeter patrols and watchtowers, if applicable.
  ⟨.inclusion, "A plan of perimeter security", (.both (.fact "if applicable") (.fact "which")), .no, "perimeter patrols and watchtowers", [], (.fact "perimeter patrols and watchtowers"), .review, 20039⟩,
  -- This requirement shall not apply to community release facilities.
  ⟨.exceptionRule, "This requirement", .yes, .no, "to community release facilities", [], (.fact "to community release facilities"), .draft, 20040⟩,
  -- (4) A system for screening persons entering the facility, including surveillance and metal detector or other similar equipment, to prevent the introduction of weapons or other contraband.
  ⟨.statement, "", .yes, .no, "(4) A system for screening persons entering the facility, including surveillance and metal detector or other similar equipment, to prevent the introduction of weapons or other contraband.", [], (.fact "(4) A system for screening persons entering the facility, including surveillance and metal detector or other similar equipment, to prevent the introduction of weapons or other contraband."), .nonoperative, 20041⟩,
  -- This requirement shall not apply to community release facilities.
  ⟨.exceptionRule, "This requirement", .yes, .no, "to community release facilities", [], (.fact "to community release facilities"), .draft, 20042⟩,
  -- (5) A system for inspecting and logging in and out all vehicles entering the secure perimeter.
  ⟨.statement, "", .yes, .no, "(5) A system for inspecting and logging in and out all vehicles entering the secure perimeter.", [], (.fact "(5) A system for inspecting and logging in and out all vehicles entering the secure perimeter."), .nonoperative, 20043⟩,
  -- This requirement shall not apply to community release facilities.
  ⟨.exceptionRule, "This requirement", .yes, .no, "to community release facilities", [], (.fact "to community release facilities"), .draft, 20044⟩,
  -- (6) An annual security equipment needs assessment to include, but not be limited to, firearms, ammunition, disorder control and restraint equipment, chemical agents, and communications equipment.
  ⟨.inclusion, "An annual security equipment needs assessment to", .yes, .no, "but not be limited to, firearms, ammunition, disorder control and restraint equipment, chemical agents, and communications equipment", [], (.fact "but not be limited to, firearms, ammunition, disorder control and restraint equipment, chemical agents, and communications equipment"), .review, 20045⟩
]
def art1361 : Article := ⟨1361,"103 CMR 924.01",art1361p0⟩

-- 103 CMR 924.02 https://www.mass.gov/regulations/103-CMR-92400-county-correctional-facilities-security-and-control
def art1362p0 : Array Rule := #[
  -- (MA REG. #1264, Dated 7-4-14) Written policy and procedure shall:
  ⟨.duty, "(MA REG. #1264, Dated 7-4-14) Written policy and procedure", .yes, .no, "(MA REG. #1264, Dated 7-4-14) Written policy and procedure shall:", [], (.fact "(MA REG. #1264, Dated 7-4-14) Written policy and procedure shall:"), .review, 20046⟩,
  -- (1) Ensure that no inmate or group of inmates is given control or authority over other inmates;
  ⟨.statement, "", .yes, .no, "(1) Ensure that no inmate or group of inmates is given control or authority over other inmates;", [], (.fact "(1) Ensure that no inmate or group of inmates is given control or authority over other inmates;"), .nonoperative, 20047⟩,
  -- (2) Provide security and control requirements which include:
  ⟨.inclusion, "Provide security and control requirements", (.fact "which"), .no, "(2) Provide security and control requirements which include:", [], (.fact "(2) Provide security and control requirements which include:"), .review, 20048⟩,
  -- (a) that no staff member enters a high security cell block without the availability of immediate assistance from another staff member;
  ⟨.statement, "", .yes, .no, "(a) that no staff member enters a high security cell block without the availability of immediate assistance from another staff member;", [], (.fact "(a) that no staff member enters a high security cell block without the availability of immediate assistance from another staff member;"), .nonoperative, 20049⟩,
  -- (b) that trained personnel provide around-the-clock supervision of all inmates;
  ⟨.statement, "", .yes, .no, "(b) that trained personnel provide around-the-clock supervision of all inmates;", [], (.fact "(b) that trained personnel provide around-the-clock supervision of all inmates;"), .nonoperative, 20050⟩,
  -- (c) that personal contact and interaction is facilitated between staff and inmates;
  ⟨.statement, "", .yes, .no, "(c) that personal contact and interaction is facilitated between staff and inmates;", [], (.fact "(c) that personal contact and interaction is facilitated between staff and inmates;"), .nonoperative, 20051⟩,
  -- (d) that all high security and special management inmates are observed by appropriate security staff at least every 30 minutes, but on an irregular schedule;
  ⟨.statement, "", .yes, .no, "(d) that all high security and special management inmates are observed by appropriate security staff at least every 30 minutes, but on an irregular schedule;", [], (.fact "(d) that all high security and special management inmates are observed by appropriate security staff at least every 30 minutes, but on an irregular schedule;"), .nonoperative, 20052⟩,
  -- (e) that more frequent observation is required for those inmates who are violent, mentally disordered, or who demonstrate unusual or bizarre behavior;
  ⟨.statement, "", .yes, .no, "(e) that more frequent observation is required for those inmates who are violent, mentally disordered, or who demonstrate unusual or bizarre behavior;", [], (.fact "(e) that more frequent observation is required for those inmates who are violent, mentally disordered, or who demonstrate unusual or bizarre behavior;"), .nonoperative, 20053⟩,
  -- and, (f) suicidal inmates are under continuous observation (meaning one-on-one observation) by correctional officers, medical staff, or other appropriate persons as determined by the Sheriff/facility administrator;
  ⟨.statement, "", .yes, .no, "and, (f) suicidal inmates are under continuous observation (meaning one-on-one observation) by correctional officers, medical staff, or other appropriate persons as determined by the Sheriff/facility administrator;", [], (.fact "and, (f) suicidal inmates are under continuous observation (meaning one-on-one observation) by correctional officers, medical staff, or other appropriate persons as determined by the Sheriff/facility administrator;"), .nonoperative, 20054⟩,
  -- and (3) Require that correctional officer posts shall be located in or immediately adjacent to inmate living areas to permit officers to hear and respond promptly to emergency situations.
  ⟨.duty, "and (3) Require", (.fact "that correctional officer posts"), .no, "be located in or immediately adjacent to inmate living areas to permit officers to hear and respond promptly to emergency situations", [], (.fact "be located in or immediately adjacent to inmate living areas to permit officers to hear and respond promptly to emergency situations"), .review, 20055⟩
]
def art1362 : Article := ⟨1362,"103 CMR 924.02",art1362p0⟩

-- 103 CMR 924.03 https://www.mass.gov/regulations/103-CMR-92400-county-correctional-facilities-security-and-control
def art1363p0 : Array Rule := #[
  -- (1) The county correctional facility shall provide written orders for every custodial post.
  ⟨.duty, "The county correctional facility", .yes, .no, "provide written orders for every custodial post", [], (.fact "provide written orders for every custodial post"), .draft, 20056⟩,
  -- These post orders are to be available to staff, reviewed annually and updated if necessary.
  ⟨.statement, "", .yes, .no, "These post orders are to be available to staff, reviewed annually and updated if necessary.", [], (.fact "These post orders are to be available to staff, reviewed annually and updated if necessary."), .nonoperative, 20057⟩,
  -- (2) Written policy and procedure shall require that all personnel read, sign and date the appropriate post orders at timeframes stipulated by the Sheriff/facility administrator, but at least annually and when revisions occur.
  ⟨.duty, "Written policy and procedure", (.fact "when revisions occur"), .no, "require that all personnel read, sign and date the appropriate post orders at timeframes stipulated by the Sheriff/facility administrator, but at least annually and", [], (.fact "require that all personnel read, sign and date the appropriate post orders at timeframes stipulated by the Sheriff/facility administrator, but at least annually and"), .review, 20058⟩
]
def art1363 : Article := ⟨1363,"103 CMR 924.03",art1363p0⟩

-- 103 CMR 924.04 https://www.mass.gov/regulations/103-CMR-92400-county-correctional-facilities-security-and-control
def art1364p0 : Array Rule := #[
  -- (1) The county correctional facility shall develop and implement reaction plans to include written policy and procedures addressing, at a minimum, the following types of disorder situations:
  ⟨.duty, "The county correctional facility", .yes, .no, "develop and implement reaction plans to include written policy and procedures addressing, at a minimum, the following types of disorder situations", [], (.fact "develop and implement reaction plans to include written policy and procedures addressing, at a minimum, the following types of disorder situations"), .review, 20059⟩,
  -- (a) inmate disorders, including: 1. escapes;
  ⟨.statement, "", .yes, .no, "(a) inmate disorders, including: 1. escapes;", [], (.fact "(a) inmate disorders, including: 1. escapes;"), .nonoperative, 20060⟩,
  -- 2. work stoppage; 3. hunger strikes;
  ⟨.statement, "", .yes, .no, "2. work stoppage; 3. hunger strikes;", [], (.fact "2. work stoppage; 3. hunger strikes;"), .nonoperative, 20061⟩,
  -- 4. property destruction; and 5. riot.
  ⟨.statement, "", .yes, .no, "4. property destruction; and 5. riot.", [], (.fact "4. property destruction; and 5. riot."), .nonoperative, 20062⟩,
  -- (b) disorders between two or more inmate factions;
  ⟨.statement, "", .yes, .no, "(b) disorders between two or more inmate factions;", [], (.fact "(b) disorders between two or more inmate factions;"), .nonoperative, 20063⟩,
  -- (c) intrusion of outside individuals or groups intent on disruption of normal operation or facility security;
  ⟨.statement, "", .yes, .no, "(c) intrusion of outside individuals or groups intent on disruption of normal operation or facility security;", [], (.fact "(c) intrusion of outside individuals or groups intent on disruption of normal operation or facility security;"), .nonoperative, 20064⟩,
  -- (d) bomb threats; (e) hostage incidents;
  ⟨.statement, "", .yes, .no, "(d) bomb threats; (e) hostage incidents;", [], (.fact "(d) bomb threats; (e) hostage incidents;"), .nonoperative, 20065⟩,
  -- (f) staff job action; (g) environmental disorders which include, but are not limited to: 1. loss of utilities, 2. toxic chemical contamination, 3. inclement weather conditions that disrupt normal operations or restrict availability of staff;
  ⟨.inclusion, "staff job action; (g) environmental disorders", (.fact "which"), .no, "but are not limited to: 1. loss of utilities, 2. toxic chemical contamination, 3. inclement weather conditions that disrupt normal operations or restrict availability of staff", [], (.fact "but are not limited to: 1. loss of utilities, 2. toxic chemical contamination, 3. inclement weather conditions that disrupt normal operations or restrict availability of staff"), .review, 20066⟩,
  -- (h) fires; and, (i) space requirements for overcrowding situation, especially due to a mass arrest, or a large scale transfer from another facility.
  ⟨.statement, "", .yes, .no, "(h) fires; and, (i) space requirements for overcrowding situation, especially due to a mass arrest, or a large scale transfer from another facility.", [], (.fact "(h) fires; and, (i) space requirements for overcrowding situation, especially due to a mass arrest, or a large scale transfer from another facility."), .nonoperative, 20067⟩,
  -- (2) All plans are to include procedures, routes and designated holding areas for evacuation of the county correctional facility as necessary and a system of notification of appropriate staff and outside agencies.
  ⟨.inclusion, "All plans are to", .yes, .no, "procedures, routes and designated holding areas for evacuation of the county correctional facility as necessary and a system of notification of appropriate staff and outside agencies", [], (.fact "procedures, routes and designated holding areas for evacuation of the county correctional facility as necessary and a system of notification of appropriate staff and outside agencies"), .review, 20068⟩
]
def art1364 : Article := ⟨1364,"103 CMR 924.04",art1364p0⟩

-- 103 CMR 924.05 https://www.mass.gov/regulations/103-CMR-92400-county-correctional-facilities-security-and-control
def art1365p0 : Array Rule := #[
  -- Written policy and procedure shall provide:
  ⟨.duty, "Written policy and procedure", .yes, .no, "provide", [], (.fact "provide"), .review, 20069⟩,
  -- (1) A system for staff to regulate inmate movement;
  ⟨.scope, "A system for staff to", .yes, .no, "inmate movement", [], (.fact "inmate movement"), .review, 20070⟩,
  -- and (2) A system to physically count inmates, which includes strict accountability for inmates on work and education release, furlough, and other approved temporary absences.
  ⟨.inclusion, "and (2) A system to physically count inmates", (.fact "which"), .no, "strict accountability for inmates on work and education release, furlough, and other approved temporary absences", [], (.fact "strict accountability for inmates on work and education release, furlough, and other approved temporary absences"), .review, 20071⟩
]
def art1365 : Article := ⟨1365,"103 CMR 924.05",art1365p0⟩

-- 103 CMR 924.06 https://www.mass.gov/regulations/103-CMR-92400-county-correctional-facilities-security-and-control
def art1366p0 : Array Rule := #[
  -- Written policy and procedures shall govern searches of the county correctional facility and inmates in order to detect and prevent the introduction of contraband, recover missing or stolen property, and to prevent escapes and other disturbances.
  ⟨.duty, "Written policy and procedures", .yes, .no, "govern searches of the county correctional facility and inmates in order to detect and prevent the introduction of contraband, recover missing or stolen property, and to prevent escapes and other disturbances", [], (.fact "govern searches of the county correctional facility and inmates in order to detect and prevent the introduction of contraband, recover missing or stolen property, and to prevent escapes and other disturbances"), .review, 20072⟩,
  -- The search policy, but not the procedure, shall be made available to the inmates and the public and shall be reviewed annually and updated as necessary.
  ⟨.duty, "The search policy, but not the procedure", .yes, .no, "be made available to the inmates and the public and shall be reviewed annually and updated as necessary", [], (.both (.fact "be made available to the inmates and the public") (.fact "be reviewed annually and updated as necessary")), .review, 20073⟩,
  -- The search policy shall include, but not be limited to, written policy and procedures on the following:
  ⟨.inclusion, "The search policy", .yes, .no, "but not be limited to, written policy and procedures on the following", [], (.fact "but not be limited to, written policy and procedures on the following"), .review, 20074⟩,
  -- (1) Visual inspection of the facility to include housing units, shops, program and activity areas, vehicles and deliveries, which are to be thorough and documented;
  ⟨.inclusion, "Visual inspection of the facility to", .yes, .no, "housing units, shops, program and activity areas, vehicles and deliveries, which are to be thorough and documented", [], (.fact "housing units, shops, program and activity areas, vehicles and deliveries, which are to be thorough and documented"), .review, 20075⟩,
  -- (2) Personal (pat) searches of inmates, ensuring that cross-gender pat searches of inmates shall be conducted in relative privacy with as much dignity as possible.
  ⟨.duty, "Personal (pat) searches of inmates, ensuring", (.fact "that cross-gender pat searches of inmates"), .no, "be conducted in relative privacy with as much dignity as possible", [], (.fact "be conducted in relative privacy with as much dignity as possible"), .review, 20076⟩,
  -- (3) Provided the circumstances warrant and following applicable legal restrictions, strip searches of inmates ensuring that said searches shall be conducted in relative privacy with as much dignity as possible by security personnel and conducted by staff of the same sex as the inmate.
  ⟨.duty, "Provided the circumstances warrant and following applicable legal restrictions, strip searches of inmates ensuring", (.fact "that said searches"), .no, "be conducted in relative privacy with as much dignity as possible by security personnel and conducted by staff of the same sex as the inmate", [], (.fact "be conducted in relative privacy with as much dignity as possible by security personnel and conducted by staff of the same sex as the inmate"), .review, 20077⟩,
  -- Cross gender pat searches of inmates shall be conducted in relative privacy with as much dignity as possible.
  ⟨.duty, "Cross gender pat searches of inmates", .yes, .no, "be conducted in relative privacy with as much dignity as possible", [], (.fact "be conducted in relative privacy with as much dignity as possible"), .review, 20078⟩,
  -- Strip searches shall be conducted by one security personnel and a second security personnel within ear shot, except in an emergency as determined by the Sheriff/facility administrator or designee.
  ⟨.duty, "Strip searches", .yes, (.fact "except in an emergency as determined by the Sheriff/facility administrator or designee"), "be conducted by one security personnel and a second security personnel within ear shot", [], (.fact "be conducted by one security personnel and a second security personnel within ear shot"), .review, 20079⟩,
  -- Said searches may be employed in, but not limited to, the following situations:
  ⟨.permission, "Said searches", .yes, .no, "be employed in, but not limited to, the following situations", [], (.fact "be employed in, but not limited to, the following situations"), .review, 20080⟩,
  -- (a) entrance or exit into secure area,
  ⟨.statement, "", .yes, .no, "(a) entrance or exit into secure area,", [], (.fact "(a) entrance or exit into secure area,"), .nonoperative, 20081⟩,
  -- (b) transportation to and from court/medical trips/visits,
  ⟨.statement, "", .yes, .no, "(b) transportation to and from court/medical trips/visits,", [], (.fact "(b) transportation to and from court/medical trips/visits,"), .nonoperative, 20082⟩,
  -- (c) alleged disciplinary infraction,
  ⟨.statement, "", .yes, .no, "(c) alleged disciplinary infraction,", [], (.fact "(c) alleged disciplinary infraction,"), .nonoperative, 20083⟩,
  -- (d) inmate believed to be in possession of contraband,
  ⟨.statement, "", .yes, .no, "(d) inmate believed to be in possession of contraband,", [], (.fact "(d) inmate believed to be in possession of contraband,"), .nonoperative, 20084⟩,
  -- (e) after escape or attempted escape,
  ⟨.statement, "", .yes, .no, "(e) after escape or attempted escape,", [], (.fact "(e) after escape or attempted escape,"), .nonoperative, 20085⟩,
  -- (f) placement into isolation or segregation,
  ⟨.statement, "", .yes, .no, "(f) placement into isolation or segregation,", [], (.fact "(f) placement into isolation or segregation,"), .nonoperative, 20086⟩,
  -- (g) prior to and following visits, and,
  ⟨.statement, "", .yes, .no, "(g) prior to and following visits, and,", [], (.fact "(g) prior to and following visits, and,"), .nonoperative, 20087⟩,
  -- (h) return from temporary release (furlough, work release, etc.).
  ⟨.statement, "", .yes, .no, "(h) return from temporary release (furlough, work release, etc.).", [], (.fact "(h) return from temporary release (furlough, work release, etc.)."), .nonoperative, 20088⟩,
  -- (4) Intrusive body cavity searches, ensuring that said searches, manual or instrumental, shall not be conducted unless all of the following have occurred:
  ⟨.ban, "Intrusive body cavity searches, ensuring", (.fact "that said searches, manual or instrumental"), (.fact "unless all of the following have occurred"), "be conducted", [], (.fact "be conducted"), .review, 20089⟩,
  -- (a) Probable cause has been determined by staff through reasonable belief that the inmate is carrying contraband or other prohibited material;
  ⟨.statement, "", .yes, .no, "(a) Probable cause has been determined by staff through reasonable belief that the inmate is carrying contraband or other prohibited material;", [], (.fact "(a) Probable cause has been determined by staff through reasonable belief that the inmate is carrying contraband or other prohibited material;"), .nonoperative, 20090⟩,
  -- (b) Authorization has been given by the Sheriff/facility administrator;
  ⟨.statement, "", .yes, .no, "(b) Authorization has been given by the Sheriff/facility administrator;", [], (.fact "(b) Authorization has been given by the Sheriff/facility administrator;"), .nonoperative, 20091⟩,
  -- and (c) Search warrant has been obtained.
  ⟨.statement, "", .yes, .no, "and (c) Search warrant has been obtained.", [], (.fact "and (c) Search warrant has been obtained."), .nonoperative, 20092⟩,
  -- Note: The body cavity search shall be done by qualified health care personnel or correctional personnel thoroughly trained by health care personnel and shall be conducted in private.
  ⟨.duty, "Note: The body cavity search", .yes, .no, "be done by qualified health care personnel or correctional personnel thoroughly trained by health care personnel and shall be conducted in private", [], (.both (.fact "be done by qualified health care personnel or correctional personnel thoroughly trained by health care personnel") (.fact "be conducted in private")), .review, 20093⟩,
  -- (5) Searches of visitors to the facility.
  ⟨.statement, "", .yes, .no, "(5) Searches of visitors to the facility.", [], (.fact "(5) Searches of visitors to the facility."), .nonoperative, 20094⟩,
  -- (See 103 CMR 950.04); (6) Procedures detailing the seizure and disposal of all discovered contraband items, ensuring that staff documents the circumstances;
  ⟨.statement, "", .yes, .no, "(See 103 CMR 950.04); (6) Procedures detailing the seizure and disposal of all discovered contraband items, ensuring that staff documents the circumstances;", [], (.fact "(See 103 CMR 950.04); (6) Procedures detailing the seizure and disposal of all discovered contraband items, ensuring that staff documents the circumstances;"), .nonoperative, 20095⟩
]
def art1366p1 : Array Rule := #[
  -- (7) Specific guidelines for search and preservation of evidence when a crime is suspected and prosecution is possible.
  ⟨.statement, "", .yes, .no, "(7) Specific guidelines for search and preservation of evidence when a crime is suspected and prosecution is possible.", [], (.fact "(7) Specific guidelines for search and preservation of evidence when a crime is suspected and prosecution is possible."), .nonoperative, 20096⟩
]
def art1366 : Article := ⟨1366,"103 CMR 924.06",(art1366p0 ++ art1366p1)⟩

-- 103 CMR 924.07 https://www.mass.gov/regulations/103-CMR-92400-county-correctional-facilities-security-and-control
def art1367p0 : Array Rule := #[
  -- Written policy and procedure shall govern the use and storage of firearms, ammunition, and chemical agents, and shall include, but not be limited to, the following:
  ⟨.duty, "Written policy and procedure", .yes, .no, "govern the use and storage of firearms, ammunition, and chemical agents, and shall include, but not be limited to, the following", [], (.both (.fact "govern the use and storage of firearms, ammunition, and chemical agents,") (.fact "include, but not be limited to, the following")), .review, 20097⟩,
  -- (1) The types of firearms, ammunition, and chemical agents authorized for use by the Sheriff/facility administrator or designee.
  ⟨.statement, "", .yes, .no, "(1) The types of firearms, ammunition, and chemical agents authorized for use by the Sheriff/facility administrator or designee.", [], (.fact "(1) The types of firearms, ammunition, and chemical agents authorized for use by the Sheriff/facility administrator or designee."), .nonoperative, 20098⟩,
  -- Only those items authorized for use may be issued/carried and only with prior authorization by the Sheriff/facility administrator or designee.
  ⟨.permission, "Only those items authorized for use", .yes, .no, "be issued/carried and only with prior authorization by the Sheriff/facility administrator or designee", [], (.fact "be issued/carried and only with prior authorization by the Sheriff/facility administrator or designee"), .review, 20099⟩,
  -- (2) (a) Firearms may be used only as a last resort (when all other means have failed or would be ineffective) and only in the following situation: - to prevent an act which is likely to create an imminent risk of death or serious bodily injury to an employee or another person;
  ⟨.permission, "Firearms", (.fact "when all other means have failed or would be ineffective) and only in the following situation: - to prevent an act which is likely to create an imminent risk of death or serious bodily injury to an employee or another person"), .no, "be used only as a last resort (", [], (.fact "be used only as a last resort ("), .review, 20100⟩,
  -- and (b) Firearms may be used only with the prior authorization of the Sheriff/facility administrator or designee unless an emergency exists requiring the immediate use of a firearm to prevent death or serious bodily injury.
  ⟨.permission, "and (b) Firearms", .yes, (.fact "unless an emergency exists requiring the immediate use of a firearm to prevent death or serious bodily injury"), "be used only with the prior authorization of the Sheriff/facility administrator or designee", [], (.fact "be used only with the prior authorization of the Sheriff/facility administrator or designee"), .review, 20101⟩,
  -- (3) Firearms, ammunition and chemical agents shall be subject to stringent safety regulations and monthly inspections and inventories.
  ⟨.status, "Firearms, ammunition and chemical agents", (.fact "subject to stringent safety regulations and monthly inspections and inventories"), .no, "shall be", [], (.fact "shall be"), .review, 20102⟩,
  -- (4) Each shall be stored in a secure but readily accessible depository outside of inmate housing and activity areas.
  ⟨.duty, "Each", .yes, .no, "be stored in a secure but readily accessible depository outside of inmate housing and activity areas", [], (.fact "be stored in a secure but readily accessible depository outside of inmate housing and activity areas"), .review, 20103⟩,
  -- There shall be an area for safe loading and unloading of firearms located outside the secure inner perimeter of the facility.
  ⟨.construction, "There", .yes, .no, "be an area for safe loading and unloading of firearms located outside the secure inner perimeter of the facility", [], (.fact "be an area for safe loading and unloading of firearms located outside the secure inner perimeter of the facility"), .review, 20104⟩,
  -- (5) Only employees authorized by the Sheriff/facility administrator and who have been properly trained and/or requalified during the past 12 months are issued firearms and ammunition;
  ⟨.statement, "", .yes, .no, "(5) Only employees authorized by the Sheriff/facility administrator and who have been properly trained and/or requalified during the past 12 months are issued firearms and ammunition;", [], (.fact "(5) Only employees authorized by the Sheriff/facility administrator and who have been properly trained and/or requalified during the past 12 months are issued firearms and ammunition;"), .nonoperative, 20105⟩,
  -- (6) Chemical agents shall be issued only to employees authorized by the Sheriff/facility administrator and who have received documented training within the past 24 months in the use of chemical agents and in the treatment of individuals exposed to the chemical agents.
  ⟨.duty, "Chemical agents", .yes, .no, "be issued only to employees authorized by the Sheriff/facility administrator and who have received documented training within the past 24 months in the use of chemical agents and in the treatment of individuals exposed to the chemical agents", [], (.fact "be issued only to employees authorized by the Sheriff/facility administrator and who have received documented training within the past 24 months in the use of chemical agents and in the treatment of individuals exposed to the chemical agents"), .review, 20106⟩,
  -- (7) Employees supervising inmates outside the facility perimeter follow proper procedure for security of weapons;
  ⟨.statement, "", .yes, .no, "(7) Employees supervising inmates outside the facility perimeter follow proper procedure for security of weapons;", [], (.fact "(7) Employees supervising inmates outside the facility perimeter follow proper procedure for security of weapons;"), .nonoperative, 20107⟩,
  -- (8) Employees on duty at the facility only use firearms issued by the facility or authorized by the Sheriff and only when directed or authorized by the Sheriff/facility administrator or designee.
  ⟨.statement, "", .yes, .no, "(8) Employees on duty at the facility only use firearms issued by the facility or authorized by the Sheriff and only when directed or authorized by the Sheriff/facility administrator or designee.", [], (.fact "(8) Employees on duty at the facility only use firearms issued by the facility or authorized by the Sheriff and only when directed or authorized by the Sheriff/facility administrator or designee."), .nonoperative, 20108⟩,
  -- If the Sheriff/facility administrator allows for an employee working at the facility to store a county-owned weapon at home, such authorization shall be documented in writing.
  ⟨.duty, "such authorization", (.fact "If the Sheriff/facility administrator allows for an employee working at the facility to store a county-owned weapon at home"), .no, "be documented in writing", [], (.fact "be documented in writing"), .review, 20109⟩,
  -- Such home storage shall only be authorized if the employee working at the facility maintains a valid firearms license in the state where he/she resides.
  ⟨.duty, "Such home storage", (.fact "if the employee working at the facility maintains a valid firearms license in the state where he/she resides"), .no, "only be authorized", [], (.fact "only be authorized"), .review, 20110⟩,
  -- (9) Logs are maintained on routine and emergency distribution of all firearms, ammunition, or chemical agents;
  ⟨.statement, "", .yes, .no, "(9) Logs are maintained on routine and emergency distribution of all firearms, ammunition, or chemical agents;", [], (.fact "(9) Logs are maintained on routine and emergency distribution of all firearms, ammunition, or chemical agents;"), .nonoperative, 20111⟩,
  -- and (10) If a firearm or chemical agent is discharged in any instance, excluding training, the employee discharging the firearm or chemical agent must submit a full written report in accordance with Sheriff's Department policy and no later than the conclusion of duty, unless prevented by extraordinary circumstances such as injury.
  ⟨.duty, "and (10) excluding training, the employee discharging the firearm or chemical agent", (.fact "If a firearm or chemical agent is discharged in any instance"), (.fact "unless prevented by extraordinary circumstances such as injury"), "submit a full written report in accordance with Sheriff's Department policy and no later than the conclusion of duty", [], (.fact "submit a full written report in accordance with Sheriff's Department policy and no later than the conclusion of duty"), .review, 20112⟩
]
def art1367 : Article := ⟨1367,"103 CMR 924.07",art1367p0⟩

-- 103 CMR 924.08 https://www.mass.gov/regulations/103-CMR-92400-county-correctional-facilities-security-and-control
def art1368p0 : Array Rule := #[
  -- Written policy and procedure shall govern the storage and use of all disorder control and communication equipment and shall include, but not be limited to the following:
  ⟨.duty, "Written policy and procedure", .yes, .no, "govern the storage and use of all disorder control and communication equipment and shall include, but not be limited to the following", [], (.both (.fact "govern the storage and use of all disorder control and communication equipment") (.fact "include, but not be limited to the following")), .review, 20113⟩,
  -- (1) The types of disorder control and communication equipment authorized for use by the Sheriff/facility administrator or designee;
  ⟨.statement, "", .yes, .no, "(1) The types of disorder control and communication equipment authorized for use by the Sheriff/facility administrator or designee;", [], (.fact "(1) The types of disorder control and communication equipment authorized for use by the Sheriff/facility administrator or designee;"), .nonoperative, 20114⟩,
  -- (2) At least quarterly inventory and inspection of all such devices for damaged, worn or inoperable devices with replacement as required;
  ⟨.statement, "", .yes, .no, "(2) At least quarterly inventory and inspection of all such devices for damaged, worn or inoperable devices with replacement as required;", [], (.fact "(2) At least quarterly inventory and inspection of all such devices for damaged, worn or inoperable devices with replacement as required;"), .nonoperative, 20115⟩,
  -- (3) Proper storage in a secure locker or area readily accessible yet located outside inmate housing or activity areas;
  ⟨.statement, "", .yes, .no, "(3) Proper storage in a secure locker or area readily accessible yet located outside inmate housing or activity areas;", [], (.fact "(3) Proper storage in a secure locker or area readily accessible yet located outside inmate housing or activity areas;"), .nonoperative, 20116⟩,
  -- (4) Annual equipment needs assessment;
  ⟨.statement, "", .yes, .no, "(4) Annual equipment needs assessment;", [], (.fact "(4) Annual equipment needs assessment;"), .nonoperative, 20117⟩,
  -- (5) Recording both routine and emergency issuance;
  ⟨.statement, "", .yes, .no, "(5) Recording both routine and emergency issuance;", [], (.fact "(5) Recording both routine and emergency issuance;"), .nonoperative, 20118⟩,
  -- (6) Use of disorder control equipment by authorized and qualified staff who are instructed in use of force;
  ⟨.statement, "", .yes, .no, "(6) Use of disorder control equipment by authorized and qualified staff who are instructed in use of force;", [], (.fact "(6) Use of disorder control equipment by authorized and qualified staff who are instructed in use of force;"), .nonoperative, 20119⟩,
  -- and, (7) Reporting of the use of disorder control equipment, especially in the use of force, must be completed in accordance with Sheriff's Department policy.
  ⟨.duty, "and, (7) Reporting of the use of disorder control equipment, especially in the use of force", .yes, .no, "be completed in accordance with Sheriff's Department policy", [], (.fact "be completed in accordance with Sheriff's Department policy"), .review, 20120⟩
]
def art1368 : Article := ⟨1368,"103 CMR 924.08",art1368p0⟩

-- 103 CMR 924.09 https://www.mass.gov/regulations/103-CMR-92400-county-correctional-facilities-security-and-control
def art1369p0 : Array Rule := #[
  -- (1) Written policy and procedure shall govern the use of reasonable force in the following instances:
  ⟨.duty, "Written policy and procedure", .yes, .no, "govern the use of reasonable force in the following instances", [], (.fact "govern the use of reasonable force in the following instances"), .review, 20121⟩,
  -- (a) to prevent the commission of a felony, including an escape;
  ⟨.statement, "", .yes, .no, "(a) to prevent the commission of a felony, including an escape;", [], (.fact "(a) to prevent the commission of a felony, including an escape;"), .nonoperative, 20122⟩,
  -- (b) to prevent an act which could result in death or serious bodily injury;
  ⟨.statement, "", .yes, .no, "(b) to prevent an act which could result in death or serious bodily injury;", [], (.fact "(b) to prevent an act which could result in death or serious bodily injury;"), .nonoperative, 20123⟩,
  -- (c) to defend against physical assaults;
  ⟨.statement, "", .yes, .no, "(c) to defend against physical assaults;", [], (.fact "(c) to defend against physical assaults;"), .nonoperative, 20124⟩,
  -- (d) to prevent serious damage to property;
  ⟨.statement, "", .yes, .no, "(d) to prevent serious damage to property;", [], (.fact "(d) to prevent serious damage to property;"), .nonoperative, 20125⟩,
  -- (e) to prevent or quell a riot or take over of all or part of the facility by an inmate(s);
  ⟨.statement, "", .yes, .no, "(e) to prevent or quell a riot or take over of all or part of the facility by an inmate(s);", [], (.fact "(e) to prevent or quell a riot or take over of all or part of the facility by an inmate(s);"), .nonoperative, 20126⟩,
  -- (f) to move an inmate who has refused a proper order by an employee;
  ⟨.statement, "", .yes, .no, "(f) to move an inmate who has refused a proper order by an employee;", [], (.fact "(f) to move an inmate who has refused a proper order by an employee;"), .nonoperative, 20127⟩,
  -- (g) to apprehend an escaped inmate;
  ⟨.statement, "", .yes, .no, "(g) to apprehend an escaped inmate;", [], (.fact "(g) to apprehend an escaped inmate;"), .nonoperative, 20128⟩,
  -- (h) to effect the search of an inmate who has refused a proper order by an employee to submit to said search;
  ⟨.statement, "", .yes, .no, "(h) to effect the search of an inmate who has refused a proper order by an employee to submit to said search;", [], (.fact "(h) to effect the search of an inmate who has refused a proper order by an employee to submit to said search;"), .nonoperative, 20129⟩,
  -- and, (i) to preserve the overall order and security of the facility or safety of any employee, inmate or visitor.
  ⟨.statement, "", .yes, .no, "and, (i) to preserve the overall order and security of the facility or safety of any employee, inmate or visitor.", [], (.fact "and, (i) to preserve the overall order and security of the facility or safety of any employee, inmate or visitor."), .nonoperative, 20130⟩,
  -- (2) In no event shall physical force be justified as punishment and no employee shall use or permit the use of excessive force.
  ⟨.duty, "In no event", .yes, .no, "physical force be justified as punishment and no employee shall use or permit the use of excessive force", [], (.fact "physical force be justified as punishment and no employee shall use or permit the use of excessive force"), .review, 20131⟩,
  -- (3) The use of firearms, chemical agents, disorder control equipment, restraint equipment (when used other than as a normal precautions during inmate movement or transportation), and K-9 (when used against persons) shall constitute a use of force and shall be governed in accordance with:
  ⟨.construction, "The use of firearms, chemical agents, disorder control equipment, restraint equipment ( and K-9 (", (.both (.fact "when used other than as a normal precautions during inmate movement or transportation)") (.fact "when used against persons)")), .no, "constitute a use of force and shall be governed in accordance with", [], (.fact "constitute a use of force and shall be governed in accordance with"), .review, 20132⟩,
  -- (a) firearms - 103 CMR 924.07; (b) chemical agents - 103 CMR 924.07;
  ⟨.statement, "", .yes, .no, "(a) firearms - 103 CMR 924.07; (b) chemical agents - 103 CMR 924.07;", [], (.fact "(a) firearms - 103 CMR 924.07; (b) chemical agents - 103 CMR 924.07;"), .nonoperative, 20133⟩,
  -- (c) disorder control equipment - 103 CMR 924.08;
  ⟨.statement, "", .yes, .no, "(c) disorder control equipment - 103 CMR 924.08;", [], (.fact "(c) disorder control equipment - 103 CMR 924.08;"), .nonoperative, 20134⟩,
  -- (d) restraint equipment 103 CMR 924.12;
  ⟨.statement, "", .yes, .no, "(d) restraint equipment 103 CMR 924.12;", [], (.fact "(d) restraint equipment 103 CMR 924.12;"), .nonoperative, 20135⟩,
  -- and (e) canine - 103 CMR 924.10. (4) Written policy and procedure shall provide the reporting requirements for the use of force, and shall include, but not be limited to, the following:
  ⟨.duty, "and (e) canine - 103 CMR 924.10. (4) Written policy and procedure", .yes, .no, "provide the reporting requirements for the use of force, and shall include, but not be limited to, the following", [], (.both (.fact "provide the reporting requirements for the use of force,") (.fact "include, but not be limited to, the following")), .review, 20136⟩,
  -- (a) the reporting of any use of force to the Sheriff/facility administrator;
  ⟨.statement, "", .yes, .no, "(a) the reporting of any use of force to the Sheriff/facility administrator;", [], (.fact "(a) the reporting of any use of force to the Sheriff/facility administrator;"), .nonoperative, 20137⟩,
  -- (b) the submission of a report by the employee prior to the end of the tour of duty unless prevented by extraordinary circumstances such as injury, to include: 1. an accounting of events leading up to the use of force;
  ⟨.inclusion, "the submission of a report by the employee prior to the end of the tour of duty to", .yes, (.fact "unless prevented by extraordinary circumstances such as injury"), "1. an accounting of events leading up to the use of force", [], (.fact "1. an accounting of events leading up to the use of force"), .review, 20138⟩,
  -- 2. precise description of incident and reason for employing force;
  ⟨.statement, "", .yes, .no, "2. precise description of incident and reason for employing force;", [], (.fact "2. precise description of incident and reason for employing force;"), .nonoperative, 20139⟩,
  -- 3. description of type of force used;
  ⟨.statement, "", .yes, .no, "3. description of type of force used;", [], (.fact "3. description of type of force used;"), .nonoperative, 20140⟩,
  -- 4. description of observed injuries and treatment given;
  ⟨.statement, "", .yes, .no, "4. description of observed injuries and treatment given;", [], (.fact "4. description of observed injuries and treatment given;"), .nonoperative, 20141⟩,
  -- 5. a list of participants and witnesses;
  ⟨.statement, "", .yes, .no, "5. a list of participants and witnesses;", [], (.fact "5. a list of participants and witnesses;"), .nonoperative, 20142⟩,
  -- (c) a reporting to the parent agency of the incident;
  ⟨.statement, "", .yes, .no, "(c) a reporting to the parent agency of the incident;", [], (.fact "(c) a reporting to the parent agency of the incident;"), .nonoperative, 20143⟩,
  -- and, (d) whenever death occurs in a use-of-force incident, the Sheriff/facility administrator, parent agency, and if appropriate, the District Attorney, shall be immediately notified.
  ⟨.duty, "and, (d) the Sheriff/facility administrator, parent agency, and the District Attorney", (.both (.fact "whenever death occurs in a use-of-force incident") (.fact "if appropriate")), .no, "be immediately notified", [], (.fact "be immediately notified"), .review, 20144⟩
]
def art1369 : Article := ⟨1369,"103 CMR 924.09",art1369p0⟩

-- 103 CMR 924.10 https://www.mass.gov/regulations/103-CMR-92400-county-correctional-facilities-security-and-control
def art1370p0 : Array Rule := #[
  -- The county correctional facility, if applicable, shall provide written policy and procedure governing the use of canines, which shall include, but not be limited to, the following:
  ⟨.duty, "The county correctional facility", (.fact "if applicable"), .no, "provide written policy and procedure governing the use of canines, which shall include, but not be limited to, the following", [], (.fact "provide written policy and procedure governing the use of canines, which shall include, but not be limited to, the following"), .review, 20145⟩,
  -- (1) Ensuring the certification of dogs and handlers;
  ⟨.statement, "", .yes, .no, "(1) Ensuring the certification of dogs and handlers;", [], (.fact "(1) Ensuring the certification of dogs and handlers;"), .nonoperative, 20146⟩,
  -- (2) Ensuring that use within the facility only under direct control of handlers and with prior authorization of the Sheriff/facility administrator or designee;
  ⟨.statement, "", .yes, .no, "(2) Ensuring that use within the facility only under direct control of handlers and with prior authorization of the Sheriff/facility administrator or designee;", [], (.fact "(2) Ensuring that use within the facility only under direct control of handlers and with prior authorization of the Sheriff/facility administrator or designee;"), .nonoperative, 20147⟩,
  -- (3) Ensuring that any individual injured by a canine shall be seen by medical personnel as soon as possible;
  ⟨.duty, "Ensuring", (.fact "that any individual injured by a canine"), .no, "be seen by medical personnel as soon as possible", [], (.fact "be seen by medical personnel as soon as possible"), .review, 20148⟩,
  -- (4) Requiring that a full written report for the use of a canine by the handler to the Sheriff/facility administrator in accordance with Sheriff's Department policy;
  ⟨.statement, "", .yes, .no, "(4) Requiring that a full written report for the use of a canine by the handler to the Sheriff/facility administrator in accordance with Sheriff's Department policy;", [], (.fact "(4) Requiring that a full written report for the use of a canine by the handler to the Sheriff/facility administrator in accordance with Sheriff's Department policy;"), .nonoperative, 20149⟩,
  -- and (5) The maintenance and care of canines owned by the facility shall be in accordance with applicable rules of law and regulations;
  ⟨.duty, "and (5) The maintenance and care of canines owned by the facility", .yes, .no, "be in accordance with applicable rules of law and regulations", [], (.fact "be in accordance with applicable rules of law and regulations"), .review, 20150⟩,
  -- and (6) Prohibiting the use of canines in cell extractions.
  ⟨.statement, "", .yes, .no, "and (6) Prohibiting the use of canines in cell extractions.", [], (.fact "and (6) Prohibiting the use of canines in cell extractions."), .nonoperative, 20151⟩
]
def art1370 : Article := ⟨1370,"103 CMR 924.10",art1370p0⟩

-- 103 CMR 924.11 https://www.mass.gov/regulations/103-CMR-92400-county-correctional-facilities-security-and-control
def art1371p0 : Array Rule := #[
  -- Written policy and procedure shall provide that all persons injured in an incident receive medical attention, which shall include, but not be limited to, the following:
  ⟨.duty, "Written policy and procedure", .yes, .no, "provide that all persons injured in an incident receive medical attention, which shall include, but not be limited to, the following", [], (.fact "provide that all persons injured in an incident receive medical attention, which shall include, but not be limited to, the following"), .review, 20152⟩,
  -- (1) Any person injured as a result of the use of force shall be given medical attention as soon as possible and such care or treatment shall be documented;
  ⟨.duty, "Any person injured as a result of the use of force", .yes, .no, "be given medical attention as soon as possible and such care or treatment shall be documented", [], (.fact "be given medical attention as soon as possible and such care or treatment shall be documented"), .review, 20153⟩,
  -- and (2) All inmate refusals of medical treatment shall be made to, and documented by, medical staff.
  ⟨.duty, "and (2) All inmate refusals of medical treatment", .yes, .no, "be made to, and documented by, medical staff", [], (.fact "be made to, and documented by, medical staff"), .review, 20154⟩
]
def art1371 : Article := ⟨1371,"103 CMR 924.11",art1371p0⟩

-- 103 CMR 924.12 https://www.mass.gov/regulations/103-CMR-92400-county-correctional-facilities-security-and-control
def art1372p0 : Array Rule := #[
  -- Written policy and procedure shall govern:
  ⟨.duty, "Written policy and procedure", .yes, .no, "govern", [], (.fact "govern"), .review, 20155⟩,
  -- (1) The reporting requirements, storage, quarterly inventories and inspection, and authorization/ approvals for the use of restraint equipment;
  ⟨.statement, "", .yes, .no, "(1) The reporting requirements, storage, quarterly inventories and inspection, and authorization/ approvals for the use of restraint equipment;", [], (.fact "(1) The reporting requirements, storage, quarterly inventories and inspection, and authorization/ approvals for the use of restraint equipment;"), .nonoperative, 20156⟩,
  -- (a) proper storage in a secure but readily accessible locker or an area located outside inmate housing or activity areas;
  ⟨.statement, "", .yes, .no, "(a) proper storage in a secure but readily accessible locker or an area located outside inmate housing or activity areas;", [], (.fact "(a) proper storage in a secure but readily accessible locker or an area located outside inmate housing or activity areas;"), .nonoperative, 20157⟩,
  -- (b) use by only authorized and qualified staff instructed in proper use and the use of force;
  ⟨.statement, "", .yes, .no, "(b) use by only authorized and qualified staff instructed in proper use and the use of force;", [], (.fact "(b) use by only authorized and qualified staff instructed in proper use and the use of force;"), .nonoperative, 20158⟩,
  -- (c) restraint equipment shall not be applied for longer than necessary;
  ⟨.ban, "restraint equipment", .yes, .no, "be applied for longer than necessary", [], (.fact "be applied for longer than necessary"), .review, 20159⟩,
  -- (d) restraint equipment shall never be applied as punishment;
  ⟨.duty, "restraint equipment", .yes, .no, "never be applied as punishment", [], (.fact "never be applied as punishment"), .review, 20160⟩,
  -- and, (e) only equipment authorized by the Sheriff/facility administrator shall be used.
  ⟨.duty, "and, (e) only equipment authorized by the Sheriff/facility administrator", .yes, .no, "be used", [], (.fact "be used"), .review, 20161⟩,
  -- (2) The use of four/five point restraint equipment or a restraint chair to include:
  ⟨.inclusion, "The use of four/five point restraint equipment or a restraint chair to", .yes, .no, "(2) The use of four/five point restraint equipment or a restraint chair to include:", [], (.fact "(2) The use of four/five point restraint equipment or a restraint chair to include:"), .review, 20162⟩,
  -- (a) prior approval from the facility administrator or designee;
  ⟨.statement, "", .yes, .no, "(a) prior approval from the facility administrator or designee;", [], (.fact "(a) prior approval from the facility administrator or designee;"), .nonoperative, 20163⟩,
  -- (b) medical and/or mental health assessment by the health authority or designee: 1. in circumstances where prior approval and medical and/or mental health assessment are impractical due to the inmate's behavior or being an immediate threat to himself, staff or others, approval and assessment may occur subsequent to the inmate being placed in restraints;
  ⟨.permission, "medical and/or mental health assessment by the health authority or designee: 1. in circumstances staff or others, approval and assessment", (.fact "where prior approval and medical and/or mental health assessment are impractical due to the inmate's behavior or being an immediate threat to himself"), .no, "occur subsequent to the inmate being placed in restraints", [], (.fact "occur subsequent to the inmate being placed in restraints"), .review, 20164⟩,
  -- 2. staff shall directly and continuously observe inmates who are restrained prior to a medical assessment;
  ⟨.duty, "2. staff", .yes, .no, "directly and continuously observe inmates who are restrained prior to a medical assessment", [], (.fact "directly and continuously observe inmates who are restrained prior to a medical assessment"), .review, 20165⟩,
  -- and 3. subsequent visual observation shall be made at least every 15 minutes.
  ⟨.duty, "and 3. subsequent visual observation", .yes, .no, "be made at least every 15 minutes", [], (.fact "be made at least every 15 minutes"), .review, 20166⟩,
  -- (c) staff utilizing four/five point restraints or a restraint chair shall submit a report prior to the end of the tour of duty unless prevented by extraordinary circumstances.
  ⟨.duty, "staff utilizing four/five point restraints or a restraint chair", .yes, (.fact "unless prevented by extraordinary circumstances"), "submit a report prior to the end of the tour of duty", [], (.fact "submit a report prior to the end of the tour of duty"), .draft, 20167⟩
]
def art1372 : Article := ⟨1372,"103 CMR 924.12",art1372p0⟩

-- 103 CMR 924.13 https://www.mass.gov/regulations/103-CMR-92400-county-correctional-facilities-security-and-control
def art1373p0 : Array Rule := #[
  -- Written policy and procedure shall govern the use and control of tools, and culinary and medical equipment, and shall include, but not be limited to, the following:
  ⟨.duty, "Written policy and procedure", .yes, .no, "govern the use and control of tools, and culinary and medical equipment, and shall include, but not be limited to, the following", [], (.both (.fact "govern the use and control of tools, and culinary and medical equipment,") (.fact "include, but not be limited to, the following")), .review, 20168⟩,
  -- (1) Storage in a secure location which provides a means of accountability and instant identification;
  ⟨.definition, "Storage in a secure location", (.fact "which provides a"), .no, "of accountability and instant identification", [], (.fact "of accountability and instant identification"), .review, 20169⟩,
  -- (2) Procedure to record disbursement and return of equipment;
  ⟨.statement, "", .yes, .no, "(2) Procedure to record disbursement and return of equipment;", [], (.fact "(2) Procedure to record disbursement and return of equipment;"), .nonoperative, 20170⟩,
  -- (3) Procedure governing the controlled use of all tools and culinary equipment;
  ⟨.statement, "", .yes, .no, "(3) Procedure governing the controlled use of all tools and culinary equipment;", [], (.fact "(3) Procedure governing the controlled use of all tools and culinary equipment;"), .nonoperative, 20171⟩,
  -- (4) Return of items to appropriate locations upon completion of use, but definitely prior to end of a tour of duty;
  ⟨.statement, "", .yes, .no, "(4) Return of items to appropriate locations upon completion of use, but definitely prior to end of a tour of duty;", [], (.fact "(4) Return of items to appropriate locations upon completion of use, but definitely prior to end of a tour of duty;"), .nonoperative, 20172⟩,
  -- and (5) Immediate reporting of any lost tools, culinary or medical equipment to the appropriate supervisor, and reporting of damaged tools, culinary or medical equipment to the appropriate supervisor prior to the end of a tour of duty.
  ⟨.statement, "", .yes, .no, "and (5) Immediate reporting of any lost tools, culinary or medical equipment to the appropriate supervisor, and reporting of damaged tools, culinary or medical equipment to the appropriate supervisor prior to the end of a tour of duty.", [], (.fact "and (5) Immediate reporting of any lost tools, culinary or medical equipment to the appropriate supervisor, and reporting of damaged tools, culinary or medical equipment to the appropriate supervisor prior to the end of a tour of duty."), .nonoperative, 20173⟩
]
def art1373 : Article := ⟨1373,"103 CMR 924.13",art1373p0⟩

-- 103 CMR 924.14 https://www.mass.gov/regulations/103-CMR-92400-county-correctional-facilities-security-and-control
def art1374p0 : Array Rule := #[
  -- Written policy and procedure shall govern the control and use of keys and shall include, but not be limited to requirements that:
  ⟨.duty, "Written policy and procedure", .yes, .no, "govern the control and use of keys and shall include, but not be limited to requirements that", [], (.both (.fact "govern the control and use of keys") (.fact "include, but not be limited to requirements that")), .review, 20174⟩,
  -- (1) County correctional facility keys shall be inventoried and stored in areas that are not accessible to inmates;
  ⟨.duty, "County correctional facility keys", .yes, .no, "be inventoried and stored in areas that are not accessible to inmates", [], (.fact "be inventoried and stored in areas that are not accessible to inmates"), .review, 20175⟩,
  -- (2) A physical count and inspection of all keys subject to being issued, except for those issued on a 24 hour basis, shall be conducted daily;
  ⟨.duty, "A physical count and inspection of all keys", (.fact "subject to being issued"), (.fact "except for those issued on a 24 hour basis"), "be conducted daily", [], (.fact "be conducted daily"), .review, 20176⟩,
  -- (3) Lost or damaged keys shall be reported immediately;
  ⟨.duty, "Lost or damaged keys", .yes, .no, "be reported immediately", [], (.fact "be reported immediately"), .review, 20177⟩,
  -- (4) The issuance of keys shall be noted by the exchange of a chit or by a written or electronic record;
  ⟨.duty, "The issuance of keys", .yes, .no, "be noted by the exchange of a chit or by a written or electronic record", [], (.fact "be noted by the exchange of a chit or by a written or electronic record"), .review, 20178⟩,
  -- and (5) Keys which are issued on a 24 hour basis shall be approved in writing by the Sheriff/facility administrator or designee.
  ⟨.duty, "and (5) Keys", (.fact "which are issued on a 24 hour basis"), .no, "be approved in writing by the Sheriff/facility administrator or designee", [], (.fact "be approved in writing by the Sheriff/facility administrator or designee"), .review, 20179⟩
]
def art1374 : Article := ⟨1374,"103 CMR 924.14",art1374p0⟩

-- 103 CMR 924.15 https://www.mass.gov/regulations/103-CMR-92400-county-correctional-facilities-security-and-control
def art1375p0 : Array Rule := #[
  -- Written policy and procedure shall govern inmate transportation and shall include, but not be limited to, ensuring the following:
  ⟨.duty, "Written policy and procedure", .yes, .no, "govern inmate transportation and shall include, but not be limited to, ensuring the following", [], (.both (.fact "govern inmate transportation") (.fact "include, but not be limited to, ensuring the following")), .review, 20180⟩,
  -- (1) Plan of transportation; (2) The use and security of county correctional facility vehicles;
  ⟨.statement, "", .yes, .no, "(1) Plan of transportation; (2) The use and security of county correctional facility vehicles;", [], (.fact "(1) Plan of transportation; (2) The use and security of county correctional facility vehicles;"), .nonoperative, 20181⟩,
  -- (3) That all vehicles shall be well maintained, inspected, and contain two-way radio communication and, where appropriate, safety screen;
  ⟨.duty, "That all vehicles", (.fact "where appropriate, safety screen"), .no, "be well maintained, inspected, and contain two-way radio communication and", [], (.fact "be well maintained, inspected, and contain two-way radio communication and"), .review, 20182⟩,
  -- and (4) That use of personal vehicles for official purposes shall be prohibited, except when authorized by the Sheriff/facility administrator or designee and when provision for insurance coverage has been outlined.
  ⟨.duty, "and (4)", (.fact "That use of personal vehicles for official purposes"), (.both (.fact "except when authorized by the Sheriff/facility administrator or designee") (.fact "when provision for insurance coverage has been outlined")), "be prohibited", [], (.fact "be prohibited"), .review, 20183⟩
]
def art1375 : Article := ⟨1375,"103 CMR 924.15",art1375p0⟩

-- 103 CMR 924.16 https://www.mass.gov/regulations/103-CMR-92400-county-correctional-facilities-security-and-control
def art1376p0 : Array Rule := #[
  -- Written policy and procedure shall:
  ⟨.duty, "Written policy and procedure", .yes, .no, "Written policy and procedure shall:", [], (.fact "Written policy and procedure shall:"), .review, 20184⟩,
  -- (1) Require the facility to maintain a written or electronic record which shall include, but not be limited to, the following:
  ⟨.inclusion, "Require the facility to maintain a written or electronic record", (.fact "which"), .no, "but not be limited to, the following", [], (.fact "but not be limited to, the following"), .review, 20185⟩,
  -- (a) personnel on duty; (b) inmate count;
  ⟨.statement, "", .yes, .no, "(a) personnel on duty; (b) inmate count;", [], (.fact "(a) personnel on duty; (b) inmate count;"), .nonoperative, 20186⟩,
  -- (c) admissions and releases of inmates;
  ⟨.statement, "", .yes, .no, "(c) admissions and releases of inmates;", [], (.fact "(c) admissions and releases of inmates;"), .nonoperative, 20187⟩,
  -- (d) shift activities; (e) entry and exit of all visitors to the county correctional facility or a unit within the facility (M.D., attorneys, government officials, etc.);
  ⟨.statement, "", .yes, .no, "(d) shift activities; (e) entry and exit of all visitors to the county correctional facility or a unit within the facility (M.D., attorneys, government officials, etc.);", [], (.fact "(d) shift activities; (e) entry and exit of all visitors to the county correctional facility or a unit within the facility (M.D., attorneys, government officials, etc.);"), .nonoperative, 20188⟩,
  -- and (f) unusual occurrences. (2) Require custodial staff to maintain written or electronic logs in each living unit and prepare a shift record daily recording, at a minimum: post assignments, routine and emergency situations, and unusual occurrences;
  ⟨.statement, "", .yes, .no, "and (f) unusual occurrences. (2) Require custodial staff to maintain written or electronic logs in each living unit and prepare a shift record daily recording, at a minimum: post assignments, routine and emergency situations, and unusual occurrences;", [], (.fact "and (f) unusual occurrences. (2) Require custodial staff to maintain written or electronic logs in each living unit and prepare a shift record daily recording, at a minimum: post assignments, routine and emergency situations, and unusual occurrences;"), .nonoperative, 20189⟩,
  -- (3) Govern the prompt reporting of all incidents that result in physical harm to, or threaten the safety of, any person in the county correctional facility, or that threaten the security of the facility;
  ⟨.scope, "", .yes, .no, "the prompt reporting of all incidents that result in physical harm to, or threaten the safety of, any person in the county correctional facility, or that threaten the security of the facility", [], (.fact "the prompt reporting of all incidents that result in physical harm to, or threaten the safety of, any person in the county correctional facility, or that threaten the security of the facility"), .review, 20190⟩,
  -- and (4) Govern the inspection of the county correctional facility's physical plant and reporting of any deficiencies and shall include, but not be limited to, the following:
  ⟨.inclusion, "and (4) Govern the inspection of the county correctional facility's physical plant and reporting of any deficiencies and", .yes, .no, "but not be limited to, the following", [], (.fact "but not be limited to, the following"), .review, 20191⟩,
  -- (a) the Sheriff/facility administrator or designee, chief custodial officer and department/ division head shall visit all living and activity units within the county correctional facility at least weekly, and initiate corrective action as needed;
  ⟨.duty, "the Sheriff/facility administrator or designee, chief custodial officer and department/ division head", .yes, .no, "visit all living and activity units within the county correctional facility at least weekly, and initiate corrective action as needed", [], (.fact "visit all living and activity units within the county correctional facility at least weekly, and initiate corrective action as needed"), .review, 20192⟩,
  -- and (b) line supervisors and line staff (custodial and program) shall inspect their respective units daily, and report findings to their supervisor.
  ⟨.duty, "and (b) line supervisors and line staff (custodial and program)", .yes, .no, "inspect their respective units daily, and report findings to their supervisor", [], (.both (.fact "inspect their respective units daily,") (.fact "report findings to their supervisor")), .review, 20193⟩
]
def art1376 : Article := ⟨1376,"103 CMR 924.16",art1376p0⟩

-- 103 CMR 924.17 https://www.mass.gov/regulations/103-CMR-92400-county-correctional-facilities-security-and-control
def art1377p0 : Array Rule := #[
  -- In order to maintain appropriate treatment of pregnant and post-partum inmates at the county correctional facility, written policy and procedure shall require and, absent such written policy and procedure, 103 CMR 924.17 requires:
  ⟨.duty, "In order to maintain appropriate treatment of pregnant and post-partum inmates at the county correctional facility, written policy and procedure", .yes, .no, "require and, absent such written policy and procedure, 103 CMR 924.17 requires", [], (.fact "require and, absent such written policy and procedure, 103 CMR 924.17 requires"), .review, 20194⟩,
  -- (1) Transportation To/From Medical and/or Court Visits.
  ⟨.statement, "", .yes, .no, "(1) Transportation To/From Medical and/or Court Visits.", [], (.fact "(1) Transportation To/From Medical and/or Court Visits."), .nonoperative, 20195⟩,
  -- When transporting pregnant inmates to and from visits to medical providers and court proceedings, a vehicle with seatbelts shall be utilized, and restraints, if any, shall be used as follows:
  ⟨.duty, "a vehicle with seatbelts", (.both (.fact "When transporting pregnant inmates to and from visits to medical providers and court proceedings") (.fact "if any, shall be used as follows")), .no, "be utilized, and restraints", [], (.fact "be utilized, and restraints"), .review, 20196⟩,
  -- (a) During the second or third trimester, only handcuffs in the front shall be applied.
  ⟨.duty, "only handcuffs in the front", (.fact "During the second or third trimester"), .no, "be applied", [], (.fact "be applied"), .review, 20197⟩,
  -- (b) An inmate who is in any stage of labor, as determined by a medical professional, shall not be placed in restraints.
  ⟨.ban, "An inmate", (.fact "who is in any stage of labor, as determined by a medical professional"), .no, "be placed in restraints", [], (.fact "be placed in restraints"), .review, 20198⟩,
  -- (c) During post-delivery recuperation, as determined by the attending physician, only handcuffs in the front shall be applied, except where a correction officer makes a determination, approved by a superintendent, that extraordinary circumstances necessitate greater restraint.
  ⟨.duty, "as determined by the attending physician, only handcuffs in the front", (.fact "During post-delivery recuperation"), (.fact "except where a correction officer makes a determination, approved by a superintendent, that extraordinary circumstances necessitate greater restraint"), "be applied", [], (.fact "be applied"), .review, 20199⟩,
  -- The least restrictive restraint necessary to address those extraordinary circumstances shall be used.
  ⟨.duty, "The least restrictive restraint necessary to address those extraordinary circumstances", .yes, .no, "be used", [], (.fact "be used"), .review, 20200⟩,
  -- The type of restraint used and approval process shall be documented.
  ⟨.duty, "The type of restraint used and approval process", .yes, .no, "be documented", [], (.fact "be documented"), .review, 20201⟩,
  -- (2) In-hospital Security for Pregnant Inmates.
  ⟨.statement, "", .yes, .no, "(2) In-hospital Security for Pregnant Inmates.", [], (.fact "(2) In-hospital Security for Pregnant Inmates."), .nonoperative, 20202⟩,
  -- (a) During the second or third trimester, only handcuffs in the front shall be applied.
  ⟨.duty, "only handcuffs in the front", (.fact "During the second or third trimester"), .no, "be applied", [], (.fact "be applied"), .review, 20203⟩,
  -- (b) An inmate who is in any stage of labor, as determined by a medical professional, shall not be placed in restraints.
  ⟨.ban, "An inmate", (.fact "who is in any stage of labor, as determined by a medical professional"), .no, "be placed in restraints", [], (.fact "be placed in restraints"), .review, 20204⟩,
  -- One correction officer may remain in the hospital room during delivery or physical examination;
  ⟨.permission, "One correction officer", .yes, .no, "remain in the hospital room during delivery or physical examination", [], (.fact "remain in the hospital room during delivery or physical examination"), .review, 20205⟩,
  -- however, the correction officer shall, if possible, be female and be situated in a locale respective of the inmate's privacy.
  ⟨.duty, "however, the correction officer", (.fact "if possible"), .no, "be female and be situated in a locale respective of the inmate's privacy", [], (.fact "be female and be situated in a locale respective of the inmate's privacy"), .review, 20206⟩,
  -- (c) During post-delivery recuperation, as determined by the attending physician, no restraint shall occur unless a correction officer makes a determination, approved by a superintendent, that extraordinarycircumstances necessitate restraint, and a medical professional determines that such restraints are not medically contraindicated.
  ⟨.duty, "as determined by the attending physician, no restraint", (.fact "During post-delivery recuperation"), (.fact "unless a correction officer makes a determination, approved by a superintendent, that extraordinarycircumstances necessitate restraint, and a medical professional determines that such restraints are not medically contraindicated"), "occur", [], (.fact "occur"), .review, 20207⟩,
  -- The least restrictive restraint necessary to address those extraordinary circumstances shall be used.
  ⟨.duty, "The least restrictive restraint necessary to address those extraordinary circumstances", .yes, .no, "be used", [], (.fact "be used"), .review, 20208⟩,
  -- The type of restraint used and approval process shall be documented.
  ⟨.duty, "The type of restraint used and approval process", .yes, .no, "be documented", [], (.fact "be documented"), .review, 20209⟩,
  -- (d) If the attending physician or nurse treating the pregnant inmate requests that the restraints be removed for a medical reason, the correction officer shall immediately remove all restraints, followed by an immediate verbal notification to a superintendent that is additionally documented in writing.
  ⟨.duty, "the correction officer", (.fact "If the attending physician or nurse treating the pregnant inmate requests that the restraints be removed for a medical reason"), .no, "immediately remove all restraints, followed by an immediate verbal notification to a superintendent that is additionally documented in writing", [], (.fact "immediately remove all restraints, followed by an immediate verbal notification to a superintendent that is additionally documented in writing"), .review, 20210⟩,
  -- (e) Nothing in 103 CMR 924.17(2) shall prohibit use of hospital restraints requested by a treating physician for the medical safety of a patient.
  ⟨.duty, "Nothing in 103 CMR 924.17(2)", .yes, .no, "prohibit use of hospital restraints requested by a treating physician for the medical safety of a patient", [], (.fact "prohibit use of hospital restraints requested by a treating physician for the medical safety of a patient"), .review, 20211⟩,
  -- (3) Use of Leg Irons and Waist Chains.
  ⟨.statement, "", .yes, .no, "(3) Use of Leg Irons and Waist Chains.", [], (.fact "(3) Use of Leg Irons and Waist Chains."), .nonoperative, 20212⟩,
  -- Neither leg irons nor waist chains shall be used on an inmate who is pregnant or in post-partum recuperation, as determined by the treating physician.
  ⟨.duty, "Neither leg irons nor waist chains", .yes, .no, "be used on an inmate who is pregnant or in post-partum recuperation, as determined by the treating physician", [], (.fact "be used on an inmate who is pregnant or in post-partum recuperation, as determined by the treating physician"), .review, 20213⟩,
  -- (4) Extraordinary Circumstances. For the purposes of 103 CMR 924.17, extraordinary circumstances exist where a correction officer makes an individualized determination, with prior approval by a superintendent if practicable, that the inmate presents an immediate, serious threat of hurting herself or others, or that the inmate presents an immediate and credible risk of escape that cannot be reasonably contained through other methods.
  ⟨.ban, "Extraordinary Circumstances. For the purposes of 103 CMR 924.17, extraordinary circumstances exist with prior approval by a superintendent", (.both (.fact "where a correction officer makes an individualized determination") (.both (.fact "if practicable") (.fact "that the inmate presents an immediate, serious threat of hurting herself or others, or that the inmate presents an immediate and credible risk of escape that"))), .no, "be reasonably contained through other methods", [], (.fact "be reasonably contained through other methods"), .review, 20214⟩,
  -- Absent prior approval, immediate verbal notification of the application of restraints shall be made to a superintendent.
  ⟨.duty, "Absent prior approval, immediate verbal notification of the application of restraints", .yes, .no, "be made to a superintendent", [], (.fact "be made to a superintendent"), .review, 20215⟩,
  -- If an inmate is restrained, the restraints shall be the least restrictive available and the most reasonable under the circumstances, but in no case shall include leg or waist restraints.
  ⟨.construction, "the restraints", (.fact "If an inmate is restrained"), .no, "be the least restrictive available and the most reasonable under the circumstances, but in no case shall include leg or waist restraints", [], (.fact "be the least restrictive available and the most reasonable under the circumstances, but in no case shall include leg or waist restraints"), .review, 20216⟩,
  -- Any determination of extraordinary circumstances must be documented in writing in advance of the application of any restraint or, if not practicable, by the conclusion of the correction officer's shift.
  ⟨.duty, "Any determination of extraordinary circumstances", (.fact "if not practicable, by the conclusion of the correction officer's shift"), .no, "be documented in writing in advance of the application of any restraint or", [], (.fact "be documented in writing in advance of the application of any restraint or"), .review, 20217⟩
]
def art1377p1 : Array Rule := #[
  -- This written documentation shall include the reasons the officer determined extraordinary circumstances existed;
  ⟨.inclusion, "This written documentation", .yes, .no, "the reasons the officer determined extraordinary circumstances existed", [], (.fact "the reasons the officer determined extraordinary circumstances existed"), .review, 20218⟩,
  -- the kind of restraints used; and the reasons those restraints were considered the least restrictive available and the most reasonable under the circumstances.
  ⟨.statement, "", .yes, .no, "the kind of restraints used; and the reasons those restraints were considered the least restrictive available and the most reasonable under the circumstances.", [], (.fact "the kind of restraints used; and the reasons those restraints were considered the least restrictive available and the most reasonable under the circumstances."), .nonoperative, 20219⟩,
  -- REGULATORY AUTHORITY 103 CMR 924.00: M.G.L. c. 124, § (1), (c), (d) and (q);
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 924.00: M.G.L. c. 124, § (1), (c), (d) and (q);", [], (.fact "REGULATORY AUTHORITY 103 CMR 924.00: M.G.L. c. 124, § (1), (c), (d) and (q);"), .nonoperative, 20220⟩,
  -- c. 127, §§ 1A and 1B.
  ⟨.statement, "", .yes, .no, "c. 127, §§ 1A and 1B.", [], (.fact "c. 127, §§ 1A and 1B."), .nonoperative, 20221⟩
]
def art1377 : Article := ⟨1377,"103 CMR 924.17",(art1377p0 ++ art1377p1)⟩

-- 103 CMR 926.01 https://www.mass.gov/regulations/103-CMR-92600-county-correctional-facilities-special-management-inmates
def art1378p0 : Array Rule := #[
  -- (1) Written policy and procedure shall provide for the special management of inmates classified as administrative segregation, protective custody, or disciplinary detention status.
  ⟨.duty, "Written policy and procedure", .yes, .no, "provide for the special management of inmates classified as administrative segregation, protective custody, or disciplinary detention status", [], (.fact "provide for the special management of inmates classified as administrative segregation, protective custody, or disciplinary detention status"), .review, 20222⟩,
  -- Inmates requiring such special management may be confined in a separate housing unit from the general population or may be confined to their room within a general population housing unit.
  ⟨.permission, "Inmates requiring such special management", .yes, .no, "be confined in a separate housing unit from the general population or may be confined to their room within a general population housing unit", [], (.fact "be confined in a separate housing unit from the general population or may be confined to their room within a general population housing unit"), .review, 20223⟩,
  -- Regardless of where he/she is housed each special management inmate is entitled to receive the privileges and reviews discussed in 103 CMR 926.01 through 926.04.
  ⟨.right, "Regardless of", (.fact "where he/she is housed each special management inmate"), .no, "receive the privileges and reviews discussed in 103 CMR 926.01 through 926.04", [], (.fact "receive the privileges and reviews discussed in 103 CMR 926.01 through 926.04"), .review, 20224⟩,
  -- (2) Written policy and procedure shall govern the supervision of inmates within special management units, and shall provide requirements for the following:
  ⟨.duty, "Written policy and procedure", .yes, .no, "govern the supervision of inmates within special management units, and shall provide requirements for the following", [], (.both (.fact "govern the supervision of inmates within special management units,") (.fact "provide requirements for the following")), .review, 20225⟩,
  -- (a) the management of inmates to include inspections and reporting;
  ⟨.inclusion, "the management of inmates to", .yes, .no, "inspections and reporting", [], (.fact "inspections and reporting"), .review, 20226⟩,
  -- (b) the placement, review, and release process for special management inmates;
  ⟨.statement, "", .yes, .no, "(b) the placement, review, and release process for special management inmates;", [], (.fact "(b) the placement, review, and release process for special management inmates;"), .nonoperative, 20227⟩,
  -- and, (c) the programs and services offered to inmates in special management units.
  ⟨.statement, "", .yes, .no, "and, (c) the programs and services offered to inmates in special management units.", [], (.fact "and, (c) the programs and services offered to inmates in special management units."), .nonoperative, 20228⟩,
  -- 103 CMR 926.01 is not applicable to community release facilities.
  ⟨.scope, "103 CMR 926.01 is not", .yes, .no, "community release facilities", [], (.fact "community release facilities"), .review, 20229⟩
]
def art1378 : Article := ⟨1378,"103 CMR 926.01",art1378p0⟩

-- 103 CMR 926.02 https://www.mass.gov/regulations/103-CMR-92600-county-correctional-facilities-special-management-inmates
def art1379p0 : Array Rule := #[
  -- (1) Written policy and procedure shall govern the selection criteria, supervision and assignment of staff who work with special management inmates on a regular and daily basis.
  ⟨.duty, "Written policy and procedure", .yes, .no, "govern the selection criteria, supervision and assignment of staff who work with special management inmates on a regular and daily basis", [], (.fact "govern the selection criteria, supervision and assignment of staff who work with special management inmates on a regular and daily basis"), .review, 20230⟩,
  -- These shall include procedures to supervise and evaluate the on-the-job performance of all staff members who work with such inmates.
  ⟨.inclusion, "These", .yes, .no, "procedures to supervise and evaluate the on-the-job performance of all staff members who work with such inmates", [], (.fact "procedures to supervise and evaluate the on-the-job performance of all staff members who work with such inmates"), .review, 20231⟩,
  -- (2) Written policy and procedure shall require that special management inmates receive, at a minimum, the following staff visits:
  ⟨.duty, "Written policy and procedure", .yes, .no, "require that special management inmates receive, at a minimum, the following staff visits", [], (.fact "require that special management inmates receive, at a minimum, the following staff visits"), .review, 20232⟩,
  -- (a) daily from the chief custody officer or shift supervisor;
  ⟨.statement, "", .yes, .no, "(a) daily from the chief custody officer or shift supervisor;", [], (.fact "(a) daily from the chief custody officer or shift supervisor;"), .nonoperative, 20233⟩,
  -- (b) when requested from the program staff;
  ⟨.statement, "", .yes, .no, "(b) when requested from the program staff;", [], (.fact "(b) when requested from the program staff;"), .nonoperative, 20234⟩,
  -- and (c) daily from qualified health care personnel unless medical attention is needed more frequently.
  ⟨.statement, "", .yes, .no, "and (c) daily from qualified health care personnel unless medical attention is needed more frequently.", [], (.fact "and (c) daily from qualified health care personnel unless medical attention is needed more frequently."), .nonoperative, 20235⟩,
  -- (3) Written policy and procedure shall ensure that the presence of a health care provider in segregation is announced and recorded.
  ⟨.duty, "Written policy and procedure", .yes, .no, "ensure that the presence of a health care provider in segregation is announced and recorded", [], (.fact "ensure that the presence of a health care provider in segregation is announced and recorded"), .review, 20236⟩,
  -- (4) Written policy and procedure shall require that staff members in the Special Management Units maintain a permanent written log and shall record, at a minimum, the following information:
  ⟨.duty, "Written policy and procedure", .yes, .no, "require that staff members in the Special Management Units maintain a permanent written log and shall record, at a minimum, the following information", [], (.both (.fact "require that staff members in the Special Management Units maintain a permanent written log") (.fact "record, at a minimum, the following information")), .review, 20237⟩,
  -- (a) admission information of inmates in units including name, number, date, time, status, special medical/mental health problems or needs, and other relevant information;
  ⟨.statement, "", .yes, .no, "(a) admission information of inmates in units including name, number, date, time, status, special medical/mental health problems or needs, and other relevant information;", [], (.fact "(a) admission information of inmates in units including name, number, date, time, status, special medical/mental health problems or needs, and other relevant information;"), .nonoperative, 20238⟩,
  -- (b) all visits by officials who inspect the units or provide services to inmates;
  ⟨.statement, "", .yes, .no, "(b) all visits by officials who inspect the units or provide services to inmates;", [], (.fact "(b) all visits by officials who inspect the units or provide services to inmates;"), .nonoperative, 20239⟩,
  -- (c) all incidents and any unusual behavior or occurrences;
  ⟨.statement, "", .yes, .no, "(c) all incidents and any unusual behavior or occurrences;", [], (.fact "(c) all incidents and any unusual behavior or occurrences;"), .nonoperative, 20240⟩,
  -- (d) shift activities; and, (e) releases of inmates.
  ⟨.statement, "", .yes, .no, "(d) shift activities; and, (e) releases of inmates.", [], (.fact "(d) shift activities; and, (e) releases of inmates."), .nonoperative, 20241⟩,
  -- (5) Written policy and procedure shall govern the removal of an item or activity from an inmate in the unit.
  ⟨.duty, "Written policy and procedure", .yes, .no, "govern the removal of an item or activity from an inmate in the unit", [], (.fact "govern the removal of an item or activity from an inmate in the unit"), .review, 20242⟩,
  -- Such policy or procedure shall require that:
  ⟨.duty, "Such policy or procedure", .yes, .no, "require that", [], (.fact "require that"), .review, 20243⟩,
  -- (a) no item or activity be withheld longer than is necessary to ensure the inmate's safety and the well-being of the staff and other inmates;
  ⟨.statement, "", .yes, .no, "(a) no item or activity be withheld longer than is necessary to ensure the inmate's safety and the well-being of the staff and other inmates;", [], (.fact "(a) no item or activity be withheld longer than is necessary to ensure the inmate's safety and the well-being of the staff and other inmates;"), .nonoperative, 20244⟩,
  -- (b) an inmate shall not be deprived of an item or activity for the purpose of punishment, except in accordance with 103 CMR 943.00;
  ⟨.ban, "an inmate", .yes, (.fact "except in accordance with 103 CMR 943.00"), "be deprived of an item or activity for the purpose of punishment", [], (.fact "be deprived of an item or activity for the purpose of punishment"), .review, 20245⟩,
  -- and, (c) if circumstances warrant the removal of all of an inmate's personal items, approval for this action shall be obtained in advance from the Facility Administrator or designee, or by medical staff, unless there is imminent danger that an inmate will induce self injury.
  ⟨.duty, "and, (c) approval for this action", (.fact "if circumstances warrant the removal of all of an inmate's personal items"), (.fact "unless there is imminent danger that an inmate will induce self injury"), "be obtained in advance from the Facility Administrator or designee, or by medical staff", [], (.fact "be obtained in advance from the Facility Administrator or designee, or by medical staff"), .review, 20246⟩,
  -- (6) Written policy and procedure shall require that whenever an inmate in the special management unit is not allowed privilege(s) other than what is usually authorized, the supervising staff shall complete a report of the action and forward it to the facility administrator or designee.
  ⟨.duty, "Written policy and procedure", (.fact "whenever an inmate in the special management unit is not allowed privilege(s) other than what is usually authorized, the supervising staff shall complete a report of the action and forward it to the facility administrator or designee"), .no, "require that", [], (.fact "require that"), .review, 20247⟩,
  -- The written report shall include, but not be limited to, the following:
  ⟨.inclusion, "The written report", .yes, .no, "but not be limited to, the following", [], (.fact "but not be limited to, the following"), .review, 20248⟩,
  -- (a) inmate's name and number; (b) the privilege(s) not allowed;
  ⟨.statement, "", .yes, .no, "(a) inmate's name and number; (b) the privilege(s) not allowed;", [], (.fact "(a) inmate's name and number; (b) the privilege(s) not allowed;"), .nonoperative, 20249⟩,
  -- (c) date and time of incident or removal;
  ⟨.statement, "", .yes, .no, "(c) date and time of incident or removal;", [], (.fact "(c) date and time of incident or removal;"), .nonoperative, 20250⟩,
  -- and, (d) the reasons for the action.
  ⟨.statement, "", .yes, .no, "and, (d) the reasons for the action.", [], (.fact "and, (d) the reasons for the action."), .nonoperative, 20251⟩
]
def art1379 : Article := ⟨1379,"103 CMR 926.02",art1379p0⟩

-- 103 CMR 926.03 https://www.mass.gov/regulations/103-CMR-92600-county-correctional-facilities-special-management-inmates
def art1380p0 : Array Rule := #[
  -- When necessaryto protect an inmate or others, the Sheriff/facility administrator, or designee, may place an inmate in a special management unit.
  ⟨.permission, "the Sheriff/facility administrator, or designee", (.fact "When necessaryto protect an inmate or others"), .no, "place an inmate in a special management unit", [], (.fact "place an inmate in a special management unit"), .review, 20252⟩,
  -- (1) This action shall be reviewed within three working days by the classification, disciplinary, or other appropriate authority depending on the type of segregation ordered.
  ⟨.duty, "This action", .yes, .no, "be reviewed within three working days by the classification, disciplinary, or other appropriate authority depending on the type of segregation ordered", [⟨"within three working days",.le,3,1,"working day"⟩], (.fact "be reviewed within three working days by the classification, disciplinary, or other appropriate authority depending on the type of segregation ordered"), .review, 20253⟩,
  -- (2) Written policy and procedure shall specify that an inmate may be placed in disciplinary detention for a rule violation only after a hearing pursuant to 103 CMR 943.09(2).
  ⟨.duty, "Written policy and procedure", .yes, .no, "specify that an inmate may be placed in disciplinary detention for a rule violation only after a hearing pursuant to 103 CMR 943.09(2)", [], (.fact "specify that an inmate may be placed in disciplinary detention for a rule violation only after a hearing pursuant to 103 CMR 943.09(2)"), .review, 20254⟩,
  -- (3) Written policy and procedure shall provide that an inmate be placed in segregation for the purpose of protective custody only when there is documentation that protective custody is warranted and no reasonable alternatives are available.
  ⟨.duty, "Written policy and procedure", (.fact "when there is documentation that protective custody is warranted and no reasonable alternatives are available"), .no, "provide that an inmate be placed in segregation for the purpose of protective custody only", [], (.fact "provide that an inmate be placed in segregation for the purpose of protective custody only"), .review, 20255⟩,
  -- (4) Written policy and procedure provide that the status of inmates in administrative segregation and protective custody are reviewed by the appropriate committee every seven days for the first two months and at least every 30 days thereafter.
  ⟨.statement, "", .yes, .no, "(4) Written policy and procedure provide that the status of inmates in administrative segregation and protective custody are reviewed by the appropriate committee every seven days for the first two months and at least every 30 days thereafter.", [], (.fact "(4) Written policy and procedure provide that the status of inmates in administrative segregation and protective custody are reviewed by the appropriate committee every seven days for the first two months and at least every 30 days thereafter."), .nonoperative, 20256⟩,
  -- (5) If special management status for administrative segregation or protective custody continues beyond 30 days, written policy and procedure shall provide that an inmate be seen by a qualified mental health care person for assessment, with a written report of the findings forwarded to the Facility Administrator.
  ⟨.duty, "written policy and procedure", (.fact "If special management status for administrative segregation or protective custody continues beyond 30 days"), .no, "provide that an inmate be seen by a qualified mental health care person for assessment, with a written report of the findings forwarded to the Facility Administrator", [], (.fact "provide that an inmate be seen by a qualified mental health care person for assessment, with a written report of the findings forwarded to the Facility Administrator"), .review, 20257⟩,
  -- If such status continues, a psychological assessment shall be provided every three months thereafter.
  ⟨.duty, "a psychological assessment", (.fact "If such status continues"), .no, "be provided every three months thereafter", [], (.fact "be provided every three months thereafter"), .review, 20258⟩,
  -- (6) Written policy and procedure shall specify the review process utilized by the appropriate committee to release an inmate from administrative segregation or protective custody status.
  ⟨.duty, "Written policy and procedure", .yes, .no, "specify the review process utilized by the appropriate committee to release an inmate from administrative segregation or protective custody status", [], (.fact "specify the review process utilized by the appropriate committee to release an inmate from administrative segregation or protective custody status"), .review, 20259⟩
]
def art1380 : Article := ⟨1380,"103 CMR 926.03",art1380p0⟩

-- 103 CMR 926.04 https://www.mass.gov/regulations/103-CMR-92600-county-correctional-facilities-special-management-inmates
def art1381p0 : Array Rule := #[
  -- (1) Written policy and procedure shall require that inmates in Special Management Units are provided, at a minimum, the following:
  ⟨.duty, "Written policy and procedure", .yes, .no, "require that inmates in Special Management Units are provided, at a minimum, the following", [], (.fact "require that inmates in Special Management Units are provided, at a minimum, the following"), .review, 20260⟩,
  -- (a) opportunity to shave and shower at least three times per week;
  ⟨.statement, "", .yes, .no, "(a) opportunity to shave and shower at least three times per week;", [], (.fact "(a) opportunity to shave and shower at least three times per week;"), .nonoperative, 20261⟩,
  -- (b) barbering and hair care services on the same basis as general population inmates;
  ⟨.statement, "", .yes, .no, "(b) barbering and hair care services on the same basis as general population inmates;", [], (.fact "(b) barbering and hair care services on the same basis as general population inmates;"), .nonoperative, 20262⟩,
  -- (c) issue and exchange of clothing, bedding, linens and towels at least weekly or the laundering of the same at least weekly;
  ⟨.statement, "", .yes, .no, "(c) issue and exchange of clothing, bedding, linens and towels at least weekly or the laundering of the same at least weekly;", [], (.fact "(c) issue and exchange of clothing, bedding, linens and towels at least weekly or the laundering of the same at least weekly;"), .nonoperative, 20263⟩,
  -- (d) prescribed medication which shall be maintained and logged appropriately;
  ⟨.duty, "prescribed medication", (.fact "which"), .no, "be maintained and logged appropriately", [], (.fact "be maintained and logged appropriately"), .review, 20264⟩,
  -- and, (e) access to basic personal items for use in their cells, unless there is imminent danger that an inmate or other inmate(s) may destroy an item or induce self-injury.
  ⟨.permission, "and, (e) access to basic personal items for use in their cells", .yes, (.fact "unless there is imminent danger that an inmate or other inmate(s)"), "destroy an item or induce self-injury", [], (.fact "destroy an item or induce self-injury"), .review, 20265⟩,
  -- (2) Written policy and procedure shall require that inmates in special management status receive the same meals as those served to the general population, or a meal representative of the food served on the main serving line.
  ⟨.duty, "Written policy and procedure", .yes, .no, "require that inmates in special management status receive the same meals as those served to the general population, or a meal representative of the food served on the main serving line", [], (.fact "require that inmates in special management status receive the same meals as those served to the general population, or a meal representative of the food served on the main serving line"), .review, 20266⟩,
  -- If an inmate utilizes food or serving utensils in a way that may be hazardous to himself or others, alternative meal service may be required.
  ⟨.permission, "", (.fact "If an inmate utilizes food or serving utensils in a way that"), .no, "be hazardous to himself or others, alternative meal service may be required", [], (.fact "be hazardous to himself or others, alternative meal service may be required"), .review, 20267⟩,
  -- Alternative meal service shall be on an individual basis, be based upon health or safety considerations only, meet basic nutritional requirements, and occur with the written approval of the Sheriff/facility administrator or designee and responsible health authority.
  ⟨.duty, "Alternative meal service", (.fact "upon health or safety considerations only, meet basic nutritional requirements, and occur with the written approval of the Sheriff/facility administrator or designee and responsible health authority"), .no, "be on an individual basis, be based", [], (.fact "be on an individual basis, be based"), .review, 20268⟩,
  -- The substitution shall not exceed seven days.
  ⟨.ban, "The substitution", .yes, .no, "exceed seven days", [⟨"shall not exceed seven days",.le,7,1,"day"⟩], (.fact "exceed seven days"), .draft, 20269⟩,
  -- (3) Written policy and procedure shall provide that inmates in segregation receive the following communication opportunities:
  ⟨.duty, "Written policy and procedure", .yes, .no, "provide that inmates in segregation receive the following communication opportunities", [], (.fact "provide that inmates in segregation receive the following communication opportunities"), .review, 20270⟩,
  -- (a) the same provisions for the writing and receipt of letters available to the general inmate population;
  ⟨.statement, "", .yes, .no, "(a) the same provisions for the writing and receipt of letters available to the general inmate population;", [], (.fact "(a) the same provisions for the writing and receipt of letters available to the general inmate population;"), .nonoperative, 20271⟩,
  -- (b) for inmates in disciplinary detention, limited telephone and visiting privileges to calls related specifically to access to judicial process and family emergencies as determined by the Sheriff/facility administrator or designee;
  ⟨.statement, "", .yes, .no, "(b) for inmates in disciplinary detention, limited telephone and visiting privileges to calls related specifically to access to judicial process and family emergencies as determined by the Sheriff/facility administrator or designee;", [], (.fact "(b) for inmates in disciplinary detention, limited telephone and visiting privileges to calls related specifically to access to judicial process and family emergencies as determined by the Sheriff/facility administrator or designee;"), .nonoperative, 20272⟩,
  -- and, (c) administrative segregation and protective custody inmates shall have the same provisions for visiting and telephones as available to the general population, unless substantial reason exists for withholding such privileges as determined by the Sheriff/facility administrator or designee.
  ⟨.duty, "and, (c) administrative segregation and protective custody inmates", .yes, (.fact "unless substantial reason exists for withholding such privileges as determined by the Sheriff/facility administrator or designee"), "have the same provisions for visiting and telephones as available to the general population", [], (.fact "have the same provisions for visiting and telephones as available to the general population"), .review, 20273⟩,
  -- Substantial reason shall include a threat to life, property, self, staff or other inmates, or to the security and order of the facility.
  ⟨.inclusion, "Substantial reason", .yes, .no, "a threat to life, property, self, staff or other inmates, or to the security and order of the facility", [], (.fact "a threat to life, property, self, staff or other inmates, or to the security and order of the facility"), .review, 20274⟩,
  -- (4) Written policy and procedure shall provide that all inmates within special management units shall have reasonable access to legal material and reading material.
  ⟨.duty, "Written policy and procedure", .yes, .no, "provide that all inmates within special management units shall have reasonable access to legal material and reading material", [], (.fact "provide that all inmates within special management units shall have reasonable access to legal material and reading material"), .review, 20275⟩,
  -- (5) Written policy and procedure shall provide that all inmates within special management units receive a minimum of one hour a day, five days a week, of exercise outside their cells, unless security or safety considerations dictate otherwise.
  ⟨.duty, "Written policy and procedure", .yes, (.fact "unless security or safety considerations dictate otherwise"), "provide that all inmates within special management units receive a minimum of one hour a day, five days a week, of exercise outside their cells", [], (.fact "provide that all inmates within special management units receive a minimum of one hour a day, five days a week, of exercise outside their cells"), .review, 20276⟩,
  -- When weather permits, this shall include outdoor exercise.
  ⟨.inclusion, "this", (.fact "When weather permits"), .no, "outdoor exercise", [], (.fact "outdoor exercise"), .draft, 20277⟩,
  -- (6) Written policy and procedure shall provide that, consistent with the safety and security of the county correctional facility, inmates in administrative segregation and protective custody have access to, at a minimum, the following facility programs and services:
  ⟨.duty, "Written policy and procedure", .yes, .no, "provide that, consistent with the safety and security of the county correctional facility, inmates in administrative segregation and protective custody have access to, at a minimum, the following facility programs and services", [], (.fact "provide that, consistent with the safety and security of the county correctional facility, inmates in administrative segregation and protective custody have access to, at a minimum, the following facility programs and services"), .review, 20278⟩,
  -- (a) education programs; (b) commissary or canteen services;
  ⟨.statement, "", .yes, .no, "(a) education programs; (b) commissary or canteen services;", [], (.fact "(a) education programs; (b) commissary or canteen services;"), .nonoperative, 20279⟩,
  -- (c) library services; (d) social services or caseworker;
  ⟨.statement, "", .yes, .no, "(c) library services; (d) social services or caseworker;", [], (.fact "(c) library services; (d) social services or caseworker;"), .nonoperative, 20280⟩,
  -- (e) counseling; (f) religious guidance;
  ⟨.statement, "", .yes, .no, "(e) counseling; (f) religious guidance;", [], (.fact "(e) counseling; (f) religious guidance;"), .nonoperative, 20281⟩,
  -- and, (g) recreational programs. REGULATORY AUTHORITY 103 CMR 926.00: M.G.L. c. 124, § (1), (c), (d) and (q);
  ⟨.statement, "", .yes, .no, "and, (g) recreational programs. REGULATORY AUTHORITY 103 CMR 926.00: M.G.L. c. 124, § (1), (c), (d) and (q);", [], (.fact "and, (g) recreational programs. REGULATORY AUTHORITY 103 CMR 926.00: M.G.L. c. 124, § (1), (c), (d) and (q);"), .nonoperative, 20282⟩,
  -- c. 127, §§ 1A and 1B.
  ⟨.statement, "", .yes, .no, "c. 127, §§ 1A and 1B.", [], (.fact "c. 127, §§ 1A and 1B."), .nonoperative, 20283⟩
]
def art1381 : Article := ⟨1381,"103 CMR 926.04",art1381p0⟩

-- 103 CMR 928.01 https://www.mass.gov/regulations/103-CMR-92800-county-correctional-facilities-food-services
def art1382p0 : Array Rule := #[
  -- (1) Written policy and procedure shall require that all food service facilities, personnel and equipment comply with safety standards and regulations contained in 105 CMR 590.000: State Sanitary Code Article X - Minimum Sanitation Standards for Food Establishments and 105 CMR 451.000: Minimum Health and Sanitation Regulations of the Department of Public Health.
  ⟨.duty, "Written policy and procedure", .yes, .no, "require that all food service facilities, personnel and equipment comply with safety standards and regulations contained in 105 CMR 590.000: State Sanitary Code Article X - Minimum Sanitation Standards for Food Establishments and 105 CMR 451.000: Minimum Health and Sanitation Regulations of the Department of Public Health", [], (.fact "require that all food service facilities, personnel and equipment comply with safety standards and regulations contained in 105 CMR 590.000: State Sanitary Code Article X - Minimum Sanitation Standards for Food Establishments and 105 CMR 451.000: Minimum Health and Sanitation Regulations of the Department of Public Health"), .review, 20284⟩,
  -- (2) Written policy and procedure shall require that when the facility's food services are provided by an outside agency or individual, the facility shall obtain annual written verification that said provider complies with the Department of Public Health Regulations regarding food service.
  ⟨.duty, "Written policy and procedure", (.fact "when the facility's food services are provided by an outside agency or individual, the facility shall obtain annual written verification that said provider complies with the Department of Public Health Regulations regarding food service"), .no, "require that", [], (.fact "require that"), .review, 20285⟩
]
def art1382 : Article := ⟨1382,"103 CMR 928.01",art1382p0⟩

-- 103 CMR 928.02 https://www.mass.gov/regulations/103-CMR-92800-county-correctional-facilities-food-services
def art1383p0 : Array Rule := #[
  -- The Sheriff/facility administrator shall designate a staff member experienced in food service management to be responsible for food service management and operations.
  ⟨.duty, "The Sheriff/facility administrator", .yes, .no, "designate a staff member experienced in food service management to be responsible for food service management and operations", [], (.fact "designate a staff member experienced in food service management to be responsible for food service management and operations"), .review, 20286⟩,
  -- 103 CMR 928.02 does not apply to community release facilities or to facilities that have contracted with outside vendors.
  ⟨.exceptionRule, "103 CMR 928.02", .yes, .no, "community release facilities or to facilities that have contracted with outside vendors", [], (.fact "community release facilities or to facilities that have contracted with outside vendors"), .review, 20287⟩
]
def art1383 : Article := ⟨1383,"103 CMR 928.02",art1383p0⟩

-- 103 CMR 928.03 https://www.mass.gov/regulations/103-CMR-92800-county-correctional-facilities-food-services
def art1384p0 : Array Rule := #[
  -- Written policy and procedure shall provide for adequate health protection for all inmates and staff in the facility and inmates and other persons working in food service.
  ⟨.duty, "Written policy and procedure", .yes, .no, "provide for adequate health protection for all inmates and staff in the facility and inmates and other persons working in food service", [], (.fact "provide for adequate health protection for all inmates and staff in the facility and inmates and other persons working in food service"), .review, 20288⟩,
  -- Such health protection shall include:
  ⟨.inclusion, "Such health protection", .yes, .no, "Such health protection shall include:", [], (.fact "Such health protection shall include:"), .review, 20289⟩,
  -- (1) Prior to job assignment, all food service workers receive a medical examination, to ensure freedom from diarrhea, skin infections, acute respiratory infections, or any diseases or other illnesses transmissible through food, water or utensils.
  ⟨.statement, "", .yes, .no, "(1) Prior to job assignment, all food service workers receive a medical examination, to ensure freedom from diarrhea, skin infections, acute respiratory infections, or any diseases or other illnesses transmissible through food, water or utensils.", [], (.fact "(1) Prior to job assignment, all food service workers receive a medical examination, to ensure freedom from diarrhea, skin infections, acute respiratory infections, or any diseases or other illnesses transmissible through food, water or utensils."), .nonoperative, 20290⟩,
  -- Every food service worker shall have a medical examination prior to returning to work after a substantial illness;
  ⟨.duty, "Every food service worker", .yes, .no, "have a medical examination prior to returning to work after a substantial illness", [], (.fact "have a medical examination prior to returning to work after a substantial illness"), .review, 20291⟩,
  -- and (2) All food service workers shall maintain a high degree of personal cleanliness, wear clean outer garments while working and wash their hands upon reporting to duty and after using the toilet facilities.
  ⟨.duty, "and (2) All food service workers", (.fact "upon reporting to duty and after using the toilet facilities"), .no, "maintain a high degree of personal cleanliness, wear clean outer garments while working and wash their hands", [], (.fact "maintain a high degree of personal cleanliness, wear clean outer garments while working and wash their hands"), .review, 20292⟩
]
def art1384 : Article := ⟨1384,"103 CMR 928.03",art1384p0⟩

-- 103 CMR 928.04 https://www.mass.gov/regulations/103-CMR-92800-county-correctional-facilities-food-services
def art1385p0 : Array Rule := #[
  -- Documentation shall be provided that the county correctional facility's system of dietary allowance is reviewed at least annually by a registered dietician, or physician, to ensure compliance with nationally recommended food allowances.
  ⟨.duty, "Documentation", (.fact "provided that the county correctional facility's system of dietary allowance is reviewed at least annually by a registered dietician, or physician, to ensure compliance with nationally recommended food allowances"), .no, "be", [], (.fact "be"), .review, 20293⟩
]
def art1385 : Article := ⟨1385,"103 CMR 928.04",art1385p0⟩

-- 103 CMR 928.05 https://www.mass.gov/regulations/103-CMR-92800-county-correctional-facilities-food-services
def art1386p0 : Array Rule := #[
  -- Written policy and procedure shall govern medical and dental diets prescribed by appropriate medical and dental personnel.
  ⟨.duty, "Written policy and procedure", .yes, .no, "govern medical and dental diets prescribed by appropriate medical and dental personnel", [], (.fact "govern medical and dental diets prescribed by appropriate medical and dental personnel"), .review, 20294⟩,
  -- There shall be provisions for such diets to be reviewed and rewritten when necessary.
  ⟨.duty, "There", (.fact "when necessary"), .no, "be provisions for such diets to be reviewed and rewritten", [], (.fact "be provisions for such diets to be reviewed and rewritten"), .review, 20295⟩
]
def art1386 : Article := ⟨1386,"103 CMR 928.05",art1386p0⟩

-- 103 CMR 928.06 https://www.mass.gov/regulations/103-CMR-92800-county-correctional-facilities-food-services
def art1387p0 : Array Rule := #[
  -- Written policy and procedure shall provide for religious diets for those inmates whose religious beliefs require the adherence to religious dietary laws which must be pre-approved by a certified clergy of appropriate religious belief.
  ⟨.duty, "Written policy and procedure", .yes, .no, "provide for religious diets for those inmates whose religious beliefs require the adherence to religious dietary laws which must be pre-approved by a certified clergy of appropriate religious belief", [], (.fact "provide for religious diets for those inmates whose religious beliefs require the adherence to religious dietary laws which must be pre-approved by a certified clergy of appropriate religious belief"), .review, 20296⟩
]
def art1387 : Article := ⟨1387,"103 CMR 928.06",art1387p0⟩

-- 103 CMR 928.07 https://www.mass.gov/regulations/103-CMR-92800-county-correctional-facilities-food-services
def art1388p0 : Array Rule := #[
  -- (1) All menus, including special diets, shall be planned, dated, and available for review at least one week in advance;
  ⟨.duty, "All menus, including special diets", .yes, .no, "be planned, dated, and available for review at least one week in advance", [⟨"at least one week",.ge,1,1,"week"⟩], (.fact "be planned, dated, and available for review at least one week in advance"), .review, 20297⟩,
  -- notations are made of any substitutions in the meals actually served, and shall be of equal nutritional value.
  ⟨.duty, "notations are made of any substitutions in the meals actually served, and", .yes, .no, "be of equal nutritional value", [], (.fact "be of equal nutritional value"), .review, 20298⟩,
  -- (2) The facility shall provide for menu evaluations which are conducted quarterly by facility food service supervisory staff who shall verify adherence to the nationally recommended basic daily servings.
  ⟨.duty, "The facility", .yes, .no, "provide for menu evaluations which are conducted quarterly by facility food service supervisory staff who shall verify adherence to the nationally recommended basic daily servings", [], (.fact "provide for menu evaluations which are conducted quarterly by facility food service supervisory staff who shall verify adherence to the nationally recommended basic daily servings"), .review, 20299⟩
]
def art1388 : Article := ⟨1388,"103 CMR 928.07",art1388p0⟩

-- 103 CMR 928.08 https://www.mass.gov/regulations/103-CMR-92800-county-correctional-facilities-food-services
def art1389p0 : Array Rule := #[
  -- (1) All food preparation shall be under the supervision of qualified food service personnel following a prepared menu in which the following are considered: flavor, texture, temperature, appearance, and palatability.
  ⟨.duty, "All food preparation", .yes, .no, "be under the supervision of qualified food service personnel following a prepared menu in which the following are considered: flavor, texture, temperature, appearance, and palatability", [], (.fact "be under the supervision of qualified food service personnel following a prepared menu in which the following are considered: flavor, texture, temperature, appearance, and palatability"), .review, 20300⟩,
  -- (2) All food products that are grown or produced on the grounds of the county correctional facility shall be inspected and approved by qualified food service personnel for all small garden operations, and an appropriate governmental agency for larger agricultural or dairy operations.
  ⟨.duty, "All food products", (.fact "that are grown or produced on the grounds of the county correctional facility"), .no, "be inspected and approved by qualified food service personnel for all small garden operations, and an appropriate governmental agency for larger agricultural or dairy operations", [], (.fact "be inspected and approved by qualified food service personnel for all small garden operations, and an appropriate governmental agency for larger agricultural or dairy operations"), .review, 20301⟩,
  -- The distribution of the above products to the kitchen shall be in a timely fashion, in order to guarantee freshness and condition for optimum food service.
  ⟨.duty, "The distribution of the above products to the kitchen", .yes, .no, "be in a timely fashion, in order to guarantee freshness and condition for optimum food service", [], (.fact "be in a timely fashion, in order to guarantee freshness and condition for optimum food service"), .review, 20302⟩,
  -- (3) All food, milk and other dairy products purchased, stored and prepared shall conform with the standards outlined in the Department of Public Health Regulation, 105 CMR 590.000.
  ⟨.duty, "All food, milk and other dairy products purchased, stored and prepared", .yes, .no, "conform with the standards outlined in the Department of Public Health Regulation, 105 CMR 590.000", [], (.fact "conform with the standards outlined in the Department of Public Health Regulation, 105 CMR 590.000"), .review, 20303⟩
]
def art1389 : Article := ⟨1389,"103 CMR 928.08",art1389p0⟩

-- 103 CMR 928.09 https://www.mass.gov/regulations/103-CMR-92800-county-correctional-facilities-food-services
def art1390p0 : Array Rule := #[
  -- Written policy and procedure shall govern the serving of food, to include, but not be limited to, the following:
  ⟨.duty, "Written policy and procedure", .yes, .no, "govern the serving of food, to include, but not be limited to, the following", [], (.fact "govern the serving of food, to include, but not be limited to, the following"), .review, 20304⟩,
  -- (1) Meals shall be served under the direct supervision of staff to provide conditions that minimize regimentation and avoid favoritism and improper handling of food and waste;
  ⟨.duty, "Meals", .yes, .no, "be served under the direct supervision of staff to provide conditions that minimize regimentation and avoid favoritism and improper handling of food and waste", [], (.fact "be served under the direct supervision of staff to provide conditions that minimize regimentation and avoid favoritism and improper handling of food and waste"), .review, 20305⟩,
  -- (2) All meals shall normally be served in a group dining setting and only be served in cells when necessitated by safety and security;
  ⟨.duty, "All meals", (.fact "when necessitated by safety and security"), .no, "normally be served in a group dining setting and only be served in cells", [], (.fact "normally be served in a group dining setting and only be served in cells"), .review, 20306⟩,
  -- (3) At least three meals shall be provided at regular meal times during a 24 hour period with no more than 14 hours between the evening meal and breakfast.
  ⟨.duty, "At least three meals", .yes, .no, "be provided at regular meal times during a 24 hour period with no more than 14 hours between the evening meal and breakfast", [⟨"no more than 14 hours",.le,14,1,"hour"⟩], (.fact "be provided at regular meal times during a 24 hour period with no more than 14 hours between the evening meal and breakfast"), .review, 20307⟩,
  -- Two of the three meals shall be hot meals, with variations allowed on weekends or holidays or during hot summer weather, provided that the basic nutritional goals are met;
  ⟨.duty, "Two of the three meals", (.fact "provided that the basic nutritional goals are met"), .no, "be hot meals, with variations allowed on weekends or holidays or during hot summer weather", [], (.fact "be hot meals, with variations allowed on weekends or holidays or during hot summer weather"), .review, 20308⟩,
  -- (4) Accurate counts and records shall be maintained on all meals served;
  ⟨.duty, "Accurate counts and records", .yes, .no, "be maintained on all meals served", [], (.fact "be maintained on all meals served"), .review, 20309⟩,
  -- and, (5) Written policy shall preclude the use of food as a disciplinary measure.
  ⟨.duty, "and, (5) Written policy", .yes, .no, "preclude the use of food as a disciplinary measure", [], (.fact "preclude the use of food as a disciplinary measure"), .review, 20310⟩
]
def art1390 : Article := ⟨1390,"103 CMR 928.09",art1390p0⟩

-- 103 CMR 928.10 https://www.mass.gov/regulations/103-CMR-92800-county-correctional-facilities-food-services
def art1391p0 : Array Rule := #[
  -- Suitable storage facilities which are sanitary and well maintained shall be available, so that:
  ⟨.duty, "Suitable storage facilities", (.fact "which are sanitary and well maintained"), .no, "be available, so that", [], (.fact "be available, so that"), .review, 20311⟩,
  -- (1) Shelf goods can be stored at room temperature of 45° to 80°F;
  ⟨.statement, "", .yes, .no, "(1) Shelf goods can be stored at room temperature of 45° to 80°F;", [], (.fact "(1) Shelf goods can be stored at room temperature of 45° to 80°F;"), .nonoperative, 20312⟩,
  -- (2) Refrigerated foods are maintained at 45°F or below;
  ⟨.statement, "", .yes, .no, "(2) Refrigerated foods are maintained at 45°F or below;", [], (.fact "(2) Refrigerated foods are maintained at 45°F or below;"), .nonoperative, 20313⟩,
  -- and, (3) Freezer temperature foods are at 0°F or below.
  ⟨.statement, "", .yes, .no, "and, (3) Freezer temperature foods are at 0°F or below.", [], (.fact "and, (3) Freezer temperature foods are at 0°F or below."), .nonoperative, 20314⟩,
  -- (4) Written policy and procedure shall be provided to stipulate what foods may be stored in inmates' rooms and that the storage of perishables in the rooms is prohibited.
  ⟨.duty, "Written policy and procedure", .yes, .no, "be provided to stipulate what foods may be stored in inmates' rooms and that the storage of perishables in the rooms is prohibited", [], (.fact "be provided to stipulate what foods may be stored in inmates' rooms and that the storage of perishables in the rooms is prohibited"), .review, 20315⟩
]
def art1391 : Article := ⟨1391,"103 CMR 928.10",art1391p0⟩

-- 103 CMR 928.11 https://www.mass.gov/regulations/103-CMR-92800-county-correctional-facilities-food-services
def art1392p0 : Array Rule := #[
  -- (1) The county correctional facility shall ensure that all equipment, utensils, and surfaces for food preparation are smooth, easily cleanable and durable and kept in such repair as to be readily maintained in a clean and sanitary condition.
  ⟨.duty, "The county correctional facility", .yes, .no, "ensure that all equipment, utensils, and surfaces for food preparation are smooth, easily cleanable and durable and kept in such repair as to be readily maintained in a clean and sanitary condition", [], (.fact "ensure that all equipment, utensils, and surfaces for food preparation are smooth, easily cleanable and durable and kept in such repair as to be readily maintained in a clean and sanitary condition"), .review, 20316⟩,
  -- (2) The county correctional facility shall provide a written plan for the maintenance of the food services area and equipment.
  ⟨.duty, "The county correctional facility", .yes, .no, "provide a written plan for the maintenance of the food services area and equipment", [], (.fact "provide a written plan for the maintenance of the food services area and equipment"), .review, 20317⟩,
  -- (3) The county correctional facility shall conform to the manual washing procedures or the proper operation of dishwashing machines as outlined in the regulations found in Department of Public Health Regulations 105 CMR 590.000.
  ⟨.duty, "The county correctional facility", .yes, .no, "conform to the manual washing procedures or the proper operation of dishwashing machines as outlined in the regulations found in Department of Public Health Regulations 105 CMR 590.000", [], (.fact "conform to the manual washing procedures or the proper operation of dishwashing machines as outlined in the regulations found in Department of Public Health Regulations 105 CMR 590.000"), .review, 20318⟩,
  -- (4) The county correctional facility shall ensure that all garbage and rubbish in the kitchen is disposed of with sufficient frequency, at least daily, in accordance with 105 CMR 590.000.
  ⟨.duty, "The county correctional facility", .yes, .no, "ensure that all garbage and rubbish in the kitchen is disposed of with sufficient frequency, at least daily, in accordance with 105 CMR 590.000", [], (.fact "ensure that all garbage and rubbish in the kitchen is disposed of with sufficient frequency, at least daily, in accordance with 105 CMR 590.000"), .review, 20319⟩,
  -- (5) Toilet and wash basin facilities shall be available to food service personnel, inmates and staff in the vicinity of the food preparation area.
  ⟨.duty, "Toilet and wash basin facilities", .yes, .no, "be available to food service personnel, inmates and staff in the vicinity of the food preparation area", [], (.fact "be available to food service personnel, inmates and staff in the vicinity of the food preparation area"), .review, 20320⟩,
  -- Each such facility shall contain a proper sign regarding handwashing before returning to work.
  ⟨.duty, "Each such facility", .yes, .no, "contain a proper sign regarding handwashing before returning to work", [], (.fact "contain a proper sign regarding handwashing before returning to work"), .draft, 20321⟩,
  -- (6) The county correctional facility shall ensure that:
  ⟨.duty, "The county correctional facility", .yes, .no, "ensure that", [], (.fact "ensure that"), .review, 20322⟩,
  -- (a) poisonous and toxic material used to maintain the food service department are properly identified and used only in a proper manner and under such conditions that shall not contaminate food or constitute a hazard to employees and inmates;
  ⟨.ban, "poisonous and toxic material used to maintain the food service department are properly identified and used only in a proper manner and under such conditions", (.fact "that"), .no, "contaminate food or constitute a hazard to employees and inmates", [], (.fact "contaminate food or constitute a hazard to employees and inmates"), .review, 20323⟩,
  -- (b) poisonous and toxic material used to maintain the food service department are stored in locked cabinets outside the food service area which are used for no other purpose;
  ⟨.statement, "", .yes, .no, "(b) poisonous and toxic material used to maintain the food service department are stored in locked cabinets outside the food service area which are used for no other purpose;", [], (.fact "(b) poisonous and toxic material used to maintain the food service department are stored in locked cabinets outside the food service area which are used for no other purpose;"), .nonoperative, 20324⟩,
  -- and, (c) cleaning compounds are not to be stored in the same cabinet or area as insecticides or rodenticides.
  ⟨.statement, "", .yes, .no, "and, (c) cleaning compounds are not to be stored in the same cabinet or area as insecticides or rodenticides.", [], (.fact "and, (c) cleaning compounds are not to be stored in the same cabinet or area as insecticides or rodenticides."), .nonoperative, 20325⟩
]
def art1392 : Article := ⟨1392,"103 CMR 928.11",art1392p0⟩

-- 103 CMR 928.12 https://www.mass.gov/regulations/103-CMR-92800-county-correctional-facilities-food-services
def art1393p0 : Array Rule := #[
  -- Written policy and procedure shall require documentation of the following inspections:
  ⟨.duty, "Written policy and procedure", .yes, .no, "require documentation of the following inspections", [], (.fact "require documentation of the following inspections"), .review, 20326⟩,
  -- (1) Daily inspection of the food storage facility by food service personnel, ensuring proper refrigerator and freezer temperatures, water temperatures, and sanitary conditions;
  ⟨.statement, "", .yes, .no, "(1) Daily inspection of the food storage facility by food service personnel, ensuring proper refrigerator and freezer temperatures, water temperatures, and sanitary conditions;", [], (.fact "(1) Daily inspection of the food storage facility by food service personnel, ensuring proper refrigerator and freezer temperatures, water temperatures, and sanitary conditions;"), .nonoperative, 20327⟩,
  -- (2) Weekly inspections of all food service areas, including dining and food preparation areas and equipment by qualified departmental staff;
  ⟨.statement, "", .yes, .no, "(2) Weekly inspections of all food service areas, including dining and food preparation areas and equipment by qualified departmental staff;", [], (.fact "(2) Weekly inspections of all food service areas, including dining and food preparation areas and equipment by qualified departmental staff;"), .nonoperative, 20328⟩,
  -- (3) Comprehensive and thorough monthly inspection by a safety/sanitation specialist;
  ⟨.statement, "", .yes, .no, "(3) Comprehensive and thorough monthly inspection by a safety/sanitation specialist;", [], (.fact "(3) Comprehensive and thorough monthly inspection by a safety/sanitation specialist;"), .nonoperative, 20329⟩,
  -- (4) Annual inspection of the food service department by the Department of Public Health, if any deficiencies were noted and corrected, documentation of such corrective action shall be available.
  ⟨.duty, "Annual inspection of the food service department by the Department of Public Health, documentation of such corrective action", (.fact "if any deficiencies were noted and corrected"), .no, "be available", [], (.fact "be available"), .review, 20330⟩,
  -- REGULATORY AUTHORITY 103 CMR 928.00: M.G.L. c. 124, § (1), (c), (d) and (q);
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 928.00: M.G.L. c. 124, § (1), (c), (d) and (q);", [], (.fact "REGULATORY AUTHORITY 103 CMR 928.00: M.G.L. c. 124, § (1), (c), (d) and (q);"), .nonoperative, 20331⟩,
  -- c. 127, §§ 1A and 1B.
  ⟨.statement, "", .yes, .no, "c. 127, §§ 1A and 1B.", [], (.fact "c. 127, §§ 1A and 1B."), .nonoperative, 20332⟩
]
def art1393 : Article := ⟨1393,"103 CMR 928.12",art1393p0⟩

-- 103 CMR 932.01 https://www.mass.gov/regulations/103-CMR-93200-county-correctional-facilities-health-care-services
def art1394p0 : Array Rule := #[
  -- (1) Written policy and procedure shall provide for the delivery of health care services, including medical, dental and mental health services, under the control of a designated health authority.
  ⟨.duty, "Written policy and procedure", .yes, .no, "provide for the delivery of health care services, including medical, dental and mental health services, under the control of a designated health authority", [], (.fact "provide for the delivery of health care services, including medical, dental and mental health services, under the control of a designated health authority"), .review, 20333⟩,
  -- The health authority may be a physician, health administrator, or health agency whose responsibility is pursuant to a written agreement, contract, or job description.
  ⟨.permission, "The health authority", .yes, .no, "be a physician, health administrator, or health agency whose responsibility is pursuant to a written agreement, contract, or job description", [], (.fact "be a physician, health administrator, or health agency whose responsibility is pursuant to a written agreement, contract, or job description"), .review, 20334⟩,
  -- When the authority is other than a physician, the final medical judgement shall rest solely on a physician licensed by the Commonwealth.
  ⟨.duty, "the final medical judgement", (.fact "When the authority is other than a physician"), .no, "rest solely on a physician licensed by the Commonwealth", [], (.fact "rest solely on a physician licensed by the Commonwealth"), .review, 20335⟩,
  -- (2) If a health care specialist is required, such arrangements shall be made in advance of any need, whenever possible.
  ⟨.duty, "such arrangements", (.both (.fact "If a health care specialist is required") (.fact "whenever possible")), .no, "be made in advance of any need", [], (.fact "be made in advance of any need"), .review, 20336⟩,
  -- (3) The county correctional facility shall require that the health authority meet with the Sheriff/facility administrator or designee at least quarterly and submit the following:
  ⟨.duty, "The county correctional facility", .yes, .no, "require that the health authority meet with the Sheriff/facility administrator or designee at least quarterly and submit the following", [], (.fact "require that the health authority meet with the Sheriff/facility administrator or designee at least quarterly and submit the following"), .review, 20337⟩,
  -- (a) quarterly reports on the health care delivery system and health environment;
  ⟨.statement, "", .yes, .no, "(a) quarterly reports on the health care delivery system and health environment;", [], (.fact "(a) quarterly reports on the health care delivery system and health environment;"), .nonoperative, 20338⟩,
  -- and (b) annual statistical summaries.
  ⟨.statement, "", .yes, .no, "and (b) annual statistical summaries.", [], (.fact "and (b) annual statistical summaries."), .nonoperative, 20339⟩,
  -- (4) The county correctional facility shall maintain a manual of health care policies and procedures specifically developed for the facility and approved by the health authority.
  ⟨.duty, "The county correctional facility", .yes, .no, "maintain a manual of health care policies and procedures specifically developed for the facility and approved by the health authority", [], (.fact "maintain a manual of health care policies and procedures specifically developed for the facility and approved by the health authority"), .review, 20340⟩
]
def art1394 : Article := ⟨1394,"103 CMR 932.01",art1394p0⟩

-- 103 CMR 932.02 https://www.mass.gov/regulations/103-CMR-93200-county-correctional-facilities-health-care-services
def art1395p0 : Array Rule := #[
  -- The county correctional facility shall provide adequate space, equipment, supplies and materials for health care delivery by the facility as determined by the health authority and in accordance with 105 CMR 205.000: Minimum Standards Governing Medical Records and the Conduct of Physical Examinations in Correctional Facilities, and shall include:
  ⟨.duty, "The county correctional facility", .yes, .no, "provide adequate space, equipment, supplies and materials for health care delivery by the facility as determined by the health authority and in accordance with 105 CMR 205.000: Minimum Standards Governing Medical Records and the Conduct of Physical Examinations in Correctional Facilities, and shall include", [], (.both (.fact "provide adequate space, equipment, supplies and materials for health care delivery by the facility as determined by the health authority and in accordance with 105 CMR 205.000: Minimum Standards Governing Medical Records and the Conduct of Physical Examinations in Correctional Facilities,") (.fact "include")), .review, 20341⟩,
  -- (1) First-aid kits in designated areas of the facility based on need;
  ⟨.statement, "", .yes, .no, "(1) First-aid kits in designated areas of the facility based on need;", [], (.fact "(1) First-aid kits in designated areas of the facility based on need;"), .nonoperative, 20342⟩,
  -- (2) Space and equipment for medical staff to conduct health examinations in a room which is used solely for the purpose of providing health care and provides a means of privacy;
  ⟨.definition, "Space and equipment for medical staff to conduct health examinations in a room", (.fact "which is used solely for the purpose of providing health care and provides a"), .no, "of privacy", [], (.fact "of privacy"), .review, 20343⟩,
  -- (3) When seriously ill, mentally disordered, injured or non-ambulatory inmates are held in the facility, there is at least one single-occupancy cell or room for them which provides continuing staff observation;
  ⟨.statement, "", .yes, .no, "(3) When seriously ill, mentally disordered, injured or non-ambulatory inmates are held in the facility, there is at least one single-occupancy cell or room for them which provides continuing staff observation;", [], (.fact "(3) When seriously ill, mentally disordered, injured or non-ambulatory inmates are held in the facility, there is at least one single-occupancy cell or room for them which provides continuing staff observation;"), .nonoperative, 20344⟩,
  -- and, (4) Adequate equipment and space for the storage of active and inactive medical records, including safety from fire and water damage and from unauthorized use.
  ⟨.statement, "", .yes, .no, "and, (4) Adequate equipment and space for the storage of active and inactive medical records, including safety from fire and water damage and from unauthorized use.", [], (.fact "and, (4) Adequate equipment and space for the storage of active and inactive medical records, including safety from fire and water damage and from unauthorized use."), .nonoperative, 20345⟩
]
def art1395 : Article := ⟨1395,"103 CMR 932.02",art1395p0⟩

-- 103 CMR 932.03 https://www.mass.gov/regulations/103-CMR-93200-county-correctional-facilities-health-care-services
def art1396p0 : Array Rule := #[
  -- (1) The county correctional facility shall provide qualified health care personnel by ensuring the following:
  ⟨.duty, "The county correctional facility", .yes, .no, "provide qualified health care personnel by ensuring the following", [], (.fact "provide qualified health care personnel by ensuring the following"), .review, 20346⟩,
  -- (a) that the Commonwealth's and federal licensure, certification or registration requirements and restrictions apply to personnel who provide health care services to inmates and that such credentials are verified and on file;
  ⟨.scope, "that the Commonwealth's and federal licensure, certification or registration requirements and restrictions", .yes, .no, "personnel who provide health care services to inmates and that such credentials are verified and on file", [], (.fact "personnel who provide health care services to inmates and that such credentials are verified and on file"), .review, 20347⟩,
  -- and, (b) that the duties and responsibilities of health care personnel are governed by written job descriptions approved by the health authority and the Sheriff/facility administrator.
  ⟨.scope, "and, (b)", (.fact "that the duties and responsibilities of health care personnel"), .no, "written job descriptions approved by the health authority and the Sheriff/facility administrator", [], (.fact "written job descriptions approved by the health authority and the Sheriff/facility administrator"), .review, 20348⟩,
  -- (2) The county correctional facility shall provide that the health authority systematically determines health care personnel requirements in order to provide inmate access to health care staff and services.
  ⟨.duty, "The county correctional facility", .yes, .no, "provide that the health authority systematically determines health care personnel requirements in order to provide inmate access to health care staff and services", [], (.fact "provide that the health authority systematically determines health care personnel requirements in order to provide inmate access to health care staff and services"), .review, 20349⟩,
  -- (3) In county correctional facilities without full-time, qualified health personnel, a health trained employee shall coordinate the health care delivery in the facility under the joint supervision of the responsible health authority and Sheriff or facility administrator.
  ⟨.duty, "In county correctional facilities without full-time, qualified health personnel, a health trained employee", .yes, .no, "coordinate the health care delivery in the facility under the joint supervision of the responsible health authority and Sheriff or facility administrator", [], (.fact "coordinate the health care delivery in the facility under the joint supervision of the responsible health authority and Sheriff or facility administrator"), .review, 20350⟩
]
def art1396 : Article := ⟨1396,"103 CMR 932.03",art1396p0⟩

-- 103 CMR 932.04 https://www.mass.gov/regulations/103-CMR-93200-county-correctional-facilities-health-care-services
def art1397p0 : Array Rule := #[
  -- Written policy and procedure shall provide for health care treatment, and shall include, but not be limited to, the following:
  ⟨.duty, "Written policy and procedure", .yes, .no, "provide for health care treatment, and shall include, but not be limited to, the following", [], (.both (.fact "provide for health care treatment,") (.fact "include, but not be limited to, the following")), .review, 20351⟩,
  -- (1) Treatment by health care personnel other than a physician, dentist, psychologist or independent provider shall be performed pursuant to written standing or direct orders of such person authorized by law to give such orders;
  ⟨.duty, "Treatment by health care personnel dentist, psychologist or independent provider", .yes, (.fact "other than a physician"), "be performed pursuant to written standing or direct orders of such person authorized by law to give such orders", [], (.fact "be performed pursuant to written standing or direct orders of such person authorized by law to give such orders"), .review, 20352⟩,
  -- (2) Nurse practitioners and physician assistants shall provide services under the clinical supervision of a licensed physician;
  ⟨.duty, "Nurse practitioners and physician assistants", .yes, .no, "provide services under the clinical supervision of a licensed physician", [], (.fact "provide services under the clinical supervision of a licensed physician"), .review, 20353⟩,
  -- (3) If students or interns are used to supplement health care personnel, that their work shall be performed under direct staff supervision;
  ⟨.duty, "that their work", (.fact "If students or interns are used to supplement health care personnel"), .no, "be performed under direct staff supervision", [], (.fact "be performed under direct staff supervision"), .review, 20354⟩,
  -- (4) Inmates shall not be used for the following duties:
  ⟨.ban, "Inmates", .yes, .no, "be used for the following duties", [], (.fact "be used for the following duties"), .review, 20355⟩,
  -- (a) performing direct patient care services;
  ⟨.statement, "", .yes, .no, "(a) performing direct patient care services;", [], (.fact "(a) performing direct patient care services;"), .nonoperative, 20356⟩,
  -- (b) scheduling health care appointments;
  ⟨.statement, "", .yes, .no, "(b) scheduling health care appointments;", [], (.fact "(b) scheduling health care appointments;"), .nonoperative, 20357⟩,
  -- (c) determining access of other inmates to health care services;
  ⟨.statement, "", .yes, .no, "(c) determining access of other inmates to health care services;", [], (.fact "(c) determining access of other inmates to health care services;"), .nonoperative, 20358⟩,
  -- (d) handling or having access to: surgical instruments, dental instruments, syringes, medications, health records;
  ⟨.statement, "", .yes, .no, "(d) handling or having access to: surgical instruments, dental instruments, syringes, medications, health records;", [], (.fact "(d) handling or having access to: surgical instruments, dental instruments, syringes, medications, health records;"), .nonoperative, 20359⟩,
  -- and (e) operating equipment for which they are not trained.
  ⟨.statement, "", .yes, .no, "and (e) operating equipment for which they are not trained.", [], (.fact "and (e) operating equipment for which they are not trained."), .nonoperative, 20360⟩,
  -- (5) Medical, dental and mental health matters including clinical judgments shall be the sole province of the responsible physician, dentist, qualified psychologist, or psychiatrist.
  ⟨.construction, "Medical, dental and mental health matters including clinical judgments", .yes, .no, "be the sole province of the responsible physician, dentist, qualified psychologist, or psychiatrist", [], (.fact "be the sole province of the responsible physician, dentist, qualified psychologist, or psychiatrist"), .review, 20361⟩,
  -- Security regulations applicable to county correctional facility personnel shall apply to health personnel.
  ⟨.construction, "Security regulations applicable to county correctional facility personnel", .yes, .no, "apply to health personnel", [], (.fact "apply to health personnel"), .review, 20362⟩
]
def art1397 : Article := ⟨1397,"103 CMR 932.04",art1397p0⟩

-- 103 CMR 932.05 https://www.mass.gov/regulations/103-CMR-93200-county-correctional-facilities-health-care-services
def art1398p0 : Array Rule := #[
  -- (1) Written policy and procedure shall provide for the training of other personnel to respond to health-related situations.
  ⟨.duty, "Written policy and procedure", .yes, .no, "provide for the training of other personnel to respond to health-related situations", [], (.fact "provide for the training of other personnel to respond to health-related situations"), .draft, 20363⟩,
  -- This shall include the establishment of a training program by the responsible health authority in cooperation with the facility administrator, which includes instruction in the following areas:
  ⟨.inclusion, "This", .yes, .no, "the establishment of a training program by the responsible health authority in cooperation with the facility administrator, which includes instruction in the following areas", [], (.fact "the establishment of a training program by the responsible health authority in cooperation with the facility administrator, which includes instruction in the following areas"), .review, 20364⟩,
  -- (a) the ability to respond to health-related situations within four minutes;
  ⟨.statement, "", .yes, .no, "(a) the ability to respond to health-related situations within four minutes;", [], (.fact "(a) the ability to respond to health-related situations within four minutes;"), .nonoperative, 20365⟩,
  -- (b) recognition of signs and symptoms, and knowledge of action required in potential emergency health care;
  ⟨.statement, "", .yes, .no, "(b) recognition of signs and symptoms, and knowledge of action required in potential emergency health care;", [], (.fact "(b) recognition of signs and symptoms, and knowledge of action required in potential emergency health care;"), .nonoperative, 20366⟩,
  -- (c) administration of first aid and cardiopulmonary resuscitation (CPR) (to be documented by a copy of the current certification placed in individual training records);
  ⟨.statement, "", .yes, .no, "(c) administration of first aid and cardiopulmonary resuscitation (CPR) (to be documented by a copy of the current certification placed in individual training records);", [], (.fact "(c) administration of first aid and cardiopulmonary resuscitation (CPR) (to be documented by a copy of the current certification placed in individual training records);"), .nonoperative, 20367⟩,
  -- (d) methods of obtaining assistance;
  ⟨.statement, "", .yes, .no, "(d) methods of obtaining assistance;", [], (.fact "(d) methods of obtaining assistance;"), .nonoperative, 20368⟩,
  -- (e) recognition of signs and symptoms of mental illness, retardation, emotional disturbance and chemical dependency;
  ⟨.statement, "", .yes, .no, "(e) recognition of signs and symptoms of mental illness, retardation, emotional disturbance and chemical dependency;", [], (.fact "(e) recognition of signs and symptoms of mental illness, retardation, emotional disturbance and chemical dependency;"), .nonoperative, 20369⟩,
  -- and, (f) procedures for inmate transfers to appropriate medical facilities or health care providers.
  ⟨.statement, "", .yes, .no, "and, (f) procedures for inmate transfers to appropriate medical facilities or health care providers.", [], (.fact "and, (f) procedures for inmate transfers to appropriate medical facilities or health care providers."), .nonoperative, 20370⟩,
  -- (2) Each county correctional facility shall develop a written suicide prevention and intervention program that shall be reviewed and approved by qualified medical or mental health personnel.
  ⟨.duty, "Each county correctional facility", .yes, .no, "develop a written suicide prevention and intervention program that shall be reviewed and approved by qualified medical or mental health personnel", [], (.fact "develop a written suicide prevention and intervention program that shall be reviewed and approved by qualified medical or mental health personnel"), .review, 20371⟩,
  -- The facility shall require that all staff with responsibility for inmate supervision be trained in the implementation of this program.
  ⟨.duty, "The facility", .yes, .no, "require that all staff with responsibility for inmate supervision be trained in the implementation of this program", [], (.fact "require that all staff with responsibility for inmate supervision be trained in the implementation of this program"), .draft, 20372⟩
]
def art1398 : Article := ⟨1398,"103 CMR 932.05",art1398p0⟩

-- Check artificial fact patterns against the actual declarations above.
#eval Bench.checkAll #[art1212, art1213, art1214, art1215, art1216, art1217, art1218, art1219, art1220, art1221, art1222, art1223, art1224, art1225, art1226, art1227, art1228, art1229, art1230, art1231, art1232, art1233, art1234, art1235, art1236, art1237, art1238, art1239, art1240, art1241, art1242, art1243, art1244, art1245, art1246, art1247, art1248, art1249, art1250, art1251, art1252, art1253, art1254, art1255, art1256, art1257, art1258, art1259, art1260, art1261, art1262, art1263, art1264, art1265, art1266, art1267, art1268, art1269, art1270, art1271, art1272, art1273, art1274, art1275, art1276, art1277, art1278, art1279, art1280, art1281, art1282, art1283, art1284, art1285, art1286, art1287, art1288, art1289, art1290, art1291, art1292, art1293, art1294, art1295, art1296, art1297, art1298, art1299, art1300, art1301, art1302, art1303, art1304, art1305, art1306, art1307, art1308, art1309, art1310, art1311, art1312, art1313, art1314, art1315, art1316, art1317, art1318, art1319, art1320, art1321, art1322, art1323, art1324, art1325, art1326, art1327, art1328, art1329, art1330, art1331, art1332, art1333, art1334, art1335, art1336, art1337, art1338, art1339, art1340, art1341, art1342, art1343, art1344, art1345, art1346, art1347, art1348, art1349, art1350, art1351, art1352, art1353, art1354, art1355, art1356, art1357, art1358, art1359, art1360, art1361, art1362, art1363, art1364, art1365, art1366, art1367, art1368, art1369, art1370, art1371, art1372, art1373, art1374, art1375, art1376, art1377, art1378, art1379, art1380, art1381, art1382, art1383, art1384, art1385, art1386, art1387, art1388, art1389, art1390, art1391, art1392, art1393, art1394, art1395, art1396, art1397, art1398]
