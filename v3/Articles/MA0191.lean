import Bench
open MADepth
namespace MADepth.Library
set_option maxRecDepth 8000
set_option maxHeartbeats 5000000

-- 523 CMR 16.06 https://www.mass.gov/regulations/523-CMR-1600-mixed-martial-arts-contests-and-exhibitions
def art14574p0 : Array Rule := #[
  -- A contest of mixed martial arts may end under the following results:
  ⟨.permission, "A contest of mixed martial arts", .yes, .no, "end under the following results", [], (.fact "end under the following results"), .review, 259685⟩,
  -- (1) Submission by: (a) Physical tap out;
  ⟨.statement, "", .yes, .no, "(1) Submission by: (a) Physical tap out;", [], (.fact "(1) Submission by: (a) Physical tap out;"), .nonoperative, 259686⟩,
  -- (b) Verbal tap out; or (c) Technical.
  ⟨.statement, "", .yes, .no, "(b) Verbal tap out; or (c) Technical.", [], (.fact "(b) Verbal tap out; or (c) Technical."), .nonoperative, 259687⟩,
  -- (2) Technical knockout by the referee stopping the contest.
  ⟨.statement, "", .yes, .no, "(2) Technical knockout by the referee stopping the contest.", [], (.fact "(2) Technical knockout by the referee stopping the contest."), .nonoperative, 259688⟩,
  -- (3) Decision via the scorecards, including:
  ⟨.statement, "", .yes, .no, "(3) Decision via the scorecards, including:", [], (.fact "(3) Decision via the scorecards, including:"), .nonoperative, 259689⟩,
  -- (a) Unanimous decision. (b) Split decision.
  ⟨.statement, "", .yes, .no, "(a) Unanimous decision. (b) Split decision.", [], (.fact "(a) Unanimous decision. (b) Split decision."), .nonoperative, 259690⟩,
  -- (c) Majority decision. (d) Draw, including: 1.
  ⟨.statement, "", .yes, .no, "(c) Majority decision. (d) Draw, including: 1.", [], (.fact "(c) Majority decision. (d) Draw, including: 1."), .nonoperative, 259691⟩,
  -- Unanimous draw. 2. Majority draw. 3.
  ⟨.statement, "", .yes, .no, "Unanimous draw. 2. Majority draw. 3.", [], (.fact "Unanimous draw. 2. Majority draw. 3."), .nonoperative, 259692⟩,
  -- Split draw. (4) Technical decision.
  ⟨.statement, "", .yes, .no, "Split draw. (4) Technical decision.", [], (.fact "Split draw. (4) Technical decision."), .nonoperative, 259693⟩,
  -- (5) Technical draw. (6) Disqualification.
  ⟨.statement, "", .yes, .no, "(5) Technical draw. (6) Disqualification.", [], (.fact "(5) Technical draw. (6) Disqualification."), .nonoperative, 259694⟩,
  -- (7) Forfeit. (8) No decision. (9) No contest.
  ⟨.statement, "", .yes, .no, "(7) Forfeit. (8) No decision. (9) No contest.", [], (.fact "(7) Forfeit. (8) No decision. (9) No contest."), .nonoperative, 259695⟩,
  -- REGULATORY AUTHORITY 523 CMR 16.00: M.G.L. c. 147, § 46.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 523 CMR 16.00: M.G.L. c. 147, § 46.", [], (.fact "REGULATORY AUTHORITY 523 CMR 16.00: M.G.L. c. 147, § 46."), .nonoperative, 259696⟩
]
def art14574 : Article := ⟨14574,"523 CMR 16.06",art14574p0⟩

-- 523 CMR 17.01 https://www.mass.gov/regulations/523-CMR-1700-unarmed-combat-contests-and-exhibitions-not-provided-for-in-523-cmr
def art14575p0 : Array Rule := #[
  -- The provisions of 523 CMR 17.00 shall apply to all unarmed combat matches and exhibitions not expressly provided for in 523 CMR and required to be licensed in accordance with M.G.L. c. 147, § 32.
  ⟨.construction, "The provisions of 523 CMR 17.00", .yes, .no, "apply to all unarmed combat matches and exhibitions not expressly provided for in 523 CMR and required to be licensed in accordance with M.G.L. c. 147, § 32", [], (.fact "apply to all unarmed combat matches and exhibitions not expressly provided for in 523 CMR and required to be licensed in accordance with M.G.L. c. 147, § 32"), .review, 259697⟩
]
def art14575 : Article := ⟨14575,"523 CMR 17.01",art14575p0⟩

-- 523 CMR 17.02 https://www.mass.gov/regulations/523-CMR-1700-unarmed-combat-contests-and-exhibitions-not-provided-for-in-523-cmr
def art14576p0 : Array Rule := #[
  -- Required A contest or exhibition of a unarmed combat must be conducted pursuant to the official rules for the particular art.
  ⟨.duty, "Required A contest or exhibition of a unarmed combat", .yes, .no, "be conducted pursuant to the official rules for the particular art", [], (.fact "be conducted pursuant to the official rules for the particular art"), .review, 259698⟩,
  -- In addition to the required documentation to be submitted as part of the event license process set forth in 523 CMR 10.02: Event License: Submission and Approval of Program and Date;
  ⟨.statement, "", .yes, .no, "In addition to the required documentation to be submitted as part of the event license process set forth in 523 CMR 10.02: Event License: Submission and Approval of Program and Date;", [], (.fact "In addition to the required documentation to be submitted as part of the event license process set forth in 523 CMR 10.02: Event License: Submission and Approval of Program and Date;"), .nonoperative, 259699⟩,
  -- Content; Payment of Fee; Cancellation of Program, the promoter must file a copy of the official rules with the Commission before it will approve the holding of the contest or exhibition.
  ⟨.duty, "Content; Payment of Fee; Cancellation of Program, the promoter", .yes, .no, "file a copy of the official rules with the Commission before it will approve the holding of the contest or exhibition", [], (.fact "file a copy of the official rules with the Commission before it will approve the holding of the contest or exhibition"), .review, 259700⟩,
  -- REGULATORY AUTHORITY 523 CMR 17.00: M.G.L. c. 147, § 46.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 523 CMR 17.00: M.G.L. c. 147, § 46.", [], (.fact "REGULATORY AUTHORITY 523 CMR 17.00: M.G.L. c. 147, § 46."), .nonoperative, 259701⟩,
  -- 1/27/17 (Mass. Register #1331)
  ⟨.statement, "", .yes, .no, "1/27/17 (Mass. Register #1331)", [], (.fact "1/27/17 (Mass. Register #1331)"), .nonoperative, 259702⟩
]
def art14576 : Article := ⟨14576,"523 CMR 17.02",art14576p0⟩

-- 523 CMR 19.01 https://www.mass.gov/regulations/523-CMR-1900-amateur-contests-and-exhibitions-held-by-amateur-sanctioning-organizations
def art14577p0 : Array Rule := #[
  -- The provisions of 523 CMR 19.00 shall apply to matches and exhibitions held by amateur sanctioning organizations approved by the Commission and governed by the provisions of M.G.L. c. 147, § 35A.
  ⟨.construction, "The provisions of 523 CMR 19.00", .yes, .no, "apply to matches and exhibitions held by amateur sanctioning organizations approved by the Commission and governed by the provisions of M.G.L. c. 147, § 35A", [], (.fact "apply to matches and exhibitions held by amateur sanctioning organizations approved by the Commission and governed by the provisions of M.G.L. c. 147, § 35A"), .review, 259703⟩,
  -- The Commission or its designee has discretion to require an amateur sanctioning organization to additionally comply with other provisions within 523 CMR as necessary.
  ⟨.statement, "", .yes, .no, "The Commission or its designee has discretion to require an amateur sanctioning organization to additionally comply with other provisions within 523 CMR as necessary.", [], (.fact "The Commission or its designee has discretion to require an amateur sanctioning organization to additionally comply with other provisions within 523 CMR as necessary."), .nonoperative, 259704⟩
]
def art14577 : Article := ⟨14577,"523 CMR 19.01",art14577p0⟩

-- 523 CMR 19.02 https://www.mass.gov/regulations/523-CMR-1900-amateur-contests-and-exhibitions-held-by-amateur-sanctioning-organizations
def art14578p0 : Array Rule := #[
  -- In accordance with M.G.L. c. 147, § 35A, no amateur match which is subject to licensure pursuant to M.G.L. c. 147, § 32 shall be held unless it is licensed by the Commission and sanctioned and supervised by an amateur sanctioning organization approved by the Commission.
  ⟨.duty, "In accordance with M.G.L. c. 147, § 35A, no amateur match", (.both (.fact "subject to licensure pursuant to M.G.L. c. 147") (.fact "which is § 32")), (.fact "unless it is licensed by the Commission and sanctioned and supervised by an amateur sanctioning organization approved by the Commission"), "be held", [], (.fact "be held"), .review, 259705⟩,
  -- The Commission may itself sanction amateur events in which case 523 CMR 19.00 does not apply.
  ⟨.permission, "The Commission", .yes, .no, "itself sanction amateur events in which case 523 CMR 19.00 does not apply", [], (.fact "itself sanction amateur events in which case 523 CMR 19.00 does not apply"), .review, 259706⟩
]
def art14578 : Article := ⟨14578,"523 CMR 19.02",art14578p0⟩

-- 523 CMR 19.03 https://www.mass.gov/regulations/523-CMR-1900-amateur-contests-and-exhibitions-held-by-amateur-sanctioning-organizations
def art14579p0 : Array Rule := #[
  -- (1) An amateur sanctioning organization may become approved by the Commission by submitting an application on a form provided by the Commission.
  ⟨.permission, "An amateur sanctioning organization", .yes, .no, "become approved by the Commission by submitting an application on a form provided by the Commission", [], (.fact "become approved by the Commission by submitting an application on a form provided by the Commission"), .draft, 259707⟩,
  -- The application shall include information outlining the organization’s operational structure, governing rules or regulations, the name of a person responsible for communicating with the Commission, and any other information deemed necessary by the Commission.
  ⟨.inclusion, "The application", .yes, .no, "information outlining the organization’s operational structure, governing rules or regulations, the name of a person responsible for communicating with the Commission, and any other information deemed necessary by the Commission", [], (.fact "information outlining the organization’s operational structure, governing rules or regulations, the name of a person responsible for communicating with the Commission, and any other information deemed necessary by the Commission"), .review, 259708⟩,
  -- The Commission may require the applicant to appear before it for a hearing on the application.
  ⟨.permission, "The Commission", .yes, .no, "require the applicant to appear before it for a hearing on the application", [], (.fact "require the applicant to appear before it for a hearing on the application"), .draft, 259709⟩,
  -- (2) At a minimum, all amateur sanctioning organizations approved to supervise an amateur event must follow and enforce the following:
  ⟨.duty, "At a minimum, all amateur sanctioning organizations approved to supervise an amateur event", .yes, .no, "follow and enforce the following", [], (.fact "follow and enforce the following"), .review, 259710⟩,
  -- (a) Compliance with physical and medical examinations and tests requirements of 523 CMR 6.02: Physical and Medical Examinations and Tests.
  ⟨.statement, "", .yes, .no, "(a) Compliance with physical and medical examinations and tests requirements of 523 CMR 6.02: Physical and Medical Examinations and Tests.", [], (.fact "(a) Compliance with physical and medical examinations and tests requirements of 523 CMR 6.02: Physical and Medical Examinations and Tests."), .nonoperative, 259711⟩,
  -- (b) In accordance with M.G.L. c. 147, § 39B, the organization must require the promoter of an event take out a policy of accident insurance on each participating fighter in the amount of at least $5000 to compensate him or her for medical or hospital expenses incurred as the result of injuries received in such match and a policy in the amount of at least $50,000 to be paid to the estate of the deceased fighter in the event of death resulting from participation in a match.
  ⟨.duty, "In accordance with M.G.L. c. 147, § 39B, the organization", .yes, .no, "require the promoter of an event take out a policy of accident insurance on each participating fighter in the amount of at least $5000 to compensate him or her for medical or hospital expenses incurred as the result of injuries received in such match and a policy in the amount of at least $50,000 to be paid to the estate of the deceased fighter in the event of death resulting from participation in a match", [⟨"at least $5000",.ge,5000,1,"dollar"⟩, ⟨"at least $50,000",.ge,50000,1,"dollar"⟩], (.fact "require the promoter of an event take out a policy of accident insurance on each participating fighter in the amount of at least $5000 to compensate him or her for medical or hospital expenses incurred as the result of injuries received in such match and a policy in the amount of at least $50,000 to be paid to the estate of the deceased fighter in the event of death resulting from participation in a match"), .review, 259712⟩,
  -- The premiums on the policies shall be paid by the promoter.
  ⟨.duty, "The premiums on the policies", .yes, .no, "be paid by the promoter", [], (.fact "be paid by the promoter"), .review, 259713⟩,
  -- The terms of the insurance coverage must not require the fighter to pay a deductible for the medical, surgical, or hospital care for injuries he sustains while engaged in a contest.
  ⟨.ban, "The terms of the insurance coverage", .yes, .no, "require the fighter to pay a deductible for the medical, surgical, or hospital care for injuries he sustains while engaged in a contest", [], (.fact "require the fighter to pay a deductible for the medical, surgical, or hospital care for injuries he sustains while engaged in a contest"), .review, 259714⟩,
  -- In the event that an event is scheduled to contain professional and amateur matches, the organization must accept the insurance policies obtained by the promoter that satisfy M.G.L. c. 147, § 39B and 523 CMR 10.02: Event License: Submission and Approval of Program and Date;
  ⟨.duty, "the organization", (.fact "In the event that an event is scheduled to contain professional and amateur matches"), .no, "accept the insurance policies obtained by the promoter that satisfy M.G.L. c. 147, § 39B and 523 CMR 10.02: Event License: Submission and Approval of Program and Date", [], (.fact "accept the insurance policies obtained by the promoter that satisfy M.G.L. c. 147, § 39B and 523 CMR 10.02: Event License: Submission and Approval of Program and Date"), .review, 259715⟩,
  -- Content; Payment of Fee; Cancellation of Program provided that it covers all fighters.
  ⟨.scope, "Content; Payment of Fee; Cancellation of Program", (.fact "provided that it"), .no, "all fighters", [], (.fact "all fighters"), .review, 259716⟩,
  -- The organization shall not have any financial interest in the policies.
  ⟨.ban, "The organization", .yes, .no, "have any financial interest in the policies", [], (.fact "have any financial interest in the policies"), .draft, 259717⟩,
  -- (c) The organization shall not require shin guards, but may allow their use if requested by both fighters.
  ⟨.ban, "The organization", (.fact "if requested by both fighters"), .no, "require shin guards, but may allow their use", [], (.fact "require shin guards, but may allow their use"), .review, 259718⟩,
  -- (d) The organization shall not enter into any exclusivity type agreements with any promoters, fighters, or ringside officials so as to prevent them from working with other organizations.
  ⟨.ban, "The organization", .yes, .no, "enter into any exclusivity type agreements with any promoters, fighters, or ringside officials so as to prevent them from working with other organizations", [], (.fact "enter into any exclusivity type agreements with any promoters, fighters, or ringside officials so as to prevent them from working with other organizations"), .review, 259719⟩,
  -- 1/27/17 (Mass. Register #1331) (3) Prior to sanctioning any amateur events, an approved amateur sanctioning organization shall file with the Commission a copy of the governing rules and regulations, incorporating those required pursuant to 523 CMR 19.03(2), that they will enforce.
  ⟨.duty, "1/27/17 (Mass. Register #1331) (3) Prior to sanctioning any amateur events, an approved amateur sanctioning organization", .yes, .no, "file with the Commission a copy of the governing rules and regulations, incorporating those required pursuant to 523 CMR 19.03(2), that they will enforce", [], (.fact "file with the Commission a copy of the governing rules and regulations, incorporating those required pursuant to 523 CMR 19.03(2), that they will enforce"), .review, 259720⟩,
  -- The Commission may direct the organization to amend its rules at any time.
  ⟨.permission, "The Commission", .yes, .no, "direct the organization to amend its rules at any time", [], (.fact "direct the organization to amend its rules at any time"), .draft, 259721⟩,
  -- Failure to enforce the submitted and approved rules shall be grounds for revocation of the organization's approval.
  ⟨.duty, "Failure to enforce the submitted and approved rules", .yes, .no, "be grounds for revocation of the organization's approval", [], (.fact "be grounds for revocation of the organization's approval"), .review, 259722⟩,
  -- The approval of any organization may be revoked or suspended, after hearing, for any reason deemed appropriate by the Commission.
  ⟨.permission, "The approval of any organization", .yes, .no, "be revoked or suspended, after hearing, for any reason deemed appropriate by the Commission", [], (.fact "be revoked or suspended, after hearing, for any reason deemed appropriate by the Commission"), .review, 259723⟩
]
def art14579 : Article := ⟨14579,"523 CMR 19.03",art14579p0⟩

-- 523 CMR 19.04 https://www.mass.gov/regulations/523-CMR-1900-amateur-contests-and-exhibitions-held-by-amateur-sanctioning-organizations
def art14580p0 : Array Rule := #[
  -- All individuals other than unarmed combatants participating in an amateur contest or exhibition held by an amateur sanctioning organization must be licensed by the Commission in accordance with 523 CMR 6.00: Licensing and Registration.
  ⟨.duty, "All individuals", .yes, (.fact "other than unarmed combatants participating in an amateur contest or exhibition held by an amateur sanctioning organization"), "be licensed by the Commission in accordance with 523 CMR 6.00: Licensing and Registration", [], (.fact "be licensed by the Commission in accordance with 523 CMR 6.00: Licensing and Registration"), .review, 259724⟩
]
def art14580 : Article := ⟨14580,"523 CMR 19.04",art14580p0⟩

-- 523 CMR 19.05 https://www.mass.gov/regulations/523-CMR-1900-amateur-contests-and-exhibitions-held-by-amateur-sanctioning-organizations
def art14581p0 : Array Rule := #[
  -- (1) Except as otherwise provided in 523 CMR, a promoter shall not hold a program of amateur unarmed combat required to be licensed pursuant to M.G.L. c. 147, § 32 unless before the program is held:
  ⟨.ban, "a promoter", .yes, (.either (.fact "Except as otherwise provided in 523 CMR") (.fact "unless before the program is held")), "hold a program of amateur unarmed combat required to be licensed pursuant to M.G.L. c. 147, § 32", [], (.fact "hold a program of amateur unarmed combat required to be licensed pursuant to M.G.L. c. 147, § 32"), .review, 259725⟩,
  -- (a) The promoter submits to the Commission an application for an event license on a form provided by the Commission;
  ⟨.statement, "", .yes, .no, "(a) The promoter submits to the Commission an application for an event license on a form provided by the Commission;", [], (.fact "(a) The promoter submits to the Commission an application for an event license on a form provided by the Commission;"), .nonoperative, 259726⟩,
  -- and (b) The Commission approves the application and the date for the program.
  ⟨.statement, "", .yes, .no, "and (b) The Commission approves the application and the date for the program.", [], (.fact "and (b) The Commission approves the application and the date for the program."), .nonoperative, 259727⟩,
  -- (2) A written request for an event license must include, without limitation:
  ⟨.duty, "A written request for an event license", .yes, .no, "include, without limitation", [], (.fact "include, without limitation"), .review, 259728⟩,
  -- (a) The proposed site for the event;
  ⟨.statement, "", .yes, .no, "(a) The proposed site for the event;", [], (.fact "(a) The proposed site for the event;"), .nonoperative, 259729⟩,
  -- (b) The proposed date of the event;
  ⟨.statement, "", .yes, .no, "(b) The proposed date of the event;", [], (.fact "(b) The proposed date of the event;"), .nonoperative, 259730⟩,
  -- (c) Documentation evidencing that the event has been sanctioned and will be supervised by an organization approved by the Commission in accordance with 523 CMR 19.03;
  ⟨.procedure, "Documentation evidencing", (.fact "that the event has been sanctioned and"), .no, "be supervised by an organization approved by the Commission in accordance with 523 CMR 19.03", [], (.fact "be supervised by an organization approved by the Commission in accordance with 523 CMR 19.03"), .review, 259731⟩,
  -- (d) The event license fee. (3) An application for licensure of an amateur contest or exhibition must be filed with the Commission at least ten days before the date of the program.
  ⟨.duty, "The event license fee. (3) An application for licensure of an amateur contest or exhibition", .yes, .no, "be filed with the Commission at least ten days before the date of the program", [⟨"at least ten days",.ge,10,1,"day"⟩], (.fact "be filed with the Commission at least ten days before the date of the program"), .review, 259732⟩
]
def art14581 : Article := ⟨14581,"523 CMR 19.05",art14581p0⟩

-- 523 CMR 19.06 https://www.mass.gov/regulations/523-CMR-1900-amateur-contests-and-exhibitions-held-by-amateur-sanctioning-organizations
def art14582p0 : Array Rule := #[
  -- Amateur sanctioning organizations must pay to the Commission those fees required by M.G.L. c. 147, §§ 40 and 40A.
  ⟨.duty, "Amateur sanctioning organizations", .yes, .no, "pay to the Commission those fees required by M.G.L. c. 147, §§ 40 and 40A", [], (.fact "pay to the Commission those fees required by M.G.L. c. 147, §§ 40 and 40A"), .review, 259733⟩,
  -- REGULATORY AUTHORITY 523 CMR 19.00: M.G.L. c. 147, § 46.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 523 CMR 19.00: M.G.L. c. 147, § 46.", [], (.fact "REGULATORY AUTHORITY 523 CMR 19.00: M.G.L. c. 147, § 46."), .nonoperative, 259734⟩
]
def art14582 : Article := ⟨14582,"523 CMR 19.06",art14582p0⟩

-- 523 CMR 20.01 https://www.mass.gov/regulations/523-CMR-2000-prohibited-acts-disciplinary-actions
def art14583p0 : Array Rule := #[
  -- Disciplinary Action (1) The Commission adheres to the Prohibited List published by the World Anti-doping Agency for anti-doping standards.
  ⟨.statement, "", .yes, .no, "Disciplinary Action (1) The Commission adheres to the Prohibited List published by the World Anti-doping Agency for anti-doping standards.", [], (.fact "Disciplinary Action (1) The Commission adheres to the Prohibited List published by the World Anti-doping Agency for anti-doping standards."), .nonoperative, 259735⟩,
  -- Use of any substance identified on the Prohibited List by any unarmed combatant licensed or seeking licensure by the Commission is prohibited.
  ⟨.ban, "Use of any substance identified on the Prohibited List by any unarmed combatant licensed or seeking licensure by the Commission", .yes, .no, "Use of any substance identified on the Prohibited List by any unarmed combatant licensed or seeking licensure by the Commission is prohibited.", [], (.fact "Use of any substance identified on the Prohibited List by any unarmed combatant licensed or seeking licensure by the Commission is prohibited."), .review, 259736⟩,
  -- (The Prohibited List may be obtained by logging on to the World Anti-Doping Agency website: http://www.usada.org/substances/prohibited-list/).
  ⟨.permission, "(The Prohibited List", .yes, .no, "be obtained by logging on to the World Anti-Doping Agency website: http://www.usada.org/substances/prohibited-list/)", [], (.fact "be obtained by logging on to the World Anti-Doping Agency website: http://www.usada.org/substances/prohibited-list/)"), .review, 259737⟩,
  -- (2) Preparations to Stop Hemorrhaging.
  ⟨.statement, "", .yes, .no, "(2) Preparations to Stop Hemorrhaging.", [], (.fact "(2) Preparations to Stop Hemorrhaging."), .nonoperative, 259738⟩,
  -- The Commission will periodically review the preparations available to stop hemorrhaging.
  ⟨.procedure, "The Commission", .yes, .no, "periodically review the preparations available to stop hemorrhaging", [], (.fact "periodically review the preparations available to stop hemorrhaging"), .review, 259739⟩,
  -- Only the preparations which are approved by the Commission may be used to stop hemorrhaging in the ring or fenced area.
  ⟨.permission, "Only the preparations", (.fact "which are approved by the Commission"), .no, "be used to stop hemorrhaging in the ring or fenced area", [], (.fact "be used to stop hemorrhaging in the ring or fenced area"), .review, 259740⟩,
  -- Use of Monsel’s solution and silver nitrate are prohibited.
  ⟨.ban, "Use of Monsel’s solution and silver nitrate", .yes, .no, "Use of Monsel’s solution and silver nitrate are prohibited.", [], (.fact "Use of Monsel’s solution and silver nitrate are prohibited."), .review, 259741⟩,
  -- (3) Substance Testing. Acting with reasonable cause or through random selection, the Commission or its designee may require, at any time either before or after a match, an unarmed combatant to undergo a test for use of illegal drugs or other performance enhancing substances as identified on the Prohibited List issued by the World Anti-doping Agency.
  ⟨.permission, "Substance Testing. Acting with reasonable cause or through random selection, the Commission or its designee", .yes, .no, "require, at any time either before or after a match, an unarmed combatant to undergo a test for use of illegal drugs or other performance enhancing substances as identified on the Prohibited List issued by the World Anti-doping Agency", [], (.fact "require, at any time either before or after a match, an unarmed combatant to undergo a test for use of illegal drugs or other performance enhancing substances as identified on the Prohibited List issued by the World Anti-doping Agency"), .review, 259742⟩,
  -- If any sample of an unarmed combatant tests positive for anysuch substance, or if any unarmed combatant fails to cooperate in the testing process, it shall be grounds for immediate suspension or revocation of their license and may result in forfeiture of a related match.
  ⟨.duty, "or it", (.both (.fact "If any sample of an unarmed combatant tests positive for anysuch substance") (.fact "if any unarmed combatant fails to cooperate in the testing process")), .no, "be grounds for immediate suspension or revocation of their license and may result in forfeiture of a related match", [], (.fact "be grounds for immediate suspension or revocation of their license and may result in forfeiture of a related match"), .review, 259743⟩
]
def art14583 : Article := ⟨14583,"523 CMR 20.01",art14583p0⟩

-- 523 CMR 20.02 https://www.mass.gov/regulations/523-CMR-2000-prohibited-acts-disciplinary-actions
def art14584p0 : Array Rule := #[
  -- Solicitation Immediately; Disciplinary Action for Failure to Report When any person who is licensed by the Commission is approached with a request or suggestion that a contest or exhibition not be conducted honestly, that person must immediately report the matter to the Commission.
  ⟨.duty, "Solicitation Immediately; Disciplinary Action for Failure to Report", (.both (.fact "When any person who is licensed by the Commission is approached with a request or suggestion that a contest or exhibition not be conducted honestly") (.fact "that person")), .no, "immediately report the matter to the Commission", [], (.fact "immediately report the matter to the Commission"), .review, 259744⟩,
  -- Failure to do so is a ground for disciplinary action.
  ⟨.statement, "", .yes, .no, "Failure to do so is a ground for disciplinary action.", [], (.fact "Failure to do so is a ground for disciplinary action."), .nonoperative, 259745⟩
]
def art14584 : Article := ⟨14584,"523 CMR 20.02",art14584p0⟩

-- 523 CMR 20.03 https://www.mass.gov/regulations/523-CMR-2000-prohibited-acts-disciplinary-actions
def art14585p0 : Array Rule := #[
  -- The Commission may suspend or revoke the license of, otherwise discipline or take any combination of such actions against a licensee who has, in the judgment of the Commission:
  ⟨.permission, "The Commission", .yes, .no, "suspend or revoke the license of, otherwise discipline or take any combination of such actions against a licensee who has, in the judgment of the Commission", [], (.fact "suspend or revoke the license of, otherwise discipline or take any combination of such actions against a licensee who has, in the judgment of the Commission"), .review, 259746⟩,
  -- (1) Violated the laws of the Commonwealth of Massachusetts, except for minor traffic violations;
  ⟨.statement, "", .yes, .no, "(1) Violated the laws of the Commonwealth of Massachusetts, except for minor traffic violations;", [], (.fact "(1) Violated the laws of the Commonwealth of Massachusetts, except for minor traffic violations;"), .nonoperative, 259747⟩,
  -- (2) Violated any provision of 523 CMR or M.G.L. c. 147;
  ⟨.statement, "", .yes, .no, "(2) Violated any provision of 523 CMR or M.G.L. c. 147;", [], (.fact "(2) Violated any provision of 523 CMR or M.G.L. c. 147;"), .nonoperative, 259748⟩,
  -- (3) Provided false or misleading information to the Commission or a representative of the Commission;
  ⟨.statement, "", .yes, .no, "(3) Provided false or misleading information to the Commission or a representative of the Commission;", [], (.fact "(3) Provided false or misleading information to the Commission or a representative of the Commission;"), .nonoperative, 259749⟩,
  -- (4) Failed or refused to comply with a valid order of a representative of the Commission;
  ⟨.statement, "", .yes, .no, "(4) Failed or refused to comply with a valid order of a representative of the Commission;", [], (.fact "(4) Failed or refused to comply with a valid order of a representative of the Commission;"), .nonoperative, 259750⟩,
  -- (5) Conducted themselves at any time or place in a manner which is deemed by the Commission to 1/27/17 (Mass.
  ⟨.construction, "Conducted themselves at any time or place in a manner", (.fact "which"), .no, "by the Commission to 1/27/17 (Mass", [], (.fact "by the Commission to 1/27/17 (Mass"), .review, 259751⟩,
  -- Register #1331) reflect discredit to unarmed combat;
  ⟨.statement, "", .yes, .no, "Register #1331) reflect discredit to unarmed combat;", [], (.fact "Register #1331) reflect discredit to unarmed combat;"), .nonoperative, 259752⟩,
  -- (6) Knowingly dealt or consorted with any person who:
  ⟨.statement, "", .yes, .no, "(6) Knowingly dealt or consorted with any person who:", [], (.fact "(6) Knowingly dealt or consorted with any person who:"), .nonoperative, 259753⟩,
  -- (a) Engages in illegal bookmaking;
  ⟨.statement, "", .yes, .no, "(a) Engages in illegal bookmaking;", [], (.fact "(a) Engages in illegal bookmaking;"), .nonoperative, 259754⟩,
  -- (b) Is a reputed underworld character;
  ⟨.statement, "", .yes, .no, "(b) Is a reputed underworld character;", [], (.fact "(b) Is a reputed underworld character;"), .nonoperative, 259755⟩,
  -- (c) Is under suspension from any other Commission;
  ⟨.statement, "", .yes, .no, "(c) Is under suspension from any other Commission;", [], (.fact "(c) Is under suspension from any other Commission;"), .nonoperative, 259756⟩,
  -- (d) Engaged in any activity or practice that is detrimental to the best interests of unarmed combat;
  ⟨.statement, "", .yes, .no, "(d) Engaged in any activity or practice that is detrimental to the best interests of unarmed combat;", [], (.fact "(d) Engaged in any activity or practice that is detrimental to the best interests of unarmed combat;"), .nonoperative, 259757⟩,
  -- or (e) Had personal knowledge that an unarmed combatant suffered a serious injury during training for a contest or exhibition and failed or refused to inform the Commission about that serious injury.
  ⟨.statement, "", .yes, .no, "or (e) Had personal knowledge that an unarmed combatant suffered a serious injury during training for a contest or exhibition and failed or refused to inform the Commission about that serious injury.", [], (.fact "or (e) Had personal knowledge that an unarmed combatant suffered a serious injury during training for a contest or exhibition and failed or refused to inform the Commission about that serious injury."), .nonoperative, 259758⟩,
  -- (7) Failed to execute the duties of their position in a skillful, professional manner generally expected of an individual holding that position.
  ⟨.statement, "", .yes, .no, "(7) Failed to execute the duties of their position in a skillful, professional manner generally expected of an individual holding that position.", [], (.fact "(7) Failed to execute the duties of their position in a skillful, professional manner generally expected of an individual holding that position."), .nonoperative, 259759⟩,
  -- (8) Sustained injury or abuse during a fight such that suspension of the unarmed combatant's license is necessary in the interest of protecting their physical welfare.
  ⟨.statement, "", .yes, .no, "(8) Sustained injury or abuse during a fight such that suspension of the unarmed combatant's license is necessary in the interest of protecting their physical welfare.", [], (.fact "(8) Sustained injury or abuse during a fight such that suspension of the unarmed combatant's license is necessary in the interest of protecting their physical welfare."), .nonoperative, 259760⟩,
  -- Suspension under this provision may be issued without the provision of a hearing.
  ⟨.permission, "Suspension under this provision", .yes, .no, "be issued without the provision of a hearing", [], (.fact "be issued without the provision of a hearing"), .review, 259761⟩,
  -- The unarmed combatant may appeal such action at any time during the period of the suspension and request a hearing.
  ⟨.permission, "The unarmed combatant", .yes, .no, "appeal such action at any time during the period of the suspension and request a hearing", [], (.fact "appeal such action at any time during the period of the suspension and request a hearing"), .review, 259762⟩
]
def art14585 : Article := ⟨14585,"523 CMR 20.03",art14585p0⟩

-- 523 CMR 20.04 https://www.mass.gov/regulations/523-CMR-2000-prohibited-acts-disciplinary-actions
def art14586p0 : Array Rule := #[
  -- A person licensed by the Commission shall not engage in any activity that will bring disrepute to unarmed combat, including, but not limited to, associating with any person or entity if such an association brings disrepute to unarmed combat.
  ⟨.ban, "A person licensed by the Commission", (.fact "if such an association brings disrepute to unarmed combat"), .no, "engage in any activity that will bring disrepute to unarmed combat, including, but not limited to, associating with any person or entity", [], (.fact "engage in any activity that will bring disrepute to unarmed combat, including, but not limited to, associating with any person or entity"), .review, 259763⟩
]
def art14586 : Article := ⟨14586,"523 CMR 20.04",art14586p0⟩

-- 523 CMR 20.05 https://www.mass.gov/regulations/523-CMR-2000-prohibited-acts-disciplinary-actions
def art14587p0 : Array Rule := #[
  -- A license issued by the Commission may be suspended if the holder is arrested or convicted on a charge involving moral turpitude.
  ⟨.permission, "A license issued by the Commission", (.fact "if the holder is arrested or convicted on a charge involving moral turpitude"), .no, "be suspended", [], (.fact "be suspended"), .review, 259764⟩
]
def art14587 : Article := ⟨14587,"523 CMR 20.05",art14587p0⟩

-- 523 CMR 20.06 https://www.mass.gov/regulations/523-CMR-2000-prohibited-acts-disciplinary-actions
def art14588p0 : Array Rule := #[
  -- The Commission shall honor the suspension of a licensee by an agency that regulates unarmed combat in another jurisdiction if the suspension is ordered for:
  ⟨.duty, "The Commission", (.fact "if the suspension is ordered for"), .no, "honor the suspension of a licensee by an agency that regulates unarmed combat in another jurisdiction", [], (.fact "honor the suspension of a licensee by an agency that regulates unarmed combat in another jurisdiction"), .review, 259765⟩,
  -- (1) Medical safety; (2) A violation of a law or regulation governing unarmed combat which also exists in the Commonwealth of Massachusetts;
  ⟨.statement, "", .yes, .no, "(1) Medical safety; (2) A violation of a law or regulation governing unarmed combat which also exists in the Commonwealth of Massachusetts;", [], (.fact "(1) Medical safety; (2) A violation of a law or regulation governing unarmed combat which also exists in the Commonwealth of Massachusetts;"), .nonoperative, 259766⟩,
  -- or (3) Any other conduct which discredits unarmed combat, as determined by the Commission.
  ⟨.statement, "", .yes, .no, "or (3) Any other conduct which discredits unarmed combat, as determined by the Commission.", [], (.fact "or (3) Any other conduct which discredits unarmed combat, as determined by the Commission."), .nonoperative, 259767⟩
]
def art14588 : Article := ⟨14588,"523 CMR 20.06",art14588p0⟩

-- 523 CMR 20.07 https://www.mass.gov/regulations/523-CMR-2000-prohibited-acts-disciplinary-actions
def art14589p0 : Array Rule := #[
  -- A person who is licensed by the Commission shall not have any dealings related to unarmed combat with any person whose license has been suspended or revoked by the Commission.
  ⟨.ban, "A person", (.fact "who is licensed by the Commission"), .no, "have any dealings related to unarmed combat with any person whose license has been suspended or revoked by the Commission", [], (.fact "have any dealings related to unarmed combat with any person whose license has been suspended or revoked by the Commission"), .review, 259768⟩
]
def art14589 : Article := ⟨14589,"523 CMR 20.07",art14589p0⟩

-- 523 CMR 20.08 https://www.mass.gov/regulations/523-CMR-2000-prohibited-acts-disciplinary-actions
def art14590p0 : Array Rule := #[
  -- (1) Every promoter and matchmaker shall take notice of the bulletins of suspension sent out by the Commission and shall not permit any person under suspension to take any part as a participant or in arranging or conducting contests or exhibitions during the period of suspension.
  ⟨.duty, "Every promoter and matchmaker", .yes, .no, "take notice of the bulletins of suspension sent out by the Commission and shall not permit any person under suspension to take any part as a participant or in arranging or conducting contests or exhibitions during the period of suspension", [], (.fact "take notice of the bulletins of suspension sent out by the Commission and shall not permit any person under suspension to take any part as a participant or in arranging or conducting contests or exhibitions during the period of suspension"), .review, 259769⟩,
  -- (2) A person whose license has been suspended or revoked by the Commission shall refrain from participating in or matchmaking or holding contests or exhibitions during the period of suspension or after the revocation.
  ⟨.duty, "A person", (.fact "whose license has been suspended or revoked by the Commission"), .no, "refrain from participating in or matchmaking or holding contests or exhibitions during the period of suspension or after the revocation", [], (.fact "refrain from participating in or matchmaking or holding contests or exhibitions during the period of suspension or after the revocation"), .review, 259770⟩,
  -- (3) A person whose license has been suspended or revoked is barred from:
  ⟨.statement, "", .yes, .no, "(3) A person whose license has been suspended or revoked is barred from:", [], (.fact "(3) A person whose license has been suspended or revoked is barred from:"), .nonoperative, 259771⟩,
  -- (a) The dressing rooms at the premises where any program of unarmed combat is being held;
  ⟨.statement, "", .yes, .no, "(a) The dressing rooms at the premises where any program of unarmed combat is being held;", [], (.fact "(a) The dressing rooms at the premises where any program of unarmed combat is being held;"), .nonoperative, 259772⟩,
  -- (b) Occupying any seat within six rows of the ring platform or, if the program is being held in a fenced area, within six rows of the platform of the fenced area;
  ⟨.statement, "", .yes, .no, "(b) Occupying any seat within six rows of the ring platform or, if the program is being held in a fenced area, within six rows of the platform of the fenced area;", [], (.fact "(b) Occupying any seat within six rows of the ring platform or, if the program is being held in a fenced area, within six rows of the platform of the fenced area;"), .nonoperative, 259773⟩,
  -- (c) Approaching within six rows of seats from the ring platform or, if the program is being held in a fenced area, within six rows of seats of the platform of the fenced area;
  ⟨.statement, "", .yes, .no, "(c) Approaching within six rows of seats from the ring platform or, if the program is being held in a fenced area, within six rows of seats of the platform of the fenced area;", [], (.fact "(c) Approaching within six rows of seats from the ring platform or, if the program is being held in a fenced area, within six rows of seats of the platform of the fenced area;"), .nonoperative, 259774⟩,
  -- and (d) Communicating in the arena or near the dressing rooms with any of the principals in the contests or exhibitions, their managers, their seconds or the referee, whether directly or by a messenger, during any program of unarmed combat.
  ⟨.statement, "", .yes, .no, "and (d) Communicating in the arena or near the dressing rooms with any of the principals in the contests or exhibitions, their managers, their seconds or the referee, whether directly or by a messenger, during any program of unarmed combat.", [], (.fact "and (d) Communicating in the arena or near the dressing rooms with any of the principals in the contests or exhibitions, their managers, their seconds or the referee, whether directly or by a messenger, during any program of unarmed combat."), .nonoperative, 259775⟩,
  -- A person who violates a provision of 523 CMR 20.08(3) may be ejected from the arena or building where the program is being held, and the price paid for his or her ticket refunded to him or her upon his or her presentation of the ticket stub at the box office.
  ⟨.permission, "A person", (.both (.fact "where the program is being held, and the price paid for his or her ticket refunded to him or her upon his or her presentation of the ticket stub at the box office") (.fact "who violates a provision of 523 CMR 20.08(3)")), .no, "be ejected from the arena or building", [], (.fact "be ejected from the arena or building"), .review, 259776⟩,
  -- Thereafter, they are barred entirely from all premises used for contests or exhibitions while the programs are being held.
  ⟨.statement, "", .yes, .no, "Thereafter, they are barred entirely from all premises used for contests or exhibitions while the programs are being held.", [], (.fact "Thereafter, they are barred entirely from all premises used for contests or exhibitions while the programs are being held."), .nonoperative, 259777⟩,
  -- (4) If a license issued by the Commission has been suspended because the holder used dishonest methods to affect the outcome of any contest or exhibition or because of any conduct reflecting serious discredit upon unarmed combat, the Commission will not reinstate the license for at least six months in the case of a first offense.
  ⟨.ban, "the Commission", (.fact "If a license issued by the Commission has been suspended because the holder used dishonest methods to affect the outcome of any contest or exhibition or because of any conduct reflecting serious discredit upon unarmed combat"), .no, "reinstate the license for at least six months in the case of a first offense", [⟨"at least six months",.ge,6,1,"month"⟩], (.fact "reinstate the license for at least six months in the case of a first offense"), .review, 259778⟩,
  -- In the case of a second offense, the holder’s license will be revoked.
  ⟨.procedure, "the holder’s license", (.fact "In the case of a second offense"), .no, "be revoked", [], (.fact "be revoked"), .review, 259779⟩,
  -- (5) A manager who is under temporary suspension is considered to have forfeited all rights in the Commonwealth of Massachusetts under the terms of any contract with an unarmed combatant licensed by the Commission.
  ⟨.statement, "", .yes, .no, "(5) A manager who is under temporary suspension is considered to have forfeited all rights in the Commonwealth of Massachusetts under the terms of any contract with an unarmed combatant licensed by the Commission.", [], (.fact "(5) A manager who is under temporary suspension is considered to have forfeited all rights in the Commonwealth of Massachusetts under the terms of any contract with an unarmed combatant licensed by the Commission."), .nonoperative, 259780⟩,
  -- Any attempt by a suspended manager to exercise those contract rights will result in a permanent suspension of his or her license.
  ⟨.procedure, "Any attempt by a suspended manager to exercise those contract rights", .yes, .no, "result in a permanent suspension of his or her license", [], (.fact "result in a permanent suspension of his or her license"), .review, 259781⟩,
  -- The license of any unarmed combatant, matchmaker or promoter who continues to engage in any contractual relations with a manager whose license has been suspended by the Commission may be indefinitely suspended.
  ⟨.permission, "The license of any unarmed combatant, matchmaker or promoter", (.fact "who continues to engage in any contractual relations with a manager whose license has been suspended by the Commission"), .no, "be indefinitely suspended", [], (.fact "be indefinitely suspended"), .review, 259782⟩,
  -- (6) An unarmed combatant whose manager has been suspended may continue competing independently during the term of that suspension, signing their own contracts for contests or exhibitions.
  ⟨.permission, "An unarmed combatant", (.fact "whose manager has been suspended"), .no, "continue competing independently during the term of that suspension, signing their own contracts for contests or exhibitions", [], (.fact "continue competing independently during the term of that suspension, signing their own contracts for contests or exhibitions"), .review, 259783⟩,
  -- Payment of the earnings of an unarmed combatant may not be made by any promoter to a manager who is under suspension, or to their agent, but the purse must be paid in full to the unarmed combatant.
  ⟨.ban, "Payment of the earnings of an unarmed combatant", .yes, .no, "be made by any promoter to a manager who is under suspension, or to their agent, but the purse must be paid in full to the unarmed combatant", [], (.fact "be made by any promoter to a manager who is under suspension, or to their agent, but the purse must be paid in full to the unarmed combatant"), .review, 259784⟩,
  -- (7) Revocation of a manager’s license automatically cancels all their contract rights in this State under any contracts with unarmed combatants made under the authority of the Commission.
  ⟨.repeal, "Revocation of a manager’s license automatically", .yes, .no, "all their contract rights in this State under any contracts with unarmed combatants made under the authority of the Commission", [], (.fact "all their contract rights in this State under any contracts with unarmed combatants made under the authority of the Commission"), .review, 259785⟩,
  -- If such a revocation occurs, an unarmed combatant may operate independently and enter into contracts for his or her own contests or exhibitions, or he or she may enter into contracts with other managers licensed by the Commission.
  ⟨.permission, "an unarmed combatant", (.fact "If such a revocation occurs"), .no, "operate independently and enter into contracts for his or her own contests or exhibitions, or he or she may enter into contracts with other managers licensed by the Commission", [], (.fact "operate independently and enter into contracts for his or her own contests or exhibitions, or he or she may enter into contracts with other managers licensed by the Commission"), .review, 259786⟩
]
def art14590 : Article := ⟨14590,"523 CMR 20.08",art14590p0⟩

-- 523 CMR 20.09 https://www.mass.gov/regulations/523-CMR-2000-prohibited-acts-disciplinary-actions
def art14591p0 : Array Rule := #[
  -- Pursuant to M.G.L. c. 147, § 42, the Commission may assess an administrative penalty not to exceed $2,000 for each violation of M.G.L. c. 147, §§ 32 through 45, or 523 CMR committed by an individual required to be licensed under 523 CMR or required to be licensed.
  ⟨.permission, "Pursuant to M.G.L. c. 147, § 42, the Commission", .yes, .no, "assess an administrative penalty not to exceed $2,000 for each violation of M.G.L. c. 147, §§ 32 through 45, or 523 CMR committed by an individual required to be licensed under 523 CMR or required to be licensed", [], (.fact "assess an administrative penalty not to exceed $2,000 for each violation of M.G.L. c. 147, §§ 32 through 45, or 523 CMR committed by an individual required to be licensed under 523 CMR or required to be licensed"), .review, 259787⟩
]
def art14591 : Article := ⟨14591,"523 CMR 20.09",art14591p0⟩

-- 523 CMR 20.10 https://www.mass.gov/regulations/523-CMR-2000-prohibited-acts-disciplinary-actions
def art14592p0 : Array Rule := #[
  -- The Commission may fine a licensee or deny, suspend or revoke a license if the licensee delivers a check to the Commission that is not honored by the financial institution upon which it is drawn.
  ⟨.permission, "The Commission", (.fact "if the licensee delivers a check to the Commission that is not honored by the financial institution upon which it is drawn"), .no, "fine a licensee or deny, suspend or revoke a license", [], (.fact "fine a licensee or deny, suspend or revoke a license"), .review, 259788⟩
]
def art14592 : Article := ⟨14592,"523 CMR 20.10",art14592p0⟩

-- 523 CMR 20.11 https://www.mass.gov/regulations/523-CMR-2000-prohibited-acts-disciplinary-actions
def art14593p0 : Array Rule := #[
  -- In accordance with M.G.L. c. 147, § 39A, an unarmed combatant who has been knocked out in a bout shall be immediately suspended for at least 30 days.
  ⟨.duty, "In accordance with M.G.L. c. 147, § 39A, an unarmed combatant", (.fact "who has been knocked out in a bout"), .no, "be immediately suspended for at least 30 days", [⟨"at least 30 days",.ge,30,1,"day"⟩], (.fact "be immediately suspended for at least 30 days"), .review, 259789⟩,
  -- The period of suspension may exceed 30 days if deemed appropriate in the interests of the safety of the licensee.
  ⟨.permission, "The period of suspension", (.fact "if deemed appropriate in the interests of the safety of the licensee"), .no, "exceed 30 days", [], (.fact "exceed 30 days"), .review, 259790⟩,
  -- Said action may be taken by the Commission without provision of a hearing in accordance with 523 CMR 21.00: Disciplinary Proceedings.
  ⟨.permission, "Said action", .yes, .no, "be taken by the Commission without provision of a hearing in accordance with 523 CMR 21.00: Disciplinary Proceedings", [], (.fact "be taken by the Commission without provision of a hearing in accordance with 523 CMR 21.00: Disciplinary Proceedings"), .review, 259791⟩,
  -- REGULATORY AUTHORITY 523 CMR 20.00: M.G.L. c. 147, § 46.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 523 CMR 20.00: M.G.L. c. 147, § 46.", [], (.fact "REGULATORY AUTHORITY 523 CMR 20.00: M.G.L. c. 147, § 46."), .nonoperative, 259792⟩
]
def art14593 : Article := ⟨14593,"523 CMR 20.11",art14593p0⟩

-- 523 CMR 21.01 https://www.mass.gov/regulations/523-CMR-2100-disciplinary-proceedings
def art14594p0 : Array Rule := #[
  -- Any person may file a complaint against a licensee.
  ⟨.permission, "Any person", .yes, .no, "file a complaint against a licensee", [], (.fact "file a complaint against a licensee"), .draft, 259793⟩,
  -- All complaints relative to a licensee must be in writing on a form provided by the Commission.
  ⟨.duty, "All complaints relative to a licensee", .yes, .no, "be in writing on a form provided by the Commission", [], (.fact "be in writing on a form provided by the Commission"), .review, 259794⟩,
  -- All complaints must be received by the Board within one year of the date of the alleged wrongdoing.
  ⟨.duty, "All complaints", .yes, .no, "be received by the Board within one year of the date of the alleged wrongdoing", [⟨"within one year",.le,1,1,"year"⟩], (.both (.fact "be received by the Board") (.quantity "elapsed | within one year of the date of the alleged wrongdoing" ⟨"within one year",.le,1,1,"year"⟩)), .review, 259795⟩,
  -- The Commission may itself initiate a complaint at any time.
  ⟨.permission, "The Commission", .yes, .no, "itself initiate a complaint at any time", [], (.fact "itself initiate a complaint at any time"), .draft, 259796⟩
]
def art14594 : Article := ⟨14594,"523 CMR 21.01",art14594p0⟩

-- 523 CMR 21.02 https://www.mass.gov/regulations/523-CMR-2100-disciplinary-proceedings
def art14595p0 : Array Rule := #[
  -- A complaint must allege wrongdoing by a licensee in the form of a violation of 523 CMR, M.G.L. c. 147, or other act or omission that challenges the integrity of a sport regulated by the Commission.
  ⟨.duty, "A complaint", .yes, .no, "allege wrongdoing by a licensee in the form of a violation of 523 CMR, M.G.L. c. 147, or other act or omission that challenges the integrity of a sport regulated by the Commission", [], (.fact "allege wrongdoing by a licensee in the form of a violation of 523 CMR, M.G.L. c. 147, or other act or omission that challenges the integrity of a sport regulated by the Commission"), .review, 259797⟩
]
def art14595 : Article := ⟨14595,"523 CMR 21.02",art14595p0⟩

-- 523 CMR 21.03 https://www.mass.gov/regulations/523-CMR-2100-disciplinary-proceedings
def art14596p0 : Array Rule := #[
  -- (1) Every complaint filed shall be reviewed by the Commission or its designee.
  ⟨.duty, "Every complaint filed", .yes, .no, "be reviewed by the Commission or its designee", [], (.fact "be reviewed by the Commission or its designee"), .review, 259798⟩,
  -- If the reviewer determines that the complaint alleges a plausible potential violation by the licensee, a hearing shall be convened.
  ⟨.duty, "a hearing", (.fact "If the reviewer determines that the complaint alleges a plausible potential violation by the licensee"), .no, "be convened", [], (.fact "be convened"), .review, 259799⟩,
  -- The Commission may, if it elects, investigate a complaint prior to scheduling a hearing.
  ⟨.permission, "The Commission", (.fact "if it elects"), .no, "investigate a complaint prior to scheduling a hearing", [], (.fact "investigate a complaint prior to scheduling a hearing"), .draft, 259800⟩,
  -- Failure of a complainant to cooperate in the investigation shall be grounds for dismissal of a complaint.
  ⟨.duty, "Failure of a complainant to cooperate in the investigation", .yes, .no, "be grounds for dismissal of a complaint", [], (.fact "be grounds for dismissal of a complaint"), .review, 259801⟩,
  -- (2) Upon receipt of a complaint, the Commission or its designee shall send a letter acknowledging receipt to the complainant and the licensee being complained of.
  ⟨.duty, "the Commission or its designee", (.fact "Upon receipt of a complaint"), .no, "send a letter acknowledging receipt to the complainant and the licensee being complained of", [], (.fact "send a letter acknowledging receipt to the complainant and the licensee being complained of"), .review, 259802⟩,
  -- A copy of the complaint and all attachments shall be forwarded to the license holder with the acknowledgment letter.
  ⟨.duty, "A copy of the complaint and all attachments", .yes, .no, "be forwarded to the license holder with the acknowledgment letter", [], (.fact "be forwarded to the license holder with the acknowledgment letter"), .review, 259803⟩
]
def art14596 : Article := ⟨14596,"523 CMR 21.03",art14596p0⟩

-- 523 CMR 21.04 https://www.mass.gov/regulations/523-CMR-2100-disciplinary-proceedings
def art14597p0 : Array Rule := #[
  -- If the Commission determines that a hearing shall be held to resolve a complaint, reasonable notice shall be provided to the complainant and the license holder.
  ⟨.duty, "", (.fact "If the Commission determines that a hearing"), .no, "be held to resolve a complaint, reasonable notice shall be provided to the complainant and the license holder", [], (.fact "be held to resolve a complaint, reasonable notice shall be provided to the complainant and the license holder"), .review, 259804⟩,
  -- Mailing of notice to the address on record with the Commission, or emailing the notice to the address provided by the licensee on their application for licensure, shall be deemed satisfactory notice to the license holder.
  ⟨.construction, "Mailing of notice to the address on record with the Commission, or emailing the notice to the address provided by the licensee on their application for licensure", .yes, .no, "shall be deemed satisfactory notice to the license holder", [], (.fact "shall be deemed satisfactory notice to the license holder"), .review, 259805⟩,
  -- The notice of hearing shall contain:
  ⟨.duty, "The notice of hearing", .yes, .no, "contain", [], (.fact "contain"), .review, 259806⟩,
  -- (1) The name of the complainant; (2) The date, time and place of said hearing;
  ⟨.statement, "", .yes, .no, "(1) The name of the complainant; (2) The date, time and place of said hearing;", [], (.fact "(1) The name of the complainant; (2) The date, time and place of said hearing;"), .nonoperative, 259807⟩,
  -- and (3) The location of the incident giving rise to the complaint.
  ⟨.statement, "", .yes, .no, "and (3) The location of the incident giving rise to the complaint.", [], (.fact "and (3) The location of the incident giving rise to the complaint."), .nonoperative, 259808⟩
]
def art14597 : Article := ⟨14597,"523 CMR 21.04",art14597p0⟩

-- 523 CMR 21.05 https://www.mass.gov/regulations/523-CMR-2100-disciplinary-proceedings
def art14598p0 : Array Rule := #[
  -- Hearings convened pursuant to 523 CMR 21.00 shall be conducted pursuant to 801 CMR 1.02: Informal/Fair Hearing Rules and M.G.L. c. 30A.
  ⟨.duty, "Hearings convened pursuant to 523 CMR 21.00", .yes, .no, "be conducted pursuant to 801 CMR 1.02: Informal/Fair Hearing Rules and M.G.L. c. 30A", [], (.fact "be conducted pursuant to 801 CMR 1.02: Informal/Fair Hearing Rules and M.G.L. c. 30A"), .review, 259809⟩,
  -- Any party may be represented by legal counsel.
  ⟨.permission, "Any party", .yes, .no, "be represented by legal counsel", [], (.fact "be represented by legal counsel"), .review, 259810⟩,
  -- All parties shall be permitted to present an opening statement, testify on their own behalf, cross-examine all witnesses, present any relevant witness testimony, present any relevant documentary evidence, and offer a closing argument.
  ⟨.duty, "All parties", .yes, .no, "be permitted to present an opening statement, testify on their own behalf, cross-examine all witnesses, present any relevant witness testimony, present any relevant documentary evidence, and offer a closing argument", [], (.fact "be permitted to present an opening statement, testify on their own behalf, cross-examine all witnesses, present any relevant witness testimony, present any relevant documentary evidence, and offer a closing argument"), .review, 259811⟩,
  -- The Commission may question any witness and include any records kept by the Commission as exhibits.
  ⟨.permission, "The Commission", .yes, .no, "question any witness and include any records kept by the Commission as exhibits", [], (.fact "question any witness and include any records kept by the Commission as exhibits"), .review, 259812⟩,
  -- The Commission may conclude the hearing at any time and issue a decision based on the evidence presented.
  ⟨.permission, "The Commission", .yes, .no, "conclude the hearing at any time and issue a decision based on the evidence presented", [], (.fact "conclude the hearing at any time and issue a decision based on the evidence presented"), .review, 259813⟩,
  -- 1/27/17 (Mass. Register #1331) If a licensee does not appear for the hearing, the Commission may conduct a hearing in his or her absence and render a decision based upon the evidence presented, but only after making a finding that the licensee was provided notice as required by 523 CMR 21.04.
  ⟨.permission, "1/27/17 (Mass. Register #1331) the Commission", (.both (.fact "If a licensee does not appear for the hearing") (.fact "upon the evidence presented, but only after making a finding that the licensee was provided notice as required by 523 CMR 21.04")), .no, "conduct a hearing in his or her absence and render a decision based", [], (.fact "conduct a hearing in his or her absence and render a decision based"), .review, 259814⟩,
  -- The Commission may designate a hearing officer from the Department of Public Safety to convene a hearing and either make a recommendation or issue a decision on its behalf.
  ⟨.permission, "The Commission", .yes, .no, "designate a hearing officer from the Department of Public Safety to convene a hearing and either make a recommendation or issue a decision on its behalf", [], (.fact "designate a hearing officer from the Department of Public Safety to convene a hearing and either make a recommendation or issue a decision on its behalf"), .review, 259815⟩
]
def art14598 : Article := ⟨14598,"523 CMR 21.05",art14598p0⟩

-- 523 CMR 21.06 https://www.mass.gov/regulations/523-CMR-2100-disciplinary-proceedings
def art14599p0 : Array Rule := #[
  -- The Commission may issue a subpoena in accordance with M.G.L. c. 30A, § 12 requiring the attendance and testimony of witnesses and the production of any evidence, including books, records, correspondence or documents, relating to any matter in question in the proceeding.
  ⟨.permission, "The Commission", .yes, .no, "issue a subpoena in accordance with M.G.L. c. 30A, § 12 requiring the attendance and testimony of witnesses and the production of any evidence, including books, records, correspondence or documents, relating to any matter in question in the proceeding", [], (.fact "issue a subpoena in accordance with M.G.L. c. 30A, § 12 requiring the attendance and testimony of witnesses and the production of any evidence, including books, records, correspondence or documents, relating to any matter in question in the proceeding"), .review, 259816⟩
]
def art14599 : Article := ⟨14599,"523 CMR 21.06",art14599p0⟩

-- 523 CMR 21.07 https://www.mass.gov/regulations/523-CMR-2100-disciplinary-proceedings
def art14600p0 : Array Rule := #[
  -- The Commission shall issue a written decision after the hearing.
  ⟨.duty, "The Commission", .yes, .no, "issue a written decision after the hearing", [], (.fact "issue a written decision after the hearing"), .draft, 259817⟩,
  -- Decisions shall be issued in a reasonably prompt manner.
  ⟨.duty, "Decisions", .yes, .no, "be issued in a reasonably prompt manner", [], (.fact "be issued in a reasonably prompt manner"), .review, 259818⟩,
  -- The Commission may suspend a license for a fixed period of time, revoke a license permanently, or issue a reprimand the licensee.
  ⟨.permission, "The Commission", .yes, .no, "suspend a license for a fixed period of time, revoke a license permanently, or issue a reprimand the licensee", [], (.fact "suspend a license for a fixed period of time, revoke a license permanently, or issue a reprimand the licensee"), .review, 259819⟩,
  -- In conjunction with these disciplinary measures, pursuant to M.G.L. c. 147, § 42, the Commission may assess a fine of up to $2000 per violation.
  ⟨.permission, "In conjunction with these disciplinary measures, pursuant to M.G.L. c. 147, § 42, the Commission", .yes, .no, "assess a fine of up to $2000 per violation", [], (.fact "assess a fine of up to $2000 per violation"), .review, 259820⟩,
  -- Any license that is suspended or revoked shall be forwarded to the Commission immediately.
  ⟨.duty, "Any license", (.fact "that is suspended or revoked"), .no, "be forwarded to the Commission immediately", [], (.fact "be forwarded to the Commission immediately"), .review, 259821⟩,
  -- A person whose license is revoked may apply in writing to the Commission for reinstatement no sooner than two years from the date of the revocation.
  ⟨.permission, "A person", (.fact "whose license is revoked"), .no, "apply in writing to the Commission for reinstatement no sooner than two years from the date of the revocation", [], (.fact "apply in writing to the Commission for reinstatement no sooner than two years from the date of the revocation"), .review, 259822⟩
]
def art14600 : Article := ⟨14600,"523 CMR 21.07",art14600p0⟩

-- 523 CMR 21.08 https://www.mass.gov/regulations/523-CMR-2100-disciplinary-proceedings
def art14601p0 : Array Rule := #[
  -- Any person aggrieved by a decision of the Commission mayappeal such decision to Superior Court in conformance with M.G.L. c. 30A, § 14.
  ⟨.statement, "", .yes, .no, "Any person aggrieved by a decision of the Commission mayappeal such decision to Superior Court in conformance with M.G.L. c. 30A, § 14.", [], (.fact "Any person aggrieved by a decision of the Commission mayappeal such decision to Superior Court in conformance with M.G.L. c. 30A, § 14."), .nonoperative, 259823⟩,
  -- REGULATORY AUTHORITY 523 CMR 21.00: M.G.L. c. 147, § 46.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 523 CMR 21.00: M.G.L. c. 147, § 46.", [], (.fact "REGULATORY AUTHORITY 523 CMR 21.00: M.G.L. c. 147, § 46."), .nonoperative, 259824⟩
]
def art14601 : Article := ⟨14601,"523 CMR 21.08",art14601p0⟩

-- 523 CMR 22.01 https://www.mass.gov/regulations/523-CMR-2200-state-championship-program
def art14602p0 : Array Rule := #[
  -- The program outlined in 523 CMR 22.00 shall be formally known as the State Championship Program.
  ⟨.duty, "The program outlined in 523 CMR 22.00", .yes, .no, "be formally known as the State Championship Program", [], (.fact "be formally known as the State Championship Program"), .review, 259825⟩,
  -- There shall be separate championships for boxing and mixed martial arts.
  ⟨.duty, "There", .yes, .no, "be separate championships for boxing and mixed martial arts", [], (.fact "be separate championships for boxing and mixed martial arts"), .review, 259826⟩
]
def art14602 : Article := ⟨14602,"523 CMR 22.01",art14602p0⟩

-- 523 CMR 22.02 https://www.mass.gov/regulations/523-CMR-2200-state-championship-program
def art14603p0 : Array Rule := #[
  -- The purpose of 523 CMR 22.00 is to prescribe guidelines and criteria for the objective and consistent rankings of professional boxers and mixed martial arts contestants in furtherance of attaining the respective state championship in individual weight classes.
  ⟨.purpose, "The", .yes, .no, "523 CMR 22.00 is to prescribe guidelines and criteria for the objective and consistent rankings of professional boxers and mixed martial arts contestants in furtherance of attaining the respective state championship in individual weight classes", [], (.fact "523 CMR 22.00 is to prescribe guidelines and criteria for the objective and consistent rankings of professional boxers and mixed martial arts contestants in furtherance of attaining the respective state championship in individual weight classes"), .review, 259827⟩,
  -- The Commission recognizes that any ranking structure can be subjective in nature.
  ⟨.statement, "", .yes, .no, "The Commission recognizes that any ranking structure can be subjective in nature.", [], (.fact "The Commission recognizes that any ranking structure can be subjective in nature."), .nonoperative, 259828⟩,
  -- Accordingly, 523 CMR 22.00 is intended to create a ranking structure that is objective, precise and consistent: based less on subjectivity and more on competition between active combatants so that when a state title bout is advertised, the general public is assured that it is, indeed, between two deserving individuals.
  ⟨.statement, "", .yes, .no, "Accordingly, 523 CMR 22.00 is intended to create a ranking structure that is objective, precise and consistent: based less on subjectivity and more on competition between active combatants so that when a state title bout is advertised, the general public is assured that it is, indeed, between two deserving individuals.", [], (.fact "Accordingly, 523 CMR 22.00 is intended to create a ranking structure that is objective, precise and consistent: based less on subjectivity and more on competition between active combatants so that when a state title bout is advertised, the general public is assured that it is, indeed, between two deserving individuals."), .nonoperative, 259829⟩
]
def art14603 : Article := ⟨14603,"523 CMR 22.02",art14603p0⟩

-- 523 CMR 22.03 https://www.mass.gov/regulations/523-CMR-2200-state-championship-program
def art14604p0 : Array Rule := #[
  -- The philosophy behind the State Championship Program is to have the combatants themselves prove they are worthy of a top ranking.
  ⟨.statement, "", .yes, .no, "The philosophy behind the State Championship Program is to have the combatants themselves prove they are worthy of a top ranking.", [], (.fact "The philosophy behind the State Championship Program is to have the combatants themselves prove they are worthy of a top ranking."), .nonoperative, 259830⟩,
  -- Movement in the rankings of top combatants should ultimately be based upon wins and losses and not on subjective criteria.
  ⟨.procedure, "Movement in the rankings of top combatants", (.fact "upon wins and losses and not on subjective criteria"), .no, "ultimately be based", [], (.fact "ultimately be based"), .review, 259831⟩,
  -- For combatants to maintain top ranking, they should be, at the very least, active and competing against other ranked opponents.
  ⟨.procedure, "For combatants to maintain top ranking, they", .yes, .no, "be, at the very least, active and competing against other ranked opponents", [], (.fact "be, at the very least, active and competing against other ranked opponents"), .review, 259832⟩,
  -- This type of ranking system is intended to increase activity among the top combatants of the state.
  ⟨.statement, "", .yes, .no, "This type of ranking system is intended to increase activity among the top combatants of the state.", [], (.fact "This type of ranking system is intended to increase activity among the top combatants of the state."), .nonoperative, 259833⟩
]
def art14604 : Article := ⟨14604,"523 CMR 22.03",art14604p0⟩

-- 523 CMR 22.04 https://www.mass.gov/regulations/523-CMR-2200-state-championship-program
def art14605p0 : Array Rule := #[
  -- Rankings shall be determined by a three member panel appointed by the Commission for such purpose.
  ⟨.duty, "Rankings", .yes, .no, "be determined by a three member panel appointed by the Commission for such purpose", [], (.fact "be determined by a three member panel appointed by the Commission for such purpose"), .review, 259834⟩,
  -- There shall be one panel appointed for purposes of determining rankings of boxers and one panel appointed for purposes of determining rankings of mixed martial arts combatants.
  ⟨.duty, "There", .yes, .no, "be one panel appointed for purposes of determining rankings of boxers and one panel appointed for purposes of determining rankings of mixed martial arts combatants", [], (.fact "be one panel appointed for purposes of determining rankings of boxers and one panel appointed for purposes of determining rankings of mixed martial arts combatants"), .review, 259835⟩,
  -- Appointment to the ranking panel shall be for a term of two years.
  ⟨.duty, "Appointment to the ranking panel", .yes, .no, "be for a term of two years", [], (.fact "be for a term of two years"), .review, 259836⟩,
  -- Members of the panel shall serve at the pleasure of the Commission.
  ⟨.duty, "Members of the panel", .yes, .no, "serve at the pleasure of the Commission", [], (.fact "serve at the pleasure of the Commission"), .draft, 259837⟩,
  -- No person may serve on both rankings panels.
  ⟨.ban, "person", .yes, .no, "serve on both rankings panels", [], (.fact "serve on both rankings panels"), .draft, 259838⟩
]
def art14605 : Article := ⟨14605,"523 CMR 22.04",art14605p0⟩

-- 523 CMR 22.05 https://www.mass.gov/regulations/523-CMR-2200-state-championship-program
def art14606p0 : Array Rule := #[
  -- Once determined, the ranking panel shall forward the proposed rankings to the Commission for approval.
  ⟨.duty, "Once determined, the ranking panel", .yes, .no, "forward the proposed rankings to the Commission for approval", [], (.fact "forward the proposed rankings to the Commission for approval"), .draft, 259839⟩,
  -- The Commission may adjust the rankings, but shall generally defer to the recommendation of the ranking panel and shall exercise such discretionary authority with due circumspection.
  ⟨.permission, "The Commission", .yes, .no, "adjust the rankings, but shall generally defer to the recommendation of the ranking panel and shall exercise such discretionary authority with due circumspection", [], (.fact "adjust the rankings, but shall generally defer to the recommendation of the ranking panel and shall exercise such discretionary authority with due circumspection"), .review, 259840⟩,
  -- 1/27/17 (Mass. Register #1331)
  ⟨.statement, "", .yes, .no, "1/27/17 (Mass. Register #1331)", [], (.fact "1/27/17 (Mass. Register #1331)"), .nonoperative, 259841⟩
]
def art14606 : Article := ⟨14606,"523 CMR 22.05",art14606p0⟩

-- 523 CMR 22.06 https://www.mass.gov/regulations/523-CMR-2200-state-championship-program
def art14607p0 : Array Rule := #[
  -- (1) The following factors, in no particular order, shall be considered by the ranking panel in determining rankings:
  ⟨.construction, "The following factors, in no particular order", .yes, .no, "be considered by the ranking panel in determining rankings", [], (.fact "be considered by the ranking panel in determining rankings"), .review, 259842⟩,
  -- (a) Overall win/loss record; (b) Overall level of completion including records of opponents;
  ⟨.statement, "", .yes, .no, "(a) Overall win/loss record; (b) Overall level of completion including records of opponents;", [], (.fact "(a) Overall win/loss record; (b) Overall level of completion including records of opponents;"), .nonoperative, 259843⟩,
  -- (c) Results versus common opponents;
  ⟨.statement, "", .yes, .no, "(c) Results versus common opponents;", [], (.fact "(c) Results versus common opponents;"), .nonoperative, 259844⟩,
  -- (d) Overall level and frequency of activity;
  ⟨.statement, "", .yes, .no, "(d) Overall level and frequency of activity;", [], (.fact "(d) Overall level and frequency of activity;"), .nonoperative, 259845⟩,
  -- (e) Level and frequency of activity within Massachusetts.
  ⟨.statement, "", .yes, .no, "(e) Level and frequency of activity within Massachusetts.", [], (.fact "(e) Level and frequency of activity within Massachusetts."), .nonoperative, 259846⟩,
  -- (2) The following factors shall not be considered by the ranking panel in determining rankings:
  ⟨.construction, "The following factors", .yes, .no, "be considered by the ranking panel in determining rankings", [], (.fact "be considered by the ranking panel in determining rankings"), .review, 259847⟩,
  -- (a) The identity of the combatant’s promoter, manager or any other person with whom the combatant is affiliated.
  ⟨.statement, "", .yes, .no, "(a) The identity of the combatant’s promoter, manager or any other person with whom the combatant is affiliated.", [], (.fact "(a) The identity of the combatant’s promoter, manager or any other person with whom the combatant is affiliated."), .nonoperative, 259848⟩,
  -- (b) The attendance of the combatant or the combatant’s affiliates at a convention, conference, or other function sponsored by the Commission.
  ⟨.statement, "", .yes, .no, "(b) The attendance of the combatant or the combatant’s affiliates at a convention, conference, or other function sponsored by the Commission.", [], (.fact "(b) The attendance of the combatant or the combatant’s affiliates at a convention, conference, or other function sponsored by the Commission."), .nonoperative, 259849⟩,
  -- (c) Any activity not directly related to a combatant’s performance as a professional combatant with the exception of any activity that directly undermines the integrity of the unarmed combative sports.
  ⟨.statement, "", .yes, .no, "(c) Any activity not directly related to a combatant’s performance as a professional combatant with the exception of any activity that directly undermines the integrity of the unarmed combative sports.", [], (.fact "(c) Any activity not directly related to a combatant’s performance as a professional combatant with the exception of any activity that directly undermines the integrity of the unarmed combative sports."), .nonoperative, 259850⟩
]
def art14607 : Article := ⟨14607,"523 CMR 22.06",art14607p0⟩

-- 523 CMR 22.07 https://www.mass.gov/regulations/523-CMR-2200-state-championship-program
def art14608p0 : Array Rule := #[
  -- Unless otherwise indicated, there shall be rankings and a champion in each of the following nine weight classes:
  ⟨.duty, "there", .yes, (.fact "Unless otherwise indicated"), "be rankings and a champion in each of the following nine weight classes", [], (.fact "be rankings and a champion in each of the following nine weight classes"), .review, 259851⟩,
  -- (1) Heavyweight; (2) Cruiserweight;
  ⟨.statement, "", .yes, .no, "(1) Heavyweight; (2) Cruiserweight;", [], (.fact "(1) Heavyweight; (2) Cruiserweight;"), .nonoperative, 259852⟩,
  -- (3) Light-heavy weight; (4) Middleweight;
  ⟨.statement, "", .yes, .no, "(3) Light-heavy weight; (4) Middleweight;", [], (.fact "(3) Light-heavy weight; (4) Middleweight;"), .nonoperative, 259853⟩,
  -- (5) Welterweight; (6) Lightweight;
  ⟨.statement, "", .yes, .no, "(5) Welterweight; (6) Lightweight;", [], (.fact "(5) Welterweight; (6) Lightweight;"), .nonoperative, 259854⟩,
  -- (7) Featherweight; (8) Bantamweight;
  ⟨.statement, "", .yes, .no, "(7) Featherweight; (8) Bantamweight;", [], (.fact "(7) Featherweight; (8) Bantamweight;"), .nonoperative, 259855⟩,
  -- (9) Flyweight.
  ⟨.statement, "", .yes, .no, "(9) Flyweight.", [], (.fact "(9) Flyweight."), .nonoperative, 259856⟩
]
def art14608 : Article := ⟨14608,"523 CMR 22.07",art14608p0⟩

-- 523 CMR 22.08 https://www.mass.gov/regulations/523-CMR-2200-state-championship-program
def art14609p0 : Array Rule := #[
  -- There may be up to ten combatants ranked in each weight class identified in 523 CMR 22.07.
  ⟨.permission, "There", .yes, .no, "be up to ten combatants ranked in each weight class identified in 523 CMR 22.07", [], (.fact "be up to ten combatants ranked in each weight class identified in 523 CMR 22.07"), .review, 259857⟩,
  -- No combatant can be ranked in more than one division at one time.
  ⟨.statement, "", .yes, .no, "No combatant can be ranked in more than one division at one time.", [], (.fact "No combatant can be ranked in more than one division at one time."), .nonoperative, 259858⟩,
  -- For a combatant to be ranked, they must reside in the Commonwealth of Massachusetts, or if a non-resident, have fought in Massachusetts at least two times in the preceding calendar year for a boxer and four times in the preceding calendar year for a mixed martial arts combatant.
  ⟨.duty, "For a combatant to be ranked, they", (.fact "if a non-resident, have fought in Massachusetts at least two times in the preceding calendar year for a boxer and four times in the preceding calendar year for a mixed martial arts combatant"), .no, "reside in the Commonwealth of Massachusetts, or", [], (.fact "reside in the Commonwealth of Massachusetts, or"), .review, 259859⟩,
  -- In order for a boxer to be ranked, they shall have competed in at least two bouts scheduled for six rounds, or three bouts scheduled for four rounds.
  ⟨.duty, "In order for a boxer to be ranked, they", .yes, .no, "have competed in at least two bouts scheduled for six rounds, or three bouts scheduled for four rounds", [], (.fact "have competed in at least two bouts scheduled for six rounds, or three bouts scheduled for four rounds"), .review, 259860⟩
]
def art14609 : Article := ⟨14609,"523 CMR 22.08",art14609p0⟩

-- 523 CMR 22.09 https://www.mass.gov/regulations/523-CMR-2200-state-championship-program
def art14610p0 : Array Rule := #[
  -- (1) In order to maintain a spot in the rankings, a boxer:
  ⟨.statement, "", .yes, .no, "(1) In order to maintain a spot in the rankings, a boxer:", [], (.fact "(1) In order to maintain a spot in the rankings, a boxer:"), .nonoperative, 259861⟩,
  -- (a) shall compete in Massachusetts at least once during a 12 month period from the time the combatant gets ranked;
  ⟨.duty, "", .yes, .no, "compete in Massachusetts at least once during a 12 month period from the time the combatant gets ranked", [], (.fact "compete in Massachusetts at least once during a 12 month period from the time the combatant gets ranked"), .review, 259862⟩,
  -- and, (b) shall have competed against another ranked boxer in Massachusetts within an 22 month period from the time the boxer gets ranked.
  ⟨.duty, "and, (b)", .yes, .no, "have competed against another ranked boxer in Massachusetts within an 22 month period from the time the boxer gets ranked", [], (.fact "have competed against another ranked boxer in Massachusetts within an 22 month period from the time the boxer gets ranked"), .review, 259863⟩,
  -- (2) In order to maintain a spot in the rankings, a mixed martial arts combatant:
  ⟨.statement, "", .yes, .no, "(2) In order to maintain a spot in the rankings, a mixed martial arts combatant:", [], (.fact "(2) In order to maintain a spot in the rankings, a mixed martial arts combatant:"), .nonoperative, 259864⟩,
  -- (a) shall compete in Massachusetts at least twice during a 12 month period from the time the combatant gets ranked;
  ⟨.duty, "", .yes, .no, "compete in Massachusetts at least twice during a 12 month period from the time the combatant gets ranked", [], (.fact "compete in Massachusetts at least twice during a 12 month period from the time the combatant gets ranked"), .review, 259865⟩,
  -- and (b) shall have competed against another ranked boxer in Massachusetts within an 12 month period from the time the combatant gets ranked.
  ⟨.duty, "and (b)", .yes, .no, "have competed against another ranked boxer in Massachusetts within an 12 month period from the time the combatant gets ranked", [], (.fact "have competed against another ranked boxer in Massachusetts within an 12 month period from the time the combatant gets ranked"), .review, 259866⟩,
  -- (3) A combatant who does not meet the requirements set forth in 523 CMR 22.09(1) or (2) shall be immediately removed from the rankings.
  ⟨.duty, "A combatant", (.fact "who does not meet the requirements set forth in 523 CMR 22.09(1) or (2)"), .no, "be immediately removed from the rankings", [], (.fact "be immediately removed from the rankings"), .review, 259867⟩,
  -- The combatant shall immediately regain eligibility once they alleviate the deficiency.
  ⟨.duty, "The combatant", .yes, .no, "immediately regain eligibility once they alleviate the deficiency", [], (.fact "immediately regain eligibility once they alleviate the deficiency"), .draft, 259868⟩,
  -- (4) Exceptions. If a combatant does not meet the requirements set forth in 523 CMR 22.09(1) or
  ⟨.statement, "", .yes, .no, "(4) Exceptions. If a combatant does not meet the requirements set forth in 523 CMR 22.09(1) or", [], (.fact "(4) Exceptions. If a combatant does not meet the requirements set forth in 523 CMR 22.09(1) or"), .nonoperative, 259869⟩,
  -- (2), they may maintain their ranking if they are able to demonstrate to the Commission’s satisfaction that such shortcoming was due to injury said injury must be verified in writing by a licensed physician) or for any exceptional circumstance deemed acceptable to the Commission.
  ⟨.permission, "they", (.fact "if they are able to demonstrate to the Commission’s satisfaction that such shortcoming was due to injury said injury must be verified in writing by a licensed physician) or for any exceptional circumstance deemed acceptable to the Commission"), .no, "maintain their ranking", [], (.fact "maintain their ranking"), .review, 259870⟩,
  -- (5) If a ranked combatant loses to an un-ranked combatant, the ranked combatant shall be lowered at least one position in the rankings, and the un-ranked combatant shall be immediately considered for a ranking.
  ⟨.duty, "the ranked combatant", (.fact "If a ranked combatant loses to an un-ranked combatant"), .no, "be lowered at least one position in the rankings, and the un-ranked combatant shall be immediately considered for a ranking", [], (.fact "be lowered at least one position in the rankings, and the un-ranked combatant shall be immediately considered for a ranking"), .review, 259871⟩,
  -- (6) If two ranked combatants compete against each other and the lower ranked combatant wins, the lower ranked combatant shall be elevated in the rankings, and the higher ranked combatant shall be lowered in the rankings.
  ⟨.duty, "the lower ranked combatant", (.fact "If two ranked combatants compete against each other and the lower ranked combatant wins"), .no, "be elevated in the rankings, and the higher ranked combatant shall be lowered in the rankings", [], (.fact "be elevated in the rankings, and the higher ranked combatant shall be lowered in the rankings"), .review, 259872⟩
]
def art14610 : Article := ⟨14610,"523 CMR 22.09",art14610p0⟩

-- 523 CMR 22.10 https://www.mass.gov/regulations/523-CMR-2200-state-championship-program
def art14611p0 : Array Rule := #[
  -- The initial champion in each weight class shall be named by the Commission based upon a recommendation of the ranking panel in a manner described in 523 CMR 22.04 through 22.06.
  ⟨.duty, "The initial champion in each weight class", (.fact "upon a recommendation of the ranking panel in a manner described in 523 CMR 22.04 through 22.06"), .no, "be named by the Commission based", [], (.fact "be named by the Commission based"), .review, 259873⟩,
  -- The combatant may not take possession of the championship belt unless they win it in an actual bout against a mandatory challenger.
  ⟨.ban, "The combatant", .yes, (.fact "unless they win it in an actual bout against a mandatory challenger"), "take possession of the championship belt", [], (.fact "take possession of the championship belt"), .draft, 259874⟩,
  -- The Commission may elect not to name a champion in a particular weight class if it is determined that the class of combatant competing in that division is inadequate to determine a meaningful champion.
  ⟨.permission, "The Commission", (.fact "if it is determined that the class of combatant competing in that division is inadequate to determine a meaningful champion"), .no, "elect not to name a champion in a particular weight class", [], (.fact "elect not to name a champion in a particular weight class"), .draft, 259875⟩,
  -- In the event that no champion is named, the Commission may designate the top two combatants in that division as mandatory challengers for each other.
  ⟨.permission, "the Commission", (.fact "In the event that no champion is named"), .no, "designate the top two combatants in that division as mandatory challengers for each other", [], (.fact "designate the top two combatants in that division as mandatory challengers for each other"), .draft, 259876⟩
]
def art14611 : Article := ⟨14611,"523 CMR 22.10",art14611p0⟩

-- 523 CMR 22.11 https://www.mass.gov/regulations/523-CMR-2200-state-championship-program
def art14612p0 : Array Rule := #[
  -- A combatant may become the champion of a particular weight class by either being named champion initially by the Commission as described in 523 CMR 22.10 or by defeating the combatant who holds the championship in a match sanctioned by the Commission.
  ⟨.permission, "A combatant", .yes, .no, "become the champion of a particular weight class by either being named champion initially by the Commission as described in 523 CMR 22.10 or by defeating the combatant who holds the championship in a match sanctioned by the Commission", [], (.fact "become the champion of a particular weight class by either being named champion initially by the Commission as described in 523 CMR 22.10 or by defeating the combatant who holds the championship in a match sanctioned by the Commission"), .review, 259877⟩,
  -- No combatant may hold a championship in more than one weight class at a time.
  ⟨.ban, "combatant", .yes, .no, "hold a championship in more than one weight class at a time", [], (.fact "hold a championship in more than one weight class at a time"), .draft, 259878⟩,
  -- No combatant who has held a world or international title shall be eligible to hold the state championship.
  ⟨.ban, "combatant", (.fact "who has held a world or international title"), .no, "be eligible to hold the state championship", [], (.fact "be eligible to hold the state championship"), .review, 259879⟩,
  -- There shall be no “Super Champion”.
  ⟨.duty, "There", .yes, .no, "be no “Super Champion”", [], (.fact "be no “Super Champion”"), .review, 259880⟩
]
def art14612 : Article := ⟨14612,"523 CMR 22.11",art14612p0⟩

-- 523 CMR 22.12 https://www.mass.gov/regulations/523-CMR-2200-state-championship-program
def art14613p0 : Array Rule := #[
  -- Championship boxing bouts shall be scheduled for ten rounds.
  ⟨.duty, "Championship boxing bouts", .yes, .no, "be scheduled for ten rounds", [], (.fact "be scheduled for ten rounds"), .review, 259881⟩,
  -- Championship mixed martial arts bouts shall be scheduled for five rounds.
  ⟨.duty, "Championship mixed martial arts bouts", .yes, .no, "be scheduled for five rounds", [], (.fact "be scheduled for five rounds"), .review, 259882⟩,
  -- The match shall be conducted in accordance with the rules set forth in 523 CMR 15.00: Boxing Contests and Exhibitions for boxing and 523 CMR 16.00: Mixed Martial Arts Contests and Exhibitions for mixed martial arts.
  ⟨.duty, "The match", .yes, .no, "be conducted in accordance with the rules set forth in 523 CMR 15.00: Boxing Contests and Exhibitions for boxing and 523 CMR 16.00: Mixed Martial Arts Contests and Exhibitions for mixed martial arts", [], (.fact "be conducted in accordance with the rules set forth in 523 CMR 15.00: Boxing Contests and Exhibitions for boxing and 523 CMR 16.00: Mixed Martial Arts Contests and Exhibitions for mixed martial arts"), .review, 259883⟩
]
def art14613 : Article := ⟨14613,"523 CMR 22.12",art14613p0⟩

-- 523 CMR 22.13 https://www.mass.gov/regulations/523-CMR-2200-state-championship-program
def art14614p0 : Array Rule := #[
  -- (1) Title Defense. The champion shall defend their title in Massachusetts within nine months of receiving it and within nine months of their previous title defense.
  ⟨.duty, "Title Defense. The champion", .yes, .no, "defend their title in Massachusetts within nine months of receiving it and within nine months of their previous title defense", [⟨"within nine months",.le,9,1,"month"⟩], (.fact "defend their title in Massachusetts within nine months of receiving it and within nine months of their previous title defense"), .review, 259884⟩,
  -- Failure of a champion to timely defend their title, without good cause as determined by the Commission, shall result in forfeiture of the title.
  ⟨.duty, "Failure of a champion to timely defend their title, without good cause as determined by the Commission", .yes, .no, "result in forfeiture of the title", [], (.fact "result in forfeiture of the title"), .review, 259885⟩,
  -- In case of forfeiture, the Commission shall determine a new champion in the same manner as set forth in 523 CMR 22.10.
  ⟨.duty, "In case of forfeiture, the Commission", .yes, .no, "determine a new champion in the same manner as set forth in 523 CMR 22.10", [], (.fact "determine a new champion in the same manner as set forth in 523 CMR 22.10"), .review, 259886⟩,
  -- (2) Transfer of Title. If a combatant defeats the champion in a Commission sanctioned match by knockout, technical knockout, submission, decision, or disqualification, that person shall become the new champion of that weight class.
  ⟨.duty, "Transfer of Title. technical knockout, submission, decision, or disqualification", (.both (.fact "If a combatant defeats the champion in a Commission sanctioned match by knockout") (.fact "that person")), .no, "become the new champion of that weight class", [], (.fact "become the new champion of that weight class"), .review, 259887⟩
]
def art14614 : Article := ⟨14614,"523 CMR 22.13",art14614p0⟩

-- 523 CMR 22.14 https://www.mass.gov/regulations/523-CMR-2200-state-championship-program
def art14615p0 : Array Rule := #[
  -- There shall be no “interim” champions.
  ⟨.duty, "There", .yes, .no, "be no “interim” champions", [], (.fact "be no “interim” champions"), .review, 259888⟩,
  -- If a champion is injured or otherwise incapacitated and thus cannot satisfy their title defense obligations set forth in 523 CMR 22.09(1) or (2), the Commission may for good cause grant the combatant an additional 60 day grace period in which to make the required title defense.
  ⟨.ban, "", (.fact "If a champion is injured or otherwise incapacitated and thus"), .no, "satisfy their title defense obligations set forth in 523 CMR 22.09(1) or (2), the Commission may for good cause grant the combatant an additional 60 day grace period in which to make the required title defense", [], (.fact "satisfy their title defense obligations set forth in 523 CMR 22.09(1) or (2), the Commission may for good cause grant the combatant an additional 60 day grace period in which to make the required title defense"), .review, 259889⟩,
  -- If no title defense is made by either the end of the grace period or the mandatory defense period set forth in 523 CMR 22.09(1) or (2), whichever is later in time, the next two highest ranked combatants in that weight class shall compete for the title.
  ⟨.duty, "whichever is later in time, the next two highest ranked combatants in", (.both (.fact "If no title defense is made by either the end of the grace period or the mandatory defense period set forth in 523 CMR 22.09(1) or (2)") (.fact "that weight class")), .no, "compete for the title", [], (.fact "compete for the title"), .review, 259890⟩,
  -- Once the injured champion notifies the Commission that they are able to resume competing, that individual shall be the mandatory challenger for the new champion.
  ⟨.construction, "Once the injured champion notifies the Commission", (.fact "that they are able to resume competing, that individual"), .no, "be the mandatory challenger for the new champion", [], (.fact "be the mandatory challenger for the new champion"), .review, 259891⟩
]
def art14615 : Article := ⟨14615,"523 CMR 22.14",art14615p0⟩

-- 523 CMR 22.15 https://www.mass.gov/regulations/523-CMR-2200-state-championship-program
def art14616p0 : Array Rule := #[
  -- The Commission may identify a combatant as a mandatory challenger within a weight class.
  ⟨.permission, "The Commission", .yes, .no, "identify a combatant as a mandatory challenger within a weight class", [], (.fact "identify a combatant as a mandatory challenger within a weight class"), .draft, 259892⟩,
  -- In order to be identified as a mandatory challenger, the combatant must either be ranked number two in the weight class, have won an elimination bout between top contenders from within the weight class, or designated as such pursuant to 523 CMR.
  ⟨.duty, "In order to be identified as a mandatory challenger, the combatant", .yes, .no, "either be ranked number two in the weight class, have won an elimination bout between top contenders from within the weight class, or designated as such pursuant to 523 CMR", [], (.fact "either be ranked number two in the weight class, have won an elimination bout between top contenders from within the weight class, or designated as such pursuant to 523 CMR"), .review, 259893⟩,
  -- If a mandatory challenger is identified in a weight class, the champion must fight that individual within nine months in order to maintain the title.
  ⟨.duty, "the champion", (.fact "If a mandatory challenger is identified in a weight class"), .no, "fight that individual within nine months in order to maintain the title", [⟨"within nine months",.le,9,1,"month"⟩], (.both (.fact "fight that individual") (.quantity "elapsed | within nine months in order to maintain the title" ⟨"within nine months",.le,9,1,"month"⟩)), .review, 259894⟩,
  -- Failure of the champion to do so shall be cause for the Commission to strip the champion of the title.
  ⟨.duty, "Failure of the champion to do so", .yes, .no, "be cause for the Commission to strip the champion of the title", [], (.fact "be cause for the Commission to strip the champion of the title"), .review, 259895⟩,
  -- In such a case, a new champion shall be determined consistent with 523 CMR 22.10.
  ⟨.duty, "In such a case, a new champion", .yes, .no, "be determined consistent with 523 CMR 22.10", [], (.fact "be determined consistent with 523 CMR 22.10"), .review, 259896⟩,
  -- Failure of a mandatory challenger to accept a fight with the champion within nine months of being so named will result in that individual being stripped of the designation and being lowered in the rankings.
  ⟨.procedure, "Failure of a mandatory challenger to accept a fight with the champion within nine months of being so named", .yes, .no, "result in that individual being stripped of the designation and being lowered in the rankings", [⟨"within nine months",.le,9,1,"month"⟩], (.fact "result in that individual being stripped of the designation and being lowered in the rankings"), .review, 259897⟩
]
def art14616 : Article := ⟨14616,"523 CMR 22.15",art14616p0⟩

-- 523 CMR 22.16 https://www.mass.gov/regulations/523-CMR-2200-state-championship-program
def art14617p0 : Array Rule := #[
  -- At its sole discretion, the Commission may by majority vote remove any combatant from the rankings or strip a combatant of a championship for any violations of 523 CMR, violation of any law of the Commonwealth or the United States, or engaging in any behavior that undermines the integrity of unarmed combative sports.
  ⟨.permission, "At its sole discretion, the Commission", .yes, .no, "by majority vote remove any combatant from the rankings or strip a combatant of a championship for any violations of 523 CMR, violation of any law of the Commonwealth or the United States, or engaging in any behavior that undermines the integrity of unarmed combative sports", [], (.fact "by majority vote remove any combatant from the rankings or strip a combatant of a championship for any violations of 523 CMR, violation of any law of the Commonwealth or the United States, or engaging in any behavior that undermines the integrity of unarmed combative sports"), .review, 259898⟩,
  -- After such vote, the Commission shall notify the combatant of the decision in writing and reasons therefore.
  ⟨.duty, "the Commission", (.fact "After such vote"), .no, "notify the combatant of the decision in writing and reasons therefore", [], (.fact "notify the combatant of the decision in writing and reasons therefore"), .review, 259899⟩,
  -- The combatant may appeal said decision within 30 days of receipt thereof and request a hearing before the Commission.
  ⟨.permission, "The combatant", .yes, .no, "appeal said decision within 30 days of receipt thereof and request a hearing before the Commission", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "appeal said decision within 30 days of receipt thereof and request a hearing before the Commission"), .review, 259900⟩,
  -- Hearings shall be conducted pursuant to M.G.L. c. 30A and 801 CMR 1.02: Informal/Fair Hearings Rules.
  ⟨.duty, "Hearings", .yes, .no, "be conducted pursuant to M.G.L. c. 30A and 801 CMR 1.02: Informal/Fair Hearings Rules", [], (.fact "be conducted pursuant to M.G.L. c. 30A and 801 CMR 1.02: Informal/Fair Hearings Rules"), .review, 259901⟩,
  -- The combatant shall be notified of such hearing in writing a reasonable period of time in advance.
  ⟨.duty, "The combatant", .yes, .no, "be notified of such hearing in writing a reasonable period of time in advance", [], (.fact "be notified of such hearing in writing a reasonable period of time in advance"), .review, 259902⟩,
  -- Mailing of such notice via first class mail to the address provided to the Commission as part of the licensing process shall be considered proper notice for these purposes.
  ⟨.construction, "Mailing of such notice via first class mail to the address provided to the Commission as part of the licensing process", .yes, .no, "be considered proper notice for these purposes", [], (.fact "be considered proper notice for these purposes"), .review, 259903⟩
]
def art14617 : Article := ⟨14617,"523 CMR 22.16",art14617p0⟩

-- 523 CMR 22.17 https://www.mass.gov/regulations/523-CMR-2200-state-championship-program
def art14618p0 : Array Rule := #[
  -- The Commission may accept sponsorship funds from public or private organizations or individuals for purposes of implementing and promoting the State Championship Program.
  ⟨.permission, "The Commission", .yes, .no, "accept sponsorship funds from public or private organizations or individuals for purposes of implementing and promoting the State Championship Program", [], (.fact "accept sponsorship funds from public or private organizations or individuals for purposes of implementing and promoting the State Championship Program"), .review, 259904⟩,
  -- Sponsorship funds may not be accepted from any organization or individual that has, or may have, a stake or interest, direct or indirect, in the outcome of any match or an individual boxer.
  ⟨.ban, "Sponsorship funds", .yes, .no, "be accepted from any organization or individual that has, or may have, a stake or interest, direct or indirect, in the outcome of any match or an individual boxer", [], (.fact "be accepted from any organization or individual that has, or may have, a stake or interest, direct or indirect, in the outcome of any match or an individual boxer"), .review, 259905⟩,
  -- Nor may funds be accepted from any organization or individual that is in any way under the regulatory authority of the Commission or Department of Public Safety.
  ⟨.permission, "Nor", .yes, .no, "funds be accepted from any organization or individual that is in any way under the regulatory authority of the Commission or Department of Public Safety", [], (.fact "funds be accepted from any organization or individual that is in any way under the regulatory authority of the Commission or Department of Public Safety"), .review, 259906⟩,
  -- No sponsorship agreement entered into between the Commission and a sponsor shall in any way be construed so as to create any obligations beyond those otherwise set forth in 523 CMR upon any specific combatant, promoter or other licensee.
  ⟨.ban, "sponsorship agreement entered into between the Commission and a sponsor", (.fact "upon any specific combatant, promoter or other licensee"), .no, "in any way be construed so as to create any obligations beyond those otherwise set forth in 523 CMR", [], (.fact "in any way be construed so as to create any obligations beyond those otherwise set forth in 523 CMR"), .review, 259907⟩,
  -- By virtue of being ranked or obtaining a championship, a combatant consents to use of their name or likeness in any promotional materials disseminated by the Commission in furtherance of the State Championship Program.
  ⟨.statement, "", .yes, .no, "By virtue of being ranked or obtaining a championship, a combatant consents to use of their name or likeness in any promotional materials disseminated by the Commission in furtherance of the State Championship Program.", [], (.fact "By virtue of being ranked or obtaining a championship, a combatant consents to use of their name or likeness in any promotional materials disseminated by the Commission in furtherance of the State Championship Program."), .nonoperative, 259908⟩,
  -- A combatant may refuse a ranking or championship by notifying the Commission of such in writing.
  ⟨.permission, "A combatant", .yes, .no, "refuse a ranking or championship by notifying the Commission of such in writing", [], (.fact "refuse a ranking or championship by notifying the Commission of such in writing"), .review, 259909⟩,
  -- Any promoter who promotes a championship event, consents to permit the Commission to engage in any reasonable promotional efforts including posting of signage at the event.
  ⟨.statement, "", .yes, .no, "Any promoter who promotes a championship event, consents to permit the Commission to engage in any reasonable promotional efforts including posting of signage at the event.", [], (.fact "Any promoter who promotes a championship event, consents to permit the Commission to engage in any reasonable promotional efforts including posting of signage at the event."), .nonoperative, 259910⟩,
  -- Further, the promoter agrees to reasonably accommodate requests made by Program sponsors whenever possible.
  ⟨.statement, "", .yes, .no, "Further, the promoter agrees to reasonably accommodate requests made by Program sponsors whenever possible.", [], (.fact "Further, the promoter agrees to reasonably accommodate requests made by Program sponsors whenever possible."), .nonoperative, 259911⟩,
  -- REGULATORY AUTHORITY 523 CMR 22.00: M.G.L. c. 147, § 46.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 523 CMR 22.00: M.G.L. c. 147, § 46.", [], (.fact "REGULATORY AUTHORITY 523 CMR 22.00: M.G.L. c. 147, § 46."), .nonoperative, 259912⟩
]
def art14618 : Article := ⟨14618,"523 CMR 22.17",art14618p0⟩

-- 523 CMR 23.01 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14619p0 : Array Rule := #[
  -- The provisions of 523 CMR 23.00 shall apply to all professional and amateur Southeast Asian Kickboxing matches and exhibitions required to be licensed in accordance with M.G.L. c. 147, § 32 and individuals required to be licensed in accordance with M.G.L. c. 147, § 35.
  ⟨.construction, "The provisions of 523 CMR 23.00", .yes, .no, "apply to all professional and amateur Southeast Asian Kickboxing matches and exhibitions required to be licensed in accordance with M.G.L. c. 147, § 32 and individuals required to be licensed in accordance with M.G.L. c. 147, § 35", [], (.fact "apply to all professional and amateur Southeast Asian Kickboxing matches and exhibitions required to be licensed in accordance with M.G.L. c. 147, § 32 and individuals required to be licensed in accordance with M.G.L. c. 147, § 35"), .review, 259913⟩
]
def art14619 : Article := ⟨14619,"523 CMR 23.01",art14619p0⟩

-- 523 CMR 23.02 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14620p0 : Array Rule := #[
  -- (1) Southeast Asian Kickboxing competitions must be conducted in a ring in conformance with 523 CMR 23.02(2).
  ⟨.duty, "Southeast Asian Kickboxing competitions", .yes, .no, "be conducted in a ring in conformance with 523 CMR 23.02(2)", [], (.fact "be conducted in a ring in conformance with 523 CMR 23.02(2)"), .review, 259914⟩,
  -- (2) A ring used for a contest or exhibition of Southeast Asian Kickboxing must meet the following requirements:
  ⟨.duty, "A ring used for a contest or exhibition of Southeast Asian Kickboxing", .yes, .no, "meet the following requirements", [], (.fact "meet the following requirements"), .review, 259915⟩,
  -- (a) The ring may be either of three sizes;
  ⟨.permission, "The ring", .yes, .no, "be either of three sizes", [], (.fact "be either of three sizes"), .review, 259916⟩,
  -- 18 feet x 18 feet, 20 feet x 20 feet, or 24 feet x 24 feet, measured from the inner side of the ropes.
  ⟨.statement, "", .yes, .no, "18 feet x 18 feet, 20 feet x 20 feet, or 24 feet x 24 feet, measured from the inner side of the ropes.", [], (.fact "18 feet x 18 feet, 20 feet x 20 feet, or 24 feet x 24 feet, measured from the inner side of the ropes."), .nonoperative, 259917⟩,
  -- (b) The ring floor shall be soundly constructed with no obstructions, and extend at least three feet but not more than four feet beyond the ropes.
  ⟨.duty, "The ring floor", .yes, .no, "be soundly constructed with no obstructions, and extend at least three feet but not more than four feet beyond the ropes", [⟨"at least three feet",.ge,3,1,"feet"⟩, ⟨"not more than four feet",.le,4,1,"feet"⟩], (.fact "be soundly constructed with no obstructions, and extend at least three feet but not more than four feet beyond the ropes"), .review, 259918⟩,
  -- (c) The ring floor shall be based on either felt, rubber or other flexible materials not less than ¼ inch and not more than ½ inch thick, entirely covered with canvas stretched tightly over the entire ring floor.
  ⟨.duty, "The ring floor", .yes, .no, "be based on either felt, rubber or other flexible materials not less than ¼ inch and not more than ½ inch thick, entirely covered with canvas stretched tightly over the entire ring floor", [], (.fact "be based on either felt, rubber or other flexible materials not less than ¼ inch and not more than ½ inch thick, entirely covered with canvas stretched tightly over the entire ring floor"), .review, 259919⟩,
  -- (d) All four ring corners must be erected with four ring posts of five inches in diameter.
  ⟨.duty, "All four ring corners", .yes, .no, "be erected with four ring posts of five inches in diameter", [], (.fact "be erected with four ring posts of five inches in diameter"), .review, 259920⟩,
  -- The erected height must be 60 inches from the ring floor and the inner corners of the ropes must be completely taped to prevent harm to competitors.
  ⟨.duty, "The erected height", .yes, .no, "be 60 inches from the ring floor and the inner corners of the ropes must be completely taped to prevent harm to competitors", [], (.fact "be 60 inches from the ring floor and the inner corners of the ropes must be completely taped to prevent harm to competitors"), .review, 259921⟩,
  -- 1/27/17 (Mass. Register #1331) (e) There shall be a minimum of four ropes at least 1.18 inches and not more than 1.97 inches diameter, stretched tightly to the four corner posts.
  ⟨.construction, "1/27/17 (Mass. Register #1331) (e) There", .yes, .no, "be a minimum of four ropes at least 1.18 inches and not more than 1.97 inches diameter, stretched tightly to the four corner posts", [], (.fact "be a minimum of four ropes at least 1.18 inches and not more than 1.97 inches diameter, stretched tightly to the four corner posts"), .review, 259922⟩,
  -- Each side of the rope ring shall be held rigid by two pieces of strong cloth equally spaced each side.
  ⟨.duty, "Each side of the rope ring", .yes, .no, "be held rigid by two pieces of strong cloth equally spaced each side", [], (.fact "be held rigid by two pieces of strong cloth equally spaced each side"), .review, 259923⟩,
  -- The tightening cloths shall not slip when the ropes are moved.
  ⟨.ban, "The tightening cloths", (.fact "when the ropes are moved"), .no, "slip", [], (.fact "slip"), .review, 259924⟩,
  -- (f) There shall be at least two sets of steps to the ring: one set of steps at each of the red and blue corners provided for the competitors and their seconds.
  ⟨.duty, "There", .yes, .no, "be at least two sets of steps to the ring: one set of steps at each of the red and blue corners provided for the competitors and their seconds", [], (.fact "be at least two sets of steps to the ring: one set of steps at each of the red and blue corners provided for the competitors and their seconds"), .review, 259925⟩
]
def art14620 : Article := ⟨14620,"523 CMR 23.02",art14620p0⟩

-- 523 CMR 23.03 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14621p0 : Array Rule := #[
  -- There shall be amateur and professional classifications of Southeast Asian Kickboxing participants.
  ⟨.duty, "There", .yes, .no, "be amateur and professional classifications of Southeast Asian Kickboxing participants", [], (.fact "be amateur and professional classifications of Southeast Asian Kickboxing participants"), .review, 259926⟩,
  -- No individual shall be eligible to compete as a professional until he or she has competed as an amateur and is adequately experienced.
  ⟨.ban, "individual", .yes, .no, "be eligible to compete as a professional until he or she has competed as an amateur and is adequately experienced", [], (.fact "be eligible to compete as a professional until he or she has competed as an amateur and is adequately experienced"), .review, 259927⟩,
  -- Any combatant who has been classified as a professional athlete in any other pugilistic sport by any official sanctioning body shall be prohibited from fighting as an amateur.
  ⟨.duty, "Any combatant", (.fact "who has been classified as a professional athlete in any other pugilistic sport by any official sanctioning body"), .no, "be prohibited from fighting as an amateur", [], (.fact "be prohibited from fighting as an amateur"), .review, 259928⟩
]
def art14621 : Article := ⟨14621,"523 CMR 23.03",art14621p0⟩

-- 523 CMR 23.04 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14622p0 : Array Rule := #[
  -- In all Southeast Asian Kickboxing contests the number and duration of rounds must conform to the following criteria unless granted a waiver or dispensation by the State Athletic Commission:
  ⟨.duty, "In all Southeast Asian Kickboxing contests the number and duration of rounds", .yes, (.fact "unless granted a waiver or dispensation by the State Athletic Commission"), "conform to the following criteria", [], (.fact "conform to the following criteria"), .review, 259929⟩,
  -- (1) Amateur. Rounds of two minutes in duration.
  ⟨.statement, "", .yes, .no, "(1) Amateur. Rounds of two minutes in duration.", [], (.fact "(1) Amateur. Rounds of two minutes in duration."), .nonoperative, 259930⟩,
  -- (2) Professional. Rounds of three minutes in duration.
  ⟨.statement, "", .yes, .no, "(2) Professional. Rounds of three minutes in duration.", [], (.fact "(2) Professional. Rounds of three minutes in duration."), .nonoperative, 259931⟩,
  -- (3) Non-title Bouts. Depending upon the discipline, bouts shall consist of three or five rounds of the appropriate duration with a one minute rest period between rounds.
  ⟨.construction, "Non-title Bouts. Depending bouts", (.fact "upon the discipline"), .no, "consist of three or five rounds of the appropriate duration with a one minute rest period between rounds", [], (.fact "consist of three or five rounds of the appropriate duration with a one minute rest period between rounds"), .review, 259932⟩,
  -- Amateur bouts shall be three rounds.
  ⟨.duty, "Amateur bouts", .yes, .no, "be three rounds", [], (.fact "be three rounds"), .review, 259933⟩,
  -- (4) Title Bouts. (a) Amateur. Bouts shall consist of five rounds of the appropriate duration with a one minute rest period between rounds.
  ⟨.construction, "Title Bouts. (a) Amateur. Bouts", .yes, .no, "consist of five rounds of the appropriate duration with a one minute rest period between rounds", [], (.fact "consist of five rounds of the appropriate duration with a one minute rest period between rounds"), .review, 259934⟩,
  -- (b) Professional. Bouts shall consist of five rounds of the appropriate durations with a one minute rest period between rounds.
  ⟨.construction, "Professional. Bouts", .yes, .no, "consist of five rounds of the appropriate durations with a one minute rest period between rounds", [], (.fact "consist of five rounds of the appropriate durations with a one minute rest period between rounds"), .review, 259935⟩,
  -- (5) Considerations. (a) The three knockdowns rule could be in effect for knockdowns caused by strikes to the head.
  ⟨.statement, "", .yes, .no, "(5) Considerations. (a) The three knockdowns rule could be in effect for knockdowns caused by strikes to the head.", [], (.fact "(5) Considerations. (a) The three knockdowns rule could be in effect for knockdowns caused by strikes to the head."), .nonoperative, 259936⟩,
  -- (b) A combatant cannot be saved by the bell in any round, including the final round.
  ⟨.ban, "A combatant", .yes, .no, "be saved by the bell in any round, including the final round", [], (.fact "be saved by the bell in any round, including the final round"), .review, 259937⟩,
  -- (c) The standard eight count shall be utilized.
  ⟨.duty, "The standard eight count", .yes, .no, "be utilized", [], (.fact "be utilized"), .review, 259938⟩
]
def art14622 : Article := ⟨14622,"523 CMR 23.04",art14622p0⟩

-- 523 CMR 23.05 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14623p0 : Array Rule := #[
  -- (1) Southeast Asian Kickboxing Combatants shall be classified as follows:
  ⟨.duty, "Southeast Asian Kickboxing Combatants", .yes, .no, "be classified as follows", [], (.fact "be classified as follows"), .review, 259939⟩,
  -- (a) Atom weight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
  ⟨.statement, "", .yes, .no, "(a) Atom weight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .", [], (.fact "(a) Atom weight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."), .nonoperative, 259940⟩,
  -- 95 to 105 lbs (b) Straw weight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
  ⟨.statement, "", .yes, .no, "95 to 105 lbs (b) Straw weight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .", [], (.fact "95 to 105 lbs (b) Straw weight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."), .nonoperative, 259941⟩,
  -- 105.1 to 115 lbs (c) Flyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
  ⟨.statement, "", .yes, .no, "105.1 to 115 lbs (c) Flyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .", [], (.fact "105.1 to 115 lbs (c) Flyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."), .nonoperative, 259942⟩,
  -- 115.1 to 125 lbs (d) Bantamweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
  ⟨.statement, "", .yes, .no, "115.1 to 125 lbs (d) Bantamweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .", [], (.fact "115.1 to 125 lbs (d) Bantamweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."), .nonoperative, 259943⟩,
  -- 125.1 to 130 lbs (e) Light Featherweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
  ⟨.statement, "", .yes, .no, "125.1 to 130 lbs (e) Light Featherweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .", [], (.fact "125.1 to 130 lbs (e) Light Featherweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."), .nonoperative, 259944⟩,
  -- 130.1 to 135 lbs (f) Featherweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
  ⟨.statement, "", .yes, .no, "130.1 to 135 lbs (f) Featherweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .", [], (.fact "130.1 to 135 lbs (f) Featherweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."), .nonoperative, 259945⟩,
  -- 135.1 to 140 lbs (g) Super Lightweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
  ⟨.statement, "", .yes, .no, "135.1 to 140 lbs (g) Super Lightweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .", [], (.fact "135.1 to 140 lbs (g) Super Lightweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."), .nonoperative, 259946⟩,
  -- 140.1 to 145 lbs (h) Lightweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
  ⟨.statement, "", .yes, .no, "140.1 to 145 lbs (h) Lightweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .", [], (.fact "140.1 to 145 lbs (h) Lightweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."), .nonoperative, 259947⟩,
  -- 145.1 to 150 lbs (i) Light Welterweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
  ⟨.statement, "", .yes, .no, "145.1 to 150 lbs (i) Light Welterweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .", [], (.fact "145.1 to 150 lbs (i) Light Welterweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."), .nonoperative, 259948⟩,
  -- 150.1 to 155 lbs (j) Welterweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
  ⟨.statement, "", .yes, .no, "150.1 to 155 lbs (j) Welterweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .", [], (.fact "150.1 to 155 lbs (j) Welterweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."), .nonoperative, 259949⟩,
  -- 155.1 to 160 lbs (k) Light Middleweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
  ⟨.statement, "", .yes, .no, "155.1 to 160 lbs (k) Light Middleweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .", [], (.fact "155.1 to 160 lbs (k) Light Middleweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."), .nonoperative, 259950⟩,
  -- 160.1 to 170 lbs (l) Middleweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
  ⟨.statement, "", .yes, .no, "160.1 to 170 lbs (l) Middleweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .", [], (.fact "160.1 to 170 lbs (l) Middleweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."), .nonoperative, 259951⟩,
  -- 170.1 to 185 lbs (m) Light Heavyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
  ⟨.statement, "", .yes, .no, "170.1 to 185 lbs (m) Light Heavyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .", [], (.fact "170.1 to 185 lbs (m) Light Heavyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."), .nonoperative, 259952⟩,
  -- 185.1 to 205 lbs (n) Heavyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .
  ⟨.statement, "", .yes, .no, "185.1 to 205 lbs (n) Heavyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . .", [], (.fact "185.1 to 205 lbs (n) Heavyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ."), .nonoperative, 259953⟩,
  -- 205.1 to 235 lbs (o) Super Heavyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 235 lbs
  ⟨.statement, "", .yes, .no, "205.1 to 235 lbs (o) Super Heavyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 235 lbs", [], (.fact "205.1 to 235 lbs (o) Super Heavyweight . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . over 235 lbs"), .nonoperative, 259954⟩,
  -- (2) Combatants shall be given a one pound allowance except for title fights where no allowance is given.
  ⟨.duty, "Combatants", .yes, (.fact "except for title fights where no allowance is given"), "be given a one pound allowance", [], (.fact "be given a one pound allowance"), .review, 259955⟩,
  -- (3) After the weigh in of an unarmed combatant competing in any Southeast Asian Kickboxing match, weight loss in excess of two pounds is not permitted.
  ⟨.ban, "weight loss in excess of two pounds", (.fact "After the weigh in of an unarmed combatant competing in any Southeast Asian Kickboxing match"), .no, "(3) After the weigh in of an unarmed combatant competing in any Southeast Asian Kickboxing match, weight loss in excess of two pounds is not permitted.", [⟨"in excess of two pounds",.gt,2,1,"pound"⟩], (.fact "(3) After the weigh in of an unarmed combatant competing in any Southeast Asian Kickboxing match, weight loss in excess of two pounds is not permitted."), .review, 259956⟩,
  -- The weight loss may not occur later than one hour after the initial weigh-in of the combatant.
  ⟨.ban, "The weight loss", .yes, .no, "occur later than one hour after the initial weigh-in of the combatant", [], (.fact "occur later than one hour after the initial weigh-in of the combatant"), .draft, 259957⟩
]
def art14623 : Article := ⟨14623,"523 CMR 23.05",art14623p0⟩

-- 523 CMR 23.06 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14624p0 : Array Rule := #[
  -- (1) In all weight classes, the bandages on each contestant's hand shall be restricted to soft gauze cloth not more than 15 yards in length and two inches in width, held in place by not more than ten feet of surgeon's tape, two inches in width, for each hand.
  ⟨.duty, "In all weight classes, the bandages on each contestant's hand", .yes, .no, "be restricted to soft gauze cloth not more than 15 yards in length and two inches in width, held in place by not more than ten feet of surgeon's tape, two inches in width, for each hand", [⟨"not more than ten feet",.le,10,1,"feet"⟩], (.fact "be restricted to soft gauze cloth not more than 15 yards in length and two inches in width, held in place by not more than ten feet of surgeon's tape, two inches in width, for each hand"), .review, 259958⟩,
  -- Surgeon's adhesive tape may be placed directly on each hand for protection near the wrist.
  ⟨.permission, "Surgeon's adhesive tape", .yes, .no, "be placed directly on each hand for protection near the wrist", [], (.fact "be placed directly on each hand for protection near the wrist"), .review, 259959⟩,
  -- The tape may cross the back of the hand twice and extend to within one inch of the knuckles when the hand is clenched to make a fist.
  ⟨.permission, "The tape", (.fact "when the hand is clenched to make a fist"), .no, "cross the back of the hand twice and extend to within one inch of the knuckles", [], (.fact "cross the back of the hand twice and extend to within one inch of the knuckles"), .review, 259960⟩,
  -- Tape may be placed between the knuckles to secure the wrap but must not cover the striking surface.
  ⟨.permission, "Tape", .yes, .no, "be placed between the knuckles to secure the wrap but must not cover the striking surface", [], (.fact "be placed between the knuckles to secure the wrap but must not cover the striking surface"), .review, 259961⟩,
  -- The bandages shall be evenly distributed across the hand.
  ⟨.duty, "The bandages", .yes, .no, "be evenly distributed across the hand", [], (.fact "be evenly distributed across the hand"), .review, 259962⟩,
  -- The bandages may be secured by one winding of lightplast (flextape) bandage with the same restriction of a one-inch gap from the knuckles of a clenched fist.
  ⟨.permission, "The bandages", .yes, .no, "be secured by one winding of lightplast (flextape) bandage with the same restriction of a one-inch gap from the knuckles of a clenched fist", [], (.fact "be secured by one winding of lightplast (flextape) bandage with the same restriction of a one-inch gap from the knuckles of a clenched fist"), .review, 259963⟩,
  -- (2) Bandages and tape for professional competitors shall be placed on the contestant's hands in the dressing room in the presence of a representative of the Commission.
  ⟨.duty, "Bandages and tape for professional competitors", .yes, .no, "be placed on the contestant's hands in the dressing room in the presence of a representative of the Commission", [], (.fact "be placed on the contestant's hands in the dressing room in the presence of a representative of the Commission"), .review, 259964⟩,
  -- At the completion of the hand wrap, each shall be marked by a Deputy Commissioner indicating that it has been performed in accordance with 523 CMR 23.06(1).
  ⟨.duty, "At the completion of the hand wrap, each", .yes, .no, "be marked by a Deputy Commissioner indicating that it has been performed in accordance with 523 CMR 23.06(1)", [], (.fact "be marked by a Deputy Commissioner indicating that it has been performed in accordance with 523 CMR 23.06(1)"), .review, 259965⟩,
  -- Amateur wraps toned not be affixed in the presence of a representative of the Commission but shall be approved after application.
  ⟨.duty, "Amateur wraps toned not be affixed in the presence of a representative of the Commission but", .yes, .no, "be approved after application", [], (.fact "be approved after application"), .review, 259966⟩,
  -- (3) Each combatant shall be required to wrap their hands in accordance with 523 CMR 23.06.
  ⟨.duty, "Each combatant", .yes, .no, "be required to wrap their hands in accordance with 523 CMR 23.06", [], (.fact "be required to wrap their hands in accordance with 523 CMR 23.06"), .review, 259967⟩,
  -- (4) Under no circumstances are gloves to be placed on the hands of a contestant until the approval of the Commission or its representative is received.
  ⟨.statement, "", .yes, .no, "(4) Under no circumstances are gloves to be placed on the hands of a contestant until the approval of the Commission or its representative is received.", [], (.fact "(4) Under no circumstances are gloves to be placed on the hands of a contestant until the approval of the Commission or its representative is received."), .nonoperative, 259968⟩
]
def art14624 : Article := ⟨14624,"523 CMR 23.06",art14624p0⟩

-- 523 CMR 23.07 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14625p0 : Array Rule := #[
  -- (1) All contestants are required to wear a mouthpiece during competition.
  ⟨.duty, "All contestants", .yes, .no, "wear a mouthpiece during competition", [], (.fact "wear a mouthpiece during competition"), .draft, 259969⟩,
  -- The mouthpiece shall be subject to examination and approval by a Commission representative or referee.
  ⟨.status, "The mouthpiece", (.fact "subject to examination and approval by a Commission representative or referee"), .no, "shall be", [], (.fact "shall be"), .review, 259970⟩,
  -- (2) No round may begin without a mouthpiece in place.
  ⟨.ban, "round", .yes, .no, "begin without a mouthpiece in place", [], (.fact "begin without a mouthpiece in place"), .review, 259971⟩,
  -- (3) If a mouthpiece is involuntarily dislodged during competition, the referee shall call time, clean the mouthpiece and reinsert the mouthpiece at the first opportune moment without interfering with the immediate action.
  ⟨.duty, "the referee", (.fact "If a mouthpiece is involuntarily dislodged during competition"), .no, "call time, clean the mouthpiece and reinsert the mouthpiece at the first opportune moment without interfering with the immediate action", [], (.fact "call time, clean the mouthpiece and reinsert the mouthpiece at the first opportune moment without interfering with the immediate action"), .review, 259972⟩
]
def art14625 : Article := ⟨14625,"523 CMR 23.07",art14625p0⟩

-- 523 CMR 23.08 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14626p0 : Array Rule := #[
  -- (1) Male Southeast Asian Kickboxing combatants shall wear a groin protector of their own selection.
  ⟨.duty, "Male Southeast Asian Kickboxing combatants", .yes, .no, "wear a groin protector of their own selection", [], (.fact "wear a groin protector of their own selection"), .draft, 259973⟩,
  -- (2) Female combatants shall wear approved anatomically correct groin protectors.
  ⟨.duty, "Female combatants", .yes, .no, "wear approved anatomically correct groin protectors", [], (.fact "wear approved anatomically correct groin protectors"), .draft, 259974⟩,
  -- (3) Female combatants may wear a chest protector during competition.
  ⟨.permission, "Female combatants", .yes, .no, "wear a chest protector during competition", [], (.fact "wear a chest protector during competition"), .draft, 259975⟩,
  -- The chest protector shall be subject to approval of the Commission.
  ⟨.status, "The chest protector", (.fact "subject to approval of the Commission"), .no, "shall be", [], (.fact "shall be"), .review, 259976⟩,
  -- (4) Amateur combatants shall wear shin guards and elbow pads approved by the Commission.
  ⟨.duty, "Amateur combatants", .yes, .no, "wear shin guards and elbow pads approved by the Commission", [], (.fact "wear shin guards and elbow pads approved by the Commission"), .review, 259977⟩,
  -- (5) The promoter shall provide the shin guards and elbow pads.
  ⟨.duty, "The promoter", .yes, .no, "provide the shin guards and elbow pads", [], (.fact "provide the shin guards and elbow pads"), .review, 259978⟩,
  -- (6) All protective equipment is subject to the inspection and approval by the Commission or its representative.
  ⟨.scope, "All protective equipment", .yes, .no, "the inspection and approval by the Commission or its representative", [], (.fact "the inspection and approval by the Commission or its representative"), .review, 259979⟩
]
def art14626 : Article := ⟨14626,"523 CMR 23.08",art14626p0⟩

-- 523 CMR 23.09 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14627p0 : Array Rule := #[
  -- The promoter shall provide gloves for the combatants in accordance with 523 CMR 12.05: Requirements for Gloves.
  ⟨.duty, "The promoter", .yes, .no, "provide gloves for the combatants in accordance with 523 CMR 12.05: Requirements for Gloves", [], (.fact "provide gloves for the combatants in accordance with 523 CMR 12.05: Requirements for Gloves"), .review, 259980⟩,
  -- Combatants competing against one another shall wear the same size gloves.
  ⟨.duty, "Combatants competing against one another", .yes, .no, "wear the same size gloves", [], (.fact "wear the same size gloves"), .draft, 259981⟩,
  -- Amateurs shall wear no less than 12 ounce gloves, and Super Heavyweights shall wear no less than fourteen ounce gloves.
  ⟨.duty, "Amateurs", .yes, .no, "wear no less than 12 ounce gloves, and Super Heavyweights shall wear no less than fourteen ounce gloves", [], (.fact "wear no less than 12 ounce gloves, and Super Heavyweights shall wear no less than fourteen ounce gloves"), .review, 259982⟩
]
def art14627 : Article := ⟨14627,"523 CMR 23.09",art14627p0⟩

-- 523 CMR 23.10 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14628p0 : Array Rule := #[
  -- (1) All combatants shall wear Southeast Asian boxing style shorts without pockets.
  ⟨.duty, "All combatants", .yes, .no, "wear Southeast Asian boxing style shorts without pockets", [], (.fact "wear Southeast Asian boxing style shorts without pockets"), .review, 259983⟩,
  -- (2) Contestants may wear traditional armbands secured around the biceps.
  ⟨.permission, "Contestants", .yes, .no, "wear traditional armbands secured around the biceps", [], (.fact "wear traditional armbands secured around the biceps"), .draft, 259984⟩,
  -- No metal or abrasive material may be contained.
  ⟨.ban, "metal or abrasive material", .yes, .no, "be contained", [], (.fact "be contained"), .review, 259985⟩,
  -- (3) Gis or shirts are prohibited during competition for males.
  ⟨.ban, "Gis or shirts", .yes, .no, "during competition for males", [], (.fact "during competition for males"), .review, 259986⟩,
  -- Females may wear an armless shirt.
  ⟨.permission, "Females", .yes, .no, "wear an armless shirt", [], (.fact "wear an armless shirt"), .draft, 259987⟩,
  -- The shirt shall be tucked into the shorts and may not be loose or in any way impede the combatant.
  ⟨.duty, "The shirt", .yes, .no, "be tucked into the shorts and may not be loose or in any way impede the combatant", [], (.fact "be tucked into the shorts and may not be loose or in any way impede the combatant"), .review, 259988⟩,
  -- (4) Shoes are prohibited during competition.
  ⟨.ban, "Shoes", .yes, .no, "during competition", [], (.fact "during competition"), .review, 259989⟩,
  -- Combatants shall compete barefoot.
  ⟨.duty, "Combatants", .yes, .no, "compete barefoot", [], (.fact "compete barefoot"), .draft, 259990⟩,
  -- (5) Elastic support anklets may be worn.
  ⟨.permission, "Elastic support anklets", .yes, .no, "be worn", [], (.fact "be worn"), .review, 259991⟩,
  -- (6) Elastic or neoprene style knee supports may be worn with approval of the Commission, and may not contain any hard or solid material.
  ⟨.permission, "Elastic or neoprene style knee supports", .yes, .no, "be worn with approval of the Commission, and may not contain any hard or solid material", [], (.fact "be worn with approval of the Commission, and may not contain any hard or solid material"), .review, 259992⟩
]
def art14628 : Article := ⟨14628,"523 CMR 23.10",art14628p0⟩

-- 523 CMR 23.11 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14629p0 : Array Rule := #[
  -- Prior to the start of the first round, a combatant may perform traditional pre fight rituals, limited to one minute.
  ⟨.permission, "Prior to the start of the first round, a combatant", .yes, .no, "perform traditional pre fight rituals, limited to one minute", [], (.fact "perform traditional pre fight rituals, limited to one minute"), .draft, 259993⟩,
  -- There shall be a five minute time limit on traditional pre fight rituals prior to championship fights.
  ⟨.construction, "There", .yes, .no, "be a five minute time limit on traditional pre fight rituals prior to championship fights", [], (.fact "be a five minute time limit on traditional pre fight rituals prior to championship fights"), .review, 259994⟩,
  -- A combatant who interferes in any way with his or her opponent as they perform their own ritual will be disqualified and the match awarded to the opponent.
  ⟨.procedure, "A combatant", (.fact "who interferes in any way with his or her opponent as they perform their own ritual"), .no, "be disqualified and the match awarded to the opponent", [], (.fact "be disqualified and the match awarded to the opponent"), .review, 259995⟩
]
def art14629 : Article := ⟨14629,"523 CMR 23.11",art14629p0⟩

-- 523 CMR 23.12 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14630p0 : Array Rule := #[
  -- The application of limited petroleum jelly to the face at ringside is permissible.
  ⟨.statement, "", .yes, .no, "The application of limited petroleum jelly to the face at ringside is permissible.", [], (.fact "The application of limited petroleum jelly to the face at ringside is permissible."), .nonoperative, 259996⟩,
  -- The application of Thai liniment (NammanMuay) to the combatant's body is also permissible.
  ⟨.statement, "", .yes, .no, "The application of Thai liniment (NammanMuay) to the combatant's body is also permissible.", [], (.fact "The application of Thai liniment (NammanMuay) to the combatant's body is also permissible."), .nonoperative, 259997⟩,
  -- NammanMuay shall not be confused with other conventional and readily available oils, greases, ointments, balms or butters with brand names.
  ⟨.ban, "NammanMuay", .yes, .no, "be confused with other conventional and readily available oils, greases, ointments, balms or butters with brand names", [], (.fact "be confused with other conventional and readily available oils, greases, ointments, balms or butters with brand names"), .review, 259998⟩
]
def art14630 : Article := ⟨14630,"523 CMR 23.12",art14630p0⟩

-- 523 CMR 23.13 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14631p0 : Array Rule := #[
  -- The referee is the sole arbiter of a bout and the only individual authorized to enter the fighting area at any time during competition and authorized to stop a contest.
  ⟨.statement, "", .yes, .no, "The referee is the sole arbiter of a bout and the only individual authorized to enter the fighting area at any time during competition and authorized to stop a contest.", [], (.fact "The referee is the sole arbiter of a bout and the only individual authorized to enter the fighting area at any time during competition and authorized to stop a contest."), .nonoperative, 259999⟩,
  -- A ringside physician may enter the ring at any time between rounds of a contest or when summoned by the referee.
  ⟨.permission, "A ringside physician", (.fact "when summoned by the referee"), .no, "enter the ring at any time between rounds of a contest or", [], (.fact "enter the ring at any time between rounds of a contest or"), .review, 260000⟩
]
def art14631 : Article := ⟨14631,"523 CMR 23.13",art14631p0⟩

-- 523 CMR 23.14 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14632p0 : Array Rule := #[
  -- The referee shall stop a contest or exhibition at any stage if the referee determines that both unarmed combatants are in such a condition that continuation of the fight would subject them both to serious injury.
  ⟨.duty, "The referee", (.fact "if the referee determines that both unarmed combatants are in such a condition that continuation of the fight would subject them both to serious injury"), .no, "stop a contest or exhibition at any stage", [], (.fact "stop a contest or exhibition at any stage"), .review, 260001⟩,
  -- If a contest or exhibition is stopped pursuant to 523 CMR 23.14, the decision shall be deemed a technical draw.
  ⟨.construction, "the decision", (.fact "If a contest or exhibition is stopped pursuant to 523 CMR 23.14"), .no, "shall be deemed a technical draw", [], (.fact "shall be deemed a technical draw"), .review, 260002⟩
]
def art14632 : Article := ⟨14632,"523 CMR 23.14",art14632p0⟩

-- 523 CMR 23.15 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14633p0 : Array Rule := #[
  -- Ceiling to floor or 12 to six elbow strikes are prohibited.
  ⟨.ban, "Ceiling to floor or 12 to six elbow strikes", .yes, .no, "Ceiling to floor or 12 to six elbow strikes are prohibited.", [], (.fact "Ceiling to floor or 12 to six elbow strikes are prohibited."), .review, 260003⟩
]
def art14633 : Article := ⟨14633,"523 CMR 23.15",art14633p0⟩

-- 523 CMR 23.16 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14634p0 : Array Rule := #[
  -- All of the following legal techniques are to be read in harmony with, and are subject to, the rules governing illegal techniques/fouls in professional contests set forth in 523 CMR 23.17.
  ⟨.scope, "All of the following legal techniques are to be read in harmony with, and", .yes, .no, "the rules governing illegal techniques/fouls in professional contests set forth in 523 CMR 23.17", [], (.fact "the rules governing illegal techniques/fouls in professional contests set forth in 523 CMR 23.17"), .review, 260004⟩,
  -- All of the following techniques are legal:
  ⟨.statement, "", .yes, .no, "All of the following techniques are legal:", [], (.fact "All of the following techniques are legal:"), .nonoperative, 260005⟩,
  -- (a) All kicks to legal targets; (b) Knee strikes to legal targets;
  ⟨.statement, "", .yes, .no, "(a) All kicks to legal targets; (b) Knee strikes to legal targets;", [], (.fact "(a) All kicks to legal targets; (b) Knee strikes to legal targets;"), .nonoperative, 260006⟩,
  -- (c) Elbow strikes to legal targets;
  ⟨.statement, "", .yes, .no, "(c) Elbow strikes to legal targets;", [], (.fact "(c) Elbow strikes to legal targets;"), .nonoperative, 260007⟩,
  -- (d) Strikes with all padded/gloved surfaces of the fists;
  ⟨.statement, "", .yes, .no, "(d) Strikes with all padded/gloved surfaces of the fists;", [], (.fact "(d) Strikes with all padded/gloved surfaces of the fists;"), .nonoperative, 260008⟩,
  -- (e) Spinning and jumping techniques;
  ⟨.statement, "", .yes, .no, "(e) Spinning and jumping techniques;", [], (.fact "(e) Spinning and jumping techniques;"), .nonoperative, 260009⟩,
  -- (f) Neck wrestling to unbalance and show control;
  ⟨.statement, "", .yes, .no, "(f) Neck wrestling to unbalance and show control;", [], (.fact "(f) Neck wrestling to unbalance and show control;"), .nonoperative, 260010⟩,
  -- (g) Catching kicks; (h) Clinching to strike or unbalance;
  ⟨.statement, "", .yes, .no, "(g) Catching kicks; (h) Clinching to strike or unbalance;", [], (.fact "(g) Catching kicks; (h) Clinching to strike or unbalance;"), .nonoperative, 260011⟩,
  -- (i) Sweeping the leg of an opponent using the front of the leg as defined by malleolus to malleolus through the front of side of the leg;
  ⟨.statement, "", .yes, .no, "(i) Sweeping the leg of an opponent using the front of the leg as defined by malleolus to malleolus through the front of side of the leg;", [], (.fact "(i) Sweeping the leg of an opponent using the front of the leg as defined by malleolus to malleolus through the front of side of the leg;"), .nonoperative, 260012⟩,
  -- (j) Sweeping the leg of an opponent using the knee;
  ⟨.statement, "", .yes, .no, "(j) Sweeping the leg of an opponent using the knee;", [], (.fact "(j) Sweeping the leg of an opponent using the knee;"), .nonoperative, 260013⟩,
  -- (k) A legal strike of the opponent's leg in a manner which causes him or her to fall;
  ⟨.statement, "", .yes, .no, "(k) A legal strike of the opponent's leg in a manner which causes him or her to fall;", [], (.fact "(k) A legal strike of the opponent's leg in a manner which causes him or her to fall;"), .nonoperative, 260014⟩,
  -- (l) Twisting of an opponent over a planted leg;
  ⟨.statement, "", .yes, .no, "(l) Twisting of an opponent over a planted leg;", [], (.fact "(l) Twisting of an opponent over a planted leg;"), .nonoperative, 260015⟩,
  -- (m) Pushing an opponent in a manner to unbalance him or her.
  ⟨.statement, "", .yes, .no, "(m) Pushing an opponent in a manner to unbalance him or her.", [], (.fact "(m) Pushing an opponent in a manner to unbalance him or her."), .nonoperative, 260016⟩
]
def art14634 : Article := ⟨14634,"523 CMR 23.16",art14634p0⟩

-- 523 CMR 23.17 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14635p0 : Array Rule := #[
  -- All of the following illegal techniques/fouls are to be read in harmony with, and are subject to, the rules governing legal techniques in professional contests set forth in 523 CMR 23.16.
  ⟨.scope, "All of the following illegal techniques/fouls are to be read in harmony with, and", .yes, .no, "the rules governing legal techniques in professional contests set forth in 523 CMR 23.16", [], (.fact "the rules governing legal techniques in professional contests set forth in 523 CMR 23.16"), .review, 260017⟩,
  -- All of the following techniques are prohibited:
  ⟨.ban, "All of the following techniques", .yes, .no, "All of the following techniques are prohibited:", [], (.fact "All of the following techniques are prohibited:"), .review, 260018⟩,
  -- (a) Butting with the head; (b) Eye gouging of any kind;
  ⟨.statement, "", .yes, .no, "(a) Butting with the head; (b) Eye gouging of any kind;", [], (.fact "(a) Butting with the head; (b) Eye gouging of any kind;"), .nonoperative, 260019⟩,
  -- (c) Biting or spitting at an opponent;
  ⟨.statement, "", .yes, .no, "(c) Biting or spitting at an opponent;", [], (.fact "(c) Biting or spitting at an opponent;"), .nonoperative, 260020⟩,
  -- (d) Groin attacks or strikes of any kind;
  ⟨.statement, "", .yes, .no, "(d) Groin attacks or strikes of any kind;", [], (.fact "(d) Groin attacks or strikes of any kind;"), .nonoperative, 260021⟩,
  -- (e) Downward pointing elbow strikes to the head;
  ⟨.statement, "", .yes, .no, "(e) Downward pointing elbow strikes to the head;", [], (.fact "(e) Downward pointing elbow strikes to the head;"), .nonoperative, 260022⟩,
  -- (f) Strikes to the spine; (g) Throat strikes of any kind;
  ⟨.statement, "", .yes, .no, "(f) Strikes to the spine; (g) Throat strikes of any kind;", [], (.fact "(f) Strikes to the spine; (g) Throat strikes of any kind;"), .nonoperative, 260023⟩,
  -- (h) Kicking a grounded combatant/striking an opponent who has fallen;
  ⟨.statement, "", .yes, .no, "(h) Kicking a grounded combatant/striking an opponent who has fallen;", [], (.fact "(h) Kicking a grounded combatant/striking an opponent who has fallen;"), .nonoperative, 260024⟩,
  -- (i) Kneeing a grounded combatant;
  ⟨.statement, "", .yes, .no, "(i) Kneeing a grounded combatant;", [], (.fact "(i) Kneeing a grounded combatant;"), .nonoperative, 260025⟩,
  -- (j) Stomping of a grounded combatant or stomping the foot of a standing opponent;
  ⟨.statement, "", .yes, .no, "(j) Stomping of a grounded combatant or stomping the foot of a standing opponent;", [], (.fact "(j) Stomping of a grounded combatant or stomping the foot of a standing opponent;"), .nonoperative, 260026⟩,
  -- (k) Use of illegal techniques to throw an opponent;
  ⟨.statement, "", .yes, .no, "(k) Use of illegal techniques to throw an opponent;", [], (.fact "(k) Use of illegal techniques to throw an opponent;"), .nonoperative, 260027⟩,
  -- (l) Circular neck twisting; (m) Striking the back of the head;
  ⟨.statement, "", .yes, .no, "(l) Circular neck twisting; (m) Striking the back of the head;", [], (.fact "(l) Circular neck twisting; (m) Striking the back of the head;"), .nonoperative, 260028⟩,
  -- (n) Directly attacking the knee joint;
  ⟨.statement, "", .yes, .no, "(n) Directly attacking the knee joint;", [], (.fact "(n) Directly attacking the knee joint;"), .nonoperative, 260029⟩,
  -- (o) Any joint attack including neck locks;
  ⟨.statement, "", .yes, .no, "(o) Any joint attack including neck locks;", [], (.fact "(o) Any joint attack including neck locks;"), .nonoperative, 260030⟩,
  -- (p) Striking after the bell/signal has sounded;
  ⟨.statement, "", .yes, .no, "(p) Striking after the bell/signal has sounded;", [], (.fact "(p) Striking after the bell/signal has sounded;"), .nonoperative, 260031⟩,
  -- (q) Striking after break has been called;
  ⟨.statement, "", .yes, .no, "(q) Striking after break has been called;", [], (.fact "(q) Striking after break has been called;"), .nonoperative, 260032⟩,
  -- (r) Rubbing open lacerations; (s) Any throw utilizing the hip to propel the opponent;
  ⟨.statement, "", .yes, .no, "(r) Rubbing open lacerations; (s) Any throw utilizing the hip to propel the opponent;", [], (.fact "(r) Rubbing open lacerations; (s) Any throw utilizing the hip to propel the opponent;"), .nonoperative, 260033⟩,
  -- (t) Any trip or sweep using the rear of the leg as defined by malleolus to malleolus through the heel;
  ⟨.statement, "", .yes, .no, "(t) Any trip or sweep using the rear of the leg as defined by malleolus to malleolus through the heel;", [], (.fact "(t) Any trip or sweep using the rear of the leg as defined by malleolus to malleolus through the heel;"), .nonoperative, 260034⟩,
  -- (u) Elevation of the opponent which causes both feet to leave the ground before executing a throw;
  ⟨.statement, "", .yes, .no, "(u) Elevation of the opponent which causes both feet to leave the ground before executing a throw;", [], (.fact "(u) Elevation of the opponent which causes both feet to leave the ground before executing a throw;"), .nonoperative, 260035⟩,
  -- (v) Any "back breaking" technique which causes pressure on the opponent's spine;
  ⟨.statement, "", .yes, .no, "(v) Any \"back breaking\" technique which causes pressure on the opponent's spine;", [], (.fact "(v) Any \"back breaking\" technique which causes pressure on the opponent's spine;"), .nonoperative, 260036⟩,
  -- (w) The use of abusive language in fighting area;
  ⟨.statement, "", .yes, .no, "(w) The use of abusive language in fighting area;", [], (.fact "(w) The use of abusive language in fighting area;"), .nonoperative, 260037⟩,
  -- (x) Any unsportsmanlike conduct that causes an injury to an opponent;
  ⟨.statement, "", .yes, .no, "(x) Any unsportsmanlike conduct that causes an injury to an opponent;", [], (.fact "(x) Any unsportsmanlike conduct that causes an injury to an opponent;"), .nonoperative, 260038⟩,
  -- (y) Attacking an opponent who is under the referee's care at the time;
  ⟨.statement, "", .yes, .no, "(y) Attacking an opponent who is under the referee's care at the time;", [], (.fact "(y) Attacking an opponent who is under the referee's care at the time;"), .nonoperative, 260039⟩,
  -- (z) Timidity (avoiding contact, or consistent dropping of mouthpiece, or faking an injury);
  ⟨.statement, "", .yes, .no, "(z) Timidity (avoiding contact, or consistent dropping of mouthpiece, or faking an injury);", [], (.fact "(z) Timidity (avoiding contact, or consistent dropping of mouthpiece, or faking an injury);"), .nonoperative, 260040⟩
]
def art14635p1 : Array Rule := #[
  -- (aa) Interference from a competitor's seconds;
  ⟨.statement, "", .yes, .no, "(aa) Interference from a competitor's seconds;", [], (.fact "(aa) Interference from a competitor's seconds;"), .nonoperative, 260041⟩,
  -- (bb) Holding on to the ropes or corner padding;
  ⟨.statement, "", .yes, .no, "(bb) Holding on to the ropes or corner padding;", [], (.fact "(bb) Holding on to the ropes or corner padding;"), .nonoperative, 260042⟩,
  -- (cc) Intentionally throwing or trying to force an opponent out of the fighting area;
  ⟨.statement, "", .yes, .no, "(cc) Intentionally throwing or trying to force an opponent out of the fighting area;", [], (.fact "(cc) Intentionally throwing or trying to force an opponent out of the fighting area;"), .nonoperative, 260043⟩,
  -- (dd) Flagrant disregard of the referee's instructions.
  ⟨.statement, "", .yes, .no, "(dd) Flagrant disregard of the referee's instructions.", [], (.fact "(dd) Flagrant disregard of the referee's instructions."), .nonoperative, 260044⟩
]
def art14635 : Article := ⟨14635,"523 CMR 23.17",(art14635p0 ++ art14635p1)⟩

-- 523 CMR 23.18 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14636p0 : Array Rule := #[
  -- All of the following legal techniques are to be read in harmony with, and are subject to, the rules governing illegal techniques/fouls in amateur contests set forth in 523 CMR 23.19.
  ⟨.scope, "All of the following legal techniques are to be read in harmony with, and", .yes, .no, "the rules governing illegal techniques/fouls in amateur contests set forth in 523 CMR 23.19", [], (.fact "the rules governing illegal techniques/fouls in amateur contests set forth in 523 CMR 23.19"), .review, 260045⟩,
  -- All of the following techniques are legal:
  ⟨.statement, "", .yes, .no, "All of the following techniques are legal:", [], (.fact "All of the following techniques are legal:"), .nonoperative, 260046⟩,
  -- (a) All kicks to legal targets; (b) Knee strikes to legal targets;
  ⟨.statement, "", .yes, .no, "(a) All kicks to legal targets; (b) Knee strikes to legal targets;", [], (.fact "(a) All kicks to legal targets; (b) Knee strikes to legal targets;"), .nonoperative, 260047⟩,
  -- (c) Strikes with all padded/gloved surfaces of the fists;
  ⟨.statement, "", .yes, .no, "(c) Strikes with all padded/gloved surfaces of the fists;", [], (.fact "(c) Strikes with all padded/gloved surfaces of the fists;"), .nonoperative, 260048⟩,
  -- (d) Spinning and jumping techniques;
  ⟨.statement, "", .yes, .no, "(d) Spinning and jumping techniques;", [], (.fact "(d) Spinning and jumping techniques;"), .nonoperative, 260049⟩,
  -- (e) Neck wrestling to unbalance and show control;
  ⟨.statement, "", .yes, .no, "(e) Neck wrestling to unbalance and show control;", [], (.fact "(e) Neck wrestling to unbalance and show control;"), .nonoperative, 260050⟩,
  -- (f) Catching kicks; (g) Clinching to strike or unbalance;
  ⟨.statement, "", .yes, .no, "(f) Catching kicks; (g) Clinching to strike or unbalance;", [], (.fact "(f) Catching kicks; (g) Clinching to strike or unbalance;"), .nonoperative, 260051⟩,
  -- (h) Sweeping the leg of an opponent using the front of the leg as defined by malleolus to malleolus through the front of side of the leg;
  ⟨.statement, "", .yes, .no, "(h) Sweeping the leg of an opponent using the front of the leg as defined by malleolus to malleolus through the front of side of the leg;", [], (.fact "(h) Sweeping the leg of an opponent using the front of the leg as defined by malleolus to malleolus through the front of side of the leg;"), .nonoperative, 260052⟩,
  -- (i) Sweeping the leg of an opponent using the knee;
  ⟨.statement, "", .yes, .no, "(i) Sweeping the leg of an opponent using the knee;", [], (.fact "(i) Sweeping the leg of an opponent using the knee;"), .nonoperative, 260053⟩,
  -- (j) A legal strike of the opponent's leg in a manner which causes him or her to fall;
  ⟨.statement, "", .yes, .no, "(j) A legal strike of the opponent's leg in a manner which causes him or her to fall;", [], (.fact "(j) A legal strike of the opponent's leg in a manner which causes him or her to fall;"), .nonoperative, 260054⟩,
  -- (k) Twisting of an opponent over a planted leg;
  ⟨.statement, "", .yes, .no, "(k) Twisting of an opponent over a planted leg;", [], (.fact "(k) Twisting of an opponent over a planted leg;"), .nonoperative, 260055⟩,
  -- (l) Pushing an opponent in a manner to unbalance him or her;
  ⟨.statement, "", .yes, .no, "(l) Pushing an opponent in a manner to unbalance him or her;", [], (.fact "(l) Pushing an opponent in a manner to unbalance him or her;"), .nonoperative, 260056⟩,
  -- (m) Elbow strikes with elbow pad to legal target.
  ⟨.statement, "", .yes, .no, "(m) Elbow strikes with elbow pad to legal target.", [], (.fact "(m) Elbow strikes with elbow pad to legal target."), .nonoperative, 260057⟩
]
def art14636 : Article := ⟨14636,"523 CMR 23.18",art14636p0⟩

-- 523 CMR 23.19 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14637p0 : Array Rule := #[
  -- All of the following illegal techniques/fouls are to be read in harmony with, and are subject to, the rules governing legal techniques in amateur contests set forth in 523 CMR 23.18.
  ⟨.scope, "All of the following illegal techniques/fouls are to be read in harmony with, and", .yes, .no, "the rules governing legal techniques in amateur contests set forth in 523 CMR 23.18", [], (.fact "the rules governing legal techniques in amateur contests set forth in 523 CMR 23.18"), .review, 260058⟩,
  -- All of the following techniques are prohibited:
  ⟨.ban, "All of the following techniques", .yes, .no, "All of the following techniques are prohibited:", [], (.fact "All of the following techniques are prohibited:"), .review, 260059⟩,
  -- (a) Butting with the head; (b) Eye gouging of any kind;
  ⟨.statement, "", .yes, .no, "(a) Butting with the head; (b) Eye gouging of any kind;", [], (.fact "(a) Butting with the head; (b) Eye gouging of any kind;"), .nonoperative, 260060⟩,
  -- (c) Biting or spitting at an opponent;
  ⟨.statement, "", .yes, .no, "(c) Biting or spitting at an opponent;", [], (.fact "(c) Biting or spitting at an opponent;"), .nonoperative, 260061⟩,
  -- (d) Elbowing including any part of the forearm;
  ⟨.statement, "", .yes, .no, "(d) Elbowing including any part of the forearm;", [], (.fact "(d) Elbowing including any part of the forearm;"), .nonoperative, 260062⟩,
  -- (e) Groin attacks or strikes of any kind;
  ⟨.statement, "", .yes, .no, "(e) Groin attacks or strikes of any kind;", [], (.fact "(e) Groin attacks or strikes of any kind;"), .nonoperative, 260063⟩,
  -- (f) Downward pointing elbow strikes to the head;
  ⟨.statement, "", .yes, .no, "(f) Downward pointing elbow strikes to the head;", [], (.fact "(f) Downward pointing elbow strikes to the head;"), .nonoperative, 260064⟩,
  -- (g) Strikes to the spine; (h) Throat strikes of any kind;
  ⟨.statement, "", .yes, .no, "(g) Strikes to the spine; (h) Throat strikes of any kind;", [], (.fact "(g) Strikes to the spine; (h) Throat strikes of any kind;"), .nonoperative, 260065⟩,
  -- (i) Kicking a grounded combatant/striking an opponent who has fallen;
  ⟨.statement, "", .yes, .no, "(i) Kicking a grounded combatant/striking an opponent who has fallen;", [], (.fact "(i) Kicking a grounded combatant/striking an opponent who has fallen;"), .nonoperative, 260066⟩,
  -- (j) Kneeing a grounded combatant;
  ⟨.statement, "", .yes, .no, "(j) Kneeing a grounded combatant;", [], (.fact "(j) Kneeing a grounded combatant;"), .nonoperative, 260067⟩,
  -- (k) Stomping of a grounded combatant or stomping the foot of a standing opponent;
  ⟨.statement, "", .yes, .no, "(k) Stomping of a grounded combatant or stomping the foot of a standing opponent;", [], (.fact "(k) Stomping of a grounded combatant or stomping the foot of a standing opponent;"), .nonoperative, 260068⟩,
  -- (l) Kneeing the head of an opponent;
  ⟨.statement, "", .yes, .no, "(l) Kneeing the head of an opponent;", [], (.fact "(l) Kneeing the head of an opponent;"), .nonoperative, 260069⟩,
  -- (m) Use of illegal techniques to throw an opponent;
  ⟨.statement, "", .yes, .no, "(m) Use of illegal techniques to throw an opponent;", [], (.fact "(m) Use of illegal techniques to throw an opponent;"), .nonoperative, 260070⟩,
  -- (n) Circular neck twisting; (o) Striking the back of the head;
  ⟨.statement, "", .yes, .no, "(n) Circular neck twisting; (o) Striking the back of the head;", [], (.fact "(n) Circular neck twisting; (o) Striking the back of the head;"), .nonoperative, 260071⟩,
  -- (p) Directly attacking the knee joint;
  ⟨.statement, "", .yes, .no, "(p) Directly attacking the knee joint;", [], (.fact "(p) Directly attacking the knee joint;"), .nonoperative, 260072⟩,
  -- (q) Any joint attack including neck locks;
  ⟨.statement, "", .yes, .no, "(q) Any joint attack including neck locks;", [], (.fact "(q) Any joint attack including neck locks;"), .nonoperative, 260073⟩,
  -- (r) Striking after the bell/signal has sounded;
  ⟨.statement, "", .yes, .no, "(r) Striking after the bell/signal has sounded;", [], (.fact "(r) Striking after the bell/signal has sounded;"), .nonoperative, 260074⟩,
  -- (s) Striking after break has been called;
  ⟨.statement, "", .yes, .no, "(s) Striking after break has been called;", [], (.fact "(s) Striking after break has been called;"), .nonoperative, 260075⟩,
  -- (t) Rubbing open lacerations; (u) Any throw utilizing the hip to propel the opponent;
  ⟨.statement, "", .yes, .no, "(t) Rubbing open lacerations; (u) Any throw utilizing the hip to propel the opponent;", [], (.fact "(t) Rubbing open lacerations; (u) Any throw utilizing the hip to propel the opponent;"), .nonoperative, 260076⟩,
  -- (v) Any trip or sweep using the rear of the leg as defined by malleolus to malleolus through the heel;
  ⟨.statement, "", .yes, .no, "(v) Any trip or sweep using the rear of the leg as defined by malleolus to malleolus through the heel;", [], (.fact "(v) Any trip or sweep using the rear of the leg as defined by malleolus to malleolus through the heel;"), .nonoperative, 260077⟩,
  -- (w) Elevation of the opponent which causes both feet to leave the ground before executing a throw;
  ⟨.statement, "", .yes, .no, "(w) Elevation of the opponent which causes both feet to leave the ground before executing a throw;", [], (.fact "(w) Elevation of the opponent which causes both feet to leave the ground before executing a throw;"), .nonoperative, 260078⟩,
  -- (x) Any "back breaking" technique which causes pressure on the opponent's spine;
  ⟨.statement, "", .yes, .no, "(x) Any \"back breaking\" technique which causes pressure on the opponent's spine;", [], (.fact "(x) Any \"back breaking\" technique which causes pressure on the opponent's spine;"), .nonoperative, 260079⟩,
  -- (y) The use of abusive language in fighting area;
  ⟨.statement, "", .yes, .no, "(y) The use of abusive language in fighting area;", [], (.fact "(y) The use of abusive language in fighting area;"), .nonoperative, 260080⟩,
  -- (z) Any unsportsmanlike conduct that causes an injury to an opponent;
  ⟨.statement, "", .yes, .no, "(z) Any unsportsmanlike conduct that causes an injury to an opponent;", [], (.fact "(z) Any unsportsmanlike conduct that causes an injury to an opponent;"), .nonoperative, 260081⟩
]
def art14637p1 : Array Rule := #[
  -- (aa) Attacking an opponent who is under the referee's care at the time;
  ⟨.statement, "", .yes, .no, "(aa) Attacking an opponent who is under the referee's care at the time;", [], (.fact "(aa) Attacking an opponent who is under the referee's care at the time;"), .nonoperative, 260082⟩,
  -- (bb) Timidity (avoiding contact, or consistent dropping of mouthpiece, or faking an injury);
  ⟨.statement, "", .yes, .no, "(bb) Timidity (avoiding contact, or consistent dropping of mouthpiece, or faking an injury);", [], (.fact "(bb) Timidity (avoiding contact, or consistent dropping of mouthpiece, or faking an injury);"), .nonoperative, 260083⟩,
  -- (cc) Interference from a competitor's seconds;
  ⟨.statement, "", .yes, .no, "(cc) Interference from a competitor's seconds;", [], (.fact "(cc) Interference from a competitor's seconds;"), .nonoperative, 260084⟩,
  -- (dd) Holding on to the ropes or corner padding;
  ⟨.statement, "", .yes, .no, "(dd) Holding on to the ropes or corner padding;", [], (.fact "(dd) Holding on to the ropes or corner padding;"), .nonoperative, 260085⟩,
  -- (ee) Intentionally throwing or trying to force an opponent out of the fighting area;
  ⟨.statement, "", .yes, .no, "(ee) Intentionally throwing or trying to force an opponent out of the fighting area;", [], (.fact "(ee) Intentionally throwing or trying to force an opponent out of the fighting area;"), .nonoperative, 260086⟩,
  -- (ff) Flagrant disregard of the referee's instructions.
  ⟨.statement, "", .yes, .no, "(ff) Flagrant disregard of the referee's instructions.", [], (.fact "(ff) Flagrant disregard of the referee's instructions."), .nonoperative, 260087⟩
]
def art14637 : Article := ⟨14637,"523 CMR 23.19",(art14637p0 ++ art14637p1)⟩

-- 523 CMR 23.20 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14638p0 : Array Rule := #[
  -- Ploughing is the act of catching an opponent's leg and walking toward him or her.
  ⟨.statement, "", .yes, .no, "Ploughing is the act of catching an opponent's leg and walking toward him or her.", [], (.fact "Ploughing is the act of catching an opponent's leg and walking toward him or her."), .nonoperative, 260088⟩,
  -- When an opponent's leg is caught, the combatant may take three steps toward their opponent before having to release the leg.
  ⟨.permission, "the combatant", (.fact "When an opponent's leg is caught"), .no, "take three steps toward their opponent before having to release the leg", [], (.fact "take three steps toward their opponent before having to release the leg"), .draft, 260089⟩
]
def art14638 : Article := ⟨14638,"523 CMR 23.20",art14638p0⟩

-- 523 CMR 23.21 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14639p0 : Array Rule := #[
  -- (1) Direct (side kick style) kicks to the front of a combatant's weight-bearing leg is prohibited.
  ⟨.ban, "Direct (side kick style) kicks to the front of a combatant's weight-bearing leg", .yes, .no, "(1) Direct (side kick style) kicks to the front of a combatant's weight-bearing leg is prohibited.", [], (.fact "(1) Direct (side kick style) kicks to the front of a combatant's weight-bearing leg is prohibited."), .review, 260090⟩,
  -- (2) Hip Throws. (a) Over the hip throws such as in Japanese arts like Judo, Jujitsu, Karate, Sambo, or San Shou are illegal.
  ⟨.statement, "", .yes, .no, "(2) Hip Throws. (a) Over the hip throws such as in Japanese arts like Judo, Jujitsu, Karate, Sambo, or San Shou are illegal.", [], (.fact "(2) Hip Throws. (a) Over the hip throws such as in Japanese arts like Judo, Jujitsu, Karate, Sambo, or San Shou are illegal."), .nonoperative, 260091⟩,
  -- (b) Taking an Opponent around the Waist with both Arms and Twisting him/her off balance so the Opponent will fall is legal.
  ⟨.procedure, "Taking an Opponent around the Waist with both Arms and Twisting him/her off balance so the Opponent", .yes, .no, "fall is legal", [], (.fact "fall is legal"), .review, 260092⟩,
  -- (3) A combatant shall not twist and pull an opponent over the side of his or her body and then land on top.
  ⟨.ban, "A combatant", .yes, .no, "twist and pull an opponent over the side of his or her body and then land on top", [], (.fact "twist and pull an opponent over the side of his or her body and then land on top"), .review, 260093⟩,
  -- (4) It is an intentional foul when a combatant plans, with the sole intention of falling on top of his or her opponent, to either strike with the knee or to intentionally hurt the opponent while down, by contriving to make it look like an accident.
  ⟨.statement, "", .yes, .no, "(4) It is an intentional foul when a combatant plans, with the sole intention of falling on top of his or her opponent, to either strike with the knee or to intentionally hurt the opponent while down, by contriving to make it look like an accident.", [], (.fact "(4) It is an intentional foul when a combatant plans, with the sole intention of falling on top of his or her opponent, to either strike with the knee or to intentionally hurt the opponent while down, by contriving to make it look like an accident."), .nonoperative, 260094⟩,
  -- (5) Stepping on a fallen opponent is illegal.
  ⟨.statement, "", .yes, .no, "(5) Stepping on a fallen opponent is illegal.", [], (.fact "(5) Stepping on a fallen opponent is illegal."), .nonoperative, 260095⟩,
  -- (6) Illegal Trips. (a) If a combatant positions a foot next to the opponent and twists him or her over the leg, it is an illegal trip unless the leg is cleared as the opponent falls.
  ⟨.statement, "", .yes, .no, "(6) Illegal Trips. (a) If a combatant positions a foot next to the opponent and twists him or her over the leg, it is an illegal trip unless the leg is cleared as the opponent falls.", [], (.fact "(6) Illegal Trips. (a) If a combatant positions a foot next to the opponent and twists him or her over the leg, it is an illegal trip unless the leg is cleared as the opponent falls."), .nonoperative, 260096⟩,
  -- (b) The leg must clear immediately after the opponent is pulled or tripped over the knee.
  ⟨.duty, "The leg", .yes, .no, "clear immediately after the opponent is pulled or tripped over the knee", [], (.fact "clear immediately after the opponent is pulled or tripped over the knee"), .review, 260097⟩,
  -- Clear shall mean that the leg must be moved out of the way before the opponent hits the canvas by skipping the leg or slightly jumping to the side, as long as it is moved from the original position.
  ⟨.definition, "Clear", .yes, .no, "that the leg must be moved out of the way before the opponent hits the canvas by skipping the leg or slightly jumping to the side, as long as it is moved from the original position", [], (.fact "that the leg must be moved out of the way before the opponent hits the canvas by skipping the leg or slightly jumping to the side, as long as it is moved from the original position"), .review, 260098⟩,
  -- Taking out an opponent's footing is legal only if the tripping leg is withdrawn from contact as he or she falls to the ground.
  ⟨.statement, "", .yes, .no, "Taking out an opponent's footing is legal only if the tripping leg is withdrawn from contact as he or she falls to the ground.", [], (.fact "Taking out an opponent's footing is legal only if the tripping leg is withdrawn from contact as he or she falls to the ground."), .nonoperative, 260099⟩,
  -- (7) Neck Wrestling. (a) If in a clinch with arms around each other's shoulder, such as to deliver or defend from an elbow strike, twisting the opponent using the upper body in such a way that he or she will fall to the ground is allowed.
  ⟨.procedure, "Neck Wrestling. (a) such as to deliver or defend from an elbow strike, twisting the opponent using the upper body in such a way", (.both (.fact "If in a clinch with arms around each other's shoulder") (.fact "that he or she")), .no, "fall to the ground is allowed", [], (.fact "fall to the ground is allowed"), .review, 260100⟩,
  -- (b) By using neck and shoulder manipulation, it is legal for a combatant to spin and throw/dump an opponent to the canvas without using any part of his or her body as a barrier.
  ⟨.statement, "", .yes, .no, "(b) By using neck and shoulder manipulation, it is legal for a combatant to spin and throw/dump an opponent to the canvas without using any part of his or her body as a barrier.", [], (.fact "(b) By using neck and shoulder manipulation, it is legal for a combatant to spin and throw/dump an opponent to the canvas without using any part of his or her body as a barrier."), .nonoperative, 260101⟩,
  -- (8) Sweeping. (a) A combatant is allowed to roundhouse kick the opponent's supporting leg with the top of his or her own foot or shin, taking out the opponent's footing, but Karate style sweeps with the foot's instep are illegal.
  ⟨.permission, "Sweeping. (a) A combatant", .yes, .no, "roundhouse kick the opponent's supporting leg with the top of his or her own foot or shin, taking out the opponent's footing, but Karate style sweeps with the foot's instep are illegal", [], (.fact "roundhouse kick the opponent's supporting leg with the top of his or her own foot or shin, taking out the opponent's footing, but Karate style sweeps with the foot's instep are illegal"), .review, 260102⟩,
  -- (b) It is illegal to take out the opponent's footing in the clinch by sweeping the back of his or her supporting leg with the back of combatant's own leg or calf.
  ⟨.statement, "", .yes, .no, "(b) It is illegal to take out the opponent's footing in the clinch by sweeping the back of his or her supporting leg with the back of combatant's own leg or calf.", [], (.fact "(b) It is illegal to take out the opponent's footing in the clinch by sweeping the back of his or her supporting leg with the back of combatant's own leg or calf."), .nonoperative, 260103⟩,
  -- (9) Lifting. It is illegal in any way to lift an opponent such that both feet leave the ground and then throw him or her on the canvas.
  ⟨.statement, "", .yes, .no, "(9) Lifting. It is illegal in any way to lift an opponent such that both feet leave the ground and then throw him or her on the canvas.", [], (.fact "(9) Lifting. It is illegal in any way to lift an opponent such that both feet leave the ground and then throw him or her on the canvas."), .nonoperative, 260104⟩,
  -- (10) Downed Combatant. Anything other than the soles of a combatant's feet touching the ground will be considered a downed combatant.
  ⟨.procedure, "Downed Combatant. Anything", .yes, (.fact "other than the soles of a combatant's feet touching the ground"), "be considered a downed combatant", [], (.fact "be considered a downed combatant"), .review, 260105⟩,
  -- (11) Cartwheel Kick. If a combatant puts his or her hand(s) down for the sole purpose of performing a cartwheel kick, said combatant will not be considered a downed combatant and may be struck by an opponent.
  ⟨.permission, "Cartwheel Kick. said combatant will not be considered a downed combatant and", (.fact "If a combatant puts his or her hand(s) down for the sole purpose of performing a cartwheel kick"), .no, "be struck by an opponent", [], (.fact "be struck by an opponent"), .review, 260106⟩
]
def art14639 : Article := ⟨14639,"523 CMR 23.21",art14639p0⟩

-- 523 CMR 23.22 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14640p0 : Array Rule := #[
  -- (1) All bouts shall be evaluated and scored by three judges.
  ⟨.duty, "All bouts", .yes, .no, "be evaluated and scored by three judges", [], (.fact "be evaluated and scored by three judges"), .review, 260107⟩,
  -- The Ten point Must System shall be the standard system of scoring a bout.
  ⟨.duty, "The Ten point", .yes, .no, "System shall be the standard system of scoring a bout", [], (.fact "System shall be the standard system of scoring a bout"), .review, 260108⟩,
  -- Under the Ten point Must Scoring System, ten points shall be awarded to the winner of the round and nine points or fewer shall be awarded to the loser, except for an even round, which is scored 10-10.
  ⟨.duty, "Under the Ten point", .yes, (.fact "except for an even round, which is scored 10-10"), "Scoring System, ten points shall be awarded to the winner of the round and nine points or fewer shall be awarded to the loser", [], (.fact "Scoring System, ten points shall be awarded to the winner of the round and nine points or fewer shall be awarded to the loser"), .review, 260109⟩,
  -- (2) Awarding of Points. In determining the score, judges shall evaluate Southeast Asian Kickboxing techniques such as effective striking, clinching, control of the fighting area, and effective aggressiveness and defense.
  ⟨.duty, "Awarding of Points. In determining the score, judges", .yes, .no, "evaluate Southeast Asian Kickboxing techniques such as effective striking, clinching, control of the fighting area, and effective aggressiveness and defense", [], (.fact "evaluate Southeast Asian Kickboxing techniques such as effective striking, clinching, control of the fighting area, and effective aggressiveness and defense"), .review, 260110⟩,
  -- (a) Points will be awarded whenever the combatant hits the opponent by punching, kicking, kneeing or elbowing (for professionals) with force, which lands on target without infringement and without being blocked or guarded against.
  ⟨.procedure, "Points", (.fact "whenever the combatant hits the opponent by punching, kicking, kneeing or elbowing (for professionals) with force, which lands on target without infringement and without being blocked or guarded against"), .no, "be awarded", [], (.fact "be awarded"), .review, 260111⟩,
  -- (b) Effective striking is judged by determining the number of legal strikes landed by a combatant and the significance of such legal strikes.
  ⟨.statement, "", .yes, .no, "(b) Effective striking is judged by determining the number of legal strikes landed by a combatant and the significance of such legal strikes.", [], (.fact "(b) Effective striking is judged by determining the number of legal strikes landed by a combatant and the significance of such legal strikes."), .nonoperative, 260112⟩,
  -- (c) Fighting area control is judged by determining who is dictating the pace, location, and position of the bout.
  ⟨.statement, "", .yes, .no, "(c) Fighting area control is judged by determining who is dictating the pace, location, and position of the bout.", [], (.fact "(c) Fighting area control is judged by determining who is dictating the pace, location, and position of the bout."), .nonoperative, 260113⟩,
  -- (d) Effective aggressiveness means moving forward and landing a legal strike.
  ⟨.definition, "Effective aggressiveness", .yes, .no, "moving forward and landing a legal strike", [], (.fact "moving forward and landing a legal strike"), .review, 260114⟩,
  -- (e) Effective defense means avoiding being struck while countering with offensive attacks.
  ⟨.definition, "Effective defense", .yes, .no, "avoiding being struck while countering with offensive attacks", [], (.fact "avoiding being struck while countering with offensive attacks"), .draft, 260115⟩,
  -- (3) The following objective scoring criteria shall be utilized by the judges when scoring a round:
  ⟨.duty, "The following objective scoring criteria", (.fact "when scoring a round"), .no, "be utilized by the judges", [], (.fact "be utilized by the judges"), .review, 260116⟩,
  -- (a) A round is to be scored as a 10-10 round when both combatants appear to be fighting evenly and neither combatant shows dominance in a round;
  ⟨.statement, "", .yes, .no, "(a) A round is to be scored as a 10-10 round when both combatants appear to be fighting evenly and neither combatant shows dominance in a round;", [], (.fact "(a) A round is to be scored as a 10-10 round when both combatants appear to be fighting evenly and neither combatant shows dominance in a round;"), .nonoperative, 260117⟩,
  -- (b) A round is to be scored as a 10-9 round when a combatant wins by a close but clear margin, landing the greater number of effective legal strikes and other maneuvers.
  ⟨.statement, "", .yes, .no, "(b) A round is to be scored as a 10-9 round when a combatant wins by a close but clear margin, landing the greater number of effective legal strikes and other maneuvers.", [], (.fact "(b) A round is to be scored as a 10-9 round when a combatant wins by a close but clear margin, landing the greater number of effective legal strikes and other maneuvers."), .nonoperative, 260118⟩,
  -- (c) A round is to be scored as a 10-8 round when a combatant wins a round by a wide margin and damages his or her opponent.
  ⟨.statement, "", .yes, .no, "(c) A round is to be scored as a 10-8 round when a combatant wins a round by a wide margin and damages his or her opponent.", [], (.fact "(c) A round is to be scored as a 10-8 round when a combatant wins a round by a wide margin and damages his or her opponent."), .nonoperative, 260119⟩,
  -- A round is scored a 10-8 round when a combatant receives a standing eight count, however a combatant can win back a 10-9 in that round.
  ⟨.statement, "", .yes, .no, "A round is scored a 10-8 round when a combatant receives a standing eight count, however a combatant can win back a 10-9 in that round.", [], (.fact "A round is scored a 10-8 round when a combatant receives a standing eight count, however a combatant can win back a 10-9 in that round."), .nonoperative, 260120⟩,
  -- (d) A round is to be scored as a 10-7 round when a combatant totally and completely dominates in a round and damages his or her opponent.
  ⟨.statement, "", .yes, .no, "(d) A round is to be scored as a 10-7 round when a combatant totally and completely dominates in a round and damages his or her opponent.", [], (.fact "(d) A round is to be scored as a 10-7 round when a combatant totally and completely dominates in a round and damages his or her opponent."), .nonoperative, 260121⟩,
  -- A round is scored a 10-7 when a combatant receives two standing eight counts in the same round.
  ⟨.statement, "", .yes, .no, "A round is scored a 10-7 when a combatant receives two standing eight counts in the same round.", [], (.fact "A round is scored a 10-7 when a combatant receives two standing eight counts in the same round."), .nonoperative, 260122⟩,
  -- (4) Techniques. The following techniques which have a visible impact on the opponent should be weighed most heavily:
  ⟨.procedure, "Techniques. The following techniques", (.fact "which have a visible impact on the opponent"), .no, "be weighed most heavily", [], (.fact "be weighed most heavily"), .review, 260123⟩,
  -- (a) Knocking the opponent to the ground with a legal strike;
  ⟨.statement, "", .yes, .no, "(a) Knocking the opponent to the ground with a legal strike;", [], (.fact "(a) Knocking the opponent to the ground with a legal strike;"), .nonoperative, 260124⟩,
  -- (b) Unbalancing the opponent with a legal strike;
  ⟨.statement, "", .yes, .no, "(b) Unbalancing the opponent with a legal strike;", [], (.fact "(b) Unbalancing the opponent with a legal strike;"), .nonoperative, 260125⟩,
  -- (c) Techniques that cause the opponent to stop advancing;
  ⟨.statement, "", .yes, .no, "(c) Techniques that cause the opponent to stop advancing;", [], (.fact "(c) Techniques that cause the opponent to stop advancing;"), .nonoperative, 260126⟩,
  -- (d) Techniques that force an opponent to cover up and limit his or her offense;
  ⟨.scope, "Techniques", (.fact "that force an opponent to"), .no, "up and limit his or her offense", [], (.fact "up and limit his or her offense"), .review, 260127⟩,
  -- (e) Defense and ability to evade the opponent's attack;
  ⟨.statement, "", .yes, .no, "(e) Defense and ability to evade the opponent's attack;", [], (.fact "(e) Defense and ability to evade the opponent's attack;"), .nonoperative, 260128⟩,
  -- and (f) Maintenance of proper footwork, balance, stance, and stamina.
  ⟨.statement, "", .yes, .no, "and (f) Maintenance of proper footwork, balance, stance, and stamina.", [], (.fact "and (f) Maintenance of proper footwork, balance, stance, and stamina."), .nonoperative, 260129⟩
]
def art14640 : Article := ⟨14640,"523 CMR 23.22",art14640p0⟩

-- 523 CMR 23.23 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14641p0 : Array Rule := #[
  -- (1) The referee may choose to caution a combatant if he or she perceives that there may be an impending foul or if there has been an unintentional foul.
  ⟨.permission, "The referee", (.either (.fact "if he or she perceives that there may be an impending foul") (.fact "if there has been an unintentional foul")), .no, "choose to caution a combatant", [], (.fact "choose to caution a combatant"), .review, 260130⟩,
  -- A caution carries no judging penalty but may advise the referee in assessing a warning for similar fouls.
  ⟨.permission, "A caution carries no judging penalty but", .yes, .no, "advise the referee in assessing a warning for similar fouls", [], (.fact "advise the referee in assessing a warning for similar fouls"), .draft, 260131⟩,
  -- (2) The referee may issue a warning for rule infractions or assess a one point penalty.
  ⟨.permission, "The referee", .yes, .no, "issue a warning for rule infractions or assess a one point penalty", [], (.fact "issue a warning for rule infractions or assess a one point penalty"), .review, 260132⟩,
  -- The point shall be subtracted from the final round score by the judges.
  ⟨.duty, "The point", .yes, .no, "be subtracted from the final round score by the judges", [], (.fact "be subtracted from the final round score by the judges"), .review, 260133⟩,
  -- (3) Severity of the penalty shall be determined by the impact the illegal act had on the bout.
  ⟨.duty, "Severity of the penalty", .yes, .no, "be determined by the impact the illegal act had on the bout", [], (.fact "be determined by the impact the illegal act had on the bout"), .review, 260134⟩,
  -- A combatant should never benefit from an illegal act.
  ⟨.procedure, "A combatant", .yes, .no, "never benefit from an illegal act", [], (.fact "never benefit from an illegal act"), .review, 260135⟩,
  -- If the act in question results in giving the combatant a positional advantage, the referee may stop the action to take away the advantage.
  ⟨.permission, "the referee", (.fact "If the act in question results in giving the combatant a positional advantage"), .no, "stop the action to take away the advantage", [], (.fact "stop the action to take away the advantage"), .draft, 260136⟩,
  -- If the combatant uses an illegal technique to escape from a disadvantaged position, the referee may issue a warning.
  ⟨.permission, "the referee", (.fact "If the combatant uses an illegal technique to escape from a disadvantaged position"), .no, "issue a warning", [], (.fact "issue a warning"), .draft, 260137⟩
]
def art14641 : Article := ⟨14641,"523 CMR 23.23",art14641p0⟩

-- 523 CMR 23.24 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14642p0 : Array Rule := #[
  -- (1) Only a referee can assess a foul.
  ⟨.statement, "", .yes, .no, "(1) Only a referee can assess a foul.", [], (.fact "(1) Only a referee can assess a foul."), .nonoperative, 260138⟩,
  -- Judges shall not make that assessment and shall not factor such into their scoring calculations.
  ⟨.ban, "Judges", .yes, .no, "make that assessment and shall not factor such into their scoring calculations", [], (.fact "make that assessment and shall not factor such into their scoring calculations"), .review, 260139⟩,
  -- (2) The referee may immediately terminate a bout based upon a single foul if he or she determines that it was intentional and flagrant.
  ⟨.permission, "The referee", (.fact "upon a single foul if he or she determines that it was intentional and flagrant"), .no, "immediately terminate a bout based", [], (.fact "immediately terminate a bout based"), .review, 260140⟩,
  -- In that event, the fight shall be deemed a disqualification.
  ⟨.construction, "In", (.fact "that event, the fight"), .no, "shall be deemed a disqualification", [], (.fact "shall be deemed a disqualification"), .review, 260141⟩,
  -- (3) Fouls assessed by the referee will result in a point deduction by the judge from the offending combatant's score.
  ⟨.procedure, "Fouls assessed by the referee", .yes, .no, "result in a point deduction by the judge from the offending combatant's score", [], (.fact "result in a point deduction by the judge from the offending combatant's score"), .review, 260142⟩,
  -- (4) A combatant fouled by a low blow has up to five minutes to recuperate.
  ⟨.statement, "", .yes, .no, "(4) A combatant fouled by a low blow has up to five minutes to recuperate.", [], (.fact "(4) A combatant fouled by a low blow has up to five minutes to recuperate."), .nonoperative, 260143⟩,
  -- (5) If a combatant is fouled by a blow that the referee deems illegal, but not a low blow, the referee should stop the action and call for time.
  ⟨.procedure, "but not a low blow, the referee", (.fact "If a combatant is fouled by a blow that the referee deems illegal"), .no, "stop the action and call for time", [], (.fact "stop the action and call for time"), .review, 260144⟩,
  -- The referee may take the injured combatant to the ringside doctor and have the ringside doctor examine the combatant as to his or her ability to continue on in the contest.
  ⟨.permission, "The referee", .yes, .no, "take the injured combatant to the ringside doctor and have the ringside doctor examine the combatant as to his or her ability to continue on in the contest", [], (.fact "take the injured combatant to the ringside doctor and have the ringside doctor examine the combatant as to his or her ability to continue on in the contest"), .review, 260145⟩,
  -- The ringside doctor has up to five minutes to make a determination.
  ⟨.statement, "", .yes, .no, "The ringside doctor has up to five minutes to make a determination.", [], (.fact "The ringside doctor has up to five minutes to make a determination."), .nonoperative, 260146⟩,
  -- If the ringside doctor determines that the combatant can continue in the contest, the referee shall as soon as practical restart the fight.
  ⟨.duty, "the referee", (.fact "If the ringside doctor determines that the combatant can continue in the contest"), .no, "as soon as practical restart the fight", [], (.fact "as soon as practical restart the fight"), .draft, 260147⟩,
  -- However, unlike the low blow foul rule, the combatant does not have up to five minutes of time to use at his or her discretion.
  ⟨.statement, "", .yes, .no, "However, unlike the low blow foul rule, the combatant does not have up to five minutes of time to use at his or her discretion.", [], (.fact "However, unlike the low blow foul rule, the combatant does not have up to five minutes of time to use at his or her discretion."), .nonoperative, 260148⟩,
  -- (6) If a foul is committed, the referee shall:
  ⟨.duty, "the referee", (.fact "If a foul is committed"), .no, "(6) If a foul is committed, the referee shall:", [], (.fact "(6) If a foul is committed, the referee shall:"), .review, 260149⟩,
  -- (a) Call time; (b) Check the fouled combatant's condition and safety;
  ⟨.statement, "", .yes, .no, "(a) Call time; (b) Check the fouled combatant's condition and safety;", [], (.fact "(a) Call time; (b) Check the fouled combatant's condition and safety;"), .nonoperative, 260150⟩,
  -- and (c) Assess the foul to the offending contestant, deduct points, and notify each corner's seconds, judges, and the official scorekeeper.
  ⟨.statement, "", .yes, .no, "and (c) Assess the foul to the offending contestant, deduct points, and notify each corner's seconds, judges, and the official scorekeeper.", [], (.fact "and (c) Assess the foul to the offending contestant, deduct points, and notify each corner's seconds, judges, and the official scorekeeper."), .nonoperative, 260151⟩
]
def art14642 : Article := ⟨14642,"523 CMR 23.24",art14642p0⟩

-- 523 CMR 23.25 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14643p0 : Array Rule := #[
  -- (1) If a combatant sustains an injury during competition due to a legal maneuver that is severe enough to terminate a bout, the injured contestant loses by technical knockout.
  ⟨.statement, "", .yes, .no, "(1) If a combatant sustains an injury during competition due to a legal maneuver that is severe enough to terminate a bout, the injured contestant loses by technical knockout.", [], (.fact "(1) If a combatant sustains an injury during competition due to a legal maneuver that is severe enough to terminate a bout, the injured contestant loses by technical knockout."), .nonoperative, 260152⟩,
  -- (2) If a combatant sustains an injury during competition due an intentional foul that is severe enough to terminate a bout, the contestant causing the injury loses by disqualification.
  ⟨.statement, "", .yes, .no, "(2) If a combatant sustains an injury during competition due an intentional foul that is severe enough to terminate a bout, the contestant causing the injury loses by disqualification.", [], (.fact "(2) If a combatant sustains an injury during competition due an intentional foul that is severe enough to terminate a bout, the contestant causing the injury loses by disqualification."), .nonoperative, 260153⟩,
  -- (3) If a combatant sustains an injury during competition due to an intentional foul and the bout continues, the referee shall notify the scorekeeper to deduct two points from the contestant who committed the foul.
  ⟨.duty, "the referee", (.fact "If a combatant sustains an injury during competition due to an intentional foul and the bout continues"), .no, "notify the scorekeeper to deduct two points from the contestant who committed the foul", [], (.fact "notify the scorekeeper to deduct two points from the contestant who committed the foul"), .review, 260154⟩,
  -- (4) If an injury caused by an intentional foul results in the contest or exhibition being stopped in a later round:
  ⟨.statement, "", .yes, .no, "(4) If an injury caused by an intentional foul results in the contest or exhibition being stopped in a later round:", [], (.fact "(4) If an injury caused by an intentional foul results in the contest or exhibition being stopped in a later round:"), .nonoperative, 260155⟩,
  -- (a) The injured unarmed combatant wins by technical decision, if he or she is ahead on the scorecards;
  ⟨.statement, "", .yes, .no, "(a) The injured unarmed combatant wins by technical decision, if he or she is ahead on the scorecards;", [], (.fact "(a) The injured unarmed combatant wins by technical decision, if he or she is ahead on the scorecards;"), .nonoperative, 260156⟩,
  -- or (b) The contest or exhibition shall be declared a technical draw, if the injured unarmed combatant is behind or even on the scorecards.
  ⟨.duty, "or (b) The contest or exhibition", (.fact "if the injured unarmed combatant is behind or even on the scorecards"), .no, "be declared a technical draw", [], (.fact "be declared a technical draw"), .review, 260157⟩,
  -- (5) If an injury sustained during competition from an accidental foul is severe enough for the referee to stop the bout immediately, the bout shall result in a technical decision awarded to the combatant who is ahead on the scorecards at the time the referee stops the bout.
  ⟨.duty, "the bout", (.fact "If an injury sustained during competition from an accidental foul is severe enough for the referee to stop the bout immediately"), .no, "result in a technical decision awarded to the combatant who is ahead on the scorecards at the time the referee stops the bout", [], (.fact "result in a technical decision awarded to the combatant who is ahead on the scorecards at the time the referee stops the bout"), .draft, 260158⟩,
  -- This happens only when the referee stops the bout when the combatants completed two rounds of a three round bout, or three rounds of a five round bout.
  ⟨.statement, "", .yes, .no, "This happens only when the referee stops the bout when the combatants completed two rounds of a three round bout, or three rounds of a five round bout.", [], (.fact "This happens only when the referee stops the bout when the combatants completed two rounds of a three round bout, or three rounds of a five round bout."), .nonoperative, 260159⟩,
  -- (6) There should be scoring of an incomplete round.
  ⟨.procedure, "There", .yes, .no, "be scoring of an incomplete round", [], (.fact "be scoring of an incomplete round"), .review, 260160⟩,
  -- If the referee penalizes either combatant, then the appropriate points shall be deducted when the scorekeeper calculates the final score for the partial round.
  ⟨.duty, "then the appropriate points", (.both (.fact "If the referee penalizes either combatant") (.fact "when the scorekeeper calculates the final score for the partial round")), .no, "be deducted", [], (.fact "be deducted"), .review, 260161⟩
]
def art14643 : Article := ⟨14643,"523 CMR 23.25",art14643p0⟩

-- 523 CMR 23.26 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14644p0 : Array Rule := #[
  -- (1) The primary duty of the referee is to ensure the safety of the combatants to the maximum degree.
  ⟨.statement, "", .yes, .no, "(1) The primary duty of the referee is to ensure the safety of the combatants to the maximum degree.", [], (.fact "(1) The primary duty of the referee is to ensure the safety of the combatants to the maximum degree."), .nonoperative, 260162⟩,
  -- (2) The Referee's Responsibilities.
  ⟨.statement, "", .yes, .no, "(2) The Referee's Responsibilities.", [], (.fact "(2) The Referee's Responsibilities."), .nonoperative, 260163⟩,
  -- (a) The referee's uniform shall consist of black trousers, with no belt buckle, and black short sleeved shirt and flat soled shoes.
  ⟨.construction, "The referee's uniform", .yes, .no, "consist of black trousers, with no belt buckle, and black short sleeved shirt and flat soled shoes", [], (.fact "consist of black trousers, with no belt buckle, and black short sleeved shirt and flat soled shoes"), .review, 260164⟩,
  -- No visible jewelry is allowed. (b) The referee shall ensure the following: 1.
  ⟨.ban, "visible jewelry is allowed. (b) The referee", .yes, .no, "ensure the following: 1", [], (.fact "ensure the following: 1"), .review, 260165⟩,
  -- Fairness in the application of 523 CMR to all parties.
  ⟨.statement, "", .yes, .no, "Fairness in the application of 523 CMR to all parties.", [], (.fact "Fairness in the application of 523 CMR to all parties."), .nonoperative, 260166⟩,
  -- 2. No impoliteness in manner or speech either to the combatants or the audience.
  ⟨.statement, "", .yes, .no, "2. No impoliteness in manner or speech either to the combatants or the audience.", [], (.fact "2. No impoliteness in manner or speech either to the combatants or the audience."), .nonoperative, 260167⟩,
  -- 3. Close supervision of the match.
  ⟨.statement, "", .yes, .no, "3. Close supervision of the match.", [], (.fact "3. Close supervision of the match."), .nonoperative, 260168⟩,
  -- 4. Protection of a weaker combatant against serious injury.
  ⟨.statement, "", .yes, .no, "4. Protection of a weaker combatant against serious injury.", [], (.fact "4. Protection of a weaker combatant against serious injury."), .nonoperative, 260169⟩,
  -- 5. Inspection of the boxing gloves and anklets, and that the proper safety equipment is worn.
  ⟨.statement, "", .yes, .no, "5. Inspection of the boxing gloves and anklets, and that the proper safety equipment is worn.", [], (.fact "5. Inspection of the boxing gloves and anklets, and that the proper safety equipment is worn."), .nonoperative, 260170⟩,
  -- 6. The referee shall inform the combatants and their seconds of the rules and regulations governing the fight.
  ⟨.duty, "6. The referee", .yes, .no, "inform the combatants and their seconds of the rules and regulations governing the fight", [], (.fact "inform the combatants and their seconds of the rules and regulations governing the fight"), .review, 260171⟩,
  -- This is to be done in the dressing room, prior to the fight itself.
  ⟨.statement, "", .yes, .no, "This is to be done in the dressing room, prior to the fight itself.", [], (.fact "This is to be done in the dressing room, prior to the fight itself."), .nonoperative, 260172⟩,
  -- (3) Three verbal orders are recognized.
  ⟨.statement, "", .yes, .no, "(3) Three verbal orders are recognized.", [], (.fact "(3) Three verbal orders are recognized."), .nonoperative, 260173⟩,
  -- (a) "STOP" command ordering the combatants to stop fighting.
  ⟨.statement, "", .yes, .no, "(a) \"STOP\" command ordering the combatants to stop fighting.", [], (.fact "(a) \"STOP\" command ordering the combatants to stop fighting."), .nonoperative, 260174⟩,
  -- (b) "BREAK" when ordering the combatants to separate.
  ⟨.statement, "", .yes, .no, "(b) \"BREAK\" when ordering the combatants to separate.", [], (.fact "(b) \"BREAK\" when ordering the combatants to separate."), .nonoperative, 260175⟩,
  -- (c) "FIGHT" when ordering the combatants to continue the match.
  ⟨.statement, "", .yes, .no, "(c) \"FIGHT\" when ordering the combatants to continue the match.", [], (.fact "(c) \"FIGHT\" when ordering the combatants to continue the match."), .nonoperative, 260176⟩,
  -- (4) When the combatants are ordered to "BREAK," both shall step back one step and await the referee's "FIGHT" order before continuing to fight.
  ⟨.duty, "\" both", (.fact "When the combatants are ordered to \"BREAK"), .no, "step back one step and await the referee's \"FIGHT\" order before continuing to fight", [], (.fact "step back one step and await the referee's \"FIGHT\" order before continuing to fight"), .review, 260177⟩,
  -- (5) The referee shall use the correct signal to ensure a combatant's understanding of any rule infringement.
  ⟨.duty, "The referee", .yes, .no, "use the correct signal to ensure a combatant's understanding of any rule infringement", [], (.fact "use the correct signal to ensure a combatant's understanding of any rule infringement"), .draft, 260178⟩,
  -- (6) At the end of each round the referee shall collect the score sheets from each of the three judges and hand them to the scorekeeper.
  ⟨.duty, "At the end of each round the referee", .yes, .no, "collect the score sheets from each of the three judges and hand them to the scorekeeper", [], (.fact "collect the score sheets from each of the three judges and hand them to the scorekeeper"), .review, 260179⟩,
  -- (7) Should it be necessary to stop the match or penalize a combatant, the referee shall immediately advise the reason to the judges and the scorekeeper.
  ⟨.duty, "Should it be necessary to stop the match or penalize a combatant, the referee", .yes, .no, "immediately advise the reason to the judges and the scorekeeper", [], (.fact "immediately advise the reason to the judges and the scorekeeper"), .review, 260180⟩,
  -- (8) The referee is forbidden to comment or speculate on any match unless receiving prior approval from the committee chairman.
  ⟨.ban, "The referee", .yes, (.fact "unless receiving prior approval from the committee chairman"), "to comment or speculate on any match", [], (.fact "to comment or speculate on any match"), .review, 260181⟩,
  -- (9) All referees are subjected to a yearly medical inspection and certification by a physician approved by the Commission and shall be physically fit at the start of any match.
  ⟨.duty, "All referees are subjected to a yearly medical inspection and certification by a physician approved by the Commission and", .yes, .no, "be physically fit at the start of any match", [], (.fact "be physically fit at the start of any match"), .review, 260182⟩
]
def art14644 : Article := ⟨14644,"523 CMR 23.26",art14644p0⟩

-- 523 CMR 23.27 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14645p0 : Array Rule := #[
  -- (1) To stop the match immediately if he or she considers that one combatant is significantly more skilled or stronger than the other.
  ⟨.statement, "", .yes, .no, "(1) To stop the match immediately if he or she considers that one combatant is significantly more skilled or stronger than the other.", [], (.fact "(1) To stop the match immediately if he or she considers that one combatant is significantly more skilled or stronger than the other."), .nonoperative, 260183⟩,
  -- (2) To stop the match immediately when a combatant is in difficulty or is injured.
  ⟨.statement, "", .yes, .no, "(2) To stop the match immediately when a combatant is in difficulty or is injured.", [], (.fact "(2) To stop the match immediately when a combatant is in difficulty or is injured."), .nonoperative, 260184⟩,
  -- (3) To stop the match immediately if he or she considers that one or both combatants are not honestly competing.
  ⟨.statement, "", .yes, .no, "(3) To stop the match immediately if he or she considers that one or both combatants are not honestly competing.", [], (.fact "(3) To stop the match immediately if he or she considers that one or both combatants are not honestly competing."), .nonoperative, 260185⟩,
  -- (4) To stop the match or warn the combatant for committing a foul or breaking the rules.
  ⟨.statement, "", .yes, .no, "(4) To stop the match or warn the combatant for committing a foul or breaking the rules.", [], (.fact "(4) To stop the match or warn the combatant for committing a foul or breaking the rules."), .nonoperative, 260186⟩,
  -- (5) To immediately disqualify a combatant who intentionally breaks the rules, injures or shows any aggression to the referee.
  ⟨.statement, "", .yes, .no, "(5) To immediately disqualify a combatant who intentionally breaks the rules, injures or shows any aggression to the referee.", [], (.fact "(5) To immediately disqualify a combatant who intentionally breaks the rules, injures or shows any aggression to the referee."), .nonoperative, 260187⟩,
  -- (6) To disqualify both the combatant and his or her seconds if his or her seconds intentionally break the rules or do not follow his or her directions.
  ⟨.statement, "", .yes, .no, "(6) To disqualify both the combatant and his or her seconds if his or her seconds intentionally break the rules or do not follow his or her directions.", [], (.fact "(6) To disqualify both the combatant and his or her seconds if his or her seconds intentionally break the rules or do not follow his or her directions."), .nonoperative, 260188⟩,
  -- (7) To disqualify any combatant who intentionally causes or accidentally causes a foul multiple times.
  ⟨.statement, "", .yes, .no, "(7) To disqualify any combatant who intentionally causes or accidentally causes a foul multiple times.", [], (.fact "(7) To disqualify any combatant who intentionally causes or accidentally causes a foul multiple times."), .nonoperative, 260189⟩,
  -- (8) To stop the match if he or she considers that a combatant having received a count is unable to effectively continue the match.
  ⟨.statement, "", .yes, .no, "(8) To stop the match if he or she considers that a combatant having received a count is unable to effectively continue the match.", [], (.fact "(8) To stop the match if he or she considers that a combatant having received a count is unable to effectively continue the match."), .nonoperative, 260190⟩,
  -- (9) To disallow any advantage to a combatant who intentionally fouls in any way.
  ⟨.statement, "", .yes, .no, "(9) To disallow any advantage to a combatant who intentionally fouls in any way.", [], (.fact "(9) To disallow any advantage to a combatant who intentionally fouls in any way."), .nonoperative, 260191⟩
]
def art14645 : Article := ⟨14645,"523 CMR 23.27",art14645p0⟩

-- 523 CMR 23.28 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14646p0 : Array Rule := #[
  -- (1) A knock out (K.O.) is awarded when the opponent is knocked down and unable to continue within the ten second count.
  ⟨.statement, "", .yes, .no, "(1) A knock out (K.O.) is awarded when the opponent is knocked down and unable to continue within the ten second count.", [], (.fact "(1) A knock out (K.O.) is awarded when the opponent is knocked down and unable to continue within the ten second count."), .nonoperative, 260192⟩,
  -- (a) When any combatant falls out of the ring, the referee shall count immediately.
  ⟨.duty, "the referee", (.fact "When any combatant falls out of the ring"), .no, "count immediately", [], (.fact "count immediately"), .draft, 260193⟩,
  -- 1. If the count reaches 20, the fallen combatant cannot come up on the ring and he or she will lose by K.O.
  ⟨.ban, "1. the fallen combatant", (.fact "If the count reaches 20"), .no, "come up on the ring and he or she will lose by K.O", [], (.fact "come up on the ring and he or she will lose by K.O"), .review, 260194⟩,
  -- 2. If the fallen combatant can come up on the ring before the count reaches 20, he or she may continue the fight.
  ⟨.permission, "2. he or she", (.fact "If the fallen combatant can come up on the ring before the count reaches 20"), .no, "continue the fight", [], (.fact "continue the fight"), .review, 260195⟩,
  -- (2) A technical knock out (T.K.O.) is awarded.
  ⟨.statement, "", .yes, .no, "(2) A technical knock out (T.K.O.) is awarded.", [], (.fact "(2) A technical knock out (T.K.O.) is awarded."), .nonoperative, 260196⟩,
  -- (a) When a combatant is seriously hurt or weakened.
  ⟨.statement, "", .yes, .no, "(a) When a combatant is seriously hurt or weakened.", [], (.fact "(a) When a combatant is seriously hurt or weakened."), .nonoperative, 260197⟩,
  -- (b) When a combatant cannot continue the match after the break.
  ⟨.ban, "", (.fact "When a combatant"), .no, "continue the match after the break", [], (.fact "continue the match after the break"), .review, 260198⟩,
  -- (c) On the doctor's recommendation, when the referee is unsure whether a combatant can continue the match due to injury or being seriously weakened.
  ⟨.statement, "", .yes, .no, "(c) On the doctor's recommendation, when the referee is unsure whether a combatant can continue the match due to injury or being seriously weakened.", [], (.fact "(c) On the doctor's recommendation, when the referee is unsure whether a combatant can continue the match due to injury or being seriously weakened."), .nonoperative, 260199⟩,
  -- (d) After receiving a count twice previously in the same round, upon the need for a third count.
  ⟨.statement, "", .yes, .no, "(d) After receiving a count twice previously in the same round, upon the need for a third count.", [], (.fact "(d) After receiving a count twice previously in the same round, upon the need for a third count."), .nonoperative, 260200⟩,
  -- (e) Winning due to the opponent's retirement because of injury.
  ⟨.statement, "", .yes, .no, "(e) Winning due to the opponent's retirement because of injury.", [], (.fact "(e) Winning due to the opponent's retirement because of injury."), .nonoperative, 260201⟩,
  -- (3) Winning on Points. (a) Unanimous.
  ⟨.statement, "", .yes, .no, "(3) Winning on Points. (a) Unanimous.", [], (.fact "(3) Winning on Points. (a) Unanimous."), .nonoperative, 260202⟩,
  -- When all three judges score the bout for the same contestant.
  ⟨.statement, "", .yes, .no, "When all three judges score the bout for the same contestant.", [], (.fact "When all three judges score the bout for the same contestant."), .nonoperative, 260203⟩,
  -- (b) Split Decision. When two judges score the bout for one contestant and one judge scores for the other.
  ⟨.statement, "", .yes, .no, "(b) Split Decision. When two judges score the bout for one contestant and one judge scores for the other.", [], (.fact "(b) Split Decision. When two judges score the bout for one contestant and one judge scores for the other."), .nonoperative, 260204⟩,
  -- (c) Majority Decision. When two judges score the bout for the same contestant and one judge scores a draw.
  ⟨.statement, "", .yes, .no, "(c) Majority Decision. When two judges score the bout for the same contestant and one judge scores a draw.", [], (.fact "(c) Majority Decision. When two judges score the bout for the same contestant and one judge scores a draw."), .nonoperative, 260205⟩,
  -- (4) Disqualification. (a) No Decision.
  ⟨.statement, "", .yes, .no, "(4) Disqualification. (a) No Decision.", [], (.fact "(4) Disqualification. (a) No Decision."), .nonoperative, 260206⟩,
  -- A result of both parties colluding together to cheat or not fighting properly.
  ⟨.statement, "", .yes, .no, "A result of both parties colluding together to cheat or not fighting properly.", [], (.fact "A result of both parties colluding together to cheat or not fighting properly."), .nonoperative, 260207⟩,
  -- (b) Disqualification. Winning due to the opponent's violation of the rules.
  ⟨.statement, "", .yes, .no, "(b) Disqualification. Winning due to the opponent's violation of the rules.", [], (.fact "(b) Disqualification. Winning due to the opponent's violation of the rules."), .nonoperative, 260208⟩,
  -- (5) No Contest. A no contest shall be declared when the referee stops a contest due to accidental injury and the requisite number of rounds have not been completed to render a decision via the scorecards, or as a result of the ring being damaged and the match not being able to continue, or if an external event occurs during the fight, causing it to be stopped, or if both combatants are unable to continue due to injury.
  ⟨.ban, "Contest. A no contest", (.either (.fact "when the referee stops a contest due to accidental injury and the requisite number of rounds have not been completed to render a decision via the scorecards, or as a result of the ring being damaged and the match not being able to continue,") (.either (.fact "if an external event occurs during the fight, causing it to be stopped,") (.fact "if both combatants are unable to continue due to injury"))), .no, "be declared", [], (.fact "be declared"), .review, 260209⟩,
  -- If less than one round of a three round bout or three rounds of a five round bout has been completed at the time of the stoppage, the bout shall be declared a no contest.
  ⟨.duty, "the bout", (.fact "If less than one round of a three round bout or three rounds of a five round bout has been completed at the time of the stoppage"), .no, "be declared a no contest", [], (.fact "be declared a no contest"), .review, 260210⟩,
  -- If the requisite number of rounds has been reached, individual score decides.
  ⟨.statement, "", .yes, .no, "If the requisite number of rounds has been reached, individual score decides.", [], (.fact "If the requisite number of rounds has been reached, individual score decides."), .nonoperative, 260211⟩,
  -- (6) Draws. (a) Unanimous. When all three judges score the bout a draw.
  ⟨.statement, "", .yes, .no, "(6) Draws. (a) Unanimous. When all three judges score the bout a draw.", [], (.fact "(6) Draws. (a) Unanimous. When all three judges score the bout a draw."), .nonoperative, 260212⟩,
  -- (b) Majority. When two judges score the bout a draw.
  ⟨.statement, "", .yes, .no, "(b) Majority. When two judges score the bout a draw.", [], (.fact "(b) Majority. When two judges score the bout a draw."), .nonoperative, 260213⟩,
  -- (c) Split. When all three judges score the bout differently and the score total results in a draw.
  ⟨.statement, "", .yes, .no, "(c) Split. When all three judges score the bout differently and the score total results in a draw.", [], (.fact "(c) Split. When all three judges score the bout differently and the score total results in a draw."), .nonoperative, 260214⟩,
  -- (d) When both combatants receive a count of ten.
  ⟨.statement, "", .yes, .no, "(d) When both combatants receive a count of ten.", [], (.fact "(d) When both combatants receive a count of ten."), .nonoperative, 260215⟩
]
def art14646 : Article := ⟨14646,"523 CMR 23.28",art14646p0⟩

-- 523 CMR 23.29 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14647p0 : Array Rule := #[
  -- (1) When an unarmed combatant is knocked down, the referee shall order the opponent to retire to the farthest neutral corner of the ring, by pointing to the corner, and shall immediately begin the count over the unarmed combatant who is down.
  ⟨.duty, "the referee", (.fact "When an unarmed combatant is knocked down"), .no, "order the opponent to retire to the farthest neutral corner of the ring, by pointing to the corner, and shall immediately begin the count over the unarmed combatant who is down", [], (.both (.fact "order the opponent to retire to the farthest neutral corner of the ring, by pointing to the corner,") (.fact "immediately begin the count over the unarmed combatant who is down")), .review, 260216⟩,
  -- The referee shall audibly announce the passing of the seconds, accompanying the count with motions of his or her arm, with the downward motion indicating the end of each second.
  ⟨.duty, "The referee", .yes, .no, "audibly announce the passing of the seconds, accompanying the count with motions of his or her arm, with the downward motion indicating the end of each second", [], (.fact "audibly announce the passing of the seconds, accompanying the count with motions of his or her arm, with the downward motion indicating the end of each second"), .review, 260217⟩,
  -- (2) No unarmed combatant who is knocked down may be allowed to resume competing until the referee has finished counting to eight.
  ⟨.ban, "unarmed combatant", (.fact "who is knocked down"), .no, "be allowed to resume competing until the referee has finished counting to eight", [], (.fact "be allowed to resume competing until the referee has finished counting to eight"), .review, 260218⟩,
  -- The unarmed combatant may take the count either on the floor or standing.
  ⟨.permission, "The unarmed combatant", .yes, .no, "take the count either on the floor or standing", [], (.fact "take the count either on the floor or standing"), .review, 260219⟩,
  -- (3) If the opponent fails to stay in the farthest corner, the referee shall cease counting until he or she has returned to his or her corner and shall then go on with the count from the point at which it was interrupted.
  ⟨.duty, "the referee", (.fact "If the opponent fails to stay in the farthest corner"), .no, "cease counting until he or she has returned to his or her corner and shall then go on with the count from the point at which it was interrupted", [], (.both (.fact "cease counting until he or she has returned to his or her corner") (.fact "then go on with the count from the point at which it was interrupted")), .review, 260220⟩,
  -- If the unarmed combatant who is down arises before the count of 10, the referee may step between the unarmed combatants long enough to assure himself or herself that the unarmed combatant who has just arisen is in condition to continue.
  ⟨.permission, "the referee", (.fact "If the unarmed combatant who is down arises before the count of 10"), .no, "step between the unarmed combatants long enough to assure himself or herself that the unarmed combatant who has just arisen is in condition to continue", [], (.fact "step between the unarmed combatants long enough to assure himself or herself that the unarmed combatant who has just arisen is in condition to continue"), .review, 260221⟩,
  -- If so assured, he or she shall, without loss of time, order both unarmed combatants to go on with the contest or exhibition.
  ⟨.duty, "he or she", (.fact "If so assured"), .no, "without loss of time, order both unarmed combatants to go on with the contest or exhibition", [], (.fact "without loss of time, order both unarmed combatants to go on with the contest or exhibition"), .review, 260222⟩,
  -- During the intervention by the referee, the striking of a blow by either unarmed combatant may be ruled a foul.
  ⟨.permission, "the striking of a blow by either unarmed combatant", (.fact "During the intervention by the referee"), .no, "be ruled a foul", [], (.fact "be ruled a foul"), .review, 260223⟩,
  -- (4) When an unarmed combatant is knocked out, the referee shall perform a full 10-second count unless, in the judgment of the referee, the safety of the unarmed combatant would be jeopardized by such a count.
  ⟨.duty, "the referee", (.fact "When an unarmed combatant is knocked out"), (.fact "unless, in the judgment of the referee, the safety of the unarmed combatant would be jeopardized by such a count"), "perform a full 10-second count", [], (.fact "perform a full 10-second count"), .draft, 260224⟩,
  -- If the unarmed combatant who is knocked down is still down when the referee calls the count of 10, the referee shall wave both arms to indicate that he or she has been knocked out.
  ⟨.duty, "the referee", (.fact "If the unarmed combatant who is knocked down is still down when the referee calls the count of 10"), .no, "wave both arms to indicate that he or she has been knocked out", [], (.fact "wave both arms to indicate that he or she has been knocked out"), .review, 260225⟩,
  -- (5) If both unarmed combatants go down at the same time, the count must be continued as long as one is still down.
  ⟨.duty, "the count", (.fact "If both unarmed combatants go down at the same time"), .no, "be continued as long as one is still down", [], (.fact "be continued as long as one is still down"), .review, 260226⟩,
  -- If both unarmed combatants remain down until the count of 10, the contest or exhibition must be stopped and the decision is a technical draw.
  ⟨.duty, "the contest or exhibition", (.fact "If both unarmed combatants remain down until the count of 10"), .no, "be stopped and the decision is a technical draw", [], (.fact "be stopped and the decision is a technical draw"), .review, 260227⟩,
  -- (6) If an unarmed combatant is down and the referee is in the course of counting at the end of a period of unarmed combat, the bell indicating the end of the period of unarmed combat shall not be sounded, but the bell shall be sounded as soon as the downed unarmed combatant regains his or her feet.
  ⟨.ban, "the bell indicating the end of the period of unarmed combat", (.fact "If an unarmed combatant is down and the referee is in the course of counting at the end of a period of unarmed combat"), .no, "be sounded, but the bell shall be sounded as soon as the downed unarmed combatant regains his or her feet", [], (.fact "be sounded, but the bell shall be sounded as soon as the downed unarmed combatant regains his or her feet"), .review, 260228⟩,
  -- (7) When an unarmed combatant has been knocked down before the normal termination of a period of unarmed combat and the period of unarmed combat terminates before he or she has arisen from the floor of the ring, the referee's count must be continued.
  ⟨.duty, "the referee's count", (.fact "When an unarmed combatant has been knocked down before the normal termination of a period of unarmed combat and the period of unarmed combat terminates before he or she has arisen from the floor of the ring"), .no, "be continued", [], (.fact "be continued"), .review, 260229⟩,
  -- If the unarmed combatant who is down fails to arise before the count of 10, he or she is considered to have lost the contest or exhibition by a knockout in the round containing the period of unarmed combat that was just concluded.
  ⟨.statement, "", .yes, .no, "If the unarmed combatant who is down fails to arise before the count of 10, he or she is considered to have lost the contest or exhibition by a knockout in the round containing the period of unarmed combat that was just concluded.", [], (.fact "If the unarmed combatant who is down fails to arise before the count of 10, he or she is considered to have lost the contest or exhibition by a knockout in the round containing the period of unarmed combat that was just concluded."), .nonoperative, 260230⟩,
  -- (8) If a legal blow struck in the final seconds of a period of unarmed combat causes an unarmed combatant to go down after the bell has sounded, that knockdown must be regarded as having occurred during the period of unarmed combat just ended and the appropriate count must continue.
  ⟨.duty, "that knockdown", (.fact "If a legal blow struck in the final seconds of a period of unarmed combat causes an unarmed combatant to go down after the bell has sounded"), .no, "be regarded as having occurred during the period of unarmed combat just ended and the appropriate count must continue", [], (.fact "be regarded as having occurred during the period of unarmed combat just ended and the appropriate count must continue"), .review, 260231⟩,
  -- (9) If a combatant is knocked unconscious or injured, only the physician, the referee, and representative of the Commission are allowed in the ring.
  ⟨.statement, "", .yes, .no, "(9) If a combatant is knocked unconscious or injured, only the physician, the referee, and representative of the Commission are allowed in the ring.", [], (.fact "(9) If a combatant is knocked unconscious or injured, only the physician, the referee, and representative of the Commission are allowed in the ring."), .nonoperative, 260232⟩,
  -- Any others may only enter at the physician's discretion.
  ⟨.permission, "Any others", .yes, .no, "only enter at the physician's discretion", [], (.fact "only enter at the physician's discretion"), .review, 260233⟩,
  -- (10) A combatant losing by a K.O. or T.K.O. shall be immediately treated and undergo a physical examination by the ringside physician.
  ⟨.duty, "A combatant losing by a K.O. or T.K.O", .yes, .no, "be immediately treated and undergo a physical examination by the ringside physician", [], (.fact "be immediately treated and undergo a physical examination by the ringside physician"), .review, 260234⟩,
  -- (11) Without the special permission of the Commission, a combatant may not compete in the Commonwealth of Massachusetts unless four days for each round that their last contest or exhibition of Southeast Asian Kickboxing lasted have elapsed.
  ⟨.ban, "Without the special permission of the Commission, a combatant", .yes, (.fact "unless four days for each round that their last contest or exhibition of Southeast Asian Kickboxing lasted have elapsed"), "compete in the Commonwealth of Massachusetts", [], (.fact "compete in the Commonwealth of Massachusetts"), .review, 260235⟩
]
def art14647 : Article := ⟨14647,"523 CMR 23.29",art14647p0⟩

-- 523 CMR 23.30 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14648p0 : Array Rule := #[
  -- (1) An unarmed combatant who has been knocked or has fallen through the ropes and over the edge of the ring platform during a contest or exhibition:
  ⟨.statement, "", .yes, .no, "(1) An unarmed combatant who has been knocked or has fallen through the ropes and over the edge of the ring platform during a contest or exhibition:", [], (.fact "(1) An unarmed combatant who has been knocked or has fallen through the ropes and over the edge of the ring platform during a contest or exhibition:"), .nonoperative, 260236⟩,
  -- (a) May be helped back by anyone except his or her seconds or manager;
  ⟨.permission, "", .yes, (.fact "except his or her seconds or manager"), "be helped back by anyone", [], (.fact "be helped back by anyone"), .review, 260237⟩,
  -- and (b) Shall be given 20 seconds to return to the ring.
  ⟨.duty, "and (b)", .yes, .no, "be given 20 seconds to return to the ring", [], (.fact "be given 20 seconds to return to the ring"), .review, 260238⟩,
  -- (2) An unarmed combatant who has been knocked or has fallen on the ring platform outside the ropes, but not over the edge of the ring platform:
  ⟨.statement, "", .yes, .no, "(2) An unarmed combatant who has been knocked or has fallen on the ring platform outside the ropes, but not over the edge of the ring platform:", [], (.fact "(2) An unarmed combatant who has been knocked or has fallen on the ring platform outside the ropes, but not over the edge of the ring platform:"), .nonoperative, 260239⟩,
  -- (a) May not be helped back by anyone, including, without limitation, his or her seconds or manager;
  ⟨.ban, "", .yes, .no, "be helped back by anyone, including, without limitation, his or her seconds or manager", [], (.fact "be helped back by anyone, including, without limitation, his or her seconds or manager"), .review, 260240⟩,
  -- and (b) Will be given ten seconds to regain his or her feet and get back into the ring.
  ⟨.procedure, "and (b)", .yes, .no, "be given ten seconds to regain his or her feet and get back into the ring", [], (.fact "be given ten seconds to regain his or her feet and get back into the ring"), .review, 260241⟩,
  -- (3) If the seconds or manager of the unarmed combatant who has been knocked or has fallen pursuant to 523 CMR 23.30(1) and (2) helps the unarmed combatant back into the ring, such help may be cause for disqualification.
  ⟨.permission, "such help", (.fact "If the seconds or manager of the unarmed combatant who has been knocked or has fallen pursuant to 523 CMR 23.30(1) and (2) helps the unarmed combatant back into the ring"), .no, "be cause for disqualification", [], (.fact "be cause for disqualification"), .review, 260242⟩,
  -- (4) When one unarmed combatant has fallen through the ropes, the other unarmed combatant shall retire to the farthest corner and stay there until ordered to continue the contest or exhibition by the referee.
  ⟨.duty, "the other unarmed combatant", (.fact "When one unarmed combatant has fallen through the ropes"), .no, "retire to the farthest corner and stay there until ordered to continue the contest or exhibition by the referee", [], (.fact "retire to the farthest corner and stay there until ordered to continue the contest or exhibition by the referee"), .review, 260243⟩,
  -- (5) A downed combatant who deliberately wrestles or throws an opponent from the ring, or who hits him or her when he or she is partly out of the ring and is prevented by the ropes from assuming a position of defense, may be penalized.
  ⟨.permission, "A downed combatant", (.both (.fact "when he or she is partly out of the ring and is prevented by the ropes from assuming a position of defense") (.fact "who deliberately wrestles or throws an opponent from the ring, or who hits him or her")), .no, "be penalized", [], (.fact "be penalized"), .review, 260244⟩,
  -- A downed combatant shall be deemed to be down when:
  ⟨.construction, "A downed combatant", (.fact "when"), .no, "shall be deemed to be down", [], (.fact "shall be deemed to be down"), .review, 260245⟩,
  -- (a) Any part of his or her body other than his or her feet is on the floor;
  ⟨.statement, "", .yes, .no, "(a) Any part of his or her body other than his or her feet is on the floor;", [], (.fact "(a) Any part of his or her body other than his or her feet is on the floor;"), .nonoperative, 260246⟩,
  -- or (b) He or she is hanging over the ropes without the ability to protect himself or herself and he or she cannot fall to the floor.
  ⟨.ban, "or (b) He or she is hanging over the ropes without the ability to protect himself or herself and he or she", .yes, .no, "fall to the floor", [], (.fact "fall to the floor"), .review, 260247⟩,
  -- (6) A referee may count an unarmed combatant out if the unarmed combatant is on the floor or is being held up by the ropes.
  ⟨.permission, "A referee", (.fact "if the unarmed combatant is on the floor or is being held up by the ropes"), .no, "count an unarmed combatant out", [], (.fact "count an unarmed combatant out"), .review, 260248⟩
]
def art14648 : Article := ⟨14648,"523 CMR 23.30",art14648p0⟩

-- 523 CMR 23.31 https://www.mass.gov/regulations/523-CMR-2300-southeast-asian-kickboxing
def art14649p0 : Array Rule := #[
  -- The Commission will have discretion over any item not covered in 523 CMR 23.00 which does not have a prior ruling established by the State Athletic Commission.
  ⟨.procedure, "The Commission", .yes, .no, "have discretion over any item not covered in 523 CMR 23.00 which does not have a prior ruling established by the State Athletic Commission", [], (.fact "have discretion over any item not covered in 523 CMR 23.00 which does not have a prior ruling established by the State Athletic Commission"), .review, 260249⟩,
  -- 23:32: Variances A promoter of Southeast Asian kickboxing shall apply for a variance for an event that is expected to deviate from 523 CMR 23.00 in one or more respects.
  ⟨.construction, "23:32: Variances A promoter of Southeast Asian kickboxing", .yes, .no, "apply for a variance for an event that is expected to deviate from 523 CMR 23.00 in one or more respects", [], (.fact "apply for a variance for an event that is expected to deviate from 523 CMR 23.00 in one or more respects"), .review, 260250⟩,
  -- Applications for a variance shall specify any additional rules to be employed and all provisions of 523 CMR 23.00 that will not be met.
  ⟨.duty, "Applications for a variance", .yes, .no, "specify any additional rules to be employed and all provisions of 523 CMR 23.00 that will not be met", [], (.fact "specify any additional rules to be employed and all provisions of 523 CMR 23.00 that will not be met"), .review, 260251⟩,
  -- REGULATORY AUTHORITY 523 CMR 23.00: M.G.L. c. 147, § 46.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 523 CMR 23.00: M.G.L. c. 147, § 46.", [], (.fact "REGULATORY AUTHORITY 523 CMR 23.00: M.G.L. c. 147, § 46."), .nonoperative, 260252⟩
]
def art14649 : Article := ⟨14649,"523 CMR 23.31",art14649p0⟩

-- 523 CMR 5.01 https://www.mass.gov/regulations/523-CMR-500-general-provisions
def art14650p0 : Array Rule := #[
  -- As used in 523 CMR, unless the context otherwise requires, the words and terms shall have the meanings ascribed to them in 523 CMR 5.01.
  ⟨.duty, "As used in 523 CMR, the words and terms", .yes, (.fact "unless the context otherwise requires"), "have the meanings ascribed to them in 523 CMR 5.01", [], (.fact "have the meanings ascribed to them in 523 CMR 5.01"), .review, 260253⟩,
  -- Amateur. An unarmed combatant who has never accepted money or other remuneration for participating in an unarmed combat competition and has not previously been licensed as a professional in Massachusetts or any other jurisdiction.
  ⟨.definition, "Amateur", .yes, .no, "An unarmed combatant who has never accepted money or other remuneration for participating in an unarmed combat competition and has not previously been licensed as a professional in Massachusetts or any other jurisdiction", [], (.fact "An unarmed combatant who has never accepted money or other remuneration for participating in an unarmed combat competition and has not previously been licensed as a professional in Massachusetts or any other jurisdiction"), .review, 260254⟩,
  -- Back of the Head. The nape of the neck area up until the top of the ears, and above the ears in the mohawk area from the top of the ears up until the crown of the head.
  ⟨.definition, "Back of the Head", .yes, .no, "The nape of the neck area up until the top of the ears, and above the ears in the mohawk area from the top of the ears up until the crown of the head", [], (.fact "The nape of the neck area up until the top of the ears, and above the ears in the mohawk area from the top of the ears up until the crown of the head"), .review, 260255⟩,
  -- The crown of the head is where the head begins to curve downward.
  ⟨.statement, "", .yes, .no, "The crown of the head is where the head begins to curve downward.", [], (.fact "The crown of the head is where the head begins to curve downward."), .nonoperative, 260256⟩,
  -- Commission. The Massachusetts State Athletic Commission as established by M.G.L. c. 22, § 12.
  ⟨.definition, "Commission", .yes, .no, "The Massachusetts State Athletic Commission as established by M.G.L. c. 22, § 12", [], (.fact "The Massachusetts State Athletic Commission as established by M.G.L. c. 22, § 12"), .review, 260257⟩,
  -- Exhibition. Organized presentation or demonstration of unarmed combat, the results of which are not officially recorded or recognized as part of a participating unarmed combatant's record.
  ⟨.statement, "", .yes, .no, "Exhibition. Organized presentation or demonstration of unarmed combat, the results of which are not officially recorded or recognized as part of a participating unarmed combatant's record.", [], (.fact "Exhibition. Organized presentation or demonstration of unarmed combat, the results of which are not officially recorded or recognized as part of a participating unarmed combatant's record."), .nonoperative, 260258⟩,
  -- Kickboxing. A form of unarmed combat that includes punching and kicking above the belt only.
  ⟨.definition, "Kickboxing", .yes, .no, "A form of unarmed combat that includes punching and kicking above the belt only", [], (.fact "A form of unarmed combat that includes punching and kicking above the belt only"), .review, 260259⟩,
  -- Manager. A person who: (a) for compensation, undertakes to represent the interests of another person, by contract, agreement or other arrangement, for purposes of procuring, arranging or conducting a professional contest or exhibition in which such person is to participate as an unarmed combatant or in directing or controlling the unarmed combat activities of an unarmed combatant.
  ⟨.definition, "Manager", .yes, .no, "A person who: (a) for compensation, undertakes to represent the interests of another person, by contract, agreement or other arrangement, for purposes of procuring, arranging or conducting a professional contest or exhibition in which such person is to participate as an unarmed combatant or in directing or controlling the unarmed combat activities of an unarmed combatant", [], (.fact "A person who: (a) for compensation, undertakes to represent the interests of another person, by contract, agreement or other arrangement, for purposes of procuring, arranging or conducting a professional contest or exhibition in which such person is to participate as an unarmed combatant or in directing or controlling the unarmed combat activities of an unarmed combatant"), .review, 260260⟩,
  -- (b) Manager does not include a duly licensed attorney if his or her participation in such activities is restricted solely to his or her legal representation of the interests of an unarmed combatant as his or her client.
  ⟨.exclusion, "Manager", (.fact "if his or her participation in such activities is restricted solely to his or her legal representation of the interests of an unarmed combatant as his or her client"), .no, "a duly licensed attorney", [], (.fact "a duly licensed attorney"), .review, 260261⟩,
  -- Match. A contest of combat between two unarmed combatants, the results of which are officially recorded and recognized as part of a participating unarmed combatant's record.
  ⟨.definition, "Match", .yes, .no, "A contest of combat between two unarmed combatants, the results of which are officially recorded and recognized as part of a participating unarmed combatant's record", [], (.fact "A contest of combat between two unarmed combatants, the results of which are officially recorded and recognized as part of a participating unarmed combatant's record"), .review, 260262⟩,
  -- Medical Board. The Medical Advisory Board.
  ⟨.definition, "Medical Board", .yes, .no, "The Medical Advisory Board", [], (.fact "The Medical Advisory Board"), .review, 260263⟩,
  -- Mixed Martial Arts. As defined in M.G.L. c. 147, § 32, any form of unarmed combat involving the use of a combination of techniques including, but not limited to, grappling, kicking and striking, commonly associated with boxing, kickboxing, wrestling and various disciplines of the martial arts including, but not limited to, karate, kung fu, tae kwon do, Jiu-Jitsu or any combination thereof.
  ⟨.definition, "Mixed Martial Arts", .yes, .no, "M.G.L. c. 147, § 32, any form of unarmed combat involving the use of a combination of techniques including, but not limited to, grappling, kicking and striking, commonly associated with boxing, kickboxing, wrestling and various disciplines of the martial arts including, but not limited to, karate, kung fu, tae kwon do, Jiu-Jitsu or any combination thereof", [], (.fact "M.G.L. c. 147, § 32, any form of unarmed combat involving the use of a combination of techniques including, but not limited to, grappling, kicking and striking, commonly associated with boxing, kickboxing, wrestling and various disciplines of the martial arts including, but not limited to, karate, kung fu, tae kwon do, Jiu-Jitsu or any combination thereof"), .review, 260264⟩,
  -- Prize. Something offered or won as an award for superiority or excellence in competition such as a belt, trophy, or other tangible award.
  ⟨.statement, "", .yes, .no, "Prize. Something offered or won as an award for superiority or excellence in competition such as a belt, trophy, or other tangible award.", [], (.fact "Prize. Something offered or won as an award for superiority or excellence in competition such as a belt, trophy, or other tangible award."), .nonoperative, 260265⟩,
  -- Program. An event at which one or more unarmed combat competitions are scheduled which require licensure pursuant to M.G.L. c. 147, § 32.
  ⟨.definition, "Program", .yes, .no, "An event at which one or more unarmed combat competitions are scheduled which require licensure pursuant to M.G.L. c. 147, § 32", [], (.fact "An event at which one or more unarmed combat competitions are scheduled which require licensure pursuant to M.G.L. c. 147, § 32"), .review, 260266⟩,
  -- Promoter. Any person who produces or stages any match or exhibition.
  ⟨.definition, "Promoter", .yes, .no, "Any person who produces or stages any match or exhibition", [], (.fact "Any person who produces or stages any match or exhibition"), .review, 260267⟩,
  -- Purse. The financial guarantee or any other remuneration for which unarmed combatants are participating in a match or exhibition and includes the unarmed combatant's share of any payment received for the exploitation of the radio broadcasting, television, pay-per view, motion picture, or other broadcasting rights.
  ⟨.definition, "Purse", .yes, .no, "The financial guarantee or any other remuneration for which unarmed combatants are participating in a match or exhibition and includes the unarmed combatant's share of any payment received for the exploitation of the radio broadcasting, television, pay-per view, motion picture, or other broadcasting rights", [], (.fact "The financial guarantee or any other remuneration for which unarmed combatants are participating in a match or exhibition and includes the unarmed combatant's share of any payment received for the exploitation of the radio broadcasting, television, pay-per view, motion picture, or other broadcasting rights"), .review, 260268⟩,
  -- 0DVV 5HJLVWHU Respondent. A person against whom a complaint has been filed pursuant to 523 CMR.
  ⟨.statement, "", .yes, .no, "0DVV 5HJLVWHU Respondent. A person against whom a complaint has been filed pursuant to 523 CMR.", [], (.fact "0DVV 5HJLVWHU Respondent. A person against whom a complaint has been filed pursuant to 523 CMR."), .nonoperative, 260269⟩,
  -- Ring Official. Any person who performs an official function during a match or exhibition.
  ⟨.definition, "Ring Official", .yes, .no, "Any person who performs an official function during a match or exhibition", [], (.fact "Any person who performs an official function during a match or exhibition"), .review, 260270⟩,
  -- Southeast Asian Kickboxing. A form of unarmed combat that includes punching and kicking above and below the belt;
  ⟨.definition, "Southeast Asian Kickboxing", .yes, .no, "A form of unarmed combat that includes punching and kicking above and below the belt", [], (.fact "A form of unarmed combat that includes punching and kicking above and below the belt"), .review, 260271⟩,
  -- e.g. Muay Thai, Kun Khmer, Tomoi, and Lethwei.
  ⟨.statement, "", .yes, .no, "e.g. Muay Thai, Kun Khmer, Tomoi, and Lethwei.", [], (.fact "e.g. Muay Thai, Kun Khmer, Tomoi, and Lethwei."), .nonoperative, 260272⟩,
  -- Sparring Match. Unarmed combat wherein the participants may or may not wear protective gear, the results of which are not officially recorded or recognized as part of a participating unarmed combatant's record.
  ⟨.permission, "Sparring Match. Unarmed combat wherein the participants", .yes, .no, "or may not wear protective gear, the results of which are not officially recorded or recognized as part of a participating unarmed combatant's record", [], (.fact "or may not wear protective gear, the results of which are not officially recorded or recognized as part of a participating unarmed combatant's record"), .review, 260273⟩,
  -- Trainer. Any person primarily responsible for the teaching, conditioning, and instructing of an unarmed combatant.
  ⟨.definition, "Trainer", .yes, .no, "Any person primarily responsible for the teaching, conditioning, and instructing of an unarmed combatant", [], (.fact "Any person primarily responsible for the teaching, conditioning, and instructing of an unarmed combatant"), .review, 260274⟩,
  -- Unarmed Combat. As defined in M.G.L. c. 147, § 32, boxing, mixed martial arts, karate, or any form of competition in which a blow is usually struck which may reasonably be expected to inflict injury and no weapon is used;
  ⟨.permission, "Unarmed Combat. As defined in M.G.L. c. 147, § 32, boxing, mixed martial arts, karate, or any form of competition in", (.fact "which a blow is usually struck which"), .no, "reasonably be expected to inflict injury and no weapon is used", [], (.fact "reasonably be expected to inflict injury and no weapon is used"), .review, 260275⟩,
  -- provided that "unarmed combat" shall not include professional wrestling.
  ⟨.ban, "", (.fact "provided that \"unarmed combat\""), .no, "include professional wrestling", [], (.fact "include professional wrestling"), .review, 260276⟩
]
def art14650p1 : Array Rule := #[
  -- Unarmed Combatant. Any person who engages in unarmed combat in a match or exhibition, whether or not the person receives remuneration.
  ⟨.definition, "Unarmed Combatant", .yes, .no, "Any person who engages in unarmed combat in a match or exhibition, whether or not the person receives remuneration", [], (.fact "Any person who engages in unarmed combat in a match or exhibition, whether or not the person receives remuneration"), .review, 260277⟩
]
def art14650 : Article := ⟨14650,"523 CMR 5.01",(art14650p0 ++ art14650p1)⟩

-- 523 CMR 5.02 https://www.mass.gov/regulations/523-CMR-500-general-provisions
def art14651p0 : Array Rule := #[
  -- The provisions of 523 CMR shall apply to all matches, exhibitions, and programs of unarmed combat that require licensure pursuant to M.G.L. c. 147, § 32 and sanctioned by the Commission.
  ⟨.construction, "The provisions of 523 CMR", .yes, .no, "apply to all matches, exhibitions, and programs of unarmed combat that require licensure pursuant to M.G.L. c. 147, § 32 and sanctioned by the Commission", [], (.fact "apply to all matches, exhibitions, and programs of unarmed combat that require licensure pursuant to M.G.L. c. 147, § 32 and sanctioned by the Commission"), .review, 260278⟩,
  -- Unless expressly limited to professional or amateur contests, all provisions are presumed to apply to both professional and amateur contests or contestants.
  ⟨.scope, "all provisions are presumed to", .yes, (.fact "Unless expressly limited to professional or amateur contests"), "both professional and amateur contests or contestants", [], (.fact "both professional and amateur contests or contestants"), .review, 260279⟩,
  -- Amateur sanctioning organizations approved by the Commission are subject to 523 CMR 19.00: Amateur Contests and Exhibitions Held by Amateur Sanctioning Organizations requirements unless the Commission directs otherwise.
  ⟨.scope, "Amateur sanctioning organizations approved by the Commission", .yes, (.fact "unless the Commission directs otherwise"), "523 CMR 19.00: Amateur Contests and Exhibitions Held by Amateur Sanctioning Organizations requirements", [], (.fact "523 CMR 19.00: Amateur Contests and Exhibitions Held by Amateur Sanctioning Organizations requirements"), .review, 260280⟩
]
def art14651 : Article := ⟨14651,"523 CMR 5.02",art14651p0⟩

-- 523 CMR 5.03 https://www.mass.gov/regulations/523-CMR-500-general-provisions
def art14652p0 : Array Rule := #[
  -- The Commission may, at its sole discretion, grant a variance from any provision of 523 CMR for any cause deemed sufficient by the Commission.
  ⟨.permission, "The Commission", .yes, .no, "at its sole discretion, grant a variance from any provision of 523 CMR for any cause deemed sufficient by the Commission", [], (.fact "at its sole discretion, grant a variance from any provision of 523 CMR for any cause deemed sufficient by the Commission"), .review, 260281⟩,
  -- Variances must be requested in writing on a form approved by the Commission, and each request must specifically cite those provisions of 523 CMR from which the applicant is requesting relief.
  ⟨.duty, "Variances", .yes, .no, "be requested in writing on a form approved by the Commission, and each request must specifically cite those provisions of 523 CMR from which the applicant is requesting relief", [], (.fact "be requested in writing on a form approved by the Commission, and each request must specifically cite those provisions of 523 CMR from which the applicant is requesting relief"), .review, 260282⟩,
  -- REGULATORY AUTHORITY 523 CMR 5.00: M.G.L. c. 147, § 46.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 523 CMR 5.00: M.G.L. c. 147, § 46.", [], (.fact "REGULATORY AUTHORITY 523 CMR 5.00: M.G.L. c. 147, § 46."), .nonoperative, 260283⟩
]
def art14652 : Article := ⟨14652,"523 CMR 5.03",art14652p0⟩

-- 523 CMR 6.01 https://www.mass.gov/regulations/523-CMR-600-licensing-and-registration
def art14653p0 : Array Rule := #[
  -- Proof of Identity; Appearance Before Commission;
  ⟨.statement, "", .yes, .no, "Proof of Identity; Appearance Before Commission;", [], (.fact "Proof of Identity; Appearance Before Commission;"), .nonoperative, 260284⟩,
  -- Fee for Issuance or Renewal; Period of Validity
  ⟨.statement, "", .yes, .no, "Fee for Issuance or Renewal; Period of Validity", [], (.fact "Fee for Issuance or Renewal; Period of Validity"), .nonoperative, 260285⟩,
  -- (1) An application for a license as any of the following must be made in writing on a form supplied by the Commission and signed by the applicant under the pains and penalties of perjury.
  ⟨.duty, "An application for a license as any of the following", .yes, .no, "be made in writing on a form supplied by the Commission and signed by the applicant under the pains and penalties of perjury", [], (.fact "be made in writing on a form supplied by the Commission and signed by the applicant under the pains and penalties of perjury"), .review, 260286⟩,
  -- A license shall not be issued to the applicant until the applicant has submitted a completed application evidencing all requirements of 523 CMR.
  ⟨.ban, "A license", .yes, .no, "be issued to the applicant until the applicant has submitted a completed application evidencing all requirements of 523 CMR", [], (.fact "be issued to the applicant until the applicant has submitted a completed application evidencing all requirements of 523 CMR"), .review, 260287⟩,
  -- A ring official may be duly licensed in a professional and amateur capacity.
  ⟨.permission, "A ring official", .yes, .no, "be duly licensed in a professional and amateur capacity", [], (.fact "be duly licensed in a professional and amateur capacity"), .review, 260288⟩,
  -- If amateur ring official licensure is sought, the application shall include documentation evidencing that the individual has been certified or otherwise approved to hold the position for which they are applying by a sanctioning organization approved by the Commission under 523 CMR 19.00: Amateur Contests and Exhibitions Held by Amateur Sanctioning Organizations.
  ⟨.inclusion, "the application", (.fact "If amateur ring official licensure is sought"), .no, "documentation evidencing that the individual has been certified or otherwise approved to hold the position for which they are applying by a sanctioning organization approved by the Commission under 523 CMR 19.00: Amateur Contests and Exhibitions Held by Amateur Sanctioning Organizations", [], (.fact "documentation evidencing that the individual has been certified or otherwise approved to hold the position for which they are applying by a sanctioning organization approved by the Commission under 523 CMR 19.00: Amateur Contests and Exhibitions Held by Amateur Sanctioning Organizations"), .review, 260289⟩,
  -- (a) Professional or amateur unarmed combatant in boxing, mixed martial arts, kickboxing, Southeast Asian kickboxing or other recognized unarmed combat;
  ⟨.statement, "", .yes, .no, "(a) Professional or amateur unarmed combatant in boxing, mixed martial arts, kickboxing, Southeast Asian kickboxing or other recognized unarmed combat;", [], (.fact "(a) Professional or amateur unarmed combatant in boxing, mixed martial arts, kickboxing, Southeast Asian kickboxing or other recognized unarmed combat;"), .nonoperative, 260290⟩,
  -- (b) Promoter; (c) Matchmaker; (d) Manager;
  ⟨.statement, "", .yes, .no, "(b) Promoter; (c) Matchmaker; (d) Manager;", [], (.fact "(b) Promoter; (c) Matchmaker; (d) Manager;"), .nonoperative, 260291⟩,
  -- (e) Second; (f) Trainer; (g) Referee;
  ⟨.statement, "", .yes, .no, "(e) Second; (f) Trainer; (g) Referee;", [], (.fact "(e) Second; (f) Trainer; (g) Referee;"), .nonoperative, 260292⟩,
  -- (h) Judge; (i) Timekeeper; (j) Physician;
  ⟨.statement, "", .yes, .no, "(h) Judge; (i) Timekeeper; (j) Physician;", [], (.fact "(h) Judge; (i) Timekeeper; (j) Physician;"), .nonoperative, 260293⟩,
  -- or (k) Scorekeeper. (2) Any false statement in an application submitted to the Commission shall be deemed grounds for any of the following:
  ⟨.construction, "or (k) Scorekeeper. (2) Any false statement in an application submitted to the Commission", .yes, .no, "shall be deemed grounds for any of the following", [], (.fact "shall be deemed grounds for any of the following"), .review, 260294⟩,
  -- (a) denial of the application; (b) if the license has already been issued, immediate revocation of the license followed by hearing upon request;
  ⟨.statement, "", .yes, .no, "(a) denial of the application; (b) if the license has already been issued, immediate revocation of the license followed by hearing upon request;", [], (.fact "(a) denial of the application; (b) if the license has already been issued, immediate revocation of the license followed by hearing upon request;"), .nonoperative, 260295⟩,
  -- (c) referral of the matter to the appropriate law enforcement authority for prosecution.
  ⟨.statement, "", .yes, .no, "(c) referral of the matter to the appropriate law enforcement authority for prosecution.", [], (.fact "(c) referral of the matter to the appropriate law enforcement authority for prosecution."), .nonoperative, 260296⟩,
  -- (3) All applications for licensure shall be accompanied by a government issued identification bearing the applicant's photograph.
  ⟨.duty, "All applications for licensure", .yes, .no, "be accompanied by a government issued identification bearing the applicant's photograph", [], (.fact "be accompanied by a government issued identification bearing the applicant's photograph"), .review, 260297⟩,
  -- Before issuing a license, the Commission or its staff may, when deemed appropriate, require an applicant to provide proof of their identity in addition to that required under the applicable licensing requirements.
  ⟨.permission, "the Commission or its staff", (.both (.fact "Before issuing a license") (.fact "when deemed appropriate")), .no, "require an applicant to provide proof of their identity in addition to that required under the applicable licensing requirements", [], (.fact "require an applicant to provide proof of their identity in addition to that required under the applicable licensing requirements"), .review, 260298⟩,
  -- (4) The Commission may require an applicant to appear before the Commission to answer questions or provide documents in conjunction with an application for a license in addition to those required under the applicable licensing requirements.
  ⟨.permission, "The Commission", .yes, .no, "require an applicant to appear before the Commission to answer questions or provide documents in conjunction with an application for a license in addition to those required under the applicable licensing requirements", [], (.fact "require an applicant to appear before the Commission to answer questions or provide documents in conjunction with an application for a license in addition to those required under the applicable licensing requirements"), .review, 260299⟩,
  -- 0DVV 5HJLVWHU (5) The fee for issuance or renewal of a license shall be included with the application as provided by M.G.L. c. 7, § 3B.
  ⟨.duty, "0DVV 5HJLVWHU (5) The fee for issuance or renewal of a license", .yes, .no, "be included with the application as provided by M.G.L. c. 7, § 3B", [], (.fact "be included with the application as provided by M.G.L. c. 7, § 3B"), .review, 260300⟩,
  -- (6) All licenses issued pursuant to 523 CMR 6.00 except for professional or amateur unarmed combatant licenses under 523 CMR 6.01(6)(a) shall be valid for 12 months from the date of issuance unless otherwise suspended or revoked by the Commission.
  ⟨.construction, "All licenses issued pursuant to 523 CMR 6.00", .yes, (.either (.fact "except for professional or amateur unarmed combatant licenses under 523 CMR 6.01(6)(a)") (.fact "unless otherwise suspended or revoked by the Commission")), "be valid for 12 months from the date of issuance", [], (.fact "be valid for 12 months from the date of issuance"), .review, 260301⟩,
  -- Professional or amateur unarmed combatant licenses are valid for one event only.
  ⟨.statement, "", .yes, .no, "Professional or amateur unarmed combatant licenses are valid for one event only.", [], (.fact "Professional or amateur unarmed combatant licenses are valid for one event only."), .nonoperative, 260302⟩,
  -- The renewal of anylicense is not automatic.
  ⟨.statement, "", .yes, .no, "The renewal of anylicense is not automatic.", [], (.fact "The renewal of anylicense is not automatic."), .nonoperative, 260303⟩,
  -- The Commission will consider the applicant's past performance and abilities in evaluating an application for renewal.
  ⟨.procedure, "The Commission", .yes, .no, "consider the applicant's past performance and abilities in evaluating an application for renewal", [], (.fact "consider the applicant's past performance and abilities in evaluating an application for renewal"), .review, 260304⟩,
  -- (a) License Extension - Military Service.
  ⟨.statement, "", .yes, .no, "(a) License Extension - Military Service.", [], (.fact "(a) License Extension - Military Service."), .nonoperative, 260305⟩,
  -- If the licensee is on active duty with the armed forces of the United States, as defined in M.G.L. c. 4, § 7 clause forty-third, the license shall remain valid until the licensee is released from active duty and for a period of not less than 90 days following that release.
  ⟨.duty, "as defined in M.G.L. c. 4, § 7 clause forty-third, the license", (.fact "If the licensee is on active duty with the armed forces of the United States"), .no, "remain valid until the licensee is released from active duty and for a period of not less than 90 days following that release", [⟨"not less than 90 days",.ge,90,1,"day"⟩], (.fact "remain valid until the licensee is released from active duty and for a period of not less than 90 days following that release"), .review, 260306⟩,
  -- For 523 CMR 6.01(6)(a) to apply, the licensee must be given an Honorable Discharge, a General Discharge, or an Under Other than Honorable Conditions (UOTHC) Discharge as noted on their discharge and separation papers.
  ⟨.duty, "For 523 CMR 6.01(6)(a) to apply, the licensee", .yes, (.fact "Other than Honorable Conditions (UOTHC) Discharge as noted on their discharge and separation papers"), "be given an Honorable Discharge, a General Discharge, or an Under", [], (.fact "be given an Honorable Discharge, a General Discharge, or an Under"), .review, 260307⟩
]
def art14653p1 : Array Rule := #[
  -- (7) The license holder shall have the responsibility of reporting any change of mailing address, email address, and/or change of circumstance to the Commission.
  ⟨.duty, "The license holder", .yes, .no, "have the responsibility of reporting any change of mailing address, email address, and/or change of circumstance to the Commission", [], (.fact "have the responsibility of reporting any change of mailing address, email address, and/or change of circumstance to the Commission"), .review, 260308⟩,
  -- The information on file at the Commission shall be deemed accurate for purposes of notification unless changed by the license holder.
  ⟨.construction, "The information on file at the Commission", .yes, (.fact "unless changed by the license holder"), "shall be deemed accurate for purposes of notification", [], (.fact "shall be deemed accurate for purposes of notification"), .review, 260309⟩,
  -- (8) In accordance with M.G.L. c. 147, § 35, no license shall be issued to any individual younger than 18 years old except as provided by M.G.L. c. 147, § 39.
  ⟨.duty, "In accordance with M.G.L. c. 147, § 35, no license", .yes, (.fact "except as provided by M.G.L. c. 147, § 39"), "be issued to any individual younger than 18 years old", [], (.fact "be issued to any individual younger than 18 years old"), .review, 260310⟩
]
def art14653 : Article := ⟨14653,"523 CMR 6.01",(art14653p0 ++ art14653p1)⟩

-- 523 CMR 6.02 https://www.mass.gov/regulations/523-CMR-600-licensing-and-registration
def art14654p0 : Array Rule := #[
  -- (1) Prior to issuance of a license, all unarmed combatants shall undergo the physical and medical examinations and tests set forth in 523 CMR 6.02(2).
  ⟨.duty, "Prior to issuance of a license, all unarmed combatants", .yes, .no, "undergo the physical and medical examinations and tests set forth in 523 CMR 6.02(2)", [], (.fact "undergo the physical and medical examinations and tests set forth in 523 CMR 6.02(2)"), .review, 260311⟩,
  -- In addition, the Commission shall have the discretion at any time to order an unarmed combatant to undergo any physical and medical examination or test that may be advisable to protect the unarmed combatant's physical health and safety.
  ⟨.duty, "In addition, the Commission", .yes, .no, "have the discretion at any time to order an unarmed combatant to undergo any physical and medical examination or test that may be advisable to protect the unarmed combatant's physical health and safety", [], (.fact "have the discretion at any time to order an unarmed combatant to undergo any physical and medical examination or test that may be advisable to protect the unarmed combatant's physical health and safety"), .review, 260312⟩,
  -- During such examinations and tests, unarmed combatants must reveal all vital facts relating to the unarmed combatant's physical condition to the examining physician.
  ⟨.duty, "unarmed combatants", (.fact "During such examinations and tests"), .no, "reveal all vital facts relating to the unarmed combatant's physical condition to the examining physician", [], (.fact "reveal all vital facts relating to the unarmed combatant's physical condition to the examining physician"), .review, 260313⟩,
  -- Concealing any vital facts shall be cause for suspension or revocation of the individual's license.
  ⟨.duty, "Concealing any vital facts", .yes, .no, "be cause for suspension or revocation of the individual's license", [], (.fact "be cause for suspension or revocation of the individual's license"), .review, 260314⟩,
  -- (2) License Examinations. As a prerequisite to licensure, all unarmed combatants 18 years of age or older shall provide documentation demonstrating that they have undergone the following medical tests and examinations.
  ⟨.duty, "License Examinations. As a prerequisite to licensure, all unarmed combatants 18 years of age or older", .yes, .no, "provide documentation demonstrating that they have undergone the following medical tests and examinations", [], (.fact "provide documentation demonstrating that they have undergone the following medical tests and examinations"), .review, 260315⟩,
  -- Each test or examination must be performed by a licensed physician within one year of the event for which the license is sought unless a different timeframe is noted.
  ⟨.duty, "Each test or examination", .yes, (.fact "unless a different timeframe is noted"), "be performed by a licensed physician within one year of the event for which the license is sought", [⟨"within one year",.le,1,1,"year"⟩], (.both (.fact "be performed by a licensed physician") (.quantity "elapsed | within one year of the event for which the license is sought" ⟨"within one year",.le,1,1,"year"⟩)), .review, 260316⟩,
  -- The record of each test or examination must include an acknowledgement from the examining physician that they are aware that the individual is an unarmed combatant and that they are physically fit to compete insofar as the specific test or examination pertains.
  ⟨.duty, "The record of each test or examination", .yes, .no, "include an acknowledgement from the examining physician that they are aware that the individual is an unarmed combatant and that they are physically fit to compete insofar as the specific test or examination pertains", [], (.fact "include an acknowledgement from the examining physician that they are aware that the individual is an unarmed combatant and that they are physically fit to compete insofar as the specific test or examination pertains"), .review, 260317⟩,
  -- (a) physical examination to determine whether the unarmed combatant is physically fit to compete;
  ⟨.statement, "", .yes, .no, "(a) physical examination to determine whether the unarmed combatant is physically fit to compete;", [], (.fact "(a) physical examination to determine whether the unarmed combatant is physically fit to compete;"), .nonoperative, 260318⟩,
  -- (b) an electrocardiogram (EKG) within one year of the event for which a first license is sought, then within five years of the event for which every subsequent license is sought;
  ⟨.statement, "", .yes, .no, "(b) an electrocardiogram (EKG) within one year of the event for which a first license is sought, then within five years of the event for which every subsequent license is sought;", [], (.fact "(b) an electrocardiogram (EKG) within one year of the event for which a first license is sought, then within five years of the event for which every subsequent license is sought;"), .nonoperative, 260319⟩,
  -- (c) testing for HIV, Hepatitis BsAG, and Hepatitis Cab;
  ⟨.statement, "", .yes, .no, "(c) testing for HIV, Hepatitis BsAG, and Hepatitis Cab;", [], (.fact "(c) testing for HIV, Hepatitis BsAG, and Hepatitis Cab;"), .nonoperative, 260320⟩,
  -- (d) a dilated eye examination by an optometrist or ophthalmologist.
  ⟨.statement, "", .yes, .no, "(d) a dilated eye examination by an optometrist or ophthalmologist.", [], (.fact "(d) a dilated eye examination by an optometrist or ophthalmologist."), .nonoperative, 260321⟩,
  -- No person who has undergone LASIK surgerymaybe licensed without medical clearance from an optometrist or ophthalmologist;
  ⟨.statement, "", .yes, .no, "No person who has undergone LASIK surgerymaybe licensed without medical clearance from an optometrist or ophthalmologist;", [], (.fact "No person who has undergone LASIK surgerymaybe licensed without medical clearance from an optometrist or ophthalmologist;"), .nonoperative, 260322⟩,
  -- (A person who has undergone LASEK or PRK (photorefractive keratectomy) may be licensed.)
  ⟨.permission, "(A person", (.fact "who has undergone LASEK or PRK (photorefractive keratectomy)"), .no, "be licensed.)", [], (.fact "be licensed.)"), .review, 260323⟩,
  -- (e) a brain CT or brain MRI within five years of the event for which the license is sought.
  ⟨.statement, "", .yes, .no, "(e) a brain CT or brain MRI within five years of the event for which the license is sought.", [], (.fact "(e) a brain CT or brain MRI within five years of the event for which the license is sought."), .nonoperative, 260324⟩,
  -- (3) No earlier than one day prior to a scheduled event, all female fighters shall provide satisfactory proof to a Commission approved physician that they are not pregnant.
  ⟨.ban, "earlier than one day prior to a scheduled event, all female fighters", .yes, .no, "provide satisfactory proof to a Commission approved physician that they are not pregnant", [], (.fact "provide satisfactory proof to a Commission approved physician that they are not pregnant"), .draft, 260325⟩,
  -- (4) The Commission or its designee may refuse to allow anyone other than the unarmed combatant or a manager to submit physical and medical examinations and tests required by 523 CMR 6.02(2).
  ⟨.permission, "The Commission or its designee", .yes, (.fact "other than the unarmed combatant or a manager to submit physical and medical examinations and tests required by 523 CMR 6.02(2)"), "refuse to allow anyone", [], (.fact "refuse to allow anyone"), .review, 260326⟩
]
def art14654 : Article := ⟨14654,"523 CMR 6.02",art14654p0⟩

-- 523 CMR 6.03 https://www.mass.gov/regulations/523-CMR-600-licensing-and-registration
def art14655p0 : Array Rule := #[
  -- A person who engages in unarmed combat as an amateur may apply to become a professional unarmed combatant in Massachusetts by:
  ⟨.permission, "A person", (.fact "who engages in unarmed combat as an amateur"), .no, "apply to become a professional unarmed combatant in Massachusetts by", [], (.fact "apply to become a professional unarmed combatant in Massachusetts by"), .review, 260327⟩,
  -- (1) Filing an application for professional licensure in accordance with 523 CMR 6.01 and 6.02, that includes a professional debut form containing, but not limited to, the following information:
  ⟨.inclusion, "Filing an application for professional licensure in accordance with 523 CMR 6.01 and 6.02", (.fact "that"), .no, "a professional debut form containing, but not limited to, the following information", [], (.fact "a professional debut form containing, but not limited to, the following information"), .review, 260328⟩,
  -- (a) attestation of competency from two individuals with personal knowledge relative to the applicant's training regimen and fitness to compete, signed under the pains and penalties of perjury, at least one of whom must be the combatant's trainer who holds a valid trainer's license issued under 523 CMR 6.00 or by another state Commission;
  ⟨.construction, "attestation of competency from two individuals with personal knowledge relative to the applicant's training regimen and fitness to compete, signed under the pains and penalties of perjury, at least one of whom", .yes, .no, "be the combatant's trainer who holds a valid trainer's license issued under 523 CMR 6.00 or by another state Commission", [], (.fact "be the combatant's trainer who holds a valid trainer's license issued under 523 CMR 6.00 or by another state Commission"), .review, 260329⟩,
  -- (b) record as an amateur; (c) list of all amateur contests including date, location, opponent, and result;
  ⟨.statement, "", .yes, .no, "(b) record as an amateur; (c) list of all amateur contests including date, location, opponent, and result;", [], (.fact "(b) record as an amateur; (c) list of all amateur contests including date, location, opponent, and result;"), .nonoperative, 260330⟩,
  -- and (d) name, address, and contact for both attesting individuals required under 523 CMR 6.03(2)(a).
  ⟨.statement, "", .yes, .no, "and (d) name, address, and contact for both attesting individuals required under 523 CMR 6.03(2)(a).", [], (.fact "and (d) name, address, and contact for both attesting individuals required under 523 CMR 6.03(2)(a)."), .nonoperative, 260331⟩
]
def art14655 : Article := ⟨14655,"523 CMR 6.03",art14655p0⟩

-- 523 CMR 6.04 https://www.mass.gov/regulations/523-CMR-600-licensing-and-registration
def art14656p0 : Array Rule := #[
  -- A person applying for or renewing a license as a promoter shall submit an application on a form provided by the Commission.
  ⟨.duty, "A person applying for or renewing a license as a promoter", .yes, .no, "submit an application on a form provided by the Commission", [], (.fact "submit an application on a form provided by the Commission"), .draft, 260332⟩,
  -- The application for licensure submitted by the applicant shall include:
  ⟨.inclusion, "The application for licensure submitted by the applicant", .yes, .no, "The application for licensure submitted by the applicant shall include:", [], (.fact "The application for licensure submitted by the applicant shall include:"), .review, 260333⟩,
  -- (a) A copy of the bond required pursuant to M.G.L. c. 147, § 34 and 523 CMR 10.01: Surety Bond;
  ⟨.statement, "", .yes, .no, "(a) A copy of the bond required pursuant to M.G.L. c. 147, § 34 and 523 CMR 10.01: Surety Bond;", [], (.fact "(a) A copy of the bond required pursuant to M.G.L. c. 147, § 34 and 523 CMR 10.01: Surety Bond;"), .nonoperative, 260334⟩,
  -- (b) Financial information showing sufficient ability to compensate licensed unarmed combatants, officials, public safety personnel and other necessary participants in a licensed event on a form provided by the Commission;
  ⟨.statement, "", .yes, .no, "(b) Financial information showing sufficient ability to compensate licensed unarmed combatants, officials, public safety personnel and other necessary participants in a licensed event on a form provided by the Commission;", [], (.fact "(b) Financial information showing sufficient ability to compensate licensed unarmed combatants, officials, public safety personnel and other necessary participants in a licensed event on a form provided by the Commission;"), .nonoperative, 260335⟩,
  -- (c) Statement as to knowledge of and experience with the promotion of unarmed combatant contests or exhibitions.
  ⟨.statement, "", .yes, .no, "(c) Statement as to knowledge of and experience with the promotion of unarmed combatant contests or exhibitions.", [], (.fact "(c) Statement as to knowledge of and experience with the promotion of unarmed combatant contests or exhibitions."), .nonoperative, 260336⟩
]
def art14656 : Article := ⟨14656,"523 CMR 6.04",art14656p0⟩

-- 523 CMR 6.05 https://www.mass.gov/regulations/523-CMR-600-licensing-and-registration
def art14657p0 : Array Rule := #[
  -- A person applying for a license as a second shall submit an application on a form provided by the Commission.
  ⟨.duty, "A person applying for a license as a second", .yes, .no, "submit an application on a form provided by the Commission", [], (.fact "submit an application on a form provided by the Commission"), .draft, 260337⟩,
  -- The application for licensure shall detail the applicant's background and experience in unarmed combat.
  ⟨.duty, "The application for licensure", .yes, .no, "detail the applicant's background and experience in unarmed combat", [], (.fact "detail the applicant's background and experience in unarmed combat"), .review, 260338⟩,
  -- The Commission may require an applicant to appear before it for the purpose of reviewing the application.
  ⟨.permission, "The Commission", .yes, .no, "require an applicant to appear before it for the purpose of reviewing the application", [], (.fact "require an applicant to appear before it for the purpose of reviewing the application"), .draft, 260339⟩,
  -- Additionally, a person seeking to tend to cuts and lacerations may be required to demonstrate knowledge relative to the use of permissible coagulants.
  ⟨.permission, "Additionally, a person seeking to tend to cuts and lacerations", .yes, .no, "be required to demonstrate knowledge relative to the use of permissible coagulants", [], (.fact "be required to demonstrate knowledge relative to the use of permissible coagulants"), .review, 260340⟩
]
def art14657 : Article := ⟨14657,"523 CMR 6.05",art14657p0⟩

-- 523 CMR 6.06 https://www.mass.gov/regulations/523-CMR-600-licensing-and-registration
def art14658p0 : Array Rule := #[
  -- A person applying for a license as a manager or trainer shall submit an application on a form provided by the Commission.
  ⟨.duty, "A person applying for a license as a manager or trainer", .yes, .no, "submit an application on a form provided by the Commission", [], (.fact "submit an application on a form provided by the Commission"), .draft, 260341⟩,
  -- The application for licensure shall detail the applicant's background and experience in unarmed combat.
  ⟨.duty, "The application for licensure", .yes, .no, "detail the applicant's background and experience in unarmed combat", [], (.fact "detail the applicant's background and experience in unarmed combat"), .review, 260342⟩,
  -- The Commission may require an applicant to appear before it for the purpose of reviewing the application.
  ⟨.permission, "The Commission", .yes, .no, "require an applicant to appear before it for the purpose of reviewing the application", [], (.fact "require an applicant to appear before it for the purpose of reviewing the application"), .draft, 260343⟩
]
def art14658 : Article := ⟨14658,"523 CMR 6.06",art14658p0⟩

-- 523 CMR 6.07 https://www.mass.gov/regulations/523-CMR-600-licensing-and-registration
def art14659p0 : Array Rule := #[
  -- A manager or trainer licensed by the Commission may act as a second without having a second's license.
  ⟨.permission, "A manager or trainer licensed by the Commission", .yes, .no, "act as a second without having a second's license", [], (.fact "act as a second without having a second's license"), .review, 260344⟩
]
def art14659 : Article := ⟨14659,"523 CMR 6.07",art14659p0⟩

-- 523 CMR 6.08 https://www.mass.gov/regulations/523-CMR-600-licensing-and-registration
def art14660p0 : Array Rule := #[
  -- To qualify for a license as a referee, judge, timekeeper, scorekeeper or ringside physician, a person must submit an application on a form provided by the Commission demonstrating the following:
  ⟨.duty, "To qualify for a license as a referee, judge, timekeeper, scorekeeper or ringside physician, a person", .yes, .no, "submit an application on a form provided by the Commission demonstrating the following", [], (.fact "submit an application on a form provided by the Commission demonstrating the following"), .review, 260345⟩,
  -- (1) They possess the background and experience necessary to perform the functions of the respective position;
  ⟨.statement, "", .yes, .no, "(1) They possess the background and experience necessary to perform the functions of the respective position;", [], (.fact "(1) They possess the background and experience necessary to perform the functions of the respective position;"), .nonoperative, 260346⟩,
  -- and (2) (for judges and referees only) They are either certified to perform their respective duty by either the Commission or other organization approved by the Commission, or that they hold the same license in good standing in another jurisdiction and have a demonstrated track record of competent work;
  ⟨.statement, "", .yes, .no, "and (2) (for judges and referees only) They are either certified to perform their respective duty by either the Commission or other organization approved by the Commission, or that they hold the same license in good standing in another jurisdiction and have a demonstrated track record of competent work;", [], (.fact "and (2) (for judges and referees only) They are either certified to perform their respective duty by either the Commission or other organization approved by the Commission, or that they hold the same license in good standing in another jurisdiction and have a demonstrated track record of competent work;"), .nonoperative, 260347⟩,
  -- and (3) (for judges and referees only) They have not fought in an unarmed combat event within one year of the date of application.
  ⟨.statement, "", .yes, .no, "and (3) (for judges and referees only) They have not fought in an unarmed combat event within one year of the date of application.", [], (.fact "and (3) (for judges and referees only) They have not fought in an unarmed combat event within one year of the date of application."), .nonoperative, 260348⟩,
  -- An applicant may have been licensed as an unarmed combatant within one year of the application, so long as he or she has not fought within one year of the application;
  ⟨.permission, "An applicant", .yes, .no, "have been licensed as an unarmed combatant within one year of the application, so long as he or she has not fought within one year of the application", [⟨"within one year",.le,1,1,"year"⟩], (.fact "have been licensed as an unarmed combatant within one year of the application, so long as he or she has not fought within one year of the application"), .review, 260349⟩,
  -- and (4) (for ringside physicians only) that they have been licensed to practice medicine for at least three years and remain in good standing with the Massachusetts Board of Registration in Medicine.
  ⟨.statement, "", .yes, .no, "and (4) (for ringside physicians only) that they have been licensed to practice medicine for at least three years and remain in good standing with the Massachusetts Board of Registration in Medicine.", [⟨"at least three years",.ge,3,1,"year"⟩], (.fact "and (4) (for ringside physicians only) that they have been licensed to practice medicine for at least three years and remain in good standing with the Massachusetts Board of Registration in Medicine."), .nonoperative, 260350⟩
]
def art14660 : Article := ⟨14660,"523 CMR 6.08",art14660p0⟩

-- 523 CMR 6.09 https://www.mass.gov/regulations/523-CMR-600-licensing-and-registration
def art14661p0 : Array Rule := #[
  -- A person applying for a license as a matchmaker shall submit an application on a form provided by the Commission.
  ⟨.duty, "A person applying for a license as a matchmaker", .yes, .no, "submit an application on a form provided by the Commission", [], (.fact "submit an application on a form provided by the Commission"), .draft, 260351⟩,
  -- The application for licensure shall detail the applicant's background and experience in unarmed combat.
  ⟨.duty, "The application for licensure", .yes, .no, "detail the applicant's background and experience in unarmed combat", [], (.fact "detail the applicant's background and experience in unarmed combat"), .review, 260352⟩,
  -- Further, where possible, the application shall include a list of all events for which the applicant served as matchmaker dating back either two years or five events.
  ⟨.inclusion, "Further, the application", (.fact "where possible"), .no, "a list of all events for which the applicant served as matchmaker dating back either two years or five events", [], (.fact "a list of all events for which the applicant served as matchmaker dating back either two years or five events"), .review, 260353⟩
]
def art14661 : Article := ⟨14661,"523 CMR 6.09",art14661p0⟩

-- 523 CMR 6.10 https://www.mass.gov/regulations/523-CMR-600-licensing-and-registration
def art14662p0 : Array Rule := #[
  -- Any ring official, any person licensed by the Commission, and any applicant for a license must submit to the Commission any forms, records and statements at the times and manner as directed by the Commission.
  ⟨.duty, "Any ring official, any person licensed by the Commission, and any applicant for a license", .yes, .no, "submit to the Commission any forms, records and statements at the times and manner as directed by the Commission", [], (.fact "submit to the Commission any forms, records and statements at the times and manner as directed by the Commission"), .review, 260354⟩,
  -- Failure to do so may result in denial or revocation of the applicable license.
  ⟨.permission, "Failure to do so", .yes, .no, "result in denial or revocation of the applicable license", [], (.fact "result in denial or revocation of the applicable license"), .review, 260355⟩,
  -- The Commission may also require the applicant to pass a written examination.
  ⟨.permission, "The Commission", .yes, .no, "also require the applicant to pass a written examination", [], (.fact "also require the applicant to pass a written examination"), .draft, 260356⟩
]
def art14662 : Article := ⟨14662,"523 CMR 6.10",art14662p0⟩

-- 523 CMR 6.11 https://www.mass.gov/regulations/523-CMR-600-licensing-and-registration
def art14663p0 : Array Rule := #[
  -- The Commission may deny an application for licensure or renewal of a license if:
  ⟨.permission, "The Commission", (.fact "if"), .no, "deny an application for licensure or renewal of a license", [], (.fact "deny an application for licensure or renewal of a license"), .review, 260357⟩,
  -- (1) it finds that the applicant has performed any act which would, if performed by a licensee, subject the licensee to discipline pursuant to 523 CMR 20.00: Prohibited Acts;
  ⟨.statement, "", .yes, .no, "(1) it finds that the applicant has performed any act which would, if performed by a licensee, subject the licensee to discipline pursuant to 523 CMR 20.00: Prohibited Acts;", [], (.fact "(1) it finds that the applicant has performed any act which would, if performed by a licensee, subject the licensee to discipline pursuant to 523 CMR 20.00: Prohibited Acts;"), .nonoperative, 260358⟩,
  -- Disciplinary Actions or 21.00: Disciplinary Proceedings;
  ⟨.statement, "", .yes, .no, "Disciplinary Actions or 21.00: Disciplinary Proceedings;", [], (.fact "Disciplinary Actions or 21.00: Disciplinary Proceedings;"), .nonoperative, 260359⟩,
  -- (2) pursuant to M.G.L. c. 147, § 35, the Commission is not satisfied that the applicant possesses the ability to safely and competently compete or execute the duties of the position for which they have applied, including a lack of requisite skill for unarmed combatants;
  ⟨.statement, "", .yes, .no, "(2) pursuant to M.G.L. c. 147, § 35, the Commission is not satisfied that the applicant possesses the ability to safely and competently compete or execute the duties of the position for which they have applied, including a lack of requisite skill for unarmed combatants;", [], (.fact "(2) pursuant to M.G.L. c. 147, § 35, the Commission is not satisfied that the applicant possesses the ability to safely and competently compete or execute the duties of the position for which they have applied, including a lack of requisite skill for unarmed combatants;"), .nonoperative, 260360⟩,
  -- (3) it is determined that false information was provided on the application;
  ⟨.statement, "", .yes, .no, "(3) it is determined that false information was provided on the application;", [], (.fact "(3) it is determined that false information was provided on the application;"), .nonoperative, 260361⟩,
  -- (4) the applicant fails to disclose information known to them relative to the medical condition of an unarmed combatant, including themselves, as required by 523 CMR 6.02;
  ⟨.statement, "", .yes, .no, "(4) the applicant fails to disclose information known to them relative to the medical condition of an unarmed combatant, including themselves, as required by 523 CMR 6.02;", [], (.fact "(4) the applicant fails to disclose information known to them relative to the medical condition of an unarmed combatant, including themselves, as required by 523 CMR 6.02;"), .nonoperative, 260362⟩,
  -- (5) (for an unarmed combatant) the applicant has suffered cerebral hemorrhage and has not been cleared by a medical practitioner after subsequent testing satisfactory to the Commission.
  ⟨.statement, "", .yes, .no, "(5) (for an unarmed combatant) the applicant has suffered cerebral hemorrhage and has not been cleared by a medical practitioner after subsequent testing satisfactory to the Commission.", [], (.fact "(5) (for an unarmed combatant) the applicant has suffered cerebral hemorrhage and has not been cleared by a medical practitioner after subsequent testing satisfactory to the Commission."), .nonoperative, 260363⟩
]
def art14663 : Article := ⟨14663,"523 CMR 6.11",art14663p0⟩

-- 523 CMR 6.12 https://www.mass.gov/regulations/523-CMR-600-licensing-and-registration
def art14664p0 : Array Rule := #[
  -- Suspension (1) Any applicant who has been denied a license by the Commission may not file a similar application until one year after denial by the Commission, unless the Commission specifies otherwise at the time of denial.
  ⟨.ban, "Suspension (1) Any applicant", (.fact "who has been denied a license by the Commission"), (.fact "unless the Commission specifies otherwise at the time of denial"), "file a similar application until one year after denial by the Commission", [], (.fact "file a similar application until one year after denial by the Commission"), .review, 260364⟩,
  -- (2) A person who has had their license revoked may not petition for reinstatement or apply for a new license until one year after the revocation.
  ⟨.ban, "A person", (.fact "who has had their license revoked"), .no, "petition for reinstatement or apply for a new license until one year after the revocation", [], (.fact "petition for reinstatement or apply for a new license until one year after the revocation"), .review, 260365⟩,
  -- If the petitioner files a petition for reinstatement after the one year period required pursuant to 523 CMR 6.14(2), and the Commission denies the request, the petitioner may not petition again for reinstatement until one year after the denial unless the Commission specifies otherwise at the time of revocation.
  ⟨.ban, "and the Commission denies the request, the petitioner", (.fact "If the petitioner files a petition for reinstatement after the one year period required pursuant to 523 CMR 6.14(2)"), (.fact "unless the Commission specifies otherwise at the time of revocation"), "petition again for reinstatement until one year after the denial", [], (.fact "petition again for reinstatement until one year after the denial"), .review, 260366⟩,
  -- (3) A person who has had their license suspended for a period of one year or less may not file a petition for reinstatement or an application for a new license until the period of the suspension has expired unless the Commission specifies otherwise at the time of suspension.
  ⟨.ban, "A person", (.fact "who has had their license suspended for a period of one year or less"), (.fact "unless the Commission specifies otherwise at the time of suspension"), "file a petition for reinstatement or an application for a new license until the period of the suspension has expired", [⟨"one year or less",.le,1,1,"year"⟩], (.fact "file a petition for reinstatement or an application for a new license until the period of the suspension has expired"), .review, 260367⟩,
  -- (4) The Commission may deny a petition or application that is not filed in accordance with 523 CMR 6.00 without a hearing.
  ⟨.permission, "The Commission", .yes, .no, "deny a petition or application that is not filed in accordance with 523 CMR 6.00 without a hearing", [], (.fact "deny a petition or application that is not filed in accordance with 523 CMR 6.00 without a hearing"), .review, 260368⟩
]
def art14664 : Article := ⟨14664,"523 CMR 6.12",art14664p0⟩

-- 523 CMR 6.13 https://www.mass.gov/regulations/523-CMR-600-licensing-and-registration
def art14665p0 : Array Rule := #[
  -- The expiration of a license does not deprive the Commission of jurisdiction to:
  ⟨.statement, "", .yes, .no, "The expiration of a license does not deprive the Commission of jurisdiction to:", [], (.fact "The expiration of a license does not deprive the Commission of jurisdiction to:"), .nonoperative, 260369⟩,
  -- (1) Proceed with an investigation of the licensee;
  ⟨.statement, "", .yes, .no, "(1) Proceed with an investigation of the licensee;", [], (.fact "(1) Proceed with an investigation of the licensee;"), .nonoperative, 260370⟩,
  -- (2) Proceed with an action or disciplinary proceeding against the licensee;
  ⟨.statement, "", .yes, .no, "(2) Proceed with an action or disciplinary proceeding against the licensee;", [], (.fact "(2) Proceed with an action or disciplinary proceeding against the licensee;"), .nonoperative, 260371⟩,
  -- (3) Render a decision to suspend or revoke the license;
  ⟨.statement, "", .yes, .no, "(3) Render a decision to suspend or revoke the license;", [], (.fact "(3) Render a decision to suspend or revoke the license;"), .nonoperative, 260372⟩,
  -- or (4) Otherwise discipline the licensee.
  ⟨.statement, "", .yes, .no, "or (4) Otherwise discipline the licensee.", [], (.fact "or (4) Otherwise discipline the licensee."), .nonoperative, 260373⟩,
  -- REGULATORY AUTHORITY 523 CMR 6.00: M.G.L. c. 147, § 46.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 523 CMR 6.00: M.G.L. c. 147, § 46.", [], (.fact "REGULATORY AUTHORITY 523 CMR 6.00: M.G.L. c. 147, § 46."), .nonoperative, 260374⟩
]
def art14665 : Article := ⟨14665,"523 CMR 6.13",art14665p0⟩

-- 523 CMR 7.01 https://www.mass.gov/regulations/523-CMR-700-medical-advisory-board
def art14666p0 : Array Rule := #[
  -- In acknowledgment of the diverse health and safety issues surrounding unarmed combative sports, in an effort to further enhance the safety of all participants in the sports in Massachusetts, the Commission shall establish a Medical Advisory Board to assist and advise it relative to all medical issues.
  ⟨.duty, "In acknowledgment of the diverse health and safety issues surrounding unarmed combative sports, in an effort to further enhance the safety of all participants in the sports in Massachusetts, the Commission", .yes, .no, "establish a Medical Advisory Board to assist and advise it relative to all medical issues", [], (.fact "establish a Medical Advisory Board to assist and advise it relative to all medical issues"), .review, 260375⟩,
  -- To those ends, the Board shall be established and function subject to the following:
  ⟨.duty, "To those ends, the Board", (.fact "subject to the following"), .no, "be established and function", [], (.fact "be established and function"), .review, 260376⟩,
  -- (1) The Board shall consist of at least three members to be appointed by majority vote of the Commission, all of whom shall be licensed physicians or licensed medical professionals.
  ⟨.construction, "The Board", .yes, .no, "consist of at least three members to be appointed by majority vote of the Commission, all of whom shall be licensed physicians or licensed medical professionals", [], (.fact "consist of at least three members to be appointed by majority vote of the Commission, all of whom shall be licensed physicians or licensed medical professionals"), .review, 260377⟩,
  -- Each member shall be appointed to serve for a term of two years and shall serve at the pleasure of the Commission.
  ⟨.duty, "Each member", .yes, .no, "be appointed to serve for a term of two years and shall serve at the pleasure of the Commission", [], (.both (.fact "be appointed to serve for a term of two years") (.fact "serve at the pleasure of the Commission")), .review, 260378⟩,
  -- The Commission shall designate one member as chairman of the Board.
  ⟨.duty, "The Commission", .yes, .no, "designate one member as chairman of the Board", [], (.fact "designate one member as chairman of the Board"), .draft, 260379⟩,
  -- (2) The Board shall attend at least one regularly scheduled Commission meeting per year.
  ⟨.duty, "The Board", .yes, .no, "attend at least one regularly scheduled Commission meeting per year", [], (.fact "attend at least one regularly scheduled Commission meeting per year"), .draft, 260380⟩,
  -- (3) The Board shall apprise the Commission of all contemporary, appropriate medical standards for the physical and mental examination of unarmed combatants necessary for licensure.
  ⟨.duty, "The Board", .yes, .no, "apprise the Commission of all contemporary, appropriate medical standards for the physical and mental examination of unarmed combatants necessary for licensure", [], (.fact "apprise the Commission of all contemporary, appropriate medical standards for the physical and mental examination of unarmed combatants necessary for licensure"), .review, 260381⟩,
  -- (4) The Board shall advise the Commission as to the physical fitness of an unarmed combatant, if requested.
  ⟨.duty, "The Board", (.fact "if requested"), .no, "advise the Commission as to the physical fitness of an unarmed combatant", [], (.fact "advise the Commission as to the physical fitness of an unarmed combatant"), .draft, 260382⟩,
  -- (5) The Board shall review the manner in which the Commission accepts and reviews medical records required to be submitted to the Commission and make recommendations for improvement, if requested.
  ⟨.duty, "The Board", (.fact "if requested"), .no, "review the manner in which the Commission accepts and reviews medical records required to be submitted to the Commission and make recommendations for improvement", [], (.fact "review the manner in which the Commission accepts and reviews medical records required to be submitted to the Commission and make recommendations for improvement"), .review, 260383⟩,
  -- (6) The Board shall review 523 CMR and/or the Commission's practices and make any recommendations which it deems necessary to protect the health and welfare of unarmed combatants in the Commonwealth of Massachusetts.
  ⟨.duty, "The Board", .yes, .no, "review 523 CMR and/or the Commission's practices and make any recommendations which it deems necessary to protect the health and welfare of unarmed combatants in the Commonwealth of Massachusetts", [], (.fact "review 523 CMR and/or the Commission's practices and make any recommendations which it deems necessary to protect the health and welfare of unarmed combatants in the Commonwealth of Massachusetts"), .review, 260384⟩,
  -- (7) Any action taken by the Board must be approved by majority vote.
  ⟨.duty, "Any action taken by the Board", .yes, .no, "be approved by majority vote", [], (.fact "be approved by majority vote"), .review, 260385⟩,
  -- (8) In addition to attending one regular Commission meeting per year under 523 CMR 7.01(2), the Board shall meet at least once a year in order to fulfill its duties listed in 523 CMR 7.01(1) through (7).
  ⟨.duty, "In addition to attending one regular Commission meeting per year under 523 CMR 7.01(2), the Board", .yes, .no, "meet at least once a year in order to fulfill its duties listed in 523 CMR 7.01(1) through (7)", [], (.fact "meet at least once a year in order to fulfill its duties listed in 523 CMR 7.01(1) through (7)"), .review, 260386⟩,
  -- The Board shall also convene at any time requested by the Commission and review any issue forwarded to it by the Commission.
  ⟨.duty, "The Board", .yes, .no, "also convene at any time requested by the Commission and review any issue forwarded to it by the Commission", [], (.fact "also convene at any time requested by the Commission and review any issue forwarded to it by the Commission"), .review, 260387⟩,
  -- REGULATORY AUTHORITY 523 CMR 7.00: M.G.L. c. 147, § 46.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 523 CMR 7.00: M.G.L. c. 147, § 46.", [], (.fact "REGULATORY AUTHORITY 523 CMR 7.00: M.G.L. c. 147, § 46."), .nonoperative, 260388⟩,
  -- 1/27/17 (Mass. Register #1331)
  ⟨.statement, "", .yes, .no, "1/27/17 (Mass. Register #1331)", [], (.fact "1/27/17 (Mass. Register #1331)"), .nonoperative, 260389⟩
]
def art14666 : Article := ⟨14666,"523 CMR 7.01",art14666p0⟩

-- 523 CMR 8.01 https://www.mass.gov/regulations/523-CMR-800-identification-cards-for-professional-boxing-and-mixed-martial-arts
def art14667p0 : Array Rule := #[
  -- Falsification or Misuse of Identification Card
  ⟨.statement, "", .yes, .no, "Falsification or Misuse of Identification Card", [], (.fact "Falsification or Misuse of Identification Card"), .nonoperative, 260390⟩,
  -- (1) The Commission will issue an identification card for the purpose of registration pursuant to the Professional Boxing Safety Act of 1996, 15 U.S.C. §§ 6301 et. seq., to each professional boxer who so applies.
  ⟨.procedure, "The Commission", .yes, .no, "an identification card for the purpose of registration pursuant to the Professional Boxing Safety Act of 1996, 15 U.S.C. §§ 6301 et. seq., to each professional boxer who so applies", [], (.fact "an identification card for the purpose of registration pursuant to the Professional Boxing Safety Act of 1996, 15 U.S.C. §§ 6301 et. seq., to each professional boxer who so applies"), .review, 260391⟩,
  -- The Commission will also issue an identification card for the purpose of registration to each professional mixed martial arts combatant who so applies.
  ⟨.procedure, "The Commission", .yes, .no, "also issue an identification card for the purpose of registration to each professional mixed martial arts combatant who so applies", [], (.fact "also issue an identification card for the purpose of registration to each professional mixed martial arts combatant who so applies"), .review, 260392⟩,
  -- The boxer or mixed martial arts combatant shall provide a recent photograph for the identification card and any other information that is requested by the Commission.
  ⟨.duty, "The boxer or mixed martial arts combatant", .yes, .no, "provide a recent photograph for the identification card and any other information that is requested by the Commission", [], (.fact "provide a recent photograph for the identification card and any other information that is requested by the Commission"), .review, 260393⟩,
  -- After an identification card is issued, the boxer or mixed martial arts combatant shall provide any information for the identification card that is requested by the Commission, including, but not limited to, a new or more recent photograph.
  ⟨.duty, "the boxer or mixed martial arts combatant", (.fact "After an identification card is issued"), .no, "provide any information for the identification card that is requested by the Commission, including, but not limited to, a new or more recent photograph", [], (.fact "provide any information for the identification card that is requested by the Commission, including, but not limited to, a new or more recent photograph"), .review, 260394⟩,
  -- Identification cards must be renewed every four years.
  ⟨.duty, "Identification cards", .yes, .no, "be renewed every four years", [], (.fact "be renewed every four years"), .review, 260395⟩,
  -- (2) An identification card may not be substituted for the license to engage in unarmed combat.
  ⟨.ban, "An identification card", .yes, .no, "be substituted for the license to engage in unarmed combat", [], (.fact "be substituted for the license to engage in unarmed combat"), .review, 260396⟩,
  -- (3) A boxer or mixed martial arts combatant shall present their identification card to the Commission's representative at the scheduled weigh-in for a contest or exhibition and at any other time ordered by the Commission or its representative.
  ⟨.duty, "A boxer or mixed martial arts combatant", .yes, .no, "present their identification card to the Commission's representative at the scheduled weigh-in for a contest or exhibition and at any other time ordered by the Commission or its representative", [], (.fact "present their identification card to the Commission's representative at the scheduled weigh-in for a contest or exhibition and at any other time ordered by the Commission or its representative"), .review, 260397⟩,
  -- The Commission or its designee may prohibit a boxer or mixed martial artist from participating in a scheduled contest if they fail to present the card.
  ⟨.permission, "The Commission or its designee", (.fact "if they fail to present the card"), .no, "prohibit a boxer or mixed martial artist from participating in a scheduled contest", [], (.fact "prohibit a boxer or mixed martial artist from participating in a scheduled contest"), .review, 260398⟩,
  -- (4) A person licensed by the Commission is subject to disciplinary action by the Commission if the person knowingly:
  ⟨.scope, "A person licensed by the Commission", (.fact "if the person knowingly"), .no, "disciplinary action by the Commission", [], (.fact "disciplinary action by the Commission"), .review, 260399⟩,
  -- (a) Provides false information for an identification card or falsifies or attempts to falsify an identification card, or aids in such acts;
  ⟨.statement, "", .yes, .no, "(a) Provides false information for an identification card or falsifies or attempts to falsify an identification card, or aids in such acts;", [], (.fact "(a) Provides false information for an identification card or falsifies or attempts to falsify an identification card, or aids in such acts;"), .nonoperative, 260400⟩,
  -- (b) Uses or attempts to use an identification card in an unlawful manner or in a manner that is not in the best interests of unarmed combat, or aids in such use;
  ⟨.statement, "", .yes, .no, "(b) Uses or attempts to use an identification card in an unlawful manner or in a manner that is not in the best interests of unarmed combat, or aids in such use;", [], (.fact "(b) Uses or attempts to use an identification card in an unlawful manner or in a manner that is not in the best interests of unarmed combat, or aids in such use;"), .nonoperative, 260401⟩,
  -- or (c) Otherwise violates the provisions of 523 CMR 8.00.
  ⟨.statement, "", .yes, .no, "or (c) Otherwise violates the provisions of 523 CMR 8.00.", [], (.fact "or (c) Otherwise violates the provisions of 523 CMR 8.00."), .nonoperative, 260402⟩,
  -- REGULATORY AUTHORITY 523 CMR 8.00: M.G.L. c. 147, § 46.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 523 CMR 8.00: M.G.L. c. 147, § 46.", [], (.fact "REGULATORY AUTHORITY 523 CMR 8.00: M.G.L. c. 147, § 46."), .nonoperative, 260403⟩,
  -- 0DVV 5HJLVWHU
  ⟨.statement, "", .yes, .no, "0DVV 5HJLVWHU", [], (.fact "0DVV 5HJLVWHU"), .nonoperative, 260404⟩
]
def art14667 : Article := ⟨14667,"523 CMR 8.01",art14667p0⟩

-- 523 CMR 9.01 https://www.mass.gov/regulations/523-CMR-900-contracts-and-financial-arrangements-in-professional-unarmed-combat
def art14668p0 : Array Rule := #[
  -- (1) No amateur unarmed combatant may enter into a management contract.
  ⟨.ban, "amateur unarmed combatant", .yes, .no, "enter into a management contract", [], (.fact "enter into a management contract"), .draft, 260405⟩,
  -- The Commission may refuse to honor a contract between a manager and an unarmed combatant unless it is filed with the Commission at least 72 hours before a scheduled contest or exhibition and it complies with the requirements of 523 CMR 9.00.
  ⟨.permission, "The Commission", .yes, (.fact "unless it is filed with the Commission at least 72 hours before a scheduled contest or exhibition and it complies with the requirements of 523 CMR 9.00"), "refuse to honor a contract between a manager and an unarmed combatant", [⟨"at least 72 hours",.ge,72,1,"hour"⟩], (.fact "refuse to honor a contract between a manager and an unarmed combatant"), .review, 260406⟩,
  -- The Commission will not honor a contract between a manager and an unarmed combatant if the term of the contract is for a period of more than three years.
  ⟨.ban, "The Commission", (.fact "if the term of the contract is for a period of more than three years"), .no, "honor a contract between a manager and an unarmed combatant", [⟨"more than three years",.gt,3,1,"year"⟩], (.fact "honor a contract between a manager and an unarmed combatant"), .review, 260407⟩,
  -- (2) A manager may not contract to receive the services of an unarmed combatant under their management for a contest or exhibition which is scheduled to take place after the expiration of the contract.
  ⟨.ban, "A manager", .yes, .no, "contract to receive the services of an unarmed combatant under their management for a contest or exhibition which is scheduled to take place after the expiration of the contract", [], (.fact "contract to receive the services of an unarmed combatant under their management for a contest or exhibition which is scheduled to take place after the expiration of the contract"), .review, 260408⟩,
  -- (3) The Commission may honor a contract that is not executed and notarized on a form provided by the Commission if the terms of the contract comply with the requirements of 523 CMR 9.01.
  ⟨.permission, "The Commission", (.fact "if the terms of the contract comply with the requirements of 523 CMR 9.01"), .no, "honor a contract that is not executed and notarized on a form provided by the Commission", [], (.fact "honor a contract that is not executed and notarized on a form provided by the Commission"), .review, 260409⟩,
  -- If the terms of the contract exceed the limitations contained in 523 CMR 9.01, the Commission may honor the contract to the extent of those limitations.
  ⟨.permission, "the Commission", (.fact "If the terms of the contract exceed the limitations contained in 523 CMR 9.01"), .no, "honor the contract to the extent of those limitations", [], (.fact "honor the contract to the extent of those limitations"), .draft, 260410⟩,
  -- (4) A manager may not negotiate or sign for contests or exhibitions for an unarmed combatant who is not under contract to him or her.
  ⟨.ban, "A manager", .yes, .no, "negotiate or sign for contests or exhibitions for an unarmed combatant who is not under contract to him or her", [], (.fact "negotiate or sign for contests or exhibitions for an unarmed combatant who is not under contract to him or her"), .review, 260411⟩,
  -- An unarmed combatant who does not have a contract with a licensed manager must sign for his or her own contest or exhibition and sign the receipt for his own purse.
  ⟨.duty, "An unarmed combatant", (.fact "who does not have a contract with a licensed manager"), .no, "sign for his or her own contest or exhibition and sign the receipt for his own purse", [], (.fact "sign for his or her own contest or exhibition and sign the receipt for his own purse"), .review, 260412⟩,
  -- (5) A manager or managers may not participate separately or collectively in more than 33% of the earnings of the unarmed combatant in the ring.
  ⟨.ban, "A manager or managers", .yes, .no, "participate separately or collectively in more than 33% of the earnings of the unarmed combatant in the ring", [], (.fact "participate separately or collectively in more than 33% of the earnings of the unarmed combatant in the ring"), .review, 260413⟩
]
def art14668 : Article := ⟨14668,"523 CMR 9.01",art14668p0⟩

-- 523 CMR 9.02 https://www.mass.gov/regulations/523-CMR-900-contracts-and-financial-arrangements-in-professional-unarmed-combat
def art14669p0 : Array Rule := #[
  -- Holding Certain Financial Interests An unarmed combatant may not have a promoter or any of its members, stockholders, officials, matchmakers or assistant matchmakers:
  ⟨.ban, "Holding Certain Financial Interests An unarmed combatant", .yes, .no, "have a promoter or any of its members, stockholders, officials, matchmakers or assistant matchmakers", [], (.fact "have a promoter or any of its members, stockholders, officials, matchmakers or assistant matchmakers"), .review, 260414⟩,
  -- (1) Act directly or indirectly as his or her manager;
  ⟨.statement, "", .yes, .no, "(1) Act directly or indirectly as his or her manager;", [], (.fact "(1) Act directly or indirectly as his or her manager;"), .nonoperative, 260415⟩,
  -- or (2) Hold any financial interest in his or her management or their earnings from contests or exhibitions.
  ⟨.statement, "", .yes, .no, "or (2) Hold any financial interest in his or her management or their earnings from contests or exhibitions.", [], (.fact "or (2) Hold any financial interest in his or her management or their earnings from contests or exhibitions."), .nonoperative, 260416⟩
]
def art14669 : Article := ⟨14669,"523 CMR 9.02",art14669p0⟩

-- 523 CMR 9.03 https://www.mass.gov/regulations/523-CMR-900-contracts-and-financial-arrangements-in-professional-unarmed-combat
def art14670p0 : Array Rule := #[
  -- (1) Unless given leave by the Commission to do otherwise, the bout agreement between a promoter and an unarmed combatant must be executed on a form provided by the Commission.
  ⟨.duty, "the bout agreement between a promoter and an unarmed combatant", .yes, (.fact "Unless given leave by the Commission to do otherwise"), "be executed on a form provided by the Commission", [], (.fact "be executed on a form provided by the Commission"), .review, 260417⟩,
  -- 1/27/17 (Mass. Register #1331) (2) A bout agreement which provides that an unarmed combatant is to pay for the services of his or her opponent is prohibited.
  ⟨.ban, "1/27/17 (Mass. Register #1331) (2) A bout agreement", (.fact "which provides that an unarmed combatant is to pay for the services of his or her opponent"), .no, "1/27/17 (Mass. Register #1331) (2) A bout agreement which provides that an unarmed combatant is to pay for the services of his or her opponent is prohibited.", [], (.fact "1/27/17 (Mass. Register #1331) (2) A bout agreement which provides that an unarmed combatant is to pay for the services of his or her opponent is prohibited."), .review, 260418⟩,
  -- (3) The Commission will not recognize bout agreements that violate 15 U.S.C.A. § 6307b.
  ⟨.ban, "The Commission", .yes, .no, "recognize bout agreements that violate 15 U.S.C.A. § 6307b", [], (.fact "recognize bout agreements that violate 15 U.S.C.A. § 6307b"), .review, 260419⟩
]
def art14670 : Article := ⟨14670,"523 CMR 9.03",art14670p0⟩

-- 523 CMR 9.04 https://www.mass.gov/regulations/523-CMR-900-contracts-and-financial-arrangements-in-professional-unarmed-combat
def art14671p0 : Array Rule := #[
  -- (1) A bout agreement between a promoter and an unarmed combatant must be placed on file with the Commission at least three working days before the program unless the Commission or its designee gives special approval for filing the bout agreement closer to the time of weighing in.
  ⟨.duty, "A bout agreement between a promoter and an unarmed combatant", .yes, (.fact "unless the Commission or its designee gives special approval for filing the bout agreement closer to the time of weighing in"), "be placed on file with the Commission at least three working days before the program", [], (.fact "be placed on file with the Commission at least three working days before the program"), .review, 260420⟩,
  -- (2) Contracts for the sale, lease or other exploitation of the television, pay-per-view, motion picture or other broadcasting rights of an event must be filed with the Commission at least 48 hours prior to the event in accordance with M.G.L. c. 147, § 40.
  ⟨.duty, "Contracts for the sale, lease or other exploitation of the television, pay-per-view, motion picture or other broadcasting rights of an event", .yes, .no, "be filed with the Commission at least 48 hours prior to the event in accordance with M.G.L. c. 147, § 40", [⟨"at least 48 hours",.ge,48,1,"hour"⟩], (.fact "be filed with the Commission at least 48 hours prior to the event in accordance with M.G.L. c. 147, § 40"), .review, 260421⟩
]
def art14671 : Article := ⟨14671,"523 CMR 9.04",art14671p0⟩

-- 523 CMR 9.05 https://www.mass.gov/regulations/523-CMR-900-contracts-and-financial-arrangements-in-professional-unarmed-combat
def art14672p0 : Array Rule := #[
  -- Manager (1) A promoter licensed by the Commission shall not directly or indirectly make any loan or advance to an unarmed combatant or a manager without the express written permission of the Commission.
  ⟨.ban, "Manager (1) A promoter licensed by the Commission", .yes, .no, "directly or indirectly make any loan or advance to an unarmed combatant or a manager without the express written permission of the Commission", [], (.fact "directly or indirectly make any loan or advance to an unarmed combatant or a manager without the express written permission of the Commission"), .review, 260422⟩,
  -- (2) A promoter shall not, directly or indirectly, create any indebtedness that becomes the obligation of an unarmed combatant or a manager unless the promoter has the express written permission of the Commission for that action.
  ⟨.ban, "A promoter", .yes, (.fact "unless the promoter has the express written permission of the Commission for that action"), "directly or indirectly, create any indebtedness that becomes the obligation of an unarmed combatant or a manager", [], (.fact "directly or indirectly, create any indebtedness that becomes the obligation of an unarmed combatant or a manager"), .review, 260423⟩
]
def art14672 : Article := ⟨14672,"523 CMR 9.05",art14672p0⟩

-- 523 CMR 9.06 https://www.mass.gov/regulations/523-CMR-900-contracts-and-financial-arrangements-in-professional-unarmed-combat
def art14673p0 : Array Rule := #[
  -- An unarmed combatant who fails to appear for and participate in a contest or exhibition in which they signed a bout agreement to appear, without a written excuse determined to be valid by the Commission or a certificate from a physician approved by the Commission in case of physical disability, is subject to disciplinary action.
  ⟨.scope, "An unarmed combatant", (.fact "who fails to appear for and participate in a contest or exhibition in which they signed a bout agreement to appear, without a written excuse determined to be valid by the Commission or a certificate from a physician approved by the Commission in case of physical disability"), .no, "disciplinary action", [], (.fact "disciplinary action"), .review, 260424⟩,
  -- The Commission will not take action to enforce a bout agreement on behalf of an unarmed combatant that has failed to appear without justification.
  ⟨.ban, "The Commission", .yes, .no, "take action to enforce a bout agreement on behalf of an unarmed combatant that has failed to appear without justification", [], (.fact "take action to enforce a bout agreement on behalf of an unarmed combatant that has failed to appear without justification"), .review, 260425⟩
]
def art14673 : Article := ⟨14673,"523 CMR 9.06",art14673p0⟩

-- 523 CMR 9.07 https://www.mass.gov/regulations/523-CMR-900-contracts-and-financial-arrangements-in-professional-unarmed-combat
def art14674p0 : Array Rule := #[
  -- An unarmed combatant must be paid in full according to his or her bout agreement and no part of his or her remuneration may be withheld except by order of the Commission pursuant to M.G.L. c. 147, § 36, nor may any part of his or her remuneration be returned through arrangement with their manager to any matchmaker or promoter, except as otherwise provided 523 CMR 9.00.
  ⟨.duty, "An unarmed combatant", .yes, (.fact "except by order of the Commission pursuant to M.G.L. c. 147, § 36, nor may any part of his or her remuneration be returned through arrangement with their manager to any matchmaker or promoter, except as otherwise provided 523 CMR 9.00"), "be paid in full according to his or her bout agreement and no part of his or her remuneration may be withheld", [], (.fact "be paid in full according to his or her bout agreement and no part of his or her remuneration may be withheld"), .review, 260426⟩
]
def art14674 : Article := ⟨14674,"523 CMR 9.07",art14674p0⟩

-- 523 CMR 9.08 https://www.mass.gov/regulations/523-CMR-900-contracts-and-financial-arrangements-in-professional-unarmed-combat
def art14675p0 : Array Rule := #[
  -- (1) All payment of purses must be made:
  ⟨.duty, "All payment of purses", .yes, .no, "be made", [], (.fact "be made"), .review, 260427⟩,
  -- (a) Immediately after the contest or exhibition;
  ⟨.statement, "", .yes, .no, "(a) Immediately after the contest or exhibition;", [], (.fact "(a) Immediately after the contest or exhibition;"), .nonoperative, 260428⟩,
  -- or (b) If the unarmed combatant is to receive a percentage of the net receipts, immediately after that percentage is determined, unless otherwise ordered by the Commission.
  ⟨.statement, "", .yes, .no, "or (b) If the unarmed combatant is to receive a percentage of the net receipts, immediately after that percentage is determined, unless otherwise ordered by the Commission.", [], (.fact "or (b) If the unarmed combatant is to receive a percentage of the net receipts, immediately after that percentage is determined, unless otherwise ordered by the Commission."), .nonoperative, 260429⟩,
  -- (2) Beforethe start of a contest or exhibition, the promoter shall pay the Commission, all monies owed to ring officials.
  ⟨.duty, "Beforethe start of a contest or exhibition, the promoter", .yes, .no, "pay the Commission, all monies owed to ring officials", [], (.fact "pay the Commission, all monies owed to ring officials"), .draft, 260430⟩,
  -- (3) Immediately after the contest or exhibition, the Commission or its designee will release the payments to ring officials and will obtain their signatures on a list in which they acknowledge the payment.
  ⟨.procedure, "Immediately after the contest or exhibition, the Commission or its designee", .yes, .no, "release the payments to ring officials and will obtain their signatures on a list in which they acknowledge the payment", [], (.fact "release the payments to ring officials and will obtain their signatures on a list in which they acknowledge the payment"), .review, 260431⟩
]
def art14675 : Article := ⟨14675,"523 CMR 9.08",art14675p0⟩

-- 523 CMR 9.09 https://www.mass.gov/regulations/523-CMR-900-contracts-and-financial-arrangements-in-professional-unarmed-combat
def art14676p0 : Array Rule := #[
  -- promoter (1) At any time before the award of a purse to an unarmed combatant, the Commission may specify any amount which must be retained from the purse of the unarmed combatant and transferred from the promoter to the Commission.
  ⟨.permission, "promoter (1) At any time before the award of a purse to an unarmed combatant, the Commission", .yes, .no, "specify any amount which must be retained from the purse of the unarmed combatant and transferred from the promoter to the Commission", [], (.fact "specify any amount which must be retained from the purse of the unarmed combatant and transferred from the promoter to the Commission"), .review, 260432⟩,
  -- The money transferred to the Commission will not be given to the unarmed combatant until the Commission determines that no penalty will be prescribed pursuant to 523 CMR for any action or condition of the unarmed combatant.
  ⟨.ban, "The money transferred to the Commission", .yes, .no, "be given to the unarmed combatant until the Commission determines that no penalty will be prescribed pursuant to 523 CMR for any action or condition of the unarmed combatant", [], (.fact "be given to the unarmed combatant until the Commission determines that no penalty will be prescribed pursuant to 523 CMR for any action or condition of the unarmed combatant"), .review, 260433⟩,
  -- Any amount so specified is not a limitation upon the amount of a penalty which may be prescribed pursuant to 523 CMR.
  ⟨.permission, "Any amount so specified is not a limitation", (.fact "upon the amount of a penalty which"), .no, "be prescribed pursuant to 523 CMR", [], (.fact "be prescribed pursuant to 523 CMR"), .review, 260434⟩,
  -- (2) If the Commission orders any amount of the purse of the unarmed combatant to be transferred from the promoter to the Commission pursuant to 523 CMR 9.09(1), the promoter shall transfer the money to the Commission by use of a cashier's check made payable to the Commission, unless the Commission approves another method for the transfer of the money.
  ⟨.duty, "the promoter", (.fact "If the Commission orders any amount of the purse of the unarmed combatant to be transferred from the promoter to the Commission pursuant to 523 CMR 9.09(1)"), (.fact "unless the Commission approves another method for the transfer of the money"), "transfer the money to the Commission by use of a cashier's check made payable to the Commission", [], (.fact "transfer the money to the Commission by use of a cashier's check made payable to the Commission"), .draft, 260435⟩
]
def art14676 : Article := ⟨14676,"523 CMR 9.09",art14676p0⟩

-- 523 CMR 9.10 https://www.mass.gov/regulations/523-CMR-900-contracts-and-financial-arrangements-in-professional-unarmed-combat
def art14677p0 : Array Rule := #[
  -- (1) In accordance with M.G.L. c. 147, § 40, every promoter holding or conducting a program shall, before the commencement of the final feature bout of the event, pay to the state treasurer via the Commission a sum equal to 4% of the total gross receipts from the sale of tickets or from admission fees.
  ⟨.duty, "In accordance with M.G.L. c. 147, § 40, every promoter holding or conducting a program", .yes, .no, "before the commencement of the final feature bout of the event, pay to the state treasurer via the Commission a sum equal to 4% of the total gross receipts from the sale of tickets or from admission fees", [], (.fact "before the commencement of the final feature bout of the event, pay to the state treasurer via the Commission a sum equal to 4% of the total gross receipts from the sale of tickets or from admission fees"), .review, 260436⟩,
  -- (2) In accordance with M.G.L. c .147, § 40A, every promoter holding or conducting a program shall, before the commencement of the feature bout of the event, pay to the state treasurer via the Commission, in addition to the payment required under 523 CMR 9.10(1), a sum equal to 1% of the total gross receipts from the sale of tickets or from admission fees, subject to the exceptions and requirements of M.G.L. c. 147, § 40A.
  ⟨.duty, "In accordance with M.G.L. c .147, § 40A, every promoter holding or conducting a program", (.fact "subject to the exceptions and requirements of M.G.L. c. 147, § 40A"), .no, "before the commencement of the feature bout of the event, pay to the state treasurer via the Commission, in addition to the payment required under 523 CMR 9.10(1), a sum equal to 1% of the total gross receipts from the sale of tickets or from admission fees", [], (.fact "before the commencement of the feature bout of the event, pay to the state treasurer via the Commission, in addition to the payment required under 523 CMR 9.10(1), a sum equal to 1% of the total gross receipts from the sale of tickets or from admission fees"), .review, 260437⟩,
  -- REGULATORY AUTHORITY 523 CMR 9.00: M.G.L. c. 147, § 46.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 523 CMR 9.00: M.G.L. c. 147, § 46.", [], (.fact "REGULATORY AUTHORITY 523 CMR 9.00: M.G.L. c. 147, § 46."), .nonoperative, 260438⟩
]
def art14677 : Article := ⟨14677,"523 CMR 9.10",art14677p0⟩

-- 526 CMR 10.01 https://www.mass.gov/regulations/526-CMR-1000-recreational-tramways
def art14678p0 : Array Rule := #[
  -- (1) Scope. (a) 526 CMR 10.00 is promulgated by the Commonwealth of Massachusetts Recreational Tramway Board pursuant to authority granted by M.G.L. c. 143, § 711.
  ⟨.statement, "", .yes, .no, "(1) Scope. (a) 526 CMR 10.00 is promulgated by the Commonwealth of Massachusetts Recreational Tramway Board pursuant to authority granted by M.G.L. c. 143, § 711.", [], (.fact "(1) Scope. (a) 526 CMR 10.00 is promulgated by the Commonwealth of Massachusetts Recreational Tramway Board pursuant to authority granted by M.G.L. c. 143, § 711."), .nonoperative, 260439⟩,
  -- (b) The purpose of 526 CMR 10.00 is to provide standards for the construction, modification, inspection, operation, maintenance and use of Tramways;
  ⟨.purpose, "The", .yes, .no, "526 CMR 10.00 is to provide standards for the construction, modification, inspection, operation, maintenance and use of Tramways", [], (.fact "526 CMR 10.00 is to provide standards for the construction, modification, inspection, operation, maintenance and use of Tramways"), .review, 260440⟩,
  -- for the certification of inspectors thereof, and for the adoption and maintenance of a system of signs to be used by Operators, in order to ensure public safety.
  ⟨.statement, "", .yes, .no, "for the certification of inspectors thereof, and for the adoption and maintenance of a system of signs to be used by Operators, in order to ensure public safety.", [], (.fact "for the certification of inspectors thereof, and for the adoption and maintenance of a system of signs to be used by Operators, in order to ensure public safety."), .nonoperative, 260441⟩,
  -- (c) 526 CMR 10.00 shall apply to tramways as defined by 526 CMR 10.02.
  ⟨.construction, "526 CMR 10.00", .yes, .no, "apply to tramways as defined by 526 CMR 10.02", [], (.fact "apply to tramways as defined by 526 CMR 10.02"), .review, 260442⟩,
  -- (d) All tramways in the Commonwealth are subject to 526 CMR 10.00.
  ⟨.scope, "All tramways in the Commonwealth", .yes, .no, "526 CMR 10.00", [], (.fact "526 CMR 10.00"), .review, 260443⟩,
  -- (2) Definitions. The following words and terms, when used in 526 CMR 10.00, shall have the following meanings unless the context clearly indicates otherwise or the term is redefined for a specific section or purpose.
  ⟨.duty, "Definitions. The following words and terms", (.fact "when used in 526 CMR 10.00"), (.fact "unless the context clearly indicates otherwise or the term is redefined for a specific section or purpose"), "have the following meanings", [], (.fact "have the following meanings"), .review, 260444⟩,
  -- ANSI. American National Standard Institute Safety Requirements for Passenger Ropeways, Aerial Tramways, Aerial Lifts, Surface Lifts, Tows and Conveyors, published most recently as ANSI B77.l-2022.
  ⟨.statement, "", .yes, .no, "ANSI. American National Standard Institute Safety Requirements for Passenger Ropeways, Aerial Tramways, Aerial Lifts, Surface Lifts, Tows and Conveyors, published most recently as ANSI B77.l-2022.", [], (.fact "ANSI. American National Standard Institute Safety Requirements for Passenger Ropeways, Aerial Tramways, Aerial Lifts, Surface Lifts, Tows and Conveyors, published most recently as ANSI B77.l-2022."), .nonoperative, 260445⟩,
  -- ASNT. American Society of Non-destructive Testing.
  ⟨.statement, "", .yes, .no, "ASNT. American Society of Non-destructive Testing.", [], (.fact "ASNT. American Society of Non-destructive Testing."), .nonoperative, 260446⟩,
  -- Attendant. A person who is 16 years of age or older who works under the direction of the Operator and is responsible for loading Riders onto tramways and unloading Riders from tramways.
  ⟨.definition, "Attendant", .yes, .no, "A person who is 16 years of age or older who works under the direction of the Operator and is responsible for loading Riders onto tramways and unloading Riders from tramways", [], (.fact "A person who is 16 years of age or older who works under the direction of the Operator and is responsible for loading Riders onto tramways and unloading Riders from tramways"), .review, 260447⟩,
  -- Board. The Recreational Tramway Board.
  ⟨.definition, "Board", .yes, .no, "The Recreational Tramway Board", [], (.fact "The Recreational Tramway Board"), .review, 260448⟩,
  -- Certified Inspector. A person who has been approved and certified by the Board on a biennial basis to inspect tramways pursuant to M.G.L. c. 143, § 711 and 526 CMR 10.00.
  ⟨.definition, "Certified Inspector", .yes, .no, "A person who has been approved and certified by the Board on a biennial basis to inspect tramways pursuant to M.G.L. c. 143, § 711 and 526 CMR 10.00", [], (.fact "A person who has been approved and certified by the Board on a biennial basis to inspect tramways pursuant to M.G.L. c. 143, § 711 and 526 CMR 10.00"), .review, 260449⟩,
  -- Daily Preoperational Inspection Log.
  ⟨.statement, "", .yes, .no, "Daily Preoperational Inspection Log.", [], (.fact "Daily Preoperational Inspection Log."), .nonoperative, 260450⟩,
  -- A log which is completed by the Operator each day prior to the opening of the Tramway to the public and signed by the Maintenance Mechanic prior to the close of each day of operation.
  ⟨.statement, "", .yes, .no, "A log which is completed by the Operator each day prior to the opening of the Tramway to the public and signed by the Maintenance Mechanic prior to the close of each day of operation.", [], (.fact "A log which is completed by the Operator each day prior to the opening of the Tramway to the public and signed by the Maintenance Mechanic prior to the close of each day of operation."), .nonoperative, 260451⟩,
  -- The Log details all daily inspection requirements set forth in ANSI and in the Manufacturer's Manual and all stoppages over 30 minutes during regular operation.
  ⟨.statement, "", .yes, .no, "The Log details all daily inspection requirements set forth in ANSI and in the Manufacturer's Manual and all stoppages over 30 minutes during regular operation.", [], (.fact "The Log details all daily inspection requirements set forth in ANSI and in the Manufacturer's Manual and all stoppages over 30 minutes during regular operation."), .nonoperative, 260452⟩,
  -- Dynamic Testing Log. A log completed by a Maintenance Mechanic, which details all dynamic testing performed on Tramways.
  ⟨.definition, "Dynamic Testing Log", .yes, .no, "A log completed by a Maintenance Mechanic, which details all dynamic testing performed on Tramways", [], (.fact "A log completed by a Maintenance Mechanic, which details all dynamic testing performed on Tramways"), .review, 260453⟩,
  -- (Mass. Register #1561, 11/21/2025) Employee Training Documentation.
  ⟨.statement, "", .yes, .no, "(Mass. Register #1561, 11/21/2025) Employee Training Documentation.", [], (.fact "(Mass. Register #1561, 11/21/2025) Employee Training Documentation."), .nonoperative, 260454⟩,
  -- Documentation maintained by the Ski Area Operator that details specific training received by Tramway Operators.
  ⟨.statement, "", .yes, .no, "Documentation maintained by the Ski Area Operator that details specific training received by Tramway Operators.", [], (.fact "Documentation maintained by the Ski Area Operator that details specific training received by Tramway Operators."), .nonoperative, 260455⟩,
  -- License. A certificate issued by the Board pursuant to M.G.L. c. 143, § 71K to a Ski Area Operator after the Ski Area Operator's License Application has been submitted to and approved by the Board.
  ⟨.definition, "License", .yes, .no, "A certificate issued by the Board pursuant to M.G.L. c. 143, § 71K to a Ski Area Operator after the Ski Area Operator's License Application has been submitted to and approved by the Board", [], (.fact "A certificate issued by the Board pursuant to M.G.L. c. 143, § 71K to a Ski Area Operator after the Ski Area Operator's License Application has been submitted to and approved by the Board"), .review, 260456⟩,
  -- License Application. A standard form of application, issued by the Board, for a Licensee to operate a Ski Area.
  ⟨.definition, "License Application", .yes, .no, "A standard form of application, issued by the Board, for a Licensee to operate a Ski Area", [], (.fact "A standard form of application, issued by the Board, for a Licensee to operate a Ski Area"), .review, 260457⟩,
  -- Load Zone. The area from the "wait here" sign to a point where the vertical clearance of the lift line is greater than eight feet, measured from the bottom of the chair seat of an open carrier to the terrain or snow surface Maintenance Mechanic.
  ⟨.definition, "Load Zone", (.fact "where the vertical clearance of the lift line is greater than eight feet, measured from the bottom of the chair seat of an open carrier to the terrain or snow surface Maintenance Mechanic"), .no, "The area from the \"wait here\" sign to a point", [⟨"greater than eight feet",.gt,8,1,"feet"⟩], (.fact "The area from the \"wait here\" sign to a point"), .review, 260458⟩,
  -- A person who is trained in the maintenance, Repair, and upkeep of tramways and their components.
  ⟨.statement, "", .yes, .no, "A person who is trained in the maintenance, Repair, and upkeep of tramways and their components.", [], (.fact "A person who is trained in the maintenance, Repair, and upkeep of tramways and their components."), .nonoperative, 260459⟩,
  -- Maintenance Repair Log. A log completed by a Maintenance Mechanic, which details all work performed on the Tramway including reports of components replaced or repaired.
  ⟨.definition, "Maintenance Repair Log", .yes, .no, "A log completed by a Maintenance Mechanic, which details all work performed on the Tramway including reports of components replaced or repaired", [], (.fact "A log completed by a Maintenance Mechanic, which details all work performed on the Tramway including reports of components replaced or repaired"), .review, 260460⟩,
  -- Major Modification. An alteration of the current design of the Tramway resulting in a change in:
  ⟨.definition, "Major Modification", .yes, .no, "An alteration of the current design of the Tramway resulting in a change in", [], (.fact "An alteration of the current design of the Tramway resulting in a change in"), .review, 260461⟩,
  -- (a) The design speed of the system;
  ⟨.statement, "", .yes, .no, "(a) The design speed of the system;", [], (.fact "(a) The design speed of the system;"), .nonoperative, 260462⟩
]
def art14678p1 : Array Rule := #[
  -- (b) The rated capacity by changing the number of carriers, spacing of carriers, or load capacity of carriers;
  ⟨.statement, "", .yes, .no, "(b) The rated capacity by changing the number of carriers, spacing of carriers, or load capacity of carriers;", [], (.fact "(b) The rated capacity by changing the number of carriers, spacing of carriers, or load capacity of carriers;"), .nonoperative, 260463⟩,
  -- (c) The path of the rope; (d) The type of brakes and/or backstop devices or components thereof;
  ⟨.statement, "", .yes, .no, "(c) The path of the rope; (d) The type of brakes and/or backstop devices or components thereof;", [], (.fact "(c) The path of the rope; (d) The type of brakes and/or backstop devices or components thereof;"), .nonoperative, 260464⟩,
  -- (e) The structural arrangements; (f) Power or type of prime mover or auxiliary engine;
  ⟨.statement, "", .yes, .no, "(e) The structural arrangements; (f) Power or type of prime mover or auxiliary engine;", [], (.fact "(e) The structural arrangements; (f) Power or type of prime mover or auxiliary engine;"), .nonoperative, 260465⟩,
  -- or (g) Control system logic. Manufacturer.
  ⟨.statement, "", .yes, .no, "or (g) Control system logic. Manufacturer.", [], (.fact "or (g) Control system logic. Manufacturer."), .nonoperative, 260466⟩,
  -- A person who has responsibility for the manufacture of any Tramway to be installed or sold for use in the Commonwealth.
  ⟨.statement, "", .yes, .no, "A person who has responsibility for the manufacture of any Tramway to be installed or sold for use in the Commonwealth.", [], (.fact "A person who has responsibility for the manufacture of any Tramway to be installed or sold for use in the Commonwealth."), .nonoperative, 260467⟩,
  -- Manufacturer's Bulletins. Documents provided by the Manufacturer to Ski Area Operators regarding alerts and maintenance modifications after a Tramway has been manufactured and installed.
  ⟨.statement, "", .yes, .no, "Manufacturer's Bulletins. Documents provided by the Manufacturer to Ski Area Operators regarding alerts and maintenance modifications after a Tramway has been manufactured and installed.", [], (.fact "Manufacturer's Bulletins. Documents provided by the Manufacturer to Ski Area Operators regarding alerts and maintenance modifications after a Tramway has been manufactured and installed."), .nonoperative, 260468⟩,
  -- Manufacturer's Manual. A document provided by the Manufacturer that details the operational requirements, maintenance requirements and procedures of the Tramway.
  ⟨.statement, "", .yes, .no, "Manufacturer's Manual. A document provided by the Manufacturer that details the operational requirements, maintenance requirements and procedures of the Tramway.", [], (.fact "Manufacturer's Manual. A document provided by the Manufacturer that details the operational requirements, maintenance requirements and procedures of the Tramway."), .nonoperative, 260469⟩,
  -- Manufacturer's Specifications. Specifications set forth in the Manufacturer's Manual.
  ⟨.statement, "", .yes, .no, "Manufacturer's Specifications. Specifications set forth in the Manufacturer's Manual.", [], (.fact "Manufacturer's Specifications. Specifications set forth in the Manufacturer's Manual."), .nonoperative, 260470⟩,
  -- Mechanical Malfunction. Any breakdown that constitutes a failure of a load bearing element, mechanical or electrical failure of a drive or control system component or failure of a restraint system which compromises Tramway safety.
  ⟨.definition, "Mechanical Malfunction", .yes, .no, "Any breakdown that constitutes a failure of a load bearing element, mechanical or electrical failure of a drive or control system component or failure of a restraint system which compromises Tramway safety", [], (.fact "Any breakdown that constitutes a failure of a load bearing element, mechanical or electrical failure of a drive or control system component or failure of a restraint system which compromises Tramway safety"), .review, 260471⟩,
  -- Minor Injury/Illness. Injuries and illnesses which may or may not require emergency first aid or significant treatment, or both, but cannot be otherwise classified as a Serious Injury or illness.
  ⟨.permission, "Minor Injury/Illness. Injuries and illnesses", (.fact "which"), .no, "or may not require emergency first aid or significant treatment, or both, but cannot be otherwise classified as a Serious Injury or illness", [], (.fact "or may not require emergency first aid or significant treatment, or both, but cannot be otherwise classified as a Serious Injury or illness"), .review, 260472⟩,
  -- This category shall include incidents where treatment is limited to such things as the dispensing of over-the-counter medication or plastic adhesive strips, cleansing, rest, and other similar duties or assistance.
  ⟨.inclusion, "This category", (.fact "where treatment is limited to such things as the dispensing of over-the-counter medication or plastic adhesive strips, cleansing, rest, and other similar duties or assistance"), .no, "incidents", [], (.fact "incidents"), .review, 260473⟩,
  -- Minor Modification. Any change that is not a Major Modification and does not alter the structural or operational characteristics of the Tramway or change its performance from that specified in the Manufacturer's design criteria.
  ⟨.definition, "Minor Modification", .yes, .no, "Any change that is not a Major Modification and does not alter the structural or operational characteristics of the Tramway or change its performance from that specified in the Manufacturer's design criteria", [], (.fact "Any change that is not a Major Modification and does not alter the structural or operational characteristics of the Tramway or change its performance from that specified in the Manufacturer's design criteria"), .review, 260474⟩,
  -- Non-destructive Testing (NDT) Report.
  ⟨.statement, "", .yes, .no, "Non-destructive Testing (NDT) Report.", [], (.fact "Non-destructive Testing (NDT) Report."), .nonoperative, 260475⟩,
  -- A report detailing testing of critical mechanical and structural components of a Tramway, including grips, hangers, chairs and cabins, against accepted criteria established by the designer or Manufacturer;
  ⟨.statement, "", .yes, .no, "A report detailing testing of critical mechanical and structural components of a Tramway, including grips, hangers, chairs and cabins, against accepted criteria established by the designer or Manufacturer;", [], (.fact "A report detailing testing of critical mechanical and structural components of a Tramway, including grips, hangers, chairs and cabins, against accepted criteria established by the designer or Manufacturer;"), .nonoperative, 260476⟩,
  -- or if the designer or Manufacturer is no longer in business and the original criteria are no longer applicable, by a Registered Professional Engineer.
  ⟨.statement, "", .yes, .no, "or if the designer or Manufacturer is no longer in business and the original criteria are no longer applicable, by a Registered Professional Engineer.", [], (.fact "or if the designer or Manufacturer is no longer in business and the original criteria are no longer applicable, by a Registered Professional Engineer."), .nonoperative, 260477⟩,
  -- Office. The Office of Public Safety and Inspections.
  ⟨.definition, "Office", .yes, .no, "The Office of Public Safety and Inspections", [], (.fact "The Office of Public Safety and Inspections"), .review, 260478⟩,
  -- Operating Manual. The document that contains the required procedures and forms for the safe operation of a Tramway.
  ⟨.definition, "Operating Manual", .yes, .no, "The document that contains the required procedures and forms for the safe operation of a Tramway", [], (.fact "The document that contains the required procedures and forms for the safe operation of a Tramway"), .review, 260479⟩,
  -- Operator. A person who is 18 years of age or older who is responsible for the operation of a Tramway.
  ⟨.definition, "Operator", .yes, .no, "A person who is 18 years of age or older who is responsible for the operation of a Tramway", [], (.fact "A person who is 18 years of age or older who is responsible for the operation of a Tramway"), .review, 260480⟩,
  -- Prior to Operation (PTO) Affidavit.
  ⟨.statement, "", .yes, .no, "Prior to Operation (PTO) Affidavit.", [], (.fact "Prior to Operation (PTO) Affidavit."), .nonoperative, 260481⟩,
  -- An Affidavit executed by a Ski Area Operator, on a form provided by the Board, certifying that all items of non-compliance documented in the Certified Inspector's report have been corrected and that the Tramway is in full compliance with 526 CMR 10.00.
  ⟨.statement, "", .yes, .no, "An Affidavit executed by a Ski Area Operator, on a form provided by the Board, certifying that all items of non-compliance documented in the Certified Inspector's report have been corrected and that the Tramway is in full compliance with 526 CMR 10.00.", [], (.fact "An Affidavit executed by a Ski Area Operator, on a form provided by the Board, certifying that all items of non-compliance documented in the Certified Inspector's report have been corrected and that the Tramway is in full compliance with 526 CMR 10.00."), .nonoperative, 260482⟩,
  -- Records. Documents that a Ski Area Operator shall be in possession of and must make available to Certified Inspectors and State Inspectors upon request.
  ⟨.duty, "Records. Documents", (.both (.fact "upon request") (.fact "that a Ski Area Operator")), .no, "be in possession of and must make available to Certified Inspectors and State Inspectors", [], (.both (.fact "be in possession of") (.fact "make available to Certified Inspectors and State Inspectors")), .review, 260483⟩,
  -- Such documents shall include: (a) Manufacturer's Manual;
  ⟨.inclusion, "Such documents", .yes, .no, "(a) Manufacturer's Manual", [], (.fact "(a) Manufacturer's Manual"), .review, 260484⟩,
  -- (b) Manufacturer's Bulletins; (c) Daily Preoperational Inspection Log;
  ⟨.statement, "", .yes, .no, "(b) Manufacturer's Bulletins; (c) Daily Preoperational Inspection Log;", [], (.fact "(b) Manufacturer's Bulletins; (c) Daily Preoperational Inspection Log;"), .nonoperative, 260485⟩,
  -- (d) Maintenance Repair Log; (e) Dynamic Testing Schedule;
  ⟨.statement, "", .yes, .no, "(d) Maintenance Repair Log; (e) Dynamic Testing Schedule;", [], (.fact "(d) Maintenance Repair Log; (e) Dynamic Testing Schedule;"), .nonoperative, 260486⟩
]
def art14678p2 : Array Rule := #[
  -- (f) Non-destructive Testing Reports;
  ⟨.statement, "", .yes, .no, "(f) Non-destructive Testing Reports;", [], (.fact "(f) Non-destructive Testing Reports;"), .nonoperative, 260487⟩,
  -- (g) Wire Rope Inspection Reports;
  ⟨.statement, "", .yes, .no, "(g) Wire Rope Inspection Reports;", [], (.fact "(g) Wire Rope Inspection Reports;"), .nonoperative, 260488⟩,
  -- (h) Evacuation Plans and Log; (i) Tramway Incident Reports;
  ⟨.statement, "", .yes, .no, "(h) Evacuation Plans and Log; (i) Tramway Incident Reports;", [], (.fact "(h) Evacuation Plans and Log; (i) Tramway Incident Reports;"), .nonoperative, 260489⟩,
  -- and (i) Employee Training Documentation.
  ⟨.statement, "", .yes, .no, "and (i) Employee Training Documentation.", [], (.fact "and (i) Employee Training Documentation."), .nonoperative, 260490⟩,
  -- Registered Professional Engineer. A person who is registered and in good standing in Massachusetts as a professional engineer.
  ⟨.definition, "Registered Professional Engineer", .yes, .no, "A person who is registered and in good standing in Massachusetts as a professional engineer", [], (.fact "A person who is registered and in good standing in Massachusetts as a professional engineer"), .review, 260491⟩,
  -- Repair. The restoration of a Tramway component with like components or materials that meet or exceed current design specifications for the Tramway.
  ⟨.definition, "Repair", .yes, .no, "The restoration of a Tramway component with like components or materials that meet or exceed current design specifications for the Tramway", [], (.fact "The restoration of a Tramway component with like components or materials that meet or exceed current design specifications for the Tramway"), .review, 260492⟩,
  -- Reportable Tramway Incidents. (a) Any incident involving a Tramway in which a person sustains an Injury.
  ⟨.statement, "", .yes, .no, "Reportable Tramway Incidents. (a) Any incident involving a Tramway in which a person sustains an Injury.", [], (.fact "Reportable Tramway Incidents. (a) Any incident involving a Tramway in which a person sustains an Injury."), .nonoperative, 260493⟩,
  -- (b) Any unintentional deropement of a Tramway (except for tows and conveyors).
  ⟨.statement, "", .yes, .no, "(b) Any unintentional deropement of a Tramway (except for tows and conveyors).", [], (.fact "(b) Any unintentional deropement of a Tramway (except for tows and conveyors)."), .nonoperative, 260494⟩,
  -- (c) Any unplanned evacuation of a Tramway (except for surface lifts, tows and conveyors) other than by prime mover or auxiliary power unit.
  ⟨.statement, "", .yes, .no, "(c) Any unplanned evacuation of a Tramway (except for surface lifts, tows and conveyors) other than by prime mover or auxiliary power unit.", [], (.fact "(c) Any unplanned evacuation of a Tramway (except for surface lifts, tows and conveyors) other than by prime mover or auxiliary power unit."), .nonoperative, 260495⟩,
  -- (d) Any fire involving Tramway equipment or structures.
  ⟨.statement, "", .yes, .no, "(d) Any fire involving Tramway equipment or structures.", [], (.fact "(d) Any fire involving Tramway equipment or structures."), .nonoperative, 260496⟩,
  -- (e) Failure of any electrical or mechanical component which results in the loss of control of the Tramway, including: l.
  ⟨.statement, "", .yes, .no, "(e) Failure of any electrical or mechanical component which results in the loss of control of the Tramway, including: l.", [], (.fact "(e) Failure of any electrical or mechanical component which results in the loss of control of the Tramway, including: l."), .nonoperative, 260497⟩,
  -- Tramway will not slow down or stop when given the command to do so;
  ⟨.ban, "Tramway", (.fact "when given the command to do so"), .no, "slow down or stop", [], (.fact "slow down or stop"), .review, 260498⟩,
  -- 2. Tramway accelerates faster than normal design acceleration;
  ⟨.statement, "", .yes, .no, "2. Tramway accelerates faster than normal design acceleration;", [], (.fact "2. Tramway accelerates faster than normal design acceleration;"), .nonoperative, 260499⟩,
  -- or 3. Tramway reverses direction unintentionally, self-starts or self-accelerates without the command to do so.
  ⟨.statement, "", .yes, .no, "or 3. Tramway reverses direction unintentionally, self-starts or self-accelerates without the command to do so.", [], (.fact "or 3. Tramway reverses direction unintentionally, self-starts or self-accelerates without the command to do so."), .nonoperative, 260500⟩,
  -- Rider. A person riding on or utilizing a Tramway.
  ⟨.definition, "Rider", .yes, .no, "A person riding on or utilizing a Tramway", [], (.fact "A person riding on or utilizing a Tramway"), .review, 260501⟩,
  -- RTB (Recreational Tramway Board) Number.
  ⟨.statement, "", .yes, .no, "RTB (Recreational Tramway Board) Number.", [], (.fact "RTB (Recreational Tramway Board) Number."), .nonoperative, 260502⟩,
  -- The unique identifying number assigned to each Tramway by the Board.
  ⟨.statement, "", .yes, .no, "The unique identifying number assigned to each Tramway by the Board.", [], (.fact "The unique identifying number assigned to each Tramway by the Board."), .nonoperative, 260503⟩,
  -- Safety Equipment. Includes fire extinguishers, emergency main electrical disconnect, lock-out point and nearest telephone for routine or emergency assistance.
  ⟨.inclusion, "Safety Equipment", .yes, .no, "fire extinguishers, emergency main electrical disconnect, lock-out point and nearest telephone for routine or emergency assistance", [], (.fact "fire extinguishers, emergency main electrical disconnect, lock-out point and nearest telephone for routine or emergency assistance"), .review, 260504⟩,
  -- Serious Injury. A personal injury that results in dismemberment, significant disfigurement, a life-threatening injury, or death.
  ⟨.definition, "Serious Injury", .yes, .no, "A personal injury that results in dismemberment, significant disfigurement, a life-threatening injury, or death", [], (.fact "A personal injury that results in dismemberment, significant disfigurement, a life-threatening injury, or death"), .review, 260505⟩,
  -- Ski Area. All of the slopes and trails under the control of a Ski Area Operator, including cross- country Ski Areas, slopes and trails, and any Tramway in operation on any such slopes or trails administered or operated as a single enterprise but shall not include base lodges, motor vehicle parking lots and other portions of ski areas used by skiers when not actually engaged in the sport of skiing.
  ⟨.ban, "Ski Area. All of the slopes and trails under the control of a Ski Area Operator, including cross- country Ski Areas, slopes and trails, and any Tramway in operation on any such slopes or trails administered or operated as a single enterprise but", (.fact "when not actually engaged in the sport of skiing"), .no, "include base lodges, motor vehicle parking lots and other portions of ski areas used by skiers", [], (.fact "include base lodges, motor vehicle parking lots and other portions of ski areas used by skiers"), .review, 260506⟩,
  -- Ski Area Operator. A person who is licensed pursuant to M.G.L. c. 143, § 71K to own, operate or manage a Ski Area.
  ⟨.definition, "Ski Area Operator", .yes, .no, "A person who is licensed pursuant to M.G.L. c. 143, § 71K to own, operate or manage a Ski Area", [], (.fact "A person who is licensed pursuant to M.G.L. c. 143, § 71K to own, operate or manage a Ski Area"), .review, 260507⟩,
  -- Ski Slope or Trail. An area designed by the person or organization having operational responsibility for the Ski Area as herein defined, including a cross-country Ski Area, for use by the public in furtherance of the sport ofskiing, meaning such designation as is set forth on a trail map or as otherwise designated by a sign indicating to the skiing public the intent that the area be used by skiers for purpose of participating in the sport.
  ⟨.definition, "Ski Slope or Trail", .yes, .no, "An area designed by the person or organization having operational responsibility for the Ski Area as herein defined, including a cross-country Ski Area, for use by the public in furtherance of the sport ofskiing, meaning such designation as is set forth on a trail map or as otherwise designated by a sign indicating to the skiing public the intent that the area be used by skiers for purpose of participating in the sport", [], (.fact "An area designed by the person or organization having operational responsibility for the Ski Area as herein defined, including a cross-country Ski Area, for use by the public in furtherance of the sport ofskiing, meaning such designation as is set forth on a trail map or as otherwise designated by a sign indicating to the skiing public the intent that the area be used by skiers for purpose of participating in the sport"), .review, 260508⟩,
  -- State Inspector. An inspector who is an employee of the Office of Public Safety and Inspections.
  ⟨.definition, "State Inspector", .yes, .no, "An inspector who is an employee of the Office of Public Safety and Inspections", [], (.fact "An inspector who is an employee of the Office of Public Safety and Inspections"), .review, 260509⟩,
  -- Tramway. A device used to transport Riders uphill on skis, or in cars on tracks, or suspended in the air, by the use of steel cables, chains or belts or by ropes, and usually supported by trestles or towers with one or more spans.
  ⟨.definition, "Tramway", .yes, .no, "A device used to transport Riders uphill on skis, or in cars on tracks, or suspended in the air, by the use of steel cables, chains or belts or by ropes, and usually supported by trestles or towers with one or more spans", [], (.fact "A device used to transport Riders uphill on skis, or in cars on tracks, or suspended in the air, by the use of steel cables, chains or belts or by ropes, and usually supported by trestles or towers with one or more spans"), .review, 260510⟩
]
def art14678p3 : Array Rule := #[
  -- The term Tramway shall include the following:
  ⟨.inclusion, "The term Tramway", .yes, .no, "the following", [], (.fact "the following"), .review, 260511⟩,
  -- (a) Multi-car aerial Tramway, a device used to transport Riders in several open or enclosed cars attached to, and suspended from, a moving wire rope, or attached to a moving wire rope and supported on a standing wire rope, or similar devices.
  ⟨.statement, "", .yes, .no, "(a) Multi-car aerial Tramway, a device used to transport Riders in several open or enclosed cars attached to, and suspended from, a moving wire rope, or attached to a moving wire rope and supported on a standing wire rope, or similar devices.", [], (.fact "(a) Multi-car aerial Tramway, a device used to transport Riders in several open or enclosed cars attached to, and suspended from, a moving wire rope, or attached to a moving wire rope and supported on a standing wire rope, or similar devices."), .nonoperative, 260512⟩,
  -- (b) Chair lift, a type of transportation on which Riders are carried on chairs suspended in the air and attached to a moving cable, chain or link belt supported by trestles or towers with one or more spans, or similar devices.
  ⟨.statement, "", .yes, .no, "(b) Chair lift, a type of transportation on which Riders are carried on chairs suspended in the air and attached to a moving cable, chain or link belt supported by trestles or towers with one or more spans, or similar devices.", [], (.fact "(b) Chair lift, a type of transportation on which Riders are carried on chairs suspended in the air and attached to a moving cable, chain or link belt supported by trestles or towers with one or more spans, or similar devices."), .nonoperative, 260513⟩,
  -- (c) J bar, T bar or platter pull, so-called, and similar types of devices, means of transportation which pull Riders on skis by means of an attachment to a main overhead cable supported by trestles or towers with one or more spans.
  ⟨.definition, "J bar, T bar or platter pull, so-called, and similar types of devices", .yes, .no, "of transportation which pull Riders on skis by means of an attachment to a main overhead cable supported by trestles or towers with one or more spans", [], (.fact "of transportation which pull Riders on skis by means of an attachment to a main overhead cable supported by trestles or towers with one or more spans"), .review, 260514⟩,
  -- (d) Rope tow, a type of transportation which pulls Riders on skis as the Riders grasp the rope manually, or similar devices.
  ⟨.statement, "", .yes, .no, "(d) Rope tow, a type of transportation which pulls Riders on skis as the Riders grasp the rope manually, or similar devices.", [], (.fact "(d) Rope tow, a type of transportation which pulls Riders on skis as the Riders grasp the rope manually, or similar devices."), .nonoperative, 260515⟩,
  -- (e) Moveable conveyor belt, a device which transports Riders, usually on skis, as the Riders stand on top of it.
  ⟨.statement, "", .yes, .no, "(e) Moveable conveyor belt, a device which transports Riders, usually on skis, as the Riders stand on top of it.", [], (.fact "(e) Moveable conveyor belt, a device which transports Riders, usually on skis, as the Riders stand on top of it."), .nonoperative, 260516⟩,
  -- Tramway Incident Report. A document which details all Reportable Tramway Incidents.
  ⟨.definition, "Tramway Incident Report", .yes, .no, "A document which details all Reportable Tramway Incidents", [], (.fact "A document which details all Reportable Tramway Incidents"), .review, 260517⟩,
  -- Unload Zone. The area approaching the unload area where the vertical clearance is less than eight feet, measured from the bottom of an open carrier to the terrain or snow surface.
  ⟨.definition, "Unload Zone", (.fact "where the vertical clearance is less than eight feet, measured from the bottom of an open carrier to the terrain or snow surface"), .no, "The area approaching the unload area", [⟨"less than eight feet",.lt,8,1,"feet"⟩], (.fact "The area approaching the unload area"), .review, 260518⟩,
  -- (3) Standard Adopted. ANSI B77.1-2022 is the standard adopted and incorporated by reference as part of 526 CMR subject to the revisions and additions contained in 526 CMR 10.15.
  ⟨.statement, "", .yes, .no, "(3) Standard Adopted. ANSI B77.1-2022 is the standard adopted and incorporated by reference as part of 526 CMR subject to the revisions and additions contained in 526 CMR 10.15.", [], (.fact "(3) Standard Adopted. ANSI B77.1-2022 is the standard adopted and incorporated by reference as part of 526 CMR subject to the revisions and additions contained in 526 CMR 10.15."), .nonoperative, 260519⟩,
  -- In the event that any provision of this standard conflicts with the provisions of 526 CMR, 526 CMR shall govern.
  ⟨.duty, "526 CMR", (.fact "In the event that any provision of this standard conflicts with the provisions of 526 CMR"), .no, "govern", [], (.fact "govern"), .review, 260520⟩,
  -- This standard is on file with the Secretary of State.
  ⟨.statement, "", .yes, .no, "This standard is on file with the Secretary of State.", [], (.fact "This standard is on file with the Secretary of State."), .nonoperative, 260521⟩
]
def art14678 : Article := ⟨14678,"526 CMR 10.01",((art14678p0 ++ art14678p1) ++ (art14678p2 ++ art14678p3))⟩

-- 526 CMR 10.02 https://www.mass.gov/regulations/526-CMR-1000-recreational-tramways
def art14679p0 : Array Rule := #[
  -- (1) Fees. A fee shall be paid by the applicant for each Tramway listed in the License Application according to the fee schedule as set forth by the Commissioner of Administration and Finance in 801 CMR 4.02(526).
  ⟨.duty, "Fees. A fee", .yes, .no, "be paid by the applicant for each Tramway listed in the License Application according to the fee schedule as set forth by the Commissioner of Administration and Finance in 801 CMR 4.02(526)", [], (.fact "be paid by the applicant for each Tramway listed in the License Application according to the fee schedule as set forth by the Commissioner of Administration and Finance in 801 CMR 4.02(526)"), .review, 260522⟩,
  -- (2) Insurance. (a) The Ski Area Operator shall furnish proof of financial responsibility to satisfy claims for damages on account of any physical injuries suffered by any Rider by reason of any act or omission on the part of the Ski Area Operator in the minimum amount of $1,000,000 per occurrence naming the Commonwealth of Massachusetts as the certificate holder.
  ⟨.duty, "Insurance. (a) The Ski Area Operator", .yes, .no, "furnish proof of financial responsibility to satisfy claims for damages on account of any physical injuries suffered by any Rider by reason of any act or omission on the part of the Ski Area Operator in the minimum amount of $1,000,000 per occurrence naming the Commonwealth of Massachusetts as the certificate holder", [], (.fact "furnish proof of financial responsibility to satisfy claims for damages on account of any physical injuries suffered by any Rider by reason of any act or omission on the part of the Ski Area Operator in the minimum amount of $1,000,000 per occurrence naming the Commonwealth of Massachusetts as the certificate holder"), .review, 260523⟩,
  -- (b) Certified Inspectors shall also furnish proof of liability insurance to satisfy claims for damages on account of any physical injuries or property damage suffered by any Rider by reason of any act or omission on the part of the Certified Inspector, his or her agents or employees in the minimum amount of $100,000.00 in combined single limit with respect to bodily injury and property damage.
  ⟨.duty, "Certified Inspectors", .yes, .no, "also furnish proof of liability insurance to satisfy claims for damages on account of any physical injuries or property damage suffered by any Rider by reason of any act or omission on the part of the Certified Inspector, his or her agents or employees in the minimum amount of $100,000.00 in combined single limit with respect to bodily injury and property damage", [], (.fact "also furnish proof of liability insurance to satisfy claims for damages on account of any physical injuries or property damage suffered by any Rider by reason of any act or omission on the part of the Certified Inspector, his or her agents or employees in the minimum amount of $100,000.00 in combined single limit with respect to bodily injury and property damage"), .review, 260524⟩,
  -- (c) Insurance Exemption. Any privately owned, non-profit ski area which has annual visits of less than 2000 skiers in the year preceding the filing of its application for licensure of its Tramways may apply for exemption from 526 CMR 10.02(2)(a).
  ⟨.permission, "Insurance Exemption. Any privately owned, non-profit ski area", (.fact "which has annual visits of less than 2000 skiers in the year preceding the filing of its application for licensure of its Tramways"), .no, "apply for exemption from 526 CMR 10.02(2)(a)", [], (.fact "apply for exemption from 526 CMR 10.02(2)(a)"), .review, 260525⟩,
  -- If an exemption from the insurance requirement is granted by the Board, the licensee must clearly advise all ski visitors to the ski area by means of a written waiver of the lack of insurance.
  ⟨.duty, "the licensee", (.fact "If an exemption from the insurance requirement is granted by the Board"), .no, "clearly advise all ski visitors to the ski area by means of a written waiver of the lack of insurance", [], (.fact "clearly advise all ski visitors to the ski area by means of a written waiver of the lack of insurance"), .review, 260526⟩,
  -- The waiver for all ski visitors under 18 years old must be signed by a parent or guardian.
  ⟨.duty, "The waiver for all ski visitors under 18 years old", .yes, .no, "be signed by a parent or guardian", [], (.fact "be signed by a parent or guardian"), .review, 260527⟩,
  -- The licensee must maintain a record of all signed waivers for a period of one year.
  ⟨.duty, "The licensee", .yes, .no, "maintain a record of all signed waivers for a period of one year", [], (.fact "maintain a record of all signed waivers for a period of one year"), .draft, 260528⟩,
  -- The signed waivers shall be subject to inspection by the Board or its designee.
  ⟨.status, "The signed waivers", (.fact "subject to inspection by the Board or its designee"), .no, "shall be", [], (.fact "shall be"), .review, 260529⟩,
  -- In order to qualify for exemption pursuant to 526 CMR 10.02(2)(c), the owner must submit the following items in place of the documentation required by 526 CMR 10.04(3)(a)4.: 1. proof of ownership of the ski area;
  ⟨.duty, "In order to qualify for exemption pursuant to 526 CMR 10.02(2)(c), the owner", .yes, .no, "submit the following items in place of the documentation required by 526 CMR 10.04(3)(a)4.: 1. proof of ownership of the ski area", [], (.fact "submit the following items in place of the documentation required by 526 CMR 10.04(3)(a)4.: 1. proof of ownership of the ski area"), .review, 260530⟩,
  -- 2. proof of non-profit status of the owner of the ski area;
  ⟨.statement, "", .yes, .no, "2. proof of non-profit status of the owner of the ski area;", [], (.fact "2. proof of non-profit status of the owner of the ski area;"), .nonoperative, 260531⟩,
  -- 3. documentation as to the number of skier visits from the immediately preceding 12-month period;
  ⟨.statement, "", .yes, .no, "3. documentation as to the number of skier visits from the immediately preceding 12-month period;", [], (.fact "3. documentation as to the number of skier visits from the immediately preceding 12-month period;"), .nonoperative, 260532⟩,
  -- and 4. a copy of a waiver it will provide to all ski visitors advising of the lack of insurance.
  ⟨.procedure, "and 4. a copy of a waiver it", .yes, .no, "provide to all ski visitors advising of the lack of insurance", [], (.fact "provide to all ski visitors advising of the lack of insurance"), .review, 260533⟩,
  -- (The waiver shall be subject to the approval of the Board.)
  ⟨.status, "(The waiver", (.fact "subject to the approval of the Board.)"), .no, "shall be", [], (.fact "shall be"), .review, 260534⟩
]
def art14679 : Article := ⟨14679,"526 CMR 10.02",art14679p0⟩

-- 526 CMR 10.03 https://www.mass.gov/regulations/526-CMR-1000-recreational-tramways
def art14680p0 : Array Rule := #[
  -- (1) Certification of Tramway Inspectors, Visual Wire Rope Inspectors, Magnetic Rope Testing
  ⟨.statement, "", .yes, .no, "(1) Certification of Tramway Inspectors, Visual Wire Rope Inspectors, Magnetic Rope Testing", [], (.fact "(1) Certification of Tramway Inspectors, Visual Wire Rope Inspectors, Magnetic Rope Testing"), .nonoperative, 260535⟩,
  -- (MRT) Wire Rope Inspectors and Wire Rope Splicers.
  ⟨.statement, "", .yes, .no, "(MRT) Wire Rope Inspectors and Wire Rope Splicers.", [], (.fact "(MRT) Wire Rope Inspectors and Wire Rope Splicers."), .nonoperative, 260536⟩,
  -- (a) In order to inspect a Tramway or wire rope or splice a wire rope for purposes of compliance with 526 CMR, ANSI B77.l-2022, or M.G.L. c. 143, all inspectors and splicers must be certified by the Board.
  ⟨.duty, "In order to inspect a Tramway or wire rope or splice a wire rope for purposes of compliance with 526 CMR, ANSI B77.l-2022, or M.G.L. c. 143, all inspectors and splicers", .yes, .no, "be certified by the Board", [], (.fact "be certified by the Board"), .review, 260537⟩,
  -- Applications for certification must be submitted on forms provided by the Board.
  ⟨.duty, "Applications for certification", .yes, .no, "be submitted on forms provided by the Board", [], (.fact "be submitted on forms provided by the Board"), .review, 260538⟩,
  -- No inspection report required by 526 CMR 10.04(3) and/or ANSI B77.l-2022 shall be accepted by the Board unless completed and signed by an individual certified by the Board for such purposes.
  ⟨.ban, "inspection report required by 526 CMR 10.04(3) and/or ANSI B77.l-2022", .yes, (.fact "unless completed and signed by an individual certified by the Board for such purposes"), "be accepted by the Board", [], (.fact "be accepted by the Board"), .review, 260539⟩,
  -- All applicants for certification must demonstrate professional competence and knowledge of the laws, rules and regulations by demonstrating one of the following: 1.
  ⟨.duty, "All applicants for certification", .yes, .no, "demonstrate professional competence and knowledge of the laws, rules and regulations by demonstrating one of the following: 1", [], (.fact "demonstrate professional competence and knowledge of the laws, rules and regulations by demonstrating one of the following: 1"), .review, 260540⟩,
  -- The applicant has passed a practical and/or oral examination administered by the Board;
  ⟨.statement, "", .yes, .no, "The applicant has passed a practical and/or oral examination administered by the Board;", [], (.fact "The applicant has passed a practical and/or oral examination administered by the Board;"), .nonoperative, 260541⟩,
  -- or 2. The applicant possesses at least five years’ of experience in the area of requested certification, or 3.
  ⟨.statement, "", .yes, .no, "or 2. The applicant possesses at least five years’ of experience in the area of requested certification, or 3.", [⟨"at least five years",.ge,5,1,"year"⟩], (.fact "or 2. The applicant possesses at least five years’ of experience in the area of requested certification, or 3."), .nonoperative, 260542⟩,
  -- The applicant has inspected at least 50 Tramways in the area of requested certification;
  ⟨.statement, "", .yes, .no, "The applicant has inspected at least 50 Tramways in the area of requested certification;", [], (.fact "The applicant has inspected at least 50 Tramways in the area of requested certification;"), .nonoperative, 260543⟩,
  -- or 4. Certification by an organization deemed acceptable by the Board.
  ⟨.statement, "", .yes, .no, "or 4. Certification by an organization deemed acceptable by the Board.", [], (.fact "or 4. Certification by an organization deemed acceptable by the Board."), .nonoperative, 260544⟩,
  -- (2) Certification of Non-destructive Testing (NDT) Examiners.
  ⟨.statement, "", .yes, .no, "(2) Certification of Non-destructive Testing (NDT) Examiners.", [], (.fact "(2) Certification of Non-destructive Testing (NDT) Examiners."), .nonoperative, 260545⟩,
  -- (a) In order to perform a non-destructive testing examination for purposes of compliance with 526 CMR, ANSI B77.1-2022, or M.G.L. c. 143, all examiners must be certified by the Board.
  ⟨.duty, "In order to perform a non-destructive testing examination for purposes of compliance with 526 CMR, ANSI B77.1-2022, or M.G.L. c. 143, all examiners", .yes, .no, "be certified by the Board", [], (.fact "be certified by the Board"), .review, 260546⟩,
  -- Applications for certification must be submitted on forms provided by the Board and filled out completely.
  ⟨.duty, "Applications for certification", .yes, .no, "be submitted on forms provided by the Board and filled out completely", [], (.fact "be submitted on forms provided by the Board and filled out completely"), .review, 260547⟩,
  -- No inspection report required by 526 CMR 10.04(3) and/or ANSI B77.l-2022 shall be accepted by the Board unless completed and signed by an individual certified by the Board for such purposes.
  ⟨.ban, "inspection report required by 526 CMR 10.04(3) and/or ANSI B77.l-2022", .yes, (.fact "unless completed and signed by an individual certified by the Board for such purposes"), "be accepted by the Board", [], (.fact "be accepted by the Board"), .review, 260548⟩,
  -- All applicants for certification must demonstrate professional competence and knowledge of the laws, rules and regulations by demonstrating that the applicant: 1.
  ⟨.duty, "All applicants for certification", .yes, .no, "demonstrate professional competence and knowledge of the laws, rules and regulations by demonstrating that the applicant: 1", [], (.fact "demonstrate professional competence and knowledge of the laws, rules and regulations by demonstrating that the applicant: 1"), .review, 260549⟩,
  -- Is currently certified at a Level II or III by the American Society for Non-destructive Testing (ASNT);
  ⟨.statement, "", .yes, .no, "Is currently certified at a Level II or III by the American Society for Non-destructive Testing (ASNT);", [], (.fact "Is currently certified at a Level II or III by the American Society for Non-destructive Testing (ASNT);"), .nonoperative, 260550⟩,
  -- or 2. Is currently certified by his or her employer, or by a training facility other than ASNT in accordance with Recommended Practice No. SNT-TC-1 A.
  ⟨.statement, "", .yes, .no, "or 2. Is currently certified by his or her employer, or by a training facility other than ASNT in accordance with Recommended Practice No. SNT-TC-1 A.", [], (.fact "or 2. Is currently certified by his or her employer, or by a training facility other than ASNT in accordance with Recommended Practice No. SNT-TC-1 A."), .nonoperative, 260551⟩,
  -- 3. Is currently certified at a Level I through the methods noted above in 526 CMR 10.03(2)(a)l. or 2. and is learning or working as a NDT Examiner under the direct supervision of a Level III certified NDT Examiner.
  ⟨.statement, "", .yes, .no, "3. Is currently certified at a Level I through the methods noted above in 526 CMR 10.03(2)(a)l. or 2. and is learning or working as a NDT Examiner under the direct supervision of a Level III certified NDT Examiner.", [], (.fact "3. Is currently certified at a Level I through the methods noted above in 526 CMR 10.03(2)(a)l. or 2. and is learning or working as a NDT Examiner under the direct supervision of a Level III certified NDT Examiner."), .nonoperative, 260552⟩,
  -- (b) All non-destructive testing examiners shall undergo continuing education every three years from ASNT, an employer, or a training agency.
  ⟨.duty, "All non-destructive testing examiners", .yes, .no, "undergo continuing education every three years from ASNT, an employer, or a training agency", [], (.fact "undergo continuing education every three years from ASNT, an employer, or a training agency"), .review, 260553⟩,
  -- (3) All certifications granted by the Board shall be valid for not more than two years and shall expire on May 31st of the second year of certification, unless the applicant has failed to meet any continuing education requirements or the license has been otherwise suspended or revoked in accordance with 526 CMR 10.03(2).
  ⟨.construction, "All certifications granted by the Board", .yes, (.fact "unless the applicant has failed to meet any continuing education requirements or the license has been otherwise suspended or revoked in accordance with 526 CMR 10.03(2)"), "be valid for not more than two years and shall expire on May 31st of the second year of certification", [⟨"not more than two years",.le,2,1,"year"⟩], (.fact "be valid for not more than two years and shall expire on May 31st of the second year of certification"), .review, 260554⟩,
  -- Fees for all certifications are to be paid as set forth by the Executive Office for Administration and Finance in 801 CMR 4.00: Rates.
  ⟨.statement, "", .yes, .no, "Fees for all certifications are to be paid as set forth by the Executive Office for Administration and Finance in 801 CMR 4.00: Rates.", [], (.fact "Fees for all certifications are to be paid as set forth by the Executive Office for Administration and Finance in 801 CMR 4.00: Rates."), .nonoperative, 260555⟩,
  -- (4) Suspension and Revocation of Certification.
  ⟨.statement, "", .yes, .no, "(4) Suspension and Revocation of Certification.", [], (.fact "(4) Suspension and Revocation of Certification."), .nonoperative, 260556⟩,
  -- A certification issued pursuant to 526 CMR 10.03(1) may be suspended or revoked after hearing upon a finding by the Board that a Tramway Inspector, Wire Rope Inspector, Wire Rope Splicer, or Non-destructive Testing Examiner is incompetent or untrustworthy to perform the duties attendant to the certification issued by the Board.
  ⟨.permission, "A certification issued pursuant to 526 CMR 10.03(1)", (.fact "upon a finding by the Board that a Tramway Inspector, Wire Rope Inspector, Wire Rope Splicer, or Non-destructive Testing Examiner is incompetent or untrustworthy to perform the duties attendant to the certification issued by the Board"), .no, "be suspended or revoked after hearing", [], (.fact "be suspended or revoked after hearing"), .review, 260557⟩,
  -- Hearings shall be conducted pursuant to M.G.L. c. 30A and 801 CMR 1.02: Informal/Fair Hearing Rules.
  ⟨.duty, "Hearings", .yes, .no, "be conducted pursuant to M.G.L. c. 30A and 801 CMR 1.02: Informal/Fair Hearing Rules", [], (.fact "be conducted pursuant to M.G.L. c. 30A and 801 CMR 1.02: Informal/Fair Hearing Rules"), .review, 260558⟩
]
def art14680p1 : Array Rule := #[
  -- All persons testifying before the Board shall be sworn or required to affirm.
  ⟨.duty, "All persons testifying before the Board", .yes, .no, "be sworn or required to affirm", [], (.fact "be sworn or required to affirm"), .review, 260559⟩,
  -- The individual shall be notified in advance of such hearing in writing within a reasonable period of time.
  ⟨.duty, "The individual", .yes, .no, "be notified in advance of such hearing in writing within a reasonable period of time", [], (.fact "be notified in advance of such hearing in writing within a reasonable period of time"), .review, 260560⟩,
  -- Mailing of such notice via email or first class mail to the address provided to the Board as part of the certification process shall be considered proper notice for these purposes.
  ⟨.construction, "Mailing of such notice via email or first class mail to the address provided to the Board as part of the certification process", .yes, .no, "be considered proper notice for these purposes", [], (.fact "be considered proper notice for these purposes"), .review, 260561⟩,
  -- Any person aggrieved by a final decision of the Board may appeal to Superior Court pursuant to M.G.L. c. 30A, § 14.
  ⟨.permission, "Any person aggrieved by a final decision of the Board", .yes, .no, "appeal to Superior Court pursuant to M.G.L. c. 30A, § 14", [], (.fact "appeal to Superior Court pursuant to M.G.L. c. 30A, § 14"), .review, 260562⟩
]
def art14680 : Article := ⟨14680,"526 CMR 10.03",(art14680p0 ++ art14680p1)⟩

-- 526 CMR 10.04 https://www.mass.gov/regulations/526-CMR-1000-recreational-tramways
def art14681p0 : Array Rule := #[
  -- (1) License Requirements. (a) No person shall operate, arrange for, cause to be used, manufacture or sell for use in the Commonwealth, any Tramway that is not in compliance with 526 CMR 10.00.
  ⟨.duty, "License Requirements. (a) No person", .yes, .no, "operate, arrange for, cause to be used, manufacture or sell for use in the Commonwealth, any Tramway that is not in compliance with 526 CMR 10.00", [], (.fact "operate, arrange for, cause to be used, manufacture or sell for use in the Commonwealth, any Tramway that is not in compliance with 526 CMR 10.00"), .review, 260563⟩,
  -- (b) No Tramway shall be operated without a valid License.
  ⟨.ban, "Tramway", .yes, .no, "be operated without a valid License", [], (.fact "be operated without a valid License"), .review, 260564⟩,
  -- (2) Applications. The Ski Area Operator shall submit a License Application at least 30 days prior to commencing operations each year on a form supplied by the Board.
  ⟨.duty, "Applications. The Ski Area Operator", .yes, .no, "submit a License Application at least 30 days prior to commencing operations each year on a form supplied by the Board", [⟨"at least 30 days",.ge,30,1,"day"⟩], (.fact "submit a License Application at least 30 days prior to commencing operations each year on a form supplied by the Board"), .review, 260565⟩,
  -- A License shall be valid until December 1st of the following winter sports season (that is, a License issued December 1, 2024 expires on December 1, 2025, and a License issued March 1, 2025 also expires on December 1, 2025), or until the expiration, revocation or suspension of the License or insurance certificate, whichever occurs sooner.
  ⟨.construction, "A License", .yes, .no, "be valid until December 1st of the following winter sports season (that is, a License issued December 1, 2024 expires on December 1, 2025, and a License issued March 1, 2025 also expires on December 1, 2025), or until the expiration, revocation or suspension of the License or insurance certificate, whichever occurs sooner", [], (.fact "be valid until December 1st of the following winter sports season (that is, a License issued December 1, 2024 expires on December 1, 2025, and a License issued March 1, 2025 also expires on December 1, 2025), or until the expiration, revocation or suspension of the License or insurance certificate, whichever occurs sooner"), .review, 260566⟩,
  -- (3) Approvals. (a) Prior to any Tramway being licensed in the Commonwealth, the Ski Area Operator shall provide the following to the Board: 1.
  ⟨.duty, "Approvals. (a) Prior to any Tramway being licensed in the Commonwealth, the Ski Area Operator", .yes, .no, "provide the following to the Board: 1", [], (.fact "provide the following to the Board: 1"), .review, 260567⟩,
  -- Completed License Application; 2. Certified Inspector's report;
  ⟨.statement, "", .yes, .no, "Completed License Application; 2. Certified Inspector's report;", [], (.fact "Completed License Application; 2. Certified Inspector's report;"), .nonoperative, 260568⟩,
  -- 3. PTO Affidavit, if applicable; 4.
  ⟨.statement, "", .yes, .no, "3. PTO Affidavit, if applicable; 4.", [], (.fact "3. PTO Affidavit, if applicable; 4."), .nonoperative, 260569⟩,
  -- Certificate of insurance demonstrating compliance with 526 CMR 10.02(2);
  ⟨.statement, "", .yes, .no, "Certificate of insurance demonstrating compliance with 526 CMR 10.02(2);", [], (.fact "Certificate of insurance demonstrating compliance with 526 CMR 10.02(2);"), .nonoperative, 260570⟩,
  -- 5. Fee as set forth by the Commissioner of Administration and Finance (801 CMR 4.02(526));
  ⟨.statement, "", .yes, .no, "5. Fee as set forth by the Commissioner of Administration and Finance (801 CMR 4.02(526));", [], (.fact "5. Fee as set forth by the Commissioner of Administration and Finance (801 CMR 4.02(526));"), .nonoperative, 260571⟩,
  -- 6. NDT Report; and 7. Wire rope inspection report.
  ⟨.statement, "", .yes, .no, "6. NDT Report; and 7. Wire rope inspection report.", [], (.fact "6. NDT Report; and 7. Wire rope inspection report."), .nonoperative, 260572⟩,
  -- (b) Upon approval, the Board shall issue a License to the Ski Area Operator for the Tramway(s) identified in the License Application.
  ⟨.duty, "the Board", (.fact "Upon approval"), .no, "issue a License to the Ski Area Operator for the Tramway(s) identified in the License Application", [], (.fact "issue a License to the Ski Area Operator for the Tramway(s) identified in the License Application"), .review, 260573⟩,
  -- (4) Inspector and Police Admission to Ski Areas.
  ⟨.statement, "", .yes, .no, "(4) Inspector and Police Admission to Ski Areas.", [], (.fact "(4) Inspector and Police Admission to Ski Areas."), .nonoperative, 260574⟩,
  -- As a condition of the License, Ski Area Operators shall grant unlimited access to Ski Areas and Tramways licensed pursuant to 526 CMR l 0.00 to any law enforcement officials, fire officials or State Inspectors acting in the performance of their duties.
  ⟨.duty, "As a condition of the License, Ski Area Operators", .yes, .no, "grant unlimited access to Ski Areas and Tramways licensed pursuant to 526 CMR l 0.00 to any law enforcement officials, fire officials or State Inspectors acting in the performance of their duties", [], (.fact "grant unlimited access to Ski Areas and Tramways licensed pursuant to 526 CMR l 0.00 to any law enforcement officials, fire officials or State Inspectors acting in the performance of their duties"), .review, 260575⟩,
  -- (5) Denials. The Board may refuse to issue a License to an applicant for one or more of the following reasons:
  ⟨.permission, "Denials. The Board", .yes, .no, "refuse to issue a License to an applicant for one or more of the following reasons", [], (.fact "refuse to issue a License to an applicant for one or more of the following reasons"), .review, 260576⟩,
  -- (a) Submission of an incomplete License Application;
  ⟨.statement, "", .yes, .no, "(a) Submission of an incomplete License Application;", [], (.fact "(a) Submission of an incomplete License Application;"), .nonoperative, 260577⟩,
  -- (b) Failure to submit required fees;
  ⟨.statement, "", .yes, .no, "(b) Failure to submit required fees;", [], (.fact "(b) Failure to submit required fees;"), .nonoperative, 260578⟩,
  -- (c) Submission of false, invalid, incorrect or fraudulent information;
  ⟨.statement, "", .yes, .no, "(c) Submission of false, invalid, incorrect or fraudulent information;", [], (.fact "(c) Submission of false, invalid, incorrect or fraudulent information;"), .nonoperative, 260579⟩,
  -- (d) If at the time of application, the applicant is under investigation by the Board or other law enforcement agency in connection with the operation of a Tramway;
  ⟨.statement, "", .yes, .no, "(d) If at the time of application, the applicant is under investigation by the Board or other law enforcement agency in connection with the operation of a Tramway;", [], (.fact "(d) If at the time of application, the applicant is under investigation by the Board or other law enforcement agency in connection with the operation of a Tramway;"), .nonoperative, 260580⟩,
  -- (e) If the Board finds that the applicant does not possess the integrity and general fitness to operate Tramways in a safe manner and in the public interest consistent with the purposes of 526 CMR 10.00;
  ⟨.statement, "", .yes, .no, "(e) If the Board finds that the applicant does not possess the integrity and general fitness to operate Tramways in a safe manner and in the public interest consistent with the purposes of 526 CMR 10.00;", [], (.fact "(e) If the Board finds that the applicant does not possess the integrity and general fitness to operate Tramways in a safe manner and in the public interest consistent with the purposes of 526 CMR 10.00;"), .nonoperative, 260581⟩,
  -- and (f) Failure to submit required insurance certificate in accordance with 526 CMR 10.02(2).
  ⟨.statement, "", .yes, .no, "and (f) Failure to submit required insurance certificate in accordance with 526 CMR 10.02(2).", [], (.fact "and (f) Failure to submit required insurance certificate in accordance with 526 CMR 10.02(2)."), .nonoperative, 260582⟩,
  -- (6) Appeals. (a) If the Board refuses to issue a License, it shall notify the applicant in writing, setting forth the reasons for denial.
  ⟨.duty, "Appeals. (a) it", (.fact "If the Board refuses to issue a License"), .no, "notify the applicant in writing, setting forth the reasons for denial", [], (.fact "notify the applicant in writing, setting forth the reasons for denial"), .review, 260583⟩,
  -- Except where the denial is for failure to pay fees in accordance with 526 CMR 10.02(1) or submit required insurance certificate in accordance with 526 CMR 10.02(2), within 21 days of receipt of the denial, the applicant may make written demand for a hearing before the Board, or its designee, to determine the reasonableness of the Board's action.
  ⟨.permission, "within 21 days of receipt of the denial, the applicant", .yes, (.fact "Except where the denial is for failure to pay fees in accordance with 526 CMR 10.02(1) or submit required insurance certificate in accordance with 526 CMR 10.02(2)"), "make written demand for a hearing before the Board, or its designee, to determine the reasonableness of the Board's action", [⟨"within 21 days",.le,21,1,"day"⟩], (.fact "make written demand for a hearing before the Board, or its designee, to determine the reasonableness of the Board's action"), .review, 260584⟩,
  -- The hearing shall be held promptly and in accordance with M.G.L. c. 30A and 801 CMR 1.02: Informal/Fair Hearing Rules.
  ⟨.duty, "The hearing", .yes, .no, "be held promptly and in accordance with M.G.L. c. 30A and 801 CMR 1.02: Informal/Fair Hearing Rules", [], (.fact "be held promptly and in accordance with M.G.L. c. 30A and 801 CMR 1.02: Informal/Fair Hearing Rules"), .review, 260585⟩,
  -- If the denial is for failure to pay fees or submit required insurance certificate, the applicant is not entitled to a hearing to determine the reasonableness of the denial, but may resubmit the License Application with the requisite fees and insurance certificate.
  ⟨.permission, "the applicant is not entitled to a hearing to determine the reasonableness of the denial, but", (.fact "If the denial is for failure to pay fees or submit required insurance certificate"), .no, "resubmit the License Application with the requisite fees and insurance certificate", [], (.fact "resubmit the License Application with the requisite fees and insurance certificate"), .review, 260586⟩
]
def art14681p1 : Array Rule := #[
  -- (b) If, after a hearing, the Board or its designee denies the issuance of the License, it shall notify the applicant in writing.
  ⟨.duty, "after a hearing, the Board or its designee denies the issuance of the License, it", (.fact "If"), .no, "notify the applicant in writing", [], (.fact "notify the applicant in writing"), .review, 260587⟩,
  -- Such notice shall be sent by email or first class mail, no later than 30 days after the hearing is concluded, and shall contain the reasons for denial.
  ⟨.duty, "Such notice", .yes, .no, "be sent by email or first class mail, no later than 30 days after the hearing is concluded, and shall contain the reasons for denial", [⟨"no later than 30 days",.le,30,1,"day"⟩], (.both (.fact "be sent by email or first class mail, no later than 30 days after the hearing is concluded,") (.fact "contain the reasons for denial")), .review, 260588⟩,
  -- Within 30 days after receipt of the notice, the applicant may appeal to Superior Court pursuant to M.G.L. c. 30A, § 14 or M.G.L. c. 143, § 71M.
  ⟨.permission, "the applicant", (.fact "Within 30 days after receipt of the notice"), .no, "appeal to Superior Court pursuant to M.G.L. c. 30A, § 14 or M.G.L. c. 143, § 71M", [⟨"Within 30 days",.le,30,1,"day"⟩], (.fact "appeal to Superior Court pursuant to M.G.L. c. 30A, § 14 or M.G.L. c. 143, § 71M"), .review, 260589⟩
]
def art14681 : Article := ⟨14681,"526 CMR 10.04",(art14681p0 ++ art14681p1)⟩

-- 526 CMR 10.05 https://www.mass.gov/regulations/526-CMR-1000-recreational-tramways
def art14682p0 : Array Rule := #[
  -- (l) Annual Inspection. (a) All Tramways shall be inspected by a Certified Inspector prior to being allowed to open to the public.
  ⟨.duty, "Annual Inspection. (a) All Tramways", .yes, .no, "be inspected by a Certified Inspector prior to being allowed to open to the public", [], (.fact "be inspected by a Certified Inspector prior to being allowed to open to the public"), .review, 260590⟩,
  -- (b) Prior to the inspection, the Ski Area Operator shall ensure that the Tramway is ready for the inspection by having all required maintenance and inspections performed.
  ⟨.duty, "Prior to the inspection, the Ski Area Operator", .yes, .no, "ensure that the Tramway is ready for the inspection by having all required maintenance and inspections performed", [], (.fact "ensure that the Tramway is ready for the inspection by having all required maintenance and inspections performed"), .review, 260591⟩,
  -- (c) Operators shall be available to operate the Tramway during the inspection.
  ⟨.duty, "Operators", .yes, .no, "be available to operate the Tramway during the inspection", [], (.fact "be available to operate the Tramway during the inspection"), .review, 260592⟩,
  -- (d) The Operator shall provide to the Certified Inspector the certified inspection report from the previous year.
  ⟨.duty, "The Operator", .yes, .no, "provide to the Certified Inspector the certified inspection report from the previous year", [], (.fact "provide to the Certified Inspector the certified inspection report from the previous year"), .draft, 260593⟩,
  -- (2) Certified Inspector Responsibilities/Duties.
  ⟨.statement, "", .yes, .no, "(2) Certified Inspector Responsibilities/Duties.", [], (.fact "(2) Certified Inspector Responsibilities/Duties."), .nonoperative, 260594⟩,
  -- The Certified Inspector shall: (a) Conduct a physical/visual inspection of the Tramway.
  ⟨.duty, "The Certified Inspector", .yes, .no, "(a) Conduct a physical/visual inspection of the Tramway", [], (.fact "(a) Conduct a physical/visual inspection of the Tramway"), .review, 260595⟩,
  -- (b) Review maintenance and operational Records concerning the Tramway to ensure: 1. that the Manufacturer's Specifications and recommendations as they pertain to parts to be disassembled, inspected, and replaced are followed;
  ⟨.scope, "Review maintenance and operational Records concerning the Tramway to ensure: 1", (.fact "that the Manufacturer's Specifications and recommendations as they"), .no, "parts to be disassembled, inspected, and replaced are followed", [], (.fact "parts to be disassembled, inspected, and replaced are followed"), .review, 260596⟩,
  -- 2. that all pertinent safety bulletins and Manufacturer specified Repairs/ modifications/upkeep requirements have been implemented;
  ⟨.statement, "", .yes, .no, "2. that all pertinent safety bulletins and Manufacturer specified Repairs/ modifications/upkeep requirements have been implemented;", [], (.fact "2. that all pertinent safety bulletins and Manufacturer specified Repairs/ modifications/upkeep requirements have been implemented;"), .nonoperative, 260597⟩,
  -- and 3. compliance with manufacturer maintenance requirements and ANSI B77.l requirements for the previous year.
  ⟨.statement, "", .yes, .no, "and 3. compliance with manufacturer maintenance requirements and ANSI B77.l requirements for the previous year.", [], (.fact "and 3. compliance with manufacturer maintenance requirements and ANSI B77.l requirements for the previous year."), .nonoperative, 260598⟩,
  -- (c) Review Employee Training Documentation for the current year.
  ⟨.statement, "", .yes, .no, "(c) Review Employee Training Documentation for the current year.", [], (.fact "(c) Review Employee Training Documentation for the current year."), .nonoperative, 260599⟩,
  -- (d) Review any specialist's reports required.
  ⟨.statement, "", .yes, .no, "(d) Review any specialist's reports required.", [], (.fact "(d) Review any specialist's reports required."), .nonoperative, 260600⟩,
  -- (e) Conduct operational tests of all Tramways.
  ⟨.statement, "", .yes, .no, "(e) Conduct operational tests of all Tramways.", [], (.fact "(e) Conduct operational tests of all Tramways."), .nonoperative, 260601⟩,
  -- (f) Review the evacuation plans for all Tramways;
  ⟨.statement, "", .yes, .no, "(f) Review the evacuation plans for all Tramways;", [], (.fact "(f) Review the evacuation plans for all Tramways;"), .nonoperative, 260602⟩,
  -- and, (g) Review the certified inspection report from the previous year.
  ⟨.statement, "", .yes, .no, "and, (g) Review the certified inspection report from the previous year.", [], (.fact "and, (g) Review the certified inspection report from the previous year."), .nonoperative, 260603⟩,
  -- (3) Certified Inspector's Report. The Certified Inspectors Report shall:
  ⟨.duty, "Certified Inspector's Report. The Certified Inspectors Report", .yes, .no, "(3) Certified Inspector's Report. The Certified Inspectors Report shall:", [], (.fact "(3) Certified Inspector's Report. The Certified Inspectors Report shall:"), .review, 260604⟩,
  -- (a) Identify all Major Modifications performed on the Tramway for the past year;
  ⟨.statement, "", .yes, .no, "(a) Identify all Major Modifications performed on the Tramway for the past year;", [], (.fact "(a) Identify all Major Modifications performed on the Tramway for the past year;"), .nonoperative, 260605⟩,
  -- (b) Confirm the review of the following Records: 1.
  ⟨.statement, "", .yes, .no, "(b) Confirm the review of the following Records: 1.", [], (.fact "(b) Confirm the review of the following Records: 1."), .nonoperative, 260606⟩,
  -- Specialty Inspection Reports; 2. Manufacturer's Bulletins;
  ⟨.statement, "", .yes, .no, "Specialty Inspection Reports; 2. Manufacturer's Bulletins;", [], (.fact "Specialty Inspection Reports; 2. Manufacturer's Bulletins;"), .nonoperative, 260607⟩,
  -- 3. Maintenance Repair Log; 4. Employee Training Documentation;
  ⟨.statement, "", .yes, .no, "3. Maintenance Repair Log; 4. Employee Training Documentation;", [], (.fact "3. Maintenance Repair Log; 4. Employee Training Documentation;"), .nonoperative, 260608⟩,
  -- 5. Evacuation Plan and Log; 6. Non-destructive Testing Report;
  ⟨.statement, "", .yes, .no, "5. Evacuation Plan and Log; 6. Non-destructive Testing Report;", [], (.fact "5. Evacuation Plan and Log; 6. Non-destructive Testing Report;"), .nonoperative, 260609⟩,
  -- 7. Dynamic Testing Schedule and Report;
  ⟨.statement, "", .yes, .no, "7. Dynamic Testing Schedule and Report;", [], (.fact "7. Dynamic Testing Schedule and Report;"), .nonoperative, 260610⟩,
  -- and 8. Wire Rope Inspection Report.
  ⟨.statement, "", .yes, .no, "and 8. Wire Rope Inspection Report.", [], (.fact "and 8. Wire Rope Inspection Report."), .nonoperative, 260611⟩,
  -- (c) Identify items found to be out of compliance with 526 CMR 10.00, and what action, if any, was performed to bring the Tramway into compliance;
  ⟨.statement, "", .yes, .no, "(c) Identify items found to be out of compliance with 526 CMR 10.00, and what action, if any, was performed to bring the Tramway into compliance;", [], (.fact "(c) Identify items found to be out of compliance with 526 CMR 10.00, and what action, if any, was performed to bring the Tramway into compliance;"), .nonoperative, 260612⟩,
  -- (d) Document any other issues of concern.
  ⟨.statement, "", .yes, .no, "(d) Document any other issues of concern.", [], (.fact "(d) Document any other issues of concern."), .nonoperative, 260613⟩
]
def art14682p1 : Array Rule := #[
  -- (e) Include the signature of the Certified Inspector;
  ⟨.inclusion, "", .yes, .no, "the signature of the Certified Inspector", [], (.fact "the signature of the Certified Inspector"), .review, 260614⟩,
  -- and (f) State the Certified Inspector's name and certification number, printed legibly.
  ⟨.statement, "", .yes, .no, "and (f) State the Certified Inspector's name and certification number, printed legibly.", [], (.fact "and (f) State the Certified Inspector's name and certification number, printed legibly."), .nonoperative, 260615⟩,
  -- Upon completion of the inspection, the Certified Inspector shall submit an inspection report to both the Ski Area Operator and the Board.
  ⟨.duty, "the Certified Inspector", (.fact "Upon completion of the inspection"), .no, "submit an inspection report to both the Ski Area Operator and the Board", [], (.fact "submit an inspection report to both the Ski Area Operator and the Board"), .review, 260616⟩,
  -- Those issues affecting the safety and integrity of the Tramway identified by the Certified Inspector shall be immediately addressed by the Ski Area Operator.
  ⟨.duty, "Those issues affecting the safety and integrity of the Tramway identified by the Certified Inspector", .yes, .no, "be immediately addressed by the Ski Area Operator", [], (.fact "be immediately addressed by the Ski Area Operator"), .review, 260617⟩,
  -- (4) Correction of Non-compliant Items.
  ⟨.statement, "", .yes, .no, "(4) Correction of Non-compliant Items.", [], (.fact "(4) Correction of Non-compliant Items."), .nonoperative, 260618⟩,
  -- (a) Corrective Actions. If the Certified Inspector's report identifies items found to be out of compliance with 526 CMR 10.00, then prior to the issuance of a License by the Board, the Ski Area Operator shall take all necessary actions to correct those items and bring the Tramway into full compliance with 526 CMR 10.00 prior to commencing operations.
  ⟨.duty, "Corrective Actions. then prior to the issuance of a License by the Board, the Ski Area Operator", (.fact "If the Certified Inspector's report identifies items found to be out of compliance with 526 CMR 10.00"), .no, "take all necessary actions to correct those items and bring the Tramway into full compliance with 526 CMR 10.00 prior to commencing operations", [], (.fact "take all necessary actions to correct those items and bring the Tramway into full compliance with 526 CMR 10.00 prior to commencing operations"), .review, 260619⟩,
  -- The Ski Area Operator must have all necessary Repairs and maintenance completed as recommended in the Certified Inspectors report and in accordance with the Manufacturer's Manual and 526 CMR 10.00 prior to commencing operation of the Tramway.
  ⟨.duty, "The Ski Area Operator", .yes, .no, "have all necessary Repairs and maintenance completed as recommended in the Certified Inspectors report and in accordance with the Manufacturer's Manual and 526 CMR 10.00 prior to commencing operation of the Tramway", [], (.fact "have all necessary Repairs and maintenance completed as recommended in the Certified Inspectors report and in accordance with the Manufacturer's Manual and 526 CMR 10.00 prior to commencing operation of the Tramway"), .review, 260620⟩,
  -- The Ski Area Operator shall have all Repairs and maintenance recorded in the Maintenance Repair Log in accordance with 526 CMR 10.00.
  ⟨.duty, "The Ski Area Operator", .yes, .no, "have all Repairs and maintenance recorded in the Maintenance Repair Log in accordance with 526 CMR 10.00", [], (.fact "have all Repairs and maintenance recorded in the Maintenance Repair Log in accordance with 526 CMR 10.00"), .review, 260621⟩,
  -- (b) Prior to Operation (PTO) Affidavit.
  ⟨.statement, "", .yes, .no, "(b) Prior to Operation (PTO) Affidavit.", [], (.fact "(b) Prior to Operation (PTO) Affidavit."), .nonoperative, 260622⟩,
  -- Prior to the issuance of a License, the Ski Area Operator must submit verification that the Tramway is in full compliance with 526 CMR 10.00 by filing a PTO Affidavit with the Board.
  ⟨.duty, "Prior to the issuance of a License, the Ski Area Operator", .yes, .no, "submit verification that the Tramway is in full compliance with 526 CMR 10.00 by filing a PTO Affidavit with the Board", [], (.fact "submit verification that the Tramway is in full compliance with 526 CMR 10.00 by filing a PTO Affidavit with the Board"), .review, 260623⟩,
  -- The PTO Affidavit shall: 1. identify all items that remained out of compliance when the initial inspection report was completed, and 2. attest to the fact that the Ski Area Operator has fully inspected the Tramway in accordance with the requirements of 526 CMR 10.00 and the Manufacturer's Manual and that the Tramway is in full compliance with 526 CMR 10.00.
  ⟨.duty, "The PTO Affidavit", (.fact "when the initial inspection report was completed, and 2. attest to the fact that the Ski Area Operator has fully inspected the Tramway in accordance with the requirements of 526 CMR 10.00 and the Manufacturer's Manual and that the Tramway is in full compliance with 526 CMR 10.00"), .no, "1. identify all items that remained out of compliance", [], (.fact "1. identify all items that remained out of compliance"), .review, 260624⟩,
  -- (5) Daily Preoperational Inspections by the Operator.
  ⟨.statement, "", .yes, .no, "(5) Daily Preoperational Inspections by the Operator.", [], (.fact "(5) Daily Preoperational Inspections by the Operator."), .nonoperative, 260625⟩,
  -- (a) Each day, prior to opening the Tramway to the public, the Tramway Operator shall perform a preoperational Inspection, which shall include physical inspection of the Tramway and all daily inspection requirements and operating tasks set forth in the Manufacturer's Manual and 526 CMR 10.00.
  ⟨.duty, "Each day, prior to opening the Tramway to the public, the Tramway Operator", .yes, .no, "perform a preoperational Inspection, which shall include physical inspection of the Tramway and all daily inspection requirements and operating tasks set forth in the Manufacturer's Manual and 526 CMR 10.00", [], (.fact "perform a preoperational Inspection, which shall include physical inspection of the Tramway and all daily inspection requirements and operating tasks set forth in the Manufacturer's Manual and 526 CMR 10.00"), .review, 260626⟩,
  -- In accordance with 526 CMR 10.00, the Ski Area Owner shall correct any items of non-compliance documented during a preoperational inspection.
  ⟨.duty, "In accordance with 526 CMR 10.00, the Ski Area Owner", .yes, .no, "correct any items of non-compliance documented during a preoperational inspection", [], (.fact "correct any items of non-compliance documented during a preoperational inspection"), .review, 260627⟩,
  -- The Operator shall not open the Tramway to the public until the Tramway is in full compliance with 526 CMR 10.00 and safe for operation.
  ⟨.ban, "The Operator", .yes, .no, "open the Tramway to the public until the Tramway is in full compliance with 526 CMR 10.00 and safe for operation", [], (.fact "open the Tramway to the public until the Tramway is in full compliance with 526 CMR 10.00 and safe for operation"), .review, 260628⟩,
  -- (b) Daily preoperational inspections shall be documented by the Operator in the Daily Preoperational Inspection Log which shall be kept on location with the Tramway.
  ⟨.duty, "Daily preoperational inspections", .yes, .no, "be documented by the Operator in the Daily Preoperational Inspection Log which shall be kept on location with the Tramway", [], (.fact "be documented by the Operator in the Daily Preoperational Inspection Log which shall be kept on location with the Tramway"), .review, 260629⟩,
  -- (c) All Tramway stoppages over 30 minutes occurring during daily operations shall be duly noted in the Daily Preoperational Inspection Log.
  ⟨.duty, "All Tramway stoppages over 30 minutes occurring during daily operations", .yes, .no, "be duly noted in the Daily Preoperational Inspection Log", [], (.fact "be duly noted in the Daily Preoperational Inspection Log"), .review, 260630⟩,
  -- This log shall contain the reason for the stoppage, duration of time the Tramway is shut down and any known mechanical, structural or other problem.
  ⟨.duty, "This log", .yes, .no, "contain the reason for the stoppage, duration of time the Tramway is shut down and any known mechanical, structural or other problem", [], (.fact "contain the reason for the stoppage, duration of time the Tramway is shut down and any known mechanical, structural or other problem"), .review, 260631⟩,
  -- (6) Compliance Inspections. (a) All Tramways and related equipment may be inspected by a State Inspector at any time deemed necessary by the Office to ensure that they are in compliance with 526 CMR 10.00.
  ⟨.permission, "Compliance Inspections. (a) All Tramways and related equipment", .yes, .no, "be inspected by a State Inspector at any time deemed necessary by the Office to ensure that they are in compliance with 526 CMR 10.00", [], (.fact "be inspected by a State Inspector at any time deemed necessary by the Office to ensure that they are in compliance with 526 CMR 10.00"), .review, 260632⟩,
  -- (b) The State Inspector shall document any issues of concern and immediately notify the Ski Area Operator, or the representative thereof, of such concerns.
  ⟨.duty, "The State Inspector", .yes, .no, "document any issues of concern and immediately notify the Ski Area Operator, or the representative thereof, of such concerns", [], (.fact "document any issues of concern and immediately notify the Ski Area Operator, or the representative thereof, of such concerns"), .review, 260633⟩,
  -- The Ski Area Operator shall immediately address issues directly affecting the safety and integrity of the Tramway and related equipment, and correct all items of Non-compliance.
  ⟨.duty, "The Ski Area Operator", .yes, .no, "immediately address issues directly affecting the safety and integrity of the Tramway and related equipment, and correct all items of Non-compliance", [], (.fact "immediately address issues directly affecting the safety and integrity of the Tramway and related equipment, and correct all items of Non-compliance"), .review, 260634⟩,
  -- (c) Whenever the Office or its designee deems a condition in Tramway construction, operation or maintenance to be a threat to public safety, the Office may order the Ski Area Operator to immediately suspend operation of the Tramway until such time as the condition has been remedied.
  ⟨.permission, "operation or maintenance to be a threat to public safety, the Office", (.fact "Whenever the Office or its designee deems a condition in Tramway construction"), .no, "order the Ski Area Operator to immediately suspend operation of the Tramway until such time as the condition has been remedied", [], (.fact "order the Ski Area Operator to immediately suspend operation of the Tramway until such time as the condition has been remedied"), .review, 260635⟩,
  -- The Office reserves the right to exercise the provisions of 526 CMR 10.05(6)(c), notwithstanding any other provisions to the contrary.
  ⟨.statement, "", .yes, .no, "The Office reserves the right to exercise the provisions of 526 CMR 10.05(6)(c), notwithstanding any other provisions to the contrary.", [], (.fact "The Office reserves the right to exercise the provisions of 526 CMR 10.05(6)(c), notwithstanding any other provisions to the contrary."), .nonoperative, 260636⟩,
  -- (d) The Board shall convene as soon as possible following an immediate shutdown by the Office.
  ⟨.duty, "The Board", .yes, .no, "convene as soon as possible following an immediate shutdown by the Office", [], (.fact "convene as soon as possible following an immediate shutdown by the Office"), .review, 260637⟩
]
def art14682p2 : Array Rule := #[
  -- (e) Unless otherwise authorized by the Board, the Tramway shall remain closed until all necessary repairs have been completed and the Tramway is in full compliance with 526 CMR 10.00.
  ⟨.duty, "the Tramway", .yes, (.fact "Unless otherwise authorized by the Board"), "remain closed until all necessary repairs have been completed and the Tramway is in full compliance with 526 CMR 10.00", [], (.fact "remain closed until all necessary repairs have been completed and the Tramway is in full compliance with 526 CMR 10.00"), .review, 260638⟩,
  -- (f) Operation of the Tramway shall not be resumed until the Tramway has been re-inspected by the Office, which shall report itsfindings to the Board, and found to be safe and has been approved for operation by the Board.
  ⟨.ban, "Operation of the Tramway", .yes, .no, "be resumed until the Tramway has been re-inspected by the Office, which shall report itsfindings to the Board, and found to be safe and has been approved for operation by the Board", [], (.fact "be resumed until the Tramway has been re-inspected by the Office, which shall report itsfindings to the Board, and found to be safe and has been approved for operation by the Board"), .review, 260639⟩
]
def art14682 : Article := ⟨14682,"526 CMR 10.05",(art14682p0 ++ (art14682p1 ++ art14682p2))⟩

-- 526 CMR 10.06 https://www.mass.gov/regulations/526-CMR-1000-recreational-tramways
def art14683p0 : Array Rule := #[
  -- (1) NDT Plan. (a) A Ski Area Owner shall obtain all required non-destructive testing plans from the Manufacturer.
  ⟨.duty, "NDT Plan. (a) A Ski Area Owner", .yes, .no, "obtain all required non-destructive testing plans from the Manufacturer", [], (.fact "obtain all required non-destructive testing plans from the Manufacturer"), .draft, 260640⟩,
  -- The plan shall include the Non-destructive testing requirements and schedules.
  ⟨.inclusion, "The plan", .yes, .no, "the Non-destructive testing requirements and schedules", [], (.fact "the Non-destructive testing requirements and schedules"), .review, 260641⟩,
  -- The NDT plan shall include provisions for the Non-destructive testing of all critical structural and mechanical components including grips, clips, hangers, chairs, and cabin and shall comply with ANSI.
  ⟨.inclusion, "The NDT plan", .yes, .no, "provisions for the Non-destructive testing of all critical structural and mechanical components including grips, clips, hangers, chairs, and cabin and shall comply with ANSI", [], (.fact "provisions for the Non-destructive testing of all critical structural and mechanical components including grips, clips, hangers, chairs, and cabin and shall comply with ANSI"), .review, 260642⟩,
  -- (b) Where there is no Manufacturer to provide the required documents, the Ski Area Owner shall obtain a non-destructive testing plan prepared by a Registered Professional Engineer.
  ⟨.duty, "the Ski Area Owner", (.fact "Where there is no Manufacturer to provide the required documents"), .no, "obtain a non-destructive testing plan prepared by a Registered Professional Engineer", [], (.fact "obtain a non-destructive testing plan prepared by a Registered Professional Engineer"), .draft, 260643⟩,
  -- (2) NDT Testing. The Ski Area Owner shall have Non-destructive Testing performed in accordance with the NDT plan.
  ⟨.duty, "NDT Testing. The Ski Area Owner", .yes, .no, "have Non-destructive Testing performed in accordance with the NDT plan", [], (.fact "have Non-destructive Testing performed in accordance with the NDT plan"), .review, 260644⟩,
  -- (3) NDT Report. (a) All NDT testing shall be performed by a Level II or III certified NDT examiner.
  ⟨.duty, "NDT Report. (a) All NDT testing", .yes, .no, "be performed by a Level II or III certified NDT examiner", [], (.fact "be performed by a Level II or III certified NDT examiner"), .review, 260645⟩,
  -- (b) The certified NDT examiner performing the testing shall document their findings in a NDT Report, which shall be maintained by the Ski Area Owner for the life of the Tramway.
  ⟨.duty, "The certified NDT examiner performing the testing", .yes, .no, "document their findings in a NDT Report, which shall be maintained by the Ski Area Owner for the life of the Tramway", [], (.fact "document their findings in a NDT Report, which shall be maintained by the Ski Area Owner for the life of the Tramway"), .review, 260646⟩,
  -- (c) The Ski Area Owner shall submit a NDT report to the Board with the License Application prior to the issuance of an annual License to operate the Tramway.
  ⟨.duty, "The Ski Area Owner", .yes, .no, "submit a NDT report to the Board with the License Application prior to the issuance of an annual License to operate the Tramway", [], (.fact "submit a NDT report to the Board with the License Application prior to the issuance of an annual License to operate the Tramway"), .draft, 260647⟩
]
def art14683 : Article := ⟨14683,"526 CMR 10.06",art14683p0⟩

-- 526 CMR 10.07 https://www.mass.gov/regulations/526-CMR-1000-recreational-tramways
def art14684p0 : Array Rule := #[
  -- The Ski Area Operator shall maintain the following records and make them available to Certified Inspectors and State Inspectors upon request:
  ⟨.duty, "The Ski Area Operator", (.fact "upon request"), .no, "maintain the following records and make them available to Certified Inspectors and State Inspectors", [], (.fact "maintain the following records and make them available to Certified Inspectors and State Inspectors"), .review, 260648⟩,
  -- (1) Manufacturer Manuals and Bulletins.
  ⟨.statement, "", .yes, .no, "(1) Manufacturer Manuals and Bulletins.", [], (.fact "(1) Manufacturer Manuals and Bulletins."), .nonoperative, 260649⟩,
  -- (a) All manuals and Manufacturer's bulletins shall be printed or prepared in English.
  ⟨.duty, "All manuals and Manufacturer's bulletins", .yes, .no, "be printed or prepared in English", [], (.fact "be printed or prepared in English"), .review, 260650⟩,
  -- (b) The Ski Area Operator shall maintain copies of the Manufacturer's Manual, Manufacturer's Bulletins and Operating Manual for each Tramway for which a License is being sought on location with and readily available to Operators and Attendants.
  ⟨.duty, "The Ski Area Operator", .yes, .no, "maintain copies of the Manufacturer's Manual, Manufacturer's Bulletins and Operating Manual for each Tramway for which a License is being sought on location with and readily available to Operators and Attendants", [], (.fact "maintain copies of the Manufacturer's Manual, Manufacturer's Bulletins and Operating Manual for each Tramway for which a License is being sought on location with and readily available to Operators and Attendants"), .review, 260651⟩,
  -- In the event that the Manufacturer's Manual is no longer available, then prior to operation of the Tramway, the Ski Area Operator shall obtain a written operating procedure prepared by a Registered Professional Engineer.
  ⟨.duty, "then prior to operation of the Tramway, the Ski Area Operator", (.fact "In the event that the Manufacturer's Manual is no longer available"), .no, "obtain a written operating procedure prepared by a Registered Professional Engineer", [], (.fact "obtain a written operating procedure prepared by a Registered Professional Engineer"), .review, 260652⟩,
  -- The Ski Area Operator shall maintain copies of the written operating procedure and make them readily available to Operators, Attendants, Certified Inspectors and State Inspectors upon request.
  ⟨.duty, "The Ski Area Operator", (.fact "upon request"), .no, "maintain copies of the written operating procedure and make them readily available to Operators, Attendants, Certified Inspectors and State Inspectors", [], (.fact "maintain copies of the written operating procedure and make them readily available to Operators, Attendants, Certified Inspectors and State Inspectors"), .review, 260653⟩,
  -- (c) The Manufacturer may submit these documents on behalf of all applicants who own or operate a particular Tramway.
  ⟨.permission, "The Manufacturer", .yes, .no, "submit these documents on behalf of all applicants who own or operate a particular Tramway", [], (.fact "submit these documents on behalf of all applicants who own or operate a particular Tramway"), .review, 260654⟩,
  -- (2) Maintenance Repair Log. The Owner shall keep a Maintenance Repair Log in accordance with 526 CMR 10.00 for the life of each Tramway.
  ⟨.duty, "Maintenance Repair Log. The Owner", .yes, .no, "keep a Maintenance Repair Log in accordance with 526 CMR 10.00 for the life of each Tramway", [], (.fact "keep a Maintenance Repair Log in accordance with 526 CMR 10.00 for the life of each Tramway"), .review, 260655⟩,
  -- (3) Daily Preoperational Inspection Log.
  ⟨.statement, "", .yes, .no, "(3) Daily Preoperational Inspection Log.", [], (.fact "(3) Daily Preoperational Inspection Log."), .nonoperative, 260656⟩,
  -- The Ski Area Operator shall keep Daily Preoperational Inspection Logs in accordance with 526 CMR l0.05(5) for each Tramway, and keep those logs for a period of one year from the date of any inspection.
  ⟨.duty, "The Ski Area Operator", .yes, .no, "keep Daily Preoperational Inspection Logs in accordance with 526 CMR l0.05(5) for each Tramway, and keep those logs for a period of one year from the date of any inspection", [], (.both (.fact "keep Daily Preoperational Inspection Logs in accordance with 526 CMR l0.05(5) for each Tramway,") (.fact "keep those logs for a period of one year from the date of any inspection")), .review, 260657⟩,
  -- (4) Employee Training Documentation.
  ⟨.statement, "", .yes, .no, "(4) Employee Training Documentation.", [], (.fact "(4) Employee Training Documentation."), .nonoperative, 260658⟩,
  -- The Ski Area Operator shall keep Employee Training Documentation in accordance with 526 CMR 10.09(2)(e) for each Operator and Attendant for a period of one year following termination of employment.
  ⟨.duty, "The Ski Area Operator", .yes, .no, "keep Employee Training Documentation in accordance with 526 CMR 10.09(2)(e) for each Operator and Attendant for a period of one year following termination of employment", [], (.fact "keep Employee Training Documentation in accordance with 526 CMR 10.09(2)(e) for each Operator and Attendant for a period of one year following termination of employment"), .review, 260659⟩
]
def art14684 : Article := ⟨14684,"526 CMR 10.07",art14684p0⟩

-- 526 CMR 10.08 https://www.mass.gov/regulations/526-CMR-1000-recreational-tramways
def art14685p0 : Array Rule := #[
  -- (1) There Are Inherent Risks in Riding Tramways.
  ⟨.statement, "", .yes, .no, "(1) There Are Inherent Risks in Riding Tramways.", [], (.fact "(1) There Are Inherent Risks in Riding Tramways."), .nonoperative, 260660⟩,
  -- Riders accept the risks inherent in such participation of which the ordinary prudent person is or should be aware.
  ⟨.procedure, "Riders accept the risks inherent in such participation of", (.fact "which the ordinary prudent person is or"), .no, "be aware", [], (.fact "be aware"), .review, 260661⟩,
  -- No Rider shall embark or disembark upon a Tramway except at a designated locations and during designated hours of operation, throw or expel any object from any Tramway while riding thereon, act in any manner while riding on a Tramway that may interfere with its proper or safe operation, engage in any type of conduct which may injure any person, or place any object in the uphill ski track which may cause another to fall while traveling uphill on a Tramway, or cross the uphill track of a Tramway except at designated locations.
  ⟨.ban, "Rider", (.fact "upon a Tramway except at a designated locations and during designated hours of operation, throw or expel any object from any Tramway while riding thereon, act in any manner while riding on a Tramway that may interfere with its proper or safe operation, engage in any type of conduct which may injure any person, or place any object in the uphill ski track which may cause another to fall while traveling uphill on a Tramway, or cross the uphill track of a Tramway except at designated locations"), .no, "embark or disembark", [], (.fact "embark or disembark"), .review, 260662⟩,
  -- (2) A Rider who boards a Tramway shall be presumed to have sufficient abilities to use the same and shall follow any written or oral instruction given regarding its use and no Ridershall embark on a Tramway without authority of the Operator.
  ⟨.duty, "A Rider", (.fact "who boards a Tramway"), .no, "be presumed to have sufficient abilities to use the same and shall follow any written or oral instruction given regarding its use and no Ridershall embark on a Tramway without authority of the Operator", [], (.fact "be presumed to have sufficient abilities to use the same and shall follow any written or oral instruction given regarding its use and no Ridershall embark on a Tramway without authority of the Operator"), .review, 260663⟩,
  -- (3) Riders shall: (a) exercise good judgment and act in a responsible manner while using any Tramway.
  ⟨.duty, "Riders", .yes, .no, "(a) exercise good judgment and act in a responsible manner while using any Tramway", [], (.fact "(a) exercise good judgment and act in a responsible manner while using any Tramway"), .review, 260664⟩,
  -- (b) obey all instructional and warning signs posted on the Tramway.
  ⟨.statement, "", .yes, .no, "(b) obey all instructional and warning signs posted on the Tramway.", [], (.fact "(b) obey all instructional and warning signs posted on the Tramway."), .nonoperative, 260665⟩,
  -- (c) not place themselves on any Tramway when under the influence of drugs and/or alcohol.
  ⟨.statement, "", .yes, .no, "(c) not place themselves on any Tramway when under the influence of drugs and/or alcohol.", [], (.fact "(c) not place themselves on any Tramway when under the influence of drugs and/or alcohol."), .nonoperative, 260666⟩,
  -- (d) use all Tramway safety devices provided to ensure theirsafety.
  ⟨.statement, "", .yes, .no, "(d) use all Tramway safety devices provided to ensure theirsafety.", [], (.fact "(d) use all Tramway safety devices provided to ensure theirsafety."), .nonoperative, 260667⟩,
  -- No person shall bypass, remove or make any safety device inoperable.
  ⟨.ban, "person", .yes, .no, "bypass, remove or make any safety device inoperable", [], (.fact "bypass, remove or make any safety device inoperable"), .review, 260668⟩
]
def art14685 : Article := ⟨14685,"526 CMR 10.08",art14685p0⟩

-- 526 CMR 10.09 https://www.mass.gov/regulations/526-CMR-1000-recreational-tramways
def art14686p0 : Array Rule := #[
  -- (1) Operation and Maintenance. (a) The Ski Area Operator shall not install, operate or allow to be operated any Tramway that does not have a valid License pursuant to 526 CMR 10.00.
  ⟨.ban, "Operation and Maintenance. (a) The Ski Area Operator", .yes, .no, "install, operate or allow to be operated any Tramway that does not have a valid License pursuant to 526 CMR 10.00", [], (.fact "install, operate or allow to be operated any Tramway that does not have a valid License pursuant to 526 CMR 10.00"), .review, 260669⟩,
  -- (b) The Ski Area Operator shall maintain Tramways in conformance with the Manufacturer's Specifications and in accordance with 526 CMR 10.00.
  ⟨.duty, "The Ski Area Operator", .yes, .no, "maintain Tramways in conformance with the Manufacturer's Specifications and in accordance with 526 CMR 10.00", [], (.fact "maintain Tramways in conformance with the Manufacturer's Specifications and in accordance with 526 CMR 10.00"), .review, 260670⟩,
  -- (c) The Ski Area Operator shall complete regular Repair and maintenance work on Tramways as required by the Manufacturer's Manual, Manufacturer's Bulletins, and 526 CMR 10.00, and shall have all maintenance and Repair work including replacement of any parts or components of the Tramway documented by a Maintenance Mechanic in the Maintenance Repair Log.
  ⟨.duty, "The Ski Area Operator", .yes, .no, "complete regular Repair and maintenance work on Tramways as required by the Manufacturer's Manual, Manufacturer's Bulletins, and 526 CMR 10.00, and shall have all maintenance and Repair work including replacement of any parts or components of the Tramway documented by a Maintenance Mechanic in the Maintenance Repair Log", [], (.both (.fact "complete regular Repair and maintenance work on Tramways as required by the Manufacturer's Manual, Manufacturer's Bulletins, and 526 CMR 10.00,") (.fact "have all maintenance and Repair work including replacement of any parts or components of the Tramway documented by a Maintenance Mechanic in the Maintenance Repair Log")), .review, 260671⟩,
  -- (d) The Ski Area Operator shall ensure that the number of Operators and Attendants necessary to safely operate the Tramway, as specified in the Manufacturer's Manual and the Operating Manual are on site and in the correct location(s).
  ⟨.duty, "The Ski Area Operator", .yes, .no, "ensure that the number of Operators and Attendants necessary to safely operate the Tramway, as specified in the Manufacturer's Manual and the Operating Manual are on site and in the correct location(s)", [], (.fact "ensure that the number of Operators and Attendants necessary to safely operate the Tramway, as specified in the Manufacturer's Manual and the Operating Manual are on site and in the correct location(s)"), .review, 260672⟩,
  -- (2) Operator and Attendant Requirements and Training.
  ⟨.statement, "", .yes, .no, "(2) Operator and Attendant Requirements and Training.", [], (.fact "(2) Operator and Attendant Requirements and Training."), .nonoperative, 260673⟩,
  -- (a) Operators shall be at least 18 years old.
  ⟨.duty, "Operators", .yes, .no, "be at least 18 years old", [⟨"at least 18 years",.ge,18,1,"year"⟩], (.fact "be at least 18 years old"), .review, 260674⟩,
  -- (b) Attendants shall be at least 16 years old.
  ⟨.duty, "Attendants", .yes, .no, "be at least 16 years old", [⟨"at least 16 years",.ge,16,1,"year"⟩], (.fact "be at least 16 years old"), .review, 260675⟩,
  -- (c) Operator and Attendant duties shall include: 1. maintaining orderly passenger traffic conditions within their area of jurisdiction;
  ⟨.inclusion, "Operator and Attendant duties", .yes, .no, "1. maintaining orderly passenger traffic conditions within their area of jurisdiction", [], (.fact "1. maintaining orderly passenger traffic conditions within their area of jurisdiction"), .review, 260676⟩,
  -- 2. advising and assisting Riders as required;
  ⟨.statement, "", .yes, .no, "2. advising and assisting Riders as required;", [], (.fact "2. advising and assisting Riders as required;"), .nonoperative, 260677⟩,
  -- 3. loading Riders on and unloading Riders from Tramways while maintaining surveillance of his or her area of jurisdiction;
  ⟨.statement, "", .yes, .no, "3. loading Riders on and unloading Riders from Tramways while maintaining surveillance of his or her area of jurisdiction;", [], (.fact "3. loading Riders on and unloading Riders from Tramways while maintaining surveillance of his or her area of jurisdiction;"), .nonoperative, 260678⟩,
  -- and, 4. advising the supervisor of all conditions and occurrences that may adversely affect the safety of operation.
  ⟨.permission, "and, 4. advising the supervisor of all conditions and occurrences", (.fact "that"), .no, "adversely affect the safety of operation", [], (.fact "adversely affect the safety of operation"), .review, 260679⟩,
  -- (d) In addition to the duties listed in 526 CMR 10.09(2)(c), Operator duties shall include 1. assuming responsible charge of a Tramway;
  ⟨.inclusion, "In addition to the duties listed in 526 CMR 10.09(2)(c), Operator duties", .yes, .no, "1. assuming responsible charge of a Tramway", [], (.fact "1. assuming responsible charge of a Tramway"), .review, 260680⟩,
  -- 2. assigning and supervising all Attendants at the Tramway;
  ⟨.statement, "", .yes, .no, "2. assigning and supervising all Attendants at the Tramway;", [], (.fact "2. assigning and supervising all Attendants at the Tramway;"), .nonoperative, 260681⟩,
  -- and 3. maintaining the Pre-Operational Log as required by 526 CMR.
  ⟨.statement, "", .yes, .no, "and 3. maintaining the Pre-Operational Log as required by 526 CMR.", [], (.fact "and 3. maintaining the Pre-Operational Log as required by 526 CMR."), .nonoperative, 260682⟩,
  -- (e) Training. The Ski Area Operator shall ensure that all Operators and Attendants are trained to operate the Tramway and perform their duties based on the Manufacturer's Requirements, Operational Manual and Manufacturer Bulletins, safety alerts or other notices related to operational requirements.
  ⟨.duty, "Training. The Ski Area Operator", .yes, .no, "ensure that all Operators and Attendants are trained to operate the Tramway and perform their duties based on the Manufacturer's Requirements, Operational Manual and Manufacturer Bulletins, safety alerts or other notices related to operational requirements", [], (.fact "ensure that all Operators and Attendants are trained to operate the Tramway and perform their duties based on the Manufacturer's Requirements, Operational Manual and Manufacturer Bulletins, safety alerts or other notices related to operational requirements"), .review, 260683⟩,
  -- The Ski Area Operator shall ensure that: 1.
  ⟨.duty, "The Ski Area Operator", .yes, .no, "ensure that: 1", [], (.fact "ensure that: 1"), .draft, 260684⟩,
  -- All Operators and Attendants are trained in the operational and emergency procedures pertaining to the Operator or Attendant's assignment.
  ⟨.statement, "", .yes, .no, "All Operators and Attendants are trained in the operational and emergency procedures pertaining to the Operator or Attendant's assignment.", [], (.fact "All Operators and Attendants are trained in the operational and emergency procedures pertaining to the Operator or Attendant's assignment."), .nonoperative, 260685⟩,
  -- This training shall include instruction for observation of any potentially dangerous operational or mechanical developments within the Operator or Attendant's view.
  ⟨.inclusion, "This training", .yes, .no, "instruction for observation of any potentially dangerous operational or mechanical developments within the Operator or Attendant's view", [], (.fact "instruction for observation of any potentially dangerous operational or mechanical developments within the Operator or Attendant's view"), .review, 260686⟩,
  -- 2. Operators and Attendants shall be properly trained before being assigned the duties of operating or attending to a Tramway.
  ⟨.duty, "2. Operators and Attendants", .yes, .no, "be properly trained before being assigned the duties of operating or attending to a Tramway", [], (.fact "be properly trained before being assigned the duties of operating or attending to a Tramway"), .review, 260687⟩,
  -- The Ski Area Operator shall maintain Employee Training Documentation signed by each Operator and Attendant to verify the completion of training.
  ⟨.duty, "The Ski Area Operator", .yes, .no, "maintain Employee Training Documentation signed by each Operator and Attendant to verify the completion of training", [], (.fact "maintain Employee Training Documentation signed by each Operator and Attendant to verify the completion of training"), .review, 260688⟩,
  -- 3. Operators and Attendants shall have access to a copy of the Operating Manual and shall have the ability to read and understand it so as to safely operate and communicate safe riding policies to Riders.
  ⟨.duty, "3. Operators and Attendants", .yes, .no, "have access to a copy of the Operating Manual and shall have the ability to read and understand it so as to safely operate and communicate safe riding policies to Riders", [], (.both (.fact "have access to a copy of the Operating Manual") (.fact "have the ability to read and understand it so as to safely operate and communicate safe riding policies to Riders")), .review, 260689⟩,
  -- 4. Operators and Attendants shall be trained to be aware of the motions and sounds attributed to the normal operation of the Tramway.
  ⟨.duty, "4. Operators and Attendants", .yes, .no, "be trained to be aware of the motions and sounds attributed to the normal operation of the Tramway", [], (.fact "be trained to be aware of the motions and sounds attributed to the normal operation of the Tramway"), .review, 260690⟩,
  -- Operators and Attendants shall be familiar with how the Tramway looks when it is functioning normally, and be alert to any unusual conditions.
  ⟨.duty, "Operators and Attendants", (.fact "when it is functioning normally, and be alert to any unusual conditions"), .no, "be familiar with how the Tramway looks", [], (.fact "be familiar with how the Tramway looks"), .review, 260691⟩,
  -- If there are any changes in the normal operating condition, operation shall cease and the Ski Area Operator shall be notified immediately.
  ⟨.duty, "operation", (.fact "If there are any changes in the normal operating condition"), .no, "cease and the Ski Area Operator shall be notified immediately", [], (.fact "cease and the Ski Area Operator shall be notified immediately"), .review, 260692⟩
]
def art14686p1 : Array Rule := #[
  -- The Ski Area Operator will decide the appropriate action to be taken.
  ⟨.procedure, "The Ski Area Operator", .yes, .no, "decide the appropriate action to be taken", [], (.fact "decide the appropriate action to be taken"), .review, 260693⟩,
  -- 5. Operators and Attendants shall know the whereabouts of all Safety Equipment which shall be maintained at appropriate locations on site.
  ⟨.duty, "5. Operators and Attendants", .yes, .no, "know the whereabouts of all Safety Equipment which shall be maintained at appropriate locations on site", [], (.fact "know the whereabouts of all Safety Equipment which shall be maintained at appropriate locations on site"), .review, 260694⟩,
  -- 6. An amended list of Operators and Attendants trained subsequent to the License Application shall be maintained by the Ski Area Operator.
  ⟨.duty, "6. An amended list of Operators and Attendants trained subsequent to the License Application", .yes, .no, "be maintained by the Ski Area Operator", [], (.fact "be maintained by the Ski Area Operator"), .review, 260695⟩,
  -- (f) Restrictions. No Operator or Attendant while under the influence of drugs and/or alcohol shall operate any Tramway, nor load or unload a Rider.
  ⟨.duty, "Restrictions. No Operator or Attendant while under the influence of drugs and/or alcohol", .yes, .no, "operate any Tramway, nor load or unload a Rider", [], (.fact "operate any Tramway, nor load or unload a Rider"), .review, 260696⟩,
  -- (3) Proximity to Overhead High Voltage Lines.
  ⟨.statement, "", .yes, .no, "(3) Proximity to Overhead High Voltage Lines.", [], (.fact "(3) Proximity to Overhead High Voltage Lines."), .nonoperative, 260697⟩,
  -- The Ski Area Operator shall ensure that Tramways are located so that they do not come in close proximity to overhead high voltage lines, which could result in electrocution or Tramway damage.
  ⟨.duty, "The Ski Area Operator", .yes, .no, "ensure that Tramways are located so that they do not come in close proximity to overhead high voltage lines, which could result in electrocution or Tramway damage", [], (.fact "ensure that Tramways are located so that they do not come in close proximity to overhead high voltage lines, which could result in electrocution or Tramway damage"), .review, 260698⟩,
  -- (4) Protection against Moving Parts or Other Hazards and Clearance Envelopes.
  ⟨.statement, "", .yes, .no, "(4) Protection against Moving Parts or Other Hazards and Clearance Envelopes.", [], (.fact "(4) Protection against Moving Parts or Other Hazards and Clearance Envelopes."), .nonoperative, 260699⟩,
  -- (a) The Ski Area Operator shall be aware of any construction equipment or vehicles operating in the immediate vicinity.
  ⟨.duty, "The Ski Area Operator", .yes, .no, "be aware of any construction equipment or vehicles operating in the immediate vicinity", [], (.fact "be aware of any construction equipment or vehicles operating in the immediate vicinity"), .review, 260700⟩,
  -- The Ski Area Operator shall remove any equipment encroaching on the normal range of motion of the Tramway to a safe distance.
  ⟨.duty, "The Ski Area Operator", .yes, .no, "remove any equipment encroaching on the normal range of motion of the Tramway to a safe distance", [], (.fact "remove any equipment encroaching on the normal range of motion of the Tramway to a safe distance"), .draft, 260701⟩,
  -- (b) The Ski Area Operator shall not allow a Tramway to be used or operated while any person is so located as to be endangered by it.
  ⟨.ban, "The Ski Area Operator", .yes, .no, "allow a Tramway to be used or operated while any person is so located as to be endangered by it", [], (.fact "allow a Tramway to be used or operated while any person is so located as to be endangered by it"), .review, 260702⟩,
  -- The Ski Area Operator shall fence, barricade, or otherwise guard the Tramway against public intrusion in areas where persons may be endangered.
  ⟨.duty, "The Ski Area Operator", (.fact "where persons may be endangered"), .no, "fence, barricade, or otherwise guard the Tramway against public intrusion in areas", [], (.fact "fence, barricade, or otherwise guard the Tramway against public intrusion in areas"), .review, 260703⟩,
  -- (c) Where a public access, queuing, loading or unloading area is under the Tramway, the Ski Area Operator shall provide overhead protection from objects that might reasonably be expected to fall from a ride (for example, items carried or worn by Riders) unless otherwise allowed by the Board.
  ⟨.duty, "queuing, loading or unloading area is under the Tramway, the Ski Area Operator", (.fact "Where a public access"), (.fact "unless otherwise allowed by the Board"), "provide overhead protection from objects that might reasonably be expected to fall from a ride (for example, items carried or worn by Riders)", [], (.fact "provide overhead protection from objects that might reasonably be expected to fall from a ride (for example, items carried or worn by Riders)"), .review, 260704⟩,
  -- (d) The Ski Area Operator shall enclose, barricade, or otherwise effectively guard machinery used in or with a Tramway against contact.
  ⟨.duty, "The Ski Area Operator", .yes, .no, "enclose, barricade, or otherwise effectively guard machinery used in or with a Tramway against contact", [], (.fact "enclose, barricade, or otherwise effectively guard machinery used in or with a Tramway against contact"), .review, 260705⟩,
  -- The Ski Area Operator shall replace guards removed for maintenance purposes before normal operation is resumed.
  ⟨.duty, "The Ski Area Operator", .yes, .no, "replace guards removed for maintenance purposes before normal operation is resumed", [], (.fact "replace guards removed for maintenance purposes before normal operation is resumed"), .draft, 260706⟩,
  -- (e) The Ski Area Operator shall ensure that each Tramway is rendered inoperable when not attended or in use.
  ⟨.duty, "The Ski Area Operator", (.fact "when not attended or in use"), .no, "ensure that each Tramway is rendered inoperable", [], (.fact "ensure that each Tramway is rendered inoperable"), .review, 260707⟩,
  -- (f) The Ski Area Operator shall maintain clearance envelopes per Manufacturer's Specifications at all times during the operation of a Tramway.
  ⟨.duty, "The Ski Area Operator", .yes, .no, "maintain clearance envelopes per Manufacturer's Specifications at all times during the operation of a Tramway", [], (.fact "maintain clearance envelopes per Manufacturer's Specifications at all times during the operation of a Tramway"), .draft, 260708⟩,
  -- (g) The Ski Area Operator shall secure decorations including but not limited to flags, or lighting fixtures in a fashion where they will not create a hazard to Riders or members of the public in the event of high winds or normal vibration caused by moving equipment and shall place such decorations far enough from the Tramway so as not to encroach on the clearance envelope.
  ⟨.duty, "The Ski Area Operator", (.fact "where they will not create a hazard to Riders or members of the public in the event of high winds or normal vibration caused by moving equipment and shall place such decorations far enough from the Tramway so as not to encroach on the clearance envelope"), .no, "secure decorations including but not limited to flags, or lighting fixtures in a fashion", [], (.fact "secure decorations including but not limited to flags, or lighting fixtures in a fashion"), .review, 260709⟩,
  -- (5) Wind and Storm Hazards. (a) The Ski Area Operator shall ensure that Operators are aware of dangerous weather conditions including, but not limited to, wind, rain, lightning and any approaching storm.
  ⟨.duty, "Wind and Storm Hazards. (a) The Ski Area Operator", .yes, .no, "ensure that Operators are aware of dangerous weather conditions including, but not limited to, wind, rain, lightning and any approaching storm", [], (.fact "ensure that Operators are aware of dangerous weather conditions including, but not limited to, wind, rain, lightning and any approaching storm"), .review, 260710⟩,
  -- (b) The Ski Area Operator shall not allow a Tramway which is exposed to wind or storm to be operated under dangerous weather conditions except to unload Riders.
  ⟨.ban, "The Ski Area Operator", .yes, (.fact "except to unload Riders"), "allow a Tramway which is exposed to wind or storm to be operated under dangerous weather conditions", [], (.fact "allow a Tramway which is exposed to wind or storm to be operated under dangerous weather conditions"), .review, 260711⟩,
  -- (c) The Ski Area Operator shall follow Manufacturer wind and weather-related restrictions during periods of wind or storm.
  ⟨.duty, "The Ski Area Operator", .yes, .no, "follow Manufacturer wind and weather-related restrictions during periods of wind or storm", [], (.fact "follow Manufacturer wind and weather-related restrictions during periods of wind or storm"), .review, 260712⟩,
  -- The restrictions shall be addressed in the Operator's Manual, which shall be on site at all times.
  ⟨.duty, "The restrictions", .yes, .no, "be addressed in the Operator's Manual, which shall be on site at all times", [], (.fact "be addressed in the Operator's Manual, which shall be on site at all times"), .review, 260713⟩,
  -- (6) Lighting. (a) The Ski Area Operator shall ensure that when Tramways are in operation or are occupied, including during ingress and egress, they shall have illumination by natural or artificial means sufficient to guard against injuries to the Riders.
  ⟨.duty, "Lighting. (a) The Ski Area Operator", (.fact "when Tramways are in operation or are occupied, including during ingress and egress, they shall have illumination by natural or artificial means sufficient to guard against injuries to the Riders"), .no, "ensure that", [], (.fact "ensure that"), .review, 260714⟩,
  -- (b) The Ski Area Operator shall provide proper guarding to all florescent lighting to prevent shattering of glass on Riders.
  ⟨.duty, "The Ski Area Operator", .yes, .no, "provide proper guarding to all florescent lighting to prevent shattering of glass on Riders", [], (.fact "provide proper guarding to all florescent lighting to prevent shattering of glass on Riders"), .draft, 260715⟩,
  -- (7) Chair Safety. (All Aerial Lifts).
  ⟨.statement, "", .yes, .no, "(7) Chair Safety. (All Aerial Lifts).", [], (.fact "(7) Chair Safety. (All Aerial Lifts)."), .nonoperative, 260716⟩
]
def art14686p2 : Array Rule := #[
  -- Each chair shall be equipped with a railing at each side, to a height of not less than four inches (10cm) above the seat for a distance of not less than 12 inches (30cm) from the back of the seat, and shall be equipped with a restraining device which will not open under forward pressure.
  ⟨.duty, "Each chair", .yes, .no, "be equipped with a railing at each side, to a height of not less than four inches (10cm) above the seat for a distance of not less than 12 inches (30cm) from the back of the seat, and shall be equipped with a restraining device which will not open under forward pressure", [⟨"not less than four inches",.ge,4,1,"inch"⟩, ⟨"not less than 12 inches",.ge,12,1,"inch"⟩], (.both (.fact "be equipped with a railing at each side, to a height of not less than four inches (10cm) above the seat for a distance of not less than 12 inches (30cm) from the back of the seat,") (.fact "be equipped with a restraining device which will not open under forward pressure")), .review, 260717⟩,
  -- (8) Transfer of Ownership. Upon the transfer of ownership of any Tramway, the Owner of the Tramway being transferred shall notify the Board in writing of the transfer, and shall transfer all Records pertaining to that Tramway to the new owner.
  ⟨.duty, "Transfer of Ownership. the Owner of the Tramway being transferred", (.fact "Upon the transfer of ownership of any Tramway"), .no, "notify the Board in writing of the transfer, and shall transfer all Records pertaining to that Tramway to the new owner", [], (.both (.fact "notify the Board in writing of the transfer,") (.fact "transfer all Records pertaining to that Tramway to the new owner")), .review, 260718⟩,
  -- The new owner shall obtain a new License prior to operating the Tramway.
  ⟨.duty, "The new owner", .yes, .no, "obtain a new License prior to operating the Tramway", [], (.fact "obtain a new License prior to operating the Tramway"), .draft, 260719⟩
]
def art14686 : Article := ⟨14686,"526 CMR 10.09",(art14686p0 ++ (art14686p1 ++ art14686p2))⟩

-- 526 CMR 10.10 https://www.mass.gov/regulations/526-CMR-1000-recreational-tramways
def art14687p0 : Array Rule := #[
  -- (1) All tramway incidents involving a Serious Injury shall be immediately reported to the Board through the Department Incident Hotline.
  ⟨.duty, "All tramway incidents involving a Serious Injury", .yes, .no, "be immediately reported to the Board through the Department Incident Hotline", [], (.fact "be immediately reported to the Board through the Department Incident Hotline"), .review, 260720⟩,
  -- A Tramway Incident Report shall be sent to the Board for all Reportable Tramway Incidents postmarked within four days of such incident.
  ⟨.duty, "A Tramway Incident Report", .yes, .no, "be sent to the Board for all Reportable Tramway Incidents postmarked within four days of such incident", [⟨"within four days",.le,4,1,"day"⟩], (.both (.fact "be sent to the Board for all Reportable Tramway Incidents postmarked") (.quantity "elapsed | within four days of such incident" ⟨"within four days",.le,4,1,"day"⟩)), .review, 260721⟩,
  -- (2) Serious Injury. (a) When a Serious Injury results from a possible malfunction of a Tramway, the Ski Area Operator shall immediately stop operation of the Tramway and notify the Board.
  ⟨.duty, "Serious Injury. (a) the Ski Area Operator", (.fact "When a Serious Injury results from a possible malfunction of a Tramway"), .no, "immediately stop operation of the Tramway and notify the Board", [], (.fact "immediately stop operation of the Tramway and notify the Board"), .review, 260722⟩,
  -- No part of the Tramway or the surrounding area shall be removed or disturbed before written permission has been given by the Board or its designee, except to the extent that such action is necessary to avoid further Serious Injury.
  ⟨.ban, "part of the Tramway or the surrounding area", .yes, (.fact "except to the extent that such action is necessary to avoid further Serious Injury"), "be removed or disturbed before written permission has been given by the Board or its designee", [], (.fact "be removed or disturbed before written permission has been given by the Board or its designee"), .review, 260723⟩,
  -- (b) An investigation of the incident shall precede any authorization to resume public operation of the Tramway.
  ⟨.duty, "An investigation of the incident", .yes, .no, "precede any authorization to resume public operation of the Tramway", [], (.fact "precede any authorization to resume public operation of the Tramway"), .draft, 260724⟩,
  -- The report of investigation shall include a factual account of the incident, the nature and extent of injuries to persons, damage to the Tramway, any witness statements, any other pertinent details, and recommendations for remedial measures to be taken prior to resuming operation.
  ⟨.inclusion, "The report of investigation", .yes, .no, "a factual account of the incident, the nature and extent of injuries to persons, damage to the Tramway, any witness statements, any other pertinent details, and recommendations for remedial measures to be taken prior to resuming operation", [], (.fact "a factual account of the incident, the nature and extent of injuries to persons, damage to the Tramway, any witness statements, any other pertinent details, and recommendations for remedial measures to be taken prior to resuming operation"), .review, 260725⟩,
  -- (3) Immediate Shutdown. (a) Whenever the Board or its designee deems a condition in Tramway construction, operation or maintenance to be a threat to public safety, it may order the Ski Area Operator to immediately suspend operation of the Tramway until such time as the condition has been remedied.
  ⟨.permission, "Immediate Shutdown. (a) operation or maintenance to be a threat to public safety, it", (.fact "Whenever the Board or its designee deems a condition in Tramway construction"), .no, "order the Ski Area Operator to immediately suspend operation of the Tramway until such time as the condition has been remedied", [], (.fact "order the Ski Area Operator to immediately suspend operation of the Tramway until such time as the condition has been remedied"), .review, 260726⟩,
  -- The Board reserves the right to exercise the provisions in 526 CMR 10.10(3) notwithstanding any other provision to the contrary.
  ⟨.statement, "", .yes, .no, "The Board reserves the right to exercise the provisions in 526 CMR 10.10(3) notwithstanding any other provision to the contrary.", [], (.fact "The Board reserves the right to exercise the provisions in 526 CMR 10.10(3) notwithstanding any other provision to the contrary."), .nonoperative, 260727⟩,
  -- (b) Items which may warrant immediate Tramway shut down by the Board include: 1.
  ⟨.permission, "Items", (.fact "which"), .no, "warrant immediate Tramway shut down by the Board include: 1", [], (.fact "warrant immediate Tramway shut down by the Board include: 1"), .review, 260728⟩,
  -- Failure of the safety system; 2. Failure of the limit switch, derailment system or stop switch;
  ⟨.statement, "", .yes, .no, "Failure of the safety system; 2. Failure of the limit switch, derailment system or stop switch;", [], (.fact "Failure of the safety system; 2. Failure of the limit switch, derailment system or stop switch;"), .nonoperative, 260729⟩,
  -- 3. Counterweight striking ground or tension carriage improperly positioned and improper functioning of the hydraulic/pneumatic system;
  ⟨.statement, "", .yes, .no, "3. Counterweight striking ground or tension carriage improperly positioned and improper functioning of the hydraulic/pneumatic system;", [], (.fact "3. Counterweight striking ground or tension carriage improperly positioned and improper functioning of the hydraulic/pneumatic system;"), .nonoperative, 260730⟩,
  -- 4. Improper functioning brakes or back stops;
  ⟨.statement, "", .yes, .no, "4. Improper functioning brakes or back stops;", [], (.fact "4. Improper functioning brakes or back stops;"), .nonoperative, 260731⟩,
  -- 5. Non-functioning Tramway communication system;
  ⟨.statement, "", .yes, .no, "5. Non-functioning Tramway communication system;", [], (.fact "5. Non-functioning Tramway communication system;"), .nonoperative, 260732⟩,
  -- 6. The occurrence of a Serious Injury due to a defect or malfunction of the Tramway;
  ⟨.statement, "", .yes, .no, "6. The occurrence of a Serious Injury due to a defect or malfunction of the Tramway;", [], (.fact "6. The occurrence of a Serious Injury due to a defect or malfunction of the Tramway;"), .nonoperative, 260733⟩,
  -- or 7. Any other condition, which may affect safe operation of the Tramway.
  ⟨.permission, "or 7. Any other condition", (.fact "which"), .no, "affect safe operation of the Tramway", [], (.fact "affect safe operation of the Tramway"), .review, 260734⟩,
  -- (4) Re-inspection Following Immediate Shutdown.
  ⟨.statement, "", .yes, .no, "(4) Re-inspection Following Immediate Shutdown.", [], (.fact "(4) Re-inspection Following Immediate Shutdown."), .nonoperative, 260735⟩,
  -- (a) The Tramway shall remain closed until all necessary repairs have been completed to the satisfaction of the Board.
  ⟨.duty, "The Tramway", .yes, .no, "remain closed until all necessary repairs have been completed to the satisfaction of the Board", [], (.fact "remain closed until all necessary repairs have been completed to the satisfaction of the Board"), .draft, 260736⟩,
  -- (b) Operation of the Tramway shall not be resumed until the Tramway has been re-inspected by a certified inspector and found to be safe for operation by the Board.
  ⟨.ban, "Operation of the Tramway", .yes, .no, "be resumed until the Tramway has been re-inspected by a certified inspector and found to be safe for operation by the Board", [], (.fact "be resumed until the Tramway has been re-inspected by a certified inspector and found to be safe for operation by the Board"), .review, 260737⟩
]
def art14687 : Article := ⟨14687,"526 CMR 10.10",art14687p0⟩

-- 526 CMR 10.11 https://www.mass.gov/regulations/526-CMR-1000-recreational-tramways
def art14688p0 : Array Rule := #[
  -- (1) A Ski Area Operator’s License may be suspended or revoked after a hearing for any one or more of the following:
  ⟨.permission, "A Ski Area Operator’s License", .yes, .no, "be suspended or revoked after a hearing for any one or more of the following", [], (.fact "be suspended or revoked after a hearing for any one or more of the following"), .review, 260738⟩,
  -- (a) Failure to properly maintain Records as required by 526 CMR 10.00;
  ⟨.statement, "", .yes, .no, "(a) Failure to properly maintain Records as required by 526 CMR 10.00;", [], (.fact "(a) Failure to properly maintain Records as required by 526 CMR 10.00;"), .nonoperative, 260739⟩,
  -- (b) Failure to Repair any Tramway as ordered or noted by a Certified Inspector or State Inspector;
  ⟨.statement, "", .yes, .no, "(b) Failure to Repair any Tramway as ordered or noted by a Certified Inspector or State Inspector;", [], (.fact "(b) Failure to Repair any Tramway as ordered or noted by a Certified Inspector or State Inspector;"), .nonoperative, 260740⟩,
  -- (c) Negligence of the owner, Operator or Maintenance Mechanic in connection with the maintenance, Repair or operation of a Tramway;
  ⟨.statement, "", .yes, .no, "(c) Negligence of the owner, Operator or Maintenance Mechanic in connection with the maintenance, Repair or operation of a Tramway;", [], (.fact "(c) Negligence of the owner, Operator or Maintenance Mechanic in connection with the maintenance, Repair or operation of a Tramway;"), .nonoperative, 260741⟩,
  -- (d) Continuing to operate a Tramway without the Office's authorization when an incident or accident occurs that is required to be reported pursuant to 526 CMR 10.10 or after an immediate shutdown has been ordered pursuant to 526 CMR 10.10;
  ⟨.duty, "Continuing to operate a Tramway without the Office's authorization", (.fact "when an incident or accident occurs that"), .no, "be reported pursuant to 526 CMR 10.10 or after an immediate shutdown has been ordered pursuant to 526 CMR 10.10", [], (.fact "be reported pursuant to 526 CMR 10.10 or after an immediate shutdown has been ordered pursuant to 526 CMR 10.10"), .review, 260742⟩,
  -- (e) Failure to notify the Board of any incident or accident as required by 526 CMR 10.10;
  ⟨.statement, "", .yes, .no, "(e) Failure to notify the Board of any incident or accident as required by 526 CMR 10.10;", [], (.fact "(e) Failure to notify the Board of any incident or accident as required by 526 CMR 10.10;"), .nonoperative, 260743⟩,
  -- (f) Modifying a Tramway without approval by the Board as required by 526 CMR 10.13;
  ⟨.statement, "", .yes, .no, "(f) Modifying a Tramway without approval by the Board as required by 526 CMR 10.13;", [], (.fact "(f) Modifying a Tramway without approval by the Board as required by 526 CMR 10.13;"), .nonoperative, 260744⟩,
  -- (g) Operating in a manner likely to cause injury;
  ⟨.statement, "", .yes, .no, "(g) Operating in a manner likely to cause injury;", [], (.fact "(g) Operating in a manner likely to cause injury;"), .nonoperative, 260745⟩,
  -- (h) The knowing submission of false, invalid, incorrect or fraudulent information related to the maintenance or design of the Tramway;
  ⟨.statement, "", .yes, .no, "(h) The knowing submission of false, invalid, incorrect or fraudulent information related to the maintenance or design of the Tramway;", [], (.fact "(h) The knowing submission of false, invalid, incorrect or fraudulent information related to the maintenance or design of the Tramway;"), .nonoperative, 260746⟩,
  -- (i) Failure to maintain the required insurance;
  ⟨.statement, "", .yes, .no, "(i) Failure to maintain the required insurance;", [], (.fact "(i) Failure to maintain the required insurance;"), .nonoperative, 260747⟩,
  -- and (j) Failure to comply within, the provisions of M.G.L. c. 143, § 71H or 526 CMR 10.00.
  ⟨.statement, "", .yes, .no, "and (j) Failure to comply within, the provisions of M.G.L. c. 143, § 71H or 526 CMR 10.00.", [], (.fact "and (j) Failure to comply within, the provisions of M.G.L. c. 143, § 71H or 526 CMR 10.00."), .nonoperative, 260748⟩,
  -- (2) Any Ski Area Operator who has a License suspended or revoked shall not operate the affected Tramway or Tramways until the suspension period is over or such License and/or permit is restored by the Board through the regular application process.
  ⟨.ban, "Any Ski Area Operator", (.fact "who has a License suspended or revoked"), .no, "operate the affected Tramway or Tramways until the suspension period is over or such License and/or permit is restored by the Board through the regular application process", [], (.fact "operate the affected Tramway or Tramways until the suspension period is over or such License and/or permit is restored by the Board through the regular application process"), .review, 260749⟩,
  -- (3) Notice of Violations; Hearings and Appeals.
  ⟨.statement, "", .yes, .no, "(3) Notice of Violations; Hearings and Appeals.", [], (.fact "(3) Notice of Violations; Hearings and Appeals."), .nonoperative, 260750⟩,
  -- (a) Notice of Violation. The Board shall send written notice of the alleged violation(s) to the Ski Area Operator by email or first class mail.
  ⟨.duty, "Notice of Violation. The Board", .yes, .no, "send written notice of the alleged violation(s) to the Ski Area Operator by email or first class mail", [], (.fact "send written notice of the alleged violation(s) to the Ski Area Operator by email or first class mail"), .review, 260751⟩,
  -- (b) Hearings. All hearings shall be conducted by the Board or its designee in accordance with M.G.L. c. 30A and 801 CMR 1.02: Informal/Fair Hearing Rules.
  ⟨.duty, "Hearings. All hearings", .yes, .no, "be conducted by the Board or its designee in accordance with M.G.L. c. 30A and 801 CMR 1.02: Informal/Fair Hearing Rules", [], (.fact "be conducted by the Board or its designee in accordance with M.G.L. c. 30A and 801 CMR 1.02: Informal/Fair Hearing Rules"), .review, 260752⟩,
  -- (c) Appeal. Any person aggrieved by a determination of the Board or its designee may appeal to the Superior Court in accordance with M.G.L. c. 30A, § 14.
  ⟨.permission, "Appeal. Any person aggrieved by a determination of the Board or its designee", .yes, .no, "appeal to the Superior Court in accordance with M.G.L. c. 30A, § 14", [], (.fact "appeal to the Superior Court in accordance with M.G.L. c. 30A, § 14"), .review, 260753⟩
]
def art14688 : Article := ⟨14688,"526 CMR 10.11",art14688p0⟩

-- 526 CMR 10.12 https://www.mass.gov/regulations/526-CMR-1000-recreational-tramways
def art14689p0 : Array Rule := #[
  -- (1) Application. If the Ski Area Operator or Manufacturer believes that full compliance with 526 CMR 10.00 is overly burdensome, either may apply to the Board for a variance from 526 CMR 10.00.
  ⟨.permission, "Application. either", (.fact "If the Ski Area Operator or Manufacturer believes that full compliance with 526 CMR 10.00 is overly burdensome"), .no, "apply to the Board for a variance from 526 CMR 10.00", [], (.fact "apply to the Board for a variance from 526 CMR 10.00"), .review, 260754⟩,
  -- The burden is on the applicant to demonstrate in writing to the Board that the granting of the variance would not compromise public safety or otherwise undermine the purpose of 526 CMR 10.00.
  ⟨.statement, "", .yes, .no, "The burden is on the applicant to demonstrate in writing to the Board that the granting of the variance would not compromise public safety or otherwise undermine the purpose of 526 CMR 10.00.", [], (.fact "The burden is on the applicant to demonstrate in writing to the Board that the granting of the variance would not compromise public safety or otherwise undermine the purpose of 526 CMR 10.00."), .nonoperative, 260755⟩,
  -- Variance Applications shall be made on a form provided by the Board, shall contain such information as is required by the Board, and shall be signed by the applicant with an affirmation made under pains and penalties of perjury.
  ⟨.duty, "Variance Applications", .yes, .no, "be made on a form provided by the Board, shall contain such information as is required by the Board, and shall be signed by the applicant with an affirmation made under pains and penalties of perjury", [], (.fact "be made on a form provided by the Board, shall contain such information as is required by the Board, and shall be signed by the applicant with an affirmation made under pains and penalties of perjury"), .review, 260756⟩,
  -- (2) Board Action. Upon receipt of a Variance Application, the Board, or its representative may:
  ⟨.permission, "Board Action. the Board, or its representative", (.fact "Upon receipt of a Variance Application"), .no, "(2) Board Action. Upon receipt of a Variance Application, the Board, or its representative may:", [], (.fact "(2) Board Action. Upon receipt of a Variance Application, the Board, or its representative may:"), .review, 260757⟩,
  -- (a) Grant the Variance Application with any conditions deemed appropriate;
  ⟨.statement, "", .yes, .no, "(a) Grant the Variance Application with any conditions deemed appropriate;", [], (.fact "(a) Grant the Variance Application with any conditions deemed appropriate;"), .nonoperative, 260758⟩,
  -- or, (b) Deny the Variance Application without a hearing.
  ⟨.statement, "", .yes, .no, "or, (b) Deny the Variance Application without a hearing.", [], (.fact "or, (b) Deny the Variance Application without a hearing."), .nonoperative, 260759⟩,
  -- (3) Appeals. Any person aggrieved by the Board's decision may file a request for an adjudicatory hearing with the Board within ten days of receipt of the decision.
  ⟨.permission, "Appeals. Any person aggrieved by the Board's decision", .yes, .no, "file a request for an adjudicatory hearing with the Board within ten days of receipt of the decision", [⟨"within ten days",.le,10,1,"day"⟩], (.fact "file a request for an adjudicatory hearing with the Board within ten days of receipt of the decision"), .review, 260760⟩,
  -- All adjudicatory hearings shall be held in accordance with the provisions of M.G.L. c. 30A and 801 CMR 1.02: Informal/Fair Hearing Rules.
  ⟨.duty, "All adjudicatory hearings", .yes, .no, "be held in accordance with the provisions of M.G.L. c. 30A and 801 CMR 1.02: Informal/Fair Hearing Rules", [], (.fact "be held in accordance with the provisions of M.G.L. c. 30A and 801 CMR 1.02: Informal/Fair Hearing Rules"), .review, 260761⟩,
  -- Any person aggrieved by a decision made subsequent a hearing may appeal to Superior Court pursuant to M.G.L. c. 30A, § 14.
  ⟨.permission, "Any person aggrieved by a decision made subsequent a hearing", .yes, .no, "appeal to Superior Court pursuant to M.G.L. c. 30A, § 14", [], (.fact "appeal to Superior Court pursuant to M.G.L. c. 30A, § 14"), .review, 260762⟩
]
def art14689 : Article := ⟨14689,"526 CMR 10.12",art14689p0⟩

-- 526 CMR 10.13 https://www.mass.gov/regulations/526-CMR-1000-recreational-tramways
def art14690p0 : Array Rule := #[
  -- (1) Major Modification, Relocation, Construction, New Installation.
  ⟨.statement, "", .yes, .no, "(1) Major Modification, Relocation, Construction, New Installation.", [], (.fact "(1) Major Modification, Relocation, Construction, New Installation."), .nonoperative, 260763⟩,
  -- (a) Three weeks prior to construction, Major Modification, installation or relocation of any Tramway, the Ski Area Operator must submit to the Board the following information for approval: 1. an application for its construction on forms prescribed by the Board.
  ⟨.duty, "Three weeks prior to construction, Major Modification, installation or relocation of any Tramway, the Ski Area Operator", .yes, .no, "submit to the Board the following information for approval: 1. an application for its construction on forms prescribed by the Board", [], (.fact "submit to the Board the following information for approval: 1. an application for its construction on forms prescribed by the Board"), .review, 260764⟩,
  -- 2. a profile of the Tramway line approved by a Registered Professional Engineer, showing proximity to power lines, highways, or rivers;
  ⟨.statement, "", .yes, .no, "2. a profile of the Tramway line approved by a Registered Professional Engineer, showing proximity to power lines, highways, or rivers;", [], (.fact "2. a profile of the Tramway line approved by a Registered Professional Engineer, showing proximity to power lines, highways, or rivers;"), .nonoperative, 260765⟩,
  -- and, 3. a set of specifications and plans approved by a Registered Professional Engineer, showing all footing details and designed sheave loads.
  ⟨.statement, "", .yes, .no, "and, 3. a set of specifications and plans approved by a Registered Professional Engineer, showing all footing details and designed sheave loads.", [], (.fact "and, 3. a set of specifications and plans approved by a Registered Professional Engineer, showing all footing details and designed sheave loads."), .nonoperative, 260766⟩,
  -- (b) DIGSAFE. When any excavating is to be performed or ground rods are to be used, DIGSAFE shall be called and the DIGSAFE number shall be identified on the local building permit (use of premise permit).
  ⟨.duty, "DIGSAFE. DIGSAFE", (.fact "When any excavating is to be performed or ground rods are to be used"), .no, "be called and the DIGSAFE number shall be identified on the local building permit (use of premise permit)", [], (.fact "be called and the DIGSAFE number shall be identified on the local building permit (use of premise permit)"), .review, 260767⟩,
  -- (c) Concrete Pouring. 1. Notice shall be given to the Board at least five business days before concrete is poured for tower and terminal foundations.
  ⟨.duty, "Concrete Pouring. 1. Notice", .yes, .no, "be given to the Board at least five business days before concrete is poured for tower and terminal foundations", [], (.fact "be given to the Board at least five business days before concrete is poured for tower and terminal foundations"), .review, 260768⟩,
  -- Any change in an expected date or time of pouring shall be reported to the Board, as soon as it becomes known to a Ski Area Operator.
  ⟨.duty, "Any change in an expected date or time of pouring", .yes, .no, "be reported to the Board, as soon as it becomes known to a Ski Area Operator", [], (.fact "be reported to the Board, as soon as it becomes known to a Ski Area Operator"), .review, 260769⟩,
  -- 2. Two sample cylinders of concrete from each truckload, or from each batch (if on site mixing is done) shall be tested to ascertain that the compression strength of the concrete meets the minimum requirements of the Tramway designer.
  ⟨.duty, "2. Two sample cylinders of concrete from each truckload, or from each batch (", (.fact "if on site mixing is done)"), .no, "be tested to ascertain that the compression strength of the concrete meets the minimum requirements of the Tramway designer", [], (.fact "be tested to ascertain that the compression strength of the concrete meets the minimum requirements of the Tramway designer"), .review, 260770⟩,
  -- The Ski Area Operator shall be responsible for having the testing done, and keeping a record of such testing for one year.
  ⟨.duty, "The Ski Area Operator", .yes, .no, "be responsible for having the testing done, and keeping a record of such testing for one year", [], (.fact "be responsible for having the testing done, and keeping a record of such testing for one year"), .review, 260771⟩,
  -- (2) Reapplication for Licensure Subsequent to New Installation or Major Modification.
  ⟨.statement, "", .yes, .no, "(2) Reapplication for Licensure Subsequent to New Installation or Major Modification.", [], (.fact "(2) Reapplication for Licensure Subsequent to New Installation or Major Modification."), .nonoperative, 260772⟩,
  -- (a) After new installation, Major Modification or relocation of a Tramway, the Ski Area Operator may not open the Tramway to the public until he has submitted an amended License Application on a form provided by the Board and received written authorization from the Board.
  ⟨.ban, "Major Modification or relocation of a Tramway, the Ski Area Operator", (.fact "After new installation"), .no, "open the Tramway to the public until he has submitted an amended License Application on a form provided by the Board and received written authorization from the Board", [], (.fact "open the Tramway to the public until he has submitted an amended License Application on a form provided by the Board and received written authorization from the Board"), .review, 260773⟩,
  -- (b) The amended License Application shall include: 1.
  ⟨.inclusion, "The amended License Application", .yes, .no, "1", [], (.fact "1"), .review, 260774⟩,
  -- One copy of the original License issued by the Board;
  ⟨.statement, "", .yes, .no, "One copy of the original License issued by the Board;", [], (.fact "One copy of the original License issued by the Board;"), .nonoperative, 260775⟩,
  -- 2. fee; 3. All supplemental safety bulletins, safety alerts, or notifications issued following the issuance of the original Permit;
  ⟨.statement, "", .yes, .no, "2. fee; 3. All supplemental safety bulletins, safety alerts, or notifications issued following the issuance of the original Permit;", [], (.fact "2. fee; 3. All supplemental safety bulletins, safety alerts, or notifications issued following the issuance of the original Permit;"), .nonoperative, 260776⟩,
  -- 4. An inspection report from a Certified Inspector, which shall contain in addition to the requirements set forth in 526 CMR 10.05(3), the following information: a.
  ⟨.duty, "4. An inspection report from a Certified Inspector", (.fact "which"), .no, "contain in addition to the requirements set forth in 526 CMR 10.05(3), the following information: a", [], (.fact "contain in addition to the requirements set forth in 526 CMR 10.05(3), the following information: a"), .review, 260777⟩,
  -- Profile of the Tramway line; b. Plans detailing footing construction and sheave load;
  ⟨.statement, "", .yes, .no, "Profile of the Tramway line; b. Plans detailing footing construction and sheave load;", [], (.fact "Profile of the Tramway line; b. Plans detailing footing construction and sheave load;"), .nonoperative, 260778⟩,
  -- c. Copy of approved wire rope specifications;
  ⟨.statement, "", .yes, .no, "c. Copy of approved wire rope specifications;", [], (.fact "c. Copy of approved wire rope specifications;"), .nonoperative, 260779⟩,
  -- d. Certified wire rope test report;
  ⟨.statement, "", .yes, .no, "d. Certified wire rope test report;", [], (.fact "d. Certified wire rope test report;"), .nonoperative, 260780⟩,
  -- e. Load test procedure; and f. Any other specific requirements of the Board.
  ⟨.statement, "", .yes, .no, "e. Load test procedure; and f. Any other specific requirements of the Board.", [], (.fact "e. Load test procedure; and f. Any other specific requirements of the Board."), .nonoperative, 260781⟩,
  -- (c) The differences between the information submitted in the original License Application and that provided with the amended License Application shall be clearly shown by the Ski Area Operator.
  ⟨.duty, "The differences between the information submitted in the original License Application and", (.fact "that provided with the amended License Application"), .no, "be clearly shown by the Ski Area Operator", [], (.fact "be clearly shown by the Ski Area Operator"), .review, 260782⟩
]
def art14690 : Article := ⟨14690,"526 CMR 10.13",art14690p0⟩

-- 526 CMR 10.14 https://www.mass.gov/regulations/526-CMR-1000-recreational-tramways
def art14691p0 : Array Rule := #[
  -- (1) All Tramways, with the exception of those devices specified in (c), (d), and (e) of the definition of Tramway at 526 CMR 10.01(2) shall be dynamically tested every seven years.
  ⟨.duty, "All Tramways, with the exception of those devices specified in (c), (d), and (e) of the definition of Tramway at 526 CMR 10.01(2)", .yes, .no, "be dynamically tested every seven years", [], (.fact "be dynamically tested every seven years"), .review, 260783⟩,
  -- Of all the Tramways at an area, the oldest Tramway should be tested first followed by the testing of Tramways in chronological order according to the Tramways' Permit dates.
  ⟨.procedure, "Of all the Tramways at an area, the oldest Tramway", .yes, .no, "be tested first followed by the testing of Tramways in chronological order according to the Tramways' Permit dates", [], (.fact "be tested first followed by the testing of Tramways in chronological order according to the Tramways' Permit dates"), .review, 260784⟩,
  -- (2) Ski Areas with multiple Tramways shall schedule the testing of the Tramways so as to reasonably balance the number of dynamic tests conducted at a Ski Area each year of the cycle.
  ⟨.duty, "Ski Areas with multiple Tramways", .yes, .no, "schedule the testing of the Tramways so as to reasonably balance the number of dynamic tests conducted at a Ski Area each year of the cycle", [], (.fact "schedule the testing of the Tramways so as to reasonably balance the number of dynamic tests conducted at a Ski Area each year of the cycle"), .draft, 260785⟩,
  -- (3) A Ski Area Operator shall submit a proposed schedule of the years in which each Tramway will be tested to the Board for approval.
  ⟨.duty, "A Ski Area Operator", .yes, .no, "submit a proposed schedule of the years in which each Tramway will be tested to the Board for approval", [], (.fact "submit a proposed schedule of the years in which each Tramway will be tested to the Board for approval"), .draft, 260786⟩,
  -- The Certified Inspector shall determine the priority of the Tramway or Tramways to be inspected at a Ski Area.
  ⟨.duty, "The Certified Inspector", .yes, .no, "determine the priority of the Tramway or Tramways to be inspected at a Ski Area", [], (.fact "determine the priority of the Tramway or Tramways to be inspected at a Ski Area"), .review, 260787⟩,
  -- On an annual basis, a Ski Area Operator shall submit to the Board an updated report indicating the dynamic testing completed during the previous year.
  ⟨.duty, "On an annual basis, a Ski Area Operator", .yes, .no, "submit to the Board an updated report indicating the dynamic testing completed during the previous year", [], (.fact "submit to the Board an updated report indicating the dynamic testing completed during the previous year"), .draft, 260788⟩,
  -- (4) Each Ski Area Operator shall provide the staff necessary to conduct the test.
  ⟨.duty, "Each Ski Area Operator", .yes, .no, "provide the staff necessary to conduct the test", [], (.fact "provide the staff necessary to conduct the test"), .draft, 260789⟩,
  -- (5) A written procedure for each Tramway shall be prepared by the Manufacturer reflecting the latest modification and shall be available for the test.
  ⟨.duty, "A written procedure for each Tramway", .yes, .no, "be prepared by the Manufacturer reflecting the latest modification and shall be available for the test", [], (.both (.fact "be prepared by the Manufacturer reflecting the latest modification") (.fact "be available for the test")), .review, 260790⟩,
  -- In the event that the Manufacturer has not provided such a procedure, then a written procedure shall be prepared by a Registered Professional Engineer.
  ⟨.duty, "then a written procedure", (.fact "In the event that the Manufacturer has not provided such a procedure"), .no, "be prepared by a Registered Professional Engineer", [], (.fact "be prepared by a Registered Professional Engineer"), .review, 260791⟩,
  -- The written procedure shall be submitted to the Board with a request for a specific date of inspection.
  ⟨.duty, "The written procedure", .yes, .no, "be submitted to the Board with a request for a specific date of inspection", [], (.fact "be submitted to the Board with a request for a specific date of inspection"), .review, 260792⟩,
  -- (6) For the purposes of 526 CMR 10.14(5), the written procedure shall meet the criteria for dynamic testing as set forth in ANSI and 526 CMR 10.00.
  ⟨.duty, "For the purposes of 526 CMR 10.14(5), the written procedure", .yes, .no, "meet the criteria for dynamic testing as set forth in ANSI and 526 CMR 10.00", [], (.fact "meet the criteria for dynamic testing as set forth in ANSI and 526 CMR 10.00"), .review, 260793⟩,
  -- (7) The dynamic test shall include:
  ⟨.inclusion, "The dynamic test", .yes, .no, "(7) The dynamic test shall include:", [], (.fact "(7) The dynamic test shall include:"), .review, 260794⟩,
  -- (a) Testing for proper functioning of all electrical safety switches where applicable, including but not limited to: 1.
  ⟨.statement, "", .yes, .no, "(a) Testing for proper functioning of all electrical safety switches where applicable, including but not limited to: 1.", [], (.fact "(a) Testing for proper functioning of all electrical safety switches where applicable, including but not limited to: 1."), .nonoperative, 260795⟩,
  -- Line tower and lift terminal deropement switches;
  ⟨.statement, "", .yes, .no, "Line tower and lift terminal deropement switches;", [], (.fact "Line tower and lift terminal deropement switches;"), .nonoperative, 260796⟩,
  -- 2. Manual stop, start and slow switches;
  ⟨.statement, "", .yes, .no, "2. Manual stop, start and slow switches;", [], (.fact "2. Manual stop, start and slow switches;"), .nonoperative, 260797⟩,
  -- 3. Tension system limitswitches for mechanical travel and for pressure limits;
  ⟨.statement, "", .yes, .no, "3. Tension system limitswitches for mechanical travel and for pressure limits;", [], (.fact "3. Tension system limitswitches for mechanical travel and for pressure limits;"), .nonoperative, 260798⟩,
  -- 4. Collision control switches and systems;
  ⟨.statement, "", .yes, .no, "4. Collision control switches and systems;", [], (.fact "4. Collision control switches and systems;"), .nonoperative, 260799⟩,
  -- 5. Brake monitoring switches; 6. Over-speed devices;
  ⟨.statement, "", .yes, .no, "5. Brake monitoring switches; 6. Over-speed devices;", [], (.fact "5. Brake monitoring switches; 6. Over-speed devices;"), .nonoperative, 260800⟩,
  -- 7. Field loss and phase loss detection, as appropriate;
  ⟨.statement, "", .yes, .no, "7. Field loss and phase loss detection, as appropriate;", [], (.fact "7. Field loss and phase loss detection, as appropriate;"), .nonoperative, 260801⟩,
  -- 8. Brake trip switches; and, 9. Speed control circuit loss detectors.
  ⟨.statement, "", .yes, .no, "8. Brake trip switches; and, 9. Speed control circuit loss detectors.", [], (.fact "8. Brake trip switches; and, 9. Speed control circuit loss detectors."), .nonoperative, 260802⟩,
  -- (b) A suitable load test to verify that the following devices are functioning properly for all loading conditions, such as uphill, downhill and simultaneous uphill and downhill loading: 1.
  ⟨.statement, "", .yes, .no, "(b) A suitable load test to verify that the following devices are functioning properly for all loading conditions, such as uphill, downhill and simultaneous uphill and downhill loading: 1.", [], (.fact "(b) A suitable load test to verify that the following devices are functioning properly for all loading conditions, such as uphill, downhill and simultaneous uphill and downhill loading: 1."), .nonoperative, 260803⟩,
  -- Prime motor system; 2. Auxiliary drive system;
  ⟨.statement, "", .yes, .no, "Prime motor system; 2. Auxiliary drive system;", [], (.fact "Prime motor system; 2. Auxiliary drive system;"), .nonoperative, 260804⟩,
  -- 3. Evacuation drive system; and, 4.
  ⟨.statement, "", .yes, .no, "3. Evacuation drive system; and, 4.", [], (.fact "3. Evacuation drive system; and, 4."), .nonoperative, 260805⟩,
  -- All braking systems in each mode of design operation.
  ⟨.statement, "", .yes, .no, "All braking systems in each mode of design operation.", [], (.fact "All braking systems in each mode of design operation."), .nonoperative, 260806⟩
]
def art14691p1 : Array Rule := #[
  -- (8) The Ski Area Operator shall complete Dynamic Testing in accordance with 526 CMR 10.00 and shall maintain a Dynamic Testing Log for the life of the Tramway and make that Log available to Certified Inspectors and State Inspectors upon request.
  ⟨.duty, "The Ski Area Operator", (.fact "upon request"), .no, "complete Dynamic Testing in accordance with 526 CMR 10.00 and shall maintain a Dynamic Testing Log for the life of the Tramway and make that Log available to Certified Inspectors and State Inspectors", [], (.both (.fact "complete Dynamic Testing in accordance with 526 CMR 10.00") (.fact "maintain a Dynamic Testing Log for the life of the Tramway and make that Log available to Certified Inspectors and State Inspectors")), .review, 260807⟩
]
def art14691 : Article := ⟨14691,"526 CMR 10.14",(art14691p0 ++ art14691p1)⟩

-- 526 CMR 10.15 https://www.mass.gov/regulations/526-CMR-1000-recreational-tramways
def art14692p0 : Array Rule := #[
  -- Add the Following to Section 1.2.4.1 at the End of the Second Paragraph: except for Annex F 1.1 and F 1.2.
  ⟨.statement, "", .yes, .no, "Add the Following to Section 1.2.4.1 at the End of the Second Paragraph: except for Annex F 1.1 and F 1.2.", [], (.fact "Add the Following to Section 1.2.4.1 at the End of the Second Paragraph: except for Annex F 1.1 and F 1.2."), .nonoperative, 260808⟩
]
def art14692 : Article := ⟨14692,"526 CMR 10.15",art14692p0⟩

-- 526 CMR 10.16 https://www.mass.gov/regulations/526-CMR-1000-recreational-tramways
def art14693p0 : Array Rule := #[
  -- (1) General. 526 CMR 10.16 was promulgated under the authority of M.G.L. c. 143, § 71J.
  ⟨.statement, "", .yes, .no, "(1) General. 526 CMR 10.16 was promulgated under the authority of M.G.L. c. 143, § 71J.", [], (.fact "(1) General. 526 CMR 10.16 was promulgated under the authority of M.G.L. c. 143, § 71J."), .nonoperative, 260809⟩,
  -- All signs governed by 526 CMR 10.16 shall be signage commonly used in the ski industry, unless specifically indicated otherwise.
  ⟨.duty, "All signs governed by 526 CMR 10.16", .yes, (.fact "unless specifically indicated otherwise"), "be signage commonly used in the ski industry", [], (.fact "be signage commonly used in the ski industry"), .review, 260810⟩,
  -- The coloring used in all signs described in 526 CMR 10.16 shall be clear, contrasting, and well defined.
  ⟨.duty, "The coloring used in all signs described in 526 CMR 10.16", .yes, .no, "be clear, contrasting, and well defined", [], (.fact "be clear, contrasting, and well defined"), .review, 260811⟩,
  -- Additionally, all signs shall be maintained so as to be readable and recognizable under conditions of ordinary visibility.
  ⟨.duty, "Additionally, all signs", .yes, .no, "be maintained so as to be readable and recognizable under conditions of ordinary visibility", [], (.fact "be maintained so as to be readable and recognizable under conditions of ordinary visibility"), .review, 260812⟩,
  -- High visibility caution signage shall be posted at unattended lift stations and include the following (or other Board approved) language: “Warning – Lift may start or stop without warning.
  ⟨.duty, "High visibility caution signage", .yes, .no, "be posted at unattended lift stations and include the following (or other Board approved) language: “Warning – Lift may start or stop without warning", [], (.fact "be posted at unattended lift stations and include the following (or other Board approved) language: “Warning – Lift may start or stop without warning"), .review, 260813⟩,
  -- Remain clear. Severe injury may result” or “Warning – Lift may start or stop anytime causing severe injury or death.”
  ⟨.permission, "Remain clear. Severe injury", .yes, .no, "result” or “Warning – Lift may start or stop anytime causing severe injury or death.”", [], (.fact "result” or “Warning – Lift may start or stop anytime causing severe injury or death.”"), .review, 260814⟩,
  -- (2) Downhill (Alpine) Signs. (a) Difficulty.
  ⟨.statement, "", .yes, .no, "(2) Downhill (Alpine) Signs. (a) Difficulty.", [], (.fact "(2) Downhill (Alpine) Signs. (a) Difficulty."), .nonoperative, 260815⟩,
  -- The level of difficulty of each trail or slope at a ski area shall be identified by placement of the appropriate sign as indicated in 526 CMR 10.16(2)(a)l. through 4.
  ⟨.duty, "The level of difficulty of each trail or slope at a ski area", .yes, .no, "be identified by placement of the appropriate sign as indicated in 526 CMR 10.16(2)(a)l. through 4", [], (.fact "be identified by placement of the appropriate sign as indicated in 526 CMR 10.16(2)(a)l. through 4"), .review, 260816⟩,
  -- The sign shall be placed in a prominent position at the top or start of each trail.
  ⟨.duty, "The sign", .yes, .no, "be placed in a prominent position at the top or start of each trail", [], (.fact "be placed in a prominent position at the top or start of each trail"), .review, 260817⟩,
  -- Difficulty ratings shall be determined upon consideration of such factors as a trail's slope gradient and relative difficulty compared to other trails at the ski area.
  ⟨.duty, "Difficulty ratings", (.fact "upon consideration of such factors as a trail's slope gradient and relative difficulty compared to other trails at the ski area"), .no, "be determined", [], (.fact "be determined"), .review, 260818⟩,
  -- Signage commonly used in the ski industry that meets or exceeds these requirements may be used in place of 526 CMR 10.16(2)(a).
  ⟨.permission, "Signage commonly used in the ski industry", (.fact "that meets or exceeds these requirements"), .no, "be used in place of 526 CMR 10.16(2)(a)", [], (.fact "be used in place of 526 CMR 10.16(2)(a)"), .review, 260819⟩,
  -- Depending upon the degree of difficulty of the trail or slope, the signs shall be marked as follows: 1.
  ⟨.duty, "Depending the signs", (.fact "upon the degree of difficulty of the trail or slope"), .no, "be marked as follows: 1", [], (.fact "be marked as follows: 1"), .review, 260820⟩,
  -- Easiest- signs shall consist of a green circle on a white background with the word EASIEST below the circle.
  ⟨.construction, "Easiest- signs", .yes, .no, "consist of a green circle on a white background with the word EASIEST below the circle", [], (.fact "consist of a green circle on a white background with the word EASIEST below the circle"), .review, 260821⟩,
  -- 2. More difficult - signs shall consist of a blue square on a white background with the words MORE DIFFICULT below the square.
  ⟨.construction, "2. More difficult - signs", .yes, .no, "consist of a blue square on a white background with the words MORE DIFFICULT below the square", [], (.fact "consist of a blue square on a white background with the words MORE DIFFICULT below the square"), .review, 260822⟩,
  -- 3. Most difficult- signs shall consist of a black diamond on a white background with the word MOST DIFFICULT below the diamond.
  ⟨.construction, "3. Most difficult- signs", .yes, .no, "consist of a black diamond on a white background with the word MOST DIFFICULT below the diamond", [], (.fact "consist of a black diamond on a white background with the word MOST DIFFICULT below the diamond"), .review, 260823⟩,
  -- 4. Expert- signs shall consist of two adjacent black diamonds on a white background with the word EXPERT below the diamonds.
  ⟨.construction, "4. Expert- signs", .yes, .no, "consist of two adjacent black diamonds on a white background with the word EXPERT below the diamonds", [], (.fact "consist of two adjacent black diamonds on a white background with the word EXPERT below the diamonds"), .review, 260824⟩,
  -- (b) Caution. 1. High visibility caution signage and/or horizontally or diagonally striped orange and black poles shall be posted when and where necessary to adequately alert skiers of known hazards of any slope ortrail and shall be posted an adequate distance uphill to alert skiers of any snow grooming or snowmaking operation.
  ⟨.duty, "Caution. 1. High visibility caution signage and/or horizontally or diagonally striped orange and black poles", (.both (.fact "when") (.fact "where necessary to adequately alert skiers of known hazards of any slope ortrail and shall be posted an adequate distance uphill to alert skiers of any snow grooming or snowmaking operation")), .no, "be posted", [], (.fact "be posted"), .review, 260825⟩,
  -- Such signage shall meet or exceed that commonly used and accepted per industry best practices.
  ⟨.duty, "Such signage", .yes, .no, "meet or exceed that commonly used and accepted per industry best practices", [], (.fact "meet or exceed that commonly used and accepted per industry best practices"), .review, 260826⟩,
  -- The provisions of 526 CMR 10.16(2)(b) shall be construed to be consistent with the Rider responsibilities and ski area Operators' protection provided in M.G.L. c. 143, § 71O.
  ⟨.construction, "The provisions of 526 CMR 10.16(2)(b)", .yes, .no, "shall be construed to be consistent with the Rider responsibilities and ski area Operators' protection provided in M.G.L. c. 143, § 71O", [], (.fact "shall be construed to be consistent with the Rider responsibilities and ski area Operators' protection provided in M.G.L. c. 143, § 71O"), .review, 260827⟩,
  -- 2. Caution signs shall be posted uphill of any snow grooming or snowmaking operation.
  ⟨.duty, "2. Caution signs", .yes, .no, "be posted uphill of any snow grooming or snowmaking operation", [], (.fact "be posted uphill of any snow grooming or snowmaking operation"), .review, 260828⟩,
  -- The sign shall have an attachment measuring at least four inches by 14 inches affixed to the bottom with either the word SNOWGROOMING OR SNOWMAKING as appropriate.
  ⟨.duty, "The sign", .yes, .no, "have an attachment measuring at least four inches by 14 inches affixed to the bottom with either the word SNOWGROOMING OR SNOWMAKING as appropriate", [⟨"at least four inches",.ge,4,1,"inch"⟩], (.fact "have an attachment measuring at least four inches by 14 inches affixed to the bottom with either the word SNOWGROOMING OR SNOWMAKING as appropriate"), .review, 260829⟩,
  -- Signage commonly used in the ski industry that meets or exceeds these requirements may be used in place of 526 CMR 10.16(2)(b)4.
  ⟨.permission, "Signage commonly used in the ski industry", (.fact "that meets or exceeds these requirements"), .no, "be used in place of 526 CMR 10.16(2)(b)4", [], (.fact "be used in place of 526 CMR 10.16(2)(b)4"), .review, 260830⟩,
  -- (c) Trail Closed. A closed trail shall be marked by a sign consisting of a red octagon shape on white background with a black figure of a skier inside with a diagonal stripe passing through the skier.
  ⟨.duty, "Trail Closed. A closed trail", .yes, .no, "be marked by a sign consisting of a red octagon shape on white background with a black figure of a skier inside with a diagonal stripe passing through the skier", [], (.fact "be marked by a sign consisting of a red octagon shape on white background with a black figure of a skier inside with a diagonal stripe passing through the skier"), .review, 260831⟩,
  -- The word CLOSED shall appear below the octagon.
  ⟨.duty, "The word CLOSED", .yes, .no, "appear below the octagon", [], (.fact "appear below the octagon"), .draft, 260832⟩
]
def art14693p1 : Array Rule := #[
  -- Signage commonly used in the ski industry that meets or exceeds these requirements may be used in place of 526 CMR 10.16(2)(c).
  ⟨.permission, "Signage commonly used in the ski industry", (.fact "that meets or exceeds these requirements"), .no, "be used in place of 526 CMR 10.16(2)(c)", [], (.fact "be used in place of 526 CMR 10.16(2)(c)"), .review, 260833⟩,
  -- (d) Additional Signage Requirements.
  ⟨.statement, "", .yes, .no, "(d) Additional Signage Requirements.", [], (.fact "(d) Additional Signage Requirements."), .nonoperative, 260834⟩,
  -- There shall be at least one sign in a prominent place within a ski area displaying each of the following: 1.
  ⟨.duty, "There", .yes, .no, "be at least one sign in a prominent place within a ski area displaying each of the following: 1", [], (.fact "be at least one sign in a prominent place within a ski area displaying each of the following: 1"), .review, 260835⟩,
  -- A map showing all trails and their degree of difficulty.
  ⟨.statement, "", .yes, .no, "A map showing all trails and their degree of difficulty.", [], (.fact "A map showing all trails and their degree of difficulty."), .nonoperative, 260836⟩,
  -- 2. An explanation and illustration of all signs and markers required by 526 CMR 10.16.
  ⟨.statement, "", .yes, .no, "2. An explanation and illustration of all signs and markers required by 526 CMR 10.16.", [], (.fact "2. An explanation and illustration of all signs and markers required by 526 CMR 10.16."), .nonoperative, 260837⟩,
  -- 3. Notice to skiers as required by M.G.L. c. 143, § 71P stating the following: No action shall be maintained against a Ski Area Operator for injury to a skier unless as a condition precedent thereof the person so injured shall, within 90 days of the incident, give to such Ski Area Operator notice, by registered mail, of the name and address of the person injured, the time, place and cause of the injury.
  ⟨.duty, "3. Notice to skiers as required by M.G.L. c. 143, § 71P stating the following: No action", .yes, (.fact "unless as a condition precedent thereof the person so injured shall, within 90 days of the incident, give to such Ski Area Operator notice, by registered mail, of the name and address of the person injured, the time, place and cause of the injury"), "be maintained against a Ski Area Operator for injury to a skier", [⟨"within 90 days",.le,90,1,"day"⟩], (.fact "be maintained against a Ski Area Operator for injury to a skier"), .review, 260838⟩,
  -- Failure to give the foregoing notice shall bar recovery, unless the court finds under the circumstances of the particular case that such Ski Area Operator had actual knowledge of said injury or had reasonable opportunity to learn of said injury within said 90-day period, or was otherwise not substantially prejudiced by reason of not having been given actual written notice of said injury within said period.
  ⟨.duty, "Failure to give the foregoing notice", .yes, (.fact "unless the court finds under the circumstances of the particular case that such Ski Area Operator had actual knowledge of said injury or had reasonable opportunity to learn of said injury within said 90-day period, or was otherwise not substantially prejudiced by reason of not having been given actual written notice of said injury within said period"), "bar recovery", [], (.fact "bar recovery"), .review, 260839⟩,
  -- In a case where lack of written notice, actual knowledge, or a reasonable opportunity to obtain knowledge of any injury within said 90-day period is alleged by such Ski Area Operator, the burden of proving substantial prejudice shall be on the operator.
  ⟨.duty, "In a case actual knowledge, or a reasonable opportunity to obtain knowledge of any injury within said 90-day period is alleged by such Ski Area Operator, the burden of proving substantial prejudice", (.fact "where lack of written notice"), .no, "be on the operator", [], (.fact "be on the operator"), .review, 260840⟩,
  -- (e) Hydrant Markers. Snowmaking hydrants located within or upon a slope or trail shall be marked with high visibility caution signage that meets or exceeds that commonly used and accepted per industry best practices
  ⟨.duty, "Hydrant Markers. Snowmaking hydrants located within or", (.fact "upon a slope or trail"), .no, "be marked with high visibility caution signage that meets or exceeds that commonly used and accepted per industry best practices", [], (.fact "be marked with high visibility caution signage that meets or exceeds that commonly used and accepted per industry best practices"), .review, 260841⟩,
  -- (3) Cross Country (Nordic) Signs. (a) Difficulty.
  ⟨.statement, "", .yes, .no, "(3) Cross Country (Nordic) Signs. (a) Difficulty.", [], (.fact "(3) Cross Country (Nordic) Signs. (a) Difficulty."), .nonoperative, 260842⟩,
  -- The level of difficulty of each trail or slope at a ski area shall be identified by placement of the appropriate sign.
  ⟨.duty, "The level of difficulty of each trail or slope at a ski area", .yes, .no, "be identified by placement of the appropriate sign", [], (.fact "be identified by placement of the appropriate sign"), .review, 260843⟩,
  -- The Signage shall be placed in a prominent position at the top or start of each trail.
  ⟨.duty, "The Signage", .yes, .no, "be placed in a prominent position at the top or start of each trail", [], (.fact "be placed in a prominent position at the top or start of each trail"), .review, 260844⟩,
  -- Difficulty ratings shall be determined upon consideration of such factors as a trail 's slope gradient and relative difficulty compared to other trails at the ski area.
  ⟨.duty, "Difficulty ratings", (.fact "upon consideration of such factors as a trail 's slope gradient and relative difficulty compared to other trails at the ski area"), .no, "be determined", [], (.fact "be determined"), .review, 260845⟩,
  -- Signage commonly used in the ski industry that meets or exceeds these requirements may be used in place of this.
  ⟨.permission, "Signage commonly used in the ski industry", (.fact "that meets or exceeds these requirements"), .no, "be used in place of this", [], (.fact "be used in place of this"), .review, 260846⟩,
  -- Depending upon the degree of difficulty of the trail or slope, the signs shall be marked as follows: 1.
  ⟨.duty, "Depending the signs", (.fact "upon the degree of difficulty of the trail or slope"), .no, "be marked as follows: 1", [], (.fact "be marked as follows: 1"), .review, 260847⟩,
  -- Easiest - signs shall consist of a green circle on a white background with a wavy stripe bisecting the green circle, and the word EASIEST below the circle.
  ⟨.construction, "Easiest - signs", .yes, .no, "consist of a green circle on a white background with a wavy stripe bisecting the green circle, and the word EASIEST below the circle", [], (.fact "consist of a green circle on a white background with a wavy stripe bisecting the green circle, and the word EASIEST below the circle"), .review, 260848⟩,
  -- 2. More difficult - signs shall consist of a blue square on a white background with a pronounced white wavy stripe bisecting the square, and the words MORE DIFFICULT below the square.
  ⟨.construction, "2. More difficult - signs", .yes, .no, "consist of a blue square on a white background with a pronounced white wavy stripe bisecting the square, and the words MORE DIFFICULT below the square", [], (.fact "consist of a blue square on a white background with a pronounced white wavy stripe bisecting the square, and the words MORE DIFFICULT below the square"), .review, 260849⟩,
  -- 3. Most difficult - signs shall consist of a black diamond on a white background with a white zigzag stripe bisecting the diamonds, and the word MOST DIFFICULT below the diamond.
  ⟨.construction, "3. Most difficult - signs", .yes, .no, "consist of a black diamond on a white background with a white zigzag stripe bisecting the diamonds, and the word MOST DIFFICULT below the diamond", [], (.fact "consist of a black diamond on a white background with a white zigzag stripe bisecting the diamonds, and the word MOST DIFFICULT below the diamond"), .review, 260850⟩,
  -- (b) Trail Markers. Cautionary trail markers shall be placed at appropriate intervals along each trail and shall consist of a blue diamond a minimum size of four inches by four inches, or signage that meets or exceeds that commonly used and accepted per industry best practices.
  ⟨.duty, "Trail Markers. Cautionary trail markers", .yes, .no, "be placed at appropriate intervals along each trail and shall consist of a blue diamond a minimum size of four inches by four inches, or signage that meets or exceeds that commonly used and accepted per industry best practices", [], (.both (.fact "be placed at appropriate intervals along each trail") (.fact "consist of a blue diamond a minimum size of four inches by four inches, or signage that meets or exceeds that commonly used and accepted per industry best practices")), .review, 260851⟩,
  -- (c) Caution. 1. High visibility caution signs (such as that including and/or horizontally or diagonally striped orange and black poles)shall be used where and when necessary to adequately alert skiers of any known hazards of any slope or trail at ski areas.
  ⟨.duty, "Caution. 1. High visibility caution signs (such as", (.both (.both (.fact "where") (.fact "when necessary to adequately alert skiers of any known hazards of any slope or trail at ski areas")) (.fact "that including and/or horizontally or diagonally striped orange and black poles)")), .no, "be used", [], (.fact "be used"), .review, 260852⟩,
  -- Such signage shall meet or exceed that commonly used and accepted per industry best practices.
  ⟨.duty, "Such signage", .yes, .no, "meet or exceed that commonly used and accepted per industry best practices", [], (.fact "meet or exceed that commonly used and accepted per industry best practices"), .review, 260853⟩,
  -- The provisions of 526 CMR 10.16(3)(c)shall not be construed so as to erode the skier responsibilities and ski are operators' protection provided in M.G.L. C. 143, § 71O.
  ⟨.construction, "The provisions of 526 CMR 10.16(3)(c)", .yes, .no, "shall not be construed so as to erode the skier responsibilities and ski are operators' protection provided in M.G.L. C. 143, § 71O", [], (.fact "shall not be construed so as to erode the skier responsibilities and ski are operators' protection provided in M.G.L. C. 143, § 71O"), .review, 260854⟩,
  -- 2. A caution sign shall measure six inches by eight inches and consist of an orange or red triangle on a white or yellow background with an orange or red exclamation point on a yellow background within the triangle.
  ⟨.duty, "2. A caution sign", .yes, .no, "measure six inches by eight inches and consist of an orange or red triangle on a white or yellow background with an orange or red exclamation point on a yellow background within the triangle", [], (.fact "measure six inches by eight inches and consist of an orange or red triangle on a white or yellow background with an orange or red exclamation point on a yellow background within the triangle"), .review, 260855⟩,
  -- The triangle shall be on a white or yellow background.
  ⟨.duty, "The triangle", .yes, .no, "be on a white or yellow background", [], (.fact "be on a white or yellow background"), .review, 260856⟩
]
def art14693p2 : Array Rule := #[
  -- The word CAUTION shall appear below the triangle.
  ⟨.duty, "The word CAUTION", .yes, .no, "appear below the triangle", [], (.fact "appear below the triangle"), .draft, 260857⟩,
  -- Signage commonly used in the ski industry that meets or exceeds these requirements may be used in place of 526 CMR 10.16(3)(c)2 3.
  ⟨.permission, "Signage commonly used in the ski industry", (.fact "that meets or exceeds these requirements"), .no, "be used in place of 526 CMR 10.16(3)(c)2 3", [], (.fact "be used in place of 526 CMR 10.16(3)(c)2 3"), .review, 260858⟩,
  -- If used in conjunction with trail grooming, a caution sign shall have a three inch by eight inch white sign with the words TRAIL GROOMING printed in contrasting color fastened to the bottom.
  ⟨.duty, "a caution sign", (.fact "If used in conjunction with trail grooming"), .no, "have a three inch by eight inch white sign with the words TRAIL GROOMING printed in contrasting color fastened to the bottom", [], (.fact "have a three inch by eight inch white sign with the words TRAIL GROOMING printed in contrasting color fastened to the bottom"), .draft, 260859⟩,
  -- (d) Trail Closed. A closed trail shall be clearly marked by a six inches by eight inches sign with a red octagonal shape on a white background with a black figure of a skier inside the octagon and a diagonal stripe passing through the skier.
  ⟨.duty, "Trail Closed. A closed trail", .yes, .no, "be clearly marked by a six inches by eight inches sign with a red octagonal shape on a white background with a black figure of a skier inside the octagon and a diagonal stripe passing through the skier", [], (.fact "be clearly marked by a six inches by eight inches sign with a red octagonal shape on a white background with a black figure of a skier inside the octagon and a diagonal stripe passing through the skier"), .review, 260860⟩,
  -- The word CLOSED shall appear below the octagon.
  ⟨.duty, "The word CLOSED", .yes, .no, "appear below the octagon", [], (.fact "appear below the octagon"), .draft, 260861⟩,
  -- Signage commonly used in the ski industry that meets or exceeds these requirements may be used in place of 526 CMR 10.16(3)(d).
  ⟨.permission, "Signage commonly used in the ski industry", (.fact "that meets or exceeds these requirements"), .no, "be used in place of 526 CMR 10.16(3)(d)", [], (.fact "be used in place of 526 CMR 10.16(3)(d)"), .review, 260862⟩,
  -- (e) Additional Signage Requirements.
  ⟨.statement, "", .yes, .no, "(e) Additional Signage Requirements.", [], (.fact "(e) Additional Signage Requirements."), .nonoperative, 260863⟩,
  -- There shall be at least one sign in a prominent place within a ski area displaying each of the following: 1.
  ⟨.duty, "There", .yes, .no, "be at least one sign in a prominent place within a ski area displaying each of the following: 1", [], (.fact "be at least one sign in a prominent place within a ski area displaying each of the following: 1"), .review, 260864⟩,
  -- A map showing all trails and their degree of difficulty.
  ⟨.statement, "", .yes, .no, "A map showing all trails and their degree of difficulty.", [], (.fact "A map showing all trails and their degree of difficulty."), .nonoperative, 260865⟩,
  -- 2. An explanation and illustration of all signs and markers required by 526 CMR 10.16.
  ⟨.statement, "", .yes, .no, "2. An explanation and illustration of all signs and markers required by 526 CMR 10.16.", [], (.fact "2. An explanation and illustration of all signs and markers required by 526 CMR 10.16."), .nonoperative, 260866⟩,
  -- 3. Notice to skiers as required by M.L. c.143, § 71P stating the following: No action shall be maintained against a Ski Area Operator for injury to a skier unless as a condition precedent thereof the person so injured shall, within 90 days of the incident, give to such Ski Area Operator notice, by registered mail, of the name and address of the person injured, the time, place and cause of the injury.
  ⟨.duty, "3. Notice to skiers as required by M.L. c.143, § 71P stating the following: No action", .yes, (.fact "unless as a condition precedent thereof the person so injured shall, within 90 days of the incident, give to such Ski Area Operator notice, by registered mail, of the name and address of the person injured, the time, place and cause of the injury"), "be maintained against a Ski Area Operator for injury to a skier", [⟨"within 90 days",.le,90,1,"day"⟩], (.fact "be maintained against a Ski Area Operator for injury to a skier"), .review, 260867⟩,
  -- Failure to give the foregoing notice shall bar recovery, unless the court finds under the circumstances of the particular case that such Ski Area Operator had actual knowledge of said injury or had reasonable opportunity to learn of said injury within said 90-day period, or was otherwise not substantially prejudiced by reason of not having been given actual written notice of said injury within said period.
  ⟨.duty, "Failure to give the foregoing notice", .yes, (.fact "unless the court finds under the circumstances of the particular case that such Ski Area Operator had actual knowledge of said injury or had reasonable opportunity to learn of said injury within said 90-day period, or was otherwise not substantially prejudiced by reason of not having been given actual written notice of said injury within said period"), "bar recovery", [], (.fact "bar recovery"), .review, 260868⟩,
  -- In a case where lack of written notice, actual knowledge, or a reasonable opportunity to obtain knowledge of any injury within said 90-day period is alleged by such Ski Area Operator, the burden of proving substantial prejudice shall be on the operator.
  ⟨.duty, "In a case actual knowledge, or a reasonable opportunity to obtain knowledge of any injury within said 90-day period is alleged by such Ski Area Operator, the burden of proving substantial prejudice", (.fact "where lack of written notice"), .no, "be on the operator", [], (.fact "be on the operator"), .review, 260869⟩,
  -- (4) Aerial Lift Loading Signs. A sign shall be placed within a reasonable distance of the loading zone instructing Riders to lower the chair’s safety bar (or passenger restraint device).
  ⟨.duty, "Aerial Lift Loading Signs. A sign", .yes, .no, "be placed within a reasonable distance of the loading zone instructing Riders to lower the chair’s safety bar (or passenger restraint device)", [], (.fact "be placed within a reasonable distance of the loading zone instructing Riders to lower the chair’s safety bar (or passenger restraint device)"), .review, 260870⟩,
  -- REGULATORY AUTHORITY 526 CMR 10.00: M.G.L. c. 143, § 71J.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 526 CMR 10.00: M.G.L. c. 143, § 71J.", [], (.fact "REGULATORY AUTHORITY 526 CMR 10.00: M.G.L. c. 143, § 71J."), .nonoperative, 260871⟩
]
def art14693 : Article := ⟨14693,"526 CMR 10.16",(art14693p0 ++ (art14693p1 ++ art14693p2))⟩

-- 528 CMR 11.01 https://www.mass.gov/regulations/528-CMR-1100-prerequisites-for-examinations-for-pipefitters-refrigeration-technicians-and-sprinkler-fitters
def art14694p0 : Array Rule := #[
  -- (1) Unrestricted Pipefitter. (a) Master Pipefitter - Unrestricted (PM-00).
  ⟨.statement, "", .yes, .no, "(1) Unrestricted Pipefitter. (a) Master Pipefitter - Unrestricted (PM-00).", [], (.fact "(1) Unrestricted Pipefitter. (a) Master Pipefitter - Unrestricted (PM-00)."), .nonoperative, 260872⟩,
  -- A person having a regular place of business or who, by himself or herself, or with other master pipefitters, journeyman pipefitters, or apprentice pipefitters in his or her employ performs any work, including Fabrication, in Power, Heating & Cooling Piping pipefitting, Process Piping pipefitting, or Pipefitting Welding.
  ⟨.statement, "", .yes, .no, "A person having a regular place of business or who, by himself or herself, or with other master pipefitters, journeyman pipefitters, or apprentice pipefitters in his or her employ performs any work, including Fabrication, in Power, Heating & Cooling Piping pipefitting, Process Piping pipefitting, or Pipefitting Welding.", [], (.fact "A person having a regular place of business or who, by himself or herself, or with other master pipefitters, journeyman pipefitters, or apprentice pipefitters in his or her employ performs any work, including Fabrication, in Power, Heating & Cooling Piping pipefitting, Process Piping pipefitting, or Pipefitting Welding."), .nonoperative, 260873⟩,
  -- (b) Journeyman Pipefitter - Unrestricted (PJ-00).
  ⟨.statement, "", .yes, .no, "(b) Journeyman Pipefitter - Unrestricted (PJ-00).", [], (.fact "(b) Journeyman Pipefitter - Unrestricted (PJ-00)."), .nonoperative, 260874⟩,
  -- A person who has completed an apprenticeship training program satisfactorily to the Bureau and who by himself or herself or with other journeymen pipefitters or apprentice pipefitters in the employ of a Master Pipefitter (PM-00) performs any work, including Fabrication, in Power, Heating & Cooling Piping pipefitting, Process Piping pipefitting, or Pipefitting Welding.
  ⟨.statement, "", .yes, .no, "A person who has completed an apprenticeship training program satisfactorily to the Bureau and who by himself or herself or with other journeymen pipefitters or apprentice pipefitters in the employ of a Master Pipefitter (PM-00) performs any work, including Fabrication, in Power, Heating & Cooling Piping pipefitting, Process Piping pipefitting, or Pipefitting Welding.", [], (.fact "A person who has completed an apprenticeship training program satisfactorily to the Bureau and who by himself or herself or with other journeymen pipefitters or apprentice pipefitters in the employ of a Master Pipefitter (PM-00) performs any work, including Fabrication, in Power, Heating & Cooling Piping pipefitting, Process Piping pipefitting, or Pipefitting Welding."), .nonoperative, 260875⟩,
  -- (2) Power, Heating and Cooling Pipefitter.
  ⟨.statement, "", .yes, .no, "(2) Power, Heating and Cooling Pipefitter.", [], (.fact "(2) Power, Heating and Cooling Pipefitter."), .nonoperative, 260876⟩,
  -- (a) Master Pipefitter - Power, Heating and Cooling (PM-01).
  ⟨.statement, "", .yes, .no, "(a) Master Pipefitter - Power, Heating and Cooling (PM-01).", [], (.fact "(a) Master Pipefitter - Power, Heating and Cooling (PM-01)."), .nonoperative, 260877⟩,
  -- A person having a regular place of business or who, by himself or herself, or with other Master Pipefitters, Journeyman Pipefitters, or Apprentice Pipefitters in his or her employ performs any work, including Fabrication, in Power, Heating & Cooling Piping Pipefitting, or Pipefitting Welding.
  ⟨.statement, "", .yes, .no, "A person having a regular place of business or who, by himself or herself, or with other Master Pipefitters, Journeyman Pipefitters, or Apprentice Pipefitters in his or her employ performs any work, including Fabrication, in Power, Heating & Cooling Piping Pipefitting, or Pipefitting Welding.", [], (.fact "A person having a regular place of business or who, by himself or herself, or with other Master Pipefitters, Journeyman Pipefitters, or Apprentice Pipefitters in his or her employ performs any work, including Fabrication, in Power, Heating & Cooling Piping Pipefitting, or Pipefitting Welding."), .nonoperative, 260878⟩,
  -- (b) Journeyman Pipefitter - Power, Heating and Cooling (PJ-01).
  ⟨.statement, "", .yes, .no, "(b) Journeyman Pipefitter - Power, Heating and Cooling (PJ-01).", [], (.fact "(b) Journeyman Pipefitter - Power, Heating and Cooling (PJ-01)."), .nonoperative, 260879⟩,
  -- A person who has completed an apprenticeship training program satisfactorily to the Bureau and who by himself or herself or with other Journeymen Pipefitters or Apprentice Pipefitters in the employ of a Master Pipefitter (PM-00 or PM-01), performs any work, including Fabrication, in Power, Heating & Cooling Piping Pipefitting.
  ⟨.statement, "", .yes, .no, "A person who has completed an apprenticeship training program satisfactorily to the Bureau and who by himself or herself or with other Journeymen Pipefitters or Apprentice Pipefitters in the employ of a Master Pipefitter (PM-00 or PM-01), performs any work, including Fabrication, in Power, Heating & Cooling Piping Pipefitting.", [], (.fact "A person who has completed an apprenticeship training program satisfactorily to the Bureau and who by himself or herself or with other Journeymen Pipefitters or Apprentice Pipefitters in the employ of a Master Pipefitter (PM-00 or PM-01), performs any work, including Fabrication, in Power, Heating & Cooling Piping Pipefitting."), .nonoperative, 260880⟩,
  -- (3) Process Piping Pipefitter. (a) Master Pipefitter - Process (PM-02).
  ⟨.statement, "", .yes, .no, "(3) Process Piping Pipefitter. (a) Master Pipefitter - Process (PM-02).", [], (.fact "(3) Process Piping Pipefitter. (a) Master Pipefitter - Process (PM-02)."), .nonoperative, 260881⟩,
  -- A person having a regular place of business or who, by himself or herself, or with other Master Pipefitters, Journeyman Pipefitters, or Apprentice Pipefitters in his or her employ performs any work, including Fabrication, in Process Piping Pipefitting, or Pipefitting Welding.
  ⟨.statement, "", .yes, .no, "A person having a regular place of business or who, by himself or herself, or with other Master Pipefitters, Journeyman Pipefitters, or Apprentice Pipefitters in his or her employ performs any work, including Fabrication, in Process Piping Pipefitting, or Pipefitting Welding.", [], (.fact "A person having a regular place of business or who, by himself or herself, or with other Master Pipefitters, Journeyman Pipefitters, or Apprentice Pipefitters in his or her employ performs any work, including Fabrication, in Process Piping Pipefitting, or Pipefitting Welding."), .nonoperative, 260882⟩,
  -- (b) Journeyman Pipefitter - Process (PJ-02).
  ⟨.statement, "", .yes, .no, "(b) Journeyman Pipefitter - Process (PJ-02).", [], (.fact "(b) Journeyman Pipefitter - Process (PJ-02)."), .nonoperative, 260883⟩,
  -- A person who has completed an apprenticeship training program satisfactorily to the Bureau and who by himself or herself or with other Journeymen Pipefitters or Apprentice Pipefitters in the employ of a Master Pipefitter (PM-00 or PM-02), performs any work, including Fabrication, in Process Piping Pipefitting.
  ⟨.statement, "", .yes, .no, "A person who has completed an apprenticeship training program satisfactorily to the Bureau and who by himself or herself or with other Journeymen Pipefitters or Apprentice Pipefitters in the employ of a Master Pipefitter (PM-00 or PM-02), performs any work, including Fabrication, in Process Piping Pipefitting.", [], (.fact "A person who has completed an apprenticeship training program satisfactorily to the Bureau and who by himself or herself or with other Journeymen Pipefitters or Apprentice Pipefitters in the employ of a Master Pipefitter (PM-00 or PM-02), performs any work, including Fabrication, in Process Piping Pipefitting."), .nonoperative, 260884⟩,
  -- (Mass. Register #1534, 11/08/2024)
  ⟨.statement, "", .yes, .no, "(Mass. Register #1534, 11/08/2024)", [], (.fact "(Mass. Register #1534, 11/08/2024)"), .nonoperative, 260885⟩,
  -- (4) Apprentice Pipefitter (PA). A person who is:
  ⟨.statement, "", .yes, .no, "(4) Apprentice Pipefitter (PA). A person who is:", [], (.fact "(4) Apprentice Pipefitter (PA). A person who is:"), .nonoperative, 260886⟩,
  -- (a)in a registered apprenticeship program;
  ⟨.statement, "", .yes, .no, "(a)in a registered apprenticeship program;", [], (.fact "(a)in a registered apprenticeship program;"), .nonoperative, 260887⟩,
  -- (b)licensed by the Division; (c)in the employ of a Master Pipefitter;
  ⟨.statement, "", .yes, .no, "(b)licensed by the Division; (c)in the employ of a Master Pipefitter;", [], (.fact "(b)licensed by the Division; (c)in the employ of a Master Pipefitter;"), .nonoperative, 260888⟩,
  -- and (d)works under the direct supervision of a duly licensed Journeyman or Master Pipefitter performing Pipefitting within the scope of the supervisor and employer's license.
  ⟨.statement, "", .yes, .no, "and (d)works under the direct supervision of a duly licensed Journeyman or Master Pipefitter performing Pipefitting within the scope of the supervisor and employer's license.", [], (.fact "and (d)works under the direct supervision of a duly licensed Journeyman or Master Pipefitter performing Pipefitting within the scope of the supervisor and employer's license."), .nonoperative, 260889⟩,
  -- (5) Pipefitter - Welder (PJ-W). A pipefitter licensed by the Division who performs any pipefitting welding.
  ⟨.statement, "", .yes, .no, "(5) Pipefitter - Welder (PJ-W). A pipefitter licensed by the Division who performs any pipefitting welding.", [], (.fact "(5) Pipefitter - Welder (PJ-W). A pipefitter licensed by the Division who performs any pipefitting welding."), .nonoperative, 260890⟩,
  -- The (W) license restriction shall be granted to a Master or Journeyman Pipefitter applicant upon his or her passing one of the following prescribed pipefitter examinations:
  ⟨.duty, "The (W) license restriction", (.fact "upon his or her passing one of the following prescribed pipefitter examinations"), .no, "be granted to a Master or Journeyman Pipefitter applicant", [], (.fact "be granted to a Master or Journeyman Pipefitter applicant"), .review, 260891⟩,
  -- (a) PM-00. Master Pipefitter Unrestricted
  ⟨.statement, "", .yes, .no, "(a) PM-00. Master Pipefitter Unrestricted", [], (.fact "(a) PM-00. Master Pipefitter Unrestricted"), .nonoperative, 260892⟩,
  -- (b) PM-01-W. Master Pipefitter/Pipefitter Welder - Power, Heating, Cooling Piping
  ⟨.statement, "", .yes, .no, "(b) PM-01-W. Master Pipefitter/Pipefitter Welder - Power, Heating, Cooling Piping", [], (.fact "(b) PM-01-W. Master Pipefitter/Pipefitter Welder - Power, Heating, Cooling Piping"), .nonoperative, 260893⟩,
  -- (c) PM-02-W. Master Pipefitter/Pipefitter Welder - Process Piping
  ⟨.statement, "", .yes, .no, "(c) PM-02-W. Master Pipefitter/Pipefitter Welder - Process Piping", [], (.fact "(c) PM-02-W. Master Pipefitter/Pipefitter Welder - Process Piping"), .nonoperative, 260894⟩,
  -- (d) PJ-00. Journeyman Pipefitter - Unrestricted
  ⟨.statement, "", .yes, .no, "(d) PJ-00. Journeyman Pipefitter - Unrestricted", [], (.fact "(d) PJ-00. Journeyman Pipefitter - Unrestricted"), .nonoperative, 260895⟩
]
def art14694p1 : Array Rule := #[
  -- (e) PJ-01-W. Journeyman Pipefitter /Pipefitter Welder- Power, Heating, Cooling Piping
  ⟨.statement, "", .yes, .no, "(e) PJ-01-W. Journeyman Pipefitter /Pipefitter Welder- Power, Heating, Cooling Piping", [], (.fact "(e) PJ-01-W. Journeyman Pipefitter /Pipefitter Welder- Power, Heating, Cooling Piping"), .nonoperative, 260896⟩,
  -- (f) PJ-02-W. Journeyman Pipefitter/Pipefitter Welder - Process Piping Applicants for the pipefitting welder license classification may be admitted for examination by meeting all of the minimum prerequisites of a journeyman pipefitter per 528 CMR 11.00.
  ⟨.permission, "PJ-02-W. Journeyman Pipefitter/Pipefitter Welder - Process Piping Applicants for the pipefitting welder license classification", .yes, .no, "be admitted for examination by meeting all of the minimum prerequisites of a journeyman pipefitter per 528 CMR 11.00", [], (.fact "be admitted for examination by meeting all of the minimum prerequisites of a journeyman pipefitter per 528 CMR 11.00"), .review, 260897⟩,
  -- A person who is in a registered apprenticeship program and licensed by the Division to perform any work, including Fabrication, in Power, Heating & Cooling Piping Pipefitting, Process Piping Pipefitting may perform Pipefitting Welding under the direct supervision of a duly licensed Journeyman or Master Pipefitter Welder.
  ⟨.permission, "A person", (.fact "who is in a registered apprenticeship program and licensed by the Division to perform any work, including Fabrication, in Power, Heating & Cooling Piping Pipefitting, Process Piping Pipefitting"), .no, "perform Pipefitting Welding under the direct supervision of a duly licensed Journeyman or Master Pipefitter Welder", [], (.fact "perform Pipefitting Welding under the direct supervision of a duly licensed Journeyman or Master Pipefitter Welder"), .review, 260898⟩
]
def art14694 : Article := ⟨14694,"528 CMR 11.01",(art14694p0 ++ art14694p1)⟩

-- 528 CMR 11.02 https://www.mass.gov/regulations/528-CMR-1100-prerequisites-for-examinations-for-pipefitters-refrigeration-technicians-and-sprinkler-fitters
def art14695p0 : Array Rule := #[
  -- No person shall engage in pipefitting unless he or she is licensed pursuant to M.G.L. c. 146, § 84.
  ⟨.ban, "person", .yes, (.fact "unless he or she is licensed pursuant to M.G.L. c. 146, § 84"), "engage in pipefitting", [], (.fact "engage in pipefitting"), .review, 260899⟩,
  -- Licenses shall be carried on the person at all times the licensee is engaged in pipefitting work and shall be furnished for inspection by the licensee upon request by the Commissioner, the Chief, or a District Engineering Inspector.
  ⟨.duty, "Licenses", (.fact "upon request by the Commissioner, the Chief, or a District Engineering Inspector"), .no, "be carried on the person at all times the licensee is engaged in pipefitting work and shall be furnished for inspection by the licensee", [], (.both (.fact "be carried on the person at all times the licensee is engaged in pipefitting work") (.fact "be furnished for inspection by the licensee")), .review, 260900⟩,
  -- Every applicant shall file with the Division an application on a form provided by the Division, accompanied by the appropriate fee.
  ⟨.duty, "Every applicant", .yes, .no, "file with the Division an application on a form provided by the Division, accompanied by the appropriate fee", [], (.fact "file with the Division an application on a form provided by the Division, accompanied by the appropriate fee"), .draft, 260901⟩,
  -- All completed and approved applications for examination shall be filed with the Division 30 days before the day of examination.
  ⟨.duty, "All completed and approved applications for examination", .yes, .no, "be filed with the Division 30 days before the day of examination", [], (.fact "be filed with the Division 30 days before the day of examination"), .review, 260902⟩,
  -- (1) Apprentice Pipefitter License.
  ⟨.statement, "", .yes, .no, "(1) Apprentice Pipefitter License.", [], (.fact "(1) Apprentice Pipefitter License."), .nonoperative, 260903⟩,
  -- Each applicant for an Apprentice Pipefitter License must be registered with the Department of Labor Standards and DAS and be enrolled in an apprentice program registered with the DAS.
  ⟨.duty, "Each applicant for an Apprentice Pipefitter License", .yes, .no, "be registered with the Department of Labor Standards and DAS and be enrolled in an apprentice program registered with the DAS", [], (.fact "be registered with the Department of Labor Standards and DAS and be enrolled in an apprentice program registered with the DAS"), .review, 260904⟩,
  -- A copy of his or her Annual Apprentice ID card issued by the DAS must be submitted to the Division along with the application and appropriate fee.
  ⟨.duty, "A copy of his or her Annual Apprentice ID card issued by the DAS", .yes, .no, "be submitted to the Division along with the application and appropriate fee", [], (.fact "be submitted to the Division along with the application and appropriate fee"), .review, 260905⟩,
  -- Each applicant is limited to three renewals of his or her apprentice license, unless otherwise approved by the Bureau upon showing a documented hardship and verification that the applicant is enrolled in an educational program to enable completion of his/her apprenticeship.
  ⟨.statement, "", .yes, .no, "Each applicant is limited to three renewals of his or her apprentice license, unless otherwise approved by the Bureau upon showing a documented hardship and verification that the applicant is enrolled in an educational program to enable completion of his/her apprenticeship.", [], (.fact "Each applicant is limited to three renewals of his or her apprentice license, unless otherwise approved by the Bureau upon showing a documented hardship and verification that the applicant is enrolled in an educational program to enable completion of his/her apprenticeship."), .nonoperative, 260906⟩,
  -- (2) Journeyman Pipefitter License.
  ⟨.statement, "", .yes, .no, "(2) Journeyman Pipefitter License.", [], (.fact "(2) Journeyman Pipefitter License."), .nonoperative, 260907⟩,
  -- (a) Every applicant for a Journeyman Pipefitter's License by examination must be a high school graduate or possess a state equivalency certificate.
  ⟨.construction, "Every applicant for a Journeyman Pipefitter's License by examination", .yes, .no, "be a high school graduate or possess a state equivalency certificate", [], (.fact "be a high school graduate or possess a state equivalency certificate"), .review, 260908⟩,
  -- Furthermore: 1. Applicants whose application for examination is dated and received by the Division prior to November 9, 2026: a.
  ⟨.statement, "", .yes, .no, "Furthermore: 1. Applicants whose application for examination is dated and received by the Division prior to November 9, 2026: a.", [], (.fact "Furthermore: 1. Applicants whose application for examination is dated and received by the Division prior to November 9, 2026: a."), .nonoperative, 260909⟩,
  -- Shall have completed successfully 350 hours study in a pipefitter's course approved by the Bureau and shall have worked for not less than 6,000 hours as an apprentice, such work time to be verified by a licensed Master Pipefitter employer;
  ⟨.duty, "", .yes, .no, "have completed successfully 350 hours study in a pipefitter's course approved by the Bureau and shall have worked for not less than 6,000 hours as an apprentice, such work time to be verified by a licensed Master Pipefitter employer", [⟨"not less than 6,000 hours",.ge,6000,1,"hour"⟩], (.both (.fact "have completed successfully 350 hours study in a pipefitter's course approved by the Bureau") (.fact "have worked for not less than 6,000 hours as an apprentice, such work time to be verified by a licensed Master Pipefitter employer")), .review, 260910⟩,
  -- b. Shall have completed successfully 500 hours of study in a pipefitter's course approved by the Bureau.
  ⟨.duty, "b", .yes, .no, "have completed successfully 500 hours of study in a pipefitter's course approved by the Bureau", [], (.fact "have completed successfully 500 hours of study in a pipefitter's course approved by the Bureau"), .draft, 260911⟩,
  -- Furthermore, he or she shall have completed 4,000 actual working hours as an apprentice, such work time to be verified by a licensed Master Pipefitter employer;
  ⟨.duty, "Furthermore, he or she", .yes, .no, "have completed 4,000 actual working hours as an apprentice, such work time to be verified by a licensed Master Pipefitter employer", [], (.fact "have completed 4,000 actual working hours as an apprentice, such work time to be verified by a licensed Master Pipefitter employer"), .review, 260912⟩,
  -- or c. Shall have completed successfully 1,000 hours of study in a pipefitter's course approved by the Bureau.
  ⟨.duty, "or c", .yes, .no, "have completed successfully 1,000 hours of study in a pipefitter's course approved by the Bureau", [], (.fact "have completed successfully 1,000 hours of study in a pipefitter's course approved by the Bureau"), .review, 260913⟩,
  -- Furthermore, he or she shall have completed 2,000 actual work hours as an apprentice, such work time to be verified by a licensed Master Pipefitter employer.
  ⟨.duty, "Furthermore, he or she", .yes, .no, "have completed 2,000 actual work hours as an apprentice, such work time to be verified by a licensed Master Pipefitter employer", [], (.fact "have completed 2,000 actual work hours as an apprentice, such work time to be verified by a licensed Master Pipefitter employer"), .draft, 260914⟩,
  -- 2. Applicants whose application for examination is dated on or after November 9, 2026: Shall have successfully completed a formal 450 hour course of study in an education course approved by the Bureau.
  ⟨.duty, "2. Applicants", (.fact "whose application for examination is dated on or after November 9, 2026"), .no, "have successfully completed a formal 450 hour course of study in an education course approved by the Bureau", [], (.fact "have successfully completed a formal 450 hour course of study in an education course approved by the Bureau"), .review, 260915⟩,
  -- Furthermore, he or she shall have completed pipefitting work experience totaling a minimum of 6,000 clock hours as a validly licensed apprentice, such work time to be verified by a licensed Master Pipefitter employer.
  ⟨.duty, "Furthermore, he or she", .yes, .no, "have completed pipefitting work experience totaling a minimum of 6,000 clock hours as a validly licensed apprentice, such work time to be verified by a licensed Master Pipefitter employer", [], (.fact "have completed pipefitting work experience totaling a minimum of 6,000 clock hours as a validly licensed apprentice, such work time to be verified by a licensed Master Pipefitter employer"), .draft, 260916⟩,
  -- Exception: the Bureau may, in its discretion, accept applications meeting requirements effective prior to November 9, 2026 for individuals who suffered from a relevant, documented hardship.
  ⟨.permission, "Exception: the Bureau", .yes, .no, "in its discretion, accept applications meeting requirements effective prior to November 9, 2026 for individuals who suffered from a relevant, documented hardship", [], (.fact "in its discretion, accept applications meeting requirements effective prior to November 9, 2026 for individuals who suffered from a relevant, documented hardship"), .review, 260917⟩,
  -- However, no such waivers shall be granted on or after May 10, 2027.
  ⟨.duty, "However, no such waivers", .yes, .no, "be granted on or after May 10, 2027", [], (.fact "be granted on or after May 10, 2027"), .review, 260918⟩,
  -- (b) Verification of work experience from an employer shall include the following information: 1.
  ⟨.inclusion, "Verification of work experience from an employer", .yes, .no, "the following information: 1", [], (.fact "the following information: 1"), .review, 260919⟩,
  -- Name, address, and telephone number of the employer at which the applicant has worked;
  ⟨.statement, "", .yes, .no, "Name, address, and telephone number of the employer at which the applicant has worked;", [], (.fact "Name, address, and telephone number of the employer at which the applicant has worked;"), .nonoperative, 260920⟩,
  -- 2. The employer Master Pipefitter license number;
  ⟨.statement, "", .yes, .no, "2. The employer Master Pipefitter license number;", [], (.fact "2. The employer Master Pipefitter license number;"), .nonoperative, 260921⟩,
  -- and 3. The total number of hours of pipefitting work experience the applicant has received.
  ⟨.statement, "", .yes, .no, "and 3. The total number of hours of pipefitting work experience the applicant has received.", [], (.fact "and 3. The total number of hours of pipefitting work experience the applicant has received."), .nonoperative, 260922⟩
]
def art14695p1 : Array Rule := #[
  -- (c) No experience requirements required by this section shall be allowed for individuals while working for those entities exempted from these regulations under M.G.L. c. 146, § 87, unless such experience is part of an apprentice program registered with the Division of Apprentice Standards.
  ⟨.ban, "experience requirements required by this section", .yes, (.fact "unless such experience is part of an apprentice program registered with the Division of Apprentice Standards"), "be allowed for individuals while working for those entities exempted from these regulations under M.G.L. c. 146, § 87", [], (.fact "be allowed for individuals while working for those entities exempted from these regulations under M.G.L. c. 146, § 87"), .review, 260923⟩,
  -- (d) Candidates approved for examination must pass a written examination and must correctly answer 70% or more of the questions on the examination to qualify for a license.
  ⟨.duty, "Candidates approved for examination", .yes, .no, "pass a written examination and must correctly answer 70% or more of the questions on the examination to qualify for a license", [], (.both (.fact "pass a written examination") (.fact "correctly answer 70% or more of the questions on the examination to qualify for a license")), .review, 260924⟩,
  -- (e) The holder of this license may not employ other apprentice, journeyman, or master pipefitters.
  ⟨.ban, "The holder of this license", .yes, .no, "employ other apprentice, journeyman, or master pipefitters", [], (.fact "employ other apprentice, journeyman, or master pipefitters"), .review, 260925⟩,
  -- (f) A person who is licensed as a Journeyman Pipefitter with a restricted classification is eligible to be examined for another classification of Journeyman Pipefitter License.
  ⟨.statement, "", .yes, .no, "(f) A person who is licensed as a Journeyman Pipefitter with a restricted classification is eligible to be examined for another classification of Journeyman Pipefitter License.", [], (.fact "(f) A person who is licensed as a Journeyman Pipefitter with a restricted classification is eligible to be examined for another classification of Journeyman Pipefitter License."), .nonoperative, 260926⟩,
  -- Upon successfully passing the prescribed examination, a new license shall be granted listing all of the classifications covered by his or her license.
  ⟨.duty, "a new license", (.fact "Upon successfully passing the prescribed examination"), .no, "be granted listing all of the classifications covered by his or her license", [], (.fact "be granted listing all of the classifications covered by his or her license"), .review, 260927⟩,
  -- For the purpose of computing the requirement for a student or graduate of a pipefitter course approved by the Bureau, the school shall verify the transcript of the actual attendance and grades of the applicant on a Verification of Pipefitter Course Hours form.
  ⟨.duty, "For the purpose of computing the requirement for a student or graduate of a pipefitter course approved by the Bureau, the school", .yes, .no, "verify the transcript of the actual attendance and grades of the applicant on a Verification of Pipefitter Course Hours form", [], (.fact "verify the transcript of the actual attendance and grades of the applicant on a Verification of Pipefitter Course Hours form"), .review, 260928⟩,
  -- (3) Master Pipefitter License. (a) Applicants for a Master Pipefitter's license shall have at least 2,000 hours of work experience as a Massachusetts Journeyman Pipefitter and shall have completed 200 hours of Bureau approved education before being eligible for examination;
  ⟨.duty, "Master Pipefitter License. (a) Applicants for a Master Pipefitter's license", .yes, .no, "have at least 2,000 hours of work experience as a Massachusetts Journeyman Pipefitter and shall have completed 200 hours of Bureau approved education before being eligible for examination", [⟨"at least 2,000 hours",.ge,2000,1,"hour"⟩], (.both (.fact "have at least 2,000 hours of work experience as a Massachusetts Journeyman Pipefitter") (.fact "have completed 200 hours of Bureau approved education before being eligible for examination")), .review, 260929⟩,
  -- (b) Candidates approved for examination must pass a written examination and must correctly answer 70% or more of the questions on the examination to qualify for a license.
  ⟨.duty, "Candidates approved for examination", .yes, .no, "pass a written examination and must correctly answer 70% or more of the questions on the examination to qualify for a license", [], (.both (.fact "pass a written examination") (.fact "correctly answer 70% or more of the questions on the examination to qualify for a license")), .review, 260930⟩,
  -- (c) The holder of this license may be self-employed or have a regular place of business and employ other Master Pipefitters, Journeyman Pipefitters, or Apprentice Pipefitters.
  ⟨.permission, "The holder of this license", .yes, .no, "be self-employed or have a regular place of business and employ other Master Pipefitters, Journeyman Pipefitters, or Apprentice Pipefitters", [], (.fact "be self-employed or have a regular place of business and employ other Master Pipefitters, Journeyman Pipefitters, or Apprentice Pipefitters"), .review, 260931⟩,
  -- (d) A Master Pipefitter who has a regular place of business by himself or herself, with other Master Pipefitters or with Journeyman or Pipefitter Apprentices in his or her employ, must prominently display his or her master pipefitter's license number on all commercial vehicles, offers, invoices, installation drawings, and on all stationery used in their business.
  ⟨.duty, "A Master Pipefitter", (.fact "who has a regular place of business by himself or herself, with other Master Pipefitters or with Journeyman or Pipefitter Apprentices in his or her employ"), .no, "prominently display his or her master pipefitter's license number on all commercial vehicles, offers, invoices, installation drawings, and on all stationery used in their business", [], (.fact "prominently display his or her master pipefitter's license number on all commercial vehicles, offers, invoices, installation drawings, and on all stationery used in their business"), .review, 260932⟩,
  -- The lettering of the license number required to be displayed on all commercial vehicles used in the master pipefitter's business shall be visible, legible and prominently displayed on vans, trucks, and doors of stake body trucks.
  ⟨.duty, "The lettering of the license number required to be displayed on all commercial vehicles used in the master pipefitter's business", .yes, .no, "be visible, legible and prominently displayed on vans, trucks, and doors of stake body trucks", [], (.fact "be visible, legible and prominently displayed on vans, trucks, and doors of stake body trucks"), .review, 260933⟩,
  -- (e) For the purpose of computing the requirement for a student or graduate of a pipefitter course approved by the Bureau, the school shall verify the transcript of the actual attendance and grades of the applicant on a Verification of Pipefitter Course Hours form.
  ⟨.duty, "For the purpose of computing the requirement for a student or graduate of a pipefitter course approved by the Bureau, the school", .yes, .no, "verify the transcript of the actual attendance and grades of the applicant on a Verification of Pipefitter Course Hours form", [], (.fact "verify the transcript of the actual attendance and grades of the applicant on a Verification of Pipefitter Course Hours form"), .review, 260934⟩
]
def art14695 : Article := ⟨14695,"528 CMR 11.02",(art14695p0 ++ art14695p1)⟩

-- 528 CMR 11.03 https://www.mass.gov/regulations/528-CMR-1100-prerequisites-for-examinations-for-pipefitters-refrigeration-technicians-and-sprinkler-fitters
def art14696p0 : Array Rule := #[
  -- No person shall work in Refrigeration unless he or she is licensed pursuant to M.G.L. c. 146, § 85.
  ⟨.ban, "person", .yes, (.fact "unless he or she is licensed pursuant to M.G.L. c. 146, § 85"), "work in Refrigeration", [], (.fact "work in Refrigeration"), .review, 260935⟩,
  -- Licenses shall be carried on the person at all times the licensee is engaged in refrigeration work and shall be furnished for inspection by the licensee upon request by the Commissioner, the Chief, or a District Engineering Inspector.
  ⟨.duty, "Licenses", (.fact "upon request by the Commissioner, the Chief, or a District Engineering Inspector"), .no, "be carried on the person at all times the licensee is engaged in refrigeration work and shall be furnished for inspection by the licensee", [], (.both (.fact "be carried on the person at all times the licensee is engaged in refrigeration work") (.fact "be furnished for inspection by the licensee")), .review, 260936⟩,
  -- Every applicant shall file with the Division, an application on a form provided by the Division, accompanied by the appropriate fee.
  ⟨.duty, "Every applicant", .yes, .no, "file with the Division, an application on a form provided by the Division, accompanied by the appropriate fee", [], (.fact "file with the Division, an application on a form provided by the Division, accompanied by the appropriate fee"), .draft, 260937⟩,
  -- All completed and approved applications for examination shall be filed with the Division 30 days before the day of examination.
  ⟨.duty, "All completed and approved applications for examination", .yes, .no, "be filed with the Division 30 days before the day of examination", [], (.fact "be filed with the Division 30 days before the day of examination"), .review, 260938⟩,
  -- (1) Refrigeration Apprentice License.
  ⟨.statement, "", .yes, .no, "(1) Refrigeration Apprentice License.", [], (.fact "(1) Refrigeration Apprentice License."), .nonoperative, 260939⟩,
  -- Each applicant for a Refrigeration Apprentice license must meet the requirements contained in M.G.L. c. 146, §§ 81 to 88.
  ⟨.duty, "Each applicant for a Refrigeration Apprentice license", .yes, .no, "meet the requirements contained in M.G.L. c. 146, §§ 81 to 88", [], (.fact "meet the requirements contained in M.G.L. c. 146, §§ 81 to 88"), .draft, 260940⟩,
  -- Furthermore, he or she must be registered with the Department of Labor and Workforce Development, DAS and enrolled in an apprentice program registered with the DAS.
  ⟨.duty, "Furthermore, he or she", .yes, .no, "be registered with the Department of Labor and Workforce Development, DAS and enrolled in an apprentice program registered with the DAS", [], (.fact "be registered with the Department of Labor and Workforce Development, DAS and enrolled in an apprentice program registered with the DAS"), .review, 260941⟩,
  -- A copy of his or her Annual Apprentice ID card issued by the DAS must be submitted to the Division along with the application and appropriate fee.
  ⟨.duty, "A copy of his or her Annual Apprentice ID card issued by the DAS", .yes, .no, "be submitted to the Division along with the application and appropriate fee", [], (.fact "be submitted to the Division along with the application and appropriate fee"), .review, 260942⟩,
  -- Each applicant will be limited to three renewals of his or her apprentice license unless otherwise approved by the Bureau upon showing a documented hardship and verification that the applicant is enrolled in an educational program to enable completion of his/her apprenticeship.
  ⟨.procedure, "Each applicant", .yes, (.fact "unless otherwise approved by the Bureau upon showing a documented hardship and verification that the applicant is enrolled in an educational program to enable completion of his/her apprenticeship"), "be limited to three renewals of his or her apprentice license", [], (.fact "be limited to three renewals of his or her apprentice license"), .review, 260943⟩,
  -- (2) Journeyman Refrigeration Technician's License.
  ⟨.statement, "", .yes, .no, "(2) Journeyman Refrigeration Technician's License.", [], (.fact "(2) Journeyman Refrigeration Technician's License."), .nonoperative, 260944⟩,
  -- Every applicant for a Journeyman Refrigeration Technician's license must be a high school graduate or possess a state equivalency certificate.
  ⟨.construction, "Every applicant for a Journeyman Refrigeration Technician's license", .yes, .no, "be a high school graduate or possess a state equivalency certificate", [], (.fact "be a high school graduate or possess a state equivalency certificate"), .review, 260945⟩,
  -- Furthermore, each applicant: (a) For Applicants whose application for examination is dated and received by the Division prior to November 9,2026: 1. shall have successfully completed 250 hours of study in a refrigeration technician course, approved by the Bureau, before being eligible to take the examination.
  ⟨.duty, "Furthermore, each applicant: (a) For Applicants", (.fact "whose application for examination is dated and received by the Division prior to November 9,2026: 1"), .no, "have successfully completed 250 hours of study in a refrigeration technician course, approved by the Bureau, before being eligible to take the examination", [], (.fact "have successfully completed 250 hours of study in a refrigeration technician course, approved by the Bureau, before being eligible to take the examination"), .review, 260946⟩,
  -- Furthermore, the applicant shall have obtained an EPA Section 608 Universal certification and completed 6,000 actual work hours as a Refrigeration Apprentice, such work time to be verified by a licensed Master Refrigeration Technician/Refrigeration Contractor employer;
  ⟨.duty, "Furthermore, the applicant", .yes, .no, "have obtained an EPA Section 608 Universal certification and completed 6,000 actual work hours as a Refrigeration Apprentice, such work time to be verified by a licensed Master Refrigeration Technician/Refrigeration Contractor employer", [], (.fact "have obtained an EPA Section 608 Universal certification and completed 6,000 actual work hours as a Refrigeration Apprentice, such work time to be verified by a licensed Master Refrigeration Technician/Refrigeration Contractor employer"), .review, 260947⟩,
  -- or 2. shall have successfully completed not less than 500 hours of study in a refrigeration technician course, approved by the Bureau, before being eligible to take the examination.
  ⟨.duty, "or 2", .yes, .no, "have successfully completed not less than 500 hours of study in a refrigeration technician course, approved by the Bureau, before being eligible to take the examination", [⟨"not less than 500 hours",.ge,500,1,"hour"⟩], (.fact "have successfully completed not less than 500 hours of study in a refrigeration technician course, approved by the Bureau, before being eligible to take the examination"), .review, 260948⟩,
  -- Furthermore, the applicant shall have obtained an EPA Section 608 Universal certification and completed 4,000 actual work hours as a Refrigeration Apprentice, such work time to be verified by a licensed Master Refrigeration Technician/Refrigeration Contractor employer;
  ⟨.duty, "Furthermore, the applicant", .yes, .no, "have obtained an EPA Section 608 Universal certification and completed 4,000 actual work hours as a Refrigeration Apprentice, such work time to be verified by a licensed Master Refrigeration Technician/Refrigeration Contractor employer", [], (.fact "have obtained an EPA Section 608 Universal certification and completed 4,000 actual work hours as a Refrigeration Apprentice, such work time to be verified by a licensed Master Refrigeration Technician/Refrigeration Contractor employer"), .review, 260949⟩,
  -- or 3. shall have successfully completed not less than 1,000 hours of study in a refrigeration technician course, approved by the Bureau, before being eligible to take the examination.
  ⟨.duty, "or 3", .yes, .no, "have successfully completed not less than 1,000 hours of study in a refrigeration technician course, approved by the Bureau, before being eligible to take the examination", [⟨"not less than 1,000 hours",.ge,1000,1,"hour"⟩], (.fact "have successfully completed not less than 1,000 hours of study in a refrigeration technician course, approved by the Bureau, before being eligible to take the examination"), .review, 260950⟩,
  -- Furthermore, the applicant shall have obtained an EPA Section 608 Universal certification and completed 2,000 actual work hours as a Refrigeration Apprentice, such work time to be verified by a licensed Master Refrigeration Technician/Refrigeration Contractor employer;
  ⟨.duty, "Furthermore, the applicant", .yes, .no, "have obtained an EPA Section 608 Universal certification and completed 2,000 actual work hours as a Refrigeration Apprentice, such work time to be verified by a licensed Master Refrigeration Technician/Refrigeration Contractor employer", [], (.fact "have obtained an EPA Section 608 Universal certification and completed 2,000 actual work hours as a Refrigeration Apprentice, such work time to be verified by a licensed Master Refrigeration Technician/Refrigeration Contractor employer"), .review, 260951⟩,
  -- (b) For Applicants whose application for examination is dated on or after November 9, 2026: Shall have successfully completed a formal 450 hour course of study in a refrigeration education course approved by the Bureau.
  ⟨.duty, "For Applicants", (.fact "whose application for examination is dated on or after November 9, 2026"), .no, "have successfully completed a formal 450 hour course of study in a refrigeration education course approved by the Bureau", [], (.fact "have successfully completed a formal 450 hour course of study in a refrigeration education course approved by the Bureau"), .review, 260952⟩,
  -- Furthermore, he or she shall have obtained an EPA Section 608 Universal certification and have completed refrigeration work experience totaling a minimum of 6,000 clock hours as a validlylicensed Refrigeration Apprentice, such work time to be verified by a licensed Master Refrigeration Technician/Refrigeration Contractor employer.
  ⟨.duty, "Furthermore, he or she", .yes, .no, "have obtained an EPA Section 608 Universal certification and have completed refrigeration work experience totaling a minimum of 6,000 clock hours as a validlylicensed Refrigeration Apprentice, such work time to be verified by a licensed Master Refrigeration Technician/Refrigeration Contractor employer", [], (.fact "have obtained an EPA Section 608 Universal certification and have completed refrigeration work experience totaling a minimum of 6,000 clock hours as a validlylicensed Refrigeration Apprentice, such work time to be verified by a licensed Master Refrigeration Technician/Refrigeration Contractor employer"), .review, 260953⟩,
  -- Exception: the Bureau may, in its discretion, accept applications meeting requirements effective prior to November 9, 2026 for individuals who suffered from a relevant, documented hardship.
  ⟨.permission, "Exception: the Bureau", .yes, .no, "in its discretion, accept applications meeting requirements effective prior to November 9, 2026 for individuals who suffered from a relevant, documented hardship", [], (.fact "in its discretion, accept applications meeting requirements effective prior to November 9, 2026 for individuals who suffered from a relevant, documented hardship"), .review, 260954⟩,
  -- However, no such waivers shall be granted on or after May 10, 2027.
  ⟨.duty, "However, no such waivers", .yes, .no, "be granted on or after May 10, 2027", [], (.fact "be granted on or after May 10, 2027"), .review, 260955⟩,
  -- (c) For the purpose of computing the requirement for a student or graduate of a refrigeration technician course at a state, municipal or private school approved by the Bureau, the school shall verify the transcript of the actual attendance and the grades of the applicant on a Verification of Refrigeration Course Hours form.
  ⟨.duty, "For the purpose of computing the requirement for a student or graduate of a refrigeration technician course at a state, municipal or private school approved by the Bureau, the school", .yes, .no, "verify the transcript of the actual attendance and the grades of the applicant on a Verification of Refrigeration Course Hours form", [], (.fact "verify the transcript of the actual attendance and the grades of the applicant on a Verification of Refrigeration Course Hours form"), .review, 260956⟩,
  -- Verification of work experience from an employer shall include the following information: 1.
  ⟨.inclusion, "Verification of work experience from an employer", .yes, .no, "the following information: 1", [], (.fact "the following information: 1"), .review, 260957⟩,
  -- Name, address, and telephone number of the employer at which the applicant has worked;
  ⟨.statement, "", .yes, .no, "Name, address, and telephone number of the employer at which the applicant has worked;", [], (.fact "Name, address, and telephone number of the employer at which the applicant has worked;"), .nonoperative, 260958⟩
]
def art14696p1 : Array Rule := #[
  -- 2. The employer's Master Refrigeration Technician/Refrigeration Contractor license number;
  ⟨.statement, "", .yes, .no, "2. The employer's Master Refrigeration Technician/Refrigeration Contractor license number;", [], (.fact "2. The employer's Master Refrigeration Technician/Refrigeration Contractor license number;"), .nonoperative, 260959⟩,
  -- and 3. The total number of hours of refrigeration work experience the applicant has received.
  ⟨.statement, "", .yes, .no, "and 3. The total number of hours of refrigeration work experience the applicant has received.", [], (.fact "and 3. The total number of hours of refrigeration work experience the applicant has received."), .nonoperative, 260960⟩,
  -- (d) No experience requirements required by 528 CMR 11.03 shall be allowed for individuals while working for those entities exempted from 528 CMR 11.00 under M.G.L. c. 146, § 88, unless such experience is part of an apprenticeship program registered with the Division of Apprentice Standards.
  ⟨.ban, "experience requirements required by 528 CMR 11.03", .yes, (.fact "unless such experience is part of an apprenticeship program registered with the Division of Apprentice Standards"), "be allowed for individuals while working for those entities exempted from 528 CMR 11.00 under M.G.L. c. 146, § 88", [], (.fact "be allowed for individuals while working for those entities exempted from 528 CMR 11.00 under M.G.L. c. 146, § 88"), .review, 260961⟩,
  -- (e) Candidates for examination must pass a written examination and must correctly answer 70% or more of the examination questions to qualify for a license.
  ⟨.duty, "Candidates for examination", .yes, .no, "pass a written examination and must correctly answer 70% or more of the examination questions to qualify for a license", [], (.both (.fact "pass a written examination") (.fact "correctly answer 70% or more of the examination questions to qualify for a license")), .review, 260962⟩,
  -- (3) Master Refrigeration Technician/Refrigeration Contractor's License.
  ⟨.statement, "", .yes, .no, "(3) Master Refrigeration Technician/Refrigeration Contractor's License.", [], (.fact "(3) Master Refrigeration Technician/Refrigeration Contractor's License."), .nonoperative, 260963⟩,
  -- Applicants for a Master Refrigeration Technician/Refrigeration Contractor's license shall have at least 2,000 hours of work experience as a Massachusetts Journeyman Refrigeration Technician and shall have completed 100 hours of Bureau approved education before being eligible for examination.
  ⟨.duty, "Applicants for a Master Refrigeration Technician/Refrigeration Contractor's license", .yes, .no, "have at least 2,000 hours of work experience as a Massachusetts Journeyman Refrigeration Technician and shall have completed 100 hours of Bureau approved education before being eligible for examination", [⟨"at least 2,000 hours",.ge,2000,1,"hour"⟩], (.both (.fact "have at least 2,000 hours of work experience as a Massachusetts Journeyman Refrigeration Technician") (.fact "have completed 100 hours of Bureau approved education before being eligible for examination")), .review, 260964⟩,
  -- Candidates for examination must pass a written examination and must correctly answer 70% or more of the examination questions to qualify for a license.
  ⟨.duty, "Candidates for examination", .yes, .no, "pass a written examination and must correctly answer 70% or more of the examination questions to qualify for a license", [], (.both (.fact "pass a written examination") (.fact "correctly answer 70% or more of the examination questions to qualify for a license")), .review, 260965⟩,
  -- A Master Refrigeration Technician/Refrigeration Contractor who has a regular place of business by himself or herself, with other Master Refrigeration Technicians/Refrigeration Contractors, or with journeyman or Refrigeration Apprentices in his or her employ, must prominently display his or her Master Refrigeration Technician/Refrigeration Contractor's license number on all commercial vehicles, offers, invoices, installation drawings, and on all stationery used in their business.
  ⟨.duty, "A Master Refrigeration Technician/Refrigeration Contractor", (.fact "who has a regular place of business by himself or herself, with other Master Refrigeration Technicians/Refrigeration Contractors, or with journeyman or Refrigeration Apprentices in his or her employ"), .no, "prominently display his or her Master Refrigeration Technician/Refrigeration Contractor's license number on all commercial vehicles, offers, invoices, installation drawings, and on all stationery used in their business", [], (.fact "prominently display his or her Master Refrigeration Technician/Refrigeration Contractor's license number on all commercial vehicles, offers, invoices, installation drawings, and on all stationery used in their business"), .review, 260966⟩,
  -- The lettering of the license number required to be displayed on all commercial vehicles used in the Master Refrigeration Technician/Refrigeration Contractor's business shall be visible, legible and prominently displayed on vans, trucks, and doors of stake body trucks.
  ⟨.duty, "The lettering of the license number required to be displayed on all commercial vehicles used in the Master Refrigeration Technician/Refrigeration Contractor's business", .yes, .no, "be visible, legible and prominently displayed on vans, trucks, and doors of stake body trucks", [], (.fact "be visible, legible and prominently displayed on vans, trucks, and doors of stake body trucks"), .review, 260967⟩,
  -- For the purpose of computing the requirement for a student or graduate of a refrigeration technician course at a state, municipal or private school approved by the Bureau, the school shall verify the transcript of the actual attendance and the grades of the applicant on a Verification of Refrigeration Course Hours form.
  ⟨.duty, "For the purpose of computing the requirement for a student or graduate of a refrigeration technician course at a state, municipal or private school approved by the Bureau, the school", .yes, .no, "verify the transcript of the actual attendance and the grades of the applicant on a Verification of Refrigeration Course Hours form", [], (.fact "verify the transcript of the actual attendance and the grades of the applicant on a Verification of Refrigeration Course Hours form"), .review, 260968⟩
]
def art14696 : Article := ⟨14696,"528 CMR 11.03",(art14696p0 ++ art14696p1)⟩

-- 528 CMR 11.04 https://www.mass.gov/regulations/528-CMR-1100-prerequisites-for-examinations-for-pipefitters-refrigeration-technicians-and-sprinkler-fitters
def art14697p0 : Array Rule := #[
  -- (1) Sprinkler Fitter Licensing. No person shall engage in sprinkler fitting or work on a fire protection sprinkler system unless he or she is licensed pursuant to M.G.L. c. 146, § 85.
  ⟨.duty, "Sprinkler Fitter Licensing. No person", .yes, (.fact "unless he or she is licensed pursuant to M.G.L. c. 146, § 85"), "engage in sprinkler fitting or work on a fire protection sprinkler system", [], (.fact "engage in sprinkler fitting or work on a fire protection sprinkler system"), .review, 260969⟩,
  -- Licenses shall be carried on the person at all times the licensee is engaged in sprinkler fitting work and shall be furnished for inspection by the licensee upon request by the Commissioner, the Chief, or a District Engineering Inspector.
  ⟨.duty, "Licenses", (.fact "upon request by the Commissioner, the Chief, or a District Engineering Inspector"), .no, "be carried on the person at all times the licensee is engaged in sprinkler fitting work and shall be furnished for inspection by the licensee", [], (.both (.fact "be carried on the person at all times the licensee is engaged in sprinkler fitting work") (.fact "be furnished for inspection by the licensee")), .review, 260970⟩,
  -- Every applicant shall file with the Division an application on a form provided by the Division, accompanied by the appropriate fee.
  ⟨.duty, "Every applicant", .yes, .no, "file with the Division an application on a form provided by the Division, accompanied by the appropriate fee", [], (.fact "file with the Division an application on a form provided by the Division, accompanied by the appropriate fee"), .draft, 260971⟩,
  -- All completed and approved applications for examination shall be filed with the Division 30 days before the day of examination.
  ⟨.duty, "All completed and approved applications for examination", .yes, .no, "be filed with the Division 30 days before the day of examination", [], (.fact "be filed with the Division 30 days before the day of examination"), .review, 260972⟩,
  -- (a) Apprentice Sprinkler Fitter License.
  ⟨.statement, "", .yes, .no, "(a) Apprentice Sprinkler Fitter License.", [], (.fact "(a) Apprentice Sprinkler Fitter License."), .nonoperative, 260973⟩,
  -- Pursuant to M.G.L. c. 146, § 85A, each applicant for a sprinkler fitter apprentice license shall, before starting his or her apprenticeship, file an application, accompanied by the appropriate fee, with the Division and shall provide documentation that the applicant is employed by a Massachusetts Sprinkler Contractor.
  ⟨.duty, "Pursuant to M.G.L. c. 146, § 85A, each applicant for a sprinkler fitter apprentice license", .yes, .no, "before starting his or her apprenticeship, file an application, accompanied by the appropriate fee, with the Division and shall provide documentation that the applicant is employed by a Massachusetts Sprinkler Contractor", [], (.both (.fact "before starting his or her apprenticeship, file an application, accompanied by the appropriate fee, with the Division") (.fact "provide documentation that the applicant is employed by a Massachusetts Sprinkler Contractor")), .review, 260974⟩,
  -- The application shall be made on a form furnished by the Division.
  ⟨.duty, "The application", .yes, .no, "be made on a form furnished by the Division", [], (.fact "be made on a form furnished by the Division"), .review, 260975⟩,
  -- Each applicant will be limited to three renewals of his or her apprentice license unless otherwise approved by the Bureau upon showing a documented hardship and verification that the applicant is enrolled in a program to enable completion of his/her apprenticeship.
  ⟨.procedure, "Each applicant", .yes, (.fact "unless otherwise approved by the Bureau upon showing a documented hardship and verification that the applicant is enrolled in a program to enable completion of his/her apprenticeship"), "be limited to three renewals of his or her apprentice license", [], (.fact "be limited to three renewals of his or her apprentice license"), .review, 260976⟩,
  -- (b) Sprinkler Fitters/Journeyman Sprinkler Fitter License.
  ⟨.statement, "", .yes, .no, "(b) Sprinkler Fitters/Journeyman Sprinkler Fitter License.", [], (.fact "(b) Sprinkler Fitters/Journeyman Sprinkler Fitter License."), .nonoperative, 260977⟩,
  -- Every applicant for a sprinkler fitters/journeyman sprinkler fitters' license must be a high school graduate or possess a high school equivalency certificate.
  ⟨.construction, "Every applicant for a sprinkler fitters/journeyman sprinkler fitters' license", .yes, .no, "be a high school graduate or possess a high school equivalency certificate", [], (.fact "be a high school graduate or possess a high school equivalency certificate"), .review, 260978⟩,
  -- Furthermore, each applicant: Shall have worked for not less than 8,000 hours in Massachusetts as an apprentice and have successfully completed not less than 144 hours of study for each year of the term of apprenticeship.
  ⟨.duty, "Furthermore, each applicant", .yes, .no, "have worked for not less than 8,000 hours in Massachusetts as an apprentice and have successfully completed not less than 144 hours of study for each year of the term of apprenticeship", [], (.fact "have worked for not less than 8,000 hours in Massachusetts as an apprentice and have successfully completed not less than 144 hours of study for each year of the term of apprenticeship"), .review, 260979⟩,
  -- The sprinkler training course must be approved by the Bureau.
  ⟨.duty, "The sprinkler training course", .yes, .no, "be approved by the Bureau", [], (.fact "be approved by the Bureau"), .review, 260980⟩,
  -- Candidates for examination must pass a written examination and must correctly answer 70% or more of the examination questions to qualify for a license.
  ⟨.duty, "Candidates for examination", .yes, .no, "pass a written examination and must correctly answer 70% or more of the examination questions to qualify for a license", [], (.both (.fact "pass a written examination") (.fact "correctly answer 70% or more of the examination questions to qualify for a license")), .review, 260981⟩,
  -- For the purpose of computing the requirement for a student or graduate of an apprentice sprinkler fitter's course approved by the Bureau, the school shall verify the transcript of the actual attendance and grades of the applicant on a Verification of Sprinkler Fitter Course Hours form.
  ⟨.duty, "For the purpose of computing the requirement for a student or graduate of an apprentice sprinkler fitter's course approved by the Bureau, the school", .yes, .no, "verify the transcript of the actual attendance and grades of the applicant on a Verification of Sprinkler Fitter Course Hours form", [], (.fact "verify the transcript of the actual attendance and grades of the applicant on a Verification of Sprinkler Fitter Course Hours form"), .review, 260982⟩,
  -- Verification of work experience from an employer shall include the following information: 1.
  ⟨.inclusion, "Verification of work experience from an employer", .yes, .no, "the following information: 1", [], (.fact "the following information: 1"), .review, 260983⟩,
  -- Name, address, and telephone number of the employer at which the applicant has worked;
  ⟨.statement, "", .yes, .no, "Name, address, and telephone number of the employer at which the applicant has worked;", [], (.fact "Name, address, and telephone number of the employer at which the applicant has worked;"), .nonoperative, 260984⟩,
  -- 2. The license number of the employer's Fire Protection Sprinkler System Contractor;
  ⟨.statement, "", .yes, .no, "2. The license number of the employer's Fire Protection Sprinkler System Contractor;", [], (.fact "2. The license number of the employer's Fire Protection Sprinkler System Contractor;"), .nonoperative, 260985⟩,
  -- and 3. The total number of hours of sprinkler fitter work experience the applicant has received.
  ⟨.statement, "", .yes, .no, "and 3. The total number of hours of sprinkler fitter work experience the applicant has received.", [], (.fact "and 3. The total number of hours of sprinkler fitter work experience the applicant has received."), .nonoperative, 260986⟩,
  -- (2) Fire Protection Sprinkler Contractor Licensing.
  ⟨.statement, "", .yes, .no, "(2) Fire Protection Sprinkler Contractor Licensing.", [], (.fact "(2) Fire Protection Sprinkler Contractor Licensing."), .nonoperative, 260987⟩,
  -- No person shall engage in the preparation of technical drawings, installations, maintenance, service, inspections or testing of a fire protection sprinkler system or use any title, sign, card, or device indicating, or intending to indicate, or represent in any manner that he or she represents a fire protection sprinkler system contractor without first obtaining a fire protection sprinkler system contractor's license.
  ⟨.ban, "person", .yes, .no, "engage in the preparation of technical drawings, installations, maintenance, service, inspections or testing of a fire protection sprinkler system or use any title, sign, card, or device indicating, or intending to indicate, or represent in any manner that he or she represents a fire protection sprinkler system contractor without first obtaining a fire protection sprinkler system contractor's license", [], (.fact "engage in the preparation of technical drawings, installations, maintenance, service, inspections or testing of a fire protection sprinkler system or use any title, sign, card, or device indicating, or intending to indicate, or represent in any manner that he or she represents a fire protection sprinkler system contractor without first obtaining a fire protection sprinkler system contractor's license"), .review, 260988⟩,
  -- (3) Qualifications for Fire Protection Sprinkler System Contractor's License and Requirements of Fire Protection Sprinkler Systems Contractor
  ⟨.statement, "", .yes, .no, "(3) Qualifications for Fire Protection Sprinkler System Contractor's License and Requirements of Fire Protection Sprinkler Systems Contractor", [], (.fact "(3) Qualifications for Fire Protection Sprinkler System Contractor's License and Requirements of Fire Protection Sprinkler Systems Contractor"), .nonoperative, 260989⟩,
  -- (a) To become a Fire Protection Sprinkler System Contractor under 528 CMR, an applicant must have satisfactorily passed an examination prescribed by the Division.
  ⟨.duty, "To become a Fire Protection Sprinkler System Contractor under 528 CMR, an applicant", .yes, .no, "have satisfactorily passed an examination prescribed by the Division", [], (.fact "have satisfactorily passed an examination prescribed by the Division"), .review, 260990⟩,
  -- (b) Every applicant shall fulfill the following prerequisites: 1.
  ⟨.duty, "Every applicant", .yes, .no, "fulfill the following prerequisites: 1", [], (.fact "fulfill the following prerequisites: 1"), .review, 260991⟩,
  -- Must be at least 18 years of age; 2.
  ⟨.duty, "", .yes, .no, "be at least 18 years of age; 2", [⟨"at least 18 years",.ge,18,1,"year"⟩], (.fact "be at least 18 years of age; 2"), .review, 260992⟩
]
def art14697p1 : Array Rule := #[
  -- Must be or have in its full time employ a valid license holder who is a person or an owner, partner, officer, or in a full time management position of a fire protection sprinkler system Contractor;
  ⟨.duty, "", .yes, .no, "be or have in its full time employ a valid license holder who is a person or an owner, partner, officer, or in a full time management position of a fire protection sprinkler system Contractor", [], (.fact "be or have in its full time employ a valid license holder who is a person or an owner, partner, officer, or in a full time management position of a fire protection sprinkler system Contractor"), .review, 260993⟩,
  -- 3. Must have completed 300 hours of additional Bureau approved education;
  ⟨.duty, "3", .yes, .no, "have completed 300 hours of additional Bureau approved education", [], (.fact "have completed 300 hours of additional Bureau approved education"), .review, 260994⟩,
  -- 4. Must have five years of work experience as a Massachusetts Sprinkler Fitter/Journeyman Sprinkler Fitter and provide written proof from his or her employers detailing the length of time and positions held.
  ⟨.duty, "4", .yes, .no, "have five years of work experience as a Massachusetts Sprinkler Fitter/Journeyman Sprinkler Fitter and provide written proof from his or her employers detailing the length of time and positions held", [], (.fact "have five years of work experience as a Massachusetts Sprinkler Fitter/Journeyman Sprinkler Fitter and provide written proof from his or her employers detailing the length of time and positions held"), .review, 260995⟩,
  -- 5. Must pass a written examination and must correctly answer 70% or more of the examination questions to qualify for a license.
  ⟨.duty, "5", .yes, .no, "pass a written examination and must correctly answer 70% or more of the examination questions to qualify for a license", [], (.both (.fact "pass a written examination") (.fact "correctly answer 70% or more of the examination questions to qualify for a license")), .review, 260996⟩,
  -- (c) Every Fire Protection Sprinkler System Contractor shall prominently display their fire sprinkler system contractor license number on all commercial vehicles, offers, invoices, installation drawings, and on all stationery used in their business.
  ⟨.duty, "Every Fire Protection Sprinkler System Contractor", .yes, .no, "prominently display their fire sprinkler system contractor license number on all commercial vehicles, offers, invoices, installation drawings, and on all stationery used in their business", [], (.fact "prominently display their fire sprinkler system contractor license number on all commercial vehicles, offers, invoices, installation drawings, and on all stationery used in their business"), .review, 260997⟩,
  -- The lettering of the license number required to be displayed on all commercial vehicles used in the fire protection sprinkler system contractor's business shall be visible, legible and prominently displayed on vans, trucks, and doors of stake body trucks.
  ⟨.duty, "The lettering of the license number required to be displayed on all commercial vehicles used in the fire protection sprinkler system contractor's business", .yes, .no, "be visible, legible and prominently displayed on vans, trucks, and doors of stake body trucks", [], (.fact "be visible, legible and prominently displayed on vans, trucks, and doors of stake body trucks"), .review, 260998⟩,
  -- (d) A Fire Protection Sprinkler System Contractor license is not transferable.
  ⟨.statement, "", .yes, .no, "(d) A Fire Protection Sprinkler System Contractor license is not transferable.", [], (.fact "(d) A Fire Protection Sprinkler System Contractor license is not transferable."), .nonoperative, 260999⟩,
  -- (e) In no case shall a license holder be employed by more than one fire protection sprinkler system contractor at one time.
  ⟨.duty, "In no case", .yes, .no, "a license holder be employed by more than one fire protection sprinkler system contractor at one time", [], (.fact "a license holder be employed by more than one fire protection sprinkler system contractor at one time"), .draft, 261000⟩,
  -- If the license holder should leave the employment of the fire protection sprinkler system contractor, the contractor and the license holder must notify the Division within 30 days.
  ⟨.duty, "the contractor and the license holder", (.fact "If the license holder should leave the employment of the fire protection sprinkler system contractor"), .no, "notify the Division within 30 days", [⟨"within 30 days",.le,30,1,"day"⟩], (.both (.fact "notify the Division") (.quantity "elapsed | within 30 days" ⟨"within 30 days",.le,30,1,"day"⟩)), .review, 261001⟩,
  -- If the license holder should leave the employment of the fire protection sprinkler system contractor, the contractor shall have 60 days to submit a new application identifying another license holder.
  ⟨.duty, "the contractor", (.fact "If the license holder should leave the employment of the fire protection sprinkler system contractor"), .no, "have 60 days to submit a new application identifying another license holder", [], (.fact "have 60 days to submit a new application identifying another license holder"), .review, 261002⟩,
  -- If such new application is not received within the allotted time, the Division shall revoke the license of the fire protection sprinkler system contractor.
  ⟨.duty, "the Division", (.fact "If such new application is not received within the allotted time"), .no, "revoke the license of the fire protection sprinkler system contractor", [], (.fact "revoke the license of the fire protection sprinkler system contractor"), .draft, 261003⟩,
  -- The fire protection sprinkler system contractor shall be permitted to complete only that work which is under contract at the time the license is revoked.
  ⟨.duty, "The fire protection sprinkler system contractor", .yes, .no, "be permitted to complete only that work which is under contract at the time the license is revoked", [], (.fact "be permitted to complete only that work which is under contract at the time the license is revoked"), .review, 261004⟩,
  -- No new work may be undertaken. (f) License Applications.
  ⟨.ban, "new work", .yes, .no, "be undertaken. (f) License Applications", [], (.fact "be undertaken. (f) License Applications"), .review, 261005⟩,
  -- Each application for a license shall be filed on a form furnished by the Division.
  ⟨.duty, "Each application for a license", .yes, .no, "be filed on a form furnished by the Division", [], (.fact "be filed on a form furnished by the Division"), .review, 261006⟩,
  -- The fee for the first license of a contractor and for any biennial renewal thereof;
  ⟨.statement, "", .yes, .no, "The fee for the first license of a contractor and for any biennial renewal thereof;", [], (.fact "The fee for the first license of a contractor and for any biennial renewal thereof;"), .nonoperative, 261007⟩,
  -- or for examination therefore shall be determined annually by the Commissioner of Administration under the provision of M.G.L. c. 7, § 3 for the filing thereof.
  ⟨.duty, "or for examination therefore", .yes, .no, "be determined annually by the Commissioner of Administration under the provision of M.G.L. c. 7, § 3 for the filing thereof", [], (.fact "be determined annually by the Commissioner of Administration under the provision of M.G.L. c. 7, § 3 for the filing thereof"), .review, 261008⟩,
  -- No examination will be required for a renewal, unless the applicant fails to renew his or her license within one year after the license expiration date.
  ⟨.procedure, "No examination", .yes, (.fact "unless the applicant fails to renew his or her license within one year after the license expiration date"), "be required for a renewal", [⟨"within one year",.le,1,1,"year"⟩], (.fact "be required for a renewal"), .review, 261009⟩,
  -- (g) Upgrading/downgrading fire protection sprinkler system contractor's licenses 1.
  ⟨.statement, "", .yes, .no, "(g) Upgrading/downgrading fire protection sprinkler system contractor's licenses 1.", [], (.fact "(g) Upgrading/downgrading fire protection sprinkler system contractor's licenses 1."), .nonoperative, 261010⟩,
  -- Upgrading. Every applicant who is to obtain a fire protection sprinkler system contractor's license shall surrender his or her journeyman's sprinkler license to the Division before the contractor's license will be issued.
  ⟨.duty, "Upgrading. Every applicant", (.fact "who is to obtain a fire protection sprinkler system contractor's license"), .no, "surrender his or her journeyman's sprinkler license to the Division before the contractor's license will be issued", [], (.fact "surrender his or her journeyman's sprinkler license to the Division before the contractor's license will be issued"), .review, 261011⟩,
  -- 2. Downgrading. If a fire protection sprinkler system contractor ceases to be an owner, partner, officer, or in a full time management position of a fire protection sprinkler system business, the holder must downgrade to a journeyman's sprinkler license.
  ⟨.duty, "2. Downgrading. partner, officer, or in a full time management position of a fire protection sprinkler system business, the holder", (.fact "If a fire protection sprinkler system contractor ceases to be an owner"), .no, "downgrade to a journeyman's sprinkler license", [], (.fact "downgrade to a journeyman's sprinkler license"), .review, 261012⟩,
  -- A former contractor must also seek a downgraded license if they will not be an owner, partner, officer, or in a full time management position of a fire protection sprinkler system business.
  ⟨.duty, "A former contractor", (.fact "if they will not be an owner, partner, officer, or in a full time management position of a fire protection sprinkler system business"), .no, "also seek a downgraded license", [], (.fact "also seek a downgraded license"), .review, 261013⟩,
  -- The following procedures apply to all downgrades: a.
  ⟨.scope, "The following procedures", .yes, .no, "all downgrades: a", [], (.fact "all downgrades: a"), .review, 261014⟩,
  -- The license of the fire protection sprinkler system contractor cannot be downgraded if it is suspended or revoked;
  ⟨.ban, "The license of the fire protection sprinkler system contractor", (.fact "if it is suspended or revoked"), .no, "be downgraded", [], (.fact "be downgraded"), .review, 261015⟩,
  -- b. If holding a valid fire protection sprinkler system contractor license, said individual shall file an application with the Bureau, must surrender their contractor license, and will be issued or re-issued a journeyman sprinkler fitter's license, without examination. c. If the individual's fire protection sprinkler system contractor's license has expired, said individual shall file an application with the Bureau, must agree in writing to surrender their right to renew their fire protection sprinkler system contractor's license (in lieu of renewing said license), and will be issued or re-issued a journeyman sprinkler fitter's license, without examination.
  ⟨.duty, "b. said individual", (.both (.fact "If holding a valid fire protection sprinkler system contractor license") (.fact "If the individual's fire protection sprinkler system contractor's license has expired, said individual shall file an application with the Bureau, must agree in writing to surrender their right to renew their fire protection sprinkler system contractor's license (in lieu of renewing said license), and will be issued or re-issued a journeyman sprinkler fitter's license, without examination")), .no, "file an application with the Bureau, must surrender their contractor license, and will be issued or re-issued a journeyman sprinkler fitter's license, without examination. c", [], (.fact "file an application with the Bureau, must surrender their contractor license, and will be issued or re-issued a journeyman sprinkler fitter's license, without examination. c"), .review, 261016⟩
]
def art14697p2 : Array Rule := #[
  -- Notwithstanding this allowance, if said fire protection sprinkler system contractor's license was expired for more than a year, the applicant must first pass the journeyman examination to obtain further licensure.
  ⟨.duty, "the applicant", (.both (.fact "Notwithstanding this allowance") (.fact "if said fire protection sprinkler system contractor's license was expired for more than a year")), .no, "first pass the journeyman examination to obtain further licensure", [], (.fact "first pass the journeyman examination to obtain further licensure"), .review, 261017⟩,
  -- 3. Future Upgrades. Unless subject to disciplinary action, if an individual who previously downgraded their license maintains their journeyman sprinkler fitter's license and later becomes an owner, partner, officer, or in a full time management position of a fire protection sprinkler system business, they shall be permitted to reinstate their fire protection sprinkler system contractor's license without re-examination.
  ⟨.duty, "3. Future Upgrades. partner, officer, or in a full time management position of a fire protection sprinkler system business, they", (.fact "if an individual who previously downgraded their license maintains their journeyman sprinkler fitter's license and later becomes an owner"), (.fact "Unless subject to disciplinary action"), "be permitted to reinstate their fire protection sprinkler system contractor's license without re-examination", [], (.fact "be permitted to reinstate their fire protection sprinkler system contractor's license without re-examination"), .review, 261018⟩,
  -- (h) Notwithstanding the provisions of any general or special law to the contrary, no renewal of a Fire Protection Sprinkler System Contractor license shall be issued by the Division unless licensee provides proof of liability insurance, including "completed operations" coverage in the amount of $500,000 minimum per occurrence, which has been issued by an insurance company licensed to do business in the Commonwealth, or a bond or other type indemnity against liability providing substantially equivalent coverage.
  ⟨.ban, "renewal of a Fire Protection Sprinkler System Contractor license", (.fact "Notwithstanding the provisions of any general or special law to the contrary"), (.fact "unless licensee provides proof of liability insurance, including \"completed operations\" coverage in the amount of $500,000 minimum per occurrence, which has been issued by an insurance company licensed to do business in the Commonwealth, or a bond or other type indemnity against liability providing substantially equivalent coverage"), "be issued by the Division", [], (.fact "be issued by the Division"), .review, 261019⟩,
  -- The liability insurance certificate shall list the Commonwealth of Massachusetts, Division of Occupational Licensure, as the certificate holder.
  ⟨.duty, "The liability insurance certificate", .yes, .no, "list the Commonwealth of Massachusetts, Division of Occupational Licensure, as the certificate holder", [], (.fact "list the Commonwealth of Massachusetts, Division of Occupational Licensure, as the certificate holder"), .draft, 261020⟩
]
def art14697 : Article := ⟨14697,"528 CMR 11.04",(art14697p0 ++ (art14697p1 ++ art14697p2))⟩

-- 528 CMR 11.05 https://www.mass.gov/regulations/528-CMR-1100-prerequisites-for-examinations-for-pipefitters-refrigeration-technicians-and-sprinkler-fitters
def art14698p0 : Array Rule := #[
  -- (1) If the licensee is on active duty with the armed forces of the United States, as defined in M.G.L. c. 4 § 7 clause forty-third, the license shall remain valid until the licensee is released from active duty and for a period of not less than 90 days following that release.
  ⟨.duty, "as defined in M.G.L. c. 4 § 7 clause forty-third, the license", (.fact "If the licensee is on active duty with the armed forces of the United States"), .no, "remain valid until the licensee is released from active duty and for a period of not less than 90 days following that release", [⟨"not less than 90 days",.ge,90,1,"day"⟩], (.fact "remain valid until the licensee is released from active duty and for a period of not less than 90 days following that release"), .review, 261021⟩,
  -- For 528 CMR 11.05 to apply, the licensee must be given an Honorable Discharge, a General Discharge, or an Under Other than Honorable Conditions (UOTHC) Discharge as noted on their discharge and separation papers.
  ⟨.duty, "For 528 CMR 11.05 to apply, the licensee", .yes, (.fact "Other than Honorable Conditions (UOTHC) Discharge as noted on their discharge and separation papers"), "be given an Honorable Discharge, a General Discharge, or an Under", [], (.fact "be given an Honorable Discharge, a General Discharge, or an Under"), .review, 261022⟩
]
def art14698 : Article := ⟨14698,"528 CMR 11.05",art14698p0⟩

-- 528 CMR 11.06 https://www.mass.gov/regulations/528-CMR-1100-prerequisites-for-examinations-for-pipefitters-refrigeration-technicians-and-sprinkler-fitters
def art14699p0 : Array Rule := #[
  -- (1) Denials of Licensure and Examination.
  ⟨.statement, "", .yes, .no, "(1) Denials of Licensure and Examination.", [], (.fact "(1) Denials of Licensure and Examination."), .nonoperative, 261023⟩,
  -- (a) Denial. The Division may refuse to examine or license an applicant for the following reasons: 1.
  ⟨.permission, "Denial. The Division", .yes, .no, "refuse to examine or license an applicant for the following reasons: 1", [], (.fact "refuse to examine or license an applicant for the following reasons: 1"), .review, 261024⟩,
  -- Submission of an incomplete license application.
  ⟨.statement, "", .yes, .no, "Submission of an incomplete license application.", [], (.fact "Submission of an incomplete license application."), .nonoperative, 261025⟩,
  -- 2. Failure to submit the required fees.
  ⟨.statement, "", .yes, .no, "2. Failure to submit the required fees.", [], (.fact "2. Failure to submit the required fees."), .nonoperative, 261026⟩,
  -- 3. Submission of false, invalid, incorrect or fraudulent information, 4.
  ⟨.statement, "", .yes, .no, "3. Submission of false, invalid, incorrect or fraudulent information, 4.", [], (.fact "3. Submission of false, invalid, incorrect or fraudulent information, 4."), .nonoperative, 261027⟩,
  -- The applicant is not eligible for renewal or licensure.
  ⟨.exclusion, "The applicant", .yes, .no, "for renewal or licensure", [], (.fact "for renewal or licensure"), .review, 261028⟩,
  -- 5. Applicant does not meet the requirements for licensure under 528 CMR 11.00.
  ⟨.statement, "", .yes, .no, "5. Applicant does not meet the requirements for licensure under 528 CMR 11.00.", [], (.fact "5. Applicant does not meet the requirements for licensure under 528 CMR 11.00."), .nonoperative, 261029⟩,
  -- 6. Failure of the examination administered by the Division.
  ⟨.statement, "", .yes, .no, "6. Failure of the examination administered by the Division.", [], (.fact "6. Failure of the examination administered by the Division."), .nonoperative, 261030⟩,
  -- 7. A determination that the applicant does not possess the integrity and general fitness to work in a safe manner and in the public interest consistent with the purposes of 528 CMR 11.00 or other sufficient cause.
  ⟨.statement, "", .yes, .no, "7. A determination that the applicant does not possess the integrity and general fitness to work in a safe manner and in the public interest consistent with the purposes of 528 CMR 11.00 or other sufficient cause.", [], (.fact "7. A determination that the applicant does not possess the integrity and general fitness to work in a safe manner and in the public interest consistent with the purposes of 528 CMR 11.00 or other sufficient cause."), .nonoperative, 261031⟩,
  -- (b) Appeals (other than contesting examination results).
  ⟨.statement, "", .yes, .no, "(b) Appeals (other than contesting examination results).", [], (.fact "(b) Appeals (other than contesting examination results)."), .nonoperative, 261032⟩,
  -- 1. If the Division refuses to examine or license the applicant it shall notify the applicant in writing setting forth the reasons for denial.
  ⟨.duty, "1", (.fact "If the Division refuses to examine or license the applicant it"), .no, "notify the applicant in writing setting forth the reasons for denial", [], (.fact "notify the applicant in writing setting forth the reasons for denial"), .review, 261033⟩,
  -- 2. Within 21 days after receipt of the denial, the applicant may appeal the Division's decision by making written demand for a limited hearing.
  ⟨.permission, "2. Within 21 days after receipt of the denial, the applicant", .yes, .no, "appeal the Division's decision by making written demand for a limited hearing", [⟨"Within 21 days",.le,21,1,"day"⟩], (.fact "appeal the Division's decision by making written demand for a limited hearing"), .review, 261034⟩,
  -- Said demand must set forth facts that refute the facts upon which the Division has based its decision.
  ⟨.duty, "Said demand", (.fact "upon which the Division has based its decision"), .no, "set forth facts that refute the facts", [], (.fact "set forth facts that refute the facts"), .draft, 261035⟩,
  -- If the applicant meets this requirement, the Bureau, or such persons or entities as it so delegates, shall conduct a hearing in accordance with M.G.L. c. 30A.
  ⟨.duty, "the Bureau, or such persons or entities as it so delegates", (.fact "If the applicant meets this requirement"), .no, "conduct a hearing in accordance with M.G.L. c. 30A", [], (.fact "conduct a hearing in accordance with M.G.L. c. 30A"), .review, 261036⟩,
  -- If the denial is for failure to pay a fee, the applicant is not entitled to a hearing, but may resubmit the license application with the requisite fees.
  ⟨.permission, "the applicant is not entitled to a hearing, but", (.fact "If the denial is for failure to pay a fee"), .no, "resubmit the license application with the requisite fees", [], (.fact "resubmit the license application with the requisite fees"), .review, 261037⟩,
  -- 3. If, after conducting a limited hearing, the Bureau or its designee denies the appeal of the applicant, it shall notify the applicant in writing.
  ⟨.duty, "3. after conducting a limited hearing, the Bureau or its designee denies the appeal of the applicant, it", (.fact "If"), .no, "notify the applicant in writing", [], (.fact "notify the applicant in writing"), .review, 261038⟩,
  -- Such notice shall be sent no later than 30 days after the hearing is concluded, and shall contain the reasons for denial.
  ⟨.duty, "Such notice", .yes, .no, "be sent no later than 30 days after the hearing is concluded, and shall contain the reasons for denial", [⟨"no later than 30 days",.le,30,1,"day"⟩], (.both (.fact "be sent no later than 30 days after the hearing is concluded,") (.fact "contain the reasons for denial")), .review, 261039⟩,
  -- Within 30 days after receipt of the notice, the applicant may appeal to Superior Court pursuant to M.G.L. c. 30A, § 14.
  ⟨.permission, "the applicant", (.fact "Within 30 days after receipt of the notice"), .no, "appeal to Superior Court pursuant to M.G.L. c. 30A, § 14", [⟨"Within 30 days",.le,30,1,"day"⟩], (.fact "appeal to Superior Court pursuant to M.G.L. c. 30A, § 14"), .review, 261040⟩,
  -- (c) Appeals of examination results.
  ⟨.statement, "", .yes, .no, "(c) Appeals of examination results.", [], (.fact "(c) Appeals of examination results."), .nonoperative, 261041⟩,
  -- Candidates who receive an unfavorable result on an examination may appeal that result subject to procedures and criteria set by the Commissioner.
  ⟨.permission, "Candidates", (.both (.fact "subject to procedures and criteria set by the Commissioner") (.fact "who receive an unfavorable result on an examination")), .no, "appeal that result", [], (.fact "appeal that result"), .review, 261042⟩,
  -- No further review of examination results shall be permitted.
  ⟨.ban, "further review of examination results", .yes, .no, "be permitted", [], (.fact "be permitted"), .review, 261043⟩,
  -- (2) Disciplinary Actions. (a) In addition to any fines/civil administrative penalties issued pursuant to M.G.L. c. 22, §22 or M.G.L. c. 112, §61 , or M.G.L. c. 146, § 89, a licensee may be reprimanded, placed on probation, suspended, or revoked by the Commissioner or their designee after a hearing is conducted pursuant to M.G.L. c. 30A, or if the public interest requires prior to an adjudicatory hearing, for any of the following reasons: 1.
  ⟨.permission, "Disciplinary Actions. (a) In addition to any fines/civil administrative penalties issued pursuant to M.G.L. c. 22, §22 or M.G.L. c. 112, §61 , or M.G.L. c. 146, § 89, a licensee", (.fact "if the public interest requires prior to an adjudicatory hearing, for any of the following reasons: 1"), .no, "be reprimanded, placed on probation, suspended, or revoked by the Commissioner or their designee after a hearing is conducted pursuant to M.G.L. c. 30A, or", [], (.fact "be reprimanded, placed on probation, suspended, or revoked by the Commissioner or their designee after a hearing is conducted pursuant to M.G.L. c. 30A, or"), .review, 261044⟩,
  -- False or misleading information on the license application or license renewal;
  ⟨.statement, "", .yes, .no, "False or misleading information on the license application or license renewal;", [], (.fact "False or misleading information on the license application or license renewal;"), .nonoperative, 261045⟩,
  -- 2. Any violation of a provision of M.G.L. c. 146, §§ 81 through 89;
  ⟨.statement, "", .yes, .no, "2. Any violation of a provision of M.G.L. c. 146, §§ 81 through 89;", [], (.fact "2. Any violation of a provision of M.G.L. c. 146, §§ 81 through 89;"), .nonoperative, 261046⟩
]
def art14699p1 : Array Rule := #[
  -- 3. Any violation of a provision of 528 CMR;
  ⟨.statement, "", .yes, .no, "3. Any violation of a provision of 528 CMR;", [], (.fact "3. Any violation of a provision of 528 CMR;"), .nonoperative, 261047⟩,
  -- 4. Engaging in conduct which places into question the licensee's competence to practice the profession, such as working in an unsafe manner;
  ⟨.statement, "", .yes, .no, "4. Engaging in conduct which places into question the licensee's competence to practice the profession, such as working in an unsafe manner;", [], (.fact "4. Engaging in conduct which places into question the licensee's competence to practice the profession, such as working in an unsafe manner;"), .nonoperative, 261048⟩,
  -- 5. Engaging in dishonesty, fraud or deceit which is reasonably related to the practice of the profession, such as behavior that demonstrates untrustworthiness;
  ⟨.statement, "", .yes, .no, "5. Engaging in dishonesty, fraud or deceit which is reasonably related to the practice of the profession, such as behavior that demonstrates untrustworthiness;", [], (.fact "5. Engaging in dishonesty, fraud or deceit which is reasonably related to the practice of the profession, such as behavior that demonstrates untrustworthiness;"), .nonoperative, 261049⟩,
  -- 6. Practicing the profession beyond the authorized scope of the license held;
  ⟨.statement, "", .yes, .no, "6. Practicing the profession beyond the authorized scope of the license held;", [], (.fact "6. Practicing the profession beyond the authorized scope of the license held;"), .nonoperative, 261050⟩,
  -- 7. Practicing the profession while the licensee's ability to practice was impaired by alcohol or drugs;
  ⟨.statement, "", .yes, .no, "7. Practicing the profession while the licensee's ability to practice was impaired by alcohol or drugs;", [], (.fact "7. Practicing the profession while the licensee's ability to practice was impaired by alcohol or drugs;"), .nonoperative, 261051⟩,
  -- 8. The licensee has been convicted of a criminal offense which is reasonably related to the practice of the profession;
  ⟨.statement, "", .yes, .no, "8. The licensee has been convicted of a criminal offense which is reasonably related to the practice of the profession;", [], (.fact "8. The licensee has been convicted of a criminal offense which is reasonably related to the practice of the profession;"), .nonoperative, 261052⟩,
  -- 9. The licensee has permitted, aided, or abetted, an unauthorized person in performing activities requiring a license;
  ⟨.statement, "", .yes, .no, "9. The licensee has permitted, aided, or abetted, an unauthorized person in performing activities requiring a license;", [], (.fact "9. The licensee has permitted, aided, or abetted, an unauthorized person in performing activities requiring a license;"), .nonoperative, 261053⟩,
  -- 10. The licensee holds or has held a license, certificate, registration, or authority issued by another governmental authority which has been revoked, cancelled, suspended, not renewed, or otherwise disciplined.
  ⟨.statement, "", .yes, .no, "10. The licensee holds or has held a license, certificate, registration, or authority issued by another governmental authority which has been revoked, cancelled, suspended, not renewed, or otherwise disciplined.", [], (.fact "10. The licensee holds or has held a license, certificate, registration, or authority issued by another governmental authority which has been revoked, cancelled, suspended, not renewed, or otherwise disciplined."), .nonoperative, 261054⟩,
  -- For purposes of this requirement, another government authority can include, but not be limited to, a state or territory of the United States, the District of Columbia, another Massachusetts governmental authority, or a foreign state or nation;
  ⟨.inclusion, "For purposes of this requirement, another government authority can", .yes, .no, "but not be limited to, a state or territory of the United States, the District of Columbia, another Massachusetts governmental authority, or a foreign state or nation", [], (.fact "but not be limited to, a state or territory of the United States, the District of Columbia, another Massachusetts governmental authority, or a foreign state or nation"), .review, 261055⟩,
  -- or 11. Any other ground delineated in M.G.L. c. 112, §61.
  ⟨.statement, "", .yes, .no, "or 11. Any other ground delineated in M.G.L. c. 112, §61.", [], (.fact "or 11. Any other ground delineated in M.G.L. c. 112, §61."), .nonoperative, 261056⟩,
  -- (b) Procedure for suspending a license prior to a hearing in the interest of public safety.
  ⟨.statement, "", .yes, .no, "(b) Procedure for suspending a license prior to a hearing in the interest of public safety.", [], (.fact "(b) Procedure for suspending a license prior to a hearing in the interest of public safety."), .nonoperative, 261057⟩,
  -- 1. Whenever the Commissioner or their designee suspends a license prior to an administrative hearing, he or she shall immediately notify the licensee in writing and provide a hearing date within ten days of said action.
  ⟨.duty, "1. he or she", (.fact "Whenever the Commissioner or their designee suspends a license prior to an administrative hearing"), .no, "immediately notify the licensee in writing and provide a hearing date within ten days of said action", [⟨"within ten days",.le,10,1,"day"⟩], (.fact "immediately notify the licensee in writing and provide a hearing date within ten days of said action"), .review, 261058⟩,
  -- 2. Upon receipt of such notice, the licensee shall immediately return his or her license to the Division pending the outcome of the hearing.
  ⟨.duty, "2. the licensee", (.fact "Upon receipt of such notice"), .no, "immediately return his or her license to the Division pending the outcome of the hearing", [], (.fact "immediately return his or her license to the Division pending the outcome of the hearing"), .review, 261059⟩,
  -- (c) Procedure for disciplining a license.
  ⟨.statement, "", .yes, .no, "(c) Procedure for disciplining a license.", [], (.fact "(c) Procedure for disciplining a license."), .nonoperative, 261060⟩,
  -- 1. Whenever the Commissioner or their designee determines that disciplinary action may be taken against a licensee, he or she may hold a hearing relative to the license.
  ⟨.permission, "1", (.fact "Whenever the Commissioner or their designee determines that disciplinary action"), .no, "be taken against a licensee, he or she may hold a hearing relative to the license", [], (.fact "be taken against a licensee, he or she may hold a hearing relative to the license"), .review, 261061⟩,
  -- 2. Hearings shall be conducted in accordance with M.G.L. c. 30A and, as determined by the Commissioner, 801 CMR 1.01: Formal Rules or 801 CMR 1.02: Informal/Fair Hearing Rules.
  ⟨.duty, "2. Hearings", .yes, .no, "be conducted in accordance with M.G.L. c. 30A and, as determined by the Commissioner, 801 CMR 1.01: Formal Rules or 801 CMR 1.02: Informal/Fair Hearing Rules", [], (.fact "be conducted in accordance with M.G.L. c. 30A and, as determined by the Commissioner, 801 CMR 1.01: Formal Rules or 801 CMR 1.02: Informal/Fair Hearing Rules"), .review, 261062⟩,
  -- 3. If the Licensee is aggrieved by a final decision disciplining a license, the licensee may, within the statutory 30 day deadline, appeal that decision pursuant to M.G.L. c. 30A, §14.
  ⟨.permission, "3. the licensee", (.fact "If the Licensee is aggrieved by a final decision disciplining a license"), .no, "within the statutory 30 day deadline, appeal that decision pursuant to M.G.L. c. 30A, §14", [], (.fact "within the statutory 30 day deadline, appeal that decision pursuant to M.G.L. c. 30A, §14"), .review, 261063⟩
]
def art14699 : Article := ⟨14699,"528 CMR 11.06",(art14699p0 ++ art14699p1)⟩

-- 528 CMR 11.07 https://www.mass.gov/regulations/528-CMR-1100-prerequisites-for-examinations-for-pipefitters-refrigeration-technicians-and-sprinkler-fitters
def art14700p0 : Array Rule := #[
  -- (1) Credentials from outside Massachusetts.
  ⟨.statement, "", .yes, .no, "(1) Credentials from outside Massachusetts.", [], (.fact "(1) Credentials from outside Massachusetts."), .nonoperative, 261064⟩,
  -- (a) Applicants seeking a Massachusetts license who hold a similar license in another state or country may submit to the Bureau a written request petitioning that such license, including experience or education obtained for said license, be considered for approval as being substantially equivalent to the experience and education requirements required in Massachusetts.
  ⟨.permission, "Applicants seeking a Massachusetts license", (.fact "who hold a similar license in another state or country"), .no, "submit to the Bureau a written request petitioning that such license, including experience or education obtained for said license, be considered for approval as being substantially equivalent to the experience and education requirements required in Massachusetts", [], (.fact "submit to the Bureau a written request petitioning that such license, including experience or education obtained for said license, be considered for approval as being substantially equivalent to the experience and education requirements required in Massachusetts"), .review, 261065⟩,
  -- (b) Unless Massachusetts has a reciprocity agreement with the relevant jurisdiction authorizing licensure without examination, all applicants will be required to pass the relevant examination for the license being sought.
  ⟨.procedure, "all applicants", .yes, (.fact "Unless Massachusetts has a reciprocity agreement with the relevant jurisdiction authorizing licensure without examination"), "be required to pass the relevant examination for the license being sought", [], (.fact "be required to pass the relevant examination for the license being sought"), .review, 261066⟩,
  -- (c) The Bureau reserves the right to request additional information regarding qualifications and may choose not to grant or grant only in part a request for education or experience waivers.
  ⟨.permission, "The Bureau reserves the right to request additional information regarding qualifications and", .yes, .no, "choose not to grant or grant only in part a request for education or experience waivers", [], (.fact "choose not to grant or grant only in part a request for education or experience waivers"), .review, 261067⟩,
  -- (d) Absent special Bureau approval, applicants shall not be granted credit for: 1.
  ⟨.ban, "Absent special Bureau approval, applicants", .yes, .no, "be granted credit for: 1", [], (.fact "be granted credit for: 1"), .review, 261068⟩,
  -- Work experience in a jurisdiction that does not require a license;
  ⟨.statement, "", .yes, .no, "Work experience in a jurisdiction that does not require a license;", [], (.fact "Work experience in a jurisdiction that does not require a license;"), .nonoperative, 261069⟩,
  -- or 2. Licenses from a jurisdiction that does not require formal education.
  ⟨.statement, "", .yes, .no, "or 2. Licenses from a jurisdiction that does not require formal education.", [], (.fact "or 2. Licenses from a jurisdiction that does not require formal education."), .nonoperative, 261070⟩,
  -- (2) Massachusetts public secondary vocational technical programs
  ⟨.statement, "", .yes, .no, "(2) Massachusetts public secondary vocational technical programs", [], (.fact "(2) Massachusetts public secondary vocational technical programs"), .nonoperative, 261071⟩,
  -- (a) Applicants shall be granted credit for education and work experience obtained in Bureau approved vocational technical programs meeting the requirements of these regulations.
  ⟨.duty, "Applicants", .yes, .no, "be granted credit for education and work experience obtained in Bureau approved vocational technical programs meeting the requirements of these regulations", [], (.fact "be granted credit for education and work experience obtained in Bureau approved vocational technical programs meeting the requirements of these regulations"), .review, 261072⟩,
  -- (b) Education obtained in a vocational technical program under this section must adhere to the curriculums and other standards approved by the Bureau and the Department of Elementary and Secondary Education.
  ⟨.duty, "Education obtained in a vocational technical program under this section", .yes, .no, "adhere to the curriculums and other standards approved by the Bureau and the Department of Elementary and Secondary Education", [], (.fact "adhere to the curriculums and other standards approved by the Bureau and the Department of Elementary and Secondary Education"), .review, 261073⟩,
  -- (c) Work experience may be obtained by students enrolled in a vocational technical program by the following methods: 1.
  ⟨.permission, "Work experience", .yes, .no, "be obtained by students enrolled in a vocational technical program by the following methods: 1", [], (.fact "be obtained by students enrolled in a vocational technical program by the following methods: 1"), .review, 261074⟩,
  -- In a "shop" or "laboratory" facility at the school where students are under the direct supervision of one or more licensees who meet the educator licensing requirements of the Department of Elementary and Secondary Education;
  ⟨.statement, "", .yes, .no, "In a \"shop\" or \"laboratory\" facility at the school where students are under the direct supervision of one or more licensees who meet the educator licensing requirements of the Department of Elementary and Secondary Education;", [], (.fact "In a \"shop\" or \"laboratory\" facility at the school where students are under the direct supervision of one or more licensees who meet the educator licensing requirements of the Department of Elementary and Secondary Education;"), .nonoperative, 261075⟩,
  -- 2. In a Bureau approved, off-campus construction and/or maintenance project overseen by the school;
  ⟨.statement, "", .yes, .no, "2. In a Bureau approved, off-campus construction and/or maintenance project overseen by the school;", [], (.fact "2. In a Bureau approved, off-campus construction and/or maintenance project overseen by the school;"), .nonoperative, 261076⟩,
  -- or 3. After obtaining an apprentice license, in a school arranged co-op employment relationship with a licensee.
  ⟨.statement, "", .yes, .no, "or 3. After obtaining an apprentice license, in a school arranged co-op employment relationship with a licensee.", [], (.fact "or 3. After obtaining an apprentice license, in a school arranged co-op employment relationship with a licensee."), .nonoperative, 261077⟩,
  -- To engage in this type of employment, students must meet the same apprenticeship and DAS requirements required of apprentice licenses per 528 CMR 11.00.
  ⟨.duty, "To engage in this type of employment, students", .yes, .no, "meet the same apprenticeship and DAS requirements required of apprentice licenses per 528 CMR 11.00", [], (.fact "meet the same apprenticeship and DAS requirements required of apprentice licenses per 528 CMR 11.00"), .review, 261078⟩,
  -- (3) Credit for education and work experience obtained pursuant to another Massachusetts license.
  ⟨.statement, "", .yes, .no, "(3) Credit for education and work experience obtained pursuant to another Massachusetts license.", [], (.fact "(3) Credit for education and work experience obtained pursuant to another Massachusetts license."), .nonoperative, 261079⟩,
  -- At its sole discretion, the Bureau may grant an applicant credit towards a Bureau issued license for education and/or work experienced obtained pursuant to a license issued by another Massachusetts board or agency which the Bureau finds is substantially equivalent to Bureau requirements.
  ⟨.permission, "At its sole discretion, the Bureau", .yes, .no, "grant an applicant credit towards a Bureau issued license for education and/or work experienced obtained pursuant to a license issued by another Massachusetts board or agency which the Bureau finds is substantially equivalent to Bureau requirements", [], (.fact "grant an applicant credit towards a Bureau issued license for education and/or work experienced obtained pursuant to a license issued by another Massachusetts board or agency which the Bureau finds is substantially equivalent to Bureau requirements"), .review, 261080⟩,
  -- (4) Unlicensed practice. Other than work performed under a Vocational Technical School Program as described in these regulations, the Bureau shall not grant any work experience credit to an individual for any period in which they did not hold a valid license issued by the Bureau.
  ⟨.ban, "Unlicensed practice. the Bureau", .yes, (.fact "Other than work performed under a Vocational Technical School Program as described in these regulations"), "grant any work experience credit to an individual for any period in which they did not hold a valid license issued by the Bureau", [], (.fact "grant any work experience credit to an individual for any period in which they did not hold a valid license issued by the Bureau"), .review, 261081⟩,
  -- This section shall not be construed as preventing the Bureau from taking additional disciplinary action against an individual for practicing without a license.
  ⟨.construction, "This section", .yes, .no, "shall not be construed as preventing the Bureau from taking additional disciplinary action against an individual for practicing without a license", [], (.fact "shall not be construed as preventing the Bureau from taking additional disciplinary action against an individual for practicing without a license"), .review, 261082⟩
]
def art14700 : Article := ⟨14700,"528 CMR 11.07",art14700p0⟩

-- Check artificial fact patterns against the actual declarations above.
#eval Bench.checkAll #[art14574, art14575, art14576, art14577, art14578, art14579, art14580, art14581, art14582, art14583, art14584, art14585, art14586, art14587, art14588, art14589, art14590, art14591, art14592, art14593, art14594, art14595, art14596, art14597, art14598, art14599, art14600, art14601, art14602, art14603, art14604, art14605, art14606, art14607, art14608, art14609, art14610, art14611, art14612, art14613, art14614, art14615, art14616, art14617, art14618, art14619, art14620, art14621, art14622, art14623, art14624, art14625, art14626, art14627, art14628, art14629, art14630, art14631, art14632, art14633, art14634, art14635, art14636, art14637, art14638, art14639, art14640, art14641, art14642, art14643, art14644, art14645, art14646, art14647, art14648, art14649, art14650, art14651, art14652, art14653, art14654, art14655, art14656, art14657, art14658, art14659, art14660, art14661, art14662, art14663, art14664, art14665, art14666, art14667, art14668, art14669, art14670, art14671, art14672, art14673, art14674, art14675, art14676, art14677, art14678, art14679, art14680, art14681, art14682, art14683, art14684, art14685, art14686, art14687, art14688, art14689, art14690, art14691, art14692, art14693, art14694, art14695, art14696, art14697, art14698, art14699, art14700]
