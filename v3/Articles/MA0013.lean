import Bench
open MADepth
namespace MADepth.Library
set_option maxRecDepth 8000
set_option maxHeartbeats 5000000

-- 103 CMR 430.30 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art891p0 : Array Rule := #[
  -- (1) An inmate who has been sanctioned to disciplinary Restrictive Housing in the DDU shall be reviewed by the Placement Review Committee 180 days after the effective date of the DDU sanction, i.e., the date that the Deputy Commissioner of the Prison Division issues written authorization for the DDU sanction, and every 90 days thereafter.
  ⟨.duty, "An inmate", (.fact "who has been sanctioned to disciplinary Restrictive Housing in the DDU"), .no, "be reviewed by the Placement Review Committee 180 days after the effective date of the DDU sanction, i.e., the date that the Deputy Commissioner of the Prison Division issues written authorization for the DDU sanction, and every 90 days thereafter", [], (.fact "be reviewed by the Placement Review Committee 180 days after the effective date of the DDU sanction, i.e., the date that the Deputy Commissioner of the Prison Division issues written authorization for the DDU sanction, and every 90 days thereafter"), .review, 16197⟩,
  -- (2) For each Placement Review, the inmate shall be:
  ⟨.duty, "For each Placement Review, the inmate", .yes, .no, "be", [], (.fact "be"), .review, 16198⟩,
  -- (a) provided with 24 hours written notice prior to each Placement Review;
  ⟨.statement, "", .yes, .no, "(a) provided with 24 hours written notice prior to each Placement Review;", [], (.fact "(a) provided with 24 hours written notice prior to each Placement Review;"), .nonoperative, 16199⟩,
  -- (b) provided the opportunity to participate in each Placement Review in writing;
  ⟨.statement, "", .yes, .no, "(b) provided the opportunity to participate in each Placement Review in writing;", [], (.fact "(b) provided the opportunity to participate in each Placement Review in writing;"), .nonoperative, 16200⟩,
  -- (c) upon review, if no placement change is ordered, provided a written statement as to the evidence relied on and the reasons for the placement decision;
  ⟨.statement, "", .yes, .no, "(c) upon review, if no placement change is ordered, provided a written statement as to the evidence relied on and the reasons for the placement decision;", [], (.fact "(c) upon review, if no placement change is ordered, provided a written statement as to the evidence relied on and the reasons for the placement decision;"), .nonoperative, 16201⟩,
  -- and (d) advised as to behavior standards and program participation goals that will increase the inmate's chances of a less restrictive placement upon next Placement Review if no placement change was ordered.
  ⟨.procedure, "and (d) advised as to behavior standards and program participation goals", (.both (.fact "upon next Placement Review if no placement change was ordered") (.fact "that")), .no, "increase the inmate's chances of a less restrictive placement", [], (.fact "increase the inmate's chances of a less restrictive placement"), .review, 16202⟩,
  -- (3) After each Placement Review, the inmate shall be retained in the DDU only if the superintendent or designee determines that the inmate poses an unacceptable risk:
  ⟨.duty, "the inmate", (.both (.fact "After each Placement Review") (.fact "only if the superintendent or designee determines that the inmate poses an unacceptable risk")), .no, "be retained in the DDU", [], (.fact "be retained in the DDU"), .review, 16203⟩,
  -- (a) to the safety of others; (b) of damage or destruction or property;
  ⟨.statement, "", .yes, .no, "(a) to the safety of others; (b) of damage or destruction or property;", [], (.fact "(a) to the safety of others; (b) of damage or destruction or property;"), .nonoperative, 16204⟩,
  -- or (c) to the operation of a correctional facility.
  ⟨.statement, "", .yes, .no, "or (c) to the operation of a correctional facility.", [], (.fact "or (c) to the operation of a correctional facility."), .nonoperative, 16205⟩,
  -- (4) If the Placement Review Committee or superintendent or designee recommends that the inmate should be released from the DDU, the recommendation shall be forwarded to the Deputy Commissioner of the Prison Division for final determination.
  ⟨.duty, "the recommendation", (.fact "If the Placement Review Committee or superintendent or designee recommends that the inmate should be released from the DDU"), .no, "be forwarded to the Deputy Commissioner of the Prison Division for final determination", [], (.fact "be forwarded to the Deputy Commissioner of the Prison Division for final determination"), .review, 16206⟩,
  -- If the Deputy Commissioner determines that the inmate should be released from the DDU, the Deputy Commissioner will determine the status of the remaining time left to serve on the DDU sanction (whether the sanction shall be deemed served, remainder of sanction suspended, etc.).
  ⟨.construction, "the Deputy Commissioner will determine the status of the remaining time left to serve on the DDU sanction (whether the sanction", (.fact "If the Deputy Commissioner determines that the inmate should be released from the DDU"), .no, "shall be deemed served, remainder of sanction suspended, etc.)", [], (.fact "shall be deemed served, remainder of sanction suspended, etc.)"), .review, 16207⟩,
  -- When the remainder of a DDU sanction is suspended, the suspension is conditional upon the inmate's disciplinary behavior;
  ⟨.statement, "", .yes, .no, "When the remainder of a DDU sanction is suspended, the suspension is conditional upon the inmate's disciplinary behavior;", [], (.fact "When the remainder of a DDU sanction is suspended, the suspension is conditional upon the inmate's disciplinary behavior;"), .nonoperative, 16208⟩,
  -- if the inmate receives a new disciplinary report for a Category 1 or Category 2 offense, the Deputy Commissioner of the Prison Division shall conduct a desk review to determine whether the inmate's disciplinary behavior warrants the resumption of the DDU sanction.
  ⟨.duty, "the Deputy Commissioner of the Prison Division", (.fact "if the inmate receives a new disciplinary report for a Category 1 or Category 2 offense"), .no, "conduct a desk review to determine whether the inmate's disciplinary behavior warrants the resumption of the DDU sanction", [], (.fact "conduct a desk review to determine whether the inmate's disciplinary behavior warrants the resumption of the DDU sanction"), .review, 16209⟩,
  -- The original termination date of the DDU sanction shall remain in effect.
  ⟨.construction, "The original termination date of the DDU sanction", .yes, .no, "remain in effect", [], (.fact "remain in effect"), .review, 16210⟩,
  -- If the determination is made by the Deputy Commissioner that the inmate will be released from the DDU prior to the expiration of the DDU sanction, a classification board shall be held in accordance with 103 CMR 420.00: Classification.
  ⟨.duty, "a classification board", (.fact "If the determination is made by the Deputy Commissioner that the inmate will be released from the DDU prior to the expiration of the DDU sanction"), .no, "be held in accordance with 103 CMR 420.00: Classification", [], (.fact "be held in accordance with 103 CMR 420.00: Classification"), .review, 16211⟩,
  -- (5) The DDU correctional program officer shall maintain Placement Review records.
  ⟨.duty, "The DDU correctional program officer", .yes, .no, "maintain Placement Review records", [], (.fact "maintain Placement Review records"), .draft, 16212⟩
]
def art891 : Article := ⟨891,"103 CMR 430.30",art891p0⟩

-- 103 CMR 430.31 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art892p0 : Array Rule := #[
  -- (1) An inmate shall not be held in the DDU if the inmate has been determined to have a serious mental illness or a finding has been made by a qualified mental health professional that DDU is clinically contraindicated unless, not later than 72 hours after the DDU placement or finding, the Commissioner or a designee certifies in writing:
  ⟨.ban, "An inmate", (.fact "if the inmate has been determined to have a serious mental illness or a finding has been made by a qualified mental health professional that DDU is clinically contraindicated unless, not later than 72 hours after the DDU placement or finding, the Commissioner or a designee certifies in writing"), .no, "be held in the DDU", [⟨"not later than 72 hours",.le,72,1,"hour"⟩], (.fact "be held in the DDU"), .review, 16213⟩,
  -- (a) the reason why the inmate may not be safely held in the general population;
  ⟨.ban, "the reason why the inmate", .yes, .no, "be safely held in the general population", [], (.fact "be safely held in the general population"), .review, 16214⟩,
  -- and (b) that there is no available placement in a Secure Treatment unit or Secure Adjustment Unit;
  ⟨.statement, "", .yes, .no, "and (b) that there is no available placement in a Secure Treatment unit or Secure Adjustment Unit;", [], (.fact "and (b) that there is no available placement in a Secure Treatment unit or Secure Adjustment Unit;"), .nonoperative, 16215⟩,
  -- and (c) that efforts are being undertaken to find appropriate housing and the status of the efforts;
  ⟨.statement, "", .yes, .no, "and (c) that efforts are being undertaken to find appropriate housing and the status of the efforts;", [], (.fact "and (c) that efforts are being undertaken to find appropriate housing and the status of the efforts;"), .nonoperative, 16216⟩,
  -- and (d) the anticipated time frame for resolution;
  ⟨.statement, "", .yes, .no, "and (d) the anticipated time frame for resolution;", [], (.fact "and (d) the anticipated time frame for resolution;"), .nonoperative, 16217⟩,
  -- or (e) whether exigent circumstances exist.
  ⟨.statement, "", .yes, .no, "or (e) whether exigent circumstances exist.", [], (.fact "or (e) whether exigent circumstances exist."), .nonoperative, 16218⟩,
  -- (2) A copy of the written certification shall be provided to the inmate.
  ⟨.duty, "A copy of the written certification", .yes, .no, "be provided to the inmate", [], (.fact "be provided to the inmate"), .review, 16219⟩,
  -- An inmate held in DDU in accordance with 103 CMR 430.00 shall be offered additional mental health treatment in accordance with clinical standards adopted by the Department of Correction.
  ⟨.duty, "An inmate held in DDU in accordance with 103 CMR 430.00", .yes, .no, "be offered additional mental health treatment in accordance with clinical standards adopted by the Department of Correction", [], (.fact "be offered additional mental health treatment in accordance with clinical standards adopted by the Department of Correction"), .review, 16220⟩,
  -- (3) SMI inmates in DDU shall be reviewed thereafter at least every 72 hours.
  ⟨.duty, "SMI inmates in DDU", .yes, .no, "be reviewed thereafter at least every 72 hours", [], (.fact "be reviewed thereafter at least every 72 hours"), .review, 16221⟩,
  -- The Placement Review Committee shall perform such Placement Reviews on Monday, Wednesday and Friday.
  ⟨.duty, "The Placement Review Committee", .yes, .no, "perform such Placement Reviews on Monday, Wednesday and Friday", [], (.fact "perform such Placement Reviews on Monday, Wednesday and Friday"), .review, 16222⟩,
  -- (4) After each Placement Review, the inmate shall be retained in the DDU only if the superintendent or designee determines that the inmate poses an unacceptable risk:
  ⟨.duty, "the inmate", (.both (.fact "After each Placement Review") (.fact "only if the superintendent or designee determines that the inmate poses an unacceptable risk")), .no, "be retained in the DDU", [], (.fact "be retained in the DDU"), .review, 16223⟩,
  -- (a) to the safety of others; (b) of damage or destruction or property;
  ⟨.statement, "", .yes, .no, "(a) to the safety of others; (b) of damage or destruction or property;", [], (.fact "(a) to the safety of others; (b) of damage or destruction or property;"), .nonoperative, 16224⟩,
  -- or (c) to the operation of a correctional facility.
  ⟨.statement, "", .yes, .no, "or (c) to the operation of a correctional facility.", [], (.fact "or (c) to the operation of a correctional facility."), .nonoperative, 16225⟩,
  -- (5) Within 15 days of the inmate's initial placement in the DDU, or within 15 days of the Placement Review Committee's determination that the inmate's placement in DDU will last more than 60 days, the inmate shall be advised as to behavior standards and program participation goals that will increase the inmate's chances of a less restrictive placement upon next Placement Review.
  ⟨.duty, "or within 15 days of the Placement Review Committee's determination", (.both (.fact "Within 15 days of the inmate's initial placement in the DDU") (.both (.fact "upon next Placement Review") (.fact "that the inmate's placement in DDU will last more than 60 days, the inmate"))), .no, "be advised as to behavior standards and program participation goals that will increase the inmate's chances of a less restrictive placement", [⟨"Within 15 days",.le,15,1,"day"⟩, ⟨"within 15 days",.le,15,1,"day"⟩], (.fact "be advised as to behavior standards and program participation goals that will increase the inmate's chances of a less restrictive placement"), .review, 16226⟩,
  -- This shall be documented in the IMS.
  ⟨.duty, "This", .yes, .no, "be documented in the IMS", [], (.fact "be documented in the IMS"), .review, 16227⟩,
  -- (6) Additionally, at each 72-hour Placement Review of an SMI inmate, the inmate shall be:
  ⟨.duty, "Additionally, at each 72-hour Placement Review of an SMI inmate, the inmate", .yes, .no, "be", [], (.fact "be"), .review, 16228⟩,
  -- (a) provided with 24 hours written notice of prior to each Placement Review;
  ⟨.statement, "", .yes, .no, "(a) provided with 24 hours written notice of prior to each Placement Review;", [], (.fact "(a) provided with 24 hours written notice of prior to each Placement Review;"), .nonoperative, 16229⟩,
  -- (b) provided the opportunity to participate in each review in writing;
  ⟨.statement, "", .yes, .no, "(b) provided the opportunity to participate in each review in writing;", [], (.fact "(b) provided the opportunity to participate in each review in writing;"), .nonoperative, 16230⟩,
  -- (c) upon review, if no placement change is ordered, provided a written statement as to the evidence relied on and the reasons for the placement decision;
  ⟨.statement, "", .yes, .no, "(c) upon review, if no placement change is ordered, provided a written statement as to the evidence relied on and the reasons for the placement decision;", [], (.fact "(c) upon review, if no placement change is ordered, provided a written statement as to the evidence relied on and the reasons for the placement decision;"), .nonoperative, 16231⟩,
  -- and (d) advised as to behavior standards and program participation goals that will increase the inmate's chances of a less restrictive placement upon next Placement Review if no placement change was ordered.
  ⟨.procedure, "and (d) advised as to behavior standards and program participation goals", (.both (.fact "upon next Placement Review if no placement change was ordered") (.fact "that")), .no, "increase the inmate's chances of a less restrictive placement", [], (.fact "increase the inmate's chances of a less restrictive placement"), .review, 16232⟩,
  -- (7) If an inmate diagnosed with an SMI remains in the DDU for more than 30 days, an individualized treatment plan that includes weekly monitoring by mental health staff, treatment as necessary, and steps to facilitate the transition of the inmate back to general population, shall be developed.
  ⟨.duty, "an individualized treatment plan", (.both (.fact "If an inmate diagnosed with an SMI remains in the DDU for more than 30 days") (.fact "that includes weekly monitoring by mental health staff, treatment as necessary, and steps to facilitate the transition of the inmate back to general population")), .no, "be developed", [⟨"more than 30 days",.gt,30,1,"day"⟩], (.fact "be developed"), .review, 16233⟩,
  -- (8) Consistent with the safety of all staff and inmates, an SMI inmate may be transferred from the DDU to an outplacement in a Secure Treatment Unit, e.g., STP or BMU, as provided in 103 DOC 650: Mental Health Services.
  ⟨.permission, "Consistent with the safety of all staff and inmates, an SMI inmate", .yes, .no, "be transferred from the DDU to an outplacement in a Secure Treatment Unit, e.g., STP or BMU, as provided in 103 DOC 650: Mental Health Services", [], (.fact "be transferred from the DDU to an outplacement in a Secure Treatment Unit, e.g., STP or BMU, as provided in 103 DOC 650: Mental Health Services"), .review, 16234⟩,
  -- Consistent with the safety of all staff and inmates, an SMI inmate may be transferred from the DDU to an outplacement in a Secure Adjustment Unit or other non-Restrictive Housing unit in accordance with the process set forth in 103 DOC 650: Mental Health Services, for placement and transfer of SMI inmates to Secure Treatment Units, and in consultation with the DDU Administrator.
  ⟨.permission, "Consistent with the safety of all staff and inmates, an SMI inmate", .yes, .no, "be transferred from the DDU to an outplacement in a Secure Adjustment Unit or other non-Restrictive Housing unit in accordance with the process set forth in 103 DOC 650: Mental Health Services, for placement and transfer of SMI inmates to Secure Treatment Units, and in consultation with the DDU Administrator", [], (.fact "be transferred from the DDU to an outplacement in a Secure Adjustment Unit or other non-Restrictive Housing unit in accordance with the process set forth in 103 DOC 650: Mental Health Services, for placement and transfer of SMI inmates to Secure Treatment Units, and in consultation with the DDU Administrator"), .review, 16235⟩,
  -- An inmate transferred from the DDU to a Secure Treatment Unit, Secure Adjustment Unit, or other non-Restrictive Housing unit will continue to serve and be credited with his DDU time throughout his placement in such unit.
  ⟨.procedure, "An inmate transferred from the DDU to a Secure Treatment Unit, Secure Adjustment Unit, or other non-Restrictive Housing unit", .yes, .no, "continue to serve and be credited with his DDU time throughout his placement in such unit", [], (.fact "continue to serve and be credited with his DDU time throughout his placement in such unit"), .review, 16236⟩
]
def art892 : Article := ⟨892,"103 CMR 430.31",art892p0⟩

-- 103 CMR 430.32 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art893p0 : Array Rule := #[
  -- (1) Inmates held in the DDU for a period of more than 30 days shall have access to vocational, educational and rehabilitative programs to the maximum extent possible consistent with the safety and security of the unit and shall receive good time for participation at the same rates as the general population.
  ⟨.inactive, "", .yes, .no, "(1) Inmates held in the DDU for a period of more than 30 days shall have access to vocational, educational and rehabilitative programs to the maximum extent possible consistent with the safety and security of the unit and shall receive good time for participation at the same rates as the general population.", [], (.fact "(1) Inmates held in the DDU for a period of more than 30 days shall have access to vocational, educational and rehabilitative programs to the maximum extent possible consistent with the safety and security of the unit and shall receive good time for participation at the same rates as the general population."), .withheld, 16237⟩,
  -- (2) Any inmate who has fewer than 180 days until the inmate's mandatory release date or parole release date and is held in the DDU shall be offered reentry programming that shall include, but shall not be limited to, substantial re-socialization programming in a group setting, regular mental health counseling to assist with the transition, housing assistance, assistance obtaining state and federal benefits, employment readiness training and programming designed to help the person rebuild interpersonal relationships, which may include, but shall not be limited to, anger management and parenting courses and other re-entry planning services offered to inmates in a general population setting.
  ⟨.inactive, "", .yes, .no, "(2) Any inmate who has fewer than 180 days until the inmate's mandatory release date or parole release date and is held in the DDU shall be offered reentry programming that shall include, but shall not be limited to, substantial re-socialization programming in a group setting, regular mental health counseling to assist with the transition, housing assistance, assistance obtaining state and federal benefits, employment readiness training and programming designed to help the person rebuild interpersonal relationships, which may include, but shall not be limited to, anger management and parenting courses and other re-entry planning services offered to inmates in a general population setting.", [], (.fact "(2) Any inmate who has fewer than 180 days until the inmate's mandatory release date or parole release date and is held in the DDU shall be offered reentry programming that shall include, but shall not be limited to, substantial re-socialization programming in a group setting, regular mental health counseling to assist with the transition, housing assistance, assistance obtaining state and federal benefits, employment readiness training and programming designed to help the person rebuild interpersonal relationships, which may include, but shall not be limited to, anger management and parenting courses and other re-entry planning services offered to inmates in a general population setting."), .withheld, 16238⟩,
  -- 430.33 DDU Conditions (1) Inmates in DDU shall be provided the following:
  ⟨.inactive, "", .yes, .no, "430.33 DDU Conditions (1) Inmates in DDU shall be provided the following:", [], (.fact "430.33 DDU Conditions (1) Inmates in DDU shall be provided the following:"), .withheld, 16239⟩,
  -- (a) meals that meet the same standards established by the commissioner for general population inmates;
  ⟨.inactive, "", .yes, .no, "(a) meals that meet the same standards established by the commissioner for general population inmates;", [], (.fact "(a) meals that meet the same standards established by the commissioner for general population inmates;"), .withheld, 16240⟩,
  -- (b) access to showers and shaving not less than three days per week;
  ⟨.inactive, "", .yes, .no, "(b) access to showers and shaving not less than three days per week;", [], (.fact "(b) access to showers and shaving not less than three days per week;"), .withheld, 16241⟩,
  -- (c) issuance of an allowed exchange of clothing, bedding, and linen, and provided laundry, barbering, and hair care services on the same basis as general population;
  ⟨.inactive, "", .yes, .no, "(c) issuance of an allowed exchange of clothing, bedding, and linen, and provided laundry, barbering, and hair care services on the same basis as general population;", [], (.fact "(c) issuance of an allowed exchange of clothing, bedding, and linen, and provided laundry, barbering, and hair care services on the same basis as general population;"), .withheld, 16242⟩,
  -- (d) the same opportunities for writing and receipt of letters as is available to the general population;
  ⟨.inactive, "", .yes, .no, "(d) the same opportunities for writing and receipt of letters as is available to the general population;", [], (.fact "(d) the same opportunities for writing and receipt of letters as is available to the general population;"), .withheld, 16243⟩,
  -- (e) access to legal materials and legal reference material;
  ⟨.inactive, "", .yes, .no, "(e) access to legal materials and legal reference material;", [], (.fact "(e) access to legal materials and legal reference material;"), .withheld, 16244⟩,
  -- (f) rights of visitation and communication by those properly authorized;
  ⟨.inactive, "", .yes, .no, "(f) rights of visitation and communication by those properly authorized;", [], (.fact "(f) rights of visitation and communication by those properly authorized;"), .withheld, 16245⟩,
  -- provided, however, that the authorization may be diminished for the enforcement of discipline for a period not to exceed 15 days for each offense;
  ⟨.inactive, "", .yes, .no, "provided, however, that the authorization may be diminished for the enforcement of discipline for a period not to exceed 15 days for each offense;", [], (.fact "provided, however, that the authorization may be diminished for the enforcement of discipline for a period not to exceed 15 days for each offense;"), .withheld, 16246⟩,
  -- (g) access to reading and writing materials and the opportunity to borrow reading materials from the institution library unless clinically contraindicated;
  ⟨.inactive, "", .yes, .no, "(g) access to reading and writing materials and the opportunity to borrow reading materials from the institution library unless clinically contraindicated;", [], (.fact "(g) access to reading and writing materials and the opportunity to borrow reading materials from the institution library unless clinically contraindicated;"), .withheld, 16247⟩,
  -- (h) access to either a radio or television, the choice of which will be in the Department's sole discretion, if confinement exceeds 30 days;
  ⟨.inactive, "", .yes, .no, "(h) access to either a radio or television, the choice of which will be in the Department's sole discretion, if confinement exceeds 30 days;", [], (.fact "(h) access to either a radio or television, the choice of which will be in the Department's sole discretion, if confinement exceeds 30 days;"), .withheld, 16248⟩,
  -- (i) periodic mental and psychiatric examinations under the supervision of the Department of Mental Health;
  ⟨.inactive, "", .yes, .no, "(i) periodic mental and psychiatric examinations under the supervision of the Department of Mental Health;", [], (.fact "(i) periodic mental and psychiatric examinations under the supervision of the Department of Mental Health;"), .withheld, 16249⟩,
  -- (j) medical and psychiatric treatment as clinically indicated under the supervision of the Department of Mental Health;
  ⟨.inactive, "", .yes, .no, "(j) medical and psychiatric treatment as clinically indicated under the supervision of the Department of Mental Health;", [], (.fact "(j) medical and psychiatric treatment as clinically indicated under the supervision of the Department of Mental Health;"), .withheld, 16250⟩,
  -- (k) access to canteen purchases and privileges to retain property in a cell as as provided by 103 CMR 403.00: Inmate Property, however, that such access and privileges may be diminished for the enforcement of discipline for a period not to exceed 15 days for each offense or where inconsistent with the security of the unit;
  ⟨.inactive, "", .yes, .no, "(k) access to canteen purchases and privileges to retain property in a cell as as provided by 103 CMR 403.00: Inmate Property, however, that such access and privileges may be diminished for the enforcement of discipline for a period not to exceed 15 days for each offense or where inconsistent with the security of the unit;", [], (.fact "(k) access to canteen purchases and privileges to retain property in a cell as as provided by 103 CMR 403.00: Inmate Property, however, that such access and privileges may be diminished for the enforcement of discipline for a period not to exceed 15 days for each offense or where inconsistent with the security of the unit;"), .withheld, 16251⟩,
  -- (l) One hour of exercise per day outside their cells, five days per week, unless security or safety considerations dictate otherwise.
  ⟨.inactive, "", .yes, .no, "(l) One hour of exercise per day outside their cells, five days per week, unless security or safety considerations dictate otherwise.", [], (.fact "(l) One hour of exercise per day outside their cells, five days per week, unless security or safety considerations dictate otherwise."), .withheld, 16252⟩,
  -- Additional out-of-cell time shall be provided as required by 103 DOC 650: Mental Health Services;
  ⟨.inactive, "", .yes, .no, "Additional out-of-cell time shall be provided as required by 103 DOC 650: Mental Health Services;", [], (.fact "Additional out-of-cell time shall be provided as required by 103 DOC 650: Mental Health Services;"), .withheld, 16253⟩,
  -- (m) telephone privileges in accordance with 103 CMR 482.00: Telephone Access and Use.
  ⟨.inactive, "", .yes, .no, "(m) telephone privileges in accordance with 103 CMR 482.00: Telephone Access and Use.", [], (.fact "(m) telephone privileges in accordance with 103 CMR 482.00: Telephone Access and Use."), .withheld, 16254⟩,
  -- Superintendents may set limits on the permitted number of telephone calls;
  ⟨.inactive, "", .yes, .no, "Superintendents may set limits on the permitted number of telephone calls;", [], (.fact "Superintendents may set limits on the permitted number of telephone calls;"), .withheld, 16255⟩,
  -- and (n) the same access to disability accommodations as inmates in general population, except where inconsistent with the security of the unit.
  ⟨.inactive, "", .yes, .no, "and (n) the same access to disability accommodations as inmates in general population, except where inconsistent with the security of the unit.", [], (.fact "and (n) the same access to disability accommodations as inmates in general population, except where inconsistent with the security of the unit."), .withheld, 16256⟩,
  -- (2) Notwithstanding the provisions of 103 CMR 430.33, the Superintendent may further limit the amount of property and issue scrubs in lieu of such clothing for security purposes if there is imminent danger that an inmate or inmates will destroy an item, or induce injury to self or others.
  ⟨.inactive, "", .yes, .no, "(2) Notwithstanding the provisions of 103 CMR 430.33, the Superintendent may further limit the amount of property and issue scrubs in lieu of such clothing for security purposes if there is imminent danger that an inmate or inmates will destroy an item, or induce injury to self or others.", [], (.fact "(2) Notwithstanding the provisions of 103 CMR 430.33, the Superintendent may further limit the amount of property and issue scrubs in lieu of such clothing for security purposes if there is imminent danger that an inmate or inmates will destroy an item, or induce injury to self or others."), .withheld, 16257⟩,
  -- (3) To maximize out-of-cell activities, the Superintendent or designee shall assess whether, and to what extent, out-of-cell activities over and above five hours per week of out-of-cell recreation time (i.e., one hour per day, five days a week) per inmate are consistent with the safety and security of all staff and inmates in the DDU.
  ⟨.inactive, "", .yes, .no, "(3) To maximize out-of-cell activities, the Superintendent or designee shall assess whether, and to what extent, out-of-cell activities over and above five hours per week of out-of-cell recreation time (i.e., one hour per day, five days a week) per inmate are consistent with the safety and security of all staff and inmates in the DDU.", [], (.fact "(3) To maximize out-of-cell activities, the Superintendent or designee shall assess whether, and to what extent, out-of-cell activities over and above five hours per week of out-of-cell recreation time (i.e., one hour per day, five days a week) per inmate are consistent with the safety and security of all staff and inmates in the DDU."), .withheld, 16258⟩,
  -- Such additional out-of-cell activities may include, but not be limited to, additional recreation periods, longer recreational periods, or programming.
  ⟨.inactive, "", .yes, .no, "Such additional out-of-cell activities may include, but not be limited to, additional recreation periods, longer recreational periods, or programming.", [], (.fact "Such additional out-of-cell activities may include, but not be limited to, additional recreation periods, longer recreational periods, or programming."), .withheld, 16259⟩,
  -- In assessing whether additional out-of-cell activities or programs can safely be offered, the Superintendent or designee shall consider any factors deemed pertinent to such assessment, including but not limited to, the number of inmates in the DDU, the number of available correction officers, the number of available program staff, the availability of physical space in the unit, the nature of the threat posed by particular inmates, and/or the climate of the DDU.
  ⟨.inactive, "", .yes, .no, "In assessing whether additional out-of-cell activities or programs can safely be offered, the Superintendent or designee shall consider any factors deemed pertinent to such assessment, including but not limited to, the number of inmates in the DDU, the number of available correction officers, the number of available program staff, the availability of physical space in the unit, the nature of the threat posed by particular inmates, and/or the climate of the DDU.", [], (.fact "In assessing whether additional out-of-cell activities or programs can safely be offered, the Superintendent or designee shall consider any factors deemed pertinent to such assessment, including but not limited to, the number of inmates in the DDU, the number of available correction officers, the number of available program staff, the availability of physical space in the unit, the nature of the threat posed by particular inmates, and/or the climate of the DDU."), .withheld, 16260⟩
]
def art893 : Article := ⟨893,"103 CMR 430.32",art893p0⟩

-- 103 CMR 430.33 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art894p0 : Array Rule := #[
  -- 430.34: DDU Staff Qualifications and Training 430.35: Limitations on Placement in Restrictive Housing 430.36: Emergency 430.37: Responsible Staff 430.38: Annual Review 430.39: Severability
  ⟨.statement, "", .yes, .no, "430.34: DDU Staff Qualifications and Training 430.35: Limitations on Placement in Restrictive Housing 430.36: Emergency 430.37: Responsible Staff 430.38: Annual Review 430.39: Severability", [], (.fact "430.34: DDU Staff Qualifications and Training 430.35: Limitations on Placement in Restrictive Housing 430.36: Emergency 430.37: Responsible Staff 430.38: Annual Review 430.39: Severability"), .nonoperative, 16261⟩
]
def art894 : Article := ⟨894,"103 CMR 430.33",art894p0⟩

-- 103 CMR 430.34 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art895p0 : Array Rule := #[
  -- All correction officers, supervisors and managers assigned to the DDU shall be trained in accordance with standards and qualifications adopted by the Commissioner in consultation with the sheriffs and the Department of Mental Health and shall comport with the requirements set forth in 103 DOC 216: Training and Staff Development.
  ⟨.duty, "All correction officers, supervisors and managers assigned to the DDU", .yes, .no, "be trained in accordance with standards and qualifications adopted by the Commissioner in consultation with the sheriffs and the Department of Mental Health and shall comport with the requirements set forth in 103 DOC 216: Training and Staff Development", [], (.both (.fact "be trained in accordance with standards and qualifications adopted by the Commissioner in consultation with the sheriffs and the Department of Mental Health") (.fact "comport with the requirements set forth in 103 DOC 216: Training and Staff Development")), .review, 16262⟩,
  -- Training should include but not be limited to suicide prevention, trauma informed care, crisis intervention, de-escalation, signs and symptoms of mental illness, co-occurring disorders, emergency response, code 99, fire exits, restraints, IMS entries, counts, showers, medication, recreation, phones, rounds, pyramid of force, unit structure/operations, post orders, and interpersonal communications.
  ⟨.procedure, "Training", .yes, .no, "include but not be limited to suicide prevention, trauma informed care, crisis intervention, de-escalation, signs and symptoms of mental illness, co-occurring disorders, emergency response, code 99, fire exits, restraints, IMS entries, counts, showers, medication, recreation, phones, rounds, pyramid of force, unit structure/operations, post orders, and interpersonal communications", [], (.fact "include but not be limited to suicide prevention, trauma informed care, crisis intervention, de-escalation, signs and symptoms of mental illness, co-occurring disorders, emergency response, code 99, fire exits, restraints, IMS entries, counts, showers, medication, recreation, phones, rounds, pyramid of force, unit structure/operations, post orders, and interpersonal communications"), .review, 16263⟩
]
def art895 : Article := ⟨895,"103 CMR 430.34",art895p0⟩

-- 103 CMR 430.35 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art896p0 : Array Rule := #[
  -- The fact that an inmate is lesbian, gay, bisexual, transgender, queer or intersex or has a gender identity or expression or sexual orientation uncommon in general population shall not be grounds for placement in Restrictive Housing.
  ⟨.ban, "The fact", (.fact "that an inmate is lesbian, gay, bisexual, transgender, queer or intersex or has a gender identity or expression or sexual orientation uncommon in general population"), .no, "be grounds for placement in Restrictive Housing", [], (.fact "be grounds for placement in Restrictive Housing"), .review, 16264⟩,
  -- A pregnant inmate shall not be placed in Restrictive Housing.
  ⟨.ban, "A pregnant inmate", .yes, .no, "be placed in Restrictive Housing", [], (.fact "be placed in Restrictive Housing"), .review, 16265⟩,
  -- An inmate with an anticipated release date (release from the custody of the Department) of less than 120 days shall not be held in Restrictive Housing unless:
  ⟨.ban, "An inmate with an anticipated release date (release from the custody of the Department) of less than 120 days", .yes, (.fact "unless"), "be held in Restrictive Housing", [⟨"less than 120 days",.lt,120,1,"day"⟩], (.fact "be held in Restrictive Housing"), .review, 16266⟩,
  -- (a) the placement in Restrictive Housing is limited to not more than five days;
  ⟨.statement, "", .yes, .no, "(a) the placement in Restrictive Housing is limited to not more than five days;", [⟨"not more than five days",.le,5,1,"day"⟩], (.fact "(a) the placement in Restrictive Housing is limited to not more than five days;"), .nonoperative, 16267⟩,
  -- or (b) the inmate poses a substantial and immediate threat.
  ⟨.statement, "", .yes, .no, "or (b) the inmate poses a substantial and immediate threat.", [], (.fact "or (b) the inmate poses a substantial and immediate threat."), .nonoperative, 16268⟩
]
def art896 : Article := ⟨896,"103 CMR 430.35",art896p0⟩

-- 103 CMR 430.36 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art897p0 : Array Rule := #[
  -- Whenever in the opinion of the Commissioner, Deputy Commissioner or the Superintendent of a state correctional institution an emergency exists which requires the suspension of part or all of 103 CMR 430.00, such suspension may be ordered, provided that any such suspension beyond 48 hours must be authorized by the Commissioner for good cause.
  ⟨.permission, "Deputy Commissioner or the Superintendent of a state correctional institution an emergency exists", (.both (.fact "Whenever in the opinion of the Commissioner") (.both (.fact "provided that any such suspension beyond 48 hours must be authorized by the Commissioner for good cause") (.fact "which requires the suspension of part or all of 103 CMR 430.00, such suspension"))), .no, "be ordered", [], (.fact "be ordered"), .review, 16269⟩
]
def art897 : Article := ⟨897,"103 CMR 430.36",art897p0⟩

-- 103 CMR 430.37 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art898p0 : Array Rule := #[
  -- The Director of Discipline shall implement and monitor 103 CMR 430.00 throughout the Department.
  ⟨.duty, "The Director of Discipline", .yes, .no, "implement and monitor 103 CMR 430.00 throughout the Department", [], (.fact "implement and monitor 103 CMR 430.00 throughout the Department"), .review, 16270⟩,
  -- Each Superintendent shall implement and monitor 103 CMR 430.00 at the institution.
  ⟨.duty, "Each Superintendent", .yes, .no, "implement and monitor 103 CMR 430.00 at the institution", [], (.fact "implement and monitor 103 CMR 430.00 at the institution"), .review, 16271⟩
]
def art898 : Article := ⟨898,"103 CMR 430.37",art898p0⟩

-- 103 CMR 430.38 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art899p0 : Array Rule := #[
  -- 103 CMR 430 shall be reviewed at least annually by the Commissioner or a designee.
  ⟨.duty, "103 CMR 430", .yes, .no, "be reviewed at least annually by the Commissioner or a designee", [], (.fact "be reviewed at least annually by the Commissioner or a designee"), .review, 16272⟩,
  -- The party or parties conducting the review shall develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner's written approval and shall become effective pursuant to applicable law.
  ⟨.duty, "The party or parties conducting the review", .yes, .no, "develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner's written approval and shall become effective pursuant to applicable law", [], (.fact "develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner's written approval and shall become effective pursuant to applicable law"), .review, 16273⟩
]
def art899 : Article := ⟨899,"103 CMR 430.38",art899p0⟩

-- 103 CMR 430.39 https://www.mass.gov/regulations/103-CMR-43000-inmate-discipline
def art900p0 : Array Rule := #[
  -- If any article, section, subsection, sentence, clause or phrase of 103 CMR 430.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decision shall not affect the validity of any other article, section, clause or phrase of 103 CMR 430.00.
  ⟨.ban, "section, subsection, sentence, clause or phrase of 103 CMR 430.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decision", (.fact "If any article"), .no, "affect the validity of any other article, section, clause or phrase of 103 CMR 430.00", [], (.fact "affect the validity of any other article, section, clause or phrase of 103 CMR 430.00"), .review, 16274⟩,
  -- REGULATORY AUTHORITY 103 CMR 430.00: M.G.L. c. 124, §§ 1(b), (i) and (q) and M.G.L. c. 127, § 39, 39A, 39B, 39C, 39E, 39F and 39H.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 430.00: M.G.L. c. 124, §§ 1(b), (i) and (q) and M.G.L. c. 127, § 39, 39A, 39B, 39C, 39E, 39F and 39H.", [], (.fact "REGULATORY AUTHORITY 103 CMR 430.00: M.G.L. c. 124, §§ 1(b), (i) and (q) and M.G.L. c. 127, § 39, 39A, 39B, 39C, 39E, 39F and 39H."), .nonoperative, 16275⟩
]
def art900 : Article := ⟨900,"103 CMR 430.39",art900p0⟩

-- 103 CMR 431.01 https://www.mass.gov/regulations/103-CMR-43100-observation-of-behavior-reports
def art901p0 : Array Rule := #[
  -- It is a basic tenet of sex offender treatment that sex offenders are responsible for their behavior and that they are responsible for knowing and conforming to laws set down by society.
  ⟨.statement, "", .yes, .no, "It is a basic tenet of sex offender treatment that sex offenders are responsible for their behavior and that they are responsible for knowing and conforming to laws set down by society.", [], (.fact "It is a basic tenet of sex offender treatment that sex offenders are responsible for their behavior and that they are responsible for knowing and conforming to laws set down by society."), .nonoperative, 16276⟩,
  -- To further the goals of a cognitive behavioral treatment program while ensuring fairness to all residents, 103 CMR 431.00 institutes a clear set of rules linked to a clear set of sanctions, which could be modified according to mitigating or aggravating circumstances.
  ⟨.statement, "", .yes, .no, "To further the goals of a cognitive behavioral treatment program while ensuring fairness to all residents, 103 CMR 431.00 institutes a clear set of rules linked to a clear set of sanctions, which could be modified according to mitigating or aggravating circumstances.", [], (.fact "To further the goals of a cognitive behavioral treatment program while ensuring fairness to all residents, 103 CMR 431.00 institutes a clear set of rules linked to a clear set of sanctions, which could be modified according to mitigating or aggravating circumstances."), .nonoperative, 16277⟩
]
def art901 : Article := ⟨901,"103 CMR 431.01",art901p0⟩

-- 103 CMR 431.02 https://www.mass.gov/regulations/103-CMR-43100-observation-of-behavior-reports
def art902p0 : Array Rule := #[
  -- 103 CMR 431.00 is issued pursuant to M.G.L. c. 124, § 1(b), (i) and (q), M.G.L. c. 127, § 33 and M.G.L. c. 123A, § 2.
  ⟨.statement, "", .yes, .no, "103 CMR 431.00 is issued pursuant to M.G.L. c. 124, § 1(b), (i) and (q), M.G.L. c. 127, § 33 and M.G.L. c. 123A, § 2.", [], (.fact "103 CMR 431.00 is issued pursuant to M.G.L. c. 124, § 1(b), (i) and (q), M.G.L. c. 127, § 33 and M.G.L. c. 123A, § 2."), .nonoperative, 16278⟩,
  -- 103 CMR 431.00 is not intended to confer any procedural or substantive rights not otherwise granted by state or federal law.
  ⟨.statement, "", .yes, .no, "103 CMR 431.00 is not intended to confer any procedural or substantive rights not otherwise granted by state or federal law.", [], (.fact "103 CMR 431.00 is not intended to confer any procedural or substantive rights not otherwise granted by state or federal law."), .nonoperative, 16279⟩
]
def art902 : Article := ⟨902,"103 CMR 431.02",art902p0⟩

-- 103 CMR 431.03 https://www.mass.gov/regulations/103-CMR-43100-observation-of-behavior-reports
def art903p0 : Array Rule := #[
  -- 103 CMR 431.00 cancels and supersedes all previous policies governing the observation of behavior review proceedings at the Treatment Center.
  ⟨.repeal, "103 CMR 431.00", .yes, .no, "all previous policies governing the observation of behavior review proceedings at the Treatment Center", [], (.fact "all previous policies governing the observation of behavior review proceedings at the Treatment Center"), .review, 16280⟩
]
def art903 : Article := ⟨903,"103 CMR 431.03",art903p0⟩

-- 103 CMR 431.04 https://www.mass.gov/regulations/103-CMR-43100-observation-of-behavior-reports
def art904p0 : Array Rule := #[
  -- 103 CMR 431.00 is applicable to all residents committed under M.G.L. c. 123A confined at the Massachusetts Treatment Center, including residents residing in the transition house or participating in a community access program, and to all employees.
  ⟨.scope, "103 CMR 431.00", .yes, .no, "to all residents committed under M.G.L. c. 123A confined at the Massachusetts Treatment Center, including residents residing in the transition house or participating in a community access program, and to all employees", [], (.fact "to all residents committed under M.G.L. c. 123A confined at the Massachusetts Treatment Center, including residents residing in the transition house or participating in a community access program, and to all employees"), .review, 16281⟩,
  -- The discipline of prisoners (i.e., persons not committed under M.G.L. c. 123A) admitted to the Treatment Center or any modular extensionofthe Treatment Center will be governed by the provisions of 103 CMR 430.00.
  ⟨.procedure, "The discipline of prisoners (i.e., persons not committed under M.G.L. c. 123A) admitted to the Treatment Center or any modular extensionofthe Treatment Center", .yes, .no, "be governed by the provisions of 103 CMR 430.00", [], (.fact "be governed by the provisions of 103 CMR 430.00"), .review, 16282⟩
]
def art904 : Article := ⟨904,"103 CMR 431.04",art904p0⟩

-- 103 CMR 431.05 https://www.mass.gov/regulations/103-CMR-43100-observation-of-behavior-reports
def art905p0 : Array Rule := #[
  -- 103 CMR 431.00 shall be maintained in the Superintendent's policy file, institutional policy file the resident library, and on each housing unit, the Crisis Unit and the Minimum Privilege Unit.
  ⟨.duty, "103 CMR 431.00", .yes, .no, "be maintained in the Superintendent's policy file, institutional policy file the resident library, and on each housing unit, the Crisis Unit and the Minimum Privilege Unit", [], (.fact "be maintained in the Superintendent's policy file, institutional policy file the resident library, and on each housing unit, the Crisis Unit and the Minimum Privilege Unit"), .review, 16283⟩
]
def art905 : Article := ⟨905,"103 CMR 431.05",art905p0⟩

-- 103 CMR 431.06 https://www.mass.gov/regulations/103-CMR-43100-observation-of-behavior-reports
def art906p0 : Array Rule := #[
  -- Behavior Review Committee (B.R.C.) - A three member board, appointed by the Superintendent, to conduct hearings for all observation of behavior reports processed.
  ⟨.statement, "", .yes, .no, "Behavior Review Committee (B.R.C.) - A three member board, appointed by the Superintendent, to conduct hearings for all observation of behavior reports processed.", [], (.fact "Behavior Review Committee (B.R.C.) - A three member board, appointed by the Superintendent, to conduct hearings for all observation of behavior reports processed."), .nonoperative, 16284⟩,
  -- Chairperson - The person appointed by the Superintendent to facilitate the observation of behavior process and sit as the Chairperson for all observation of behavior hearings.
  ⟨.statement, "", .yes, .no, "Chairperson - The person appointed by the Superintendent to facilitate the observation of behavior process and sit as the Chairperson for all observation of behavior hearings.", [], (.fact "Chairperson - The person appointed by the Superintendent to facilitate the observation of behavior process and sit as the Chairperson for all observation of behavior hearings."), .nonoperative, 16285⟩,
  -- The person should have knowledge and experience in the conduct of B.R.C proceedings.
  ⟨.procedure, "The person", .yes, .no, "have knowledge and experience in the conduct of B.R.C proceedings", [], (.fact "have knowledge and experience in the conduct of B.R.C proceedings"), .review, 16286⟩,
  -- Observation of Behavior Report (O.B.R.) - A report written by a staff member, on the appropriate form concerning inappropriate behavior of a resident.
  ⟨.statement, "", .yes, .no, "Observation of Behavior Report (O.B.R.) - A report written by a staff member, on the appropriate form concerning inappropriate behavior of a resident.", [], (.fact "Observation of Behavior Report (O.B.R.) - A report written by a staff member, on the appropriate form concerning inappropriate behavior of a resident."), .nonoperative, 16287⟩,
  -- Superintendent - The Chief Administrative Officer of the Massachusetts Treatment Center.
  ⟨.statement, "", .yes, .no, "Superintendent - The Chief Administrative Officer of the Massachusetts Treatment Center.", [], (.fact "Superintendent - The Chief Administrative Officer of the Massachusetts Treatment Center."), .nonoperative, 16288⟩,
  -- Resident - A person committed to the Treatment Center pursuant to M.G.L. c. 123A as a Sexually Dangerous Person.
  ⟨.statement, "", .yes, .no, "Resident - A person committed to the Treatment Center pursuant to M.G.L. c. 123A as a Sexually Dangerous Person.", [], (.fact "Resident - A person committed to the Treatment Center pursuant to M.G.L. c. 123A as a Sexually Dangerous Person."), .nonoperative, 16289⟩,
  -- Working Day - Monday through Friday, excluding holidays.
  ⟨.statement, "", .yes, .no, "Working Day - Monday through Friday, excluding holidays.", [], (.fact "Working Day - Monday through Friday, excluding holidays."), .nonoperative, 16290⟩
]
def art906 : Article := ⟨906,"103 CMR 431.06",art906p0⟩

-- 103 CMR 431.07 https://www.mass.gov/regulations/103-CMR-43100-observation-of-behavior-reports
def art907p0 : Array Rule := #[
  -- (1) Any employee may report a violation of the code of offenses and initiate the observation of behavior process in accordance with the procedures set forth in 103 CMR 431.07.
  ⟨.permission, "Any employee", .yes, .no, "report a violation of the code of offenses and initiate the observation of behavior process in accordance with the procedures set forth in 103 CMR 431.07", [], (.fact "report a violation of the code of offenses and initiate the observation of behavior process in accordance with the procedures set forth in 103 CMR 431.07"), .review, 16291⟩,
  -- The O.B.R. shall include a description of the incident, the specific rules(s) violated, any unusual resident behavior, any staff witnesses, any physical evidence and its disposition, any immediate action including the use of force, the reporting staff member's signature, and the date and time of the report.
  ⟨.inclusion, "The O.B.R", .yes, .no, "a description of the incident, the specific rules(s) violated, any unusual resident behavior, any staff witnesses, any physical evidence and its disposition, any immediate action including the use of force, the reporting staff member's signature, and the date and time of the report", [], (.fact "a description of the incident, the specific rules(s) violated, any unusual resident behavior, any staff witnesses, any physical evidence and its disposition, any immediate action including the use of force, the reporting staff member's signature, and the date and time of the report"), .review, 16292⟩,
  -- (2) Informal Handling. Informal handling of minor behavioral infractions is encouraged where appropriate.
  ⟨.statement, "", .yes, .no, "(2) Informal Handling. Informal handling of minor behavioral infractions is encouraged where appropriate.", [], (.fact "(2) Informal Handling. Informal handling of minor behavioral infractions is encouraged where appropriate."), .nonoperative, 16293⟩,
  -- Initiation of informal handling does not require a written O.B.R.
  ⟨.statement, "", .yes, .no, "Initiation of informal handling does not require a written O.B.R.", [], (.fact "Initiation of informal handling does not require a written O.B.R."), .nonoperative, 16294⟩,
  -- When an employee reasonably believes that formal handling of inappropriate behavior is not necessary, the employee may issue a warning or take other appropriate action and handle the matter informally.
  ⟨.permission, "the employee", (.fact "When an employee reasonably believes that formal handling of inappropriate behavior is not necessary"), .no, "issue a warning or take other appropriate action and handle the matter informally", [], (.fact "issue a warning or take other appropriate action and handle the matter informally"), .review, 16295⟩,
  -- Informal handling generally focuses on the immediate correction of an inappropriate behavior (e.g. clean up a messy room, address a hygiene problem, return to theunitif outside the unit without permission, etc.) Informal handling does not include the imposition of room restriction.
  ⟨.exclusion, "Informal handling generally focuses on the immediate correction of an inappropriate behavior (e.g. clean up a messy room, address a hygiene problem, return to theunitif outside the unit without permission, etc.) Informal handling", .yes, .no, "the imposition of room restriction", [], (.fact "the imposition of room restriction"), .review, 16296⟩,
  -- The employee may refer the matter to the resident's unit team for resolution.
  ⟨.permission, "The employee", .yes, .no, "refer the matter to the resident's unit team for resolution", [], (.fact "refer the matter to the resident's unit team for resolution"), .draft, 16297⟩,
  -- (3) Formal Handling. (a) Where informal handling is not appropriate, or where the resident has refused to cooperate with informal handling, the employee shall write an O.B.R. and forward it to the Shift Commander prior to the end of the employee's shift.
  ⟨.duty, "Formal Handling. (a) or the employee", (.both (.fact "Where informal handling is not appropriate") (.fact "where the resident has refused to cooperate with informal handling")), .no, "write an O.B.R. and forward it to the Shift Commander prior to the end of the employee's shift", [], (.fact "write an O.B.R. and forward it to the Shift Commander prior to the end of the employee's shift"), .review, 16298⟩,
  -- The O.B.R. shall conform with the requirements of 103 CMR 431.07(1).
  ⟨.duty, "The O.B.R", .yes, .no, "conform with the requirements of 103 CMR 431.07(1)", [], (.fact "conform with the requirements of 103 CMR 431.07(1)"), .review, 16299⟩,
  -- (b) The Shift Commander shall review the report and if necessary, refer the report back to the reporting staff person for clarification.
  ⟨.duty, "The Shift Commander", (.fact "if necessary, refer the report back to the reporting staff person for clarification"), .no, "review the report and", [], (.fact "review the report and"), .review, 16300⟩,
  -- The Shift Commander may make further investigation if deemed necessary.
  ⟨.permission, "The Shift Commander", (.fact "if deemed necessary"), .no, "make further investigation", [], (.fact "make further investigation"), .draft, 16301⟩,
  -- Any further investigation shall be commenced within 24 hours of the time the violation is reported and in the absence of exceptionalcircumstances, shall be completed without unreasonable delay.
  ⟨.duty, "Any further investigation", .yes, .no, "be commenced within 24 hours of the time the violation is reported and in the absence of exceptionalcircumstances, shall be completed without unreasonable delay", [⟨"within 24 hours",.le,24,1,"hour"⟩], (.fact "be commenced within 24 hours of the time the violation is reported and in the absence of exceptionalcircumstances, shall be completed without unreasonable delay"), .review, 16302⟩,
  -- No further investigation should be conducted by the employee who reported the incident.
  ⟨.procedure, "No further investigation", .yes, .no, "be conducted by the employee who reported the incident", [], (.fact "be conducted by the employee who reported the incident"), .review, 16303⟩,
  -- The Shift Commander may: 1. Handle the matter informally in consultation with the reporting staff person;
  ⟨.permission, "The Shift Commander", .yes, .no, "1. Handle the matter informally in consultation with the reporting staff person", [], (.fact "1. Handle the matter informally in consultation with the reporting staff person"), .review, 16304⟩,
  -- or 2. Have the O.B.R. processed and forwarded to the Behavior Review Committee.
  ⟨.statement, "", .yes, .no, "or 2. Have the O.B.R. processed and forwarded to the Behavior Review Committee.", [], (.fact "or 2. Have the O.B.R. processed and forwarded to the Behavior Review Committee."), .nonoperative, 16305⟩,
  -- (c) The Shift Commander may institutepre-hearingrestrictionsas provided by 103 CMR 431.08.
  ⟨.permission, "The Shift Commander", .yes, .no, "institutepre-hearingrestrictionsas provided by 103 CMR 431.08", [], (.fact "institutepre-hearingrestrictionsas provided by 103 CMR 431.08"), .review, 16306⟩,
  -- (d) Once the O.B.R. has been processed, the resident shall be provided with a copy of the O.B.R. within two working days of the observed behavior or two working days after the completion of an investigation that reveals the observation of behavior violation.
  ⟨.duty, "Once the O.B.R. has been processed, the resident", .yes, .no, "be provided with a copy of the O.B.R. within two working days of the observed behavior or two working days after the completion of an investigation that reveals the observation of behavior violation", [⟨"within two working days",.le,2,1,"working day"⟩], (.fact "be provided with a copy of the O.B.R. within two working days of the observed behavior or two working days after the completion of an investigation that reveals the observation of behavior violation"), .review, 16307⟩,
  -- The staff person serving the O.B.R. on the resident shall indicate service and the resident's acknowledgement or refusal of service.
  ⟨.duty, "The staff person serving the O.B.R. on the resident", .yes, .no, "indicate service and the resident's acknowledgement or refusal of service", [], (.fact "indicate service and the resident's acknowledgement or refusal of service"), .review, 16308⟩,
  -- With the O.B.R., the resident shall be provided the appropriate form for requesting representation, witnesses, evidence and tape recording.
  ⟨.duty, "With the O.B.R., the resident", .yes, .no, "be provided the appropriate form for requesting representation, witnesses, evidence and tape recording", [], (.fact "be provided the appropriate form for requesting representation, witnesses, evidence and tape recording"), .review, 16309⟩,
  -- The O.B.R. shall be forwarded to the B.R.C. at the same time it is provided to the resident.
  ⟨.duty, "The O.B.R", .yes, .no, "be forwarded to the B.R.C. at the same time it is provided to the resident", [], (.fact "be forwarded to the B.R.C. at the same time it is provided to the resident"), .review, 16310⟩,
  -- (e) In any case in which restitution or compensation may be an appropriate sanction, the Superintendent or designee shall provide the resident with an itemized list of damages or costs associated with or resulting from the resident's misconduct.
  ⟨.permission, "In any case in", (.fact "which restitution or compensation"), .no, "be an appropriate sanction, the Superintendent or designee shall provide the resident with an itemized list of damages or costs associated with or resulting from the resident's misconduct", [], (.fact "be an appropriate sanction, the Superintendent or designee shall provide the resident with an itemized list of damages or costs associated with or resulting from the resident's misconduct"), .review, 16311⟩,
  -- The itemized list ofdamages shall be provided to the resident within a reasonable time, but not less than 24 hours before the proceeding before the B.R.C. (f) The unit officer shall note in the unit log the number of the O.B.R., the resident's name, the behavior observed, the reporting officer, and any restrictions which were imposed.
  ⟨.duty, "The itemized list ofdamages", .yes, .no, "be provided to the resident within a reasonable time, but not less than 24 hours before the proceeding before the B.R.C. (f) The unit officer shall note in the unit log the number of the O.B.R., the resident's name, the behavior observed, the reporting officer, and any restrictions which were imposed", [⟨"not less than 24 hours",.ge,24,1,"hour"⟩], (.fact "be provided to the resident within a reasonable time, but not less than 24 hours before the proceeding before the B.R.C. (f) The unit officer shall note in the unit log the number of the O.B.R., the resident's name, the behavior observed, the reporting officer, and any restrictions which were imposed"), .review, 16312⟩,
  -- Any modifications to a restriction shall also be noted in the unit log book.
  ⟨.duty, "Any modifications to a restriction", .yes, .no, "also be noted in the unit log book", [], (.fact "also be noted in the unit log book"), .draft, 16313⟩
]
def art907 : Article := ⟨907,"103 CMR 431.07",art907p0⟩

-- 103 CMR 431.08 https://www.mass.gov/regulations/103-CMR-43100-observation-of-behavior-reports
def art908p0 : Array Rule := #[
  -- (1) Where necessaryto maintain the good order of the institution or to protect the safetyofresidents or staff, the resident may be restricted pursuant to the provision of 103 CMR 431.08, either pending investigation of an incident or after the issuance of an O.B.R.
  ⟨.permission, "the resident", (.fact "Where necessaryto maintain the good order of the institution or to protect the safetyofresidents or staff"), .no, "be restricted pursuant to the provision of 103 CMR 431.08, either pending investigation of an incident or after the issuance of an O.B.R", [], (.fact "be restricted pursuant to the provision of 103 CMR 431.08, either pending investigation of an incident or after the issuance of an O.B.R"), .review, 16314⟩,
  -- (2) Placement of the resident in the Minimum Privilege Unit pending investigation shall be in accordance with the provisions ofMassachusettsTreatmentCenter423.08(2)(b) and prior to a B.R.C hearing shall be in accordance with the provisions of Massachusetts Treatment Center 423.08(2)(a).
  ⟨.duty, "Placement of the resident in the Minimum Privilege Unit pending investigation", .yes, .no, "be in accordance with the provisions ofMassachusettsTreatmentCenter423.08(2)(b) and prior to a B.R.C hearing shall be in accordance with the provisions of Massachusetts Treatment Center 423.08(2)(a)", [], (.fact "be in accordance with the provisions ofMassachusettsTreatmentCenter423.08(2)(b) and prior to a B.R.C hearing shall be in accordance with the provisions of Massachusetts Treatment Center 423.08(2)(a)"), .review, 16315⟩,
  -- (3) The Shift Commander may authorize placing a resident on restriction (room, unit, program, etc.) pending investigation or after the issuance ofanO.B.R.
  ⟨.permission, "The Shift Commander", .yes, .no, "authorize placing a resident on restriction (room, unit, program, etc.) pending investigation or after the issuance ofanO.B.R", [], (.fact "authorize placing a resident on restriction (room, unit, program, etc.) pending investigation or after the issuance ofanO.B.R"), .review, 16316⟩,
  -- Anyrestrictions imposed on the resident shall be noted on the O.B.R., or if pending investigation, upon an incident report.
  ⟨.duty, "Anyrestrictions imposed on the resident", (.fact "if pending investigation, upon an incident report"), .no, "be noted on the O.B.R., or", [], (.fact "be noted on the O.B.R., or"), .review, 16317⟩,
  -- The Superintendent or designee will review daily each resident so restricted and remove or modify such restrictions as appropriate.
  ⟨.procedure, "The Superintendent or designee", .yes, .no, "review daily each resident so restricted and remove or modify such restrictions as appropriate", [], (.fact "review daily each resident so restricted and remove or modify such restrictions as appropriate"), .review, 16318⟩
]
def art908 : Article := ⟨908,"103 CMR 431.08",art908p0⟩

-- 103 CMR 431.09 https://www.mass.gov/regulations/103-CMR-43100-observation-of-behavior-reports
def art909p0 : Array Rule := #[
  -- (1) Composition and General Powers of the B.R.C. (a) The B.R.C. shallconsist ofthree persons appointed by the Superintendent;
  ⟨.statement, "", .yes, .no, "(1) Composition and General Powers of the B.R.C. (a) The B.R.C. shallconsist ofthree persons appointed by the Superintendent;", [], (.fact "(1) Composition and General Powers of the B.R.C. (a) The B.R.C. shallconsist ofthree persons appointed by the Superintendent;"), .nonoperative, 16319⟩,
  -- one security staff member, one clinician and one program staff member.
  ⟨.statement, "", .yes, .no, "one security staff member, one clinician and one program staff member.", [], (.fact "one security staff member, one clinician and one program staff member."), .nonoperative, 16320⟩,
  -- (b) The Superintendent or designee shall appoint one of the three members of the B.R.C. as Chairperson.
  ⟨.duty, "The Superintendent or designee", .yes, .no, "appoint one of the three members of the B.R.C. as Chairperson", [], (.fact "appoint one of the three members of the B.R.C. as Chairperson"), .draft, 16321⟩,
  -- The Chairperson shall govern the conduct of every phase of the hearingincluding, but not limited to, the interpretation and construction of 103 CMR 431.00 and the conduct of all parties.
  ⟨.duty, "The Chairperson", .yes, .no, "govern the conduct of every phase of the hearingincluding, but not limited to, the interpretation and construction of 103 CMR 431.00 and the conduct of all parties", [], (.fact "govern the conduct of every phase of the hearingincluding, but not limited to, the interpretation and construction of 103 CMR 431.00 and the conduct of all parties"), .review, 16322⟩,
  -- The Chairperson may call an executive session at any time to consider procedures.
  ⟨.permission, "The Chairperson", .yes, .no, "call an executive session at any time to consider procedures", [], (.fact "call an executive session at any time to consider procedures"), .draft, 16323⟩,
  -- (c) The B.R.C. shall be impartial.
  ⟨.duty, "The B.R.C", .yes, .no, "be impartial", [], (.fact "be impartial"), .review, 16324⟩,
  -- The resident may challenge the impartiality of a member of the B.R.C. Ifthe resident challenges the impartialityofa member of the B.R.C., the Chairperson shall determine if the resident has stated substantial reasons to support the claim.
  ⟨.permission, "The resident", (.fact "if the resident has stated substantial reasons to support the claim"), .no, "challenge the impartiality of a member of the B.R.C. Ifthe resident challenges the impartialityofa member of the B.R.C., the Chairperson shall determine", [], (.fact "challenge the impartiality of a member of the B.R.C. Ifthe resident challenges the impartialityofa member of the B.R.C., the Chairperson shall determine"), .review, 16325⟩,
  -- For example, a witness to the event at issue should not sit as a member of the B.R.C. If the Chairperson determines that a member of the B.R.C. should be removed, the Superintendent or designee shall designate a replacement as soon as practicable.
  ⟨.duty, "For example, a witness to the event at issue should not sit as a member of the B.R.C. the Superintendent or designee", (.fact "If the Chairperson determines that a member of the B.R.C. should be removed"), .no, "designate a replacement as soon as practicable", [], (.fact "designate a replacement as soon as practicable"), .review, 16326⟩,
  -- (d) The B.R.C. shall not be bound by the rules of evidence observed by the courts of the Commonwealth.
  ⟨.ban, "The B.R.C", .yes, .no, "be bound by the rules of evidence observed by the courts of the Commonwealth", [], (.fact "be bound by the rules of evidence observed by the courts of the Commonwealth"), .review, 16327⟩,
  -- (e) All parties, counsel, witnesses or other persons present at a B.R.C. hearing shall conduct themselves in a professional manner consistent with the standards of decorum commonly observed in the courts of the Commonwealth.
  ⟨.duty, "All parties, counsel, witnesses or other persons present at a B.R.C. hearing", .yes, .no, "conduct themselves in a professional manner consistent with the standards of decorum commonly observed in the courts of the Commonwealth", [], (.fact "conduct themselves in a professional manner consistent with the standards of decorum commonly observed in the courts of the Commonwealth"), .draft, 16328⟩,
  -- The Chairperson may take whatever appropriate actions are necessary to conduct a hearing when confronted with the improper conduct of any participant.
  ⟨.permission, "The Chairperson", (.fact "when confronted with the improper conduct of any participant"), .no, "take whatever appropriate actions are necessary to conduct a hearing", [], (.fact "take whatever appropriate actions are necessary to conduct a hearing"), .draft, 16329⟩,
  -- (f) The B.R.C. shall make findings of fact, determine guilt or innocence, and impose sanctions and recommendations.
  ⟨.duty, "The B.R.C", .yes, .no, "make findings of fact, determine guilt or innocence, and impose sanctions and recommendations", [], (.fact "make findings of fact, determine guilt or innocence, and impose sanctions and recommendations"), .review, 16330⟩,
  -- (2) Scheduling. (a) Residents charged withrules violations shallbe scheduled for a hearing by the B.R.C. within sevendays (excludingweekends and holidays) after the alleged violation or the completion ofany investigation.
  ⟨.statement, "", .yes, .no, "(2) Scheduling. (a) Residents charged withrules violations shallbe scheduled for a hearing by the B.R.C. within sevendays (excludingweekends and holidays) after the alleged violation or the completion ofany investigation.", [], (.fact "(2) Scheduling. (a) Residents charged withrules violations shallbe scheduled for a hearing by the B.R.C. within sevendays (excludingweekends and holidays) after the alleged violation or the completion ofany investigation."), .nonoperative, 16331⟩,
  -- The resident will receive at least 24 hours notice of the date, time and locationofthe hearing.
  ⟨.procedure, "The resident", .yes, .no, "receive at least 24 hours notice of the date, time and locationofthe hearing", [⟨"at least 24 hours",.ge,24,1,"hour"⟩], (.fact "receive at least 24 hours notice of the date, time and locationofthe hearing"), .review, 16332⟩,
  -- (b) If, for good cause, either the B.R.C. or the resident is unable to meet on the prearranged date, a new hearing will be scheduled.
  ⟨.procedure, "for good cause, either the B.R.C. or the resident is unable to meet on the prearranged date, a new hearing", (.fact "If"), .no, "be scheduled", [], (.fact "be scheduled"), .review, 16333⟩,
  -- In the event that the resident does not report to a scheduled hearing, and he has provided no reasonable explanation for this absence, the B.R.C. is authorized to proceed without the resident being present.
  ⟨.permission, "and he has provided no reasonable explanation for this absence, the B.R.C", (.fact "In the event that the resident does not report to a scheduled hearing"), .no, "proceed without the resident being present", [], (.fact "proceed without the resident being present"), .review, 16334⟩,
  -- (c) The resident may waive the right to a hearing.
  ⟨.permission, "The resident", .yes, .no, "waive the right to a hearing", [], (.fact "waive the right to a hearing"), .draft, 16335⟩,
  -- The waiver shall be on the appropriate form.
  ⟨.duty, "The waiver", .yes, .no, "be on the appropriate form", [], (.fact "be on the appropriate form"), .review, 16336⟩,
  -- The resident shall forward the form to the B.R.C., which shall provide a copy to the Deputy Superintendent of Operations, who will review the waiver.
  ⟨.duty, "The resident", .yes, .no, "forward the form to the B.R.C., which shall provide a copy to the Deputy Superintendent of Operations, who will review the waiver", [], (.fact "forward the form to the B.R.C., which shall provide a copy to the Deputy Superintendent of Operations, who will review the waiver"), .review, 16337⟩,
  -- A waiver shall be deemed an admission that the O.B.R. is accurate.
  ⟨.construction, "A waiver", .yes, .no, "shall be deemed an admission that the O.B.R. is accurate", [], (.fact "shall be deemed an admission that the O.B.R. is accurate"), .review, 16338⟩,
  -- In this case, the B.R.C. will meet for the purpose of considering and imposing sanctions.
  ⟨.procedure, "In this case, the B.R.C", .yes, .no, "meet for the purpose of considering and imposing sanctions", [], (.fact "meet for the purpose of considering and imposing sanctions"), .review, 16339⟩,
  -- (3) Witnesses. (a) At the request of the resident, the reporting staff person shall be present at the scheduled hearing except when the B.R.C. Chairperson determines that the reporting person is unavailable for a prolonged period oftime or other good cause.
  ⟨.duty, "Witnesses. (a) At the request of the resident, the reporting staff person", .yes, (.fact "except when the B.R.C. Chairperson determines that the reporting person is unavailable for a prolonged period oftime or other good cause"), "be present at the scheduled hearing", [], (.fact "be present at the scheduled hearing"), .review, 16340⟩,
  -- If the resident does not request the presence of the reporting staff person, the Chairperson may, at his discretion, accept the reporting staff person's statements in his report as true, provided that the report is based on the staff person's eyewitness account or personal knowledge.
  ⟨.permission, "the Chairperson", (.both (.fact "If the resident does not request the presence of the reporting staff person") (.fact "provided that the report is based on the staff person's eyewitness account or personal knowledge")), .no, "at his discretion, accept the reporting staff person's statements in his report as true", [], (.fact "at his discretion, accept the reporting staff person's statements in his report as true"), .review, 16341⟩,
  -- Further, such statements in the report may be considered by the B.R.C. in making its findings.
  ⟨.permission, "Further, such statements in the report", .yes, .no, "be considered by the B.R.C. in making its findings", [], (.fact "be considered by the B.R.C. in making its findings"), .review, 16342⟩
]
def art909p1 : Array Rule := #[
  -- Any determination of unavailability shall be in writing and shall be reviewed by the Superintendent or designee prior to the commencement of the hearing.
  ⟨.duty, "Any determination of unavailability", .yes, .no, "be in writing and shall be reviewed by the Superintendent or designee prior to the commencement of the hearing", [], (.both (.fact "be in writing") (.fact "be reviewed by the Superintendent or designee prior to the commencement of the hearing")), .review, 16343⟩,
  -- The Superintendent or designee may approve the determination or disapprove it and require scheduling of the hearing at a time when the staff person will be available.
  ⟨.permission, "The Superintendent or designee", (.fact "when the staff person will be available"), .no, "approve the determination or disapprove it and require scheduling of the hearing at a time", [], (.fact "approve the determination or disapprove it and require scheduling of the hearing at a time"), .review, 16344⟩,
  -- (b) The resident, within 48 hours of receiving the O.B.R., may, in writing, inform the B.R.C. Chairperson of the individual(s) (staff and residents) he isrequestingappearatthe Behavior Review Committee proceeding.
  ⟨.permission, "The resident, within 48 hours of receiving the O.B.R", .yes, .no, "in writing, inform the B.R.C. Chairperson of the individual(s) (staff and residents) he isrequestingappearatthe Behavior Review Committee proceeding", [⟨"within 48 hours",.le,48,1,"hour"⟩], (.fact "in writing, inform the B.R.C. Chairperson of the individual(s) (staff and residents) he isrequestingappearatthe Behavior Review Committee proceeding"), .review, 16345⟩,
  -- The resident shallprovide a brief summary of the anticipated testimony of each witness requested.
  ⟨.statement, "", .yes, .no, "The resident shallprovide a brief summary of the anticipated testimony of each witness requested.", [], (.fact "The resident shallprovide a brief summary of the anticipated testimony of each witness requested."), .nonoperative, 16346⟩,
  -- At the hearing, the Chairperson shall rule onthe request to call witnesses as provided by 103 CMR 431.09(5)(d).
  ⟨.duty, "At the hearing, the Chairperson", .yes, .no, "rule onthe request to call witnesses as provided by 103 CMR 431.09(5)(d)", [], (.fact "rule onthe request to call witnesses as provided by 103 CMR 431.09(5)(d)"), .review, 16347⟩,
  -- (4) Representation of Residents and Recording of Proceedings.
  ⟨.statement, "", .yes, .no, "(4) Representation of Residents and Recording of Proceedings.", [], (.fact "(4) Representation of Residents and Recording of Proceedings."), .nonoperative, 16348⟩,
  -- (a) The resident may be represented by an attorney or law student at the hearing.
  ⟨.permission, "The resident", .yes, .no, "be represented by an attorney or law student at the hearing", [], (.fact "be represented by an attorney or law student at the hearing"), .review, 16349⟩,
  -- It is the resident's responsibility to secure such representation and the Chairperson shall afford him the opportunity to do so.
  ⟨.duty, "It is the resident's responsibility to secure such representation and the Chairperson", .yes, .no, "afford him the opportunity to do so", [], (.fact "afford him the opportunity to do so"), .draft, 16350⟩,
  -- It shall be the resident's responsibility to inform his representative of the scheduled time of the hearing.
  ⟨.construction, "It", .yes, .no, "be the resident's responsibility to inform his representative of the scheduled time of the hearing", [], (.fact "be the resident's responsibility to inform his representative of the scheduled time of the hearing"), .review, 16351⟩,
  -- The Chairperson will reschedule the hearing once at the request of the attorney or law student.
  ⟨.procedure, "The Chairperson", .yes, .no, "reschedule the hearing once at the request of the attorney or law student", [], (.fact "reschedule the hearing once at the request of the attorney or law student"), .review, 16352⟩,
  -- The Chairperson may, but is under no obligation to, reschedule a hearing a second time to accommodate the legal representative's schedule.
  ⟨.permission, "The Chairperson", .yes, .no, "but is under no obligation to, reschedule a hearing a second time to accommodate the legal representative's schedule", [], (.fact "but is under no obligation to, reschedule a hearing a second time to accommodate the legal representative's schedule"), .draft, 16353⟩,
  -- The resident may be represented by another resident only under the following circumstances: 1.
  ⟨.permission, "The resident", .yes, .no, "be represented by another resident only under the following circumstances: 1", [], (.fact "be represented by another resident only under the following circumstances: 1"), .review, 16354⟩,
  -- In matters involving a greatest severity or high category offense as set forth in 103 CMR 431.11, the resident demonstrates thathehasmadereasonable efforts to secure representation by an attorney or law student and that he has been unable to secure such representation;
  ⟨.statement, "", .yes, .no, "In matters involving a greatest severity or high category offense as set forth in 103 CMR 431.11, the resident demonstrates thathehasmadereasonable efforts to secure representation by an attorney or law student and that he has been unable to secure such representation;", [], (.fact "In matters involving a greatest severity or high category offense as set forth in 103 CMR 431.11, the resident demonstrates thathehasmadereasonable efforts to secure representation by an attorney or law student and that he has been unable to secure such representation;"), .nonoperative, 16355⟩,
  -- and 2. The proposed resident advocate holds a privilege level above the lowest privilege level;
  ⟨.statement, "", .yes, .no, "and 2. The proposed resident advocate holds a privilege level above the lowest privilege level;", [], (.fact "and 2. The proposed resident advocate holds a privilege level above the lowest privilege level;"), .nonoperative, 16356⟩,
  -- and 3. The Chairperson determines, after consultation with appropriate clinical staff, that there would be no clinical contraindications to permitting the proposed resident advocate access to any records to be considered by the B.R.C;
  ⟨.statement, "", .yes, .no, "and 3. The Chairperson determines, after consultation with appropriate clinical staff, that there would be no clinical contraindications to permitting the proposed resident advocate access to any records to be considered by the B.R.C;", [], (.fact "and 3. The Chairperson determines, after consultation with appropriate clinical staff, that there would be no clinical contraindications to permitting the proposed resident advocate access to any records to be considered by the B.R.C;"), .nonoperative, 16357⟩,
  -- and 4. The Chairperson determines, after consultation with appropriate security staff, that there are no security concerns that would preclude appointment of the proposed resident advocate;
  ⟨.statement, "", .yes, .no, "and 4. The Chairperson determines, after consultation with appropriate security staff, that there are no security concerns that would preclude appointment of the proposed resident advocate;", [], (.fact "and 4. The Chairperson determines, after consultation with appropriate security staff, that there are no security concerns that would preclude appointment of the proposed resident advocate;"), .nonoperative, 16358⟩,
  -- and 5. The resident advocate shall not receive any compensation in any form for such services;
  ⟨.ban, "and 5. The resident advocate", .yes, .no, "receive any compensation in any form for such services", [], (.fact "receive any compensation in any form for such services"), .review, 16359⟩,
  -- and 6. The resident advocate shall conduct himself in a manner consistent with standards of decorum commonly observed in the courts of the Commonwealth.
  ⟨.duty, "and 6. The resident advocate", .yes, .no, "conduct himself in a manner consistent with standards of decorum commonly observed in the courts of the Commonwealth", [], (.fact "conduct himself in a manner consistent with standards of decorum commonly observed in the courts of the Commonwealth"), .review, 16360⟩,
  -- If the resident fails to conduct himself in such manner during the course of his representation, the Chairperson may disqualify him from continuing the representation.
  ⟨.permission, "the Chairperson", (.fact "If the resident fails to conduct himself in such manner during the course of his representation"), .no, "disqualify him from continuing the representation", [], (.fact "disqualify him from continuing the representation"), .draft, 16361⟩,
  -- (b) Where the resident is illiterate or not capable of collecting and presenting evidence on his own behalf, and where the resident has been unable to secure representation as set forth in 103 CMR 431.09(4)(a), the Superintendent will designate a staff member to assist the resident.
  ⟨.procedure, "and the Superintendent", (.both (.fact "Where the resident is illiterate or not capable of collecting and presenting evidence on his own behalf") (.fact "where the resident has been unable to secure representation as set forth in 103 CMR 431.09(4)(a)")), .no, "designate a staff member to assist the resident", [], (.fact "designate a staff member to assist the resident"), .review, 16362⟩,
  -- In this instance, the resident will not be allowed to cross-examine witnesses, but the designated staff person may cross-examine witnesses identified by the resident.
  ⟨.permission, "In this instance, the resident will not be allowed to cross-examine witnesses, but the designated staff person", .yes, .no, "cross-examine witnesses identified by the resident", [], (.fact "cross-examine witnesses identified by the resident"), .draft, 16363⟩,
  -- (c) Either the Chairperson or the resident may elect to record the hearing by use of a tape recorder.
  ⟨.permission, "Either the Chairperson or the resident", .yes, .no, "elect to record the hearing by use of a tape recorder", [], (.fact "elect to record the hearing by use of a tape recorder"), .draft, 16364⟩,
  -- A resident requesting recording must follow the provisions of the Treatment Center Audio Taping Procedure.
  ⟨.duty, "A resident requesting recording", .yes, .no, "follow the provisions of the Treatment Center Audio Taping Procedure", [], (.fact "follow the provisions of the Treatment Center Audio Taping Procedure"), .draft, 16365⟩,
  -- (5) Conduct of the Hearing. (a) At the beginning of a hearing on an offense which has been or may be referred to the district attorney for prosecution, the Chairperson shall advise the resident that he has the right to remain silent and that anything he says during the hearing may be used against him in a court of law.
  ⟨.permission, "Conduct of the Hearing. (a) At the beginning of a hearing on an offense", (.fact "which has been or"), .no, "be referred to the district attorney for prosecution, the Chairperson shall advise the resident that he has the right to remain silent and that anything he says during the hearing may be used against him in a court of law", [], (.fact "be referred to the district attorney for prosecution, the Chairperson shall advise the resident that he has the right to remain silent and that anything he says during the hearing may be used against him in a court of law"), .review, 16366⟩
]
def art909p2 : Array Rule := #[
  -- The Chairperson shall then read the charges to the resident and ask the resident if he wishes to admit or deny the charges.
  ⟨.duty, "The Chairperson", (.fact "if he wishes to admit or deny the charges"), .no, "then read the charges to the resident and ask the resident", [], (.fact "then read the charges to the resident and ask the resident"), .review, 16367⟩,
  -- If the resident admits the charges, the Chairperson may immediately consider evidence of mitigating or aggravating circumstances, then close the proceeding for deliberation.
  ⟨.permission, "the Chairperson", (.fact "If the resident admits the charges"), .no, "immediately consider evidence of mitigating or aggravating circumstances, then close the proceeding for deliberation", [], (.fact "immediately consider evidence of mitigating or aggravating circumstances, then close the proceeding for deliberation"), .review, 16368⟩,
  -- (b) If the resident does not admit the charges, the Chairperson shall conduct a fact finding hearing at which the B.R.C. may consider written, oral and physical evidence.
  ⟨.duty, "the Chairperson", (.fact "If the resident does not admit the charges"), .no, "conduct a fact finding hearing at which the B.R.C. may consider written, oral and physical evidence", [], (.fact "conduct a fact finding hearing at which the B.R.C. may consider written, oral and physical evidence"), .review, 16369⟩,
  -- All evidence shall be presented in the presence of the resident, except informant information which shall be presented in accordance with the provisions of 103 CMR 431.09(6).
  ⟨.duty, "All evidence", .yes, (.fact "except informant information which shall be presented in accordance with the provisions of 103 CMR 431.09(6)"), "be presented in the presence of the resident", [], (.fact "be presented in the presence of the resident"), .review, 16370⟩,
  -- (c) The resident shall be allowed, but shall not be compelled, to make an oral statement or to present a written statement in his own defense or in mitigation of sanction.
  ⟨.duty, "The resident", .yes, .no, "be allowed, but shall not be compelled, to make an oral statement or to present a written statement in his own defense or in mitigation of sanction", [], (.fact "be allowed, but shall not be compelled, to make an oral statement or to present a written statement in his own defense or in mitigation of sanction"), .review, 16371⟩,
  -- A resident's silence may be used to draw an adverse inference against him, but his silence shall not be the sole basis for a guilty finding.
  ⟨.permission, "A resident's silence", .yes, .no, "be used to draw an adverse inference against him, but his silence shall not be the sole basis for a guilty finding", [], (.fact "be used to draw an adverse inference against him, but his silence shall not be the sole basis for a guilty finding"), .review, 16372⟩,
  -- (d) The Chairperson shall allow the resident to call, question and cross-examine witnesses in his defense or to present other evidence, when permitting him to do so will not be unduly hazardous to personal or institutional safety.
  ⟨.duty, "The Chairperson", (.fact "when permitting him to do so will not be unduly hazardous to personal or institutional safety"), .no, "allow the resident to call, question and cross-examine witnesses in his defense or to present other evidence", [], (.fact "allow the resident to call, question and cross-examine witnesses in his defense or to present other evidence"), .review, 16373⟩,
  -- The factors that the Chairperson may consider when ruling on a resident's request to call witnesses, question witnesses, cross-examine witnesses or offer other documentary or physical evidence shall include, but not be limited to, the following: 1.
  ⟨.permission, "The factors", (.both (.fact "when ruling on a resident's request to call witnesses, question witnesses, cross-examine witnesses or offer other documentary or physical evidence shall include, but not be limited to, the following: 1") (.fact "that the Chairperson")), .no, "consider", [], (.fact "consider"), .review, 16374⟩,
  -- Relevance; 2. Whether the evidence is cumulative or repetitive;
  ⟨.statement, "", .yes, .no, "Relevance; 2. Whether the evidence is cumulative or repetitive;", [], (.fact "Relevance; 2. Whether the evidence is cumulative or repetitive;"), .nonoperative, 16375⟩,
  -- 3. Hazards presented by an individual case;
  ⟨.statement, "", .yes, .no, "3. Hazards presented by an individual case;", [], (.fact "3. Hazards presented by an individual case;"), .nonoperative, 16376⟩,
  -- 4. Unavailability of the reporting staff person or other staffpersonfor a prolonged period of time due to illness, vacation or other authorized absence, of for other good cause;
  ⟨.statement, "", .yes, .no, "4. Unavailability of the reporting staff person or other staffpersonfor a prolonged period of time due to illness, vacation or other authorized absence, of for other good cause;", [], (.fact "4. Unavailability of the reporting staff person or other staffpersonfor a prolonged period of time due to illness, vacation or other authorized absence, of for other good cause;"), .nonoperative, 16377⟩,
  -- 5. Failure of the resident to provide a summary of the expected testimony of a proposed witness.
  ⟨.statement, "", .yes, .no, "5. Failure of the resident to provide a summary of the expected testimony of a proposed witness.", [], (.fact "5. Failure of the resident to provide a summary of the expected testimony of a proposed witness."), .nonoperative, 16378⟩,
  -- The reasons for denying a resident's request to call witnesses, or offer documentary or physical evidence shall be stated in writing in the B.R.C. Hearing Report.
  ⟨.duty, "The reasons for denying a resident's request to call witnesses, or offer documentary or physical evidence", .yes, .no, "be stated in writing in the B.R.C. Hearing Report", [], (.fact "be stated in writing in the B.R.C. Hearing Report"), .review, 16379⟩,
  -- The resident may submit a written statement from any witness requested by the resident who is not permitted to attend the hearing.
  ⟨.permission, "The resident", .yes, .no, "submit a written statement from any witness requested by the resident who is not permitted to attend the hearing", [], (.fact "submit a written statement from any witness requested by the resident who is not permitted to attend the hearing"), .draft, 16380⟩,
  -- (e) The B.R.C., at its discretion, may call and question witnesses on its own motion.
  ⟨.permission, "The B.R.C., at its discretion", .yes, .no, "call and question witnesses on its own motion", [], (.fact "call and question witnesses on its own motion"), .review, 16381⟩,
  -- The Chairperson may continue a hearing at his discretion.
  ⟨.permission, "The Chairperson", .yes, .no, "continue a hearing at his discretion", [], (.fact "continue a hearing at his discretion"), .draft, 16382⟩,
  -- (f) The B.R.C. may exclude any person from the hearing who fails to conduct himself in a manner consistent with standards of decorum commonlyobservedinthecourts of the Commonwealth.
  ⟨.permission, "The B.R.C", .yes, .no, "exclude any person from the hearing who fails to conduct himself in a manner consistent with standards of decorum commonlyobservedinthecourts of the Commonwealth", [], (.fact "exclude any person from the hearing who fails to conduct himself in a manner consistent with standards of decorum commonlyobservedinthecourts of the Commonwealth"), .draft, 16383⟩,
  -- The reasons for excluding any person from the hearing shallbe stated in writing in the B.R.C. Hearing Report.
  ⟨.statement, "", .yes, .no, "The reasons for excluding any person from the hearing shallbe stated in writing in the B.R.C. Hearing Report.", [], (.fact "The reasons for excluding any person from the hearing shallbe stated in writing in the B.R.C. Hearing Report."), .nonoperative, 16384⟩,
  -- (6) Procedures for the Use of Informant Information.
  ⟨.statement, "", .yes, .no, "(6) Procedures for the Use of Informant Information.", [], (.fact "(6) Procedures for the Use of Informant Information."), .nonoperative, 16385⟩,
  -- In cases involving informant information, the Chairperson may consider documentary evidence and/or testimony which is not presented in the presence of the resident or his representative only if, after viewing and/or hearing such documentary evidence or testimony, the Chairperson has:
  ⟨.permission, "In cases involving informant information, the Chairperson", (.fact "only if, after viewing and/or hearing such documentary evidence or testimony, the Chairperson has"), .no, "consider documentary evidence and/or testimony which is not presented in the presence of the resident or his representative", [], (.fact "consider documentary evidence and/or testimony which is not presented in the presence of the resident or his representative"), .review, 16386⟩,
  -- (a) Made a finding that the informant is reliable and the information is credible.
  ⟨.statement, "", .yes, .no, "(a) Made a finding that the informant is reliable and the information is credible.", [], (.fact "(a) Made a finding that the informant is reliable and the information is credible."), .nonoperative, 16387⟩,
  -- This finding shall be included in the record and should contain the following information: 1. the facts uponwhichthe Chairpersonbased his conclusion that the informant was reliable and that the information was credible;
  ⟨.duty, "This finding", .yes, .no, "be included in the record and should contain the following information: 1. the facts uponwhichthe Chairpersonbased his conclusion that the informant was reliable and that the information was credible", [], (.fact "be included in the record and should contain the following information: 1. the facts uponwhichthe Chairpersonbased his conclusion that the informant was reliable and that the information was credible"), .review, 16388⟩,
  -- 2. a statement of the information provided by the informant as specific as is possible without creating a substantial risk of disclosing the identity of the informant.
  ⟨.statement, "", .yes, .no, "2. a statement of the information provided by the informant as specific as is possible without creating a substantial risk of disclosing the identity of the informant.", [], (.fact "2. a statement of the information provided by the informant as specific as is possible without creating a substantial risk of disclosing the identity of the informant."), .nonoperative, 16389⟩,
  -- The statement should demonstrate that the informant had personal knowledge of the information he provided;
  ⟨.procedure, "The statement", .yes, .no, "demonstrate that the informant had personal knowledge of the information he provided", [], (.fact "demonstrate that the informant had personal knowledge of the information he provided"), .review, 16390⟩
]
def art909p3 : Array Rule := #[
  -- (b) Made a finding that the disclosure of the documentary evidence or testimony provided by the informant to the resident or his representative would create a substantial risk of harm to the informant, to any other person, or to the security of the institution;
  ⟨.statement, "", .yes, .no, "(b) Made a finding that the disclosure of the documentary evidence or testimony provided by the informant to the resident or his representative would create a substantial risk of harm to the informant, to any other person, or to the security of the institution;", [], (.fact "(b) Made a finding that the disclosure of the documentary evidence or testimony provided by the informant to the resident or his representative would create a substantial risk of harm to the informant, to any other person, or to the security of the institution;"), .nonoperative, 16391⟩,
  -- The Chairperson shall present a summary of the informant information to the resident at the hearing.
  ⟨.duty, "The Chairperson", .yes, .no, "present a summary of the informant information to the resident at the hearing", [], (.fact "present a summary of the informant information to the resident at the hearing"), .draft, 16392⟩,
  -- Such a presentation may, however, be foregone in cases where disclosure of the information in any greater detail than that which is contained in the O.B.R. itself would create a substantial risk of disclosing the identity of the informant.
  ⟨.permission, "Such a presentation", (.fact "where disclosure of the information in any greater detail than that which is contained in the O.B.R. itself would create a substantial risk of disclosing the identity of the informant"), .no, "however, be foregone in cases", [], (.fact "however, be foregone in cases"), .draft, 16393⟩,
  -- The Chairperson may consider informant information and base the findings in 103 CMR 431.09(5)(a) oninformationwhichis limited to oral or written hearsay evidence.
  ⟨.permission, "The Chairperson", .yes, .no, "consider informant information and base the findings in 103 CMR 431.09(5)(a) oninformationwhichis limited to oral or written hearsay evidence", [], (.fact "consider informant information and base the findings in 103 CMR 431.09(5)(a) oninformationwhichis limited to oral or written hearsay evidence"), .review, 16394⟩,
  -- The B.R.C. shall not be required to interview the informant in person.
  ⟨.ban, "The B.R.C", .yes, .no, "be required to interview the informant in person", [], (.fact "be required to interview the informant in person"), .review, 16395⟩,
  -- (7) Deliberation and Decision. (a) At the close of the presentation of the evidence, the resident shallbe excused fromthe room.
  ⟨.statement, "", .yes, .no, "(7) Deliberation and Decision. (a) At the close of the presentation of the evidence, the resident shallbe excused fromthe room.", [], (.fact "(7) Deliberation and Decision. (a) At the close of the presentation of the evidence, the resident shallbe excused fromthe room."), .nonoperative, 16396⟩,
  -- The members of the B.R.C. shall confer to determine on the basis solely of information obtained in the hearing process, including staff reports, the statements of the resident charged, and evidence derived from the witnesses and documents, whether it is more likely than not that the incident occurred as reported and shall make a determination.
  ⟨.duty, "The members of the B.R.C", .yes, .no, "confer to determine on the basis solely of information obtained in the hearing process, including staff reports, the statements of the resident charged, and evidence derived from the witnesses and documents, whether it is more likely than not that the incident occurred as reported and shall make a determination", [], (.both (.fact "confer to determine on the basis solely of information obtained in the hearing process, including staff reports, the statements of the resident charged, and evidence derived from the witnesses and documents, whether it is more likely than not that the incident occurred as reported") (.fact "make a determination")), .review, 16397⟩,
  -- The determination will be made by majority vote of the B.R.C. (b) If the resident is found guilty, the B.R.C. may impose one or more of the sanctions listed in 103CMR 431.12.
  ⟨.permission, "The determination will be made by majority vote of the B.R.C. (b) the B.R.C", (.fact "If the resident is found guilty"), .no, "impose one or more of the sanctions listed in 103CMR 431.12", [], (.fact "impose one or more of the sanctions listed in 103CMR 431.12"), .review, 16398⟩,
  -- The B.R.C shall not utilize the resident's prior record of behavior in determining whether or not the incident occurred as reported, however, the resident's prior record of inappropriate behavior may be considered by the B.R.C. in determining what measures shall be takento preclude a re-occurrence of that behavior.
  ⟨.ban, "The B.R.C", .yes, .no, "utilize the resident's prior record of behavior in determining whether or not the incident occurred as reported, however, the resident's prior record of inappropriate behavior may be considered by the B.R.C. in determining what measures shall be takento preclude a re-occurrence of that behavior", [], (.fact "utilize the resident's prior record of behavior in determining whether or not the incident occurred as reported, however, the resident's prior record of inappropriate behavior may be considered by the B.R.C. in determining what measures shall be takento preclude a re-occurrence of that behavior"), .review, 16399⟩,
  -- The Chairperson may, in his discretion, recall the resident after finding that the incident occurred as reported, but prior to the B.R.C. imposing a sanction to discuss issues related to the decision on a sanction.
  ⟨.permission, "The Chairperson", .yes, .no, "in his discretion, recall the resident after finding that the incident occurred as reported, but prior to the B.R.C. imposing a sanction to discuss issues related to the decision on a sanction", [], (.fact "in his discretion, recall the resident after finding that the incident occurred as reported, but prior to the B.R.C. imposing a sanction to discuss issues related to the decision on a sanction"), .draft, 16400⟩,
  -- Upon a rehearing, the B.R.C. may increaseordecreasethe sanction previously imposed without regard to apreviousB.R.C. decision.
  ⟨.permission, "the B.R.C", (.fact "Upon a rehearing"), .no, "increaseordecreasethe sanction previously imposed without regard to apreviousB.R.C. decision", [], (.fact "increaseordecreasethe sanction previously imposed without regard to apreviousB.R.C. decision"), .review, 16401⟩,
  -- (c) The disposition of the B.R.C. shall be read to the resident at the conclusion ofthe hearing.
  ⟨.duty, "The disposition of the B.R.C", .yes, .no, "be read to the resident at the conclusion ofthe hearing", [], (.fact "be read to the resident at the conclusion ofthe hearing"), .review, 16402⟩,
  -- In addition, the resident shall be verbally informed of his right to submit a written appeal of the B.R.C.'s decisionto the Superintendent ofhis designee within five days of the resident's receipt of the B.R.C. written decision.
  ⟨.duty, "In addition, the resident", .yes, .no, "be verbally informed of his right to submit a written appeal of the B.R.C.'s decisionto the Superintendent ofhis designee within five days of the resident's receipt of the B.R.C. written decision", [⟨"within five days",.le,5,1,"day"⟩], (.both (.fact "be verbally informed of his right to submit a written appeal of the B.R.C.'s decisionto the Superintendent ofhis designee") (.quantity "elapsed | within five days of the resident's receipt of the B.R.C. written decision" ⟨"within five days",.le,5,1,"day"⟩)), .review, 16403⟩,
  -- The staff person providing this information shall indicate so on the B.R.C. Hearing Report.
  ⟨.duty, "The staff person providing this information", .yes, .no, "indicate so on the B.R.C. Hearing Report", [], (.fact "indicate so on the B.R.C. Hearing Report"), .draft, 16404⟩,
  -- (d) In addition to having the disposition read to him, the resident shall, within three working days of the hearing be provided with a copy of the results of the B.R.C. Hearing Report.
  ⟨.duty, "In addition to having the disposition read to him, the resident", .yes, .no, "within three working days of the hearing be provided with a copy of the results of the B.R.C. Hearing Report", [⟨"within three working days",.le,3,1,"working day"⟩], (.fact "within three working days of the hearing be provided with a copy of the results of the B.R.C. Hearing Report"), .draft, 16405⟩,
  -- If a guilty finding is reached, the written decision shall contain the following: 1.
  ⟨.duty, "the written decision", (.fact "If a guilty finding is reached"), .no, "contain the following: 1", [], (.fact "contain the following: 1"), .review, 16406⟩,
  -- A description of the evidence relied upon in reaching the finding that the incident occurred as reported;
  ⟨.statement, "", .yes, .no, "A description of the evidence relied upon in reaching the finding that the incident occurred as reported;", [], (.fact "A description of the evidence relied upon in reaching the finding that the incident occurred as reported;"), .nonoperative, 16407⟩,
  -- 2. A statement of the reason(s) for the sanction(s) imposed;
  ⟨.statement, "", .yes, .no, "2. A statement of the reason(s) for the sanction(s) imposed;", [], (.fact "2. A statement of the reason(s) for the sanction(s) imposed;"), .nonoperative, 16408⟩,
  -- 3. An explanation for the exclusion of evidence and witnesses;
  ⟨.statement, "", .yes, .no, "3. An explanation for the exclusion of evidence and witnesses;", [], (.fact "3. An explanation for the exclusion of evidence and witnesses;"), .nonoperative, 16409⟩,
  -- 4. A notice of the right of appeal.
  ⟨.statement, "", .yes, .no, "4. A notice of the right of appeal.", [], (.fact "4. A notice of the right of appeal."), .nonoperative, 16410⟩,
  -- 5. Where informant information was used, a statement of the evidence in accordance with 103 CMR 431.09(5).
  ⟨.statement, "", .yes, .no, "5. Where informant information was used, a statement of the evidence in accordance with 103 CMR 431.09(5).", [], (.fact "5. Where informant information was used, a statement of the evidence in accordance with 103 CMR 431.09(5)."), .nonoperative, 16411⟩,
  -- The evidence relied upon for the guilty finding and the reasons for the sanctionshallbe set out in specific terms.
  ⟨.statement, "", .yes, .no, "The evidence relied upon for the guilty finding and the reasons for the sanctionshallbe set out in specific terms.", [], (.fact "The evidence relied upon for the guilty finding and the reasons for the sanctionshallbe set out in specific terms."), .nonoperative, 16412⟩,
  -- (e) Where it has beenfound that the incident occurred as reported, a copy of the O.B.R., notice ofhearing, request for representation/witnesses, waivers (if any), the written decision of the B.R.C. and appeal forms shall be maintained in the resident's institutional and central records.
  ⟨.duty, "a copy of the O.B.R., notice ofhearing, request for representation/witnesses, waivers ( the written decision of the B.R.C. and appeal forms", (.both (.fact "Where it has beenfound that the incident occurred as reported") (.fact "if any)")), .no, "be maintained in the resident's institutional and central records", [], (.fact "be maintained in the resident's institutional and central records"), .review, 16413⟩,
  -- Copies shall be distributed to the B.R.C. Chairperson, the Superintendent or designee, the Unit Director and the Work Program Coordinator.
  ⟨.duty, "Copies", .yes, .no, "be distributed to the B.R.C. Chairperson, the Superintendent or designee, the Unit Director and the Work Program Coordinator", [], (.fact "be distributed to the B.R.C. Chairperson, the Superintendent or designee, the Unit Director and the Work Program Coordinator"), .review, 16414⟩
]
def art909p4 : Array Rule := #[
  -- (f) Where it has been found that the resident is not guilty of an offense, the O.B.R., the Behavior Committee Hearing Report and the related attachments described in 103 CMR 431.00 shall be removed from the resident's file, unlessthe O.B.R. also includes offenses on which the resident was found guilty by the B.R.C. Dismissed and not guilty reports, as well as B.R.C. decisions which are expunged from the resident's file pursuant to court order or settlement agreement may be maintained by the Deputy Superintendent for Operations for the specific and exclusive purposes of and may be only used for research, staff training and statistical data.
  ⟨.duty, "the O.B.R., the Behavior Committee Hearing Report and the related attachments described in 103 CMR 431.00", (.fact "Where it has been found that the resident is not guilty of an offense"), .no, "be removed from the resident's file, unlessthe O.B.R. also includes offenses on which the resident was found guilty by the B.R.C. Dismissed and not guilty reports, as well as B.R.C. decisions which are expunged from the resident's file pursuant to court order or settlement agreement may be maintained by the Deputy Superintendent for Operations for the specific and exclusive purposes of and may be only used for research, staff training and statistical data", [], (.fact "be removed from the resident's file, unlessthe O.B.R. also includes offenses on which the resident was found guilty by the B.R.C. Dismissed and not guilty reports, as well as B.R.C. decisions which are expunged from the resident's file pursuant to court order or settlement agreement may be maintained by the Deputy Superintendent for Operations for the specific and exclusive purposes of and may be only used for research, staff training and statistical data"), .review, 16415⟩,
  -- 431.10 Appeal of Dispositions (1) All residents may appeal the finding or sanction(s) of the B.R.C. to the Superintendent or designee.
  ⟨.permission, "431.10 Appeal of Dispositions (1) All residents", .yes, .no, "appeal the finding or sanction(s) of the B.R.C. to the Superintendent or designee", [], (.fact "appeal the finding or sanction(s) of the B.R.C. to the Superintendent or designee"), .review, 16416⟩,
  -- If the resident chooses to appeal, the disposition shall be suspended until such time as the Superintendent or designee reviews the case and makes a final disposition.
  ⟨.duty, "the disposition", (.fact "If the resident chooses to appeal"), .no, "be suspended until such time as the Superintendent or designee reviews the case and makes a final disposition", [], (.fact "be suspended until such time as the Superintendent or designee reviews the case and makes a final disposition"), .review, 16417⟩,
  -- The B.R.C. may order that any restrictions imposed pursuant to 103 CMR 431.08 remain in effect pending disposition of the appeal.
  ⟨.permission, "The B.R.C", .yes, .no, "order that any restrictions imposed pursuant to 103 CMR 431.08 remain in effect pending disposition of the appeal", [], (.fact "order that any restrictions imposed pursuant to 103 CMR 431.08 remain in effect pending disposition of the appeal"), .review, 16418⟩,
  -- In such event, the pre-hearing restrictions will be subject to the review requirements of 103 CMR 431.08(3).
  ⟨.procedure, "In such event, the pre-hearing restrictions", (.fact "subject to the review requirements of 103 CMR 431.08(3)"), .no, "be", [], (.fact "be"), .review, 16419⟩,
  -- The B.R.C. may also refer the resident to the Superintendent for placement on separate housing as provided by Massachusetts Treatment Center 423.08(2)(e).
  ⟨.permission, "The B.R.C", .yes, .no, "also refer the resident to the Superintendent for placement on separate housing as provided by Massachusetts Treatment Center 423.08(2)(e)", [], (.fact "also refer the resident to the Superintendent for placement on separate housing as provided by Massachusetts Treatment Center 423.08(2)(e)"), .review, 16420⟩,
  -- (2) All residents may appeal the finding or sanction(s) of the BRC to the Superintendent within five working days following the resident receipt of the BRC’s decision.
  ⟨.permission, "All residents", .yes, .no, "appeal the finding or sanction(s) of the BRC to the Superintendent within five working days following the resident receipt of the BRC’s decision", [⟨"within five working days",.le,5,1,"working day"⟩], (.fact "appeal the finding or sanction(s) of the BRC to the Superintendent within five working days following the resident receipt of the BRC’s decision"), .review, 16421⟩,
  -- The Superintendent, for the cause shown, may consider an appeal filed after the expiration of the five day period but no later than 15 days after the resident has received the BRC’s decision.
  ⟨.permission, "The Superintendent, for the cause shown", .yes, .no, "consider an appeal filed after the expiration of the five day period but no later than 15 days after the resident has received the BRC’s decision", [⟨"no later than 15 days",.le,15,1,"day"⟩], (.fact "consider an appeal filed after the expiration of the five day period but no later than 15 days after the resident has received the BRC’s decision"), .review, 16422⟩,
  -- (3) The Superintendent or designee reviewing the appeal shall normally act on it within 30 days of receipt and forward a written disposition to the resident and B.R.C. Chairperson.
  ⟨.duty, "The Superintendent or designee reviewing the appeal", .yes, .no, "normally act on it within 30 days of receipt and forward a written disposition to the resident and B.R.C. Chairperson", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "normally act on it within 30 days of receipt and forward a written disposition to the resident and B.R.C. Chairperson"), .review, 16423⟩
]
def art909 : Article := ⟨909,"103 CMR 431.09",((art909p0 ++ art909p1) ++ (art909p2 ++ (art909p3 ++ art909p4)))⟩

-- 103 CMR 431.10 https://www.mass.gov/regulations/103-CMR-43100-observation-of-behavior-reports
def art910p0 : Array Rule := #[
  -- 431.11: Code of Offenses 431.12: Sanctions 431.13: Time Limits 431.14: Emergencies 431:15: Responsible Staff 431.16: Review Date 431.17: Severability Clause
  ⟨.statement, "", .yes, .no, "431.11: Code of Offenses 431.12: Sanctions 431.13: Time Limits 431.14: Emergencies 431:15: Responsible Staff 431.16: Review Date 431.17: Severability Clause", [], (.fact "431.11: Code of Offenses 431.12: Sanctions 431.13: Time Limits 431.14: Emergencies 431:15: Responsible Staff 431.16: Review Date 431.17: Severability Clause"), .nonoperative, 16424⟩
]
def art910 : Article := ⟨910,"103 CMR 431.10",art910p0⟩

-- 103 CMR 431.11 https://www.mass.gov/regulations/103-CMR-43100-observation-of-behavior-reports
def art911p0 : Array Rule := #[
  -- (1) Observation of Behavior offenses shall include the following acts: A.
  ⟨.inclusion, "Observation of Behavior offenses", .yes, .no, "the following acts: A", [], (.fact "the following acts: A"), .review, 16425⟩,
  -- Greatest Severity A-1 Killing. A-2 Rape.
  ⟨.statement, "", .yes, .no, "Greatest Severity A-1 Killing. A-2 Rape.", [], (.fact "Greatest Severity A-1 Killing. A-2 Rape."), .nonoperative, 16426⟩,
  -- A-3 Assaulting and causing physical injury to another person.
  ⟨.statement, "", .yes, .no, "A-3 Assaulting and causing physical injury to another person.", [], (.fact "A-3 Assaulting and causing physical injury to another person."), .nonoperative, 16427⟩,
  -- A-4 Escape. A-5 Starting a fire or causing an explosion.
  ⟨.statement, "", .yes, .no, "A-4 Escape. A-5 Starting a fire or causing an explosion.", [], (.fact "A-4 Escape. A-5 Starting a fire or causing an explosion."), .nonoperative, 16428⟩,
  -- A-6 Possession of a weapon or ammunition.
  ⟨.statement, "", .yes, .no, "A-6 Possession of a weapon or ammunition.", [], (.fact "A-6 Possession of a weapon or ammunition."), .nonoperative, 16429⟩,
  -- A-7 Rioting or encouraging others to riot (must be concrete and specific).
  ⟨.duty, "A-7 Rioting or encouraging others to riot (", .yes, .no, "be concrete and specific)", [], (.fact "be concrete and specific)"), .review, 16430⟩,
  -- A-8 Taking hostages. A-9 Committing any act deemed to be a violent felony under the laws of the Commonwealth of Massachusetts or the federal government.
  ⟨.statement, "", .yes, .no, "A-8 Taking hostages. A-9 Committing any act deemed to be a violent felony under the laws of the Commonwealth of Massachusetts or the federal government.", [], (.fact "A-8 Taking hostages. A-9 Committing any act deemed to be a violent felony under the laws of the Commonwealth of Massachusetts or the federal government."), .nonoperative, 16431⟩,
  -- A-10 Tampering with or blocking any locking device.
  ⟨.statement, "", .yes, .no, "A-10 Tampering with or blocking any locking device.", [], (.fact "A-10 Tampering with or blocking any locking device."), .nonoperative, 16432⟩,
  -- A-11 Conduct which disrupts or interferes with the security or orderly running of the institution when this poses a threat to life or a threat of serious bodily harm or furthers a prohibited act of the Greatest Severity category.
  ⟨.statement, "", .yes, .no, "A-11 Conduct which disrupts or interferes with the security or orderly running of the institution when this poses a threat to life or a threat of serious bodily harm or furthers a prohibited act of the Greatest Severity category.", [], (.fact "A-11 Conduct which disrupts or interferes with the security or orderly running of the institution when this poses a threat to life or a threat of serious bodily harm or furthers a prohibited act of the Greatest Severity category."), .nonoperative, 16433⟩,
  -- B. High Category B-1 Assaulting another person including spitting.
  ⟨.statement, "", .yes, .no, "B. High Category B-1 Assaulting another person including spitting.", [], (.fact "B. High Category B-1 Assaulting another person including spitting."), .nonoperative, 16434⟩,
  -- B-2 Introducing and/or possession of an unauthorized tool.
  ⟨.statement, "", .yes, .no, "B-2 Introducing and/or possession of an unauthorized tool.", [], (.fact "B-2 Introducing and/or possession of an unauthorized tool."), .nonoperative, 16435⟩,
  -- B-3 Introducing illegal or unauthorized drugs, intoxicants or alcohol into the institution.
  ⟨.statement, "", .yes, .no, "B-3 Introducing illegal or unauthorized drugs, intoxicants or alcohol into the institution.", [], (.fact "B-3 Introducing illegal or unauthorized drugs, intoxicants or alcohol into the institution."), .nonoperative, 16436⟩,
  -- B-4 Demanding or receiving money or anything of value in return for protection against others, to avoid bodily harm or under threat of informing.
  ⟨.statement, "", .yes, .no, "B-4 Demanding or receiving money or anything of value in return for protection against others, to avoid bodily harm or under threat of informing.", [], (.fact "B-4 Demanding or receiving money or anything of value in return for protection against others, to avoid bodily harm or under threat of informing."), .nonoperative, 16437⟩,
  -- B-5 Committing acts of indecent exposure, voyeurism or frottage against another person.
  ⟨.statement, "", .yes, .no, "B-5 Committing acts of indecent exposure, voyeurism or frottage against another person.", [], (.fact "B-5 Committing acts of indecent exposure, voyeurism or frottage against another person."), .nonoperative, 16438⟩,
  -- B-6 Wearing a disguise for the purpose of misrepresenting one's self.
  ⟨.purpose, "B-6 Wearing a disguise for the", .yes, .no, "misrepresenting one's self", [], (.fact "misrepresenting one's self"), .review, 16439⟩,
  -- B-7 Adulteration of any food or drink.
  ⟨.statement, "", .yes, .no, "B-7 Adulteration of any food or drink.", [], (.fact "B-7 Adulteration of any food or drink."), .nonoperative, 16440⟩,
  -- B-8 Refusing to cooperate with any drug or alcohol testing procedures.
  ⟨.statement, "", .yes, .no, "B-8 Refusing to cooperate with any drug or alcohol testing procedures.", [], (.fact "B-8 Refusing to cooperate with any drug or alcohol testing procedures."), .nonoperative, 16441⟩,
  -- B-09 Violating a major condition of the Transition Program.
  ⟨.statement, "", .yes, .no, "B-09 Violating a major condition of the Transition Program.", [], (.fact "B-09 Violating a major condition of the Transition Program."), .nonoperative, 16442⟩,
  -- B-10 Giving or offering an official or staff member a bribe.
  ⟨.statement, "", .yes, .no, "B-10 Giving or offering an official or staff member a bribe.", [], (.fact "B-10 Giving or offering an official or staff member a bribe."), .nonoperative, 16443⟩,
  -- B-11 Givingmoney, credit cards or valuables to or receiving any of the above fromanyperson for purposes of introducing contraband or for any other illegal or prohibited purpose.
  ⟨.statement, "", .yes, .no, "B-11 Givingmoney, credit cards or valuables to or receiving any of the above fromanyperson for purposes of introducing contraband or for any other illegal or prohibited purpose.", [], (.fact "B-11 Givingmoney, credit cards or valuables to or receiving any of the above fromanyperson for purposes of introducing contraband or for any other illegal or prohibited purpose."), .nonoperative, 16444⟩,
  -- B-12 Destroying, altering or damaging government property or the property of another person having a value in excess of $100.00.
  ⟨.statement, "", .yes, .no, "B-12 Destroying, altering or damaging government property or the property of another person having a value in excess of $100.00.", [], (.fact "B-12 Destroying, altering or damaging government property or the property of another person having a value in excess of $100.00."), .nonoperative, 16445⟩,
  -- B-13 Manufacturing a facsimile of a weapon.
  ⟨.statement, "", .yes, .no, "B-13 Manufacturing a facsimile of a weapon.", [], (.fact "B-13 Manufacturing a facsimile of a weapon."), .nonoperative, 16446⟩,
  -- B-14 Counterfeiting, forging or unauthorized reproduction of any document, article of identification, money, security or official paper.
  ⟨.statement, "", .yes, .no, "B-14 Counterfeiting, forging or unauthorized reproduction of any document, article of identification, money, security or official paper.", [], (.fact "B-14 Counterfeiting, forging or unauthorized reproduction of any document, article of identification, money, security or official paper."), .nonoperative, 16447⟩,
  -- B-15 Committing any act deemed to be a nonviolent felon under the laws of the Commonwealth of Massachusetts or the federal government.
  ⟨.statement, "", .yes, .no, "B-15 Committing any act deemed to be a nonviolent felon under the laws of the Commonwealth of Massachusetts or the federal government.", [], (.fact "B-15 Committing any act deemed to be a nonviolent felon under the laws of the Commonwealth of Massachusetts or the federal government."), .nonoperative, 16448⟩
]
def art911p1 : Array Rule := #[
  -- B-16 Conviction of three of the same previous offenses within one year in the moderate category shall result in the treatment of the fourth offense as a High Category offense.
  ⟨.duty, "B-16 Conviction of three of the same previous offenses within one year in the moderate category", .yes, .no, "result in the treatment of the fourth offense as a High Category offense", [⟨"within one year",.le,1,1,"year"⟩], (.fact "result in the treatment of the fourth offense as a High Category offense"), .draft, 16449⟩,
  -- B-17 Conduct which disrupts or interferes with the security or orderly running of the institution.
  ⟨.statement, "", .yes, .no, "B-17 Conduct which disrupts or interferes with the security or orderly running of the institution.", [], (.fact "B-17 Conduct which disrupts or interferes with the security or orderly running of the institution."), .nonoperative, 16450⟩,
  -- C. Moderate Category C-1 Fighting with another person.
  ⟨.statement, "", .yes, .no, "C. Moderate Category C-1 Fighting with another person.", [], (.fact "C. Moderate Category C-1 Fighting with another person."), .nonoperative, 16451⟩,
  -- C-2 Misuse of authorized medication.
  ⟨.statement, "", .yes, .no, "C-2 Misuse of authorized medication.", [], (.fact "C-2 Misuse of authorized medication."), .nonoperative, 16452⟩,
  -- C-3 Possession of money or currency or credit cards unless authorized.
  ⟨.statement, "", .yes, .no, "C-3 Possession of money or currency or credit cards unless authorized.", [], (.fact "C-3 Possession of money or currency or credit cards unless authorized."), .nonoperative, 16453⟩,
  -- C-4 Loaning of property or anything of value for profit or increased return.
  ⟨.statement, "", .yes, .no, "C-4 Loaning of property or anything of value for profit or increased return.", [], (.fact "C-4 Loaning of property or anything of value for profit or increased return."), .nonoperative, 16454⟩,
  -- C-5 Violating a minor condition of the Transition Program.
  ⟨.statement, "", .yes, .no, "C-5 Violating a minor condition of the Transition Program.", [], (.fact "C-5 Violating a minor condition of the Transition Program."), .nonoperative, 16455⟩,
  -- C-6 Misrepresenting privilege level or abusing the use of the confidentiality envelope.
  ⟨.statement, "", .yes, .no, "C-6 Misrepresenting privilege level or abusing the use of the confidentiality envelope.", [], (.fact "C-6 Misrepresenting privilege level or abusing the use of the confidentiality envelope."), .nonoperative, 16456⟩,
  -- C-7 Refusing a direct order. C-8 Lying or providing a false statement to a staff member regarding another person or making unfounded complaints or charges against a staff member or the institution with malicious intent.
  ⟨.statement, "", .yes, .no, "C-7 Refusing a direct order. C-8 Lying or providing a false statement to a staff member regarding another person or making unfounded complaints or charges against a staff member or the institution with malicious intent.", [], (.fact "C-7 Refusing a direct order. C-8 Lying or providing a false statement to a staff member regarding another person or making unfounded complaints or charges against a staff member or the institution with malicious intent."), .nonoperative, 16457⟩,
  -- C-9 Interfering with count. C-10 Making, possessing or using intoxicants, alcohol, illegal drugs or drug paraphernalia.
  ⟨.statement, "", .yes, .no, "C-9 Interfering with count. C-10 Making, possessing or using intoxicants, alcohol, illegal drugs or drug paraphernalia.", [], (.fact "C-9 Interfering with count. C-10 Making, possessing or using intoxicants, alcohol, illegal drugs or drug paraphernalia."), .nonoperative, 16458⟩,
  -- C-11 Destroying, altering or damaging government property or the property of another person having a value of $100.00 or less.
  ⟨.statement, "", .yes, .no, "C-11 Destroying, altering or damaging government property or the property of another person having a value of $100.00 or less.", [], (.fact "C-11 Destroying, altering or damaging government property or the property of another person having a value of $100.00 or less."), .nonoperative, 16459⟩,
  -- C-12 Threatening another person with bodily harm including sexual assault.
  ⟨.statement, "", .yes, .no, "C-12 Threatening another person with bodily harm including sexual assault.", [], (.fact "C-12 Threatening another person with bodily harm including sexual assault."), .nonoperative, 16460⟩,
  -- C-13 Possessing unauthorized sexually explicit or offensive-related printed material or objects C-14 Tattooing.
  ⟨.statement, "", .yes, .no, "C-13 Possessing unauthorized sexually explicit or offensive-related printed material or objects C-14 Tattooing.", [], (.fact "C-13 Possessing unauthorized sexually explicit or offensive-related printed material or objects C-14 Tattooing."), .nonoperative, 16461⟩,
  -- C-15 Conducting an unauthorized business.
  ⟨.statement, "", .yes, .no, "C-15 Conducting an unauthorized business.", [], (.fact "C-15 Conducting an unauthorized business."), .nonoperative, 16462⟩,
  -- C-16 Use of the mail or telephone to threaten, frighten or intimidate another person.
  ⟨.statement, "", .yes, .no, "C-16 Use of the mail or telephone to threaten, frighten or intimidate another person.", [], (.fact "C-16 Use of the mail or telephone to threaten, frighten or intimidate another person."), .nonoperative, 16463⟩,
  -- C-17 Being in an area not authorized for resident use.
  ⟨.statement, "", .yes, .no, "C-17 Being in an area not authorized for resident use.", [], (.fact "C-17 Being in an area not authorized for resident use."), .nonoperative, 16464⟩,
  -- C-18 Any act deemed to be a misdemeanor under the laws of the Commonwealth of Massachusetts or the federal government.
  ⟨.statement, "", .yes, .no, "C-18 Any act deemed to be a misdemeanor under the laws of the Commonwealth of Massachusetts or the federal government.", [], (.fact "C-18 Any act deemed to be a misdemeanor under the laws of the Commonwealth of Massachusetts or the federal government."), .nonoperative, 16465⟩,
  -- C-19 Conviction of three ofthe same previous Low Categoryoffenses in a one year period will result in the fourth offense being treated as a Moderate Category offense.
  ⟨.procedure, "C-19 Conviction of three ofthe same previous Low Categoryoffenses in a one year period", .yes, .no, "result in the fourth offense being treated as a Moderate Category offense", [], (.fact "result in the fourth offense being treated as a Moderate Category offense"), .review, 16466⟩,
  -- D. Low Category D-1 Possession of anything not authorized.
  ⟨.statement, "", .yes, .no, "D. Low Category D-1 Possession of anything not authorized.", [], (.fact "D. Low Category D-1 Possession of anything not authorized."), .nonoperative, 16467⟩,
  -- D-2 Use of obscene, abusive or threatening language, actions or gestures to any resident, staff or visitor.
  ⟨.statement, "", .yes, .no, "D-2 Use of obscene, abusive or threatening language, actions or gestures to any resident, staff or visitor.", [], (.fact "D-2 Use of obscene, abusive or threatening language, actions or gestures to any resident, staff or visitor."), .nonoperative, 16468⟩,
  -- D-3 Being in an unauthorized location.
  ⟨.statement, "", .yes, .no, "D-3 Being in an unauthorized location.", [], (.fact "D-3 Being in an unauthorized location."), .nonoperative, 16469⟩,
  -- D-4 Intentional unexcused absence from institutional assignment.
  ⟨.statement, "", .yes, .no, "D-4 Intentional unexcused absence from institutional assignment.", [], (.fact "D-4 Intentional unexcused absence from institutional assignment."), .nonoperative, 16470⟩,
  -- D-5 Gambling. D-6 Horseplaying. D-7 Failure to follow safety or sanitary regulations including failure to maintain living quarters in a tidy and sanitary manner.
  ⟨.statement, "", .yes, .no, "D-5 Gambling. D-6 Horseplaying. D-7 Failure to follow safety or sanitary regulations including failure to maintain living quarters in a tidy and sanitary manner.", [], (.fact "D-5 Gambling. D-6 Horseplaying. D-7 Failure to follow safety or sanitary regulations including failure to maintain living quarters in a tidy and sanitary manner."), .nonoperative, 16471⟩,
  -- D-8 Unauthorized possession of property belonging to another person.
  ⟨.statement, "", .yes, .no, "D-8 Unauthorized possession of property belonging to another person.", [], (.fact "D-8 Unauthorized possession of property belonging to another person."), .nonoperative, 16472⟩
]
def art911p2 : Array Rule := #[
  -- D-9 Smoking where prohibited. D-10 Malingering or feigning an illness to avoid an official assignment or order.
  ⟨.statement, "", .yes, .no, "D-9 Smoking where prohibited. D-10 Malingering or feigning an illness to avoid an official assignment or order.", [], (.fact "D-9 Smoking where prohibited. D-10 Malingering or feigning an illness to avoid an official assignment or order."), .nonoperative, 16473⟩,
  -- D-11 Unauthorized use of the mail or telephone.
  ⟨.statement, "", .yes, .no, "D-11 Unauthorized use of the mail or telephone.", [], (.fact "D-11 Unauthorized use of the mail or telephone."), .nonoperative, 16474⟩,
  -- D-12 Conduct with a visitor which violates institutional regulations.
  ⟨.statement, "", .yes, .no, "D-12 Conduct with a visitor which violates institutional regulations.", [], (.fact "D-12 Conduct with a visitor which violates institutional regulations."), .nonoperative, 16475⟩,
  -- (2) Aiding another person to commit any of the offenses set forth in 103 CMR 431.11(1), attempting to commit any of such offenses, or making concrete plans to commit any of such offenses shall be considered the same as a commission of the offense itself.
  ⟨.construction, "Aiding another person to commit any of the offenses set forth in 103 CMR 431.11(1), attempting to commit any of such offenses, or making concrete plans to commit any of such offenses", .yes, .no, "be considered the same as a commission of the offense itself", [], (.fact "be considered the same as a commission of the offense itself"), .review, 16476⟩
]
def art911 : Article := ⟨911,"103 CMR 431.11",(art911p0 ++ (art911p1 ++ art911p2))⟩

-- 103 CMR 431.12 https://www.mass.gov/regulations/103-CMR-43100-observation-of-behavior-reports
def art912p0 : Array Rule := #[
  -- The range of sanctions following a finding by the B.R.C. that it is more likely than not that the incident occurred as reported, includes, but is not limited to those set forth in 103 CMR 431.12.
  ⟨.inclusion, "The range of sanctions following a finding by the B.R.C", (.fact "that it is more likely than not that the incident occurred as reported"), .no, "but is not limited to those set forth in 103 CMR 431.12", [], (.fact "but is not limited to those set forth in 103 CMR 431.12"), .review, 16477⟩,
  -- In selecting and imposing an appropriate sanction or sanctions, the B.R.C. should consider the following guidelines, which permit the B.R.C. to tailor the sanction to the offense, and to take into account any mitigating or aggravating circumstances which the B.R.C. may note in its decision:
  ⟨.permission, "In selecting and imposing an appropriate sanction or sanctions, the B.R.C. should consider the following guidelines", (.fact "which permit the B.R.C. to tailor the sanction to the offense, and to take into account any mitigating or aggravating circumstances which the B.R.C"), .no, "note in its decision", [], (.fact "note in its decision"), .review, 16478⟩,
  -- (1) Greatest Severity. Category I (Mitigating Circumstances) -Minimum Privilege Unit for up to ten days. -Loss of related privileges for up to 60 days. -Restitution. -Recommendation for forfeiture of good time. -Loss of job.
  ⟨.statement, "", .yes, .no, "(1) Greatest Severity. Category I (Mitigating Circumstances) -Minimum Privilege Unit for up to ten days. -Loss of related privileges for up to 60 days. -Restitution. -Recommendation for forfeiture of good time. -Loss of job.", [], (.fact "(1) Greatest Severity. Category I (Mitigating Circumstances) -Minimum Privilege Unit for up to ten days. -Loss of related privileges for up to 60 days. -Restitution. -Recommendation for forfeiture of good time. -Loss of job."), .nonoperative, 16479⟩,
  -- Category II -Minimum Privilege Unit for up to 20 days. -Loss of related privileges for up to 70 days. -Restitution. -Recommendation for forfeiture of good time. -Loss of job.
  ⟨.statement, "", .yes, .no, "Category II -Minimum Privilege Unit for up to 20 days. -Loss of related privileges for up to 70 days. -Restitution. -Recommendation for forfeiture of good time. -Loss of job.", [], (.fact "Category II -Minimum Privilege Unit for up to 20 days. -Loss of related privileges for up to 70 days. -Restitution. -Recommendation for forfeiture of good time. -Loss of job."), .nonoperative, 16480⟩,
  -- Category III (Aggravating Circumstances) -Minimum Privilege Unit for up to 30 days. -Loss of related privileges for up to 80 days. -Restitution. -Recommendation for forfeiture of good time. -Loss of job.
  ⟨.statement, "", .yes, .no, "Category III (Aggravating Circumstances) -Minimum Privilege Unit for up to 30 days. -Loss of related privileges for up to 80 days. -Restitution. -Recommendation for forfeiture of good time. -Loss of job.", [], (.fact "Category III (Aggravating Circumstances) -Minimum Privilege Unit for up to 30 days. -Loss of related privileges for up to 80 days. -Restitution. -Recommendation for forfeiture of good time. -Loss of job."), .nonoperative, 16481⟩,
  -- (2) High Category Category I (Mitigating Circumstances) -Room restriction up to seven days, except for visits and treatment. -Loss of related privileges for up to 30 days. -Suspension of job for up to 30 days. -Restitution.
  ⟨.statement, "", .yes, .no, "(2) High Category Category I (Mitigating Circumstances) -Room restriction up to seven days, except for visits and treatment. -Loss of related privileges for up to 30 days. -Suspension of job for up to 30 days. -Restitution.", [], (.fact "(2) High Category Category I (Mitigating Circumstances) -Room restriction up to seven days, except for visits and treatment. -Loss of related privileges for up to 30 days. -Suspension of job for up to 30 days. -Restitution."), .nonoperative, 16482⟩,
  -- Category II -Room restriction for up to ten days, except for treatment. -Loss of related privileges for up to 40 days. -Loss of job. -Restitution.
  ⟨.statement, "", .yes, .no, "Category II -Room restriction for up to ten days, except for treatment. -Loss of related privileges for up to 40 days. -Loss of job. -Restitution.", [], (.fact "Category II -Room restriction for up to ten days, except for treatment. -Loss of related privileges for up to 40 days. -Loss of job. -Restitution."), .nonoperative, 16483⟩,
  -- Category III (Aggravating Circumstances) -Minimum Privilege Unit for up to five days. -Loss of related privileges for up to 50 days. -Restitution. -Recommendation for forfeiture of good time.
  ⟨.statement, "", .yes, .no, "Category III (Aggravating Circumstances) -Minimum Privilege Unit for up to five days. -Loss of related privileges for up to 50 days. -Restitution. -Recommendation for forfeiture of good time.", [], (.fact "Category III (Aggravating Circumstances) -Minimum Privilege Unit for up to five days. -Loss of related privileges for up to 50 days. -Restitution. -Recommendation for forfeiture of good time."), .nonoperative, 16484⟩,
  -- (3) Moderate Category Category I (Mitigating Circumstances) -Loss of related privileges for up to ten days. -Restitution. -Community services for up to ten hours.
  ⟨.statement, "", .yes, .no, "(3) Moderate Category Category I (Mitigating Circumstances) -Loss of related privileges for up to ten days. -Restitution. -Community services for up to ten hours.", [], (.fact "(3) Moderate Category Category I (Mitigating Circumstances) -Loss of related privileges for up to ten days. -Restitution. -Community services for up to ten hours."), .nonoperative, 16485⟩,
  -- Category II -Unit confinement for up to five days, except treatment. -Restitution. -Loss of related privileges for up to 15 days.
  ⟨.statement, "", .yes, .no, "Category II -Unit confinement for up to five days, except treatment. -Restitution. -Loss of related privileges for up to 15 days.", [], (.fact "Category II -Unit confinement for up to five days, except treatment. -Restitution. -Loss of related privileges for up to 15 days."), .nonoperative, 16486⟩,
  -- Category III Aggravating Circumstances) -Room confinement for up to five days, except treatment, visits and gym. -Community service for up to 25 hours. -Restitution. -Loss of related privileges.
  ⟨.statement, "", .yes, .no, "Category III Aggravating Circumstances) -Room confinement for up to five days, except treatment, visits and gym. -Community service for up to 25 hours. -Restitution. -Loss of related privileges.", [], (.fact "Category III Aggravating Circumstances) -Room confinement for up to five days, except treatment, visits and gym. -Community service for up to 25 hours. -Restitution. -Loss of related privileges."), .nonoperative, 16487⟩,
  -- (4) Low Category Category I (Mitigating Circumstances) -Unwritten warning. -Restitution.
  ⟨.statement, "", .yes, .no, "(4) Low Category Category I (Mitigating Circumstances) -Unwritten warning. -Restitution.", [], (.fact "(4) Low Category Category I (Mitigating Circumstances) -Unwritten warning. -Restitution."), .nonoperative, 16488⟩,
  -- Category II -Written warning. -Restitution. -Loss of related privileges for up to 24 hours.
  ⟨.statement, "", .yes, .no, "Category II -Written warning. -Restitution. -Loss of related privileges for up to 24 hours.", [], (.fact "Category II -Written warning. -Restitution. -Loss of related privileges for up to 24 hours."), .nonoperative, 16489⟩,
  -- Category III (Aggravating Circumstances) -Loss of related privileges for up to five days. -Restitution. -Community service for up to five hours.
  ⟨.statement, "", .yes, .no, "Category III (Aggravating Circumstances) -Loss of related privileges for up to five days. -Restitution. -Community service for up to five hours.", [], (.fact "Category III (Aggravating Circumstances) -Loss of related privileges for up to five days. -Restitution. -Community service for up to five hours."), .nonoperative, 16490⟩,
  -- (5) Any case in which the sanction includes a recommended good time forfeiture shall be submitted to the Commissioner for his determination as to what part, if any, of a resident's good time credits shall be forfeited pursuant thereto.
  ⟨.duty, "Any case in", (.both (.fact "if any, of a resident's good time credits shall be forfeited pursuant thereto") (.fact "which the sanction includes a recommended good time forfeiture")), .no, "be submitted to the Commissioner for his determination as to what part", [], (.fact "be submitted to the Commissioner for his determination as to what part"), .review, 16491⟩,
  -- The Commissioner may order a forfeiture of all good time credits by a resident.
  ⟨.permission, "The Commissioner", .yes, .no, "order a forfeiture of all good time credits by a resident", [], (.fact "order a forfeiture of all good time credits by a resident"), .draft, 16492⟩,
  -- M.G.L. c. 127, § 129. The Commissioner may accept or reduce the B.R.C.'s recommended forfeiture of good conduct credits.
  ⟨.permission, "M.G.L. c. 127, § 129. The Commissioner", .yes, .no, "accept or reduce the B.R.C.'s recommended forfeiture of good conduct credits", [], (.fact "accept or reduce the B.R.C.'s recommended forfeiture of good conduct credits"), .review, 16493⟩,
  -- (6) Implementation of a sanction of restitution will follow the procedures set forth in 103 CMR 405.17.
  ⟨.procedure, "Implementation of a sanction of restitution", .yes, .no, "follow the procedures set forth in 103 CMR 405.17", [], (.fact "follow the procedures set forth in 103 CMR 405.17"), .review, 16494⟩,
  -- (7) The B.R.C. may suspend sanctions imposed for severe and high offenses for a period to time not to exceed six months and for moderate and low offenses for a period of time not to exceed three months.
  ⟨.permission, "The B.R.C", .yes, .no, "suspend sanctions imposed for severe and high offenses for a period to time not to exceed six months and for moderate and low offenses for a period of time not to exceed three months", [⟨"not to exceed three months",.le,3,1,"month"⟩], (.fact "suspend sanctions imposed for severe and high offenses for a period to time not to exceed six months and for moderate and low offenses for a period of time not to exceed three months"), .review, 16495⟩,
  -- (8) In addition to imposing a sanction, the B.R.C. may refer a resident serving a criminal sentence to the Transfer Board as provided by 103 CMR 460.08(2).
  ⟨.permission, "In addition to imposing a sanction, the B.R.C", .yes, .no, "refer a resident serving a criminal sentence to the Transfer Board as provided by 103 CMR 460.08(2)", [], (.fact "refer a resident serving a criminal sentence to the Transfer Board as provided by 103 CMR 460.08(2)"), .review, 16496⟩,
  -- The resident and the Superintendent shall receive written notice of the referral.
  ⟨.duty, "The resident and the Superintendent", .yes, .no, "receive written notice of the referral", [], (.fact "receive written notice of the referral"), .draft, 16497⟩,
  -- (9) In any case, regardless of outcome, the B.R.C. may refer the resident for therapeutic outcome, if appropriate.
  ⟨.permission, "In any case, regardless of outcome, the B.R.C", (.fact "if appropriate"), .no, "refer the resident for therapeutic outcome", [], (.fact "refer the resident for therapeutic outcome"), .draft, 16498⟩,
  -- (10) At the conclusion of the hearings process, the B.R.C. shall forward the hearings records to the Deputy Superintendent of Operations to review to assure conformity with 103 CMR 431.00.
  ⟨.duty, "At the conclusion of the hearings process, the B.R.C", .yes, .no, "forward the hearings records to the Deputy Superintendent of Operations to review to assure conformity with 103 CMR 431.00", [], (.fact "forward the hearings records to the Deputy Superintendent of Operations to review to assure conformity with 103 CMR 431.00"), .review, 16499⟩
]
def art912 : Article := ⟨912,"103 CMR 431.12",art912p0⟩

-- 103 CMR 431.13 https://www.mass.gov/regulations/103-CMR-43100-observation-of-behavior-reports
def art913p0 : Array Rule := #[
  -- All procedural time limits set forth in the B.R.C. Policy are directory and may be waived by the Superintendent or their designee.
  ⟨.permission, "All procedural time limits set forth in the B.R.C. Policy are directory and", .yes, .no, "be waived by the Superintendent or their designee", [], (.fact "be waived by the Superintendent or their designee"), .review, 16500⟩
]
def art913 : Article := ⟨913,"103 CMR 431.13",art913p0⟩

-- 103 CMR 431.14 https://www.mass.gov/regulations/103-CMR-43100-observation-of-behavior-reports
def art914p0 : Array Rule := #[
  -- Whenever, in the opinion of the Superintendent, anemergencyexists which requires the suspension of part or all of 103 CMR 431.00, he/she may order such a suspension.
  ⟨.permission, "in the opinion of the Superintendent, anemergencyexists", (.both (.fact "Whenever") (.fact "which requires the suspension of part or all of 103 CMR 431.00, he/she")), .no, "order such a suspension", [], (.fact "order such a suspension"), .review, 16501⟩
]
def art914 : Article := ⟨914,"103 CMR 431.14",art914p0⟩

-- 103 CMR 431.15 https://www.mass.gov/regulations/103-CMR-43100-observation-of-behavior-reports
def art915p0 : Array Rule := #[
  -- The Superintendent ofthe Massachusetts Treatment Center shall be responsible for implementing and monitoring 103 CMR 431.00.
  ⟨.duty, "The Superintendent ofthe Massachusetts Treatment Center", .yes, .no, "be responsible for implementing and monitoring 103 CMR 431.00", [], (.fact "be responsible for implementing and monitoring 103 CMR 431.00"), .review, 16502⟩
]
def art915 : Article := ⟨915,"103 CMR 431.15",art915p0⟩

-- 103 CMR 431.16 https://www.mass.gov/regulations/103-CMR-43100-observation-of-behavior-reports
def art916p0 : Array Rule := #[
  -- 103 CMR 431.00 shall be reviewed at least annually from the effective date by the Superintendent or designee.
  ⟨.duty, "103 CMR 431.00", .yes, .no, "be reviewed at least annually from the effective date by the Superintendent or designee", [], (.fact "be reviewed at least annually from the effective date by the Superintendent or designee"), .review, 16503⟩
]
def art916 : Article := ⟨916,"103 CMR 431.16",art916p0⟩

-- 103 CMR 431.17 https://www.mass.gov/regulations/103-CMR-43100-observation-of-behavior-reports
def art917p0 : Array Rule := #[
  -- If any article, section, subsection, sentence, clause or phrase is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Superintendent or otherwise inoperative, such decision shall not affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 431.00.
  ⟨.ban, "section, subsection, sentence, clause or phrase is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Superintendent or otherwise inoperative, such decision", (.fact "If any article"), .no, "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 431.00", [], (.fact "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 431.00"), .review, 16504⟩,
  -- REGULATORY AUTHORITY 103 CMR 431.00: M.G.L. c. 124, §§ 1(b), (I), (q);
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 431.00: M.G.L. c. 124, §§ 1(b), (I), (q);", [], (.fact "REGULATORY AUTHORITY 103 CMR 431.00: M.G.L. c. 124, §§ 1(b), (I), (q);"), .nonoperative, 16505⟩,
  -- c. 127, § 33; c. 123A, § 2.
  ⟨.statement, "", .yes, .no, "c. 127, § 33; c. 123A, § 2.", [], (.fact "c. 127, § 33; c. 123A, § 2."), .nonoperative, 16506⟩
]
def art917 : Article := ⟨917,"103 CMR 431.17",art917p0⟩

-- 103 CMR 453.01 https://www.mass.gov/regulations/103-CMR-45300-selection-procedures-and-cadre-positions
def art918p0 : Array Rule := #[
  -- To establish criteria and procedures for selecting inmates to fill cadre positions at state correctional institutions.
  ⟨.statement, "", .yes, .no, "To establish criteria and procedures for selecting inmates to fill cadre positions at state correctional institutions.", [], (.fact "To establish criteria and procedures for selecting inmates to fill cadre positions at state correctional institutions."), .nonoperative, 16507⟩
]
def art918 : Article := ⟨918,"103 CMR 453.01",art918p0⟩

-- 103 CMR 453.02 https://www.mass.gov/regulations/103-CMR-45300-selection-procedures-and-cadre-positions
def art919p0 : Array Rule := #[
  -- 103 CMR453.00cancelsallprevious Departmental or institutional policy statements and rules and regulations regarding criteria and procedures for selection for cadre positions.
  ⟨.statement, "", .yes, .no, "103 CMR453.00cancelsallprevious Departmental or institutional policy statements and rules and regulations regarding criteria and procedures for selection for cadre positions.", [], (.fact "103 CMR453.00cancelsallprevious Departmental or institutional policy statements and rules and regulations regarding criteria and procedures for selection for cadre positions."), .nonoperative, 16508⟩
]
def art919 : Article := ⟨919,"103 CMR 453.02",art919p0⟩

-- 103 CMR 453.03 https://www.mass.gov/regulations/103-CMR-45300-selection-procedures-and-cadre-positions
def art920p0 : Array Rule := #[
  -- 103 CMR 453.00 is applicable to all male pre-release and minimum security level correctional institutions.
  ⟨.scope, "103 CMR 453.00", .yes, .no, "to all male pre-release and minimum security level correctional institutions", [], (.fact "to all male pre-release and minimum security level correctional institutions"), .review, 16509⟩
]
def art920 : Article := ⟨920,"103 CMR 453.03",art920p0⟩

-- 103 CMR 453.04 https://www.mass.gov/regulations/103-CMR-45300-selection-procedures-and-cadre-positions
def art921p0 : Array Rule := #[
  -- 103 CMR 453 is issued pursuant to M.G.L. c. 124, §§ 1(e), (f), (g), (q) and c.127, §§ 48 and 83B.
  ⟨.statement, "", .yes, .no, "103 CMR 453 is issued pursuant to M.G.L. c. 124, §§ 1(e), (f), (g), (q) and c.127, §§ 48 and 83B.", [], (.fact "103 CMR 453 is issued pursuant to M.G.L. c. 124, §§ 1(e), (f), (g), (q) and c.127, §§ 48 and 83B."), .nonoperative, 16510⟩,
  -- 103 CMR 453.00 is not intended to confer any procedural or substantive rights not otherwise granted by state or federal law, nor any private cause of action.
  ⟨.statement, "", .yes, .no, "103 CMR 453.00 is not intended to confer any procedural or substantive rights not otherwise granted by state or federal law, nor any private cause of action.", [], (.fact "103 CMR 453.00 is not intended to confer any procedural or substantive rights not otherwise granted by state or federal law, nor any private cause of action."), .nonoperative, 16511⟩
]
def art921 : Article := ⟨921,"103 CMR 453.04",art921p0⟩

-- 103 CMR 453.05 https://www.mass.gov/regulations/103-CMR-45300-selection-procedures-and-cadre-positions
def art922p0 : Array Rule := #[
  -- 103 CMR453.00 shall be maintained within the central policy file at the Department and shallbe accessible to all Department employees.
  ⟨.duty, "103 CMR453.00", .yes, .no, "be maintained within the central policy file at the Department and shallbe accessible to all Department employees", [], (.fact "be maintained within the central policy file at the Department and shallbe accessible to all Department employees"), .review, 16512⟩,
  -- A copy of 103 CMR 453.000 shall also be maintained in each superintendent's central policy file and at each inmate library.
  ⟨.duty, "A copy of 103 CMR 453.000", .yes, .no, "also be maintained in each superintendent's central policy file and at each inmate library", [], (.fact "also be maintained in each superintendent's central policy file and at each inmate library"), .review, 16513⟩
]
def art922 : Article := ⟨922,"103 CMR 453.05",art922p0⟩

-- 103 CMR 453.06 https://www.mass.gov/regulations/103-CMR-45300-selection-procedures-and-cadre-positions
def art923p0 : Array Rule := #[
  -- Assistant Deputy Commissioner of Classification – A senior level manager who reports to the Deputy Commissioner of the Classification, Programs and Reentry Division, and is responsible for ensuring policy compliance and standardization of procedures in such areas as classification, date computation, sex offender management, victim services, central records and inmate risk and placement.
  ⟨.statement, "", .yes, .no, "Assistant Deputy Commissioner of Classification – A senior level manager who reports to the Deputy Commissioner of the Classification, Programs and Reentry Division, and is responsible for ensuring policy compliance and standardization of procedures in such areas as classification, date computation, sex offender management, victim services, central records and inmate risk and placement.", [], (.fact "Assistant Deputy Commissioner of Classification – A senior level manager who reports to the Deputy Commissioner of the Classification, Programs and Reentry Division, and is responsible for ensuring policy compliance and standardization of procedures in such areas as classification, date computation, sex offender management, victim services, central records and inmate risk and placement."), .nonoperative, 16514⟩,
  -- Cadre - A core group of criminally sentenced inmates with special skills or abilities (e.g., cooking, maintenance, clerical) who are utilized in providing direct services to a pre-release state correctional institution on a standard work schedule basis.
  ⟨.statement, "", .yes, .no, "Cadre - A core group of criminally sentenced inmates with special skills or abilities (e.g., cooking, maintenance, clerical) who are utilized in providing direct services to a pre-release state correctional institution on a standard work schedule basis.", [], (.fact "Cadre - A core group of criminally sentenced inmates with special skills or abilities (e.g., cooking, maintenance, clerical) who are utilized in providing direct services to a pre-release state correctional institution on a standard work schedule basis."), .nonoperative, 16515⟩,
  -- Cadre Position - A previously established full-time work placement within a pre-release state correctional institution.
  ⟨.statement, "", .yes, .no, "Cadre Position - A previously established full-time work placement within a pre-release state correctional institution.", [], (.fact "Cadre Position - A previously established full-time work placement within a pre-release state correctional institution."), .nonoperative, 16516⟩,
  -- Classification Board - A committee of institutional or Departmental employees which makes recommendations concerning an inmate’s custody level and program participation.
  ⟨.statement, "", .yes, .no, "Classification Board - A committee of institutional or Departmental employees which makes recommendations concerning an inmate’s custody level and program participation.", [], (.fact "Classification Board - A committee of institutional or Departmental employees which makes recommendations concerning an inmate’s custody level and program participation."), .nonoperative, 16517⟩,
  -- Commissioner - Chief executive officer of the Department of Correction Department - The Department of Correction
  ⟨.statement, "", .yes, .no, "Commissioner - Chief executive officer of the Department of Correction Department - The Department of Correction", [], (.fact "Commissioner - Chief executive officer of the Department of Correction Department - The Department of Correction"), .nonoperative, 16518⟩
]
def art923 : Article := ⟨923,"103 CMR 453.06",art923p0⟩

-- 103 CMR 453.07 https://www.mass.gov/regulations/103-CMR-45300-selection-procedures-and-cadre-positions
def art924p0 : Array Rule := #[
  -- The superintendent of each pre-release state correctional institution may identify the cadre needs and establish the number of cadre positions for the institution, subjectto the approvalof the Assistant Deputy Commissioner of Classification.
  ⟨.permission, "The superintendent of each pre-release state correctional institution", .yes, .no, "identify the cadre needs and establish the number of cadre positions for the institution, subjectto the approvalof the Assistant Deputy Commissioner of Classification", [], (.fact "identify the cadre needs and establish the number of cadre positions for the institution, subjectto the approvalof the Assistant Deputy Commissioner of Classification"), .review, 16519⟩
]
def art924 : Article := ⟨924,"103 CMR 453.07",art924p0⟩

-- 103 CMR 453.08 https://www.mass.gov/regulations/103-CMR-45300-selection-procedures-and-cadre-positions
def art925p0 : Array Rule := #[
  -- (1) An inmate cadre applicant shall have established minimum security status in accordance with 103 CMR 420.00: Classification.
  ⟨.duty, "An inmate cadre applicant", .yes, .no, "have established minimum security status in accordance with 103 CMR 420.00: Classification", [], (.fact "have established minimum security status in accordance with 103 CMR 420.00: Classification"), .review, 16520⟩,
  -- (2) Inmates serving sentences for violations of M.G.L. c. 265, §§ 22, 22A, 23 or 24 or for an attempt to commit a crime referred to in M.G.L. c. 265, §§ 22, 22A, 23, and 24 shall not be eligible to fill cadre positions at MCI-Plymouth in accordance with M.G.L. c.127, § 83B.
  ⟨.ban, "Inmates serving sentences for violations of M.G.L. c. 265, §§ 22, 22A, 23 or 24 or for an attempt to commit a crime referred to in M.G.L. c. 265, §§ 22, 22A, 23, and 24", .yes, .no, "be eligible to fill cadre positions at MCI-Plymouth in accordance with M.G.L. c.127, § 83B", [], (.fact "be eligible to fill cadre positions at MCI-Plymouth in accordance with M.G.L. c.127, § 83B"), .review, 16521⟩
]
def art925 : Article := ⟨925,"103 CMR 453.08",art925p0⟩

-- 103 CMR 453.09 https://www.mass.gov/regulations/103-CMR-45300-selection-procedures-and-cadre-positions
def art926p0 : Array Rule := #[
  -- (l) When a cadre position is established in a pre-release state correctional institution or when there are no more than 60 days remaining before an existing cadre position will become vacant the superintendent or designee, shall screen his/her population for eligible and suitable candidates.
  ⟨.duty, "", (.either (.fact "When a cadre position is established in a pre-release state correctional institution") (.fact "when there are no more than 60 days remaining before an existing cadre position will become vacant the superintendent or designee")), .no, "screen his/her population for eligible and suitable candidates", [⟨"no more than 60 days",.le,60,1,"day"⟩], (.fact "screen his/her population for eligible and suitable candidates"), .review, 16522⟩,
  -- If the superintendent cannot identify an eligible and suitable candidate, then a job description shall be prepared containing detailed job information, including skills and experience required and duties and responsibilities of the job.
  ⟨.ban, "", (.fact "If the superintendent"), .no, "identify an eligible and suitable candidate, then a job description shall be prepared containing detailed job information, including skills and experience required and duties and responsibilities of the job", [], (.fact "identify an eligible and suitable candidate, then a job description shall be prepared containing detailed job information, including skills and experience required and duties and responsibilities of the job"), .review, 16523⟩,
  -- (2) The superintendent of said institution shall submit the cadre posting to the Assistant Deputy Commissioner of Classification.
  ⟨.duty, "The superintendent of said institution", .yes, .no, "submit the cadre posting to the Assistant Deputy Commissioner of Classification", [], (.fact "submit the cadre posting to the Assistant Deputy Commissioner of Classification"), .draft, 16524⟩,
  -- (3) The Assistant Deputy Commissioner of Classification or designee shall notify each minimum security level state correctional institution of the cadre position vacancy and shall disseminate a copy of the cadre posting with a final date for submission of inmate requests.
  ⟨.duty, "The Assistant Deputy Commissioner of Classification or designee", .yes, .no, "notify each minimum security level state correctional institution of the cadre position vacancy and shall disseminate a copy of the cadre posting with a final date for submission of inmate requests", [], (.both (.fact "notify each minimum security level state correctional institution of the cadre position vacancy") (.fact "disseminate a copy of the cadre posting with a final date for submission of inmate requests")), .review, 16525⟩,
  -- (4) Cadre wages are as provided in 103 CMR 405.00: Inmate Funds.
  ⟨.statement, "", .yes, .no, "(4) Cadre wages are as provided in 103 CMR 405.00: Inmate Funds.", [], (.fact "(4) Cadre wages are as provided in 103 CMR 405.00: Inmate Funds."), .nonoperative, 16526⟩
]
def art926 : Article := ⟨926,"103 CMR 453.09",art926p0⟩

-- 103 CMR 453.10 https://www.mass.gov/regulations/103-CMR-45300-selection-procedures-and-cadre-positions
def art927p0 : Array Rule := #[
  -- Inmates interested in applying for a cadre position shall submit a request to the superintendent of their respective institutions and such inmates shall provide information and evidence that qualify them for the position.
  ⟨.duty, "Inmates interested in applying for a cadre position", .yes, .no, "submit a request to the superintendent of their respective institutions and such inmates shall provide information and evidence that qualify them for the position", [], (.fact "submit a request to the superintendent of their respective institutions and such inmates shall provide information and evidence that qualify them for the position"), .review, 16527⟩
]
def art927 : Article := ⟨927,"103 CMR 453.10",art927p0⟩

-- 103 CMR 453.11 https://www.mass.gov/regulations/103-CMR-45300-selection-procedures-and-cadre-positions
def art928p0 : Array Rule := #[
  -- The superintendent, or designee, at each minimum security level state correctional institution shall schedule a classification board in accordance with 103 CMR 420.00: Classification to consider the eligibilityofinmate applicants for cadre positions.
  ⟨.duty, "The superintendent, or designee, at each minimum security level state correctional institution", .yes, .no, "schedule a classification board in accordance with 103 CMR 420.00: Classification to consider the eligibilityofinmate applicants for cadre positions", [], (.fact "schedule a classification board in accordance with 103 CMR 420.00: Classification to consider the eligibilityofinmate applicants for cadre positions"), .review, 16528⟩,
  -- In determining eligibility, the classification board shall consider the inmate meets the minimum eligibility criteria as set forth in l03 CMR 453.08 and further meets the specifications set forth in the cadre posting.
  ⟨.duty, "In determining eligibility, the classification board", .yes, .no, "consider the inmate meets the minimum eligibility criteria as set forth in l03 CMR 453.08 and further meets the specifications set forth in the cadre posting", [], (.fact "consider the inmate meets the minimum eligibility criteria as set forth in l03 CMR 453.08 and further meets the specifications set forth in the cadre posting"), .review, 16529⟩,
  -- All recommendations shall be processed in accordance with 103 CMR 420.00: Classification.
  ⟨.duty, "All recommendations", .yes, .no, "be processed in accordance with 103 CMR 420.00: Classification", [], (.fact "be processed in accordance with 103 CMR 420.00: Classification"), .review, 16530⟩
]
def art928 : Article := ⟨928,"103 CMR 453.11",art928p0⟩

-- 103 CMR 453.12 https://www.mass.gov/regulations/103-CMR-45300-selection-procedures-and-cadre-positions
def art929p0 : Array Rule := #[
  -- The Assistant Deputy Commissioner of Classification or designee shall review the classification board’s recommendation and make a finaldecisionregardingthe inmate’s suitability and eligibility for the vacantcadre position.
  ⟨.duty, "The Assistant Deputy Commissioner of Classification or designee", .yes, .no, "review the classification board’s recommendation and make a finaldecisionregardingthe inmate’s suitability and eligibility for the vacantcadre position", [], (.fact "review the classification board’s recommendation and make a finaldecisionregardingthe inmate’s suitability and eligibility for the vacantcadre position"), .review, 16531⟩,
  -- All classification board recommendations that are approved by the Assistant Deputy Commissioner of Classification or designee shall be forwarded to the superintendent of the facility with the vacant cadre position.
  ⟨.duty, "All classification board recommendations", (.fact "that are approved by the Assistant Deputy Commissioner of Classification or designee"), .no, "be forwarded to the superintendent of the facility with the vacant cadre position", [], (.fact "be forwarded to the superintendent of the facility with the vacant cadre position"), .review, 16532⟩,
  -- The superintendent or designee shall review the classification material of all approved inmates and select an inmate to fill the position.
  ⟨.duty, "The superintendent or designee", .yes, .no, "review the classification material of all approved inmates and select an inmate to fill the position", [], (.fact "review the classification material of all approved inmates and select an inmate to fill the position"), .review, 16533⟩
]
def art929 : Article := ⟨929,"103 CMR 453.12",art929p0⟩

-- 103 CMR 453.13 https://www.mass.gov/regulations/103-CMR-45300-selection-procedures-and-cadre-positions
def art930p0 : Array Rule := #[
  -- Whenever a superintendent believes that the cadre status of an inmate should be terminated for failureto fulfill the duties and responsibilities of his cadre position, or because the inmate has beenfound guilty and received a sanction for a serious disciplinary infraction, the inmate's cadre status should be reviewed by the superintendent or designee to consider possible termination of that status and transfer from the state correctional facility in accordance with 103 CMR 420.00: Classification.
  ⟨.procedure, "", (.fact "Whenever a superintendent believes that the cadre status of an inmate"), .no, "be terminated for failureto fulfill the duties and responsibilities of his cadre position, or because the inmate has beenfound guilty and received a sanction for a serious disciplinary infraction, the inmate's cadre status should be reviewed by the superintendent or designee to consider possible termination of that status and transfer from the state correctional facility in accordance with 103 CMR 420.00: Classification", [], (.fact "be terminated for failureto fulfill the duties and responsibilities of his cadre position, or because the inmate has beenfound guilty and received a sanction for a serious disciplinary infraction, the inmate's cadre status should be reviewed by the superintendent or designee to consider possible termination of that status and transfer from the state correctional facility in accordance with 103 CMR 420.00: Classification"), .review, 16534⟩
]
def art930 : Article := ⟨930,"103 CMR 453.13",art930p0⟩

-- 103 CMR 453.14 https://www.mass.gov/regulations/103-CMR-45300-selection-procedures-and-cadre-positions
def art931p0 : Array Rule := #[
  -- The Commissioner or a designee shall be responsible for monitoring 103 CMR 453.00 throughout the Department.
  ⟨.duty, "The Commissioner or a designee", .yes, .no, "be responsible for monitoring 103 CMR 453.00 throughout the Department", [], (.fact "be responsible for monitoring 103 CMR 453.00 throughout the Department"), .review, 16535⟩,
  -- The superintendent of each correctional institution shall be responsible for the implementation of 103 CMR 453.00 within the institution.
  ⟨.duty, "The superintendent of each correctional institution", .yes, .no, "be responsible for the implementation of 103 CMR 453.00 within the institution", [], (.fact "be responsible for the implementation of 103 CMR 453.00 within the institution"), .review, 16536⟩
]
def art931 : Article := ⟨931,"103 CMR 453.14",art931p0⟩

-- 103 CMR 453.15 https://www.mass.gov/regulations/103-CMR-45300-selection-procedures-and-cadre-positions
def art932p0 : Array Rule := #[
  -- 103 CMR 453.00 shall be reviewed annually by the Commissioner or a designee.
  ⟨.duty, "103 CMR 453.00", .yes, .no, "be reviewed annually by the Commissioner or a designee", [], (.fact "be reviewed annually by the Commissioner or a designee"), .review, 16537⟩,
  -- The party or parties conducting the review shall submit a memorandum to the Commissioner with a copy to the central policy file, indicating that the review has been completed.
  ⟨.duty, "The party or parties conducting the review", .yes, .no, "submit a memorandum to the Commissioner with a copy to the central policy file, indicating that the review has been completed", [], (.fact "submit a memorandum to the Commissioner with a copy to the central policy file, indicating that the review has been completed"), .draft, 16538⟩,
  -- Recommendations for revisions, additions or deletions shall be included.
  ⟨.duty, "Recommendations for revisions, additions or deletions", .yes, .no, "be included", [], (.fact "be included"), .review, 16539⟩
]
def art932 : Article := ⟨932,"103 CMR 453.15",art932p0⟩

-- 103 CMR 453.16 https://www.mass.gov/regulations/103-CMR-45300-selection-procedures-and-cadre-positions
def art933p0 : Array Rule := #[
  -- If any article, section, subsection, sentence, clause or phrase of 103 CMR 453.00 is contrary to statute, in excess of the authority of the Commissioner, or otherwise inoperative, such decision shall not affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 453.00.
  ⟨.ban, "section, subsection, sentence, clause or phrase of 103 CMR 453.00 is contrary to statute, in excess of the authority of the Commissioner, or otherwise inoperative, such decision", (.fact "If any article"), .no, "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 453.00", [], (.fact "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 453.00"), .review, 16540⟩,
  -- REGULATORY AUTHORITY 103 CMR 453.00: M.G.L. c. 124, §§1(e),1(f),1(g),1(q) and c. 127, §§ 48 and 83B.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 453.00: M.G.L. c. 124, §§1(e),1(f),1(g),1(q) and c. 127, §§ 48 and 83B.", [], (.fact "REGULATORY AUTHORITY 103 CMR 453.00: M.G.L. c. 124, §§1(e),1(f),1(g),1(q) and c. 127, §§ 48 and 83B."), .nonoperative, 16541⟩
]
def art933 : Article := ⟨933,"103 CMR 453.16",art933p0⟩

-- 103 CMR 455.01 https://www.mass.gov/regulations/103-CMR-45500-correctional-industries
def art934p0 : Array Rule := #[
  -- The purpose of 103 CMR 455.00 is to establish Department procedures regarding Correctional Industries.
  ⟨.purpose, "The", .yes, .no, "103 CMR 455.00 is to establish Department procedures regarding Correctional Industries", [], (.fact "103 CMR 455.00 is to establish Department procedures regarding Correctional Industries"), .review, 16542⟩
]
def art934 : Article := ⟨934,"103 CMR 455.01",art934p0⟩

-- 103 CMR 455.02 https://www.mass.gov/regulations/103-CMR-45500-correctional-industries
def art935p0 : Array Rule := #[
  -- 103 CMR 455.00 cancels all previous Department policy statements, bulletins, directives, orders, notices, rules or regulations regarding Correctional Industries which are inconsistent with 103 CMR 455.00.
  ⟨.repeal, "103 CMR 455.00", .yes, .no, "all previous Department policy statements, bulletins, directives, orders, notices, rules or regulations regarding Correctional Industries which are inconsistent with 103 CMR 455.00", [], (.fact "all previous Department policy statements, bulletins, directives, orders, notices, rules or regulations regarding Correctional Industries which are inconsistent with 103 CMR 455.00"), .review, 16543⟩
]
def art935 : Article := ⟨935,"103 CMR 455.02",art935p0⟩

-- 103 CMR 455.03 https://www.mass.gov/regulations/103-CMR-45500-correctional-industries
def art936p0 : Array Rule := #[
  -- 103 CMR 455.00 applies to all Department of Correction employees in general and, specifically, to employees at correctional institutions which have an industries program.
  ⟨.scope, "103 CMR 455.00", .yes, .no, "all Department of Correction employees in general and, specifically, to employees at correctional institutions which have an industries program", [], (.fact "all Department of Correction employees in general and, specifically, to employees at correctional institutions which have an industries program"), .review, 16544⟩
]
def art936 : Article := ⟨936,"103 CMR 455.03",art936p0⟩

-- 103 CMR 455.04 https://www.mass.gov/regulations/103-CMR-45500-correctional-industries
def art937p0 : Array Rule := #[
  -- 103 CMR 455.00 will be maintained within the Central Policy File of the Department and will be accessible to all Department employees.
  ⟨.procedure, "103 CMR 455.00", .yes, .no, "be maintained within the Central Policy File of the Department and will be accessible to all Department employees", [], (.fact "be maintained within the Central Policy File of the Department and will be accessible to all Department employees"), .review, 16545⟩,
  -- A copy of 103 CMR 455.00 shall be maintained in each Superintendent’s Central Policy File, in the office of the Industries Supervisor of those institutions that have an industries program, and in each inmate library.
  ⟨.duty, "A copy of 103 CMR 455.00", .yes, .no, "be maintained in each Superintendent’s Central Policy File, in the office of the Industries Supervisor of those institutions that have an industries program, and in each inmate library", [], (.fact "be maintained in each Superintendent’s Central Policy File, in the office of the Industries Supervisor of those institutions that have an industries program, and in each inmate library"), .review, 16546⟩
]
def art937 : Article := ⟨937,"103 CMR 455.04",art937p0⟩

-- 103 CMR 455.05 https://www.mass.gov/regulations/103-CMR-45500-correctional-industries
def art938p0 : Array Rule := #[
  -- Assignment Officer. A correctional officer given the responsibility of supervising an institutional work program.
  ⟨.definition, "Assignment Officer", .yes, .no, "A correctional officer given the responsibility of supervising an institutional work program", [], (.fact "A correctional officer given the responsibility of supervising an institutional work program"), .review, 16547⟩,
  -- Classification Board. A committee of institutional or Departmental employees which makes recommendations to the Superintendent concerning an inmate’s program participation or placement within the Department of Correction.
  ⟨.definition, "Classification Board", .yes, .no, "A committee of institutional or Departmental employees which makes recommendations to the Superintendent concerning an inmate’s program participation or placement within the Department of Correction", [], (.fact "A committee of institutional or Departmental employees which makes recommendations to the Superintendent concerning an inmate’s program participation or placement within the Department of Correction"), .review, 16548⟩,
  -- Commissioner. The Commissioner of Correction.
  ⟨.definition, "Commissioner", .yes, .no, "The Commissioner of Correction", [], (.fact "The Commissioner of Correction"), .review, 16549⟩,
  -- Correctional Industry. An activity existing in a correctional system which uses inmate labor to produce goods and/or services for sale.
  ⟨.definition, "Correctional Industry", .yes, .no, "An activity existing in a correctional system which uses inmate labor to produce goods and/or services for sale", [], (.fact "An activity existing in a correctional system which uses inmate labor to produce goods and/or services for sale"), .review, 16550⟩,
  -- The price of all articles and materials, supplied by the prison to the Commonwealth, counties, cities and towns, shall conform as nearly as feasible to reflect current pricing paid by the State and municipalities for similar goods manufactured outside of the prison.
  ⟨.duty, "The price of all articles and materials, supplied by the prison to the Commonwealth, counties, cities and towns", .yes, .no, "conform as nearly as feasible to reflect current pricing paid by the State and municipalities for similar goods manufactured outside of the prison", [], (.fact "conform as nearly as feasible to reflect current pricing paid by the State and municipalities for similar goods manufactured outside of the prison"), .review, 16551⟩,
  -- (MA REG. # 1353, Dated 12-1-17) Department.
  ⟨.statement, "", .yes, .no, "(MA REG. # 1353, Dated 12-1-17) Department.", [], (.fact "(MA REG. # 1353, Dated 12-1-17) Department."), .nonoperative, 16552⟩,
  -- The Department of Correction. Director of Industries.
  ⟨.statement, "", .yes, .no, "The Department of Correction. Director of Industries.", [], (.fact "The Department of Correction. Director of Industries."), .nonoperative, 16553⟩,
  -- The person who is responsible for the operation and direction of all Correctional Industries.
  ⟨.statement, "", .yes, .no, "The person who is responsible for the operation and direction of all Correctional Industries.", [], (.fact "The person who is responsible for the operation and direction of all Correctional Industries."), .nonoperative, 16554⟩,
  -- Directory of Occupations. A document published by the U.S.
  ⟨.definition, "Directory of Occupations", .yes, .no, "A document published by the U.S", [], (.fact "A document published by the U.S"), .review, 16555⟩,
  -- Department of Labor which classifies all job descriptions by number.
  ⟨.statement, "", .yes, .no, "Department of Labor which classifies all job descriptions by number.", [], (.fact "Department of Labor which classifies all job descriptions by number."), .nonoperative, 16556⟩,
  -- Industries Supervisor. The Industries staff person who is appointed by the Commissioner to oversee and manage the industries operation of a particular institution.
  ⟨.definition, "Industries Supervisor", .yes, .no, "The Industries staff person who is appointed by the Commissioner to oversee and manage the industries operation of a particular institution", [], (.fact "The Industries staff person who is appointed by the Commissioner to oversee and manage the industries operation of a particular institution"), .review, 16557⟩,
  -- Operating Unit. One distinct operation of industries activity which may be operated as a cost center or separate accounting entity.
  ⟨.permission, "Operating Unit. One distinct operation of industries activity", (.fact "which"), .no, "be operated as a cost center or separate accounting entity", [], (.fact "be operated as a cost center or separate accounting entity"), .review, 16558⟩,
  -- It may take the form of a manufacturing operation such as furniture making or a service activity such as warehousing.
  ⟨.permission, "It", .yes, .no, "take the form of a manufacturing operation such as furniture making or a service activity such as warehousing", [], (.fact "take the form of a manufacturing operation such as furniture making or a service activity such as warehousing"), .review, 16559⟩,
  -- Superintendent. The Chief Administrative Officer of a Correctional Institution.
  ⟨.definition, "Superintendent", .yes, .no, "The Chief Administrative Officer of a Correctional Institution", [], (.fact "The Chief Administrative Officer of a Correctional Institution"), .review, 16560⟩
]
def art938 : Article := ⟨938,"103 CMR 455.05",art938p0⟩

-- 103 CMR 455.06 https://www.mass.gov/regulations/103-CMR-45500-correctional-industries
def art939p0 : Array Rule := #[
  -- The Industries Division operates as a part of the Department of Correction.
  ⟨.statement, "", .yes, .no, "The Industries Division operates as a part of the Department of Correction.", [], (.fact "The Industries Division operates as a part of the Department of Correction."), .nonoperative, 16561⟩,
  -- The primary mission of Industries, as with the Department of Correction, is the safety of the public.
  ⟨.statement, "", .yes, .no, "The primary mission of Industries, as with the Department of Correction, is the safety of the public.", [], (.fact "The primary mission of Industries, as with the Department of Correction, is the safety of the public."), .nonoperative, 16562⟩,
  -- Institutional security is the primary objective within which all industries activities and programs are carried out.
  ⟨.statement, "", .yes, .no, "Institutional security is the primary objective within which all industries activities and programs are carried out.", [], (.fact "Institutional security is the primary objective within which all industries activities and programs are carried out."), .nonoperative, 16563⟩,
  -- While profitability and the creation of inmate employment are goals of the program, they must never be allowed to supersede security as the primary objective.
  ⟨.duty, "While profitability and the creation of inmate employment are goals of the program, they", .yes, .no, "never be allowed to supersede security as the primary objective", [], (.fact "never be allowed to supersede security as the primary objective"), .review, 16564⟩,
  -- The Department of Correction will, within the framework of security, attempt to create industries programs which include, but are not limited to the following:
  ⟨.procedure, "The Department of Correction", .yes, .no, "within the framework of security, attempt to create industries programs which include, but are not limited to the following", [], (.fact "within the framework of security, attempt to create industries programs which include, but are not limited to the following"), .review, 16565⟩,
  -- (1) A maximization of inmate work opportunities within our institutions consistent with cost efficiency and security;
  ⟨.statement, "", .yes, .no, "(1) A maximization of inmate work opportunities within our institutions consistent with cost efficiency and security;", [], (.fact "(1) A maximization of inmate work opportunities within our institutions consistent with cost efficiency and security;"), .nonoperative, 16566⟩,
  -- (2) A work environment which mirrors that found in comparable outside industry;
  ⟨.statement, "", .yes, .no, "(2) A work environment which mirrors that found in comparable outside industry;", [], (.fact "(2) A work environment which mirrors that found in comparable outside industry;"), .nonoperative, 16567⟩,
  -- (3) Use of current technology wherever possible;
  ⟨.statement, "", .yes, .no, "(3) Use of current technology wherever possible;", [], (.fact "(3) Use of current technology wherever possible;"), .nonoperative, 16568⟩,
  -- (4) High standards of production as measured by quantity and quality;
  ⟨.statement, "", .yes, .no, "(4) High standards of production as measured by quantity and quality;", [], (.fact "(4) High standards of production as measured by quantity and quality;"), .nonoperative, 16569⟩,
  -- (5) Opportunities for a wide range of skill development;
  ⟨.statement, "", .yes, .no, "(5) Opportunities for a wide range of skill development;", [], (.fact "(5) Opportunities for a wide range of skill development;"), .nonoperative, 16570⟩,
  -- (6) Linkage between job performance and rewards for participants;
  ⟨.statement, "", .yes, .no, "(6) Linkage between job performance and rewards for participants;", [], (.fact "(6) Linkage between job performance and rewards for participants;"), .nonoperative, 16571⟩,
  -- (7) Development of programs which are self-sustaining and economical for the taxpayer.
  ⟨.statement, "", .yes, .no, "(7) Development of programs which are self-sustaining and economical for the taxpayer.", [], (.fact "(7) Development of programs which are self-sustaining and economical for the taxpayer."), .nonoperative, 16572⟩
]
def art939 : Article := ⟨939,"103 CMR 455.06",art939p0⟩

-- 103 CMR 455.07 https://www.mass.gov/regulations/103-CMR-45500-correctional-industries
def art940p0 : Array Rule := #[
  -- Each Superintendent who has an industries program in the institution, in conjunction with the Industries Supervisor, shall develop a method of inmate assignments to the industries program which shall include, but not be limited to:
  ⟨.duty, "Each Superintendent", (.fact "who has an industries program in the institution, in conjunction with the Industries Supervisor"), .no, "develop a method of inmate assignments to the industries program which shall include, but not be limited to", [], (.fact "develop a method of inmate assignments to the industries program which shall include, but not be limited to"), .review, 16573⟩,
  -- (1) Compulsory job assignments within the limits of the industries programs’ needs;
  ⟨.statement, "", .yes, .no, "(1) Compulsory job assignments within the limits of the industries programs’ needs;", [], (.fact "(1) Compulsory job assignments within the limits of the industries programs’ needs;"), .nonoperative, 16574⟩,
  -- (2) Work force requirements to fill job vacancies;
  ⟨.statement, "", .yes, .no, "(2) Work force requirements to fill job vacancies;", [], (.fact "(2) Work force requirements to fill job vacancies;"), .nonoperative, 16575⟩,
  -- (3) Procedures for posting job assignment vacancies;
  ⟨.statement, "", .yes, .no, "(3) Procedures for posting job assignment vacancies;", [], (.fact "(3) Procedures for posting job assignment vacancies;"), .nonoperative, 16576⟩,
  -- (4) Prior to being hired for an initial industries position, an inmate shall be screened by a Classification Board.
  ⟨.duty, "Prior to being hired for an initial industries position, an inmate", .yes, .no, "be screened by a Classification Board", [], (.fact "be screened by a Classification Board"), .review, 16577⟩,
  -- The screening process shall include the following:
  ⟨.inclusion, "The screening process", .yes, .no, "the following", [], (.fact "the following"), .review, 16578⟩,
  -- (a) Determination of suitability and eligibility for a skilled or unskilled industries position in accordance with 103 CMR 455.08: Job Listings.
  ⟨.statement, "", .yes, .no, "(a) Determination of suitability and eligibility for a skilled or unskilled industries position in accordance with 103 CMR 455.08: Job Listings.", [], (.fact "(a) Determination of suitability and eligibility for a skilled or unskilled industries position in accordance with 103 CMR 455.08: Job Listings."), .nonoperative, 16579⟩,
  -- (b) Once such determination regarding suitability and eligibility is made, an industries position referral form shall be completed by the Classification Board Counselor and forwarded to the Assignment Officer or designee.
  ⟨.duty, "Once such determination regarding suitability and eligibility is made, an industries position referral form", .yes, .no, "be completed by the Classification Board Counselor and forwarded to the Assignment Officer or designee", [], (.fact "be completed by the Classification Board Counselor and forwarded to the Assignment Officer or designee"), .review, 16580⟩,
  -- (c) The Assignment Officer or designee shall forward the referral form to the Industries Supervisor (or designee) for the purpose of interviewing the inmate.
  ⟨.duty, "The Assignment Officer or designee", .yes, .no, "forward the referral form to the Industries Supervisor (or designee) for the purpose of interviewing the inmate", [], (.fact "forward the referral form to the Industries Supervisor (or designee) for the purpose of interviewing the inmate"), .review, 16581⟩,
  -- (d) Once the Industry Supervisor has made a decision regarding the referred inmate’s hiring, he or she shall complete and return the Industries Referral Form to the Assignment Officer who will then forward the form to the designated classification staff member for placement in the inmate’s six-part folder.
  ⟨.duty, "Once the Industry Supervisor has made a decision regarding the referred inmate’s hiring, he or she", .yes, .no, "complete and return the Industries Referral Form to the Assignment Officer who will then forward the form to the designated classification staff member for placement in the inmate’s six-part folder", [], (.fact "complete and return the Industries Referral Form to the Assignment Officer who will then forward the form to the designated classification staff member for placement in the inmate’s six-part folder"), .review, 16582⟩,
  -- (5) Subsequent job assignments within the industries division will not require a classification hearing but will be at the discretion of the Industry Supervisor.
  ⟨.ban, "Subsequent job assignments within the industries division", .yes, .no, "require a classification hearing but will be at the discretion of the Industry Supervisor", [], (.fact "require a classification hearing but will be at the discretion of the Industry Supervisor"), .review, 16583⟩,
  -- (6) It shall be the responsibility of the designated classification staff member to monitor and appropriately channel incoming industry referrals and to generate industry referrals both internally and for other institution industry programs as well.
  ⟨.construction, "It", .yes, .no, "be the responsibility of the designated classification staff member to monitor and appropriately channel incoming industry referrals and to generate industry referrals both internally and for other institution industry programs as well", [], (.fact "be the responsibility of the designated classification staff member to monitor and appropriately channel incoming industry referrals and to generate industry referrals both internally and for other institution industry programs as well"), .review, 16584⟩,
  -- If all other factors permit, they will seek transfer of the inmate to the institution with an industry requiring that skill.
  ⟨.procedure, "they", (.fact "If all other factors permit"), .no, "seek transfer of the inmate to the institution with an industry requiring that skill", [], (.fact "seek transfer of the inmate to the institution with an industry requiring that skill"), .review, 16585⟩
]
def art940 : Article := ⟨940,"103 CMR 455.07",art940p0⟩

-- 103 CMR 455.08 https://www.mass.gov/regulations/103-CMR-45500-correctional-industries
def art941p0 : Array Rule := #[
  -- (1) A listing of the necessary number of jobs by title and rating shall be established for each institutional shop.
  ⟨.duty, "A listing of the necessary number of jobs by title and rating", .yes, .no, "be established for each institutional shop", [], (.fact "be established for each institutional shop"), .review, 16586⟩,
  -- All listings shall be approved by the institution Superintendent and the Department’s Director of Industries.
  ⟨.duty, "All listings", .yes, .no, "be approved by the institution Superintendent and the Department’s Director of Industries", [], (.fact "be approved by the institution Superintendent and the Department’s Director of Industries"), .review, 16587⟩,
  -- (2) All industrial jobs shall be rated and listed in accordance with the Directory of Occupations.
  ⟨.duty, "All industrial jobs", .yes, .no, "be rated and listed in accordance with the Directory of Occupations", [], (.fact "be rated and listed in accordance with the Directory of Occupations"), .review, 16588⟩,
  -- (3) Job availability shall be communicated through the Institutional Assignment Officer.
  ⟨.duty, "Job availability", .yes, .no, "be communicated through the Institutional Assignment Officer", [], (.fact "be communicated through the Institutional Assignment Officer"), .review, 16589⟩,
  -- (4) The Prison Industries Skilled Labor Position Booklet shall be made available to all classification board members.
  ⟨.duty, "The Prison Industries Skilled Labor Position Booklet", .yes, .no, "be made available to all classification board members", [], (.fact "be made available to all classification board members"), .review, 16590⟩,
  -- This booklet identifies available industry positions at participating institutions in accordance with position listings defined in the Directory of Occupations.
  ⟨.statement, "", .yes, .no, "This booklet identifies available industry positions at participating institutions in accordance with position listings defined in the Directory of Occupations.", [], (.fact "This booklet identifies available industry positions at participating institutions in accordance with position listings defined in the Directory of Occupations."), .nonoperative, 16591⟩
]
def art941 : Article := ⟨941,"103 CMR 455.08",art941p0⟩

-- 103 CMR 455.09 https://www.mass.gov/regulations/103-CMR-45500-correctional-industries
def art942p0 : Array Rule := #[
  -- (1) In accordance with M.G.L. c. 127, § 48A, the Commissioner is authorized, subject to appropriation from the General Fund, to establish a system of compensation for inmates of the correctional institutions of the Commonwealth who perform good and satisfactory work.
  ⟨.statement, "", .yes, .no, "(1) In accordance with M.G.L. c. 127, § 48A, the Commissioner is authorized, subject to appropriation from the General Fund, to establish a system of compensation for inmates of the correctional institutions of the Commonwealth who perform good and satisfactory work.", [], (.fact "(1) In accordance with M.G.L. c. 127, § 48A, the Commissioner is authorized, subject to appropriation from the General Fund, to establish a system of compensation for inmates of the correctional institutions of the Commonwealth who perform good and satisfactory work."), .nonoperative, 16592⟩,
  -- The Commissioner may establish a graduated scale of compensation to be paid to inmates in accordance with their skill and industry, and the Commissioner shall establish, and may at any time amend or annul rules and regulations for carrying out the purposes of 103 CMR 455.09.
  ⟨.permission, "The Commissioner", .yes, .no, "establish a graduated scale of compensation to be paid to inmates in accordance with their skill and industry, and the Commissioner shall establish, and may at any time amend or annul rules and regulations for carrying out the purposes of 103 CMR 455.09", [], (.fact "establish a graduated scale of compensation to be paid to inmates in accordance with their skill and industry, and the Commissioner shall establish, and may at any time amend or annul rules and regulations for carrying out the purposes of 103 CMR 455.09"), .review, 16593⟩,
  -- (2) Hourlywages for inmates shall be determined bythe percentage of the work force and degree of skill observed by and demonstrated to the Shop Instructor or Shop Manager who reports directly to the Industries Supervisor.
  ⟨.duty, "Hourlywages for inmates", .yes, .no, "be determined bythe percentage of the work force and degree of skill observed by and demonstrated to the Shop Instructor or Shop Manager who reports directly to the Industries Supervisor", [], (.fact "be determined bythe percentage of the work force and degree of skill observed by and demonstrated to the Shop Instructor or Shop Manager who reports directly to the Industries Supervisor"), .review, 16594⟩,
  -- (3) Full time employees are those who work all day, morning and afternoon in the Industrial Shops for no less than 30 hours a week.
  ⟨.statement, "", .yes, .no, "(3) Full time employees are those who work all day, morning and afternoon in the Industrial Shops for no less than 30 hours a week.", [⟨"no less than 30 hours",.ge,30,1,"hour"⟩], (.fact "(3) Full time employees are those who work all day, morning and afternoon in the Industrial Shops for no less than 30 hours a week."), .nonoperative, 16595⟩,
  -- Part time employees are those employees who work every morning (approx.
  ⟨.statement, "", .yes, .no, "Part time employees are those employees who work every morning (approx.", [], (.fact "Part time employees are those employees who work every morning (approx."), .nonoperative, 16596⟩,
  -- 70 hours a month) or every afternoon (approx.
  ⟨.statement, "", .yes, .no, "70 hours a month) or every afternoon (approx.", [], (.fact "70 hours a month) or every afternoon (approx."), .nonoperative, 16597⟩,
  -- 50 hours a month). Where necessary and practical, evening work hours may be established and counted toward full time.
  ⟨.permission, "50 hours a month). evening work hours", (.fact "Where necessary and practical"), .no, "be established and counted toward full time", [], (.fact "be established and counted toward full time"), .review, 16598⟩,
  -- Generally, only inmates working full time in Industries will be eligible for top pay grades.
  ⟨.procedure, "Generally, only inmates working full time in Industries", .yes, .no, "be eligible for top pay grades", [], (.fact "be eligible for top pay grades"), .review, 16599⟩,
  -- Inmates who are working part time will receive lower pay unless they are highly skilled and it is to Industries advantage to employ them part time at the top pay grades.
  ⟨.procedure, "Inmates", (.fact "who are working part time"), (.fact "unless they are highly skilled and it is to Industries advantage to employ them part time at the top pay grades"), "receive lower pay", [], (.fact "receive lower pay"), .review, 16600⟩,
  -- (4) Inmates working full time schedules will be entitled to compensation at time and a half for those hours worked in excess of their normal full time work day.
  ⟨.procedure, "Inmates working full time schedules", .yes, .no, "be entitled to compensation at time and a half for those hours worked in excess of their normal full time work day", [], (.fact "be entitled to compensation at time and a half for those hours worked in excess of their normal full time work day"), .review, 16601⟩,
  -- (5) Wage increases shall not be allowed for any period during which industrial good time is disallowed.
  ⟨.ban, "Wage increases", .yes, .no, "be allowed for any period during which industrial good time is disallowed", [], (.fact "be allowed for any period during which industrial good time is disallowed"), .review, 16602⟩,
  -- An increase based upon actual employment may be withheld for violation of institution/shop rules, shop security, safety rules, Department rules and procedures, or operational procedures.
  ⟨.permission, "An increase based", (.fact "upon actual employment"), .no, "be withheld for violation of institution/shop rules, shop security, safety rules, Department rules and procedures, or operational procedures", [], (.fact "be withheld for violation of institution/shop rules, shop security, safety rules, Department rules and procedures, or operational procedures"), .review, 16603⟩,
  -- (6) Payment will be made for those legal holidays as defined in M.G.L. c. 4, § 7 provided that the inmate has worked their regular scheduled shift the day prior to and their regular scheduled shift the day the shop opens immediately following a holiday.
  ⟨.procedure, "Payment", (.fact "provided that the inmate has worked their regular scheduled shift the day prior to and their regular scheduled shift the day the shop opens immediately following a holiday"), .no, "be made for those legal holidays as defined in M.G.L. c. 4, § 7", [], (.fact "be made for those legal holidays as defined in M.G.L. c. 4, § 7"), .review, 16604⟩,
  -- (7) Industrial good time will be given to inmates who work 80% of his or her available scheduled work during the month at the rate of ten days per month.
  ⟨.procedure, "Industrial good time", .yes, .no, "be given to inmates who work 80% of his or her available scheduled work during the month at the rate of ten days per month", [], (.fact "be given to inmates who work 80% of his or her available scheduled work during the month at the rate of ten days per month"), .review, 16605⟩,
  -- (8) Good time credits are normally to be awarded for satisfactory and diligent work on the basis of a full-calendar month participation.
  ⟨.statement, "", .yes, .no, "(8) Good time credits are normally to be awarded for satisfactory and diligent work on the basis of a full-calendar month participation.", [], (.fact "(8) Good time credits are normally to be awarded for satisfactory and diligent work on the basis of a full-calendar month participation."), .nonoperative, 16606⟩
]
def art942 : Article := ⟨942,"103 CMR 455.09",art942p0⟩

-- 103 CMR 455.10 https://www.mass.gov/regulations/103-CMR-45500-correctional-industries
def art943p0 : Array Rule := #[
  -- Each Superintendent, in cooperation with the Industries Supervisor, shall develop rules and operational procedures for each Industries Shop.
  ⟨.duty, "Each Superintendent, in cooperation with the Industries Supervisor", .yes, .no, "develop rules and operational procedures for each Industries Shop", [], (.fact "develop rules and operational procedures for each Industries Shop"), .review, 16607⟩,
  -- 103 CMR 455.00 and operational procedures shall be reviewed by the Director of Industries to insure commonality between institutions of the same security level.
  ⟨.duty, "103 CMR 455.00 and operational procedures", .yes, .no, "be reviewed by the Director of Industries to insure commonality between institutions of the same security level", [], (.fact "be reviewed by the Director of Industries to insure commonality between institutions of the same security level"), .review, 16608⟩,
  -- Each inmate shall read the Shop Rules and Operational Procedures, then sign a form, indicating he or she has read and understood them.
  ⟨.duty, "Each inmate", .yes, .no, "read the Shop Rules and Operational Procedures, then sign a form, indicating he or she has read and understood them", [], (.fact "read the Shop Rules and Operational Procedures, then sign a form, indicating he or she has read and understood them"), .review, 16609⟩,
  -- These Shop Rules and Operational Procedures shall include, but not be limited to:
  ⟨.inclusion, "These Shop Rules and Operational Procedures", .yes, .no, "but not be limited to", [], (.fact "but not be limited to"), .review, 16610⟩,
  -- (1) Inmates should not be out of work unless it is absolutely mandatory (e.g., medical appointments).
  ⟨.procedure, "Inmates", .yes, (.fact "unless it is absolutely mandatory (e.g., medical appointments)"), "be out of work", [], (.fact "be out of work"), .review, 16611⟩,
  -- Institutions should strive to schedule all other appointments around work schedules (e.g., haircuts, canteen, classification hearings, etc.).
  ⟨.procedure, "Institutions", .yes, .no, "strive to schedule all other appointments around work schedules (e.g., haircuts, canteen, classification hearings, etc.)", [], (.fact "strive to schedule all other appointments around work schedules (e.g., haircuts, canteen, classification hearings, etc.)"), .review, 16612⟩,
  -- Call out time for personal affairs (e.g., visits) requires previous authorization from the shop supervisors.
  ⟨.statement, "", .yes, .no, "Call out time for personal affairs (e.g., visits) requires previous authorization from the shop supervisors.", [], (.fact "Call out time for personal affairs (e.g., visits) requires previous authorization from the shop supervisors."), .nonoperative, 16613⟩,
  -- (2) No inmate employees may be idle in the shop area.
  ⟨.ban, "inmate employees", .yes, .no, "be idle in the shop area", [], (.fact "be idle in the shop area"), .review, 16614⟩,
  -- All inmates will be given ample work to remain productive for the entire time they are in the shop area.
  ⟨.procedure, "All inmates", .yes, .no, "be given ample work to remain productive for the entire time they are in the shop area", [], (.fact "be given ample work to remain productive for the entire time they are in the shop area"), .review, 16615⟩,
  -- Any activity not related to work (games, exercising, etc.) shall not be allowed.
  ⟨.ban, "Any activity not related to work (games, exercising, etc.)", .yes, .no, "be allowed", [], (.fact "be allowed"), .review, 16616⟩,
  -- Each inmate will be required to work at a job and every effort will be made to assign jobs in accordance with the inmate’s ability to perform the job.
  ⟨.procedure, "Each inmate", .yes, .no, "be required to work at a job and every effort will be made to assign jobs in accordance with the inmate’s ability to perform the job", [], (.fact "be required to work at a job and every effort will be made to assign jobs in accordance with the inmate’s ability to perform the job"), .review, 16617⟩,
  -- If there is insufficient work in the assigned work area, the inmate may be required to work in another area.
  ⟨.permission, "the inmate", (.fact "If there is insufficient work in the assigned work area"), .no, "be required to work in another area", [], (.fact "be required to work in another area"), .review, 16618⟩,
  -- An inmate may be required to work in another shop on a temporary basis.
  ⟨.permission, "An inmate", .yes, .no, "be required to work in another shop on a temporary basis", [], (.fact "be required to work in another shop on a temporary basis"), .review, 16619⟩,
  -- (3) Working hours are to be established by the Director of Industries and the Superintendent for each industries location.
  ⟨.statement, "", .yes, .no, "(3) Working hours are to be established by the Director of Industries and the Superintendent for each industries location.", [], (.fact "(3) Working hours are to be established by the Director of Industries and the Superintendent for each industries location."), .nonoperative, 16620⟩,
  -- Working hours will be no less than six hours per day (approx. hours to be 8:00 A.M. to 11:30 A.M. and 1:00 P.M. to 3:30 P.M.) unless otherwise determined by the Director of Industries and approved by the Institution Superintendent at the industries location.
  ⟨.procedure, "Working hours", .yes, (.fact "unless otherwise determined by the Director of Industries and approved by the Institution Superintendent at the industries location"), "be no less than six hours per day (approx. hours to be 8:00 A.M. to 11:30 A.M. and 1:00 P.M. to 3:30 P.M.)", [⟨"no less than six hours",.ge,6,1,"hour"⟩], (.fact "be no less than six hours per day (approx. hours to be 8:00 A.M. to 11:30 A.M. and 1:00 P.M. to 3:30 P.M.)"), .review, 16621⟩,
  -- (4) Full time employees will work both morning and afternoon.
  ⟨.procedure, "Full time employees", .yes, .no, "work both morning and afternoon", [], (.fact "work both morning and afternoon"), .review, 16622⟩,
  -- If an inmate is hired on a part time basis, he or she will work either every morning or every afternoon during the work week unless otherwise approved by the Director of Industries.
  ⟨.procedure, "he or she", (.fact "If an inmate is hired on a part time basis"), (.fact "unless otherwise approved by the Director of Industries"), "work either every morning or every afternoon during the work week", [], (.fact "work either every morning or every afternoon during the work week"), .review, 16623⟩,
  -- (5) Each inmate who is employed by Industries will punch his or her own timecard at the beginning and end of each work period.
  ⟨.procedure, "Each inmate", (.fact "who is employed by Industries"), .no, "punch his or her own timecard at the beginning and end of each work period", [], (.fact "punch his or her own timecard at the beginning and end of each work period"), .review, 16624⟩,
  -- After punching in, he or she will give the timecard to the instructor for whom he or she works.
  ⟨.procedure, "he or she", (.fact "After punching in"), .no, "give the timecard to the instructor for whom he or she works", [], (.fact "give the timecard to the instructor for whom he or she works"), .review, 16625⟩,
  -- A Shop Manager or Instructor will supervise and monitor inmate use of the time clock by reviewing each timecard.
  ⟨.procedure, "A Shop Manager or Instructor", .yes, .no, "supervise and monitor inmate use of the time clock by reviewing each timecard", [], (.fact "supervise and monitor inmate use of the time clock by reviewing each timecard"), .review, 16626⟩,
  -- When no time clock is available, such as outside the institution work crews in renovation and construction, the inmate will be logged in and out on a log sheet by their instructor.
  ⟨.procedure, "such as outside the institution work crews in renovation and construction, the inmate", (.fact "When no time clock is available"), .no, "be logged in and out on a log sheet by their instructor", [], (.fact "be logged in and out on a log sheet by their instructor"), .review, 16627⟩,
  -- (6) If an inmate is laid off due to lack of available work in the shop and through no fault of his or her own, he or she may be hired back at the same pay grade held at time of layoff when an opening exists.
  ⟨.permission, "he or she", (.both (.fact "If an inmate is laid off due to lack of available work in the shop and through no fault of his or her own") (.fact "when an opening exists")), .no, "be hired back at the same pay grade held at time of layoff", [], (.fact "be hired back at the same pay grade held at time of layoff"), .review, 16628⟩,
  -- If the pay grade previously held by the inmate worker is not open, he or she will be given the next lowest pay grade available and will have seniority for the next opening, provided he or she has maintained the qualifications for the higher pay grade.
  ⟨.procedure, "he or she", (.fact "If the pay grade previously held by the inmate worker is not open"), .no, "be given the next lowest pay grade available and will have seniority for the next opening, provided he or she has maintained the qualifications for the higher pay grade", [], (.fact "be given the next lowest pay grade available and will have seniority for the next opening, provided he or she has maintained the qualifications for the higher pay grade"), .review, 16629⟩,
  -- (7) Inmates may be removed from their work assignment for security reasons.
  ⟨.permission, "Inmates", .yes, .no, "be removed from their work assignment for security reasons", [], (.fact "be removed from their work assignment for security reasons"), .review, 16630⟩
]
def art943p1 : Array Rule := #[
  -- Nothing in 103 CMR 455.00 shall be construed as limiting the ability of correction personnel to remove an inmate from his or her work assignment.
  ⟨.construction, "Nothing in 103 CMR 455.00", .yes, .no, "shall be construed as limiting the ability of correction personnel to remove an inmate from his or her work assignment", [], (.fact "shall be construed as limiting the ability of correction personnel to remove an inmate from his or her work assignment"), .review, 16631⟩,
  -- (8) Any inmate worker may be fired by his or her work supervisor or the Industries Supervisor for work-related issues, which include, but are not limited to:
  ⟨.permission, "Any inmate worker", .yes, .no, "be fired by his or her work supervisor or the Industries Supervisor for work-related issues, which include, but are not limited to", [], (.fact "be fired by his or her work supervisor or the Industries Supervisor for work-related issues, which include, but are not limited to"), .review, 16632⟩,
  -- (a) Poor quality/low output of work;
  ⟨.statement, "", .yes, .no, "(a) Poor quality/low output of work;", [], (.fact "(a) Poor quality/low output of work;"), .nonoperative, 16633⟩,
  -- (b) Disruption of work area; (c) Poor attendance;
  ⟨.statement, "", .yes, .no, "(b) Disruption of work area; (c) Poor attendance;", [], (.fact "(b) Disruption of work area; (c) Poor attendance;"), .nonoperative, 16634⟩,
  -- (d) Laziness or any activity during work which is not related to work (e.g., games, exercise);
  ⟨.statement, "", .yes, .no, "(d) Laziness or any activity during work which is not related to work (e.g., games, exercise);", [], (.fact "(d) Laziness or any activity during work which is not related to work (e.g., games, exercise);"), .nonoperative, 16635⟩,
  -- (e) Leaving the work area or being out of place without authorization;
  ⟨.statement, "", .yes, .no, "(e) Leaving the work area or being out of place without authorization;", [], (.fact "(e) Leaving the work area or being out of place without authorization;"), .nonoperative, 16636⟩,
  -- (f) Violation of institution/shop rules, shop security or safety rules and/or operational procedures.
  ⟨.statement, "", .yes, .no, "(f) Violation of institution/shop rules, shop security or safety rules and/or operational procedures.", [], (.fact "(f) Violation of institution/shop rules, shop security or safety rules and/or operational procedures."), .nonoperative, 16637⟩,
  -- (See 103 CMR 455.11(4)). (9) Only actual working time will be paid for by Industries.
  ⟨.procedure, "(See 103 CMR 455.11(4)). (9) Only actual working time", .yes, .no, "be paid for by Industries", [], (.fact "be paid for by Industries"), .review, 16638⟩,
  -- Time away from work for canteen, medication, dentist or doctor’s appointments, counseling, school avocation, programs, disciplinary boards, court hearings, visits and other non-industries related absences will not be paid.
  ⟨.ban, "Time away from work for canteen, medication, dentist or doctor’s appointments, counseling, school avocation, programs, disciplinary boards, court hearings, visits and other non-industries related absences", .yes, .no, "be paid", [], (.fact "be paid"), .review, 16639⟩,
  -- Inmates removed from work for any reason by the institution will not be paid during their time away from work.
  ⟨.ban, "Inmates removed from work for any reason by the institution", .yes, .no, "be paid during their time away from work", [], (.fact "be paid during their time away from work"), .review, 16640⟩,
  -- (10) General safety procedures for all shops shall be adhered to.
  ⟨.duty, "General safety procedures for all shops", .yes, .no, "be adhered to", [], (.fact "be adhered to"), .review, 16641⟩
]
def art943 : Article := ⟨943,"103 CMR 455.10",(art943p0 ++ art943p1)⟩

-- 103 CMR 455.11 https://www.mass.gov/regulations/103-CMR-45500-correctional-industries
def art944p0 : Array Rule := #[
  -- (1) Workers will be reviewed as required by institutional procedures.
  ⟨.procedure, "Workers", .yes, .no, "be reviewed as required by institutional procedures", [], (.fact "be reviewed as required by institutional procedures"), .review, 16642⟩,
  -- (2) There shall be no time requirement for inmate advancement in pay grade.
  ⟨.duty, "There", .yes, .no, "be no time requirement for inmate advancement in pay grade", [], (.fact "be no time requirement for inmate advancement in pay grade"), .review, 16643⟩,
  -- Advancement shall be based on an individual’s performance which shall be evaluated by the following criteria:
  ⟨.duty, "Advancement", .yes, .no, "be based on an individual’s performance which shall be evaluated by the following criteria", [], (.fact "be based on an individual’s performance which shall be evaluated by the following criteria"), .review, 16644⟩,
  -- (a) Consistency in maintaining production quotas;
  ⟨.statement, "", .yes, .no, "(a) Consistency in maintaining production quotas;", [], (.fact "(a) Consistency in maintaining production quotas;"), .nonoperative, 16645⟩,
  -- (b) Consistency in maintaining quality workmanship;
  ⟨.statement, "", .yes, .no, "(b) Consistency in maintaining quality workmanship;", [], (.fact "(b) Consistency in maintaining quality workmanship;"), .nonoperative, 16646⟩,
  -- (c) Consistency in maintaining a good work attitude;
  ⟨.statement, "", .yes, .no, "(c) Consistency in maintaining a good work attitude;", [], (.fact "(c) Consistency in maintaining a good work attitude;"), .nonoperative, 16647⟩,
  -- (d) Consistency in maintaining good working relationships with supervisors and fellow workers;
  ⟨.statement, "", .yes, .no, "(d) Consistency in maintaining good working relationships with supervisors and fellow workers;", [], (.fact "(d) Consistency in maintaining good working relationships with supervisors and fellow workers;"), .nonoperative, 16648⟩,
  -- (e) Consistency in observing safety, sanitation and hazardous material handling rules;
  ⟨.statement, "", .yes, .no, "(e) Consistency in observing safety, sanitation and hazardous material handling rules;", [], (.fact "(e) Consistency in observing safety, sanitation and hazardous material handling rules;"), .nonoperative, 16649⟩,
  -- (f) Compliance with security regulations regarding inmate movement and tool control;
  ⟨.statement, "", .yes, .no, "(f) Compliance with security regulations regarding inmate movement and tool control;", [], (.fact "(f) Compliance with security regulations regarding inmate movement and tool control;"), .nonoperative, 16650⟩,
  -- (g) Availability of a higher paying slot.
  ⟨.statement, "", .yes, .no, "(g) Availability of a higher paying slot.", [], (.fact "(g) Availability of a higher paying slot."), .nonoperative, 16651⟩,
  -- (3) In a case of disruptive action(s) by an inmate employee such as fighting, use of abusive or threatening language, or refusal to obey a direct order, or the violation of any other Department rule or procedure, security will be notified and the inmate will be removed from the industries area immediately.
  ⟨.procedure, "In a case of disruptive action(s) by an inmate employee such as fighting, use of abusive or threatening language, or refusal to obey a direct order, or the violation of any other Department rule or procedure, security", .yes, .no, "be notified and the inmate will be removed from the industries area immediately", [], (.fact "be notified and the inmate will be removed from the industries area immediately"), .review, 16652⟩,
  -- A disciplinary report shall be filed in all cases with copies to the Disciplinary Officer and Industries Supervisor.
  ⟨.duty, "A disciplinary report", .yes, .no, "be filed in all cases with copies to the Disciplinary Officer and Industries Supervisor", [], (.fact "be filed in all cases with copies to the Disciplinary Officer and Industries Supervisor"), .review, 16653⟩,
  -- (4) Each institution shall have written procedures for informing inmates when their performance, work pace, productive output and/or quality are not up to standards.
  ⟨.duty, "Each institution", (.fact "when their performance, work pace, productive output and/or quality are not up to standards"), .no, "have written procedures for informing inmates", [], (.fact "have written procedures for informing inmates"), .review, 16654⟩,
  -- These shall be progressive, starting with recorded verbal warnings (held in a file for one year), written warnings setting forth what is required and when it is to be accomplished.
  ⟨.duty, "These", (.fact "when it is to be accomplished"), .no, "be progressive, starting with recorded verbal warnings (held in a file for one year), written warnings setting forth what is required and", [], (.fact "be progressive, starting with recorded verbal warnings (held in a file for one year), written warnings setting forth what is required and"), .review, 16655⟩,
  -- If these are not met, then a written termination stating the standards not met will be given to the inmate.
  ⟨.procedure, "then a written termination stating the standards not met", (.fact "If these are not met"), .no, "be given to the inmate", [], (.fact "be given to the inmate"), .review, 16656⟩,
  -- (5) Results of disciplinary board hearings will not affect a termination decision by an industries staff member if the reason for the termination involved violations of 103 CMR 455.11(8).
  ⟨.ban, "Results of disciplinary board hearings", (.fact "if the reason for the termination involved violations of 103 CMR 455.11(8)"), .no, "affect a termination decision by an industries staff member", [], (.fact "affect a termination decision by an industries staff member"), .review, 16657⟩
]
def art944 : Article := ⟨944,"103 CMR 455.11",art944p0⟩

-- 103 CMR 455.12 https://www.mass.gov/regulations/103-CMR-45500-correctional-industries
def art945p0 : Array Rule := #[
  -- (1) The first three working days of time lost due to work related injuries will be paid at the full regular rate including longevity where applicable.
  ⟨.procedure, "The first three working days of time lost due to work related injuries", (.fact "where applicable"), .no, "be paid at the full regular rate including longevity", [], (.fact "be paid at the full regular rate including longevity"), .review, 16658⟩,
  -- (2) Time after the first three working days will be paid at 50% of the regular rate including longevity pay.
  ⟨.procedure, "Time after the first three working days", .yes, .no, "be paid at 50% of the regular rate including longevity pay", [], (.fact "be paid at 50% of the regular rate including longevity pay"), .review, 16659⟩,
  -- Overtime pay is not considered part of the regular rate.
  ⟨.statement, "", .yes, .no, "Overtime pay is not considered part of the regular rate.", [], (.fact "Overtime pay is not considered part of the regular rate."), .nonoperative, 16660⟩,
  -- (3) Injuries sustained by inmate workers, willfully or with intent to injure others, or injury suffered in any activities not directly related to their work assignments, will not be eligible for compensation under 103 CMR 455.12(1) and (2).
  ⟨.ban, "Injuries sustained by inmate workers, willfully or with intent to injure others, or injury suffered in any activities not directly related to their work assignments", .yes, .no, "be eligible for compensation under 103 CMR 455.12(1) and (2)", [], (.fact "be eligible for compensation under 103 CMR 455.12(1) and (2)"), .review, 16661⟩,
  -- (4) A medical report of disability, cause of disability, and length of recuperation must be provided to Industries Supervisor prior to compensation for work related injuries.
  ⟨.duty, "A medical report of disability, cause of disability, and length of recuperation", .yes, .no, "be provided to Industries Supervisor prior to compensation for work related injuries", [], (.fact "be provided to Industries Supervisor prior to compensation for work related injuries"), .review, 16662⟩
]
def art945 : Article := ⟨945,"103 CMR 455.12",art945p0⟩

-- 103 CMR 455.13 https://www.mass.gov/regulations/103-CMR-45500-correctional-industries
def art946p0 : Array Rule := #[
  -- (1) Each Superintendent with an industries operation within the institution shall develop, in concert with the Industries Supervisor, policies and procedures for maintaining tight security.
  ⟨.duty, "Each Superintendent with an industries operation within the institution", .yes, .no, "develop, in concert with the Industries Supervisor, policies and procedures for maintaining tight security", [], (.fact "develop, in concert with the Industries Supervisor, policies and procedures for maintaining tight security"), .review, 16663⟩,
  -- These policies and procedures shall deal with all security areas necessary, which shall include, but not be limited to, the following:
  ⟨.duty, "These policies and procedures", .yes, .no, "deal with all security areas necessary, which shall include, but not be limited to, the following", [], (.fact "deal with all security areas necessary, which shall include, but not be limited to, the following"), .review, 16664⟩,
  -- (a) Inmate control (counts, hourly counts, pat searches, time card control);
  ⟨.statement, "", .yes, .no, "(a) Inmate control (counts, hourly counts, pat searches, time card control);", [], (.fact "(a) Inmate control (counts, hourly counts, pat searches, time card control);"), .nonoperative, 16665⟩,
  -- (b) Tool control (use of machine tools and equipment, portable hand tools);
  ⟨.statement, "", .yes, .no, "(b) Tool control (use of machine tools and equipment, portable hand tools);", [], (.fact "(b) Tool control (use of machine tools and equipment, portable hand tools);"), .nonoperative, 16666⟩,
  -- (c) Material control (consumables, raw materials, finished goods, hazardous/flammables);
  ⟨.statement, "", .yes, .no, "(c) Material control (consumables, raw materials, finished goods, hazardous/flammables);", [], (.fact "(c) Material control (consumables, raw materials, finished goods, hazardous/flammables);"), .nonoperative, 16667⟩,
  -- (d) Shipping and receiving truck control (type of shipments, responsibilities for inspection);
  ⟨.statement, "", .yes, .no, "(d) Shipping and receiving truck control (type of shipments, responsibilities for inspection);", [], (.fact "(d) Shipping and receiving truck control (type of shipments, responsibilities for inspection);"), .nonoperative, 16668⟩,
  -- (e) Relations between industries staff and institution security staff (clear definition of who performs what functions).
  ⟨.statement, "", .yes, .no, "(e) Relations between industries staff and institution security staff (clear definition of who performs what functions).", [], (.fact "(e) Relations between industries staff and institution security staff (clear definition of who performs what functions)."), .nonoperative, 16669⟩,
  -- (2) Each Superintendent with an industries operation within the institution shall develop, in concert with the Industries Supervisor, an organizational chart for the industries program which delineates the structure of authority, responsibility and accountability within the institution.
  ⟨.duty, "Each Superintendent with an industries operation within the institution", .yes, .no, "develop, in concert with the Industries Supervisor, an organizational chart for the industries program which delineates the structure of authority, responsibility and accountability within the institution", [], (.fact "develop, in concert with the Industries Supervisor, an organizational chart for the industries program which delineates the structure of authority, responsibility and accountability within the institution"), .review, 16670⟩,
  -- Each industries operation may include an Industries Supervisor, Shop Manager (Instructor III), Assistant Shop Manager (Instructor II), Shop Instructors (Instructor I), Assistant to the Supervisor, clerical and storekeeper positions.
  ⟨.permission, "Each industries operation", .yes, .no, "include an Industries Supervisor, Shop Manager (Instructor III), Assistant Shop Manager (Instructor II), Shop Instructors (Instructor I), Assistant to the Supervisor, clerical and storekeeper positions", [], (.fact "include an Industries Supervisor, Shop Manager (Instructor III), Assistant Shop Manager (Instructor II), Shop Instructors (Instructor I), Assistant to the Supervisor, clerical and storekeeper positions"), .review, 16671⟩,
  -- (3) The organizational chart shall depict the line relationships.
  ⟨.duty, "The organizational chart", .yes, .no, "depict the line relationships", [], (.fact "depict the line relationships"), .draft, 16672⟩,
  -- (4) Each Industries Supervisor is directed by the Director of Industries regarding operations and budgetary matters, but is administratively responsible to the institution Superintendent with respect to institutional procedures.
  ⟨.statement, "", .yes, .no, "(4) Each Industries Supervisor is directed by the Director of Industries regarding operations and budgetary matters, but is administratively responsible to the institution Superintendent with respect to institutional procedures.", [], (.fact "(4) Each Industries Supervisor is directed by the Director of Industries regarding operations and budgetary matters, but is administratively responsible to the institution Superintendent with respect to institutional procedures."), .nonoperative, 16673⟩,
  -- (5) Under the direction of the Industries Supervisor, a Shop Manager’s duties include, but are not limited to:
  ⟨.inclusion, "Under the direction of the Industries Supervisor, a Shop Manager’s duties", .yes, .no, "but are not limited to", [], (.fact "but are not limited to"), .review, 16674⟩,
  -- (a) Management of a particular shop and instructor(s) who work in that shop.
  ⟨.statement, "", .yes, .no, "(a) Management of a particular shop and instructor(s) who work in that shop.", [], (.fact "(a) Management of a particular shop and instructor(s) who work in that shop."), .nonoperative, 16675⟩,
  -- This includes estimating cost of jobs, planning production, ordering material and monitoring costs;
  ⟨.inclusion, "This", .yes, .no, "estimating cost of jobs, planning production, ordering material and monitoring costs", [], (.fact "estimating cost of jobs, planning production, ordering material and monitoring costs"), .review, 16676⟩,
  -- (b) Submission of shop reports and inspections in compliance with quality control standards;
  ⟨.statement, "", .yes, .no, "(b) Submission of shop reports and inspections in compliance with quality control standards;", [], (.fact "(b) Submission of shop reports and inspections in compliance with quality control standards;"), .nonoperative, 16677⟩,
  -- (c) Maintenance of all inmate shop time records, including computing work hours and signed approval of time cards;
  ⟨.statement, "", .yes, .no, "(c) Maintenance of all inmate shop time records, including computing work hours and signed approval of time cards;", [], (.fact "(c) Maintenance of all inmate shop time records, including computing work hours and signed approval of time cards;"), .nonoperative, 16678⟩,
  -- (d) Ensuring that inmate time card records are approved and forwarded to the accounting office for processing of payment;
  ⟨.statement, "", .yes, .no, "(d) Ensuring that inmate time card records are approved and forwarded to the accounting office for processing of payment;", [], (.fact "(d) Ensuring that inmate time card records are approved and forwarded to the accounting office for processing of payment;"), .nonoperative, 16679⟩,
  -- (e) Monitoring a quality control plan in a shop environment, which is directed toward inmate employee education of the products being manufactured;
  ⟨.statement, "", .yes, .no, "(e) Monitoring a quality control plan in a shop environment, which is directed toward inmate employee education of the products being manufactured;", [], (.fact "(e) Monitoring a quality control plan in a shop environment, which is directed toward inmate employee education of the products being manufactured;"), .nonoperative, 16680⟩,
  -- (f) Monitoring of security, safety and inmate control procedures, including hourly inmate counts, tool and hazardous material control and regular surveillance of all inmate activity in their shop.
  ⟨.statement, "", .yes, .no, "(f) Monitoring of security, safety and inmate control procedures, including hourly inmate counts, tool and hazardous material control and regular surveillance of all inmate activity in their shop.", [], (.fact "(f) Monitoring of security, safety and inmate control procedures, including hourly inmate counts, tool and hazardous material control and regular surveillance of all inmate activity in their shop."), .nonoperative, 16681⟩,
  -- (6) Shop Instructors work under the direction of a Shop Manager and provide first line supervision for inmate employees.
  ⟨.statement, "", .yes, .no, "(6) Shop Instructors work under the direction of a Shop Manager and provide first line supervision for inmate employees.", [], (.fact "(6) Shop Instructors work under the direction of a Shop Manager and provide first line supervision for inmate employees."), .nonoperative, 16682⟩
]
def art946 : Article := ⟨946,"103 CMR 455.13",art946p0⟩

-- 103 CMR 455.14 https://www.mass.gov/regulations/103-CMR-45500-correctional-industries
def art947p0 : Array Rule := #[
  -- (1) It is the policy of Correctional Industries that a copy of the Industries Catalog shall be made available to outside agencies on an as needed basis.
  ⟨.duty, "It is the policy of Correctional Industries", (.fact "that a copy of the Industries Catalog"), .no, "be made available to outside agencies on an as needed basis", [], (.fact "be made available to outside agencies on an as needed basis"), .review, 16683⟩,
  -- (2) If, in order to comply with state law, all state, county and municipal agencies must purchase available items and materials from Correctional Industries, provided that specifications and time schedules for delivery can be met, it shall not be the responsibility of Correctional Industries to be the enforcing agency.
  ⟨.duty, "in order to comply with state law, all state, county and municipal agencies", (.both (.fact "If") (.fact "provided that specifications and time schedules for delivery can be met, it shall not be the responsibility of Correctional Industries to be the enforcing agency")), .no, "purchase available items and materials from Correctional Industries", [], (.fact "purchase available items and materials from Correctional Industries"), .review, 16684⟩,
  -- (3) The Industries Catalog shall provide instructions for ordering from the catalog price list and a listing of products and services.
  ⟨.duty, "The Industries Catalog", .yes, .no, "provide instructions for ordering from the catalog price list and a listing of products and services", [], (.fact "provide instructions for ordering from the catalog price list and a listing of products and services"), .review, 16685⟩
]
def art947 : Article := ⟨947,"103 CMR 455.14",art947p0⟩

-- 103 CMR 455.15 https://www.mass.gov/regulations/103-CMR-45500-correctional-industries
def art948p0 : Array Rule := #[
  -- (1) Cost Accounting Systems - General.
  ⟨.statement, "", .yes, .no, "(1) Cost Accounting Systems - General.", [], (.fact "(1) Cost Accounting Systems - General."), .nonoperative, 16686⟩,
  -- (a) All costs in Correctional Industries associated with manufacturing operations shall be properly accumulated to facilitate planning, pricing, product or service profitability, work force performance and decision making.
  ⟨.duty, "All costs in Correctional Industries associated with manufacturing operations", .yes, .no, "be properly accumulated to facilitate planning, pricing, product or service profitability, work force performance and decision making", [], (.fact "be properly accumulated to facilitate planning, pricing, product or service profitability, work force performance and decision making"), .review, 16687⟩,
  -- (b) The four major elements comprising the cost of a Correctional Industry product are: 1.
  ⟨.statement, "", .yes, .no, "(b) The four major elements comprising the cost of a Correctional Industry product are: 1.", [], (.fact "(b) The four major elements comprising the cost of a Correctional Industry product are: 1."), .nonoperative, 16688⟩,
  -- Material; 2. Labor; 3. Manufacturing Overhead;
  ⟨.statement, "", .yes, .no, "Material; 2. Labor; 3. Manufacturing Overhead;", [], (.fact "Material; 2. Labor; 3. Manufacturing Overhead;"), .nonoperative, 16689⟩,
  -- 4. Marketing/Administrative Expenses/Reserves.
  ⟨.statement, "", .yes, .no, "4. Marketing/Administrative Expenses/Reserves.", [], (.fact "4. Marketing/Administrative Expenses/Reserves."), .nonoperative, 16690⟩,
  -- (2) Accounts Receivable (A/R). The accounts receivable function will be kept in prison industries central office.
  ⟨.procedure, "Accounts Receivable (A/R). The accounts receivable function", .yes, .no, "be kept in prison industries central office", [], (.fact "be kept in prison industries central office"), .review, 16691⟩,
  -- Upon notification by an industries program that a product has been shipped or a service completed for a customer, correctional industries will bill the customer.
  ⟨.procedure, "correctional industries", (.fact "Upon notification by an industries program that a product has been shipped or a service completed for a customer"), .no, "bill the customer", [], (.fact "bill the customer"), .review, 16692⟩,
  -- (3) Overdue Accounts Receivable. Overdue accounts are reviewed monthly and monitored for appropriate follow up.
  ⟨.statement, "", .yes, .no, "(3) Overdue Accounts Receivable. Overdue accounts are reviewed monthly and monitored for appropriate follow up.", [], (.fact "(3) Overdue Accounts Receivable. Overdue accounts are reviewed monthly and monitored for appropriate follow up."), .nonoperative, 16693⟩,
  -- (4) Monthly Reports. All shop supervisors shall submit financial information as required in order to complete monthly financial reports.
  ⟨.duty, "Monthly Reports. All shop supervisors", .yes, .no, "submit financial information as required in order to complete monthly financial reports", [], (.fact "submit financial information as required in order to complete monthly financial reports"), .review, 16694⟩,
  -- (5) Inventories. All correctional industries organizational units will keep a perpetual inventory of raw materials, work in process and finished goods.
  ⟨.procedure, "Inventories. All correctional industries organizational units", .yes, .no, "keep a perpetual inventory of raw materials, work in process and finished goods", [], (.fact "keep a perpetual inventory of raw materials, work in process and finished goods"), .review, 16695⟩,
  -- The value of raw materials shall be calculated using the “Average Cost Method” of inventory valuation system.
  ⟨.duty, "The value of raw materials", .yes, .no, "be calculated using the “Average Cost Method” of inventory valuation system", [], (.fact "be calculated using the “Average Cost Method” of inventory valuation system"), .review, 16696⟩,
  -- The value of work in process and finished goods will be valued according to the job production ticket and selling price respectively.
  ⟨.procedure, "The value of work in process and finished goods", .yes, .no, "be valued according to the job production ticket and selling price respectively", [], (.fact "be valued according to the job production ticket and selling price respectively"), .review, 16697⟩,
  -- It is the responsibility of the Industries Supervisor at each institution to make sure raw material requisitions and timecard information are provided to the Assistant to the Supervisor by his Industrial Instructor III’s so that accurate job production costs on the job lot tickets can be accumulated.
  ⟨.statement, "", .yes, .no, "It is the responsibility of the Industries Supervisor at each institution to make sure raw material requisitions and timecard information are provided to the Assistant to the Supervisor by his Industrial Instructor III’s so that accurate job production costs on the job lot tickets can be accumulated.", [], (.fact "It is the responsibility of the Industries Supervisor at each institution to make sure raw material requisitions and timecard information are provided to the Assistant to the Supervisor by his Industrial Instructor III’s so that accurate job production costs on the job lot tickets can be accumulated."), .nonoperative, 16698⟩,
  -- (6) Job Order Cost System. The Job Order Cost System allows management to compare budgeted to actual costs on each job which passes through production.
  ⟨.statement, "", .yes, .no, "(6) Job Order Cost System. The Job Order Cost System allows management to compare budgeted to actual costs on each job which passes through production.", [], (.fact "(6) Job Order Cost System. The Job Order Cost System allows management to compare budgeted to actual costs on each job which passes through production."), .nonoperative, 16699⟩,
  -- It is particularly useful where products are made to customer’s specifications and the identity of the individual job is maintained or standard products are made in batches and not on a continuous basis.
  ⟨.procedure, "It is particularly useful", (.fact "where products are made to customer’s specifications and the identity of the individual job is maintained or standard products"), .no, "batches and not on a continuous basis", [], (.fact "batches and not on a continuous basis"), .review, 16700⟩,
  -- (7) Process Cost Accounting System.
  ⟨.statement, "", .yes, .no, "(7) Process Cost Accounting System.", [], (.fact "(7) Process Cost Accounting System."), .nonoperative, 16701⟩,
  -- A process cost accounting system is an accounting procedure which is used when production is a continuous process and in which individual job identity is lost.
  ⟨.statement, "", .yes, .no, "A process cost accounting system is an accounting procedure which is used when production is a continuous process and in which individual job identity is lost.", [], (.fact "A process cost accounting system is an accounting procedure which is used when production is a continuous process and in which individual job identity is lost."), .nonoperative, 16702⟩,
  -- In the Process Cost Accounting System, budgeted costs are set up the same as in the Job Order Cost Accounting System.
  ⟨.statement, "", .yes, .no, "In the Process Cost Accounting System, budgeted costs are set up the same as in the Job Order Cost Accounting System.", [], (.fact "In the Process Cost Accounting System, budgeted costs are set up the same as in the Job Order Cost Accounting System."), .nonoperative, 16703⟩,
  -- However, comparisons between budgeted and actual costs are made only at the end of an accounting period in a process cost system rather when an order or batch is completed as in the Job Order System.
  ⟨.statement, "", .yes, .no, "However, comparisons between budgeted and actual costs are made only at the end of an accounting period in a process cost system rather when an order or batch is completed as in the Job Order System.", [], (.fact "However, comparisons between budgeted and actual costs are made only at the end of an accounting period in a process cost system rather when an order or batch is completed as in the Job Order System."), .nonoperative, 16704⟩,
  -- (8) General Fund Appropriation. Correctional Industries receives an annual appropriation for salaries, some support costs, as well as material costs to manufacture license plates for the Registry of Motor Vehicles.
  ⟨.statement, "", .yes, .no, "(8) General Fund Appropriation. Correctional Industries receives an annual appropriation for salaries, some support costs, as well as material costs to manufacture license plates for the Registry of Motor Vehicles.", [], (.fact "(8) General Fund Appropriation. Correctional Industries receives an annual appropriation for salaries, some support costs, as well as material costs to manufacture license plates for the Registry of Motor Vehicles."), .nonoperative, 16705⟩,
  -- (9) Restricted Revenue. Restricted revenue funds become available from the sale of industries products and services.
  ⟨.statement, "", .yes, .no, "(9) Restricted Revenue. Restricted revenue funds become available from the sale of industries products and services.", [], (.fact "(9) Restricted Revenue. Restricted revenue funds become available from the sale of industries products and services."), .nonoperative, 16706⟩,
  -- These funds are accumulated in a central account under the control of the Comptroller’s Bureau.
  ⟨.statement, "", .yes, .no, "These funds are accumulated in a central account under the control of the Comptroller’s Bureau.", [], (.fact "These funds are accumulated in a central account under the control of the Comptroller’s Bureau."), .nonoperative, 16707⟩
]
def art948 : Article := ⟨948,"103 CMR 455.15",art948p0⟩

-- 103 CMR 455.16 https://www.mass.gov/regulations/103-CMR-45500-correctional-industries
def art949p0 : Array Rule := #[
  -- (1) The Department’s Director of Industries, under the supervision of the Deputy Commissioner of Administration or designee, shall be responsible for the monitoring and implementation of 103 CMR 455.00 throughout the Department.
  ⟨.duty, "The Department’s Director of Industries, under the supervision of the Deputy Commissioner of Administration or designee", .yes, .no, "be responsible for the monitoring and implementation of 103 CMR 455.00 throughout the Department", [], (.fact "be responsible for the monitoring and implementation of 103 CMR 455.00 throughout the Department"), .review, 16708⟩,
  -- (2) Each Superintendent who has an industries program in his or her institution, in concert with the Industries Supervisor, shall be responsible for the implementation of 103 CMR 455.00 and for the development of any and all institution procedural and operational guidelines necessary to interpretation and implementation of 103 CMR 455.00.
  ⟨.duty, "Each Superintendent", (.fact "who has an industries program in his or her institution, in concert with the Industries Supervisor"), .no, "be responsible for the implementation of 103 CMR 455.00 and for the development of any and all institution procedural and operational guidelines necessary to interpretation and implementation of 103 CMR 455.00", [], (.fact "be responsible for the implementation of 103 CMR 455.00 and for the development of any and all institution procedural and operational guidelines necessary to interpretation and implementation of 103 CMR 455.00"), .review, 16709⟩,
  -- All such guides are subject to written approval by the Commissioner or designee.
  ⟨.scope, "All such guides", .yes, .no, "written approval by the Commissioner or designee", [], (.fact "written approval by the Commissioner or designee"), .review, 16710⟩
]
def art949 : Article := ⟨949,"103 CMR 455.16",art949p0⟩

-- 103 CMR 455.17 https://www.mass.gov/regulations/103-CMR-45500-correctional-industries
def art950p0 : Array Rule := #[
  -- 103 CMR 455.00 shall be reviewed at least annuallybythe Commissioner or a designee.
  ⟨.duty, "103 CMR 455.00", .yes, .no, "be reviewed at least annuallybythe Commissioner or a designee", [], (.fact "be reviewed at least annuallybythe Commissioner or a designee"), .review, 16711⟩,
  -- The party or parties conducting the review shall develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner’s written approval and shall become effective pursuant to applicable law.
  ⟨.duty, "The party or parties conducting the review", .yes, .no, "develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner’s written approval and shall become effective pursuant to applicable law", [], (.fact "develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner’s written approval and shall become effective pursuant to applicable law"), .review, 16712⟩
]
def art950 : Article := ⟨950,"103 CMR 455.17",art950p0⟩

-- 103 CMR 455.18 https://www.mass.gov/regulations/103-CMR-45500-correctional-industries
def art951p0 : Array Rule := #[
  -- If any article, section, subsection, clause or phrase of 103 CMR 455.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decision shall not affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 455.00.
  ⟨.ban, "section, subsection, clause or phrase of 103 CMR 455.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decision", (.fact "If any article"), .no, "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 455.00", [], (.fact "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 455.00"), .review, 16713⟩,
  -- REGULATORY AUTHORITY 103 CMR 455.00: M.G.L. c. 124, § 1(c) and (q);
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 455.00: M.G.L. c. 124, § 1(c) and (q);", [], (.fact "REGULATORY AUTHORITY 103 CMR 455.00: M.G.L. c. 124, § 1(c) and (q);"), .nonoperative, 16714⟩,
  -- c. 127, §§ 48(a) and 51. (PAGES 155 AND 156 ARE RESERVED FOR FUTURE USE.)
  ⟨.statement, "", .yes, .no, "c. 127, §§ 48(a) and 51. (PAGES 155 AND 156 ARE RESERVED FOR FUTURE USE.)", [], (.fact "c. 127, §§ 48(a) and 51. (PAGES 155 AND 156 ARE RESERVED FOR FUTURE USE.)"), .nonoperative, 16715⟩
]
def art951 : Article := ⟨951,"103 CMR 455.18",art951p0⟩

-- 103 CMR 460.01 https://www.mass.gov/regulations/103-CMR-46000-transfer-procedures-for-the-massachusetts-treatment-center
def art952p0 : Array Rule := #[
  -- The purpose of 103 CMR 460.00 is to establish rules and procedures governing the transfer of sexually dangerous persons who have also been sentenced for a criminal offense and whose sentences have not expired between the Massachusetts Treatment Center and other correctional institutions designated by the Commissioner of Correction.
  ⟨.purpose, "The", .yes, .no, "103 CMR 460.00 is to establish rules and procedures governing the transfer of sexually dangerous persons who have also been sentenced for a criminal offense and whose sentences have not expired between the Massachusetts Treatment Center and other correctional institutions designated by the Commissioner of Correction", [], (.fact "103 CMR 460.00 is to establish rules and procedures governing the transfer of sexually dangerous persons who have also been sentenced for a criminal offense and whose sentences have not expired between the Massachusetts Treatment Center and other correctional institutions designated by the Commissioner of Correction"), .review, 16716⟩
]
def art952 : Article := ⟨952,"103 CMR 460.01",art952p0⟩

-- 103 CMR 460.02 https://www.mass.gov/regulations/103-CMR-46000-transfer-procedures-for-the-massachusetts-treatment-center
def art953p0 : Array Rule := #[
  -- 103 CMR 460.00 is issued pursuant to M.G.L. c. 123A, §§ 2 and 2A;
  ⟨.statement, "", .yes, .no, "103 CMR 460.00 is issued pursuant to M.G.L. c. 123A, §§ 2 and 2A;", [], (.fact "103 CMR 460.00 is issued pursuant to M.G.L. c. 123A, §§ 2 and 2A;"), .nonoperative, 16717⟩,
  -- M.G.L. c. 124, § 1 (b), (c), (f) and (q);
  ⟨.statement, "", .yes, .no, "M.G.L. c. 124, § 1 (b), (c), (f) and (q);", [], (.fact "M.G.L. c. 124, § 1 (b), (c), (f) and (q);"), .nonoperative, 16718⟩,
  -- and M.G.L. c. 127, §§ 20, 49A, 97 and 97A.
  ⟨.statement, "", .yes, .no, "and M.G.L. c. 127, §§ 20, 49A, 97 and 97A.", [], (.fact "and M.G.L. c. 127, §§ 20, 49A, 97 and 97A."), .nonoperative, 16719⟩
]
def art953 : Article := ⟨953,"103 CMR 460.02",art953p0⟩

-- 103 CMR 460.03 https://www.mass.gov/regulations/103-CMR-46000-transfer-procedures-for-the-massachusetts-treatment-center
def art954p0 : Array Rule := #[
  -- 103 CMR 460.00 cancels all previous institution policy statements, bulletins, directives, orders, notices, rules and regulations regarding transfer which are inconsistent with this policy.
  ⟨.repeal, "103 CMR 460.00", .yes, .no, "all previous institution policy statements, bulletins, directives, orders, notices, rules and regulations regarding transfer which are inconsistent with this policy", [], (.fact "all previous institution policy statements, bulletins, directives, orders, notices, rules and regulations regarding transfer which are inconsistent with this policy"), .review, 16720⟩
]
def art954 : Article := ⟨954,"103 CMR 460.03",art954p0⟩

-- 103 CMR 460.04 https://www.mass.gov/regulations/103-CMR-46000-transfer-procedures-for-the-massachusetts-treatment-center
def art955p0 : Array Rule := #[
  -- 103 CMR 460.00 applies to all Department employees and to all inmates at state, county and federal correctional institutions who are serving a sentence imposed by the Commonwealth of Massachusetts andtoresidents housed at the Treatment Center located in Bridgewater,Massachusetts who have also been sentenced for a criminal offense and whose sentences have not expired.
  ⟨.scope, "103 CMR 460.00", .yes, .no, "all Department employees and to all inmates at state, county and federal correctional institutions who are serving a sentence imposed by the Commonwealth of Massachusetts andtoresidents housed at the Treatment Center located in Bridgewater,Massachusetts who have also been sentenced for a criminal offense and whose sentences have not expired", [], (.fact "all Department employees and to all inmates at state, county and federal correctional institutions who are serving a sentence imposed by the Commonwealth of Massachusetts andtoresidents housed at the Treatment Center located in Bridgewater,Massachusetts who have also been sentenced for a criminal offense and whose sentences have not expired"), .review, 16721⟩
]
def art955 : Article := ⟨955,"103 CMR 460.04",art955p0⟩

-- 103 CMR 460.05 https://www.mass.gov/regulations/103-CMR-46000-transfer-procedures-for-the-massachusetts-treatment-center
def art956p0 : Array Rule := #[
  -- 103 CMR 460.00 shall be maintained within the Central Policy File of the Department of Correction and will be accessible to all Department employees.
  ⟨.duty, "103 CMR 460.00", .yes, .no, "be maintained within the Central Policy File of the Department of Correction and will be accessible to all Department employees", [], (.fact "be maintained within the Central Policy File of the Department of Correction and will be accessible to all Department employees"), .review, 16722⟩,
  -- A copy this policy will also be maintained at each Superintendent's Central Policy File and at each resident or inmate library.
  ⟨.procedure, "A copy this policy", .yes, .no, "also be maintained at each Superintendent's Central Policy File and at each resident or inmate library", [], (.fact "also be maintained at each Superintendent's Central Policy File and at each resident or inmate library"), .review, 16723⟩
]
def art956 : Article := ⟨956,"103 CMR 460.05",art956p0⟩

-- 103 CMR 460.06 https://www.mass.gov/regulations/103-CMR-46000-transfer-procedures-for-the-massachusetts-treatment-center
def art957p0 : Array Rule := #[
  -- Behavior Review Committee (BRC) - A committee of Treatment Center staff which determines the validity of any report of inappropriate behavior or a violation of any institutional rules, Department regulations, or laws of the Commonwealth or the United States committed by any Treatment Center resident and, upon a finding that such a report is valid, may impose sanctions upon a Treatment Center resident.
  ⟨.permission, "Behavior Review Committee (BRC) - A committee of Treatment Center staff", (.both (.fact "upon a finding that such a report is valid") (.both (.fact "upon a Treatment Center resident") (.fact "which determines the validity of any report of inappropriate behavior or a violation of any institutional rules, Department regulations, or laws of the Commonwealth or the United States committed by any Treatment Center resident and"))), .no, "impose sanctions", [], (.fact "impose sanctions"), .review, 16724⟩,
  -- Business Day - Monday through Friday, exclusive of state or federal holidays.
  ⟨.statement, "", .yes, .no, "Business Day - Monday through Friday, exclusive of state or federal holidays.", [], (.fact "Business Day - Monday through Friday, exclusive of state or federal holidays."), .nonoperative, 16725⟩,
  -- Classification Board - As defined in 103 CMR 420.00, a committee of institutional or departmental employees which makes recommendations to the superintendent concerning an inmate's program participation or placement within the Department of Correction.
  ⟨.definition, "Classification Board -", .yes, .no, "103 CMR 420.00, a committee of institutional or departmental employees which makes recommendations to the superintendent concerning an inmate's program participation or placement within the Department of Correction", [], (.fact "103 CMR 420.00, a committee of institutional or departmental employees which makes recommendations to the superintendent concerning an inmate's program participation or placement within the Department of Correction"), .review, 16726⟩,
  -- Clinical Director of Treatment - The Treatment Center staff person responsible for the development, implementation and review of the clinical components at the Massachusetts Treatment Center.
  ⟨.statement, "", .yes, .no, "Clinical Director of Treatment - The Treatment Center staff person responsible for the development, implementation and review of the clinical components at the Massachusetts Treatment Center.", [], (.fact "Clinical Director of Treatment - The Treatment Center staff person responsible for the development, implementation and review of the clinical components at the Massachusetts Treatment Center."), .nonoperative, 16727⟩,
  -- Commissioner - Commissioner of Correction.
  ⟨.statement, "", .yes, .no, "Commissioner - Commissioner of Correction.", [], (.fact "Commissioner - Commissioner of Correction."), .nonoperative, 16728⟩,
  -- Community Access Board (CAB) - A board established pursuant to M.G.L. c. 123A, § 6A and consisting of five members appointed by the Commissioner, whose function is to consider a person's placement within a community access program and conduct an annual review of Treatment Center residents' sexual dangerousness.
  ⟨.statement, "", .yes, .no, "Community Access Board (CAB) - A board established pursuant to M.G.L. c. 123A, § 6A and consisting of five members appointed by the Commissioner, whose function is to consider a person's placement within a community access program and conduct an annual review of Treatment Center residents' sexual dangerousness.", [], (.fact "Community Access Board (CAB) - A board established pursuant to M.G.L. c. 123A, § 6A and consisting of five members appointed by the Commissioner, whose function is to consider a person's placement within a community access program and conduct an annual review of Treatment Center residents' sexual dangerousness."), .nonoperative, 16729⟩,
  -- Correctional Institution - A state, county or contract correctional facility located within Massachusetts.
  ⟨.statement, "", .yes, .no, "Correctional Institution - A state, county or contract correctional facility located within Massachusetts.", [], (.fact "Correctional Institution - A state, county or contract correctional facility located within Massachusetts."), .nonoperative, 16730⟩,
  -- Department - The Department of Correction Director of Classification - The Superintendent's designee who is responsible for overseeing and coordinating the classification and transfer board processes at the Treatment Center.
  ⟨.statement, "", .yes, .no, "Department - The Department of Correction Director of Classification - The Superintendent's designee who is responsible for overseeing and coordinating the classification and transfer board processes at the Treatment Center.", [], (.fact "Department - The Department of Correction Director of Classification - The Superintendent's designee who is responsible for overseeing and coordinating the classification and transfer board processes at the Treatment Center."), .nonoperative, 16731⟩,
  -- Emergency - A threat to the safety, security or orderly administration of the Treatment Center or to the safety or security of staff, residents, or other persons.
  ⟨.statement, "", .yes, .no, "Emergency - A threat to the safety, security or orderly administration of the Treatment Center or to the safety or security of staff, residents, or other persons.", [], (.fact "Emergency - A threat to the safety, security or orderly administration of the Treatment Center or to the safety or security of staff, residents, or other persons."), .nonoperative, 16732⟩,
  -- Resident - A person committed to the Treatment Center pursuant to M.G.L. c. 123A as a Sexually Dangerous Person.
  ⟨.statement, "", .yes, .no, "Resident - A person committed to the Treatment Center pursuant to M.G.L. c. 123A as a Sexually Dangerous Person.", [], (.fact "Resident - A person committed to the Treatment Center pursuant to M.G.L. c. 123A as a Sexually Dangerous Person."), .nonoperative, 16733⟩,
  -- Sexually Dangerous Person - As defined in M.G.L. c. 123A, § 1: any person who has been:
  ⟨.definition, "Sexually Dangerous Person -", .yes, .no, "M.G.L. c. 123A, § 1: any person who has been", [], (.fact "M.G.L. c. 123A, § 1: any person who has been"), .review, 16734⟩,
  -- (a) convicted of or adjudicated as a delinquent juvenile or youthful offender by reason of a sexual offense and who suffers from a mental abnormality or personality disorder which makes the person likely to engage in sexual offenses if not confined to a secure facility;
  ⟨.statement, "", .yes, .no, "(a) convicted of or adjudicated as a delinquent juvenile or youthful offender by reason of a sexual offense and who suffers from a mental abnormality or personality disorder which makes the person likely to engage in sexual offenses if not confined to a secure facility;", [], (.fact "(a) convicted of or adjudicated as a delinquent juvenile or youthful offender by reason of a sexual offense and who suffers from a mental abnormality or personality disorder which makes the person likely to engage in sexual offenses if not confined to a secure facility;"), .nonoperative, 16735⟩,
  -- (b) charged with a sexual offense and was determined to be incompetent to stand trial and who suffers from a mental abnormality or personality disorder with makes such person likely to engage in sexual offenses if not confined to a secure facility;
  ⟨.statement, "", .yes, .no, "(b) charged with a sexual offense and was determined to be incompetent to stand trial and who suffers from a mental abnormality or personality disorder with makes such person likely to engage in sexual offenses if not confined to a secure facility;", [], (.fact "(b) charged with a sexual offense and was determined to be incompetent to stand trial and who suffers from a mental abnormality or personality disorder with makes such person likely to engage in sexual offenses if not confined to a secure facility;"), .nonoperative, 16736⟩,
  -- or (c) previously adjudicated as such by a court of the commonwealth and whose misconduct in sexual matters indicates a general lack of power to control his sexual impulses, as evidenced by repetitive or compulsive sexual misconduct by either violence against any victim, or aggression against any victim under the age of 16 years, and who, as a result, is likely to attack or otherwise inflict injury on such victims because of his uncontrolled or uncontrollable desires.
  ⟨.statement, "", .yes, .no, "or (c) previously adjudicated as such by a court of the commonwealth and whose misconduct in sexual matters indicates a general lack of power to control his sexual impulses, as evidenced by repetitive or compulsive sexual misconduct by either violence against any victim, or aggression against any victim under the age of 16 years, and who, as a result, is likely to attack or otherwise inflict injury on such victims because of his uncontrolled or uncontrollable desires.", [], (.fact "or (c) previously adjudicated as such by a court of the commonwealth and whose misconduct in sexual matters indicates a general lack of power to control his sexual impulses, as evidenced by repetitive or compulsive sexual misconduct by either violence against any victim, or aggression against any victim under the age of 16 years, and who, as a result, is likely to attack or otherwise inflict injury on such victims because of his uncontrolled or uncontrollable desires."), .nonoperative, 16737⟩,
  -- Superintendent - The chief administrative officer of the Treatment Center.
  ⟨.statement, "", .yes, .no, "Superintendent - The chief administrative officer of the Treatment Center.", [], (.fact "Superintendent - The chief administrative officer of the Treatment Center."), .nonoperative, 16738⟩,
  -- Transfer - The act of moving a Treatment Center resident from the Treatment Center to another correctional facility within Massachusetts upon approval of the Commissioner or a designee.
  ⟨.statement, "", .yes, .no, "Transfer - The act of moving a Treatment Center resident from the Treatment Center to another correctional facility within Massachusetts upon approval of the Commissioner or a designee.", [], (.fact "Transfer - The act of moving a Treatment Center resident from the Treatment Center to another correctional facility within Massachusetts upon approval of the Commissioner or a designee."), .nonoperative, 16739⟩,
  -- Transfer Board - The board established pursuant to M.G.L. c. 123A, § 2A whose function is to make recommendations for the transfer of a Treatment Center resident from the Treatment Center to another correctional institution designated by the Commissioner.
  ⟨.statement, "", .yes, .no, "Transfer Board - The board established pursuant to M.G.L. c. 123A, § 2A whose function is to make recommendations for the transfer of a Treatment Center resident from the Treatment Center to another correctional institution designated by the Commissioner.", [], (.fact "Transfer Board - The board established pursuant to M.G.L. c. 123A, § 2A whose function is to make recommendations for the transfer of a Treatment Center resident from the Treatment Center to another correctional institution designated by the Commissioner."), .nonoperative, 16740⟩,
  -- Treatment Center - As created by M.G.L. c. 123A, § 2 the correctional institution for the care, custody, treatment, and rehabilitation of persons adjudicated as being sexually dangerous.
  ⟨.statement, "", .yes, .no, "Treatment Center - As created by M.G.L. c. 123A, § 2 the correctional institution for the care, custody, treatment, and rehabilitation of persons adjudicated as being sexually dangerous.", [], (.fact "Treatment Center - As created by M.G.L. c. 123A, § 2 the correctional institution for the care, custody, treatment, and rehabilitation of persons adjudicated as being sexually dangerous."), .nonoperative, 16741⟩
]
def art957 : Article := ⟨957,"103 CMR 460.06",art957p0⟩

-- 103 CMR 460.07 https://www.mass.gov/regulations/103-CMR-46000-transfer-procedures-for-the-massachusetts-treatment-center
def art958p0 : Array Rule := #[
  -- (1) The resident may be transferred based upon any one of the criteria listed in 103 CMR 460.07(1)(a) through (e):
  ⟨.permission, "The resident", (.fact "upon any one of the criteria listed in 103 CMR 460.07(1)(a) through (e)"), .no, "be transferred based", [], (.fact "be transferred based"), .review, 16742⟩,
  -- (a) Unamenability to treatment; or
  ⟨.statement, "", .yes, .no, "(a) Unamenability to treatment; or", [], (.fact "(a) Unamenability to treatment; or"), .nonoperative, 16743⟩,
  -- (b) Unwillingness to follow treatment recommendations;
  ⟨.statement, "", .yes, .no, "(b) Unwillingness to follow treatment recommendations;", [], (.fact "(b) Unwillingness to follow treatment recommendations;"), .nonoperative, 16744⟩,
  -- or (c) Lack of progress in treatment.
  ⟨.statement, "", .yes, .no, "or (c) Lack of progress in treatment.", [], (.fact "or (c) Lack of progress in treatment."), .nonoperative, 16745⟩,
  -- For purposes of 103 CMR 450.07(1)(a) through 460.07(1)(c) the criteria pertaining to treatment failure will be met if, in the judgment of the Clinical Director of Treatment, the resident has failed appreciably to participate intreatment or to achieve treatment goals during the previous six month period.
  ⟨.procedure, "For purposes of 103 CMR 450.07(1)(a) through 460.07(1)(c) the criteria pertaining to treatment failure", (.fact "if, in the judgment of the Clinical Director of Treatment, the resident has failed appreciably to participate intreatment or to achieve treatment goals during the previous six month period"), .no, "be met", [], (.fact "be met"), .review, 16746⟩,
  -- (d) The danger posed by the resident to other residents or to staff at the Treatment Center;
  ⟨.statement, "", .yes, .no, "(d) The danger posed by the resident to other residents or to staff at the Treatment Center;", [], (.fact "(d) The danger posed by the resident to other residents or to staff at the Treatment Center;"), .nonoperative, 16747⟩,
  -- or (e) The degree of security necessary to protect the public.
  ⟨.statement, "", .yes, .no, "or (e) The degree of security necessary to protect the public.", [], (.fact "or (e) The degree of security necessary to protect the public."), .nonoperative, 16748⟩,
  -- For the purpose of 103 CMR 460.07(1)(d), the criteria relating to security will be met if the resident poses a danger of physical harm to himself or others as manifested through threats or assaults, escape, attempted escape, or a serious risk of escape.
  ⟨.purpose, "For the", (.fact "if the resident poses a danger of physical harm to himself or others as manifested through threats or assaults, escape, attempted escape, or a serious risk of escape"), .no, "103 CMR 460.07(1)(d), the criteria relating to security will be met", [], (.fact "103 CMR 460.07(1)(d), the criteria relating to security will be met"), .review, 16749⟩,
  -- (2) The resident may request to be transferred voluntarily upon a written request to the clinical director.
  ⟨.permission, "The resident", (.fact "upon a written request to the clinical director"), .no, "request to be transferred voluntarily", [], (.fact "request to be transferred voluntarily"), .draft, 16750⟩
]
def art958 : Article := ⟨958,"103 CMR 460.07",art958p0⟩

-- 103 CMR 460.08 https://www.mass.gov/regulations/103-CMR-46000-transfer-procedures-for-the-massachusetts-treatment-center
def art959p0 : Array Rule := #[
  -- (1) Applicability - OnlyTreatmentCenterresidentswho are civilly committed to the Treatment Center who have also been sentenced for a criminal offense and whose sentences have not expired, may be referred to the transfer board for consideration of possible transfer.
  ⟨.permission, "Applicability - OnlyTreatmentCenterresidentswho are civilly committed to the Treatment Center", (.fact "who have also been sentenced for a criminal offense and whose sentences have not expired"), .no, "be referred to the transfer board for consideration of possible transfer", [], (.fact "be referred to the transfer board for consideration of possible transfer"), .review, 16751⟩,
  -- (2) Referral - The Superintendent, the Clinical Director of Treatment, the Community Access Board, or the Behavior Review Committee may refer the resident to the transfer board to make recommendations regarding the transferofa residentfromthe Treatment Center to another correctional institution.
  ⟨.permission, "Referral - The Superintendent, the Clinical Director of Treatment, the Community Access Board, or the Behavior Review Committee", .yes, .no, "refer the resident to the transfer board to make recommendations regarding the transferofa residentfromthe Treatment Center to another correctional institution", [], (.fact "refer the resident to the transfer board to make recommendations regarding the transferofa residentfromthe Treatment Center to another correctional institution"), .draft, 16752⟩,
  -- All referrals to the transfer board shall be in writing on a form approved by the Superintendent.
  ⟨.duty, "All referrals to the transfer board", .yes, .no, "be in writing on a form approved by the Superintendent", [], (.fact "be in writing on a form approved by the Superintendent"), .review, 16753⟩,
  -- The written referral shall include a statement explaining the basis for the referral.
  ⟨.inclusion, "The written referral", .yes, .no, "a statement explaining the basis for the referral", [], (.fact "a statement explaining the basis for the referral"), .draft, 16754⟩,
  -- A copy of the written referral shall be provided to the resident within 48 hours from the date that the referral is signed by the referring party.
  ⟨.duty, "A copy of the written referral", .yes, .no, "be provided to the resident within 48 hours from the date that the referral is signed by the referring party", [⟨"within 48 hours",.le,48,1,"hour"⟩], (.both (.fact "be provided to the resident") (.quantity "elapsed | within 48 hours from the date that the referral is signed by the referring party" ⟨"within 48 hours",.le,48,1,"hour"⟩)), .review, 16755⟩,
  -- A resident may be referred to the transfer board upon a reasonable belief that he meets the transfer criteria as set forth in 103 CMR 460.07.
  ⟨.permission, "A resident", (.fact "upon a reasonable belief that he meets the transfer criteria as set forth in 103 CMR 460.07"), .no, "be referred to the transfer board", [], (.fact "be referred to the transfer board"), .review, 16756⟩,
  -- (3) Initial Transfer Board Hearing - Upon referral of a resident to the transfer board, the transfer board shallconvene to make a recommendation concerning a TreatmentCenterresident'stransferfrom the Treatment Center to another correctional institution.
  ⟨.statement, "", .yes, .no, "(3) Initial Transfer Board Hearing - Upon referral of a resident to the transfer board, the transfer board shallconvene to make a recommendation concerning a TreatmentCenterresident'stransferfrom the Treatment Center to another correctional institution.", [], (.fact "(3) Initial Transfer Board Hearing - Upon referral of a resident to the transfer board, the transfer board shallconvene to make a recommendation concerning a TreatmentCenterresident'stransferfrom the Treatment Center to another correctional institution."), .nonoperative, 16757⟩,
  -- The following standards shall be adhered to regarding the initial transfer board hearing:
  ⟨.duty, "The following standards", .yes, .no, "be adhered to regarding the initial transfer board hearing", [], (.fact "be adhered to regarding the initial transfer board hearing"), .review, 16758⟩,
  -- (a) Board Composition - The transfer board shall be comprised of the director of classification or a designee, the clinical director of treatment or a designee, and the director of security or a designee.
  ⟨.duty, "Board Composition - The transfer board", .yes, .no, "be comprised of the director of classification or a designee, the clinical director of treatment or a designee, and the director of security or a designee", [], (.fact "be comprised of the director of classification or a designee, the clinical director of treatment or a designee, and the director of security or a designee"), .review, 16759⟩,
  -- One board member shall be designated by the Superintendent to act as Chairperson, and shall be responsible for the overall quality of the review process and complying with M.G.L. c. 123A, § 2A.
  ⟨.duty, "One board member", .yes, .no, "be designated by the Superintendent to act as Chairperson, and shall be responsible for the overall quality of the review process and complying with M.G.L. c. 123A, § 2A", [], (.both (.fact "be designated by the Superintendent to act as Chairperson,") (.fact "be responsible for the overall quality of the review process and complying with M.G.L. c. 123A, § 2A")), .review, 16760⟩,
  -- All transfer board decisions require a simple majority vote.
  ⟨.statement, "", .yes, .no, "All transfer board decisions require a simple majority vote.", [], (.fact "All transfer board decisions require a simple majority vote."), .nonoperative, 16761⟩,
  -- (b) Notice of Hearing - The Treatment Center resident shall be provided with 30 days advance written notice prior to his transfer board.
  ⟨.duty, "Notice of Hearing - The Treatment Center resident", .yes, .no, "be provided with 30 days advance written notice prior to his transfer board", [], (.fact "be provided with 30 days advance written notice prior to his transfer board"), .review, 16762⟩,
  -- Such notice may be waived by the resident in writing.
  ⟨.permission, "Such notice", .yes, .no, "be waived by the resident in writing", [], (.fact "be waived by the resident in writing"), .review, 16763⟩,
  -- The written notice shall also inform the resident of the purpose of the hearing, the reasons for the hearing, the procedures to be followed at the hearing, and a listing of the date, time, and place of the hearing.
  ⟨.duty, "The written notice", .yes, .no, "also inform the resident of the purpose of the hearing, the reasons for the hearing, the procedures to be followed at the hearing, and a listing of the date, time, and place of the hearing", [], (.fact "also inform the resident of the purpose of the hearing, the reasons for the hearing, the procedures to be followed at the hearing, and a listing of the date, time, and place of the hearing"), .review, 16764⟩,
  -- Within ten days of the hearing date, the resident shall be provided with the names of any witnesses to appear before the transfer board and copies of documents to be considered by the transfer board or a list of such documents if the documents are otherwise available to the resident (e.g. the resident's Treatment Center record).
  ⟨.duty, "the resident", (.both (.fact "Within ten days of the hearing date") (.fact "if the documents are otherwise available to the resident (e.g. the resident's Treatment Center record)")), .no, "be provided with the names of any witnesses to appear before the transfer board and copies of documents to be considered by the transfer board or a list of such documents", [⟨"Within ten days",.le,10,1,"day"⟩], (.fact "be provided with the names of any witnesses to appear before the transfer board and copies of documents to be considered by the transfer board or a list of such documents"), .review, 16765⟩,
  -- Within one day of the hearing date, the resident shall be provided a list of the board members who will preside over the hearing.
  ⟨.duty, "the resident", (.fact "Within one day of the hearing date"), .no, "be provided a list of the board members who will preside over the hearing", [⟨"Within one day",.le,1,1,"day"⟩], (.fact "be provided a list of the board members who will preside over the hearing"), .review, 16766⟩,
  -- (c) Representation - The resident may be represented by an attorney or law student at the hearing.
  ⟨.permission, "Representation - The resident", .yes, .no, "be represented by an attorney or law student at the hearing", [], (.fact "be represented by an attorney or law student at the hearing"), .review, 16767⟩,
  -- It is the resident's responsibility to secure such representation and the Department shall afford him the opportunity to do so.
  ⟨.duty, "It is the resident's responsibility to secure such representation and the Department", .yes, .no, "afford him the opportunity to do so", [], (.fact "afford him the opportunity to do so"), .draft, 16768⟩,
  -- The Department shall reschedule the hearing once at the request of the attorney or law student.
  ⟨.duty, "The Department", .yes, .no, "reschedule the hearing once at the request of the attorney or law student", [], (.fact "reschedule the hearing once at the request of the attorney or law student"), .review, 16769⟩,
  -- The Department may, but is under no obligation to, reschedule a hearing a second time to accommodate the legal representative's schedule.
  ⟨.permission, "The Department", .yes, .no, "but is under no obligation to, reschedule a hearing a second time to accommodate the legal representative's schedule", [], (.fact "but is under no obligation to, reschedule a hearing a second time to accommodate the legal representative's schedule"), .draft, 16770⟩,
  -- (d) Request for Witnesses and Evidence - At least ten days before the hearingdate, the resident shall make a written request to the Chairperson for any witnesses or any evidence which the resident wishes to present on his own behalf.
  ⟨.duty, "Request for Witnesses and Evidence - At least ten days before the hearingdate, the resident", .yes, .no, "make a written request to the Chairperson for any witnesses or any evidence which the resident wishes to present on his own behalf", [⟨"At least ten days",.ge,10,1,"day"⟩], (.fact "make a written request to the Chairperson for any witnesses or any evidence which the resident wishes to present on his own behalf"), .review, 16771⟩,
  -- The request shall include a brief summary of the expected testimony of any proposed witness.
  ⟨.inclusion, "The request", .yes, .no, "a brief summary of the expected testimony of any proposed witness", [], (.fact "a brief summary of the expected testimony of any proposed witness"), .draft, 16772⟩,
  -- The Chairperson may rule on the resident's request either prior to the hearing or at the hearing.
  ⟨.permission, "The Chairperson", .yes, .no, "rule on the resident's request either prior to the hearing or at the hearing", [], (.fact "rule on the resident's request either prior to the hearing or at the hearing"), .review, 16773⟩,
  -- The Chairperson shall allow the resident to call such witnesses or to present suchwitnesses whenpermittinghimto do so will not be unduly hazardous to personal or institutional safety.
  ⟨.duty, "The Chairperson", .yes, .no, "allow the resident to call such witnesses or to present suchwitnesses whenpermittinghimto do so will not be unduly hazardous to personal or institutional safety", [], (.fact "allow the resident to call such witnesses or to present suchwitnesses whenpermittinghimto do so will not be unduly hazardous to personal or institutional safety"), .review, 16774⟩
]
def art959p1 : Array Rule := #[
  -- The factors the Chairperson may consider when ruling on a resident's request to call witnesses, question witnesses or present other documentary or physical evidence shall include, but not be limited to, the following: 1.
  ⟨.permission, "The factors the Chairperson", (.fact "when ruling on a resident's request to call witnesses, question witnesses or present other documentary or physical evidence shall include, but not be limited to, the following: 1"), .no, "consider", [], (.fact "consider"), .review, 16775⟩,
  -- Relevance; 2. Whether the evidence is cumulative or repetitive;
  ⟨.statement, "", .yes, .no, "Relevance; 2. Whether the evidence is cumulative or repetitive;", [], (.fact "Relevance; 2. Whether the evidence is cumulative or repetitive;"), .nonoperative, 16776⟩,
  -- 3. Whether the presence of the witness is likely to create an imminent threat of physical harm;
  ⟨.statement, "", .yes, .no, "3. Whether the presence of the witness is likely to create an imminent threat of physical harm;", [], (.fact "3. Whether the presence of the witness is likely to create an imminent threat of physical harm;"), .nonoperative, 16777⟩,
  -- 4. Unavailability of a staff person for a prolonged period of time due to illness, vacation or other authorized absence, or for other good cause;
  ⟨.statement, "", .yes, .no, "4. Unavailability of a staff person for a prolonged period of time due to illness, vacation or other authorized absence, or for other good cause;", [], (.fact "4. Unavailability of a staff person for a prolonged period of time due to illness, vacation or other authorized absence, or for other good cause;"), .nonoperative, 16778⟩,
  -- 5. Failure of the resident to provide a brief summary of the expected testimony of a proposed witness.
  ⟨.statement, "", .yes, .no, "5. Failure of the resident to provide a brief summary of the expected testimony of a proposed witness.", [], (.fact "5. Failure of the resident to provide a brief summary of the expected testimony of a proposed witness."), .nonoperative, 16779⟩,
  -- (e) Case Presentation - The party referring the resident to the transfer board may make an oral and/or written presentation to the transfer board relevant to the applicable criteria for transfer set forth in 103 CMR 460.07.
  ⟨.permission, "Case Presentation - The party referring the resident to the transfer board", .yes, .no, "make an oral and/or written presentation to the transfer board relevant to the applicable criteria for transfer set forth in 103 CMR 460.07", [], (.fact "make an oral and/or written presentation to the transfer board relevant to the applicable criteria for transfer set forth in 103 CMR 460.07"), .review, 16780⟩,
  -- The referring party may designate another Treatment Center staff member to make the written and/or oral presentations.
  ⟨.permission, "The referring party", .yes, .no, "designate another Treatment Center staff member to make the written and/or oral presentations", [], (.fact "designate another Treatment Center staff member to make the written and/or oral presentations"), .review, 16781⟩,
  -- If the BRC or the CAB is the referring party, the Chairperson of the referring party may designate a member of thereferringbody to make the oral and/or written presentations.
  ⟨.permission, "the Chairperson of the referring party", (.fact "If the BRC or the CAB is the referring party"), .no, "designate a member of thereferringbody to make the oral and/or written presentations", [], (.fact "designate a member of thereferringbody to make the oral and/or written presentations"), .review, 16782⟩,
  -- (f) Cross-examination - Subject to the criteria set forth in 103 CMR 460.08(3)(d), the resident or his representative shall be afforded the opportunity to cross-examine any witnesses appearing before the transfer board.
  ⟨.duty, "Cross-examination - the resident or his representative", (.fact "Subject to the criteria set forth in 103 CMR 460.08(3)(d)"), .no, "be afforded the opportunity to cross-examine any witnesses appearing before the transfer board", [], (.fact "be afforded the opportunity to cross-examine any witnesses appearing before the transfer board"), .review, 16783⟩,
  -- (g) Resident Presentation - Following the referring party's presentation, the Treatment Center resident scheduled for review may present any information relevant to the question of the resident's transfer.
  ⟨.permission, "Resident Presentation - Following the referring party's presentation, the Treatment Center resident scheduled for review", .yes, .no, "present any information relevant to the question of the resident's transfer", [], (.fact "present any information relevant to the question of the resident's transfer"), .draft, 16784⟩,
  -- Transfer board members may direct questions to the resident.
  ⟨.permission, "Transfer board members", .yes, .no, "direct questions to the resident", [], (.fact "direct questions to the resident"), .draft, 16785⟩,
  -- A legal representative may be allowed to make a presentation at the hearing to the transfer board members for their consideration.
  ⟨.permission, "A legal representative", .yes, .no, "be allowed to make a presentation at the hearing to the transfer board members for their consideration", [], (.fact "be allowed to make a presentation at the hearing to the transfer board members for their consideration"), .review, 16786⟩,
  -- In the event the resident is unwilling to attend the transfer board hearing, the Chairperson of the board may proceed with the hearing.
  ⟨.permission, "In the event the resident is unwilling to attend the transfer board hearing, the Chairperson of the board", .yes, .no, "proceed with the hearing", [], (.fact "proceed with the hearing"), .draft, 16787⟩,
  -- (h) Transfer Board Decision- The board shall base its decision on the preponderance of evidence presented during the hearing.
  ⟨.duty, "Transfer Board Decision- The board", .yes, .no, "base its decision on the preponderance of evidence presented during the hearing", [], (.fact "base its decision on the preponderance of evidence presented during the hearing"), .draft, 16788⟩,
  -- The board’s decision shall be determined by a majority vote no later than 48 hours following the case and resident presentations.
  ⟨.duty, "The board’s decision", .yes, .no, "be determined by a majority vote no later than 48 hours following the case and resident presentations", [⟨"no later than 48 hours",.le,48,1,"hour"⟩], (.fact "be determined by a majority vote no later than 48 hours following the case and resident presentations"), .review, 16789⟩,
  -- Aftertheboard votes, the chairperson of the board or a designee shall orally notify the resident ofthe board’s decision.
  ⟨.duty, "Aftertheboard votes, the chairperson of the board or a designee", .yes, .no, "orally notify the resident ofthe board’s decision", [], (.fact "orally notify the resident ofthe board’s decision"), .draft, 16790⟩,
  -- The board may take the following actions.
  ⟨.permission, "The board", .yes, .no, "take the following actions", [], (.fact "take the following actions"), .review, 16791⟩,
  -- 1. The board may determine that the resident should not be transferred from the Treatment Center.
  ⟨.permission, "1. The board", .yes, .no, "determine that the resident should not be transferred from the Treatment Center", [], (.fact "determine that the resident should not be transferred from the Treatment Center"), .review, 16792⟩,
  -- In such case, the determination of the board shall be final.
  ⟨.construction, "In such case, the determination of the board", .yes, .no, "be final", [], (.fact "be final"), .review, 16793⟩,
  -- The board shall issue a written decision.
  ⟨.duty, "The board", .yes, .no, "issue a written decision", [], (.fact "issue a written decision"), .draft, 16794⟩,
  -- Nothing, however, shall preclude a subsequent referral of the resident to the transfer board, based upon the criteria set forth in 103 CMR 460.07.
  ⟨.duty, "Nothing, however", (.fact "upon the criteria set forth in 103 CMR 460.07"), .no, "preclude a subsequent referral of the resident to the transfer board, based", [], (.fact "preclude a subsequent referral of the resident to the transfer board, based"), .review, 16795⟩,
  -- 2. The board may delay its recommendation concerning the resident's transfer to another correctional facility.
  ⟨.permission, "2. The board", .yes, .no, "delay its recommendation concerning the resident's transfer to another correctional facility", [], (.fact "delay its recommendation concerning the resident's transfer to another correctional facility"), .review, 16796⟩,
  -- If the board delays its recommendation, the members of the board consideringthe resident's case shallset a date to reconvene.
  ⟨.statement, "", .yes, .no, "If the board delays its recommendation, the members of the board consideringthe resident's case shallset a date to reconvene.", [], (.fact "If the board delays its recommendation, the members of the board consideringthe resident's case shallset a date to reconvene."), .nonoperative, 16797⟩,
  -- The date may not be longer than six months from the date of the initial transfer board hearing.
  ⟨.ban, "The date", .yes, .no, "be longer than six months from the date of the initial transfer board hearing", [], (.fact "be longer than six months from the date of the initial transfer board hearing"), .review, 16798⟩
]
def art959p2 : Array Rule := #[
  -- The resident shall be notified orally of this date following the board's vote.
  ⟨.duty, "The resident", .yes, .no, "be notified orally of this date following the board's vote", [], (.fact "be notified orally of this date following the board's vote"), .review, 16799⟩,
  -- At that date, the same board members shall reconvene to make a recommendation regarding the resident's transfer.
  ⟨.duty, "At", (.fact "that date, the same board members"), .no, "reconvene to make a recommendation regarding the resident's transfer", [], (.fact "reconvene to make a recommendation regarding the resident's transfer"), .review, 16800⟩,
  -- The board may not delay its recommendation a second time.
  ⟨.ban, "The board", .yes, .no, "delay its recommendation a second time", [], (.fact "delay its recommendation a second time"), .draft, 16801⟩,
  -- The reconvened hearing shall proceed in accordance with 103 CMR 460.08(3)(c) and (d) and (f) through (k).
  ⟨.duty, "The reconvened hearing", .yes, .no, "proceed in accordance with 103 CMR 460.08(3)(c) and (d) and (f) through (k)", [], (.fact "proceed in accordance with 103 CMR 460.08(3)(c) and (d) and (f) through (k)"), .review, 16802⟩,
  -- 3. The board may recommend the resident's transfer to another correctional facility if it finds that the criteria set forth in 103 CMR 460.07 have been met.
  ⟨.permission, "3. The board", (.fact "if it finds that the criteria set forth in 103 CMR 460.07 have been met"), .no, "recommend the resident's transfer to another correctional facility", [], (.fact "recommend the resident's transfer to another correctional facility"), .review, 16803⟩,
  -- The board's recommendation, and reasons for a minority vote shall be recorded in the Chairperson's written summary report.
  ⟨.duty, "The board's recommendation, and reasons for a minority vote", .yes, .no, "be recorded in the Chairperson's written summary report", [], (.fact "be recorded in the Chairperson's written summary report"), .review, 16804⟩,
  -- (i) The Transfer Board Summary - If at the end of the transfer board hearing, the board recommends the resident's transfer to another correctional institution, a written summary of the board's recommendation shall be prepared by the Chairperson or another board member designated by the Chairperson.
  ⟨.duty, "The Transfer Board Summary - the board recommends the resident's transfer to another correctional institution, a written summary of the board's recommendation", (.fact "If at the end of the transfer board hearing"), .no, "be prepared by the Chairperson or another board member designated by the Chairperson", [], (.fact "be prepared by the Chairperson or another board member designated by the Chairperson"), .review, 16805⟩,
  -- All summaries of board recommendations must be signed by the board Chairperson.
  ⟨.duty, "All summaries of board recommendations", .yes, .no, "be signed by the board Chairperson", [], (.fact "be signed by the board Chairperson"), .review, 16806⟩,
  -- A copy of the summary presented to the resident shall serve as written notice of the board's decision and the written summary shall indicate the date a copy was presented to the resident.
  ⟨.duty, "A copy of the summary presented to the resident", .yes, .no, "serve as written notice of the board's decision and the written summary shall indicate the date a copy was presented to the resident", [], (.fact "serve as written notice of the board's decision and the written summary shall indicate the date a copy was presented to the resident"), .review, 16807⟩,
  -- A copy of the summary, photocopies ofdocuments the board relied upon in arriving at its recommendation, and other related material shall be submitted to the Superintendent or a designee within tenbusiness days ofthe close ofthe hearing.
  ⟨.duty, "A copy of the summary, photocopies ofdocuments the board relied and other related material", (.fact "upon in arriving at its recommendation"), .no, "be submitted to the Superintendent or a designee within tenbusiness days ofthe close ofthe hearing", [], (.fact "be submitted to the Superintendent or a designee within tenbusiness days ofthe close ofthe hearing"), .review, 16808⟩,
  -- The summary shall contain, but shall not be limited to: 1.
  ⟨.duty, "The summary", .yes, .no, "contain, but shall not be limited to: 1", [], (.fact "contain, but shall not be limited to: 1"), .review, 16809⟩,
  -- The date the resident's criminal sentence(s) are scheduled to expire;
  ⟨.statement, "", .yes, .no, "The date the resident's criminal sentence(s) are scheduled to expire;", [], (.fact "The date the resident's criminal sentence(s) are scheduled to expire;"), .nonoperative, 16810⟩,
  -- 2. The board's findings with regard to the criteria for transfer set forth in 103 CMR 460.07;
  ⟨.statement, "", .yes, .no, "2. The board's findings with regard to the criteria for transfer set forth in 103 CMR 460.07;", [], (.fact "2. The board's findings with regard to the criteria for transfer set forth in 103 CMR 460.07;"), .nonoperative, 16811⟩,
  -- 3. The minimumconditions and criteria for consideration of the resident's future return to the Treatment Center;
  ⟨.statement, "", .yes, .no, "3. The minimumconditions and criteria for consideration of the resident's future return to the Treatment Center;", [], (.fact "3. The minimumconditions and criteria for consideration of the resident's future return to the Treatment Center;"), .nonoperative, 16812⟩,
  -- and 4. The reasons for a minority vote, if there was one;
  ⟨.statement, "", .yes, .no, "and 4. The reasons for a minority vote, if there was one;", [], (.fact "and 4. The reasons for a minority vote, if there was one;"), .nonoperative, 16813⟩,
  -- and 5. A recommendation as to the appropriate classification and placement of the resident within the Department of Correction.
  ⟨.statement, "", .yes, .no, "and 5. A recommendation as to the appropriate classification and placement of the resident within the Department of Correction.", [], (.fact "and 5. A recommendation as to the appropriate classification and placement of the resident within the Department of Correction."), .nonoperative, 16814⟩,
  -- (j) Superintendent's Review - If the transfer board recommends the resident's transfer to another correctional facility, the transfer board Chairperson shall submit tothe Superintendent copies of the transfer board's written summary of the board's recommendation for transfer, classification and placement, and all accompanying documentation, as set forth in 103 CMR 460.08(3)(i).
  ⟨.duty, "Superintendent's Review - the transfer board Chairperson", (.fact "If the transfer board recommends the resident's transfer to another correctional facility"), .no, "submit tothe Superintendent copies of the transfer board's written summary of the board's recommendation for transfer, classification and placement, and all accompanying documentation, as set forth in 103 CMR 460.08(3)(i)", [], (.fact "submit tothe Superintendent copies of the transfer board's written summary of the board's recommendation for transfer, classification and placement, and all accompanying documentation, as set forth in 103 CMR 460.08(3)(i)"), .review, 16815⟩,
  -- If the Superintendent referred the resident to the transfer board pursuant to 103 CMR 460.08(2), the Superintendent shall designate an impartial Treatment Center staff member to review the transfer board's recommendation.
  ⟨.duty, "the Superintendent", (.fact "If the Superintendent referred the resident to the transfer board pursuant to 103 CMR 460.08(2)"), .no, "designate an impartial Treatment Center staff member to review the transfer board's recommendation", [], (.fact "designate an impartial Treatment Center staff member to review the transfer board's recommendation"), .draft, 16816⟩,
  -- Within ten business days after receipt of the transfer board's recommendation concerning the resident's transfer, the Superintendent or a designee shall render a written decision concerning the resident's transfer, classification and placement.
  ⟨.duty, "the Superintendent or a designee", (.fact "Within ten business days after receipt of the transfer board's recommendation concerning the resident's transfer"), .no, "render a written decision concerning the resident's transfer, classification and placement", [⟨"Within ten business days",.le,10,1,"business day"⟩], (.fact "render a written decision concerning the resident's transfer, classification and placement"), .review, 16817⟩,
  -- (k) Resident Appeal - Where a Treatment Center resident disagrees with any recommendation of the transfer board, the resident may submit a written appeal of the transfer board's recommendation to the Superintendent within five business days of written notification of the board's recommendation.
  ⟨.permission, "Resident Appeal - the resident", (.fact "Where a Treatment Center resident disagrees with any recommendation of the transfer board"), .no, "submit a written appeal of the transfer board's recommendation to the Superintendent within five business days of written notification of the board's recommendation", [⟨"within five business days",.le,5,1,"business day"⟩], (.fact "submit a written appeal of the transfer board's recommendation to the Superintendent within five business days of written notification of the board's recommendation"), .review, 16818⟩,
  -- If the Superintendentreferred the resident to the transfer board pursuant to 103 CMR 460.08(2), the Superintendent shall designate an impartial Treatment Center staff member to review the resident's appeal.
  ⟨.duty, "the Superintendent", (.fact "If the Superintendentreferred the resident to the transfer board pursuant to 103 CMR 460.08(2)"), .no, "designate an impartial Treatment Center staff member to review the resident's appeal", [], (.fact "designate an impartial Treatment Center staff member to review the resident's appeal"), .draft, 16819⟩,
  -- The Superintendent or designee shallrespondinwritingto the resident within ten business days, noting the result of the appeal.
  ⟨.statement, "", .yes, .no, "The Superintendent or designee shallrespondinwritingto the resident within ten business days, noting the result of the appeal.", [], (.fact "The Superintendent or designee shallrespondinwritingto the resident within ten business days, noting the result of the appeal."), .nonoperative, 16820⟩,
  -- (l) The Commissioner's Decision - To finalize the transfer process, the Superintendent's decision concerning the resident's transfer, classification and placement shall be submitted for approval to the Commissioner or a designee.
  ⟨.duty, "The Commissioner's Decision - To finalize the transfer process, the Superintendent's decision concerning the resident's transfer, classification and placement", .yes, .no, "be submitted for approval to the Commissioner or a designee", [], (.fact "be submitted for approval to the Commissioner or a designee"), .review, 16821⟩,
  -- (m) Emergency Transfers. 1. Whenever a resident is referred to the transfer board for reasons set forth in 103 CMR 460.07(2)(d) and (e) the Superintendent or a designee may transfer a resident to another correctional institution prior to the resident's transfer board hearing if the Superintendent determines that the resident: a. poses an imminent threatofserious physicalharm to other residents or staff, or poses an imminent threat of escape, or needs to be transferred for his own safety;
  ⟨.permission, "Emergency Transfers. 1", (.both (.fact "Whenever a resident is referred to the transfer board for reasons set forth in 103 CMR 460.07(2)(d) and (e) the Superintendent or a designee") (.fact "if the Superintendent determines that the resident: a. poses an imminent threatofserious physicalharm to other residents or staff, or poses an imminent threat of escape, or needs to be transferred for his own safety")), .no, "transfer a resident to another correctional institution prior to the resident's transfer board hearing", [], (.fact "transfer a resident to another correctional institution prior to the resident's transfer board hearing"), .review, 16822⟩
]
def art959p3 : Array Rule := #[
  -- or b. that reasons of security or considerations pertinent to an ongoing investigation preclude the resident's housing in any unit of the Treatment Center pending the transfer board hearing.
  ⟨.statement, "", .yes, .no, "or b. that reasons of security or considerations pertinent to an ongoing investigation preclude the resident's housing in any unit of the Treatment Center pending the transfer board hearing.", [], (.fact "or b. that reasons of security or considerations pertinent to an ongoing investigation preclude the resident's housing in any unit of the Treatment Center pending the transfer board hearing."), .nonoperative, 16823⟩,
  -- 2. A transfer board hearing shall be held within 20 business days of such an emergency transfer.
  ⟨.duty, "2. A transfer board hearing", .yes, .no, "be held within 20 business days of such an emergency transfer", [⟨"within 20 business days",.le,20,1,"business day"⟩], (.both (.fact "be held") (.quantity "elapsed | within 20 business days of such an emergency transfer" ⟨"within 20 business days",.le,20,1,"business day"⟩)), .review, 16824⟩,
  -- However, where a BRC investigation hearing or any investigation is pending, the transfer board hearing shall initially consist only of the resident's security requirements;
  ⟨.duty, "However, the transfer board hearing", (.fact "where a BRC investigation hearing or any investigation is pending"), .no, "initially consist only of the resident's security requirements", [], (.fact "initially consist only of the resident's security requirements"), .review, 16825⟩,
  -- specifically whether or not he continues to require residency outside of the Treatment Center.
  ⟨.statement, "", .yes, .no, "specifically whether or not he continues to require residency outside of the Treatment Center.", [], (.fact "specifically whether or not he continues to require residency outside of the Treatment Center."), .nonoperative, 16826⟩,
  -- Within ten business days of completion of the BRC hearing and/or compilation of any investigation, a full hearing shall be held in accordance with the procedure set forth in 103 CMR 420.08(3)(a) through (l).
  ⟨.duty, "a full hearing", (.fact "Within ten business days of completion of the BRC hearing and/or compilation of any investigation"), .no, "be held in accordance with the procedure set forth in 103 CMR 420.08(3)(a) through (l)", [⟨"Within ten business days",.le,10,1,"business day"⟩], (.fact "be held in accordance with the procedure set forth in 103 CMR 420.08(3)(a) through (l)"), .review, 16827⟩,
  -- At the discretion of the Superintendent, the hearing can he held either at the Treatment Center or at the site of the resident's confinement.
  ⟨.statement, "", .yes, .no, "At the discretion of the Superintendent, the hearing can he held either at the Treatment Center or at the site of the resident's confinement.", [], (.fact "At the discretion of the Superintendent, the hearing can he held either at the Treatment Center or at the site of the resident's confinement."), .nonoperative, 16828⟩
]
def art959 : Article := ⟨959,"103 CMR 460.08",((art959p0 ++ art959p1) ++ (art959p2 ++ art959p3))⟩

-- 103 CMR 460.09 https://www.mass.gov/regulations/103-CMR-46000-transfer-procedures-for-the-massachusetts-treatment-center
def art960p0 : Array Rule := #[
  -- (1) Subsequent transfer board hearings serve to determine whether to recommend that transferred TreatmentCenterresidents shouldbe returned to the Treatment Center.
  ⟨.statement, "", .yes, .no, "(1) Subsequent transfer board hearings serve to determine whether to recommend that transferred TreatmentCenterresidents shouldbe returned to the Treatment Center.", [], (.fact "(1) Subsequent transfer board hearings serve to determine whether to recommend that transferred TreatmentCenterresidents shouldbe returned to the Treatment Center."), .nonoperative, 16829⟩,
  -- Subsequentboards willassess the transferred Treatment Center resident's appropriateness for return to the Treatment Center, based upon:
  ⟨.statement, "", .yes, .no, "Subsequentboards willassess the transferred Treatment Center resident's appropriateness for return to the Treatment Center, based upon:", [], (.fact "Subsequentboards willassess the transferred Treatment Center resident's appropriateness for return to the Treatment Center, based upon:"), .nonoperative, 16830⟩,
  -- (a) the resident's compliance with such criteria and conditions established by the initial transfer board pursuant to 103 CMR 460.08(3)(i)3., and
  ⟨.statement, "", .yes, .no, "(a) the resident's compliance with such criteria and conditions established by the initial transfer board pursuant to 103 CMR 460.08(3)(i)3., and", [], (.fact "(a) the resident's compliance with such criteria and conditions established by the initial transfer board pursuant to 103 CMR 460.08(3)(i)3., and"), .nonoperative, 16831⟩,
  -- (b) the resident's behavioral and programmatic record at the correctional institution(s) where the resident has been housed.
  ⟨.statement, "", .yes, .no, "(b) the resident's behavioral and programmatic record at the correctional institution(s) where the resident has been housed.", [], (.fact "(b) the resident's behavioral and programmatic record at the correctional institution(s) where the resident has been housed."), .nonoperative, 16832⟩,
  -- (2) The Treatment Center Superintendent, Treatment Center Clinical DirectorofTreatment,theCAB, or a classification board may refer any transferred Treatment Center resident to the transfer board to determine whether the transferred resident should be recommended to be returned to the Treatment Center.
  ⟨.permission, "The Treatment Center Superintendent, Treatment Center Clinical DirectorofTreatment,theCAB, or a classification board", .yes, .no, "refer any transferred Treatment Center resident to the transfer board to determine whether the transferred resident should be recommended to be returned to the Treatment Center", [], (.fact "refer any transferred Treatment Center resident to the transfer board to determine whether the transferred resident should be recommended to be returned to the Treatment Center"), .draft, 16833⟩,
  -- Such a review shall be conducted in accordance with 103 CMR 460.08(3)(a) through (l).
  ⟨.duty, "Such a review", .yes, .no, "be conducted in accordance with 103 CMR 460.08(3)(a) through (l)", [], (.fact "be conducted in accordance with 103 CMR 460.08(3)(a) through (l)"), .review, 16834⟩,
  -- (3) Once every six months any transferred Treatment Center resident may submit a written request for review by the transfer board.
  ⟨.permission, "Once every six months any transferred Treatment Center resident", .yes, .no, "submit a written request for review by the transfer board", [], (.fact "submit a written request for review by the transfer board"), .draft, 16835⟩,
  -- The resident shall present the request in writing to the Treatment Center Superintendent who shall refer the transferred resident's request to the transfer board Chairperson.
  ⟨.duty, "The resident", .yes, .no, "present the request in writing to the Treatment Center Superintendent who shall refer the transferred resident's request to the transfer board Chairperson", [], (.fact "present the request in writing to the Treatment Center Superintendent who shall refer the transferred resident's request to the transfer board Chairperson"), .review, 16836⟩,
  -- The resident shall bear the burden of submitting sufficient information to show that he has complied with the criteria and conditions established by the transfer board pursuant to 103 CMR 460.08(3)(i)3.
  ⟨.duty, "The resident", .yes, .no, "bear the burden of submitting sufficient information to show that he has complied with the criteria and conditions established by the transfer board pursuant to 103 CMR 460.08(3)(i)3", [], (.fact "bear the burden of submitting sufficient information to show that he has complied with the criteria and conditions established by the transfer board pursuant to 103 CMR 460.08(3)(i)3"), .review, 16837⟩,
  -- Upon determination by the transfer board that the resident has met his burden of submission, the transfer board process shall proceed in accordance with 103 CMR 460.08(3)(a) through (l).
  ⟨.duty, "the transfer board process", (.fact "Upon determination by the transfer board that the resident has met his burden of submission"), .no, "proceed in accordance with 103 CMR 460.08(3)(a) through (l)", [], (.fact "proceed in accordance with 103 CMR 460.08(3)(a) through (l)"), .review, 16838⟩,
  -- The Chairperson may convene the transfer board either at the Treatment Center or at the correctional institution where the resident resides.
  ⟨.permission, "The Chairperson", (.fact "where the resident resides"), .no, "convene the transfer board either at the Treatment Center or at the correctional institution", [], (.fact "convene the transfer board either at the Treatment Center or at the correctional institution"), .review, 16839⟩
]
def art960 : Article := ⟨960,"103 CMR 460.09",art960p0⟩

-- 103 CMR 460.10 https://www.mass.gov/regulations/103-CMR-46000-transfer-procedures-for-the-massachusetts-treatment-center
def art961p0 : Array Rule := #[
  -- In order to facilitate the centralized control, monitoring and evaluation of transferred Treatment Center residents, the Department shall develop, institute, and maintain a record keeping system at the Treatment Center that will record each correctional institution at which a transferred Treatment Center resident resides.
  ⟨.duty, "In order to facilitate the centralized control, monitoring and evaluation of transferred Treatment Center residents, the Department", .yes, .no, "develop, institute, and maintain a record keeping system at the Treatment Center that will record each correctional institution at which a transferred Treatment Center resident resides", [], (.fact "develop, institute, and maintain a record keeping system at the Treatment Center that will record each correctional institution at which a transferred Treatment Center resident resides"), .review, 16840⟩,
  -- These records will be kept for the following purposes:
  ⟨.procedure, "These records", .yes, .no, "be kept for the following purposes", [], (.fact "be kept for the following purposes"), .review, 16841⟩,
  -- (1) The Treatment Center Superintendent or a designee shall endeavor to obtain from each correctional institution to which a transferred Treatment Center resident is transferred copies of any records or documents relevant to such a resident's sexual dangerousness, treatment, rehabilitation, disciplinary actions, and security concerns.
  ⟨.duty, "The Treatment Center Superintendent or a designee", .yes, .no, "endeavor to obtain from each correctional institution to which a transferred Treatment Center resident is transferred copies of any records or documents relevant to such a resident's sexual dangerousness, treatment, rehabilitation, disciplinary actions, and security concerns", [], (.fact "endeavor to obtain from each correctional institution to which a transferred Treatment Center resident is transferred copies of any records or documents relevant to such a resident's sexual dangerousness, treatment, rehabilitation, disciplinary actions, and security concerns"), .review, 16842⟩,
  -- The Treatment Center Superintendent or a designee shall endeavor to include such records in a transferred resident's treatment and administrative files maintained at the Treatment Center.
  ⟨.duty, "The Treatment Center Superintendent or a designee", .yes, .no, "endeavor to include such records in a transferred resident's treatment and administrative files maintained at the Treatment Center", [], (.fact "endeavor to include such records in a transferred resident's treatment and administrative files maintained at the Treatment Center"), .review, 16843⟩,
  -- (2) The Treatment Center's Clinical Director of Treatment or a designee shall conduct annual reviews of all transferred Treatment Center residents.
  ⟨.duty, "The Treatment Center's Clinical Director of Treatment or a designee", .yes, .no, "conduct annual reviews of all transferred Treatment Center residents", [], (.fact "conduct annual reviews of all transferred Treatment Center residents"), .draft, 16844⟩,
  -- Such reviews may include but are not limited to interviews of the resident, review of the residents’ records from other correctional institutions, and interviews with the staff of other correctional institutions.
  ⟨.permission, "Such reviews", .yes, .no, "include but are not limited to interviews of the resident, review of the residents’ records from other correctional institutions, and interviews with the staff of other correctional institutions", [], (.fact "include but are not limited to interviews of the resident, review of the residents’ records from other correctional institutions, and interviews with the staff of other correctional institutions"), .review, 16845⟩,
  -- Any reports of such periodic reviews shall be included in the transferred residents’ Treatment Center files and records.
  ⟨.duty, "Any reports of such periodic reviews", .yes, .no, "be included in the transferred residents’ Treatment Center files and records", [], (.fact "be included in the transferred residents’ Treatment Center files and records"), .review, 16846⟩,
  -- (3) Pursuant to M.G.L. c. 123A, §§ 2A & 6A, the Community Access Board ("CAB") shall continue to conductannualreviewsof and prepare reports on the current sexual dangerousness of all transferred residents.
  ⟨.duty, "Pursuant to M.G.L. c. 123A, §§ 2A & 6A, the Community Access Board (\"CAB\")", .yes, .no, "continue to conductannualreviewsof and prepare reports on the current sexual dangerousness of all transferred residents", [], (.fact "continue to conductannualreviewsof and prepare reports on the current sexual dangerousness of all transferred residents"), .review, 16847⟩,
  -- The CAB may also conduct a review in order to update an annual review in preparation for a transferred resident's M.G.L. c. 123A, § 9 hearing.
  ⟨.permission, "The CAB", .yes, .no, "also conduct a review in order to update an annual review in preparation for a transferred resident's M.G.L. c. 123A, § 9 hearing", [], (.fact "also conduct a review in order to update an annual review in preparation for a transferred resident's M.G.L. c. 123A, § 9 hearing"), .draft, 16848⟩,
  -- Reviews may include but are not limited to personalinterviews ofthe resident, interviews with the staff of other correctional institutions, and to all of the resident's records at the Treatment Center and any other correctional institution.
  ⟨.permission, "Reviews", .yes, .no, "include but are not limited to personalinterviews ofthe resident, interviews with the staff of other correctional institutions, and to all of the resident's records at the Treatment Center and any other correctional institution", [], (.fact "include but are not limited to personalinterviews ofthe resident, interviews with the staff of other correctional institutions, and to all of the resident's records at the Treatment Center and any other correctional institution"), .review, 16849⟩
]
def art961 : Article := ⟨961,"103 CMR 460.10",art961p0⟩

-- 103 CMR 460.11 https://www.mass.gov/regulations/103-CMR-46000-transfer-procedures-for-the-massachusetts-treatment-center
def art962p0 : Array Rule := #[
  -- A transferred resident shall only be returned to the Treatment Center if:
  ⟨.duty, "A transferred resident", (.fact "if"), .no, "only be returned to the Treatment Center", [], (.fact "only be returned to the Treatment Center"), .review, 16850⟩,
  -- (1) Following the transfer process in 103 CMR 460.09, the Commissioner or a designee approves of a transferred Treatment Center resident's return to the Treatment Center;
  ⟨.statement, "", .yes, .no, "(1) Following the transfer process in 103 CMR 460.09, the Commissioner or a designee approves of a transferred Treatment Center resident's return to the Treatment Center;", [], (.fact "(1) Following the transfer process in 103 CMR 460.09, the Commissioner or a designee approves of a transferred Treatment Center resident's return to the Treatment Center;"), .nonoperative, 16851⟩,
  -- or (2) A resident's criminal sentence expires and he has not been discharged fromhis M.G.L. c. 123A commitment.
  ⟨.statement, "", .yes, .no, "or (2) A resident's criminal sentence expires and he has not been discharged fromhis M.G.L. c. 123A commitment.", [], (.fact "or (2) A resident's criminal sentence expires and he has not been discharged fromhis M.G.L. c. 123A commitment."), .nonoperative, 16852⟩
]
def art962 : Article := ⟨962,"103 CMR 460.11",art962p0⟩

-- 103 CMR 460.12 https://www.mass.gov/regulations/103-CMR-46000-transfer-procedures-for-the-massachusetts-treatment-center
def art963p0 : Array Rule := #[
  -- All procedural time limits set forth in 103 CMR 460.00 are directory and may be waived by the Superintendent or the Commissioner or their designees.
  ⟨.permission, "All procedural time limits set forth in 103 CMR 460.00 are directory and", .yes, .no, "be waived by the Superintendent or the Commissioner or their designees", [], (.fact "be waived by the Superintendent or the Commissioner or their designees"), .review, 16853⟩
]
def art963 : Article := ⟨963,"103 CMR 460.12",art963p0⟩

-- 103 CMR 460.13 https://www.mass.gov/regulations/103-CMR-46000-transfer-procedures-for-the-massachusetts-treatment-center
def art964p0 : Array Rule := #[
  -- Any resident transferred pursuant to 103 CMR 460.00 from the Treatment Center to another correctional institution of the Department of Correction shall be deemed a state prisoner fully subject to all Department rules, regulations and policies governing prisoners at the receiving correctional institution, including, but not limited to, 103 CMR 420.00 and 103 CMR 430.00.
  ⟨.construction, "Any resident transferred pursuant to 103 CMR 460.00 from the Treatment Center to another correctional institution of the Department of Correction", (.fact "subject to all Department rules, regulations and policies governing prisoners at the receiving correctional institution, including, but not limited to, 103 CMR 420.00 and 103 CMR 430.00"), .no, "shall be deemed a state prisoner fully", [], (.fact "shall be deemed a state prisoner fully"), .review, 16854⟩,
  -- Except as provided in 103 CMR 460.00, rules, regulations and policies adopted solely for operation within the Treatment Center shall not apply to transferred residents.
  ⟨.exceptionRule, "rules, regulations and policies adopted solely for operation within the Treatment Center", .yes, (.fact "Except as provided in 103 CMR 460.00"), "to transferred residents", [], (.fact "to transferred residents"), .review, 16855⟩
]
def art964 : Article := ⟨964,"103 CMR 460.13",art964p0⟩

-- 103 CMR 460.14 https://www.mass.gov/regulations/103-CMR-46000-transfer-procedures-for-the-massachusetts-treatment-center
def art965p0 : Array Rule := #[
  -- Whenever in the opinion of the Commissioner or a designee or the Superintendent of any state correctional institution, an emergency exists which requires suspension of all or part of 103 CMR 460.00, the Commissioner or a designee or the Superintendent of any state correctional institution may authorize suchsuspensionprovided that any suspension lasting more than 48 hours must be approved by the Commissioner.
  ⟨.permission, "an emergency exists", (.both (.fact "Whenever in the opinion of the Commissioner or a designee or the Superintendent of any state correctional institution") (.fact "which requires suspension of all or part of 103 CMR 460.00, the Commissioner or a designee or the Superintendent of any state correctional institution")), .no, "authorize suchsuspensionprovided that any suspension lasting more than 48 hours must be approved by the Commissioner", [⟨"more than 48 hours",.gt,48,1,"hour"⟩], (.fact "authorize suchsuspensionprovided that any suspension lasting more than 48 hours must be approved by the Commissioner"), .review, 16856⟩
]
def art965 : Article := ⟨965,"103 CMR 460.14",art965p0⟩

-- 103 CMR 460.15 https://www.mass.gov/regulations/103-CMR-46000-transfer-procedures-for-the-massachusetts-treatment-center
def art966p0 : Array Rule := #[
  -- The Assistant Deputy Commissioner responsible for the Treatment Center shall be responsible for monitoring 103 CMR 460.00 throughout the Department.
  ⟨.duty, "The Assistant Deputy Commissioner responsible for the Treatment Center", .yes, .no, "be responsible for monitoring 103 CMR 460.00 throughout the Department", [], (.fact "be responsible for monitoring 103 CMR 460.00 throughout the Department"), .review, 16857⟩,
  -- The Superintendent of each correctional institution shall be responsible for the implementation of this policy within the institution and for the development of any and all necessary and appropriate policies and procedures within the parameter of 103 CMR 460.00.
  ⟨.duty, "The Superintendent of each correctional institution", .yes, .no, "be responsible for the implementation of this policy within the institution and for the development of any and all necessary and appropriate policies and procedures within the parameter of 103 CMR 460.00", [], (.fact "be responsible for the implementation of this policy within the institution and for the development of any and all necessary and appropriate policies and procedures within the parameter of 103 CMR 460.00"), .review, 16858⟩
]
def art966 : Article := ⟨966,"103 CMR 460.15",art966p0⟩

-- 103 CMR 460.16 https://www.mass.gov/regulations/103-CMR-46000-transfer-procedures-for-the-massachusetts-treatment-center
def art967p0 : Array Rule := #[
  -- 103 CMR 460.00 shall be reviewed annually by the Assistant Deputy Commissioner responsible for the Treatment Center.
  ⟨.duty, "103 CMR 460.00", .yes, .no, "be reviewed annually by the Assistant Deputy Commissioner responsible for the Treatment Center", [], (.fact "be reviewed annually by the Assistant Deputy Commissioner responsible for the Treatment Center"), .review, 16859⟩,
  -- The party or parties conducting the review shall submit a memorandum to the Commissioner with a copy to the Central Policy File, indicating that review has been completed.
  ⟨.duty, "The party or parties conducting the review", .yes, .no, "submit a memorandum to the Commissioner with a copy to the Central Policy File, indicating that review has been completed", [], (.fact "submit a memorandum to the Commissioner with a copy to the Central Policy File, indicating that review has been completed"), .draft, 16860⟩,
  -- Recommendations for revisions, additions, or deletions shall be included.
  ⟨.duty, "Recommendations for revisions, additions, or deletions", .yes, .no, "be included", [], (.fact "be included"), .review, 16861⟩
]
def art967 : Article := ⟨967,"103 CMR 460.16",art967p0⟩

-- 103 CMR 460.17 https://www.mass.gov/regulations/103-CMR-46000-transfer-procedures-for-the-massachusetts-treatment-center
def art968p0 : Array Rule := #[
  -- Ifany article, section, subsection, clause, or phrase of 103 CMR 460.00 is for anyreasonheld to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner, or otherwise inoperative, suchdecisionsshallnotaffect the validity of any other article, section, subsection, sentence, clause, phrase of 103 CMR 460.00.
  ⟨.statement, "", .yes, .no, "Ifany article, section, subsection, clause, or phrase of 103 CMR 460.00 is for anyreasonheld to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner, or otherwise inoperative, suchdecisionsshallnotaffect the validity of any other article, section, subsection, sentence, clause, phrase of 103 CMR 460.00.", [], (.fact "Ifany article, section, subsection, clause, or phrase of 103 CMR 460.00 is for anyreasonheld to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner, or otherwise inoperative, suchdecisionsshallnotaffect the validity of any other article, section, subsection, sentence, clause, phrase of 103 CMR 460.00."), .nonoperative, 16862⟩,
  -- REGULATORY AUTHORITY 103 CMR 460.00: M.G.L. c. 123A, §§ 2 and 2A;
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 460.00: M.G.L. c. 123A, §§ 2 and 2A;", [], (.fact "REGULATORY AUTHORITY 103 CMR 460.00: M.G.L. c. 123A, §§ 2 and 2A;"), .nonoperative, 16863⟩,
  -- c. 124, § 1(c), (f) and (q) and c. 127, §§ 20, 49A, 97 and 97A.
  ⟨.statement, "", .yes, .no, "c. 124, § 1(c), (f) and (q) and c. 127, §§ 20, 49A, 97 and 97A.", [], (.fact "c. 124, § 1(c), (f) and (q) and c. 127, §§ 20, 49A, 97 and 97A."), .nonoperative, 16864⟩
]
def art968 : Article := ⟨968,"103 CMR 460.17",art968p0⟩

-- 103 CMR 462.01 https://www.mass.gov/regulations/103-CMR-46200-international-transfer-policy
def art969p0 : Array Rule := #[
  -- The purpose of 103 CMR 462.00 is to establish procedures for foreign nationals to pursue a transfer back to their country of origin.
  ⟨.purpose, "The", .yes, .no, "103 CMR 462.00 is to establish procedures for foreign nationals to pursue a transfer back to their country of origin", [], (.fact "103 CMR 462.00 is to establish procedures for foreign nationals to pursue a transfer back to their country of origin"), .review, 16865⟩
]
def art969 : Article := ⟨969,"103 CMR 462.01",art969p0⟩

-- 103 CMR 462.02 https://www.mass.gov/regulations/103-CMR-46200-international-transfer-policy
def art970p0 : Array Rule := #[
  -- 103 CMR 462.00 is issued pursuant to M.G.L. c. 124, §1(q), and 127, § 97B.
  ⟨.statement, "", .yes, .no, "103 CMR 462.00 is issued pursuant to M.G.L. c. 124, §1(q), and 127, § 97B.", [], (.fact "103 CMR 462.00 is issued pursuant to M.G.L. c. 124, §1(q), and 127, § 97B."), .nonoperative, 16866⟩
]
def art970 : Article := ⟨970,"103 CMR 462.02",art970p0⟩

-- 103 CMR 462.03 https://www.mass.gov/regulations/103-CMR-46200-international-transfer-policy
def art971p0 : Array Rule := #[
  -- 103 CMR 462.00 cancels all previous Department of Correction (Department) policy statements, bulletins, directives, orders, notices, rules or regulations regarding international transfers which are inconsistent with 103 CMR 462.00.
  ⟨.repeal, "103 CMR 462.00", .yes, .no, "all previous Department of Correction (Department) policy statements, bulletins, directives, orders, notices, rules or regulations regarding international transfers which are inconsistent with 103 CMR 462.00", [], (.fact "all previous Department of Correction (Department) policy statements, bulletins, directives, orders, notices, rules or regulations regarding international transfers which are inconsistent with 103 CMR 462.00"), .review, 16867⟩
]
def art971 : Article := ⟨971,"103 CMR 462.03",art971p0⟩

-- 103 CMR 462.04 https://www.mass.gov/regulations/103-CMR-46200-international-transfer-policy
def art972p0 : Array Rule := #[
  -- 103 CMR462.00isapplicable to all foreign nationals serving a Massachusetts state sentence either within the Massachusetts Department of Correction, any county facility, another state or the federal government
  ⟨.statement, "", .yes, .no, "103 CMR462.00isapplicable to all foreign nationals serving a Massachusetts state sentence either within the Massachusetts Department of Correction, any county facility, another state or the federal government", [], (.fact "103 CMR462.00isapplicable to all foreign nationals serving a Massachusetts state sentence either within the Massachusetts Department of Correction, any county facility, another state or the federal government"), .nonoperative, 16868⟩
]
def art972 : Article := ⟨972,"103 CMR 462.04",art972p0⟩

-- 103 CMR 462.05 https://www.mass.gov/regulations/103-CMR-46200-international-transfer-policy
def art973p0 : Array Rule := #[
  -- 103 CMR 462.00 shall be maintained within the central policy file and in the central policy file at each correctional institution and at each inmate library.
  ⟨.duty, "103 CMR 462.00", .yes, .no, "be maintained within the central policy file and in the central policy file at each correctional institution and at each inmate library", [], (.fact "be maintained within the central policy file and in the central policy file at each correctional institution and at each inmate library"), .review, 16869⟩
]
def art973 : Article := ⟨973,"103 CMR 462.05",art973p0⟩

-- 103 CMR 462.06 https://www.mass.gov/regulations/103-CMR-46200-international-transfer-policy
def art974p0 : Array Rule := #[
  -- Administrator. The administrator of the international transfer program is the Commissioner's designee responsible for developing, implementing, and monitoring Department initiatives in the area of international transfers of inmates.
  ⟨.definition, "Administrator", .yes, .no, "The administrator of the international transfer program is the Commissioner's designee responsible for developing, implementing, and monitoring Department initiatives in the area of international transfers of inmates", [], (.fact "The administrator of the international transfer program is the Commissioner's designee responsible for developing, implementing, and monitoring Department initiatives in the area of international transfers of inmates"), .review, 16870⟩,
  -- The Assistant Deputy Commissioner of Classification is designated as the administrator of the international transfer program.
  ⟨.statement, "", .yes, .no, "The Assistant Deputy Commissioner of Classification is designated as the administrator of the international transfer program.", [], (.fact "The Assistant Deputy Commissioner of Classification is designated as the administrator of the international transfer program."), .nonoperative, 16871⟩,
  -- Classification. A system by which each inmate's needs are regularly assessed in relation to the inmate's placement and program resources.
  ⟨.definition, "Classification", .yes, .no, "A system by which each inmate's needs are regularly assessed in relation to the inmate's placement and program resources", [], (.fact "A system by which each inmate's needs are regularly assessed in relation to the inmate's placement and program resources"), .review, 16872⟩,
  -- Classification regulations are found at 103 CMR 420.00.
  ⟨.statement, "", .yes, .no, "Classification regulations are found at 103 CMR 420.00.", [], (.fact "Classification regulations are found at 103 CMR 420.00."), .nonoperative, 16873⟩,
  -- Commissioner. The chief executive officer of the Department.
  ⟨.definition, "Commissioner", .yes, .no, "The chief executive officer of the Department", [], (.fact "The chief executive officer of the Department"), .review, 16874⟩,
  -- ForeignNational. Aninmate incarcerated in a Massachusetts state prison who is not a United States citizen or who has dual citizenship status with the United States and another country.
  ⟨.statement, "", .yes, .no, "ForeignNational. Aninmate incarcerated in a Massachusetts state prison who is not a United States citizen or who has dual citizenship status with the United States and another country.", [], (.fact "ForeignNational. Aninmate incarcerated in a Massachusetts state prison who is not a United States citizen or who has dual citizenship status with the United States and another country."), .nonoperative, 16875⟩,
  -- Receiving Country. The country to which a foreign national may be transferred.
  ⟨.permission, "Receiving Country. The country to", (.fact "which a foreign national"), .no, "be transferred", [], (.fact "be transferred"), .review, 16876⟩,
  -- Sentence. Anypunishment or measure involving deprivation of liberty ordered by a court on account of a criminal offense.
  ⟨.statement, "", .yes, .no, "Sentence. Anypunishment or measure involving deprivation of liberty ordered by a court on account of a criminal offense.", [], (.fact "Sentence. Anypunishment or measure involving deprivation of liberty ordered by a court on account of a criminal offense."), .nonoperative, 16877⟩
]
def art974 : Article := ⟨974,"103 CMR 462.06",art974p0⟩

-- 103 CMR 462.07 https://www.mass.gov/regulations/103-CMR-46200-international-transfer-policy
def art975p0 : Array Rule := #[
  -- (1) Foreign nationals shall be notified about the potential for a return to their home country.
  ⟨.duty, "Foreign nationals", .yes, .no, "be notified about the potential for a return to their home country", [], (.fact "be notified about the potential for a return to their home country"), .review, 16878⟩,
  -- (2) During the initial intake or classification process, following a foreign national's commitment to the state prison system, a foreign national shall be given a form by which he/she may declare his/her initial intention upon being notified of the transfer possibility.
  ⟨.duty, "following a foreign national's commitment to the state prison system, a foreign national", (.both (.fact "During the initial intake or classification process") (.fact "upon being notified of the transfer possibility")), .no, "be given a form by which he/she may declare his/her initial intention", [], (.fact "be given a form by which he/she may declare his/her initial intention"), .review, 16879⟩,
  -- (3) Foreign nationals shall be allowed access to the diplomatic representative of their country of citizenship pursuant to 103 CMR 481.00: Inmate Mail, 103 CMR 482.00: Telephone Access and Use, and 103 CMR 483.00: Visiting Procedures.
  ⟨.duty, "Foreign nationals", .yes, .no, "be allowed access to the diplomatic representative of their country of citizenship pursuant to 103 CMR 481.00: Inmate Mail, 103 CMR 482.00: Telephone Access and Use, and 103 CMR 483.00: Visiting Procedures", [], (.fact "be allowed access to the diplomatic representative of their country of citizenship pursuant to 103 CMR 481.00: Inmate Mail, 103 CMR 482.00: Telephone Access and Use, and 103 CMR 483.00: Visiting Procedures"), .review, 16880⟩
]
def art975 : Article := ⟨975,"103 CMR 462.07",art975p0⟩

-- 103 CMR 462.08 https://www.mass.gov/regulations/103-CMR-46200-international-transfer-policy
def art976p0 : Array Rule := #[
  -- An inmate meeting the following general eligibility criteria may request a transfer to his/her home country (the receiving country), provided that the receiving country is a party to a prisoner transfer treaty with the United States and provided:
  ⟨.permission, "An inmate meeting the following general eligibility criteria", (.fact "provided that the receiving country is a party to a prisoner transfer treaty with the United States and provided"), .no, "request a transfer to his/her home country (the receiving country)", [], (.fact "request a transfer to his/her home country (the receiving country)"), .review, 16881⟩,
  -- (1) That the inmate is a national of the receiving country;
  ⟨.statement, "", .yes, .no, "(1) That the inmate is a national of the receiving country;", [], (.fact "(1) That the inmate is a national of the receiving country;"), .nonoperative, 16882⟩,
  -- and (2) That the acts or omissions upon which the sentence was imposed constitutes a criminal offense accordingto the lawof the receiving country or would constitute a criminal offense ifcommitted onits territory.
  ⟨.statement, "", .yes, .no, "and (2) That the acts or omissions upon which the sentence was imposed constitutes a criminal offense accordingto the lawof the receiving country or would constitute a criminal offense ifcommitted onits territory.", [], (.fact "and (2) That the acts or omissions upon which the sentence was imposed constitutes a criminal offense accordingto the lawof the receiving country or would constitute a criminal offense ifcommitted onits territory."), .nonoperative, 16883⟩
]
def art976 : Article := ⟨976,"103 CMR 462.08",art976p0⟩

-- 103 CMR 462.09 https://www.mass.gov/regulations/103-CMR-46200-international-transfer-policy
def art977p0 : Array Rule := #[
  -- An inmate meeting the necessary eligibility criteria may initiate consideration of an international transfer by submitting an application form to a correction program officer.
  ⟨.permission, "An inmate meeting the necessary eligibility criteria", .yes, .no, "initiate consideration of an international transfer by submitting an application form to a correction program officer", [], (.fact "initiate consideration of an international transfer by submitting an application form to a correction program officer"), .draft, 16884⟩
]
def art977 : Article := ⟨977,"103 CMR 462.09",art977p0⟩

-- 103 CMR 462.10 https://www.mass.gov/regulations/103-CMR-46200-international-transfer-policy
def art978p0 : Array Rule := #[
  -- (1) Within 30 days following the receipt of an application form, the designated staff member at the facility in which the inmate is currently incarcerated shall schedule a classification review to consider the inmate for transfer to the inmate's home country (the receiving country).
  ⟨.duty, "the designated staff member at the facility in", (.both (.fact "Within 30 days following the receipt of an application form") (.fact "which the inmate is currently incarcerated")), .no, "schedule a classification review to consider the inmate for transfer to the inmate's home country (the receiving country)", [⟨"Within 30 days",.le,30,1,"day"⟩], (.fact "schedule a classification review to consider the inmate for transfer to the inmate's home country (the receiving country)"), .review, 16885⟩,
  -- All classification reviews shallbe held inaccordance with Department regulations concerning classification, 103 CMR420.00.
  ⟨.statement, "", .yes, .no, "All classification reviews shallbe held inaccordance with Department regulations concerning classification, 103 CMR420.00.", [], (.fact "All classification reviews shallbe held inaccordance with Department regulations concerning classification, 103 CMR420.00."), .nonoperative, 16886⟩,
  -- Additionally, in any instance where an inmate is being considered for international transfer, following the superintendent’s decisions, the classification review shall be forwarded to the administrator of the international transfer program (Assistant Deputy Commissioner of Classification), for review and decision.
  ⟨.duty, "Additionally, in any instance following the superintendent’s decisions, the classification review", (.fact "where an inmate is being considered for international transfer"), .no, "be forwarded to the administrator of the international transfer program (Assistant Deputy Commissioner of Classification), for review and decision", [], (.fact "be forwarded to the administrator of the international transfer program (Assistant Deputy Commissioner of Classification), for review and decision"), .review, 16887⟩,
  -- If approved by the administrator, the classification materials shall be forwarded to the Commissioner for final review.
  ⟨.duty, "the classification materials", (.fact "If approved by the administrator"), .no, "be forwarded to the Commissioner for final review", [], (.fact "be forwarded to the Commissioner for final review"), .review, 16888⟩,
  -- (2) If the Commissioner approves the transfer request, the application shall be forwarded to the Governor’s Office or designee.
  ⟨.duty, "the application", (.fact "If the Commissioner approves the transfer request"), .no, "be forwarded to the Governor’s Office or designee", [], (.fact "be forwarded to the Governor’s Office or designee"), .review, 16889⟩,
  -- (3) If the Commissioner does not approve the transfer request, the application shall not be forwarded to the Governor’s Office or designee.
  ⟨.ban, "the application", (.fact "If the Commissioner does not approve the transfer request"), .no, "be forwarded to the Governor’s Office or designee", [], (.fact "be forwarded to the Governor’s Office or designee"), .review, 16890⟩
]
def art978 : Article := ⟨978,"103 CMR 462.10",art978p0⟩

-- 103 CMR 462.11 https://www.mass.gov/regulations/103-CMR-46200-international-transfer-policy
def art979p0 : Array Rule := #[
  -- (1) In addition to approval by the Commissioner, an inmate's transfer application shall also be approved by each of the following: the Governor'sOffice;the United States Department of Justice;
  ⟨.duty, "In addition to approval by the Commissioner, an inmate's transfer application", .yes, .no, "also be approved by each of the following: the Governor'sOffice;the United States Department of Justice", [], (.fact "also be approved by each of the following: the Governor'sOffice;the United States Department of Justice"), .review, 16891⟩,
  -- and the receiving country. Denial by any one of the three reviewing authorities constitutes a denial of an inmate's transfer application;
  ⟨.statement, "", .yes, .no, "and the receiving country. Denial by any one of the three reviewing authorities constitutes a denial of an inmate's transfer application;", [], (.fact "and the receiving country. Denial by any one of the three reviewing authorities constitutes a denial of an inmate's transfer application;"), .nonoperative, 16892⟩,
  -- however, an inmate may reapply one year from the date of denial of his application.
  ⟨.permission, "however, an inmate", .yes, .no, "reapply one year from the date of denial of his application", [], (.fact "reapply one year from the date of denial of his application"), .review, 16893⟩,
  -- (2) If the transfer request is approved by all of the reviewing authorities, the inmate shall receive a hearing before a United States Magistrate at which time the magistrate shall determine whether the inmate consents to the transfer.
  ⟨.duty, "the inmate", (.fact "If the transfer request is approved by all of the reviewing authorities"), .no, "receive a hearing before a United States Magistrate at which time the magistrate shall determine whether the inmate consents to the transfer", [], (.fact "receive a hearing before a United States Magistrate at which time the magistrate shall determine whether the inmate consents to the transfer"), .review, 16894⟩,
  -- If so, and provided that no proceeding by way of any appeal or of collateral attack is pending in Massachusetts and the inmate has waived all rights of appeal or collateral attack, the inmate shall be transferred.
  ⟨.duty, "and the inmate", (.both (.fact "If so") (.fact "provided that no proceeding by way of any appeal or of collateral attack is pending in Massachusetts and the inmate has waived all rights of appeal or collateral attack")), .no, "be transferred", [], (.fact "be transferred"), .review, 16895⟩
]
def art979 : Article := ⟨979,"103 CMR 462.11",art979p0⟩

-- 103 CMR 462.12 https://www.mass.gov/regulations/103-CMR-46200-international-transfer-policy
def art980p0 : Array Rule := #[
  -- Unless modified by a treaty, the receivingcountry shall be bound by the legal nature and duration of the sentence as imposed by Massachusetts.
  ⟨.duty, "the receivingcountry", .yes, (.fact "Unless modified by a treaty"), "be bound by the legal nature and duration of the sentence as imposed by Massachusetts", [], (.fact "be bound by the legal nature and duration of the sentence as imposed by Massachusetts"), .review, 16896⟩,
  -- The receiving country shall not aggravate, by its nature or duration, the sentence imposed by Massachusetts.
  ⟨.ban, "The receiving country", .yes, .no, "aggravate, by its nature or duration, the sentence imposed by Massachusetts", [], (.fact "aggravate, by its nature or duration, the sentence imposed by Massachusetts"), .review, 16897⟩
]
def art980 : Article := ⟨980,"103 CMR 462.12",art980p0⟩

-- 103 CMR 462.13 https://www.mass.gov/regulations/103-CMR-46200-international-transfer-policy
def art981p0 : Array Rule := #[
  -- Following approval of an international transfer request, the administrator or a designee shall make the necessary arrangements with the United States marshals to assume custody of the inmate so that they can deliver the inmate to the receiving country.
  ⟨.duty, "Following approval of an international transfer request, the administrator or a designee", .yes, .no, "make the necessary arrangements with the United States marshals to assume custody of the inmate so that they can deliver the inmate to the receiving country", [], (.fact "make the necessary arrangements with the United States marshals to assume custody of the inmate so that they can deliver the inmate to the receiving country"), .draft, 16898⟩
]
def art981 : Article := ⟨981,"103 CMR 462.13",art981p0⟩

-- 103 CMR 462.14 https://www.mass.gov/regulations/103-CMR-46200-international-transfer-policy
def art982p0 : Array Rule := #[
  -- Whenever in the opinion of the Commissioner or a designee, or the superintendent of a state correctional facility, an emergency exists which requires suspensionofall or part of 103 CMR 462.00, the Commissioner or a designee or the superintendent may authorize such suspension, provided, that any suspension lasting more than 48 hours shall be approved by the Commissioner.
  ⟨.permission, "or the superintendent of a state correctional facility, an emergency exists", (.both (.fact "Whenever in the opinion of the Commissioner or a designee") (.fact "which requires suspensionofall or part of 103 CMR 462.00, the Commissioner or a designee or the superintendent")), .no, "authorize such suspension, provided, that any suspension lasting more than 48 hours shall be approved by the Commissioner", [⟨"more than 48 hours",.gt,48,1,"hour"⟩], (.fact "authorize such suspension, provided, that any suspension lasting more than 48 hours shall be approved by the Commissioner"), .review, 16899⟩
]
def art982 : Article := ⟨982,"103 CMR 462.14",art982p0⟩

-- 103 CMR 462.15 https://www.mass.gov/regulations/103-CMR-46200-international-transfer-policy
def art983p0 : Array Rule := #[
  -- (1) The superintendent of each institution shall be responsible for implementing and monitoring 103 CMR 462.00 within the institution.
  ⟨.duty, "The superintendent of each institution", .yes, .no, "be responsible for implementing and monitoring 103 CMR 462.00 within the institution", [], (.fact "be responsible for implementing and monitoring 103 CMR 462.00 within the institution"), .review, 16900⟩,
  -- (2) The administrator of the international transfer program or a designee shall be responsible for implementing and monitoring 103 CMR 462.00 throughout the Department.
  ⟨.duty, "The administrator of the international transfer program or a designee", .yes, .no, "be responsible for implementing and monitoring 103 CMR 462.00 throughout the Department", [], (.fact "be responsible for implementing and monitoring 103 CMR 462.00 throughout the Department"), .review, 16901⟩
]
def art983 : Article := ⟨983,"103 CMR 462.15",art983p0⟩

-- 103 CMR 462.16 https://www.mass.gov/regulations/103-CMR-46200-international-transfer-policy
def art984p0 : Array Rule := #[
  -- 103 CMR 462.00 shall be reviewed annually by the Commissioner or a designee.
  ⟨.duty, "103 CMR 462.00", .yes, .no, "be reviewed annually by the Commissioner or a designee", [], (.fact "be reviewed annually by the Commissioner or a designee"), .review, 16902⟩,
  -- The party or parties conducting the review shall develop a memorandum to the Commissioner with a copy to the central policy file indicating that the review has been completed.
  ⟨.duty, "The party or parties conducting the review", .yes, .no, "develop a memorandum to the Commissioner with a copy to the central policy file indicating that the review has been completed", [], (.fact "develop a memorandum to the Commissioner with a copy to the central policy file indicating that the review has been completed"), .draft, 16903⟩,
  -- Recommendations for revisions or deletions shall be included.
  ⟨.duty, "Recommendations for revisions or deletions", .yes, .no, "be included", [], (.fact "be included"), .review, 16904⟩,
  -- An updated listing of current signatories to prisoner transfer treaties shall be obtained from the United States Department of Justice.
  ⟨.duty, "An updated listing of current signatories to prisoner transfer treaties", .yes, .no, "be obtained from the United States Department of Justice", [], (.fact "be obtained from the United States Department of Justice"), .review, 16905⟩
]
def art984 : Article := ⟨984,"103 CMR 462.16",art984p0⟩

-- 103 CMR 462.17 https://www.mass.gov/regulations/103-CMR-46200-international-transfer-policy
def art985p0 : Array Rule := #[
  -- If anyarticle, section, subsection, sentence, clause or phrase of 103 CMR 462.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the Commissioner's authority or otherwise inoperative, such decision shall not affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 462.00.
  ⟨.ban, "section, subsection, sentence, clause or phrase of 103 CMR 462.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the Commissioner's authority or otherwise inoperative, such decision", (.fact "If anyarticle"), .no, "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 462.00", [], (.fact "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 462.00"), .review, 16906⟩,
  -- REGULATORY AUTHORITY 103 CMR 462.00: M.G.L. c. 124, § 1(q) and c. 127, § 97B.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 462.00: M.G.L. c. 124, § 1(q) and c. 127, § 97B.", [], (.fact "REGULATORY AUTHORITY 103 CMR 462.00: M.G.L. c. 124, § 1(q) and c. 127, § 97B."), .nonoperative, 16907⟩
]
def art985 : Article := ⟨985,"103 CMR 462.17",art985p0⟩

-- 103 CMR 463.01 https://www.mass.gov/regulations/103-CMR-46300-furloughs
def art986p0 : Array Rule := #[
  -- The purpose of 103 CMR 463.00 is to establish rules and procedures which govern the Department of Correction Furlough Program.
  ⟨.purpose, "The", .yes, .no, "103 CMR 463.00 is to establish rules and procedures which govern the Department of Correction Furlough Program", [], (.fact "103 CMR 463.00 is to establish rules and procedures which govern the Department of Correction Furlough Program"), .review, 16908⟩
]
def art986 : Article := ⟨986,"103 CMR 463.01",art986p0⟩

-- 103 CMR 463.02 https://www.mass.gov/regulations/103-CMR-46300-furloughs
def art987p0 : Array Rule := #[
  -- 103 CMR 463.00 cancels all previous departmental or institutional policy, policy statements and rules and procedures regarding furloughs.
  ⟨.repeal, "103 CMR 463.00", .yes, .no, "all previous departmental or institutional policy, policy statements and rules and procedures regarding furloughs", [], (.fact "all previous departmental or institutional policy, policy statements and rules and procedures regarding furloughs"), .review, 16909⟩
]
def art987 : Article := ⟨987,"103 CMR 463.02",art987p0⟩

-- 103 CMR 463.03 https://www.mass.gov/regulations/103-CMR-46300-furloughs
def art988p0 : Array Rule := #[
  -- 103 CMR 463.00 is applicable to all state correctional facilities and county correctional facilities in which inmates of state correctional facilities are confined.
  ⟨.scope, "103 CMR 463.00", .yes, .no, "to all state correctional facilities and county correctional facilities in which inmates of state correctional facilities are confined", [], (.fact "to all state correctional facilities and county correctional facilities in which inmates of state correctional facilities are confined"), .review, 16910⟩
]
def art988 : Article := ⟨988,"103 CMR 463.03",art988p0⟩

-- 103 CMR 463.04 https://www.mass.gov/regulations/103-CMR-46300-furloughs
def art989p0 : Array Rule := #[
  -- 103 CMR 463.00 is issued pursuant to M.G.L. c. 124, § 1(q) and M.G.L. c. 127, § 90A.
  ⟨.statement, "", .yes, .no, "103 CMR 463.00 is issued pursuant to M.G.L. c. 124, § 1(q) and M.G.L. c. 127, § 90A.", [], (.fact "103 CMR 463.00 is issued pursuant to M.G.L. c. 124, § 1(q) and M.G.L. c. 127, § 90A."), .nonoperative, 16911⟩
]
def art989 : Article := ⟨989,"103 CMR 463.04",art989p0⟩

-- 103 CMR 463.05 https://www.mass.gov/regulations/103-CMR-46300-furloughs
def art990p0 : Array Rule := #[
  -- 103 CMR 463.00 shall be maintained within the Central Policy File of the Department and will be accessible to all Department employees.
  ⟨.duty, "103 CMR 463.00", .yes, .no, "be maintained within the Central Policy File of the Department and will be accessible to all Department employees", [], (.fact "be maintained within the Central Policy File of the Department and will be accessible to all Department employees"), .review, 16912⟩,
  -- A copy of 103 CMR 463.00 shall be maintained in each Superintendent's Central Policy File and at each inmate library.
  ⟨.duty, "A copy of 103 CMR 463.00", .yes, .no, "be maintained in each Superintendent's Central Policy File and at each inmate library", [], (.fact "be maintained in each Superintendent's Central Policy File and at each inmate library"), .review, 16913⟩
]
def art990 : Article := ⟨990,"103 CMR 463.05",art990p0⟩

-- 103 CMR 463.06 https://www.mass.gov/regulations/103-CMR-46300-furloughs
def art991p0 : Array Rule := #[
  -- Classification - A system by which each inmate's needs are regularly assessed inrelationto his or her placement and program resources.
  ⟨.statement, "", .yes, .no, "Classification - A system by which each inmate's needs are regularly assessed inrelationto his or her placement and program resources.", [], (.fact "Classification - A system by which each inmate's needs are regularly assessed inrelationto his or her placement and program resources."), .nonoperative, 16914⟩,
  -- Classification Board - A committee of institutional or departmental employees whose responsibility is to make recommendations to the Superintendent concerning an inmate's program participation or placement within the Department.
  ⟨.statement, "", .yes, .no, "Classification Board - A committee of institutional or departmental employees whose responsibility is to make recommendations to the Superintendent concerning an inmate's program participation or placement within the Department.", [], (.fact "Classification Board - A committee of institutional or departmental employees whose responsibility is to make recommendations to the Superintendent concerning an inmate's program participation or placement within the Department."), .nonoperative, 16915⟩,
  -- Classification Report - A report generated by a classification board containing information regarding an inmate's offense, criminal history, social history, legal issues, program participation, adjustment history and individual need areas.
  ⟨.statement, "", .yes, .no, "Classification Report - A report generated by a classification board containing information regarding an inmate's offense, criminal history, social history, legal issues, program participation, adjustment history and individual need areas.", [], (.fact "Classification Report - A report generated by a classification board containing information regarding an inmate's offense, criminal history, social history, legal issues, program participation, adjustment history and individual need areas."), .nonoperative, 16916⟩,
  -- Commissioner - The Commissioner of Correction.
  ⟨.statement, "", .yes, .no, "Commissioner - The Commissioner of Correction.", [], (.fact "Commissioner - The Commissioner of Correction."), .nonoperative, 16917⟩,
  -- Commissioner's Designee - A department manager who is authorized by the Commissioner to render final decisions for the Commissioner as the Commissioner's Designee.
  ⟨.statement, "", .yes, .no, "Commissioner's Designee - A department manager who is authorized by the Commissioner to render final decisions for the Commissioner as the Commissioner's Designee.", [], (.fact "Commissioner's Designee - A department manager who is authorized by the Commissioner to render final decisions for the Commissioner as the Commissioner's Designee."), .nonoperative, 16918⟩,
  -- Commissioner's Furlough Panel - A group comprised of at least three members of central office executive and administrative staff, appointed by the Commissioner, whose responsibility it is to make recommendations to the Commissioner concerning an initial furlough application of an inmate.
  ⟨.statement, "", .yes, .no, "Commissioner's Furlough Panel - A group comprised of at least three members of central office executive and administrative staff, appointed by the Commissioner, whose responsibility it is to make recommendations to the Commissioner concerning an initial furlough application of an inmate.", [], (.fact "Commissioner's Furlough Panel - A group comprised of at least three members of central office executive and administrative staff, appointed by the Commissioner, whose responsibility it is to make recommendations to the Commissioner concerning an initial furlough application of an inmate."), .nonoperative, 16919⟩,
  -- Furlough - An extension of the limits of the place of confinement for an inmate committed to the Department of Correction by authorizing the inmate under the prescribed conditions contained within 103 CMR 463.00 to be away from a correctional facility but within the Commonwealth for a specified period of time.
  ⟨.statement, "", .yes, .no, "Furlough - An extension of the limits of the place of confinement for an inmate committed to the Department of Correction by authorizing the inmate under the prescribed conditions contained within 103 CMR 463.00 to be away from a correctional facility but within the Commonwealth for a specified period of time.", [], (.fact "Furlough - An extension of the limits of the place of confinement for an inmate committed to the Department of Correction by authorizing the inmate under the prescribed conditions contained within 103 CMR 463.00 to be away from a correctional facility but within the Commonwealth for a specified period of time."), .nonoperative, 16920⟩,
  -- Furlough Coordinator - An institution employee selected by the Superintendent who is responsible for the general coordination and administration of furlough procedures at that institution.
  ⟨.statement, "", .yes, .no, "Furlough Coordinator - An institution employee selected by the Superintendent who is responsible for the general coordination and administration of furlough procedures at that institution.", [], (.fact "Furlough Coordinator - An institution employee selected by the Superintendent who is responsible for the general coordination and administration of furlough procedures at that institution."), .nonoperative, 16921⟩,
  -- Furlough Day - A furlough day shall consist of 24 hours or 48 half hour periods.
  ⟨.construction, "Furlough Day - A furlough day", .yes, .no, "consist of 24 hours or 48 half hour periods", [], (.fact "consist of 24 hours or 48 half hour periods"), .review, 16922⟩,
  -- Furlough Itinerary - A chronological record of an inmate's whereabouts while on furlough, to include names, addresses, dates, times and phone numbers.
  ⟨.inclusion, "Furlough Itinerary - A chronological record of an inmate's whereabouts while on furlough, to", .yes, .no, "names, addresses, dates, times and phone numbers", [], (.fact "names, addresses, dates, times and phone numbers"), .review, 16923⟩,
  -- Furlough Progress Report - A report generated by a correction counselor prior to each subsequent furlough and presented to the Furlough Panel, to include current information concerning the inmate's progress in the furlough program, other program participation and conduct.
  ⟨.inclusion, "Furlough Progress Report - A report generated by a correction counselor prior to each subsequent furlough and presented to the Furlough Panel, to", .yes, .no, "current information concerning the inmate's progress in the furlough program, other program participation and conduct", [], (.fact "current information concerning the inmate's progress in the furlough program, other program participation and conduct"), .review, 16924⟩,
  -- Furlough Year - The year commencing from the date of final approval of an initial furlough by the Commissioner or by the Commissioner's designee and ending12 months later.
  ⟨.statement, "", .yes, .no, "Furlough Year - The year commencing from the date of final approval of an initial furlough by the Commissioner or by the Commissioner's designee and ending12 months later.", [], (.fact "Furlough Year - The year commencing from the date of final approval of an initial furlough by the Commissioner or by the Commissioner's designee and ending12 months later."), .nonoperative, 16925⟩,
  -- Eachadditionalfurlough year shall be on the anniversary date of the final approval of the initial furlough.
  ⟨.duty, "Eachadditionalfurlough year", .yes, .no, "be on the anniversary date of the final approval of the initial furlough", [], (.fact "be on the anniversary date of the final approval of the initial furlough"), .review, 16926⟩,
  -- Furlough Panel - A committee comprised of no less than three and no more than five institution employees recommended by the Superintendent and approved by the Commissioner or his designee, whose responsibility is to review and make recommendations to the Superintendent regarding inmate furlough requests.
  ⟨.statement, "", .yes, .no, "Furlough Panel - A committee comprised of no less than three and no more than five institution employees recommended by the Superintendent and approved by the Commissioner or his designee, whose responsibility is to review and make recommendations to the Superintendent regarding inmate furlough requests.", [], (.fact "Furlough Panel - A committee comprised of no less than three and no more than five institution employees recommended by the Superintendent and approved by the Commissioner or his designee, whose responsibility is to review and make recommendations to the Superintendent regarding inmate furlough requests."), .nonoperative, 16927⟩,
  -- Relative - The inmate's father, mother, child, brother, sister, husband or wife and a grandparent, uncle, aunt, or foster parent who acted as a parent in rearing the inmate provided sucha relationship can be verified through available documentation.
  ⟨.statement, "", .yes, .no, "Relative - The inmate's father, mother, child, brother, sister, husband or wife and a grandparent, uncle, aunt, or foster parent who acted as a parent in rearing the inmate provided sucha relationship can be verified through available documentation.", [], (.fact "Relative - The inmate's father, mother, child, brother, sister, husband or wife and a grandparent, uncle, aunt, or foster parent who acted as a parent in rearing the inmate provided sucha relationship can be verified through available documentation."), .nonoperative, 16928⟩,
  -- Summary/Key Issues Form - A face sheet identifying the key issues used in making a decision regarding an inmate's classification or furlough status.
  ⟨.statement, "", .yes, .no, "Summary/Key Issues Form - A face sheet identifying the key issues used in making a decision regarding an inmate's classification or furlough status.", [], (.fact "Summary/Key Issues Form - A face sheet identifying the key issues used in making a decision regarding an inmate's classification or furlough status."), .nonoperative, 16929⟩,
  -- Superintendent - A Superintendent of a state correctional facility, a director of a contract facility or the chief administrative officer of a county correctional facility.
  ⟨.statement, "", .yes, .no, "Superintendent - A Superintendent of a state correctional facility, a director of a contract facility or the chief administrative officer of a county correctional facility.", [], (.fact "Superintendent - A Superintendent of a state correctional facility, a director of a contract facility or the chief administrative officer of a county correctional facility."), .nonoperative, 16930⟩
]
def art991 : Article := ⟨991,"103 CMR 463.06",art991p0⟩

-- 103 CMR 463.07 https://www.mass.gov/regulations/103-CMR-46300-furloughs
def art992p0 : Array Rule := #[
  -- (1) An inmate shall be eligible to be considered for a furlough under the following conditions:
  ⟨.duty, "An inmate", .yes, .no, "be eligible to be considered for a furlough under the following conditions", [], (.fact "be eligible to be considered for a furlough under the following conditions"), .review, 16931⟩,
  -- (a) An inmate serving a life sentence for murder in the second degree shall be required to serve 12 years from the effective date of sentence.
  ⟨.duty, "An inmate serving a life sentence for murder in the second degree", .yes, .no, "be required to serve 12 years from the effective date of sentence", [], (.fact "be required to serve 12 years from the effective date of sentence"), .review, 16932⟩,
  -- (b) Except for inmates serving a life sentence for murder in the first degree for whom furloughs are not allowed, all other inmates shall be required to have served at least 50% of the time between their effective date of sentence and their parole eligibility date or earliest release or discharge date, whichever is less, and shall be within three years of their parole eligibility date or earliest release or discharge date, whichever is less, before being eligible for an initial furlough.
  ⟨.duty, "all other inmates", .yes, (.fact "Except for inmates serving a life sentence for murder in the first degree for whom furloughs are not allowed"), "be required to have served at least 50% of the time between their effective date of sentence and their parole eligibility date or earliest release or discharge date, whichever is less, and shall be within three years of their parole eligibility date or earliest release or discharge date, whichever is less, before being eligible for an initial furlough", [⟨"within three years",.le,3,1,"year"⟩], (.both (.fact "be required to have served at least 50% of the time between their effective date of sentence and their parole eligibility date or earliest release or discharge date, whichever is less,") (.fact "be within three years of their parole eligibility date or earliest release or discharge date, whichever is less, before being eligible for an initial furlough")), .review, 16933⟩,
  -- The eligibility requirement of 103 CMR463.07 shallnot preclude from furlough participation those inmates not yet within three years of their parole eligibility date or earliest release or discharge date, whichever is less, who are furlough certified prior the effective date of 103 CMR 463.00.
  ⟨.statement, "", .yes, .no, "The eligibility requirement of 103 CMR463.07 shallnot preclude from furlough participation those inmates not yet within three years of their parole eligibility date or earliest release or discharge date, whichever is less, who are furlough certified prior the effective date of 103 CMR 463.00.", [], (.fact "The eligibility requirement of 103 CMR463.07 shallnot preclude from furlough participation those inmates not yet within three years of their parole eligibility date or earliest release or discharge date, whichever is less, who are furlough certified prior the effective date of 103 CMR 463.00."), .nonoperative, 16934⟩,
  -- Any inmate not within three years of his/her parole eligibility date or earliest release or discharge date, whichever is less, and certified prior to the effective date of 103 CMR 463.00, and who is terminated from the furlough program for any reason subsequent to the effective date of 103 CMR 463.00 shall thereafter be subject to the eligibility requirements of 103 CMR 463.07.
  ⟨.duty, "Any inmate not within three years of his/her parole eligibility date or earliest release or discharge date, whichever is less, and certified prior to the effective date of 103 CMR 463.00, and", (.both (.fact "subject to the eligibility requirements of 103 CMR 463.07") (.fact "who is terminated from the furlough program for any reason subsequent to the effective date of 103 CMR 463.00")), .no, "thereafter be", [], (.fact "thereafter be"), .review, 16935⟩,
  -- (c) An inmate shall be considered eligible for an initial furlough provided that he meets the criteria established in 103 CMR 463.07(1)(a) and (b);
  ⟨.construction, "An inmate", (.fact "provided that he meets the criteria established in 103 CMR 463.07(1)(a) and (b)"), .no, "be considered eligible for an initial furlough", [], (.fact "be considered eligible for an initial furlough"), .review, 16936⟩,
  -- and does not have a felony warrant or detainer pending, has been determined not to be a sexually dangerous person in accordance with M.G.L. c. 123A, is not serving a mandatory sentence restricting involvement in the furlough program, is not serving a sentence for murder 1st degree and has been deemed appropriate for participation in the furlough program in accordance with 103 CMR 420.00: Classification, and the respective institution classification procedures.
  ⟨.statement, "", .yes, .no, "and does not have a felony warrant or detainer pending, has been determined not to be a sexually dangerous person in accordance with M.G.L. c. 123A, is not serving a mandatory sentence restricting involvement in the furlough program, is not serving a sentence for murder 1st degree and has been deemed appropriate for participation in the furlough program in accordance with 103 CMR 420.00: Classification, and the respective institution classification procedures.", [], (.fact "and does not have a felony warrant or detainer pending, has been determined not to be a sexually dangerous person in accordance with M.G.L. c. 123A, is not serving a mandatory sentence restricting involvement in the furlough program, is not serving a sentence for murder 1st degree and has been deemed appropriate for participation in the furlough program in accordance with 103 CMR 420.00: Classification, and the respective institution classification procedures."), .nonoperative, 16937⟩,
  -- (d) The decision to recommend or approve the inmate for a furlough shall be based upon the inmate's ability to conduct himself responsibly while in the community;
  ⟨.duty, "The decision to recommend or approve the inmate for a furlough", (.fact "upon the inmate's ability to conduct himself responsibly while in the community"), .no, "be based", [], (.fact "be based"), .review, 16938⟩,
  -- past and present conduct inthe correctionalsystem;past history of release on furlough, probation, parole or bail;
  ⟨.statement, "", .yes, .no, "past and present conduct inthe correctionalsystem;past history of release on furlough, probation, parole or bail;", [], (.fact "past and present conduct inthe correctionalsystem;past history of release on furlough, probation, parole or bail;"), .nonoperative, 16939⟩,
  -- involvement in institution programs or rehabilitative activities;
  ⟨.statement, "", .yes, .no, "involvement in institution programs or rehabilitative activities;", [], (.fact "involvement in institution programs or rehabilitative activities;"), .nonoperative, 16940⟩,
  -- historyof violent behavior; offense;
  ⟨.statement, "", .yes, .no, "historyof violent behavior; offense;", [], (.fact "historyof violent behavior; offense;"), .nonoperative, 16941⟩,
  -- and absence of any pending legal issues.
  ⟨.statement, "", .yes, .no, "and absence of any pending legal issues.", [], (.fact "and absence of any pending legal issues."), .nonoperative, 16942⟩,
  -- (2) An inmate shall be authorized to receive a furlough for the following purposes only:
  ⟨.duty, "An inmate", .yes, .no, "be authorized to receive a furlough for the following purposes only", [], (.fact "be authorized to receive a furlough for the following purposes only"), .review, 16943⟩,
  -- (a) to attend the funeral of a relative;
  ⟨.statement, "", .yes, .no, "(a) to attend the funeral of a relative;", [], (.fact "(a) to attend the funeral of a relative;"), .nonoperative, 16944⟩,
  -- (b) to visit a critically ill relative;
  ⟨.statement, "", .yes, .no, "(b) to visit a critically ill relative;", [], (.fact "(b) to visit a critically ill relative;"), .nonoperative, 16945⟩,
  -- (c) to obtain medical, psychiatric, psychological or other social services when adequate services are not available at the facility and cannot be obtained by temporaryplacement ina hospitalunder M.G.L. c. 127, §§ 117, 117A and 118.
  ⟨.ban, "to obtain medical, psychiatric, psychological or other social services", (.fact "when adequate services are not available at the facility and"), .no, "be obtained by temporaryplacement ina hospitalunder M.G.L. c. 127, §§ 117, 117A and 118", [], (.fact "be obtained by temporaryplacement ina hospitalunder M.G.L. c. 127, §§ 117, 117A and 118"), .review, 16946⟩,
  -- (d) to contact prospective employers.
  ⟨.statement, "", .yes, .no, "(d) to contact prospective employers.", [], (.fact "(d) to contact prospective employers."), .nonoperative, 16947⟩,
  -- (e) to secure a suitable residence for use upon release on parole or discharge.
  ⟨.statement, "", .yes, .no, "(e) to secure a suitable residence for use upon release on parole or discharge.", [], (.fact "(e) to secure a suitable residence for use upon release on parole or discharge."), .nonoperative, 16948⟩,
  -- (f) for any other reason consistent with the reintegration of a committed offender into the community.
  ⟨.statement, "", .yes, .no, "(f) for any other reason consistent with the reintegration of a committed offender into the community.", [], (.fact "(f) for any other reason consistent with the reintegration of a committed offender into the community."), .nonoperative, 16949⟩
]
def art992 : Article := ⟨992,"103 CMR 463.07",art992p0⟩

-- 103 CMR 463.08 https://www.mass.gov/regulations/103-CMR-46300-furloughs
def art993p0 : Array Rule := #[
  -- (1) An inmate of any state correctional facility shall be eligible for 14 furlough days (336 hours) during his furlough year.
  ⟨.duty, "An inmate of any state correctional facility", .yes, .no, "be eligible for 14 furlough days (336 hours) during his furlough year", [], (.fact "be eligible for 14 furlough days (336 hours) during his furlough year"), .review, 16950⟩,
  -- (2) An inmate shall not be eligible to receive more than seven furlough days in the first half of a furlough year except for inmates participating in pre-release programs who may be so eligible.
  ⟨.ban, "An inmate", .yes, (.fact "except for inmates participating in pre-release programs who may be so eligible"), "be eligible to receive more than seven furlough days in the first half of a furlough year", [], (.fact "be eligible to receive more than seven furlough days in the first half of a furlough year"), .review, 16951⟩,
  -- (3) Furlough days or any part remaining at the end of the first half of the furlough year may be carried from the first half of a furlough year to the next, but no furlough days may be carried from one furlough year to the next furlough year.
  ⟨.permission, "Furlough days or any part remaining at the end of the first half of the furlough year", .yes, .no, "be carried from the first half of a furlough year to the next, but no furlough days may be carried from one furlough year to the next furlough year", [], (.fact "be carried from the first half of a furlough year to the next, but no furlough days may be carried from one furlough year to the next furlough year"), .review, 16952⟩,
  -- (4) Inmates returning early from a furlough shall be credited for such early return in full unused half hour periods of time.
  ⟨.duty, "Inmates returning early from a furlough", .yes, .no, "be credited for such early return in full unused half hour periods of time", [], (.fact "be credited for such early return in full unused half hour periods of time"), .review, 16953⟩,
  -- Inmates returning late from a furlough shall have time deducted for such late return in half hour periods of time.
  ⟨.duty, "Inmates returning late from a furlough", .yes, .no, "have time deducted for such late return in half hour periods of time", [], (.fact "have time deducted for such late return in half hour periods of time"), .draft, 16954⟩,
  -- (5) An inmate's furlough year will begin either from the date of the inmate's emergency furlough, emergency escorted furlough, or the date of the inmate's initial furlough, taken during the current commitment.
  ⟨.procedure, "An inmate's furlough year", .yes, .no, "begin either from the date of the inmate's emergency furlough, emergency escorted furlough, or the date of the inmate's initial furlough, taken during the current commitment", [], (.fact "begin either from the date of the inmate's emergency furlough, emergency escorted furlough, or the date of the inmate's initial furlough, taken during the current commitment"), .review, 16955⟩,
  -- (6) Should an inmate on positive furlough status lose that status due to a classification decision or disciplinary sanction, the effective date of the furlough year will not be affected if he is reinstated to positive furlough status.
  ⟨.procedure, "", (.fact "if he is reinstated to positive furlough status"), .no, "an inmate on positive furlough status lose that status due to a classification decision or disciplinary sanction, the effective date of the furlough year will not be affected", [], (.fact "an inmate on positive furlough status lose that status due to a classification decision or disciplinary sanction, the effective date of the furlough year will not be affected"), .review, 16956⟩,
  -- (7) The Superintendent and/or designee may restrict the length and frequency of furloughs.
  ⟨.permission, "The Superintendent and/or designee", .yes, .no, "restrict the length and frequency of furloughs", [], (.fact "restrict the length and frequency of furloughs"), .review, 16957⟩,
  -- (8) Each inmate will leave 12 furlough hours unused until the last two weeks of his furloughhalfyear for the purpose of ensuring ample available time in case of the need for an emergency furlough.
  ⟨.procedure, "Each inmate", .yes, .no, "leave 12 furlough hours unused until the last two weeks of his furloughhalfyear for the purpose of ensuring ample available time in case of the need for an emergency furlough", [], (.fact "leave 12 furlough hours unused until the last two weeks of his furloughhalfyear for the purpose of ensuring ample available time in case of the need for an emergency furlough"), .review, 16958⟩
]
def art993 : Article := ⟨993,"103 CMR 463.08",art993p0⟩

-- 103 CMR 463.09 https://www.mass.gov/regulations/103-CMR-46300-furloughs
def art994p0 : Array Rule := #[
  -- (1) Each inmate participating in the furlough program shall have a furlough sponsor.
  ⟨.duty, "Each inmate participating in the furlough program", .yes, .no, "have a furlough sponsor", [], (.fact "have a furlough sponsor"), .draft, 16959⟩,
  -- The furlough sponsor must be 18 years of age or older and be approved to act as a sponsor by the institution furlough committee and institution Superintendent.
  ⟨.duty, "The furlough sponsor", .yes, .no, "be 18 years of age or older and be approved to act as a sponsor by the institution furlough committee and institution Superintendent", [], (.fact "be 18 years of age or older and be approved to act as a sponsor by the institution furlough committee and institution Superintendent"), .review, 16960⟩,
  -- In addition, the furlough sponsor shall not be an employee of the Department of Correction or currently on parole.
  ⟨.construction, "In addition, the furlough sponsor", .yes, .no, "be an employee of the Department of Correction or currently on parole", [], (.fact "be an employee of the Department of Correction or currently on parole"), .review, 16961⟩,
  -- (2) Furlough sponsors shall be required to remain with the inmate at all times for the duration of the furlough.
  ⟨.duty, "Furlough sponsors", .yes, .no, "be required to remain with the inmate at all times for the duration of the furlough", [], (.fact "be required to remain with the inmate at all times for the duration of the furlough"), .review, 16962⟩,
  -- The sponsor shallalso be required to provide reliable transportation for the inmate and remain with the inmate during such transportation.
  ⟨.statement, "", .yes, .no, "The sponsor shallalso be required to provide reliable transportation for the inmate and remain with the inmate during such transportation.", [], (.fact "The sponsor shallalso be required to provide reliable transportation for the inmate and remain with the inmate during such transportation."), .nonoperative, 16963⟩,
  -- The sponsor shall also be required to provide the inmate with an address and a telephone number.
  ⟨.duty, "The sponsor", .yes, .no, "also be required to provide the inmate with an address and a telephone number", [], (.fact "also be required to provide the inmate with an address and a telephone number"), .review, 16964⟩,
  -- (3) A proposed sponsor must arrange an appointment with the institution furlough investigator for the purpose of conducting a sponsor interview.
  ⟨.duty, "A proposed sponsor", .yes, .no, "arrange an appointment with the institution furlough investigator for the purpose of conducting a sponsor interview", [], (.fact "arrange an appointment with the institution furlough investigator for the purpose of conducting a sponsor interview"), .draft, 16965⟩,
  -- During the interview the proposed sponsor shall receive an orientation of rules and regulations of thefurloughprogramandthelegal responsibilities of a sponsor.
  ⟨.duty, "During the interview the proposed sponsor", .yes, .no, "receive an orientation of rules and regulations of thefurloughprogramandthelegal responsibilities of a sponsor", [], (.fact "receive an orientation of rules and regulations of thefurloughprogramandthelegal responsibilities of a sponsor"), .review, 16966⟩,
  -- Each proposed sponsor shall also complete the following:
  ⟨.duty, "Each proposed sponsor", .yes, .no, "also complete the following", [], (.fact "also complete the following"), .review, 16967⟩,
  -- (a) Background Information Request and Waiver Form;
  ⟨.statement, "", .yes, .no, "(a) Background Information Request and Waiver Form;", [], (.fact "(a) Background Information Request and Waiver Form;"), .nonoperative, 16968⟩,
  -- (b) Furlough Sponsorship Agreement Form;
  ⟨.statement, "", .yes, .no, "(b) Furlough Sponsorship Agreement Form;", [], (.fact "(b) Furlough Sponsorship Agreement Form;"), .nonoperative, 16969⟩,
  -- (c) Furlough Sponsor Interview Form.
  ⟨.statement, "", .yes, .no, "(c) Furlough Sponsor Interview Form.", [], (.fact "(c) Furlough Sponsor Interview Form."), .nonoperative, 16970⟩,
  -- (4) The chief of police in the city/town where the proposed sponsor resides shall be interviewed by an institution furlough investigator.
  ⟨.duty, "The chief of police in the city/town", (.fact "where the proposed sponsor resides"), .no, "be interviewed by an institution furlough investigator", [], (.fact "be interviewed by an institution furlough investigator"), .review, 16971⟩,
  -- (5) The proposed sponsor of an inmate serving a sentence of murder in the second degree, manslaughter, a sex offense, an inmate with a violent history, an inmate the subject of a CORI A petition or an inmate with an escape history must be investigated to determine the proposed sponsor's appropriateness to act as a sponsor.
  ⟨.duty, "The proposed sponsor of an inmate serving a sentence of murder in the second degree, manslaughter, a sex offense, an inmate with a violent history, an inmate the subject of a CORI A petition or an inmate with an escape history", .yes, .no, "be investigated to determine the proposed sponsor's appropriateness to act as a sponsor", [], (.fact "be investigated to determine the proposed sponsor's appropriateness to act as a sponsor"), .review, 16972⟩,
  -- Said investigation shall be conducted by an institution investigator approved by the Department's chief of investigations, and include, but not be limited to, a site investigation of the residence of the proposed sponsor, and if applicable an interview with CORI A petitioner(s).
  ⟨.duty, "Said investigation", (.fact "if applicable an interview with CORI A petitioner(s)"), .no, "be conducted by an institution investigator approved by the Department's chief of investigations, and include, but not be limited to, a site investigation of the residence of the proposed sponsor, and", [], (.fact "be conducted by an institution investigator approved by the Department's chief of investigations, and include, but not be limited to, a site investigation of the residence of the proposed sponsor, and"), .review, 16973⟩,
  -- The Superintendent of a correctional facility may order the investigation of any proposed sponsor as he deems necessary.
  ⟨.permission, "The Superintendent of a correctional facility", .yes, .no, "order the investigation of any proposed sponsor as he deems necessary", [], (.fact "order the investigation of any proposed sponsor as he deems necessary"), .draft, 16974⟩,
  -- (6) Proposed sponsors shall be interviewed by the institution furlough investigator prior to the inmate's initial furlough and shall be re-interviewed by a furlough investigator on a quarterly basis during the inmate's furlough year.
  ⟨.duty, "Proposed sponsors", .yes, .no, "be interviewed by the institution furlough investigator prior to the inmate's initial furlough and shall be re-interviewed by a furlough investigator on a quarterly basis during the inmate's furlough year", [], (.both (.fact "be interviewed by the institution furlough investigator prior to the inmate's initial furlough") (.fact "be re-interviewed by a furlough investigator on a quarterly basis during the inmate's furlough year")), .review, 16975⟩,
  -- (7) Uponthecompletion of all required interviews and sponsorship forms which include a Background InformationRequest and Waiver Form, a Furlough Sponsorship Agreement Form, a Sponsor Interview Form, a Police Chief interview, a home investigation report (if applicable), and a CORI A petitioner interview, if applicable, all forms and reports are to be forwarded to the Departments Investigations Unit.
  ⟨.inclusion, "Uponthecompletion of all required interviews and sponsorship forms", (.both (.fact "if applicable), and a CORI A petitioner interview, if applicable, all forms and reports are to be forwarded to the Departments Investigations Unit") (.fact "which")), .no, "a Background InformationRequest and Waiver Form, a Furlough Sponsorship Agreement Form, a Sponsor Interview Form, a Police Chief interview, a home investigation report (", [], (.fact "a Background InformationRequest and Waiver Form, a Furlough Sponsorship Agreement Form, a Sponsor Interview Form, a Police Chief interview, a home investigation report ("), .review, 16976⟩,
  -- Included in the package shall be a recent classification board report and a copy of the sponsor's telephone bill.
  ⟨.construction, "Included in the package", .yes, .no, "be a recent classification board report and a copy of the sponsor's telephone bill", [], (.fact "be a recent classification board report and a copy of the sponsor's telephone bill"), .review, 16977⟩,
  -- The chief of the investigation unit shallreviewthe package for completeness and act as a reviewing authority.
  ⟨.statement, "", .yes, .no, "The chief of the investigation unit shallreviewthe package for completeness and act as a reviewing authority.", [], (.fact "The chief of the investigation unit shallreviewthe package for completeness and act as a reviewing authority."), .nonoperative, 16978⟩,
  -- The chief of investigations shall return the package to the facility with comments and recommendations.
  ⟨.duty, "The chief of investigations", .yes, .no, "return the package to the facility with comments and recommendations", [], (.fact "return the package to the facility with comments and recommendations"), .review, 16979⟩,
  -- The sponsor package will be reviewed by the institution furlough panel, for a determination of approval or denial of the individual to act as a furlough sponsor.
  ⟨.procedure, "The sponsor package", .yes, .no, "be reviewed by the institution furlough panel, for a determination of approval or denial of the individual to act as a furlough sponsor", [], (.fact "be reviewed by the institution furlough panel, for a determination of approval or denial of the individual to act as a furlough sponsor"), .review, 16980⟩,
  -- The facility Superintendentwill render a final decision as to the appropriateness of the individual to act asafurlough sponsor.
  ⟨.statement, "", .yes, .no, "The facility Superintendentwill render a final decision as to the appropriateness of the individual to act asafurlough sponsor.", [], (.fact "The facility Superintendentwill render a final decision as to the appropriateness of the individual to act asafurlough sponsor."), .nonoperative, 16981⟩
]
def art994 : Article := ⟨994,"103 CMR 463.09",art994p0⟩

-- 103 CMR 463.10 https://www.mass.gov/regulations/103-CMR-46300-furloughs
def art995p0 : Array Rule := #[
  -- (1) Each facility Superintendent shall recommend to the Commissioner or his designee the appointment of certain institution employees as members of the institution furlough panel.
  ⟨.duty, "Each facility Superintendent", .yes, .no, "recommend to the Commissioner or his designee the appointment of certain institution employees as members of the institution furlough panel", [], (.fact "recommend to the Commissioner or his designee the appointment of certain institution employees as members of the institution furlough panel"), .review, 16982⟩,
  -- The Commissioner or his designee will approve or deny an individual as a member of the furlough panel.
  ⟨.procedure, "The Commissioner or his designee", .yes, .no, "approve or deny an individual as a member of the furlough panel", [], (.fact "approve or deny an individual as a member of the furlough panel"), .review, 16983⟩,
  -- (2) Each institution furlough panel shall consist of at least three, but not more than five, institution employees.
  ⟨.construction, "Each institution furlough panel", .yes, .no, "consist of at least three, but not more than five, institution employees", [], (.fact "consist of at least three, but not more than five, institution employees"), .review, 16984⟩,
  -- A deputy superintendent shall act as the chairperson;
  ⟨.duty, "A deputy superintendent", .yes, .no, "act as the chairperson", [], (.fact "act as the chairperson"), .review, 16985⟩,
  -- other members must include a correction counselor of supervisory rank, a correction officer, or in those facilities not staffed with correction officers, a correction counselor having care and custody responsibilities.
  ⟨.duty, "other members", .yes, .no, "include a correction counselor of supervisory rank, a correction officer, or in those facilities not staffed with correction officers, a correction counselor having care and custody responsibilities", [], (.fact "include a correction counselor of supervisory rank, a correction officer, or in those facilities not staffed with correction officers, a correction counselor having care and custody responsibilities"), .review, 16986⟩,
  -- (3) The duties and responsibilities of the institution furlough panel shall be the following:
  ⟨.construction, "The duties and responsibilities of the institution furlough panel", .yes, .no, "be the following", [], (.fact "be the following"), .review, 16987⟩,
  -- (a) to convene on a regular and continuing basis to consider the furlough applications of inmates;
  ⟨.statement, "", .yes, .no, "(a) to convene on a regular and continuing basis to consider the furlough applications of inmates;", [], (.fact "(a) to convene on a regular and continuing basis to consider the furlough applications of inmates;"), .nonoperative, 16988⟩,
  -- (b) to review each furlough application and all other related materials, including results of the sponsor investigation, completed sponsor forms, results of interviews, the most recent institution classification board report for completeness and accuracy;
  ⟨.statement, "", .yes, .no, "(b) to review each furlough application and all other related materials, including results of the sponsor investigation, completed sponsor forms, results of interviews, the most recent institution classification board report for completeness and accuracy;", [], (.fact "(b) to review each furlough application and all other related materials, including results of the sponsor investigation, completed sponsor forms, results of interviews, the most recent institution classification board report for completeness and accuracy;"), .nonoperative, 16989⟩,
  -- and to interview the inmate if deemed necessary and appropriate;
  ⟨.statement, "", .yes, .no, "and to interview the inmate if deemed necessary and appropriate;", [], (.fact "and to interview the inmate if deemed necessary and appropriate;"), .nonoperative, 16990⟩,
  -- (c) to recommend approval or denial of an individual's application to act as a furlough sponsor;
  ⟨.statement, "", .yes, .no, "(c) to recommend approval or denial of an individual's application to act as a furlough sponsor;", [], (.fact "(c) to recommend approval or denial of an individual's application to act as a furlough sponsor;"), .nonoperative, 16991⟩,
  -- (d) to defer a recommendation of a furlough application when such an application or any supporting material is incomplete or inaccurate, or there is action pending which may affect the recommendation of the panel;
  ⟨.permission, "to defer a recommendation of a furlough application or there is action pending", (.both (.fact "when such an application or any supporting material is incomplete or inaccurate") (.fact "which")), .no, "affect the recommendation of the panel", [], (.fact "affect the recommendation of the panel"), .review, 16992⟩,
  -- (e) to record in writing on the furlough authorization sheet, the votes and signatures of individual board members and any recommendation, with reasons, for approval, denial, modification or deferral of a furlough.
  ⟨.statement, "", .yes, .no, "(e) to record in writing on the furlough authorization sheet, the votes and signatures of individual board members and any recommendation, with reasons, for approval, denial, modification or deferral of a furlough.", [], (.fact "(e) to record in writing on the furlough authorization sheet, the votes and signatures of individual board members and any recommendation, with reasons, for approval, denial, modification or deferral of a furlough."), .nonoperative, 16993⟩
]
def art995 : Article := ⟨995,"103 CMR 463.10",art995p0⟩

-- 103 CMR 463.11 https://www.mass.gov/regulations/103-CMR-46300-furloughs
def art996p0 : Array Rule := #[
  -- (1) Whenever an inmate indicates to the furlough coordinator, or other staff are notified that an emergency exists and said emergency satisfies a purpose outlined in 103 CMR 463.07(2), the inmate may be granted an emergency furlough, or an emergency furlough under escort, provided said emergency is verified by the designated staff member.
  ⟨.permission, "or other staff are notified", (.both (.fact "Whenever an inmate indicates to the furlough coordinator") (.fact "that an emergency exists and said emergency satisfies a purpose outlined in 103 CMR 463.07(2), the inmate")), .no, "be granted an emergency furlough, or an emergency furlough under escort, provided said emergency is verified by the designated staff member", [], (.fact "be granted an emergency furlough, or an emergency furlough under escort, provided said emergency is verified by the designated staff member"), .review, 16994⟩,
  -- (2) Upon verification that an emergency exists, the designated staff member shall complete a furlough authorization sheet and instruct the inmate tocomplete afurloughapplicationlisting the specific itinerary.
  ⟨.duty, "the designated staff member", (.fact "Upon verification that an emergency exists"), .no, "complete a furlough authorization sheet and instruct the inmate tocomplete afurloughapplicationlisting the specific itinerary", [], (.fact "complete a furlough authorization sheet and instruct the inmate tocomplete afurloughapplicationlisting the specific itinerary"), .review, 16995⟩,
  -- The designated institution staff member shall verify all locations listed on the itinerary.
  ⟨.duty, "The designated institution staff member", .yes, .no, "verify all locations listed on the itinerary", [], (.fact "verify all locations listed on the itinerary"), .draft, 16996⟩,
  -- The institution superintendent shallreviewthe request for an emergency furlough including the applicationand itinerary, and approve, modify or deny the request and determine the conditions for the furlough.
  ⟨.statement, "", .yes, .no, "The institution superintendent shallreviewthe request for an emergency furlough including the applicationand itinerary, and approve, modify or deny the request and determine the conditions for the furlough.", [], (.fact "The institution superintendent shallreviewthe request for an emergency furlough including the applicationand itinerary, and approve, modify or deny the request and determine the conditions for the furlough."), .nonoperative, 16997⟩,
  -- The institution furlough coordinator shall submit the request for emergency furlough with conditions to the Central Furlough Unit for approval by the Commissioner or his designee.
  ⟨.duty, "The institution furlough coordinator", .yes, .no, "submit the request for emergency furlough with conditions to the Central Furlough Unit for approval by the Commissioner or his designee", [], (.fact "submit the request for emergency furlough with conditions to the Central Furlough Unit for approval by the Commissioner or his designee"), .review, 16998⟩,
  -- The designated staff member must forward the furlough authorization sheet to the Central Furlough Unit within one week for signature by the Commissioner or his designee.
  ⟨.duty, "The designated staff member", .yes, .no, "forward the furlough authorization sheet to the Central Furlough Unit within one week for signature by the Commissioner or his designee", [⟨"within one week",.le,1,1,"week"⟩], (.fact "forward the furlough authorization sheet to the Central Furlough Unit within one week for signature by the Commissioner or his designee"), .review, 16999⟩,
  -- (3) The conditions for approval of the emergency furlough must be consistent with the security designation of the institution.
  ⟨.duty, "The conditions for approval of the emergency furlough", .yes, .no, "be consistent with the security designation of the institution", [], (.fact "be consistent with the security designation of the institution"), .review, 17000⟩,
  -- An inmate currently on positive furlough status may be released on an emergency furlough without escort, provided the requirements in 103 CMR 463.11(1) and (2) have been satisfied.
  ⟨.permission, "An inmate currently on positive furlough status", .yes, .no, "be released on an emergency furlough without escort, provided the requirements in 103 CMR 463.11(1) and (2) have been satisfied", [], (.fact "be released on an emergency furlough without escort, provided the requirements in 103 CMR 463.11(1) and (2) have been satisfied"), .review, 17001⟩,
  -- However, the inmate must be accompanied by the sponsor approved in accordance with 103 CMR 463.09.
  ⟨.duty, "However, the inmate", .yes, .no, "be accompanied by the sponsor approved in accordance with 103 CMR 463.09", [], (.fact "be accompanied by the sponsor approved in accordance with 103 CMR 463.09"), .review, 17002⟩,
  -- An inmate not on positive furlough status must be accompanied by an escort, or escorts, to be determined in accordance with the securitydesignationofthe institution.
  ⟨.duty, "An inmate not on positive furlough status", .yes, .no, "be accompanied by an escort, or escorts, to be determined in accordance with the securitydesignationofthe institution", [], (.fact "be accompanied by an escort, or escorts, to be determined in accordance with the securitydesignationofthe institution"), .review, 17003⟩,
  -- In the case of an emergency furlough for an inmate from a medium or maximum security institution, the inmate must be escorted by at least two correction officers, one of whom holds a commission as a special state police officer.
  ⟨.duty, "the inmate", (.fact "In the case of an emergency furlough for an inmate from a medium or maximum security institution"), .no, "be escorted by at least two correction officers, one of whom holds a commission as a special state police officer", [], (.fact "be escorted by at least two correction officers, one of whom holds a commission as a special state police officer"), .review, 17004⟩,
  -- In all cases, transportation procedures shall be adhered to at alltimesinaccordancewith 103 CMR 503.00: Inmate Transportation.
  ⟨.duty, "In all cases, transportation procedures", .yes, .no, "be adhered to at alltimesinaccordancewith 103 CMR 503.00: Inmate Transportation", [], (.fact "be adhered to at alltimesinaccordancewith 103 CMR 503.00: Inmate Transportation"), .review, 17005⟩,
  -- The institution superintendent reserves the right to increase the security coverage as he deems necessary.
  ⟨.statement, "", .yes, .no, "The institution superintendent reserves the right to increase the security coverage as he deems necessary.", [], (.fact "The institution superintendent reserves the right to increase the security coverage as he deems necessary."), .nonoperative, 17006⟩,
  -- (4) Following approval by the Commissioner or his designee, the institution furlough coordinator shall be responsible for making telephone notification of the impending emergency furlough in accordance with 103 CMR 463.14(1) and (2).
  ⟨.duty, "Following approval by the Commissioner or his designee, the institution furlough coordinator", .yes, .no, "be responsible for making telephone notification of the impending emergency furlough in accordance with 103 CMR 463.14(1) and (2)", [], (.fact "be responsible for making telephone notification of the impending emergency furlough in accordance with 103 CMR 463.14(1) and (2)"), .review, 17007⟩,
  -- Said notification shall immediately be followed by a written notification.
  ⟨.duty, "Said notification", .yes, .no, "immediately be followed by a written notification", [], (.fact "immediately be followed by a written notification"), .draft, 17008⟩
]
def art996 : Article := ⟨996,"103 CMR 463.11",art996p0⟩

-- 103 CMR 463.12 https://www.mass.gov/regulations/103-CMR-46300-furloughs
def art997p0 : Array Rule := #[
  -- (1) An inmate shall not be considered for an initial furlough unless he has met the eligibility and suitability requirements set forth in 103 CMR 463.07.
  ⟨.construction, "An inmate", .yes, (.fact "unless he has met the eligibility and suitability requirements set forth in 103 CMR 463.07"), "be considered for an initial furlough", [], (.fact "be considered for an initial furlough"), .review, 17009⟩,
  -- (2) Each institution shall develop procedural requirements clearly stating when an inmate may apply for an initial furlough following the inmate's transfer or admission to that facility.
  ⟨.duty, "Each institution", (.fact "when an inmate may apply for an initial furlough following the inmate's transfer or admission to that facility"), .no, "develop procedural requirements clearly stating", [], (.fact "develop procedural requirements clearly stating"), .review, 17010⟩,
  -- Such requirements must be consistent with the eligibility criteria established in 103 CMR 463.07 and the security designation of that institution.
  ⟨.duty, "Such requirements", .yes, .no, "be consistent with the eligibility criteria established in 103 CMR 463.07 and the security designation of that institution", [], (.fact "be consistent with the eligibility criteria established in 103 CMR 463.07 and the security designation of that institution"), .review, 17011⟩,
  -- (3) The process of considering an inmate for an initial furlough shall be as follows:
  ⟨.duty, "The process of considering an inmate for an initial furlough", .yes, .no, "be as follows", [], (.fact "be as follows"), .review, 17012⟩,
  -- (a) the institution furlough coordinator shall receive the inmate's application for a furlough.
  ⟨.duty, "the institution furlough coordinator", .yes, .no, "receive the inmate's application for a furlough", [], (.fact "receive the inmate's application for a furlough"), .draft, 17013⟩,
  -- The institution furlough coordinator shall verify that the inmate is eligible for participation in the furlough program consistent with 103 CMR 463.07.
  ⟨.duty, "The institution furlough coordinator", .yes, .no, "verify that the inmate is eligible for participation in the furlough program consistent with 103 CMR 463.07", [], (.fact "verify that the inmate is eligible for participation in the furlough program consistent with 103 CMR 463.07"), .review, 17014⟩,
  -- The institution furlough coordinator shall verify that the inmate's furlough sponsor has been approved in accordance with 103 CMR 463.09;
  ⟨.duty, "The institution furlough coordinator", .yes, .no, "verify that the inmate's furlough sponsor has been approved in accordance with 103 CMR 463.09", [], (.fact "verify that the inmate's furlough sponsor has been approved in accordance with 103 CMR 463.09"), .review, 17015⟩,
  -- (b) the inmate's furloughapplication, alongwith a furlough authorization sheet, sponsor approval forms, the most recent institution classification board report, and any other accompanying documentation, shall be presented to the institution furlough panel by the institution furlough coordinator for the panel's recommendation of approval or denial, or approval with certain conditions, to the institution superintendent.
  ⟨.duty, "the inmate's furloughapplication, alongwith a furlough authorization sheet, sponsor approval forms, the most recent institution classification board report, and any other accompanying documentation", .yes, .no, "be presented to the institution furlough panel by the institution furlough coordinator for the panel's recommendation of approval or denial, or approval with certain conditions, to the institution superintendent", [], (.fact "be presented to the institution furlough panel by the institution furlough coordinator for the panel's recommendation of approval or denial, or approval with certain conditions, to the institution superintendent"), .review, 17016⟩,
  -- (c) the institution superintendent shall review the recommendation of the institution furlough panel, the furlough application, and other accompanying documentation as outlined in 103 CMR 463.12(3)(b) and make a decision of approval, denial, or approval with certain conditions.
  ⟨.duty, "the institution superintendent", .yes, .no, "review the recommendation of the institution furlough panel, the furlough application, and other accompanying documentation as outlined in 103 CMR 463.12(3)(b) and make a decision of approval, denial, or approval with certain conditions", [], (.fact "review the recommendation of the institution furlough panel, the furlough application, and other accompanying documentation as outlined in 103 CMR 463.12(3)(b) and make a decision of approval, denial, or approval with certain conditions"), .review, 17017⟩,
  -- The institution furlough coordinator shall forward the Superintendent's decision to the Central Furlough Unit.
  ⟨.duty, "The institution furlough coordinator", .yes, .no, "forward the Superintendent's decision to the Central Furlough Unit", [], (.fact "forward the Superintendent's decision to the Central Furlough Unit"), .draft, 17018⟩,
  -- (d) the Central Furlough Unit shall review the furlough package for completeness and accuracy.
  ⟨.duty, "the Central Furlough Unit", .yes, .no, "review the furlough package for completeness and accuracy", [], (.fact "review the furlough package for completeness and accuracy"), .review, 17019⟩,
  -- The Central Furlough Unit shall present the inmate's furlough application and accompanying documentation to the Commissioner's furlough panel.
  ⟨.duty, "The Central Furlough Unit", .yes, .no, "present the inmate's furlough application and accompanying documentation to the Commissioner's furlough panel", [], (.fact "present the inmate's furlough application and accompanying documentation to the Commissioner's furlough panel"), .review, 17020⟩,
  -- The Commissioner's furlough panel shall review the inmate's applicationand make a recommendation to the Commissioner of approval or denial, or approval with certain condition.
  ⟨.duty, "The Commissioner's furlough panel", .yes, .no, "review the inmate's applicationand make a recommendation to the Commissioner of approval or denial, or approval with certain condition", [], (.fact "review the inmate's applicationand make a recommendation to the Commissioner of approval or denial, or approval with certain condition"), .review, 17021⟩,
  -- (e) The Commissioner, or his designee, shall review the recommendation of the Commissioner's furlough panel and make the final decision as to the approval or denial of the inmate's application for an initial furlough.
  ⟨.duty, "The Commissioner, or his designee", .yes, .no, "review the recommendation of the Commissioner's furlough panel and make the final decision as to the approval or denial of the inmate's application for an initial furlough", [], (.fact "review the recommendation of the Commissioner's furlough panel and make the final decision as to the approval or denial of the inmate's application for an initial furlough"), .review, 17022⟩
]
def art997 : Article := ⟨997,"103 CMR 463.12",art997p0⟩

-- 103 CMR 463.13 https://www.mass.gov/regulations/103-CMR-46300-furloughs
def art998p0 : Array Rule := #[
  -- (1) An inmate may submit an application for a subsequent furlough in accordance with prescribed institution procedures and following the successful completion of an initial furlough.
  ⟨.permission, "An inmate", .yes, .no, "submit an application for a subsequent furlough in accordance with prescribed institution procedures and following the successful completion of an initial furlough", [], (.fact "submit an application for a subsequent furlough in accordance with prescribed institution procedures and following the successful completion of an initial furlough"), .review, 17023⟩,
  -- (2) Upon completion of the inmate's furlough application, the institution furlough coordinator shall verify that the inmate has successfully completed an initial furlough and has submitted the application in accordance with 103 CMR 463.13.
  ⟨.duty, "the institution furlough coordinator", (.fact "Upon completion of the inmate's furlough application"), .no, "verify that the inmate has successfully completed an initial furlough and has submitted the application in accordance with 103 CMR 463.13", [], (.fact "verify that the inmate has successfully completed an initial furlough and has submitted the application in accordance with 103 CMR 463.13"), .review, 17024⟩,
  -- The institution furloughcoordinator shallalso determine ifany significant issues have developed that may affect the inmate's status within the furlough program or ability to complete a furlough.
  ⟨.permission, "The institution furloughcoordinator shallalso determine ifany significant issues have developed", (.fact "that"), .no, "affect the inmate's status within the furlough program or ability to complete a furlough", [], (.fact "affect the inmate's status within the furlough program or ability to complete a furlough"), .review, 17025⟩,
  -- The institution furlough coordinator shall submit the inmate's furlough application, authorization sheet and accompanying documentationto the institution furlough panel.
  ⟨.duty, "The institution furlough coordinator", .yes, .no, "submit the inmate's furlough application, authorization sheet and accompanying documentationto the institution furlough panel", [], (.fact "submit the inmate's furlough application, authorization sheet and accompanying documentationto the institution furlough panel"), .review, 17026⟩,
  -- The institution furlough coordinator shall also submit an updated furlough progress report to the institution furlough panel.
  ⟨.duty, "The institution furlough coordinator", .yes, .no, "also submit an updated furlough progress report to the institution furlough panel", [], (.fact "also submit an updated furlough progress report to the institution furlough panel"), .draft, 17027⟩,
  -- (3) The institution furlough panel shall review the inmate's furlough application and accompanying documentation, and make a recommendation to the institution superintendent of approval or denial, or approval with certain conditions.
  ⟨.duty, "The institution furlough panel", .yes, .no, "review the inmate's furlough application and accompanying documentation, and make a recommendation to the institution superintendent of approval or denial, or approval with certain conditions", [], (.fact "review the inmate's furlough application and accompanying documentation, and make a recommendation to the institution superintendent of approval or denial, or approval with certain conditions"), .review, 17028⟩,
  -- The institution's furlough panel shall take into consideration in its recommendation any significant issues that have developed since the inmate's last furlough.
  ⟨.duty, "The institution's furlough panel", .yes, .no, "take into consideration in its recommendation any significant issues that have developed since the inmate's last furlough", [], (.fact "take into consideration in its recommendation any significant issues that have developed since the inmate's last furlough"), .draft, 17029⟩,
  -- (4) The institution superintendent shall make the final decision as to approval or denial, or approval with certain conditions, of the inmate's furlough applications.
  ⟨.duty, "The institution superintendent", .yes, .no, "make the final decision as to approval or denial, or approval with certain conditions, of the inmate's furlough applications", [], (.fact "make the final decision as to approval or denial, or approval with certain conditions, of the inmate's furlough applications"), .review, 17030⟩
]
def art998 : Article := ⟨998,"103 CMR 463.13",art998p0⟩

-- 103 CMR 463.14 https://www.mass.gov/regulations/103-CMR-46300-furloughs
def art999p0 : Array Rule := #[
  -- (1) At least seven days prior to a release of an inmate on an approved furlough, the institution furlough coordinator shall make written notification to the below stated individual(s) or agencies of the intended release of the inmate on furlough:
  ⟨.duty, "the institution furlough coordinator", (.fact "At least seven days prior to a release of an inmate on an approved furlough"), .no, "make written notification to the below stated individual(s) or agencies of the intended release of the inmate on furlough", [⟨"At least seven days",.ge,7,1,"day"⟩], (.fact "make written notification to the below stated individual(s) or agencies of the intended release of the inmate on furlough"), .review, 17031⟩,
  -- (a) the Chief of Police of each city/town identified as a destination on the inmate's itinerary;
  ⟨.statement, "", .yes, .no, "(a) the Chief of Police of each city/town identified as a destination on the inmate's itinerary;", [], (.fact "(a) the Chief of Police of each city/town identified as a destination on the inmate's itinerary;"), .nonoperative, 17032⟩,
  -- (b) the Department of Public Safety, 1010 Commonwealth Avenue, Boston, Massachusetts;
  ⟨.statement, "", .yes, .no, "(b) the Department of Public Safety, 1010 Commonwealth Avenue, Boston, Massachusetts;", [], (.fact "(b) the Department of Public Safety, 1010 Commonwealth Avenue, Boston, Massachusetts;"), .nonoperative, 17033⟩,
  -- (c) the inmate's approved furlough sponsor;
  ⟨.statement, "", .yes, .no, "(c) the inmate's approved furlough sponsor;", [], (.fact "(c) the inmate's approved furlough sponsor;"), .nonoperative, 17034⟩,
  -- (d) a CORI A petitioner previously approved for such notification by the Criminal History Systems Board.
  ⟨.statement, "", .yes, .no, "(d) a CORI A petitioner previously approved for such notification by the Criminal History Systems Board.", [], (.fact "(d) a CORI A petitioner previously approved for such notification by the Criminal History Systems Board."), .nonoperative, 17035⟩,
  -- (2) At least seven days prior to a release of an inmate on an approved initial furlough, the institution furlough coordinator shall forward to the Chief of Police of the city/town where the approved furlough sponsor resides, a photograph of said inmate.
  ⟨.duty, "the institution furlough coordinator", (.both (.fact "At least seven days prior to a release of an inmate on an approved initial furlough") (.fact "where the approved furlough sponsor resides, a photograph of said inmate")), .no, "forward to the Chief of Police of the city/town", [⟨"At least seven days",.ge,7,1,"day"⟩], (.fact "forward to the Chief of Police of the city/town"), .review, 17036⟩,
  -- (3) In the case of an emergency furlough, emergency under escort, or in any other case where time does not permit, notification shall be made by telephone.
  ⟨.duty, "emergency under escort, or in any other case notification", (.both (.fact "In the case of an emergency furlough") (.fact "where time does not permit")), .no, "be made by telephone", [], (.fact "be made by telephone"), .review, 17037⟩,
  -- The institution furlough coordinator shall immediately forward written notifications to all agencies or individuals notified pursuant to 103 CMR 463.14(1).
  ⟨.duty, "The institution furlough coordinator", .yes, .no, "immediately forward written notifications to all agencies or individuals notified pursuant to 103 CMR 463.14(1)", [], (.fact "immediately forward written notifications to all agencies or individuals notified pursuant to 103 CMR 463.14(1)"), .review, 17038⟩
]
def art999 : Article := ⟨999,"103 CMR 463.14",art999p0⟩

-- 103 CMR 463.15 https://www.mass.gov/regulations/103-CMR-46300-furloughs
def art1000p0 : Array Rule := #[
  -- (1) Institution Furlough Coordinator: The duties and responsibilities of the institution furlough coordinator shall include:
  ⟨.inclusion, "Institution Furlough Coordinator: The duties and responsibilities of the institution furlough coordinator", .yes, .no, "(1) Institution Furlough Coordinator: The duties and responsibilities of the institution furlough coordinator shall include:", [], (.fact "(1) Institution Furlough Coordinator: The duties and responsibilities of the institution furlough coordinator shall include:"), .review, 17039⟩,
  -- (a) receiving and reviewing the furlough application of an inmate and preparing the furlough authorization sheet;
  ⟨.statement, "", .yes, .no, "(a) receiving and reviewing the furlough application of an inmate and preparing the furlough authorization sheet;", [], (.fact "(a) receiving and reviewing the furlough application of an inmate and preparing the furlough authorization sheet;"), .nonoperative, 17040⟩,
  -- (b) insuring that the inmate is eligible and suitable to apply for furloughs in accordance with 103 CMR 463.07 and prescribed institution procedures as required by 103 CMR 463.12(2);
  ⟨.right, "insuring", (.fact "that the inmate"), .no, "and suitable to apply for furloughs in accordance with 103 CMR 463.07 and prescribed institution procedures as required by 103 CMR 463.12(2)", [], (.fact "and suitable to apply for furloughs in accordance with 103 CMR 463.07 and prescribed institution procedures as required by 103 CMR 463.12(2)"), .review, 17041⟩,
  -- (c) participating in an institution orientation program for inmates and sponsors and informing them of the rules and regulations of the furlough program as established by 103 CMR 463.00;
  ⟨.statement, "", .yes, .no, "(c) participating in an institution orientation program for inmates and sponsors and informing them of the rules and regulations of the furlough program as established by 103 CMR 463.00;", [], (.fact "(c) participating in an institution orientation program for inmates and sponsors and informing them of the rules and regulations of the furlough program as established by 103 CMR 463.00;"), .nonoperative, 17042⟩,
  -- (d) working in conjunction with institution furlough investigators for the purpose of determining the suitability of proposed furlough sponsors;
  ⟨.purpose, "working in conjunction with institution furlough investigators for the", .yes, .no, "determining the suitability of proposed furlough sponsors", [], (.fact "determining the suitability of proposed furlough sponsors"), .review, 17043⟩,
  -- (e) receiving the most recent institution classification board report and reviewing the same to ensure that the inmate does not have pending legal issues and has received clearance as not a sexually dangerous person pursuant to M.G.L. c. 123A (if applicable);
  ⟨.statement, "", .yes, .no, "(e) receiving the most recent institution classification board report and reviewing the same to ensure that the inmate does not have pending legal issues and has received clearance as not a sexually dangerous person pursuant to M.G.L. c. 123A (if applicable);", [], (.fact "(e) receiving the most recent institution classification board report and reviewing the same to ensure that the inmate does not have pending legal issues and has received clearance as not a sexually dangerous person pursuant to M.G.L. c. 123A (if applicable);"), .nonoperative, 17044⟩,
  -- (f) requiring an inmate to sign a waiver granting his sponsor access to his CORI records, as defined in 103 CMR 153.00;
  ⟨.statement, "", .yes, .no, "(f) requiring an inmate to sign a waiver granting his sponsor access to his CORI records, as defined in 103 CMR 153.00;", [], (.fact "(f) requiring an inmate to sign a waiver granting his sponsor access to his CORI records, as defined in 103 CMR 153.00;"), .nonoperative, 17045⟩,
  -- (g) verifying the information contained on thefurloughapplicationincludingsponsor, transportation arrangements, medical issues and destinations listed on the itinerary;
  ⟨.statement, "", .yes, .no, "(g) verifying the information contained on thefurloughapplicationincludingsponsor, transportation arrangements, medical issues and destinations listed on the itinerary;", [], (.fact "(g) verifying the information contained on thefurloughapplicationincludingsponsor, transportation arrangements, medical issues and destinations listed on the itinerary;"), .nonoperative, 17046⟩,
  -- (h) forwarding the application, authorization sheet, sponsor approval forms and results of sponsor investigation, department classification board report, results of police chief interview, and CORI A interview (if applicable), to the Institution Furlough Panel and Superintendent and insuring that each has signed and made notations in the appropriate areas of each form as required;
  ⟨.statement, "", .yes, .no, "(h) forwarding the application, authorization sheet, sponsor approval forms and results of sponsor investigation, department classification board report, results of police chief interview, and CORI A interview (if applicable), to the Institution Furlough Panel and Superintendent and insuring that each has signed and made notations in the appropriate areas of each form as required;", [], (.fact "(h) forwarding the application, authorization sheet, sponsor approval forms and results of sponsor investigation, department classification board report, results of police chief interview, and CORI A interview (if applicable), to the Institution Furlough Panel and Superintendent and insuring that each has signed and made notations in the appropriate areas of each form as required;"), .nonoperative, 17047⟩,
  -- (i) forwarding the application sheet and accompanying documentation to the Central Furlough Unit.
  ⟨.statement, "", .yes, .no, "(i) forwarding the application sheet and accompanying documentation to the Central Furlough Unit.", [], (.fact "(i) forwarding the application sheet and accompanying documentation to the Central Furlough Unit."), .nonoperative, 17048⟩,
  -- (j) receiving the results of the Commissioner or his designee's decision and informing the institution Superintendent and the inmate;
  ⟨.statement, "", .yes, .no, "(j) receiving the results of the Commissioner or his designee's decision and informing the institution Superintendent and the inmate;", [], (.fact "(j) receiving the results of the Commissioner or his designee's decision and informing the institution Superintendent and the inmate;"), .nonoperative, 17049⟩,
  -- (k) assisting the inmate in signing theauthorization sheet and informing the inmate of any conditions or restrictions determined by the Commissioner or his designee;
  ⟨.statement, "", .yes, .no, "(k) assisting the inmate in signing theauthorization sheet and informing the inmate of any conditions or restrictions determined by the Commissioner or his designee;", [], (.fact "(k) assisting the inmate in signing theauthorization sheet and informing the inmate of any conditions or restrictions determined by the Commissioner or his designee;"), .nonoperative, 17050⟩,
  -- (l) receiving completed progress reports from required institution staff and forwarding same to the institution furlough panel for its review when considering an inmate for a subsequent furlough;
  ⟨.statement, "", .yes, .no, "(l) receiving completed progress reports from required institution staff and forwarding same to the institution furlough panel for its review when considering an inmate for a subsequent furlough;", [], (.fact "(l) receiving completed progress reports from required institution staff and forwarding same to the institution furlough panel for its review when considering an inmate for a subsequent furlough;"), .nonoperative, 17051⟩,
  -- (m) assisting the inmate in the development of his furlough plans;
  ⟨.statement, "", .yes, .no, "(m) assisting the inmate in the development of his furlough plans;", [], (.fact "(m) assisting the inmate in the development of his furlough plans;"), .nonoperative, 17052⟩,
  -- (n) advising inmates regarding the use of furlough time and the budgeting of furlough hours during the course of the furlough year;
  ⟨.statement, "", .yes, .no, "(n) advising inmates regarding the use of furlough time and the budgeting of furlough hours during the course of the furlough year;", [], (.fact "(n) advising inmates regarding the use of furlough time and the budgeting of furlough hours during the course of the furlough year;"), .nonoperative, 17053⟩,
  -- (o) providing written notification to the inmate's sponsor and any CORI A petitioner of the inmate's release on furlough;
  ⟨.statement, "", .yes, .no, "(o) providing written notification to the inmate's sponsor and any CORI A petitioner of the inmate's release on furlough;", [], (.fact "(o) providing written notification to the inmate's sponsor and any CORI A petitioner of the inmate's release on furlough;"), .nonoperative, 17054⟩,
  -- (p) notifying local police and the Department of Public Safety of the planned release of an inmate on furlough;
  ⟨.statement, "", .yes, .no, "(p) notifying local police and the Department of Public Safety of the planned release of an inmate on furlough;", [], (.fact "(p) notifying local police and the Department of Public Safety of the planned release of an inmate on furlough;"), .nonoperative, 17055⟩,
  -- (q) insuring that all furlough record information is properly recorded in the inmate's furlough folder and maintain a current log of the cumulative number of furlough hours used during the furlough year by the inmate;
  ⟨.statement, "", .yes, .no, "(q) insuring that all furlough record information is properly recorded in the inmate's furlough folder and maintain a current log of the cumulative number of furlough hours used during the furlough year by the inmate;", [], (.fact "(q) insuring that all furlough record information is properly recorded in the inmate's furlough folder and maintain a current log of the cumulative number of furlough hours used during the furlough year by the inmate;"), .nonoperative, 17056⟩,
  -- (r) preparing and forwarding the furlough roster on a weekly basis to the research division of the Department and the central office furlough unit;
  ⟨.statement, "", .yes, .no, "(r) preparing and forwarding the furlough roster on a weekly basis to the research division of the Department and the central office furlough unit;", [], (.fact "(r) preparing and forwarding the furlough roster on a weekly basis to the research division of the Department and the central office furlough unit;"), .nonoperative, 17057⟩,
  -- (s) providing the inmate with a furlough pass book and insuring the inmate has read and understands the rules contained therein.
  ⟨.statement, "", .yes, .no, "(s) providing the inmate with a furlough pass book and insuring the inmate has read and understands the rules contained therein.", [], (.fact "(s) providing the inmate with a furlough pass book and insuring the inmate has read and understands the rules contained therein."), .nonoperative, 17058⟩,
  -- (2) Institution Furlough Panel: The duties and responsibilities of the institution furlough panel shall include:
  ⟨.inclusion, "Institution Furlough Panel: The duties and responsibilities of the institution furlough panel", .yes, .no, "(2) Institution Furlough Panel: The duties and responsibilities of the institution furlough panel shall include:", [], (.fact "(2) Institution Furlough Panel: The duties and responsibilities of the institution furlough panel shall include:"), .review, 17059⟩,
  -- (a) insuring that its composition is in accordance with 103 CMR 463.10;
  ⟨.statement, "", .yes, .no, "(a) insuring that its composition is in accordance with 103 CMR 463.10;", [], (.fact "(a) insuring that its composition is in accordance with 103 CMR 463.10;"), .nonoperative, 17060⟩,
  -- (b) convening on a regular and continuing basis to consider the furlough application of inmates;
  ⟨.statement, "", .yes, .no, "(b) convening on a regular and continuing basis to consider the furlough application of inmates;", [], (.fact "(b) convening on a regular and continuing basis to consider the furlough application of inmates;"), .nonoperative, 17061⟩,
  -- (c) reviewing the furlough application and all accompanying documentation for completeness and accuracy and interviewing the inmate as required;
  ⟨.statement, "", .yes, .no, "(c) reviewing the furlough application and all accompanying documentation for completeness and accuracy and interviewing the inmate as required;", [], (.fact "(c) reviewing the furlough application and all accompanying documentation for completeness and accuracy and interviewing the inmate as required;"), .nonoperative, 17062⟩
]
def art1000p1 : Array Rule := #[
  -- (d) deferring a recommendation on a furlough application when such an application or any accompanying documentation is incomplete or inaccurate or there exists an unresolved issue which may affect the recommendation of the institution furlough panel;
  ⟨.permission, "deferring a recommendation on a furlough application", (.fact "when such an application or any accompanying documentation is incomplete or inaccurate or there exists an unresolved issue which"), .no, "affect the recommendation of the institution furlough panel", [], (.fact "affect the recommendation of the institution furlough panel"), .review, 17063⟩,
  -- (e) providing written documentation on the authorization sheet to the Superintendent regarding the votes of each panel member and the panel's recommendation withreasons for approvalor denial, or approval with conditions of the inmate's furlough application.
  ⟨.statement, "", .yes, .no, "(e) providing written documentation on the authorization sheet to the Superintendent regarding the votes of each panel member and the panel's recommendation withreasons for approvalor denial, or approval with conditions of the inmate's furlough application.", [], (.fact "(e) providing written documentation on the authorization sheet to the Superintendent regarding the votes of each panel member and the panel's recommendation withreasons for approvalor denial, or approval with conditions of the inmate's furlough application."), .nonoperative, 17064⟩,
  -- (3) Superintendent: The duties and responsibilities of the Superintendent shall include:
  ⟨.inclusion, "Superintendent: The duties and responsibilities of the Superintendent", .yes, .no, "(3) Superintendent: The duties and responsibilities of the Superintendent shall include:", [], (.fact "(3) Superintendent: The duties and responsibilities of the Superintendent shall include:"), .review, 17065⟩,
  -- (a) reviewing all furlough applications and furlough authorization sheets and accompanying documentation for completeness and accuracy and conformance with these regulations;
  ⟨.statement, "", .yes, .no, "(a) reviewing all furlough applications and furlough authorization sheets and accompanying documentation for completeness and accuracy and conformance with these regulations;", [], (.fact "(a) reviewing all furlough applications and furlough authorization sheets and accompanying documentation for completeness and accuracy and conformance with these regulations;"), .nonoperative, 17066⟩,
  -- (b) deciding to approve, deny or approve with conditions the furlough application of an inmate and recommending the approval, denial or approval with conditions of an initial furlough to the Commissioner;
  ⟨.statement, "", .yes, .no, "(b) deciding to approve, deny or approve with conditions the furlough application of an inmate and recommending the approval, denial or approval with conditions of an initial furlough to the Commissioner;", [], (.fact "(b) deciding to approve, deny or approve with conditions the furlough application of an inmate and recommending the approval, denial or approval with conditions of an initial furlough to the Commissioner;"), .nonoperative, 17067⟩,
  -- (c) deferring a decision on a furlough application due to incomplete or inaccurate information or the need for further verification of the inmate's furlough plans or the existence of anunresolvedissue that may affect the decision of the superintendent;
  ⟨.permission, "deferring a decision on a furlough application due to incomplete or inaccurate information or the need for further verification of the inmate's furlough plans or the existence of anunresolvedissue", (.fact "that"), .no, "affect the decision of the superintendent", [], (.fact "affect the decision of the superintendent"), .review, 17068⟩,
  -- (d) reviewing an approved furlough application of an inmate transferred to another state correctional facility and determining whether to release the inmate on furlough or to require the inmate to reapply according to institution procedures established pursuant to103CMR463.12(2);
  ⟨.statement, "", .yes, .no, "(d) reviewing an approved furlough application of an inmate transferred to another state correctional facility and determining whether to release the inmate on furlough or to require the inmate to reapply according to institution procedures established pursuant to103CMR463.12(2);", [], (.fact "(d) reviewing an approved furlough application of an inmate transferred to another state correctional facility and determining whether to release the inmate on furlough or to require the inmate to reapply according to institution procedures established pursuant to103CMR463.12(2);"), .nonoperative, 17069⟩,
  -- (e) interviewing an inmate prior to the initial furlough and quarterly during the inmate's furlough year, said interview to be documented and placed in the inmate's furlough folder.
  ⟨.statement, "", .yes, .no, "(e) interviewing an inmate prior to the initial furlough and quarterly during the inmate's furlough year, said interview to be documented and placed in the inmate's furlough folder.", [], (.fact "(e) interviewing an inmate prior to the initial furlough and quarterly during the inmate's furlough year, said interview to be documented and placed in the inmate's furlough folder."), .nonoperative, 17070⟩,
  -- (4) Commissioner's Furlough Panel: The duties and responsibilities of the Commissioner's furlough panel shall include:
  ⟨.duty, "Commissioner's Furlough Panel: The duties and responsibilities of the Commissioner's furlough panel", .yes, .no, "include (4) Commissioner's Furlough Panel: The duties and responsibilities of the Commissioner's furlough panel shall include:", [], (.fact "include (4) Commissioner's Furlough Panel: The duties and responsibilities of the Commissioner's furlough panel shall include:"), .review, 17071⟩,
  -- (a) insuring that its composition is in accordance with 103 CMR 463.00;
  ⟨.statement, "", .yes, .no, "(a) insuring that its composition is in accordance with 103 CMR 463.00;", [], (.fact "(a) insuring that its composition is in accordance with 103 CMR 463.00;"), .nonoperative, 17072⟩,
  -- (b) reviewing all furlough applications, and furlough authorization sheets and accompanying documentation, and insuring conformance with 103 CMR 463.00.
  ⟨.statement, "", .yes, .no, "(b) reviewing all furlough applications, and furlough authorization sheets and accompanying documentation, and insuring conformance with 103 CMR 463.00.", [], (.fact "(b) reviewing all furlough applications, and furlough authorization sheets and accompanying documentation, and insuring conformance with 103 CMR 463.00."), .nonoperative, 17073⟩,
  -- (c) recommending to the Commissioner or his designee the approval or denial or approval with certainconditions the furlough application of an inmate.
  ⟨.statement, "", .yes, .no, "(c) recommending to the Commissioner or his designee the approval or denial or approval with certainconditions the furlough application of an inmate.", [], (.fact "(c) recommending to the Commissioner or his designee the approval or denial or approval with certainconditions the furlough application of an inmate."), .nonoperative, 17074⟩,
  -- Said recommendation to be documented noting the votes and comments of each panel member.
  ⟨.statement, "", .yes, .no, "Said recommendation to be documented noting the votes and comments of each panel member.", [], (.fact "Said recommendation to be documented noting the votes and comments of each panel member."), .nonoperative, 17075⟩,
  -- (5) Commissioner or Commissioner's designee: The duties and responsibilities ofthe Commissioner or his designee shall include:
  ⟨.duty, "Commissioner or Commissioner's designee: The duties and responsibilities ofthe Commissioner or his designee", .yes, .no, "include (5) Commissioner or Commissioner's designee: The duties and responsibilities ofthe Commissioner or his designee shall include:", [], (.fact "include (5) Commissioner or Commissioner's designee: The duties and responsibilities ofthe Commissioner or his designee shall include:"), .review, 17076⟩,
  -- (a) reviewing all furlough applications, authorization sheets and accompanying documentation submitted by the Commissioner's furlough panel to insure conformance with 103 CMR 463.00;
  ⟨.statement, "", .yes, .no, "(a) reviewing all furlough applications, authorization sheets and accompanying documentation submitted by the Commissioner's furlough panel to insure conformance with 103 CMR 463.00;", [], (.fact "(a) reviewing all furlough applications, authorization sheets and accompanying documentation submitted by the Commissioner's furlough panel to insure conformance with 103 CMR 463.00;"), .nonoperative, 17077⟩,
  -- (b) approving, denying or approvingwithcertainconditions the applicationfor an initial furlough, emergency furlough, or emergency furlough under escort;
  ⟨.statement, "", .yes, .no, "(b) approving, denying or approvingwithcertainconditions the applicationfor an initial furlough, emergency furlough, or emergency furlough under escort;", [], (.fact "(b) approving, denying or approvingwithcertainconditions the applicationfor an initial furlough, emergency furlough, or emergency furlough under escort;"), .nonoperative, 17078⟩,
  -- (c) deferring an application for furlough due to incomplete or inaccurate information or for further verification of the details of the inmate's release on furlough;
  ⟨.statement, "", .yes, .no, "(c) deferring an application for furlough due to incomplete or inaccurate information or for further verification of the details of the inmate's release on furlough;", [], (.fact "(c) deferring an application for furlough due to incomplete or inaccurate information or for further verification of the details of the inmate's release on furlough;"), .nonoperative, 17079⟩,
  -- (d) completing the furlough authorization sheet with adecisionof approval or denial of the furlough noting the reasons and any conditions or restrictions.
  ⟨.statement, "", .yes, .no, "(d) completing the furlough authorization sheet with adecisionof approval or denial of the furlough noting the reasons and any conditions or restrictions.", [], (.fact "(d) completing the furlough authorization sheet with adecisionof approval or denial of the furlough noting the reasons and any conditions or restrictions."), .nonoperative, 17080⟩
]
def art1000 : Article := ⟨1000,"103 CMR 463.15",(art1000p0 ++ art1000p1)⟩

-- 103 CMR 463.16 https://www.mass.gov/regulations/103-CMR-46300-furloughs
def art1001p0 : Array Rule := #[
  -- Each institution shall develop a system of inmate accountability to ensure the necessary supervision of an inmate on furlough as well as total compliance with the rules and regulations established within 103 CMR 463.00.
  ⟨.duty, "Each institution", .yes, .no, "develop a system of inmate accountability to ensure the necessary supervision of an inmate on furlough as well as total compliance with the rules and regulations established within 103 CMR 463.00", [], (.fact "develop a system of inmate accountability to ensure the necessary supervision of an inmate on furlough as well as total compliance with the rules and regulations established within 103 CMR 463.00"), .review, 17081⟩,
  -- Said systems shall include, but not be limited to the following:
  ⟨.inclusion, "Said systems", .yes, .no, "but not be limited to the following", [], (.fact "but not be limited to the following"), .review, 17082⟩,
  -- (1) an inmate must read, sign and date his furlough passbook prior to release on an initial furlough;
  ⟨.duty, "an inmate", .yes, .no, "read, sign and date his furlough passbook prior to release on an initial furlough", [], (.fact "read, sign and date his furlough passbook prior to release on an initial furlough"), .review, 17083⟩,
  -- (2) each institution shall develop an orientation program whereby inmates are informed of the rules and regulation of the furlough program, established pursuant to 103 CMR 463.00;
  ⟨.duty, "each institution", .yes, .no, "develop an orientation program whereby inmates are informed of the rules and regulation of the furlough program, established pursuant to 103 CMR 463.00", [], (.fact "develop an orientation program whereby inmates are informed of the rules and regulation of the furlough program, established pursuant to 103 CMR 463.00"), .review, 17084⟩,
  -- (3) eachinmate shallbe interviewed by the institution Superintendent on a regular basis to ensure his suitability for involvement in the furlough program;
  ⟨.statement, "", .yes, .no, "(3) eachinmate shallbe interviewed by the institution Superintendent on a regular basis to ensure his suitability for involvement in the furlough program;", [], (.fact "(3) eachinmate shallbe interviewed by the institution Superintendent on a regular basis to ensure his suitability for involvement in the furlough program;"), .nonoperative, 17085⟩,
  -- (4) a systemfor makingrandomunannounced telephone spot checks to an inmate on furlough by an institutionstaffmember.
  ⟨.statement, "", .yes, .no, "(4) a systemfor makingrandomunannounced telephone spot checks to an inmate on furlough by an institutionstaffmember.", [], (.fact "(4) a systemfor makingrandomunannounced telephone spot checks to an inmate on furlough by an institutionstaffmember."), .nonoperative, 17086⟩,
  -- Randomspot checks should be made a frequency of one for every 12 hours of furlough or fraction thereof;
  ⟨.procedure, "Randomspot checks", .yes, .no, "be made a frequency of one for every 12 hours of furlough or fraction thereof", [], (.fact "be made a frequency of one for every 12 hours of furlough or fraction thereof"), .review, 17087⟩,
  -- (5) a system of call-ins by an inmate on furlough at a pre/arranged time.
  ⟨.statement, "", .yes, .no, "(5) a system of call-ins by an inmate on furlough at a pre/arranged time.", [], (.fact "(5) a system of call-ins by an inmate on furlough at a pre/arranged time."), .nonoperative, 17088⟩,
  -- Said call-ins shall not replace required spot checks and shall be verified by a return call to the location noted on the inmate's itinerary;
  ⟨.ban, "Said call-ins", .yes, .no, "replace required spot checks and shall be verified by a return call to the location noted on the inmate's itinerary", [], (.fact "replace required spot checks and shall be verified by a return call to the location noted on the inmate's itinerary"), .review, 17089⟩,
  -- (6) a system of physical unannounced spot checks at a location noted on the furlough itinerary, to verify an inmate's location on furlough and to ensure his activities are consistent with the previously approved itinerary and are in accordance with 103 CMR 463.00;
  ⟨.statement, "", .yes, .no, "(6) a system of physical unannounced spot checks at a location noted on the furlough itinerary, to verify an inmate's location on furlough and to ensure his activities are consistent with the previously approved itinerary and are in accordance with 103 CMR 463.00;", [], (.fact "(6) a system of physical unannounced spot checks at a location noted on the furlough itinerary, to verify an inmate's location on furlough and to ensure his activities are consistent with the previously approved itinerary and are in accordance with 103 CMR 463.00;"), .nonoperative, 17090⟩,
  -- (7) a system of urine surveillance, medical examinations, or other methods to monitor the possible use of alcohol, illicit drugs or intoxicating substances while on furlough;
  ⟨.statement, "", .yes, .no, "(7) a system of urine surveillance, medical examinations, or other methods to monitor the possible use of alcohol, illicit drugs or intoxicating substances while on furlough;", [], (.fact "(7) a system of urine surveillance, medical examinations, or other methods to monitor the possible use of alcohol, illicit drugs or intoxicating substances while on furlough;"), .nonoperative, 17091⟩,
  -- (8) written notification to the police chief in each city or town listed on an inmate's itinerary and to the state police;
  ⟨.statement, "", .yes, .no, "(8) written notification to the police chief in each city or town listed on an inmate's itinerary and to the state police;", [], (.fact "(8) written notification to the police chief in each city or town listed on an inmate's itinerary and to the state police;"), .nonoperative, 17092⟩,
  -- (9) a system of monitoring the inmate's relationship with the sponsor to ensure the appropriateness of the individual to act as a sponsor and determine any potential problems that may develop in the relationship.
  ⟨.permission, "a system of monitoring the inmate's relationship with the sponsor to ensure the appropriateness of the individual to act as a sponsor and determine any potential problems", (.fact "that"), .no, "develop in the relationship", [], (.fact "develop in the relationship"), .review, 17093⟩
]
def art1001 : Article := ⟨1001,"103 CMR 463.16",art1001p0⟩

-- 103 CMR 463.17 https://www.mass.gov/regulations/103-CMR-46300-furloughs
def art1002p0 : Array Rule := #[
  -- (1) Failure of an inmate to adhere to the conditions of his furlough shall be considered an abuse of furlough privilege and the inmate may be subject todisciplinary action or criminal prosecution.
  ⟨.construction, "Failure of an inmate to adhere to the conditions of his furlough", .yes, .no, "be considered an abuse of furlough privilege and the inmate may be subject todisciplinary action or criminal prosecution", [], (.fact "be considered an abuse of furlough privilege and the inmate may be subject todisciplinary action or criminal prosecution"), .review, 17094⟩,
  -- Further, such abuse shall be considered in future furlough requests.
  ⟨.construction, "Further, such abuse", .yes, .no, "be considered in future furlough requests", [], (.fact "be considered in future furlough requests"), .review, 17095⟩,
  -- (2) Failure of an inmate to return from furlough to the institution at the designated time shall automatically result in the filing ofa disciplinaryreport, regardless ofprior notification to the facility by the inmate.
  ⟨.duty, "Failure of an inmate to return from furlough to the institution at the designated time", .yes, .no, "automatically result in the filing ofa disciplinaryreport, regardless ofprior notification to the facility by the inmate", [], (.fact "automatically result in the filing ofa disciplinaryreport, regardless ofprior notification to the facility by the inmate"), .draft, 17096⟩,
  -- (3) Failure of an inmate to return to the institution within two hours of the designated time shall be considered an escape, regardless of prior notification by the inmate.
  ⟨.construction, "Failure of an inmate to return to the institution within two hours of the designated time", .yes, .no, "be considered an escape, regardless of prior notification by the inmate", [⟨"within two hours",.le,2,1,"hour"⟩], (.fact "be considered an escape, regardless of prior notification by the inmate"), .review, 17097⟩
]
def art1002 : Article := ⟨1002,"103 CMR 463.17",art1002p0⟩

-- 103 CMR 463.18 https://www.mass.gov/regulations/103-CMR-46300-furloughs
def art1003p0 : Array Rule := #[
  -- (1) An inmate shall be declared on escape if he:
  ⟨.duty, "An inmate", (.fact "if he"), .no, "be declared on escape", [], (.fact "be declared on escape"), .review, 17098⟩,
  -- (a) fails to return from furlough to a state, county or contract facility within two hours of the designated time of return;
  ⟨.statement, "", .yes, .no, "(a) fails to return from furlough to a state, county or contract facility within two hours of the designated time of return;", [], (.fact "(a) fails to return from furlough to a state, county or contract facility within two hours of the designated time of return;"), .nonoperative, 17099⟩,
  -- (b) fails to arrive at a location specified on the furloughitinerarybythe scheduled time, and does not arrive there or return to the institution within two hours;
  ⟨.statement, "", .yes, .no, "(b) fails to arrive at a location specified on the furloughitinerarybythe scheduled time, and does not arrive there or return to the institution within two hours;", [], (.fact "(b) fails to arrive at a location specified on the furloughitinerarybythe scheduled time, and does not arrive there or return to the institution within two hours;"), .nonoperative, 17100⟩,
  -- (c) leaves the location specified on the itinerary prior to the approved departure time and does not return to the location or to the institution within two hours;
  ⟨.statement, "", .yes, .no, "(c) leaves the location specified on the itinerary prior to the approved departure time and does not return to the location or to the institution within two hours;", [], (.fact "(c) leaves the location specified on the itinerary prior to the approved departure time and does not return to the location or to the institution within two hours;"), .nonoperative, 17101⟩,
  -- (d) fails or refuses to return to the institution within two hours after being ordered to do so;
  ⟨.statement, "", .yes, .no, "(d) fails or refuses to return to the institution within two hours after being ordered to do so;", [], (.fact "(d) fails or refuses to return to the institution within two hours after being ordered to do so;"), .nonoperative, 17102⟩,
  -- (e) is determined not to be at a location specified on the itinerary as confirmed by a spot check call or physical spot check;
  ⟨.statement, "", .yes, .no, "(e) is determined not to be at a location specified on the itinerary as confirmed by a spot check call or physical spot check;", [], (.fact "(e) is determined not to be at a location specified on the itinerary as confirmed by a spot check call or physical spot check;"), .nonoperative, 17103⟩,
  -- (f) leaves the boundaries of the Commonwealth of Massachusetts at any time while on furlough.
  ⟨.statement, "", .yes, .no, "(f) leaves the boundaries of the Commonwealth of Massachusetts at any time while on furlough.", [], (.fact "(f) leaves the boundaries of the Commonwealth of Massachusetts at any time while on furlough."), .nonoperative, 17104⟩,
  -- (2) An inmate may be declared on escape at any time during a furlough, if in the opinion of the Commissioner or institution Superintendent, there exists sufficient evidence to reasonably assume that the inmate has escaped.
  ⟨.permission, "An inmate", (.fact "if in the opinion of the Commissioner or institution Superintendent, there exists sufficient evidence to reasonably assume that the inmate has escaped"), .no, "be declared on escape at any time during a furlough", [], (.fact "be declared on escape at any time during a furlough"), .review, 17105⟩,
  -- (3) In the event that an inmate is declared on escape under 103 CMR 463.00, the escape procedures outlined in 103 CMR 550.000: Escape Procedures, or corresponding institution policy shall be followed.
  ⟨.duty, "the escape procedures outlined in 103 CMR 550.000: Escape Procedures, or corresponding institution policy", (.fact "In the event that an inmate is declared on escape under 103 CMR 463.00"), .no, "be followed", [], (.fact "be followed"), .review, 17106⟩,
  -- Such procedures shall include notification to the inmate's furlough sponsor, local police of area in which inmate was last reported, as well as any CORI A petitioner previously approved by the Criminal History Systems Board.
  ⟨.inclusion, "Such procedures", .yes, .no, "notification to the inmate's furlough sponsor, local police of area in which inmate was last reported, as well as any CORI A petitioner previously approved by the Criminal History Systems Board", [], (.fact "notification to the inmate's furlough sponsor, local police of area in which inmate was last reported, as well as any CORI A petitioner previously approved by the Criminal History Systems Board"), .draft, 17107⟩
]
def art1003 : Article := ⟨1003,"103 CMR 463.18",art1003p0⟩

-- 103 CMR 463.19 https://www.mass.gov/regulations/103-CMR-46300-furloughs
def art1004p0 : Array Rule := #[
  -- (1) An inmate on furlough shall adhere to the following rules:
  ⟨.duty, "An inmate on furlough", .yes, .no, "adhere to the following rules", [], (.fact "adhere to the following rules"), .review, 17108⟩,
  -- (a) the inmate shall obey all federal laws, the laws of the Commonwealth and the local community where he is visiting and shall return to the institution at the designated time;
  ⟨.duty, "the inmate", (.fact "where he is visiting and shall return to the institution at the designated time"), .no, "obey all federal laws, the laws of the Commonwealth and the local community", [], (.fact "obey all federal laws, the laws of the Commonwealth and the local community"), .review, 17109⟩,
  -- (b) the inmate shall not leave the Commonwealth of Massachusetts;
  ⟨.ban, "the inmate", .yes, .no, "leave the Commonwealth of Massachusetts", [], (.fact "leave the Commonwealth of Massachusetts"), .review, 17110⟩,
  -- (c) the inmate shall submit to urinalysis or medical examination upon request of the institution;
  ⟨.duty, "the inmate", (.fact "upon request of the institution"), .no, "submit to urinalysis or medical examination", [], (.fact "submit to urinalysis or medical examination"), .review, 17111⟩,
  -- (d) the inmate shall follow the itinerary of activities, destinations and conditions as approved;
  ⟨.duty, "the inmate", .yes, .no, "follow the itinerary of activities, destinations and conditions as approved", [], (.fact "follow the itinerary of activities, destinations and conditions as approved"), .review, 17112⟩,
  -- (e) the inmate shall not introduce or attempt to introduce contraband into the institution;
  ⟨.ban, "the inmate", .yes, .no, "introduce or attempt to introduce contraband into the institution", [], (.fact "introduce or attempt to introduce contraband into the institution"), .review, 17113⟩,
  -- (f) the inmate shall immediately telephone the institution in case of problems or emergencies;
  ⟨.duty, "the inmate", .yes, .no, "immediately telephone the institution in case of problems or emergencies", [], (.fact "immediately telephone the institution in case of problems or emergencies"), .review, 17114⟩,
  -- (g) the inmate shall not associate with other known felons on furlough;
  ⟨.ban, "the inmate", .yes, .no, "associate with other known felons on furlough", [], (.fact "associate with other known felons on furlough"), .review, 17115⟩,
  -- (h) the inmate shall return to the institution immediately if ordered by the Superintendent or his designee;
  ⟨.duty, "the inmate", (.fact "if ordered by the Superintendent or his designee"), .no, "return to the institution immediately", [], (.fact "return to the institution immediately"), .review, 17116⟩,
  -- (i) the inmate shall carry on him at all times his furlough passbook which is signed by the Superintendent and inmate, stating the above furlough rules, time the furlough begins and ends and conditions for the furlough.
  ⟨.duty, "the inmate", .yes, .no, "carry on him at all times his furlough passbook which is signed by the Superintendent and inmate, stating the above furlough rules, time the furlough begins and ends and conditions for the furlough", [], (.fact "carry on him at all times his furlough passbook which is signed by the Superintendent and inmate, stating the above furlough rules, time the furlough begins and ends and conditions for the furlough"), .review, 17117⟩
]
def art1004 : Article := ⟨1004,"103 CMR 463.19",art1004p0⟩

-- 103 CMR 463.20 https://www.mass.gov/regulations/103-CMR-46300-furloughs
def art1005p0 : Array Rule := #[
  -- Each institution shall develop a comprehensive record keeping system that shall include, but not be limited to the following:
  ⟨.duty, "Each institution", .yes, .no, "develop a comprehensive record keeping system that shall include, but not be limited to the following", [], (.fact "develop a comprehensive record keeping system that shall include, but not be limited to the following"), .review, 17118⟩,
  -- (1) a separate furlough folder for each inmate either on positive furlough status or in process for an initial furlough, located in a safe and secure area of the institution;
  ⟨.statement, "", .yes, .no, "(1) a separate furlough folder for each inmate either on positive furlough status or in process for an initial furlough, located in a safe and secure area of the institution;", [], (.fact "(1) a separate furlough folder for each inmate either on positive furlough status or in process for an initial furlough, located in a safe and secure area of the institution;"), .nonoperative, 17119⟩,
  -- (2) the institution furlough coordinator shall be responsible for placing all applicable furlough documentation in the furlough folder;
  ⟨.duty, "the institution furlough coordinator", .yes, .no, "be responsible for placing all applicable furlough documentation in the furlough folder", [], (.fact "be responsible for placing all applicable furlough documentation in the furlough folder"), .review, 17120⟩,
  -- (3) the institution furlough coordinator shall maintain any logs relating to dates of furloughs, departure and return times, spot checks, urinalysis surveillance and comments regarding the outcome of any furlough;
  ⟨.duty, "the institution furlough coordinator", .yes, .no, "maintain any logs relating to dates of furloughs, departure and return times, spot checks, urinalysis surveillance and comments regarding the outcome of any furlough", [], (.fact "maintain any logs relating to dates of furloughs, departure and return times, spot checks, urinalysis surveillance and comments regarding the outcome of any furlough"), .review, 17121⟩,
  -- (4) each institution furlough folder shall contain at least the following:
  ⟨.duty, "each institution furlough folder", .yes, .no, "contain at least the following", [], (.fact "contain at least the following"), .review, 17122⟩,
  -- (a) furlough authorization sheets noting an accurate account of furlough hours used;
  ⟨.statement, "", .yes, .no, "(a) furlough authorization sheets noting an accurate account of furlough hours used;", [], (.fact "(a) furlough authorization sheets noting an accurate account of furlough hours used;"), .nonoperative, 17123⟩,
  -- (b) all furlough applications and itineraries submitted by the inmate;
  ⟨.statement, "", .yes, .no, "(b) all furlough applications and itineraries submitted by the inmate;", [], (.fact "(b) all furlough applications and itineraries submitted by the inmate;"), .nonoperative, 17124⟩,
  -- (c) sponsor package, including, sponsor interview form, police chief interview form, CORI A interview form (if applicable), results of home investigation (if applicable), furlough investigator's summary, sponsor's probation check, furlough sponsorship agreement and a copy of sponsor's home telephone bill;
  ⟨.statement, "", .yes, .no, "(c) sponsor package, including, sponsor interview form, police chief interview form, CORI A interview form (if applicable), results of home investigation (if applicable), furlough investigator's summary, sponsor's probation check, furlough sponsorship agreement and a copy of sponsor's home telephone bill;", [], (.fact "(c) sponsor package, including, sponsor interview form, police chief interview form, CORI A interview form (if applicable), results of home investigation (if applicable), furlough investigator's summary, sponsor's probation check, furlough sponsorship agreement and a copy of sponsor's home telephone bill;"), .nonoperative, 17125⟩,
  -- (d) a CORI waiver signed by inmate;
  ⟨.statement, "", .yes, .no, "(d) a CORI waiver signed by inmate;", [], (.fact "(d) a CORI waiver signed by inmate;"), .nonoperative, 17126⟩,
  -- (e) results of inmate and sponsor interviews with either the Superintendent or institution furlough investigator.
  ⟨.statement, "", .yes, .no, "(e) results of inmate and sponsor interviews with either the Superintendent or institution furlough investigator.", [], (.fact "(e) results of inmate and sponsor interviews with either the Superintendent or institution furlough investigator."), .nonoperative, 17127⟩,
  -- (5) completion of a weekly furlough roster listing all inmates on furlough during the previous week and all pertinent data concerning those furloughs.
  ⟨.statement, "", .yes, .no, "(5) completion of a weekly furlough roster listing all inmates on furlough during the previous week and all pertinent data concerning those furloughs.", [], (.fact "(5) completion of a weekly furlough roster listing all inmates on furlough during the previous week and all pertinent data concerning those furloughs."), .nonoperative, 17128⟩,
  -- Said roster is to be forwarded to the Central Furlough Unit and Central Research Unit.
  ⟨.statement, "", .yes, .no, "Said roster is to be forwarded to the Central Furlough Unit and Central Research Unit.", [], (.fact "Said roster is to be forwarded to the Central Furlough Unit and Central Research Unit."), .nonoperative, 17129⟩,
  -- (6) copies of all notifications made pursuant to 103 CMR 463.14.
  ⟨.statement, "", .yes, .no, "(6) copies of all notifications made pursuant to 103 CMR 463.14.", [], (.fact "(6) copies of all notifications made pursuant to 103 CMR 463.14."), .nonoperative, 17130⟩
]
def art1005 : Article := ⟨1005,"103 CMR 463.20",art1005p0⟩

-- 103 CMR 463.21 https://www.mass.gov/regulations/103-CMR-46300-furloughs
def art1006p0 : Array Rule := #[
  -- (1) Furloughs may not be extended except by order of the Commissioner or institution Superintendent.
  ⟨.ban, "Furloughs", .yes, (.fact "except by order of the Commissioner or institution Superintendent"), "be extended", [], (.fact "be extended"), .review, 17131⟩,
  -- A furlough shall only be extended in case of an emergency and the reasons for the extension shall be documented and placed in the institution furlough file within one week of the extension.
  ⟨.duty, "A furlough", .yes, .no, "only be extended in case of an emergency and the reasons for the extension shall be documented and placed in the institution furlough file within one week of the extension", [⟨"within one week",.le,1,1,"week"⟩], (.fact "only be extended in case of an emergency and the reasons for the extension shall be documented and placed in the institution furlough file within one week of the extension"), .review, 17132⟩,
  -- (2) Furloughs shall be cancelled only by order of the Commissioner or institution Superintendent.
  ⟨.duty, "Furloughs", .yes, .no, "be cancelled only by order of the Commissioner or institution Superintendent", [], (.fact "be cancelled only by order of the Commissioner or institution Superintendent"), .review, 17133⟩,
  -- When a furlough has been cancelled, the Superintendent or his designee shall take appropriate steps to insure that the inmate is not permitted to temporarily leave the facility on the furlough.
  ⟨.duty, "the Superintendent or his designee", (.fact "When a furlough has been cancelled"), .no, "take appropriate steps to insure that the inmate is not permitted to temporarily leave the facility on the furlough", [], (.fact "take appropriate steps to insure that the inmate is not permitted to temporarily leave the facility on the furlough"), .draft, 17134⟩,
  -- The reasons for cancellation shall be documented and placed in the file of the inmate within five working days of the cancellation.
  ⟨.duty, "The reasons for cancellation", .yes, .no, "be documented and placed in the file of the inmate within five working days of the cancellation", [⟨"within five working days",.le,5,1,"working day"⟩], (.fact "be documented and placed in the file of the inmate within five working days of the cancellation"), .review, 17135⟩,
  -- (3) Furloughs already in progress may be terminated by the Commissioner or institution Superintendent upon receipt of information that the inmate has violated the terms of 103 CMR 463.00 or for other good cause as determined by the Superintendent or Commissioner.
  ⟨.permission, "Furloughs already in progress", (.fact "upon receipt of information that the inmate has violated the terms of 103 CMR 463.00 or for other good cause as determined by the Superintendent or Commissioner"), .no, "be terminated by the Commissioner or institution Superintendent", [], (.fact "be terminated by the Commissioner or institution Superintendent"), .review, 17136⟩
]
def art1006 : Article := ⟨1006,"103 CMR 463.21",art1006p0⟩

-- 103 CMR 463.22 https://www.mass.gov/regulations/103-CMR-46300-furloughs
def art1007p0 : Array Rule := #[
  -- (1) An inmate being considered for furlough must meet the eligibility requirements set forth in 103 CMR 463.07.
  ⟨.duty, "An inmate being considered for furlough", .yes, .no, "meet the eligibility requirements set forth in 103 CMR 463.07", [], (.fact "meet the eligibility requirements set forth in 103 CMR 463.07"), .review, 17137⟩,
  -- (2) An inmate must be physically and mentallycapable ofsuccessfully completing a furlough without escort.
  ⟨.duty, "An inmate", .yes, .no, "be physically and mentallycapable ofsuccessfully completing a furlough without escort", [], (.fact "be physically and mentallycapable ofsuccessfully completing a furlough without escort"), .review, 17138⟩,
  -- (3) An inmate shall be responsible for making arrangements for safe and reliable transportation while on furlough, except in the case of emergency furlough under escort.
  ⟨.duty, "An inmate", .yes, (.fact "except in the case of emergency furlough under escort"), "be responsible for making arrangements for safe and reliable transportation while on furlough", [], (.fact "be responsible for making arrangements for safe and reliable transportation while on furlough"), .review, 17139⟩,
  -- Transportation shall no be provided by a department employee, except for an emergency furlough under escort.
  ⟨.duty, "Transportation", .yes, (.fact "except for an emergency furlough under escort"), "no be provided by a department employee", [], (.fact "no be provided by a department employee"), .draft, 17140⟩,
  -- (4) An inmate released on furlough shall be responsible for all expenses incurred as a result of the furlough.
  ⟨.duty, "An inmate released on furlough", .yes, .no, "be responsible for all expenses incurred as a result of the furlough", [], (.fact "be responsible for all expenses incurred as a result of the furlough"), .review, 17141⟩,
  -- Only medical expenses for substantial injuries or illnesses that required immediate or emergency attention while the inmate was on furlough shall be considered the responsibility of the Department.
  ⟨.construction, "Only medical expenses for substantial injuries or illnesses", (.fact "that required immediate or emergency attention while the inmate was on furlough"), .no, "be considered the responsibility of the Department", [], (.fact "be considered the responsibility of the Department"), .review, 17142⟩,
  -- (5) Transfer of inmates. (a) When an inmate of a state correctional facility is transferred to or housed in a county correctionalfacilitywithanapproved furlough pending, the Superintendent of the receiving facility may honor said furlough, or require that the inmate reapply according to 103 CMR 463.12(2).
  ⟨.permission, "Transfer of inmates. (a) the Superintendent of the receiving facility", (.fact "When an inmate of a state correctional facility is transferred to or housed in a county correctionalfacilitywithanapproved furlough pending"), .no, "honor said furlough, or require that the inmate reapply according to 103 CMR 463.12(2)", [], (.fact "honor said furlough, or require that the inmate reapply according to 103 CMR 463.12(2)"), .review, 17143⟩,
  -- (b) When an inmate of a state correctional facility is transferred to a state correctional facility, the rules and regulations set forth in 103 CMR 463.00 shall be fully applicable.
  ⟨.duty, "the rules and regulations set forth in 103 CMR 463.00", (.fact "When an inmate of a state correctional facility is transferred to a state correctional facility"), .no, "be fully applicable", [], (.fact "be fully applicable"), .review, 17144⟩,
  -- (6) Furlough itineraries shall be consistent with those reasons specified in 103 CMR 463.07(2) and shall includeactivities which are of a programmatic nature, consistent with rehabilitation of the offender.
  ⟨.duty, "Furlough itineraries", .yes, .no, "be consistent with those reasons specified in 103 CMR 463.07(2) and shall includeactivities which are of a programmatic nature, consistent with rehabilitation of the offender", [], (.both (.fact "be consistent with those reasons specified in 103 CMR 463.07(2)") (.fact "includeactivities which are of a programmatic nature, consistent with rehabilitation of the offender")), .review, 17145⟩,
  -- (7) All inmates being considered for a furlough shall be required to sign waivers granting their proposed sponsor access to their CORI records.
  ⟨.duty, "All inmates being considered for a furlough", .yes, .no, "be required to sign waivers granting their proposed sponsor access to their CORI records", [], (.fact "be required to sign waivers granting their proposed sponsor access to their CORI records"), .review, 17146⟩,
  -- (8) All interviews with inmates or sponsors by either a Superintendent or Furlough Coordinator shall be documented and made a permanent part of the inmate's furlough folder.
  ⟨.duty, "All interviews with inmates or sponsors by either a Superintendent or Furlough Coordinator", .yes, .no, "be documented and made a permanent part of the inmate's furlough folder", [], (.fact "be documented and made a permanent part of the inmate's furlough folder"), .review, 17147⟩
]
def art1007 : Article := ⟨1007,"103 CMR 463.22",art1007p0⟩

-- 103 CMR 463.23 https://www.mass.gov/regulations/103-CMR-46300-furloughs
def art1008p0 : Array Rule := #[
  -- The furlough program shall be evaluated quarterly and annually as provided for in 103 CMR 111.00: Management Analysis, Survey and Evaluation, with written reports being included in the quarterly and annual reports of the Department.
  ⟨.duty, "The furlough program", .yes, .no, "be evaluated quarterly and annually as provided for in 103 CMR 111.00: Management Analysis, Survey and Evaluation, with written reports being included in the quarterly and annual reports of the Department", [], (.fact "be evaluated quarterly and annually as provided for in 103 CMR 111.00: Management Analysis, Survey and Evaluation, with written reports being included in the quarterly and annual reports of the Department"), .review, 17148⟩
]
def art1008 : Article := ⟨1008,"103 CMR 463.23",art1008p0⟩

-- 103 CMR 463.24 https://www.mass.gov/regulations/103-CMR-46300-furloughs
def art1009p0 : Array Rule := #[
  -- The Associate Commissioner of Programs and Treatment shallbe responsible for monitoring103 CMR 463.00 throughout the Department.
  ⟨.statement, "", .yes, .no, "The Associate Commissioner of Programs and Treatment shallbe responsible for monitoring103 CMR 463.00 throughout the Department.", [], (.fact "The Associate Commissioner of Programs and Treatment shallbe responsible for monitoring103 CMR 463.00 throughout the Department."), .nonoperative, 17149⟩,
  -- The Superintendent of each correctional institution shall be responsible for the implementation of 103 CMR 463.00 within the institution and for the development of any and all necessary and appropriate institution policies and procedures within the parameters established by 103 CMR 463.00.
  ⟨.duty, "The Superintendent of each correctional institution", .yes, .no, "be responsible for the implementation of 103 CMR 463.00 within the institution and for the development of any and all necessary and appropriate institution policies and procedures within the parameters established by 103 CMR 463.00", [], (.fact "be responsible for the implementation of 103 CMR 463.00 within the institution and for the development of any and all necessary and appropriate institution policies and procedures within the parameters established by 103 CMR 463.00"), .review, 17150⟩
]
def art1009 : Article := ⟨1009,"103 CMR 463.24",art1009p0⟩

-- 103 CMR 463.25 https://www.mass.gov/regulations/103-CMR-46300-furloughs
def art1010p0 : Array Rule := #[
  -- 103 CMR 463.00 shall be reviewed annually from the effective date by the Associate Commissioner of Programs and Treatment acting as the reviewing authority.
  ⟨.duty, "103 CMR 463.00", .yes, .no, "be reviewed annually from the effective date by the Associate Commissioner of Programs and Treatment acting as the reviewing authority", [], (.fact "be reviewed annually from the effective date by the Associate Commissioner of Programs and Treatment acting as the reviewing authority"), .review, 17151⟩
]
def art1010 : Article := ⟨1010,"103 CMR 463.25",art1010p0⟩

-- 103 CMR 463.26 https://www.mass.gov/regulations/103-CMR-46300-furloughs
def art1011p0 : Array Rule := #[
  -- If any article, section, subsection, clause or phrase of 103 CMR 463.00 is for any reason held to be unconstitutional, contrary to statue, in excess of the authority of the Commissioner, or otherwise inoperative, such decision shall not affect the validity of any other article, section, subsection, clause or phrase of 103 CMR 463.00.
  ⟨.ban, "section, subsection, clause or phrase of 103 CMR 463.00 is for any reason held to be unconstitutional, contrary to statue, in excess of the authority of the Commissioner, or otherwise inoperative, such decision", (.fact "If any article"), .no, "affect the validity of any other article, section, subsection, clause or phrase of 103 CMR 463.00", [], (.fact "affect the validity of any other article, section, subsection, clause or phrase of 103 CMR 463.00"), .review, 17152⟩,
  -- REGULATORY AUTHORITY 103 CMR 463.00: M.G.L. c. 124, § 1(q);
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 463.00: M.G.L. c. 124, § 1(q);", [], (.fact "REGULATORY AUTHORITY 103 CMR 463.00: M.G.L. c. 124, § 1(q);"), .nonoperative, 17153⟩,
  -- c. 127, § 90A.
  ⟨.statement, "", .yes, .no, "c. 127, § 90A.", [], (.fact "c. 127, § 90A."), .nonoperative, 17154⟩
]
def art1011 : Article := ⟨1011,"103 CMR 463.26",art1011p0⟩

-- 103 CMR 464.01 https://www.mass.gov/regulations/103-CMR-46400-employment-programs-outside-a-correctional-institution-work-release
def art1012p0 : Array Rule := #[
  -- The purpose of 103 CMR 464.00 is to establish Department of Correction (Department or DOC) guidelines governing work release programs for inmates.
  ⟨.purpose, "The", .yes, .no, "103 CMR 464.00 is to establish Department of Correction (Department or DOC) guidelines governing work release programs for inmates", [], (.fact "103 CMR 464.00 is to establish Department of Correction (Department or DOC) guidelines governing work release programs for inmates"), .review, 17155⟩,
  -- The establishment of employment programs for inmates outside correctional institutions is intended to provide inmates with the opportunity to develop positive work habits, learn new, or hone existing, skills, and to provide a means for inmates to earn and save money for use upon release or parole, all of which contribute to successful reentry of inmates into the community.
  ⟨.definition, "The establishment of employment programs for inmates outside correctional institutions is intended to provide inmates with the opportunity to develop positive work habits, learn new, or hone existing, skills, and to provide a", (.fact "upon release or parole, all of which contribute to successful reentry of inmates into the community"), .no, "for inmates to earn and save money for use", [], (.fact "for inmates to earn and save money for use"), .review, 17156⟩,
  -- Although not always feasible due to the location of a correctional institution, a work release program offers an inmate the opportunity for employment that may be sustained upon release or parole.
  ⟨.permission, "Although not always feasible due to the location of a correctional institution, a work release program offers an inmate the opportunity for employment", (.both (.fact "upon release or parole") (.fact "that")), .no, "be sustained", [], (.fact "be sustained"), .review, 17157⟩,
  -- 103 CMR 464.00 sets forth the requirements for participation in, and the procedures for, the administration of the work release program.
  ⟨.purpose, "103 CMR 464.00", .yes, .no, "the requirements for participation in, and the procedures for, the administration of the work release program", [], (.fact "the requirements for participation in, and the procedures for, the administration of the work release program"), .review, 17158⟩
]
def art1012 : Article := ⟨1012,"103 CMR 464.01",art1012p0⟩

-- 103 CMR 464.02 https://www.mass.gov/regulations/103-CMR-46400-employment-programs-outside-a-correctional-institution-work-release
def art1013p0 : Array Rule := #[
  -- 103 CMR 464.00 cancels all previous Department policy statements, bulletins, directives, orders, notices, rules or regulations regarding work release programs which are inconsistent with 103 CMR 464.00.
  ⟨.repeal, "103 CMR 464.00", .yes, .no, "all previous Department policy statements, bulletins, directives, orders, notices, rules or regulations regarding work release programs which are inconsistent with 103 CMR 464.00", [], (.fact "all previous Department policy statements, bulletins, directives, orders, notices, rules or regulations regarding work release programs which are inconsistent with 103 CMR 464.00"), .review, 17159⟩
]
def art1013 : Article := ⟨1013,"103 CMR 464.02",art1013p0⟩

-- 103 CMR 464.03 https://www.mass.gov/regulations/103-CMR-46400-employment-programs-outside-a-correctional-institution-work-release
def art1014p0 : Array Rule := #[
  -- 103 CMR 464.00 is applicable to all employees and criminally sentenced inmates eligible pursuant to M.G.L. c. 127, § 49 at correctional institutions within the Department.
  ⟨.scope, "103 CMR 464.00", .yes, .no, "to all employees and criminally sentenced inmates eligible pursuant to M.G.L. c. 127, § 49 at correctional institutions within the Department", [], (.fact "to all employees and criminally sentenced inmates eligible pursuant to M.G.L. c. 127, § 49 at correctional institutions within the Department"), .review, 17160⟩,
  -- 103 CMR 464.00 is not applicable to correctional programs operated pursuant to 103 CMR 455.00: Correctional Industries.
  ⟨.scope, "103 CMR 464.00 is not", .yes, .no, "correctional programs operated pursuant to 103 CMR 455.00: Correctional Industries", [], (.fact "correctional programs operated pursuant to 103 CMR 455.00: Correctional Industries"), .review, 17161⟩,
  -- 103 CMR 464.00 is not intended to confer any procedural or substantive rights or any private cause of action not otherwise granted by state or federal law.
  ⟨.statement, "", .yes, .no, "103 CMR 464.00 is not intended to confer any procedural or substantive rights or any private cause of action not otherwise granted by state or federal law.", [], (.fact "103 CMR 464.00 is not intended to confer any procedural or substantive rights or any private cause of action not otherwise granted by state or federal law."), .nonoperative, 17162⟩
]
def art1014 : Article := ⟨1014,"103 CMR 464.03",art1014p0⟩

-- 103 CMR 464.04 https://www.mass.gov/regulations/103-CMR-46400-employment-programs-outside-a-correctional-institution-work-release
def art1015p0 : Array Rule := #[
  -- 103 CMR 464.00 shall be maintained within the Department’s Central Policy File and shall be accessible to all Department employees.
  ⟨.duty, "103 CMR 464.00", .yes, .no, "be maintained within the Department’s Central Policy File and shall be accessible to all Department employees", [], (.both (.fact "be maintained within the Department’s Central Policy File") (.fact "be accessible to all Department employees")), .review, 17163⟩,
  -- A copy of 103 CMR 464.00 shall also be maintained in each Superintendent’s Central Policy File and at each inmate library.
  ⟨.duty, "A copy of 103 CMR 464.00", .yes, .no, "also be maintained in each Superintendent’s Central Policy File and at each inmate library", [], (.fact "also be maintained in each Superintendent’s Central Policy File and at each inmate library"), .review, 17164⟩,
  -- Internet access for this policy may be obtained at: http://www.mass.gov/eopss/law-enforce-and-cj/prisons/doc-policies/policy-list.
  ⟨.permission, "Internet access for this policy", .yes, .no, "be obtained at: http://www.mass.gov/eopss/law-enforce-and-cj/prisons/doc-policies/policy-list", [], (.fact "be obtained at: http://www.mass.gov/eopss/law-enforce-and-cj/prisons/doc-policies/policy-list"), .review, 17165⟩,
  -- (MA REG. # 1353, Dated 12-1-17)
  ⟨.statement, "", .yes, .no, "(MA REG. # 1353, Dated 12-1-17)", [], (.fact "(MA REG. # 1353, Dated 12-1-17)"), .nonoperative, 17166⟩
]
def art1015 : Article := ⟨1015,"103 CMR 464.04",art1015p0⟩

-- 103 CMR 464.05 https://www.mass.gov/regulations/103-CMR-46400-employment-programs-outside-a-correctional-institution-work-release
def art1016p0 : Array Rule := #[
  -- Classification Board. A committee of three DOC employees which make recommendations concerning an inmate’s custody level and program participation.
  ⟨.definition, "Classification Board", .yes, .no, "A committee of three DOC employees which make recommendations concerning an inmate’s custody level and program participation", [], (.fact "A committee of three DOC employees which make recommendations concerning an inmate’s custody level and program participation"), .review, 17167⟩,
  -- Commissioner. The chief executive officer of the Department.
  ⟨.definition, "Commissioner", .yes, .no, "The chief executive officer of the Department", [], (.fact "The chief executive officer of the Department"), .review, 17168⟩,
  -- Department. Department of Correction.
  ⟨.statement, "", .yes, .no, "Department. Department of Correction.", [], (.fact "Department. Department of Correction."), .nonoperative, 17169⟩,
  -- Deputy Commissioner of Clinical Services and Reentry.
  ⟨.statement, "", .yes, .no, "Deputy Commissioner of Clinical Services and Reentry.", [], (.fact "Deputy Commissioner of Clinical Services and Reentry."), .nonoperative, 17170⟩,
  -- A Department Deputy Commissioner whose duties include, but are not limited to, the management of the Classification Division, Inmate Education and Training Division, Reentry and Program Services Division, and the Health Services Division.
  ⟨.inclusion, "A Department Deputy Commissioner", (.fact "whose duties"), .no, "but are not limited to, the management of the Classification Division, Inmate Education and Training Division, Reentry and Program Services Division, and the Health Services Division", [], (.fact "but are not limited to, the management of the Classification Division, Inmate Education and Training Division, Reentry and Program Services Division, and the Health Services Division"), .review, 17171⟩,
  -- Earned Income. Income derived from a source of employment including wages, salary, and commissions, consistent with the Internal Revenue Service codes.
  ⟨.statement, "", .yes, .no, "Earned Income. Income derived from a source of employment including wages, salary, and commissions, consistent with the Internal Revenue Service codes.", [], (.fact "Earned Income. Income derived from a source of employment including wages, salary, and commissions, consistent with the Internal Revenue Service codes."), .nonoperative, 17172⟩,
  -- Employer. Any employer, either public or private, other than the Department.
  ⟨.definition, "Employer", .yes, (.fact "other than the Department"), "Any employer, either public or private", [], (.fact "Any employer, either public or private"), .review, 17173⟩,
  -- Employment Services Coordinator. The staff person, appointed by the Superintendent of a facility/institution, responsible for the operation of the work release program.
  ⟨.definition, "Employment Services Coordinator", .yes, .no, "The staff person, appointed by the Superintendent of a facility/institution, responsible for the operation of the work release program", [], (.fact "The staff person, appointed by the Superintendent of a facility/institution, responsible for the operation of the work release program"), .review, 17174⟩,
  -- Facility/Institution. A state correctional institution, or a county correctional facility.
  ⟨.statement, "", .yes, .no, "Facility/Institution. A state correctional institution, or a county correctional facility.", [], (.fact "Facility/Institution. A state correctional institution, or a county correctional facility."), .nonoperative, 17175⟩,
  -- Inmate. For the purposes of 103 CMR 464.00, any person serving a sentence under the law or otherwise in the legal custody of the Department.
  ⟨.statement, "", .yes, .no, "Inmate. For the purposes of 103 CMR 464.00, any person serving a sentence under the law or otherwise in the legal custody of the Department.", [], (.fact "Inmate. For the purposes of 103 CMR 464.00, any person serving a sentence under the law or otherwise in the legal custody of the Department."), .nonoperative, 17176⟩,
  -- Inmate Management Systems (IMS). The Department’s automated information system that provides processing, storage and retrieval of inmate-related information needed by Department personnel and other authorized users within the criminal justice system.
  ⟨.definition, "Inmate Management Systems (IMS)", .yes, .no, "The Department’s automated information system that provides processing, storage and retrieval of inmate-related information needed by Department personnel and other authorized users within the criminal justice system", [], (.fact "The Department’s automated information system that provides processing, storage and retrieval of inmate-related information needed by Department personnel and other authorized users within the criminal justice system"), .review, 17177⟩,
  -- Superintendent. The chief administrative officer of a state correctional institution.
  ⟨.definition, "Superintendent", .yes, .no, "The chief administrative officer of a state correctional institution", [], (.fact "The chief administrative officer of a state correctional institution"), .review, 17178⟩,
  -- Work Release. The release of an inmate into the community for the purpose of participating in a work release program.
  ⟨.definition, "Work Release", .yes, .no, "The release of an inmate into the community for the purpose of participating in a work release program", [], (.fact "The release of an inmate into the community for the purpose of participating in a work release program"), .review, 17179⟩,
  -- Work Release Program. Any program, established pursuant to M.G.L. c. 127, § 49, which is designed to provide inmates with an opportunity to earn compensation, to render services on a volunteer basis, or to attend interviews or counseling sessions designed to secure or continue employment opportunities.
  ⟨.definition, "Work Release Program", .yes, .no, "Any program, established pursuant to M.G.L. c. 127, § 49, which is designed to provide inmates with an opportunity to earn compensation, to render services on a volunteer basis, or to attend interviews or counseling sessions designed to secure or continue employment opportunities", [], (.fact "Any program, established pursuant to M.G.L. c. 127, § 49, which is designed to provide inmates with an opportunity to earn compensation, to render services on a volunteer basis, or to attend interviews or counseling sessions designed to secure or continue employment opportunities"), .review, 17180⟩
]
def art1016 : Article := ⟨1016,"103 CMR 464.05",art1016p0⟩

-- 103 CMR 464.06 https://www.mass.gov/regulations/103-CMR-46400-employment-programs-outside-a-correctional-institution-work-release
def art1017p0 : Array Rule := #[
  -- Work Release activities include employment, job interviews, transportation to and from the place of employment or job interview, and any other outside employment activities including volunteer work, approved by the Superintendent.
  ⟨.inclusion, "Work Release activities", .yes, .no, "employment, job interviews, transportation to and from the place of employment or job interview, and any other outside employment activities including volunteer work, approved by the Superintendent", [], (.fact "employment, job interviews, transportation to and from the place of employment or job interview, and any other outside employment activities including volunteer work, approved by the Superintendent"), .review, 17181⟩
]
def art1017 : Article := ⟨1017,"103 CMR 464.06",art1017p0⟩

-- 103 CMR 464.07 https://www.mass.gov/regulations/103-CMR-46400-employment-programs-outside-a-correctional-institution-work-release
def art1018p0 : Array Rule := #[
  -- To be eligible for participation in work release programs, an inmate must be within 18 months of parole eligibility, have completed any mandatory portion of his or her sentence, have attained pre-release status, and be otherwise eligible under M.G.L. c. 127, § 49 and other applicable laws.
  ⟨.duty, "To be eligible for participation in work release programs, an inmate", .yes, .no, "be within 18 months of parole eligibility, have completed any mandatory portion of his or her sentence, have attained pre-release status, and be otherwise eligible under M.G.L. c. 127, § 49 and other applicable laws", [⟨"within 18 months",.le,18,1,"month"⟩], (.fact "be within 18 months of parole eligibility, have completed any mandatory portion of his or her sentence, have attained pre-release status, and be otherwise eligible under M.G.L. c. 127, § 49 and other applicable laws"), .review, 17182⟩
]
def art1018 : Article := ⟨1018,"103 CMR 464.07",art1018p0⟩

-- 103 CMR 464.08 https://www.mass.gov/regulations/103-CMR-46400-employment-programs-outside-a-correctional-institution-work-release
def art1019p0 : Array Rule := #[
  -- (1) The review of an eligible inmate for work release shall be conducted in accordance with 103 CMR 420.00: Classification, and shall be approved by the Superintendent or designee.
  ⟨.duty, "The review of an eligible inmate for work release", .yes, .no, "be conducted in accordance with 103 CMR 420.00: Classification, and shall be approved by the Superintendent or designee", [], (.both (.fact "be conducted in accordance with 103 CMR 420.00: Classification,") (.fact "be approved by the Superintendent or designee")), .review, 17183⟩,
  -- (2) Any inmate may appeal a work release decision in accordance with 103 CMR 420.00: Classification.
  ⟨.permission, "Any inmate", .yes, .no, "appeal a work release decision in accordance with 103 CMR 420.00: Classification", [], (.fact "appeal a work release decision in accordance with 103 CMR 420.00: Classification"), .review, 17184⟩,
  -- (3) Within 14 days of transfer to pre-release status, staff shall recommend to the Superintendent or designee, via the classification process, whether an inmate is suitable for work release.
  ⟨.duty, "staff", (.fact "Within 14 days of transfer to pre-release status"), .no, "recommend to the Superintendent or designee, via the classification process, whether an inmate is suitable for work release", [⟨"Within 14 days",.le,14,1,"day"⟩], (.fact "recommend to the Superintendent or designee, via the classification process, whether an inmate is suitable for work release"), .review, 17185⟩
]
def art1019 : Article := ⟨1019,"103 CMR 464.08",art1019p0⟩

-- 103 CMR 464.09 https://www.mass.gov/regulations/103-CMR-46400-employment-programs-outside-a-correctional-institution-work-release
def art1020p0 : Array Rule := #[
  -- (1) An inmate participating in a work release program remains in the Department’s custody and is subject to the Department’s rules and regulations, as well as those of the facility/institution where he or she is incarcerated, during the period of his or her participation in the program.
  ⟨.statement, "", .yes, .no, "(1) An inmate participating in a work release program remains in the Department’s custody and is subject to the Department’s rules and regulations, as well as those of the facility/institution where he or she is incarcerated, during the period of his or her participation in the program.", [], (.fact "(1) An inmate participating in a work release program remains in the Department’s custody and is subject to the Department’s rules and regulations, as well as those of the facility/institution where he or she is incarcerated, during the period of his or her participation in the program."), .nonoperative, 17186⟩,
  -- (2) Inmates participating in work release programs may be incarcerated in state correctional institutions, county correctional facilities, or community contract beds, subject to approval by the Commissioner.
  ⟨.permission, "Inmates participating in work release programs", (.fact "subject to approval by the Commissioner"), .no, "be incarcerated in state correctional institutions, county correctional facilities, or community contract beds", [], (.fact "be incarcerated in state correctional institutions, county correctional facilities, or community contract beds"), .review, 17187⟩,
  -- (3) No inmate shall be assigned to employment in the performance of a federal contract unless the following terms and conditions of United States Executive Order #11755, December 29, 1973, as amended by United States Executive Order #12608, September 9, 1987, and United States Executive Order #12943, December 13, 1994 are met:
  ⟨.ban, "inmate", .yes, (.fact "unless the following terms and conditions of United States Executive Order #11755, December 29, 1973, as amended by United States Executive Order #12608, September 9, 1987, and United States Executive Order #12943, December 13, 1994 are met"), "be assigned to employment in the performance of a federal contract", [], (.fact "be assigned to employment in the performance of a federal contract"), .review, 17188⟩,
  -- (a) The inmate is paid or is in an approved work training program on a voluntary basis;
  ⟨.statement, "", .yes, .no, "(a) The inmate is paid or is in an approved work training program on a voluntary basis;", [], (.fact "(a) The inmate is paid or is in an approved work training program on a voluntary basis;"), .nonoperative, 17189⟩,
  -- (b) Representatives of the involved local union central bodies or similar involved labor union organizations have been consulted;
  ⟨.statement, "", .yes, .no, "(b) Representatives of the involved local union central bodies or similar involved labor union organizations have been consulted;", [], (.fact "(b) Representatives of the involved local union central bodies or similar involved labor union organizations have been consulted;"), .nonoperative, 17190⟩,
  -- (c) Such paid employment shall not result in the displacement of employed workers, or be applied in skills, crafts or trades of which there is a surplus of available gainful labor in the locality, or impair existing contracts for services;
  ⟨.ban, "Such paid employment", .yes, .no, "result in the displacement of employed workers, or be applied in skills, crafts or trades of which there is a surplus of available gainful labor in the locality, or impair existing contracts for services", [], (.fact "result in the displacement of employed workers, or be applied in skills, crafts or trades of which there is a surplus of available gainful labor in the locality, or impair existing contracts for services"), .review, 17191⟩,
  -- and (d) The rates of pay and other conditions of employment shall not be less than those paid or provided for work of a similar nature in the locality in which the work is being performed.
  ⟨.ban, "and (d) The rates of pay and other conditions of employment", .yes, .no, "be less than those paid or provided for work of a similar nature in the locality in which the work is being performed", [], (.fact "be less than those paid or provided for work of a similar nature in the locality in which the work is being performed"), .review, 17192⟩,
  -- (e) The United States Attorney General has certified that the work release laws and/or regulations of the Commonwealth are in conformity of the aforementioned United States Executive Orders.
  ⟨.statement, "", .yes, .no, "(e) The United States Attorney General has certified that the work release laws and/or regulations of the Commonwealth are in conformity of the aforementioned United States Executive Orders.", [], (.fact "(e) The United States Attorney General has certified that the work release laws and/or regulations of the Commonwealth are in conformity of the aforementioned United States Executive Orders."), .nonoperative, 17193⟩,
  -- (4) Prior to hiring, each inmate shall inform his or her employer or prospective employer that he or she is in a work release program of the Department.
  ⟨.duty, "Prior to hiring, each inmate", .yes, .no, "inform his or her employer or prospective employer that he or she is in a work release program of the Department", [], (.fact "inform his or her employer or prospective employer that he or she is in a work release program of the Department"), .review, 17194⟩,
  -- (5) An inmate may not be hired or assigned at a work place where there exists any strike or work stoppage arising from a labor dispute of any kind.
  ⟨.ban, "An inmate", (.fact "where there exists any strike or work stoppage arising from a labor dispute of any kind"), .no, "be hired or assigned at a work place", [], (.fact "be hired or assigned at a work place"), .review, 17195⟩,
  -- (6) The rates of pay and other conditions of employment for an inmate participating in work release programs shall be the same as those paid or required in the locality in which the work is performed, provided that no inmate employed by an agency of the Commonwealth shall be subject to M.G.L. c. 30, §§ 9A and 9B or c. 31.
  ⟨.construction, "The rates of pay and other conditions of employment for an inmate participating in work release programs", (.fact "provided that no inmate employed by an agency of the Commonwealth shall be subject to M.G.L. c. 30, §§ 9A and 9B or c. 31"), .no, "be the same as those paid or required in the locality in which the work is performed", [], (.fact "be the same as those paid or required in the locality in which the work is performed"), .review, 17196⟩,
  -- (7) The Superintendent or designee shall approve Community Release Permits via the designated IMS screens prior to any work related release.
  ⟨.duty, "The Superintendent or designee", .yes, .no, "approve Community Release Permits via the designated IMS screens prior to any work related release", [], (.fact "approve Community Release Permits via the designated IMS screens prior to any work related release"), .draft, 17197⟩
]
def art1020 : Article := ⟨1020,"103 CMR 464.09",art1020p0⟩

-- 103 CMR 464.10 https://www.mass.gov/regulations/103-CMR-46400-employment-programs-outside-a-correctional-institution-work-release
def art1021p0 : Array Rule := #[
  -- (1) Prior to approving an inmate for employment at a particular site, the Superintendent or designee shall confirm that:
  ⟨.duty, "Prior to approving an inmate for employment at a particular site, the Superintendent or designee", .yes, .no, "confirm that", [], (.fact "confirm that"), .review, 17198⟩,
  -- (a) A job has actually been offered;
  ⟨.statement, "", .yes, .no, "(a) A job has actually been offered;", [], (.fact "(a) A job has actually been offered;"), .nonoperative, 17199⟩,
  -- (b) The employer is a legitimate organization;
  ⟨.statement, "", .yes, .no, "(b) The employer is a legitimate organization;", [], (.fact "(b) The employer is a legitimate organization;"), .nonoperative, 17200⟩,
  -- (c) The work site does not present a threat to public safety or the inmate;
  ⟨.statement, "", .yes, .no, "(c) The work site does not present a threat to public safety or the inmate;", [], (.fact "(c) The work site does not present a threat to public safety or the inmate;"), .nonoperative, 17201⟩,
  -- and (d) The inmate is suitable for the job;
  ⟨.statement, "", .yes, .no, "and (d) The inmate is suitable for the job;", [], (.fact "and (d) The inmate is suitable for the job;"), .nonoperative, 17202⟩,
  -- (e) The Employment Services Coordinator or his or her designee has conducted an in-person interview of the prospective employer, except that phone interviews will be permitted when employers previously have been part of the work release program.
  ⟨.procedure, "The Employment Services Coordinator or his or her designee has conducted an in-person interview of the prospective employer", (.fact "when employers previously have been part of the work release program"), (.fact "except that phone interviews"), "be permitted", [], (.fact "be permitted"), .review, 17203⟩,
  -- The interview shall include, but not be limited to, reviewing the conditions of the inmate's employment, providing an orientation for the prospective employer of the work release program and its procedures and regulations (the orientation shall be documented and maintained by the institution);
  ⟨.inclusion, "The interview", .yes, .no, "but not be limited to, reviewing the conditions of the inmate's employment, providing an orientation for the prospective employer of the work release program and its procedures and regulations (the orientation shall be documented and maintained by the institution)", [], (.fact "but not be limited to, reviewing the conditions of the inmate's employment, providing an orientation for the prospective employer of the work release program and its procedures and regulations (the orientation shall be documented and maintained by the institution)"), .review, 17204⟩,
  -- (f) The prospective employer has satisfactorily completed and signed an Employment Agreement Form.
  ⟨.statement, "", .yes, .no, "(f) The prospective employer has satisfactorily completed and signed an Employment Agreement Form.", [], (.fact "(f) The prospective employer has satisfactorily completed and signed an Employment Agreement Form."), .nonoperative, 17205⟩,
  -- The signed form shall be maintained in the inmate's six-part folder after all necessary information has been entered in the designated IMS screens;
  ⟨.duty, "The signed form", .yes, .no, "be maintained in the inmate's six-part folder after all necessary information has been entered in the designated IMS screens", [], (.fact "be maintained in the inmate's six-part folder after all necessary information has been entered in the designated IMS screens"), .review, 17206⟩,
  -- (g) The local police, in the community where the inmate will be employed, have received notification that the inmate will be so employed.
  ⟨.procedure, "The local police, in the community", (.fact "where the inmate"), .no, "be employed, have received notification that the inmate will be so employed", [], (.fact "be employed, have received notification that the inmate will be so employed"), .review, 17207⟩,
  -- Police notifications shall be documented in the designated IMS screens and a copy of the notification maintained in the inmate's six part folder.
  ⟨.duty, "Police notifications", .yes, .no, "be documented in the designated IMS screens and a copy of the notification maintained in the inmate's six part folder", [], (.fact "be documented in the designated IMS screens and a copy of the notification maintained in the inmate's six part folder"), .review, 17208⟩,
  -- (2) An inmate, approved for participation in a work release program, shall receive an orientation to the rules and regulations concerning community release, and shall signify his or her understanding by signing a Community Release Agreement.
  ⟨.duty, "An inmate, approved for participation in a work release program", .yes, .no, "receive an orientation to the rules and regulations concerning community release, and shall signify his or her understanding by signing a Community Release Agreement", [], (.both (.fact "receive an orientation to the rules and regulations concerning community release,") (.fact "signify his or her understanding by signing a Community Release Agreement")), .review, 17209⟩,
  -- An entry into the designated IMS screens shall be made and the Community Release Agreement filed in the inmate's six-part folder.
  ⟨.duty, "An entry into the designated IMS screens", .yes, .no, "be made and the Community Release Agreement filed in the inmate's six-part folder", [], (.fact "be made and the Community Release Agreement filed in the inmate's six-part folder"), .review, 17210⟩,
  -- (3) An inmate approved for participation in a work release program shall meet with the Employment Services Coordinator or designee who shall:
  ⟨.duty, "An inmate approved for participation in a work release program", .yes, .no, "meet with the Employment Services Coordinator or designee who shall", [], (.fact "meet with the Employment Services Coordinator or designee who shall"), .review, 17211⟩,
  -- (a) Review the inmate’s employment background;
  ⟨.statement, "", .yes, .no, "(a) Review the inmate’s employment background;", [], (.fact "(a) Review the inmate’s employment background;"), .nonoperative, 17212⟩,
  -- (b) Assist the inmate in developing an individual employment program based on the inmate’s goals and needs;
  ⟨.statement, "", .yes, .no, "(b) Assist the inmate in developing an individual employment program based on the inmate’s goals and needs;", [], (.fact "(b) Assist the inmate in developing an individual employment program based on the inmate’s goals and needs;"), .nonoperative, 17213⟩,
  -- (c) Verify employment history when appropriate;
  ⟨.statement, "", .yes, .no, "(c) Verify employment history when appropriate;", [], (.fact "(c) Verify employment history when appropriate;"), .nonoperative, 17214⟩,
  -- (d) Refer the inmate to diagnostic services and other education and training programs as indicated;
  ⟨.statement, "", .yes, .no, "(d) Refer the inmate to diagnostic services and other education and training programs as indicated;", [], (.fact "(d) Refer the inmate to diagnostic services and other education and training programs as indicated;"), .nonoperative, 17215⟩,
  -- (e) Establish and verify appointments for interviews, applications, and other activities required for obtaining employment.
  ⟨.statement, "", .yes, .no, "(e) Establish and verify appointments for interviews, applications, and other activities required for obtaining employment.", [], (.fact "(e) Establish and verify appointments for interviews, applications, and other activities required for obtaining employment."), .nonoperative, 17216⟩,
  -- Verification of appointments shall be documented in designated IMS screens.
  ⟨.duty, "Verification of appointments", .yes, .no, "be documented in designated IMS screens", [], (.fact "be documented in designated IMS screens"), .review, 17217⟩,
  -- (4) Pursuant to M.G.L. c. 152, § 74, the Worker’s Compensation statute does not apply to “inmates of institutions performing labor under sections forty-eight to seventy-seven, inclusive of chapter one hundred and twenty-seven”.
  ⟨.exceptionRule, "Pursuant to M.G.L. c. 152, § 74, the Worker’s Compensation statute", .yes, .no, "“inmates of institutions performing labor under sections forty-eight to seventy-seven, inclusive of chapter one hundred and twenty-seven”", [], (.fact "“inmates of institutions performing labor under sections forty-eight to seventy-seven, inclusive of chapter one hundred and twenty-seven”"), .review, 17218⟩,
  -- (5) Inmates taking part in the Department’s work-release program are not eligible to collect unemployment benefits under M.G.L. c. 151A, regardless of the reason for the termination from the program.
  ⟨.exclusion, "Inmates taking part in the Department’s work-release program", .yes, .no, "to collect unemployment benefits under M.G.L. c. 151A, regardless of the reason for the termination from the program", [], (.fact "to collect unemployment benefits under M.G.L. c. 151A, regardless of the reason for the termination from the program"), .review, 17219⟩
]
def art1021 : Article := ⟨1021,"103 CMR 464.10",art1021p0⟩

-- 103 CMR 464.11 https://www.mass.gov/regulations/103-CMR-46400-employment-programs-outside-a-correctional-institution-work-release
def art1022p0 : Array Rule := #[
  -- (1) The Superintendent or a designee may authorize an eligible inmate for release by signing his or her approval on the Community Release/Permit.
  ⟨.permission, "The Superintendent or a designee", .yes, .no, "authorize an eligible inmate for release by signing his or her approval on the Community Release/Permit", [], (.fact "authorize an eligible inmate for release by signing his or her approval on the Community Release/Permit"), .review, 17220⟩,
  -- (2) The Superintendent or a designee shall ensure that a review is made of the inmate’s suitability for the specific program(s) specified on the release permit.
  ⟨.duty, "The Superintendent or a designee", .yes, .no, "ensure that a review is made of the inmate’s suitability for the specific program(s) specified on the release permit", [], (.fact "ensure that a review is made of the inmate’s suitability for the specific program(s) specified on the release permit"), .review, 17221⟩,
  -- In reviewing the inmate’s suitability, the Superintendent or designee shall take into consideration:
  ⟨.duty, "In reviewing the inmate’s suitability, the Superintendent or designee", .yes, .no, "take into consideration", [], (.fact "take into consideration"), .review, 17222⟩,
  -- (a) The program’s location; (b) Transportation costs and the inmate’s ability to pay the same;
  ⟨.statement, "", .yes, .no, "(a) The program’s location; (b) Transportation costs and the inmate’s ability to pay the same;", [], (.fact "(a) The program’s location; (b) Transportation costs and the inmate’s ability to pay the same;"), .nonoperative, 17223⟩,
  -- (c) Level of accountability; (d) The number of hours the program requires the inmate to spend in the community;
  ⟨.statement, "", .yes, .no, "(c) Level of accountability; (d) The number of hours the program requires the inmate to spend in the community;", [], (.fact "(c) Level of accountability; (d) The number of hours the program requires the inmate to spend in the community;"), .nonoperative, 17224⟩,
  -- (e) The specific conditions set by the Employment Services Coordinator or designee (e.g., check-ins, call-ins and staff field visits).
  ⟨.statement, "", .yes, .no, "(e) The specific conditions set by the Employment Services Coordinator or designee (e.g., check-ins, call-ins and staff field visits).", [], (.fact "(e) The specific conditions set by the Employment Services Coordinator or designee (e.g., check-ins, call-ins and staff field visits)."), .nonoperative, 17225⟩,
  -- Once the Superintendent or designee is satisfied as to the inmate’s suitability, he or she shall sign the work release permit.
  ⟨.duty, "Once the Superintendent or designee is satisfied as to the inmate’s suitability, he or she", .yes, .no, "sign the work release permit", [], (.fact "sign the work release permit"), .draft, 17226⟩,
  -- (3) Each inmate participating in a work release program shall read or have read to him or her the Community Release Permit, and sign the same.
  ⟨.duty, "Each inmate participating in a work release program", .yes, .no, "read or have read to him or her the Community Release Permit, and sign the same", [], (.fact "read or have read to him or her the Community Release Permit, and sign the same"), .review, 17227⟩,
  -- The inmate shall carry a copy of his or her permit at all times while participating in the Work Release Program.
  ⟨.duty, "The inmate", .yes, .no, "carry a copy of his or her permit at all times while participating in the Work Release Program", [], (.fact "carry a copy of his or her permit at all times while participating in the Work Release Program"), .review, 17228⟩,
  -- The permit shall contain, at a minimum, the following information:
  ⟨.duty, "The permit", .yes, .no, "contain, at a minimum, the following information", [], (.fact "contain, at a minimum, the following information"), .review, 17229⟩,
  -- (a) The employment site’s address, telephone number and name of contact person(s);
  ⟨.statement, "", .yes, .no, "(a) The employment site’s address, telephone number and name of contact person(s);", [], (.fact "(a) The employment site’s address, telephone number and name of contact person(s);"), .nonoperative, 17230⟩,
  -- (b) The inmate’s daily departure and return times to and from the correctional facility;
  ⟨.statement, "", .yes, .no, "(b) The inmate’s daily departure and return times to and from the correctional facility;", [], (.fact "(b) The inmate’s daily departure and return times to and from the correctional facility;"), .nonoperative, 17231⟩,
  -- (c) The estimated time of arrival at the employment site and the expected time of departure;
  ⟨.statement, "", .yes, .no, "(c) The estimated time of arrival at the employment site and the expected time of departure;", [], (.fact "(c) The estimated time of arrival at the employment site and the expected time of departure;"), .nonoperative, 17232⟩,
  -- (d) The inmate’s current schedule of work hours indicating the inmate’s whereabouts at all times;
  ⟨.statement, "", .yes, .no, "(d) The inmate’s current schedule of work hours indicating the inmate’s whereabouts at all times;", [], (.fact "(d) The inmate’s current schedule of work hours indicating the inmate’s whereabouts at all times;"), .nonoperative, 17233⟩,
  -- (e) The inmate’s transportation arrangements;
  ⟨.statement, "", .yes, .no, "(e) The inmate’s transportation arrangements;", [], (.fact "(e) The inmate’s transportation arrangements;"), .nonoperative, 17234⟩,
  -- (f) The name, address and telephone number of the correctional facility where the inmate is housed;
  ⟨.statement, "", .yes, .no, "(f) The name, address and telephone number of the correctional facility where the inmate is housed;", [], (.fact "(f) The name, address and telephone number of the correctional facility where the inmate is housed;"), .nonoperative, 17235⟩,
  -- (g) Any conditions of employment as authorized/stipulated by the Employment Services Coordinator or his or her designee.
  ⟨.statement, "", .yes, .no, "(g) Any conditions of employment as authorized/stipulated by the Employment Services Coordinator or his or her designee.", [], (.fact "(g) Any conditions of employment as authorized/stipulated by the Employment Services Coordinator or his or her designee."), .nonoperative, 17236⟩,
  -- (3) The Superintendent or a designee shall ensure that the work site, specific times of employment and the name(s) of any contact person(s) are verified and shall document such verification in the Employer Agreement Information/Verification Date.
  ⟨.duty, "The Superintendent or a designee", .yes, .no, "ensure that the work site, specific times of employment and the name(s) of any contact person(s) are verified and shall document such verification in the Employer Agreement Information/Verification Date", [], (.both (.fact "ensure that the work site, specific times of employment and the name(s) of any contact person(s) are verified") (.fact "document such verification in the Employer Agreement Information/Verification Date")), .review, 17237⟩
]
def art1022 : Article := ⟨1022,"103 CMR 464.11",art1022p0⟩

-- 103 CMR 464.12 https://www.mass.gov/regulations/103-CMR-46400-employment-programs-outside-a-correctional-institution-work-release
def art1023p0 : Array Rule := #[
  -- (1) Inmates participating in a work release program shall immediately report all changes in the conditions of their employment to the Employment Services Coordinator or his or her designee.
  ⟨.duty, "Inmates participating in a work release program", .yes, .no, "immediately report all changes in the conditions of their employment to the Employment Services Coordinator or his or her designee", [], (.fact "immediately report all changes in the conditions of their employment to the Employment Services Coordinator or his or her designee"), .review, 17238⟩,
  -- Changes to be reported include, but are not limited to, the following:
  ⟨.inclusion, "Changes to be reported", .yes, .no, "but are not limited to, the following", [], (.fact "but are not limited to, the following"), .review, 17239⟩,
  -- (a) Rate of pay; (b) Supervisor; (c) Days off;
  ⟨.statement, "", .yes, .no, "(a) Rate of pay; (b) Supervisor; (c) Days off;", [], (.fact "(a) Rate of pay; (b) Supervisor; (c) Days off;"), .nonoperative, 17240⟩,
  -- (d) Work schedule; (e) Vacations;
  ⟨.statement, "", .yes, .no, "(d) Work schedule; (e) Vacations;", [], (.fact "(d) Work schedule; (e) Vacations;"), .nonoperative, 17241⟩,
  -- (f) Holidays; (g) Personal days; (h) Telephone numbers;
  ⟨.statement, "", .yes, .no, "(f) Holidays; (g) Personal days; (h) Telephone numbers;", [], (.fact "(f) Holidays; (g) Personal days; (h) Telephone numbers;"), .nonoperative, 17242⟩,
  -- (i) Financial deductions (See 103 CMR 405.08: Mandatory Work Release Deductions and 405.09: Voluntary Work Release Deductions);
  ⟨.statement, "", .yes, .no, "(i) Financial deductions (See 103 CMR 405.08: Mandatory Work Release Deductions and 405.09: Voluntary Work Release Deductions);", [], (.fact "(i) Financial deductions (See 103 CMR 405.08: Mandatory Work Release Deductions and 405.09: Voluntary Work Release Deductions);"), .nonoperative, 17243⟩,
  -- (j) Any work-related injuries. (2) An inmate must have prior approval from the appropriate facility/institution staff in order to perform overtime work or otherwise extend his or her release time.
  ⟨.duty, "Any work-related injuries. (2) An inmate", .yes, .no, "have prior approval from the appropriate facility/institution staff in order to perform overtime work or otherwise extend his or her release time", [], (.fact "have prior approval from the appropriate facility/institution staff in order to perform overtime work or otherwise extend his or her release time"), .review, 17244⟩,
  -- Prior to approving the extension, facility/institution staff shall verify with the work site contact person whether overtime is available.
  ⟨.duty, "Prior to approving the extension, facility/institution staff", .yes, .no, "verify with the work site contact person whether overtime is available", [], (.fact "verify with the work site contact person whether overtime is available"), .draft, 17245⟩,
  -- Changes and approvals shall be documented in IMS by the Employment Services Coordinator or designee.
  ⟨.duty, "Changes and approvals", .yes, .no, "be documented in IMS by the Employment Services Coordinator or designee", [], (.fact "be documented in IMS by the Employment Services Coordinator or designee"), .review, 17246⟩,
  -- (3) In the event of an accident on the job, the inmate or his or her work supervisor shall notify the appropriate facility/institution staff of the extent of injury and action taken.
  ⟨.duty, "In the event of an accident on the job, the inmate or his or her work supervisor", .yes, .no, "notify the appropriate facility/institution staff of the extent of injury and action taken", [], (.fact "notify the appropriate facility/institution staff of the extent of injury and action taken"), .review, 17247⟩,
  -- Should the inmate require hospital treatment, staff shall notify the appropriate health services unit or health services duty officer of all pertinent information regarding the accident.
  ⟨.duty, "Should the inmate require hospital treatment, staff", .yes, .no, "notify the appropriate health services unit or health services duty officer of all pertinent information regarding the accident", [], (.fact "notify the appropriate health services unit or health services duty officer of all pertinent information regarding the accident"), .review, 17248⟩,
  -- If hospitalization is required, the facility staff shall follow the procedures detailed in 103 DOC 604: Outside Hospital Relations.
  ⟨.duty, "the facility staff", (.fact "If hospitalization is required"), .no, "follow the procedures detailed in 103 DOC 604: Outside Hospital Relations", [], (.fact "follow the procedures detailed in 103 DOC 604: Outside Hospital Relations"), .draft, 17249⟩,
  -- (4) Inmates shall not be allowed to work as follows:
  ⟨.ban, "Inmates", .yes, .no, "be allowed to work as follows", [], (.fact "be allowed to work as follows"), .review, 17250⟩,
  -- (a) At commission based sales/wages;
  ⟨.statement, "", .yes, .no, "(a) At commission based sales/wages;", [], (.fact "(a) At commission based sales/wages;"), .nonoperative, 17251⟩,
  -- (b) In caretaking/counseling positions with children;
  ⟨.statement, "", .yes, .no, "(b) In caretaking/counseling positions with children;", [], (.fact "(b) In caretaking/counseling positions with children;"), .nonoperative, 17252⟩,
  -- (c) At businesses owned or operated by family members of the inmate;
  ⟨.statement, "", .yes, .no, "(c) At businesses owned or operated by family members of the inmate;", [], (.fact "(c) At businesses owned or operated by family members of the inmate;"), .nonoperative, 17253⟩,
  -- (d) Inmates shall not be self-employed.
  ⟨.ban, "Inmates", .yes, .no, "be self-employed", [], (.fact "be self-employed"), .review, 17254⟩
]
def art1023 : Article := ⟨1023,"103 CMR 464.12",art1023p0⟩

-- 103 CMR 464.13 https://www.mass.gov/regulations/103-CMR-46400-employment-programs-outside-a-correctional-institution-work-release
def art1024p0 : Array Rule := #[
  -- The procedures for processing the work release monies of inmates participating in a work release program in a state correctional facility/institution shall be as follows:
  ⟨.duty, "The procedures for processing the work release monies of inmates participating in a work release program in a state correctional facility/institution", .yes, .no, "be as follows", [], (.fact "be as follows"), .review, 17255⟩,
  -- (a) The employer shall, in accordance with the Employment Agreement Form mail or deliver the inmate’s pay and statement of earnings to the facility/institution Treasurer.
  ⟨.duty, "The employer", .yes, .no, "in accordance with the Employment Agreement Form mail or deliver the inmate’s pay and statement of earnings to the facility/institution Treasurer", [], (.fact "in accordance with the Employment Agreement Form mail or deliver the inmate’s pay and statement of earnings to the facility/institution Treasurer"), .review, 17256⟩,
  -- (b) The employer shall deduct applicable federal, state, and local taxes, and any court ordered wage garnishments.
  ⟨.duty, "The employer", .yes, .no, "deduct applicable federal, state, and local taxes, and any court ordered wage garnishments", [], (.fact "deduct applicable federal, state, and local taxes, and any court ordered wage garnishments"), .review, 17257⟩,
  -- The employer shall indicate these deductions on the check or check stub.
  ⟨.duty, "The employer", .yes, .no, "indicate these deductions on the check or check stub", [], (.fact "indicate these deductions on the check or check stub"), .review, 17258⟩,
  -- (c) An inmate shall not take cash advances or loans from his or her wages for a payroll savings plan, bonds, or any other deductions unless such deductions are directly related to his or her work, such as uniforms, or union dues, and approved in advance by the Superintendent.
  ⟨.ban, "An inmate", .yes, (.fact "unless such deductions are directly related to his or her work, such as uniforms, or union dues, and approved in advance by the Superintendent"), "take cash advances or loans from his or her wages for a payroll savings plan, bonds, or any other deductions", [], (.fact "take cash advances or loans from his or her wages for a payroll savings plan, bonds, or any other deductions"), .review, 17259⟩,
  -- (d) The Treasurer shall make deductions from the inmate’s paycheck in accordance with 103 CMR 405.08: Mandatory Work Release Deductions and 405.09: Voluntary Work Release Deductions.
  ⟨.duty, "The Treasurer", .yes, .no, "make deductions from the inmate’s paycheck in accordance with 103 CMR 405.08: Mandatory Work Release Deductions and 405.09: Voluntary Work Release Deductions", [], (.fact "make deductions from the inmate’s paycheck in accordance with 103 CMR 405.08: Mandatory Work Release Deductions and 405.09: Voluntary Work Release Deductions"), .review, 17260⟩,
  -- (e) Each facility/institution shall encourage inmate savings to assist in successful reentry upon release in accordance with 103 CMR 405.00: Inmate Funds.
  ⟨.duty, "Each facility/institution", (.fact "upon release in accordance with 103 CMR 405.00: Inmate Funds"), .no, "encourage inmate savings to assist in successful reentry", [], (.fact "encourage inmate savings to assist in successful reentry"), .draft, 17261⟩,
  -- (7) A record of all transactions shall be maintained in accordance with 103 CMR 405.00: Inmate Funds.
  ⟨.duty, "A record of all transactions", .yes, .no, "be maintained in accordance with 103 CMR 405.00: Inmate Funds", [], (.fact "be maintained in accordance with 103 CMR 405.00: Inmate Funds"), .review, 17262⟩
]
def art1024 : Article := ⟨1024,"103 CMR 464.13",art1024p0⟩

-- 103 CMR 464.14 https://www.mass.gov/regulations/103-CMR-46400-employment-programs-outside-a-correctional-institution-work-release
def art1025p0 : Array Rule := #[
  -- (1) Inmates who do not report to work as a result of illness shall:
  ⟨.duty, "Inmates", (.fact "who do not report to work as a result of illness"), .no, "(1) Inmates who do not report to work as a result of illness shall:", [], (.fact "(1) Inmates who do not report to work as a result of illness shall:"), .review, 17263⟩,
  -- (a) Notify the designated staff of the facility/institution prior to the departure time of his or her work release permit;
  ⟨.statement, "", .yes, .no, "(a) Notify the designated staff of the facility/institution prior to the departure time of his or her work release permit;", [], (.fact "(a) Notify the designated staff of the facility/institution prior to the departure time of his or her work release permit;"), .nonoperative, 17264⟩,
  -- (b) Notify his or her employer in accordance with the employment procedures at the work site;
  ⟨.statement, "", .yes, .no, "(b) Notify his or her employer in accordance with the employment procedures at the work site;", [], (.fact "(b) Notify his or her employer in accordance with the employment procedures at the work site;"), .nonoperative, 17265⟩,
  -- and, (c) Adhere to any facility/institution rules and regulations regarding such absences;
  ⟨.statement, "", .yes, .no, "and, (c) Adhere to any facility/institution rules and regulations regarding such absences;", [], (.fact "and, (c) Adhere to any facility/institution rules and regulations regarding such absences;"), .nonoperative, 17266⟩,
  -- (2) Inmates who, for reasons other than illness, do not report to work as scheduled, shall:
  ⟨.duty, "Inmates", (.fact "who, for reasons do not report to work as scheduled"), (.fact "other than illness"), "(2) Inmates who, for reasons other than illness, do not report to work as scheduled, shall:", [], (.fact "(2) Inmates who, for reasons other than illness, do not report to work as scheduled, shall:"), .review, 17267⟩,
  -- (a) Notify the designated staff at the facility/institution prior to the departure time of his or her work release permit;
  ⟨.statement, "", .yes, .no, "(a) Notify the designated staff at the facility/institution prior to the departure time of his or her work release permit;", [], (.fact "(a) Notify the designated staff at the facility/institution prior to the departure time of his or her work release permit;"), .nonoperative, 17268⟩,
  -- (b) Have a legitimate reason (a visit is not considered a legitimate reason);
  ⟨.statement, "", .yes, .no, "(b) Have a legitimate reason (a visit is not considered a legitimate reason);", [], (.fact "(b) Have a legitimate reason (a visit is not considered a legitimate reason);"), .nonoperative, 17269⟩,
  -- (c) Have the approval of the designated facility/institution staff;
  ⟨.statement, "", .yes, .no, "(c) Have the approval of the designated facility/institution staff;", [], (.fact "(c) Have the approval of the designated facility/institution staff;"), .nonoperative, 17270⟩,
  -- (d) Notify his or her employer prior to the start of his or her scheduled work shift;
  ⟨.statement, "", .yes, .no, "(d) Notify his or her employer prior to the start of his or her scheduled work shift;", [], (.fact "(d) Notify his or her employer prior to the start of his or her scheduled work shift;"), .nonoperative, 17271⟩,
  -- and (e) Adhere to any facility/institution rules and regulations regarding such absences.
  ⟨.statement, "", .yes, .no, "and (e) Adhere to any facility/institution rules and regulations regarding such absences.", [], (.fact "and (e) Adhere to any facility/institution rules and regulations regarding such absences."), .nonoperative, 17272⟩
]
def art1025 : Article := ⟨1025,"103 CMR 464.14",art1025p0⟩

-- 103 CMR 464.15 https://www.mass.gov/regulations/103-CMR-46400-employment-programs-outside-a-correctional-institution-work-release
def art1026p0 : Array Rule := #[
  -- Any inmate who is considering resigning from his or her job shall first:
  ⟨.duty, "Any inmate", (.fact "who is considering resigning from his or her job"), .no, "first", [], (.fact "first"), .review, 17273⟩,
  -- (1) Discuss the situation with the Employment Services Coordinator or his or her designee.
  ⟨.statement, "", .yes, .no, "(1) Discuss the situation with the Employment Services Coordinator or his or her designee.", [], (.fact "(1) Discuss the situation with the Employment Services Coordinator or his or her designee."), .nonoperative, 17274⟩,
  -- (2) Provide reasonable notice to his or her employer of his or her intent to leave (one or two weeks as required by employer).
  ⟨.statement, "", .yes, .no, "(2) Provide reasonable notice to his or her employer of his or her intent to leave (one or two weeks as required by employer).", [], (.fact "(2) Provide reasonable notice to his or her employer of his or her intent to leave (one or two weeks as required by employer)."), .nonoperative, 17275⟩
]
def art1026 : Article := ⟨1026,"103 CMR 464.15",art1026p0⟩

-- 103 CMR 464.16 https://www.mass.gov/regulations/103-CMR-46400-employment-programs-outside-a-correctional-institution-work-release
def art1027p0 : Array Rule := #[
  -- (1) An inmate shall be declared an escapee if:
  ⟨.duty, "An inmate", (.fact "if"), .no, "be declared an escapee", [], (.fact "be declared an escapee"), .review, 17276⟩,
  -- (a) He or she leaves his or her place of employment without authorization by facility/institution staff, and does not return to his or her place of employment or to the facility/institution within two hours.
  ⟨.statement, "", .yes, .no, "(a) He or she leaves his or her place of employment without authorization by facility/institution staff, and does not return to his or her place of employment or to the facility/institution within two hours.", [], (.fact "(a) He or she leaves his or her place of employment without authorization by facility/institution staff, and does not return to his or her place of employment or to the facility/institution within two hours."), .nonoperative, 17277⟩,
  -- (b) He or she does not arrive at the location specified on his or her Community Release Permit by the scheduled time, and does not arrive there or return to the facility/institution within two hours.
  ⟨.statement, "", .yes, .no, "(b) He or she does not arrive at the location specified on his or her Community Release Permit by the scheduled time, and does not arrive there or return to the facility/institution within two hours.", [], (.fact "(b) He or she does not arrive at the location specified on his or her Community Release Permit by the scheduled time, and does not arrive there or return to the facility/institution within two hours."), .nonoperative, 17278⟩,
  -- (c) He or she does not return to the facility/institution within two hours after having been ordered to do so.
  ⟨.statement, "", .yes, .no, "(c) He or she does not return to the facility/institution within two hours after having been ordered to do so.", [], (.fact "(c) He or she does not return to the facility/institution within two hours after having been ordered to do so."), .nonoperative, 17279⟩,
  -- (d) He or she fails to return to the facility/institution within two hours of his or her scheduled return time.
  ⟨.statement, "", .yes, .no, "(d) He or she fails to return to the facility/institution within two hours of his or her scheduled return time.", [], (.fact "(d) He or she fails to return to the facility/institution within two hours of his or her scheduled return time."), .nonoperative, 17280⟩,
  -- (2) Notwithstanding 103 CMR 464.16(1)(a) through (d), an inmate may be declared an escapee at any time if, in the opinion of the Superintendent or designee, there is enough evidence to reasonably assume that the inmate has escaped.
  ⟨.permission, "an inmate", (.both (.fact "Notwithstanding 103 CMR 464.16(1)(a) through (d)") (.fact "if, in the opinion of the Superintendent or designee, there is enough evidence to reasonably assume that the inmate has escaped")), .no, "be declared an escapee at any time", [], (.fact "be declared an escapee at any time"), .review, 17281⟩,
  -- (3) In the event that an inmate is declared an escapee under 103 CMR 464.16, the escape procedures outlined in 103 DOC 550: Escape Procedures, shall be followed.
  ⟨.duty, "the escape procedures outlined in 103 DOC 550: Escape Procedures", (.fact "In the event that an inmate is declared an escapee under 103 CMR 464.16"), .no, "be followed", [], (.fact "be followed"), .review, 17282⟩,
  -- Such procedures shall include notification of the inmate’s employer.
  ⟨.inclusion, "Such procedures", .yes, .no, "notification of the inmate’s employer", [], (.fact "notification of the inmate’s employer"), .draft, 17283⟩
]
def art1027 : Article := ⟨1027,"103 CMR 464.16",art1027p0⟩

-- 103 CMR 464.17 https://www.mass.gov/regulations/103-CMR-46400-employment-programs-outside-a-correctional-institution-work-release
def art1028p0 : Array Rule := #[
  -- To ensure accountability practices and proper documentation, each institution’s Employment Services Coordinator and/or security staff shall comply with the following:
  ⟨.duty, "To ensure accountability practices and proper documentation, each institution’s Employment Services Coordinator and/or security staff", .yes, .no, "comply with the following", [], (.fact "comply with the following"), .review, 17284⟩,
  -- (a) Verification and documentation of all appointments, schedules, program sites, transportation and contact person(s).
  ⟨.statement, "", .yes, .no, "(a) Verification and documentation of all appointments, schedules, program sites, transportation and contact person(s).", [], (.fact "(a) Verification and documentation of all appointments, schedules, program sites, transportation and contact person(s)."), .nonoperative, 17285⟩,
  -- (b) Documentation and retention in the inmate’s six-part folder of all signed community release agreements, signed work release agreements, police notifications, permits and any correspondence from the employer.
  ⟨.statement, "", .yes, .no, "(b) Documentation and retention in the inmate’s six-part folder of all signed community release agreements, signed work release agreements, police notifications, permits and any correspondence from the employer.", [], (.fact "(b) Documentation and retention in the inmate’s six-part folder of all signed community release agreements, signed work release agreements, police notifications, permits and any correspondence from the employer."), .nonoperative, 17286⟩,
  -- (c) The Employment Services Coordinator or his or her designee shall maintain all work release related IMS screens.
  ⟨.duty, "The Employment Services Coordinator or his or her designee", .yes, .no, "maintain all work release related IMS screens", [], (.fact "maintain all work release related IMS screens"), .draft, 17287⟩,
  -- (d) Physical spot checks shall be conducted at least once per month.
  ⟨.duty, "Physical spot checks", .yes, .no, "be conducted at least once per month", [], (.fact "be conducted at least once per month"), .review, 17288⟩,
  -- Telephone checks shall be made at the discretion of the Superintendent.
  ⟨.duty, "Telephone checks", .yes, .no, "be made at the discretion of the Superintendent", [], (.fact "be made at the discretion of the Superintendent"), .review, 17289⟩,
  -- All checks shall be documented in the designated IMS screen.
  ⟨.duty, "All checks", .yes, .no, "be documented in the designated IMS screen", [], (.fact "be documented in the designated IMS screen"), .review, 17290⟩,
  -- (e) The designated IMS screens shall be reviewed on a regular basis to determine if any inmates are past due for a telephone call in or return to the facility/institution.
  ⟨.duty, "The designated IMS screens", (.fact "if any inmates are past due for a telephone call in or return to the facility/institution"), .no, "be reviewed on a regular basis to determine", [], (.fact "be reviewed on a regular basis to determine"), .review, 17291⟩
]
def art1028 : Article := ⟨1028,"103 CMR 464.17",art1028p0⟩

-- 103 CMR 464.18 https://www.mass.gov/regulations/103-CMR-46400-employment-programs-outside-a-correctional-institution-work-release
def art1029p0 : Array Rule := #[
  -- The Research Division shall report descriptive statistics annually on the work release program with comparisons to the previous year, where relevant.
  ⟨.duty, "The Research Division", (.fact "where relevant"), .no, "report descriptive statistics annually on the work release program with comparisons to the previous year", [], (.fact "report descriptive statistics annually on the work release program with comparisons to the previous year"), .draft, 17292⟩
]
def art1029 : Article := ⟨1029,"103 CMR 464.18",art1029p0⟩

-- 103 CMR 464.19 https://www.mass.gov/regulations/103-CMR-46400-employment-programs-outside-a-correctional-institution-work-release
def art1030p0 : Array Rule := #[
  -- Each Superintendent shall encourage public understanding of the work release process by sharing, whenever possible, evaluations and reports pertaining to the work release program and the benefits thereof with the community.
  ⟨.duty, "Each Superintendent", (.fact "whenever possible, evaluations and reports pertaining to the work release program and the benefits thereof with the community"), .no, "encourage public understanding of the work release process by sharing", [], (.fact "encourage public understanding of the work release process by sharing"), .review, 17293⟩
]
def art1030 : Article := ⟨1030,"103 CMR 464.19",art1030p0⟩

-- 103 CMR 464.20 https://www.mass.gov/regulations/103-CMR-46400-employment-programs-outside-a-correctional-institution-work-release
def art1031p0 : Array Rule := #[
  -- Whenever, in the opinion of the Commissioner or designee, or the Superintendent of a state correctional facility, an emergency exists which requires suspension of all or part of 103 CMR 464.00, the Commissioner or designee or the Superintendent may authorize such suspension, provided that any suspension lasting more than 48 hours must be approved by the Commissioner.
  ⟨.permission, "in the opinion of the Commissioner or designee, or the Superintendent of a state correctional facility, an emergency exists", (.both (.fact "Whenever") (.both (.fact "provided that any suspension lasting more than 48 hours must be approved by the Commissioner") (.fact "which requires suspension of all or part of 103 CMR 464.00, the Commissioner or designee or the Superintendent"))), .no, "authorize such suspension", [⟨"more than 48 hours",.gt,48,1,"hour"⟩], (.fact "authorize such suspension"), .review, 17294⟩
]
def art1031 : Article := ⟨1031,"103 CMR 464.20",art1031p0⟩

-- 103 CMR 464.21 https://www.mass.gov/regulations/103-CMR-46400-employment-programs-outside-a-correctional-institution-work-release
def art1032p0 : Array Rule := #[
  -- The Superintendent of each institution, under the direction of the Deputy Commissioner of Clinical Services and Reentry, shall implement 103 CMR 464.00, and develop procedures deemed necessary for his or her institution.
  ⟨.duty, "The Superintendent of each institution, under the direction of the Deputy Commissioner of Clinical Services and Reentry", .yes, .no, "implement 103 CMR 464.00, and develop procedures deemed necessary for his or her institution", [], (.fact "implement 103 CMR 464.00, and develop procedures deemed necessary for his or her institution"), .review, 17295⟩
]
def art1032 : Article := ⟨1032,"103 CMR 464.21",art1032p0⟩

-- 103 CMR 464.22 https://www.mass.gov/regulations/103-CMR-46400-employment-programs-outside-a-correctional-institution-work-release
def art1033p0 : Array Rule := #[
  -- 103 CMR 464.00 shall be reviewed at least annually by the Commissioner or a designee.
  ⟨.duty, "103 CMR 464.00", .yes, .no, "be reviewed at least annually by the Commissioner or a designee", [], (.fact "be reviewed at least annually by the Commissioner or a designee"), .review, 17296⟩,
  -- The party or parties conducting the review shall develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner’s written approval and shall become effective pursuant to applicable law.
  ⟨.duty, "The party or parties conducting the review", .yes, .no, "develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner’s written approval and shall become effective pursuant to applicable law", [], (.fact "develop a memorandum to the Commissioner with a copy to the Central Policy File indicating revisions, additions or deletions which shall be included for the Commissioner’s written approval and shall become effective pursuant to applicable law"), .review, 17297⟩
]
def art1033 : Article := ⟨1033,"103 CMR 464.22",art1033p0⟩

-- 103 CMR 464.23 https://www.mass.gov/regulations/103-CMR-46400-employment-programs-outside-a-correctional-institution-work-release
def art1034p0 : Array Rule := #[
  -- If any article, section, subsection, clause or phrase of 103 CMR 464.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decision shall not affect the validity of any other article, section, subsection, sentence, clause or phrase of 106 CMR 464.00.
  ⟨.ban, "section, subsection, clause or phrase of 103 CMR 464.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decision", (.fact "If any article"), .no, "affect the validity of any other article, section, subsection, sentence, clause or phrase of 106 CMR 464.00", [], (.fact "affect the validity of any other article, section, subsection, sentence, clause or phrase of 106 CMR 464.00"), .review, 17298⟩,
  -- REGULATORY AUTHORITY 103 CMR 464.00: M.G.L. c. 124, §§ 1(c) and (e).
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 464.00: M.G.L. c. 124, §§ 1(c) and (e).", [], (.fact "REGULATORY AUTHORITY 103 CMR 464.00: M.G.L. c. 124, §§ 1(c) and (e)."), .nonoperative, 17299⟩
]
def art1034 : Article := ⟨1034,"103 CMR 464.23",art1034p0⟩

-- 103 CMR 465.01 https://www.mass.gov/regulations/103-CMR-46500-education-and-training-release
def art1035p0 : Array Rule := #[
  -- The purpose of 103 CMR 465.00 is to establish rules and guidelines for education and training.
  ⟨.purpose, "The", .yes, .no, "103 CMR 465.00 is to establish rules and guidelines for education and training", [], (.fact "103 CMR 465.00 is to establish rules and guidelines for education and training"), .review, 17300⟩,
  -- Education and training release programs permit inmates within 18 months of parole eligibility or discharge, subject to approval of the Commissioner, to participate in programs of education and training outside of a correctional institution.
  ⟨.statement, "", .yes, .no, "Education and training release programs permit inmates within 18 months of parole eligibility or discharge, subject to approval of the Commissioner, to participate in programs of education and training outside of a correctional institution.", [], (.fact "Education and training release programs permit inmates within 18 months of parole eligibility or discharge, subject to approval of the Commissioner, to participate in programs of education and training outside of a correctional institution."), .nonoperative, 17301⟩,
  -- Approved inmates may thus be granted access to suitable educational and training opportunities under the conditions set forth in 103 CMR 465.00.
  ⟨.permission, "Approved inmates", .yes, .no, "thus be granted access to suitable educational and training opportunities under the conditions set forth in 103 CMR 465.00", [], (.fact "thus be granted access to suitable educational and training opportunities under the conditions set forth in 103 CMR 465.00"), .review, 17302⟩
]
def art1035 : Article := ⟨1035,"103 CMR 465.01",art1035p0⟩

-- 103 CMR 465.02 https://www.mass.gov/regulations/103-CMR-46500-education-and-training-release
def art1036p0 : Array Rule := #[
  -- 103 CMR 465.00 is issued pursuant to M.G.L. c. 124, § 1(e) and (q);
  ⟨.statement, "", .yes, .no, "103 CMR 465.00 is issued pursuant to M.G.L. c. 124, § 1(e) and (q);", [], (.fact "103 CMR 465.00 is issued pursuant to M.G.L. c. 124, § 1(e) and (q);"), .nonoperative, 17303⟩,
  -- and M.G.L. c. 127, §§ 48, 49, and 49A.
  ⟨.statement, "", .yes, .no, "and M.G.L. c. 127, §§ 48, 49, and 49A.", [], (.fact "and M.G.L. c. 127, §§ 48, 49, and 49A."), .nonoperative, 17304⟩
]
def art1036 : Article := ⟨1036,"103 CMR 465.02",art1036p0⟩

-- 103 CMR 465.03 https://www.mass.gov/regulations/103-CMR-46500-education-and-training-release
def art1037p0 : Array Rule := #[
  -- 103 CMR 465.00 cancels allprevious Department policy statements, bulletins, directives orders, notices, rules or regulations regarding education and training release programs.
  ⟨.repeal, "103 CMR 465.00", .yes, .no, "allprevious Department policy statements, bulletins, directives orders, notices, rules or regulations regarding education and training release programs", [], (.fact "allprevious Department policy statements, bulletins, directives orders, notices, rules or regulations regarding education and training release programs"), .review, 17305⟩
]
def art1037 : Article := ⟨1037,"103 CMR 465.03",art1037p0⟩

-- 103 CMR 465.04 https://www.mass.gov/regulations/103-CMR-46500-education-and-training-release
def art1038p0 : Array Rule := #[
  -- 103 CMR 465.00 applies to all level one and two state correctional institutions, contract facilities, and programs in which inmates committed to the state correctional system are confined unless otherwise specified by the terms of a contract or other written agreement with the Commissioner of Correction.
  ⟨.scope, "103 CMR 465.00", .yes, (.fact "unless otherwise specified by the terms of a contract or other written agreement with the Commissioner of Correction"), "all level one and two state correctional institutions, contract facilities, and programs in which inmates committed to the state correctional system are confined", [], (.fact "all level one and two state correctional institutions, contract facilities, and programs in which inmates committed to the state correctional system are confined"), .review, 17306⟩
]
def art1038 : Article := ⟨1038,"103 CMR 465.04",art1038p0⟩

-- 103 CMR 465.05 https://www.mass.gov/regulations/103-CMR-46500-education-and-training-release
def art1039p0 : Array Rule := #[
  -- 103 CMR 465.00 shall be maintained within the Central Policy File of the Department and shall be accessible to all Department employees and inmates.
  ⟨.duty, "103 CMR 465.00", .yes, .no, "be maintained within the Central Policy File of the Department and shall be accessible to all Department employees and inmates", [], (.both (.fact "be maintained within the Central Policy File of the Department") (.fact "be accessible to all Department employees and inmates")), .review, 17307⟩,
  -- A copy of 103 CMR 465.00 shall be maintained in each superintendent's Central Policy File and at each inmate library.
  ⟨.duty, "A copy of 103 CMR 465.00", .yes, .no, "be maintained in each superintendent's Central Policy File and at each inmate library", [], (.fact "be maintained in each superintendent's Central Policy File and at each inmate library"), .review, 17308⟩
]
def art1039 : Article := ⟨1039,"103 CMR 465.05",art1039p0⟩

-- 103 CMR 465.06 https://www.mass.gov/regulations/103-CMR-46500-education-and-training-release
def art1040p0 : Array Rule := #[
  -- Classification Committee. The classificationcommittee shall consist of three correctional staff members, one of whom shall be an employee whose primary role includes security responsibilities.
  ⟨.construction, "Classification Committee. The classificationcommittee", .yes, .no, "consist of three correctional staff members, one of whom shall be an employee whose primary role includes security responsibilities", [], (.fact "consist of three correctional staff members, one of whom shall be an employee whose primary role includes security responsibilities"), .review, 17309⟩,
  -- This committee makes recommendations to the Superintendent concerning an inmate’s program participation or placement within the department.
  ⟨.statement, "", .yes, .no, "This committee makes recommendations to the Superintendent concerning an inmate’s program participation or placement within the department.", [], (.fact "This committee makes recommendations to the Superintendent concerning an inmate’s program participation or placement within the department."), .nonoperative, 17310⟩,
  -- Commissioner. The Commissioner of Correction.
  ⟨.definition, "Commissioner", .yes, .no, "The Commissioner of Correction", [], (.fact "The Commissioner of Correction"), .review, 17311⟩,
  -- Commissioner’s Designee. A Department of Correction manager who is authorized by the Commissioner to review classification board recommendations and to render final decisions for the Commissioner as the Commissioner’s designee.
  ⟨.statement, "", .yes, .no, "Commissioner’s Designee. A Department of Correction manager who is authorized by the Commissioner to review classification board recommendations and to render final decisions for the Commissioner as the Commissioner’s designee.", [], (.fact "Commissioner’s Designee. A Department of Correction manager who is authorized by the Commissioner to review classification board recommendations and to render final decisions for the Commissioner as the Commissioner’s designee."), .nonoperative, 17312⟩,
  -- Contract Facility. A facility other than a state correctional institution under contract to the Department of Correction pursuant to M.G.L. c. 127, § 49.
  ⟨.definition, "Contract Facility", .yes, (.fact "other than a state correctional institution under contract to the Department of Correction pursuant to M.G.L. c. 127, § 49"), "A facility", [], (.fact "A facility"), .review, 17313⟩,
  -- Correctional Program Officer. A Department of Correction employee who collects information obtained through inmate interviews and available casework records and presents an oral and written summary of this information to classification boards.
  ⟨.definition, "Correctional Program Officer", .yes, .no, "A Department of Correction employee who collects information obtained through inmate interviews and available casework records and presents an oral and written summary of this information to classification boards", [], (.fact "A Department of Correction employee who collects information obtained through inmate interviews and available casework records and presents an oral and written summary of this information to classification boards"), .review, 17314⟩,
  -- A correctional program officer is also responsible for monitoring an inmate’s participation and compliance with a program plan which has been recommended by a classification board, and in some correctional institutions, these officers are responsible for all inmate care and custody operations.
  ⟨.statement, "", .yes, .no, "A correctional program officer is also responsible for monitoring an inmate’s participation and compliance with a program plan which has been recommended by a classification board, and in some correctional institutions, these officers are responsible for all inmate care and custody operations.", [], (.fact "A correctional program officer is also responsible for monitoring an inmate’s participation and compliance with a program plan which has been recommended by a classification board, and in some correctional institutions, these officers are responsible for all inmate care and custody operations."), .nonoperative, 17315⟩,
  -- Education and Training Release Program.
  ⟨.statement, "", .yes, .no, "Education and Training Release Program.", [], (.fact "Education and Training Release Program."), .nonoperative, 17316⟩,
  -- Any program approved by the Assistant Deputy Commissioner of Community Corrections pursuant to M.G.L. c. 127, § 48 designed to provide academic training, vocational training or counseling outside the confines of a state correctional institution.
  ⟨.purpose, "Any program approved by the Assistant Deputy Commissioner of Community Corrections pursuant to M.G.L. c. 127, § 48", .yes, .no, "provide academic training, vocational training or counseling outside the confines of a state correctional institution", [], (.fact "provide academic training, vocational training or counseling outside the confines of a state correctional institution"), .review, 17317⟩,
  -- Educational Organization. A private or public organization conducting an education, or training program recognized by 103 CMR 465.00.
  ⟨.definition, "Educational Organization", .yes, .no, "A private or public organization conducting an education, or training program recognized by 103 CMR 465.00", [], (.fact "A private or public organization conducting an education, or training program recognized by 103 CMR 465.00"), .review, 17318⟩,
  -- Pre-release Status. An inmate within 18 months of parole eligibility or discharge who has been approved by the Commissioner or a designee for participation in education, training, or employment programs outside level one or two correctional institutions pursuant to M.G.L. c. 127, § 49.
  ⟨.definition, "Pre-release Status", .yes, .no, "An inmate within 18 months of parole eligibility or discharge who has been approved by the Commissioner or a designee for participation in education, training, or employment programs outside level one or two correctional institutions pursuant to M.G.L. c. 127, § 49", [⟨"within 18 months",.le,18,1,"month"⟩], (.fact "An inmate within 18 months of parole eligibility or discharge who has been approved by the Commissioner or a designee for participation in education, training, or employment programs outside level one or two correctional institutions pursuant to M.G.L. c. 127, § 49"), .review, 17319⟩,
  -- ProgramCoordinator. The staffmember designated by the superintendent to coordinate educationand training release programs at the facility or institution.
  ⟨.definition, "ProgramCoordinator", .yes, .no, "The staffmember designated by the superintendent to coordinate educationand training release programs at the facility or institution", [], (.fact "The staffmember designated by the superintendent to coordinate educationand training release programs at the facility or institution"), .review, 17320⟩,
  -- Program Plan. A program or a series ofprograms recommended by the correctional program officer to the classification board to address an inmate’s programmatic needs.
  ⟨.definition, "Program Plan", .yes, .no, "A program or a series ofprograms recommended by the correctional program officer to the classification board to address an inmate’s programmatic needs", [], (.fact "A program or a series ofprograms recommended by the correctional program officer to the classification board to address an inmate’s programmatic needs"), .review, 17321⟩,
  -- Stipends. Money paid to an inmate for participation in educational and training programs.
  ⟨.statement, "", .yes, .no, "Stipends. Money paid to an inmate for participation in educational and training programs.", [], (.fact "Stipends. Money paid to an inmate for participation in educational and training programs."), .nonoperative, 17322⟩,
  -- Superintendent. The chief administrative officer of a state correctional institution, a director of a contract facility, or the administrator of a county correctional facility.
  ⟨.definition, "Superintendent", .yes, .no, "The chief administrative officer of a state correctional institution, a director of a contract facility, or the administrator of a county correctional facility", [], (.fact "The chief administrative officer of a state correctional institution, a director of a contract facility, or the administrator of a county correctional facility"), .review, 17323⟩
]
def art1040 : Article := ⟨1040,"103 CMR 465.06",art1040p0⟩

-- 103 CMR 465.07 https://www.mass.gov/regulations/103-CMR-46500-education-and-training-release
def art1041p0 : Array Rule := #[
  -- To be eligible for participation in education and training release programs, an inmate:
  ⟨.statement, "", .yes, .no, "To be eligible for participation in education and training release programs, an inmate:", [], (.fact "To be eligible for participation in education and training release programs, an inmate:"), .nonoperative, 17324⟩,
  -- (1) shall be within 18 months of parole eligibility or sentence discharge date;
  ⟨.duty, "", .yes, .no, "be within 18 months of parole eligibility or sentence discharge date", [⟨"within 18 months",.le,18,1,"month"⟩], (.fact "be within 18 months of parole eligibility or sentence discharge date"), .review, 17325⟩,
  -- (2) shall be otherwise eligible under M.G.L. c. 127, § 49;
  ⟨.duty, "", .yes, .no, "be otherwise eligible under M.G.L. c. 127, § 49", [], (.fact "be otherwise eligible under M.G.L. c. 127, § 49"), .review, 17326⟩,
  -- (3) shall have completed any mandatory sentence;
  ⟨.duty, "", .yes, .no, "have completed any mandatory sentence", [], (.fact "have completed any mandatory sentence"), .review, 17327⟩,
  -- and (4) shall be approved for placement in a level one or two institution/program by the Commissioner or a designee.
  ⟨.duty, "and (4)", .yes, .no, "be approved for placement in a level one or two institution/program by the Commissioner or a designee", [], (.fact "be approved for placement in a level one or two institution/program by the Commissioner or a designee"), .review, 17328⟩,
  -- Notwithstanding the provisions listed in 103 CMR 465.07(1) through (4), any inmate identified as a sex offender, in accordance with 103 DOC 446.00, shall be ineligible for education and training release programs.
  ⟨.duty, "any inmate identified as a sex offender, in accordance with 103 DOC 446.00", (.fact "Notwithstanding the provisions listed in 103 CMR 465.07(1) through (4)"), .no, "be ineligible for education and training release programs", [], (.fact "be ineligible for education and training release programs"), .review, 17329⟩
]
def art1041 : Article := ⟨1041,"103 CMR 465.07",art1041p0⟩

-- 103 CMR 465.08 https://www.mass.gov/regulations/103-CMR-46500-education-and-training-release
def art1042p0 : Array Rule := #[
  -- (1) The approval process at the institution level for program participation shall be as follows:
  ⟨.duty, "The approval process at the institution level for program participation", .yes, .no, "be as follows", [], (.fact "be as follows"), .review, 17330⟩,
  -- (a) The classification committee shall make a written recommendation to the superintendent regarding an inmate's individualized program plan;
  ⟨.duty, "The classification committee", .yes, .no, "make a written recommendation to the superintendent regarding an inmate's individualized program plan", [], (.fact "make a written recommendation to the superintendent regarding an inmate's individualized program plan"), .review, 17331⟩,
  -- (b) In considering the recommendation, the classification committee shall review the inmate's case record, ensure eligibility, interview the inmate, determine the inmate's suitability for program participation and develop an individualized written program plan based on: 1. program adjustment;
  ⟨.duty, "In considering the recommendation, the classification committee", .yes, .no, "review the inmate's case record, ensure eligibility, interview the inmate, determine the inmate's suitability for program participation and develop an individualized written program plan based on: 1. program adjustment", [], (.fact "review the inmate's case record, ensure eligibility, interview the inmate, determine the inmate's suitability for program participation and develop an individualized written program plan based on: 1. program adjustment"), .review, 17332⟩,
  -- 2. disciplinary record; 3. established goals;
  ⟨.statement, "", .yes, .no, "2. disciplinary record; 3. established goals;", [], (.fact "2. disciplinary record; 3. established goals;"), .nonoperative, 17333⟩,
  -- 4. involvement or prior involvement in work, education or training programs;
  ⟨.statement, "", .yes, .no, "4. involvement or prior involvement in work, education or training programs;", [], (.fact "4. involvement or prior involvement in work, education or training programs;"), .nonoperative, 17334⟩,
  -- 5. risk/needs assessment and compliance with related recommendations;
  ⟨.statement, "", .yes, .no, "5. risk/needs assessment and compliance with related recommendations;", [], (.fact "5. risk/needs assessment and compliance with related recommendations;"), .nonoperative, 17335⟩,
  -- 6. the potential benefits to the inmate;
  ⟨.statement, "", .yes, .no, "6. the potential benefits to the inmate;", [], (.fact "6. the potential benefits to the inmate;"), .nonoperative, 17336⟩,
  -- 7. the safety of the community; 8. financial status;
  ⟨.statement, "", .yes, .no, "7. the safety of the community; 8. financial status;", [], (.fact "7. the safety of the community; 8. financial status;"), .nonoperative, 17337⟩,
  -- 9. prior criminal history, parole/probation history and escape history;
  ⟨.statement, "", .yes, .no, "9. prior criminal history, parole/probation history and escape history;", [], (.fact "9. prior criminal history, parole/probation history and escape history;"), .nonoperative, 17338⟩,
  -- and 10. CORI A petitions. (c) A designated staff member shall prepare a report including the facts of the inmate's record, the considerations of the committee, the reasons for the recommendation, the vote of the committee, and other relevant factual data.
  ⟨.duty, "and 10. CORI A petitions. (c) A designated staff member", .yes, .no, "prepare a report including the facts of the inmate's record, the considerations of the committee, the reasons for the recommendation, the vote of the committee, and other relevant factual data", [], (.fact "prepare a report including the facts of the inmate's record, the considerations of the committee, the reasons for the recommendation, the vote of the committee, and other relevant factual data"), .review, 17339⟩,
  -- At Inmate Management System (IMS) sites, recommendations for approval shall be made via an entry in the “Education Release” checkbox.
  ⟨.duty, "At Inmate Management System (IMS) sites, recommendations for approval", .yes, .no, "be made via an entry in the “Education Release” checkbox", [], (.fact "be made via an entry in the “Education Release” checkbox"), .review, 17340⟩,
  -- Recommendations for denial shall be noted in the “Board’s Rationale” field on the Board Recommendation tab of the Classification Recommendation/Results screen.
  ⟨.duty, "Recommendations for denial", .yes, .no, "be noted in the “Board’s Rationale” field on the Board Recommendation tab of the Classification Recommendation/Results screen", [], (.fact "be noted in the “Board’s Rationale” field on the Board Recommendation tab of the Classification Recommendation/Results screen"), .review, 17341⟩,
  -- (d) Taking the recommendation of the committee into account the superintendent shall make a recommendation to an Assistant Deputy Commissioner designated by the Commissioner.
  ⟨.duty, "Taking the recommendation of the committee into account the superintendent", .yes, .no, "make a recommendation to an Assistant Deputy Commissioner designated by the Commissioner", [], (.fact "make a recommendation to an Assistant Deputy Commissioner designated by the Commissioner"), .draft, 17342⟩,
  -- At IMS sites, recommendations for approval shall be made via an entry in the “Education Release” checkbox on the Superintendent/Designee Recommendation tab of the Classification Recommendation/Results screen.
  ⟨.duty, "At IMS sites, recommendations for approval", .yes, .no, "be made via an entry in the “Education Release” checkbox on the Superintendent/Designee Recommendation tab of the Classification Recommendation/Results screen", [], (.fact "be made via an entry in the “Education Release” checkbox on the Superintendent/Designee Recommendation tab of the Classification Recommendation/Results screen"), .review, 17343⟩,
  -- Recommendations for denial shall be noted in the “Reason/Condition” field.
  ⟨.duty, "Recommendations for denial", .yes, .no, "be noted in the “Reason/Condition” field", [], (.fact "be noted in the “Reason/Condition” field"), .review, 17344⟩,
  -- Recommendations for approval will generate an electronic notification to the Assistant Deputy Commissioner.
  ⟨.procedure, "Recommendations for approval", .yes, .no, "generate an electronic notification to the Assistant Deputy Commissioner", [], (.fact "generate an electronic notification to the Assistant Deputy Commissioner"), .review, 17345⟩,
  -- (2) The Assistant Deputy Commissioner shall render, in writing, a decision regarding the approval or denial of the recommendation.
  ⟨.duty, "The Assistant Deputy Commissioner", .yes, .no, "render, in writing, a decision regarding the approval or denial of the recommendation", [], (.fact "render, in writing, a decision regarding the approval or denial of the recommendation"), .review, 17346⟩,
  -- For IMS sites, approval decisions shall be made via an entry in the “Education Release” checkbox on the Commissioner/Designee tab of the Classification Recommendation/Results screen.
  ⟨.duty, "For IMS sites, approval decisions", .yes, .no, "be made via an entry in the “Education Release” checkbox on the Commissioner/Designee tab of the Classification Recommendation/Results screen", [], (.fact "be made via an entry in the “Education Release” checkbox on the Commissioner/Designee tab of the Classification Recommendation/Results screen"), .review, 17347⟩,
  -- Denial decisions shall be noted in the “Reason/Condition” field.
  ⟨.duty, "Denial decisions", .yes, .no, "be noted in the “Reason/Condition” field", [], (.fact "be noted in the “Reason/Condition” field"), .review, 17348⟩,
  -- (3) Denials, appeal and review process occurs at the institution level as follows:
  ⟨.statement, "", .yes, .no, "(3) Denials, appeal and review process occurs at the institution level as follows:", [], (.fact "(3) Denials, appeal and review process occurs at the institution level as follows:"), .nonoperative, 17349⟩,
  -- (a) Each inmate shall be provided a copy of the recommendation by the superintendent to deny or approve program participation.
  ⟨.duty, "Each inmate", .yes, .no, "be provided a copy of the recommendation by the superintendent to deny or approve program participation", [], (.fact "be provided a copy of the recommendation by the superintendent to deny or approve program participation"), .review, 17350⟩,
  -- (b) Where an inmate is not in agreement with any classificationboard recommendation, the inmate may submit an appeal of the classification board's recommendation within five business days of the oral notification of the committee’s decision.
  ⟨.permission, "the inmate", (.fact "Where an inmate is not in agreement with any classificationboard recommendation"), .no, "submit an appeal of the classification board's recommendation within five business days of the oral notification of the committee’s decision", [⟨"within five business days",.le,5,1,"business day"⟩], (.fact "submit an appeal of the classification board's recommendation within five business days of the oral notification of the committee’s decision"), .draft, 17351⟩,
  -- The superintendent or designee shall review the appeal and related materials and respond to the inmate within ten business days.
  ⟨.duty, "The superintendent or designee", .yes, .no, "review the appeal and related materials and respond to the inmate within ten business days", [⟨"within ten business days",.le,10,1,"business day"⟩], (.fact "review the appeal and related materials and respond to the inmate within ten business days"), .review, 17352⟩,
  -- All appeal results shall be noted on the classification committee’s written summary of the recommendations.
  ⟨.duty, "All appeal results", .yes, .no, "be noted on the classification committee’s written summary of the recommendations", [], (.fact "be noted on the classification committee’s written summary of the recommendations"), .review, 17353⟩
]
def art1042p1 : Array Rule := #[
  -- At IMS sites, the Correctional Program Officer shall enter the inmate’s appeal in the Appeal tab on the Classification Recommendation/Results screen.
  ⟨.duty, "At IMS sites, the Correctional Program Officer", .yes, .no, "enter the inmate’s appeal in the Appeal tab on the Classification Recommendation/Results screen", [], (.fact "enter the inmate’s appeal in the Appeal tab on the Classification Recommendation/Results screen"), .draft, 17354⟩,
  -- The superintendent will be electronically notified and shall enter a decision on this screen.
  ⟨.duty, "The superintendent will be electronically notified and", .yes, .no, "enter a decision on this screen", [], (.fact "enter a decision on this screen"), .draft, 17355⟩
]
def art1042 : Article := ⟨1042,"103 CMR 465.08",(art1042p0 ++ art1042p1)⟩

-- 103 CMR 465.09 https://www.mass.gov/regulations/103-CMR-46500-education-and-training-release
def art1043p0 : Array Rule := #[
  -- Education and training release may include, but is not limited to,the types of programs and activities listed in 103 CMR 465.09:
  ⟨.permission, "Education and training release", .yes, .no, "include, but is not limited to,the types of programs and activities listed in 103 CMR 465.09", [], (.fact "include, but is not limited to,the types of programs and activities listed in 103 CMR 465.09"), .review, 17356⟩,
  -- (1) Academic Education: (a) Adult Basic Education (A.B.E.)
  ⟨.statement, "", .yes, .no, "(1) Academic Education: (a) Adult Basic Education (A.B.E.)", [], (.fact "(1) Academic Education: (a) Adult Basic Education (A.B.E.)"), .nonoperative, 17357⟩,
  -- (b) English as a Second Language (E.S.L.)
  ⟨.statement, "", .yes, .no, "(b) English as a Second Language (E.S.L.)", [], (.fact "(b) English as a Second Language (E.S.L.)"), .nonoperative, 17358⟩,
  -- (c) General Education Development (G.E.D.)
  ⟨.statement, "", .yes, .no, "(c) General Education Development (G.E.D.)", [], (.fact "(c) General Education Development (G.E.D.)"), .nonoperative, 17359⟩,
  -- (d) Remedial Instruction (e) High School Courses
  ⟨.statement, "", .yes, .no, "(d) Remedial Instruction (e) High School Courses", [], (.fact "(d) Remedial Instruction (e) High School Courses"), .nonoperative, 17360⟩,
  -- (f) College and University Courses
  ⟨.statement, "", .yes, .no, "(f) College and University Courses", [], (.fact "(f) College and University Courses"), .nonoperative, 17361⟩,
  -- (2) Vocational Education: (a) Agricultural Courses
  ⟨.statement, "", .yes, .no, "(2) Vocational Education: (a) Agricultural Courses", [], (.fact "(2) Vocational Education: (a) Agricultural Courses"), .nonoperative, 17362⟩,
  -- (b) Trade Courses (c) Industrial Courses
  ⟨.statement, "", .yes, .no, "(b) Trade Courses (c) Industrial Courses", [], (.fact "(b) Trade Courses (c) Industrial Courses"), .nonoperative, 17363⟩,
  -- (d) Home Economics (e) Business Education Courses
  ⟨.statement, "", .yes, .no, "(d) Home Economics (e) Business Education Courses", [], (.fact "(d) Home Economics (e) Business Education Courses"), .nonoperative, 17364⟩,
  -- (f) Practical Nursing and Health Services related programs
  ⟨.statement, "", .yes, .no, "(f) Practical Nursing and Health Services related programs", [], (.fact "(f) Practical Nursing and Health Services related programs"), .nonoperative, 17365⟩,
  -- (3) Vocational Training: (a) Apprentice Training
  ⟨.statement, "", .yes, .no, "(3) Vocational Training: (a) Apprentice Training", [], (.fact "(3) Vocational Training: (a) Apprentice Training"), .nonoperative, 17366⟩,
  -- (b) License Preparation (c) On-the-job Training
  ⟨.statement, "", .yes, .no, "(b) License Preparation (c) On-the-job Training", [], (.fact "(b) License Preparation (c) On-the-job Training"), .nonoperative, 17367⟩,
  -- (d) Job Training Partnership Act (J.T.P.A.) Programs
  ⟨.statement, "", .yes, .no, "(d) Job Training Partnership Act (J.T.P.A.) Programs", [], (.fact "(d) Job Training Partnership Act (J.T.P.A.) Programs"), .nonoperative, 17368⟩,
  -- (4) Risk Reduction/Transitional Programming:
  ⟨.statement, "", .yes, .no, "(4) Risk Reduction/Transitional Programming:", [], (.fact "(4) Risk Reduction/Transitional Programming:"), .nonoperative, 17369⟩,
  -- (a) Substance abuse treatment (b) Violence reduction
  ⟨.statement, "", .yes, .no, "(a) Substance abuse treatment (b) Violence reduction", [], (.fact "(a) Substance abuse treatment (b) Violence reduction"), .nonoperative, 17370⟩,
  -- (c) Thinking for a change life skills
  ⟨.statement, "", .yes, .no, "(c) Thinking for a change life skills", [], (.fact "(c) Thinking for a change life skills"), .nonoperative, 17371⟩,
  -- (d) Massachusetts Rehabilitation Commission Program
  ⟨.statement, "", .yes, .no, "(d) Massachusetts Rehabilitation Commission Program", [], (.fact "(d) Massachusetts Rehabilitation Commission Program"), .nonoperative, 17372⟩,
  -- (e) Specific disability, physically handicapped programs, or extensive health care programs
  ⟨.statement, "", .yes, .no, "(e) Specific disability, physically handicapped programs, or extensive health care programs", [], (.fact "(e) Specific disability, physically handicapped programs, or extensive health care programs"), .nonoperative, 17373⟩,
  -- (f) Counseling, psychological or psychiatric services for the inmate's emotional and mental health needs
  ⟨.statement, "", .yes, .no, "(f) Counseling, psychological or psychiatric services for the inmate's emotional and mental health needs", [], (.fact "(f) Counseling, psychological or psychiatric services for the inmate's emotional and mental health needs"), .nonoperative, 17374⟩,
  -- (g) Religious Instruction (5) Diagnostic services and testing necessary for determining the nature and scope of education and training programs suitable for the inmate.
  ⟨.statement, "", .yes, .no, "(g) Religious Instruction (5) Diagnostic services and testing necessary for determining the nature and scope of education and training programs suitable for the inmate.", [], (.fact "(g) Religious Instruction (5) Diagnostic services and testing necessary for determining the nature and scope of education and training programs suitable for the inmate."), .nonoperative, 17375⟩,
  -- (6) Supportive services and activities mandated by an individualized program plan as essential for participation in an education or training program.
  ⟨.statement, "", .yes, .no, "(6) Supportive services and activities mandated by an individualized program plan as essential for participation in an education or training program.", [], (.fact "(6) Supportive services and activities mandated by an individualized program plan as essential for participation in an education or training program."), .nonoperative, 17376⟩
]
def art1043 : Article := ⟨1043,"103 CMR 465.09",art1043p0⟩

-- 103 CMR 465.10 https://www.mass.gov/regulations/103-CMR-46500-education-and-training-release
def art1044p0 : Array Rule := #[
  -- (1) Only inmates who have an approved individualized program plan may be granted an education or training release permit.
  ⟨.permission, "Only inmates", (.fact "who have an approved individualized program plan"), .no, "be granted an education or training release permit", [], (.fact "be granted an education or training release permit"), .review, 17377⟩,
  -- (2) An inmate shall report to the superintendent income fromall funding sources including: veterans benefits, J.T.P.A. income, grants, scholarships, work-study, incentive payments and stipends.
  ⟨.duty, "An inmate", .yes, .no, "report to the superintendent income fromall funding sources including: veterans benefits, J.T.P.A. income, grants, scholarships, work-study, incentive payments and stipends", [], (.fact "report to the superintendent income fromall funding sources including: veterans benefits, J.T.P.A. income, grants, scholarships, work-study, incentive payments and stipends"), .review, 17378⟩,
  -- (3) An inmate may not negotiate or secure a loan or enter into indebtedness unless approved by the superintendent and the Assistant Deputy Commissioner.
  ⟨.ban, "An inmate", .yes, (.fact "unless approved by the superintendent and the Assistant Deputy Commissioner"), "negotiate or secure a loan or enter into indebtedness", [], (.fact "negotiate or secure a loan or enter into indebtedness"), .review, 17379⟩,
  -- Prior to approval, the superintendent shall ensure that the lending party has been informed of the inmate’s status.
  ⟨.duty, "Prior to approval, the superintendent", .yes, .no, "ensure that the lending party has been informed of the inmate’s status", [], (.fact "ensure that the lending party has been informed of the inmate’s status"), .draft, 17380⟩,
  -- (4) Veterans benefits shallbe placed inthe inmate's personal account for the inmate's use.
  ⟨.statement, "", .yes, .no, "(4) Veterans benefits shallbe placed inthe inmate's personal account for the inmate's use.", [], (.fact "(4) Veterans benefits shallbe placed inthe inmate's personal account for the inmate's use."), .nonoperative, 17381⟩,
  -- Veterans benefits shall not be taxed, claimed by creditors, attached, levied, or seized.
  ⟨.ban, "Veterans benefits", .yes, .no, "be taxed, claimed by creditors, attached, levied, or seized", [], (.fact "be taxed, claimed by creditors, attached, levied, or seized"), .review, 17382⟩,
  -- (U.S. Code Title 38, § 3101a) (5) Earned income from training such as J.T.P.A., work-study, and on-the-job training shall be subject to deductions (room and board) as work release programs (103 CMR 464.00: Work Release).
  ⟨.status, "(U.S. Code Title 38, § 3101a) (5) Earned income from training such as J.T.P.A., work-study, and on-the-job training", (.fact "subject to deductions (room and board) as work release programs (103 CMR 464.00: Work Release)"), .no, "shall be", [], (.fact "shall be"), .review, 17383⟩,
  -- J.T.P.A. or training program stipends as opposed to salaries are not subject to deductions.
  ⟨.exceptionRule, "J.T.P.A. or training program stipends as opposed to salaries", .yes, .no, "deductions", [], (.fact "deductions"), .review, 17384⟩,
  -- (6) Aninmate shallbe held accountable for their presence at the locations specified on their permit.
  ⟨.statement, "", .yes, .no, "(6) Aninmate shallbe held accountable for their presence at the locations specified on their permit.", [], (.fact "(6) Aninmate shallbe held accountable for their presence at the locations specified on their permit."), .nonoperative, 17385⟩,
  -- (7) An inmate shall read or have read to him/her and sign the Community Release Agreement and any facility/institution Education and Training Release Agreement established by the superintendent specifying rules or behavior and conditions for program participation.
  ⟨.duty, "An inmate", .yes, .no, "read or have read to him/her and sign the Community Release Agreement and any facility/institution Education and Training Release Agreement established by the superintendent specifying rules or behavior and conditions for program participation", [], (.fact "read or have read to him/her and sign the Community Release Agreement and any facility/institution Education and Training Release Agreement established by the superintendent specifying rules or behavior and conditions for program participation"), .review, 17386⟩,
  -- At IMS sites, signature of the community release agreement shall be documented on the Community Release Permit screen.
  ⟨.duty, "At IMS sites, signature of the community release agreement", .yes, .no, "be documented on the Community Release Permit screen", [], (.fact "be documented on the Community Release Permit screen"), .review, 17387⟩,
  -- (8) The superintendent of an institution receiving a transferred inmate who is participating in an education or training release program, will determine after conferring with the Assistant Deputy Commissioner, whether or not to approve the continued participation of the inmate in that program.
  ⟨.procedure, "The superintendent of an institution receiving a transferred inmate", (.fact "who is participating in an education or training release program"), .no, "determine after conferring with the Assistant Deputy Commissioner, whether or not to approve the continued participation of the inmate in that program", [], (.fact "determine after conferring with the Assistant Deputy Commissioner, whether or not to approve the continued participation of the inmate in that program"), .review, 17388⟩,
  -- (9) Each inmate shall authorize the superintendent to have access to and copies of all records and information concerning attendance, academic standing, and performance while enrolled in the education or training release program as noted in the community release agreement.
  ⟨.duty, "Each inmate", .yes, .no, "authorize the superintendent to have access to and copies of all records and information concerning attendance, academic standing, and performance while enrolled in the education or training release program as noted in the community release agreement", [], (.fact "authorize the superintendent to have access to and copies of all records and information concerning attendance, academic standing, and performance while enrolled in the education or training release program as noted in the community release agreement"), .review, 17389⟩,
  -- (10) Inmates enrolled in education or training release programs remain subject to the rules and regulations of the correctional facility, and shall be under the direction, control, and supervision of officers thereof during the period of participation in the program (M.G.L. c. 127, § 49).
  ⟨.duty, "Inmates enrolled in education or training release programs remain and", (.fact "subject to the rules and regulations of the correctional facility"), .no, "be under the direction, control, and supervision of officers thereof during the period of participation in the program (M.G.L. c. 127, § 49)", [], (.fact "be under the direction, control, and supervision of officers thereof during the period of participation in the program (M.G.L. c. 127, § 49)"), .review, 17390⟩
]
def art1044 : Article := ⟨1044,"103 CMR 465.10",art1044p0⟩

-- 103 CMR 465.11 https://www.mass.gov/regulations/103-CMR-46500-education-and-training-release
def art1045p0 : Array Rule := #[
  -- (1) Permit The superintendent shall ensure that the Release Permit is completed by a designated staff member, with the name, address and telephone number of theeducational organization, transportation, dates and times of departure and return, and an effective date.
  ⟨.duty, "Permit The superintendent", .yes, .no, "ensure that the Release Permit is completed by a designated staff member, with the name, address and telephone number of theeducational organization, transportation, dates and times of departure and return, and an effective date", [], (.fact "ensure that the Release Permit is completed by a designated staff member, with the name, address and telephone number of theeducational organization, transportation, dates and times of departure and return, and an effective date"), .review, 17391⟩,
  -- Whenever necessary, a schedule with classroom numbers, building, and course names and numbers shall be provided.
  ⟨.duty, "a schedule with classroom numbers, building, and course names and numbers", (.fact "Whenever necessary"), .no, "be provided", [], (.fact "be provided"), .review, 17392⟩,
  -- At IMS sites, staff shall instead enterinformationinthe Education and Training Release Activity Information screen.
  ⟨.duty, "At IMS sites, staff", .yes, .no, "instead enterinformationinthe Education and Training Release Activity Information screen", [], (.fact "instead enterinformationinthe Education and Training Release Activity Information screen"), .review, 17393⟩,
  -- Upon completion, an electronic notification will be sent to the Superintendent or designee.
  ⟨.procedure, "an electronic notification", (.fact "Upon completion"), .no, "be sent to the Superintendent or designee", [], (.fact "be sent to the Superintendent or designee"), .review, 17394⟩,
  -- Any changes to the itinerary shall be entered in this screen and an electronic notification for re-approval of the permit generated.
  ⟨.duty, "Any changes to the itinerary", .yes, .no, "be entered in this screen and an electronic notification for re-approval of the permit generated", [], (.fact "be entered in this screen and an electronic notification for re-approval of the permit generated"), .review, 17395⟩,
  -- The only exception shall be a time change on the current day for a previously approved activity, which may be made via the Inmate Schedule screen.
  ⟨.construction, "The only exception", .yes, .no, "be a time change on the current day for a previously approved activity, which may be made via the Inmate Schedule screen", [], (.fact "be a time change on the current day for a previously approved activity, which may be made via the Inmate Schedule screen"), .review, 17396⟩,
  -- Insuchcases verbalapprovalshall first be obtained from the Superintendent.
  ⟨.statement, "", .yes, .no, "Insuchcases verbalapprovalshall first be obtained from the Superintendent.", [], (.fact "Insuchcases verbalapprovalshall first be obtained from the Superintendent."), .nonoperative, 17397⟩,
  -- (2) Verification The superintendent shall ensure that verification is made of the educationa1 organization, the specific program the inmate plans to attend, and the contact person.
  ⟨.duty, "Verification The superintendent", .yes, .no, "ensure that verification is made of the educationa1 organization, the specific program the inmate plans to attend, and the contact person", [], (.fact "ensure that verification is made of the educationa1 organization, the specific program the inmate plans to attend, and the contact person"), .review, 17398⟩,
  -- At IMS sites, this shall be documented in the verification section of the Education and Training Release Activity Information screen.
  ⟨.duty, "At IMS sites, this", .yes, .no, "be documented in the verification section of the Education and Training Release Activity Information screen", [], (.fact "be documented in the verification section of the Education and Training Release Activity Information screen"), .review, 17399⟩,
  -- (3) Suitability and Application Review The superintendent shallensure that a review is made of the inmate's suitability for the specific program(s) specified on the permit by the classification committee, the programcoordinator, or other facility/institution process.
  ⟨.statement, "", .yes, .no, "(3) Suitability and Application Review The superintendent shallensure that a review is made of the inmate's suitability for the specific program(s) specified on the permit by the classification committee, the programcoordinator, or other facility/institution process.", [], (.fact "(3) Suitability and Application Review The superintendent shallensure that a review is made of the inmate's suitability for the specific program(s) specified on the permit by the classification committee, the programcoordinator, or other facility/institution process."), .nonoperative, 17400⟩,
  -- In considering the suitabilityofthe specific program, the locationof the program, transportation, cost and ability to pay, accountability, the number of hours in the community, and conditions such as call-ins and staff physical spot checks should be taken into consideration.
  ⟨.procedure, "In considering the suitabilityofthe specific program, the locationof the program, transportation, cost and ability to pay, accountability, the number of hours in the community, and conditions such as call-ins and staff physical spot checks", .yes, .no, "be taken into consideration", [], (.fact "be taken into consideration"), .review, 17401⟩,
  -- (4) Superintendent's Approval The superintendent may authorize release of an inmate upon his/her approval of the inmate’s individualized program plan and the details of the Education and Training Release Permit.
  ⟨.permission, "Superintendent's Approval The superintendent", (.fact "upon his/her approval of the inmate’s individualized program plan and the details of the Education and Training Release Permit"), .no, "authorize release of an inmate", [], (.fact "authorize release of an inmate"), .review, 17402⟩,
  -- At IMS sites, approval of the initial activity information and anysubsequent changes shall be given via entries in the Community Release Permit screen upon receipt of the electronic notification or upon review of the Community Release Permit Query screen.
  ⟨.duty, "At IMS sites, approval of the initial activity information and anysubsequent changes", (.either (.fact "upon receipt of the electronic notification") (.fact "upon review of the Community Release Permit Query screen")), .no, "be given via entries in the Community Release Permit screen", [], (.fact "be given via entries in the Community Release Permit screen"), .review, 17403⟩,
  -- The only exceptions shall be as indicated in 103 CMR 465.11.
  ⟨.duty, "The only exceptions", .yes, .no, "be as indicated in 103 CMR 465.11", [], (.fact "be as indicated in 103 CMR 465.11"), .review, 17404⟩,
  -- (5) Community Release Permit. Each inmate participating in an education/training release program shall read or be read to the specific requirements of the permit and sign the permit indicating all obligations while on release are understood.
  ⟨.duty, "Community Release Permit. Each inmate participating in an education/training release program", .yes, .no, "read or be read to the specific requirements of the permit and sign the permit indicating all obligations while on release are understood", [], (.fact "read or be read to the specific requirements of the permit and sign the permit indicating all obligations while on release are understood"), .review, 17405⟩,
  -- The inmate shall carry a copy of the approved permit at all times while on release.
  ⟨.duty, "The inmate", .yes, .no, "carry a copy of the approved permit at all times while on release", [], (.fact "carry a copy of the approved permit at all times while on release"), .draft, 17406⟩,
  -- The original approved permit shall remain at the institution.
  ⟨.duty, "The original approved permit", .yes, .no, "remain at the institution", [], (.fact "remain at the institution"), .draft, 17407⟩,
  -- At IMS sites, the permit shall be printed from the database and signed.
  ⟨.duty, "At IMS sites, the permit", .yes, .no, "be printed from the database and signed", [], (.fact "be printed from the database and signed"), .review, 17408⟩,
  -- (6) Program Termination. At IMS sites, the termination of any previously approved Education and TrainingRelease activity shall be completed via the “Discharge” button on the Educationand Training Release Approved Inmates Query screen.
  ⟨.duty, "Program Termination. At IMS sites, the termination of any previously approved Education and TrainingRelease activity", .yes, .no, "be completed via the “Discharge” button on the Educationand Training Release Approved Inmates Query screen", [], (.fact "be completed via the “Discharge” button on the Educationand Training Release Approved Inmates Query screen"), .review, 17409⟩,
  -- (7) Awarding of Good Time. At IMS sites, the Credit Approval screen shallbe completed monthly in order to award good time as applicable.
  ⟨.statement, "", .yes, .no, "(7) Awarding of Good Time. At IMS sites, the Credit Approval screen shallbe completed monthly in order to award good time as applicable.", [], (.fact "(7) Awarding of Good Time. At IMS sites, the Credit Approval screen shallbe completed monthly in order to award good time as applicable."), .nonoperative, 17410⟩
]
def art1045 : Article := ⟨1045,"103 CMR 465.11",art1045p0⟩

-- 103 CMR 465.12 https://www.mass.gov/regulations/103-CMR-46500-education-and-training-release
def art1046p0 : Array Rule := #[
  -- Each superintendent shall insure that appropriate procedures are followed to maintain inmate accountability.
  ⟨.duty, "Each superintendent", .yes, .no, "insure that appropriate procedures are followed to maintain inmate accountability", [], (.fact "insure that appropriate procedures are followed to maintain inmate accountability"), .draft, 17411⟩,
  -- Such procedures shall include, but not be limited to:
  ⟨.inclusion, "Such procedures", .yes, .no, "but not be limited to", [], (.fact "but not be limited to"), .review, 17412⟩,
  -- (1) verification of appointments, schedules, program sites, transportation, and contact persons;
  ⟨.statement, "", .yes, .no, "(1) verification of appointments, schedules, program sites, transportation, and contact persons;", [], (.fact "(1) verification of appointments, schedules, program sites, transportation, and contact persons;"), .nonoperative, 17413⟩,
  -- (2) a system of telephone checks, physical spot checks, substance abuse testing, and attendance and grade reporting.
  ⟨.statement, "", .yes, .no, "(2) a system of telephone checks, physical spot checks, substance abuse testing, and attendance and grade reporting.", [], (.fact "(2) a system of telephone checks, physical spot checks, substance abuse testing, and attendance and grade reporting."), .nonoperative, 17414⟩,
  -- At IMS sites, all telephone andphysicalspot checks shall be logged in the Community Release Inmate Tracking screen.
  ⟨.duty, "At IMS sites, all telephone andphysicalspot checks", .yes, .no, "be logged in the Community Release Inmate Tracking screen", [], (.fact "be logged in the Community Release Inmate Tracking screen"), .review, 17415⟩,
  -- Grade reporting information may be documented in the Education/Vocation screen;
  ⟨.permission, "Grade reporting information", .yes, .no, "be documented in the Education/Vocation screen", [], (.fact "be documented in the Education/Vocation screen"), .review, 17416⟩,
  -- (3) a complete record keeping system (See 103 CMR 465.14);
  ⟨.statement, "", .yes, .no, "(3) a complete record keeping system (See 103 CMR 465.14);", [], (.fact "(3) a complete record keeping system (See 103 CMR 465.14);"), .nonoperative, 17417⟩,
  -- (4) notification of site security, if applicable;
  ⟨.statement, "", .yes, .no, "(4) notification of site security, if applicable;", [], (.fact "(4) notification of site security, if applicable;"), .nonoperative, 17418⟩,
  -- and (5) At IMS sites, designation of staff responsible to review the Inmates Out on Community Release screen on a regularly scheduled basis to determine if any inmates are past due for a telephone call-in or return to the facility.
  ⟨.statement, "", .yes, .no, "and (5) At IMS sites, designation of staff responsible to review the Inmates Out on Community Release screen on a regularly scheduled basis to determine if any inmates are past due for a telephone call-in or return to the facility.", [], (.fact "and (5) At IMS sites, designation of staff responsible to review the Inmates Out on Community Release screen on a regularly scheduled basis to determine if any inmates are past due for a telephone call-in or return to the facility."), .nonoperative, 17419⟩
]
def art1046 : Article := ⟨1046,"103 CMR 465.12",art1046p0⟩

-- 103 CMR 465.13 https://www.mass.gov/regulations/103-CMR-46500-education-and-training-release
def art1047p0 : Array Rule := #[
  -- An inmate shall be declared escaped (M.G.L. c. 127, § 49) if:
  ⟨.duty, "An inmate", (.fact "if"), .no, "be declared escaped (M.G.L. c. 127, § 49)", [], (.fact "be declared escaped (M.G.L. c. 127, § 49)"), .review, 17420⟩,
  -- (1) the inmate is found to have left an activity without authorization or never arrived at the location specified on the release permit;
  ⟨.statement, "", .yes, .no, "(1) the inmate is found to have left an activity without authorization or never arrived at the location specified on the release permit;", [], (.fact "(1) the inmate is found to have left an activity without authorization or never arrived at the location specified on the release permit;"), .nonoperative, 17421⟩,
  -- (2) the inmate neglects or refuses to return to the facility/institution after being ordered to do so;
  ⟨.statement, "", .yes, .no, "(2) the inmate neglects or refuses to return to the facility/institution after being ordered to do so;", [], (.fact "(2) the inmate neglects or refuses to return to the facility/institution after being ordered to do so;"), .nonoperative, 17422⟩,
  -- (3) an inmate fails to return to the facility/institution within two hours of the return time;
  ⟨.statement, "", .yes, .no, "(3) an inmate fails to return to the facility/institution within two hours of the return time;", [], (.fact "(3) an inmate fails to return to the facility/institution within two hours of the return time;"), .nonoperative, 17423⟩,
  -- and, (4) in the opinion of the superintendent, there is enough evidence to reasonably assume that the inmate has escaped.
  ⟨.statement, "", .yes, .no, "and, (4) in the opinion of the superintendent, there is enough evidence to reasonably assume that the inmate has escaped.", [], (.fact "and, (4) in the opinion of the superintendent, there is enough evidence to reasonably assume that the inmate has escaped."), .nonoperative, 17424⟩,
  -- The superintendent of each facility/institution shall develop written procedures for the notification of all appropriate parties, personnel, and local police, including the Educational Organization.
  ⟨.duty, "The superintendent of each facility/institution", .yes, .no, "develop written procedures for the notification of all appropriate parties, personnel, and local police, including the Educational Organization", [], (.fact "develop written procedures for the notification of all appropriate parties, personnel, and local police, including the Educational Organization"), .review, 17425⟩
]
def art1047 : Article := ⟨1047,"103 CMR 465.13",art1047p0⟩

-- 103 CMR 465.14 https://www.mass.gov/regulations/103-CMR-46500-education-and-training-release
def art1048p0 : Array Rule := #[
  -- Each superintendent shall ensure that a comprehensive record keeping system is maintained which includes:
  ⟨.duty, "Each superintendent", .yes, .no, "ensure that a comprehensive record keeping system is maintained which includes", [], (.fact "ensure that a comprehensive record keeping system is maintained which includes"), .review, 17426⟩,
  -- (1) an entry in the inmate case record when an education or training release program has been approved by the Assistant Deputy Commissioner.
  ⟨.statement, "", .yes, .no, "(1) an entry in the inmate case record when an education or training release program has been approved by the Assistant Deputy Commissioner.", [], (.fact "(1) an entry in the inmate case record when an education or training release program has been approved by the Assistant Deputy Commissioner."), .nonoperative, 17427⟩,
  -- At IMS sites, this information is contained in the Classification Recommendation/Results screen;
  ⟨.statement, "", .yes, .no, "At IMS sites, this information is contained in the Classification Recommendation/Results screen;", [], (.fact "At IMS sites, this information is contained in the Classification Recommendation/Results screen;"), .nonoperative, 17428⟩,
  -- (2) a record of when the program began and terminated.
  ⟨.statement, "", .yes, .no, "(2) a record of when the program began and terminated.", [], (.fact "(2) a record of when the program began and terminated."), .nonoperative, 17429⟩,
  -- At IMS sites, this information is available in the history section of the Education and Training Release Approved Inmates Query;
  ⟨.statement, "", .yes, .no, "At IMS sites, this information is available in the history section of the Education and Training Release Approved Inmates Query;", [], (.fact "At IMS sites, this information is available in the history section of the Education and Training Release Approved Inmates Query;"), .nonoperative, 17430⟩,
  -- (3) a record of the individualized program plan, the signed agreement specifying program rules, and a copy of the Education and Training Release Permit.
  ⟨.statement, "", .yes, .no, "(3) a record of the individualized program plan, the signed agreement specifying program rules, and a copy of the Education and Training Release Permit.", [], (.fact "(3) a record of the individualized program plan, the signed agreement specifying program rules, and a copy of the Education and Training Release Permit."), .nonoperative, 17431⟩,
  -- At IMS sites any inmate-signed agreements needed to be kept on file;
  ⟨.statement, "", .yes, .no, "At IMS sites any inmate-signed agreements needed to be kept on file;", [], (.fact "At IMS sites any inmate-signed agreements needed to be kept on file;"), .nonoperative, 17432⟩,
  -- (4) submission of the monthly education and training release roster to the Assistant Deputy Commissioner.
  ⟨.statement, "", .yes, .no, "(4) submission of the monthly education and training release roster to the Assistant Deputy Commissioner.", [], (.fact "(4) submission of the monthly education and training release roster to the Assistant Deputy Commissioner."), .nonoperative, 17433⟩,
  -- At IMS sites, this information is available via the “Print Education Release Roster” button on the Education & Training Activity Information screen;
  ⟨.statement, "", .yes, .no, "At IMS sites, this information is available via the “Print Education Release Roster” button on the Education & Training Activity Information screen;", [], (.fact "At IMS sites, this information is available via the “Print Education Release Roster” button on the Education & Training Activity Information screen;"), .nonoperative, 17434⟩,
  -- therefore, submission of the roster is not necessary;
  ⟨.statement, "", .yes, .no, "therefore, submission of the roster is not necessary;", [], (.fact "therefore, submission of the roster is not necessary;"), .nonoperative, 17435⟩,
  -- (5) log entries of departure and return times, logs of telephone checks and reports of physical spot checks and substance abuse testing.
  ⟨.statement, "", .yes, .no, "(5) log entries of departure and return times, logs of telephone checks and reports of physical spot checks and substance abuse testing.", [], (.fact "(5) log entries of departure and return times, logs of telephone checks and reports of physical spot checks and substance abuse testing."), .nonoperative, 17436⟩,
  -- At IMS sites, departure and return times are automatically available on the External Inmate Movements report, Administrative Chronology screen, Admission/Movement History screen, or Community Release Programs report.
  ⟨.statement, "", .yes, .no, "At IMS sites, departure and return times are automatically available on the External Inmate Movements report, Administrative Chronology screen, Admission/Movement History screen, or Community Release Programs report.", [], (.fact "At IMS sites, departure and return times are automatically available on the External Inmate Movements report, Administrative Chronology screen, Admission/Movement History screen, or Community Release Programs report."), .nonoperative, 17437⟩,
  -- Reports of telephone and physicalspot checks shall be obtained electronically via the “Print CommunityRelease Tracking” button on the Community Release Inmate Tracking screen;
  ⟨.duty, "Reports of telephone and physicalspot checks", .yes, .no, "be obtained electronically via the “Print CommunityRelease Tracking” button on the Community Release Inmate Tracking screen", [], (.fact "be obtained electronically via the “Print CommunityRelease Tracking” button on the Community Release Inmate Tracking screen"), .review, 17438⟩,
  -- (6) an inmate program roster listing all inmates within the institution noting their risk level, needs assessment results (if a moderate/high risk), program recommendations and compliance with those recommendations;
  ⟨.statement, "", .yes, .no, "(6) an inmate program roster listing all inmates within the institution noting their risk level, needs assessment results (if a moderate/high risk), program recommendations and compliance with those recommendations;", [], (.fact "(6) an inmate program roster listing all inmates within the institution noting their risk level, needs assessment results (if a moderate/high risk), program recommendations and compliance with those recommendations;"), .nonoperative, 17439⟩,
  -- (7) other logs, records, and files as are necessary.
  ⟨.statement, "", .yes, .no, "(7) other logs, records, and files as are necessary.", [], (.fact "(7) other logs, records, and files as are necessary."), .nonoperative, 17440⟩
]
def art1048 : Article := ⟨1048,"103 CMR 465.14",art1048p0⟩

-- 103 CMR 465.15 https://www.mass.gov/regulations/103-CMR-46500-education-and-training-release
def art1049p0 : Array Rule := #[
  -- (1) The superintendent of each institution shall provide for an annual internal evaluation of the Education and Training Release program at the facility/institution, and for an on-going evaluation of the procedures followed, the staff performance of Education and Training Release responsibilities, and the functioning of the program in terms of established program goals.
  ⟨.duty, "The superintendent of each institution", .yes, .no, "provide for an annual internal evaluation of the Education and Training Release program at the facility/institution, and for an on-going evaluation of the procedures followed, the staff performance of Education and Training Release responsibilities, and the functioning of the program in terms of established program goals", [], (.fact "provide for an annual internal evaluation of the Education and Training Release program at the facility/institution, and for an on-going evaluation of the procedures followed, the staff performance of Education and Training Release responsibilities, and the functioning of the program in terms of established program goals"), .review, 17441⟩,
  -- Both positive and negative aspects of the program should be explored, and a narrative report included in the facility/institution annual report.
  ⟨.procedure, "Both positive and negative aspects of the program", .yes, .no, "be explored, and a narrative report included in the facility/institution annual report", [], (.fact "be explored, and a narrative report included in the facility/institution annual report"), .review, 17442⟩,
  -- (2) The Assistant Deputy Commissioner designated by the Commissioner shall conduct an annual management review of the education and training release programs utilized during the course of the year.
  ⟨.duty, "The Assistant Deputy Commissioner designated by the Commissioner", .yes, .no, "conduct an annual management review of the education and training release programs utilized during the course of the year", [], (.fact "conduct an annual management review of the education and training release programs utilized during the course of the year"), .review, 17443⟩
]
def art1049 : Article := ⟨1049,"103 CMR 465.15",art1049p0⟩

-- 103 CMR 465.16 https://www.mass.gov/regulations/103-CMR-46500-education-and-training-release
def art1050p0 : Array Rule := #[
  -- The Department of Correction encourages and supports public understanding of the education training release program within the total context of the correctional process.
  ⟨.statement, "", .yes, .no, "The Department of Correction encourages and supports public understanding of the education training release program within the total context of the correctional process.", [], (.fact "The Department of Correction encourages and supports public understanding of the education training release program within the total context of the correctional process."), .nonoperative, 17444⟩,
  -- The Director of Public Affairs shall be responsible for responding to requests by membersofthe general public for information concerning the operation of the Department's educational training release program.
  ⟨.duty, "The Director of Public Affairs", .yes, .no, "be responsible for responding to requests by membersofthe general public for information concerning the operation of the Department's educational training release program", [], (.fact "be responsible for responding to requests by membersofthe general public for information concerning the operation of the Department's educational training release program"), .review, 17445⟩
]
def art1050 : Article := ⟨1050,"103 CMR 465.16",art1050p0⟩

-- 103 CMR 465.17 https://www.mass.gov/regulations/103-CMR-46500-education-and-training-release
def art1051p0 : Array Rule := #[
  -- (1) The Assistant Deputy Commissioner designated by the Commissioner shall be responsible for the overall implementation and monitoring of 103 CMR 465.00 throughout the Department.
  ⟨.duty, "The Assistant Deputy Commissioner designated by the Commissioner", .yes, .no, "be responsible for the overall implementation and monitoring of 103 CMR 465.00 throughout the Department", [], (.fact "be responsible for the overall implementation and monitoring of 103 CMR 465.00 throughout the Department"), .review, 17446⟩,
  -- (2) The superintendent of each institution shall be responsible for implementing and monitoring 103 CMR 465.00 at the institution.
  ⟨.duty, "The superintendent of each institution", .yes, .no, "be responsible for implementing and monitoring 103 CMR 465.00 at the institution", [], (.fact "be responsible for implementing and monitoring 103 CMR 465.00 at the institution"), .review, 17447⟩
]
def art1051 : Article := ⟨1051,"103 CMR 465.17",art1051p0⟩

-- 103 CMR 465.18 https://www.mass.gov/regulations/103-CMR-46500-education-and-training-release
def art1052p0 : Array Rule := #[
  -- 103 CMR 465.00 shall be reviewed at least annually by the Commissioner or a designee.
  ⟨.duty, "103 CMR 465.00", .yes, .no, "be reviewed at least annually by the Commissioner or a designee", [], (.fact "be reviewed at least annually by the Commissioner or a designee"), .review, 17448⟩,
  -- The party or parties conducting the review shall develop a memorandum to the Commissioner with a copy of the Central Policy File indicating revisions, additions, or deletions which shall be included for the Commissioner's written approval.
  ⟨.duty, "The party or parties conducting the review", .yes, .no, "develop a memorandum to the Commissioner with a copy of the Central Policy File indicating revisions, additions, or deletions which shall be included for the Commissioner's written approval", [], (.fact "develop a memorandum to the Commissioner with a copy of the Central Policy File indicating revisions, additions, or deletions which shall be included for the Commissioner's written approval"), .review, 17449⟩
]
def art1052 : Article := ⟨1052,"103 CMR 465.18",art1052p0⟩

-- 103 CMR 465.19 https://www.mass.gov/regulations/103-CMR-46500-education-and-training-release
def art1053p0 : Array Rule := #[
  -- If an article, section, subsection, sentence, clause or phrase of 103 CMR 465.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decision shall not affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 465.00.
  ⟨.ban, "section, subsection, sentence, clause or phrase of 103 CMR 465.00 is for any reason held to be unconstitutional, contrary to statute, in excess of the authority of the Commissioner or otherwise inoperative, such decision", (.fact "If an article"), .no, "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 465.00", [], (.fact "affect the validity of any other article, section, subsection, sentence, clause or phrase of 103 CMR 465.00"), .review, 17450⟩,
  -- REGULATORY AUTHORITY 103 CMR 465.00: M.G.L. c. 124, § 1(e) and c. 127, §§ 48, 49, 49A.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 103 CMR 465.00: M.G.L. c. 124, § 1(e) and c. 127, §§ 48, 49, 49A.", [], (.fact "REGULATORY AUTHORITY 103 CMR 465.00: M.G.L. c. 124, § 1(e) and c. 127, §§ 48, 49, 49A."), .nonoperative, 17451⟩,
  -- (PAGES 197 THROUGH 200 ARE RESERVED FOR FUTURE USE.)
  ⟨.statement, "", .yes, .no, "(PAGES 197 THROUGH 200 ARE RESERVED FOR FUTURE USE.)", [], (.fact "(PAGES 197 THROUGH 200 ARE RESERVED FOR FUTURE USE.)"), .nonoperative, 17452⟩
]
def art1053 : Article := ⟨1053,"103 CMR 465.19",art1053p0⟩

-- 103 CMR 471.01 https://www.mass.gov/regulations/103-CMR-47100-religious-programs-and-services
def art1054p0 : Array Rule := #[
  -- The purpose of 103 CMR 471.00 is to establish Departmental guidelines regarding religious programs and services in the institutions of the Department of Correction.
  ⟨.purpose, "The", .yes, .no, "103 CMR 471.00 is to establish Departmental guidelines regarding religious programs and services in the institutions of the Department of Correction", [], (.fact "103 CMR 471.00 is to establish Departmental guidelines regarding religious programs and services in the institutions of the Department of Correction"), .review, 17453⟩,
  -- 103 CMR 471.00 is not intended to confer any procedural or substantive rights or any private cause of action not otherwise granted by state or federal law.
  ⟨.statement, "", .yes, .no, "103 CMR 471.00 is not intended to confer any procedural or substantive rights or any private cause of action not otherwise granted by state or federal law.", [], (.fact "103 CMR 471.00 is not intended to confer any procedural or substantive rights or any private cause of action not otherwise granted by state or federal law."), .nonoperative, 17454⟩
]
def art1054 : Article := ⟨1054,"103 CMR 471.01",art1054p0⟩

-- 103 CMR 471.02 https://www.mass.gov/regulations/103-CMR-47100-religious-programs-and-services
def art1055p0 : Array Rule := #[
  -- 103 CMR 471.00 cancels all previous Departmental and institutional policy statements, bulletins, directives, orders, notices, rules or regulations regarding religious programs and services.
  ⟨.repeal, "103 CMR 471.00", .yes, .no, "all previous Departmental and institutional policy statements, bulletins, directives, orders, notices, rules or regulations regarding religious programs and services", [], (.fact "all previous Departmental and institutional policy statements, bulletins, directives, orders, notices, rules or regulations regarding religious programs and services"), .review, 17455⟩
]
def art1055 : Article := ⟨1055,"103 CMR 471.02",art1055p0⟩

-- 103 CMR 471.03 https://www.mass.gov/regulations/103-CMR-47100-religious-programs-and-services
def art1056p0 : Array Rule := #[
  -- 103 CMR 471.00 is applicable to all employees and inmates at all state correctional institutions.
  ⟨.scope, "103 CMR 471.00", .yes, .no, "to all employees and inmates at all state correctional institutions", [], (.fact "to all employees and inmates at all state correctional institutions"), .review, 17456⟩
]
def art1056 : Article := ⟨1056,"103 CMR 471.03",art1056p0⟩

-- 103 CMR 471.04 https://www.mass.gov/regulations/103-CMR-47100-religious-programs-and-services
def art1057p0 : Array Rule := #[
  -- 103 CMR 471.00 shall be maintained within the Central Policy File of the Department and shall be accessible to all Department employees.
  ⟨.duty, "103 CMR 471.00", .yes, .no, "be maintained within the Central Policy File of the Department and shall be accessible to all Department employees", [], (.both (.fact "be maintained within the Central Policy File of the Department") (.fact "be accessible to all Department employees")), .review, 17457⟩,
  -- A copy shall also be maintained in each Superintendent's Central Policy File and at each inmate library.
  ⟨.duty, "A copy", .yes, .no, "also be maintained in each Superintendent's Central Policy File and at each inmate library", [], (.fact "also be maintained in each Superintendent's Central Policy File and at each inmate library"), .review, 17458⟩
]
def art1057 : Article := ⟨1057,"103 CMR 471.04",art1057p0⟩

-- 103 CMR 471.05 https://www.mass.gov/regulations/103-CMR-47100-religious-programs-and-services
def art1058p0 : Array Rule := #[
  -- Accredited Representative. Clergy authorized by the central or local governing body of a recognized religious group or denomination to represent that group or denomination in performing religious programs and services.
  ⟨.statement, "", .yes, .no, "Accredited Representative. Clergy authorized by the central or local governing body of a recognized religious group or denomination to represent that group or denomination in performing religious programs and services.", [], (.fact "Accredited Representative. Clergy authorized by the central or local governing body of a recognized religious group or denomination to represent that group or denomination in performing religious programs and services."), .nonoperative, 17459⟩,
  -- Approved Visiting Area. Areas so designated by the Superintendent or a designee where inmates and their visitors may conduct visits.
  ⟨.permission, "Approved Visiting Area. Areas so designated by the Superintendent or a designee", (.fact "where inmates and their visitors"), .no, "conduct visits", [], (.fact "conduct visits"), .review, 17460⟩,
  -- Assistant Deputy Commissioner of Reentry.
  ⟨.statement, "", .yes, .no, "Assistant Deputy Commissioner of Reentry.", [], (.fact "Assistant Deputy Commissioner of Reentry."), .nonoperative, 17461⟩,
  -- The executive staff person whose duties include, but are not limited to, the management of Classification, Inmate Training and Education, Programs and Reentry Divisions.
  ⟨.inclusion, "The executive staff person", (.fact "whose duties"), .no, "but are not limited to, the management of Classification, Inmate Training and Education, Programs and Reentry Divisions", [], (.fact "but are not limited to, the management of Classification, Inmate Training and Education, Programs and Reentry Divisions"), .review, 17462⟩,
  -- Assistant Deputy Commissioner - Northern/Southern Sector.
  ⟨.statement, "", .yes, .no, "Assistant Deputy Commissioner - Northern/Southern Sector.", [], (.fact "Assistant Deputy Commissioner - Northern/Southern Sector."), .nonoperative, 17463⟩,
  -- The senior level managers who report to the Deputy Commissioner, Prison Division and are responsible for ensuring policy compliance and standardization of procedures for facilities in each sector, in such areas as staff development, labor management, disorder management, and overall operations.
  ⟨.statement, "", .yes, .no, "The senior level managers who report to the Deputy Commissioner, Prison Division and are responsible for ensuring policy compliance and standardization of procedures for facilities in each sector, in such areas as staff development, labor management, disorder management, and overall operations.", [], (.fact "The senior level managers who report to the Deputy Commissioner, Prison Division and are responsible for ensuring policy compliance and standardization of procedures for facilities in each sector, in such areas as staff development, labor management, disorder management, and overall operations."), .nonoperative, 17464⟩,
  -- (MA REG. # 1334, Dated 3-10-17) Clergy.
  ⟨.statement, "", .yes, .no, "(MA REG. # 1334, Dated 3-10-17) Clergy.", [], (.fact "(MA REG. # 1334, Dated 3-10-17) Clergy."), .nonoperative, 17465⟩,
  -- A person ordained to perform pastoral or sacerdotal functions in a Christian church or the official of a non-Christian church.
  ⟨.statement, "", .yes, .no, "A person ordained to perform pastoral or sacerdotal functions in a Christian church or the official of a non-Christian church.", [], (.fact "A person ordained to perform pastoral or sacerdotal functions in a Christian church or the official of a non-Christian church."), .nonoperative, 17466⟩,
  -- Commissioner. Commissioner of the Department of Correction.
  ⟨.statement, "", .yes, .no, "Commissioner. Commissioner of the Department of Correction.", [], (.fact "Commissioner. Commissioner of the Department of Correction."), .nonoperative, 17467⟩,
  -- Community Religious Volunteer. Any person from the community, 21 years of age or older, and approved via the volunteer application process to assist a chaplain and/or to provide religious programs or services to inmates.
  ⟨.definition, "Community Religious Volunteer", .yes, .no, "Any person from the community, 21 years of age or older, and approved via the volunteer application process to assist a chaplain and/or to provide religious programs or services to inmates", [], (.fact "Any person from the community, 21 years of age or older, and approved via the volunteer application process to assist a chaplain and/or to provide religious programs or services to inmates"), .review, 17468⟩,
  -- Department. The Department of Correction.
  ⟨.definition, "Department", .yes, .no, "The Department of Correction", [], (.fact "The Department of Correction"), .review, 17469⟩,
  -- Deputy Commissioner of Clinical Services and Reentry.
  ⟨.statement, "", .yes, .no, "Deputy Commissioner of Clinical Services and Reentry.", [], (.fact "Deputy Commissioner of Clinical Services and Reentry."), .nonoperative, 17470⟩,
  -- The executive staff person whose duties include, but are not limited to, the management of Classification, Inmate Training and Education, Health Services, Programs and Reentry Divisions.
  ⟨.inclusion, "The executive staff person", (.fact "whose duties"), .no, "but are not limited to, the management of Classification, Inmate Training and Education, Health Services, Programs and Reentry Divisions", [], (.fact "but are not limited to, the management of Classification, Inmate Training and Education, Health Services, Programs and Reentry Divisions"), .review, 17471⟩,
  -- Inmate Management System (IMS). The Department's automated information system that provides processing, storage and retrieval of inmate related information needed by Department personnel and other authorized users within the criminal justice system.
  ⟨.definition, "Inmate Management System (IMS)", .yes, .no, "The Department's automated information system that provides processing, storage and retrieval of inmate related information needed by Department personnel and other authorized users within the criminal justice system", [], (.fact "The Department's automated information system that provides processing, storage and retrieval of inmate related information needed by Department personnel and other authorized users within the criminal justice system"), .review, 17472⟩,
  -- Inmate Religious Services Request Form.
  ⟨.statement, "", .yes, .no, "Inmate Religious Services Request Form.", [], (.fact "Inmate Religious Services Request Form."), .nonoperative, 17473⟩,
  -- The form that shall be used to initiate all inmate requests for religious services or religious items not presently approved.
  ⟨.duty, "The form", (.fact "that"), .no, "be used to initiate all inmate requests for religious services or religious items not presently approved", [], (.fact "be used to initiate all inmate requests for religious services or religious items not presently approved"), .review, 17474⟩,
  -- The Inmate Religious Services Request Form is available in all inmate libraries.
  ⟨.statement, "", .yes, .no, "The Inmate Religious Services Request Form is available in all inmate libraries.", [], (.fact "The Inmate Religious Services Request Form is available in all inmate libraries."), .nonoperative, 17475⟩,
  -- Institution Chaplain. A member of a recognized religious group or denomination who is employed by the Department to provide religious programs and pastoral services to inmates.
  ⟨.definition, "Institution Chaplain", .yes, .no, "A member of a recognized religious group or denomination who is employed by the Department to provide religious programs and pastoral services to inmates", [], (.fact "A member of a recognized religious group or denomination who is employed by the Department to provide religious programs and pastoral services to inmates"), .review, 17476⟩,
  -- Ordain. To invest officially with ministerial or priestly authority.
  ⟨.statement, "", .yes, .no, "Ordain. To invest officially with ministerial or priestly authority.", [], (.fact "Ordain. To invest officially with ministerial or priestly authority."), .nonoperative, 17477⟩,
  -- Religious Program. A program which is religious in nature and which serves to provide religious education.
  ⟨.definition, "Religious Program", .yes, .no, "A program which is religious in nature and which serves to provide religious education", [], (.fact "A program which is religious in nature and which serves to provide religious education"), .review, 17478⟩,
  -- Religious Service. A meeting which is religious in nature and provides an opportunity for worship, fellowship, and/or congregational participation.
  ⟨.definition, "Religious Service", .yes, .no, "A meeting which is religious in nature and provides an opportunity for worship, fellowship, and/or congregational participation", [], (.fact "A meeting which is religious in nature and provides an opportunity for worship, fellowship, and/or congregational participation"), .review, 17479⟩,
  -- Religious Services Handbook. A reference guide for Department administrators and employees which provides general information about a variety of religions and religious practices as well as a list of approved religious practices and property items.
  ⟨.definition, "Religious Services Handbook", .yes, .no, "A reference guide for Department administrators and employees which provides general information about a variety of religions and religious practices as well as a list of approved religious practices and property items", [], (.fact "A reference guide for Department administrators and employees which provides general information about a variety of religions and religious practices as well as a list of approved religious practices and property items"), .review, 17480⟩,
  -- The Religious Services Handbook does not confer any rights or remedies to inmates.
  ⟨.exclusion, "The Religious Services Handbook", .yes, .no, "any rights or remedies to inmates", [], (.fact "any rights or remedies to inmates"), .review, 17481⟩,
  -- The Religious Services Handbook shall be maintained in all inmate law libraries.
  ⟨.duty, "The Religious Services Handbook", .yes, .no, "be maintained in all inmate law libraries", [], (.fact "be maintained in all inmate law libraries"), .review, 17482⟩
]
def art1058p1 : Array Rule := #[
  -- Religious Services Review Committee.
  ⟨.statement, "", .yes, .no, "Religious Services Review Committee.", [], (.fact "Religious Services Review Committee."), .nonoperative, 17483⟩,
  -- A committee consisting of the Deputy Commissioner of Clinical Services and Reentry, the Assistant Deputy Commissioners of the Northern and Southern Sectors, and the Director of Program Services.
  ⟨.statement, "", .yes, .no, "A committee consisting of the Deputy Commissioner of Clinical Services and Reentry, the Assistant Deputy Commissioners of the Northern and Southern Sectors, and the Director of Program Services.", [], (.fact "A committee consisting of the Deputy Commissioner of Clinical Services and Reentry, the Assistant Deputy Commissioners of the Northern and Southern Sectors, and the Director of Program Services."), .nonoperative, 17484⟩,
  -- The Committee is responsible for meeting regularly to review requests for new religious practices, services or items, and to render their decisions upon these requests.
  ⟨.statement, "", .yes, .no, "The Committee is responsible for meeting regularly to review requests for new religious practices, services or items, and to render their decisions upon these requests.", [], (.fact "The Committee is responsible for meeting regularly to review requests for new religious practices, services or items, and to render their decisions upon these requests."), .nonoperative, 17485⟩,
  -- Shift Commander. The officer who has overall responsibility for the security of the institution and the care and supervision of all inmates and custodial staff during a given tour of duty.
  ⟨.definition, "Shift Commander", .yes, .no, "The officer who has overall responsibility for the security of the institution and the care and supervision of all inmates and custodial staff during a given tour of duty", [], (.fact "The officer who has overall responsibility for the security of the institution and the care and supervision of all inmates and custodial staff during a given tour of duty"), .review, 17486⟩,
  -- Special Diet Request Form. The form that shall be used to initiate all inmate requests for a special religious diet.
  ⟨.duty, "Special Diet Request Form. The form", (.fact "that"), .no, "be used to initiate all inmate requests for a special religious diet", [], (.fact "be used to initiate all inmate requests for a special religious diet"), .review, 17487⟩,
  -- The Special Diet Request Form is available in all inmate libraries.
  ⟨.statement, "", .yes, .no, "The Special Diet Request Form is available in all inmate libraries.", [], (.fact "The Special Diet Request Form is available in all inmate libraries."), .nonoperative, 17488⟩,
  -- Special Visit. Any type of inmate visit which requires express authorization from the Superintendent or a designee.
  ⟨.definition, "Special Visit", .yes, .no, "Any type of inmate visit which requires express authorization from the Superintendent or a designee", [], (.fact "Any type of inmate visit which requires express authorization from the Superintendent or a designee"), .review, 17489⟩,
  -- Special Visiting Area. Any area of the institution, not usually used for visiting purposes, which may be used for a particular inmate visit with the express authorization of the Superintendent.
  ⟨.permission, "Special Visiting Area. Any area of the institution, not usually used for visiting purposes", (.fact "which"), .no, "be used for a particular inmate visit with the express authorization of the Superintendent", [], (.fact "be used for a particular inmate visit with the express authorization of the Superintendent"), .review, 17490⟩,
  -- Superintendent. Chief administrative officer of a correctional institution.
  ⟨.statement, "", .yes, .no, "Superintendent. Chief administrative officer of a correctional institution.", [], (.fact "Superintendent. Chief administrative officer of a correctional institution."), .nonoperative, 17491⟩,
  -- Unauthorized Practices. The following religious practices and activities are never authorized:
  ⟨.definition, "Unauthorized Practices", .yes, .no, "The following religious practices and activities are never authorized", [], (.fact "The following religious practices and activities are never authorized"), .review, 17492⟩,
  -- (a) animal sacrifice; (b) language or behaviors that could reasonably be construed as a threat to safety, security, or the orderly running of the institution, (e.g., curses);
  ⟨.statement, "", .yes, .no, "(a) animal sacrifice; (b) language or behaviors that could reasonably be construed as a threat to safety, security, or the orderly running of the institution, (e.g., curses);", [], (.fact "(a) animal sacrifice; (b) language or behaviors that could reasonably be construed as a threat to safety, security, or the orderly running of the institution, (e.g., curses);"), .nonoperative, 17493⟩,
  -- (c) nudity; (d) self-mutilation; (e) use, display, or possession of weapons or what appears to be a weapon (e.g., paper sword, toy gun);
  ⟨.statement, "", .yes, .no, "(c) nudity; (d) self-mutilation; (e) use, display, or possession of weapons or what appears to be a weapon (e.g., paper sword, toy gun);", [], (.fact "(c) nudity; (d) self-mutilation; (e) use, display, or possession of weapons or what appears to be a weapon (e.g., paper sword, toy gun);"), .nonoperative, 17494⟩,
  -- (f) paramilitary exercises; (g) self-defense training;
  ⟨.statement, "", .yes, .no, "(f) paramilitary exercises; (g) self-defense training;", [], (.fact "(f) paramilitary exercises; (g) self-defense training;"), .nonoperative, 17495⟩,
  -- (h) sexual acts; (i) profanity; (j) consumption of alcohol;
  ⟨.statement, "", .yes, .no, "(h) sexual acts; (i) profanity; (j) consumption of alcohol;", [], (.fact "(h) sexual acts; (i) profanity; (j) consumption of alcohol;"), .nonoperative, 17496⟩,
  -- (k) ingestion of illegal substances;
  ⟨.statement, "", .yes, .no, "(k) ingestion of illegal substances;", [], (.fact "(k) ingestion of illegal substances;"), .nonoperative, 17497⟩,
  -- (l) proselytizing; (m) encryption;
  ⟨.statement, "", .yes, .no, "(l) proselytizing; (m) encryption;", [], (.fact "(l) proselytizing; (m) encryption;"), .nonoperative, 17498⟩,
  -- and (n) disparagement of other religions.
  ⟨.statement, "", .yes, .no, "and (n) disparagement of other religions.", [], (.fact "and (n) disparagement of other religions."), .nonoperative, 17499⟩,
  -- Visiting Clergy. A clergy person of a recognized religious group or denomination who is granted access to an institution, after consultation with an institution chaplain and with the approval of the Superintendent or a designee for a specified period of time, for the purpose of providing a religious service.
  ⟨.definition, "Visiting Clergy", .yes, .no, "A clergy person of a recognized religious group or denomination who is granted access to an institution, after consultation with an institution chaplain and with the approval of the Superintendent or a designee for a specified period of time, for the purpose of providing a religious service", [], (.fact "A clergy person of a recognized religious group or denomination who is granted access to an institution, after consultation with an institution chaplain and with the approval of the Superintendent or a designee for a specified period of time, for the purpose of providing a religious service"), .review, 17500⟩,
  -- Volunteer Chaplain. A chaplain, approved via the volunteer application process, who provides services on a scheduled basis and who is not compensated by the Department for such services.
  ⟨.definition, "Volunteer Chaplain", .yes, .no, "A chaplain, approved via the volunteer application process, who provides services on a scheduled basis and who is not compensated by the Department for such services", [], (.fact "A chaplain, approved via the volunteer application process, who provides services on a scheduled basis and who is not compensated by the Department for such services"), .review, 17501⟩
]
def art1058 : Article := ⟨1058,"103 CMR 471.05",(art1058p0 ++ art1058p1)⟩

-- 103 CMR 471.06 https://www.mass.gov/regulations/103-CMR-47100-religious-programs-and-services
def art1059p0 : Array Rule := #[
  -- (1) General. The rights of inmates to practice their religious beliefs, or to confer with the clergy person of an accredited religious group shall not be abridged, provided that these activities do not threaten the safety, security or orderly running of the institution.
  ⟨.ban, "General. The rights of inmates to practice their religious beliefs, or to confer with the clergy person of an accredited religious group", (.fact "provided that these activities do not threaten the safety, security or orderly running of the institution"), .no, "be abridged", [], (.fact "be abridged"), .review, 17502⟩,
  -- Specifically, subject to subsequent provisions of this policy, the following shall apply:
  ⟨.construction, "Specifically, the following", (.fact "subject to subsequent provisions of this policy"), .no, "apply", [], (.fact "apply"), .review, 17503⟩,
  -- (a) No inmate shall be denied the exercise of religious beliefs and the liberty of worship according to the dictates of his or her conscience.
  ⟨.ban, "inmate", .yes, .no, "be denied the exercise of religious beliefs and the liberty of worship according to the dictates of his or her conscience", [], (.fact "be denied the exercise of religious beliefs and the liberty of worship according to the dictates of his or her conscience"), .review, 17504⟩,
  -- (b) No inmate shall be required or expected to attend any religious programs or services, or to adhere to any religious belief.
  ⟨.ban, "inmate", .yes, .no, "be required or expected to attend any religious programs or services, or to adhere to any religious belief", [], (.fact "be required or expected to attend any religious programs or services, or to adhere to any religious belief"), .review, 17505⟩,
  -- (c) No inmate shall be denied personal contact with accredited representatives of his or her faith.
  ⟨.ban, "inmate", .yes, .no, "be denied personal contact with accredited representatives of his or her faith", [], (.fact "be denied personal contact with accredited representatives of his or her faith"), .review, 17506⟩,
  -- (d) Inmates shall notify the Department of their religious affiliation at the time of their initial booking.
  ⟨.duty, "Inmates", .yes, .no, "notify the Department of their religious affiliation at the time of their initial booking", [], (.fact "notify the Department of their religious affiliation at the time of their initial booking"), .draft, 17507⟩,
  -- Booking staff shall enter the reported religious affiliation in the designated IMS screen.
  ⟨.duty, "Booking staff", .yes, .no, "enter the reported religious affiliation in the designated IMS screen", [], (.fact "enter the reported religious affiliation in the designated IMS screen"), .draft, 17508⟩,
  -- Any inmate who requests to change his or her religious affiliation shall notify the Superintendent's designee in writing.
  ⟨.duty, "Any inmate", (.fact "who requests to change his or her religious affiliation"), .no, "notify the Superintendent's designee in writing", [], (.fact "notify the Superintendent's designee in writing"), .review, 17509⟩,
  -- The inmate shall be asked a series of written questions by the Superintendent's designee to determine the inmate's sincerity of belief.
  ⟨.duty, "The inmate", .yes, .no, "be asked a series of written questions by the Superintendent's designee to determine the inmate's sincerity of belief", [], (.fact "be asked a series of written questions by the Superintendent's designee to determine the inmate's sincerity of belief"), .review, 17510⟩,
  -- Inmates shall be allowed to change their religious affiliation once per year.
  ⟨.duty, "Inmates", .yes, .no, "be allowed to change their religious affiliation once per year", [], (.fact "be allowed to change their religious affiliation once per year"), .review, 17511⟩,
  -- When there are changes to an inmate's religious affiliation, the designated IMS screen shall be updated by the Superintendent's designee.
  ⟨.duty, "the designated IMS screen", (.fact "When there are changes to an inmate's religious affiliation"), .no, "be updated by the Superintendent's designee", [], (.fact "be updated by the Superintendent's designee"), .review, 17512⟩,
  -- Inmates may declare only one faith at a time.
  ⟨.permission, "Inmates", .yes, .no, "declare only one faith at a time", [], (.fact "declare only one faith at a time"), .review, 17513⟩,
  -- (2) Security. No portion of 103 CMR 471.00 shall be interpreted or implemented in such a way as to threaten the security, safety or well-being of the institution, its visitors, volunteers, vendors, inmates, staff or the public.
  ⟨.duty, "Security. No portion of 103 CMR 471.00", .yes, .no, "be interpreted or implemented in such a way as to threaten the security, safety or well-being of the institution, its visitors, volunteers, vendors, inmates, staff or the public", [], (.fact "be interpreted or implemented in such a way as to threaten the security, safety or well-being of the institution, its visitors, volunteers, vendors, inmates, staff or the public"), .review, 17514⟩,
  -- (3) Limitation of Access. The Superintendent or designee may limit religious programs, practices or services if such would threaten the security, safety or well-being of the institution, its visitors, volunteers, vendors, inmates, staff or the public, and where there are specific facts to substantiate the threat.
  ⟨.permission, "Limitation of Access. The Superintendent or designee", (.both (.fact "if such would threaten the security, safety or well-being of the institution, its visitors, volunteers, vendors, inmates, staff or the public,") (.fact "where there are specific facts to substantiate the threat")), .no, "limit religious programs, practices or services", [], (.fact "limit religious programs, practices or services"), .review, 17515⟩,
  -- Superintendents with questions regarding the limitation of religious programs, practices or services should contact the Assistant Deputy Commissioner.
  ⟨.procedure, "Superintendents with questions regarding the limitation of religious programs, practices or services", .yes, .no, "contact the Assistant Deputy Commissioner", [], (.fact "contact the Assistant Deputy Commissioner"), .review, 17516⟩,
  -- All limitations of religious programs, practices and services will be documented via a letter to the Deputy Commissioner of Reentry.
  ⟨.procedure, "All limitations of religious programs, practices and services", .yes, .no, "be documented via a letter to the Deputy Commissioner of Reentry", [], (.fact "be documented via a letter to the Deputy Commissioner of Reentry"), .review, 17517⟩,
  -- (4) Cancellation of Programs and Services.
  ⟨.statement, "", .yes, .no, "(4) Cancellation of Programs and Services.", [], (.fact "(4) Cancellation of Programs and Services."), .nonoperative, 17518⟩,
  -- The Superintendent or designee shall have the right, without notice, to cancel, postpone, restrict, or limit an inmate's participation in any religious program, practice or service.
  ⟨.duty, "The Superintendent or designee", .yes, .no, "have the right, without notice, to cancel, postpone, restrict, or limit an inmate's participation in any religious program, practice or service", [], (.fact "have the right, without notice, to cancel, postpone, restrict, or limit an inmate's participation in any religious program, practice or service"), .review, 17519⟩,
  -- This action will be exercised only if the religious activity, or the inmate's participation in the activity, could jeopardize the security, safety or well-being of the institution, its visitors, volunteers, vendors, inmates, staff or the public.
  ⟨.procedure, "This action", (.fact "only if the religious activity, or the inmate's participation in the activity, could jeopardize the security, safety or well-being of the institution, its visitors, volunteers, vendors, inmates, staff or the public"), .no, "be exercised", [], (.fact "be exercised"), .review, 17520⟩,
  -- All cancellations, postponements or restrictions will be documented by the Shift Commander, and written notification and explanation will be given to the Institution Chaplain.
  ⟨.procedure, "All cancellations, postponements or restrictions", .yes, .no, "be documented by the Shift Commander, and written notification and explanation will be given to the Institution Chaplain", [], (.fact "be documented by the Shift Commander, and written notification and explanation will be given to the Institution Chaplain"), .review, 17521⟩
]
def art1059 : Article := ⟨1059,"103 CMR 471.06",art1059p0⟩

-- 103 CMR 471.07 https://www.mass.gov/regulations/103-CMR-47100-religious-programs-and-services
def art1060p0 : Array Rule := #[
  -- (1) General. Inmate services and religious programs shall be planned, supervised and directed, including the approval and training of both lay and clergy volunteers from faiths represented by the inmate population, by Institution Chaplains or by the Superintendent's designee, as appropriate.
  ⟨.duty, "General. Inmate services and religious programs", .yes, .no, "be planned, supervised and directed, including the approval and training of both lay and clergy volunteers from faiths represented by the inmate population, by Institution Chaplains or by the Superintendent's designee, as appropriate", [], (.fact "be planned, supervised and directed, including the approval and training of both lay and clergy volunteers from faiths represented by the inmate population, by Institution Chaplains or by the Superintendent's designee, as appropriate"), .review, 17522⟩,
  -- (2) Institution Chaplain. The services of an Institution Chaplain shall be made available upon request at all institutions, depending upon need.
  ⟨.duty, "Institution Chaplain. The services of an Institution Chaplain", (.fact "upon request at all institutions, depending upon need"), .no, "be made available", [], (.fact "be made available"), .review, 17523⟩,
  -- The Chaplain shall work under the direction of the Director of Program Services or designee, with onsite supervision provided by the Superintendent's designee.
  ⟨.duty, "The Chaplain", .yes, .no, "work under the direction of the Director of Program Services or designee, with onsite supervision provided by the Superintendent's designee", [], (.fact "work under the direction of the Director of Program Services or designee, with onsite supervision provided by the Superintendent's designee"), .review, 17524⟩,
  -- The Institution Chaplain shall also develop and maintain relationships with community religious groups and resources for the purpose of making referrals for inmate reentry planning purposes.
  ⟨.duty, "The Institution Chaplain", .yes, .no, "also develop and maintain relationships with community religious groups and resources for the purpose of making referrals for inmate reentry planning purposes", [], (.fact "also develop and maintain relationships with community religious groups and resources for the purpose of making referrals for inmate reentry planning purposes"), .review, 17525⟩,
  -- (3) Selection and Hiring of Chaplains.
  ⟨.statement, "", .yes, .no, "(3) Selection and Hiring of Chaplains.", [], (.fact "(3) Selection and Hiring of Chaplains."), .nonoperative, 17526⟩,
  -- Selection and hiring of Chaplains shall be in accordance with 103 DOC 201: Selection and Hiring.
  ⟨.duty, "Selection and hiring of Chaplains", .yes, .no, "be in accordance with 103 DOC 201: Selection and Hiring", [], (.fact "be in accordance with 103 DOC 201: Selection and Hiring"), .review, 17527⟩,
  -- The interview panel shall also include the Director of Program Services or designee, and the Director of Treatment or the Superintendent's designee at the institution where the vacancy exists.
  ⟨.duty, "The interview panel", (.fact "where the vacancy exists"), .no, "also include the Director of Program Services or designee, and the Director of Treatment or the Superintendent's designee at the institution", [], (.fact "also include the Director of Program Services or designee, and the Director of Treatment or the Superintendent's designee at the institution"), .review, 17528⟩,
  -- (4) Ecclesiastical Endorsement. A Jewish Chaplain shall have the endorsement of a rabbinical chaplaincy commission.
  ⟨.duty, "Ecclesiastical Endorsement. A Jewish Chaplain", .yes, .no, "have the endorsement of a rabbinical chaplaincy commission", [], (.fact "have the endorsement of a rabbinical chaplaincy commission"), .review, 17529⟩,
  -- A Catholic Chaplain shall have the endorsement of the local Archbishop.
  ⟨.duty, "A Catholic Chaplain", .yes, .no, "have the endorsement of the local Archbishop", [], (.fact "have the endorsement of the local Archbishop"), .draft, 17530⟩,
  -- A Protestant Chaplain shall have the endorsement of his or her local church and the appropriate ecclesiastical authority.
  ⟨.duty, "A Protestant Chaplain", .yes, .no, "have the endorsement of his or her local church and the appropriate ecclesiastical authority", [], (.fact "have the endorsement of his or her local church and the appropriate ecclesiastical authority"), .review, 17531⟩,
  -- A Muslim Chaplain shall have the endorsement of the Imam of the Muslin Chaplain’s local Masjid.
  ⟨.duty, "A Muslim Chaplain", .yes, .no, "have the endorsement of the Imam of the Muslin Chaplain’s local Masjid", [], (.fact "have the endorsement of the Imam of the Muslin Chaplain’s local Masjid"), .draft, 17532⟩,
  -- (5) Duties and Responsibilities. The Institution Chaplain shall have physical access to all areas of the institution and be responsible for:
  ⟨.duty, "Duties and Responsibilities. The Institution Chaplain", .yes, .no, "have physical access to all areas of the institution and be responsible for", [], (.fact "have physical access to all areas of the institution and be responsible for"), .review, 17533⟩,
  -- (a) Planning, developing, coordinating and implementing inmate religious programs and services.
  ⟨.statement, "", .yes, .no, "(a) Planning, developing, coordinating and implementing inmate religious programs and services.", [], (.fact "(a) Planning, developing, coordinating and implementing inmate religious programs and services."), .nonoperative, 17534⟩,
  -- (b) Completing special activity and program applications for all religious programming with the exception of pure worship services.
  ⟨.statement, "", .yes, .no, "(b) Completing special activity and program applications for all religious programming with the exception of pure worship services.", [], (.fact "(b) Completing special activity and program applications for all religious programming with the exception of pure worship services."), .nonoperative, 17535⟩,
  -- (c) Establishing schedules, calendars, postings or other methods of informing inmates and staff of existing and planned religious programs and services.
  ⟨.statement, "", .yes, .no, "(c) Establishing schedules, calendars, postings or other methods of informing inmates and staff of existing and planned religious programs and services.", [], (.fact "(c) Establishing schedules, calendars, postings or other methods of informing inmates and staff of existing and planned religious programs and services."), .nonoperative, 17536⟩,
  -- Programs shall be planned in conjunction with the Superintendent's designee.
  ⟨.duty, "Programs", .yes, .no, "be planned in conjunction with the Superintendent's designee", [], (.fact "be planned in conjunction with the Superintendent's designee"), .review, 17537⟩,
  -- (d) Providing supervision to all religious programs including, but not limited to: 1.
  ⟨.statement, "", .yes, .no, "(d) Providing supervision to all religious programs including, but not limited to: 1.", [], (.fact "(d) Providing supervision to all religious programs including, but not limited to: 1."), .nonoperative, 17538⟩,
  -- Recruiting, screening and orienting prospective volunteers for religious programs and services;
  ⟨.statement, "", .yes, .no, "Recruiting, screening and orienting prospective volunteers for religious programs and services;", [], (.fact "Recruiting, screening and orienting prospective volunteers for religious programs and services;"), .nonoperative, 17539⟩,
  -- 2. Utilizing volunteer chaplains; 3.
  ⟨.statement, "", .yes, .no, "2. Utilizing volunteer chaplains; 3.", [], (.fact "2. Utilizing volunteer chaplains; 3."), .nonoperative, 17540⟩,
  -- Approval and training of both lay and clergy volunteers from faiths represented by the inmate population.
  ⟨.statement, "", .yes, .no, "Approval and training of both lay and clergy volunteers from faiths represented by the inmate population.", [], (.fact "Approval and training of both lay and clergy volunteers from faiths represented by the inmate population."), .nonoperative, 17541⟩,
  -- (e) Providing pastoral counseling and guidance to the inmate population.
  ⟨.statement, "", .yes, .no, "(e) Providing pastoral counseling and guidance to the inmate population.", [], (.fact "(e) Providing pastoral counseling and guidance to the inmate population."), .nonoperative, 17542⟩,
  -- (f) Consulting with and advising professional staff on religious/spiritual issues associated with the inmate population.
  ⟨.statement, "", .yes, .no, "(f) Consulting with and advising professional staff on religious/spiritual issues associated with the inmate population.", [], (.fact "(f) Consulting with and advising professional staff on religious/spiritual issues associated with the inmate population."), .nonoperative, 17543⟩,
  -- (g) Submitting an annual budget request to the Superintendent or designee.
  ⟨.statement, "", .yes, .no, "(g) Submitting an annual budget request to the Superintendent or designee.", [], (.fact "(g) Submitting an annual budget request to the Superintendent or designee."), .nonoperative, 17544⟩,
  -- (h) Working with the Director of Program Services to develop resources and to expand and/or improve religious services.
  ⟨.statement, "", .yes, .no, "(h) Working with the Director of Program Services to develop resources and to expand and/or improve religious services.", [], (.fact "(h) Working with the Director of Program Services to develop resources and to expand and/or improve religious services."), .nonoperative, 17545⟩
]
def art1060p1 : Array Rule := #[
  -- (i) Attending Chaplain meetings and professional training as developed by the Director of Program Services.
  ⟨.statement, "", .yes, .no, "(i) Attending Chaplain meetings and professional training as developed by the Director of Program Services.", [], (.fact "(i) Attending Chaplain meetings and professional training as developed by the Director of Program Services."), .nonoperative, 17546⟩,
  -- (j) Attending professional training, seminars, or retreats mandated by the religious group with which the Chaplain is affiliated, approved by the Director of Program Services.
  ⟨.statement, "", .yes, .no, "(j) Attending professional training, seminars, or retreats mandated by the religious group with which the Chaplain is affiliated, approved by the Director of Program Services.", [], (.fact "(j) Attending professional training, seminars, or retreats mandated by the religious group with which the Chaplain is affiliated, approved by the Director of Program Services."), .nonoperative, 17547⟩,
  -- (k) Assisting inmates in the development of reentry plans to meet their religious and spiritual needs.
  ⟨.statement, "", .yes, .no, "(k) Assisting inmates in the development of reentry plans to meet their religious and spiritual needs.", [], (.fact "(k) Assisting inmates in the development of reentry plans to meet their religious and spiritual needs."), .nonoperative, 17548⟩,
  -- When specific referrals are made, they shall be documented in the designated IMS reentry screens.
  ⟨.duty, "they", (.fact "When specific referrals are made"), .no, "be documented in the designated IMS reentry screens", [], (.fact "be documented in the designated IMS reentry screens"), .review, 17549⟩,
  -- (l) Providing direct or indirect religious services for inmates incarcerated at the Institution Chaplain's assigned facility.
  ⟨.statement, "", .yes, .no, "(l) Providing direct or indirect religious services for inmates incarcerated at the Institution Chaplain's assigned facility.", [], (.fact "(l) Providing direct or indirect religious services for inmates incarcerated at the Institution Chaplain's assigned facility."), .nonoperative, 17550⟩,
  -- Once an inmate is transferred or released, the Institution Chaplain shall discontinue services.
  ⟨.duty, "Once an inmate is transferred or released, the Institution Chaplain", .yes, .no, "discontinue services", [], (.fact "discontinue services"), .draft, 17551⟩,
  -- (m) Developing and implementing family reunification activities to foster community support and strengthen inmate reentry.
  ⟨.statement, "", .yes, .no, "(m) Developing and implementing family reunification activities to foster community support and strengthen inmate reentry.", [], (.fact "(m) Developing and implementing family reunification activities to foster community support and strengthen inmate reentry."), .nonoperative, 17552⟩,
  -- Obtaining the written authorization of the Superintendent or designee prior to contacting an inmate's family members.
  ⟨.statement, "", .yes, .no, "Obtaining the written authorization of the Superintendent or designee prior to contacting an inmate's family members.", [], (.fact "Obtaining the written authorization of the Superintendent or designee prior to contacting an inmate's family members."), .nonoperative, 17553⟩,
  -- (n) Developing and maintaining relationships with community religious groups and resources for the purpose of inmate reentry planning.
  ⟨.purpose, "Developing and maintaining relationships with community religious groups and resources for the", .yes, .no, "inmate reentry planning", [], (.fact "inmate reentry planning"), .review, 17554⟩
]
def art1060 : Article := ⟨1060,"103 CMR 471.07",(art1060p0 ++ art1060p1)⟩

-- 103 CMR 471.08 https://www.mass.gov/regulations/103-CMR-47100-religious-programs-and-services
def art1061p0 : Array Rule := #[
  -- (1) General Policy. Each institution shall make reasonable efforts to establish and maintain religious activities and services for all inmates who are affiliated, or wish to become affiliated, with recognized religious denominations or groups.
  ⟨.duty, "General Policy. Each institution", .yes, .no, "make reasonable efforts to establish and maintain religious activities and services for all inmates who are affiliated, or wish to become affiliated, with recognized religious denominations or groups", [], (.fact "make reasonable efforts to establish and maintain religious activities and services for all inmates who are affiliated, or wish to become affiliated, with recognized religious denominations or groups"), .review, 17555⟩,
  -- Approved religious practice and property items for recognized religious denominations or groups are listed in the Religious Services Handbook.
  ⟨.statement, "", .yes, .no, "Approved religious practice and property items for recognized religious denominations or groups are listed in the Religious Services Handbook.", [], (.fact "Approved religious practice and property items for recognized religious denominations or groups are listed in the Religious Services Handbook."), .nonoperative, 17556⟩,
  -- (2) Clergy Services. The Superintendent, or designee, and the Institution Chaplains, should make reasonable efforts to ensure that an accredited representative of an inmate's religious faith is available to provide formal or informal services to inmates who so request wherever the inmate is confined within the institution.
  ⟨.procedure, "Clergy Services. The Superintendent, or designee, and the Institution Chaplains", .yes, .no, "make reasonable efforts to ensure that an accredited representative of an inmate's religious faith is available to provide formal or informal services to inmates who so request wherever the inmate is confined within the institution", [], (.fact "make reasonable efforts to ensure that an accredited representative of an inmate's religious faith is available to provide formal or informal services to inmates who so request wherever the inmate is confined within the institution"), .review, 17557⟩,
  -- (3) Religious Groups. Recognized religious groups or denominations are listed in the Religious Services Handbook.
  ⟨.statement, "", .yes, .no, "(3) Religious Groups. Recognized religious groups or denominations are listed in the Religious Services Handbook.", [], (.fact "(3) Religious Groups. Recognized religious groups or denominations are listed in the Religious Services Handbook."), .nonoperative, 17558⟩,
  -- An inmate who is affiliated with, and wishes to participate in, a recognized religious group not currently functioning at an institution, should comply with the procedures outlined in 103 CMR 471.09.
  ⟨.procedure, "An inmate", (.fact "who is affiliated with, and wishes to participate in, a recognized religious group not currently functioning at an institution"), .no, "comply with the procedures outlined in 103 CMR 471.09", [], (.fact "comply with the procedures outlined in 103 CMR 471.09"), .review, 17559⟩,
  -- (4) Religious Activities. Each religious group is encouraged to plan its own activities, using the appropriate community and institution resources.
  ⟨.statement, "", .yes, .no, "(4) Religious Activities. Each religious group is encouraged to plan its own activities, using the appropriate community and institution resources.", [], (.fact "(4) Religious Activities. Each religious group is encouraged to plan its own activities, using the appropriate community and institution resources."), .nonoperative, 17560⟩,
  -- Religious activities include, but are not limited to: worship, interfaith services, religious instruction, reading and study, religious discussion groups, and pastoral counseling.
  ⟨.inclusion, "Religious activities", .yes, .no, "but are not limited to: worship, interfaith services, religious instruction, reading and study, religious discussion groups, and pastoral counseling", [], (.fact "but are not limited to: worship, interfaith services, religious instruction, reading and study, religious discussion groups, and pastoral counseling"), .review, 17561⟩,
  -- (5) Special Religious Diets. (a) Inmates whose religion places restrictions on diets should be permitted access to a special religious diet.
  ⟨.procedure, "Special Religious Diets. (a) Inmates", (.fact "whose religion places restrictions on diets"), .no, "be permitted access to a special religious diet", [], (.fact "be permitted access to a special religious diet"), .review, 17562⟩,
  -- However, in limited situations where the institution/Department is not able to meet all aspects of a special religious diet request due to security and/or facility limitations, the institution shall make every effort to provide a reasonable accommodation to the diet request.
  ⟨.duty, "However, in limited situations the institution", (.fact "where the institution/Department is not able to meet all aspects of a special religious diet request due to security and/or facility limitations"), .no, "make every effort to provide a reasonable accommodation to the diet request", [], (.fact "make every effort to provide a reasonable accommodation to the diet request"), .review, 17563⟩,
  -- Requests for special religious diets shall be initiated by interested inmates, using the Special Diet Request Form, which is available in all inmate libraries.
  ⟨.duty, "Requests for special religious diets", .yes, .no, "be initiated by interested inmates, using the Special Diet Request Form, which is available in all inmate libraries", [], (.fact "be initiated by interested inmates, using the Special Diet Request Form, which is available in all inmate libraries"), .review, 17564⟩,
  -- The form shall be submitted to the Superintendent's designee.
  ⟨.duty, "The form", .yes, .no, "be submitted to the Superintendent's designee", [], (.fact "be submitted to the Superintendent's designee"), .review, 17565⟩,
  -- To ensure continuity of an inmate's special religious diet upon transfer to another facility, the information shall be entered into the designated IMS screen.
  ⟨.duty, "To ensure continuity of an inmate's special religious diet the information", (.fact "upon transfer to another facility"), .no, "be entered into the designated IMS screen", [], (.fact "be entered into the designated IMS screen"), .review, 17566⟩,
  -- An inmate's abuse of an approved special religious diet may result in his or her removal from a special religious diet.
  ⟨.permission, "An inmate's abuse of an approved special religious diet", .yes, .no, "result in his or her removal from a special religious diet", [], (.fact "result in his or her removal from a special religious diet"), .review, 17567⟩,
  -- (b) Where religious holidays specify particular dietary requirements (e.g., Passover, month of Ramadan), special arrangements should be made so that inmates are able to adhere to their religious beliefs.
  ⟨.procedure, "Passover, month of Ramadan), special arrangements", (.fact "Where religious holidays specify particular dietary requirements (e.g"), .no, "be made so that inmates are able to adhere to their religious beliefs", [], (.fact "be made so that inmates are able to adhere to their religious beliefs"), .review, 17568⟩,
  -- (6) Facilities for Services. Adequate space and equipment shall be provided for the conduct and administration of religious programs.
  ⟨.duty, "Facilities for Services. Adequate space and equipment", .yes, .no, "be provided for the conduct and administration of religious programs", [], (.fact "be provided for the conduct and administration of religious programs"), .review, 17569⟩,
  -- Recognized religious denominations or groups shall be provided a place for services.
  ⟨.duty, "Recognized religious denominations or groups", .yes, .no, "be provided a place for services", [], (.fact "be provided a place for services"), .review, 17570⟩,
  -- Based on security needs, the size of groups at services may be restricted by the Superintendent or designee.
  ⟨.permission, "Based on security needs, the size of groups at services", .yes, .no, "be restricted by the Superintendent or designee", [], (.fact "be restricted by the Superintendent or designee"), .review, 17571⟩,
  -- (7) Scheduling. Institution Chaplains shall post religious program and service schedules in appropriate housing units to keep inmates and staff informed of religious programs and services.
  ⟨.duty, "Scheduling. Institution Chaplains", .yes, .no, "post religious program and service schedules in appropriate housing units to keep inmates and staff informed of religious programs and services", [], (.fact "post religious program and service schedules in appropriate housing units to keep inmates and staff informed of religious programs and services"), .review, 17572⟩,
  -- (8) Special Services. Special religious services may be scheduled with visitors and inmates with approval of the Superintendent.
  ⟨.permission, "Special Services. Special religious services", .yes, .no, "be scheduled with visitors and inmates with approval of the Superintendent", [], (.fact "be scheduled with visitors and inmates with approval of the Superintendent"), .review, 17573⟩,
  -- (9) Religious Publications. Inmates may have access to approved religious books, magazines, and newspapers as set forth in 103 CMR 403.00: Inmate Property, and 481.00: Inmate Mail.
  ⟨.permission, "Religious Publications. Inmates", .yes, .no, "have access to approved religious books, magazines, and newspapers as set forth in 103 CMR 403.00: Inmate Property, and 481.00: Inmate Mail", [], (.fact "have access to approved religious books, magazines, and newspapers as set forth in 103 CMR 403.00: Inmate Property, and 481.00: Inmate Mail"), .review, 17574⟩,
  -- Inmates shall not have direct access to the Internet to order religious books.
  ⟨.ban, "Inmates", .yes, .no, "have direct access to the Internet to order religious books", [], (.fact "have direct access to the Internet to order religious books"), .draft, 17575⟩,
  -- (10) Inmate Requests for Religious Practices, Programs, Groups or Items Not Currently Approved.
  ⟨.statement, "", .yes, .no, "(10) Inmate Requests for Religious Practices, Programs, Groups or Items Not Currently Approved.", [], (.fact "(10) Inmate Requests for Religious Practices, Programs, Groups or Items Not Currently Approved."), .nonoperative, 17576⟩,
  -- An inmate who requests to participate in a religious practice, program or group not currently approved, or who requests to possess a religious item not approved in the Religious Services Handbook or in 103 CMR 403.00: Inmate Property, shall:
  ⟨.duty, "An inmate", (.fact "who requests to participate in a religious practice, program or group not currently approved, or who requests to possess a religious item not approved in the Religious Services Handbook or in 103 CMR 403.00: Inmate Property"), .no, "An inmate who requests to participate in a religious practice, program or group not currently approved, or who requests to possess a religious item not approved in the Religious Services Handbook or in 103 CMR 403.00: Inmate Property, shall:", [], (.fact "An inmate who requests to participate in a religious practice, program or group not currently approved, or who requests to possess a religious item not approved in the Religious Services Handbook or in 103 CMR 403.00: Inmate Property, shall:"), .review, 17577⟩,
  -- (a) Submit a written request, using the Inmate Religious Services Request Form to the Superintendent's designee.
  ⟨.statement, "", .yes, .no, "(a) Submit a written request, using the Inmate Religious Services Request Form to the Superintendent's designee.", [], (.fact "(a) Submit a written request, using the Inmate Religious Services Request Form to the Superintendent's designee."), .nonoperative, 17578⟩
]
def art1061p1 : Array Rule := #[
  -- Inmate Religious Services Request Forms shall be available to all inmates in the inmate library.
  ⟨.duty, "Inmate Religious Services Request Forms", .yes, .no, "be available to all inmates in the inmate library", [], (.fact "be available to all inmates in the inmate library"), .review, 17579⟩,
  -- This process, as set forth herein, shall be the sole means/mechanism by which an inmate may seek a religious practice, program, group or religious item not otherwise approved.
  ⟨.construction, "This process, as set forth herein", .yes, .no, "be the sole means/mechanism by which an inmate may seek a religious practice, program, group or religious item not otherwise approved", [], (.fact "be the sole means/mechanism by which an inmate may seek a religious practice, program, group or religious item not otherwise approved"), .review, 17580⟩,
  -- (b) The Superintendent's designee shall acknowledge receipt of the request, by providing a dated copy of the completed request form to the inmate.
  ⟨.duty, "The Superintendent's designee", .yes, .no, "acknowledge receipt of the request, by providing a dated copy of the completed request form to the inmate", [], (.fact "acknowledge receipt of the request, by providing a dated copy of the completed request form to the inmate"), .draft, 17581⟩,
  -- The Superintendent's designee shall forward the request to the Superintendent within ten business days.
  ⟨.duty, "The Superintendent's designee", .yes, .no, "forward the request to the Superintendent within ten business days", [⟨"within ten business days",.le,10,1,"business day"⟩], (.both (.fact "forward the request to the Superintendent") (.quantity "elapsed | within ten business days" ⟨"within ten business days",.le,10,1,"business day"⟩)), .review, 17582⟩,
  -- (c) The Superintendent shall determine whether the request may be reasonably accommodated in light of the institution's available resources and security level, and, based on that determination, shall recommend approval, an alternative, or recommend denial of the request to the Religious Services Review Committee within ten business days.
  ⟨.duty, "The Superintendent", .yes, .no, "determine whether the request may be reasonably accommodated in light of the institution's available resources and security level, and, based on that determination, shall recommend approval, an alternative, or recommend denial of the request to the Religious Services Review Committee within ten business days", [⟨"within ten business days",.le,10,1,"business day"⟩], (.fact "determine whether the request may be reasonably accommodated in light of the institution's available resources and security level, and, based on that determination, shall recommend approval, an alternative, or recommend denial of the request to the Religious Services Review Committee within ten business days"), .review, 17583⟩,
  -- (d) The Religious Services Review Committee shall review the inmate's request, and the Superintendent's recommendation, and then shall approve, modify, or deny the request within 60 business days of receipt.
  ⟨.duty, "The Religious Services Review Committee", .yes, .no, "review the inmate's request, and the Superintendent's recommendation, and then shall approve, modify, or deny the request within 60 business days of receipt", [⟨"within 60 business days",.le,60,1,"business day"⟩], (.fact "review the inmate's request, and the Superintendent's recommendation, and then shall approve, modify, or deny the request within 60 business days of receipt"), .review, 17584⟩,
  -- The Religious Services Review Committee has the discretion to extend the time in which to issue a decision, if additional information about the practice, program, group or item is required.
  ⟨.statement, "", .yes, .no, "The Religious Services Review Committee has the discretion to extend the time in which to issue a decision, if additional information about the practice, program, group or item is required.", [], (.fact "The Religious Services Review Committee has the discretion to extend the time in which to issue a decision, if additional information about the practice, program, group or item is required."), .nonoperative, 17585⟩,
  -- The Religious Services Review Committee may also determine that a reasonable alternative will serve to satisfy the request.
  ⟨.permission, "The Religious Services Review Committee", .yes, .no, "also determine that a reasonable alternative will serve to satisfy the request", [], (.fact "also determine that a reasonable alternative will serve to satisfy the request"), .draft, 17586⟩,
  -- (e) The Director of Program Services shall provide the Superintendent with written notification of the Religious Services Review Committee's decision.
  ⟨.duty, "The Director of Program Services", .yes, .no, "provide the Superintendent with written notification of the Religious Services Review Committee's decision", [], (.fact "provide the Superintendent with written notification of the Religious Services Review Committee's decision"), .draft, 17587⟩,
  -- The Superintendent shall ensure that the written notification is provided to the inmate and that the date served is documented.
  ⟨.duty, "The Superintendent", .yes, .no, "ensure that the written notification is provided to the inmate and that the date served is documented", [], (.fact "ensure that the written notification is provided to the inmate and that the date served is documented"), .review, 17588⟩,
  -- If the request is denied, the notification shall include the reasons for denial.
  ⟨.inclusion, "the notification", (.fact "If the request is denied"), .no, "the reasons for denial", [], (.fact "the reasons for denial"), .draft, 17589⟩,
  -- Denied requests shall inform the inmate of his or her right to appeal.
  ⟨.duty, "Denied requests", .yes, .no, "inform the inmate of his or her right to appeal", [], (.fact "inform the inmate of his or her right to appeal"), .review, 17590⟩,
  -- (f) An inmate whose request has been denied may appeal to the Commissioner or designee.
  ⟨.permission, "An inmate", (.fact "whose request has been denied"), .no, "appeal to the Commissioner or designee", [], (.fact "appeal to the Commissioner or designee"), .review, 17591⟩,
  -- The original request must accompany the appeal.
  ⟨.duty, "The original request", .yes, .no, "accompany the appeal", [], (.fact "accompany the appeal"), .draft, 17592⟩,
  -- The appeal must be filed within ten business days from receipt of the Religious Services Review Committee's decision.
  ⟨.duty, "The appeal", .yes, .no, "be filed within ten business days from receipt of the Religious Services Review Committee's decision", [⟨"within ten business days",.le,10,1,"business day"⟩], (.both (.fact "be filed") (.quantity "elapsed | within ten business days from receipt of the Religious Services Review Committee's decision" ⟨"within ten business days",.le,10,1,"business day"⟩)), .review, 17593⟩,
  -- (g) The Commissioner or designee shall have 30 business days in which to uphold, modify, or overturn the decision of the Religious Services Review Committee and shall inform the inmate, Superintendent and Religious Services Review Committee, in writing, of the final decision on the inmate's request.
  ⟨.duty, "The Commissioner or designee", .yes, .no, "have 30 business days in which to uphold, modify, or overturn the decision of the Religious Services Review Committee and shall inform the inmate, Superintendent and Religious Services Review Committee, in writing, of the final decision on the inmate's request", [], (.both (.fact "have 30 business days in which to uphold, modify, or overturn the decision of the Religious Services Review Committee") (.fact "inform the inmate, Superintendent and Religious Services Review Committee, in writing, of the final decision on the inmate's request")), .review, 17594⟩,
  -- (h) The appeal mechanisms set forth in 103 CMR 471.08(10) shall be the exclusive administrative remedies by which to appeal from an adverse decision regarding inmate requests for religious practices, programs, groups or items.
  ⟨.construction, "The appeal mechanisms set forth in 103 CMR 471.08(10)", .yes, .no, "be the exclusive administrative remedies by which to appeal from an adverse decision regarding inmate requests for religious practices, programs, groups or items", [], (.fact "be the exclusive administrative remedies by which to appeal from an adverse decision regarding inmate requests for religious practices, programs, groups or items"), .review, 17595⟩
]
def art1061 : Article := ⟨1061,"103 CMR 471.08",(art1061p0 ++ art1061p1)⟩

-- Check artificial fact patterns against the actual declarations above.
#eval Bench.checkAll #[art891, art892, art893, art894, art895, art896, art897, art898, art899, art900, art901, art902, art903, art904, art905, art906, art907, art908, art909, art910, art911, art912, art913, art914, art915, art916, art917, art918, art919, art920, art921, art922, art923, art924, art925, art926, art927, art928, art929, art930, art931, art932, art933, art934, art935, art936, art937, art938, art939, art940, art941, art942, art943, art944, art945, art946, art947, art948, art949, art950, art951, art952, art953, art954, art955, art956, art957, art958, art959, art960, art961, art962, art963, art964, art965, art966, art967, art968, art969, art970, art971, art972, art973, art974, art975, art976, art977, art978, art979, art980, art981, art982, art983, art984, art985, art986, art987, art988, art989, art990, art991, art992, art993, art994, art995, art996, art997, art998, art999, art1000, art1001, art1002, art1003, art1004, art1005, art1006, art1007, art1008, art1009, art1010, art1011, art1012, art1013, art1014, art1015, art1016, art1017, art1018, art1019, art1020, art1021, art1022, art1023, art1024, art1025, art1026, art1027, art1028, art1029, art1030, art1031, art1032, art1033, art1034, art1035, art1036, art1037, art1038, art1039, art1040, art1041, art1042, art1043, art1044, art1045, art1046, art1047, art1048, art1049, art1050, art1051, art1052, art1053, art1054, art1055, art1056, art1057, art1058, art1059, art1060, art1061]
