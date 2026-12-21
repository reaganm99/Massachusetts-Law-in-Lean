import Bench
open MADepth
namespace MADepth.Library
set_option maxRecDepth 8000
set_option maxHeartbeats 5000000

-- 950 CMR 59.04 https://www.mass.gov/regulations/950-CMR-5900-state-ballot-law-commission-adjudicatory-proceedings
def art17510p0 : Array Rule := #[
  -- (1) Discovery. (a) 1. Requests for Documents.
  ⟨.statement, "", .yes, .no, "(1) Discovery. (a) 1. Requests for Documents.", [], (.fact "(1) Discovery. (a) 1. Requests for Documents."), .nonoperative, 308912⟩,
  -- Any party to an adjudicatory proceeding may request any other party to produce or make available for inspection, copying or photocopying any documents or tangible things, not privileged, not previously supplied, which are in the possession, custody, or control of the party upon whom the request is made, and which are relevant to the subject matter of the proceeding.
  ⟨.permission, "Any party to an adjudicatory proceeding", (.fact "upon whom the request is made, and which are relevant to the subject matter of the proceeding"), .no, "request any other party to produce or make available for inspection, copying or photocopying any documents or tangible things, not privileged, not previously supplied, which are in the possession, custody, or control of the party", [], (.fact "request any other party to produce or make available for inspection, copying or photocopying any documents or tangible things, not privileged, not previously supplied, which are in the possession, custody, or control of the party"), .review, 308913⟩,
  -- 2. Procedure. The request may be served upon the party after commencement of the action and shall set forth the times to be inspected by individual item or category with reasonable particularity.
  ⟨.permission, "2. Procedure. The request", (.fact "upon the party after commencement of the action and shall set forth the times to be inspected by individual item or category with reasonable particularity"), .no, "be served", [], (.fact "be served"), .review, 308914⟩,
  -- Such inspection shall be made at the office of the Commission or such other place as the Commission shall designate.
  ⟨.duty, "Such inspection", .yes, .no, "be made at the office of the Commission or such other place as the Commission shall designate", [], (.fact "be made at the office of the Commission or such other place as the Commission shall designate"), .review, 308915⟩,
  -- The party upon whom the request is served shall respond at least 24 hours before hearing.
  ⟨.duty, "The party", (.fact "upon whom the request is served"), .no, "respond at least 24 hours before hearing", [⟨"at least 24 hours",.ge,24,1,"hour"⟩], (.fact "respond at least 24 hours before hearing"), .draft, 308916⟩,
  -- (b) Depositions. The testimony of any witness may be taken by deposition, upon motion made by a party, upon approval by the Commission or presiding officer.
  ⟨.permission, "Depositions. The testimony of any witness", (.fact "upon motion made by a party, upon approval by the Commission or presiding officer"), .no, "be taken by deposition", [], (.fact "be taken by deposition"), .review, 308917⟩,
  -- 1. Form and Content. A motion requesting a deposition shall state the name and address of the witness to be deposed, the subject matter concerning which the witness is expected to testify, the time and place of taking the deposition, the name and address of the person before whom the deposition is desired, and the reason why such deposition should be taken.
  ⟨.duty, "1. Form and Content. A motion requesting a deposition", .yes, .no, "state the name and address of the witness to be deposed, the subject matter concerning which the witness is expected to testify, the time and place of taking the deposition, the name and address of the person before whom the deposition is desired, and the reason why such deposition should be taken", [], (.fact "state the name and address of the witness to be deposed, the subject matter concerning which the witness is expected to testify, the time and place of taking the deposition, the name and address of the person before whom the deposition is desired, and the reason why such deposition should be taken"), .review, 308918⟩,
  -- 2. Authorization to Take. The Commission or presiding officer shall allow the motion only upon a showing that the parties have agreed to submit the deposition in lieu of testimony by the witness or the witness to be deposed cannot appear before the Commission or presiding officer without substantial hardship, and that testimony being sought is significant, not privileged and not discoverable by an alternative means.
  ⟨.duty, "2. Authorization to Take. The Commission or presiding officer", (.fact "upon a showing that the parties have agreed to submit the deposition in lieu of testimony by the witness or the witness to be deposed cannot appear before the Commission or presiding officer without substantial hardship, and that testimony being sought is significant, not privileged and not discoverable by an alternative means"), .no, "allow the motion only", [], (.fact "allow the motion only"), .review, 308919⟩,
  -- If the motion is allowed, the Commission or presiding officer shall give reasonable notice of the taking of the deposition to all parties.
  ⟨.duty, "the Commission or presiding officer", (.fact "If the motion is allowed"), .no, "give reasonable notice of the taking of the deposition to all parties", [], (.fact "give reasonable notice of the taking of the deposition to all parties"), .draft, 308920⟩,
  -- 3. Officer Before Whom Deposition Is Taken.
  ⟨.statement, "", .yes, .no, "3. Officer Before Whom Deposition Is Taken.", [], (.fact "3. Officer Before Whom Deposition Is Taken."), .nonoperative, 308921⟩,
  -- Depositions shall be taken orally before a person having power to administer oaths.
  ⟨.duty, "Depositions", .yes, .no, "be taken orally before a person having power to administer oaths", [], (.fact "be taken orally before a person having power to administer oaths"), .review, 308922⟩,
  -- 4. Scope and Conduct of Deposition.
  ⟨.statement, "", .yes, .no, "4. Scope and Conduct of Deposition.", [], (.fact "4. Scope and Conduct of Deposition."), .nonoperative, 308923⟩,
  -- Every witness testifying upon deposition shall be duly sworn, and the adverse party(ies) shall have the right to cross-examine. a.
  ⟨.duty, "Every witness testifying", (.fact "upon deposition"), .no, "be duly sworn, and the adverse party(ies) shall have the right to cross-examine. a", [], (.fact "be duly sworn, and the adverse party(ies) shall have the right to cross-examine. a"), .review, 308924⟩,
  -- Objections to questions shall be in short form, stating the ground of objection relied upon. b.
  ⟨.duty, "Objections to questions", (.fact "upon. b"), .no, "be in short form, stating the ground of objection relied", [], (.fact "be in short form, stating the ground of objection relied"), .review, 308925⟩,
  -- The testimony shall be reduced to writing and shall unless waived be signed by the witness, and certified by the officer before whom the deposition is taken. c. After the deposition has been subscribed and certified, it shall be forwarded to the Commission or presiding officer. d.
  ⟨.duty, "The testimony", .yes, (.fact "unless waived be signed by the witness, and certified by the officer before whom the deposition is taken. c. After the deposition has been subscribed and certified, it shall be forwarded to the Commission or presiding officer. d"), "be reduced to writing and shall", [], (.fact "be reduced to writing and shall"), .review, 308926⟩,
  -- Subject to appropriate rulings on objections and the parties’ agreement regarding its use, the deposition shall be received in evidence as if the testimony contained therein had been given by the witness in the proceeding.
  ⟨.duty, "the deposition", (.both (.fact "Subject to appropriate rulings on objections and the parties’ agreement regarding its use") (.fact "if the testimony contained therein had been given by the witness in the proceeding")), .no, "be received in evidence as", [], (.fact "be received in evidence as"), .review, 308927⟩,
  -- 5. Recording by Other than Stenographic Means.
  ⟨.definition, "5. Recording by", .yes, (.fact "Other than Stenographic"), "5. Recording by Other than Stenographic Means.", [], (.fact "5. Recording by Other than Stenographic Means."), .review, 308928⟩,
  -- The Commission or presiding officer may order that the testimony at a deposition be recorded by other than stenographic means, in which event the order shall designate the manner of recording, persevering, and filing the deposition, and may include other provisions to assure that the recorded testimony will be accurate and trustworthy.
  ⟨.permission, "The Commission or presiding officer", .yes, (.fact "other than stenographic means, in which event the order shall designate the manner of recording, persevering, and filing the deposition, and may include other provisions to assure that the recorded testimony will be accurate and trustworthy"), "order that the testimony at a deposition be recorded by", [], (.fact "order that the testimony at a deposition be recorded by"), .review, 308929⟩,
  -- (c) Interrogatories. A party to the adjudicatory proceeding may move for leave to serve written interrogatories upon any other party for the purpose of discovering relevant, not privileged information not previously supplied through voluntary discovery.
  ⟨.permission, "Interrogatories. A party to the adjudicatory proceeding", (.fact "upon any other party for the purpose of discovering relevant, not privileged information not previously supplied through voluntary discovery"), .no, "move for leave to serve written interrogatories", [], (.fact "move for leave to serve written interrogatories"), .review, 308930⟩,
  -- Interrogatories may be served after commencement of the proceeding.
  ⟨.permission, "Interrogatories", .yes, .no, "be served after commencement of the proceeding", [], (.fact "be served after commencement of the proceeding"), .review, 308931⟩,
  -- No party, without approval of the Commission or presiding officer, shall serve more than 30 interrogatories including subsidiary or incidental questions.
  ⟨.ban, "party, without approval of the Commission or presiding officer", .yes, .no, "serve more than 30 interrogatories including subsidiary or incidental questions", [], (.fact "serve more than 30 interrogatories including subsidiary or incidental questions"), .review, 308932⟩,
  -- 1. Answers to Interrogatories. Each interrogatory shall be separately and duly answered under the penalties of perjury unless it is objected to, in which event, the reasons for the objection should be stated in lieu of an answer.
  ⟨.duty, "1. Answers to Interrogatories. Each interrogatory", .yes, (.fact "unless it is objected to, in which event, the reasons for the objection should be stated in lieu of an answer"), "be separately and duly answered under the penalties of perjury", [], (.fact "be separately and duly answered under the penalties of perjury"), .review, 308933⟩,
  -- Such answers shall be filed within such time as the Commission or presiding officer specifies.
  ⟨.duty, "Such answers", .yes, .no, "be filed within such time as the Commission or presiding officer specifies", [], (.fact "be filed within such time as the Commission or presiding officer specifies"), .review, 308934⟩,
  -- Stipulations. In the discretion of the Commission or presiding officer, the parties may, by written stipulation filed with the Commission or presiding officer at any stage of the proceeding, or by oral stipulation made at the hearing, agree upon any pertinent facts in the proceeding.
  ⟨.permission, "Stipulations. In the discretion of the Commission or presiding officer, the parties", (.fact "upon any pertinent facts in the proceeding"), .no, "by written stipulation filed with the Commission or presiding officer at any stage of the proceeding, or by oral stipulation made at the hearing, agree", [], (.fact "by written stipulation filed with the Commission or presiding officer at any stage of the proceeding, or by oral stipulation made at the hearing, agree"), .review, 308935⟩
]
def art17510p1 : Array Rule := #[
  -- In making its finding, the Commission or presiding officer need not be bound by any stipulation which is found to be in contravention of law or erroneous on its face.
  ⟨.statement, "", .yes, .no, "In making its finding, the Commission or presiding officer need not be bound by any stipulation which is found to be in contravention of law or erroneous on its face.", [], (.fact "In making its finding, the Commission or presiding officer need not be bound by any stipulation which is found to be in contravention of law or erroneous on its face."), .nonoperative, 308936⟩,
  -- (d) Objection/Protective Orders. The party upon whom the request for discovery is served may, within 24 hours of service of the request, file with the Commission or presiding officer objections to the request or move for protective order.
  ⟨.permission, "Objection/Protective Orders. The party", (.fact "upon whom the request for discovery is served"), .no, "within 24 hours of service of the request, file with the Commission or presiding officer objections to the request or move for protective order", [⟨"within 24 hours",.le,24,1,"hour"⟩], (.fact "within 24 hours of service of the request, file with the Commission or presiding officer objections to the request or move for protective order"), .review, 308937⟩,
  -- A prompt hearing shall be scheduled upon the motion.
  ⟨.duty, "A prompt hearing", (.fact "upon the motion"), .no, "be scheduled", [], (.fact "be scheduled"), .review, 308938⟩,
  -- Protective orders may be issued to protect a party from annoyance, embarrassment, oppression or undue burden or expense.
  ⟨.permission, "Protective orders", .yes, .no, "be issued to protect a party from annoyance, embarrassment, oppression or undue burden or expense", [], (.fact "be issued to protect a party from annoyance, embarrassment, oppression or undue burden or expense"), .review, 308939⟩,
  -- Orders of the Commission or presiding officer may include limitations on the scope, method, time and place for discovery or provisions for protecting confidential information or documents.
  ⟨.permission, "Orders of the Commission or presiding officer", .yes, .no, "include limitations on the scope, method, time and place for discovery or provisions for protecting confidential information or documents", [], (.fact "include limitations on the scope, method, time and place for discovery or provisions for protecting confidential information or documents"), .review, 308940⟩,
  -- (e) Motion for Order Compelling Discover.
  ⟨.statement, "", .yes, .no, "(e) Motion for Order Compelling Discover.", [], (.fact "(e) Motion for Order Compelling Discover."), .nonoperative, 308941⟩,
  -- Upon reasonable notice to other parties, a party may file with the Commission or presiding officer a motion to compel discovery in the event that a request is not honored, or only partially honored, or interrogatories or questions at depositions are not completed/answered.
  ⟨.permission, "a party", (.both (.fact "Upon reasonable notice to other parties") (.fact "in the event that a request is not honored, or only partially honored, or interrogatories or questions at depositions are not completed/answered")), .no, "file with the Commission or presiding officer a motion to compel discovery", [], (.fact "file with the Commission or presiding officer a motion to compel discovery"), .review, 308942⟩,
  -- (f) List of Signatures. Not later than the third weekday before the date of the hearing contained in the Secretary’s notice, the objector shall file and cause to be delivered to the respondent a list of all signatures on the respondent’s nomination paper or petition which are drawn in question by the objection, showing the page and line where each is located, and the reason why each is alleged to be improper.
  ⟨.duty, "List of Signatures. Not later than the third weekday before the date of the hearing contained in the Secretary’s notice, the objector", (.fact "where each is located, and the reason why each is alleged to be improper"), .no, "file and cause to be delivered to the respondent a list of all signatures on the respondent’s nomination paper or petition which are drawn in question by the objection, showing the page and line", [], (.fact "file and cause to be delivered to the respondent a list of all signatures on the respondent’s nomination paper or petition which are drawn in question by the objection, showing the page and line"), .review, 308943⟩,
  -- In the case of an objection to a nomination for a special primary or election, however, this list must be filed and delivered by the deadline file objections.
  ⟨.duty, "however, this list", (.fact "In the case of an objection to a nomination for a special primary or election"), .no, "be filed and delivered by the deadline file objections", [], (.fact "be filed and delivered by the deadline file objections"), .review, 308944⟩,
  -- (2) Intervention and Participation.
  ⟨.statement, "", .yes, .no, "(2) Intervention and Participation.", [], (.fact "(2) Intervention and Participation."), .nonoperative, 308945⟩,
  -- (a) Initiation. Any person not initially a party, who with good cause wishes to intervene in, or participate in, an adjudicatory proceeding shall file a written request (petition) for leave to intervene or participate in the proceeding.
  ⟨.duty, "Initiation. Any person not initially a party", (.fact "who with good cause wishes to intervene in, or participate in, an adjudicatory proceeding"), .no, "file a written request (petition) for leave to intervene or participate in the proceeding", [], (.fact "file a written request (petition) for leave to intervene or participate in the proceeding"), .review, 308946⟩,
  -- Except as otherwise provided 950 CMR 59.00, the petition shall be subject to 950 CMR 59.03(2): Motions and the Commission or presiding officer shall act pursuant to 950 CMR 59.03(2).
  ⟨.status, "the petition", (.fact "subject to 950 CMR 59.03(2): Motions and the Commission or presiding officer shall act pursuant to 950 CMR 59.03(2)"), (.fact "Except as otherwise provided 950 CMR 59.00"), "shall be", [], (.fact "shall be"), .review, 308947⟩,
  -- (b) Form and Content. The petition shall state the name and address of the person making the petition.
  ⟨.duty, "Form and Content. The petition", .yes, .no, "state the name and address of the person making the petition", [], (.fact "state the name and address of the person making the petition"), .review, 308948⟩,
  -- It shall describe the manner in which the person making the motion is affected by the proceeding.
  ⟨.duty, "It", .yes, .no, "describe the manner in which the person making the motion is affected by the proceeding", [], (.fact "describe the manner in which the person making the motion is affected by the proceeding"), .review, 308949⟩,
  -- It shall state the contention of the person making the petition as to why intervention or participation should be allowed, the relief sought and the statutory or other law in support thereof.
  ⟨.duty, "It", .yes, .no, "state the contention of the person making the petition as to why intervention or participation should be allowed, the relief sought and the statutory or other law in support thereof", [], (.fact "state the contention of the person making the petition as to why intervention or participation should be allowed, the relief sought and the statutory or other law in support thereof"), .review, 308950⟩,
  -- (c) Filing the Petition. Unless an applicable statute requires otherwise, the petition may be filed at any time following the commencement of the adjudicatory proceeding, but in no event, later than the date fixed by the Commission.
  ⟨.permission, "Filing the Petition. the petition", .yes, (.fact "Unless an applicable statute requires otherwise"), "be filed at any time following the commencement of the adjudicatory proceeding, but in no event, later than the date fixed by the Commission", [], (.fact "be filed at any time following the commencement of the adjudicatory proceeding, but in no event, later than the date fixed by the Commission"), .review, 308951⟩,
  -- Petitions filed may be allowed at the discretion of the Commission or the presiding officer, provided that the parties are given notice and opportunity to object.
  ⟨.permission, "Petitions filed", (.fact "provided that the parties are given notice and opportunity to object"), .no, "be allowed at the discretion of the Commission or the presiding officer", [], (.fact "be allowed at the discretion of the Commission or the presiding officer"), .review, 308952⟩,
  -- (d) Rights of Intervenors. Intervenors shall be persons substantially and specifically affected by the proceeding.
  ⟨.duty, "Rights of Intervenors. Intervenors", .yes, .no, "be persons substantially and specifically affected by the proceeding", [], (.fact "be persons substantially and specifically affected by the proceeding"), .review, 308953⟩,
  -- Any person permitted to intervene shall have all the rights of, and be subject to, all limitations imposed upon a party, however, the Commission or presiding officer may exclude repetitive or irrelevant material.
  ⟨.duty, "Any person permitted to intervene", (.fact "subject to, all limitations imposed upon a party, however, the Commission or presiding officer may exclude repetitive or irrelevant material"), .no, "have all the rights of, and be", [], (.fact "have all the rights of, and be"), .review, 308954⟩,
  -- Every petition to intervene shall be treated as a petition in the alternative to participate.
  ⟨.duty, "Every petition to intervene", .yes, .no, "be treated as a petition in the alternative to participate", [], (.fact "be treated as a petition in the alternative to participate"), .review, 308955⟩,
  -- (e) Rights of Participants. Any person substantially and specifically affected by a proceeding shall be permitted to participate.
  ⟨.duty, "Rights of Participants. Any person substantially and specifically affected by a proceeding", .yes, .no, "be permitted to participate", [], (.fact "be permitted to participate"), .review, 308956⟩,
  -- Permission to participate shall be limited to the right to argue orally at the close of hearing and shall include the right to file a brief.
  ⟨.duty, "Permission to participate", .yes, .no, "be limited to the right to argue orally at the close of hearing and shall include the right to file a brief", [], (.both (.fact "be limited to the right to argue orally at the close of hearing") (.fact "include the right to file a brief")), .review, 308957⟩,
  -- Permission to participate, unless otherwise stated, shall not be deemed to constitute an expression that the person allowed to participate is a party in interest who may be aggrieved by any final decision.
  ⟨.construction, "Permission to participate", .yes, (.fact "unless otherwise stated"), "be deemed to constitute an expression that the person allowed to participate is a party in interest who may be aggrieved by any final decision", [], (.fact "be deemed to constitute an expression that the person allowed to participate is a party in interest who may be aggrieved by any final decision"), .review, 308958⟩,
  -- A person who petitioned to intervene and who was allowed only to participate, may participate without waiving his rights to administrative or judicial review of the denial of said motion to intervene.
  ⟨.permission, "A person", (.fact "who petitioned to intervene and who was allowed only to participate"), .no, "participate without waiving his rights to administrative or judicial review of the denial of said motion to intervene", [], (.fact "participate without waiving his rights to administrative or judicial review of the denial of said motion to intervene"), .review, 308959⟩
]
def art17510 : Article := ⟨17510,"950 CMR 59.04",(art17510p0 ++ art17510p1)⟩

-- 950 CMR 59.05 https://www.mass.gov/regulations/950-CMR-5900-state-ballot-law-commission-adjudicatory-proceedings
def art17511p0 : Array Rule := #[
  -- (1) Hearings and Conferences. (a) Pre-hearing Conference.
  ⟨.statement, "", .yes, .no, "(1) Hearings and Conferences. (a) Pre-hearing Conference.", [], (.fact "(1) Hearings and Conferences. (a) Pre-hearing Conference."), .nonoperative, 308960⟩,
  -- 1. The Commission or presiding officer may upon its own initiative or upon the application of any party, call upon the parties to appear for a conference to consider: a. the simplification or clarification of the issues;
  ⟨.permission, "1. The Commission or presiding officer", (.both (.either (.fact "upon its own initiative") (.fact "upon the application of any party")) (.fact "upon the parties to appear for a conference to consider: a. the simplification or clarification of the issues")), .no, "call", [], (.fact "call"), .review, 308961⟩,
  -- b. the possibility of obtaining stipulations, admissions, agreements on documents, understandings on matters already of record, or similar agreement which will avoid unnecessary proof;
  ⟨.procedure, "b. the possibility of obtaining stipulations, admissions, agreements on documents, understandings on matters already of record, or similar agreement", (.fact "which"), .no, "avoid unnecessary proof", [], (.fact "avoid unnecessary proof"), .review, 308962⟩,
  -- c. the limitation of the number of expert witnesses, or avoidance of similar cumulative evidence, if the case is to be heard;
  ⟨.statement, "", .yes, .no, "c. the limitation of the number of expert witnesses, or avoidance of similar cumulative evidence, if the case is to be heard;", [], (.fact "c. the limitation of the number of expert witnesses, or avoidance of similar cumulative evidence, if the case is to be heard;"), .nonoperative, 308963⟩,
  -- d. the possibility of agreement disposing of all or any of the issues in dispute;
  ⟨.statement, "", .yes, .no, "d. the possibility of agreement disposing of all or any of the issues in dispute;", [], (.fact "d. the possibility of agreement disposing of all or any of the issues in dispute;"), .nonoperative, 308964⟩,
  -- and e. such other matters as may aid in the disposition of the adjudicatory proceeding.
  ⟨.permission, "and e. such other matters as", .yes, .no, "aid in the disposition of the adjudicatory proceeding", [], (.fact "aid in the disposition of the adjudicatory proceeding"), .review, 308965⟩,
  -- 2. Those matters agreed upon by the parties shall be electronically recorded in the presence of the parties and/or reduced to writing and shall be signed by the parties, and shall thereafter constitute part of the record.
  ⟨.duty, "2. Those matters agreed", (.fact "upon by the parties"), .no, "be electronically recorded in the presence of the parties and/or reduced to writing and shall be signed by the parties, and shall thereafter constitute part of the record", [], (.fact "be electronically recorded in the presence of the parties and/or reduced to writing and shall be signed by the parties, and shall thereafter constitute part of the record"), .review, 308966⟩,
  -- 3. The scheduling of a pre-hearing conference shall be solely within the discretion of the Commission or presiding officer.
  ⟨.duty, "3. The scheduling of a pre-hearing conference", .yes, .no, "be solely within the discretion of the Commission or presiding officer", [], (.fact "be solely within the discretion of the Commission or presiding officer"), .review, 308967⟩,
  -- (b) Submission Without a Hearing. Any party may elect to waive a hearing and to submit its case upon the record.
  ⟨.permission, "Submission Without a Hearing. Any party", (.fact "upon the record"), .no, "elect to waive a hearing and to submit its case", [], (.fact "elect to waive a hearing and to submit its case"), .review, 308968⟩,
  -- Submission of a case without a hearing does not relieve the parties from the necessity of proving the facts supporting their allegations or defenses.
  ⟨.statement, "", .yes, .no, "Submission of a case without a hearing does not relieve the parties from the necessity of proving the facts supporting their allegations or defenses.", [], (.fact "Submission of a case without a hearing does not relieve the parties from the necessity of proving the facts supporting their allegations or defenses."), .nonoperative, 308969⟩,
  -- (c) Hearings, When and Where Held.
  ⟨.statement, "", .yes, .no, "(c) Hearings, When and Where Held.", [], (.fact "(c) Hearings, When and Where Held."), .nonoperative, 308970⟩,
  -- Hearings will be held at a location designated by the Commission.
  ⟨.procedure, "Hearings", .yes, .no, "be held at a location designated by the Commission", [], (.fact "be held at a location designated by the Commission"), .review, 308971⟩,
  -- Any party may, by motion, request that hearing be held at some place other than that designated, due to disability or infirmity of any party or witness, or where justice and equity would best be served.
  ⟨.permission, "Any party", .yes, (.either (.fact "other than that designated, due to disability or infirmity of any party or witness,") (.fact "where justice and equity would best be served")), "by motion, request that hearing be held at some place", [], (.fact "by motion, request that hearing be held at some place"), .review, 308972⟩,
  -- Upon motion of any party and upon good cause shown, the Commission or presiding officer may in its discretion advance a case for hearing.
  ⟨.permission, "the Commission or presiding officer", (.both (.fact "Upon motion of any party") (.fact "upon good cause shown")), .no, "in its discretion advance a case for hearing", [], (.fact "in its discretion advance a case for hearing"), .draft, 308973⟩,
  -- (d) Conduct of Hearings. 1. General.
  ⟨.statement, "", .yes, .no, "(d) Conduct of Hearings. 1. General.", [], (.fact "(d) Conduct of Hearings. 1. General."), .nonoperative, 308974⟩,
  -- Hearings shall be conducted in a manner consistent with the standards of decorum commonly observed in any court but, at the discretion of the Commission, may be less formal as may be reasonable and appropriate under particular circumstances.
  ⟨.duty, "Hearings", .yes, .no, "be conducted in a manner consistent with the standards of decorum commonly observed in any court but, at the discretion of the Commission, may be less formal as may be reasonable and appropriate under particular circumstances", [], (.fact "be conducted in a manner consistent with the standards of decorum commonly observed in any court but, at the discretion of the Commission, may be less formal as may be reasonable and appropriate under particular circumstances"), .review, 308975⟩,
  -- 2. Decorum. All parties, authorized representatives, witnesses and other persons present at a hearing shall conduct themselves in a manner consistent with the standards of decorum commonly observed in any court.
  ⟨.duty, "2. Decorum. All parties, authorized representatives, witnesses and other persons present at a hearing", .yes, .no, "conduct themselves in a manner consistent with the standards of decorum commonly observed in any court", [], (.fact "conduct themselves in a manner consistent with the standards of decorum commonly observed in any court"), .review, 308976⟩,
  -- Where such decorum is not observed, the Commission or presiding officer may take appropriate action.
  ⟨.permission, "the Commission or presiding officer", (.fact "Where such decorum is not observed"), .no, "take appropriate action", [], (.fact "take appropriate action"), .draft, 308977⟩,
  -- 3. Duties of Presiding Officer. The presiding officer shall conduct the hearing, and, in consultation with Commission members, make all decisions regarding admission or exclusion of evidence or any other procedural matters.
  ⟨.duty, "3. Duties of Presiding Officer. The presiding officer", .yes, .no, "conduct the hearing, and, in consultation with Commission members, make all decisions regarding admission or exclusion of evidence or any other procedural matters", [], (.fact "conduct the hearing, and, in consultation with Commission members, make all decisions regarding admission or exclusion of evidence or any other procedural matters"), .review, 308978⟩,
  -- The majority of the Commission may overrule any decision made by the presiding officer regarding these matters.
  ⟨.permission, "The majority of the Commission", .yes, .no, "overrule any decision made by the presiding officer regarding these matters", [], (.fact "overrule any decision made by the presiding officer regarding these matters"), .draft, 308979⟩,
  -- The presiding officer shall administer an oath or affirmation to all witnesses.
  ⟨.duty, "The presiding officer", .yes, .no, "administer an oath or affirmation to all witnesses", [], (.fact "administer an oath or affirmation to all witnesses"), .review, 308980⟩,
  -- 4. Participation. One or more commissioners may conduct the hearing.
  ⟨.permission, "4. Participation. One or more commissioners", .yes, .no, "conduct the hearing", [], (.fact "conduct the hearing"), .review, 308981⟩,
  -- (e) Order of Proceedings. 1. Opening.
  ⟨.statement, "", .yes, .no, "(e) Order of Proceedings. 1. Opening.", [], (.fact "(e) Order of Proceedings. 1. Opening."), .nonoperative, 308982⟩,
  -- Except as otherwise required by law, it shall be the usual practice that in proceedings initiated by the objection, the objector shall open.
  ⟨.construction, "it", .yes, (.fact "Except as otherwise required by law"), "be the usual practice that in proceedings initiated by the objection, the objector shall open", [], (.fact "be the usual practice that in proceedings initiated by the objection, the objector shall open"), .review, 308983⟩
]
def art17511p1 : Array Rule := #[
  -- In hearings resulting from investigations or Orders to Show Cause, the party or Commission conducting the investigation or the Commission issuing the Order to Show Cause shall open.
  ⟨.duty, "In hearings resulting from investigations or Orders to Show Cause, the party or Commission conducting the investigation or the Commission issuing the Order to Show Cause", .yes, .no, "open", [], (.fact "open"), .review, 308984⟩,
  -- 2. Discretion of Commission/Presiding Officer.
  ⟨.statement, "", .yes, .no, "2. Discretion of Commission/Presiding Officer.", [], (.fact "2. Discretion of Commission/Presiding Officer."), .nonoperative, 308985⟩,
  -- Where evidence is peculiarly within the knowledge of one party, or in cases in which adjudicatory proceedings have been consolidated, or where there are multiple parties, the presiding officer or Commission may direct who shall open and shall designate the order of presentation.
  ⟨.permission, "or in cases in", (.both (.fact "Where evidence is peculiarly within the knowledge of one party") (.both (.fact "where there are multiple parties") (.fact "which adjudicatory proceedings have been consolidated, or the presiding officer or Commission"))), .no, "direct who shall open and shall designate the order of presentation", [], (.fact "direct who shall open and shall designate the order of presentation"), .review, 308986⟩,
  -- (f) Presentation. 1. Rights of Parties.
  ⟨.statement, "", .yes, .no, "(f) Presentation. 1. Rights of Parties.", [], (.fact "(f) Presentation. 1. Rights of Parties."), .nonoperative, 308987⟩,
  -- All Parties shall have the right to present evidence, cross-examine, make objections, bring motions and make oral arguments. a.
  ⟨.duty, "All Parties", .yes, .no, "have the right to present evidence, cross-examine, make objections, bring motions and make oral arguments. a", [], (.fact "have the right to present evidence, cross-examine, make objections, bring motions and make oral arguments. a"), .review, 308988⟩,
  -- Cross-examination shall occur immediately after any witness’ testimony has been received. b.
  ⟨.duty, "Cross-examination", .yes, .no, "occur immediately after any witness’ testimony has been received. b", [], (.fact "occur immediately after any witness’ testimony has been received. b"), .draft, 308989⟩,
  -- Whenever appropriate, the presiding officer or Commission shall permit redirect and recross.
  ⟨.duty, "the presiding officer or Commission", (.fact "Whenever appropriate"), .no, "permit redirect and recross", [], (.fact "permit redirect and recross"), .review, 308990⟩,
  -- 2. First Presentation. The party opening the hearing shall have the right to present his position through evidence and testimony first.
  ⟨.duty, "2. First Presentation. The party opening the hearing", .yes, .no, "have the right to present his position through evidence and testimony first", [], (.fact "have the right to present his position through evidence and testimony first"), .review, 308991⟩,
  -- 3. Second Presentation. The party taking the position contrary to that of the party opening shall have the right to present his position upon completion of the opening party’s case.
  ⟨.duty, "3. Second Presentation. The party taking the position contrary to", (.both (.fact "upon completion of the opening party’s case") (.fact "that of the party opening")), .no, "have the right to present his position", [], (.fact "have the right to present his position"), .review, 308992⟩,
  -- (g) Witnesses and Evidence. 1. Oath.
  ⟨.statement, "", .yes, .no, "(g) Witnesses and Evidence. 1. Oath.", [], (.fact "(g) Witnesses and Evidence. 1. Oath."), .nonoperative, 308993⟩,
  -- A witness’ testimony shall be under oath or affirmation.
  ⟨.duty, "A witness’ testimony", .yes, .no, "be under oath or affirmation", [], (.fact "be under oath or affirmation"), .review, 308994⟩,
  -- 2. Evidence. Unless otherwise provided by any law, the Commission need not observe the rules of evidence observed by courts but shall observe the rules of privilege recognized by law. a.
  ⟨.duty, "2. Evidence. the Commission need not observe the rules of evidence observed by courts but", .yes, (.fact "Unless otherwise provided by any law"), "observe the rules of privilege recognized by law. a", [], (.fact "observe the rules of privilege recognized by law. a"), .review, 308995⟩,
  -- Evidence may be admitted and given probative effect only if it is the kind of evidence on which reasonable persons are accustomed to rely in the conduct of serious affairs. b.
  ⟨.permission, "Evidence", (.fact "only if it is the kind of evidence on which reasonable persons are accustomed to rely in the conduct of serious affairs. b"), .no, "be admitted and given probative effect", [], (.fact "be admitted and given probative effect"), .review, 308996⟩,
  -- Weight to be given evidence presented will be within the discretion of the Commission. c. Based on its experience that in general it is not the kind of evidence on which reasonable persons are accustomed to rely in the conduct of serious affairs, the Commission will not admit into evidence affidavits bearing directly on an ultimate fact in dispute, such as a voter’s affidavit that the voter did or did not actually sign a nomination paper or petition, except upon motion for good cause shown.
  ⟨.procedure, "Weight to be given evidence presented", .yes, (.fact "except upon motion for good cause shown"), "be within the discretion of the Commission. c. Based on its experience that in general it is not the kind of evidence on which reasonable persons are accustomed to rely in the conduct of serious affairs, the Commission will not admit into evidence affidavits bearing directly on an ultimate fact in dispute, such as a voter’s affidavit that the voter did or did not actually sign a nomination paper or petition", [], (.fact "be within the discretion of the Commission. c. Based on its experience that in general it is not the kind of evidence on which reasonable persons are accustomed to rely in the conduct of serious affairs, the Commission will not admit into evidence affidavits bearing directly on an ultimate fact in dispute, such as a voter’s affidavit that the voter did or did not actually sign a nomination paper or petition"), .review, 308997⟩,
  -- 3. Offer of Proof. An offer of proof made in connection with an objection taken to a ruling of the presiding officer rejecting or excluding proffered testimony shall consist of a statement of the substance of the evidence which the party contends would be adduced by such testimony;
  ⟨.construction, "3. Offer of Proof. An offer of proof made in connection with an objection taken to a ruling of the presiding officer rejecting or excluding proffered testimony", .yes, .no, "consist of a statement of the substance of the evidence which the party contends would be adduced by such testimony", [], (.fact "consist of a statement of the substance of the evidence which the party contends would be adduced by such testimony"), .review, 308998⟩,
  -- and if the excluded evidence consists of evidence in documentary or written form or of reference to documents or records, a copy of such evidence shall be marked for identification and shall constitute the offer of proof.
  ⟨.duty, "and a copy of such evidence", (.fact "if the excluded evidence consists of evidence in documentary or written form or of reference to documents or records"), .no, "be marked for identification and shall constitute the offer of proof", [], (.both (.fact "be marked for identification") (.fact "constitute the offer of proof")), .review, 308999⟩,
  -- (h) Evidence Included. All evidence (including any records, investigative reports, documents, and stipulations) which is to be relied upon in making a decision must be offered and made a part of the record.
  ⟨.duty, "Evidence Included. All evidence (including any records, investigative reports, documents, and stipulations)", (.both (.fact "upon in making a decision") (.fact "which is to be relied")), .no, "be offered and made a part of the record", [], (.fact "be offered and made a part of the record"), .review, 309000⟩,
  -- Documentary evidence may be received in evidence in the form of copies or excerpts, or by incorporation by reference.
  ⟨.permission, "Documentary evidence", .yes, .no, "be received in evidence in the form of copies or excerpts, or by incorporation by reference", [], (.fact "be received in evidence in the form of copies or excerpts, or by incorporation by reference"), .review, 309001⟩,
  -- (i) Administrative Notice. The Commission or presiding officer may take notice of any fact which may be judicially noticed by the courts of the Commonwealth or of general technical or scientific facts within the Commission’s or presiding officer’s specialized knowledge only if the parties are notified of the material so noticed and are given an opportunity to contest the facts so noticed.
  ⟨.permission, "Administrative Notice. The Commission or presiding officer", (.fact "only if the parties are notified of the material so noticed and are given an opportunity to contest the facts so noticed"), .no, "take notice of any fact which may be judicially noticed by the courts of the Commonwealth or of general technical or scientific facts within the Commission’s or presiding officer’s specialized knowledge", [], (.fact "take notice of any fact which may be judicially noticed by the courts of the Commonwealth or of general technical or scientific facts within the Commission’s or presiding officer’s specialized knowledge"), .review, 309002⟩,
  -- (j) Signatures. The Commission mayreview and determine genuineness of signatures based on examinations of reliable exemplars provided.
  ⟨.statement, "", .yes, .no, "(j) Signatures. The Commission mayreview and determine genuineness of signatures based on examinations of reliable exemplars provided.", [], (.fact "(j) Signatures. The Commission mayreview and determine genuineness of signatures based on examinations of reliable exemplars provided."), .nonoperative, 309003⟩,
  -- (k) Subpoenas. In conducting adjudicatory proceedings, the Commission or presiding officer may issue, vacate, modify and endorse subpoenas, require the attendance and testimony of witnesses and/or the production of documents or other evidence in accordance with the following provisions: 1.
  ⟨.permission, "Subpoenas. In conducting adjudicatory proceedings, the Commission or presiding officer", .yes, .no, "issue, vacate, modify and endorse subpoenas, require the attendance and testimony of witnesses and/or the production of documents or other evidence in accordance with the following provisions: 1", [], (.fact "issue, vacate, modify and endorse subpoenas, require the attendance and testimony of witnesses and/or the production of documents or other evidence in accordance with the following provisions: 1"), .review, 309004⟩,
  -- Issuance. A party may make written application to the Commission or presiding officer, which may issue the subpoena requested in the name of the Commission. a.
  ⟨.permission, "Issuance. A party", .yes, .no, "make written application to the Commission or presiding officer, which may issue the subpoena requested in the name of the Commission. a", [], (.fact "make written application to the Commission or presiding officer, which may issue the subpoena requested in the name of the Commission. a"), .review, 309005⟩,
  -- However issued, every subpoena shall show on its face the name and address of the requesting party. b.
  ⟨.duty, "However issued, every subpoena", .yes, .no, "show on its face the name and address of the requesting party. b", [], (.fact "show on its face the name and address of the requesting party. b"), .review, 309006⟩,
  -- Notice shall not be required for issuance of a subpoena. c. The Commission may prescribe the form of subpoena but, insofar as practicable, such form shall adhere to the form used in civil cases before the courts.
  ⟨.ban, "Notice", .yes, .no, "be required for issuance of a subpoena. c. The Commission may prescribe the form of subpoena but, insofar as practicable, such form shall adhere to the form used in civil cases before the courts", [], (.fact "be required for issuance of a subpoena. c. The Commission may prescribe the form of subpoena but, insofar as practicable, such form shall adhere to the form used in civil cases before the courts"), .review, 309007⟩
]
def art17511p2 : Array Rule := #[
  -- 2. Motion to Vacate or Modify. Any person to whom a subpoena is directed may, within a reasonable period, file in writing a motion that the subpoena be vacated or modified. a.
  ⟨.permission, "2. Motion to Vacate or Modify. Any person to whom a subpoena is directed", .yes, .no, "within a reasonable period, file in writing a motion that the subpoena be vacated or modified. a", [], (.fact "within a reasonable period, file in writing a motion that the subpoena be vacated or modified. a"), .review, 309008⟩,
  -- The Commission or presiding officer shall give prompt notice to the party who requested issuance of the subpoena. b.
  ⟨.duty, "The Commission or presiding officer", .yes, .no, "give prompt notice to the party who requested issuance of the subpoena. b", [], (.fact "give prompt notice to the party who requested issuance of the subpoena. b"), .draft, 309009⟩,
  -- The Commission or presiding officer may grant such petition in whole, or in part, upon a finding that the testimony, or the evidence, whose production is requested, does not relate with reasonable directness to any matter in question or upon a finding that a subpoena for the attendance of a witness or the production of evidence is unreasonable or oppressive, or has not been issued a reasonable period in advance of the time when the evidence is requested.
  ⟨.permission, "The Commission or presiding officer", (.either (.fact "upon a finding that the testimony, or the evidence, whose production is requested, does not relate with reasonable directness to any matter in question") (.fact "upon a finding that a subpoena for the attendance of a witness or the production of evidence is unreasonable or oppressive, or has not been issued a reasonable period in advance of the time when the evidence is requested")), .no, "grant such petition in whole, or in part", [], (.fact "grant such petition in whole, or in part"), .review, 309010⟩,
  -- 3. Costs. Witnesses summoned by the Commission or presiding officer shall be paid the same fees for attendance and travel as in civil cases before the courts.
  ⟨.duty, "3. Costs. Witnesses summoned by the Commission or presiding officer", .yes, .no, "be paid the same fees for attendance and travel as in civil cases before the courts", [], (.fact "be paid the same fees for attendance and travel as in civil cases before the courts"), .review, 309011⟩,
  -- The requesting party shall pay all costs involved with the subpoena, including fees for attendance to travel.
  ⟨.duty, "The requesting party", .yes, .no, "pay all costs involved with the subpoena, including fees for attendance to travel", [], (.fact "pay all costs involved with the subpoena, including fees for attendance to travel"), .draft, 309012⟩,
  -- (l) Transcript of Proceedings. 1. Recording and Transcripts.
  ⟨.statement, "", .yes, .no, "(l) Transcript of Proceedings. 1. Recording and Transcripts.", [], (.fact "(l) Transcript of Proceedings. 1. Recording and Transcripts."), .nonoperative, 309013⟩,
  -- Testimony and argument at the hearing shall be recorded by stenograph.
  ⟨.duty, "Testimony and argument at the hearing", .yes, .no, "be recorded by stenograph", [], (.fact "be recorded by stenograph"), .review, 309014⟩,
  -- Transcripts of the proceedings shall be supplied to any party, upon request, at its own expense.
  ⟨.duty, "Transcripts of the proceedings", (.fact "upon request, at its own expense"), .no, "be supplied to any party", [], (.fact "be supplied to any party"), .review, 309015⟩,
  -- Any party, upon motion, may order a stenographer to transcribe the proceedings, at his own expense.
  ⟨.permission, "Any party", (.fact "upon motion"), .no, "order a stenographer to transcribe the proceedings, at his own expense", [], (.fact "order a stenographer to transcribe the proceedings, at his own expense"), .review, 309016⟩,
  -- In such event, a stenographic record shall be provided to the Commission or presiding officer at no expense to the Commission, and upon such other terms as the Commission or presiding officer shall order.
  ⟨.duty, "In such event, a stenographic record", (.fact "upon such other terms as the Commission or presiding officer shall order"), .no, "be provided to the Commission or presiding officer at no expense to the Commission, and", [], (.fact "be provided to the Commission or presiding officer at no expense to the Commission, and"), .review, 309017⟩,
  -- 2. Correction of Transcript. Corrections in the official transcript may be made only to make it conform to the evidence presented at the hearing. a.
  ⟨.permission, "2. Correction of Transcript. Corrections in the official transcript", .yes, .no, "be made only to make it conform to the evidence presented at the hearing. a", [], (.fact "be made only to make it conform to the evidence presented at the hearing. a"), .review, 309018⟩,
  -- Transcript corrections, agreed to by opposing parties, may be incorporated into the record, if and when approved by the presiding officer, at any time during the hearing, or after the close of evidence, but not more than ten days or such other time as shall be allowed by the presiding officer from the date of receipt of the transcript. b.
  ⟨.permission, "Transcript corrections, agreed to by opposing parties", (.both (.fact "if") (.fact "when approved by the presiding officer, at any time during the hearing, or after the close of evidence, but not more than ten days or such other time as shall be allowed by the presiding officer from the date of receipt of the transcript. b")), .no, "be incorporated into the record", [⟨"not more than ten days",.le,10,1,"day"⟩], (.fact "be incorporated into the record"), .review, 309019⟩,
  -- The Commission or presiding officer may call for the submission of proposed corrections and may make disposition thereof at appropriate times during the course of the proceeding.
  ⟨.permission, "The Commission or presiding officer", .yes, .no, "call for the submission of proposed corrections and may make disposition thereof at appropriate times during the course of the proceeding", [], (.fact "call for the submission of proposed corrections and may make disposition thereof at appropriate times during the course of the proceeding"), .review, 309020⟩,
  -- (m) Briefs. Any briefs must be filed before the close of the hearing, unless the Commission orders otherwise.
  ⟨.duty, "Briefs. Any briefs", .yes, (.fact "unless the Commission orders otherwise"), "be filed before the close of the hearing", [], (.fact "be filed before the close of the hearing"), .review, 309021⟩,
  -- (n) Settling the Record. 1. Contents of Record.
  ⟨.statement, "", .yes, .no, "(n) Settling the Record. 1. Contents of Record.", [], (.fact "(n) Settling the Record. 1. Contents of Record."), .nonoperative, 309022⟩,
  -- The record of the proceeding may consist of the following items: pleadings, pre-hearing conference memoranda, digital and electronic recordings, orders, briefs, memoranda, answers to interrogatories and depositions, transcripts, exhibits, and other papers or documents which the Commission or presiding officer has specifically designated be made a part of the record.
  ⟨.permission, "The record of the proceeding", .yes, .no, "consist of the following items: pleadings, pre-hearing conference memoranda, digital and electronic recordings, orders, briefs, memoranda, answers to interrogatories and depositions, transcripts, exhibits, and other papers or documents which the Commission or presiding officer has specifically designated be made a part of the record", [], (.fact "consist of the following items: pleadings, pre-hearing conference memoranda, digital and electronic recordings, orders, briefs, memoranda, answers to interrogatories and depositions, transcripts, exhibits, and other papers or documents which the Commission or presiding officer has specifically designated be made a part of the record"), .review, 309023⟩,
  -- The record shall at all reasonable times be available for inspection by the parties.
  ⟨.duty, "The record", .yes, .no, "at all reasonable times be available for inspection by the parties", [], (.fact "at all reasonable times be available for inspection by the parties"), .draft, 309024⟩,
  -- 2. Evidence After Completion. No evidence shall be admitted after completion of a hearing or after a case submitted on the record, unless otherwise ordered by the presiding officer.
  ⟨.duty, "2. Evidence After Completion. No evidence", .yes, (.fact "unless otherwise ordered by the presiding officer"), "be admitted after completion of a hearing or after a case submitted on the record", [], (.fact "be admitted after completion of a hearing or after a case submitted on the record"), .review, 309025⟩,
  -- 3. Weight of Evidence. The weight to be attached to any evidence in the record will rest within the sound discretion of the Commission or presiding officer.
  ⟨.procedure, "3. Weight of Evidence. The weight to be attached to any evidence in the record", .yes, .no, "rest within the sound discretion of the Commission or presiding officer", [], (.fact "rest within the sound discretion of the Commission or presiding officer"), .review, 309026⟩,
  -- The Commission or presiding officer may in any case require either party, with appropriate notice to the other party, to submit additional evidence on any matter relevant to the adjudicatory proceeding.
  ⟨.permission, "The Commission or presiding officer", .yes, .no, "in any case require either party, with appropriate notice to the other party, to submit additional evidence on any matter relevant to the adjudicatory proceeding", [], (.fact "in any case require either party, with appropriate notice to the other party, to submit additional evidence on any matter relevant to the adjudicatory proceeding"), .draft, 309027⟩,
  -- 4. Exceptions. Formal exceptions to ruling on evidence and procedure are unnecessary.
  ⟨.statement, "", .yes, .no, "4. Exceptions. Formal exceptions to ruling on evidence and procedure are unnecessary.", [], (.fact "4. Exceptions. Formal exceptions to ruling on evidence and procedure are unnecessary."), .nonoperative, 309028⟩,
  -- It is sufficient that a party, at the time that ruling is made or sought, makes known its objection to such action and the grounds, therefor, provided that, if a party has no opportunity to object to a ruling at the time it is made or to request a particular ruling at an appropriate time, such party, within one weekday of notification of action taken or refused, shall state his objection and his grounds therefor.
  ⟨.duty, "It is sufficient", (.both (.fact "provided that") (.both (.fact "if a party has no opportunity to object to a ruling at the time it is made or to request a particular ruling at an appropriate time") (.fact "that a party, at the time that ruling is made or sought, makes known its objection to such action and the grounds, therefor, such party, within one weekday of notification of action taken or refused"))), .no, "state his objection and his grounds therefor", [], (.fact "state his objection and his grounds therefor"), .review, 309029⟩
]
def art17511 : Article := ⟨17511,"950 CMR 59.05",(art17511p0 ++ (art17511p1 ++ art17511p2))⟩

-- 950 CMR 59.06 https://www.mass.gov/regulations/950-CMR-5900-state-ballot-law-commission-adjudicatory-proceedings
def art17512p0 : Array Rule := #[
  -- (1) Decisions. Every decision shall contain a statement of the reason therefor, including a determination of every issue of fact or law necessary to the decision.
  ⟨.duty, "Decisions. Every decision", .yes, .no, "contain a statement of the reason therefor, including a determination of every issue of fact or law necessary to the decision", [], (.fact "contain a statement of the reason therefor, including a determination of every issue of fact or law necessary to the decision"), .review, 309030⟩,
  -- Every decision must be signed by at least three Commissioners, each of whom must have either attended all hearings or have read or heard the entire record.
  ⟨.duty, "Every decision", .yes, .no, "be signed by at least three Commissioners, each of whom must have either attended all hearings or have read or heard the entire record", [], (.fact "be signed by at least three Commissioners, each of whom must have either attended all hearings or have read or heard the entire record"), .review, 309031⟩,
  -- (2) The decision of the Commission may:
  ⟨.permission, "The decision of the Commission", .yes, .no, "(2) The decision of the Commission may:", [], (.fact "(2) The decision of the Commission may:"), .review, 309032⟩,
  -- (a) Dismiss the objection, for lack of timeliness, jurisdiction, or standing, failure to state a claim upon which relief can be granted, or any other legal reason;
  ⟨.statement, "", .yes, .no, "(a) Dismiss the objection, for lack of timeliness, jurisdiction, or standing, failure to state a claim upon which relief can be granted, or any other legal reason;", [], (.fact "(a) Dismiss the objection, for lack of timeliness, jurisdiction, or standing, failure to state a claim upon which relief can be granted, or any other legal reason;"), .nonoperative, 309033⟩,
  -- (b) Enter a decision by default against any party for failure to appear, unnecessary delay, or any failure to comply with any provision of 950 CMR 59.00 if that failure affects substantial right;
  ⟨.statement, "", .yes, .no, "(b) Enter a decision by default against any party for failure to appear, unnecessary delay, or any failure to comply with any provision of 950 CMR 59.00 if that failure affects substantial right;", [], (.fact "(b) Enter a decision by default against any party for failure to appear, unnecessary delay, or any failure to comply with any provision of 950 CMR 59.00 if that failure affects substantial right;"), .nonoperative, 309034⟩,
  -- (c) Sustain the objection on the merits, and order the Secretary not to print on the ballot the name of the respondent candidate or the question supported by the respondent petitioners;
  ⟨.statement, "", .yes, .no, "(c) Sustain the objection on the merits, and order the Secretary not to print on the ballot the name of the respondent candidate or the question supported by the respondent petitioners;", [], (.fact "(c) Sustain the objection on the merits, and order the Secretary not to print on the ballot the name of the respondent candidate or the question supported by the respondent petitioners;"), .nonoperative, 309035⟩,
  -- (d) Overrule the objection on the merits;
  ⟨.statement, "", .yes, .no, "(d) Overrule the objection on the merits;", [], (.fact "(d) Overrule the objection on the merits;"), .nonoperative, 309036⟩,
  -- (e) Make informal disposition of the proceeding by stipulation, agreed settlement, or consent order;
  ⟨.statement, "", .yes, .no, "(e) Make informal disposition of the proceeding by stipulation, agreed settlement, or consent order;", [], (.fact "(e) Make informal disposition of the proceeding by stipulation, agreed settlement, or consent order;"), .nonoperative, 309037⟩,
  -- or (f) Grant whatever other relief justice requires and is within the scope of its authority.
  ⟨.statement, "", .yes, .no, "or (f) Grant whatever other relief justice requires and is within the scope of its authority.", [], (.fact "or (f) Grant whatever other relief justice requires and is within the scope of its authority."), .nonoperative, 309038⟩,
  -- (3) Timing of Decisions. The decision must be made not later than 5:00 P.M. of:
  ⟨.duty, "Timing of Decisions. The decision", .yes, .no, "be made not later than 5:00 P.M. of", [], (.fact "be made not later than 5:00 P.M. of"), .review, 309039⟩,
  -- (a) The 21st day after the last day to file objections to nomination papers or certificates of nomination for presidential primaries and regular state primaries and elections, or to state initiative and referendum petitions;
  ⟨.statement, "", .yes, .no, "(a) The 21st day after the last day to file objections to nomination papers or certificates of nomination for presidential primaries and regular state primaries and elections, or to state initiative and referendum petitions;", [], (.fact "(a) The 21st day after the last day to file objections to nomination papers or certificates of nomination for presidential primaries and regular state primaries and elections, or to state initiative and referendum petitions;"), .nonoperative, 309040⟩,
  -- (b) The 14th day after the last day to file objections to nominations made by state primaries, or to supplemental signatures necessary to place a state initiative question on the ballot after rejection by the general court;
  ⟨.statement, "", .yes, .no, "(b) The 14th day after the last day to file objections to nominations made by state primaries, or to supplemental signatures necessary to place a state initiative question on the ballot after rejection by the general court;", [], (.fact "(b) The 14th day after the last day to file objections to nominations made by state primaries, or to supplemental signatures necessary to place a state initiative question on the ballot after rejection by the general court;"), .nonoperative, 309041⟩,
  -- (c) The fourth day after the last day to file objections to nomination papers or certificates of nomination for special state primaries or elections.
  ⟨.statement, "", .yes, .no, "(c) The fourth day after the last day to file objections to nomination papers or certificates of nomination for special state primaries or elections.", [], (.fact "(c) The fourth day after the last day to file objections to nomination papers or certificates of nomination for special state primaries or elections."), .nonoperative, 309042⟩,
  -- (4) Reopening of Hearings. On its own motion or on motion of a party, the Commission may at any time before a final decision is issued request that the hearing be reopened for the purpose of receiving new evidence.
  ⟨.permission, "Reopening of Hearings. On its own motion or on motion of a party, the Commission", .yes, .no, "at any time before a final decision is issued request that the hearing be reopened for the purpose of receiving new evidence", [], (.fact "at any time before a final decision is issued request that the hearing be reopened for the purpose of receiving new evidence"), .review, 309043⟩,
  -- (5) Motion for Reconsideration. A party may file a motion for reconsideration, setting forth specifically the grounds or statutory provision relied upon to sustain the motion, within ten days from the date a copy of the decision is mailed to the parties by the Commission or presiding officer.
  ⟨.permission, "Motion for Reconsideration. A party", (.fact "upon to sustain the motion, within ten days from the date a copy of the decision is mailed to the parties by the Commission or presiding officer"), .no, "file a motion for reconsideration, setting forth specifically the grounds or statutory provision relied", [⟨"within ten days",.le,10,1,"day"⟩], (.fact "file a motion for reconsideration, setting forth specifically the grounds or statutory provision relied"), .review, 309044⟩,
  -- No motion for reconsideration may be filed or acted upon after the statutory deadline for the Commission to render a decision.
  ⟨.ban, "motion for reconsideration", (.fact "upon after the statutory deadline for the Commission to render a decision"), .no, "be filed or acted", [], (.fact "be filed or acted"), .review, 309045⟩,
  -- (6) Further Appeal. After the issuance of a final decision, any party who has the right to seek judicial review of the decision may file for judicial review in accordance with M.G.L. c. 55B, § 4.
  ⟨.permission, "Further Appeal. After the issuance of a final decision, any party", (.fact "who has the right to seek judicial review of the decision"), .no, "file for judicial review in accordance with M.G.L. c. 55B, § 4", [], (.fact "file for judicial review in accordance with M.G.L. c. 55B, § 4"), .review, 309046⟩,
  -- (7) Withdrawal of Exhibits. After a decision has become final and all appeal periods have lapsed the Commission or presiding officer may in its discretion, upon motion, permit the withdrawal of original exhibits or any part thereof by the party or person entitled thereto.
  ⟨.permission, "Withdrawal of Exhibits. After a decision has become final and all appeal periods have lapsed the Commission or presiding officer", (.fact "upon motion, permit the withdrawal of original exhibits or any part thereof by the party or person entitled thereto"), .no, "in its discretion", [], (.fact "in its discretion"), .review, 309047⟩
]
def art17512 : Article := ⟨17512,"950 CMR 59.06",art17512p0⟩

-- 950 CMR 59.07 https://www.mass.gov/regulations/950-CMR-5900-state-ballot-law-commission-adjudicatory-proceedings
def art17513p0 : Array Rule := #[
  -- (1) Preamble. Adjudicatory rules of practice and procedure of the State Ballot Law Commission are applicable to all proceedings held under M.G.L. c. 55B and 950 CMR 59.00.
  ⟨.scope, "Preamble. Adjudicatory rules of practice and procedure of the State Ballot Law Commission", .yes, .no, "to all proceedings held under M.G.L. c. 55B and 950 CMR 59.00", [], (.fact "to all proceedings held under M.G.L. c. 55B and 950 CMR 59.00"), .review, 309048⟩,
  -- (2) Amendment. 950 CMR 59.00 may be amended at any time, but unless provided otherwise, the amendment shall not affect any pending proceeding.
  ⟨.permission, "Amendment. 950 CMR 59.00", .yes, (.fact "unless provided otherwise, the amendment shall not affect any pending proceeding"), "be amended at any time, but", [], (.fact "be amended at any time, but"), .review, 309049⟩,
  -- (a) Any interested person may petition the Commission requesting the adoption, amendment, or repeal of any regulation, under M.G.L. c. 30A, § 4.
  ⟨.permission, "Any interested person", .yes, .no, "petition the Commission requesting the adoption, amendment, or repeal of any regulation, under M.G.L. c. 30A, § 4", [], (.fact "petition the Commission requesting the adoption, amendment, or repeal of any regulation, under M.G.L. c. 30A, § 4"), .review, 309050⟩,
  -- (b) This petition shall be filed with the Secretary and shall be considered by the Commission at its next meeting.
  ⟨.duty, "This petition", .yes, .no, "be filed with the Secretary and shall be considered by the Commission at its next meeting", [], (.both (.fact "be filed with the Secretary") (.fact "be considered by the Commission at its next meeting")), .review, 309051⟩,
  -- (c) All amendments shall be effective as of the date of publication thereof unless otherwise specifically provided.
  ⟨.construction, "All amendments", .yes, (.fact "unless otherwise specifically provided"), "be effective as of the date of publication thereof", [], (.fact "be effective as of the date of publication thereof"), .review, 309052⟩,
  -- (3) Ex-parte Communications. No party or other person directly or indirectly involved in an adjudicatory proceeding shall submit to the presiding officer or a Commissioner involved in the decision-making process, any evidence, argument, analysis or advice, whether written or oral, regarding any matter at issue in a adjudicatory proceeding, unless such submission is part of the record or made in the presence of all Parties.
  ⟨.duty, "Ex-parte Communications. No party or other person directly or indirectly involved in an adjudicatory proceeding", .yes, (.fact "unless such submission is part of the record or made in the presence of all Parties"), "submit to the presiding officer or a Commissioner involved in the decision-making process, any evidence, argument, analysis or advice, whether written or oral, regarding any matter at issue in a adjudicatory proceeding", [], (.fact "submit to the presiding officer or a Commissioner involved in the decision-making process, any evidence, argument, analysis or advice, whether written or oral, regarding any matter at issue in a adjudicatory proceeding"), .review, 309053⟩,
  -- 950 CMR 59.07(3) does not apply to consultation among Commission members concerning the Commission’s internal administrative functions or procedures.
  ⟨.exceptionRule, "950 CMR 59.07(3)", .yes, .no, "consultation among Commission members concerning the Commission’s internal administrative functions or procedures", [], (.fact "consultation among Commission members concerning the Commission’s internal administrative functions or procedures"), .review, 309054⟩,
  -- (4) Records. The Secretary shall keep records of all decisions.
  ⟨.duty, "Records. The Secretary", .yes, .no, "keep records of all decisions", [], (.fact "keep records of all decisions"), .review, 309055⟩,
  -- (a) All records of the Commission shall be open to the public.
  ⟨.duty, "All records of the Commission", .yes, .no, "be open to the public", [], (.fact "be open to the public"), .review, 309056⟩,
  -- (b) For this purpose, “records” does not include material excluded from the definition of “public records” under M.G.L. c. 4, § 7(26).
  ⟨.exclusion, "For this purpose, “records”", .yes, .no, "material excluded from the definition of “public records” under M.G.L. c. 4, § 7(26)", [], (.fact "material excluded from the definition of “public records” under M.G.L. c. 4, § 7(26)"), .review, 309057⟩,
  -- (5) Notice. Except in an emergency, notice of all meetings of the Commission, including hearings, shall be given to the public, as required by M.G.L. c. 30A, § 20.
  ⟨.duty, "Notice. notice of all meetings of the Commission, including hearings", .yes, (.fact "Except in an emergency"), "be given to the public, as required by M.G.L. c. 30A, § 20", [], (.fact "be given to the public, as required by M.G.L. c. 30A, § 20"), .review, 309058⟩,
  -- The notice shall contain the date, time, and place of the meeting and, if possible, an outline of its agenda.
  ⟨.duty, "The notice", (.fact "if possible, an outline of its agenda"), .no, "contain the date, time, and place of the meeting and", [], (.fact "contain the date, time, and place of the meeting and"), .review, 309059⟩,
  -- (6) Open Meetings. All meetings of the Commission, including hearings, shall be open to the public, except that any deliberation regarding a decision in adjudicatory proceeding shall not be required to be open to the public.
  ⟨.duty, "Open Meetings. All meetings of the Commission, including hearings", .yes, (.fact "except that any deliberation regarding a decision in adjudicatory proceeding shall not be required to be open to the public"), "be open to the public", [], (.fact "be open to the public"), .review, 309060⟩,
  -- REGULATORY AUTHORITY 950 CMR 59.00: M.G.L. c. 55B, § 4
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 59.00: M.G.L. c. 55B, § 4", [], (.fact "REGULATORY AUTHORITY 950 CMR 59.00: M.G.L. c. 55B, § 4"), .nonoperative, 309061⟩
]
def art17513 : Article := ⟨17513,"950 CMR 59.07",art17513p0⟩

-- 950 CMR 60.01 https://www.mass.gov/regulations/950-CMR-6000-voting-equipment-loan-fund
def art17514p0 : Array Rule := #[
  -- 950 CMR 60.00 sets forth the procedures for implementing the Voting Equipment Loan Fund Program under the direction of the Secretary of the Commonwealth, subject to and in accordance with M.G.L. c. 9, § 30.
  ⟨.purpose, "950 CMR 60.00", (.fact "subject to and in accordance with M.G.L. c. 9, § 30"), .no, "the procedures for implementing the Voting Equipment Loan Fund Program under the direction of the Secretary of the Commonwealth", [], (.fact "the procedures for implementing the Voting Equipment Loan Fund Program under the direction of the Secretary of the Commonwealth"), .review, 309062⟩
]
def art17514 : Article := ⟨17514,"950 CMR 60.01",art17514p0⟩

-- 950 CMR 60.02 https://www.mass.gov/regulations/950-CMR-6000-voting-equipment-loan-fund
def art17515p0 : Array Rule := #[
  -- The Voting Equipment Loan Fund Program provides loans to municipalities to replace 235 votomatic punch card voting systems and datavote punch card voting systems.
  ⟨.statement, "", .yes, .no, "The Voting Equipment Loan Fund Program provides loans to municipalities to replace 235 votomatic punch card voting systems and datavote punch card voting systems.", [], (.fact "The Voting Equipment Loan Fund Program provides loans to municipalities to replace 235 votomatic punch card voting systems and datavote punch card voting systems."), .nonoperative, 309063⟩,
  -- The Secretary will approve loans to those municipalities that meet loan fund criteria and can accomplishthe scope ofthe work in a timely manner.
  ⟨.procedure, "The Secretary", .yes, .no, "approve loans to those municipalities that meet loan fund criteria and can accomplishthe scope ofthe work in a timely manner", [], (.fact "approve loans to those municipalities that meet loan fund criteria and can accomplishthe scope ofthe work in a timely manner"), .review, 309064⟩,
  -- The Secretary may issue as deemed necessary and appropriate, administrative procedures, policies and guidance documents required to effectivelycarryout950CMR 60.00.
  ⟨.permission, "The Secretary", .yes, .no, "issue as deemed necessary and appropriate, administrative procedures, policies and guidance documents required to effectivelycarryout950CMR 60.00", [], (.fact "issue as deemed necessary and appropriate, administrative procedures, policies and guidance documents required to effectivelycarryout950CMR 60.00"), .review, 309065⟩,
  -- Nothing contained herein is intended to discourage or prohibit municipalities from using their own funds for similar purposes.
  ⟨.statement, "", .yes, .no, "Nothing contained herein is intended to discourage or prohibit municipalities from using their own funds for similar purposes.", [], (.fact "Nothing contained herein is intended to discourage or prohibit municipalities from using their own funds for similar purposes."), .nonoperative, 309066⟩
]
def art17515 : Article := ⟨17515,"950 CMR 60.02",art17515p0⟩

-- 950 CMR 60.03 https://www.mass.gov/regulations/950-CMR-6000-voting-equipment-loan-fund
def art17516p0 : Array Rule := #[
  -- For the purpose of 950 CMR 60.00 et seq. the following words shall, unless the context otherwise indicates, have the following meanings: Data vote punch card voting system means a systemofvotingwhere candidates names are printed on a punch card.
  ⟨.duty, "For the purpose of 950 CMR 60.00 et seq. the following words", .yes, (.fact "unless the context otherwise indicates"), "have the following meanings: Data vote punch card voting system means a systemofvotingwhere candidates names are printed on a punch card", [], (.fact "have the following meanings: Data vote punch card voting system means a systemofvotingwhere candidates names are printed on a punch card"), .review, 309067⟩,
  -- Eligible municipalities means amunicipalitywhichhas replaced punch card voting systems and datavote punch card systems on or after January 1, 1995.
  ⟨.definition, "Eligible municipalities", .yes, .no, "amunicipalitywhichhas replaced punch card voting systems and datavote punch card systems on or after January 1, 1995", [], (.fact "amunicipalitywhichhas replaced punch card voting systems and datavote punch card systems on or after January 1, 1995"), .review, 309068⟩,
  -- Punch card voting system means a system of voting utilizing a 235 voting position punch card.
  ⟨.definition, "Punch card voting system", .yes, .no, "a system of voting utilizing a 235 voting position punch card", [], (.fact "a system of voting utilizing a 235 voting position punch card"), .draft, 309069⟩,
  -- Reasonable rate of interest means a reasonable rate of interest as determined by the Secretary of Administration and Finance.
  ⟨.definition, "Reasonable rate of interest", .yes, .no, "a reasonable rate of interest as determined by the Secretary of Administration and Finance", [], (.fact "a reasonable rate of interest as determined by the Secretary of Administration and Finance"), .review, 309070⟩,
  -- Secretary means the Secretary of the Commonwealth.
  ⟨.definition, "Secretary", .yes, .no, "the Secretary of the Commonwealth", [], (.fact "the Secretary of the Commonwealth"), .draft, 309071⟩,
  -- Timely means voting equipment which has been approved by the Secretary at least 180 days before a state or municipal election.
  ⟨.definition, "Timely", .yes, .no, "voting equipment which has been approved by the Secretary at least 180 days before a state or municipal election", [⟨"at least 180 days",.ge,180,1,"day"⟩], (.fact "voting equipment which has been approved by the Secretary at least 180 days before a state or municipal election"), .review, 309072⟩
]
def art17516 : Article := ⟨17516,"950 CMR 60.03",art17516p0⟩

-- 950 CMR 60.04 https://www.mass.gov/regulations/950-CMR-6000-voting-equipment-loan-fund
def art17517p0 : Array Rule := #[
  -- The Secretary of the Commonwealth shall provide, subject to appropriation, a loan to eligible municipalities to replace voting equipment, provided that such loans shall be repaid, together with a reasonable rate of interest, not later than ten years after the loan is made, and further, that said method of repayment shall be through a deduction on a recipient municipality’s cherry sheet.
  ⟨.duty, "The Secretary of the Commonwealth", (.fact "subject to appropriation, a loan to eligible municipalities to replace voting equipment, provided that such loans shall be repaid, together with a reasonable rate of interest, not later than ten years after the loan is made, and further, that said method of repayment shall be through a deduction on a recipient municipality’s cherry sheet"), .no, "provide", [⟨"not later than ten years",.le,10,1,"year"⟩], (.fact "provide"), .review, 309073⟩,
  -- Loan repayments shall begin in the second quarter of the fiscal year in which the loan is made, or if the loan is made in the third or fourth quarter of a fiscal year, the second quarter of the next fiscal year.
  ⟨.duty, "Loan repayments", (.fact "if the loan is made in the third or fourth quarter of a fiscal year, the second quarter of the next fiscal year"), .no, "begin in the second quarter of the fiscal year in which the loan is made, or", [], (.fact "begin in the second quarter of the fiscal year in which the loan is made, or"), .review, 309074⟩
]
def art17517 : Article := ⟨17517,"950 CMR 60.04",art17517p0⟩

-- 950 CMR 60.05 https://www.mass.gov/regulations/950-CMR-6000-voting-equipment-loan-fund
def art17518p0 : Array Rule := #[
  -- Eligible municipalities must submit a complete loan application to the Secretary.
  ⟨.duty, "Eligible municipalities", .yes, .no, "submit a complete loan application to the Secretary", [], (.fact "submit a complete loan application to the Secretary"), .draft, 309075⟩,
  -- The loan application shall specify the type of voting equipment that shall be purchased,thetotal cost of the voting equipment, the amount of the loan requested, the proposed amortization period, dollar costs to be repaid over that period, the total dollar amount to be repaid each year, and such other information as the Secretary may require.
  ⟨.duty, "The loan application", .yes, .no, "specify the type of voting equipment that shall be purchased,thetotal cost of the voting equipment, the amount of the loan requested, the proposed amortization period, dollar costs to be repaid over that period, the total dollar amount to be repaid each year, and such other information as the Secretary may require", [], (.fact "specify the type of voting equipment that shall be purchased,thetotal cost of the voting equipment, the amount of the loan requested, the proposed amortization period, dollar costs to be repaid over that period, the total dollar amount to be repaid each year, and such other information as the Secretary may require"), .review, 309076⟩,
  -- The application must bedulyauthorizedandexecuted by the appropriate municipal official(s).
  ⟨.duty, "The application", .yes, .no, "bedulyauthorizedandexecuted by the appropriate municipal official(s)", [], (.fact "bedulyauthorizedandexecuted by the appropriate municipal official(s)"), .review, 309077⟩
]
def art17518 : Article := ⟨17518,"950 CMR 60.05",art17518p0⟩

-- 950 CMR 60.06 https://www.mass.gov/regulations/950-CMR-6000-voting-equipment-loan-fund
def art17519p0 : Array Rule := #[
  -- The Secretary shall review the application to determine the adequacy, accuracy and completeness ofthe informationcontained therein.
  ⟨.duty, "The Secretary", .yes, .no, "review the application to determine the adequacy, accuracy and completeness ofthe informationcontained therein", [], (.fact "review the application to determine the adequacy, accuracy and completeness ofthe informationcontained therein"), .review, 309078⟩,
  -- Prior to taking final action on the application, the Secretary may request that the applicant provide additional information or attend a meeting or meetings with the Secretary to discuss the application.
  ⟨.permission, "Prior to taking final action on the application, the Secretary", .yes, .no, "request that the applicant provide additional information or attend a meeting or meetings with the Secretary to discuss the application", [], (.fact "request that the applicant provide additional information or attend a meeting or meetings with the Secretary to discuss the application"), .review, 309079⟩,
  -- The Secretary shall, subject to appropriation, approve loans in the order received, in such amount as he, in his discretion, deems appropriate.
  ⟨.duty, "The Secretary", (.fact "subject to appropriation"), .no, "approve loans in the order received, in such amount as he, in his discretion, deems appropriate", [], (.fact "approve loans in the order received, in such amount as he, in his discretion, deems appropriate"), .review, 309080⟩
]
def art17519 : Article := ⟨17519,"950 CMR 60.06",art17519p0⟩

-- 950 CMR 60.07 https://www.mass.gov/regulations/950-CMR-6000-voting-equipment-loan-fund
def art17520p0 : Array Rule := #[
  -- If the Secretary determines that a municipality is eligible for a loan, has complied with all requirements contained herein, and that there are available funds appropriated inthe VotingEquipment Loan Fund, he shall notify the municipality.
  ⟨.duty, "has complied with all requirements contained herein, and", (.both (.fact "If the Secretary determines that a municipality is eligible for a loan") (.fact "that there are available funds appropriated inthe VotingEquipment Loan Fund, he")), .no, "notify the municipality", [], (.fact "notify the municipality"), .review, 309081⟩
]
def art17520 : Article := ⟨17520,"950 CMR 60.07",art17520p0⟩

-- 950 CMR 60.08 https://www.mass.gov/regulations/950-CMR-6000-voting-equipment-loan-fund
def art17521p0 : Array Rule := #[
  -- Prior to receiving the funds, the municipality must execute a Commonwealth of Massachusetts Standard Terms and Conditions in conjunction with a Loan Agreement.
  ⟨.duty, "Prior to receiving the funds, the municipality", .yes, .no, "execute a Commonwealth of Massachusetts Standard Terms and Conditions in conjunction with a Loan Agreement", [], (.fact "execute a Commonwealth of Massachusetts Standard Terms and Conditions in conjunction with a Loan Agreement"), .review, 309082⟩,
  -- The Contract must be accompanied by an opinion of municipal legal counsel that the obligation is duly authorized, legal, valid, binding and enforceable.
  ⟨.duty, "The Contract", .yes, .no, "be accompanied by an opinion of municipal legal counsel that the obligation is duly authorized, legal, valid, binding and enforceable", [], (.fact "be accompanied by an opinion of municipal legal counsel that the obligation is duly authorized, legal, valid, binding and enforceable"), .review, 309083⟩,
  -- REGULATORY AUTHORITY 950 CMR 60.00: M.G.L. c. 9, § 30.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 60.00: M.G.L. c. 9, § 30.", [], (.fact "REGULATORY AUTHORITY 950 CMR 60.00: M.G.L. c. 9, § 30."), .nonoperative, 309084⟩
]
def art17521 : Article := ⟨17521,"950 CMR 60.08",art17521p0⟩

-- 950 CMR 62.01 https://www.mass.gov/regulations/950-CMR-6200-trademark-administration-general-provisions-and-definitions
def art17522p0 : Array Rule := #[
  -- (1) 950 CMR 62.00 describes the practices and procedures of the Secretary of the Common­ wealth relative to M.G.L. c.110H, Registration and Protection of Trademarks.
  ⟨.purpose, "950 CMR 62.00", .yes, .no, "the practices and procedures of the Secretary of the Common­ wealth relative to M.G.L. c.110H, Registration and Protection of Trademarks", [], (.fact "the practices and procedures of the Secretary of the Common­ wealth relative to M.G.L. c.110H, Registration and Protection of Trademarks"), .review, 309085⟩,
  -- (2) The Trademark Section, which is under the supervision of the Director of the Corporations Division, administers the provisions of the M.G.L. c. 110H pertaining to trademarks and service marks.
  ⟨.statement, "", .yes, .no, "(2) The Trademark Section, which is under the supervision of the Director of the Corporations Division, administers the provisions of the M.G.L. c. 110H pertaining to trademarks and service marks.", [], (.fact "(2) The Trademark Section, which is under the supervision of the Director of the Corporations Division, administers the provisions of the M.G.L. c. 110H pertaining to trademarks and service marks."), .nonoperative, 309086⟩,
  -- The Director is empowered to hear, examine and investigate matters subject to M.G.L. c. 110H and may, subject to the approval of the Secretary, make, amend and rescind such rules, forms and orders contemplated thereby and, without limiting the generality of the foregoing, issue written interpretations thereof.
  ⟨.permission, "The Director is empowered to hear, examine and investigate matters", (.both (.fact "subject to M.G.L. c. 110H and") (.fact "subject to the approval of the Secretary")), .no, "make, amend and rescind such rules, forms and orders contemplated thereby and, without limiting the generality of the foregoing, issue written interpretations thereof", [], (.fact "make, amend and rescind such rules, forms and orders contemplated thereby and, without limiting the generality of the foregoing, issue written interpretations thereof"), .review, 309087⟩,
  -- (3) The Director may authorize exceptions to 950 CMR 62.00 with respect to any specific requirement provided that such exceptions to 950 CMR 62.00 are in conformity with the provisions of the Massachusetts General Laws.
  ⟨.permission, "The Director", (.fact "provided that such exceptions to 950 CMR 62.00 are in conformity with the provisions of the Massachusetts General Laws"), .no, "authorize exceptions to 950 CMR 62.00 with respect to any specific requirement", [], (.fact "authorize exceptions to 950 CMR 62.00 with respect to any specific requirement"), .review, 309088⟩
]
def art17522 : Article := ⟨17522,"950 CMR 62.01",art17522p0⟩

-- 950 CMR 62.02 https://www.mass.gov/regulations/950-CMR-6200-trademark-administration-general-provisions-and-definitions
def art17523p0 : Array Rule := #[
  -- For the purposes of 950 CMR 62.00, unless the context otherwise requires, the following terms shall have the meanings indicated: Applicant means a person filing an application for registration of a mark under M.G.L. c. 110H and the legal representatives, successors or assigns of that person.
  ⟨.duty, "For the purposes of 950 CMR 62.00, the following terms", .yes, (.fact "unless the context otherwise requires"), "have the meanings indicated: Applicant means a person filing an application for registration of a mark under M.G.L. c. 110H and the legal representatives, successors or assigns of that person", [], (.fact "have the meanings indicated: Applicant means a person filing an application for registration of a mark under M.G.L. c. 110H and the legal representatives, successors or assigns of that person"), .review, 309089⟩,
  -- Business Entity means a corporation, limited partnership, general partnership, limited liability company, joint venture, joint stock company, business trust or unincorporated association.
  ⟨.definition, "Business Entity", .yes, .no, "a corporation, limited partnership, general partnership, limited liability company, joint venture, joint stock company, business trust or unincorporated association", [], (.fact "a corporation, limited partnership, general partnership, limited liability company, joint venture, joint stock company, business trust or unincorporated association"), .review, 309090⟩,
  -- Director means the Director of the Corporations Division.
  ⟨.definition, "Director", .yes, .no, "the Director of the Corporations Division", [], (.fact "the Director of the Corporations Division"), .draft, 309091⟩,
  -- Division means the Corporations Division in the Office of the Secretary of the Commonwealth.
  ⟨.definition, "Division", .yes, .no, "the Corporations Division in the Office of the Secretary of the Commonwealth", [], (.fact "the Corporations Division in the Office of the Secretary of the Commonwealth"), .draft, 309092⟩,
  -- Division’s Website means the Secretary of the Commonwealth’s website at www.sec.state.ma.us/cor.
  ⟨.definition, "Division’s Website", .yes, .no, "the Secretary of the Commonwealth’s website at www.sec.state.ma.us/cor", [], (.fact "the Secretary of the Commonwealth’s website at www.sec.state.ma.us/cor"), .draft, 309093⟩,
  -- Document means the application to register a mark, a registrant name or address amendment, an assignment or renewal.
  ⟨.definition, "Document", .yes, .no, "the application to register a mark, a registrant name or address amendment, an assignment or renewal", [], (.fact "the application to register a mark, a registrant name or address amendment, an assignment or renewal"), .review, 309094⟩,
  -- Mark means a trademark or service mark entitled to registration under M.G.L. c. 110H whether registered or not.
  ⟨.definition, "Mark", .yes, .no, "a trademark or service mark entitled to registration under M.G.L. c. 110H whether registered or not", [], (.fact "a trademark or service mark entitled to registration under M.G.L. c. 110H whether registered or not"), .review, 309095⟩,
  -- Person means a juristic person as well as a natural person and includes a firm, partnership, corporation, union, association or other organization capable of suing and being sued in a court of law.
  ⟨.definition, "Person", .yes, .no, "a juristic person as well as a natural person and includes a firm, partnership, corporation, union, association or other organization capable of suing and being sued in a court of law", [], (.fact "a juristic person as well as a natural person and includes a firm, partnership, corporation, union, association or other organization capable of suing and being sued in a court of law"), .review, 309096⟩,
  -- Registrant means a person to whom the registration of a mark is issued and the legal representatives, successors or assigns of that person.
  ⟨.definition, "Registrant", .yes, .no, "a person to whom the registration of a mark is issued and the legal representatives, successors or assigns of that person", [], (.fact "a person to whom the registration of a mark is issued and the legal representatives, successors or assigns of that person"), .review, 309097⟩,
  -- Refusal to File means the determination by the Trademark Section that a mark may not be registered under the relevant provisions of law or regulation.
  ⟨.definition, "Refusal to File", .yes, .no, "the determination by the Trademark Section that a mark may not be registered under the relevant provisions of law or regulation", [], (.fact "the determination by the Trademark Section that a mark may not be registered under the relevant provisions of law or regulation"), .review, 309098⟩,
  -- Service Mark means a word, name, symbol or device or any combination thereof used by a person, to identify and distinguish the services of one person, including a unique service, from the services of others, and to indicate the source of the services, even if that source is unknown.
  ⟨.definition, "Service Mark", (.fact "if that source is unknown"), .no, "a word, name, symbol or device or any combination thereof used by a person, to identify and distinguish the services of one person, including a unique service, from the services of others, and to indicate the source of the services, even", [], (.fact "a word, name, symbol or device or any combination thereof used by a person, to identify and distinguish the services of one person, including a unique service, from the services of others, and to indicate the source of the services, even"), .review, 309099⟩,
  -- Title, character names used by a person and other distinctive features of radio or television programs may be registered as service marks notwithstanding that they, or the programs, may advertise goods of the sponsor.
  ⟨.permission, "Title, character names used by a person and other distinctive features of radio or television programs", (.fact "notwithstanding that they, or the programs, may advertise goods of the sponsor"), .no, "be registered as service marks", [], (.fact "be registered as service marks"), .review, 309100⟩,
  -- Trademark means a word, name, symbol or device or any combination thereof used by a person to identify and distinguish goods of that person, including a unique product, from those manufactured or sold by others, and to indicate the source of the goods, even if that source is unknown.
  ⟨.definition, "Trademark", (.fact "if that source is unknown"), .no, "a word, name, symbol or device or any combination thereof used by a person to identify and distinguish goods of that person, including a unique product, from those manufactured or sold by others, and to indicate the source of the goods, even", [], (.fact "a word, name, symbol or device or any combination thereof used by a person to identify and distinguish goods of that person, including a unique product, from those manufactured or sold by others, and to indicate the source of the goods, even"), .review, 309101⟩,
  -- Tradename means any name used by a person to identify a business or vocation of that person.
  ⟨.definition, "Tradename", .yes, .no, "any name used by a person to identify a business or vocation of that person", [], (.fact "any name used by a person to identify a business or vocation of that person"), .review, 309102⟩,
  -- Use means the bona fide use of a mark in the ordinary course of trade, and not merely to reserve a right in a mark.
  ⟨.definition, "Use", .yes, .no, "the bona fide use of a mark in the ordinary course of trade, and not merely to reserve a right in a mark", [], (.fact "the bona fide use of a mark in the ordinary course of trade, and not merely to reserve a right in a mark"), .review, 309103⟩,
  -- A mark shall be considered in use:
  ⟨.construction, "A mark", .yes, .no, "be considered in use", [], (.fact "be considered in use"), .review, 309104⟩,
  -- (a) on goods when it is placed in any manner on the goods or other containers or the displays associated therewith or on the tags or labels affixed thereto, or if the nature of the goods makes the placement impracticable, then on the documents associated with the goods or their sale and the goods are sold or transported in commerce in the Commonwealth, and
  ⟨.statement, "", .yes, .no, "(a) on goods when it is placed in any manner on the goods or other containers or the displays associated therewith or on the tags or labels affixed thereto, or if the nature of the goods makes the placement impracticable, then on the documents associated with the goods or their sale and the goods are sold or transported in commerce in the Commonwealth, and", [], (.fact "(a) on goods when it is placed in any manner on the goods or other containers or the displays associated therewith or on the tags or labels affixed thereto, or if the nature of the goods makes the placement impracticable, then on the documents associated with the goods or their sale and the goods are sold or transported in commerce in the Commonwealth, and"), .nonoperative, 309105⟩,
  -- (b) on services when used or displayed in the sale or advertising of services and the services are rendered in the Commonwealth.
  ⟨.statement, "", .yes, .no, "(b) on services when used or displayed in the sale or advertising of services and the services are rendered in the Commonwealth.", [], (.fact "(b) on services when used or displayed in the sale or advertising of services and the services are rendered in the Commonwealth."), .nonoperative, 309106⟩
]
def art17523 : Article := ⟨17523,"950 CMR 62.02",art17523p0⟩

-- 950 CMR 62.03 https://www.mass.gov/regulations/950-CMR-6200-trademark-administration-general-provisions-and-definitions
def art17524p0 : Array Rule := #[
  -- Singular nouns shall include the plural form and plural nouns shall include the singular unless the context otherwise requires.
  ⟨.inclusion, "Singular nouns", .yes, (.fact "unless the context otherwise requires"), "the plural form and plural nouns shall include the singular", [], (.fact "the plural form and plural nouns shall include the singular"), .review, 309107⟩
]
def art17524 : Article := ⟨17524,"950 CMR 62.03",art17524p0⟩

-- 950 CMR 62.04 https://www.mass.gov/regulations/950-CMR-6200-trademark-administration-general-provisions-and-definitions
def art17525p0 : Array Rule := #[
  -- (1) Documents shall be mailed or delivered to the Division at: Secretary of the Commonwealth, Corporations Division, Trademark Section, One Ashburton Place, 17th Floor, Boston, MA 02108-1512.
  ⟨.duty, "Documents", .yes, .no, "be mailed or delivered to the Division at: Secretary of the Commonwealth, Corporations Division, Trademark Section, One Ashburton Place, 17th Floor, Boston, MA 02108-1512", [], (.fact "be mailed or delivered to the Division at: Secretary of the Commonwealth, Corporations Division, Trademark Section, One Ashburton Place, 17th Floor, Boston, MA 02108-1512"), .review, 309108⟩,
  -- (2) If the document is mailed the envelope shall clearly identify the type of document enclosed.
  ⟨.duty, "", (.fact "If the document is mailed the envelope"), .no, "clearly identify the type of document enclosed", [], (.fact "clearly identify the type of document enclosed"), .review, 309109⟩,
  -- Documents submitted to any other area of the office, to any district office or not properly addressed will not be considered received by the Division at the address noted in 950 CMR 62.04(1).
  ⟨.construction, "Documents submitted to any other area of the office, to any district office or not properly addressed", .yes, .no, "be considered received by the Division at the address noted in 950 CMR 62.04(1)", [], (.fact "be considered received by the Division at the address noted in 950 CMR 62.04(1)"), .review, 309110⟩
]
def art17525 : Article := ⟨17525,"950 CMR 62.04",art17525p0⟩

-- 950 CMR 62.05 https://www.mass.gov/regulations/950-CMR-6200-trademark-administration-general-provisions-and-definitions
def art17526p0 : Array Rule := #[
  -- (1) The Division offers on-line services at the Division’s website.
  ⟨.statement, "", .yes, .no, "(1) The Division offers on-line services at the Division’s website.", [], (.fact "(1) The Division offers on-line services at the Division’s website."), .nonoperative, 309111⟩,
  -- Services offered on line include filing documents via facsimile, forms and searches of the trademark and service mark database.
  ⟨.inclusion, "Services offered on line", .yes, .no, "filing documents via facsimile, forms and searches of the trademark and service mark database", [], (.fact "filing documents via facsimile, forms and searches of the trademark and service mark database"), .review, 309112⟩,
  -- (2) General inquiries to the Trademark Section my also be made by electronic mail to corpinfo@sec.state.ma.us.
  ⟨.statement, "", .yes, .no, "(2) General inquiries to the Trademark Section my also be made by electronic mail to corpinfo@sec.state.ma.us.", [], (.fact "(2) General inquiries to the Trademark Section my also be made by electronic mail to corpinfo@sec.state.ma.us."), .nonoperative, 309113⟩,
  -- Electronic mail cannot be used to file trademark/service mark documents, request certificates or searches of the records.
  ⟨.ban, "Electronic mail", .yes, .no, "be used to file trademark/service mark documents, request certificates or searches of the records", [], (.fact "be used to file trademark/service mark documents, request certificates or searches of the records"), .review, 309114⟩
]
def art17526 : Article := ⟨17526,"950 CMR 62.05",art17526p0⟩

-- 950 CMR 62.06 https://www.mass.gov/regulations/950-CMR-6200-trademark-administration-general-provisions-and-definitions
def art17527p0 : Array Rule := #[
  -- (1) The regular business hours of the trademark section are Monday through Friday from 8:45 A.M. to 4:00 P.M. excluding holidays.
  ⟨.statement, "", .yes, .no, "(1) The regular business hours of the trademark section are Monday through Friday from 8:45 A.M. to 4:00 P.M. excluding holidays.", [], (.fact "(1) The regular business hours of the trademark section are Monday through Friday from 8:45 A.M. to 4:00 P.M. excluding holidays."), .nonoperative, 309115⟩,
  -- The regular business of the public search room and phone room are Monday through Friday from 8:45 A.M. to 5:00 P.M. excluding holidays.
  ⟨.statement, "", .yes, .no, "The regular business of the public search room and phone room are Monday through Friday from 8:45 A.M. to 5:00 P.M. excluding holidays.", [], (.fact "The regular business of the public search room and phone room are Monday through Friday from 8:45 A.M. to 5:00 P.M. excluding holidays."), .nonoperative, 309116⟩
]
def art17527 : Article := ⟨17527,"950 CMR 62.06",art17527p0⟩

-- 950 CMR 62.07 https://www.mass.gov/regulations/950-CMR-6200-trademark-administration-general-provisions-and-definitions
def art17528p0 : Array Rule := #[
  -- (1) A document shall be submitted in the English language.
  ⟨.duty, "A document", .yes, .no, "be submitted in the English language", [], (.fact "be submitted in the English language"), .review, 309117⟩,
  -- (2) A document shall be typed or printed.
  ⟨.duty, "A document", .yes, .no, "be typed or printed", [], (.fact "be typed or printed"), .review, 309118⟩,
  -- It may not be handwritten. (3) A document shall contain all of the information required by M.G.L. c. 110H and 950 CMR 62.00.
  ⟨.ban, "It", .yes, .no, "be handwritten. (3) A document shall contain all of the information required by M.G.L. c. 110H and 950 CMR 62.00", [], (.fact "be handwritten. (3) A document shall contain all of the information required by M.G.L. c. 110H and 950 CMR 62.00"), .review, 309119⟩,
  -- (4) A document must be signed, and verified, by oath, affirmation or declaration subject to perjury laws by the applicant or by a member of the firm or an officer of the corporation or association.
  ⟨.duty, "A document", (.fact "subject to perjury laws by the applicant or by a member of the firm or an officer of the corporation or association"), .no, "be signed, and verified, by oath, affirmation or declaration", [], (.fact "be signed, and verified, by oath, affirmation or declaration"), .review, 309120⟩,
  -- The signature must be original unless submitted by authorized facsimile transmission.
  ⟨.duty, "The signature", .yes, (.fact "unless submitted by authorized facsimile transmission"), "be original", [], (.fact "be original"), .review, 309121⟩,
  -- If the applicant is a juristic person, the capacity of the lawfully authorized representative must be provided.
  ⟨.duty, "the capacity of the lawfully authorized representative", (.fact "If the applicant is a juristic person"), .no, "be provided", [], (.fact "be provided"), .review, 309122⟩,
  -- (5) The Division waives the requirement of three specimens contained in M.G.L. c. 110H, § 3(e).
  ⟨.statement, "", .yes, .no, "(5) The Division waives the requirement of three specimens contained in M.G.L. c. 110H, § 3(e).", [], (.fact "(5) The Division waives the requirement of three specimens contained in M.G.L. c. 110H, § 3(e)."), .nonoperative, 309123⟩,
  -- An application to register a mark or to renew a mark need only be accompanied by one specimen not larger than 3 inches by 3 inches.
  ⟨.statement, "", .yes, .no, "An application to register a mark or to renew a mark need only be accompanied by one specimen not larger than 3 inches by 3 inches.", [], (.fact "An application to register a mark or to renew a mark need only be accompanied by one specimen not larger than 3 inches by 3 inches."), .nonoperative, 309124⟩
]
def art17528 : Article := ⟨17528,"950 CMR 62.07",art17528p0⟩

-- 950 CMR 62.08 https://www.mass.gov/regulations/950-CMR-6200-trademark-administration-general-provisions-and-definitions
def art17529p0 : Array Rule := #[
  -- The Division supplies forms for documents to be filed with the Trademark Section.
  ⟨.statement, "", .yes, .no, "The Division supplies forms for documents to be filed with the Trademark Section.", [], (.fact "The Division supplies forms for documents to be filed with the Trademark Section."), .nonoperative, 309125⟩,
  -- The use of official forms is optional.
  ⟨.statement, "", .yes, .no, "The use of official forms is optional.", [], (.fact "The use of official forms is optional."), .nonoperative, 309126⟩,
  -- Copies of the forms are available in the Office of the Secretary of the Commonwealth or on the Division’s website.
  ⟨.statement, "", .yes, .no, "Copies of the forms are available in the Office of the Secretary of the Commonwealth or on the Division’s website.", [], (.fact "Copies of the forms are available in the Office of the Secretary of the Commonwealth or on the Division’s website."), .nonoperative, 309127⟩,
  -- Any document submitted to the Division not on an official form must be on standard size paper, 8½ by 11 inches and follow the format specifications contained in 950 CMR 62.00.
  ⟨.duty, "Any document submitted to the Division not on an official form", .yes, .no, "be on standard size paper, 8½ by 11 inches and follow the format specifications contained in 950 CMR 62.00", [], (.fact "be on standard size paper, 8½ by 11 inches and follow the format specifications contained in 950 CMR 62.00"), .review, 309128⟩,
  -- The minimum font size is ten. A document which does not comply with size requirements, format specifications or font size will be rejected.
  ⟨.definition, "The minimum font size is ten", .yes, .no, "A document which does not comply with size requirements, format specifications or font size will be rejected", [], (.fact "A document which does not comply with size requirements, format specifications or font size will be rejected"), .review, 309129⟩
]
def art17529 : Article := ⟨17529,"950 CMR 62.08",art17529p0⟩

-- 950 CMR 62.09 https://www.mass.gov/regulations/950-CMR-6200-trademark-administration-general-provisions-and-definitions
def art17530p0 : Array Rule := #[
  -- A document may be tendered for filing by:
  ⟨.permission, "A document", .yes, .no, "be tendered for filing by", [], (.fact "be tendered for filing by"), .review, 309130⟩,
  -- (1) personal or courier delivery to the Division at Secretary of the Commonwealth, th Corporations Division, Trademark Section, One Ashburton Place, 17 Floor, Boston, Massachusetts, during regular business hours;
  ⟨.statement, "", .yes, .no, "(1) personal or courier delivery to the Division at Secretary of the Commonwealth, th Corporations Division, Trademark Section, One Ashburton Place, 17 Floor, Boston, Massachusetts, during regular business hours;", [], (.fact "(1) personal or courier delivery to the Division at Secretary of the Commonwealth, th Corporations Division, Trademark Section, One Ashburton Place, 17 Floor, Boston, Massachusetts, during regular business hours;"), .nonoperative, 309131⟩,
  -- (2) postal service delivery addressed to Secretary of the Commonwealth, Corporations Division, Trademark Section, One Ashburton Place, 17th Floor, Boston, MA 02108.
  ⟨.statement, "", .yes, .no, "(2) postal service delivery addressed to Secretary of the Commonwealth, Corporations Division, Trademark Section, One Ashburton Place, 17th Floor, Boston, MA 02108.", [], (.fact "(2) postal service delivery addressed to Secretary of the Commonwealth, Corporations Division, Trademark Section, One Ashburton Place, 17th Floor, Boston, MA 02108."), .nonoperative, 309132⟩,
  -- Additionally, the envelope must identify the type of document enclosed;
  ⟨.duty, "Additionally, the envelope", .yes, .no, "identify the type of document enclosed", [], (.fact "identify the type of document enclosed"), .review, 309133⟩,
  -- or (3) facsimile delivery in a manner authorized by the Division on its website.
  ⟨.statement, "", .yes, .no, "or (3) facsimile delivery in a manner authorized by the Division on its website.", [], (.fact "or (3) facsimile delivery in a manner authorized by the Division on its website."), .nonoperative, 309134⟩
]
def art17530 : Article := ⟨17530,"950 CMR 62.09",art17530p0⟩

-- 950 CMR 62.10 https://www.mass.gov/regulations/950-CMR-6200-trademark-administration-general-provisions-and-definitions
def art17531p0 : Array Rule := #[
  -- An application to register a mark or other document submitted to the Trademark Section shall become effective at the time and on the date the Division determines the mark or other document complies with law.
  ⟨.duty, "An application to register a mark or other document submitted to the Trademark Section", .yes, .no, "become effective at the time and on the date the Division determines the mark or other document complies with law", [], (.fact "become effective at the time and on the date the Division determines the mark or other document complies with law"), .review, 309135⟩
]
def art17531 : Article := ⟨17531,"950 CMR 62.10",art17531p0⟩

-- 950 CMR 62.11 https://www.mass.gov/regulations/950-CMR-6200-trademark-administration-general-provisions-and-definitions
def art17532p0 : Array Rule := #[
  -- (1) The fees for filing documents are as follows:
  ⟨.statement, "", .yes, .no, "(1) The fees for filing documents are as follows:", [], (.fact "(1) The fees for filing documents are as follows:"), .nonoperative, 309136⟩,
  -- (a) Trademark/Service Mark Application $50.00 per class
  ⟨.statement, "", .yes, .no, "(a) Trademark/Service Mark Application $50.00 per class", [], (.fact "(a) Trademark/Service Mark Application $50.00 per class"), .nonoperative, 309137⟩,
  -- (b) Renewal 50.00 per class (c) Assignment 50.00 per class
  ⟨.statement, "", .yes, .no, "(b) Renewal 50.00 per class (c) Assignment 50.00 per class", [], (.fact "(b) Renewal 50.00 per class (c) Assignment 50.00 per class"), .nonoperative, 309138⟩,
  -- (d) Registrant Name or Address Amendment 50.00 per class
  ⟨.statement, "", .yes, .no, "(d) Registrant Name or Address Amendment 50.00 per class", [], (.fact "(d) Registrant Name or Address Amendment 50.00 per class"), .nonoperative, 309139⟩,
  -- (e) The fee for a document filed by facsimile is $45.00 per class for Applications, Renewals and Assignments and $45.00 for a Registrant Name or Address Amendment.
  ⟨.statement, "", .yes, .no, "(e) The fee for a document filed by facsimile is $45.00 per class for Applications, Renewals and Assignments and $45.00 for a Registrant Name or Address Amendment.", [], (.fact "(e) The fee for a document filed by facsimile is $45.00 per class for Applications, Renewals and Assignments and $45.00 for a Registrant Name or Address Amendment."), .nonoperative, 309140⟩,
  -- Facsimile transactions will be subject to an additional expedited service fee assessed by a third party vendor.
  ⟨.procedure, "Facsimile transactions", (.fact "subject to an additional expedited service fee assessed by a third party vendor"), .no, "be", [], (.fact "be"), .review, 309141⟩,
  -- (f) Other fees, including the fee for copies of documents are set forth in 801 CMR 4.00: Rates, issued by the Executive Office for Administration and Finance.
  ⟨.statement, "", .yes, .no, "(f) Other fees, including the fee for copies of documents are set forth in 801 CMR 4.00: Rates, issued by the Executive Office for Administration and Finance.", [], (.fact "(f) Other fees, including the fee for copies of documents are set forth in 801 CMR 4.00: Rates, issued by the Executive Office for Administration and Finance."), .nonoperative, 309142⟩,
  -- (2) Fees may be paid for by the following methods:
  ⟨.permission, "Fees", .yes, .no, "be paid for by the following methods", [], (.fact "be paid for by the following methods"), .review, 309143⟩,
  -- (a) In person: cash, personal or cashier’s check or money order;
  ⟨.statement, "", .yes, .no, "(a) In person: cash, personal or cashier’s check or money order;", [], (.fact "(a) In person: cash, personal or cashier’s check or money order;"), .nonoperative, 309144⟩,
  -- (b) By mail: personal or cashier’s check or money order;
  ⟨.statement, "", .yes, .no, "(b) By mail: personal or cashier’s check or money order;", [], (.fact "(b) By mail: personal or cashier’s check or money order;"), .nonoperative, 309145⟩,
  -- or (c) By facsimile: MasterCard, VISA, electronic funds transfer or debit card.
  ⟨.statement, "", .yes, .no, "or (c) By facsimile: MasterCard, VISA, electronic funds transfer or debit card.", [], (.fact "or (c) By facsimile: MasterCard, VISA, electronic funds transfer or debit card."), .nonoperative, 309146⟩,
  -- (3) Personal checks, cashier’s check and money orders must be made payable to the Commonwealth of Massachusetts.
  ⟨.duty, "Personal checks, cashier’s check and money orders", .yes, .no, "be made payable to the Commonwealth of Massachusetts", [], (.fact "be made payable to the Commonwealth of Massachusetts"), .review, 309147⟩,
  -- The drawer must be acceptable to the filing office.
  ⟨.duty, "The drawer", .yes, .no, "be acceptable to the filing office", [], (.fact "be acceptable to the filing office"), .review, 309148⟩,
  -- Each check must be for an amount equal to the cost of service and be drawn on a bank acceptable to the filing office.
  ⟨.duty, "Each check", .yes, .no, "be for an amount equal to the cost of service and be drawn on a bank acceptable to the filing office", [], (.fact "be for an amount equal to the cost of service and be drawn on a bank acceptable to the filing office"), .review, 309149⟩,
  -- (4) Payment by MasterCard, VISA or debit card shall be accepted by the filing office for facsimile transactions.
  ⟨.duty, "Payment by MasterCard, VISA or debit card", .yes, .no, "be accepted by the filing office for facsimile transactions", [], (.fact "be accepted by the filing office for facsimile transactions"), .review, 309150⟩,
  -- Remitters shall provide the Division with the following information:
  ⟨.duty, "Remitters", .yes, .no, "provide the Division with the following information", [], (.fact "provide the Division with the following information"), .review, 309151⟩,
  -- (a) the card number; (b) the expiration date of the card;
  ⟨.statement, "", .yes, .no, "(a) the card number; (b) the expiration date of the card;", [], (.fact "(a) the card number; (b) the expiration date of the card;"), .nonoperative, 309152⟩,
  -- (c) the name of the approved card issuer;
  ⟨.statement, "", .yes, .no, "(c) the name of the approved card issuer;", [], (.fact "(c) the name of the approved card issuer;"), .nonoperative, 309153⟩,
  -- (d) the name of the person or entity to whom the card was issued;
  ⟨.statement, "", .yes, .no, "(d) the name of the person or entity to whom the card was issued;", [], (.fact "(d) the name of the person or entity to whom the card was issued;"), .nonoperative, 309154⟩,
  -- and (e) the billing address for the card.
  ⟨.statement, "", .yes, .no, "and (e) the billing address for the card.", [], (.fact "and (e) the billing address for the card."), .nonoperative, 309155⟩,
  -- (5) Payment by electronic funds transfer under National Automated Clearing House Association
  ⟨.statement, "", .yes, .no, "(5) Payment by electronic funds transfer under National Automated Clearing House Association", [], (.fact "(5) Payment by electronic funds transfer under National Automated Clearing House Association"), .nonoperative, 309156⟩,
  -- (NACHA) Rules from remitters who have entered into appropriate NACHA approved arrangements for those transfers, and who authorize the relevant transfer pursuant to 950 CMR 62.00 will be accepted only for facsimile transactions.
  ⟨.procedure, "Rules from remitters", (.fact "who have entered into appropriate NACHA approved arrangements for those transfers, and who authorize the relevant transfer pursuant to 950 CMR 62.00"), .no, "be accepted only for facsimile transactions", [], (.fact "be accepted only for facsimile transactions"), .review, 309157⟩,
  -- (6) Payment will not be deemed tendered until the issuer or agent has confirmed to the filing office that payment will be forthcoming.
  ⟨.construction, "Payment", .yes, .no, "be deemed tendered until the issuer or agent has confirmed to the filing office that payment will be forthcoming", [], (.fact "be deemed tendered until the issuer or agent has confirmed to the filing office that payment will be forthcoming"), .review, 309158⟩
]
def art17532 : Article := ⟨17532,"950 CMR 62.11",art17532p0⟩

-- 950 CMR 62.12 https://www.mass.gov/regulations/950-CMR-6200-trademark-administration-general-provisions-and-definitions
def art17533p0 : Array Rule := #[
  -- Computation of any period of time referred to in 950 CMR 62.00 shall begin with the first day following the act which initiates such period of time when the last day of the period so computed is a day on which the office is closed, the period shall run until the end of business on the date the Division is next open for business when such period of time, with intervening Saturdays, Sundays and legal holidays counted is five days or less than said Saturdays, Sundays and legal holidays shall be excluded from the computation.
  ⟨.duty, "Computation of any period of time referred to in 950 CMR 62.00", (.fact "when the last day of the period so computed is a day on which the office is closed, the period shall run until the end of business on the date the Division is next open for business when such period of time, with intervening Saturdays, Sundays and legal holidays counted is five days or less than said Saturdays, Sundays and legal holidays shall be excluded from the computation"), .no, "begin with the first day following the act which initiates such period of time", [⟨"five days or less",.le,5,1,"day"⟩], (.fact "begin with the first day following the act which initiates such period of time"), .review, 309159⟩
]
def art17533 : Article := ⟨17533,"950 CMR 62.12",art17533p0⟩

-- 950 CMR 62.13 https://www.mass.gov/regulations/950-CMR-6200-trademark-administration-general-provisions-and-definitions
def art17534p0 : Array Rule := #[
  -- (1) An applicant who uses a mark in the Commonwealth may file an application for registration with the Division.
  ⟨.permission, "An applicant", (.fact "who uses a mark in the Commonwealth"), .no, "file an application for registration with the Division", [], (.fact "file an application for registration with the Division"), .review, 309160⟩,
  -- The application for registration consists of a form supplied by the Division or a document formatted in the same manner as the Division form.
  ⟨.statement, "", .yes, .no, "The application for registration consists of a form supplied by the Division or a document formatted in the same manner as the Division form.", [], (.fact "The application for registration consists of a form supplied by the Division or a document formatted in the same manner as the Division form."), .nonoperative, 309161⟩,
  -- The application for registration shall contain:
  ⟨.duty, "The application for registration", .yes, .no, "contain", [], (.fact "contain"), .review, 309162⟩,
  -- (a) the applicant’s name and business address;
  ⟨.statement, "", .yes, .no, "(a) the applicant’s name and business address;", [], (.fact "(a) the applicant’s name and business address;"), .nonoperative, 309163⟩,
  -- (b) if the applicant is a business entity, the type of entity and the state and date of organization;
  ⟨.statement, "", .yes, .no, "(b) if the applicant is a business entity, the type of entity and the state and date of organization;", [], (.fact "(b) if the applicant is a business entity, the type of entity and the state and date of organization;"), .nonoperative, 309164⟩,
  -- (c) if applicant is a partnership, the names of the general partners;
  ⟨.statement, "", .yes, .no, "(c) if applicant is a partnership, the names of the general partners;", [], (.fact "(c) if applicant is a partnership, the names of the general partners;"), .nonoperative, 309165⟩,
  -- (d) whether the applicant is seeking to register a trademark or a service mark;
  ⟨.statement, "", .yes, .no, "(d) whether the applicant is seeking to register a trademark or a service mark;", [], (.fact "(d) whether the applicant is seeking to register a trademark or a service mark;"), .nonoperative, 309166⟩,
  -- (e) a written description of the mark;
  ⟨.statement, "", .yes, .no, "(e) a written description of the mark;", [], (.fact "(e) a written description of the mark;"), .nonoperative, 309167⟩,
  -- (f) a brief description of the goods or services used in connection with the mark;
  ⟨.statement, "", .yes, .no, "(f) a brief description of the goods or services used in connection with the mark;", [], (.fact "(f) a brief description of the goods or services used in connection with the mark;"), .nonoperative, 309168⟩,
  -- (g) for each class, the number and class in which the goods or services fall;
  ⟨.statement, "", .yes, .no, "(g) for each class, the number and class in which the goods or services fall;", [], (.fact "(g) for each class, the number and class in which the goods or services fall;"), .nonoperative, 309169⟩,
  -- (h) a brief description of how the mark is used in connection with the goods or services;
  ⟨.statement, "", .yes, .no, "(h) a brief description of how the mark is used in connection with the goods or services;", [], (.fact "(h) a brief description of how the mark is used in connection with the goods or services;"), .nonoperative, 309170⟩,
  -- (i) the date the mark was first used anywhere, and in Massachusetts;
  ⟨.statement, "", .yes, .no, "(i) the date the mark was first used anywhere, and in Massachusetts;", [], (.fact "(i) the date the mark was first used anywhere, and in Massachusetts;"), .nonoperative, 309171⟩,
  -- (j) 1. whether an application to register the mark or portions of the mark have been filed in the United States Patent and Trademark Office;
  ⟨.statement, "", .yes, .no, "(j) 1. whether an application to register the mark or portions of the mark have been filed in the United States Patent and Trademark Office;", [], (.fact "(j) 1. whether an application to register the mark or portions of the mark have been filed in the United States Patent and Trademark Office;"), .nonoperative, 309172⟩,
  -- 2. if yes, for each application, provide the filing date and serial number;
  ⟨.statement, "", .yes, .no, "2. if yes, for each application, provide the filing date and serial number;", [], (.fact "2. if yes, for each application, provide the filing date and serial number;"), .nonoperative, 309173⟩,
  -- and 3. the status of the application;
  ⟨.statement, "", .yes, .no, "and 3. the status of the application;", [], (.fact "and 3. the status of the application;"), .nonoperative, 309174⟩,
  -- and 4. if the application has been refused, provide the reason for refusal.
  ⟨.statement, "", .yes, .no, "and 4. if the application has been refused, provide the reason for refusal.", [], (.fact "and 4. if the application has been refused, provide the reason for refusal."), .nonoperative, 309175⟩,
  -- (k) a statement that the applicant is the owner of the mark, that the mark is in use, and that to the best of the applicant’s knowledge, no other person has registered either federally or in Massachusetts or has the right to use the mark in identical form or in such near resemblance as to be likely, when applied to the goods or services of such person, as to cause confusion, mistake or deceive.
  ⟨.right, "a statement", (.both (.fact "when applied to the goods or services of such person, as to cause confusion, mistake or deceive") (.fact "that the applicant is the owner of the mark, that the mark is in use, and that to the best of the applicant’s knowledge, no other person has registered either federally or in Massachusetts or")), .no, "use the mark in identical form or in such near resemblance as to be likely", [], (.fact "use the mark in identical form or in such near resemblance as to be likely"), .review, 309176⟩,
  -- (2) The application must be signed under the penalty of perjury.
  ⟨.duty, "The application", .yes, .no, "be signed under the penalty of perjury", [], (.fact "be signed under the penalty of perjury"), .review, 309177⟩,
  -- It must be accompanied by a specimen showing the mark in use.
  ⟨.duty, "It", .yes, .no, "be accompanied by a specimen showing the mark in use", [], (.fact "be accompanied by a specimen showing the mark in use"), .review, 309178⟩,
  -- The specimen cannot be larger than 3 inches by 3 inches.
  ⟨.ban, "The specimen", .yes, .no, "be larger than 3 inches by 3 inches", [], (.fact "be larger than 3 inches by 3 inches"), .review, 309179⟩,
  -- The Division may require the applicant attach to the application a disclaimer of any exclusive right to use any descriptive, generic or geographically descriptive component of the mark.
  ⟨.permission, "The Division", .yes, .no, "require the applicant attach to the application a disclaimer of any exclusive right to use any descriptive, generic or geographically descriptive component of the mark", [], (.fact "require the applicant attach to the application a disclaimer of any exclusive right to use any descriptive, generic or geographically descriptive component of the mark"), .review, 309180⟩
]
def art17534 : Article := ⟨17534,"950 CMR 62.13",art17534p0⟩

-- 950 CMR 62.14 https://www.mass.gov/regulations/950-CMR-6200-trademark-administration-general-provisions-and-definitions
def art17535p0 : Array Rule := #[
  -- The Division may refuse to register a mark if:
  ⟨.permission, "The Division", (.fact "if"), .no, "refuse to register a mark", [], (.fact "refuse to register a mark"), .review, 309181⟩,
  -- (1) the mark consists of or comprises immoral, deceptive or scandalous matter;
  ⟨.statement, "", .yes, .no, "(1) the mark consists of or comprises immoral, deceptive or scandalous matter;", [], (.fact "(1) the mark consists of or comprises immoral, deceptive or scandalous matter;"), .nonoperative, 309182⟩,
  -- (2) the mark consists of or comprises matter which may disparage or falsely suggest a connection with persons, institutions, beliefs or national symbols;
  ⟨.permission, "the mark consists of or comprises matter", (.fact "which"), .no, "disparage or falsely suggest a connection with persons, institutions, beliefs or national symbols", [], (.fact "disparage or falsely suggest a connection with persons, institutions, beliefs or national symbols"), .review, 309183⟩,
  -- (3) the mark consists of or comprises the flag or coat of arms or other insignia of the United States or any state, municipality or other foreign nation or any simulation thereof;
  ⟨.statement, "", .yes, .no, "(3) the mark consists of or comprises the flag or coat of arms or other insignia of the United States or any state, municipality or other foreign nation or any simulation thereof;", [], (.fact "(3) the mark consists of or comprises the flag or coat of arms or other insignia of the United States or any state, municipality or other foreign nation or any simulation thereof;"), .nonoperative, 309184⟩,
  -- (4) the mark consists of or comprises the name, signature or portrait of a living individual without written consent;
  ⟨.statement, "", .yes, .no, "(4) the mark consists of or comprises the name, signature or portrait of a living individual without written consent;", [], (.fact "(4) the mark consists of or comprises the name, signature or portrait of a living individual without written consent;"), .nonoperative, 309185⟩,
  -- or (5) the mark consists of a mark which is merely descriptive or deceptively mis-descriptive of the goods or services of the applicant.
  ⟨.statement, "", .yes, .no, "or (5) the mark consists of a mark which is merely descriptive or deceptively mis-descriptive of the goods or services of the applicant.", [], (.fact "or (5) the mark consists of a mark which is merely descriptive or deceptively mis-descriptive of the goods or services of the applicant."), .nonoperative, 309186⟩,
  -- A mark is descriptive if it describes a purpose, characteristic or quality of the goods.
  ⟨.purpose, "A mark is descriptive", (.fact "if it"), .no, "a purpose, characteristic or quality of the goods", [], (.fact "a purpose, characteristic or quality of the goods"), .review, 309187⟩,
  -- A mark is geographically descriptive if the mark uses geographic location to identify goods or services.
  ⟨.statement, "", .yes, .no, "A mark is geographically descriptive if the mark uses geographic location to identify goods or services.", [], (.fact "A mark is geographically descriptive if the mark uses geographic location to identify goods or services."), .nonoperative, 309188⟩,
  -- A mark may also be descriptive if it is primarily a surname;
  ⟨.permission, "A mark", (.fact "if it is primarily a surname"), .no, "also be descriptive", [], (.fact "also be descriptive"), .review, 309189⟩,
  -- (6) The mark is likely to cause confusion with a previously registered mark or a trade name currently in use.
  ⟨.statement, "", .yes, .no, "(6) The mark is likely to cause confusion with a previously registered mark or a trade name currently in use.", [], (.fact "(6) The mark is likely to cause confusion with a previously registered mark or a trade name currently in use."), .nonoperative, 309190⟩
]
def art17535 : Article := ⟨17535,"950 CMR 62.14",art17535p0⟩

-- 950 CMR 62.15 https://www.mass.gov/regulations/950-CMR-6200-trademark-administration-general-provisions-and-definitions
def art17536p0 : Array Rule := #[
  -- (1) If the Secretary finds that a document does not comply with law or contain the information required by 950 CMR 62.00, the Division shall notify the applicant in writing and specify the reasons for refusal.
  ⟨.duty, "the Division", (.fact "If the Secretary finds that a document does not comply with law or contain the information required by 950 CMR 62.00"), .no, "notify the applicant in writing and specify the reasons for refusal", [], (.fact "notify the applicant in writing and specify the reasons for refusal"), .review, 309191⟩,
  -- The notice may be posted on the Division’s website, sent by mail, postage pre-paid, to the address provided by applicant, or if the applicant has provided the Division with an electronic mail address, to such address.
  ⟨.permission, "The notice", (.fact "if the applicant has provided the Division with an electronic mail address, to such address"), .no, "be posted on the Division’s website, sent by mail, postage pre-paid, to the address provided by applicant, or", [], (.fact "be posted on the Division’s website, sent by mail, postage pre-paid, to the address provided by applicant, or"), .review, 309192⟩,
  -- The applicant shall have a reasonable period of time specified by Secretary in which to reply or amend the application, in which event the application shall be re-examined.
  ⟨.duty, "The applicant", .yes, .no, "have a reasonable period of time specified by Secretary in which to reply or amend the application, in which event the application shall be re-examined", [], (.fact "have a reasonable period of time specified by Secretary in which to reply or amend the application, in which event the application shall be re-examined"), .review, 309193⟩,
  -- If the applicant fails to reply or amend within the specified period, the application shall be considered abandoned.
  ⟨.construction, "the application", (.fact "If the applicant fails to reply or amend within the specified period"), .no, "be considered abandoned", [], (.fact "be considered abandoned"), .review, 309194⟩,
  -- This procedure may be repeated until the Secretary notifies applicant of his intent to finally refuse registration of the mark.
  ⟨.permission, "This procedure", .yes, .no, "be repeated until the Secretary notifies applicant of his intent to finally refuse registration of the mark", [], (.fact "be repeated until the Secretary notifies applicant of his intent to finally refuse registration of the mark"), .review, 309195⟩,
  -- Applicant may, within 20 days of the date of the notice, request to be heard at an adjudicatory proceeding before the Division subject to the provisions of M.G.L. c. 30A, the State Administrative Procedure Act.
  ⟨.permission, "Applicant", (.fact "subject to the provisions of M.G.L. c. 30A, the State Administrative Procedure Act"), .no, "within 20 days of the date of the notice, request to be heard at an adjudicatory proceeding before the Division", [⟨"within 20 days",.le,20,1,"day"⟩], (.fact "within 20 days of the date of the notice, request to be heard at an adjudicatory proceeding before the Division"), .review, 309196⟩,
  -- The proceedings shall be governed by and conducted in accordance with 950 CMR 101.00: Adjudicatory Proceedings: Corporations Division.
  ⟨.duty, "The proceedings", .yes, .no, "be governed by and conducted in accordance with 950 CMR 101.00: Adjudicatory Proceedings: Corporations Division", [], (.fact "be governed by and conducted in accordance with 950 CMR 101.00: Adjudicatory Proceedings: Corporations Division"), .review, 309197⟩,
  -- (2) Upon the expiration of the 20 day period or conclusion of the adjudicatory proceedings, if applicable, the Secretary shall issue a notice of final refusal to register.
  ⟨.duty, "the Secretary", (.both (.fact "Upon the expiration of the 20 day period or conclusion of the adjudicatory proceedings") (.fact "if applicable")), .no, "issue a notice of final refusal to register", [], (.fact "issue a notice of final refusal to register"), .review, 309198⟩,
  -- Upon such notice, applicant may seek a writ of mandamus to compel registration.
  ⟨.permission, "applicant", (.fact "Upon such notice"), .no, "seek a writ of mandamus to compel registration", [], (.fact "seek a writ of mandamus to compel registration"), .draft, 309199⟩
]
def art17536 : Article := ⟨17536,"950 CMR 62.15",art17536p0⟩

-- 950 CMR 62.16 https://www.mass.gov/regulations/950-CMR-6200-trademark-administration-general-provisions-and-definitions
def art17537p0 : Array Rule := #[
  -- (1) Registration of a mark is effective for a term of five years from the date of the registration.
  ⟨.commencement, "Registration of a mark", .yes, .no, "for a term of five years from the date of the registration", [], (.fact "for a term of five years from the date of the registration"), .review, 309200⟩,
  -- A mark may be renewed for an additional five-year period by application filed within six months before the expiration of the term.
  ⟨.permission, "A mark", .yes, .no, "be renewed for an additional five-year period by application filed within six months before the expiration of the term", [⟨"within six months",.le,6,1,"month"⟩], (.fact "be renewed for an additional five-year period by application filed within six months before the expiration of the term"), .review, 309201⟩,
  -- (2) The application for renewal consists of a form supplied by the Division or a document formatted in the same manner as the Division form.
  ⟨.statement, "", .yes, .no, "(2) The application for renewal consists of a form supplied by the Division or a document formatted in the same manner as the Division form.", [], (.fact "(2) The application for renewal consists of a form supplied by the Division or a document formatted in the same manner as the Division form."), .nonoperative, 309202⟩,
  -- The application for renewal shall contain:
  ⟨.duty, "The application for renewal", .yes, .no, "contain", [], (.fact "contain"), .review, 309203⟩,
  -- (a) the applicant’s name and business address;
  ⟨.statement, "", .yes, .no, "(a) the applicant’s name and business address;", [], (.fact "(a) the applicant’s name and business address;"), .nonoperative, 309204⟩,
  -- (b) a written description of the mark;
  ⟨.statement, "", .yes, .no, "(b) a written description of the mark;", [], (.fact "(b) a written description of the mark;"), .nonoperative, 309205⟩,
  -- (c) for each class, the number and class in which the goods or services fall;
  ⟨.statement, "", .yes, .no, "(c) for each class, the number and class in which the goods or services fall;", [], (.fact "(c) for each class, the number and class in which the goods or services fall;"), .nonoperative, 309206⟩,
  -- (d) the registration date and number;
  ⟨.statement, "", .yes, .no, "(d) the registration date and number;", [], (.fact "(d) the registration date and number;"), .nonoperative, 309207⟩,
  -- (e) a statement that the renewal applicant is the owner of the mark, that the mark has been and is still in use in Massachusetts, and that the attached specimen shows actual use of the mark on or in connection with the goods or services in the class noted.
  ⟨.statement, "", .yes, .no, "(e) a statement that the renewal applicant is the owner of the mark, that the mark has been and is still in use in Massachusetts, and that the attached specimen shows actual use of the mark on or in connection with the goods or services in the class noted.", [], (.fact "(e) a statement that the renewal applicant is the owner of the mark, that the mark has been and is still in use in Massachusetts, and that the attached specimen shows actual use of the mark on or in connection with the goods or services in the class noted."), .nonoperative, 309208⟩,
  -- (3) The renewal application must be signed under penalty or perjury.
  ⟨.duty, "The renewal application", .yes, .no, "be signed under penalty or perjury", [], (.fact "be signed under penalty or perjury"), .review, 309209⟩,
  -- It must be accompanied by a specimen showing the mark in use.
  ⟨.duty, "It", .yes, .no, "be accompanied by a specimen showing the mark in use", [], (.fact "be accompanied by a specimen showing the mark in use"), .review, 309210⟩,
  -- The specimen cannot be larger than 3 inches by 3 inches.
  ⟨.ban, "The specimen", .yes, .no, "be larger than 3 inches by 3 inches", [], (.fact "be larger than 3 inches by 3 inches"), .review, 309211⟩
]
def art17537 : Article := ⟨17537,"950 CMR 62.16",art17537p0⟩

-- 950 CMR 62.17 https://www.mass.gov/regulations/950-CMR-6200-trademark-administration-general-provisions-and-definitions
def art17538p0 : Array Rule := #[
  -- (1) A mark that has been registered with the Division may be assigned by a duly executed writing.
  ⟨.permission, "A mark", (.fact "that has been registered with the Division"), .no, "be assigned by a duly executed writing", [], (.fact "be assigned by a duly executed writing"), .review, 309212⟩,
  -- The assignment may be recorded by filing an application with the Division.
  ⟨.permission, "The assignment", .yes, .no, "be recorded by filing an application with the Division", [], (.fact "be recorded by filing an application with the Division"), .review, 309213⟩,
  -- The application for assignment consists of a form supplied by the Division or a document formatted in the same manner as the Division form.
  ⟨.statement, "", .yes, .no, "The application for assignment consists of a form supplied by the Division or a document formatted in the same manner as the Division form.", [], (.fact "The application for assignment consists of a form supplied by the Division or a document formatted in the same manner as the Division form."), .nonoperative, 309214⟩,
  -- The application for assignment shall contain:
  ⟨.duty, "The application for assignment", .yes, .no, "contain", [], (.fact "contain"), .review, 309215⟩,
  -- (a) the registrant’s name and business address;
  ⟨.statement, "", .yes, .no, "(a) the registrant’s name and business address;", [], (.fact "(a) the registrant’s name and business address;"), .nonoperative, 309216⟩,
  -- (b) a written description of the mark;
  ⟨.statement, "", .yes, .no, "(b) a written description of the mark;", [], (.fact "(b) a written description of the mark;"), .nonoperative, 309217⟩,
  -- (c) for each class, the number and class in which the goods or services fall;
  ⟨.statement, "", .yes, .no, "(c) for each class, the number and class in which the goods or services fall;", [], (.fact "(c) for each class, the number and class in which the goods or services fall;"), .nonoperative, 309218⟩,
  -- (d) the registration date and number;
  ⟨.statement, "", .yes, .no, "(d) the registration date and number;", [], (.fact "(d) the registration date and number;"), .nonoperative, 309219⟩,
  -- (e) a statement that the registrant assigns the mark and its registration;
  ⟨.statement, "", .yes, .no, "(e) a statement that the registrant assigns the mark and its registration;", [], (.fact "(e) a statement that the registrant assigns the mark and its registration;"), .nonoperative, 309220⟩,
  -- and (f) the name and business address of the assignee.
  ⟨.statement, "", .yes, .no, "and (f) the name and business address of the assignee.", [], (.fact "and (f) the name and business address of the assignee."), .nonoperative, 309221⟩,
  -- (2) The assignment must be signed by the assignor and assignee under penalty of perjury.
  ⟨.duty, "The assignment", .yes, .no, "be signed by the assignor and assignee under penalty of perjury", [], (.fact "be signed by the assignor and assignee under penalty of perjury"), .review, 309222⟩,
  -- An assignment of any registration is void against any subsequent purchaser for valuable consideration without notice, unless recorded with the Division within three months after the date thereof or before the subsequent purchase.
  ⟨.statement, "", .yes, .no, "An assignment of any registration is void against any subsequent purchaser for valuable consideration without notice, unless recorded with the Division within three months after the date thereof or before the subsequent purchase.", [], (.fact "An assignment of any registration is void against any subsequent purchaser for valuable consideration without notice, unless recorded with the Division within three months after the date thereof or before the subsequent purchase."), .nonoperative, 309223⟩
]
def art17538 : Article := ⟨17538,"950 CMR 62.17",art17538p0⟩

-- 950 CMR 62.18 https://www.mass.gov/regulations/950-CMR-6200-trademark-administration-general-provisions-and-definitions
def art17539p0 : Array Rule := #[
  -- (1) A registrant that has effected a change of name or change of address may file an amendment changing its name and/or address.
  ⟨.permission, "A registrant", (.fact "that has effected a change of name or change of address"), .no, "file an amendment changing its name and/or address", [], (.fact "file an amendment changing its name and/or address"), .review, 309224⟩,
  -- The amendment consists of a form supplied by the Division or a document formatted in the same manner as the Division form.
  ⟨.statement, "", .yes, .no, "The amendment consists of a form supplied by the Division or a document formatted in the same manner as the Division form.", [], (.fact "The amendment consists of a form supplied by the Division or a document formatted in the same manner as the Division form."), .nonoperative, 309225⟩,
  -- The amendment shall contain: (a) the applicant’s name and business address;
  ⟨.duty, "The amendment", .yes, .no, "contain: (a) the applicant’s name and business address", [], (.fact "contain: (a) the applicant’s name and business address"), .review, 309226⟩,
  -- (b) a written description of the mark;
  ⟨.statement, "", .yes, .no, "(b) a written description of the mark;", [], (.fact "(b) a written description of the mark;"), .nonoperative, 309227⟩,
  -- (c) for each class, the number and class in which the goods or services fall;
  ⟨.statement, "", .yes, .no, "(c) for each class, the number and class in which the goods or services fall;", [], (.fact "(c) for each class, the number and class in which the goods or services fall;"), .nonoperative, 309228⟩,
  -- (d) the registration date and number;
  ⟨.statement, "", .yes, .no, "(d) the registration date and number;", [], (.fact "(d) the registration date and number;"), .nonoperative, 309229⟩,
  -- and (e) the registrant’s new name;
  ⟨.statement, "", .yes, .no, "and (e) the registrant’s new name;", [], (.fact "and (e) the registrant’s new name;"), .nonoperative, 309230⟩,
  -- and/or (f) new business address. (2) The amendment must be signed by the registrant under penalty of perjury.
  ⟨.duty, "and/or (f) new business address. (2) The amendment", .yes, .no, "be signed by the registrant under penalty of perjury", [], (.fact "be signed by the registrant under penalty of perjury"), .review, 309231⟩
]
def art17539 : Article := ⟨17539,"950 CMR 62.18",art17539p0⟩

-- 950 CMR 62.19 https://www.mass.gov/regulations/950-CMR-6200-trademark-administration-general-provisions-and-definitions
def art17540p0 : Array Rule := #[
  -- (1) The Division may cancel a mark where the registrant has voluntarily requested cancellation, where the mark is not renewed, or where the superior court has found:
  ⟨.permission, "The Division", (.either (.fact "where the registrant has voluntarily requested cancellation, where the mark is not renewed,") (.fact "where the superior court has found")), .no, "cancel a mark", [], (.fact "cancel a mark"), .review, 309232⟩,
  -- (a) that the mark has been abandoned;
  ⟨.statement, "", .yes, .no, "(a) that the mark has been abandoned;", [], (.fact "(a) that the mark has been abandoned;"), .nonoperative, 309233⟩,
  -- (b) that the registrant is not the owner of the mark;
  ⟨.statement, "", .yes, .no, "(b) that the registrant is not the owner of the mark;", [], (.fact "(b) that the registrant is not the owner of the mark;"), .nonoperative, 309234⟩,
  -- (c) that the registration was granted improperly or fraudulently;
  ⟨.statement, "", .yes, .no, "(c) that the registration was granted improperly or fraudulently;", [], (.fact "(c) that the registration was granted improperly or fraudulently;"), .nonoperative, 309235⟩,
  -- (d) that the mark has become generic for goods or services for which it was registered;
  ⟨.statement, "", .yes, .no, "(d) that the mark has become generic for goods or services for which it was registered;", [], (.fact "(d) that the mark has become generic for goods or services for which it was registered;"), .nonoperative, 309236⟩,
  -- (e) that the mark is so similar as to cause confusion or be mistaken for a mark registered by another person in the U.S.
  ⟨.statement, "", .yes, .no, "(e) that the mark is so similar as to cause confusion or be mistaken for a mark registered by another person in the U.S.", [], (.fact "(e) that the mark is so similar as to cause confusion or be mistaken for a mark registered by another person in the U.S."), .nonoperative, 309237⟩,
  -- Patent and Trademark Office prior to the date of filing the application for registration and has not been abandoned;
  ⟨.statement, "", .yes, .no, "Patent and Trademark Office prior to the date of filing the application for registration and has not been abandoned;", [], (.fact "Patent and Trademark Office prior to the date of filing the application for registration and has not been abandoned;"), .nonoperative, 309238⟩,
  -- or (f) that other grounds sufficient to warrant cancellation exist.
  ⟨.statement, "", .yes, .no, "or (f) that other grounds sufficient to warrant cancellation exist.", [], (.fact "or (f) that other grounds sufficient to warrant cancellation exist."), .nonoperative, 309239⟩,
  -- (2) The request for cancellation must contain:
  ⟨.duty, "The request for cancellation", .yes, .no, "contain", [], (.fact "contain"), .review, 309240⟩,
  -- (a) the registrant’s name and business address;
  ⟨.statement, "", .yes, .no, "(a) the registrant’s name and business address;", [], (.fact "(a) the registrant’s name and business address;"), .nonoperative, 309241⟩,
  -- (b) a written description of the mark;
  ⟨.statement, "", .yes, .no, "(b) a written description of the mark;", [], (.fact "(b) a written description of the mark;"), .nonoperative, 309242⟩,
  -- (c) the number and classification in which the goods or services fall;
  ⟨.statement, "", .yes, .no, "(c) the number and classification in which the goods or services fall;", [], (.fact "(c) the number and classification in which the goods or services fall;"), .nonoperative, 309243⟩,
  -- (d) the registration date and number;
  ⟨.statement, "", .yes, .no, "(d) the registration date and number;", [], (.fact "(d) the registration date and number;"), .nonoperative, 309244⟩,
  -- (e) a statement that the registrant requests cancellation;
  ⟨.statement, "", .yes, .no, "(e) a statement that the registrant requests cancellation;", [], (.fact "(e) a statement that the registrant requests cancellation;"), .nonoperative, 309245⟩,
  -- or (f) a copy of the superior court order of cancellation.
  ⟨.statement, "", .yes, .no, "or (f) a copy of the superior court order of cancellation.", [], (.fact "or (f) a copy of the superior court order of cancellation."), .nonoperative, 309246⟩,
  -- If the request for cancellation is made by the registrant, such request shall be signed under penalty of perjury.
  ⟨.duty, "such request", (.fact "If the request for cancellation is made by the registrant"), .no, "be signed under penalty of perjury", [], (.fact "be signed under penalty of perjury"), .review, 309247⟩,
  -- There is no fee for filing a request for cancellation.
  ⟨.statement, "", .yes, .no, "There is no fee for filing a request for cancellation.", [], (.fact "There is no fee for filing a request for cancellation."), .nonoperative, 309248⟩
]
def art17540 : Article := ⟨17540,"950 CMR 62.19",art17540p0⟩

-- 950 CMR 62.20 https://www.mass.gov/regulations/950-CMR-6200-trademark-administration-general-provisions-and-definitions
def art17541p0 : Array Rule := #[
  -- (1) Classification of Goods: (a) Class 1 Chemicals.
  ⟨.statement, "", .yes, .no, "(1) Classification of Goods: (a) Class 1 Chemicals.", [], (.fact "(1) Classification of Goods: (a) Class 1 Chemicals."), .nonoperative, 309249⟩,
  -- Chemicals used in industry, science, photography, as well as in agriculture, horticulture, forestry;
  ⟨.statement, "", .yes, .no, "Chemicals used in industry, science, photography, as well as in agriculture, horticulture, forestry;", [], (.fact "Chemicals used in industry, science, photography, as well as in agriculture, horticulture, forestry;"), .nonoperative, 309250⟩,
  -- unprocessed resins, unprocessed plastics;
  ⟨.statement, "", .yes, .no, "unprocessed resins, unprocessed plastics;", [], (.fact "unprocessed resins, unprocessed plastics;"), .nonoperative, 309251⟩,
  -- manures; fire extinguishing compositions;
  ⟨.statement, "", .yes, .no, "manures; fire extinguishing compositions;", [], (.fact "manures; fire extinguishing compositions;"), .nonoperative, 309252⟩,
  -- tempering and soldering preparations;
  ⟨.statement, "", .yes, .no, "tempering and soldering preparations;", [], (.fact "tempering and soldering preparations;"), .nonoperative, 309253⟩,
  -- chemical substances for preserving foodstuffs;
  ⟨.statement, "", .yes, .no, "chemical substances for preserving foodstuffs;", [], (.fact "chemical substances for preserving foodstuffs;"), .nonoperative, 309254⟩,
  -- tanning substances; adhesive used in industry.
  ⟨.statement, "", .yes, .no, "tanning substances; adhesive used in industry.", [], (.fact "tanning substances; adhesive used in industry."), .nonoperative, 309255⟩,
  -- (b) Class 2 Paints. Paints, varnishes, lacquers;
  ⟨.statement, "", .yes, .no, "(b) Class 2 Paints. Paints, varnishes, lacquers;", [], (.fact "(b) Class 2 Paints. Paints, varnishes, lacquers;"), .nonoperative, 309256⟩,
  -- preservatives against rust and against deterioration of wood;
  ⟨.statement, "", .yes, .no, "preservatives against rust and against deterioration of wood;", [], (.fact "preservatives against rust and against deterioration of wood;"), .nonoperative, 309257⟩,
  -- colourants, mordants; raw natural resins;
  ⟨.statement, "", .yes, .no, "colourants, mordants; raw natural resins;", [], (.fact "colourants, mordants; raw natural resins;"), .nonoperative, 309258⟩,
  -- metals in foil and powder form for painters and decorators, printers and artists.
  ⟨.statement, "", .yes, .no, "metals in foil and powder form for painters and decorators, printers and artists.", [], (.fact "metals in foil and powder form for painters and decorators, printers and artists."), .nonoperative, 309259⟩,
  -- (c) Class 3 Cosmetics and Cleaning Preparations.
  ⟨.statement, "", .yes, .no, "(c) Class 3 Cosmetics and Cleaning Preparations.", [], (.fact "(c) Class 3 Cosmetics and Cleaning Preparations."), .nonoperative, 309260⟩,
  -- Bleaching preparations and other substances for laundry use;
  ⟨.statement, "", .yes, .no, "Bleaching preparations and other substances for laundry use;", [], (.fact "Bleaching preparations and other substances for laundry use;"), .nonoperative, 309261⟩,
  -- cleaning, polishing, scouring and abrasive preparations;
  ⟨.statement, "", .yes, .no, "cleaning, polishing, scouring and abrasive preparations;", [], (.fact "cleaning, polishing, scouring and abrasive preparations;"), .nonoperative, 309262⟩,
  -- soaps; perfumery, essential oils, cosmetics, hair lotions;
  ⟨.statement, "", .yes, .no, "soaps; perfumery, essential oils, cosmetics, hair lotions;", [], (.fact "soaps; perfumery, essential oils, cosmetics, hair lotions;"), .nonoperative, 309263⟩,
  -- dentifrices. (d) Class 4 Lubricants and Fuels.
  ⟨.statement, "", .yes, .no, "dentifrices. (d) Class 4 Lubricants and Fuels.", [], (.fact "dentifrices. (d) Class 4 Lubricants and Fuels."), .nonoperative, 309264⟩,
  -- Industrial oils and greases; lubricants;
  ⟨.statement, "", .yes, .no, "Industrial oils and greases; lubricants;", [], (.fact "Industrial oils and greases; lubricants;"), .nonoperative, 309265⟩,
  -- dust absorbing; wetting and binding compositions;
  ⟨.statement, "", .yes, .no, "dust absorbing; wetting and binding compositions;", [], (.fact "dust absorbing; wetting and binding compositions;"), .nonoperative, 309266⟩,
  -- fuels (including motor spirit) and illuminants;
  ⟨.statement, "", .yes, .no, "fuels (including motor spirit) and illuminants;", [], (.fact "fuels (including motor spirit) and illuminants;"), .nonoperative, 309267⟩,
  -- candles and wicks for lighting. (e) Class 5 Pharmaceuticals.
  ⟨.statement, "", .yes, .no, "candles and wicks for lighting. (e) Class 5 Pharmaceuticals.", [], (.fact "candles and wicks for lighting. (e) Class 5 Pharmaceuticals."), .nonoperative, 309268⟩,
  -- Pharmaceutical and veterinary preparations;
  ⟨.statement, "", .yes, .no, "Pharmaceutical and veterinary preparations;", [], (.fact "Pharmaceutical and veterinary preparations;"), .nonoperative, 309269⟩,
  -- sanitary preparations for medical purposes;
  ⟨.statement, "", .yes, .no, "sanitary preparations for medical purposes;", [], (.fact "sanitary preparations for medical purposes;"), .nonoperative, 309270⟩,
  -- dietetic substances adapted for medical use;
  ⟨.statement, "", .yes, .no, "dietetic substances adapted for medical use;", [], (.fact "dietetic substances adapted for medical use;"), .nonoperative, 309271⟩,
  -- food for babies; plasters; materials for dressings;
  ⟨.statement, "", .yes, .no, "food for babies; plasters; materials for dressings;", [], (.fact "food for babies; plasters; materials for dressings;"), .nonoperative, 309272⟩
]
def art17541p1 : Array Rule := #[
  -- material for stopping teeth, dental wax;
  ⟨.statement, "", .yes, .no, "material for stopping teeth, dental wax;", [], (.fact "material for stopping teeth, dental wax;"), .nonoperative, 309273⟩,
  -- disinfectants; preparations for destroying vermin;
  ⟨.statement, "", .yes, .no, "disinfectants; preparations for destroying vermin;", [], (.fact "disinfectants; preparations for destroying vermin;"), .nonoperative, 309274⟩,
  -- fungicides, herbicides (f) Class 6 Metal Goods.
  ⟨.statement, "", .yes, .no, "fungicides, herbicides (f) Class 6 Metal Goods.", [], (.fact "fungicides, herbicides (f) Class 6 Metal Goods."), .nonoperative, 309275⟩,
  -- Common metals and their alloys; metal building materials;
  ⟨.statement, "", .yes, .no, "Common metals and their alloys; metal building materials;", [], (.fact "Common metals and their alloys; metal building materials;"), .nonoperative, 309276⟩,
  -- transportable buildings of metal; materials of metal for railway tracks;
  ⟨.statement, "", .yes, .no, "transportable buildings of metal; materials of metal for railway tracks;", [], (.fact "transportable buildings of metal; materials of metal for railway tracks;"), .nonoperative, 309277⟩,
  -- non-electric cables and wires of common metal;
  ⟨.statement, "", .yes, .no, "non-electric cables and wires of common metal;", [], (.fact "non-electric cables and wires of common metal;"), .nonoperative, 309278⟩,
  -- ironmongery, small items of metal hardware;
  ⟨.statement, "", .yes, .no, "ironmongery, small items of metal hardware;", [], (.fact "ironmongery, small items of metal hardware;"), .nonoperative, 309279⟩,
  -- pipes and tubes of metal; safes; goods of common metal not included in other classes;
  ⟨.statement, "", .yes, .no, "pipes and tubes of metal; safes; goods of common metal not included in other classes;", [], (.fact "pipes and tubes of metal; safes; goods of common metal not included in other classes;"), .nonoperative, 309280⟩,
  -- ores. (g) Class 7 Machinery. Machines and machine tools;
  ⟨.statement, "", .yes, .no, "ores. (g) Class 7 Machinery. Machines and machine tools;", [], (.fact "ores. (g) Class 7 Machinery. Machines and machine tools;"), .nonoperative, 309281⟩,
  -- motors and engines (except for land vehicles);
  ⟨.statement, "", .yes, .no, "motors and engines (except for land vehicles);", [], (.fact "motors and engines (except for land vehicles);"), .nonoperative, 309282⟩,
  -- machine coupling and transmission components (except for land vehicles);
  ⟨.statement, "", .yes, .no, "machine coupling and transmission components (except for land vehicles);", [], (.fact "machine coupling and transmission components (except for land vehicles);"), .nonoperative, 309283⟩,
  -- agricultural implements other than hand-operated;
  ⟨.statement, "", .yes, .no, "agricultural implements other than hand-operated;", [], (.fact "agricultural implements other than hand-operated;"), .nonoperative, 309284⟩,
  -- incubators for eggs. (h) Class 8 Hand Tools.
  ⟨.statement, "", .yes, .no, "incubators for eggs. (h) Class 8 Hand Tools.", [], (.fact "incubators for eggs. (h) Class 8 Hand Tools."), .nonoperative, 309285⟩,
  -- Hand tools and implements (hand operated);
  ⟨.statement, "", .yes, .no, "Hand tools and implements (hand operated);", [], (.fact "Hand tools and implements (hand operated);"), .nonoperative, 309286⟩,
  -- cutlery; side arms; razors. (i) Class 9 Electrical and Scientific Apparatus.
  ⟨.statement, "", .yes, .no, "cutlery; side arms; razors. (i) Class 9 Electrical and Scientific Apparatus.", [], (.fact "cutlery; side arms; razors. (i) Class 9 Electrical and Scientific Apparatus."), .nonoperative, 309287⟩,
  -- Scientific, nautical, surveying, photographic, cinematographic, optical, weighing, measuring, signaling, checking (supervision), lifesaving and teaching apparatus and instruments;
  ⟨.statement, "", .yes, .no, "Scientific, nautical, surveying, photographic, cinematographic, optical, weighing, measuring, signaling, checking (supervision), lifesaving and teaching apparatus and instruments;", [], (.fact "Scientific, nautical, surveying, photographic, cinematographic, optical, weighing, measuring, signaling, checking (supervision), lifesaving and teaching apparatus and instruments;"), .nonoperative, 309288⟩,
  -- apparatus and instruments for conducting, switching, transforming, accumulating, regulating or controlling electricity;
  ⟨.statement, "", .yes, .no, "apparatus and instruments for conducting, switching, transforming, accumulating, regulating or controlling electricity;", [], (.fact "apparatus and instruments for conducting, switching, transforming, accumulating, regulating or controlling electricity;"), .nonoperative, 309289⟩,
  -- apparatus for recording, transmission or reproduction of sound or images;
  ⟨.statement, "", .yes, .no, "apparatus for recording, transmission or reproduction of sound or images;", [], (.fact "apparatus for recording, transmission or reproduction of sound or images;"), .nonoperative, 309290⟩,
  -- magnetic data carriers, recording discs;
  ⟨.statement, "", .yes, .no, "magnetic data carriers, recording discs;", [], (.fact "magnetic data carriers, recording discs;"), .nonoperative, 309291⟩,
  -- automatic vending machines and mechanisms for coin operated apparatus;
  ⟨.statement, "", .yes, .no, "automatic vending machines and mechanisms for coin operated apparatus;", [], (.fact "automatic vending machines and mechanisms for coin operated apparatus;"), .nonoperative, 309292⟩,
  -- cash registers, calculating machines, data processing equipment and computers;
  ⟨.statement, "", .yes, .no, "cash registers, calculating machines, data processing equipment and computers;", [], (.fact "cash registers, calculating machines, data processing equipment and computers;"), .nonoperative, 309293⟩,
  -- fire extinguishing apparatus. (j) Class 10 Medical Apparatus.
  ⟨.statement, "", .yes, .no, "fire extinguishing apparatus. (j) Class 10 Medical Apparatus.", [], (.fact "fire extinguishing apparatus. (j) Class 10 Medical Apparatus."), .nonoperative, 309294⟩,
  -- Surgical, medical, dental and veterinary apparatus and instruments, artificial limbs, eyes and teeth;
  ⟨.statement, "", .yes, .no, "Surgical, medical, dental and veterinary apparatus and instruments, artificial limbs, eyes and teeth;", [], (.fact "Surgical, medical, dental and veterinary apparatus and instruments, artificial limbs, eyes and teeth;"), .nonoperative, 309295⟩,
  -- orthopedic articles; suture materials.
  ⟨.statement, "", .yes, .no, "orthopedic articles; suture materials.", [], (.fact "orthopedic articles; suture materials."), .nonoperative, 309296⟩
]
def art17541p2 : Array Rule := #[
  -- (k) Class 11 Environmental Control Apparatus.
  ⟨.statement, "", .yes, .no, "(k) Class 11 Environmental Control Apparatus.", [], (.fact "(k) Class 11 Environmental Control Apparatus."), .nonoperative, 309297⟩,
  -- Apparatus for lighting, heating, steam generating, cooking, refrigerating, drying, ventilating, water supply and sanitary purposes.
  ⟨.statement, "", .yes, .no, "Apparatus for lighting, heating, steam generating, cooking, refrigerating, drying, ventilating, water supply and sanitary purposes.", [], (.fact "Apparatus for lighting, heating, steam generating, cooking, refrigerating, drying, ventilating, water supply and sanitary purposes."), .nonoperative, 309298⟩,
  -- (l) Class 12 Vehicles. Vehicles; apparatus for locomotion by land, air or water.
  ⟨.statement, "", .yes, .no, "(l) Class 12 Vehicles. Vehicles; apparatus for locomotion by land, air or water.", [], (.fact "(l) Class 12 Vehicles. Vehicles; apparatus for locomotion by land, air or water."), .nonoperative, 309299⟩,
  -- (m) Class 13 Firearms. Firearms, ammunition and projectiles;
  ⟨.statement, "", .yes, .no, "(m) Class 13 Firearms. Firearms, ammunition and projectiles;", [], (.fact "(m) Class 13 Firearms. Firearms, ammunition and projectiles;"), .nonoperative, 309300⟩,
  -- explosives; fireworks. (n) Class 14 Jewelry.
  ⟨.statement, "", .yes, .no, "explosives; fireworks. (n) Class 14 Jewelry.", [], (.fact "explosives; fireworks. (n) Class 14 Jewelry."), .nonoperative, 309301⟩,
  -- Precious metals and their alloys and goods in precious metals or coated therewith, not included in other classes;
  ⟨.statement, "", .yes, .no, "Precious metals and their alloys and goods in precious metals or coated therewith, not included in other classes;", [], (.fact "Precious metals and their alloys and goods in precious metals or coated therewith, not included in other classes;"), .nonoperative, 309302⟩,
  -- jewelry, precious stones, horological and other chronometric instruments.
  ⟨.statement, "", .yes, .no, "jewelry, precious stones, horological and other chronometric instruments.", [], (.fact "jewelry, precious stones, horological and other chronometric instruments."), .nonoperative, 309303⟩,
  -- (o) Class 15 Musical Instruments. Musical instruments
  ⟨.statement, "", .yes, .no, "(o) Class 15 Musical Instruments. Musical instruments", [], (.fact "(o) Class 15 Musical Instruments. Musical instruments"), .nonoperative, 309304⟩,
  -- (p) Class 16 Paper Goods and Printed Matter.
  ⟨.statement, "", .yes, .no, "(p) Class 16 Paper Goods and Printed Matter.", [], (.fact "(p) Class 16 Paper Goods and Printed Matter."), .nonoperative, 309305⟩,
  -- Paper, cardboard and goods made from these materials, not included in other classes;
  ⟨.statement, "", .yes, .no, "Paper, cardboard and goods made from these materials, not included in other classes;", [], (.fact "Paper, cardboard and goods made from these materials, not included in other classes;"), .nonoperative, 309306⟩,
  -- printed matter; bookbinding material, photographs;
  ⟨.statement, "", .yes, .no, "printed matter; bookbinding material, photographs;", [], (.fact "printed matter; bookbinding material, photographs;"), .nonoperative, 309307⟩,
  -- stationery, adhesives for stationery or household purposes;
  ⟨.statement, "", .yes, .no, "stationery, adhesives for stationery or household purposes;", [], (.fact "stationery, adhesives for stationery or household purposes;"), .nonoperative, 309308⟩,
  -- artists’ materials; paint brushes;
  ⟨.statement, "", .yes, .no, "artists’ materials; paint brushes;", [], (.fact "artists’ materials; paint brushes;"), .nonoperative, 309309⟩,
  -- typewriters and office requisites (except furniture);
  ⟨.statement, "", .yes, .no, "typewriters and office requisites (except furniture);", [], (.fact "typewriters and office requisites (except furniture);"), .nonoperative, 309310⟩,
  -- instructional and teaching material (except apparatus);
  ⟨.statement, "", .yes, .no, "instructional and teaching material (except apparatus);", [], (.fact "instructional and teaching material (except apparatus);"), .nonoperative, 309311⟩,
  -- plastic materials for packaging (not included in other classes);
  ⟨.statement, "", .yes, .no, "plastic materials for packaging (not included in other classes);", [], (.fact "plastic materials for packaging (not included in other classes);"), .nonoperative, 309312⟩,
  -- printers’ type; Printing blocks. (q) Class 17 Rubber Goods.
  ⟨.statement, "", .yes, .no, "printers’ type; Printing blocks. (q) Class 17 Rubber Goods.", [], (.fact "printers’ type; Printing blocks. (q) Class 17 Rubber Goods."), .nonoperative, 309313⟩,
  -- Rubber, gutta-percha, gum, asbestos, mica and goods made from these materials and not included in other classes;
  ⟨.statement, "", .yes, .no, "Rubber, gutta-percha, gum, asbestos, mica and goods made from these materials and not included in other classes;", [], (.fact "Rubber, gutta-percha, gum, asbestos, mica and goods made from these materials and not included in other classes;"), .nonoperative, 309314⟩,
  -- plastics in extruded form for use in manufacture, packing stopping and insulating materials;
  ⟨.statement, "", .yes, .no, "plastics in extruded form for use in manufacture, packing stopping and insulating materials;", [], (.fact "plastics in extruded form for use in manufacture, packing stopping and insulating materials;"), .nonoperative, 309315⟩,
  -- flexible pipes, not of metal. (r) Class 18 Leather Goods.
  ⟨.statement, "", .yes, .no, "flexible pipes, not of metal. (r) Class 18 Leather Goods.", [], (.fact "flexible pipes, not of metal. (r) Class 18 Leather Goods."), .nonoperative, 309316⟩,
  -- Leather and imitations of leather, and goods made from these materials and not included in other classes;
  ⟨.statement, "", .yes, .no, "Leather and imitations of leather, and goods made from these materials and not included in other classes;", [], (.fact "Leather and imitations of leather, and goods made from these materials and not included in other classes;"), .nonoperative, 309317⟩,
  -- animal skins, hides; trunks and traveling bags, umbrellas, parasols and walking sticks;
  ⟨.statement, "", .yes, .no, "animal skins, hides; trunks and traveling bags, umbrellas, parasols and walking sticks;", [], (.fact "animal skins, hides; trunks and traveling bags, umbrellas, parasols and walking sticks;"), .nonoperative, 309318⟩,
  -- whips, harness and saddlery. (s) Class 19 Non-metallic Building Materials.
  ⟨.statement, "", .yes, .no, "whips, harness and saddlery. (s) Class 19 Non-metallic Building Materials.", [], (.fact "whips, harness and saddlery. (s) Class 19 Non-metallic Building Materials."), .nonoperative, 309319⟩,
  -- Building materials (nonmetallic); nonmetallic rigid pipes for building;
  ⟨.statement, "", .yes, .no, "Building materials (nonmetallic); nonmetallic rigid pipes for building;", [], (.fact "Building materials (nonmetallic); nonmetallic rigid pipes for building;"), .nonoperative, 309320⟩
]
def art17541p3 : Array Rule := #[
  -- asphalt, pitch and bitumen; nonmetallic transportable buildings;
  ⟨.statement, "", .yes, .no, "asphalt, pitch and bitumen; nonmetallic transportable buildings;", [], (.fact "asphalt, pitch and bitumen; nonmetallic transportable buildings;"), .nonoperative, 309321⟩,
  -- monuments, not of metal. (t) Class 20 Furniture and Articles not Otherwise Classified.
  ⟨.statement, "", .yes, .no, "monuments, not of metal. (t) Class 20 Furniture and Articles not Otherwise Classified.", [], (.fact "monuments, not of metal. (t) Class 20 Furniture and Articles not Otherwise Classified."), .nonoperative, 309322⟩,
  -- Furniture, mirrors, picture frames, goods (not included in other classes) of wood, cork, reed, cane, wicker, horn, bone, ivory, whalebone, shell, amber, mother-of-pearl, meerschaum, and substitutes for all these materials, or of plastics.
  ⟨.statement, "", .yes, .no, "Furniture, mirrors, picture frames, goods (not included in other classes) of wood, cork, reed, cane, wicker, horn, bone, ivory, whalebone, shell, amber, mother-of-pearl, meerschaum, and substitutes for all these materials, or of plastics.", [], (.fact "Furniture, mirrors, picture frames, goods (not included in other classes) of wood, cork, reed, cane, wicker, horn, bone, ivory, whalebone, shell, amber, mother-of-pearl, meerschaum, and substitutes for all these materials, or of plastics."), .nonoperative, 309323⟩,
  -- (u) Class 21 Houseware and Glasses.
  ⟨.statement, "", .yes, .no, "(u) Class 21 Houseware and Glasses.", [], (.fact "(u) Class 21 Houseware and Glasses."), .nonoperative, 309324⟩,
  -- Household or kitchen utensils and containers (not of precious metal or coated therewith);
  ⟨.statement, "", .yes, .no, "Household or kitchen utensils and containers (not of precious metal or coated therewith);", [], (.fact "Household or kitchen utensils and containers (not of precious metal or coated therewith);"), .nonoperative, 309325⟩,
  -- combs and sponges; brushes (except paint brushes);
  ⟨.statement, "", .yes, .no, "combs and sponges; brushes (except paint brushes);", [], (.fact "combs and sponges; brushes (except paint brushes);"), .nonoperative, 309326⟩,
  -- brush-making materials; articles for cleaning purposes;
  ⟨.statement, "", .yes, .no, "brush-making materials; articles for cleaning purposes;", [], (.fact "brush-making materials; articles for cleaning purposes;"), .nonoperative, 309327⟩,
  -- steelwool; unworked or semi-worked glass(except glass used in building);
  ⟨.statement, "", .yes, .no, "steelwool; unworked or semi-worked glass(except glass used in building);", [], (.fact "steelwool; unworked or semi-worked glass(except glass used in building);"), .nonoperative, 309328⟩,
  -- glassware, porcelain and earthenware, not included in other classes.
  ⟨.statement, "", .yes, .no, "glassware, porcelain and earthenware, not included in other classes.", [], (.fact "glassware, porcelain and earthenware, not included in other classes."), .nonoperative, 309329⟩,
  -- (v) Class 22 Cordage and Fibers. Ropes, string, nets, tents, awnings, tarpaulins, sails, sacks and bags (not included in other classes);
  ⟨.statement, "", .yes, .no, "(v) Class 22 Cordage and Fibers. Ropes, string, nets, tents, awnings, tarpaulins, sails, sacks and bags (not included in other classes);", [], (.fact "(v) Class 22 Cordage and Fibers. Ropes, string, nets, tents, awnings, tarpaulins, sails, sacks and bags (not included in other classes);"), .nonoperative, 309330⟩,
  -- padding and stuffing materials (except of rubber or plastics);
  ⟨.statement, "", .yes, .no, "padding and stuffing materials (except of rubber or plastics);", [], (.fact "padding and stuffing materials (except of rubber or plastics);"), .nonoperative, 309331⟩,
  -- raw fibrous textile materials. (w) Class 23 Yarns and Threads.
  ⟨.statement, "", .yes, .no, "raw fibrous textile materials. (w) Class 23 Yarns and Threads.", [], (.fact "raw fibrous textile materials. (w) Class 23 Yarns and Threads."), .nonoperative, 309332⟩,
  -- Yarns and threads for textile use.
  ⟨.statement, "", .yes, .no, "Yarns and threads for textile use.", [], (.fact "Yarns and threads for textile use."), .nonoperative, 309333⟩,
  -- (x) Class 24 Fabrics. Textiles and textile goods, not included in other classes;
  ⟨.statement, "", .yes, .no, "(x) Class 24 Fabrics. Textiles and textile goods, not included in other classes;", [], (.fact "(x) Class 24 Fabrics. Textiles and textile goods, not included in other classes;"), .nonoperative, 309334⟩,
  -- bed and table covers. (y) Class 25 Clothing.
  ⟨.scope, "bed and table", .yes, .no, "(y) Class 25 Clothing", [], (.fact "(y) Class 25 Clothing"), .review, 309335⟩,
  -- Clothing, footwear and headgear. (z) Class 26 Fancy Goods.
  ⟨.statement, "", .yes, .no, "Clothing, footwear and headgear. (z) Class 26 Fancy Goods.", [], (.fact "Clothing, footwear and headgear. (z) Class 26 Fancy Goods."), .nonoperative, 309336⟩,
  -- Lace and embroidery, ribbons and braid;
  ⟨.statement, "", .yes, .no, "Lace and embroidery, ribbons and braid;", [], (.fact "Lace and embroidery, ribbons and braid;"), .nonoperative, 309337⟩,
  -- buttons, hooks and eyes, pins and needles;
  ⟨.statement, "", .yes, .no, "buttons, hooks and eyes, pins and needles;", [], (.fact "buttons, hooks and eyes, pins and needles;"), .nonoperative, 309338⟩,
  -- artificial flowers. (aa) Class 27 Floor Coverings.
  ⟨.statement, "", .yes, .no, "artificial flowers. (aa) Class 27 Floor Coverings.", [], (.fact "artificial flowers. (aa) Class 27 Floor Coverings."), .nonoperative, 309339⟩,
  -- Carpets, rugs, mats and matting; linoleum and other materials for covering floors;
  ⟨.statement, "", .yes, .no, "Carpets, rugs, mats and matting; linoleum and other materials for covering floors;", [], (.fact "Carpets, rugs, mats and matting; linoleum and other materials for covering floors;"), .nonoperative, 309340⟩,
  -- wall hangings (non-textile). (bb) Class 28 Toys and Sporting Goods.
  ⟨.statement, "", .yes, .no, "wall hangings (non-textile). (bb) Class 28 Toys and Sporting Goods.", [], (.fact "wall hangings (non-textile). (bb) Class 28 Toys and Sporting Goods."), .nonoperative, 309341⟩,
  -- Games and playthings; gymnastic and sporting articles not included in other classes;
  ⟨.statement, "", .yes, .no, "Games and playthings; gymnastic and sporting articles not included in other classes;", [], (.fact "Games and playthings; gymnastic and sporting articles not included in other classes;"), .nonoperative, 309342⟩,
  -- decorations for Christmas trees. (cc) Class 29 Meats and Processed Foods.
  ⟨.statement, "", .yes, .no, "decorations for Christmas trees. (cc) Class 29 Meats and Processed Foods.", [], (.fact "decorations for Christmas trees. (cc) Class 29 Meats and Processed Foods."), .nonoperative, 309343⟩,
  -- Meat, fish, poultry and game; meat extracts;
  ⟨.statement, "", .yes, .no, "Meat, fish, poultry and game; meat extracts;", [], (.fact "Meat, fish, poultry and game; meat extracts;"), .nonoperative, 309344⟩
]
def art17541p4 : Array Rule := #[
  -- preserved, dried and cooked fruits and vegetables;
  ⟨.statement, "", .yes, .no, "preserved, dried and cooked fruits and vegetables;", [], (.fact "preserved, dried and cooked fruits and vegetables;"), .nonoperative, 309345⟩,
  -- jellies, jams, compotes; eggs, milk and milk products;
  ⟨.statement, "", .yes, .no, "jellies, jams, compotes; eggs, milk and milk products;", [], (.fact "jellies, jams, compotes; eggs, milk and milk products;"), .nonoperative, 309346⟩,
  -- edible oils and fats. (dd) Class 30 Staple Foods.
  ⟨.statement, "", .yes, .no, "edible oils and fats. (dd) Class 30 Staple Foods.", [], (.fact "edible oils and fats. (dd) Class 30 Staple Foods."), .nonoperative, 309347⟩,
  -- Coffee, tea, cocoa, sugar, rice, tapioca, sago, artificial coffee;
  ⟨.statement, "", .yes, .no, "Coffee, tea, cocoa, sugar, rice, tapioca, sago, artificial coffee;", [], (.fact "Coffee, tea, cocoa, sugar, rice, tapioca, sago, artificial coffee;"), .nonoperative, 309348⟩,
  -- flour, and preparations made from cereals, bread, pastry and confectionery, ices;
  ⟨.statement, "", .yes, .no, "flour, and preparations made from cereals, bread, pastry and confectionery, ices;", [], (.fact "flour, and preparations made from cereals, bread, pastry and confectionery, ices;"), .nonoperative, 309349⟩,
  -- honey, treacle; yeast, baking-powder;
  ⟨.statement, "", .yes, .no, "honey, treacle; yeast, baking-powder;", [], (.fact "honey, treacle; yeast, baking-powder;"), .nonoperative, 309350⟩,
  -- salt, mustard; vinegar, sauces (condiments);
  ⟨.statement, "", .yes, .no, "salt, mustard; vinegar, sauces (condiments);", [], (.fact "salt, mustard; vinegar, sauces (condiments);"), .nonoperative, 309351⟩,
  -- spices; ice. (ee) Class 31 Natural Agricultural Products.
  ⟨.statement, "", .yes, .no, "spices; ice. (ee) Class 31 Natural Agricultural Products.", [], (.fact "spices; ice. (ee) Class 31 Natural Agricultural Products."), .nonoperative, 309352⟩,
  -- Agricultural, horticultural and forestry products and grains not included in other classes;
  ⟨.statement, "", .yes, .no, "Agricultural, horticultural and forestry products and grains not included in other classes;", [], (.fact "Agricultural, horticultural and forestry products and grains not included in other classes;"), .nonoperative, 309353⟩,
  -- living animals; fresh fruits and vegetables;
  ⟨.statement, "", .yes, .no, "living animals; fresh fruits and vegetables;", [], (.fact "living animals; fresh fruits and vegetables;"), .nonoperative, 309354⟩,
  -- seeds; natural plants and flowers;
  ⟨.statement, "", .yes, .no, "seeds; natural plants and flowers;", [], (.fact "seeds; natural plants and flowers;"), .nonoperative, 309355⟩,
  -- foodstuffs for animals, malt. (ff) Class 32 Light Beverages.
  ⟨.statement, "", .yes, .no, "foodstuffs for animals, malt. (ff) Class 32 Light Beverages.", [], (.fact "foodstuffs for animals, malt. (ff) Class 32 Light Beverages."), .nonoperative, 309356⟩,
  -- Beers; mineral and aerated waters and other nonalcoholic drinks;
  ⟨.statement, "", .yes, .no, "Beers; mineral and aerated waters and other nonalcoholic drinks;", [], (.fact "Beers; mineral and aerated waters and other nonalcoholic drinks;"), .nonoperative, 309357⟩,
  -- fruit drinks and fruit juices; syrups and other preparations for making beverages.
  ⟨.statement, "", .yes, .no, "fruit drinks and fruit juices; syrups and other preparations for making beverages.", [], (.fact "fruit drinks and fruit juices; syrups and other preparations for making beverages."), .nonoperative, 309358⟩,
  -- (gg) Class 33 Wines and Spirits. Alcoholic beverages (except beers).
  ⟨.statement, "", .yes, .no, "(gg) Class 33 Wines and Spirits. Alcoholic beverages (except beers).", [], (.fact "(gg) Class 33 Wines and Spirits. Alcoholic beverages (except beers)."), .nonoperative, 309359⟩,
  -- (hh) Class 34 Smokers’ Articles. Tobacco;
  ⟨.statement, "", .yes, .no, "(hh) Class 34 Smokers’ Articles. Tobacco;", [], (.fact "(hh) Class 34 Smokers’ Articles. Tobacco;"), .nonoperative, 309360⟩,
  -- smokers’ articles; matches. (2) Classification of Services.
  ⟨.statement, "", .yes, .no, "smokers’ articles; matches. (2) Classification of Services.", [], (.fact "smokers’ articles; matches. (2) Classification of Services."), .nonoperative, 309361⟩,
  -- (a) Class 35 Advertising and Business Management.
  ⟨.statement, "", .yes, .no, "(a) Class 35 Advertising and Business Management.", [], (.fact "(a) Class 35 Advertising and Business Management."), .nonoperative, 309362⟩,
  -- Advertising; business management; business administration;
  ⟨.statement, "", .yes, .no, "Advertising; business management; business administration;", [], (.fact "Advertising; business management; business administration;"), .nonoperative, 309363⟩,
  -- office functions. (b) Class 36 Insurance and Financial.
  ⟨.statement, "", .yes, .no, "office functions. (b) Class 36 Insurance and Financial.", [], (.fact "office functions. (b) Class 36 Insurance and Financial."), .nonoperative, 309364⟩,
  -- Insurance; financial affairs; monetary affairs;
  ⟨.statement, "", .yes, .no, "Insurance; financial affairs; monetary affairs;", [], (.fact "Insurance; financial affairs; monetary affairs;"), .nonoperative, 309365⟩,
  -- real estate affairs. (c) Class 37 Building Construction and Repair.
  ⟨.statement, "", .yes, .no, "real estate affairs. (c) Class 37 Building Construction and Repair.", [], (.fact "real estate affairs. (c) Class 37 Building Construction and Repair."), .nonoperative, 309366⟩,
  -- Building construction; repair; installation services.
  ⟨.statement, "", .yes, .no, "Building construction; repair; installation services.", [], (.fact "Building construction; repair; installation services."), .nonoperative, 309367⟩,
  -- (d) Class 38 Telecommunications. Telecommunications
  ⟨.statement, "", .yes, .no, "(d) Class 38 Telecommunications. Telecommunications", [], (.fact "(d) Class 38 Telecommunications. Telecommunications"), .nonoperative, 309368⟩
]
def art17541p5 : Array Rule := #[
  -- (e) Class 39 Transportation and Storage.
  ⟨.statement, "", .yes, .no, "(e) Class 39 Transportation and Storage.", [], (.fact "(e) Class 39 Transportation and Storage."), .nonoperative, 309369⟩,
  -- Transportation and storage of goods;
  ⟨.statement, "", .yes, .no, "Transportation and storage of goods;", [], (.fact "Transportation and storage of goods;"), .nonoperative, 309370⟩,
  -- travel arrangement. (f) Class 40 Treatment of Materials.
  ⟨.statement, "", .yes, .no, "travel arrangement. (f) Class 40 Treatment of Materials.", [], (.fact "travel arrangement. (f) Class 40 Treatment of Materials."), .nonoperative, 309371⟩,
  -- Treatment of Materials. (g) Class 41 Education and Entertainment.
  ⟨.statement, "", .yes, .no, "Treatment of Materials. (g) Class 41 Education and Entertainment.", [], (.fact "Treatment of Materials. (g) Class 41 Education and Entertainment."), .nonoperative, 309372⟩,
  -- Education; providing of training; entertainment;
  ⟨.statement, "", .yes, .no, "Education; providing of training; entertainment;", [], (.fact "Education; providing of training; entertainment;"), .nonoperative, 309373⟩,
  -- sporting and cultural activities.
  ⟨.statement, "", .yes, .no, "sporting and cultural activities.", [], (.fact "sporting and cultural activities."), .nonoperative, 309374⟩,
  -- (h) Class 42 Computer, Scientific and Legal.
  ⟨.statement, "", .yes, .no, "(h) Class 42 Computer, Scientific and Legal.", [], (.fact "(h) Class 42 Computer, Scientific and Legal."), .nonoperative, 309375⟩,
  -- Computer, scientific and technological services and research and design relating thereto;
  ⟨.statement, "", .yes, .no, "Computer, scientific and technological services and research and design relating thereto;", [], (.fact "Computer, scientific and technological services and research and design relating thereto;"), .nonoperative, 309376⟩,
  -- industrial analysis and research services;
  ⟨.statement, "", .yes, .no, "industrial analysis and research services;", [], (.fact "industrial analysis and research services;"), .nonoperative, 309377⟩,
  -- design and development of computer hardware and software;
  ⟨.statement, "", .yes, .no, "design and development of computer hardware and software;", [], (.fact "design and development of computer hardware and software;"), .nonoperative, 309378⟩,
  -- legal services. (i) Class 43 Hotels and Restaurants.
  ⟨.statement, "", .yes, .no, "legal services. (i) Class 43 Hotels and Restaurants.", [], (.fact "legal services. (i) Class 43 Hotels and Restaurants."), .nonoperative, 309379⟩,
  -- Services for providing food and drink;
  ⟨.statement, "", .yes, .no, "Services for providing food and drink;", [], (.fact "Services for providing food and drink;"), .nonoperative, 309380⟩,
  -- temporary accommodations. (j) Class 44 Medical, Beauty and Agriculture.
  ⟨.statement, "", .yes, .no, "temporary accommodations. (j) Class 44 Medical, Beauty and Agriculture.", [], (.fact "temporary accommodations. (j) Class 44 Medical, Beauty and Agriculture."), .nonoperative, 309381⟩,
  -- Medical services; veterinary services;
  ⟨.statement, "", .yes, .no, "Medical services; veterinary services;", [], (.fact "Medical services; veterinary services;"), .nonoperative, 309382⟩,
  -- hygienic and beauty care for human beings or animals;
  ⟨.statement, "", .yes, .no, "hygienic and beauty care for human beings or animals;", [], (.fact "hygienic and beauty care for human beings or animals;"), .nonoperative, 309383⟩,
  -- agriculture, horticulture and forestry services.
  ⟨.statement, "", .yes, .no, "agriculture, horticulture and forestry services.", [], (.fact "agriculture, horticulture and forestry services."), .nonoperative, 309384⟩,
  -- (k) Class 45 Personal. Personal and social services rendered by others to meet the needs of individuals;
  ⟨.statement, "", .yes, .no, "(k) Class 45 Personal. Personal and social services rendered by others to meet the needs of individuals;", [], (.fact "(k) Class 45 Personal. Personal and social services rendered by others to meet the needs of individuals;"), .nonoperative, 309385⟩,
  -- security services for the protection of property and individuals.
  ⟨.statement, "", .yes, .no, "security services for the protection of property and individuals.", [], (.fact "security services for the protection of property and individuals."), .nonoperative, 309386⟩,
  -- REGULATORY AUTHORITY 950 CMR 62.00: M.G.L. c. 110H.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 62.00: M.G.L. c. 110H.", [], (.fact "REGULATORY AUTHORITY 950 CMR 62.00: M.G.L. c. 110H."), .nonoperative, 309387⟩
]
def art17541 : Article := ⟨17541,"950 CMR 62.20",((art17541p0 ++ (art17541p1 ++ art17541p2)) ++ (art17541p3 ++ (art17541p4 ++ art17541p5)))⟩

-- 950 CMR 64.01 https://www.mass.gov/regulations/950-CMR-6400-requisites-and-procedures-for-the-registration-of-trademarks-and-service-marks
def art17543p0 : Array Rule := #[
  -- 64.02: Application for Assignment 64.03: Registration Restrictions 64.04: Certificate of Registration 64.05: Term of Registration and Renewal 64.06: Cancellation of Registration 64.01 Application for Registration
  ⟨.statement, "", .yes, .no, "64.02: Application for Assignment 64.03: Registration Restrictions 64.04: Certificate of Registration 64.05: Term of Registration and Renewal 64.06: Cancellation of Registration 64.01 Application for Registration", [], (.fact "64.02: Application for Assignment 64.03: Registration Restrictions 64.04: Certificate of Registration 64.05: Term of Registration and Renewal 64.06: Cancellation of Registration 64.01 Application for Registration"), .nonoperative, 309388⟩,
  -- (1) The application for initial or renewal registration of a trademark shall contain the information specified in the appropriate application form and shall be accompanied by the following:
  ⟨.duty, "The application for initial or renewal registration of a trademark", .yes, .no, "contain the information specified in the appropriate application form and shall be accompanied by the following", [], (.both (.fact "contain the information specified in the appropriate application form") (.fact "be accompanied by the following")), .review, 309389⟩,
  -- (a) The filing fee (b) Duplicate copy to be returned to applicant
  ⟨.statement, "", .yes, .no, "(a) The filing fee (b) Duplicate copy to be returned to applicant", [], (.fact "(a) The filing fee (b) Duplicate copy to be returned to applicant"), .nonoperative, 309390⟩,
  -- (c) Three specimens or facsimiles of the trademark.
  ⟨.statement, "", .yes, .no, "(c) Three specimens or facsimiles of the trademark.", [], (.fact "(c) Three specimens or facsimiles of the trademark."), .nonoperative, 309391⟩,
  -- (2) The application for initial or renewal registration of a service mark shall contain the information specified in the appropriate form and shall be accompanied by the following:
  ⟨.duty, "The application for initial or renewal registration of a service mark", .yes, .no, "contain the information specified in the appropriate form and shall be accompanied by the following", [], (.both (.fact "contain the information specified in the appropriate form") (.fact "be accompanied by the following")), .review, 309392⟩,
  -- (a) The filing fee (b) Duplicate copy to be returned to applicant
  ⟨.statement, "", .yes, .no, "(a) The filing fee (b) Duplicate copy to be returned to applicant", [], (.fact "(a) The filing fee (b) Duplicate copy to be returned to applicant"), .nonoperative, 309393⟩,
  -- (c) Three specimens or facsimiles ofthe service mark.
  ⟨.statement, "", .yes, .no, "(c) Three specimens or facsimiles ofthe service mark.", [], (.fact "(c) Three specimens or facsimiles ofthe service mark."), .nonoperative, 309394⟩,
  -- If the service mark is a word spoken and no specimens are possible this absence of specimens shall be explained in the appropriate blank on the application form.
  ⟨.duty, "", (.fact "If the service mark is a word spoken and no specimens are possible this absence of specimens"), .no, "be explained in the appropriate blank on the application form", [], (.fact "be explained in the appropriate blank on the application form"), .review, 309395⟩
]
def art17543 : Article := ⟨17543,"950 CMR 64.01",art17543p0⟩

-- 950 CMR 64.02 https://www.mass.gov/regulations/950-CMR-6400-requisites-and-procedures-for-the-registration-of-trademarks-and-service-marks
def art17544p0 : Array Rule := #[
  -- (1) The application for the assignment of a trademark or service mark shall contain the information specified in the appropriate form and shall be accompanied by the following:
  ⟨.duty, "The application for the assignment of a trademark or service mark", .yes, .no, "contain the information specified in the appropriate form and shall be accompanied by the following", [], (.both (.fact "contain the information specified in the appropriate form") (.fact "be accompanied by the following")), .review, 309396⟩,
  -- (a) The filing fee (b) A copy of the assignment agreement
  ⟨.statement, "", .yes, .no, "(a) The filing fee (b) A copy of the assignment agreement", [], (.fact "(a) The filing fee (b) A copy of the assignment agreement"), .nonoperative, 309397⟩,
  -- (2) An assignment of any registration under M.G.L. c. 110B shall be void as against anysubsequent purchaser for valuable consideration without notice, unless it is recorded with the Secretary of the Commonwealth within three months after the date thereof or prior to such subsequent purchase.
  ⟨.construction, "An assignment of any registration under M.G.L. c. 110B", .yes, (.fact "unless it is recorded with the Secretary of the Commonwealth within three months after the date thereof or prior to such subsequent purchase"), "be void as against anysubsequent purchaser for valuable consideration without notice", [⟨"within three months",.le,3,1,"month"⟩], (.fact "be void as against anysubsequent purchaser for valuable consideration without notice"), .review, 309398⟩
]
def art17544 : Article := ⟨17544,"950 CMR 64.02",art17544p0⟩

-- 950 CMR 64.03 https://www.mass.gov/regulations/950-CMR-6400-requisites-and-procedures-for-the-registration-of-trademarks-and-service-marks
def art17545p0 : Array Rule := #[
  -- M.G.L. c. 110B, § 3 established certain restrictions as to the registration of a trademark or service mark.
  ⟨.statement, "", .yes, .no, "M.G.L. c. 110B, § 3 established certain restrictions as to the registration of a trademark or service mark.", [], (.fact "M.G.L. c. 110B, § 3 established certain restrictions as to the registration of a trademark or service mark."), .nonoperative, 309399⟩,
  -- No person may register a mark which violates any one or more of the aforesaid restrictions.
  ⟨.ban, "person", .yes, .no, "register a mark which violates any one or more of the aforesaid restrictions", [], (.fact "register a mark which violates any one or more of the aforesaid restrictions"), .review, 309400⟩
]
def art17545 : Article := ⟨17545,"950 CMR 64.03",art17545p0⟩

-- 950 CMR 64.04 https://www.mass.gov/regulations/950-CMR-6400-requisites-and-procedures-for-the-registration-of-trademarks-and-service-marks
def art17546p0 : Array Rule := #[
  -- (1) Upon compliance with the requirements of M.G.L. c. 110B a certificate of registration shall be issued and delivered to the applicant.
  ⟨.duty, "", (.fact "Upon compliance with the requirements of M.G.L. c. 110B a certificate of registration"), .no, "be issued and delivered to the applicant", [], (.fact "be issued and delivered to the applicant"), .review, 309401⟩,
  -- (2) The certificate of registration shall contain the following information:
  ⟨.duty, "The certificate of registration", .yes, .no, "contain the following information", [], (.fact "contain the following information"), .review, 309402⟩,
  -- (a) The name and business address of person claiming ownership of the trademark or service mark.
  ⟨.statement, "", .yes, .no, "(a) The name and business address of person claiming ownership of the trademark or service mark.", [], (.fact "(a) The name and business address of person claiming ownership of the trademark or service mark."), .nonoperative, 309403⟩,
  -- If it is a corporation then the state of incorporation shall be so listed.
  ⟨.duty, "", (.fact "If it is a corporation then the state of incorporation"), .no, "be so listed", [], (.fact "be so listed"), .review, 309404⟩,
  -- (b) The date claimed for the first use of the trademark or service mark anywhere.
  ⟨.statement, "", .yes, .no, "(b) The date claimed for the first use of the trademark or service mark anywhere.", [], (.fact "(b) The date claimed for the first use of the trademark or service mark anywhere."), .nonoperative, 309405⟩,
  -- (c) The date claimed for the first use of the trademark or service mark in the Commonwealth.
  ⟨.statement, "", .yes, .no, "(c) The date claimed for the first use of the trademark or service mark in the Commonwealth.", [], (.fact "(c) The date claimed for the first use of the trademark or service mark in the Commonwealth."), .nonoperative, 309406⟩,
  -- (d) The class of goods or services on which the trademark or service is used and a description of the goods or services.
  ⟨.statement, "", .yes, .no, "(d) The class of goods or services on which the trademark or service is used and a description of the goods or services.", [], (.fact "(d) The class of goods or services on which the trademark or service is used and a description of the goods or services."), .nonoperative, 309407⟩,
  -- (e) A reproduction of the trademark or service mark.
  ⟨.statement, "", .yes, .no, "(e) A reproduction of the trademark or service mark.", [], (.fact "(e) A reproduction of the trademark or service mark."), .nonoperative, 309408⟩,
  -- (f) The registration date and term of registration.
  ⟨.statement, "", .yes, .no, "(f) The registration date and term of registration.", [], (.fact "(f) The registration date and term of registration."), .nonoperative, 309409⟩
]
def art17546 : Article := ⟨17546,"950 CMR 64.04",art17546p0⟩

-- 950 CMR 64.05 https://www.mass.gov/regulations/950-CMR-6400-requisites-and-procedures-for-the-registration-of-trademarks-and-service-marks
def art17547p0 : Array Rule := #[
  -- (1) Proper registrationofa trademark or service mark under the provisions of M.G.L. c. 110B shall be effective for a term of ten years from the date of registration.
  ⟨.construction, "Proper registrationofa trademark or service mark under the provisions of M.G.L. c. 110B", .yes, .no, "be effective for a term of ten years from the date of registration", [], (.fact "be effective for a term of ten years from the date of registration"), .review, 309410⟩,
  -- (2) Application for renewal of registration of a trademark or service mark shall be filed within six monthspriorto the expiration of the term on the appropriate form.
  ⟨.duty, "Application for renewal of registration of a trademark or service mark", .yes, .no, "be filed within six monthspriorto the expiration of the term on the appropriate form", [], (.fact "be filed within six monthspriorto the expiration of the term on the appropriate form"), .review, 309411⟩,
  -- The registration may be so renewed for successive periods of ten years.
  ⟨.permission, "The registration", .yes, .no, "be so renewed for successive periods of ten years", [], (.fact "be so renewed for successive periods of ten years"), .review, 309412⟩,
  -- (3) Notification of the necessity of renewal shall be sent by the State Secretary to the last known address of the registrants within the year next preceding the expiration of the ten year term.
  ⟨.duty, "Notification of the necessity of renewal", .yes, .no, "be sent by the State Secretary to the last known address of the registrants within the year next preceding the expiration of the ten year term", [], (.fact "be sent by the State Secretary to the last known address of the registrants within the year next preceding the expiration of the ten year term"), .review, 309413⟩
]
def art17547 : Article := ⟨17547,"950 CMR 64.05",art17547p0⟩

-- 950 CMR 64.06 https://www.mass.gov/regulations/950-CMR-6400-requisites-and-procedures-for-the-registration-of-trademarks-and-service-marks
def art17548p0 : Array Rule := #[
  -- The State Secretary shall have the power to cancel certain trademarks or service marks as set out in M.G.L. c. 110B, § 8.
  ⟨.duty, "The State Secretary", .yes, .no, "have the power to cancel certain trademarks or service marks as set out in M.G.L. c. 110B, § 8", [], (.fact "have the power to cancel certain trademarks or service marks as set out in M.G.L. c. 110B, § 8"), .review, 309414⟩,
  -- REGULATORY AUTHORITY 950 CMR 64.00: M.G.L. c. 110B, § 15.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 64.00: M.G.L. c. 110B, § 15.", [], (.fact "REGULATORY AUTHORITY 950 CMR 64.00: M.G.L. c. 110B, § 15."), .nonoperative, 309415⟩
]
def art17548 : Article := ⟨17548,"950 CMR 64.06",art17548p0⟩

-- 950 CMR 65.00 https://www.mass.gov/regulations/950-CMR-6500-classification-of-goods-and-services
def art17549p0 : Array Rule := #[
  -- 950 CMR 65.00: CLASSIFICATION OF GOODS AND SERVICES The International Classification of Goods and Services to which Trademarks are applied as established by the Nice Agreement of 1957 is hereby adopted by the Trademark Division to be used in the determination of classes of goods and services for the convenience of the administration of M.G.L. c. 110B.
  ⟨.statement, "", .yes, .no, "950 CMR 65.00: CLASSIFICATION OF GOODS AND SERVICES The International Classification of Goods and Services to which Trademarks are applied as established by the Nice Agreement of 1957 is hereby adopted by the Trademark Division to be used in the determination of classes of goods and services for the convenience of the administration of M.G.L. c. 110B.", [], (.fact "950 CMR 65.00: CLASSIFICATION OF GOODS AND SERVICES The International Classification of Goods and Services to which Trademarks are applied as established by the Nice Agreement of 1957 is hereby adopted by the Trademark Division to be used in the determination of classes of goods and services for the convenience of the administration of M.G.L. c. 110B."), .nonoperative, 309416⟩,
  -- REGULATORY AUTHORITY 950 CMR 65.00: M.G.L. c. 110B, § 15.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 65.00: M.G.L. c. 110B, § 15.", [], (.fact "REGULATORY AUTHORITY 950 CMR 65.00: M.G.L. c. 110B, § 15."), .nonoperative, 309417⟩
]
def art17549 : Article := ⟨17549,"950 CMR 65.00",art17549p0⟩

-- 950 CMR 70.01 https://www.mass.gov/regulations/950-CMR-7000-massachusetts-historical-commission
def art17550p0 : Array Rule := #[
  -- 950 CMR 70.00 are hereby issued pursuant to the authority of M.G.L. c. 9, § 27C.
  ⟨.statement, "", .yes, .no, "950 CMR 70.00 are hereby issued pursuant to the authority of M.G.L. c. 9, § 27C.", [], (.fact "950 CMR 70.00 are hereby issued pursuant to the authority of M.G.L. c. 9, § 27C."), .nonoperative, 309418⟩
]
def art17550 : Article := ⟨17550,"950 CMR 70.01",art17550p0⟩

-- 950 CMR 70.02 https://www.mass.gov/regulations/950-CMR-7000-massachusetts-historical-commission
def art17551p0 : Array Rule := #[
  -- 950 CMR 70.00 establishes a uniform system for compliance with the so called "Antiquities Act", M.G.L. c. 9, §§ 26 through 27C.
  ⟨.purpose, "950 CMR 70.00", .yes, .no, "a uniform system for compliance with the so called \"Antiquities Act\", M.G.L. c. 9, §§ 26 through 27C", [], (.fact "a uniform system for compliance with the so called \"Antiquities Act\", M.G.L. c. 9, §§ 26 through 27C"), .review, 309419⟩,
  -- The purpose is to standardize the procedures for conducting archeological field investigations in Massachusetts in order to insure the conservation of archeological resources and the highest quality of archeological research.
  ⟨.statement, "", .yes, .no, "The purpose is to standardize the procedures for conducting archeological field investigations in Massachusetts in order to insure the conservation of archeological resources and the highest quality of archeological research.", [], (.fact "The purpose is to standardize the procedures for conducting archeological field investigations in Massachusetts in order to insure the conservation of archeological resources and the highest quality of archeological research."), .nonoperative, 309420⟩,
  -- 950 CMR 70.00 is intended to protect the public's interest in archeological resources by controlling activities which will disturb archeological properties, and thus destroy the contextual relationships and associated scientific values of the properties.
  ⟨.procedure, "950 CMR 70.00 is intended to protect the public's interest in archeological resources by controlling activities", (.fact "which"), .no, "disturb archeological properties, and thus destroy the contextual relationships and associated scientific values of the properties", [], (.fact "disturb archeological properties, and thus destroy the contextual relationships and associated scientific values of the properties"), .review, 309421⟩,
  -- 950 CMR 70.00 are intended to strengthen and support the archeological community's efforts towards the conservation of archeological properties by setting standards wherebyarcheological sites will be wisely used.
  ⟨.procedure, "950 CMR 70.00 are intended to strengthen and support the archeological community's efforts towards the conservation of archeological properties by setting standards wherebyarcheological sites", .yes, .no, "be wisely used", [], (.fact "be wisely used"), .review, 309422⟩,
  -- 950 CMR 70.00 recognizes that archeological sites are unique, non-renewable and fragile resources.
  ⟨.statement, "", .yes, .no, "950 CMR 70.00 recognizes that archeological sites are unique, non-renewable and fragile resources.", [], (.fact "950 CMR 70.00 recognizes that archeological sites are unique, non-renewable and fragile resources."), .nonoperative, 309423⟩,
  -- Minimal levels of acceptable archeological performance are established in order to insure the conservationofarcheologicalproperties, and also to insure full value for public expenditures in archeology.
  ⟨.statement, "", .yes, .no, "Minimal levels of acceptable archeological performance are established in order to insure the conservationofarcheologicalproperties, and also to insure full value for public expenditures in archeology.", [], (.fact "Minimal levels of acceptable archeological performance are established in order to insure the conservationofarcheologicalproperties, and also to insure full value for public expenditures in archeology."), .nonoperative, 309424⟩,
  -- 950 CMR 70.00 recognizes the valuable work of avocational archeologists, and are written to allow their continued participation on field investigations conducted under permit.
  ⟨.statement, "", .yes, .no, "950 CMR 70.00 recognizes the valuable work of avocational archeologists, and are written to allow their continued participation on field investigations conducted under permit.", [], (.fact "950 CMR 70.00 recognizes the valuable work of avocational archeologists, and are written to allow their continued participation on field investigations conducted under permit."), .nonoperative, 309425⟩
]
def art17551 : Article := ⟨17551,"950 CMR 70.02",art17551p0⟩

-- 950 CMR 70.03 https://www.mass.gov/regulations/950-CMR-7000-massachusetts-historical-commission
def art17552p0 : Array Rule := #[
  -- (1) No person, corporation, agency, or any other entity, or authority of the Commonwealth or any of its political subdivisions shall conduct field investigation activities on any land owned or controlled by the Commonwealth, its agencies or political subdivisions or on any historical or archeological landmarks or on any lands restricted by M.G.L. c. 184, § 31 without first securing a permit from the State Archeologist.
  ⟨.ban, "person, corporation, agency, or any other entity, or authority of the Commonwealth or any of its political subdivisions", .yes, .no, "conduct field investigation activities on any land owned or controlled by the Commonwealth, its agencies or political subdivisions or on any historical or archeological landmarks or on any lands restricted by M.G.L. c. 184, § 31 without first securing a permit from the State Archeologist", [], (.fact "conduct field investigation activities on any land owned or controlled by the Commonwealth, its agencies or political subdivisions or on any historical or archeological landmarks or on any lands restricted by M.G.L. c. 184, § 31 without first securing a permit from the State Archeologist"), .review, 309426⟩,
  -- Any individual, corporation, institution, school, agency, or other entity who plans to conduct Destructive Archeological Field Investigations must secure a permit from the State Archeologist if the field investigations will be located on state, county or municipalproperty;oron lands which are controlled by state, county or municipal easements;
  ⟨.duty, "Any individual, corporation, institution, school, agency, or other entity", (.both (.fact "if the field investigations will be located on state, county or municipalproperty;oron lands which are controlled by state, county or municipal easements") (.fact "who plans to conduct Destructive Archeological Field Investigations")), .no, "secure a permit from the State Archeologist", [], (.fact "secure a permit from the State Archeologist"), .review, 309427⟩,
  -- or on lands which are being evaluated by state, county or municipal authorities as a part of proposed land modification projects;
  ⟨.statement, "", .yes, .no, "or on lands which are being evaluated by state, county or municipal authorities as a part of proposed land modification projects;", [], (.fact "or on lands which are being evaluated by state, county or municipal authorities as a part of proposed land modification projects;"), .nonoperative, 309428⟩,
  -- or on properties which are designated as Massachusetts Historical or ArcheologicalLandmarks as provided by M.G.L. c. 9, § 27;
  ⟨.statement, "", .yes, .no, "or on properties which are designated as Massachusetts Historical or ArcheologicalLandmarks as provided by M.G.L. c. 9, § 27;", [], (.fact "or on properties which are designated as Massachusetts Historical or ArcheologicalLandmarks as provided by M.G.L. c. 9, § 27;"), .nonoperative, 309429⟩,
  -- or on lands controlled by preservation restrictions as provided by M.G.L. c. 184, § 31;
  ⟨.statement, "", .yes, .no, "or on lands controlled by preservation restrictions as provided by M.G.L. c. 184, § 31;", [], (.fact "or on lands controlled by preservation restrictions as provided by M.G.L. c. 184, § 31;"), .nonoperative, 309430⟩,
  -- or on anyother lands owned or controlled by the Commonwealth, its agencies or political subdivisions.
  ⟨.statement, "", .yes, .no, "or on anyother lands owned or controlled by the Commonwealth, its agencies or political subdivisions.", [], (.fact "or on anyother lands owned or controlled by the Commonwealth, its agencies or political subdivisions."), .nonoperative, 309431⟩,
  -- (2) All specimens collected through field investigation activities conducted under permit as provided in 950 CMR 70.00 shall be the property of the Commonwealth.
  ⟨.construction, "All specimens collected through field investigation activities conducted under permit as provided in 950 CMR 70.00", .yes, .no, "be the property of the Commonwealth", [], (.fact "be the property of the Commonwealth"), .review, 309432⟩
]
def art17552 : Article := ⟨17552,"950 CMR 70.03",art17552p0⟩

-- 950 CMR 70.04 https://www.mass.gov/regulations/950-CMR-7000-massachusetts-historical-commission
def art17553p0 : Array Rule := #[
  -- Applicant means the person(s) or institutions(s) seeking a permit in accordance with M.G.L. c.9, § 27C.
  ⟨.definition, "Applicant", .yes, .no, "the person(s) or institutions(s) seeking a permit in accordance with M.G.L. c.9, § 27C", [], (.fact "the person(s) or institutions(s) seeking a permit in accordance with M.G.L. c.9, § 27C"), .review, 309433⟩,
  -- Data Recovery means the systematic removal of the scientic, prehistoric, historic, and/or archeological data that provide an archeological site with its research or data value.
  ⟨.definition, "Data Recovery", .yes, .no, "the systematic removal of the scientic, prehistoric, historic, and/or archeological data that provide an archeological site with its research or data value", [], (.fact "the systematic removal of the scientic, prehistoric, historic, and/or archeological data that provide an archeological site with its research or data value"), .review, 309434⟩,
  -- Data Recovery means the extensive and intensive excavation of an archeological site for the purposes of the scientific understanding of past cultures.
  ⟨.definition, "Data Recovery", .yes, .no, "the extensive and intensive excavation of an archeological site for the purposes of the scientific understanding of past cultures", [], (.fact "the extensive and intensive excavation of an archeological site for the purposes of the scientific understanding of past cultures"), .review, 309435⟩,
  -- Field Investigation means the study of traces of human culture or other remains of any land or water site by means of surveying, digging, sampling, excavating or removing surface or subsurface objects, or the entrance onto a site with that intent.
  ⟨.definition, "Field Investigation", .yes, .no, "the study of traces of human culture or other remains of any land or water site by means of surveying, digging, sampling, excavating or removing surface or subsurface objects, or the entrance onto a site with that intent", [], (.fact "the study of traces of human culture or other remains of any land or water site by means of surveying, digging, sampling, excavating or removing surface or subsurface objects, or the entrance onto a site with that intent"), .review, 309436⟩,
  -- Archeological field investigations can be either Destructive or Non-Destructive.
  ⟨.statement, "", .yes, .no, "Archeological field investigations can be either Destructive or Non-Destructive.", [], (.fact "Archeological field investigations can be either Destructive or Non-Destructive."), .nonoperative, 309437⟩,
  -- Non-Destructive field investigations are studies which do not alter the physical structure, associations, setting, context or aspects of a site.
  ⟨.statement, "", .yes, .no, "Non-Destructive field investigations are studies which do not alter the physical structure, associations, setting, context or aspects of a site.", [], (.fact "Non-Destructive field investigations are studies which do not alter the physical structure, associations, setting, context or aspects of a site."), .nonoperative, 309438⟩,
  -- Non-Destructive field investigation can involve a variety of investigative methods such as: archival and documentary research, photography, measured drawing, mapping, walking-over, visual inspection, magnetometer studies, subsurface radar studies, and other remote sensing studies.
  ⟨.statement, "", .yes, .no, "Non-Destructive field investigation can involve a variety of investigative methods such as: archival and documentary research, photography, measured drawing, mapping, walking-over, visual inspection, magnetometer studies, subsurface radar studies, and other remote sensing studies.", [], (.fact "Non-Destructive field investigation can involve a variety of investigative methods such as: archival and documentary research, photography, measured drawing, mapping, walking-over, visual inspection, magnetometer studies, subsurface radar studies, and other remote sensing studies."), .nonoperative, 309439⟩,
  -- Destructive field investigations are studies which alter the physical structure, associations, setting, context or aspects of a site.
  ⟨.statement, "", .yes, .no, "Destructive field investigations are studies which alter the physical structure, associations, setting, context or aspects of a site.", [], (.fact "Destructive field investigations are studies which alter the physical structure, associations, setting, context or aspects of a site."), .nonoperative, 309440⟩,
  -- There are four levels of Destructive field investigations which range from the least to the most destructive: Reconnaissance Survey, Intensive Survey, Site Examination, and Data Recovery (see individual definitions).
  ⟨.statement, "", .yes, .no, "There are four levels of Destructive field investigations which range from the least to the most destructive: Reconnaissance Survey, Intensive Survey, Site Examination, and Data Recovery (see individual definitions).", [], (.fact "There are four levels of Destructive field investigations which range from the least to the most destructive: Reconnaissance Survey, Intensive Survey, Site Examination, and Data Recovery (see individual definitions)."), .nonoperative, 309441⟩,
  -- Intentive Survey means a systematic and detailed archeological field investigation for the purpose of locating and identifying the sites which exist in a given area.
  ⟨.definition, "Intentive Survey", .yes, .no, "a systematic and detailed archeological field investigation for the purpose of locating and identifying the sites which exist in a given area", [], (.fact "a systematic and detailed archeological field investigation for the purpose of locating and identifying the sites which exist in a given area"), .review, 309442⟩,
  -- Inventory means the Inventory of Historic Assets of the Commonwealth which is kept by the Massachusetts Historical Commission and the State Archeologist as provided by M.G.L. c. 9, § 26A.
  ⟨.definition, "Inventory", .yes, .no, "the Inventory of Historic Assets of the Commonwealth which is kept by the Massachusetts Historical Commission and the State Archeologist as provided by M.G.L. c. 9, § 26A", [], (.fact "the Inventory of Historic Assets of the Commonwealth which is kept by the Massachusetts Historical Commission and the State Archeologist as provided by M.G.L. c. 9, § 26A"), .review, 309443⟩,
  -- Inventory Form means Form D of the Massachusetts Historical Commission (see Appendix A).
  ⟨.definition, "Inventory Form", .yes, .no, "Form D of the Massachusetts Historical Commission (see Appendix A)", [], (.fact "Form D of the Massachusetts Historical Commission (see Appendix A)"), .draft, 309444⟩,
  -- MHC means the Massachusetts HistoricalCommissionand the State Review Board (as provided by 36 CFR 61.5).
  ⟨.definition, "MHC", .yes, .no, "the Massachusetts HistoricalCommissionand the State Review Board (as provided by 36 CFR 61.5)", [], (.fact "the Massachusetts HistoricalCommissionand the State Review Board (as provided by 36 CFR 61.5)"), .draft, 309445⟩,
  -- National Register means the National Register of Historic Places which is maintained by the Secretary of the Interior under provisions of the National Historic Preservation Act of 1966.
  ⟨.definition, "National Register", .yes, .no, "the National Register of Historic Places which is maintained by the Secretary of the Interior under provisions of the National Historic Preservation Act of 1966", [], (.fact "the National Register of Historic Places which is maintained by the Secretary of the Interior under provisions of the National Historic Preservation Act of 1966"), .draft, 309446⟩,
  -- Northeast means the area of continental North America which is east of the Mississippi River, and was glaciated.
  ⟨.definition, "Northeast", .yes, .no, "the area of continental North America which is east of the Mississippi River, and was glaciated", [], (.fact "the area of continental North America which is east of the Mississippi River, and was glaciated"), .review, 309447⟩,
  -- Permittee means the members of a Research Team who receive permit to conduct a field investigation as provided by 950 CMR 70.00.
  ⟨.definition, "Permittee", .yes, .no, "the members of a Research Team who receive permit to conduct a field investigation as provided by 950 CMR 70.00", [], (.fact "the members of a Research Team who receive permit to conduct a field investigation as provided by 950 CMR 70.00"), .review, 309448⟩,
  -- Permit Application means the form prepared by the State Archeologist to be used in order to request a permit as provided by 950 CMR 70.00 (see Appendix B).
  ⟨.definition, "Permit Application", .yes, .no, "the form prepared by the State Archeologist to be used in order to request a permit as provided by 950 CMR 70.00 (see Appendix B)", [], (.fact "the form prepared by the State Archeologist to be used in order to request a permit as provided by 950 CMR 70.00 (see Appendix B)"), .review, 309449⟩,
  -- Principal Investigator means the individual directly responsible for an archaeological field investigation.
  ⟨.definition, "Principal Investigator", .yes, .no, "the individual directly responsible for an archaeological field investigation", [], (.fact "the individual directly responsible for an archaeological field investigation"), .draft, 309450⟩,
  -- Reconnaissance Survey means a field investigation which entails small-scale archival and field research relative to the overall complexity of the target area and its resources, designed to provide a general impression of the area's archeological properties.
  ⟨.definition, "Reconnaissance Survey", .yes, .no, "a field investigation which entails small-scale archival and field research relative to the overall complexity of the target area and its resources, designed to provide a general impression of the area's archeological properties", [], (.fact "a field investigation which entails small-scale archival and field research relative to the overall complexity of the target area and its resources, designed to provide a general impression of the area's archeological properties"), .review, 309451⟩,
  -- Research Design means a plan outliningthe proposed approach to a Reconnaissance Survey, Intensive Survey, Site Examination Project or Data Recovery Project.
  ⟨.definition, "Research Design", .yes, .no, "a plan outliningthe proposed approach to a Reconnaissance Survey, Intensive Survey, Site Examination Project or Data Recovery Project", [], (.fact "a plan outliningthe proposed approach to a Reconnaissance Survey, Intensive Survey, Site Examination Project or Data Recovery Project"), .review, 309452⟩,
  -- Minimally, the research design should specify research questions, research methods, and some anticipated results of the study.
  ⟨.procedure, "Minimally, the research design", .yes, .no, "specify research questions, research methods, and some anticipated results of the study", [], (.fact "specify research questions, research methods, and some anticipated results of the study"), .review, 309453⟩,
  -- Research Team means the group of individuals who are scheduled in the Permit Application to participate in the Field Investigation.
  ⟨.definition, "Research Team", .yes, .no, "the group of individuals who are scheduled in the Permit Application to participate in the Field Investigation", [], (.fact "the group of individuals who are scheduled in the Permit Application to participate in the Field Investigation"), .draft, 309454⟩,
  -- Site means anyaboriginalmound,fort,earthwork,village, location, burial ground, historic or prehistoric ruin, quarry, cave or other location one hundred and fifty years old or more, which is or may be the source of valuable archeological data.
  ⟨.definition, "Site", .yes, .no, "anyaboriginalmound,fort,earthwork,village, location, burial ground, historic or prehistoric ruin, quarry, cave or other location one hundred and fifty years old or more, which is or may be the source of valuable archeological data", [], (.fact "anyaboriginalmound,fort,earthwork,village, location, burial ground, historic or prehistoric ruin, quarry, cave or other location one hundred and fifty years old or more, which is or may be the source of valuable archeological data"), .review, 309455⟩,
  -- Valuable archeological data means information that is significant to national, state or local historical or prehistorical research.
  ⟨.definition, "Valuable archeological data", .yes, .no, "information that is significant to national, state or local historical or prehistorical research", [], (.fact "information that is significant to national, state or local historical or prehistorical research"), .review, 309456⟩
]
def art17553p1 : Array Rule := #[
  -- An archeological site is the geographic locus of the material remains of human activity.
  ⟨.statement, "", .yes, .no, "An archeological site is the geographic locus of the material remains of human activity.", [], (.fact "An archeological site is the geographic locus of the material remains of human activity."), .nonoperative, 309457⟩,
  -- Site examination means an archeological field investigation at an archeological site which gives a preliminary definition of the size, data contents and spatial arrangement of artifacts and features for the purposes of assessing a site's integrity, research potential, and significance, and in order to make an opinion of the potential eligibility of the site for inclusion in the National Register.
  ⟨.definition, "Site examination", .yes, .no, "an archeological field investigation at an archeological site which gives a preliminary definition of the size, data contents and spatial arrangement of artifacts and features for the purposes of assessing a site's integrity, research potential, and significance, and in order to make an opinion of the potential eligibility of the site for inclusion in the National Register", [], (.fact "an archeological field investigation at an archeological site which gives a preliminary definition of the size, data contents and spatial arrangement of artifacts and features for the purposes of assessing a site's integrity, research potential, and significance, and in order to make an opinion of the potential eligibility of the site for inclusion in the National Register"), .review, 309458⟩,
  -- Special Permit means a permit issued by the State Archeologist to excavate human skeletal remains.
  ⟨.definition, "Special Permit", .yes, .no, "a permit issued by the State Archeologist to excavate human skeletal remains", [], (.fact "a permit issued by the State Archeologist to excavate human skeletal remains"), .draft, 309459⟩,
  -- Specimen means all relics, artifacts, remains, objects, or any other evidence of a historical, prehistorical, archeological, anthropologicalor paleontological nature 150 years old or more whichmay be found below or on the surface of the earth, and which have scientific, historical or archeological value, including but not limited to objects of antiquity, aboriginal, colonial or industrial relics, and archeological or paleontological samples.
  ⟨.definition, "Specimen", .yes, .no, "all relics, artifacts, remains, objects, or any other evidence of a historical, prehistorical, archeological, anthropologicalor paleontological nature 150 years old or more whichmay be found below or on the surface of the earth, and which have scientific, historical or archeological value, including but not limited to objects of antiquity, aboriginal, colonial or industrial relics, and archeological or paleontological samples", [], (.fact "all relics, artifacts, remains, objects, or any other evidence of a historical, prehistorical, archeological, anthropologicalor paleontological nature 150 years old or more whichmay be found below or on the surface of the earth, and which have scientific, historical or archeological value, including but not limited to objects of antiquity, aboriginal, colonial or industrial relics, and archeological or paleontological samples"), .review, 309460⟩,
  -- Summary Report means a report required as part of completion of a field investigation.
  ⟨.definition, "Summary Report", .yes, .no, "a report required as part of completion of a field investigation", [], (.fact "a report required as part of completion of a field investigation"), .draft, 309461⟩,
  -- U.S.G.S Quad means a 7½' topographic quadrangle of the United States Geological Survey.
  ⟨.definition, "U.S.G.S Quad", .yes, .no, "a 7½' topographic quadrangle of the United States Geological Survey", [], (.fact "a 7½' topographic quadrangle of the United States Geological Survey"), .draft, 309462⟩
]
def art17553 : Article := ⟨17553,"950 CMR 70.04",(art17553p0 ++ art17553p1)⟩

-- 950 CMR 70.10 https://www.mass.gov/regulations/950-CMR-7000-massachusetts-historical-commission
def art17554p0 : Array Rule := #[
  -- (1) Qualifications of the Research Team
  ⟨.statement, "", .yes, .no, "(1) Qualifications of the Research Team", [], (.fact "(1) Qualifications of the Research Team"), .nonoperative, 309463⟩,
  -- (a) The Research Team should consist of a group ofinvestigators whose cumulative professional backgrounds and experience will be appropriate to the proposed undertaking.
  ⟨.procedure, "The Research Team", .yes, .no, "consist of a group ofinvestigators whose cumulative professional backgrounds and experience will be appropriate to the proposed undertaking", [], (.fact "consist of a group ofinvestigators whose cumulative professional backgrounds and experience will be appropriate to the proposed undertaking"), .review, 309464⟩,
  -- The Research Team should assess the adequacy of its qualifications to meet the demands of the Research Design, and take steps to redress any deficiencies or inadequacieseitherbybringing in associates who have the needed qualifications, or by modifying the scope of the project.
  ⟨.procedure, "The Research Team", .yes, .no, "assess the adequacy of its qualifications to meet the demands of the Research Design, and take steps to redress any deficiencies or inadequacieseitherbybringing in associates who have the needed qualifications, or by modifying the scope of the project", [], (.fact "assess the adequacy of its qualifications to meet the demands of the Research Design, and take steps to redress any deficiencies or inadequacieseitherbybringing in associates who have the needed qualifications, or by modifying the scope of the project"), .review, 309465⟩,
  -- Research Teams will normally consist of a principal investigator, field supervisors, laboratory supervisors, field crew, laboratory crew, and professional consultants with a variety of academic backgrounds.
  ⟨.procedure, "Research Teams", .yes, .no, "normally consist of a principal investigator, field supervisors, laboratory supervisors, field crew, laboratory crew, and professional consultants with a variety of academic backgrounds", [], (.fact "normally consist of a principal investigator, field supervisors, laboratory supervisors, field crew, laboratory crew, and professional consultants with a variety of academic backgrounds"), .review, 309466⟩,
  -- Research Teams will normally be interdisciplinary in nature, and may include anthropologists, historic archeologists, prehistoric archeologists, industrial archeologists, technological historians, social historians, agricultural historians, historians, geologists, palynologists, ecologists, geographers, architectural historians, folklorists, pedologists, etc. as appropriate to the research design.
  ⟨.permission, "Research Teams will normally be interdisciplinary in nature, and", .yes, .no, "include anthropologists, historic archeologists, prehistoric archeologists, industrial archeologists, technological historians, social historians, agricultural historians, historians, geologists, palynologists, ecologists, geographers, architectural historians, folklorists, pedologists, etc. as appropriate to the research design", [], (.fact "include anthropologists, historic archeologists, prehistoric archeologists, industrial archeologists, technological historians, social historians, agricultural historians, historians, geologists, palynologists, ecologists, geographers, architectural historians, folklorists, pedologists, etc. as appropriate to the research design"), .draft, 309467⟩,
  -- Because archeological field investigations willdestroyarcheological properties, the Research Team should consist of individuals whose backgrounds in research, field work, and analysis will ensure careful and scientific recording of the non-renewable archeological properties.
  ⟨.procedure, "Because archeological field investigations willdestroyarcheological properties, the Research Team", .yes, .no, "consist of individuals whose backgrounds in research, field work, and analysis will ensure careful and scientific recording of the non-renewable archeological properties", [], (.fact "consist of individuals whose backgrounds in research, field work, and analysis will ensure careful and scientific recording of the non-renewable archeological properties"), .review, 309468⟩,
  -- (b) The Research Team should include one or more individuals who meet all of the following standards.
  ⟨.procedure, "The Research Team", .yes, .no, "include one or more individuals who meet all of the following standards", [], (.fact "include one or more individuals who meet all of the following standards"), .review, 309469⟩,
  -- (Note: Not all members of the Team need meet these standards): 1.
  ⟨.statement, "", .yes, .no, "(Note: Not all members of the Team need meet these standards): 1.", [], (.fact "(Note: Not all members of the Team need meet these standards): 1."), .nonoperative, 309470⟩,
  -- A graduate degree in archeology, anthropology, material culture studies or a closely related field;
  ⟨.statement, "", .yes, .no, "A graduate degree in archeology, anthropology, material culture studies or a closely related field;", [], (.fact "A graduate degree in archeology, anthropology, material culture studies or a closely related field;"), .nonoperative, 309471⟩,
  -- 2. At least 16 months of professional experience or specialized training in archeological field, laboratory or library research including: a. at least four months of field experience in general North American archeology;
  ⟨.statement, "", .yes, .no, "2. At least 16 months of professional experience or specialized training in archeological field, laboratory or library research including: a. at least four months of field experience in general North American archeology;", [⟨"At least 16 months",.ge,16,1,"month"⟩, ⟨"at least four months",.ge,4,1,"month"⟩], (.fact "2. At least 16 months of professional experience or specialized training in archeological field, laboratory or library research including: a. at least four months of field experience in general North American archeology;"), .nonoperative, 309472⟩,
  -- b. at least six months of experience in a supervisory role in northeastern archeology;
  ⟨.statement, "", .yes, .no, "b. at least six months of experience in a supervisory role in northeastern archeology;", [⟨"at least six months",.ge,6,1,"month"⟩], (.fact "b. at least six months of experience in a supervisory role in northeastern archeology;"), .nonoperative, 309473⟩,
  -- 3. At least six months field and laboratory experience in sites and specimens ofthe type and period of the site which is the object of study (i.e. six months experience in industrial archeology if the site is industrial;
  ⟨.statement, "", .yes, .no, "3. At least six months field and laboratory experience in sites and specimens ofthe type and period of the site which is the object of study (i.e. six months experience in industrial archeology if the site is industrial;", [⟨"At least six months",.ge,6,1,"month"⟩], (.fact "3. At least six months field and laboratory experience in sites and specimens ofthe type and period of the site which is the object of study (i.e. six months experience in industrial archeology if the site is industrial;"), .nonoperative, 309474⟩,
  -- six months experience in northeastern historical archeology if the site is historical;
  ⟨.statement, "", .yes, .no, "six months experience in northeastern historical archeology if the site is historical;", [], (.fact "six months experience in northeastern historical archeology if the site is historical;"), .nonoperative, 309475⟩,
  -- or six months experience in the prehistoric archeology of glaciated North America if the site is prehistoric).
  ⟨.statement, "", .yes, .no, "or six months experience in the prehistoric archeology of glaciated North America if the site is prehistoric).", [], (.fact "or six months experience in the prehistoric archeology of glaciated North America if the site is prehistoric)."), .nonoperative, 309476⟩,
  -- (2) Qualifications of the PrincipalInvestigator.
  ⟨.statement, "", .yes, .no, "(2) Qualifications of the PrincipalInvestigator.", [], (.fact "(2) Qualifications of the PrincipalInvestigator."), .nonoperative, 309477⟩,
  -- The Professional Qualifications required for a principal investigator to receive a permit to conduct an archeological field investigation are:
  ⟨.statement, "", .yes, .no, "The Professional Qualifications required for a principal investigator to receive a permit to conduct an archeological field investigation are:", [], (.fact "The Professional Qualifications required for a principal investigator to receive a permit to conduct an archeological field investigation are:"), .nonoperative, 309478⟩,
  -- (a) A graduate degree in an academic field which is appropriate for the needs of the Research Design;
  ⟨.statement, "", .yes, .no, "(a) A graduate degree in an academic field which is appropriate for the needs of the Research Design;", [], (.fact "(a) A graduate degree in an academic field which is appropriate for the needs of the Research Design;"), .nonoperative, 309479⟩,
  -- and (b) A demonstrated ability to carry research to completion evidenced by timely completion of thesis, research reports, field investigations carried out under previous permits, or similar documents.
  ⟨.statement, "", .yes, .no, "and (b) A demonstrated ability to carry research to completion evidenced by timely completion of thesis, research reports, field investigations carried out under previous permits, or similar documents.", [], (.fact "and (b) A demonstrated ability to carry research to completion evidenced by timely completion of thesis, research reports, field investigations carried out under previous permits, or similar documents."), .nonoperative, 309480⟩
]
def art17554 : Article := ⟨17554,"950 CMR 70.10",art17554p0⟩

-- 950 CMR 70.11 https://www.mass.gov/regulations/950-CMR-7000-massachusetts-historical-commission
def art17555p0 : Array Rule := #[
  -- (1) Non-Destructive Field Investigations: Individuals or Institutions who plan to conduct Non-Destructive Field Investigations do not require a permit from the State Archeologist.
  ⟨.statement, "", .yes, .no, "(1) Non-Destructive Field Investigations: Individuals or Institutions who plan to conduct Non-Destructive Field Investigations do not require a permit from the State Archeologist.", [], (.fact "(1) Non-Destructive Field Investigations: Individuals or Institutions who plan to conduct Non-Destructive Field Investigations do not require a permit from the State Archeologist."), .nonoperative, 309481⟩,
  -- However, the State Archeologist should receive written notice of the proposed Non-Destructive Field Investigation.
  ⟨.procedure, "However, the State Archeologist", .yes, .no, "receive written notice of the proposed Non-Destructive Field Investigation", [], (.fact "receive written notice of the proposed Non-Destructive Field Investigation"), .review, 309482⟩,
  -- Minimal standards for field investigation and reporting should be maintained.
  ⟨.procedure, "Minimal standards for field investigation and reporting", .yes, .no, "be maintained", [], (.fact "be maintained"), .review, 309483⟩,
  -- The State Archeologist will cooperate in the planning, conducting and reporting of Non-Destructive Field Investigations.
  ⟨.procedure, "The State Archeologist", .yes, .no, "cooperate in the planning, conducting and reporting of Non-Destructive Field Investigations", [], (.fact "cooperate in the planning, conducting and reporting of Non-Destructive Field Investigations"), .review, 309484⟩,
  -- Copies of the final report resulting from the field investigation, and site locational information which is revealed during the field investigation should be submitted to the State Archeologist.
  ⟨.procedure, "Copies of the final report resulting from the field investigation, and site locational information", (.fact "which is revealed during the field investigation"), .no, "be submitted to the State Archeologist", [], (.fact "be submitted to the State Archeologist"), .review, 309485⟩,
  -- (2) Destructive FieldInvestigations: Archeological Field Investigations are complex multi-disciplinary studies.
  ⟨.statement, "", .yes, .no, "(2) Destructive FieldInvestigations: Archeological Field Investigations are complex multi-disciplinary studies.", [], (.fact "(2) Destructive FieldInvestigations: Archeological Field Investigations are complex multi-disciplinary studies."), .nonoperative, 309486⟩,
  -- An application for a Permit to conduct anArcheological Field Investigation will be evaluated on the soundness of the research proposal and the qualifications of the Research Team to undertake the field investigation.
  ⟨.procedure, "An application for a Permit to conduct anArcheological Field Investigation", .yes, .no, "be evaluated on the soundness of the research proposal and the qualifications of the Research Team to undertake the field investigation", [], (.fact "be evaluated on the soundness of the research proposal and the qualifications of the Research Team to undertake the field investigation"), .review, 309487⟩,
  -- Applications for permits are (a) 950 CMR 70.11(2)(a) General Information,
  ⟨.statement, "", .yes, .no, "Applications for permits are (a) 950 CMR 70.11(2)(a) General Information,", [], (.fact "Applications for permits are (a) 950 CMR 70.11(2)(a) General Information,"), .nonoperative, 309488⟩,
  -- (b) 950 CMR 70.11(2)(b) Qualifications, and (c) 950 CMR 70.11(2)(c) Research Design.
  ⟨.statement, "", .yes, .no, "(b) 950 CMR 70.11(2)(b) Qualifications, and (c) 950 CMR 70.11(2)(c) Research Design.", [], (.fact "(b) 950 CMR 70.11(2)(b) Qualifications, and (c) 950 CMR 70.11(2)(c) Research Design."), .nonoperative, 309489⟩,
  -- A complete application for an archeological permit to conduct field investigation shall consist of:
  ⟨.construction, "A complete application for an archeological permit to conduct field investigation", .yes, .no, "consist of", [], (.fact "consist of"), .review, 309490⟩,
  -- (a) General Information: 1. A copy of the appropriate U.S.G.S quadrangle(s) with the project area clearly marked;
  ⟨.statement, "", .yes, .no, "(a) General Information: 1. A copy of the appropriate U.S.G.S quadrangle(s) with the project area clearly marked;", [], (.fact "(a) General Information: 1. A copy of the appropriate U.S.G.S quadrangle(s) with the project area clearly marked;"), .nonoperative, 309491⟩,
  -- 2. A completed and signed Permit Application (see Appendix B).
  ⟨.statement, "", .yes, .no, "2. A completed and signed Permit Application (see Appendix B).", [], (.fact "2. A completed and signed Permit Application (see Appendix B)."), .nonoperative, 309492⟩,
  -- (b) Qualifications: 1. A personnel chart which indicates the individuals who will be involved in the field investigation including the principal investigator, supervisors, crew and consultants.
  ⟨.procedure, "Qualifications: 1. A personnel chart", (.fact "which indicates the individuals who"), .no, "be involved in the field investigation including the principal investigator, supervisors, crew and consultants", [], (.fact "be involved in the field investigation including the principal investigator, supervisors, crew and consultants"), .review, 309493⟩,
  -- Curricula vitarum of key personnel should be included.
  ⟨.procedure, "Curricula vitarum of key personnel", .yes, .no, "be included", [], (.fact "be included"), .review, 309494⟩,
  -- 2. A project schedule which describes the amount and the nature ofeffort that individuals on the Research Team will expend during the field investigation.
  ⟨.purpose, "2. A project schedule", (.fact "which"), .no, "the amount and the nature ofeffort that individuals on the Research Team will expend during the field investigation", [], (.fact "the amount and the nature ofeffort that individuals on the Research Team will expend during the field investigation"), .review, 309495⟩,
  -- (c) Research Design: 1. A statement of purpose of the field investigation;
  ⟨.purpose, "Research Design: 1. A statement of", .yes, .no, "the field investigation", [], (.fact "the field investigation"), .review, 309496⟩,
  -- 2. A description of the documentary researchwork whichwillbe performed as a part of the field investigation;
  ⟨.statement, "", .yes, .no, "2. A description of the documentary researchwork whichwillbe performed as a part of the field investigation;", [], (.fact "2. A description of the documentary researchwork whichwillbe performed as a part of the field investigation;"), .nonoperative, 309497⟩,
  -- 3. A description and justification of the field methods and strategies which will be used as a part of the field investigation;
  ⟨.procedure, "3. A description and justification of the field methods and strategies", (.fact "which"), .no, "be used as a part of the field investigation", [], (.fact "be used as a part of the field investigation"), .review, 309498⟩,
  -- 4. A description of the laboratory tests and analyses which will be used as a part of the field investigation;
  ⟨.procedure, "4. A description of the laboratory tests and analyses", (.fact "which"), .no, "be used as a part of the field investigation", [], (.fact "be used as a part of the field investigation"), .review, 309499⟩,
  -- 5. A summary of the results expected from the field investigation;
  ⟨.statement, "", .yes, .no, "5. A summary of the results expected from the field investigation;", [], (.fact "5. A summary of the results expected from the field investigation;"), .nonoperative, 309500⟩,
  -- 6. A description of the report which will be prepared as a part of the field investigation;
  ⟨.procedure, "6. A description of the report", (.fact "which"), .no, "be prepared as a part of the field investigation", [], (.fact "be prepared as a part of the field investigation"), .review, 309501⟩,
  -- 7. A justification for the field investigation which describes why the archeological property should be disturbed at this time.
  ⟨.purpose, "7. A justification for the field investigation", (.fact "which"), .no, "why the archeological property should be disturbed at this time", [], (.fact "why the archeological property should be disturbed at this time"), .review, 309502⟩
]
def art17555 : Article := ⟨17555,"950 CMR 70.11",art17555p0⟩

-- 950 CMR 70.12 https://www.mass.gov/regulations/950-CMR-7000-massachusetts-historical-commission
def art17556p0 : Array Rule := #[
  -- (1) The State Archeologist shall review all Permit Applications.
  ⟨.duty, "The State Archeologist", .yes, .no, "review all Permit Applications", [], (.fact "review all Permit Applications"), .draft, 309503⟩,
  -- In reviewing the application, the State Archeologist shall consider the adequacy of the Research Design, the adequacy of the Research Team vis a vis the Research Design, the past performance of the PrincipalInvestigator, and the justification for the use of the archeological property.
  ⟨.duty, "In reviewing the application, the State Archeologist", .yes, .no, "consider the adequacy of the Research Design, the adequacy of the Research Team vis a vis the Research Design, the past performance of the PrincipalInvestigator, and the justification for the use of the archeological property", [], (.fact "consider the adequacy of the Research Design, the adequacy of the Research Team vis a vis the Research Design, the past performance of the PrincipalInvestigator, and the justification for the use of the archeological property"), .review, 309504⟩,
  -- (2) Upon receipt of a Permit Application, the State Archeologist will review the application and supporting documentation, and will inform the applicant in writing within ten working days whether the application is complete.
  ⟨.procedure, "the State Archeologist", (.fact "Upon receipt of a Permit Application"), .no, "review the application and supporting documentation, and will inform the applicant in writing within ten working days whether the application is complete", [⟨"within ten working days",.le,10,1,"working day"⟩], (.fact "review the application and supporting documentation, and will inform the applicant in writing within ten working days whether the application is complete"), .review, 309505⟩,
  -- The State Archeologist will review and act upon complete permit applications without delay.
  ⟨.procedure, "The State Archeologist", (.fact "upon complete permit applications without delay"), .no, "review and act", [], (.fact "review and act"), .review, 309506⟩,
  -- Every reasonableeffortshall be made to either grant or deny a permit within 20 working days.
  ⟨.statement, "", .yes, .no, "Every reasonableeffortshall be made to either grant or deny a permit within 20 working days.", [], (.fact "Every reasonableeffortshall be made to either grant or deny a permit within 20 working days."), .nonoperative, 309507⟩,
  -- Unless the State Archeologist denies a permit within 60 days after receipt of a Complete Permit Application, the permit will be considered granted.
  ⟨.procedure, "the permit", .yes, (.fact "Unless the State Archeologist denies a permit within 60 days after receipt of a Complete Permit Application"), "be considered granted", [⟨"within 60 days",.le,60,1,"day"⟩], (.fact "be considered granted"), .review, 309508⟩,
  -- (3) When the State Archeologist denies an applicant a permit to conduct a field investigation she/he shall issue a written statement describingthe deficiencies inthe Permit Applicationand the reasons for denial of permit.
  ⟨.duty, "", (.fact "When the State Archeologist denies an applicant a permit to conduct a field investigation she/he"), .no, "issue a written statement describingthe deficiencies inthe Permit Applicationand the reasons for denial of permit", [], (.fact "issue a written statement describingthe deficiencies inthe Permit Applicationand the reasons for denial of permit"), .review, 309509⟩,
  -- (4) An applicant may appeal a denial of a permit by the State Archaeologist by filing a Notice of Appeal with the Massachusetts Historical Commission within 21 days.
  ⟨.permission, "An applicant", .yes, .no, "appeal a denial of a permit by the State Archaeologist by filing a Notice of Appeal with the Massachusetts Historical Commission within 21 days", [⟨"within 21 days",.le,21,1,"day"⟩], (.fact "appeal a denial of a permit by the State Archaeologist by filing a Notice of Appeal with the Massachusetts Historical Commission within 21 days"), .review, 309510⟩,
  -- The Commission may appoint a Hearing Officer to conduct a hearing and may base its decision on the report of the Hearing Officer.
  ⟨.permission, "The Commission", .yes, .no, "appoint a Hearing Officer to conduct a hearing and may base its decision on the report of the Hearing Officer", [], (.fact "appoint a Hearing Officer to conduct a hearing and may base its decision on the report of the Hearing Officer"), .review, 309511⟩,
  -- Although M.G.L. c. 30A, § 9 does not require application of the Standard Adjudicatory Rules of Practice and Procedure, 801 CMR 1.00, because the Commission is not an agency "within the executive offices", nevertheless the Formal Rules, 801 CMR 1.01, shall apply to all Commission adjudicatory proceedings.
  ⟨.construction, "Although M.G.L. c. 30A, § 9 does not require application of the Standard Adjudicatory Rules of Practice and Procedure, 801 CMR 1.00, because the Commission is not an agency \"within the executive offices\", nevertheless the Formal Rules, 801 CMR 1.01", .yes, .no, "apply to all Commission adjudicatory proceedings", [], (.fact "apply to all Commission adjudicatory proceedings"), .review, 309512⟩
]
def art17556 : Article := ⟨17556,"950 CMR 70.12",art17556p0⟩

-- 950 CMR 70.13 https://www.mass.gov/regulations/950-CMR-7000-massachusetts-historical-commission
def art17557p0 : Array Rule := #[
  -- An archeologist performing field investigation under permit as provided by M.G.L. c. 9, § 27C, either as a principal investigator or a member of a research team, has a responsibility to attempt to design and conduct projects that will add to our understanding of past cultures and/or that will develop better theories, methods, or techniques for interpreting the archeological record, while causingminimum attrition of the resource base.
  ⟨.procedure, "An archeologist performing field investigation under permit as provided by M.G.L. c. 9, § 27C, either as a principal investigator or a member of a research team, has a responsibility to attempt to design and conduct projects", (.fact "that"), .no, "add to our understanding of past cultures and/or that will develop better theories, methods, or techniques for interpreting the archeological record, while causingminimum attrition of the resource base", [], (.fact "add to our understanding of past cultures and/or that will develop better theories, methods, or techniques for interpreting the archeological record, while causingminimum attrition of the resource base"), .review, 309513⟩,
  -- (1) The permittee has a responsibility to prepare adequately for any research project.
  ⟨.statement, "", .yes, .no, "(1) The permittee has a responsibility to prepare adequately for any research project.", [], (.fact "(1) The permittee has a responsibility to prepare adequately for any research project."), .nonoperative, 309514⟩,
  -- The permittee shall: (a) Assess the adequacy of her/his qualifications for the demands of the project, and minimize inadequacies by acquiring additional expertise, by bringing in associates with the needed qualifications, or by modifying the scope of the project;
  ⟨.duty, "The permittee", .yes, .no, "(a) Assess the adequacy of her/his qualifications for the demands of the project, and minimize inadequacies by acquiring additional expertise, by bringing in associates with the needed qualifications, or by modifying the scope of the project", [], (.fact "(a) Assess the adequacy of her/his qualifications for the demands of the project, and minimize inadequacies by acquiring additional expertise, by bringing in associates with the needed qualifications, or by modifying the scope of the project"), .review, 309515⟩,
  -- (b) Be well informed about relevant previous research;
  ⟨.statement, "", .yes, .no, "(b) Be well informed about relevant previous research;", [], (.fact "(b) Be well informed about relevant previous research;"), .nonoperative, 309516⟩,
  -- (c) Develop a scientific plan of research which specifies the objectives of the project, takes into account previous relevant research, employs a suitable methodology, and provides for economical use of the resource base consistent with the objectives of the project;
  ⟨.purpose, "Develop a scientific plan of research", (.fact "which specifies the objectives of the project, takes into account previous relevant research, employs a suitable methodology, and"), .no, "economical use of the resource base consistent with the objectives of the project", [], (.fact "economical use of the resource base consistent with the objectives of the project"), .review, 309517⟩,
  -- (d) Ensure the availability of adequate staff and support facilities to carry the project to completion, and of adequate curatorial facilities for specimens and records.
  ⟨.statement, "", .yes, .no, "(d) Ensure the availability of adequate staff and support facilities to carry the project to completion, and of adequate curatorial facilities for specimens and records.", [], (.fact "(d) Ensure the availability of adequate staff and support facilities to carry the project to completion, and of adequate curatorial facilities for specimens and records."), .nonoperative, 309518⟩,
  -- (2) In conducting research, the permittee shall follow her/his scientific research design, except to the extent that unforeseencircumstanceswarrant its modification.
  ⟨.duty, "In conducting research, the permittee", .yes, (.fact "except to the extent that unforeseencircumstanceswarrant its modification"), "follow her/his scientific research design", [], (.fact "follow her/his scientific research design"), .draft, 309519⟩,
  -- The permittee shall consult withtheState Archeologist in order to modify significantly the research design.
  ⟨.duty, "The permittee", .yes, .no, "consult withtheState Archeologist in order to modify significantly the research design", [], (.fact "consult withtheState Archeologist in order to modify significantly the research design"), .draft, 309520⟩,
  -- (3) Procedures for field investigation shall meet the following minimal standards:
  ⟨.duty, "Procedures for field investigation", .yes, .no, "meet the following minimal standards", [], (.fact "meet the following minimal standards"), .review, 309521⟩,
  -- (a) If specimens are collected, a system for identifying and recordingtheir proveniences must be maintained;
  ⟨.duty, "a system for identifying and recordingtheir proveniences", (.fact "If specimens are collected"), .no, "be maintained", [], (.fact "be maintained"), .review, 309522⟩,
  -- (b) Uncollected entities suchasenvironmentalor cultural features, depositional strata, and the like, must be fully and accurately recorded by appropriate means, and their locations recorded;
  ⟨.duty, "Uncollected entities suchasenvironmentalor cultural features, depositional strata, and the like", .yes, .no, "be fully and accurately recorded by appropriate means, and their locations recorded", [], (.fact "be fully and accurately recorded by appropriate means, and their locations recorded"), .review, 309523⟩,
  -- (c) If fragile specimens are uncovered or removed from their depositional contexts, the permittee shall provide appropriate conservation services in order to preserve or minimize deterioration of the specimens.
  ⟨.duty, "the permittee", (.fact "If fragile specimens are uncovered or removed from their depositional contexts"), .no, "provide appropriate conservation services in order to preserve or minimize deterioration of the specimens", [], (.fact "provide appropriate conservation services in order to preserve or minimize deterioration of the specimens"), .review, 309524⟩,
  -- (d) The methods employed in data collectionmust be fullyand accurately described.
  ⟨.statement, "", .yes, .no, "(d) The methods employed in data collectionmust be fullyand accurately described.", [], (.fact "(d) The methods employed in data collectionmust be fullyand accurately described."), .nonoperative, 309525⟩,
  -- Significant stratigraphic and/or associational relationships among artifacts, other specimens, and cultural and environmental features must also be fully and accurately recorded;
  ⟨.duty, "Significant stratigraphic and/or associational relationships among artifacts, other specimens, and cultural and environmental features", .yes, .no, "also be fully and accurately recorded", [], (.fact "also be fully and accurately recorded"), .review, 309526⟩,
  -- (e) All records should be intelligible to other archeologists.
  ⟨.procedure, "All records", .yes, .no, "be intelligible to other archeologists", [], (.fact "be intelligible to other archeologists"), .review, 309527⟩,
  -- If terms lacking commonly held referents are used, they should be clearly defined;
  ⟨.procedure, "they", (.fact "If terms lacking commonly held referents are used"), .no, "be clearly defined", [], (.fact "be clearly defined"), .review, 309528⟩,
  -- (f) Insofar as possible, the interests of other researchers should be considered.
  ⟨.procedure, "Insofar as possible, the interests of other researchers", .yes, .no, "be considered", [], (.fact "be considered"), .review, 309529⟩,
  -- (4) During accessioning, analysis and storage of specimens and records in the laboratory, the permitteeshalltake precautions to ensure that correlations between the specimens and thefield records are maintained, so that provenience, contextualrelationshipsand the like are not confused or obscured.
  ⟨.statement, "", .yes, .no, "(4) During accessioning, analysis and storage of specimens and records in the laboratory, the permitteeshalltake precautions to ensure that correlations between the specimens and thefield records are maintained, so that provenience, contextualrelationshipsand the like are not confused or obscured.", [], (.fact "(4) During accessioning, analysis and storage of specimens and records in the laboratory, the permitteeshalltake precautions to ensure that correlations between the specimens and thefield records are maintained, so that provenience, contextualrelationshipsand the like are not confused or obscured."), .nonoperative, 309530⟩,
  -- (5) Specimens and research records resulting from a project shall be deposited at an institution with permanent curatorial facilities.
  ⟨.duty, "Specimens and research records resulting from a project", .yes, .no, "be deposited at an institution with permanent curatorial facilities", [], (.fact "be deposited at an institution with permanent curatorial facilities"), .review, 309531⟩,
  -- The State Archeologist shall keep a record of the disposition of collections resulting from field investigations conducted under permit.
  ⟨.duty, "The State Archeologist", .yes, .no, "keep a record of the disposition of collections resulting from field investigations conducted under permit", [], (.fact "keep a record of the disposition of collections resulting from field investigations conducted under permit"), .draft, 309532⟩,
  -- (6) The Permittee shall disseminate the results of his/her research to the appropriate constituencies withreasonable dispatch.
  ⟨.duty, "The Permittee", .yes, .no, "disseminate the results of his/her research to the appropriate constituencies withreasonable dispatch", [], (.fact "disseminate the results of his/her research to the appropriate constituencies withreasonable dispatch"), .draft, 309533⟩,
  -- The usual period of performance for completionofa field investigationand the submission of a summary report will be one year, unless otherwise specified in the permit.
  ⟨.procedure, "The usual period of performance for completionofa field investigationand the submission of a summary report", .yes, (.fact "unless otherwise specified in the permit"), "be one year", [], (.fact "be one year"), .review, 309534⟩,
  -- (7) Site locational information revealed during field investigations under permit provided by M.G.L. 9, § 27C is confidential between the permittee and the State Archeologist.
  ⟨.statement, "", .yes, .no, "(7) Site locational information revealed during field investigations under permit provided by M.G.L. 9, § 27C is confidential between the permittee and the State Archeologist.", [], (.fact "(7) Site locational information revealed during field investigations under permit provided by M.G.L. 9, § 27C is confidential between the permittee and the State Archeologist."), .nonoperative, 309535⟩,
  -- The State Archeologist may use his/her discretion in revealing site locations to appropriate individuals.
  ⟨.permission, "The State Archeologist", .yes, .no, "use his/her discretion in revealing site locations to appropriate individuals", [], (.fact "use his/her discretion in revealing site locations to appropriate individuals"), .draft, 309536⟩
]
def art17557p1 : Array Rule := #[
  -- (8) Violation of the Standards for Field Investigation is grounds for revocation of a permit to conduct archeological field investigation.
  ⟨.statement, "", .yes, .no, "(8) Violation of the Standards for Field Investigation is grounds for revocation of a permit to conduct archeological field investigation.", [], (.fact "(8) Violation of the Standards for Field Investigation is grounds for revocation of a permit to conduct archeological field investigation."), .nonoperative, 309537⟩
]
def art17557 : Article := ⟨17557,"950 CMR 70.13",(art17557p0 ++ art17557p1)⟩

-- 950 CMR 70.14 https://www.mass.gov/regulations/950-CMR-7000-massachusetts-historical-commission
def art17558p0 : Array Rule := #[
  -- Archeologicalfield investigations shall be conducted with the objectofdisseminatingtheknowledge gained by the investigation.
  ⟨.duty, "Archeologicalfield investigations", .yes, .no, "be conducted with the objectofdisseminatingtheknowledge gained by the investigation", [], (.fact "be conducted with the objectofdisseminatingtheknowledge gained by the investigation"), .review, 309538⟩,
  -- Two copies of the summary report of the field investigation, containing relevant maps, documents, drawings and photographsshallbesubmitted to the MHC, within the period of time specified in the permit after consultation between the applicant and the State Archeologist.
  ⟨.statement, "", .yes, .no, "Two copies of the summary report of the field investigation, containing relevant maps, documents, drawings and photographsshallbesubmitted to the MHC, within the period of time specified in the permit after consultation between the applicant and the State Archeologist.", [], (.fact "Two copies of the summary report of the field investigation, containing relevant maps, documents, drawings and photographsshallbesubmitted to the MHC, within the period of time specified in the permit after consultation between the applicant and the State Archeologist."), .nonoperative, 309539⟩,
  -- (1) Inventory Forms (see Appendix A) shall be completed, insofar as possible, for each site encountered during field investigations performed under permit by the State Archeologist.
  ⟨.duty, "Inventory Forms (see Appendix A)", .yes, .no, "be completed, insofar as possible, for each site encountered during field investigations performed under permit by the State Archeologist", [], (.fact "be completed, insofar as possible, for each site encountered during field investigations performed under permit by the State Archeologist"), .review, 309540⟩,
  -- (2) At a minimum, summary reports for reconnaissance and intensive surveys should include:
  ⟨.procedure, "At a minimum, summary reports for reconnaissance and intensive surveys", .yes, .no, "include", [], (.fact "include"), .review, 309541⟩,
  -- (a) A description of the area; (b) A description and justification of the research design, methodology and research techniques used;
  ⟨.statement, "", .yes, .no, "(a) A description of the area; (b) A description and justification of the research design, methodology and research techniques used;", [], (.fact "(a) A description of the area; (b) A description and justification of the research design, methodology and research techniques used;"), .nonoperative, 309542⟩,
  -- (c) A U.S.G.S. quadrangle, orrelevantportion(s) of U.S.G.S. quadrangle(s), with the project and investigation areas marked;
  ⟨.statement, "", .yes, .no, "(c) A U.S.G.S. quadrangle, orrelevantportion(s) of U.S.G.S. quadrangle(s), with the project and investigation areas marked;", [], (.fact "(c) A U.S.G.S. quadrangle, orrelevantportion(s) of U.S.G.S. quadrangle(s), with the project and investigation areas marked;"), .nonoperative, 309543⟩,
  -- (d) More precise maps showing the project area, locations of fieldwork and areas of known and expected archeological resources;
  ⟨.statement, "", .yes, .no, "(d) More precise maps showing the project area, locations of fieldwork and areas of known and expected archeological resources;", [], (.fact "(d) More precise maps showing the project area, locations of fieldwork and areas of known and expected archeological resources;"), .nonoperative, 309544⟩,
  -- (e) A description of the known and expected archeological properties and their potential or known eligibility for the National Register;
  ⟨.statement, "", .yes, .no, "(e) A description of the known and expected archeological properties and their potential or known eligibility for the National Register;", [], (.fact "(e) A description of the known and expected archeological properties and their potential or known eligibility for the National Register;"), .nonoperative, 309545⟩,
  -- (f) Quantitative and qualitative summaries of artifacts and features recovered during a field investigation;
  ⟨.statement, "", .yes, .no, "(f) Quantitative and qualitative summaries of artifacts and features recovered during a field investigation;", [], (.fact "(f) Quantitative and qualitative summaries of artifacts and features recovered during a field investigation;"), .nonoperative, 309546⟩,
  -- (g) A complete listing of sources, including individuals, records and literature, which were consulted during the field investigation;
  ⟨.statement, "", .yes, .no, "(g) A complete listing of sources, including individuals, records and literature, which were consulted during the field investigation;", [], (.fact "(g) A complete listing of sources, including individuals, records and literature, which were consulted during the field investigation;"), .nonoperative, 309547⟩,
  -- (h) Photographs of visible cultural features or structures.
  ⟨.statement, "", .yes, .no, "(h) Photographs of visible cultural features or structures.", [], (.fact "(h) Photographs of visible cultural features or structures."), .nonoperative, 309548⟩,
  -- (3) At a minimum, a summary report for a Site Examination level Field Investigation should include:
  ⟨.procedure, "At a minimum, a summary report for a Site Examination level Field Investigation", .yes, .no, "include", [], (.fact "include"), .review, 309549⟩,
  -- (a) A description of the project and U.S.G.S. quadrangle showing the investigation area;
  ⟨.statement, "", .yes, .no, "(a) A description of the project and U.S.G.S. quadrangle showing the investigation area;", [], (.fact "(a) A description of the project and U.S.G.S. quadrangle showing the investigation area;"), .nonoperative, 309550⟩,
  -- (b) A more precise map showing the locations of fieldwork and known sites;
  ⟨.statement, "", .yes, .no, "(b) A more precise map showing the locations of fieldwork and known sites;", [], (.fact "(b) A more precise map showing the locations of fieldwork and known sites;"), .nonoperative, 309551⟩,
  -- (c) Maps of the site areas showing specific testing locations;
  ⟨.statement, "", .yes, .no, "(c) Maps of the site areas showing specific testing locations;", [], (.fact "(c) Maps of the site areas showing specific testing locations;"), .nonoperative, 309552⟩,
  -- (d) A description and justification of the researchdesignincludingspecific mentionofthe survey, excavation and laboratory methodologies and techniques;
  ⟨.statement, "", .yes, .no, "(d) A description and justification of the researchdesignincludingspecific mentionofthe survey, excavation and laboratory methodologies and techniques;", [], (.fact "(d) A description and justification of the researchdesignincludingspecific mentionofthe survey, excavation and laboratory methodologies and techniques;"), .nonoperative, 309553⟩,
  -- (e) A list and justification of the sites suggested as eligible for the National Register;
  ⟨.statement, "", .yes, .no, "(e) A list and justification of the sites suggested as eligible for the National Register;", [], (.fact "(e) A list and justification of the sites suggested as eligible for the National Register;"), .nonoperative, 309554⟩,
  -- (f) A list and justification of the sites considered not eligible for the National Register;
  ⟨.statement, "", .yes, .no, "(f) A list and justification of the sites considered not eligible for the National Register;", [], (.fact "(f) A list and justification of the sites considered not eligible for the National Register;"), .nonoperative, 309555⟩,
  -- (g) A description of the spatial, contextual and structural characteristics, and present condition of each site which was located and examined;
  ⟨.statement, "", .yes, .no, "(g) A description of the spatial, contextual and structural characteristics, and present condition of each site which was located and examined;", [], (.fact "(g) A description of the spatial, contextual and structural characteristics, and present condition of each site which was located and examined;"), .nonoperative, 309556⟩,
  -- (h) A quantitative and qualitative summary of the artifacts and features found at each site;
  ⟨.statement, "", .yes, .no, "(h) A quantitative and qualitative summary of the artifacts and features found at each site;", [], (.fact "(h) A quantitative and qualitative summary of the artifacts and features found at each site;"), .nonoperative, 309557⟩,
  -- (i) A description and justification of the method and intensity of investigation at each site;
  ⟨.statement, "", .yes, .no, "(i) A description and justification of the method and intensity of investigation at each site;", [], (.fact "(i) A description and justification of the method and intensity of investigation at each site;"), .nonoperative, 309558⟩,
  -- (j) Photographs and sketch maps of each site;
  ⟨.statement, "", .yes, .no, "(j) Photographs and sketch maps of each site;", [], (.fact "(j) Photographs and sketch maps of each site;"), .nonoperative, 309559⟩,
  -- (k) A summary of previous investigations, if any, at each site including the date(s), organization(s) and reference(s);
  ⟨.statement, "", .yes, .no, "(k) A summary of previous investigations, if any, at each site including the date(s), organization(s) and reference(s);", [], (.fact "(k) A summary of previous investigations, if any, at each site including the date(s), organization(s) and reference(s);"), .nonoperative, 309560⟩,
  -- (l) A discussion of the known and expected artifact and feature categories at each site and their known or potential research value;
  ⟨.statement, "", .yes, .no, "(l) A discussion of the known and expected artifact and feature categories at each site and their known or potential research value;", [], (.fact "(l) A discussion of the known and expected artifact and feature categories at each site and their known or potential research value;"), .nonoperative, 309561⟩
]
def art17558p1 : Array Rule := #[
  -- (m) A summary explicitly outlining how the known or expected materials can contribute to the investigation of research topics important in prehistory or history.
  ⟨.statement, "", .yes, .no, "(m) A summary explicitly outlining how the known or expected materials can contribute to the investigation of research topics important in prehistory or history.", [], (.fact "(m) A summary explicitly outlining how the known or expected materials can contribute to the investigation of research topics important in prehistory or history."), .nonoperative, 309562⟩,
  -- (4) Additions or deletions to the information which should be included in a summary report will be developed by the Permittee in consultation with and with the approval of the State Archeologist.
  ⟨.procedure, "Additions or deletions to the information", (.fact "which"), .no, "be included in a summary report will be developed by the Permittee in consultation with and with the approval of the State Archeologist", [], (.fact "be included in a summary report will be developed by the Permittee in consultation with and with the approval of the State Archeologist"), .review, 309563⟩,
  -- (5) Report standards and inclusions for summarizing results of Data Recovery Projects will be developed on a project by project basis by the Permittee in consultation with the State Archeologist.
  ⟨.procedure, "Report standards and inclusions for summarizing results of Data Recovery Projects", .yes, .no, "be developed on a project by project basis by the Permittee in consultation with the State Archeologist", [], (.fact "be developed on a project by project basis by the Permittee in consultation with the State Archeologist"), .review, 309564⟩
]
def art17558 : Article := ⟨17558,"950 CMR 70.14",(art17558p0 ++ art17558p1)⟩

-- 950 CMR 70.20 https://www.mass.gov/regulations/950-CMR-7000-massachusetts-historical-commission
def art17559p0 : Array Rule := #[
  -- (1) No permittee conducting field investigation under permit as provided by 950 CMR 70.00 shall be authorized to excavate human skeletal remains.
  ⟨.ban, "permittee conducting field investigation under permit as provided by 950 CMR 70.00", .yes, .no, "be authorized to excavate human skeletal remains", [], (.fact "be authorized to excavate human skeletal remains"), .review, 309565⟩,
  -- The provisions of 950 CMR 70.20 do not supersede other legislative and regulatory requirements regarding the discovery, reporting, excavation or reinterrment of human skeletal remains.
  ⟨.statement, "", .yes, .no, "The provisions of 950 CMR 70.20 do not supersede other legislative and regulatory requirements regarding the discovery, reporting, excavation or reinterrment of human skeletal remains.", [], (.fact "The provisions of 950 CMR 70.20 do not supersede other legislative and regulatory requirements regarding the discovery, reporting, excavation or reinterrment of human skeletal remains."), .nonoperative, 309566⟩,
  -- (2) Human skeletal remains shall be excavated only after securing a Special Permit from the State Archeologist.
  ⟨.duty, "Human skeletal remains", .yes, .no, "be excavated only after securing a Special Permit from the State Archeologist", [], (.fact "be excavated only after securing a Special Permit from the State Archeologist"), .review, 309567⟩,
  -- The State Archeologist shall issue a Special Permit only if the remains are imminently and irrevocablythreatened by non-archeological activities.
  ⟨.duty, "The State Archeologist", (.fact "only if the remains are imminently and irrevocablythreatened by non-archeological activities"), .no, "issue a Special Permit", [], (.fact "issue a Special Permit"), .review, 309568⟩,
  -- Avoidance of burials and preservation in situ are preferred alternatives.
  ⟨.statement, "", .yes, .no, "Avoidance of burials and preservation in situ are preferred alternatives.", [], (.fact "Avoidance of burials and preservation in situ are preferred alternatives."), .nonoperative, 309569⟩
]
def art17559 : Article := ⟨17559,"950 CMR 70.20",art17559p0⟩

-- 950 CMR 70.30 https://www.mass.gov/regulations/950-CMR-7000-massachusetts-historical-commission
def art17560p0 : Array Rule := #[
  -- (1) Any person, corporation, or authority of the Commonwealth or any of its political subdivisions who shall conduct field investigations on land owned or controlled by the Commonwealth, its agencies, or any political subdivisions thereof, or in which the Commonwealth has an interest, without first obtaining a permit thereof as provided by M.G.L. c. 9, § 27C shall be guilty of a misdemeanor and shall be punished by a fine of not more than $500 or by imprisonment for not more than six months.
  ⟨.duty, "Any person, corporation, or authority of the Commonwealth or any of its political subdivisions", (.fact "who"), .no, "conduct field investigations on land owned or controlled by the Commonwealth, its agencies, or any political subdivisions thereof, or in which the Commonwealth has an interest, without first obtaining a permit thereof as provided by M.G.L. c. 9, § 27C shall be guilty of a misdemeanor and shall be punished by a fine of not more than $500 or by imprisonment for not more than six months", [⟨"not more than $500",.le,500,1,"dollar"⟩, ⟨"not more than six months",.le,6,1,"month"⟩], (.fact "conduct field investigations on land owned or controlled by the Commonwealth, its agencies, or any political subdivisions thereof, or in which the Commonwealth has an interest, without first obtaining a permit thereof as provided by M.G.L. c. 9, § 27C shall be guilty of a misdemeanor and shall be punished by a fine of not more than $500 or by imprisonment for not more than six months"), .review, 309570⟩,
  -- (2) Any person, corporation, agency or authority of the Commonwealth who shall appropriate, deface, destroy or otherwise alter any site, specimen or landmark except in the course of activities authorized under permit as provided by M.G.L. c. 9, § 27C, shall be guilty of a misdemeanor and shall be punished by a fine of not more than $500 or by imprisonment for not more than six months.
  ⟨.duty, "Any person, corporation, agency or authority of the Commonwealth", (.fact "who"), (.fact "except in the course of activities authorized under permit as provided by M.G.L. c. 9, § 27C, shall be guilty of a misdemeanor and shall be punished by a fine of not more than $500 or by imprisonment for not more than six months"), "appropriate, deface, destroy or otherwise alter any site, specimen or landmark", [⟨"not more than $500",.le,500,1,"dollar"⟩, ⟨"not more than six months",.le,6,1,"month"⟩], (.fact "appropriate, deface, destroy or otherwise alter any site, specimen or landmark"), .review, 309571⟩,
  -- All specimens, objects and materials collected or excavated in violation of 950 CMR 70.30 shall be forfeited to the Commonwealth.
  ⟨.duty, "All specimens, objects and materials collected or excavated in violation of 950 CMR 70.30", .yes, .no, "be forfeited to the Commonwealth", [], (.fact "be forfeited to the Commonwealth"), .review, 309572⟩
]
def art17560 : Article := ⟨17560,"950 CMR 70.30",art17560p0⟩

-- 950 CMR 70.91 https://www.mass.gov/regulations/950-CMR-7000-massachusetts-historical-commission
def art17562p0 : Array Rule := #[
  -- APPENDIX B COMMONWEALTH OF MASSACHUSETTS SECRETARY OF STATE: MASSACHUSETTS HISTORICAL COMMISSION PERMIT APPLICATION: ARCHEOLOGICAL FIELD INVESTIGATION A.
  ⟨.statement, "", .yes, .no, "APPENDIX B COMMONWEALTH OF MASSACHUSETTS SECRETARY OF STATE: MASSACHUSETTS HISTORICAL COMMISSION PERMIT APPLICATION: ARCHEOLOGICAL FIELD INVESTIGATION A.", [], (.fact "APPENDIX B COMMONWEALTH OF MASSACHUSETTS SECRETARY OF STATE: MASSACHUSETTS HISTORICAL COMMISSION PERMIT APPLICATION: ARCHEOLOGICAL FIELD INVESTIGATION A."), .nonoperative, 309573⟩,
  -- General Information Pursuant to M.G.L. c. 9 § 27C and according to the regulations outlined in 950 CMR 70.00, a permit to conduct a field investigation is hereby requested.
  ⟨.statement, "", .yes, .no, "General Information Pursuant to M.G.L. c. 9 § 27C and according to the regulations outlined in 950 CMR 70.00, a permit to conduct a field investigation is hereby requested.", [], (.fact "General Information Pursuant to M.G.L. c. 9 § 27C and according to the regulations outlined in 950 CMR 70.00, a permit to conduct a field investigation is hereby requested."), .nonoperative, 309574⟩,
  -- 1. Name 2. Institution/Address 3. Project Location 4.
  ⟨.statement, "", .yes, .no, "1. Name 2. Institution/Address 3. Project Location 4.", [], (.fact "1. Name 2. Institution/Address 3. Project Location 4."), .nonoperative, 309575⟩,
  -- Town 5. Attach a copy of a U.S.G.S. quadrangle with the project area clearly marked.
  ⟨.statement, "", .yes, .no, "Town 5. Attach a copy of a U.S.G.S. quadrangle with the project area clearly marked.", [], (.fact "Town 5. Attach a copy of a U.S.G.S. quadrangle with the project area clearly marked."), .nonoperative, 309576⟩,
  -- 6. Property Owner(s) 7. The applicant affirms that the owner has been notified and has agreed that the applicant may perform the proposed field investigation.
  ⟨.permission, "6. Property Owner(s) 7. The applicant affirms", (.fact "that the owner has been notified and has agreed that the applicant"), .no, "perform the proposed field investigation", [], (.fact "perform the proposed field investigation"), .review, 309577⟩,
  -- 8. The proposed field investigation is for a: a.
  ⟨.statement, "", .yes, .no, "8. The proposed field investigation is for a: a.", [], (.fact "8. The proposed field investigation is for a: a."), .nonoperative, 309578⟩,
  -- Reconnaissance Survey (circle one) b.
  ⟨.statement, "", .yes, .no, "Reconnaissance Survey (circle one) b.", [], (.fact "Reconnaissance Survey (circle one) b."), .nonoperative, 309579⟩,
  -- Intensive Survey c. Site Examination d.
  ⟨.statement, "", .yes, .no, "Intensive Survey c. Site Examination d.", [], (.fact "Intensive Survey c. Site Examination d."), .nonoperative, 309580⟩,
  -- Data Recovery B. Professional Qualifications 1.
  ⟨.statement, "", .yes, .no, "Data Recovery B. Professional Qualifications 1.", [], (.fact "Data Recovery B. Professional Qualifications 1."), .nonoperative, 309581⟩,
  -- Attach a personnel chart and project schedule as described in 950 CMR 70.11(2)(b).
  ⟨.statement, "", .yes, .no, "Attach a personnel chart and project schedule as described in 950 CMR 70.11(2)(b).", [], (.fact "Attach a personnel chart and project schedule as described in 950 CMR 70.11(2)(b)."), .nonoperative, 309582⟩,
  -- 2. Include copies of curricula vitarum of key personnel (unless already on file with the State Archeologist.) C. Research Design 1.
  ⟨.inclusion, "2", .yes, (.fact "unless already on file with the State Archeologist.) C. Research Design 1"), "copies of curricula vitarum of key personnel (", [], (.fact "copies of curricula vitarum of key personnel ("), .review, 309583⟩,
  -- Attach a narrative description of the proposed Research Design according to the requirements of 950 CMR 70.11.
  ⟨.statement, "", .yes, .no, "Attach a narrative description of the proposed Research Design according to the requirements of 950 CMR 70.11.", [], (.fact "Attach a narrative description of the proposed Research Design according to the requirements of 950 CMR 70.11."), .nonoperative, 309584⟩,
  -- 2. The Applicant agrees to perform the field investigation accordingto the standards outlined in 950 CMR 70.13 3.
  ⟨.procedure, "2. The Applicant", .yes, .no, "perform the field investigation accordingto the standards outlined in 950 CMR 70.13 3", [], (.fact "perform the field investigation accordingto the standards outlined in 950 CMR 70.13 3"), .review, 309585⟩,
  -- The Applicant agrees to submit a SummaryReport, prepared according to the standards outlined in 950 CMR 70.14, by . date 4.
  ⟨.procedure, "The Applicant", .yes, .no, "submit a SummaryReport, prepared according to the standards outlined in 950 CMR 70.14, by . date 4", [], (.fact "submit a SummaryReport, prepared according to the standards outlined in 950 CMR 70.14, by . date 4"), .review, 309586⟩,
  -- The specimens recovered during performance of the proposed field investigation will be curated at .
  ⟨.procedure, "The specimens recovered during performance of the proposed field investigation", .yes, .no, "be curated at", [], (.fact "be curated at"), .review, 309587⟩,
  -- (M.G.L. c. 9, § 27C) curatorial facility SIGNATURE APPLICANT DATE
  ⟨.statement, "", .yes, .no, "(M.G.L. c. 9, § 27C) curatorial facility SIGNATURE APPLICANT DATE", [], (.fact "(M.G.L. c. 9, § 27C) curatorial facility SIGNATURE APPLICANT DATE"), .nonoperative, 309588⟩,
  -- REGULATORY AUTHORITY 950 CMR 70.00: M.G.L. c. 9, § 27C.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 70.00: M.G.L. c. 9, § 27C.", [], (.fact "REGULATORY AUTHORITY 950 CMR 70.00: M.G.L. c. 9, § 27C."), .nonoperative, 309589⟩
]
def art17562 : Article := ⟨17562,"950 CMR 70.91",art17562p0⟩

-- 950 CMR 71.01 https://www.mass.gov/regulations/950-CMR-7100-protection-of-properties-included-in-the-state-register-of-historic-places
def art17563p0 : Array Rule := #[
  -- 950 CMR 71.00 are hereby issued pursuant to the authority of M.G.L. c. 9, §§ 26 through 27C as amended by St. 1988, c. 254.
  ⟨.statement, "", .yes, .no, "950 CMR 71.00 are hereby issued pursuant to the authority of M.G.L. c. 9, §§ 26 through 27C as amended by St. 1988, c. 254.", [], (.fact "950 CMR 71.00 are hereby issued pursuant to the authority of M.G.L. c. 9, §§ 26 through 27C as amended by St. 1988, c. 254."), .nonoperative, 309590⟩
]
def art17563 : Article := ⟨17563,"950 CMR 71.01",art17563p0⟩

-- 950 CMR 71.02 https://www.mass.gov/regulations/950-CMR-7100-protection-of-properties-included-in-the-state-register-of-historic-places
def art17564p0 : Array Rule := #[
  -- (1) Scope and Purpose. The purpose of M.G.L. c. 9, §§ 26 through 27C is to eliminate, minimize, or mitigate adverse effects to properties listed in the State Register of Historic Places.
  ⟨.purpose, "Scope and Purpose. The", .yes, .no, "M.G.L. c. 9, §§ 26 through 27C is to eliminate, minimize, or mitigate adverse effects to properties listed in the State Register of Historic Places", [], (.fact "M.G.L. c. 9, §§ 26 through 27C is to eliminate, minimize, or mitigate adverse effects to properties listed in the State Register of Historic Places"), .review, 309591⟩,
  -- 950 CMR 71.00 establishes a standardized procedure to protect the public's interest in preserving historic and archaeological properties by directing state bodies to notify the MHC as early as possible in the planning process of any project either undertaken by the state body or prior to the state body's funding or licensing, in whole or in part, a private project.
  ⟨.purpose, "950 CMR 71.00", .yes, .no, "a standardized procedure to protect the public's interest in preserving historic and archaeological properties by directing state bodies to notify the MHC as early as possible in the planning process of any project either undertaken by the state body or prior to the state body's funding or licensing, in whole or in part, a private project", [], (.fact "a standardized procedure to protect the public's interest in preserving historic and archaeological properties by directing state bodies to notify the MHC as early as possible in the planning process of any project either undertaken by the state body or prior to the state body's funding or licensing, in whole or in part, a private project"), .review, 309592⟩,
  -- The MHC will determine whether the project will have any adverse effect, direct or indirect, on any property listed in the State Register of Historic Places.
  ⟨.procedure, "The MHC", .yes, .no, "determine whether the project will have any adverse effect, direct or indirect, on any property listed in the State Register of Historic Places", [], (.fact "determine whether the project will have any adverse effect, direct or indirect, on any property listed in the State Register of Historic Places"), .review, 309593⟩,
  -- The MHC must make a determination of effect within 30 days of receipt of notification.
  ⟨.duty, "The MHC", .yes, .no, "make a determination of effect within 30 days of receipt of notification", [⟨"within 30 days",.le,30,1,"day"⟩], (.both (.fact "make a determination of effect") (.quantity "elapsed | within 30 days of receipt of notification" ⟨"within 30 days",.le,30,1,"day"⟩)), .review, 309594⟩,
  -- If the MHC determines that a project will have an adverse effect on a State Register property, then the MHC, the state body, and the private project proponent will immediately consult to discuss ways to eliminate, minimize, or mitigate the adverse effects.
  ⟨.procedure, "", (.fact "If the MHC determines that a project"), .no, "have an adverse effect on a State Register property, then the MHC, the state body, and the private project proponent will immediately consult to discuss ways to eliminate, minimize, or mitigate the adverse effects", [], (.fact "have an adverse effect on a State Register property, then the MHC, the state body, and the private project proponent will immediately consult to discuss ways to eliminate, minimize, or mitigate the adverse effects"), .review, 309595⟩,
  -- The state body or the private project proponent undertaking the project must adopt all prudent and feasible means to eliminate, minimize, or mitigate adverse effects.
  ⟨.duty, "The state body or the private project proponent undertaking the project", .yes, .no, "adopt all prudent and feasible means to eliminate, minimize, or mitigate adverse effects", [], (.fact "adopt all prudent and feasible means to eliminate, minimize, or mitigate adverse effects"), .review, 309596⟩,
  -- 950 CMR 71.02 detail the process for compliance with M.G.L. c. 9, §§ 26 through 27C by establishing a forum for the resolution of disputes arising between proposed developments and historic properties;
  ⟨.statement, "", .yes, .no, "950 CMR 71.02 detail the process for compliance with M.G.L. c. 9, §§ 26 through 27C by establishing a forum for the resolution of disputes arising between proposed developments and historic properties;", [], (.fact "950 CMR 71.02 detail the process for compliance with M.G.L. c. 9, §§ 26 through 27C by establishing a forum for the resolution of disputes arising between proposed developments and historic properties;"), .nonoperative, 309597⟩,
  -- the emphasis of the process is on interested parties negotiating an agreement after a thorough and good faith examination of alternatives.
  ⟨.statement, "", .yes, .no, "the emphasis of the process is on interested parties negotiating an agreement after a thorough and good faith examination of alternatives.", [], (.fact "the emphasis of the process is on interested parties negotiating an agreement after a thorough and good faith examination of alternatives."), .nonoperative, 309598⟩,
  -- State law does not give the MHC veto authority over proposed developments, but does direct state bodies to adopt all prudent and feasible means to avoid damaging historic properties.
  ⟨.definition, "State law does not give the MHC veto authority over proposed developments, but does direct state bodies to adopt all prudent and feasible", .yes, .no, "to avoid damaging historic properties", [], (.fact "to avoid damaging historic properties"), .draft, 309599⟩,
  -- The MHC's role is to provide information, technical assistance, and a forum to assist project proponents in developing projects that consider historic values and preserve the Commonwealth's historic heritage.
  ⟨.statement, "", .yes, .no, "The MHC's role is to provide information, technical assistance, and a forum to assist project proponents in developing projects that consider historic values and preserve the Commonwealth's historic heritage.", [], (.fact "The MHC's role is to provide information, technical assistance, and a forum to assist project proponents in developing projects that consider historic values and preserve the Commonwealth's historic heritage."), .nonoperative, 309600⟩,
  -- (2) Participants (a) Consulting Parties.
  ⟨.statement, "", .yes, .no, "(2) Participants (a) Consulting Parties.", [], (.fact "(2) Participants (a) Consulting Parties."), .nonoperative, 309601⟩,
  -- Consulting parties are the primary participants in the consultation process, whose responsibilities are defined by 950 CMR 71.02.
  ⟨.definition, "Consulting parties are the primary participants in the consultation process", (.fact "whose responsibilities"), .no, "by 950 CMR 71.02", [], (.fact "by 950 CMR 71.02"), .review, 309602⟩,
  -- Consulting parties have the principal responsibilities in the consultation process and are parties to any agreement resulting from the consultation process.
  ⟨.statement, "", .yes, .no, "Consulting parties have the principal responsibilities in the consultation process and are parties to any agreement resulting from the consultation process.", [], (.fact "Consulting parties have the principal responsibilities in the consultation process and are parties to any agreement resulting from the consultation process."), .nonoperative, 309603⟩,
  -- Consulting parties may include: 1.
  ⟨.permission, "Consulting parties", .yes, .no, "include: 1", [], (.fact "include: 1"), .draft, 309604⟩,
  -- Project proponent as defined in 950 CMR 71.03 2.
  ⟨.definition, "Project proponent", .yes, .no, "950 CMR 71.03 2", [], (.fact "950 CMR 71.03 2"), .review, 309605⟩,
  -- State body as defined in 950 CMR 71.03 3.
  ⟨.definition, "State body", .yes, .no, "950 CMR 71.03 3", [], (.fact "950 CMR 71.03 3"), .review, 309606⟩,
  -- MHC as defined in 950 CMR 71.03 (b) Local Historical Commissions and Local Historic District Commissions.
  ⟨.definition, "MHC", .yes, .no, "950 CMR 71.03 (b) Local Historical Commissions and Local Historic District Commissions", [], (.fact "950 CMR 71.03 (b) Local Historical Commissions and Local Historic District Commissions"), .review, 309607⟩,
  -- Local historical commissions and local historic district commissions are encouraged to take an active role in the consultation process.
  ⟨.statement, "", .yes, .no, "Local historical commissions and local historic district commissions are encouraged to take an active role in the consultation process.", [], (.fact "Local historical commissions and local historic district commissions are encouraged to take an active role in the consultation process."), .nonoperative, 309608⟩,
  -- Local historical and historic district commissions shall be invited to participate in the consultation process for any projects which might have an effect upon State Register properties located within the town or local historic district.
  ⟨.duty, "Local historical and historic district commissions", (.fact "upon State Register properties located within the town or local historic district"), .no, "be invited to participate in the consultation process for any projects which might have an effect", [], (.fact "be invited to participate in the consultation process for any projects which might have an effect"), .review, 309609⟩,
  -- The MHC may invite local historical and historic district commissions to become a party to certain agreements resulting from the consultation process.
  ⟨.permission, "The MHC", .yes, .no, "invite local historical and historic district commissions to become a party to certain agreements resulting from the consultation process", [], (.fact "invite local historical and historic district commissions to become a party to certain agreements resulting from the consultation process"), .review, 309610⟩,
  -- (c) Interested Parties. Interested parties are those organizations and individuals that are concerned with the effects of a project on State Register properties and are encouraged to participate in consultation.
  ⟨.statement, "", .yes, .no, "(c) Interested Parties. Interested parties are those organizations and individuals that are concerned with the effects of a project on State Register properties and are encouraged to participate in consultation.", [], (.fact "(c) Interested Parties. Interested parties are those organizations and individuals that are concerned with the effects of a project on State Register properties and are encouraged to participate in consultation."), .nonoperative, 309611⟩,
  -- Whenever the state body, project proponent and the MHC agree that active participation of an interested party will advance the objectives of the consultation process, they may invite that party to become a consulting party.
  ⟨.permission, "project proponent and the MHC agree", (.both (.fact "Whenever the state body") (.fact "that active participation of an interested party will advance the objectives of the consultation process, they")), .no, "invite that party to become a consulting party", [], (.fact "invite that party to become a consulting party"), .review, 309612⟩,
  -- (d) The Public. The MHC values the views of the public and encourages public participation in the consultation process.
  ⟨.statement, "", .yes, .no, "(d) The Public. The MHC values the views of the public and encourages public participation in the consultation process.", [], (.fact "(d) The Public. The MHC values the views of the public and encourages public participation in the consultation process."), .nonoperative, 309613⟩,
  -- Notice to the public under 950 CMR 71.00 should adequately inform the public of preservation issues in order to elicit informed public views on issues that can be considered and resolved, when possible, in the decision making process.
  ⟨.procedure, "Notice to the public under 950 CMR 71.00", (.fact "when possible, in the decision making process"), .no, "adequately inform the public of preservation issues in order to elicit informed public views on issues that can be considered and resolved", [], (.fact "adequately inform the public of preservation issues in order to elicit informed public views on issues that can be considered and resolved"), .review, 309614⟩
]
def art17564 : Article := ⟨17564,"950 CMR 71.02",art17564p0⟩

-- 950 CMR 71.03 https://www.mass.gov/regulations/950-CMR-7100-protection-of-properties-included-in-the-state-register-of-historic-places
def art17565p0 : Array Rule := #[
  -- As used in 950 CMR 71.00: Area of Potential Impact means that geographical area within which direct and indirect effects generated by the project could reasonably be expected to occur and to cause a change in the historical, architectural, archaeological, or cultural qualities possessed by a State Register property.
  ⟨.definition, "As used in 950 CMR 71.00: Area of Potential Impact", .yes, .no, "that geographical area within which direct and indirect effects generated by the project could reasonably be expected to occur and to cause a change in the historical, architectural, archaeological, or cultural qualities possessed by a State Register property", [], (.fact "that geographical area within which direct and indirect effects generated by the project could reasonably be expected to occur and to cause a change in the historical, architectural, archaeological, or cultural qualities possessed by a State Register property"), .review, 309615⟩,
  -- Consulting Parties means the Massachusetts Historical Commission, the state body, and the project proponent participating in the consultation process.
  ⟨.definition, "Consulting Parties", .yes, .no, "the Massachusetts Historical Commission, the state body, and the project proponent participating in the consultation process", [], (.fact "the Massachusetts Historical Commission, the state body, and the project proponent participating in the consultation process"), .review, 309616⟩,
  -- Executive Director means the Director of the Massachusetts Historical Commission or a designee authorized to act for the Executive Director.
  ⟨.definition, "Executive Director", .yes, .no, "the Director of the Massachusetts Historical Commission or a designee authorized to act for the Executive Director", [], (.fact "the Director of the Massachusetts Historical Commission or a designee authorized to act for the Executive Director"), .review, 309617⟩,
  -- Interested Parties means any organization or individual who is concerned with the effects of a project on a State Register property.
  ⟨.definition, "Interested Parties", .yes, .no, "any organization or individual who is concerned with the effects of a project on a State Register property", [], (.fact "any organization or individual who is concerned with the effects of a project on a State Register property"), .review, 309618⟩,
  -- Inventory means the Inventory of Historic and Archaeological Assets of the Commonwealth which is compiled and maintained by the MHC pursuant to M.G.L. c. 9, §§ 26 and 26A(1).
  ⟨.definition, "Inventory", .yes, .no, "the Inventory of Historic and Archaeological Assets of the Commonwealth which is compiled and maintained by the MHC pursuant to M.G.L. c. 9, §§ 26 and 26A(1)", [], (.fact "the Inventory of Historic and Archaeological Assets of the Commonwealth which is compiled and maintained by the MHC pursuant to M.G.L. c. 9, §§ 26 and 26A(1)"), .review, 309619⟩,
  -- The Inventory includes records of districts, buildings, sites, areas, structures, bridges, objects, specimens, burial grounds, streetscapes, parks, and landscapes located within the Commonwealth.
  ⟨.inclusion, "The Inventory", .yes, .no, "records of districts, buildings, sites, areas, structures, bridges, objects, specimens, burial grounds, streetscapes, parks, and landscapes located within the Commonwealth", [], (.fact "records of districts, buildings, sites, areas, structures, bridges, objects, specimens, burial grounds, streetscapes, parks, and landscapes located within the Commonwealth"), .review, 309620⟩,
  -- The Inventory is maintained in computer files, paper files, maps, and ancillary reports which are located at the office of the MHC, and contains over 200,000 records.
  ⟨.statement, "", .yes, .no, "The Inventory is maintained in computer files, paper files, maps, and ancillary reports which are located at the office of the MHC, and contains over 200,000 records.", [], (.fact "The Inventory is maintained in computer files, paper files, maps, and ancillary reports which are located at the office of the MHC, and contains over 200,000 records."), .nonoperative, 309621⟩,
  -- The Inventory of Archaeological Sites and Specimens maintained pursuant to M.G.L. c. 9, §§ 26A(1) is not a public record and is available for inspection at the discretion of the State Archaeologist.
  ⟨.statement, "", .yes, .no, "The Inventory of Archaeological Sites and Specimens maintained pursuant to M.G.L. c. 9, §§ 26A(1) is not a public record and is available for inspection at the discretion of the State Archaeologist.", [], (.fact "The Inventory of Archaeological Sites and Specimens maintained pursuant to M.G.L. c. 9, §§ 26A(1) is not a public record and is available for inspection at the discretion of the State Archaeologist."), .nonoperative, 309622⟩,
  -- The Inventory of Historical Assets is public information and available for public access pursuant to M.G.L. c. 66.
  ⟨.statement, "", .yes, .no, "The Inventory of Historical Assets is public information and available for public access pursuant to M.G.L. c. 66.", [], (.fact "The Inventory of Historical Assets is public information and available for public access pursuant to M.G.L. c. 66."), .nonoperative, 309623⟩,
  -- Local Historical Commission means any commission of a city or town established under M.G.L. c. 40, §§ 8D or Special Act, to advise the city or town in historic preservation matters.
  ⟨.definition, "Local Historical Commission", .yes, .no, "any commission of a city or town established under M.G.L. c. 40, §§ 8D or Special Act, to advise the city or town in historic preservation matters", [], (.fact "any commission of a city or town established under M.G.L. c. 40, §§ 8D or Special Act, to advise the city or town in historic preservation matters"), .review, 309624⟩,
  -- Local Historic District Commission means any commission of a city or town established under M.G.L. c. 40C or Special Act, to administer local historic districts or local landmarks.
  ⟨.definition, "Local Historic District Commission", .yes, .no, "any commission of a city or town established under M.G.L. c. 40C or Special Act, to administer local historic districts or local landmarks", [], (.fact "any commission of a city or town established under M.G.L. c. 40C or Special Act, to administer local historic districts or local landmarks"), .review, 309625⟩,
  -- License means a permit, determination, order or other action, including the issuance of a lease, license, permit, certificate, variance, approval, or other entitlement for use, granted by a state body for a project to any private person, firm, corporation, trust, voluntary association, or other form of business organization, or any state or local governmental, or other entity which is not a state body;
  ⟨.definition, "License", .yes, .no, "a permit, determination, order or other action, including the issuance of a lease, license, permit, certificate, variance, approval, or other entitlement for use, granted by a state body for a project to any private person, firm, corporation, trust, voluntary association, or other form of business organization, or any state or local governmental, or other entity which is not a state body", [], (.fact "a permit, determination, order or other action, including the issuance of a lease, license, permit, certificate, variance, approval, or other entitlement for use, granted by a state body for a project to any private person, firm, corporation, trust, voluntary association, or other form of business organization, or any state or local governmental, or other entity which is not a state body"), .review, 309626⟩,
  -- but shall not include a general entitlement to a person to carry on a trade or profession or to operate mechanical equipment which does not depend upon the location of such trade or operation.
  ⟨.ban, "but", (.fact "upon the location of such trade or operation"), .no, "include a general entitlement to a person to carry on a trade or profession or to operate mechanical equipment which does not depend", [], (.fact "include a general entitlement to a person to carry on a trade or profession or to operate mechanical equipment which does not depend"), .review, 309627⟩,
  -- MHC means the Massachusetts Historical Commission as defined in M.G.L. c. 9, §§ 26 or its staff designated to carry out its responsibilities.
  ⟨.definition, "MHC", .yes, .no, "the Massachusetts Historical Commission as defined in M.G.L. c. 9, §§ 26 or its staff designated to carry out its responsibilities", [], (.fact "the Massachusetts Historical Commission as defined in M.G.L. c. 9, §§ 26 or its staff designated to carry out its responsibilities"), .review, 309628⟩,
  -- Project means action, activity, program, construction, or land modification, including, but not limited to, a building or structure, either directly undertaken by a state body, or which if undertaken by a private project proponent, in whole or in part, seeks the provision of financial assistance by a state body, or, in whole or in part, requires the issuance of a license by a state body.
  ⟨.definition, "Project", (.fact "if undertaken by a private project proponent, in whole or in part, seeks the provision of financial assistance by a state body, or, in whole or in part, requires the issuance of a license by a state body"), .no, "action, activity, program, construction, or land modification, including, but not limited to, a building or structure, either directly undertaken by a state body, or which", [], (.fact "action, activity, program, construction, or land modification, including, but not limited to, a building or structure, either directly undertaken by a state body, or which"), .review, 309629⟩,
  -- Project Notification Form means the form provided by the MHC that is completed by a state body or a private project proponent in order to notify the MHC of a project requiring review under M.G.L. c. 9, §§ 26 through 27C;
  ⟨.definition, "Project Notification Form", .yes, .no, "the form provided by the MHC that is completed by a state body or a private project proponent in order to notify the MHC of a project requiring review under M.G.L. c. 9, §§ 26 through 27C", [], (.fact "the form provided by the MHC that is completed by a state body or a private project proponent in order to notify the MHC of a project requiring review under M.G.L. c. 9, §§ 26 through 27C"), .review, 309630⟩,
  -- included in 950 CMR 71.00 as Appendix A.
  ⟨.statement, "", .yes, .no, "included in 950 CMR 71.00 as Appendix A.", [], (.fact "included in 950 CMR 71.00 as Appendix A."), .nonoperative, 309631⟩,
  -- Project Proponent means a state body undertaking a project or a private person, firm, corporation, trust, voluntary association, or other form of business organization, or any state or local governmental, or other entity which is not a state body undertaking a project that seeks the provision of financial assistance by a state body, in whole or in part, or requires the issuance of a license by a state body, in whole or in part.
  ⟨.definition, "Project Proponent", .yes, .no, "a state body undertaking a project or a private person, firm, corporation, trust, voluntary association, or other form of business organization, or any state or local governmental, or other entity which is not a state body undertaking a project that seeks the provision of financial assistance by a state body, in whole or in part, or requires the issuance of a license by a state body, in whole or in part", [], (.fact "a state body undertaking a project or a private person, firm, corporation, trust, voluntary association, or other form of business organization, or any state or local governmental, or other entity which is not a state body undertaking a project that seeks the provision of financial assistance by a state body, in whole or in part, or requires the issuance of a license by a state body, in whole or in part"), .review, 309632⟩,
  -- State Body means any agency, executive office, department, board, commission, bureau, division, or authority of the Commonwealth established to serve a public purpose.
  ⟨.definition, "State Body", .yes, .no, "any agency, executive office, department, board, commission, bureau, division, or authority of the Commonwealth established to serve a public purpose", [], (.fact "any agency, executive office, department, board, commission, bureau, division, or authority of the Commonwealth established to serve a public purpose"), .review, 309633⟩,
  -- State Register means the State Register of Historic Places.
  ⟨.definition, "State Register", .yes, .no, "the State Register of Historic Places", [], (.fact "the State Register of Historic Places"), .draft, 309634⟩,
  -- The State Register shall contain the following properties:
  ⟨.duty, "The State Register", .yes, .no, "contain the following properties", [], (.fact "contain the following properties"), .review, 309635⟩,
  -- (a) all districts, sites, buildings, or objects determined eligible for listing or listed in the National Register of Historic Places.
  ⟨.statement, "", .yes, .no, "(a) all districts, sites, buildings, or objects determined eligible for listing or listed in the National Register of Historic Places.", [], (.fact "(a) all districts, sites, buildings, or objects determined eligible for listing or listed in the National Register of Historic Places."), .nonoperative, 309636⟩,
  -- These include properties listed in the National Register under provisions outlined in 36 C.F.R.
  ⟨.inclusion, "These", .yes, .no, "properties listed in the National Register under provisions outlined in 36 C.F.R", [], (.fact "properties listed in the National Register under provisions outlined in 36 C.F.R"), .review, 309637⟩,
  -- Part 60 or properties determined eligible for listing in the National Register under provisions outlined in 36 C.F.R.
  ⟨.statement, "", .yes, .no, "Part 60 or properties determined eligible for listing in the National Register under provisions outlined in 36 C.F.R.", [], (.fact "Part 60 or properties determined eligible for listing in the National Register under provisions outlined in 36 C.F.R."), .nonoperative, 309638⟩
]
def art17565p1 : Array Rule := #[
  -- Part 63; (b) all local historic districts established pursuant to M.G.L. c. 40C or special legislation;
  ⟨.statement, "", .yes, .no, "Part 63; (b) all local historic districts established pursuant to M.G.L. c. 40C or special legislation;", [], (.fact "Part 63; (b) all local historic districts established pursuant to M.G.L. c. 40C or special legislation;"), .nonoperative, 309639⟩,
  -- (c) all landmarks designated under local ordinances or by-laws;
  ⟨.statement, "", .yes, .no, "(c) all landmarks designated under local ordinances or by-laws;", [], (.fact "(c) all landmarks designated under local ordinances or by-laws;"), .nonoperative, 309640⟩,
  -- (d) all structures and sites subject to preservation easements approved or held by the MHC pursuant to M.G.L. c. 184, §§ 32;
  ⟨.statement, "", .yes, .no, "(d) all structures and sites subject to preservation easements approved or held by the MHC pursuant to M.G.L. c. 184, §§ 32;", [], (.fact "(d) all structures and sites subject to preservation easements approved or held by the MHC pursuant to M.G.L. c. 184, §§ 32;"), .nonoperative, 309641⟩,
  -- (e) all historical or archaeological landmarks certified pursuant to M.G.L. c. 9, §§ 27;
  ⟨.statement, "", .yes, .no, "(e) all historical or archaeological landmarks certified pursuant to M.G.L. c. 9, §§ 27;", [], (.fact "(e) all historical or archaeological landmarks certified pursuant to M.G.L. c. 9, §§ 27;"), .nonoperative, 309642⟩,
  -- and (f) all properties listed by the MHC pursuant to M.G.L. c. 9, §§ 26D.
  ⟨.statement, "", .yes, .no, "and (f) all properties listed by the MHC pursuant to M.G.L. c. 9, §§ 26D.", [], (.fact "and (f) all properties listed by the MHC pursuant to M.G.L. c. 9, §§ 26D."), .nonoperative, 309643⟩,
  -- State Register Property means a district, site, building, structure, or object included in the State Register.
  ⟨.definition, "State Register Property", .yes, .no, "a district, site, building, structure, or object included in the State Register", [], (.fact "a district, site, building, structure, or object included in the State Register"), .review, 309644⟩
]
def art17565 : Article := ⟨17565,"950 CMR 71.03",(art17565p0 ++ art17565p1)⟩

-- 950 CMR 71.04 https://www.mass.gov/regulations/950-CMR-7100-protection-of-properties-included-in-the-state-register-of-historic-places
def art17566p0 : Array Rule := #[
  -- (1) Projects Which Require Review. Prior to any state body undertaking a project, or any state body funding or licensing, in whole or in part, a private project, the state body must notify the MHC of the project.
  ⟨.duty, "Projects", (.fact "Which Require Review. Prior to any state body undertaking a project, or any state body funding or licensing, in whole or in part, a private project, the state body"), .no, "notify the MHC of the project", [], (.fact "notify the MHC of the project"), .review, 309645⟩,
  -- A private project proponent may provide notification, in which case a state body need not provide notice to the MHC of the project.
  ⟨.permission, "A private project proponent", .yes, .no, "provide notification, in which case a state body need not provide notice to the MHC of the project", [], (.fact "provide notification, in which case a state body need not provide notice to the MHC of the project"), .draft, 309646⟩,
  -- A state body does not have to notify the MHC of a project which clearly does not have an area of potential impact due to the nature of the project.
  ⟨.statement, "", .yes, .no, "A state body does not have to notify the MHC of a project which clearly does not have an area of potential impact due to the nature of the project.", [], (.fact "A state body does not have to notify the MHC of a project which clearly does not have an area of potential impact due to the nature of the project."), .nonoperative, 309647⟩,
  -- Nevertheless, a state body must notify the MHC if the nature and scope of a project is likely to impact a geographical area and cause a change in the historical, architectural, archaeological, or cultural qualities of a property, even if the project does not appear to affect any State Register properties.
  ⟨.duty, "Nevertheless, a state body", (.fact "if the nature and scope of a project is likely to impact a geographical area and cause a change in the historical, architectural, archaeological, or cultural qualities of a property, even if the project does not appear to affect any State Register properties"), .no, "notify the MHC", [], (.fact "notify the MHC"), .review, 309648⟩,
  -- The MHC shall determine whether State Register properties exist within a project's area of potential impact.
  ⟨.duty, "The MHC", .yes, .no, "determine whether State Register properties exist within a project's area of potential impact", [], (.fact "determine whether State Register properties exist within a project's area of potential impact"), .draft, 309649⟩,
  -- The MHC's review shall not be limited to the subject matter of the funding or licensing, but shall extend to the entire project.
  ⟨.ban, "The MHC's review", .yes, .no, "be limited to the subject matter of the funding or licensing, but shall extend to the entire project", [], (.fact "be limited to the subject matter of the funding or licensing, but shall extend to the entire project"), .review, 309650⟩,
  -- Any project for which the MHC receives notice on or after December 5, 1988 shall follow and be reviewed under 950 CMR 71.00 for compliance with M.G.L. c. 9, §§ 26 through 27C as amended by St. 1988, c. 254.
  ⟨.duty, "Any project for", (.fact "which the MHC receives notice on or after December 5, 1988"), .no, "follow and be reviewed under 950 CMR 71.00 for compliance with M.G.L. c. 9, §§ 26 through 27C as amended by St. 1988, c. 254", [], (.fact "follow and be reviewed under 950 CMR 71.00 for compliance with M.G.L. c. 9, §§ 26 through 27C as amended by St. 1988, c. 254"), .review, 309651⟩,
  -- Any project for which the MHC received notice prior to December 5, 1988 shall follow and be reviewed under M.G.L. c. 9, §§ 26 through 27C and regulations thereunder as then in effect.
  ⟨.duty, "Any project for", (.fact "which the MHC received notice prior to December 5, 1988"), .no, "follow and be reviewed under M.G.L. c. 9, §§ 26 through 27C and regulations thereunder as then in effect", [], (.fact "follow and be reviewed under M.G.L. c. 9, §§ 26 through 27C and regulations thereunder as then in effect"), .review, 309652⟩,
  -- (2) Coordination with Review under Section 106 of the National Historic Preservation Act of 1966, as Amended (16 U.S.C. 470).
  ⟨.statement, "", .yes, .no, "(2) Coordination with Review under Section 106 of the National Historic Preservation Act of 1966, as Amended (16 U.S.C. 470).", [], (.fact "(2) Coordination with Review under Section 106 of the National Historic Preservation Act of 1966, as Amended (16 U.S.C. 470)."), .nonoperative, 309653⟩,
  -- Section 106 of the National Historic Preservation Act of 1966 requires Federal agencies to take into account the effect of any federal undertaking on any district, site, building, structure, or object that is included in or eligible for inclusion in the National Register of Historic Places.
  ⟨.statement, "", .yes, .no, "Section 106 of the National Historic Preservation Act of 1966 requires Federal agencies to take into account the effect of any federal undertaking on any district, site, building, structure, or object that is included in or eligible for inclusion in the National Register of Historic Places.", [], (.fact "Section 106 of the National Historic Preservation Act of 1966 requires Federal agencies to take into account the effect of any federal undertaking on any district, site, building, structure, or object that is included in or eligible for inclusion in the National Register of Historic Places."), .nonoperative, 309654⟩,
  -- Initiation of review under Section 106 of the National Historic Preservation Act of 1966 may be accomplished by submission to the MHC of the Project Notification Form or Environmental Notification Form required under 950 CMR 71.00.
  ⟨.permission, "Initiation of review under Section 106 of the National Historic Preservation Act of 1966", .yes, .no, "be accomplished by submission to the MHC of the Project Notification Form or Environmental Notification Form required under 950 CMR 71.00", [], (.fact "be accomplished by submission to the MHC of the Project Notification Form or Environmental Notification Form required under 950 CMR 71.00"), .review, 309655⟩,
  -- In the case of projects which require review under Section 106 of the National Historic Preservation Act, the documentation of no adverse effect, preliminary case reports, and other reports prepared for the Advisory Council for Historic Preservation may be submitted for review to the MHC under the provisions of M.G.L. c. 9, §§ 26 through 27C.
  ⟨.permission, "the documentation of no adverse effect, preliminary case reports, and other reports prepared for the Advisory Council for Historic Preservation", (.fact "In the case of projects which require review under Section 106 of the National Historic Preservation Act"), .no, "be submitted for review to the MHC under the provisions of M.G.L. c. 9, §§ 26 through 27C", [], (.fact "be submitted for review to the MHC under the provisions of M.G.L. c. 9, §§ 26 through 27C"), .review, 309656⟩,
  -- Such reports shall be reviewed for adequacy under 950 CMR 71.00.
  ⟨.duty, "Such reports", .yes, .no, "be reviewed for adequacy under 950 CMR 71.00", [], (.fact "be reviewed for adequacy under 950 CMR 71.00"), .review, 309657⟩,
  -- Completed project review under the National Historic Preservation Act of 1966 shall ordinarily fulfill the requirements of compliance with M.G.L. c. 9, §§ 26 through 27C, unless otherwise determined by the MHC.
  ⟨.duty, "Completed project review under the National Historic Preservation Act of 1966", .yes, (.fact "unless otherwise determined by the MHC"), "ordinarily fulfill the requirements of compliance with M.G.L. c. 9, §§ 26 through 27C", [], (.fact "ordinarily fulfill the requirements of compliance with M.G.L. c. 9, §§ 26 through 27C"), .draft, 309658⟩,
  -- (3) Coordination with Review under the Massachusetts Environmental Policy Act.
  ⟨.statement, "", .yes, .no, "(3) Coordination with Review under the Massachusetts Environmental Policy Act.", [], (.fact "(3) Coordination with Review under the Massachusetts Environmental Policy Act."), .nonoperative, 309659⟩,
  -- The Massachusetts Environmental Policy Act (MEPA), M.G.L. c. 30, §§ 61 through 62H, and regulations promulgated thereunder (301 CMR 11.00), require review and evaluation of projects in order to disclose environmental impacts and find all feasible alternatives to avoid damaging the environment, including historic properties.
  ⟨.statement, "", .yes, .no, "The Massachusetts Environmental Policy Act (MEPA), M.G.L. c. 30, §§ 61 through 62H, and regulations promulgated thereunder (301 CMR 11.00), require review and evaluation of projects in order to disclose environmental impacts and find all feasible alternatives to avoid damaging the environment, including historic properties.", [], (.fact "The Massachusetts Environmental Policy Act (MEPA), M.G.L. c. 30, §§ 61 through 62H, and regulations promulgated thereunder (301 CMR 11.00), require review and evaluation of projects in order to disclose environmental impacts and find all feasible alternatives to avoid damaging the environment, including historic properties."), .nonoperative, 309660⟩,
  -- For projects which require review under MEPA and M.G.L. c. 9, §§ 26 through 27C, project proponents will find it most convenient to follow the procedures outlined in 950 CMR 71.00 at the time MEPA reports are filed.
  ⟨.procedure, "For projects", (.fact "which require review under MEPA and M.G.L. c. 9, §§ 26 through 27C, project proponents"), .no, "find it most convenient to follow the procedures outlined in 950 CMR 71.00 at the time MEPA reports are filed", [], (.fact "find it most convenient to follow the procedures outlined in 950 CMR 71.00 at the time MEPA reports are filed"), .review, 309661⟩,
  -- Project proponents should be aware that the categorical inclusions and review thresholds which govern compliance to MEPA do not apply to 950 CMR 71.00.
  ⟨.procedure, "Project proponents", .yes, .no, "be aware that the categorical inclusions and review thresholds which govern compliance to MEPA do not apply to 950 CMR 71.00", [], (.fact "be aware that the categorical inclusions and review thresholds which govern compliance to MEPA do not apply to 950 CMR 71.00"), .review, 309662⟩,
  -- Similarly, the subject matter limitations which constrain MEPA do not constrain review under M.G.L. c. 9. §§ 26 through 27C.
  ⟨.statement, "", .yes, .no, "Similarly, the subject matter limitations which constrain MEPA do not constrain review under M.G.L. c. 9. §§ 26 through 27C.", [], (.fact "Similarly, the subject matter limitations which constrain MEPA do not constrain review under M.G.L. c. 9. §§ 26 through 27C."), .nonoperative, 309663⟩,
  -- Finally, consultation of the State Register does not fulfill the state body's responsibilities to identify and assess potential impacts to historic resources under MEPA.
  ⟨.statement, "", .yes, .no, "Finally, consultation of the State Register does not fulfill the state body's responsibilities to identify and assess potential impacts to historic resources under MEPA.", [], (.fact "Finally, consultation of the State Register does not fulfill the state body's responsibilities to identify and assess potential impacts to historic resources under MEPA."), .nonoperative, 309664⟩,
  -- (4) Designation of Principal State Body.
  ⟨.statement, "", .yes, .no, "(4) Designation of Principal State Body.", [], (.fact "(4) Designation of Principal State Body."), .nonoperative, 309665⟩,
  -- If a project requires the approval of two or more state bodies, representatives from each state body shall meet with the MHC, and the MHC may designate a state body to act as the principal under 950 CMR 71.00.
  ⟨.duty, "representatives from each state body", (.fact "If a project requires the approval of two or more state bodies"), .no, "meet with the MHC, and the MHC may designate a state body to act as the principal under 950 CMR 71.00", [], (.fact "meet with the MHC, and the MHC may designate a state body to act as the principal under 950 CMR 71.00"), .review, 309666⟩,
  -- The principal state body shall take all actions necessary to comply with M.G.L. c. 9, §§ 26 through 27C.
  ⟨.duty, "The principal state body", .yes, .no, "take all actions necessary to comply with M.G.L. c. 9, §§ 26 through 27C", [], (.fact "take all actions necessary to comply with M.G.L. c. 9, §§ 26 through 27C"), .draft, 309667⟩,
  -- Furthermore, if the MHC has completed review of a project pursuant to a particular permit or funding approval from a state body, subsequent permit or funding requirements from other state bodies shall not trigger the MHC review process in regards to that particular project.
  ⟨.ban, "Furthermore, subsequent permit or funding requirements from other state bodies", (.fact "if the MHC has completed review of a project pursuant to a particular permit or funding approval from a state body"), .no, "trigger the MHC review process in regards to that particular project", [], (.fact "trigger the MHC review process in regards to that particular project"), .review, 309668⟩
]
def art17566p1 : Array Rule := #[
  -- (5) Coordination with the Inventory of Historic and Archaeological Assets of the Commonwealth.
  ⟨.statement, "", .yes, .no, "(5) Coordination with the Inventory of Historic and Archaeological Assets of the Commonwealth.", [], (.fact "(5) Coordination with the Inventory of Historic and Archaeological Assets of the Commonwealth."), .nonoperative, 309669⟩,
  -- The MHC's review under M.G.L. c. 9, §§ 26 through 27C applies only to properties listed in the State Register which were included in the Inventory on or within 30 days following the earliest submission of an application for building, demolition, special permit, a plan under the provisions of M.G.L. c. 41, § 810, 81P or 81S, or an application for a required state permit for the project.
  ⟨.statement, "", .yes, .no, "The MHC's review under M.G.L. c. 9, §§ 26 through 27C applies only to properties listed in the State Register which were included in the Inventory on or within 30 days following the earliest submission of an application for building, demolition, special permit, a plan under the provisions of M.G.L. c. 41, § 810, 81P or 81S, or an application for a required state permit for the project.", [], (.fact "The MHC's review under M.G.L. c. 9, §§ 26 through 27C applies only to properties listed in the State Register which were included in the Inventory on or within 30 days following the earliest submission of an application for building, demolition, special permit, a plan under the provisions of M.G.L. c. 41, § 810, 81P or 81S, or an application for a required state permit for the project."), .nonoperative, 309670⟩,
  -- In other words, the MHC's review to determine whether a project will have an adverse effect on State Register properties is limited to a determination on State Register properties which were included in the Inventory on or within 30 days after the first submission of the above-referenced permits.
  ⟨.procedure, "In other words, the MHC's review to determine whether a project", .yes, .no, "have an adverse effect on State Register properties is limited to a determination on State Register properties which were included in the Inventory on or within 30 days after the first submission of the above-referenced permits", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "have an adverse effect on State Register properties is limited to a determination on State Register properties which were included in the Inventory on or within 30 days after the first submission of the above-referenced permits"), .review, 309671⟩,
  -- For properties entered in the Inventory after December 5, 1988, the MHC maintains a log indicating the date on which a property was entered in the Inventory.
  ⟨.statement, "", .yes, .no, "For properties entered in the Inventory after December 5, 1988, the MHC maintains a log indicating the date on which a property was entered in the Inventory.", [], (.fact "For properties entered in the Inventory after December 5, 1988, the MHC maintains a log indicating the date on which a property was entered in the Inventory."), .nonoperative, 309672⟩,
  -- To verify that the provisions of M.G.L. c. 9, §§ 26 through 27c do not apply to a particular property, a state body or private project proponent shall provide the MHC with documentation that, before the date of inclusion of the property in the Inventory, 30 days had expired after the earliest submission date for the above-referenced permits.
  ⟨.duty, "To verify", (.fact "that the provisions of M.G.L. c. 9, §§ 26 through 27c do not apply to a particular property, a state body or private project proponent"), .no, "provide the MHC with documentation that, before the date of inclusion of the property in the Inventory, 30 days had expired after the earliest submission date for the above-referenced permits", [], (.fact "provide the MHC with documentation that, before the date of inclusion of the property in the Inventory, 30 days had expired after the earliest submission date for the above-referenced permits"), .review, 309673⟩
]
def art17566 : Article := ⟨17566,"950 CMR 71.04",(art17566p0 ++ art17566p1)⟩

-- 950 CMR 71.05 https://www.mass.gov/regulations/950-CMR-7100-protection-of-properties-included-in-the-state-register-of-historic-places
def art17567p0 : Array Rule := #[
  -- Adverse effects on State Register properties may occur under conditions which include but are not limited to:
  ⟨.permission, "Adverse effects on State Register properties", .yes, .no, "occur under conditions which include but are not limited to", [], (.fact "occur under conditions which include but are not limited to"), .review, 309674⟩,
  -- (a) the destruction or alteration of all or part of a State Register property;
  ⟨.statement, "", .yes, .no, "(a) the destruction or alteration of all or part of a State Register property;", [], (.fact "(a) the destruction or alteration of all or part of a State Register property;"), .nonoperative, 309675⟩,
  -- (b) the isolation or alteration of a State Register property from its surrounding environment;
  ⟨.statement, "", .yes, .no, "(b) the isolation or alteration of a State Register property from its surrounding environment;", [], (.fact "(b) the isolation or alteration of a State Register property from its surrounding environment;"), .nonoperative, 309676⟩,
  -- (c) the introduction of visual, audible, or atmospheric elements that are out of character with, or alter the setting of the State Register property;
  ⟨.statement, "", .yes, .no, "(c) the introduction of visual, audible, or atmospheric elements that are out of character with, or alter the setting of the State Register property;", [], (.fact "(c) the introduction of visual, audible, or atmospheric elements that are out of character with, or alter the setting of the State Register property;"), .nonoperative, 309677⟩,
  -- (d) the neglect of a State Register property resulting in deterioration or destruction;
  ⟨.statement, "", .yes, .no, "(d) the neglect of a State Register property resulting in deterioration or destruction;", [], (.fact "(d) the neglect of a State Register property resulting in deterioration or destruction;"), .nonoperative, 309678⟩,
  -- or (e) the transfer or sale of a State Register property without adequate conditions or restrictions regarding preservation, maintenance, or use.
  ⟨.statement, "", .yes, .no, "or (e) the transfer or sale of a State Register property without adequate conditions or restrictions regarding preservation, maintenance, or use.", [], (.fact "or (e) the transfer or sale of a State Register property without adequate conditions or restrictions regarding preservation, maintenance, or use."), .nonoperative, 309679⟩
]
def art17567 : Article := ⟨17567,"950 CMR 71.05",art17567p0⟩

-- 950 CMR 71.06 https://www.mass.gov/regulations/950-CMR-7100-protection-of-properties-included-in-the-state-register-of-historic-places
def art17568p0 : Array Rule := #[
  -- The MHC shall establish and maintain the State Register of Historic Places.
  ⟨.duty, "The MHC", .yes, .no, "establish and maintain the State Register of Historic Places", [], (.fact "establish and maintain the State Register of Historic Places"), .review, 309680⟩,
  -- The MHC shall publish annually a complete listing of all properties included in the State Register.
  ⟨.duty, "The MHC", .yes, .no, "publish annually a complete listing of all properties included in the State Register", [], (.fact "publish annually a complete listing of all properties included in the State Register"), .draft, 309681⟩,
  -- The MHC shall publish an update in the Massachusetts Register of properties that have been added to the State Register each week.
  ⟨.duty, "The MHC", .yes, .no, "publish an update in the Massachusetts Register of properties that have been added to the State Register each week", [], (.fact "publish an update in the Massachusetts Register of properties that have been added to the State Register each week"), .draft, 309682⟩,
  -- The MHC shall maintain the most current and accurate list of properties included in the State Register, and shall make available cumulative updated lists of properties which have been added to the State Register after the date of publication of the last annual listing.
  ⟨.duty, "The MHC", .yes, .no, "maintain the most current and accurate list of properties included in the State Register, and shall make available cumulative updated lists of properties which have been added to the State Register after the date of publication of the last annual listing", [], (.both (.fact "maintain the most current and accurate list of properties included in the State Register,") (.fact "make available cumulative updated lists of properties which have been added to the State Register after the date of publication of the last annual listing")), .review, 309683⟩
]
def art17568 : Article := ⟨17568,"950 CMR 71.06",art17568p0⟩

-- 950 CMR 71.07 https://www.mass.gov/regulations/950-CMR-7100-protection-of-properties-included-in-the-state-register-of-historic-places
def art17569p0 : Array Rule := #[
  -- (1) State Body Responsibilities. Prior to any state body undertaking a project, or any state body funding or licensing, in whole or in part, a private project, the state body must notify the MHC of the project, unless the project clearly does not have an area of potential impact due to its nature.
  ⟨.duty, "State Body Responsibilities. Prior to any state body undertaking a project, or any state body funding or licensing, in whole or in part, a private project, the state body", .yes, (.fact "unless the project clearly does not have an area of potential impact due to its nature"), "notify the MHC of the project", [], (.fact "notify the MHC of the project"), .review, 309684⟩,
  -- Furthermore, the notice should be given to the MHC as early as possible in the planning process of a project, and must be given before a state body takes action or makes a decision which forecloses alternatives that could eliminate, minimize, or mitigate adverse effects, or limits the MHC's ability to comment or consult.
  ⟨.duty, "Furthermore, the notice should be given to the MHC as early as possible in the planning process of a project, and", .yes, .no, "be given before a state body takes action or makes a decision which forecloses alternatives that could eliminate, minimize, or mitigate adverse effects, or limits the MHC's ability to comment or consult", [], (.fact "be given before a state body takes action or makes a decision which forecloses alternatives that could eliminate, minimize, or mitigate adverse effects, or limits the MHC's ability to comment or consult"), .review, 309685⟩,
  -- A private project proponent may notify the MHC.
  ⟨.permission, "A private project proponent", .yes, .no, "notify the MHC", [], (.fact "notify the MHC"), .draft, 309686⟩,
  -- A state body may direct all its grantees or licensees to provide the MHC with the required notice.
  ⟨.permission, "A state body", .yes, .no, "direct all its grantees or licensees to provide the MHC with the required notice", [], (.fact "direct all its grantees or licensees to provide the MHC with the required notice"), .review, 309687⟩,
  -- In notifying the MHC, a state body or private project proponent may either complete an Environmental Notification Form as required under MEPA, or a Project Notification Form provided by the MHC.
  ⟨.permission, "In notifying the MHC, a state body or private project proponent", .yes, .no, "either complete an Environmental Notification Form as required under MEPA, or a Project Notification Form provided by the MHC", [], (.fact "either complete an Environmental Notification Form as required under MEPA, or a Project Notification Form provided by the MHC"), .review, 309688⟩,
  -- The notification form shall be completed with the most accurate and comprehensive information available.
  ⟨.duty, "The notification form", .yes, .no, "be completed with the most accurate and comprehensive information available", [], (.fact "be completed with the most accurate and comprehensive information available"), .review, 309689⟩,
  -- The form shall adequately document the information necessary for the MHC to make an informed and reasonable determination of the effect of a proposed project on State Register Properties.
  ⟨.duty, "The form", .yes, .no, "adequately document the information necessary for the MHC to make an informed and reasonable determination of the effect of a proposed project on State Register Properties", [], (.fact "adequately document the information necessary for the MHC to make an informed and reasonable determination of the effect of a proposed project on State Register Properties"), .review, 309690⟩,
  -- (2) MHC Responsibilities. The MHC will issue a written determination of effect within 30 days of receipt of an adequately documented Project Notification Form or Environmental Notification Form.
  ⟨.procedure, "MHC Responsibilities. The MHC", .yes, .no, "a written determination of effect within 30 days of receipt of an adequately documented Project Notification Form or Environmental Notification Form", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "a written determination of effect within 30 days of receipt of an adequately documented Project Notification Form or Environmental Notification Form"), .review, 309691⟩,
  -- (a) Identification of State Register Properties.
  ⟨.statement, "", .yes, .no, "(a) Identification of State Register Properties.", [], (.fact "(a) Identification of State Register Properties."), .nonoperative, 309692⟩,
  -- Within 30 days of receipt of an adequately documented Project Notification Form or Environmental Notification Form, the MHC shall consult the State Register to determine whether State Register properties exist within a project's area of potential impact.
  ⟨.duty, "the MHC", (.fact "Within 30 days of receipt of an adequately documented Project Notification Form or Environmental Notification Form"), .no, "consult the State Register to determine whether State Register properties exist within a project's area of potential impact", [⟨"Within 30 days",.le,30,1,"day"⟩], (.fact "consult the State Register to determine whether State Register properties exist within a project's area of potential impact"), .review, 309693⟩,
  -- If the MHC concludes that no State Register properties exist within a project's area of potential impact, the MHC will document this conclusion and so inform the state body or the private project proponent in writing.
  ⟨.procedure, "the MHC", (.fact "If the MHC concludes that no State Register properties exist within a project's area of potential impact"), .no, "document this conclusion and so inform the state body or the private project proponent in writing", [], (.fact "document this conclusion and so inform the state body or the private project proponent in writing"), .review, 309694⟩,
  -- (b) Determination of Adverse Effect.
  ⟨.statement, "", .yes, .no, "(b) Determination of Adverse Effect.", [], (.fact "(b) Determination of Adverse Effect."), .nonoperative, 309695⟩,
  -- For each State Register property that is located within a project's area of potential impact, the MHC shall apply the Criteria of Adverse Effect to determine whether the project will have an adverse effect upon the historical, architectural, archaeological, or cultural characteristics of the property that qualified it for inclusion in the State Register.
  ⟨.construction, "For each State Register property", (.both (.fact "upon the historical, architectural, archaeological, or cultural characteristics of the property that qualified it for inclusion in the State Register") (.fact "that is located within a project's area of potential impact, the MHC")), .no, "apply the Criteria of Adverse Effect to determine whether the project will have an adverse effect", [], (.fact "apply the Criteria of Adverse Effect to determine whether the project will have an adverse effect"), .review, 309696⟩,
  -- The MHC shall make such determination in writing, specifying the reasons for the adverse effect finding.
  ⟨.duty, "The MHC", .yes, .no, "make such determination in writing, specifying the reasons for the adverse effect finding", [], (.fact "make such determination in writing, specifying the reasons for the adverse effect finding"), .draft, 309697⟩,
  -- 1. No Effect. The MHC may determine that a project will have no effect on the characteristics of a property that qualified it for inclusion in the State Register, and shall make such determination in writing.
  ⟨.permission, "1. No Effect. The MHC", .yes, .no, "determine that a project will have no effect on the characteristics of a property that qualified it for inclusion in the State Register, and shall make such determination in writing", [], (.fact "determine that a project will have no effect on the characteristics of a property that qualified it for inclusion in the State Register, and shall make such determination in writing"), .review, 309698⟩,
  -- Upon receipt of the MHC's determination that a project will have no effect, the state body may proceed with the project, or in the case of a private project, may proceed with the funding or licensing of such project.
  ⟨.permission, "the state body", (.fact "Upon receipt of the MHC's determination that a project will have no effect"), .no, "proceed with the project, or in the case of a private project, may proceed with the funding or licensing of such project", [], (.fact "proceed with the project, or in the case of a private project, may proceed with the funding or licensing of such project"), .review, 309699⟩,
  -- 2. Determination of No Adverse Effect.
  ⟨.statement, "", .yes, .no, "2. Determination of No Adverse Effect.", [], (.fact "2. Determination of No Adverse Effect."), .nonoperative, 309700⟩,
  -- The MHC may determine the effects of a project on the historical, architectural, archaeological, or cultural characteristics of the property are not adverse, and shall make such determination in writing.
  ⟨.permission, "The MHC", .yes, .no, "determine the effects of a project on the historical, architectural, archaeological, or cultural characteristics of the property are not adverse, and shall make such determination in writing", [], (.fact "determine the effects of a project on the historical, architectural, archaeological, or cultural characteristics of the property are not adverse, and shall make such determination in writing"), .review, 309701⟩,
  -- Upon receipt of the MHC's determination that a project will have no adverse effect, the state body may proceed with the project, or in the case of a private project, may proceed with the funding or licensing of such project.
  ⟨.permission, "the state body", (.fact "Upon receipt of the MHC's determination that a project will have no adverse effect"), .no, "proceed with the project, or in the case of a private project, may proceed with the funding or licensing of such project", [], (.fact "proceed with the project, or in the case of a private project, may proceed with the funding or licensing of such project"), .review, 309702⟩,
  -- 3. Determination of Adverse Effect.
  ⟨.statement, "", .yes, .no, "3. Determination of Adverse Effect.", [], (.fact "3. Determination of Adverse Effect."), .nonoperative, 309703⟩,
  -- The MHC may determine that the effects of a project on the historical, architectural, archaeological, or cultural characteristics of the property are adverse, and shall make such determination in writing, specifying the criteria of adverse effect that are met by the project.
  ⟨.permission, "The MHC", .yes, .no, "determine that the effects of a project on the historical, architectural, archaeological, or cultural characteristics of the property are adverse, and shall make such determination in writing, specifying the criteria of adverse effect that are met by the project", [], (.fact "determine that the effects of a project on the historical, architectural, archaeological, or cultural characteristics of the property are adverse, and shall make such determination in writing, specifying the criteria of adverse effect that are met by the project"), .review, 309704⟩,
  -- The MHC, the state body, and the project proponent shall immediately proceed with the consultation process.
  ⟨.duty, "The MHC, the state body, and the project proponent", .yes, .no, "immediately proceed with the consultation process", [], (.fact "immediately proceed with the consultation process"), .draft, 309705⟩,
  -- (c) Other Historical and Archaeological Assets.
  ⟨.statement, "", .yes, .no, "(c) Other Historical and Archaeological Assets.", [], (.fact "(c) Other Historical and Archaeological Assets."), .nonoperative, 309706⟩,
  -- In reviewing a Project Notification Form or an Environmental Notification Form, the MHC shall consult the Inventory to determine whether properties not listed in the State Register exist within the project's area of potential impact.
  ⟨.duty, "In reviewing a Project Notification Form or an Environmental Notification Form, the MHC", .yes, .no, "consult the Inventory to determine whether properties not listed in the State Register exist within the project's area of potential impact", [], (.fact "consult the Inventory to determine whether properties not listed in the State Register exist within the project's area of potential impact"), .draft, 309707⟩
]
def art17569p1 : Array Rule := #[
  -- If the Inventory indicates that historic properties not listed in the State Register exist within the project's area of potential impact, the MHC will so notify the state body and the project proponent.
  ⟨.procedure, "the MHC", (.fact "If the Inventory indicates that historic properties not listed in the State Register exist within the project's area of potential impact"), .no, "so notify the state body and the project proponent", [], (.fact "so notify the state body and the project proponent"), .review, 309708⟩,
  -- To the extent feasible, the MHC will notify the state body and the project proponent whether such property will be listed in the State Register prior to the conclusion of the project review under 950 CMR 71.00.
  ⟨.procedure, "To the extent feasible, the MHC", .yes, .no, "the state body and the project proponent whether such property will be listed in the State Register prior to the conclusion of the project review under 950 CMR 71.00", [], (.fact "the state body and the project proponent whether such property will be listed in the State Register prior to the conclusion of the project review under 950 CMR 71.00"), .review, 309709⟩,
  -- The MHC shall encourage the state body and the project proponent to eliminate, minimize, or mitigate adverse effects to properties included in the Inventory.
  ⟨.duty, "The MHC", .yes, .no, "encourage the state body and the project proponent to eliminate, minimize, or mitigate adverse effects to properties included in the Inventory", [], (.fact "encourage the state body and the project proponent to eliminate, minimize, or mitigate adverse effects to properties included in the Inventory"), .review, 309710⟩,
  -- (d) Failure to Request the Comments of the MHC.
  ⟨.statement, "", .yes, .no, "(d) Failure to Request the Comments of the MHC.", [], (.fact "(d) Failure to Request the Comments of the MHC."), .nonoperative, 309711⟩,
  -- Any person may advise the MHC of projects that threaten State Register properties and appear to involve a state body.
  ⟨.permission, "Any person", .yes, .no, "advise the MHC of projects that threaten State Register properties and appear to involve a state body", [], (.fact "advise the MHC of projects that threaten State Register properties and appear to involve a state body"), .review, 309712⟩,
  -- The MHC may investigate these matters.
  ⟨.permission, "The MHC", .yes, .no, "investigate these matters", [], (.fact "investigate these matters"), .draft, 309713⟩,
  -- If there is state body involvement, the state body shall fulfill its responsibilities under 950 CMR 71.00.
  ⟨.duty, "the state body", (.fact "If there is state body involvement"), .no, "fulfill its responsibilities under 950 CMR 71.00", [], (.fact "fulfill its responsibilities under 950 CMR 71.00"), .review, 309714⟩,
  -- The MHC will exercise its authority to comment to the state body even though written notification has not been received.
  ⟨.procedure, "The MHC", .yes, .no, "exercise its authority to comment to the state body even though written notification has not been received", [], (.fact "exercise its authority to comment to the state body even though written notification has not been received"), .review, 309715⟩,
  -- (e) Suspension of Action. Until the MHC issues its comments pursuant to 950 CMR 71.00, the state body and project proponent shall not undertake or sanction any action or make any irreversible commitment that could result in an adverse effect on a State Register property or would foreclose the consideration of modifications or alternatives to the proposed project that could eliminate, minimize, or mitigate such adverse effects.
  ⟨.ban, "Suspension of Action. Until the MHC issues its comments pursuant to 950 CMR 71.00, the state body and project proponent", .yes, .no, "undertake or sanction any action or make any irreversible commitment that could result in an adverse effect on a State Register property or would foreclose the consideration of modifications or alternatives to the proposed project that could eliminate, minimize, or mitigate such adverse effects", [], (.fact "undertake or sanction any action or make any irreversible commitment that could result in an adverse effect on a State Register property or would foreclose the consideration of modifications or alternatives to the proposed project that could eliminate, minimize, or mitigate such adverse effects"), .review, 309716⟩,
  -- (f) Failure of the MHC to Make a Determination.
  ⟨.statement, "", .yes, .no, "(f) Failure of the MHC to Make a Determination.", [], (.fact "(f) Failure of the MHC to Make a Determination."), .nonoperative, 309717⟩,
  -- If the MHC fails to make a determination of adverse effect within 30 days of receipt of an adequately documented Project Notification Form or Environmental Notification Form, the state body may proceed with the project, or in the case of a private project, may proceed with the funding or licensing of such project.
  ⟨.permission, "the state body", (.fact "If the MHC fails to make a determination of adverse effect within 30 days of receipt of an adequately documented Project Notification Form or Environmental Notification Form"), .no, "proceed with the project, or in the case of a private project, may proceed with the funding or licensing of such project", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "proceed with the project, or in the case of a private project, may proceed with the funding or licensing of such project"), .review, 309718⟩,
  -- (g) Project Changes. If after the MHC completes the review of a proposed project, the project substantially changes, the project proponent shall promptly notify the MHC and request a new MHC review and determination based upon the project changes.
  ⟨.duty, "Project Changes. the project substantially changes, the project proponent", (.both (.fact "If after the MHC completes the review of a proposed project") (.fact "upon the project changes")), .no, "promptly notify the MHC and request a new MHC review and determination based", [], (.fact "promptly notify the MHC and request a new MHC review and determination based"), .review, 309719⟩,
  -- The MHC shall conduct the review process to determine whether the project changes will have any adverse effect on State Register properties.
  ⟨.duty, "The MHC", .yes, .no, "conduct the review process to determine whether the project changes will have any adverse effect on State Register properties", [], (.fact "conduct the review process to determine whether the project changes will have any adverse effect on State Register properties"), .draft, 309720⟩,
  -- The MHC must make a determination of effect within 30 days of receipt of notification.
  ⟨.duty, "The MHC", .yes, .no, "make a determination of effect within 30 days of receipt of notification", [⟨"within 30 days",.le,30,1,"day"⟩], (.both (.fact "make a determination of effect") (.quantity "elapsed | within 30 days of receipt of notification" ⟨"within 30 days",.le,30,1,"day"⟩)), .review, 309721⟩,
  -- If the MHC makes an adverse effect determination, the MHC, the state body, and the project proponent shall immediately proceed with the consultation process.
  ⟨.duty, "the MHC, the state body, and the project proponent", (.fact "If the MHC makes an adverse effect determination"), .no, "immediately proceed with the consultation process", [], (.fact "immediately proceed with the consultation process"), .review, 309722⟩,
  -- A project's substantial change, requiring additional MHC review, shall consist of any changes which could reasonably be expected to cause an effect in the historical, architectural, archaeological, or cultural qualities of State Register properties.
  ⟨.construction, "A project's substantial change, requiring additional MHC review", .yes, .no, "consist of any changes which could reasonably be expected to cause an effect in the historical, architectural, archaeological, or cultural qualities of State Register properties", [], (.fact "consist of any changes which could reasonably be expected to cause an effect in the historical, architectural, archaeological, or cultural qualities of State Register properties"), .review, 309723⟩,
  -- (3) Consultation Process. Upon determination of adverse effect, the MHC Division, the state body, and the project proponent shall consult to consider project alternatives that could eliminate, minimize, or mitigate adverse effects on State Register properties.
  ⟨.duty, "Consultation Process. the MHC Division, the state body, and the project proponent", (.fact "Upon determination of adverse effect"), .no, "consult to consider project alternatives that could eliminate, minimize, or mitigate adverse effects on State Register properties", [], (.fact "consult to consider project alternatives that could eliminate, minimize, or mitigate adverse effects on State Register properties"), .review, 309724⟩,
  -- Consultation with the MHC Division shall commence within 15 days of the determination of adverse effect except where the state body or the project proponent has requested and been granted an extension by the MHC Division.
  ⟨.duty, "Consultation with the MHC Division", .yes, (.fact "except where the state body or the project proponent has requested and been granted an extension by the MHC Division"), "commence within 15 days of the determination of adverse effect", [⟨"within 15 days",.le,15,1,"day"⟩], (.both (.fact "commence") (.quantity "elapsed | within 15 days of the determination of adverse effect" ⟨"within 15 days",.le,15,1,"day"⟩)), .review, 309725⟩,
  -- The MHC Division shall invite the appropriate local historical commission or local historic district commission to participate in consultation, and may invite such commission to be a consulting party to an agreement.
  ⟨.duty, "The MHC Division", .yes, .no, "invite the appropriate local historical commission or local historic district commission to participate in consultation, and may invite such commission to be a consulting party to an agreement", [], (.fact "invite the appropriate local historical commission or local historic district commission to participate in consultation, and may invite such commission to be a consulting party to an agreement"), .review, 309726⟩,
  -- The MHC Division, the state body, or the project proponent may invite interested parties to participate in consultation or to be a consulting party to an agreement.
  ⟨.permission, "The MHC Division, the state body, or the project proponent", .yes, .no, "invite interested parties to participate in consultation or to be a consulting party to an agreement", [], (.fact "invite interested parties to participate in consultation or to be a consulting party to an agreement"), .review, 309727⟩,
  -- The views of the public are also encouraged.
  ⟨.statement, "", .yes, .no, "The views of the public are also encouraged.", [], (.fact "The views of the public are also encouraged."), .nonoperative, 309728⟩,
  -- The consultation process shall be conducted in a timely manner, and all parties should act in good faith to minimize time delays.
  ⟨.duty, "The consultation process", .yes, .no, "be conducted in a timely manner, and all parties should act in good faith to minimize time delays", [], (.fact "be conducted in a timely manner, and all parties should act in good faith to minimize time delays"), .review, 309729⟩,
  -- The consultation process may involve the following:
  ⟨.permission, "The consultation process", .yes, .no, "involve the following", [], (.fact "involve the following"), .review, 309730⟩,
  -- (a) On-Site Inspection. At the request of any of the consulting parties, the state body or project proponent shall allow on-site inspection.
  ⟨.duty, "On-Site Inspection. At the request of any of the consulting parties, the state body or project proponent", .yes, .no, "allow on-site inspection", [], (.fact "allow on-site inspection"), .review, 309731⟩
]
def art17569p2 : Array Rule := #[
  -- (b) Public Informational Meeting. At the request of any of the consulting parties or on its own initiative, the MHC may conduct a meeting open to the public, where representatives of national, state, or local units of government, representatives of local historical commissions, local historic district commissions, interested parties, and the public may receive information and express their views on the project, its effects on State Register properties, and alternative courses of action that could eliminate, minimize, or mitigate any adverse effect on such properties.
  ⟨.permission, "Public Informational Meeting. At the request of any of the consulting parties or on its own initiative, the MHC", (.fact "where representatives of national, state, or local units of government, representatives of local historical commissions, local historic district commissions, interested parties, and the public may receive information and express their views on the project, its effects on State Register properties, and alternative courses of action that could eliminate, minimize, or mitigate any adverse effect on such properties"), .no, "conduct a meeting open to the public", [], (.fact "conduct a meeting open to the public"), .review, 309732⟩,
  -- (c) Consideration of Alternatives.
  ⟨.statement, "", .yes, .no, "(c) Consideration of Alternatives.", [], (.fact "(c) Consideration of Alternatives."), .nonoperative, 309733⟩,
  -- 1. The consulting parties shall meet in order to discuss project alternatives which could eliminate, minimize, or mitigate the adverse effect.
  ⟨.duty, "1. The consulting parties", .yes, .no, "meet in order to discuss project alternatives which could eliminate, minimize, or mitigate the adverse effect", [], (.fact "meet in order to discuss project alternatives which could eliminate, minimize, or mitigate the adverse effect"), .review, 309734⟩,
  -- The state body or project proponent shall provide to the MHC all data and information necessary to identify and evaluate such alternatives.
  ⟨.duty, "The state body or project proponent", .yes, .no, "provide to the MHC all data and information necessary to identify and evaluate such alternatives", [], (.fact "provide to the MHC all data and information necessary to identify and evaluate such alternatives"), .review, 309735⟩,
  -- 2. The MHC shall maintain a record, including a record of sources of information consulted, that documents all alternatives considered during the consultation process.
  ⟨.duty, "2. The MHC", .yes, .no, "maintain a record, including a record of sources of information consulted, that documents all alternatives considered during the consultation process", [], (.fact "maintain a record, including a record of sources of information consulted, that documents all alternatives considered during the consultation process"), .review, 309736⟩,
  -- (d) Avoidance or Satisfactory Mitigation of Adverse Effect.
  ⟨.statement, "", .yes, .no, "(d) Avoidance or Satisfactory Mitigation of Adverse Effect.", [], (.fact "(d) Avoidance or Satisfactory Mitigation of Adverse Effect."), .nonoperative, 309737⟩,
  -- After a thorough review of the alternatives, the consulting parties may agree that there is a prudent and feasible alternative that eliminates, minimizes, or mitigates the adverse effects of the project.
  ⟨.permission, "the consulting parties", (.fact "After a thorough review of the alternatives"), .no, "agree that there is a prudent and feasible alternative that eliminates, minimizes, or mitigates the adverse effects of the project", [], (.fact "agree that there is a prudent and feasible alternative that eliminates, minimizes, or mitigates the adverse effects of the project"), .review, 309738⟩,
  -- Upon such agreement, the MHC shall, with the assistance of any consulting party, prepare a Memorandum of Agreement describing such alternative and submit the Memorandum to the state body and the project proponent.
  ⟨.duty, "the MHC", (.fact "Upon such agreement"), .no, "with the assistance of any consulting party, prepare a Memorandum of Agreement describing such alternative and submit the Memorandum to the state body and the project proponent", [], (.fact "with the assistance of any consulting party, prepare a Memorandum of Agreement describing such alternative and submit the Memorandum to the state body and the project proponent"), .review, 309739⟩,
  -- If the state body and the project proponent sign the Memorandum agreeing that they will comply with the measures specified to eliminate, minimize, or mitigate the adverse effect, the Memorandum shall be signed by the Executive Director on behalf of the MHC and a copy shall be sent to the state body and the project proponent.
  ⟨.duty, "minimize, or mitigate the adverse effect, the Memorandum", (.fact "If the state body and the project proponent sign the Memorandum agreeing that they will comply with the measures specified to eliminate"), .no, "be signed by the Executive Director on behalf of the MHC and a copy shall be sent to the state body and the project proponent", [], (.fact "be signed by the Executive Director on behalf of the MHC and a copy shall be sent to the state body and the project proponent"), .review, 309740⟩,
  -- (e) Acceptance of Adverse Effect. After a thorough review of the alternatives, the MHC may determine that there are no feasible or prudent alternatives to eliminate, minimize, or mitigate the adverse effects.
  ⟨.permission, "Acceptance of Adverse Effect. After a thorough review of the alternatives, the MHC", .yes, .no, "determine that there are no feasible or prudent alternatives to eliminate, minimize, or mitigate the adverse effects", [], (.fact "determine that there are no feasible or prudent alternatives to eliminate, minimize, or mitigate the adverse effects"), .review, 309741⟩,
  -- Upon such decision, the MHC shall, with the assistance of any consulting party, prepare a Statement of Acceptance of the Adverse Effect, and submit such Statement to the state body and the project proponent.
  ⟨.duty, "the MHC", (.fact "Upon such decision"), .no, "with the assistance of any consulting party, prepare a Statement of Acceptance of the Adverse Effect, and submit such Statement to the state body and the project proponent", [], (.fact "with the assistance of any consulting party, prepare a Statement of Acceptance of the Adverse Effect, and submit such Statement to the state body and the project proponent"), .review, 309742⟩,
  -- (4) Failure to Agree. After a thorough review of alternatives and consultation with the consulting parties, the project proponent, the state body, or the MHC may conclude that the parties fail to agree.
  ⟨.permission, "Failure to Agree. After a thorough review of alternatives and consultation with the consulting parties, the project proponent, the state body, or the MHC", .yes, .no, "conclude that the parties fail to agree", [], (.fact "conclude that the parties fail to agree"), .review, 309743⟩,
  -- The project proponent or state body may request the MHC, or the MHC may undertake to prepare a Memorandum of Agreement outlining the MHC's conclusion that a prudent and feasible alternative exists that would eliminate, minimize, or mitigate the adverse effects of the project.
  ⟨.permission, "The project proponent or state body", .yes, .no, "request the MHC, or the MHC may undertake to prepare a Memorandum of Agreement outlining the MHC's conclusion that a prudent and feasible alternative exists that would eliminate, minimize, or mitigate the adverse effects of the project", [], (.fact "request the MHC, or the MHC may undertake to prepare a Memorandum of Agreement outlining the MHC's conclusion that a prudent and feasible alternative exists that would eliminate, minimize, or mitigate the adverse effects of the project"), .review, 309744⟩,
  -- If the MHC concludes that the consulting parties have made reasonable and good faith efforts to complete the consultation process in a comprehensive manner, the MHC shall promptly prepare the requested Memorandum of Agreement and submit it for consideration to the state body and project proponent.
  ⟨.duty, "the MHC", (.fact "If the MHC concludes that the consulting parties have made reasonable and good faith efforts to complete the consultation process in a comprehensive manner"), .no, "promptly prepare the requested Memorandum of Agreement and submit it for consideration to the state body and project proponent", [], (.fact "promptly prepare the requested Memorandum of Agreement and submit it for consideration to the state body and project proponent"), .review, 309745⟩,
  -- Should the state body or project proponent fail to agree to comply with the specified alternative, it shall so notifythe MHC.
  ⟨.duty, "Should the state body or project proponent fail to agree to comply with the specified alternative, it", .yes, .no, "so notifythe MHC", [], (.fact "so notifythe MHC"), .draft, 309746⟩,
  -- The proposed Memorandum of Agreement shall be placed on the agenda of a regular meeting of the MHC for consideration within 60 days of receipt of such notification.
  ⟨.duty, "The proposed Memorandum of Agreement", .yes, .no, "be placed on the agenda of a regular meeting of the MHC for consideration within 60 days of receipt of such notification", [⟨"within 60 days",.le,60,1,"day"⟩], (.both (.fact "be placed on the agenda of a regular meeting of the MHC for consideration") (.quantity "elapsed | within 60 days of receipt of such notification" ⟨"within 60 days",.le,60,1,"day"⟩)), .review, 309747⟩,
  -- Consideration of the proposed Memorandum of Agreement may, with the concurrence of the MHC, be postponed at the request of the state body or project proponent.
  ⟨.permission, "Consideration of the proposed Memorandum of Agreement", .yes, .no, "with the concurrence of the MHC, be postponed at the request of the state body or project proponent", [], (.fact "with the concurrence of the MHC, be postponed at the request of the state body or project proponent"), .review, 309748⟩,
  -- The state body shall not proceed with the project, or in the case of a private project, shall not proceed with the funding or licensing of the project, and the private project proponent shall not proceed with the project until the MHC issues its comments.
  ⟨.ban, "The state body", .yes, .no, "proceed with the project, or in the case of a private project, shall not proceed with the funding or licensing of the project, and the private project proponent shall not proceed with the project until the MHC issues its comments", [], (.fact "proceed with the project, or in the case of a private project, shall not proceed with the funding or licensing of the project, and the private project proponent shall not proceed with the project until the MHC issues its comments"), .review, 309749⟩,
  -- (5) Massachusetts Historical Commission Meeting.
  ⟨.statement, "", .yes, .no, "(5) Massachusetts Historical Commission Meeting.", [], (.fact "(5) Massachusetts Historical Commission Meeting."), .nonoperative, 309750⟩,
  -- (a) Consideration of the Proposed Memorandum of Agreement.
  ⟨.statement, "", .yes, .no, "(a) Consideration of the Proposed Memorandum of Agreement.", [], (.fact "(a) Consideration of the Proposed Memorandum of Agreement."), .nonoperative, 309751⟩,
  -- In considering the proposed Memorandum of Agreement, the MHC shall review the following information: 1.
  ⟨.duty, "In considering the proposed Memorandum of Agreement, the MHC", .yes, .no, "review the following information: 1", [], (.fact "review the following information: 1"), .review, 309752⟩,
  -- The Project Notification Form or Environmental Notification Form;
  ⟨.statement, "", .yes, .no, "The Project Notification Form or Environmental Notification Form;", [], (.fact "The Project Notification Form or Environmental Notification Form;"), .nonoperative, 309753⟩,
  -- 2. The Determination of Adverse Effect;
  ⟨.statement, "", .yes, .no, "2. The Determination of Adverse Effect;", [], (.fact "2. The Determination of Adverse Effect;"), .nonoperative, 309754⟩,
  -- 3. The information listing the property in the State Register of Historic Places;
  ⟨.statement, "", .yes, .no, "3. The information listing the property in the State Register of Historic Places;", [], (.fact "3. The information listing the property in the State Register of Historic Places;"), .nonoperative, 309755⟩
]
def art17569p3 : Array Rule := #[
  -- 4. Any additional information submitted by the state body or project proponent, including any counter Memorandum of Agreement;
  ⟨.statement, "", .yes, .no, "4. Any additional information submitted by the state body or project proponent, including any counter Memorandum of Agreement;", [], (.fact "4. Any additional information submitted by the state body or project proponent, including any counter Memorandum of Agreement;"), .nonoperative, 309756⟩,
  -- and 5. Any information submitted by other consulting parties, by the Executive Director, or by the public.
  ⟨.statement, "", .yes, .no, "and 5. Any information submitted by other consulting parties, by the Executive Director, or by the public.", [], (.fact "and 5. Any information submitted by other consulting parties, by the Executive Director, or by the public."), .nonoperative, 309757⟩,
  -- All information must be submitted to the MHC, in writing, at least ten days prior to the meeting at which the proposed Memorandum of Agreement shall be reviewed, unless a shorter period of time is approved by the MHC.
  ⟨.duty, "All information", .yes, (.fact "unless a shorter period of time is approved by the MHC"), "be submitted to the MHC, in writing, at least ten days prior to the meeting at which the proposed Memorandum of Agreement shall be reviewed", [⟨"at least ten days",.ge,10,1,"day"⟩], (.fact "be submitted to the MHC, in writing, at least ten days prior to the meeting at which the proposed Memorandum of Agreement shall be reviewed"), .review, 309758⟩,
  -- (b) Statements to the MHC. At the scheduled MHC meeting, the state body and the project proponent shall discuss with the MHC alternatives to the project and means of eliminating, minimizing, or mitigating the adverse effects.
  ⟨.duty, "Statements to the MHC. At the scheduled MHC meeting, the state body and the project proponent", .yes, .no, "discuss with the MHC alternatives to the project and means of eliminating, minimizing, or mitigating the adverse effects", [], (.fact "discuss with the MHC alternatives to the project and means of eliminating, minimizing, or mitigating the adverse effects"), .review, 309759⟩,
  -- Other consulting parties, interested public and private organizations, or individuals maymake oral or written remarks to the MHC, provided that they notify the Executive Director at least two days in advance of the meeting, unless prior notification is waived by the MHC.
  ⟨.exceptionRule, "Other consulting parties, interested public and private organizations, or individuals maymake oral or written remarks to the MHC", (.fact "provided that they notify the Executive Director at least two days in advance of the meeting"), (.fact "unless prior notification"), "by the MHC", [⟨"at least two days",.ge,2,1,"day"⟩], (.fact "by the MHC"), .review, 309760⟩,
  -- (c) Comments of the MHC. Within 20 days after the MHC meeting, the MHC shall submit to the state body and the project proponent either a finding of acceptance of adverse effect or a statement specifying prudent and feasible alternatives that exist to eliminate, minimize, or mitigate the adverse effects.
  ⟨.duty, "Comments of the MHC. Within 20 days after the MHC meeting, the MHC", .yes, .no, "submit to the state body and the project proponent either a finding of acceptance of adverse effect or a statement specifying prudent and feasible alternatives that exist to eliminate, minimize, or mitigate the adverse effects", [⟨"Within 20 days",.le,20,1,"day"⟩], (.fact "submit to the state body and the project proponent either a finding of acceptance of adverse effect or a statement specifying prudent and feasible alternatives that exist to eliminate, minimize, or mitigate the adverse effects"), .review, 309761⟩,
  -- If there is a consensus at the conclusion of the meeting, the state body and the project proponent may request that a Joint Memorandum of Prudent and Feasible Alternatives be prepared.
  ⟨.permission, "the state body and the project proponent", (.fact "If there is a consensus at the conclusion of the meeting"), .no, "request that a Joint Memorandum of Prudent and Feasible Alternatives be prepared", [], (.fact "request that a Joint Memorandum of Prudent and Feasible Alternatives be prepared"), .review, 309762⟩,
  -- (d) Joint Memorandum. If a Joint Memorandum of Prudent and Feasible Alternatives is prepared, and the state body and project proponent sign such Memorandum agreeing to comply with the measures stipulated to eliminate, minimize, or mitigate the adverse effect, then the state body may proceed with the project, or in the case of a private project, may proceed with funding or licensing such project.
  ⟨.permission, "Joint Memorandum. and the state body and project proponent sign such Memorandum agreeing to comply with the measures stipulated to eliminate, minimize, or mitigate the adverse effect, then the state body", (.fact "If a Joint Memorandum of Prudent and Feasible Alternatives is prepared"), .no, "proceed with the project, or in the case of a private project, may proceed with funding or licensing such project", [], (.fact "proceed with the project, or in the case of a private project, may proceed with funding or licensing such project"), .review, 309763⟩,
  -- The Joint Memorandum of Prudent and Feasible Alternatives shall be prepared by the MHC with the assistance of any consulting party in a timely manner.
  ⟨.duty, "The Joint Memorandum of Prudent and Feasible Alternatives", .yes, .no, "be prepared by the MHC with the assistance of any consulting party in a timely manner", [], (.fact "be prepared by the MHC with the assistance of any consulting party in a timely manner"), .review, 309764⟩,
  -- (e) State Body Action in Response to MHC Comments.
  ⟨.statement, "", .yes, .no, "(e) State Body Action in Response to MHC Comments.", [], (.fact "(e) State Body Action in Response to MHC Comments."), .nonoperative, 309765⟩,
  -- If either the state body or the project proponent fails to agree to comply with the MHC's Statement of Prudent and Feasible Alternatives or proposed Joint Memorandum of Prudent and Feasible Alternatives, then the state body or the project proponent shall prepare a detailed response explaining why such state body or project proponent refuses to adopt the MHC's finding.
  ⟨.duty, "then the state body or the project proponent", (.fact "If either the state body or the project proponent fails to agree to comply with the MHC's Statement of Prudent and Feasible Alternatives or proposed Joint Memorandum of Prudent and Feasible Alternatives"), .no, "prepare a detailed response explaining why such state body or project proponent refuses to adopt the MHC's finding", [], (.fact "prepare a detailed response explaining why such state body or project proponent refuses to adopt the MHC's finding"), .review, 309766⟩,
  -- No state body shall proceed with the project or in the case of a private project, no state body shall fund or license such project, and no project proponent shall proceed with the project until ten days after the submission of such response to the MHC.
  ⟨.ban, "state body", .yes, .no, "proceed with the project or in the case of a private project, no state body shall fund or license such project, and no project proponent shall proceed with the project until ten days after the submission of such response to the MHC", [], (.fact "proceed with the project or in the case of a private project, no state body shall fund or license such project, and no project proponent shall proceed with the project until ten days after the submission of such response to the MHC"), .review, 309767⟩
]
def art17569 : Article := ⟨17569,"950 CMR 71.07",((art17569p0 ++ art17569p1) ++ (art17569p2 ++ art17569p3))⟩

-- 950 CMR 71.08 https://www.mass.gov/regulations/950-CMR-7100-protection-of-properties-included-in-the-state-register-of-historic-places
def art17570p0 : Array Rule := #[
  -- The MHC encourages maximum public participation in the review process under 950 CMR 71.00.
  ⟨.statement, "", .yes, .no, "The MHC encourages maximum public participation in the review process under 950 CMR 71.00.", [], (.fact "The MHC encourages maximum public participation in the review process under 950 CMR 71.00."), .nonoperative, 309768⟩,
  -- The MHC and the state body should seek assistance from local historical commissions, local historic district commissions, interested parties, the public, units of state and local government, and public and private organizations in determining effect and developing alternatives to eliminate, minimize, or mitigate any adverse effect.
  ⟨.procedure, "The MHC and the state body", .yes, .no, "seek assistance from local historical commissions, local historic district commissions, interested parties, the public, units of state and local government, and public and private organizations in determining effect and developing alternatives to eliminate, minimize, or mitigate any adverse effect", [], (.fact "seek assistance from local historical commissions, local historic district commissions, interested parties, the public, units of state and local government, and public and private organizations in determining effect and developing alternatives to eliminate, minimize, or mitigate any adverse effect"), .review, 309769⟩,
  -- The MHC should make readily available, to the extent allowed by law, documents, materials, and other information and data concerning the project and its effects to State Register properties.
  ⟨.procedure, "The MHC", .yes, .no, "make readily available, to the extent allowed by law, documents, materials, and other information and data concerning the project and its effects to State Register properties", [], (.fact "make readily available, to the extent allowed by law, documents, materials, and other information and data concerning the project and its effects to State Register properties"), .review, 309770⟩,
  -- The MHC should make the public aware of informational meetings and the availability of other information related to the review of individual projects, such as a Determination of Adverse Effect, an Acceptance of Adverse Effect, a Memorandum of Agreement, a Joint Memorandum of Prudent and Feasible Alternatives, and a state body's response refusing to adopt the MHC's findings.
  ⟨.procedure, "The MHC", .yes, .no, "make the public aware of informational meetings and the availability of other information related to the review of individual projects, such as a Determination of Adverse Effect, an Acceptance of Adverse Effect, a Memorandum of Agreement, a Joint Memorandum of Prudent and Feasible Alternatives, and a state body's response refusing to adopt the MHC's findings", [], (.fact "make the public aware of informational meetings and the availability of other information related to the review of individual projects, such as a Determination of Adverse Effect, an Acceptance of Adverse Effect, a Memorandum of Agreement, a Joint Memorandum of Prudent and Feasible Alternatives, and a state body's response refusing to adopt the MHC's findings"), .review, 309771⟩,
  -- Informing the public may include:
  ⟨.permission, "Informing the public", .yes, .no, "include", [], (.fact "include"), .review, 309772⟩,
  -- (a) mailing notice to those who have requested information on an individual project;
  ⟨.statement, "", .yes, .no, "(a) mailing notice to those who have requested information on an individual project;", [], (.fact "(a) mailing notice to those who have requested information on an individual project;"), .nonoperative, 309773⟩,
  -- (b) placing notice in local newspapers or newsletters;
  ⟨.statement, "", .yes, .no, "(b) placing notice in local newspapers or newsletters;", [], (.fact "(b) placing notice in local newspapers or newsletters;"), .nonoperative, 309774⟩,
  -- (c) posting notices on- and off-site;
  ⟨.statement, "", .yes, .no, "(c) posting notices on- and off-site;", [], (.fact "(c) posting notices on- and off-site;"), .nonoperative, 309775⟩,
  -- (d) soliciting relevant information from the public;
  ⟨.statement, "", .yes, .no, "(d) soliciting relevant information from the public;", [], (.fact "(d) soliciting relevant information from the public;"), .nonoperative, 309776⟩,
  -- (e) holding or sponsoring public meetings;
  ⟨.statement, "", .yes, .no, "(e) holding or sponsoring public meetings;", [], (.fact "(e) holding or sponsoring public meetings;"), .nonoperative, 309777⟩,
  -- (f) publishing notice of decisions regarding review of individual projects in the Massachusetts Register;
  ⟨.statement, "", .yes, .no, "(f) publishing notice of decisions regarding review of individual projects in the Massachusetts Register;", [], (.fact "(f) publishing notice of decisions regarding review of individual projects in the Massachusetts Register;"), .nonoperative, 309778⟩,
  -- and (g) publishing notice of decisions or other actions under 950 CMR 71.00 in the Environmental Monitor published by the Executive Office of Environmental Affairs.
  ⟨.statement, "", .yes, .no, "and (g) publishing notice of decisions or other actions under 950 CMR 71.00 in the Environmental Monitor published by the Executive Office of Environmental Affairs.", [], (.fact "and (g) publishing notice of decisions or other actions under 950 CMR 71.00 in the Environmental Monitor published by the Executive Office of Environmental Affairs."), .nonoperative, 309779⟩
]
def art17570 : Article := ⟨17570,"950 CMR 71.08",art17570p0⟩

-- 950 CMR 71.09 https://www.mass.gov/regulations/950-CMR-7100-protection-of-properties-included-in-the-state-register-of-historic-places
def art17571p0 : Array Rule := #[
  -- (1) Application. At the request of a state body, the MHC shall consider execution of a Programmatic Memorandum of Agreement to fulfill the state body's responsibilities under M.G.L. c. 9, §§ 26 through 27C for a particular program or class of projects that would otherwise require numerous individual project reviews.
  ⟨.duty, "Application. At the request of a state body, the MHC", .yes, .no, "consider execution of a Programmatic Memorandum of Agreement to fulfill the state body's responsibilities under M.G.L. c. 9, §§ 26 through 27C for a particular program or class of projects that would otherwise require numerous individual project reviews", [], (.fact "consider execution of a Programmatic Memorandum of Agreement to fulfill the state body's responsibilities under M.G.L. c. 9, §§ 26 through 27C for a particular program or class of projects that would otherwise require numerous individual project reviews"), .review, 309780⟩,
  -- The Programmatic Memorandum of Agreement may specify categories of projects that shall be exempt from further review, categories of projects where review could be best accomplished on a program-wide rather than individual project basis, or coordinated process and schedule for review.
  ⟨.permission, "The Programmatic Memorandum of Agreement", (.fact "where review could be best accomplished on a program-wide rather than individual project basis, or coordinated process and schedule for review"), .no, "specify categories of projects that shall be exempt from further review, categories of projects", [], (.fact "specify categories of projects that shall be exempt from further review, categories of projects"), .review, 309781⟩,
  -- Agencies which are legally required to hold adjudicatory proceedings, are particularly encouraged to request a Programmatic Memorandum of Agreement.
  ⟨.statement, "", .yes, .no, "Agencies which are legally required to hold adjudicatory proceedings, are particularly encouraged to request a Programmatic Memorandum of Agreement.", [], (.fact "Agencies which are legally required to hold adjudicatory proceedings, are particularly encouraged to request a Programmatic Memorandum of Agreement."), .nonoperative, 309782⟩,
  -- (2) Consultation Process. At the request of a state body, the state body and the MHC shall consult to develop a Programmatic Memorandum of Agreement.
  ⟨.duty, "Consultation Process. At the request of a state body, the state body and the MHC", .yes, .no, "consult to develop a Programmatic Memorandum of Agreement", [], (.fact "consult to develop a Programmatic Memorandum of Agreement"), .review, 309783⟩,
  -- Upon agreement, the MHC shall, with the assistance of the state body, draft a Programmatic Memorandum of Agreement outlining the review procedures for programs conducted by the state body and listing the types of action exempt from review.
  ⟨.duty, "the MHC", (.fact "Upon agreement"), .no, "with the assistance of the state body, draft a Programmatic Memorandum of Agreement outlining the review procedures for programs conducted by the state body and listing the types of action exempt from review", [], (.fact "with the assistance of the state body, draft a Programmatic Memorandum of Agreement outlining the review procedures for programs conducted by the state body and listing the types of action exempt from review"), .review, 309784⟩,
  -- The MHC shall submit a draft of the proposed Programmatic Memorandum of Agreement to the state body.
  ⟨.duty, "The MHC", .yes, .no, "submit a draft of the proposed Programmatic Memorandum of Agreement to the state body", [], (.fact "submit a draft of the proposed Programmatic Memorandum of Agreement to the state body"), .draft, 309785⟩,
  -- If the state body signs the proposed Programmatic Memorandum agreeing that it will comply with the measures specified to eliminate, minimize, or mitigate adverse effects to State Register properties, then the proposed Programmatic Memorandum of Agreement shall be placed on the agenda of a MHC meeting to be held within 60 days of receipt of the signed Proposed Memorandum.
  ⟨.duty, "minimize, or mitigate adverse effects to State Register properties, then the proposed Programmatic Memorandum of Agreement", (.fact "If the state body signs the proposed Programmatic Memorandum agreeing that it will comply with the measures specified to eliminate"), .no, "be placed on the agenda of a MHC meeting to be held within 60 days of receipt of the signed Proposed Memorandum", [⟨"within 60 days",.le,60,1,"day"⟩], (.both (.fact "be placed on the agenda of a MHC meeting to be held") (.quantity "elapsed | within 60 days of receipt of the signed Proposed Memorandum" ⟨"within 60 days",.le,60,1,"day"⟩)), .review, 309786⟩,
  -- The MHC shall notify the state body of the time and place of the MHC meeting.
  ⟨.duty, "The MHC", .yes, .no, "notify the state body of the time and place of the MHC meeting", [], (.fact "notify the state body of the time and place of the MHC meeting"), .review, 309787⟩,
  -- (3) Consideration of the Proposed Programmatic Memorandum of Agreement.
  ⟨.statement, "", .yes, .no, "(3) Consideration of the Proposed Programmatic Memorandum of Agreement.", [], (.fact "(3) Consideration of the Proposed Programmatic Memorandum of Agreement."), .nonoperative, 309788⟩,
  -- The MHC shall review the proposed Programmatic Memorandum of Agreement and consider any additional information submitted by the state body or by the public.
  ⟨.duty, "The MHC", .yes, .no, "review the proposed Programmatic Memorandum of Agreement and consider any additional information submitted by the state body or by the public", [], (.fact "review the proposed Programmatic Memorandum of Agreement and consider any additional information submitted by the state body or by the public"), .review, 309789⟩,
  -- Within ten days of the meeting, the MHC shall direct the Executive Director to either sign and execute the Programmatic Memorandum of Agreement on behalf of the MHC, or revise the Programmatic Memorandum of Agreement in accordance with the recommendations of the MHC and consult with the state body to develop a revised Programmatic Memorandum of Agreement.
  ⟨.duty, "the MHC", (.fact "Within ten days of the meeting"), .no, "direct the Executive Director to either sign and execute the Programmatic Memorandum of Agreement on behalf of the MHC, or revise the Programmatic Memorandum of Agreement in accordance with the recommendations of the MHC and consult with the state body to develop a revised Programmatic Memorandum of Agreement", [⟨"Within ten days",.le,10,1,"day"⟩], (.fact "direct the Executive Director to either sign and execute the Programmatic Memorandum of Agreement on behalf of the MHC, or revise the Programmatic Memorandum of Agreement in accordance with the recommendations of the MHC and consult with the state body to develop a revised Programmatic Memorandum of Agreement"), .review, 309790⟩
]
def art17571 : Article := ⟨17571,"950 CMR 71.09",art17571p0⟩

-- 950 CMR 71.10 https://www.mass.gov/regulations/950-CMR-7100-protection-of-properties-included-in-the-state-register-of-historic-places
def art17572p0 : Array Rule := #[
  -- In the rare situation where immediate action by a state body is essential to avoid or eliminate an imminent threat to the public health or safety, or a serious and immediate threat to the environment, a project may commence without compliance with the MHC review process pursuant to M.G.L. c. 9, §§ 26 through 27C;
  ⟨.permission, "In the rare situation or a serious and immediate threat to the environment, a project", (.fact "where immediate action by a state body is essential to avoid or eliminate an imminent threat to the public health or safety"), .no, "commence without compliance with the MHC review process pursuant to M.G.L. c. 9, §§ 26 through 27C", [], (.fact "commence without compliance with the MHC review process pursuant to M.G.L. c. 9, §§ 26 through 27C"), .review, 309791⟩,
  -- provided that wherever practicable the state body must obtain the prior written approval of the MHC.
  ⟨.duty, "", (.fact "provided that wherever practicable the state body"), .no, "obtain the prior written approval of the MHC", [], (.fact "obtain the prior written approval of the MHC"), .review, 309792⟩,
  -- In cases where written notice is not practicable, the state body must make a good faith effort to obtain the prior oral approval of the MHC by telephone, during normal business hours.
  ⟨.duty, "In cases the state body", (.fact "where written notice is not practicable"), .no, "make a good faith effort to obtain the prior oral approval of the MHC by telephone, during normal business hours", [], (.fact "make a good faith effort to obtain the prior oral approval of the MHC by telephone, during normal business hours"), .review, 309793⟩,
  -- In all cases, written notification will be required within ten days of the commencement of the project providing all available information concerning the scope and details of the project.
  ⟨.procedure, "In all cases, written notification", .yes, .no, "be required within ten days of the commencement of the project providing all available information concerning the scope and details of the project", [⟨"within ten days",.le,10,1,"day"⟩], (.fact "be required within ten days of the commencement of the project providing all available information concerning the scope and details of the project"), .review, 309794⟩,
  -- Within 30 days of the initiation of a project triggered by an emergency situation, the state body or the project proponent shall commence full compliance with the provisions of 950 CMR 71.00.
  ⟨.duty, "the state body or the project proponent", (.fact "Within 30 days of the initiation of a project triggered by an emergency situation"), .no, "commence full compliance with the provisions of 950 CMR 71.00", [⟨"Within 30 days",.le,30,1,"day"⟩], (.fact "commence full compliance with the provisions of 950 CMR 71.00"), .review, 309795⟩,
  -- Any emergency action taken under 950 CMR 71.10 prior to notification to the MHC shall be the minimum action necessary to avoid or eliminate the imminent threat to the public health, safety, or the environment.
  ⟨.construction, "Any emergency action taken under 950 CMR 71.10 prior to notification to the MHC", .yes, .no, "be the minimum action necessary to avoid or eliminate the imminent threat to the public health, safety, or the environment", [], (.fact "be the minimum action necessary to avoid or eliminate the imminent threat to the public health, safety, or the environment"), .review, 309796⟩,
  -- Where the reasons for undertaking emergency measures no longer exist, any emergency action taken under 950 CMR 71.10 shall cease until the provisions of 950 CMR 71.00 have been complied with.
  ⟨.duty, "any emergency action taken under 950 CMR 71.10", (.fact "Where the reasons for undertaking emergency measures no longer exist"), .no, "cease until the provisions of 950 CMR 71.00 have been complied with", [], (.fact "cease until the provisions of 950 CMR 71.00 have been complied with"), .review, 309797⟩
]
def art17572 : Article := ⟨17572,"950 CMR 71.10",art17572p0⟩

-- 950 CMR 71.11 https://www.mass.gov/regulations/950-CMR-7100-protection-of-properties-included-in-the-state-register-of-historic-places
def art17573p0 : Array Rule := #[
  -- Should a state body or a private project proponent fail to notify the MHC about a project, to provide the MHC with the information necessary to determine whether the project will adversely affect a State Register property, to identify and assess alternatives to the project, to meet with the MHC to discuss alternatives, or to respond in detail to the MHC's Statement of Prudent or Feasible Alternatives, or proposed Joint Memorandum of Prudent and Feasible Alternatives, then the state body shall not proceed with the project or in the case of a private project, shall not fund or license such project, until the MHC states that such failure has not frustrated the purpose of M.G.L. c. 9, §§ 26 through 27C.
  ⟨.ban, "Should a state body or a private project proponent fail to notify the MHC about a project, to provide the MHC with the information necessary to determine whether the project will adversely affect a State Register property, to identify and assess alternatives to the project, to meet with the MHC to discuss alternatives, or to respond in detail to the MHC's Statement of Prudent or Feasible Alternatives, or proposed Joint Memorandum of Prudent and Feasible Alternatives, then the state body", .yes, .no, "proceed with the project or in the case of a private project, shall not fund or license such project, until the MHC states that such failure has not frustrated the purpose of M.G.L. c. 9, §§ 26 through 27C", [], (.fact "proceed with the project or in the case of a private project, shall not fund or license such project, until the MHC states that such failure has not frustrated the purpose of M.G.L. c. 9, §§ 26 through 27C"), .review, 309798⟩
]
def art17573 : Article := ⟨17573,"950 CMR 71.11",art17573p0⟩

-- 950 CMR 71.12 https://www.mass.gov/regulations/950-CMR-7100-protection-of-properties-included-in-the-state-register-of-historic-places
def art17574p0 : Array Rule := #[
  -- APPENDIX A MASSACHUSETTS HISTORICAL COMMISSION 220 MORRISSEY BOULEVARD BOSTON, MA 02125 PROJECT NOTIFICATION FORM Project Name Location/Address City/Town Project Proponent Name Address City/Town/Zip/Telephone Agency license or funding for the project (list all licenses, permits, approvals, grants or other entitlements being sought from state and federal agencies).
  ⟨.statement, "", .yes, .no, "APPENDIX A MASSACHUSETTS HISTORICAL COMMISSION 220 MORRISSEY BOULEVARD BOSTON, MA 02125 PROJECT NOTIFICATION FORM Project Name Location/Address City/Town Project Proponent Name Address City/Town/Zip/Telephone Agency license or funding for the project (list all licenses, permits, approvals, grants or other entitlements being sought from state and federal agencies).", [], (.fact "APPENDIX A MASSACHUSETTS HISTORICAL COMMISSION 220 MORRISSEY BOULEVARD BOSTON, MA 02125 PROJECT NOTIFICATION FORM Project Name Location/Address City/Town Project Proponent Name Address City/Town/Zip/Telephone Agency license or funding for the project (list all licenses, permits, approvals, grants or other entitlements being sought from state and federal agencies)."), .nonoperative, 309799⟩,
  -- Agency Name Type of License or Funding (specify) Project Description (narrative) Does the project include demolition?
  ⟨.inclusion, "Agency Name Type of License or Funding (specify) Project Description (narrative) Does the project", .yes, .no, "demolition?", [], (.fact "demolition?"), .review, 309800⟩,
  -- If so, specify nature of demolition and describe the building(s) which are proposed for demolition.
  ⟨.statement, "", .yes, .no, "If so, specify nature of demolition and describe the building(s) which are proposed for demolition.", [], (.fact "If so, specify nature of demolition and describe the building(s) which are proposed for demolition."), .nonoperative, 309801⟩,
  -- Does the project include rehabilitation of any existing buildings?
  ⟨.inclusion, "Does the project", .yes, .no, "rehabilitation of any existing buildings?", [], (.fact "rehabilitation of any existing buildings?"), .review, 309802⟩,
  -- If so, specify nature of rehabilitation and describe the building(s) which are proposed for rehabilitation.
  ⟨.statement, "", .yes, .no, "If so, specify nature of rehabilitation and describe the building(s) which are proposed for rehabilitation.", [], (.fact "If so, specify nature of rehabilitation and describe the building(s) which are proposed for rehabilitation."), .nonoperative, 309803⟩,
  -- Does the project include new construction?
  ⟨.inclusion, "Does the project", .yes, .no, "new construction?", [], (.fact "new construction?"), .review, 309804⟩,
  -- If so, describe (attach plans and elevations if necessary).
  ⟨.statement, "", .yes, .no, "If so, describe (attach plans and elevations if necessary).", [], (.fact "If so, describe (attach plans and elevations if necessary)."), .nonoperative, 309805⟩,
  -- APPENDIX A (continued) To the best of your knowledge, are any historic or archaeological properties known to exist within the project's area of potential impact?
  ⟨.statement, "", .yes, .no, "APPENDIX A (continued) To the best of your knowledge, are any historic or archaeological properties known to exist within the project's area of potential impact?", [], (.fact "APPENDIX A (continued) To the best of your knowledge, are any historic or archaeological properties known to exist within the project's area of potential impact?"), .nonoperative, 309806⟩,
  -- If so, specify. What is the total acreage of the project area?
  ⟨.statement, "", .yes, .no, "If so, specify. What is the total acreage of the project area?", [], (.fact "If so, specify. What is the total acreage of the project area?"), .nonoperative, 309807⟩,
  -- Woodland S)))))))))Q acres Productive Resources: Wetland S))))))))))Q acres Agriculture S)))))))))Q acres Floodplain S)))))))Q acres Forestry S))))))))))))Q acres Open space S)))))))Q acres Mining/Extraction S)))Q acres Developed S))))))))Q acres Total Project Acreage S)))Q acres What is the acreage of the proposed new construction?
  ⟨.statement, "", .yes, .no, "Woodland S)))))))))Q acres Productive Resources: Wetland S))))))))))Q acres Agriculture S)))))))))Q acres Floodplain S)))))))Q acres Forestry S))))))))))))Q acres Open space S)))))))Q acres Mining/Extraction S)))Q acres Developed S))))))))Q acres Total Project Acreage S)))Q acres What is the acreage of the proposed new construction?", [], (.fact "Woodland S)))))))))Q acres Productive Resources: Wetland S))))))))))Q acres Agriculture S)))))))))Q acres Floodplain S)))))))Q acres Forestry S))))))))))))Q acres Open space S)))))))Q acres Mining/Extraction S)))Q acres Developed S))))))))Q acres Total Project Acreage S)))Q acres What is the acreage of the proposed new construction?"), .nonoperative, 309808⟩,
  -- S)))))))))Q acres What is the present land use of the project area?
  ⟨.statement, "", .yes, .no, "S)))))))))Q acres What is the present land use of the project area?", [], (.fact "S)))))))))Q acres What is the present land use of the project area?"), .nonoperative, 309809⟩,
  -- Please attach a copy of the section of the USGS quadrangle map which clearly marks the project location.
  ⟨.statement, "", .yes, .no, "Please attach a copy of the section of the USGS quadrangle map which clearly marks the project location.", [], (.fact "Please attach a copy of the section of the USGS quadrangle map which clearly marks the project location."), .nonoperative, 309810⟩,
  -- This Project Notification Form has been submitted to the MHC in compliance with 950 CMR 71.00.
  ⟨.statement, "", .yes, .no, "This Project Notification Form has been submitted to the MHC in compliance with 950 CMR 71.00.", [], (.fact "This Project Notification Form has been submitted to the MHC in compliance with 950 CMR 71.00."), .nonoperative, 309811⟩,
  -- S))))))))))))))))))))))))))))))))))))))))Q S)))))))))))))))))))))))))Q Signature of Person submitting this form Date Name Address City/Town/Zip Telephone
  ⟨.statement, "", .yes, .no, "S))))))))))))))))))))))))))))))))))))))))Q S)))))))))))))))))))))))))Q Signature of Person submitting this form Date Name Address City/Town/Zip Telephone", [], (.fact "S))))))))))))))))))))))))))))))))))))))))Q S)))))))))))))))))))))))))Q Signature of Person submitting this form Date Name Address City/Town/Zip Telephone"), .nonoperative, 309812⟩,
  -- REGULATORY AUTHORITY 950 CMR 71.00: M.G.L. c. 9, §§ 26 through 27C as amended by St. 1988, c. 254.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 71.00: M.G.L. c. 9, §§ 26 through 27C as amended by St. 1988, c. 254.", [], (.fact "REGULATORY AUTHORITY 950 CMR 71.00: M.G.L. c. 9, §§ 26 through 27C as amended by St. 1988, c. 254."), .nonoperative, 309813⟩
]
def art17574 : Article := ⟨17574,"950 CMR 71.12",art17574p0⟩

-- 950 CMR 72.01 https://www.mass.gov/regulations/950-CMR-7200-special-property-tax-assessment-for-substantial-rehabilitation-of-certain-properties-included-in-the-state-register-of-historic-places
def art17575p0 : Array Rule := #[
  -- 950 CMR 72.00 is issued pursuant to M.G.L. c. 59, as amended by St. 1996, c. 191.
  ⟨.statement, "", .yes, .no, "950 CMR 72.00 is issued pursuant to M.G.L. c. 59, as amended by St. 1996, c. 191.", [], (.fact "950 CMR 72.00 is issued pursuant to M.G.L. c. 59, as amended by St. 1996, c. 191."), .nonoperative, 309814⟩
]
def art17575 : Article := ⟨17575,"950 CMR 72.01",art17575p0⟩

-- 950 CMR 72.02 https://www.mass.gov/regulations/950-CMR-7200-special-property-tax-assessment-for-substantial-rehabilitation-of-certain-properties-included-in-the-state-register-of-historic-places
def art17576p0 : Array Rule := #[
  -- A city or town may, by adoption of an ordinance or bylaw, establish a special property tax assessment policy for the substantialrehabilitationofowner-occupied residential properties listed in the State Register.
  ⟨.permission, "A city or town", .yes, .no, "by adoption of an ordinance or bylaw, establish a special property tax assessment policy for the substantialrehabilitationofowner-occupied residential properties listed in the State Register", [], (.fact "by adoption of an ordinance or bylaw, establish a special property tax assessment policy for the substantialrehabilitationofowner-occupied residential properties listed in the State Register"), .review, 309815⟩,
  -- The Secretary, as chairman of the MHC, is authorized to promulgate regulations to implement this policy.
  ⟨.permission, "The Secretary, as chairman of the MHC", .yes, .no, "promulgate regulations to implement this policy", [], (.fact "promulgate regulations to implement this policy"), .draft, 309816⟩
]
def art17576 : Article := ⟨17576,"950 CMR 72.02",art17576p0⟩

-- 950 CMR 72.03 https://www.mass.gov/regulations/950-CMR-7200-special-property-tax-assessment-for-substantial-rehabilitation-of-certain-properties-included-in-the-state-register-of-historic-places
def art17577p0 : Array Rule := #[
  -- The special property tax assessment for substantial rehabilitation of owner-occupied residential properties listed in the State Register shall apply to the buildings or structures that are rehabilitated.
  ⟨.construction, "The special property tax assessment for substantial rehabilitation of owner-occupied residential properties listed in the State Register", .yes, .no, "apply to the buildings or structures that are rehabilitated", [], (.fact "apply to the buildings or structures that are rehabilitated"), .review, 309817⟩
]
def art17577 : Article := ⟨17577,"950 CMR 72.03",art17577p0⟩

-- 950 CMR 72.04 https://www.mass.gov/regulations/950-CMR-7200-special-property-tax-assessment-for-substantial-rehabilitation-of-certain-properties-included-in-the-state-register-of-historic-places
def art17578p0 : Array Rule := #[
  -- Cost of Rehabilitation shall mean the actual cost of rehabilitation relating to one or more of the following:
  ⟨.definition, "Cost of Rehabilitation", .yes, .no, "the actual cost of rehabilitation relating to one or more of the following", [], (.fact "the actual cost of rehabilitation relating to one or more of the following"), .review, 309818⟩,
  -- (a) improvements located on or within the historic building as designated;
  ⟨.statement, "", .yes, .no, "(a) improvements located on or within the historic building as designated;", [], (.fact "(a) improvements located on or within the historic building as designated;"), .nonoperative, 309819⟩,
  -- (b) improvements outside of but directly attached to the historic building which are necessary to make the building fully useable, but shall not include rentable/habitable floorspace attributable to new construction;
  ⟨.ban, "improvements outside of but directly attached to the historic building", (.fact "which are necessary to make the building fully useable, but"), .no, "include rentable/habitable floorspace attributable to new construction", [], (.fact "include rentable/habitable floorspace attributable to new construction"), .review, 309820⟩,
  -- (c) architectural and engineering services attributable to the design of the improvements;
  ⟨.statement, "", .yes, .no, "(c) architectural and engineering services attributable to the design of the improvements;", [], (.fact "(c) architectural and engineering services attributable to the design of the improvements;"), .nonoperative, 309821⟩,
  -- or (d) costs necessary to maintain the historic character or integrity of the building.
  ⟨.statement, "", .yes, .no, "or (d) costs necessary to maintain the historic character or integrity of the building.", [], (.fact "or (d) costs necessary to maintain the historic character or integrity of the building."), .nonoperative, 309822⟩,
  -- The cost of rehabilitation shall not include costs attributable to landscaping.
  ⟨.ban, "The cost of rehabilitation", .yes, .no, "include costs attributable to landscaping", [], (.fact "include costs attributable to landscaping"), .draft, 309823⟩,
  -- All expenditures contributingtothe cost of rehabilitation shall be incurred within a three year period.
  ⟨.duty, "All expenditures contributingtothe cost of rehabilitation", .yes, .no, "be incurred within a three year period", [], (.fact "be incurred within a three year period"), .review, 309824⟩,
  -- MHCshallmeanthe Massachusetts Historical Commission, a division within theOfficeoftheSecretary of the Commonwealth, as established pursuant to M.G.L. c. 9, § 26, and its staff.
  ⟨.statement, "", .yes, .no, "MHCshallmeanthe Massachusetts Historical Commission, a division within theOfficeoftheSecretary of the Commonwealth, as established pursuant to M.G.L. c. 9, § 26, and its staff.", [], (.fact "MHCshallmeanthe Massachusetts Historical Commission, a division within theOfficeoftheSecretary of the Commonwealth, as established pursuant to M.G.L. c. 9, § 26, and its staff."), .nonoperative, 309825⟩,
  -- Owner shall mean one or more natural persons who own a majority interest in residential property.
  ⟨.definition, "Owner", .yes, .no, "one or more natural persons who own a majority interest in residential property", [], (.fact "one or more natural persons who own a majority interest in residential property"), .review, 309826⟩,
  -- Rehabilitation shall mean the process ofreturninga propertyto a state of utility, through preservation, restoration, repair or alteration, which makes possible an efficient contemporary use while preserving those portions and features of the property that are significant to its historic, architectural and cultural values.
  ⟨.definition, "Rehabilitation", .yes, .no, "the process ofreturninga propertyto a state of utility, through preservation, restoration, repair or alteration, which makes possible an efficient contemporary use while preserving those portions and features of the property that are significant to its historic, architectural and cultural values", [], (.fact "the process ofreturninga propertyto a state of utility, through preservation, restoration, repair or alteration, which makes possible an efficient contemporary use while preserving those portions and features of the property that are significant to its historic, architectural and cultural values"), .review, 309827⟩,
  -- Residential Property shall mean property that is occupied exclusively for residential purposes.
  ⟨.definition, "Residential Property", .yes, .no, "property that is occupied exclusively for residential purposes", [], (.fact "property that is occupied exclusively for residential purposes"), .draft, 309828⟩,
  -- Secretary shall mean the Secretary of the Commonwealth, who pursuant to M.G.L. c. 9, § 26 is the designated chairman of the MHC.
  ⟨.definition, "Secretary", .yes, .no, "the Secretary of the Commonwealth, who pursuant to M.G.L. c. 9, § 26 is the designated chairman of the MHC", [], (.fact "the Secretary of the Commonwealth, who pursuant to M.G.L. c. 9, § 26 is the designated chairman of the MHC"), .review, 309829⟩,
  -- Secretary of the Interior's Standards shall mean the United States Secretary of the Interior's Standards for Rehabilitation, as set forth in 36 C.F.R.
  ⟨.definition, "Secretary of the Interior's Standards", .yes, .no, "the United States Secretary of the Interior's Standards for Rehabilitation, as set forth in 36 C.F.R", [], (.fact "the United States Secretary of the Interior's Standards for Rehabilitation, as set forth in 36 C.F.R"), .draft, 309830⟩,
  -- Part 68 (July 1, 1995). This reference is available for inspection and copying at the offices of the MHC.
  ⟨.statement, "", .yes, .no, "Part 68 (July 1, 1995). This reference is available for inspection and copying at the offices of the MHC.", [], (.fact "Part 68 (July 1, 1995). This reference is available for inspection and copying at the offices of the MHC."), .nonoperative, 309831⟩,
  -- State Register shall mean the State Register of Historic Places which is maintained by the MHC pursuant to M.G.L. c. 9, § 26C.
  ⟨.definition, "State Register", .yes, .no, "the State Register of Historic Places which is maintained by the MHC pursuant to M.G.L. c. 9, § 26C", [], (.fact "the State Register of Historic Places which is maintained by the MHC pursuant to M.G.L. c. 9, § 26C"), .review, 309832⟩,
  -- Substantial Rehabilitation shall include rehabilitation wherein the cost of rehabilitation is not less than 25% of the assessed value of the propertyprior to rehabilitation, and not less than 10% of the cost of rehabilitation shall be dedicated to rehabilitation of the exterior of the historic building.
  ⟨.inclusion, "Substantial Rehabilitation", .yes, .no, "rehabilitation wherein the cost of rehabilitation is not less than 25% of the assessed value of the propertyprior to rehabilitation, and not less than 10% of the cost of rehabilitation shall be dedicated to rehabilitation of the exterior of the historic building", [], (.fact "rehabilitation wherein the cost of rehabilitation is not less than 25% of the assessed value of the propertyprior to rehabilitation, and not less than 10% of the cost of rehabilitation shall be dedicated to rehabilitation of the exterior of the historic building"), .review, 309833⟩
]
def art17578 : Article := ⟨17578,"950 CMR 72.04",art17578p0⟩

-- 950 CMR 72.05 https://www.mass.gov/regulations/950-CMR-7200-special-property-tax-assessment-for-substantial-rehabilitation-of-certain-properties-included-in-the-state-register-of-historic-places
def art17579p0 : Array Rule := #[
  -- Residential, owner-occupied property which is listed in the State Register, either individually or as a contributing element within an historic district, is eligible for the special assessment.
  ⟨.right, "Residential, owner-occupied property", (.fact "which is listed in the State Register, either individually or as a contributing element within an historic district"), .no, "for the special assessment", [], (.fact "for the special assessment"), .review, 309834⟩
]
def art17579 : Article := ⟨17579,"950 CMR 72.05",art17579p0⟩

-- 950 CMR 72.06 https://www.mass.gov/regulations/950-CMR-7200-special-property-tax-assessment-for-substantial-rehabilitation-of-certain-properties-included-in-the-state-register-of-historic-places
def art17580p0 : Array Rule := #[
  -- The MHC shall apply the Secretary of the Interior's Standards in certifying that the proposed rehabilitation is eligible for the special assessment.
  ⟨.construction, "The MHC", .yes, .no, "apply the Secretary of the Interior's Standards in certifying that the proposed rehabilitation is eligible for the special assessment", [], (.fact "apply the Secretary of the Interior's Standards in certifying that the proposed rehabilitation is eligible for the special assessment"), .review, 309835⟩
]
def art17580 : Article := ⟨17580,"950 CMR 72.06",art17580p0⟩

-- 950 CMR 72.07 https://www.mass.gov/regulations/950-CMR-7200-special-property-tax-assessment-for-substantial-rehabilitation-of-certain-properties-included-in-the-state-register-of-historic-places
def art17581p0 : Array Rule := #[
  -- The increase in assessed value resulting from substantial rehabilitation of eligible properties shall be phased in one-fifth increments over a period of five years to the full assessed value of the property.
  ⟨.duty, "The increase in assessed value resulting from substantial rehabilitation of eligible properties", .yes, .no, "be phased in one-fifth increments over a period of five years to the full assessed value of the property", [], (.fact "be phased in one-fifth increments over a period of five years to the full assessed value of the property"), .review, 309836⟩
]
def art17581 : Article := ⟨17581,"950 CMR 72.07",art17581p0⟩

-- 950 CMR 72.08 https://www.mass.gov/regulations/950-CMR-7200-special-property-tax-assessment-for-substantial-rehabilitation-of-certain-properties-included-in-the-state-register-of-historic-places
def art17582p0 : Array Rule := #[
  -- (1) In order for the MHC to certify that the proposed rehabilitation meets the Secretary of the Interior's Standards, the property owner shall submit the following information ona formprovided by the MHC:
  ⟨.duty, "In order for the MHC to certify", (.fact "that the proposed rehabilitation meets the Secretary of the Interior's Standards, the property owner"), .no, "submit the following information ona formprovided by the MHC", [], (.fact "submit the following information ona formprovided by the MHC"), .review, 309837⟩,
  -- (a) description of property, including its historic background and any features which lend historic, architectural or cultural significance to the property;
  ⟨.statement, "", .yes, .no, "(a) description of property, including its historic background and any features which lend historic, architectural or cultural significance to the property;", [], (.fact "(a) description of property, including its historic background and any features which lend historic, architectural or cultural significance to the property;"), .nonoperative, 309838⟩,
  -- (b) complete rehabilitation plan, including description of work and appropriate photographic documentation, estimated work schedule and completion date;
  ⟨.statement, "", .yes, .no, "(b) complete rehabilitation plan, including description of work and appropriate photographic documentation, estimated work schedule and completion date;", [], (.fact "(b) complete rehabilitation plan, including description of work and appropriate photographic documentation, estimated work schedule and completion date;"), .nonoperative, 309839⟩,
  -- (c) if the property is located in a local historic district created pursuant to M.G.L. c. 40C or by special act of the General Court, or is designated a landmark pursuant to a special act of the General Court, or is otherwise subject to a preservation ordinance or bylaw adopted pursuant to Mass.
  ⟨.statement, "", .yes, .no, "(c) if the property is located in a local historic district created pursuant to M.G.L. c. 40C or by special act of the General Court, or is designated a landmark pursuant to a special act of the General Court, or is otherwise subject to a preservation ordinance or bylaw adopted pursuant to Mass.", [], (.fact "(c) if the property is located in a local historic district created pursuant to M.G.L. c. 40C or by special act of the General Court, or is designated a landmark pursuant to a special act of the General Court, or is otherwise subject to a preservation ordinance or bylaw adopted pursuant to Mass."), .nonoperative, 309840⟩,
  -- Const. Amend. Art. 89, § 6, or is subject to a preservation restriction placed in accordance with the provisions of M.G.L. c. 184, § 31, the owner must obtain a certificate of appropriateness or other applicable written approval for the proposed rehabilitation from the appropriate local preservation commission, and must submit a copy of that certificate or other approval tothe MHC.
  ⟨.duty, "Const. Amend. Art. 89, § 6, or is § 31, the owner", (.fact "subject to a preservation restriction placed in accordance with the provisions of M.G.L. c. 184"), .no, "obtain a certificate of appropriateness or other applicable written approval for the proposed rehabilitation from the appropriate local preservation commission, and must submit a copy of that certificate or other approval tothe MHC", [], (.both (.fact "obtain a certificate of appropriateness or other applicable written approval for the proposed rehabilitation from the appropriate local preservation commission,") (.fact "submit a copy of that certificate or other approval tothe MHC")), .review, 309841⟩,
  -- (2) Within 30 days of receipt of all necessary documentation, the MHC shall review the proposed rehabilitation and determine whether it meets the Secretary of the Interior's Standards.
  ⟨.duty, "the MHC", (.fact "Within 30 days of receipt of all necessary documentation"), .no, "review the proposed rehabilitation and determine whether it meets the Secretary of the Interior's Standards", [⟨"Within 30 days",.le,30,1,"day"⟩], (.both (.fact "review the proposed rehabilitation") (.fact "determine whether it meets the Secretary of the Interior's Standards")), .review, 309842⟩,
  -- If the MHC determines that the proposed rehabilitation meets the Secretary of the Interior's Standards, it will provide the property owner with a certificate to that effect.
  ⟨.procedure, "it", (.fact "If the MHC determines that the proposed rehabilitation meets the Secretary of the Interior's Standards"), .no, "provide the property owner with a certificate to that effect", [], (.fact "provide the property owner with a certificate to that effect"), .review, 309843⟩,
  -- If the MHC determines that the proposed rehabilitation does not meet the Secretary of the Interior's Standards, it will so inform the property owner in writing and willset forththe bases for its determination.
  ⟨.procedure, "it", (.fact "If the MHC determines that the proposed rehabilitation does not meet the Secretary of the Interior's Standards"), .no, "so inform the property owner in writing and willset forththe bases for its determination", [], (.fact "so inform the property owner in writing and willset forththe bases for its determination"), .review, 309844⟩,
  -- The MHC will provide guidance to anapplicant inrevisingthe proposed rehabilitation plan to conform with the Secretary of the Interior's Standards.
  ⟨.procedure, "The MHC", .yes, .no, "provide guidance to anapplicant inrevisingthe proposed rehabilitation plan to conform with the Secretary of the Interior's Standards", [], (.fact "provide guidance to anapplicant inrevisingthe proposed rehabilitation plan to conform with the Secretary of the Interior's Standards"), .review, 309845⟩,
  -- (3) The owner shall file an application with the municipal tax authority.
  ⟨.duty, "The owner", .yes, .no, "file an application with the municipal tax authority", [], (.fact "file an application with the municipal tax authority"), .draft, 309846⟩,
  -- The application shall be in a form determined by the municipality in its bylaw or ordinance, and shall include at a minimum the following information:
  ⟨.duty, "The application", .yes, .no, "be in a form determined by the municipality in its bylaw or ordinance, and shall include at a minimum the following information", [], (.both (.fact "be in a form determined by the municipality in its bylaw or ordinance,") (.fact "include at a minimum the following information")), .review, 309847⟩,
  -- (a) proof of ownership and occupancy;
  ⟨.statement, "", .yes, .no, "(a) proof of ownership and occupancy;", [], (.fact "(a) proof of ownership and occupancy;"), .nonoperative, 309848⟩,
  -- (b) certificate from the MHC that the rehabilitation as proposed meets the Secretary of the Interior's Standards;
  ⟨.statement, "", .yes, .no, "(b) certificate from the MHC that the rehabilitation as proposed meets the Secretary of the Interior's Standards;", [], (.fact "(b) certificate from the MHC that the rehabilitation as proposed meets the Secretary of the Interior's Standards;"), .nonoperative, 309849⟩,
  -- (c) asessed value of property prior to rehabilitation;
  ⟨.statement, "", .yes, .no, "(c) asessed value of property prior to rehabilitation;", [], (.fact "(c) asessed value of property prior to rehabilitation;"), .nonoperative, 309850⟩,
  -- and (d) total cost of rehabilitation.
  ⟨.statement, "", .yes, .no, "and (d) total cost of rehabilitation.", [], (.fact "and (d) total cost of rehabilitation."), .nonoperative, 309851⟩,
  -- (4) Within 60 days of receipt of all necessary documentation, the municipal taxing authority shall determine whether the proposed rehabilitation meets the criteria for the special assessment set forth in 950 CMR 72.00 and shall notify the owner of its decision in writing.
  ⟨.duty, "the municipal taxing authority", (.fact "Within 60 days of receipt of all necessary documentation"), .no, "determine whether the proposed rehabilitation meets the criteria for the special assessment set forth in 950 CMR 72.00 and shall notify the owner of its decision in writing", [⟨"Within 60 days",.le,60,1,"day"⟩], (.both (.fact "determine whether the proposed rehabilitation meets the criteria for the special assessment set forth in 950 CMR 72.00") (.fact "notify the owner of its decision in writing")), .review, 309852⟩,
  -- A municipality shall by ordinance or bylaw establish time frames for the effective date of a special assessment.
  ⟨.duty, "A municipality", .yes, .no, "by ordinance or bylaw establish time frames for the effective date of a special assessment", [], (.fact "by ordinance or bylaw establish time frames for the effective date of a special assessment"), .review, 309853⟩,
  -- (5) In order to be eligible for the special assessment, an owner must file the application required in 950 CMR 72.08(3) with the municipal taxing authority within two years of completion of work.
  ⟨.duty, "In order to be eligible for the special assessment, an owner", .yes, .no, "file the application required in 950 CMR 72.08(3) with the municipal taxing authority within two years of completion of work", [⟨"within two years",.le,2,1,"year"⟩], (.both (.fact "file the application required in 950 CMR 72.08(3) with the municipal taxing authority") (.quantity "elapsed | within two years of completion of work" ⟨"within two years",.le,2,1,"year"⟩)), .review, 309854⟩
]
def art17582 : Article := ⟨17582,"950 CMR 72.08",art17582p0⟩

-- 950 CMR 72.09 https://www.mass.gov/regulations/950-CMR-7200-special-property-tax-assessment-for-substantial-rehabilitation-of-certain-properties-included-in-the-state-register-of-historic-places
def art17583p0 : Array Rule := #[
  -- (1) A municipality may by ordinance or bylaw require that an owner receiving the special assessment agree to maintain the property which is the subject of the special assessment in accordance with Secretary of the Interior's Standards for a period of time not less than the duration of the special assessment.
  ⟨.permission, "A municipality", .yes, .no, "by ordinance or bylaw require that an owner receiving the special assessment agree to maintain the property which is the subject of the special assessment in accordance with Secretary of the Interior's Standards for a period of time not less than the duration of the special assessment", [], (.fact "by ordinance or bylaw require that an owner receiving the special assessment agree to maintain the property which is the subject of the special assessment in accordance with Secretary of the Interior's Standards for a period of time not less than the duration of the special assessment"), .review, 309855⟩,
  -- The municipality may further establisha procedure to revoke the special assessment for violation of that agreement.
  ⟨.permission, "The municipality", .yes, .no, "further establisha procedure to revoke the special assessment for violation of that agreement", [], (.fact "further establisha procedure to revoke the special assessment for violation of that agreement"), .draft, 309856⟩,
  -- (2) If by ordinance or bylaw a municipality requires certification that the completed rehabilitation meets the Secretary of the Interior’s Standards, such certification shall be provided by the MHC or by the applicable local preservation commission, on a form provided by the MHC.
  ⟨.duty, "such certification", (.fact "If by ordinance or bylaw a municipality requires certification that the completed rehabilitation meets the Secretary of the Interior’s Standards"), .no, "be provided by the MHC or by the applicable local preservation commission, on a form provided by the MHC", [], (.fact "be provided by the MHC or by the applicable local preservation commission, on a form provided by the MHC"), .review, 309857⟩,
  -- REGULATORY AUTHORITY 950 CMR 72.00: M.G.L. c. 59.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 72.00: M.G.L. c. 59.", [], (.fact "REGULATORY AUTHORITY 950 CMR 72.00: M.G.L. c. 59."), .nonoperative, 309858⟩
]
def art17583 : Article := ⟨17583,"950 CMR 72.09",art17583p0⟩

-- 950 CMR 73.01 https://www.mass.gov/regulations/950-CMR-7300-standards-for-the-awarding-of-a-matching-grant-pursuant-to-the-massachusetts-preservation-projects-fund
def art17584p0 : Array Rule := #[
  -- The Massachusetts Preservation Projects Fund provides matching funds and emergency funds for the preservation of historic properties, landscapes and sites listed or eligible to be listed in the State RegisterofHistoricPlaces.
  ⟨.statement, "", .yes, .no, "The Massachusetts Preservation Projects Fund provides matching funds and emergency funds for the preservation of historic properties, landscapes and sites listed or eligible to be listed in the State RegisterofHistoricPlaces.", [], (.fact "The Massachusetts Preservation Projects Fund provides matching funds and emergency funds for the preservation of historic properties, landscapes and sites listed or eligible to be listed in the State RegisterofHistoricPlaces."), .nonoperative, 309859⟩,
  -- The Massachusetts Historical Commission will award grantmatchingfunds to those projects that best meet the selection criteria and can accomplish the scope of work within the time schedule for project completion.
  ⟨.procedure, "The Massachusetts Historical Commission", .yes, .no, "award grantmatchingfunds to those projects that best meet the selection criteria and can accomplish the scope of work within the time schedule for project completion", [], (.fact "award grantmatchingfunds to those projects that best meet the selection criteria and can accomplish the scope of work within the time schedule for project completion"), .review, 309860⟩,
  -- The Secretary is authorized to distribute emergency funds.
  ⟨.permission, "The Secretary", .yes, .no, "distribute emergency funds", [], (.fact "distribute emergency funds"), .draft, 309861⟩
]
def art17584 : Article := ⟨17584,"950 CMR 73.01",art17584p0⟩

-- 950 CMR 73.02 https://www.mass.gov/regulations/950-CMR-7300-standards-for-the-awarding-of-a-matching-grant-pursuant-to-the-massachusetts-preservation-projects-fund
def art17585p0 : Array Rule := #[
  -- The Massachusetts Historical Commission is under the supervision of the Secretary of the Commonwealth.
  ⟨.statement, "", .yes, .no, "The Massachusetts Historical Commission is under the supervision of the Secretary of the Commonwealth.", [], (.fact "The Massachusetts Historical Commission is under the supervision of the Secretary of the Commonwealth."), .nonoperative, 309862⟩,
  -- The Secretary may make, amend and rescind such rules, forms, applications, and orders as are contemplated by the provisions of the General Law and 950 CMR 73.00.
  ⟨.permission, "The Secretary", .yes, .no, "make, amend and rescind such rules, forms, applications, and orders as are contemplated by the provisions of the General Law and 950 CMR 73.00", [], (.fact "make, amend and rescind such rules, forms, applications, and orders as are contemplated by the provisions of the General Law and 950 CMR 73.00"), .review, 309863⟩,
  -- Where good cause appears and waiver is not contrary to statute, and/or if applicable, the Secretary of the Interiors Standards For Historic Preservation Projects, the Secretary may permit deviation from 950 CMR 73.00.
  ⟨.permission, "and/or the Secretary of the Interiors Standards For Historic Preservation Projects, the Secretary", (.both (.fact "Where good cause appears and waiver is not contrary to statute") (.fact "if applicable")), .no, "permit deviation from 950 CMR 73.00", [], (.fact "permit deviation from 950 CMR 73.00"), .review, 309864⟩
]
def art17585 : Article := ⟨17585,"950 CMR 73.02",art17585p0⟩

-- 950 CMR 73.03 https://www.mass.gov/regulations/950-CMR-7300-standards-for-the-awarding-of-a-matching-grant-pursuant-to-the-massachusetts-preservation-projects-fund
def art17586p0 : Array Rule := #[
  -- Allowable Costs shallmeanthe applicant's costs associated with pre-development, construction, and acquisitionactivities, where historic fabric is directly involved.
  ⟨.statement, "", .yes, .no, "Allowable Costs shallmeanthe applicant's costs associated with pre-development, construction, and acquisitionactivities, where historic fabric is directly involved.", [], (.fact "Allowable Costs shallmeanthe applicant's costs associated with pre-development, construction, and acquisitionactivities, where historic fabric is directly involved."), .nonoperative, 309865⟩,
  -- The computation of these costs willbe the basis of the grant request.
  ⟨.statement, "", .yes, .no, "The computation of these costs willbe the basis of the grant request.", [], (.fact "The computation of these costs willbe the basis of the grant request."), .nonoperative, 309866⟩,
  -- Applicationshallbe the form provided by the Massachusetts Historical Commission, from whichfinal selections are made for finding.
  ⟨.statement, "", .yes, .no, "Applicationshallbe the form provided by the Massachusetts Historical Commission, from whichfinal selections are made for finding.", [], (.fact "Applicationshallbe the form provided by the Massachusetts Historical Commission, from whichfinal selections are made for finding."), .nonoperative, 309867⟩,
  -- The application sets forth the scope of the proposed project, as well as conditions of funding, and will provide details of the project and its implementation.
  ⟨.purpose, "The application", .yes, .no, "the scope of the proposed project, as well as conditions of funding, and will provide details of the project and its implementation", [], (.fact "the scope of the proposed project, as well as conditions of funding, and will provide details of the project and its implementation"), .review, 309868⟩,
  -- The Massachusetts Historical Commission will provide the applicant with published guidelines and instructions relative to the completion and evaluation of an application.
  ⟨.procedure, "The Massachusetts Historical Commission", .yes, .no, "provide the applicant with published guidelines and instructions relative to the completion and evaluation of an application", [], (.fact "provide the applicant with published guidelines and instructions relative to the completion and evaluation of an application"), .review, 309869⟩,
  -- Eligible Applicants shall include any non-profit organization and municipality which owns or has an interest in property, a landscape or a site and which is listed or eligible to be listed as further defined in application guidelines in the State Register of Historic Places.
  ⟨.inclusion, "Eligible Applicants", .yes, .no, "any non-profit organization and municipality which owns or has an interest in property, a landscape or a site and which is listed or eligible to be listed as further defined in application guidelines in the State Register of Historic Places", [], (.fact "any non-profit organization and municipality which owns or has an interest in property, a landscape or a site and which is listed or eligible to be listed as further defined in application guidelines in the State Register of Historic Places"), .review, 309870⟩,
  -- Eligible Projects shall consist of pre-development, which may include the conducting of studies necessary to enable future development or protection of a State Register property, such as historic structures report, feasibility studies and certain archaeologicalinvestigations;
  ⟨.construction, "Eligible Projects", .yes, .no, "consist of pre-development, which may include the conducting of studies necessary to enable future development or protection of a State Register property, such as historic structures report, feasibility studies and certain archaeologicalinvestigations", [], (.fact "consist of pre-development, which may include the conducting of studies necessary to enable future development or protection of a State Register property, such as historic structures report, feasibility studies and certain archaeologicalinvestigations"), .review, 309871⟩,
  -- development, which may include preservation, stabilization, protection, rehabilitation and restoration of endangered historic properties;
  ⟨.permission, "development", (.fact "which"), .no, "include preservation, stabilization, protection, rehabilitation and restoration of endangered historic properties", [], (.fact "include preservation, stabilization, protection, rehabilitation and restoration of endangered historic properties"), .review, 309872⟩,
  -- and, acquisition which encompasses a request to acquire State Register properties that are imminently threatened with inappropriate treatment, alteration or destruction.
  ⟨.statement, "", .yes, .no, "and, acquisition which encompasses a request to acquire State Register properties that are imminently threatened with inappropriate treatment, alteration or destruction.", [], (.fact "and, acquisition which encompasses a request to acquire State Register properties that are imminently threatened with inappropriate treatment, alteration or destruction."), .nonoperative, 309873⟩,
  -- Endowment Option is available for development projects only.
  ⟨.statement, "", .yes, .no, "Endowment Option is available for development projects only.", [], (.fact "Endowment Option is available for development projects only."), .nonoperative, 309874⟩,
  -- The applicant may request that 75% of the total projectcostbe funded by a Massachusetts Preservation Projects Fund grant.
  ⟨.permission, "The applicant", .yes, .no, "request that 75% of the total projectcostbe funded by a Massachusetts Preservation Projects Fund grant", [], (.fact "request that 75% of the total projectcostbe funded by a Massachusetts Preservation Projects Fund grant"), .draft, 309875⟩,
  -- The recipient agrees to set aside anadditional amount equivalent to 25% of the total project cost in an endowment fund, the interest from which would be limited to use for maintenance of the grant assisted property.
  ⟨.procedure, "The recipient", .yes, .no, "set aside anadditional amount equivalent to 25% of the total project cost in an endowment fund, the interest from which would be limited to use for maintenance of the grant assisted property", [], (.fact "set aside anadditional amount equivalent to 25% of the total project cost in an endowment fund, the interest from which would be limited to use for maintenance of the grant assisted property"), .review, 309876⟩,
  -- Endowment funds must be established with new cash only.
  ⟨.duty, "Endowment funds", .yes, .no, "be established with new cash only", [], (.fact "be established with new cash only"), .review, 309877⟩,
  -- Grant shall include matching share and endowment option monies awarded by vote of the MHC to eligible applicants in accordance with procedures described herein.
  ⟨.inclusion, "Grant", .yes, .no, "matching share and endowment option monies awarded by vote of the MHC to eligible applicants in accordance with procedures described herein", [], (.fact "matching share and endowment option monies awarded by vote of the MHC to eligible applicants in accordance with procedures described herein"), .review, 309878⟩,
  -- This shall not include emergency funds, which are to be distributed solely by the Secretary.
  ⟨.ban, "This", .yes, .no, "include emergency funds, which are to be distributed solely by the Secretary", [], (.fact "include emergency funds, which are to be distributed solely by the Secretary"), .draft, 309879⟩,
  -- Ineligible Costs shall mean that projects consisting primarily of routine maintenance, replacement of mechanicalsystems, renovation of non-historic spaces, or construction of additions, willgenerallynot be considered.
  ⟨.definition, "Ineligible Costs", .yes, .no, "that projects consisting primarily of routine maintenance, replacement of mechanicalsystems, renovation of non-historic spaces, or construction of additions, willgenerallynot be considered", [], (.fact "that projects consisting primarily of routine maintenance, replacement of mechanicalsystems, renovation of non-historic spaces, or construction of additions, willgenerallynot be considered"), .review, 309880⟩,
  -- Architectural/engineering fees are not eligible for funding.
  ⟨.exclusion, "Architectural/engineering fees", .yes, .no, "for funding", [], (.fact "for funding"), .review, 309881⟩,
  -- MHC shall mean, unless the context otherwise requires, the Massachusetts HistoricalCommission, a divisionwithinthe Office of the Secretary of the Commonwealth, and its staff, as established pursuant to M.G.
  ⟨.definition, "MHC", .yes, (.fact "unless the context otherwise requires"), "the Massachusetts HistoricalCommission, a divisionwithinthe Office of the Secretary of the Commonwealth, and its staff, as established pursuant to M.G", [], (.fact "the Massachusetts HistoricalCommission, a divisionwithinthe Office of the Secretary of the Commonwealth, and its staff, as established pursuant to M.G"), .review, 309882⟩,
  -- L. c. 9, § 26. Notices of MHC meetings are posted as required by M.G.
  ⟨.statement, "", .yes, .no, "L. c. 9, § 26. Notices of MHC meetings are posted as required by M.G.", [], (.fact "L. c. 9, § 26. Notices of MHC meetings are posted as required by M.G."), .nonoperative, 309883⟩,
  -- L. c. 30A, § 11A½ and are open to the public.
  ⟨.statement, "", .yes, .no, "L. c. 30A, § 11A½ and are open to the public.", [], (.fact "L. c. 30A, § 11A½ and are open to the public."), .nonoperative, 309884⟩,
  -- MPPF shall mean the Massachusetts Preservation Projects Fund established and funded pursuant to St. 1994, c. 85, § 2.
  ⟨.definition, "MPPF", .yes, .no, "the Massachusetts Preservation Projects Fund established and funded pursuant to St. 1994, c. 85, § 2", [], (.fact "the Massachusetts Preservation Projects Fund established and funded pursuant to St. 1994, c. 85, § 2"), .review, 309885⟩,
  -- Matching Share unless otherwise defined, shall mean that each applicant must provide a 50% dollar to dollar match to the amount of the grant.
  ⟨.definition, "Matching Share", .yes, (.fact "unless otherwise defined"), "that each applicant must provide a 50% dollar to dollar match to the amount of the grant", [], (.fact "that each applicant must provide a 50% dollar to dollar match to the amount of the grant"), .review, 309886⟩,
  -- Other state funds maynot be used as part of the matching share.
  ⟨.statement, "", .yes, .no, "Other state funds maynot be used as part of the matching share.", [], (.fact "Other state funds maynot be used as part of the matching share."), .nonoperative, 309887⟩,
  -- Preservation Restriction shall mean the instrument executed by or on behalf of the owner of the property which mandates maintenance of the property and disallows or limits acts or uses detrimental to appropriate preservation of the structure or site as described in M.G.L. c. 184, § 31.
  ⟨.definition, "Preservation Restriction", .yes, .no, "the instrument executed by or on behalf of the owner of the property which mandates maintenance of the property and disallows or limits acts or uses detrimental to appropriate preservation of the structure or site as described in M.G.L. c. 184, § 31", [], (.fact "the instrument executed by or on behalf of the owner of the property which mandates maintenance of the property and disallows or limits acts or uses detrimental to appropriate preservation of the structure or site as described in M.G.L. c. 184, § 31"), .review, 309888⟩
]
def art17586p1 : Array Rule := #[
  -- Said preservation restriction, which will be defined by the MHC, must be recorded at the appropriate Registry of Deeds before any funds will be released to a recipient.
  ⟨.duty, "Said preservation restriction", (.fact "which will be defined by the MHC"), .no, "be recorded at the appropriate Registry of Deeds before any funds will be released to a recipient", [], (.fact "be recorded at the appropriate Registry of Deeds before any funds will be released to a recipient"), .review, 309889⟩,
  -- In the case of emergency funds, preservation restrictions must be filed with the appropriate Registry of Deeds andrecordedwithinyear, before the release of funds.
  ⟨.duty, "preservation restrictions", (.fact "In the case of emergency funds"), .no, "be filed with the appropriate Registry of Deeds andrecordedwithinyear, before the release of funds", [], (.fact "be filed with the appropriate Registry of Deeds andrecordedwithinyear, before the release of funds"), .review, 309890⟩,
  -- Secretary shall mean the Secretary of the Commonwealth, who, pursuant to M.G.L. c. 9, § 26 is the designated chairman of the MHC.
  ⟨.definition, "Secretary", .yes, .no, "the Secretary of the Commonwealth, who, pursuant to M.G.L. c. 9, § 26 is the designated chairman of the MHC", [], (.fact "the Secretary of the Commonwealth, who, pursuant to M.G.L. c. 9, § 26 is the designated chairman of the MHC"), .review, 309891⟩,
  -- Secretary of the Interior's Standards shall mean the United States Secretary of the Interior's Standards for Historic Preservation Projects, as set forth in 36 C.F.R Part 68.
  ⟨.definition, "Secretary of the Interior's Standards", .yes, .no, "the United States Secretary of the Interior's Standards for Historic Preservation Projects, as set forth in 36 C.F.R Part 68", [], (.fact "the United States Secretary of the Interior's Standards for Historic Preservation Projects, as set forth in 36 C.F.R Part 68"), .draft, 309892⟩,
  -- This reference is available for inspection and copying at the offices of the MHC.
  ⟨.statement, "", .yes, .no, "This reference is available for inspection and copying at the offices of the MHC.", [], (.fact "This reference is available for inspection and copying at the offices of the MHC."), .nonoperative, 309893⟩,
  -- State Register shall mean the State Register of Historic Places which is maintained pursuant to M.G.L. c. 9, § 26C.
  ⟨.definition, "State Register", .yes, .no, "the State Register of Historic Places which is maintained pursuant to M.G.L. c. 9, § 26C", [], (.fact "the State Register of Historic Places which is maintained pursuant to M.G.L. c. 9, § 26C"), .review, 309894⟩,
  -- The State Register shall contain the following properties:
  ⟨.duty, "The State Register", .yes, .no, "contain the following properties", [], (.fact "contain the following properties"), .review, 309895⟩,
  -- (a) all districts, sites, buildings, or objects determined eligible for listing or listed in the National Register of Historic Places.
  ⟨.statement, "", .yes, .no, "(a) all districts, sites, buildings, or objects determined eligible for listing or listed in the National Register of Historic Places.", [], (.fact "(a) all districts, sites, buildings, or objects determined eligible for listing or listed in the National Register of Historic Places."), .nonoperative, 309896⟩,
  -- These include properties listed in the National Register under provisions outlined in 36 C.F.R.
  ⟨.inclusion, "These", .yes, .no, "properties listed in the National Register under provisions outlined in 36 C.F.R", [], (.fact "properties listed in the National Register under provisions outlined in 36 C.F.R"), .review, 309897⟩,
  -- Part 60, or properties formally determined eligible for listing in the National Register by the Secretary of the Interior under provisions outlined in 36 C.F.R.
  ⟨.statement, "", .yes, .no, "Part 60, or properties formally determined eligible for listing in the National Register by the Secretary of the Interior under provisions outlined in 36 C.F.R.", [], (.fact "Part 60, or properties formally determined eligible for listing in the National Register by the Secretary of the Interior under provisions outlined in 36 C.F.R."), .nonoperative, 309898⟩,
  -- Part 63; (b) all local historic districts established pursuant to M.G.L. c. 40C, or special legislation;
  ⟨.statement, "", .yes, .no, "Part 63; (b) all local historic districts established pursuant to M.G.L. c. 40C, or special legislation;", [], (.fact "Part 63; (b) all local historic districts established pursuant to M.G.L. c. 40C, or special legislation;"), .nonoperative, 309899⟩,
  -- (c) all landmarks designated under local ordinances or by-laws;
  ⟨.statement, "", .yes, .no, "(c) all landmarks designated under local ordinances or by-laws;", [], (.fact "(c) all landmarks designated under local ordinances or by-laws;"), .nonoperative, 309900⟩,
  -- (d) all structures and sites subject to preservation easements approved or held by the MHC pursuant to M.G.L. c. 184, §§ 31 and 32;
  ⟨.statement, "", .yes, .no, "(d) all structures and sites subject to preservation easements approved or held by the MHC pursuant to M.G.L. c. 184, §§ 31 and 32;", [], (.fact "(d) all structures and sites subject to preservation easements approved or held by the MHC pursuant to M.G.L. c. 184, §§ 31 and 32;"), .nonoperative, 309901⟩,
  -- (e) all historical or archaeological landmarks certified pursuant to M.G.L. c. 9, § 27;
  ⟨.statement, "", .yes, .no, "(e) all historical or archaeological landmarks certified pursuant to M.G.L. c. 9, § 27;", [], (.fact "(e) all historical or archaeological landmarks certified pursuant to M.G.L. c. 9, § 27;"), .nonoperative, 309902⟩,
  -- and, (f) all properties listed by the MHC pursuant to M.G.L. c. 9, § 26D.
  ⟨.statement, "", .yes, .no, "and, (f) all properties listed by the MHC pursuant to M.G.L. c. 9, § 26D.", [], (.fact "and, (f) all properties listed by the MHC pursuant to M.G.L. c. 9, § 26D."), .nonoperative, 309903⟩
]
def art17586 : Article := ⟨17586,"950 CMR 73.03",(art17586p0 ++ art17586p1)⟩

-- 950 CMR 73.04 https://www.mass.gov/regulations/950-CMR-7300-standards-for-the-awarding-of-a-matching-grant-pursuant-to-the-massachusetts-preservation-projects-fund
def art17587p0 : Array Rule := #[
  -- (1) Grants will be awarded by the MHC in cycles established by the MHC staff.
  ⟨.procedure, "Grants", .yes, .no, "be awarded by the MHC in cycles established by the MHC staff", [], (.fact "be awarded by the MHC in cycles established by the MHC staff"), .review, 309904⟩,
  -- Said grant cycles will be published in the Central Register and press releases will be distributed to newspapers of general and regional circulation, as well as being sent to all local historical commissions, local historic district commissions and interested parties, and will be available for inspection and copying at the offices of the MHC.
  ⟨.procedure, "Said grant cycles", .yes, .no, "be published in the Central Register and press releases will be distributed to newspapers of general and regional circulation, as well as being sent to all local historical commissions, local historic district commissions and interested parties, and will be available for inspection and copying at the offices of the MHC", [], (.fact "be published in the Central Register and press releases will be distributed to newspapers of general and regional circulation, as well as being sent to all local historical commissions, local historic district commissions and interested parties, and will be available for inspection and copying at the offices of the MHC"), .review, 309905⟩,
  -- (2) Consistent with the number of applications and qualified projects, the MHC may, at its discretion, limit the maximum amount of money which may be made available for any one project or project type.
  ⟨.permission, "Consistent with the number of applications and qualified projects, the MHC", .yes, .no, "at its discretion, limit the maximum amount of money which may be made available for any one project or project type", [], (.fact "at its discretion, limit the maximum amount of money which may be made available for any one project or project type"), .review, 309906⟩,
  -- This amount shall be published with the grants cycle.
  ⟨.duty, "This amount", .yes, .no, "be published with the grants cycle", [], (.fact "be published with the grants cycle"), .review, 309907⟩,
  -- (3) Funds will be released by the MHC once a grant recipient has expended the total project costs associated with the project and has submitted the required documentation, including evidence of a recorded preservation restriction.
  ⟨.procedure, "Funds", .yes, .no, "be released by the MHC once a grant recipient has expended the total project costs associated with the project and has submitted the required documentation, including evidence of a recorded preservation restriction", [], (.fact "be released by the MHC once a grant recipient has expended the total project costs associated with the project and has submitted the required documentation, including evidence of a recorded preservation restriction"), .review, 309908⟩
]
def art17587 : Article := ⟨17587,"950 CMR 73.04",art17587p0⟩

-- 950 CMR 73.05 https://www.mass.gov/regulations/950-CMR-7300-standards-for-the-awarding-of-a-matching-grant-pursuant-to-the-massachusetts-preservation-projects-fund
def art17588p0 : Array Rule := #[
  -- (1) The grant program will be extremely competitive and each eligible applicant applying for a matching grant from the MPPF for allowable costs associated with eligible activities must successfully complete the following two part application process: Applicant will submit to the MHC an application with supporting documentation, as described in guidelines published by the MHC staff, bya date specified in the published grant cycle.
  ⟨.duty, "The grant program will be extremely competitive and each eligible applicant applying for a matching grant from the MPPF for allowable costs associated with eligible activities", .yes, .no, "successfully complete the following two part application process: Applicant will submit to the MHC an application with supporting documentation, as described in guidelines published by the MHC staff, bya date specified in the published grant cycle", [], (.fact "successfully complete the following two part application process: Applicant will submit to the MHC an application with supporting documentation, as described in guidelines published by the MHC staff, bya date specified in the published grant cycle"), .review, 309909⟩,
  -- Applications will be reviewed, using the selection criteria set forth in 950 CMR 73.05, by the MHC staff and an ad- hoc subcommittee, to be formed from the full Commission.
  ⟨.procedure, "Applications", .yes, .no, "be reviewed, using the selection criteria set forth in 950 CMR 73.05, by the MHC staff and an ad- hoc subcommittee, to be formed from the full Commission", [], (.fact "be reviewed, using the selection criteria set forth in 950 CMR 73.05, by the MHC staff and an ad- hoc subcommittee, to be formed from the full Commission"), .review, 309910⟩,
  -- (2) The MHC staff and ad-hoc subcommittee will present those projects with the highest overall ratings to the MHC for consideration and discussion during a scheduled public meeting of the MHC.
  ⟨.procedure, "The MHC staff and ad-hoc subcommittee", .yes, .no, "present those projects with the highest overall ratings to the MHC for consideration and discussion during a scheduled public meeting of the MHC", [], (.fact "present those projects with the highest overall ratings to the MHC for consideration and discussion during a scheduled public meeting of the MHC"), .review, 309911⟩,
  -- (3) The MHC will make the final decision on whether a matching or endowment grant will be made, with consideration given to the funding level of the MPPF and scope of the proposed work.
  ⟨.procedure, "The MHC", .yes, .no, "make the final decision on whether a matching or endowment grant will be made, with consideration given to the funding level of the MPPF and scope of the proposed work", [], (.fact "make the final decision on whether a matching or endowment grant will be made, with consideration given to the funding level of the MPPF and scope of the proposed work"), .review, 309912⟩,
  -- (4) The MHC will decide, by a majority vote in open session, which qualified applicants will be awarded a grant.
  ⟨.procedure, "The MHC", .yes, .no, "decide, by a majority vote in open session, which qualified applicants will be awarded a grant", [], (.fact "decide, by a majority vote in open session, which qualified applicants will be awarded a grant"), .review, 309913⟩
]
def art17588 : Article := ⟨17588,"950 CMR 73.05",art17588p0⟩

-- 950 CMR 73.06 https://www.mass.gov/regulations/950-CMR-7300-standards-for-the-awarding-of-a-matching-grant-pursuant-to-the-massachusetts-preservation-projects-fund
def art17589p0 : Array Rule := #[
  -- (1) The application will be reviewed by the MHC staff and assigned a numerical value for satisfying the following criteria:
  ⟨.procedure, "The application", .yes, .no, "be reviewed by the MHC staff and assigned a numerical value for satisfying the following criteria", [], (.fact "be reviewed by the MHC staff and assigned a numerical value for satisfying the following criteria"), .review, 309914⟩,
  -- (a) Level of Significance, with preference given to those projects with state and national significance;
  ⟨.statement, "", .yes, .no, "(a) Level of Significance, with preference given to those projects with state and national significance;", [], (.fact "(a) Level of Significance, with preference given to those projects with state and national significance;"), .nonoperative, 309915⟩,
  -- (b) Potential for Loss or Destruction of the property, or a significant portion thereof.
  ⟨.statement, "", .yes, .no, "(b) Potential for Loss or Destruction of the property, or a significant portion thereof.", [], (.fact "(b) Potential for Loss or Destruction of the property, or a significant portion thereof."), .nonoperative, 309916⟩,
  -- Priority will be given to those properties which are under immediate threat of loss or partial or complete destruction;
  ⟨.procedure, "Priority", .yes, .no, "be given to those properties which are under immediate threat of loss or partial or complete destruction", [], (.fact "be given to those properties which are under immediate threat of loss or partial or complete destruction"), .review, 309917⟩,
  -- (c) Administrative and Financial Management Capabilities evidenced through a clearly articulated and organized application including commitment letters, compliance and authorization forms and willingness to enter into a preservation restriction with the MHC;
  ⟨.statement, "", .yes, .no, "(c) Administrative and Financial Management Capabilities evidenced through a clearly articulated and organized application including commitment letters, compliance and authorization forms and willingness to enter into a preservation restriction with the MHC;", [], (.fact "(c) Administrative and Financial Management Capabilities evidenced through a clearly articulated and organized application including commitment letters, compliance and authorization forms and willingness to enter into a preservation restriction with the MHC;"), .nonoperative, 309918⟩,
  -- (d) Appropriateness of Proposed Work consisting of technical information, including a project description, budgetary breakdown, clearly established set of priorities and compliance with Secretary of the Interior's Standards shall be demonstrated in allapplications.
  ⟨.duty, "Appropriateness of Proposed Work consisting of technical information, including a project description, budgetary breakdown, clearly established set of priorities and compliance with Secretary of the Interior's Standards", .yes, .no, "be demonstrated in allapplications", [], (.fact "be demonstrated in allapplications"), .review, 309919⟩,
  -- The application shall also require outline plans and specifications;
  ⟨.duty, "The application", .yes, .no, "also require outline plans and specifications", [], (.fact "also require outline plans and specifications"), .review, 309920⟩,
  -- (e) Statement of Need encompassing an explanation of financial circumstances including extent of financial hardship, fund-raising efforts and demonstration of the importance of receipt of grant to the successful completion of the project;
  ⟨.statement, "", .yes, .no, "(e) Statement of Need encompassing an explanation of financial circumstances including extent of financial hardship, fund-raising efforts and demonstration of the importance of receipt of grant to the successful completion of the project;", [], (.fact "(e) Statement of Need encompassing an explanation of financial circumstances including extent of financial hardship, fund-raising efforts and demonstration of the importance of receipt of grant to the successful completion of the project;"), .nonoperative, 309921⟩,
  -- (f) Extent and Nature of Public Support including support from appropriate users and community leaders as well as evidence that the applicant has approached the local historical commission for comment and consideration;
  ⟨.statement, "", .yes, .no, "(f) Extent and Nature of Public Support including support from appropriate users and community leaders as well as evidence that the applicant has approached the local historical commission for comment and consideration;", [], (.fact "(f) Extent and Nature of Public Support including support from appropriate users and community leaders as well as evidence that the applicant has approached the local historical commission for comment and consideration;"), .nonoperative, 309922⟩,
  -- (g) Consistency with Preservation and Revitalization Plans and priorities for development and protection on the state and local levels;
  ⟨.statement, "", .yes, .no, "(g) Consistency with Preservation and Revitalization Plans and priorities for development and protection on the state and local levels;", [], (.fact "(g) Consistency with Preservation and Revitalization Plans and priorities for development and protection on the state and local levels;"), .nonoperative, 309923⟩,
  -- (h) Use of Traditional Materials and historically appropriate building techniques;
  ⟨.statement, "", .yes, .no, "(h) Use of Traditional Materials and historically appropriate building techniques;", [], (.fact "(h) Use of Traditional Materials and historically appropriate building techniques;"), .nonoperative, 309924⟩,
  -- (i) Compliance with Relevant State Laws and Executive Orders, including Local Housing Policies and State Development Assistance (E.O.
  ⟨.statement, "", .yes, .no, "(i) Compliance with Relevant State Laws and Executive Orders, including Local Housing Policies and State Development Assistance (E.O.", [], (.fact "(i) Compliance with Relevant State Laws and Executive Orders, including Local Housing Policies and State Development Assistance (E.O."), .nonoperative, 309925⟩,
  -- 215) and Affirmative Action (E.O. 227) when awarding funds to cities and towns;
  ⟨.statement, "", .yes, .no, "215) and Affirmative Action (E.O. 227) when awarding funds to cities and towns;", [], (.fact "215) and Affirmative Action (E.O. 227) when awarding funds to cities and towns;"), .nonoperative, 309926⟩,
  -- (j) Geographic distribution with consideration given to the size of the project, as well as the city or town;
  ⟨.statement, "", .yes, .no, "(j) Geographic distribution with consideration given to the size of the project, as well as the city or town;", [], (.fact "(j) Geographic distribution with consideration given to the size of the project, as well as the city or town;"), .nonoperative, 309927⟩,
  -- and, (k) First Time Grants in a community will be given additional consideration.
  ⟨.procedure, "and, (k) First Time Grants in a community", .yes, .no, "be given additional consideration", [], (.fact "be given additional consideration"), .review, 309928⟩
]
def art17589 : Article := ⟨17589,"950 CMR 73.06",art17589p0⟩

-- 950 CMR 73.07 https://www.mass.gov/regulations/950-CMR-7300-standards-for-the-awarding-of-a-matching-grant-pursuant-to-the-massachusetts-preservation-projects-fund
def art17590p0 : Array Rule := #[
  -- (1) Each grant recipient shall enter into a project agreement with the MHC for the funding of the project.
  ⟨.duty, "Each grant recipient", .yes, .no, "enter into a project agreement with the MHC for the funding of the project", [], (.fact "enter into a project agreement with the MHC for the funding of the project"), .draft, 309929⟩,
  -- Such project agreement shall contain provisions which shall include, but not be limited to, the following:
  ⟨.duty, "Such project agreement", .yes, .no, "contain provisions which shall include, but not be limited to, the following", [], (.fact "contain provisions which shall include, but not be limited to, the following"), .review, 309930⟩,
  -- (a) MHC approved scope of work; (b) a preservation project schedule with targeted deadlines for the completion of various stages of the project;
  ⟨.statement, "", .yes, .no, "(a) MHC approved scope of work; (b) a preservation project schedule with targeted deadlines for the completion of various stages of the project;", [], (.fact "(a) MHC approved scope of work; (b) a preservation project schedule with targeted deadlines for the completion of various stages of the project;"), .nonoperative, 309931⟩,
  -- (c) an agreement that the grant recipient will erect a sign prescribed by the MHC, at the project site indicating that it has received matching state funds for the project;
  ⟨.procedure, "an agreement", (.fact "that the grant recipient"), .no, "erect a sign prescribed by the MHC, at the project site indicating that it has received matching state funds for the project", [], (.fact "erect a sign prescribed by the MHC, at the project site indicating that it has received matching state funds for the project"), .review, 309932⟩,
  -- (d) scheduled periodic site visits by MHC to inspect the progress of the project, including final inspection upon completion of the work;
  ⟨.statement, "", .yes, .no, "(d) scheduled periodic site visits by MHC to inspect the progress of the project, including final inspection upon completion of the work;", [], (.fact "(d) scheduled periodic site visits by MHC to inspect the progress of the project, including final inspection upon completion of the work;"), .nonoperative, 309933⟩,
  -- (e) for any total project cost in excess of $100,000, non-profit organizations may only award construction contracts to those contractors and subcontractors that make payments to hospitalization and medical benefits for all their employees employed on the project, make contributions to a retirement plan, and supplementary unemployment benefit plans for their employees;
  ⟨.permission, "for any total project cost in excess of $100,000, non-profit organizations", .yes, .no, "only award construction contracts to those contractors and subcontractors that make payments to hospitalization and medical benefits for all their employees employed on the project, make contributions to a retirement plan, and supplementary unemployment benefit plans for their employees", [⟨"in excess of $100,000",.gt,100000,1,"dollar"⟩], (.fact "only award construction contracts to those contractors and subcontractors that make payments to hospitalization and medical benefits for all their employees employed on the project, make contributions to a retirement plan, and supplementary unemployment benefit plans for their employees"), .review, 309934⟩,
  -- ; however, this requirement shall not apply where the service being contracted for is of such a specialized nature that only a limited number of sources for the service exist, and the non­ profit organization has provided documentation to MHC that sources of such services is extremely limited and MHC has made the determination that the services are of a specialized nature;
  ⟨.exceptionRule, "however, this requirement", (.fact "where the service being contracted for is of such a specialized nature that only a limited number of sources for the service exist"), .no, "and the non­ profit organization has provided documentation to MHC that sources of such services is extremely limited and MHC has made the determination that the services are of a specialized nature", [], (.fact "and the non­ profit organization has provided documentation to MHC that sources of such services is extremely limited and MHC has made the determination that the services are of a specialized nature"), .review, 309935⟩,
  -- and (f) an assurance that required documentation will be submitted upon completion of the work.
  ⟨.procedure, "and (f) an assurance", (.both (.fact "upon completion of the work") (.fact "that required documentation")), .no, "be submitted", [], (.fact "be submitted"), .review, 309936⟩,
  -- (g) Where no bids have been received from contractors that satisfy both the requirements of 950 CMR 73.07(1)(e) and the historic preservation quality assurance requirements, the Secretary of the Commonwealth may waive the requirements of 950 CMR 73.07(1)(e) where it has been demonstrated to his satisfaction that no qualified bids have been received.
  ⟨.permission, "the Secretary of the Commonwealth", (.both (.fact "Where no bids have been received from contractors that satisfy both the requirements of 950 CMR 73.07(1)(e) and the historic preservation quality assurance requirements") (.fact "where it has been demonstrated to his satisfaction that no qualified bids have been received")), .no, "waive the requirements of 950 CMR 73.07(1)(e)", [], (.fact "waive the requirements of 950 CMR 73.07(1)(e)"), .review, 309937⟩,
  -- (2) Failure to comply with the terms established in the project contract may result in loss of the grant award.
  ⟨.permission, "Failure to comply with the terms established in the project contract", .yes, .no, "result in loss of the grant award", [], (.fact "result in loss of the grant award"), .draft, 309938⟩,
  -- (a) The project agreement will set forth the notice requirements which must be met prior to loss of an award.
  ⟨.duty, "The project agreement will set forth the notice requirements", (.fact "which"), .no, "be met prior to loss of an award", [], (.fact "be met prior to loss of an award"), .review, 309939⟩,
  -- (b) A grant award may only be revoked upon majority vote of the MHC at a scheduled public meeting.
  ⟨.permission, "A grant award", (.fact "upon majority vote of the MHC at a scheduled public meeting"), .no, "only be revoked", [], (.fact "only be revoked"), .review, 309940⟩
]
def art17590 : Article := ⟨17590,"950 CMR 73.07",art17590p0⟩

-- 950 CMR 73.08 https://www.mass.gov/regulations/950-CMR-7300-standards-for-the-awarding-of-a-matching-grant-pursuant-to-the-massachusetts-preservation-projects-fund
def art17591p0 : Array Rule := #[
  -- (1) The Secretary, as Chairman of MHC, will set aside a separate pool of emergency funds of a minimum of $200,000.00 foreachgrantcycle, to be distributed by the Secretary.
  ⟨.procedure, "The Secretary, as Chairman of MHC", .yes, .no, "set aside a separate pool of emergency funds of a minimum of $200,000.00 foreachgrantcycle, to be distributed by the Secretary", [], (.fact "set aside a separate pool of emergency funds of a minimum of $200,000.00 foreachgrantcycle, to be distributed by the Secretary"), .review, 309941⟩,
  -- Any money not used in a given cycle will remain in the emergency fund, until the last year of the grant cycle, at which time all funds must be expended.
  ⟨.duty, "Any money not used in a given cycle will remain in the emergency fund, until the last year of the grant cycle, at", (.fact "which time all funds"), .no, "be expended", [], (.fact "be expended"), .review, 309942⟩,
  -- (2) The pool of funds will be maintained for distribution by the Secretary to applicants seeking money immediately to stabilize listed properties, or properties evaluated eligible for listing, which are considered by the Secretary to be in imminent danger.
  ⟨.procedure, "The pool of funds", .yes, .no, "be maintained for distribution by the Secretary to applicants seeking money immediately to stabilize listed properties, or properties evaluated eligible for listing, which are considered by the Secretary to be in imminent danger", [], (.fact "be maintained for distribution by the Secretary to applicants seeking money immediately to stabilize listed properties, or properties evaluated eligible for listing, which are considered by the Secretary to be in imminent danger"), .review, 309943⟩,
  -- Money will notbe released from the emergency fund for properties which are partially destroyed through fault of the owner, because of improper maintenance of the property.
  ⟨.procedure, "Money", .yes, .no, "notbe released from the emergency fund for properties which are partially destroyed through fault of the owner, because of improper maintenance of the property", [], (.fact "notbe released from the emergency fund for properties which are partially destroyed through fault of the owner, because of improper maintenance of the property"), .review, 309944⟩,
  -- (3) Applicants must demonstrate the ability to match the grant award withinthree years of receipt of the emergency grant.
  ⟨.duty, "Applicants", .yes, .no, "demonstrate the ability to match the grant award withinthree years of receipt of the emergency grant", [], (.fact "demonstrate the ability to match the grant award withinthree years of receipt of the emergency grant"), .draft, 309945⟩,
  -- (4) When the total amount of emergency funds has been expended in a grant cycle, the Secretary in his/her discretion may utilize funds available in the next grant cycle.
  ⟨.permission, "the Secretary in his/her discretion", (.fact "When the total amount of emergency funds has been expended in a grant cycle"), .no, "utilize funds available in the next grant cycle", [], (.fact "utilize funds available in the next grant cycle"), .draft, 309946⟩,
  -- REGULATORY AUTHORITY 950 CMR 73.00: St. 1994, c. 85, § 2;
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 73.00: St. 1994, c. 85, § 2;", [], (.fact "REGULATORY AUTHORITY 950 CMR 73.00: St. 1994, c. 85, § 2;"), .nonoperative, 309947⟩,
  -- M.G.L. c. 9, § 2.
  ⟨.statement, "", .yes, .no, "M.G.L. c. 9, § 2.", [], (.fact "M.G.L. c. 9, § 2."), .nonoperative, 309948⟩
]
def art17591 : Article := ⟨17591,"950 CMR 73.08",art17591p0⟩

-- 955 CMR 1.01 https://www.mass.gov/regulations/955-CMR-100-regulation-of-the-insurance-premium-finance-board-governing-hearings-held-pursuant-to-the-provisions-of-mgl-c-175-ss-162b
def art17592p0 : Array Rule := #[
  -- 955 CMR 1.00 shall govern hearings held by the Insurance Premium Finance Board, hereinafter called "The Board", pursuant to the provisions of M.G.L. c. 175, § 162B, as amended.
  ⟨.duty, "955 CMR 1.00", .yes, .no, "govern hearings held by the Insurance Premium Finance Board, hereinafter called \"The Board\", pursuant to the provisions of M.G.L. c. 175, § 162B, as amended", [], (.fact "govern hearings held by the Insurance Premium Finance Board, hereinafter called \"The Board\", pursuant to the provisions of M.G.L. c. 175, § 162B, as amended"), .review, 309949⟩
]
def art17592 : Article := ⟨17592,"955 CMR 1.01",art17592p0⟩

-- 955 CMR 1.02 https://www.mass.gov/regulations/955-CMR-100-regulation-of-the-insurance-premium-finance-board-governing-hearings-held-pursuant-to-the-provisions-of-mgl-c-175-ss-162b
def art17593p0 : Array Rule := #[
  -- All hearings held pursuant to the provisions of M.G.L. c. 175, § 162B, shall be rule-making hearings.
  ⟨.duty, "All hearings held pursuant to the provisions of M.G.L. c. 175, § 162B", .yes, .no, "be rule-making hearings", [], (.fact "be rule-making hearings"), .review, 309950⟩
]
def art17593 : Article := ⟨17593,"955 CMR 1.02",art17593p0⟩

-- 955 CMR 1.03 https://www.mass.gov/regulations/955-CMR-100-regulation-of-the-insurance-premium-finance-board-governing-hearings-held-pursuant-to-the-provisions-of-mgl-c-175-ss-162b
def art17594p0 : Array Rule := #[
  -- All material required to be filed withthe Board shallbe filed with the Executive Secretary.
  ⟨.statement, "", .yes, .no, "All material required to be filed withthe Board shallbe filed with the Executive Secretary.", [], (.fact "All material required to be filed withthe Board shallbe filed with the Executive Secretary."), .nonoperative, 309951⟩,
  -- Unless otherwise specifically notified, a party shall file an original and four copies of each document (and paper) required by the Board.
  ⟨.duty, "a party", .yes, (.fact "Unless otherwise specifically notified"), "file an original and four copies of each document (and paper) required by the Board", [], (.fact "file an original and four copies of each document (and paper) required by the Board"), .review, 309952⟩
]
def art17594 : Article := ⟨17594,"955 CMR 1.03",art17594p0⟩

-- 955 CMR 1.04 https://www.mass.gov/regulations/955-CMR-100-regulation-of-the-insurance-premium-finance-board-governing-hearings-held-pursuant-to-the-provisions-of-mgl-c-175-ss-162b
def art17595p0 : Array Rule := #[
  -- Reasonable notice of the hearing shall be accorded all interested parties and shall include a statement of the time and place of the hearing.
  ⟨.duty, "Reasonable notice of the hearing", .yes, .no, "be accorded all interested parties and shall include a statement of the time and place of the hearing", [], (.both (.fact "be accorded all interested parties") (.fact "include a statement of the time and place of the hearing")), .review, 309953⟩,
  -- Parties shall have sufficient notice of the issues involved to afford them reasonable opportunity to prepare and present evidence and argument.
  ⟨.duty, "Parties", .yes, .no, "have sufficient notice of the issues involved to afford them reasonable opportunity to prepare and present evidence and argument", [], (.fact "have sufficient notice of the issues involved to afford them reasonable opportunity to prepare and present evidence and argument"), .review, 309954⟩,
  -- If the issues cannot be fullystated inadvance ofthe hearing, they shall be fully stated as soon as practicable.
  ⟨.ban, "", (.fact "If the issues"), .no, "be fullystated inadvance ofthe hearing, they shall be fully stated as soon as practicable", [], (.fact "be fullystated inadvance ofthe hearing, they shall be fully stated as soon as practicable"), .review, 309955⟩,
  -- In all casesof delayed statements, or where subsequent amendment of the issues is necessary, sufficient time shall be allowed to afford all parties reasonable opportunity to prepare and present evidence and argument respecting the issues.
  ⟨.duty, "In all casesof delayed statements, or sufficient time", (.fact "where subsequent amendment of the issues is necessary"), .no, "be allowed to afford all parties reasonable opportunity to prepare and present evidence and argument respecting the issues", [], (.fact "be allowed to afford all parties reasonable opportunity to prepare and present evidence and argument respecting the issues"), .review, 309956⟩
]
def art17595 : Article := ⟨17595,"955 CMR 1.04",art17595p0⟩

-- 955 CMR 1.05 https://www.mass.gov/regulations/955-CMR-100-regulation-of-the-insurance-premium-finance-board-governing-hearings-held-pursuant-to-the-provisions-of-mgl-c-175-ss-162b
def art17596p0 : Array Rule := #[
  -- (1) The Board may initiate a hearing at any time by giving notice to all interested parties.
  ⟨.permission, "The Board", .yes, .no, "initiate a hearing at any time by giving notice to all interested parties", [], (.fact "initiate a hearing at any time by giving notice to all interested parties"), .draft, 309957⟩,
  -- (2) The Board may hold a hearing upon petition of any interested party.
  ⟨.permission, "The Board", (.fact "upon petition of any interested party"), .no, "hold a hearing", [], (.fact "hold a hearing"), .draft, 309958⟩,
  -- (3) An interested party shall include persons substantially and specifically affected by the proceeding, as well as the Division of Banks and Loan Agencies, the Division of Insurance, and the Department of The Attorney General.
  ⟨.inclusion, "An interested party", .yes, .no, "persons substantially and specifically affected by the proceeding, as well as the Division of Banks and Loan Agencies, the Division of Insurance, and the Department of The Attorney General", [], (.fact "persons substantially and specifically affected by the proceeding, as well as the Division of Banks and Loan Agencies, the Division of Insurance, and the Department of The Attorney General"), .review, 309959⟩
]
def art17596 : Article := ⟨17596,"955 CMR 1.05",art17596p0⟩

-- 955 CMR 1.06 https://www.mass.gov/regulations/955-CMR-100-regulation-of-the-insurance-premium-finance-board-governing-hearings-held-pursuant-to-the-provisions-of-mgl-c-175-ss-162b
def art17597p0 : Array Rule := #[
  -- (1) All hearings shall be conducted in the presence of a majority of the Board.
  ⟨.duty, "All hearings", .yes, .no, "be conducted in the presence of a majority of the Board", [], (.fact "be conducted in the presence of a majority of the Board"), .review, 309960⟩,
  -- (2) The Chairman, under the directionof the Board, shall have authority to permit the examination of witnesses, to rule upon the admissibility of evidence, to allow and deny motions, to limit testimony to oral or written presentation as appropriate and to adjourn or relocate a hearing.
  ⟨.duty, "The Chairman, under the directionof the Board", (.fact "upon the admissibility of evidence, to allow and deny motions, to limit testimony to oral or written presentation as appropriate and to adjourn or relocate a hearing"), .no, "have authority to permit the examination of witnesses, to rule", [], (.fact "have authority to permit the examination of witnesses, to rule"), .review, 309961⟩,
  -- (3) The Chairman, or a person designated by him or her, shall have the power to administer oaths and affirmations.
  ⟨.duty, "The Chairman, or a person designated by him or her", .yes, .no, "have the power to administer oaths and affirmations", [], (.fact "have the power to administer oaths and affirmations"), .review, 309962⟩,
  -- (4) The Board may issue subpoenas authorized by law and shall issue such at the request of interested parties.
  ⟨.permission, "The Board", .yes, .no, "issue subpoenas authorized by law and shall issue such at the request of interested parties", [], (.fact "issue subpoenas authorized by law and shall issue such at the request of interested parties"), .review, 309963⟩,
  -- (5) The Board may in its discretion before or during a hearing direct the interested parties to prefile direct testimony and evidence.
  ⟨.permission, "The Board", .yes, .no, "in its discretion before or during a hearing direct the interested parties to prefile direct testimony and evidence", [], (.fact "in its discretion before or during a hearing direct the interested parties to prefile direct testimony and evidence"), .review, 309964⟩,
  -- All prefiled testimony shall be considered to be admitted into evidence and shall be part of the record of the hearing.
  ⟨.construction, "All prefiled testimony", .yes, .no, "be considered to be admitted into evidence and shall be part of the record of the hearing", [], (.fact "be considered to be admitted into evidence and shall be part of the record of the hearing"), .review, 309965⟩,
  -- (6) The Board may in its discretion before or during a hearing direct the interested parties to appear before it for a conference to consider:
  ⟨.permission, "The Board", .yes, .no, "in its discretion before or during a hearing direct the interested parties to appear before it for a conference to consider", [], (.fact "in its discretion before or during a hearing direct the interested parties to appear before it for a conference to consider"), .review, 309966⟩,
  -- (a) a simplification of issues; (b) the necessity or desirability of amendments to any notice or petition served or to be served;
  ⟨.statement, "", .yes, .no, "(a) a simplification of issues; (b) the necessity or desirability of amendments to any notice or petition served or to be served;", [], (.fact "(a) a simplification of issues; (b) the necessity or desirability of amendments to any notice or petition served or to be served;"), .nonoperative, 309967⟩,
  -- (c) the possibilityofobtaining admissions of fact and of documents which will avoid unnecessary proof;
  ⟨.procedure, "the possibilityofobtaining admissions of fact and of documents", (.fact "which"), .no, "avoid unnecessary proof", [], (.fact "avoid unnecessary proof"), .review, 309968⟩,
  -- (d) a limitation on the number of expert witnesses;
  ⟨.statement, "", .yes, .no, "(d) a limitation on the number of expert witnesses;", [], (.fact "(d) a limitation on the number of expert witnesses;"), .nonoperative, 309969⟩,
  -- and (e) such other matters as may aid in the disposition of the proceeding before the Board.
  ⟨.permission, "and (e) such other matters as", .yes, .no, "aid in the disposition of the proceeding before the Board", [], (.fact "aid in the disposition of the proceeding before the Board"), .review, 309970⟩,
  -- (7) The petitioning party shall have the burden ofgoing forward, and all persons appearing in favor of said petition or a modification thereof shall present their cases prior to the presentation of opposing evidence.
  ⟨.duty, "The petitioning party", .yes, .no, "have the burden ofgoing forward, and all persons appearing in favor of said petition or a modification thereof shall present their cases prior to the presentation of opposing evidence", [], (.fact "have the burden ofgoing forward, and all persons appearing in favor of said petition or a modification thereof shall present their cases prior to the presentation of opposing evidence"), .review, 309971⟩,
  -- (8) All persons wishing to become parties shall enter appearances.
  ⟨.duty, "All persons wishing to become parties", .yes, .no, "enter appearances", [], (.fact "enter appearances"), .draft, 309972⟩,
  -- Said appearancesmay be entered through counsel, and shall be filed with the Chairman or Executive Secretarywithinthree weeks after publication of the hearing notice.
  ⟨.duty, "Said appearancesmay be entered through counsel, and", .yes, .no, "be filed with the Chairman or Executive Secretarywithinthree weeks after publication of the hearing notice", [], (.fact "be filed with the Chairman or Executive Secretarywithinthree weeks after publication of the hearing notice"), .review, 309973⟩,
  -- However, appearances may be filed at any stage of the hearing by permission of the Board for good cause shown.
  ⟨.permission, "However, appearances", .yes, .no, "be filed at any stage of the hearing by permission of the Board for good cause shown", [], (.fact "be filed at any stage of the hearing by permission of the Board for good cause shown"), .review, 309974⟩,
  -- (9) A person desirous of making a statement of position shall be allowed to do so and shall not be subject to the requirement of the taking of an oath or affirmation, be deemed aninterested partyor be subject to examination or cross-examination.
  ⟨.duty, "A person desirous of making a statement of position", (.fact "subject to the requirement of the taking of an oath or affirmation, be deemed aninterested partyor be subject to examination or cross-examination"), .no, "be allowed to do so and shall not be", [], (.fact "be allowed to do so and shall not be"), .review, 309975⟩,
  -- Statements of position may be presented orally or in writing, as deemed appropriate by the Board.
  ⟨.permission, "Statements of position", .yes, .no, "be presented orally or in writing, as deemed appropriate by the Board", [], (.fact "be presented orally or in writing, as deemed appropriate by the Board"), .review, 309976⟩,
  -- Such statements shall be considered part of the record but shall not be accorded full evidentiary value.
  ⟨.construction, "Such statements", .yes, .no, "be considered part of the record but shall not be accorded full evidentiary value", [], (.fact "be considered part of the record but shall not be accorded full evidentiary value"), .review, 309977⟩,
  -- (10) The Board shall not be bound by formal rules of evidence.
  ⟨.ban, "The Board", .yes, .no, "be bound by formal rules of evidence", [], (.fact "be bound by formal rules of evidence"), .review, 309978⟩,
  -- Statistical and published reports of State and Federal governmental agencies shall be admitted without certification.
  ⟨.duty, "Statistical and published reports of State and Federal governmental agencies", .yes, .no, "be admitted without certification", [], (.fact "be admitted without certification"), .review, 309979⟩,
  -- (11) Subject to the provisions of 955 CMR 1.06(5), any party to a hearing shall have the right to present his or her case by oral or documentary evidence, as deemed appropriate by the Board, to submit rebuttal evidence and conduct such cross-examination as may be required for a clear and true disclosure of the facts.
  ⟨.duty, "any party to a hearing", (.fact "Subject to the provisions of 955 CMR 1.06(5)"), .no, "have the right to present his or her case by oral or documentary evidence, as deemed appropriate by the Board, to submit rebuttal evidence and conduct such cross-examination as may be required for a clear and true disclosure of the facts", [], (.fact "have the right to present his or her case by oral or documentary evidence, as deemed appropriate by the Board, to submit rebuttal evidence and conduct such cross-examination as may be required for a clear and true disclosure of the facts"), .review, 309980⟩,
  -- (12) Immaterial, irrelevant or unduly repetitious evidence shall be excluded, whether offered on direct examination or cross-examination of witnesses.
  ⟨.duty, "Immaterial, irrelevant or unduly repetitious evidence", .yes, .no, "be excluded, whether offered on direct examination or cross-examination of witnesses", [], (.fact "be excluded, whether offered on direct examination or cross-examination of witnesses"), .review, 309981⟩,
  -- (13) Objections to the admission or exclusion of evidence shall state the grounds of objection relied upon, and no argument thereon shall be permitted except with the permission of the Board.
  ⟨.duty, "Objections to the admission or exclusion of evidence", (.fact "upon, and no argument thereon shall be permitted except with the permission of the Board"), .no, "state the grounds of objection relied", [], (.fact "state the grounds of objection relied"), .review, 309982⟩,
  -- (14) Rulings on objections and all other matters shall be part of the record, and failure to object timely to the admission or exclusion of evidence or to any ruling shall be considered a waiver of such objection.
  ⟨.duty, "Rulings on objections and all other matters", .yes, .no, "be part of the record, and failure to object timely to the admission or exclusion of evidence or to any ruling shall be considered a waiver of such objection", [], (.fact "be part of the record, and failure to object timely to the admission or exclusion of evidence or to any ruling shall be considered a waiver of such objection"), .review, 309983⟩
]
def art17597p1 : Array Rule := #[
  -- (15) The Board may take notice of any fact which may be judicially noticed by the courts, and in addition may take notice of general, technical and scientific facts within its specialized knowledge.
  ⟨.permission, "The Board", .yes, .no, "take notice of any fact which may be judicially noticed by the courts, and in addition may take notice of general, technical and scientific facts within its specialized knowledge", [], (.fact "take notice of any fact which may be judicially noticed by the courts, and in addition may take notice of general, technical and scientific facts within its specialized knowledge"), .review, 309984⟩,
  -- Interested parties shall be notified of the material so noticed and shall be afforded an opportunity to contest the facts so noticed.
  ⟨.duty, "Interested parties", .yes, .no, "be notified of the material so noticed and shall be afforded an opportunity to contest the facts so noticed", [], (.both (.fact "be notified of the material so noticed") (.fact "be afforded an opportunity to contest the facts so noticed")), .review, 309985⟩,
  -- The Board may utilize its experience, technical competence, and specialized knowledge in the evaluation of the evidence presented to it.
  ⟨.permission, "The Board", .yes, .no, "utilize its experience, technical competence, and specialized knowledge in the evaluation of the evidence presented to it", [], (.fact "utilize its experience, technical competence, and specialized knowledge in the evaluation of the evidence presented to it"), .review, 309986⟩
]
def art17597 : Article := ⟨17597,"955 CMR 1.06",(art17597p0 ++ art17597p1)⟩

-- 955 CMR 1.07 https://www.mass.gov/regulations/955-CMR-100-regulation-of-the-insurance-premium-finance-board-governing-hearings-held-pursuant-to-the-provisions-of-mgl-c-175-ss-162b
def art17598p0 : Array Rule := #[
  -- Each party shall have a period of 30 days from the termination of the hearing, or until such other time as the Board may for good cause determine, to file a brief, a copy of which shall be forwarded by the person filing the brief to every other party desiring it.
  ⟨.duty, "Each party", .yes, .no, "have a period of 30 days from the termination of the hearing, or until such other time as the Board may for good cause determine, to file a brief, a copy of which shall be forwarded by the person filing the brief to every other party desiring it", [], (.fact "have a period of 30 days from the termination of the hearing, or until such other time as the Board may for good cause determine, to file a brief, a copy of which shall be forwarded by the person filing the brief to every other party desiring it"), .review, 309987⟩
]
def art17598 : Article := ⟨17598,"955 CMR 1.07",art17598p0⟩

-- 955 CMR 1.08 https://www.mass.gov/regulations/955-CMR-100-regulation-of-the-insurance-premium-finance-board-governing-hearings-held-pursuant-to-the-provisions-of-mgl-c-175-ss-162b
def art17599p0 : Array Rule := #[
  -- A copy of the decision of the Board shall be furnished to each licensee andtoeach interested party.
  ⟨.duty, "A copy of the decision of the Board", .yes, .no, "be furnished to each licensee andtoeach interested party", [], (.fact "be furnished to each licensee andtoeach interested party"), .review, 309988⟩,
  -- The decision shall be recorded with the Secretary of the Commonwealth pursuant to the provisions of law.
  ⟨.duty, "The decision", .yes, .no, "be recorded with the Secretary of the Commonwealth pursuant to the provisions of law", [], (.fact "be recorded with the Secretary of the Commonwealth pursuant to the provisions of law"), .review, 309989⟩
]
def art17599 : Article := ⟨17599,"955 CMR 1.08",art17599p0⟩

-- 955 CMR 1.09 https://www.mass.gov/regulations/955-CMR-100-regulation-of-the-insurance-premium-finance-board-governing-hearings-held-pursuant-to-the-provisions-of-mgl-c-175-ss-162b
def art17600p0 : Array Rule := #[
  -- No part of 955 CMR 1.00 is intended to limit the power of the Board contained in said M.G.L. c. 175, § 162B.
  ⟨.statement, "", .yes, .no, "No part of 955 CMR 1.00 is intended to limit the power of the Board contained in said M.G.L. c. 175, § 162B.", [], (.fact "No part of 955 CMR 1.00 is intended to limit the power of the Board contained in said M.G.L. c. 175, § 162B."), .nonoperative, 309990⟩,
  -- REGULATORY AUTHORITY 955 CMR 1.00: M.G.L. c. 175, § 162B;
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 955 CMR 1.00: M.G.L. c. 175, § 162B;", [], (.fact "REGULATORY AUTHORITY 955 CMR 1.00: M.G.L. c. 175, § 162B;"), .nonoperative, 309991⟩,
  -- c. 255C § 77.
  ⟨.statement, "", .yes, .no, "c. 255C § 77.", [], (.fact "c. 255C § 77."), .nonoperative, 309992⟩
]
def art17600 : Article := ⟨17600,"955 CMR 1.09",art17600p0⟩

-- 955 CMR 2.01 https://www.mass.gov/regulations/955-CMR-200-the-financing-of-insurance-premiums
def art17601p0 : Array Rule := #[
  -- Pursuant to the provisions of M.G.L. c. 175, § 162B, after notice and public hearings in accordance with the provisions of M.G.L. c. 30A, the Board established by M.G.L. c. 175, § 162B hereby orders that 955 CMR 2.02 and 2.10 of its rate order filed with the Secretary of the Commonwealth on June 30, 1982 be repealed and the following substituted.
  ⟨.statement, "", .yes, .no, "Pursuant to the provisions of M.G.L. c. 175, § 162B, after notice and public hearings in accordance with the provisions of M.G.L. c. 30A, the Board established by M.G.L. c. 175, § 162B hereby orders that 955 CMR 2.02 and 2.10 of its rate order filed with the Secretary of the Commonwealth on June 30, 1982 be repealed and the following substituted.", [], (.fact "Pursuant to the provisions of M.G.L. c. 175, § 162B, after notice and public hearings in accordance with the provisions of M.G.L. c. 30A, the Board established by M.G.L. c. 175, § 162B hereby orders that 955 CMR 2.02 and 2.10 of its rate order filed with the Secretary of the Commonwealth on June 30, 1982 be repealed and the following substituted."), .nonoperative, 309993⟩
]
def art17601 : Article := ⟨17601,"955 CMR 2.01",art17601p0⟩

-- 955 CMR 2.02 https://www.mass.gov/regulations/955-CMR-200-the-financing-of-insurance-premiums
def art17602p0 : Array Rule := #[
  -- The charge for interest on an insurance premium finance agreement shall not be in excess of 18% per annum of the unpaid balances of the amount financed calculated according to the actuarial method plus an administrative fee of $16.00 upon the granting of the credit.
  ⟨.ban, "The charge for interest on an insurance premium finance agreement", (.fact "upon the granting of the credit"), .no, "be in excess of 18% per annum of the unpaid balances of the amount financed calculated according to the actuarial method plus an administrative fee of $16.00", [], (.fact "be in excess of 18% per annum of the unpaid balances of the amount financed calculated according to the actuarial method plus an administrative fee of $16.00"), .review, 309994⟩,
  -- The administrative fee may not be charged when the proceeds of an agreement are used to prepay an outstanding agreement, and such fee may be excluded from any refund or credit due upon prepayment in full of the agreement.
  ⟨.ban, "The administrative fee", (.fact "when the proceeds of an agreement are used to prepay an outstanding agreement, and such fee may be excluded from any refund or credit due upon prepayment in full of the agreement"), .no, "be charged", [], (.fact "be charged"), .review, 309995⟩
]
def art17602 : Article := ⟨17602,"955 CMR 2.02",art17602p0⟩

-- 955 CMR 2.03 https://www.mass.gov/regulations/955-CMR-200-the-financing-of-insurance-premiums
def art17603p0 : Array Rule := #[
  -- When an agreement requires repayment in substantially equal and consecutive monthly installments of principal and interest, the interest charge may be precomputed on scheduled monthly principal balances at a rate not inexcess of that established by this Board.
  ⟨.permission, "the interest charge", (.fact "When an agreement requires repayment in substantially equal and consecutive monthly installments of principal and interest"), .no, "be precomputed on scheduled monthly principal balances at a rate not inexcess of that established by this Board", [], (.fact "be precomputed on scheduled monthly principal balances at a rate not inexcess of that established by this Board"), .review, 309996⟩,
  -- Such precomputed interest shall be applied to the unpaid balance of the agreement until it is fully paid.
  ⟨.duty, "Such precomputed interest", .yes, .no, "be applied to the unpaid balance of the agreement until it is fully paid", [], (.fact "be applied to the unpaid balance of the agreement until it is fully paid"), .review, 309997⟩,
  -- For the purpose of computation, whether at the maximum rate or less, a month shall be that period of time fromanydate ina month to the corresponding date in the next month or, if there is no such corresponding date, to the last day of the next month.
  ⟨.duty, "For the purpose of computation, whether at the maximum rate or less, a month", (.fact "if there is no such corresponding date, to the last day of the next month"), .no, "be that period of time fromanydate ina month to the corresponding date in the next month or", [], (.fact "be that period of time fromanydate ina month to the corresponding date in the next month or"), .review, 309998⟩,
  -- A day shall be considered one-thirtieth of a month when computation is made for a fraction of a month.
  ⟨.construction, "A day", (.fact "when computation is made for a fraction of a month"), .no, "be considered one-thirtieth of a month", [], (.fact "be considered one-thirtieth of a month"), .review, 309999⟩
]
def art17603 : Article := ⟨17603,"955 CMR 2.03",art17603p0⟩

-- 955 CMR 2.04 https://www.mass.gov/regulations/955-CMR-200-the-financing-of-insurance-premiums
def art17604p0 : Array Rule := #[
  -- If the first installment date is more than one month after the date of an agreement, an extension charge may be made and collected not exceeding one-thirtieth of the portion of the precomputed interest charge applicable to the first installment period of one month for each day that the first installment date is deferred beyond one month.
  ⟨.permission, "an extension charge", (.fact "If the first installment date is more than one month after the date of an agreement"), .no, "be made and collected not exceeding one-thirtieth of the portion of the precomputed interest charge applicable to the first installment period of one month for each day that the first installment date is deferred beyond one month", [⟨"more than one month",.gt,1,1,"month"⟩], (.fact "be made and collected not exceeding one-thirtieth of the portion of the precomputed interest charge applicable to the first installment period of one month for each day that the first installment date is deferred beyond one month"), .review, 310000⟩,
  -- Such extension charge may be collected at the time ofpayment ofthe first installment or at any time thereafter.
  ⟨.permission, "Such extension charge", .yes, .no, "be collected at the time ofpayment ofthe first installment or at any time thereafter", [], (.fact "be collected at the time ofpayment ofthe first installment or at any time thereafter"), .review, 310001⟩,
  -- If the first installment date is less than one month after the date of the agreement, an amount not less than one-thirtieth of the portion of the precomputed interest charge applicable to the first installment period of one month shall be credited against the precomputed interest charge on the date ofthe agreement for eachdaythe first installment is less than one month.
  ⟨.duty, "an amount not less than one-thirtieth of the portion of the precomputed interest charge applicable to the first installment period of one month", (.fact "If the first installment date is less than one month after the date of the agreement"), .no, "be credited against the precomputed interest charge on the date ofthe agreement for eachdaythe first installment is less than one month", [⟨"less than one month",.lt,1,1,"month"⟩, ⟨"less than one month",.lt,1,1,"month"⟩], (.fact "be credited against the precomputed interest charge on the date ofthe agreement for eachdaythe first installment is less than one month"), .review, 310002⟩
]
def art17604 : Article := ⟨17604,"955 CMR 2.04",art17604p0⟩

-- 955 CMR 2.05 https://www.mass.gov/regulations/955-CMR-200-the-financing-of-insurance-premiums
def art17605p0 : Array Rule := #[
  -- In the event of a default of more than ten days in the payment in full of any scheduled installment, a default charge may be made and collected in an amount not in excess of five percent of each installment in default.
  ⟨.permission, "In the event of a default of more than ten days in the payment in full of any scheduled installment, a default charge", .yes, .no, "be made and collected in an amount not in excess of five percent of each installment in default", [⟨"more than ten days",.gt,10,1,"day"⟩], (.fact "be made and collected in an amount not in excess of five percent of each installment in default"), .review, 310003⟩,
  -- Such charge may not be collected more than once for the same default and may be collected at the time of default or at any time thereafter.
  ⟨.ban, "Such charge", .yes, .no, "be collected more than once for the same default and may be collected at the time of default or at any time thereafter", [], (.fact "be collected more than once for the same default and may be collected at the time of default or at any time thereafter"), .review, 310004⟩,
  -- It may be deducted from any payment received after a default occurs, but if this results in the default of a subsequent installment, no charge shall be made for such subsequent default.
  ⟨.permission, "It", (.fact "if this results in the default of a subsequent installment, no charge shall be made for such subsequent default"), .no, "be deducted from any payment received after a default occurs, but", [], (.fact "be deducted from any payment received after a default occurs, but"), .review, 310005⟩,
  -- When an agreement is primarily for personal, family or household purposes, the maximumallowable default charge is $5.00.
  ⟨.statement, "", .yes, .no, "When an agreement is primarily for personal, family or household purposes, the maximumallowable default charge is $5.00.", [], (.fact "When an agreement is primarily for personal, family or household purposes, the maximumallowable default charge is $5.00."), .nonoperative, 310006⟩
]
def art17605 : Article := ⟨17605,"955 CMR 2.05",art17605p0⟩

-- 955 CMR 2.06 https://www.mass.gov/regulations/955-CMR-200-the-financing-of-insurance-premiums
def art17606p0 : Array Rule := #[
  -- When the agreement so provides, a cancellation charge which is permitted pursuant to M.G.L. c. 255C, § 15 may be made and collected in an amount not to exceed the greater of 2% of the unpaid balance due on the agreement or $5.00.
  ⟨.permission, "a cancellation charge", (.both (.fact "When the agreement so provides") (.fact "which is permitted pursuant to M.G.L. c. 255C, § 15")), .no, "be made and collected in an amount not to exceed the greater of 2% of the unpaid balance due on the agreement or $5.00", [], (.fact "be made and collected in an amount not to exceed the greater of 2% of the unpaid balance due on the agreement or $5.00"), .review, 310007⟩,
  -- No cancellationcharge may be assessed except in connection with a cancellation notice pursuant to M.G.L. c. 255C, § 21, which has been issued to the policyholder more than ten days after the effective date of a charge permitted herein under 955 CMR 2.05 and further provided that, when an agreement is primarily for personal, family or household purposes, the maximum allowable cancellation charge shall be Five dollars.
  ⟨.ban, "cancellationcharge", .yes, (.fact "except in connection with a cancellation notice pursuant to M.G.L. c. 255C, § 21, which has been issued to the policyholder more than ten days after the effective date of a charge permitted herein under 955 CMR 2.05 and further provided that, when an agreement is primarily for personal, family or household purposes, the maximum allowable cancellation charge shall be Five dollars"), "be assessed", [⟨"more than ten days",.gt,10,1,"day"⟩], (.fact "be assessed"), .review, 310008⟩,
  -- It is further provided that the amount, if any, by which any cancellation charge allowed exceeds Five dollars may be collected if and only if the cancellation issued has become effective.
  ⟨.permission, "It is further by", (.both (.both (.fact "provided that the amount") (.fact "if any")) (.both (.fact "if and only if the cancellation issued has become effective") (.fact "which any cancellation charge allowed exceeds Five dollars"))), .no, "be collected", [], (.fact "be collected"), .review, 310009⟩,
  -- No cancellation charge may be assessed or collected for more than one cancellation notice issued during the term of the agreement.
  ⟨.ban, "cancellation charge", .yes, .no, "be assessed or collected for more than one cancellation notice issued during the term of the agreement", [], (.fact "be assessed or collected for more than one cancellation notice issued during the term of the agreement"), .review, 310010⟩,
  -- Any cancellation charge due may be deducted from the gross unearned premiums received from the insurer.
  ⟨.permission, "Any cancellation charge due", .yes, .no, "be deducted from the gross unearned premiums received from the insurer", [], (.fact "be deducted from the gross unearned premiums received from the insurer"), .review, 310011⟩
]
def art17606 : Article := ⟨17606,"955 CMR 2.06",art17606p0⟩

-- 955 CMR 2.07 https://www.mass.gov/regulations/955-CMR-200-the-financing-of-insurance-premiums
def art17607p0 : Array Rule := #[
  -- If an agreement is prepaid in full by cash, by a new agreement or by refinancing of such agreement, the debtor shall receive a refund or credit of a portion of the precomputed interest charge.
  ⟨.duty, "by a new agreement or by refinancing of such agreement, the debtor", (.fact "If an agreement is prepaid in full by cash"), .no, "receive a refund or credit of a portion of the precomputed interest charge", [], (.fact "receive a refund or credit of a portion of the precomputed interest charge"), .review, 310012⟩,
  -- The amount of any such refund or credit shall represent at least as great a proportion of the total amount of the precomputed interest charge as the sum of the scheduled periodic total of payments after the date of prepayment, as the date of prepayment is fixed below bears to the sum of the scheduled periodic total of payment under the schedule of installments in the original agreement.
  ⟨.duty, "The amount of any such refund or credit", .yes, .no, "represent at least as great a proportion of the total amount of the precomputed interest charge as the sum of the scheduled periodic total of payments after the date of prepayment, as the date of prepayment is fixed below bears to the sum of the scheduled periodic total of payment under the schedule of installments in the original agreement", [], (.fact "represent at least as great a proportion of the total amount of the precomputed interest charge as the sum of the scheduled periodic total of payments after the date of prepayment, as the date of prepayment is fixed below bears to the sum of the scheduled periodic total of payment under the schedule of installments in the original agreement"), .draft, 310013⟩,
  -- Such computation of refund or credit shall be made under the so-called sum-of-the-digits method.
  ⟨.duty, "Such computation of refund or credit", .yes, .no, "be made under the so-called sum-of-the-digits method", [], (.fact "be made under the so-called sum-of-the-digits method"), .review, 310014⟩,
  -- If the prepayment is made other thanonaninstallment due date, it shall be deem to have been made on the first installment due date if the prepayment occurs before that date, and inany other case it shall be deemed to have been made on the next preceding or next succeeding installment due date, whichever is nearer to the date of prepayment.
  ⟨.duty, "it", (.both (.fact "If the prepayment is made other thanonaninstallment due date") (.fact "if the prepayment occurs before that date, and inany other case it shall be deemed to have been made on the next preceding or next succeeding installment due date, whichever is nearer to the date of prepayment")), .no, "be deem to have been made on the first installment due date", [], (.fact "be deem to have been made on the first installment due date"), .review, 310015⟩
]
def art17607 : Article := ⟨17607,"955 CMR 2.07",art17607p0⟩

-- 955 CMR 2.08 https://www.mass.gov/regulations/955-CMR-200-the-financing-of-insurance-premiums
def art17608p0 : Array Rule := #[
  -- The term "cash price"as used in M.G.L. c. 255C, § 13, in the case of motor vehicle insurance may include any merit rating surcharges or credits.
  ⟨.permission, "The term \"cash price\"as used in M.G.L. c. 255C, § 13, in the case of motor vehicle insurance", .yes, .no, "include any merit rating surcharges or credits", [], (.fact "include any merit rating surcharges or credits"), .review, 310016⟩
]
def art17608 : Article := ⟨17608,"955 CMR 2.08",art17608p0⟩

-- 955 CMR 2.09 https://www.mass.gov/regulations/955-CMR-200-the-financing-of-insurance-premiums
def art17609p0 : Array Rule := #[
  -- After the execution of a premium finance agreement and prior to the due date ofthe first payment to be made thereunder, a premium finance agency shall deliver to the insured a statement of account book or a coupon book.
  ⟨.duty, "a premium finance agency", (.fact "After the execution of a premium finance agreement and prior to the due date ofthe first payment to be made thereunder"), .no, "deliver to the insured a statement of account book or a coupon book", [], (.fact "deliver to the insured a statement of account book or a coupon book"), .review, 310017⟩,
  -- If the premium finance agreement contains any separate charge for credit insurance, a copy of the credit insurance policy or policies or a certificate or certificates of credit insurance, as appropriate, shall be attached to the statement of account book or coupon book.
  ⟨.duty, "a copy of the credit insurance policy or policies or a certificate or certificates of credit insurance, as appropriate", (.fact "If the premium finance agreement contains any separate charge for credit insurance"), .no, "be attached to the statement of account book or coupon book", [], (.fact "be attached to the statement of account book or coupon book"), .review, 310018⟩
]
def art17609 : Article := ⟨17609,"955 CMR 2.09",art17609p0⟩

-- 955 CMR 2.10 https://www.mass.gov/regulations/955-CMR-200-the-financing-of-insurance-premiums
def art17610p0 : Array Rule := #[
  -- This order shall be effective upon publication by the Office of the Secretary of State and shall apply to all agreements covering insurance contracts whose effective dates occur on or after July 2, 1984.
  ⟨.construction, "This order", (.fact "upon publication by the Office of the Secretary of State and shall apply to all agreements covering insurance contracts whose effective dates occur on or after July 2, 1984"), .no, "be effective", [], (.fact "be effective"), .review, 310019⟩,
  -- REGULATORY AUTHORITY 955 CMR 2.00: M.G.L. c. 175, § 162B
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 955 CMR 2.00: M.G.L. c. 175, § 162B", [], (.fact "REGULATORY AUTHORITY 955 CMR 2.00: M.G.L. c. 175, § 162B"), .nonoperative, 310020⟩
]
def art17610 : Article := ⟨17610,"955 CMR 2.10",art17610p0⟩

-- 956 CMR 12.01 https://www.mass.gov/regulations/956-CMR-1200-eligibility-enrollment-and-hearing-process-for-connector-programs
def art17611p0 : Array Rule := #[
  -- The purpose of 956 CMR 12.00 is to implement the provisions of M.G.L. c. 176Q and thereby facilitate the availability, choice and adoption of qualified health plans to eligible individuals, families and groups.
  ⟨.purpose, "The", .yes, .no, "956 CMR 12.00 is to implement the provisions of M.G.L. c. 176Q and thereby facilitate the availability, choice and adoption of qualified health plans to eligible individuals, families and groups", [], (.fact "956 CMR 12.00 is to implement the provisions of M.G.L. c. 176Q and thereby facilitate the availability, choice and adoption of qualified health plans to eligible individuals, families and groups"), .review, 310021⟩
]
def art17611 : Article := ⟨17611,"956 CMR 12.01",art17611p0⟩

-- 956 CMR 12.02 https://www.mass.gov/regulations/956-CMR-1200-eligibility-enrollment-and-hearing-process-for-connector-programs
def art17612p0 : Array Rule := #[
  -- 956 CMR 12.00 governs eligibility for Connector Programs, Enrollment, responsibility of Enrollees, Enrollee Premiums, disenrollment, and the related appeal process under M.G.L. c. 176Q.
  ⟨.scope, "956 CMR 12.00", .yes, .no, "eligibility for Connector Programs, Enrollment, responsibility of Enrollees, Enrollee Premiums, disenrollment, and the related appeal process under M.G.L. c. 176Q", [], (.fact "eligibility for Connector Programs, Enrollment, responsibility of Enrollees, Enrollee Premiums, disenrollment, and the related appeal process under M.G.L. c. 176Q"), .review, 310022⟩,
  -- The Connector also promulgates other regulations and publishes other documents affecting its programs, including statements of policy and procedure, conditions of participation, guidelines, billing instructions, administrative information bulletins and other documents as necessary.
  ⟨.statement, "", .yes, .no, "The Connector also promulgates other regulations and publishes other documents affecting its programs, including statements of policy and procedure, conditions of participation, guidelines, billing instructions, administrative information bulletins and other documents as necessary.", [], (.fact "The Connector also promulgates other regulations and publishes other documents affecting its programs, including statements of policy and procedure, conditions of participation, guidelines, billing instructions, administrative information bulletins and other documents as necessary."), .nonoperative, 310023⟩
]
def art17612 : Article := ⟨17612,"956 CMR 12.02",art17612p0⟩

-- 956 CMR 12.03 https://www.mass.gov/regulations/956-CMR-1200-eligibility-enrollment-and-hearing-process-for-connector-programs
def art17613p0 : Array Rule := #[
  -- As used in 956 CMR 12.00, the following terms shall mean: Advance Premium Tax Credit (or APTC).
  ⟨.definition, "As used in 956 CMR 12.00, the following terms", .yes, .no, "Advance Premium Tax Credit (or APTC)", [], (.fact "Advance Premium Tax Credit (or APTC)"), .review, 310024⟩,
  -- A payment made by the U.S. Department of Health and Human Services pursuant to 42 USC § 18082 on behalf of an eligible individual to reduce the amount of a Non-group Health Plan premium.
  ⟨.statement, "", .yes, .no, "A payment made by the U.S. Department of Health and Human Services pursuant to 42 USC § 18082 on behalf of an eligible individual to reduce the amount of a Non-group Health Plan premium.", [], (.fact "A payment made by the U.S. Department of Health and Human Services pursuant to 42 USC § 18082 on behalf of an eligible individual to reduce the amount of a Non-group Health Plan premium."), .nonoperative, 310025⟩,
  -- Appeal Representative. A person who:
  ⟨.definition, "Appeal Representative", .yes, .no, "A person who", [], (.fact "A person who"), .review, 310026⟩,
  -- (a) is sufficiently aware of an appellant's circumstances to assume responsibility for the accuracy of the statements made during the appeal process, and who has been provided with written authorization from the appellant to act on the appellant's behalf during the appeal process;
  ⟨.statement, "", .yes, .no, "(a) is sufficiently aware of an appellant's circumstances to assume responsibility for the accuracy of the statements made during the appeal process, and who has been provided with written authorization from the appellant to act on the appellant's behalf during the appeal process;", [], (.fact "(a) is sufficiently aware of an appellant's circumstances to assume responsibility for the accuracy of the statements made during the appeal process, and who has been provided with written authorization from the appellant to act on the appellant's behalf during the appeal process;"), .nonoperative, 310027⟩,
  -- or (b) has, under applicable law, authority to act on behalf of an appellant in making decisions related to health care or payment for health care.
  ⟨.statement, "", .yes, .no, "or (b) has, under applicable law, authority to act on behalf of an appellant in making decisions related to health care or payment for health care.", [], (.fact "or (b) has, under applicable law, authority to act on behalf of an appellant in making decisions related to health care or payment for health care."), .nonoperative, 310028⟩,
  -- An appeal representative may include, but is not limited to, an attorney or a non-attorney acting under an attorney’s supervision, a guardian, conservator, executor, administrator, holder of power of attorney or health care proxy.
  ⟨.permission, "An appeal representative", .yes, .no, "include, but is not limited to, an attorney or a non-attorney acting under an attorney’s supervision, a guardian, conservator, executor, administrator, holder of power of attorney or health care proxy", [], (.fact "include, but is not limited to, an attorney or a non-attorney acting under an attorney’s supervision, a guardian, conservator, executor, administrator, holder of power of attorney or health care proxy"), .review, 310029⟩,
  -- (Mass. Register #1562, 12/5/2025) Appealable Action.
  ⟨.statement, "", .yes, .no, "(Mass. Register #1562, 12/5/2025) Appealable Action.", [], (.fact "(Mass. Register #1562, 12/5/2025) Appealable Action."), .nonoperative, 310030⟩,
  -- Any of the actions listed in 956 CMR 12.13.
  ⟨.statement, "", .yes, .no, "Any of the actions listed in 956 CMR 12.13.", [], (.fact "Any of the actions listed in 956 CMR 12.13."), .nonoperative, 310031⟩,
  -- Applicant. An individual or a Small Employer who completes and submits an application for a Connector Program.
  ⟨.definition, "Applicant", .yes, .no, "An individual or a Small Employer who completes and submits an application for a Connector Program", [], (.fact "An individual or a Small Employer who completes and submits an application for a Connector Program"), .review, 310032⟩,
  -- Application. A form prescribed by the Connector to be completed by an Applicant or on the Applicant's behalf, and submitted to the Connector or its designee as a request for a determination that the Applicant is eligible for a Connector Program.
  ⟨.definition, "Application", .yes, .no, "A form prescribed by the Connector to be completed by an Applicant or on the Applicant's behalf, and submitted to the Connector or its designee as a request for a determination that the Applicant is eligible for a Connector Program", [], (.fact "A form prescribed by the Connector to be completed by an Applicant or on the Applicant's behalf, and submitted to the Connector or its designee as a request for a determination that the Applicant is eligible for a Connector Program"), .review, 310033⟩,
  -- Board. The Board of the Commonwealth Health Insurance Connector Authority, established by M.G.L. c. 176Q, § 2.
  ⟨.definition, "Board", .yes, .no, "The Board of the Commonwealth Health Insurance Connector Authority, established by M.G.L. c. 176Q, § 2", [], (.fact "The Board of the Commonwealth Health Insurance Connector Authority, established by M.G.L. c. 176Q, § 2"), .review, 310034⟩,
  -- Commonwealth. The Commonwealth of Massachusetts.
  ⟨.definition, "Commonwealth", .yes, .no, "The Commonwealth of Massachusetts", [], (.fact "The Commonwealth of Massachusetts"), .review, 310035⟩,
  -- Commonwealth Health Insurance Connector Authority or Connector.
  ⟨.statement, "", .yes, .no, "Commonwealth Health Insurance Connector Authority or Connector.", [], (.fact "Commonwealth Health Insurance Connector Authority or Connector."), .nonoperative, 310036⟩,
  -- The entity established pursuant to M.G.L. c. 176Q, § 2 and authorized under M.G.L. c. 176, § 3 to perform all the duties and responsibilities required of an American Health Benefit Exchange, as that term is defined by the Patient Protection and Affordable Care Act, Pub.
  ⟨.statement, "", .yes, .no, "The entity established pursuant to M.G.L. c. 176Q, § 2 and authorized under M.G.L. c. 176, § 3 to perform all the duties and responsibilities required of an American Health Benefit Exchange, as that term is defined by the Patient Protection and Affordable Care Act, Pub.", [], (.fact "The entity established pursuant to M.G.L. c. 176Q, § 2 and authorized under M.G.L. c. 176, § 3 to perform all the duties and responsibilities required of an American Health Benefit Exchange, as that term is defined by the Patient Protection and Affordable Care Act, Pub."), .nonoperative, 310037⟩,
  -- L. 111-148, as amended from time to time.
  ⟨.statement, "", .yes, .no, "L. 111-148, as amended from time to time.", [], (.fact "L. 111-148, as amended from time to time."), .nonoperative, 310038⟩,
  -- Connector Program. Any program administered by the Connector to allow individuals to enroll in Health Plans or Dental Plans, including with Financial Assistance, or to allow Small Employers to offer Health Plans or Dental Plans to their Employees and for Employees to enroll in those Health Plans or Dental Plans.
  ⟨.definition, "Connector Program", .yes, .no, "Any program administered by the Connector to allow individuals to enroll in Health Plans or Dental Plans, including with Financial Assistance, or to allow Small Employers to offer Health Plans or Dental Plans to their Employees and for Employees to enroll in those Health Plans or Dental Plans", [], (.fact "Any program administered by the Connector to allow individuals to enroll in Health Plans or Dental Plans, including with Financial Assistance, or to allow Small Employers to offer Health Plans or Dental Plans to their Employees and for Employees to enroll in those Health Plans or Dental Plans"), .review, 310039⟩,
  -- Connector Programs include Non-Group Health Plans without Financial Assistance;
  ⟨.inclusion, "Connector Programs", .yes, .no, "Non-Group Health Plans without Financial Assistance", [], (.fact "Non-Group Health Plans without Financial Assistance"), .review, 310040⟩,
  -- Non-Group Health Plans with Financial Assistance;
  ⟨.statement, "", .yes, .no, "Non-Group Health Plans with Financial Assistance;", [], (.fact "Non-Group Health Plans with Financial Assistance;"), .nonoperative, 310041⟩,
  -- and Small Group Health Plans. Connector Rules and Regulations.
  ⟨.statement, "", .yes, .no, "and Small Group Health Plans. Connector Rules and Regulations.", [], (.fact "and Small Group Health Plans. Connector Rules and Regulations."), .nonoperative, 310042⟩,
  -- All regulations, bulletins and other written directives duly adopted or issued by the Connector relating to Connector Programs.
  ⟨.statement, "", .yes, .no, "All regulations, bulletins and other written directives duly adopted or issued by the Connector relating to Connector Programs.", [], (.fact "All regulations, bulletins and other written directives duly adopted or issued by the Connector relating to Connector Programs."), .nonoperative, 310043⟩,
  -- ConnectorCare. The program administered by the Connector pursuant to M.G.L. c. 176Q to provide Premium Assistance Payments and Cost Sharing Subsidies to Eligible Individuals at or below 500% of the Federal Poverty Level who are also eligible for Advance Premium Tax Credits.
  ⟨.definition, "ConnectorCare", .yes, .no, "The program administered by the Connector pursuant to M.G.L. c. 176Q to provide Premium Assistance Payments and Cost Sharing Subsidies to Eligible Individuals at or below 500% of the Federal Poverty Level who are also eligible for Advance Premium Tax Credits", [], (.fact "The program administered by the Connector pursuant to M.G.L. c. 176Q to provide Premium Assistance Payments and Cost Sharing Subsidies to Eligible Individuals at or below 500% of the Federal Poverty Level who are also eligible for Advance Premium Tax Credits"), .review, 310044⟩,
  -- Cost Sharing. A payment made by or billed to an Enrollee at the point of service including, but not be limited to, co-payments, co-insurance and deductibles.
  ⟨.definition, "Cost Sharing", .yes, .no, "A payment made by or billed to an Enrollee at the point of service including, but not be limited to, co-payments, co-insurance and deductibles", [], (.fact "A payment made by or billed to an Enrollee at the point of service including, but not be limited to, co-payments, co-insurance and deductibles"), .review, 310045⟩,
  -- Cost Sharing Subsidy. A payment made to a Health Plan by the Connector to reduce Cost Sharing expenses of ConnectorCare Enrollees.
  ⟨.definition, "Cost Sharing Subsidy", .yes, .no, "A payment made to a Health Plan by the Connector to reduce Cost Sharing expenses of ConnectorCare Enrollees", [], (.fact "A payment made to a Health Plan by the Connector to reduce Cost Sharing expenses of ConnectorCare Enrollees"), .review, 310046⟩,
  -- If applicable, Cost Sharing Subsidy may also encompass additional federal payments made to a Health Plan by the federal government to reduce Cost Sharing expenses of certain ConnectorCare enrollees under 45 CFR 156.410.
  ⟨.permission, "Cost Sharing Subsidy", (.fact "If applicable"), .no, "also encompass additional federal payments made to a Health Plan by the federal government to reduce Cost Sharing expenses of certain ConnectorCare enrollees under 45 CFR 156.410", [], (.fact "also encompass additional federal payments made to a Health Plan by the federal government to reduce Cost Sharing expenses of certain ConnectorCare enrollees under 45 CFR 156.410"), .draft, 310047⟩
]
def art17613p1 : Array Rule := #[
  -- Covered Services. The range of medical services required to be provided by a Health Plan under its policy.
  ⟨.definition, "Covered Services", .yes, .no, "The range of medical services required to be provided by a Health Plan under its policy", [], (.fact "The range of medical services required to be provided by a Health Plan under its policy"), .review, 310048⟩,
  -- Day. A calendar day, unless a business day is specified.
  ⟨.definition, "Day", .yes, (.fact "unless a business day is specified"), "A calendar day", [], (.fact "A calendar day"), .review, 310049⟩,
  -- Dental Carrier. Any dental insurance carrier that is contracted with the Connector to provide dental services to Connector Program Enrollees.
  ⟨.definition, "Dental Carrier", .yes, .no, "Any dental insurance carrier that is contracted with the Connector to provide dental services to Connector Program Enrollees", [], (.fact "Any dental insurance carrier that is contracted with the Connector to provide dental services to Connector Program Enrollees"), .review, 310050⟩,
  -- Dental Plan. Any individual or group policy of insurance issued by a Dental Carrier and offered through the Connector.
  ⟨.definition, "Dental Plan", .yes, .no, "Any individual or group policy of insurance issued by a Dental Carrier and offered through the Connector", [], (.fact "Any individual or group policy of insurance issued by a Dental Carrier and offered through the Connector"), .review, 310051⟩,
  -- Eligible Individual. An individual who is a Resident of the Commonwealth and who is eligible to participate in a Connector Program for Non-group Health Plans in accordance with M.G.L. c. 176Q, and 956 CMR 12.04.
  ⟨.definition, "Eligible Individual", .yes, .no, "An individual who is a Resident of the Commonwealth and who is eligible to participate in a Connector Program for Non-group Health Plans in accordance with M.G.L. c. 176Q, and 956 CMR 12.04", [], (.fact "An individual who is a Resident of the Commonwealth and who is eligible to participate in a Connector Program for Non-group Health Plans in accordance with M.G.L. c. 176Q, and 956 CMR 12.04"), .review, 310052⟩,
  -- Eligible Small Employer. A Small Employer that is eligible to participate in a Connector Program for Small Group Health Plans, in accordance with 956 CMR 12.04.
  ⟨.definition, "Eligible Small Employer", .yes, .no, "A Small Employer that is eligible to participate in a Connector Program for Small Group Health Plans, in accordance with 956 CMR 12.04", [], (.fact "A Small Employer that is eligible to participate in a Connector Program for Small Group Health Plans, in accordance with 956 CMR 12.04"), .review, 310053⟩,
  -- Employee. Any individual who is an Employee as that term is defined by § 2791 of the Public Health Services Act.
  ⟨.definition, "Employee", .yes, .no, "Any individual who is an Employee as that term is defined by § 2791 of the Public Health Services Act", [], (.fact "Any individual who is an Employee as that term is defined by § 2791 of the Public Health Services Act"), .review, 310054⟩,
  -- Employer. Any Employer, as that term is defined in § 2791 of the Public Health Services Act, except that “Employer” includes employers with one or more employees.
  ⟨.definition, "Employer", .yes, (.fact "except that “Employer” includes employers with one or more employees"), "Any Employer, as that term is defined in § 2791 of the Public Health Services Act", [], (.fact "Any Employer, as that term is defined in § 2791 of the Public Health Services Act"), .review, 310055⟩,
  -- Enrollee. An Eligible Individual enrolled by the Connector or its designee in a Health Plan after completing Enrollment.
  ⟨.definition, "Enrollee", .yes, .no, "An Eligible Individual enrolled by the Connector or its designee in a Health Plan after completing Enrollment", [], (.fact "An Eligible Individual enrolled by the Connector or its designee in a Health Plan after completing Enrollment"), .review, 310056⟩,
  -- Enrollee also means an Employee enrolled in a Small Group Health Plan, and any dependent of such Employee also enrolled in such Small Group Health Plan, through the Connector, consistent with applicable law and the terms of the Small Group Health Plan.
  ⟨.definition, "Enrollee also", .yes, .no, "an Employee enrolled in a Small Group Health Plan, and any dependent of such Employee also enrolled in such Small Group Health Plan, through the Connector, consistent with applicable law and the terms of the Small Group Health Plan", [], (.fact "an Employee enrolled in a Small Group Health Plan, and any dependent of such Employee also enrolled in such Small Group Health Plan, through the Connector, consistent with applicable law and the terms of the Small Group Health Plan"), .review, 310057⟩,
  -- Provided that at least one Employee enrolls in a Small Group Health Plan through the Connector, Enrollee also means a business owner enrolled in a Small Group Health Plan through the Connector, or the dependent of a business owner enrolled in a Small Group Health Plan through the Connector.
  ⟨.definition, "Enrollee also", (.fact "Provided that at least one Employee enrolls in a Small Group Health Plan through the Connector"), .no, "a business owner enrolled in a Small Group Health Plan through the Connector, or the dependent of a business owner enrolled in a Small Group Health Plan through the Connector", [⟨"at least one Employee",.ge,1,1,"employee"⟩], (.fact "a business owner enrolled in a Small Group Health Plan through the Connector, or the dependent of a business owner enrolled in a Small Group Health Plan through the Connector"), .review, 310058⟩,
  -- Enrollment. The selection of a Health Plan and, if applicable, the payment of the Premium for that Health Plan by the deadline established by the Connector.
  ⟨.definition, "Enrollment", (.fact "if applicable, the payment of the Premium for that Health Plan by the deadline established by the Connector"), .no, "The selection of a Health Plan and", [], (.fact "The selection of a Health Plan and"), .review, 310059⟩,
  -- Household. A single household for purposes of eligibility for a Non-group Health Plan with Financial Assistance, which means the tax filer and the individuals for whom a tax filer properly expects to claim a personal exemption under the Internal Revenue Code.
  ⟨.definition, "Household. A single household for purposes of eligibility for a Non-group Health Plan with Financial Assistance", (.fact "which"), .no, "the tax filer and the individuals for whom a tax filer properly expects to claim a personal exemption under the Internal Revenue Code", [], (.fact "the tax filer and the individuals for whom a tax filer properly expects to claim a personal exemption under the Internal Revenue Code"), .review, 310060⟩,
  -- Federal Poverty Level (FPL). The most recently published Federal poverty level, updated periodically in the Federal Register by the Secretary of Health and Human Services under the authority of 42 USC 9902(2), as of the first day of the annual open enrollment period for coverage in a Health Plan through the Connector, as specified in 45 CFR 155.410.
  ⟨.definition, "Federal Poverty Level (FPL)", .yes, .no, "The most recently published Federal poverty level, updated periodically in the Federal Register by the Secretary of Health and Human Services under the authority of 42 USC 9902(2), as of the first day of the annual open enrollment period for coverage in a Health Plan through the Connector, as specified in 45 CFR 155.410", [], (.fact "The most recently published Federal poverty level, updated periodically in the Federal Register by the Secretary of Health and Human Services under the authority of 42 USC 9902(2), as of the first day of the annual open enrollment period for coverage in a Health Plan through the Connector, as specified in 45 CFR 155.410"), .review, 310061⟩,
  -- Financial Assistance. Any subsidy provided to an Eligible Individual enrolled in a Health Plan, including plans with APTC only, Premium Assistance provided through ConnectorCare, or Cost Sharing Subsidies.
  ⟨.definition, "Financial Assistance", .yes, .no, "Any subsidy provided to an Eligible Individual enrolled in a Health Plan, including plans with APTC only, Premium Assistance provided through ConnectorCare, or Cost Sharing Subsidies", [], (.fact "Any subsidy provided to an Eligible Individual enrolled in a Health Plan, including plans with APTC only, Premium Assistance provided through ConnectorCare, or Cost Sharing Subsidies"), .review, 310062⟩,
  -- Fraud. An intentional deception or misrepresentation made by a person or corporation with the knowledge that the deception could result in some unauthorized benefit under a Connector Program to the person, the corporation, or some other person.
  ⟨.definition, "Fraud", .yes, .no, "An intentional deception or misrepresentation made by a person or corporation with the knowledge that the deception could result in some unauthorized benefit under a Connector Program to the person, the corporation, or some other person", [], (.fact "An intentional deception or misrepresentation made by a person or corporation with the knowledge that the deception could result in some unauthorized benefit under a Connector Program to the person, the corporation, or some other person"), .review, 310063⟩,
  -- It also includes any act that constitutes fraud under applicable Federal or state health care fraud laws.
  ⟨.inclusion, "It also", .yes, .no, "any act that constitutes fraud under applicable Federal or state health care fraud laws", [], (.fact "any act that constitutes fraud under applicable Federal or state health care fraud laws"), .review, 310064⟩,
  -- Examples of Enrollee fraud include, but are not limited to: improperly obtaining prescriptions for controlled substances and card sharing.
  ⟨.inclusion, "Examples of Enrollee fraud", .yes, .no, "but are not limited to: improperly obtaining prescriptions for controlled substances and card sharing", [], (.fact "but are not limited to: improperly obtaining prescriptions for controlled substances and card sharing"), .review, 310065⟩,
  -- Health Carrier. Any managed care organization or insurance carrier that is contracted with the Connector to provide Covered Services to Connector Program Enrollees.
  ⟨.definition, "Health Carrier", .yes, .no, "Any managed care organization or insurance carrier that is contracted with the Connector to provide Covered Services to Connector Program Enrollees", [], (.fact "Any managed care organization or insurance carrier that is contracted with the Connector to provide Covered Services to Connector Program Enrollees"), .review, 310066⟩,
  -- Health Plan. Any individual or group policy of insurance issued by a Health Carrier and offered through the Connector.
  ⟨.definition, "Health Plan", .yes, .no, "Any individual or group policy of insurance issued by a Health Carrier and offered through the Connector", [], (.fact "Any individual or group policy of insurance issued by a Health Carrier and offered through the Connector"), .review, 310067⟩,
  -- Hearing. An administrative, adjudicatoryproceedingpursuant to 801 CMR 1.02: Informal/Fair Hearing Rules and 45 CFR 155.500 et seq. to determine the legal rights, duties, benefits or privileges of Applicants (in certain, limited circumstances) and Enrollees pertaining to eligibility for Connector Programs;
  ⟨.definition, "Hearing", .yes, .no, "An administrative, adjudicatoryproceedingpursuant to 801 CMR 1.02: Informal/Fair Hearing Rules and 45 CFR 155.500 et seq. to determine the legal rights, duties, benefits or privileges of Applicants (in certain, limited circumstances) and Enrollees pertaining to eligibility for Connector Programs", [], (.fact "An administrative, adjudicatoryproceedingpursuant to 801 CMR 1.02: Informal/Fair Hearing Rules and 45 CFR 155.500 et seq. to determine the legal rights, duties, benefits or privileges of Applicants (in certain, limited circumstances) and Enrollees pertaining to eligibility for Connector Programs"), .review, 310068⟩,
  -- enrollment in a Health Plan; and decisions regarding requests to waive or reduce a ConnectorCare Premium for extreme financial hardship.
  ⟨.statement, "", .yes, .no, "enrollment in a Health Plan; and decisions regarding requests to waive or reduce a ConnectorCare Premium for extreme financial hardship.", [], (.fact "enrollment in a Health Plan; and decisions regarding requests to waive or reduce a ConnectorCare Premium for extreme financial hardship."), .nonoperative, 310069⟩,
  -- Modified Adjusted Gross Income (MAGI).
  ⟨.statement, "", .yes, .no, "Modified Adjusted Gross Income (MAGI).", [], (.fact "Modified Adjusted Gross Income (MAGI)."), .nonoperative, 310070⟩,
  -- Income used to determine eligibility for Financial Assistance, as defined in the Internal Revenue Code at 26 USC § 36B(d)(2)(B).
  ⟨.definition, "Income used to determine eligibility for Financial Assistance", .yes, .no, "the Internal Revenue Code at 26 USC § 36B(d)(2)(B)", [], (.fact "the Internal Revenue Code at 26 USC § 36B(d)(2)(B)"), .review, 310071⟩
]
def art17613p2 : Array Rule := #[
  -- Non-group Health Plan. A Health Plan sold to an Eligible Individual, consistent with M.G.L. c. 176J, § 1.
  ⟨.definition, "Non-group Health Plan", .yes, .no, "A Health Plan sold to an Eligible Individual, consistent with M.G.L. c. 176J, § 1", [], (.fact "A Health Plan sold to an Eligible Individual, consistent with M.G.L. c. 176J, § 1"), .review, 310072⟩,
  -- Plan Type. A type of coverage for ConnectorCare Enrollees with income within a certain range.
  ⟨.definition, "Plan Type", .yes, .no, "A type of coverage for ConnectorCare Enrollees with income within a certain range", [], (.fact "A type of coverage for ConnectorCare Enrollees with income within a certain range"), .review, 310073⟩,
  -- Plan Types differ in terms of the amount of Premium Assistance payment and Cost Sharing Subsidy provided.
  ⟨.statement, "", .yes, .no, "Plan Types differ in terms of the amount of Premium Assistance payment and Cost Sharing Subsidy provided.", [], (.fact "Plan Types differ in terms of the amount of Premium Assistance payment and Cost Sharing Subsidy provided."), .nonoperative, 310074⟩,
  -- Premium. An Enrollee's or Small Employer's required periodic payment for coverage under a Connector Program, paid to the Connector.
  ⟨.definition, "Premium", .yes, .no, "An Enrollee's or Small Employer's required periodic payment for coverage under a Connector Program, paid to the Connector", [], (.fact "An Enrollee's or Small Employer's required periodic payment for coverage under a Connector Program, paid to the Connector"), .review, 310075⟩,
  -- Premium Assistance. A periodic payment made to a Health Carrier by the Connector on behalf of a ConnectorCare Enrollee to reduce the amount of a Premium paid by the individual.
  ⟨.definition, "Premium Assistance", .yes, .no, "A periodic payment made to a Health Carrier by the Connector on behalf of a ConnectorCare Enrollee to reduce the amount of a Premium paid by the individual", [], (.fact "A periodic payment made to a Health Carrier by the Connector on behalf of a ConnectorCare Enrollee to reduce the amount of a Premium paid by the individual"), .review, 310076⟩,
  -- Resident. For an individual who: (a) is 21 years of age or older, a Resident is a person who is not living in an institution as defined in 42 CFR 435.403(b), is capable of indicating intent, and is not receiving an optional State supplementary payment as addressed in 42 CFR 435.403(f).
  ⟨.statement, "", .yes, .no, "Resident. For an individual who: (a) is 21 years of age or older, a Resident is a person who is not living in an institution as defined in 42 CFR 435.403(b), is capable of indicating intent, and is not receiving an optional State supplementary payment as addressed in 42 CFR 435.403(f).", [], (.fact "Resident. For an individual who: (a) is 21 years of age or older, a Resident is a person who is not living in an institution as defined in 42 CFR 435.403(b), is capable of indicating intent, and is not receiving an optional State supplementary payment as addressed in 42 CFR 435.403(f)."), .nonoperative, 310077⟩,
  -- Such an individual is a Resident if the individual is living and intends to reside, including without a fixed address, or has entered with a job commitment or is seeking employment (whether or not currently employed) within the Commonwealth;
  ⟨.statement, "", .yes, .no, "Such an individual is a Resident if the individual is living and intends to reside, including without a fixed address, or has entered with a job commitment or is seeking employment (whether or not currently employed) within the Commonwealth;", [], (.fact "Such an individual is a Resident if the individual is living and intends to reside, including without a fixed address, or has entered with a job commitment or is seeking employment (whether or not currently employed) within the Commonwealth;"), .nonoperative, 310078⟩,
  -- (b) is younger than 21 years old, a Resident is an individual who is not living in an institution as defined in 42 CFR 435.403(b), is not eligible for Medicaid based on receipt of assistance under title IV-E of the Social Security Act as addressed in 42 CFR 435.403(g), is not emancipated, and is not receiving an optional State supplementary payment as addressed in 42 CFR 435.403(f).
  ⟨.definition, "is younger than 21 years old, a Resident is an individual", (.fact "who is not living in an institution"), .no, "42 CFR 435.403(b), is not eligible for Medicaid based on receipt of assistance under title IV-E of the Social Security Act as addressed in 42 CFR 435.403(g), is not emancipated, and is not receiving an optional State supplementary payment as addressed in 42 CFR 435.403(f)", [], (.fact "42 CFR 435.403(b), is not eligible for Medicaid based on receipt of assistance under title IV-E of the Social Security Act as addressed in 42 CFR 435.403(g), is not emancipated, and is not receiving an optional State supplementary payment as addressed in 42 CFR 435.403(f)"), .review, 310079⟩,
  -- Such an individual is a Resident if the individual resides in the Commonwealth, including without a fixed address, or if the individual's parent or caretaker with whom the individual resides is a Resident of the Commonwealth;
  ⟨.statement, "", .yes, .no, "Such an individual is a Resident if the individual resides in the Commonwealth, including without a fixed address, or if the individual's parent or caretaker with whom the individual resides is a Resident of the Commonwealth;", [], (.fact "Such an individual is a Resident if the individual resides in the Commonwealth, including without a fixed address, or if the individual's parent or caretaker with whom the individual resides is a Resident of the Commonwealth;"), .nonoperative, 310080⟩,
  -- (c) is not described in 956 CMR 12.03: Resident(a) or (b), the individual shall be a Resident if the individual satisfies the residency requirements described in 42 CFR 435.403;
  ⟨.construction, "is not described in 956 CMR 12.03: Resident(a) or (b), the individual", (.fact "if the individual satisfies the residency requirements described in 42 CFR 435.403"), .no, "be a Resident", [], (.fact "be a Resident"), .review, 310081⟩,
  -- or (d) is a member of a Household where at least one other member is a Resident under 956 CMR 12.03: Resident(a), (b), or (c), then that individual shall also be treated as a Resident, except where that individual is a tax dependent of married spouses who enroll in a Health Plan through a single Exchange other than the Connector.
  ⟨.duty, "or (d) is a member of a Household (b), or (c), then", (.both (.fact "where at least one other member is a Resident under 956 CMR 12.03: Resident(a)") (.fact "that individual")), (.fact "except where that individual is a tax dependent of married spouses who enroll in a Health Plan through a single Exchange other than the Connector"), "also be treated as a Resident", [], (.fact "also be treated as a Resident"), .review, 310082⟩,
  -- Small Employer. An Employer with at least one but not more than 50 Employees.
  ⟨.definition, "Small Employer", .yes, .no, "An Employer with at least one but not more than 50 Employees", [⟨"not more than 50 Employees",.le,50,1,"employee"⟩], (.fact "An Employer with at least one but not more than 50 Employees"), .review, 310083⟩,
  -- The number of Employees is determined using the method set forth in Internal Revenue Code § 4980H(c)(2).
  ⟨.statement, "", .yes, .no, "The number of Employees is determined using the method set forth in Internal Revenue Code § 4980H(c)(2).", [], (.fact "The number of Employees is determined using the method set forth in Internal Revenue Code § 4980H(c)(2)."), .nonoperative, 310084⟩,
  -- Small Group Health Plan. A Health Plan sold to an eligible small business or group, as defined in M.G.L. c. 176J, § 1.
  ⟨.definition, "Small Group Health Plan", .yes, .no, "A Health Plan sold to an eligible small business or group, as defined in M.G.L. c. 176J, § 1", [], (.fact "A Health Plan sold to an eligible small business or group, as defined in M.G.L. c. 176J, § 1"), .review, 310085⟩
]
def art17613 : Article := ⟨17613,"956 CMR 12.03",(art17613p0 ++ (art17613p1 ++ art17613p2))⟩

-- 956 CMR 12.04 https://www.mass.gov/regulations/956-CMR-1200-eligibility-enrollment-and-hearing-process-for-connector-programs
def art17614p0 : Array Rule := #[
  -- (1) Eligibility for a Non-group Health Plan without Financial Assistance.
  ⟨.statement, "", .yes, .no, "(1) Eligibility for a Non-group Health Plan without Financial Assistance.", [], (.fact "(1) Eligibility for a Non-group Health Plan without Financial Assistance."), .nonoperative, 310086⟩,
  -- To be eligible for a Non-group Health Plan without financial assistance, the individual must:
  ⟨.duty, "To be eligible for a Non-group Health Plan without financial assistance, the individual", .yes, .no, "To be eligible for a Non-group Health Plan without financial assistance, the individual must:", [], (.fact "To be eligible for a Non-group Health Plan without financial assistance, the individual must:"), .review, 310087⟩,
  -- (a) Be a citizen or national of the United States, or a non-citizen who is lawfully present in the United States, as defined in 45 CFR 152.2, and is reasonably expected to be a citizen, national, or a non-citizen who is lawfully present for the entire period for which enrollment is sought;
  ⟨.definition, "Be a citizen or national of the United States, or a non-citizen", (.fact "who is lawfully present in the United States"), .no, "45 CFR 152.2, and is reasonably expected to be a citizen, national, or a non-citizen who is lawfully present for the entire period for which enrollment is sought", [], (.fact "45 CFR 152.2, and is reasonably expected to be a citizen, national, or a non-citizen who is lawfully present for the entire period for which enrollment is sought"), .review, 310088⟩,
  -- (b) Not be incarcerated, other than incarceration pending the disposition of charges;
  ⟨.statement, "", .yes, .no, "(b) Not be incarcerated, other than incarceration pending the disposition of charges;", [], (.fact "(b) Not be incarcerated, other than incarceration pending the disposition of charges;"), .nonoperative, 310089⟩,
  -- and (c) Be a Resident. To be eligible for a Non-group Health Plan that is a catastrophic plan, as described at 42 USC § 18022(e), an individual must meet the above eligibility requirements and also not have reached 30 years of age before the beginning of the plan year or have a qualifying exemption from the requirement to maintain minimum essential coverage under the Internal Revenue Code, 45 CFR 155.305(h)(2), § 5000A.
  ⟨.duty, "and (c) Be a Resident. To be eligible for a Non-group Health Plan", (.fact "that is a catastrophic plan, as described at 42 USC § 18022(e), an individual"), .no, "meet the above eligibility requirements and also not have reached 30 years of age before the beginning of the plan year or have a qualifying exemption from the requirement to maintain minimum essential coverage under the Internal Revenue Code, 45 CFR 155.305(h)(2), § 5000A", [], (.fact "meet the above eligibility requirements and also not have reached 30 years of age before the beginning of the plan year or have a qualifying exemption from the requirement to maintain minimum essential coverage under the Internal Revenue Code, 45 CFR 155.305(h)(2), § 5000A"), .review, 310090⟩,
  -- (2) Eligibility for a Non-group Health Plan with APTC Only.
  ⟨.statement, "", .yes, .no, "(2) Eligibility for a Non-group Health Plan with APTC Only.", [], (.fact "(2) Eligibility for a Non-group Health Plan with APTC Only."), .nonoperative, 310091⟩,
  -- To be eligible for a Non-group Health Plan with APTC only, the individual must:
  ⟨.duty, "To be eligible for a Non-group Health Plan with APTC only, the individual", .yes, .no, "To be eligible for a Non-group Health Plan with APTC only, the individual must:", [], (.fact "To be eligible for a Non-group Health Plan with APTC only, the individual must:"), .review, 310092⟩,
  -- (a) Meet the eligibility requirements for a Non-group Health Plan without Financial Assistance set forth in 956 CMR 12.04(1);
  ⟨.statement, "", .yes, .no, "(a) Meet the eligibility requirements for a Non-group Health Plan without Financial Assistance set forth in 956 CMR 12.04(1);", [], (.fact "(a) Meet the eligibility requirements for a Non-group Health Plan without Financial Assistance set forth in 956 CMR 12.04(1);"), .nonoperative, 310093⟩,
  -- (b) Meet the eligibility requirements for federal Advance Premium Tax Credits set forth in 45 CFR 155.305(f);
  ⟨.statement, "", .yes, .no, "(b) Meet the eligibility requirements for federal Advance Premium Tax Credits set forth in 45 CFR 155.305(f);", [], (.fact "(b) Meet the eligibility requirements for federal Advance Premium Tax Credits set forth in 45 CFR 155.305(f);"), .nonoperative, 310094⟩,
  -- and (c) Not meet the eligibility requirements for ConnectorCare set forth in 956 CMR 12.04(3).
  ⟨.statement, "", .yes, .no, "and (c) Not meet the eligibility requirements for ConnectorCare set forth in 956 CMR 12.04(3).", [], (.fact "and (c) Not meet the eligibility requirements for ConnectorCare set forth in 956 CMR 12.04(3)."), .nonoperative, 310095⟩,
  -- (3) Eligibility for ConnectorCare.
  ⟨.statement, "", .yes, .no, "(3) Eligibility for ConnectorCare.", [], (.fact "(3) Eligibility for ConnectorCare."), .nonoperative, 310096⟩,
  -- (a) To be eligible for ConnectorCare, an individual must: 1.
  ⟨.duty, "To be eligible for ConnectorCare, an individual", .yes, .no, "1", [], (.fact "1"), .review, 310097⟩,
  -- Have an expected Household MAGI for the year for which the individual is seeking ConnectorCare that is at or below 500% of the FPL;
  ⟨.statement, "", .yes, .no, "Have an expected Household MAGI for the year for which the individual is seeking ConnectorCare that is at or below 500% of the FPL;", [], (.fact "Have an expected Household MAGI for the year for which the individual is seeking ConnectorCare that is at or below 500% of the FPL;"), .nonoperative, 310098⟩,
  -- and 2. Meet the eligibility requirements for a Non-group Health Plan with APTC only, as set forth in 956 CMR 12.04(2)(a) and (b).
  ⟨.statement, "", .yes, .no, "and 2. Meet the eligibility requirements for a Non-group Health Plan with APTC only, as set forth in 956 CMR 12.04(2)(a) and (b).", [], (.fact "and 2. Meet the eligibility requirements for a Non-group Health Plan with APTC only, as set forth in 956 CMR 12.04(2)(a) and (b)."), .nonoperative, 310099⟩,
  -- (b) The eligibility determination for ConnectorCare will include a determination of the Plan Type based on the individual's Household MAGI as a percentage of the FPL for the year for which the individual is seeking ConnectorCare.
  ⟨.procedure, "The eligibility determination for ConnectorCare", .yes, .no, "include a determination of the Plan Type based on the individual's Household MAGI as a percentage of the FPL for the year for which the individual is seeking ConnectorCare", [], (.fact "include a determination of the Plan Type based on the individual's Household MAGI as a percentage of the FPL for the year for which the individual is seeking ConnectorCare"), .review, 310100⟩,
  -- Premium Assistance amounts and Cost Sharing Subsidies will vary among Plan Types, as determined by the Board.
  ⟨.procedure, "Premium Assistance amounts and Cost Sharing Subsidies", .yes, .no, "vary among Plan Types, as determined by the Board", [], (.fact "vary among Plan Types, as determined by the Board"), .review, 310101⟩,
  -- The following are the different levels of such income for each Plan Type: 1.
  ⟨.statement, "", .yes, .no, "The following are the different levels of such income for each Plan Type: 1.", [], (.fact "The following are the different levels of such income for each Plan Type: 1."), .nonoperative, 310102⟩,
  -- Plan Type 1 - not in excess of 100% of the FPL;
  ⟨.statement, "", .yes, .no, "Plan Type 1 - not in excess of 100% of the FPL;", [], (.fact "Plan Type 1 - not in excess of 100% of the FPL;"), .nonoperative, 310103⟩,
  -- provided that for plan years beginning on or after January 1, 2026, the income level for Plan Type 1 shall be less than 100% of the FPL.
  ⟨.duty, "2026, the income level for Plan Type 1", (.fact "provided that for plan years beginning on or after January 1"), .no, "be less than 100% of the FPL", [], (.fact "be less than 100% of the FPL"), .review, 310104⟩,
  -- 2. Plan Type 2 - more than 100% but not in excess of 200% of the FPL, except that persons at or below 150% of FPL will be in Plan Type 2A, and those over 150% and not over 200% of FPL will be in Plan Type 2B;
  ⟨.procedure, "2. Plan Type 2 - more than 100% but not in excess of 200% of the FPL", .yes, (.fact "except that persons at or below 150% of FPL"), "be in Plan Type 2A, and those over 150% and not over 200% of FPL will be in Plan Type 2B", [], (.fact "be in Plan Type 2A, and those over 150% and not over 200% of FPL will be in Plan Type 2B"), .review, 310105⟩,
  -- provided that for plan years beginning on or after January 1, 2026, the income levels for Plan Type 2 shall be at least 100% but not in excess of 200% of the FPL.
  ⟨.duty, "2026, the income levels for Plan Type 2", (.fact "provided that for plan years beginning on or after January 1"), .no, "be at least 100% but not in excess of 200% of the FPL", [], (.fact "be at least 100% but not in excess of 200% of the FPL"), .review, 310106⟩,
  -- 3. Plan Type 3 – more than 200% but not in excess of 500% of FPL, except that: a. persons at or below 250% of the FPL will be in Plan Type 3A;
  ⟨.procedure, "3. Plan Type 3 – more than 200% but not in excess of 500% of FPL", .yes, (.fact "except that: a. persons at or below 250% of the FPL"), "be in Plan Type 3A", [], (.fact "be in Plan Type 3A"), .review, 310107⟩,
  -- b. persons above 250% of the FPL and not over 300% of the FPL will be in Plan Type 3B;
  ⟨.procedure, "b. persons above 250% of the FPL and not over 300% of the FPL", .yes, .no, "be in Plan Type 3B", [], (.fact "be in Plan Type 3B"), .review, 310108⟩,
  -- c. persons above 300% of the FPL and not over 400% of the FPL will be in Plan Type 3C;
  ⟨.procedure, "c. persons above 300% of the FPL and not over 400% of the FPL", .yes, .no, "be in Plan Type 3C", [], (.fact "be in Plan Type 3C"), .review, 310109⟩
]
def art17614p1 : Array Rule := #[
  -- and d. persons above 400% of the FPL and not over 500% of the FPL will be in Plan Type 3D.
  ⟨.procedure, "and d. persons above 400% of the FPL and not over 500% of the FPL", .yes, .no, "be in Plan Type 3D", [], (.fact "be in Plan Type 3D"), .review, 310110⟩,
  -- (c) Premiums for ConnectorCare. Premiums paid by ConnectorCare Enrollees within the same Plan Type may vary depending on the Health Plan selected.
  ⟨.permission, "Premiums for ConnectorCare. Premiums paid by ConnectorCare Enrollees within the same Plan Type", .yes, .no, "vary depending on the Health Plan selected", [], (.fact "vary depending on the Health Plan selected"), .review, 310111⟩,
  -- The differentials in Premiums for Health Plans will be determined by the Connector based on the difference in cost of the Health Plans.
  ⟨.procedure, "The differentials in Premiums for Health Plans", .yes, .no, "be determined by the Connector based on the difference in cost of the Health Plans", [], (.fact "be determined by the Connector based on the difference in cost of the Health Plans"), .review, 310112⟩,
  -- There will be at least one Health Plan available to Plan Type 1 and Plan Type 2A Eligible Individuals that has no Premium provided that the Enrollee chooses to elect the full amount of APTC available to that Enrollee.
  ⟨.procedure, "There", (.fact "provided that the Enrollee chooses to elect the full amount of APTC available to that Enrollee"), .no, "be at least one Health Plan available to Plan Type 1 and Plan Type 2A Eligible Individuals that has no Premium", [], (.fact "be at least one Health Plan available to Plan Type 1 and Plan Type 2A Eligible Individuals that has no Premium"), .review, 310113⟩,
  -- There will be at least one Health Plan available to Plan Types 2B and three Eligible Individuals that will cost the minimum Premium set by the Board in accordance with 956 CMR 12.12(9) provided that the Enrollee chooses to elect the full amount of APTC available to that Enrollee.
  ⟨.procedure, "There", (.fact "provided that the Enrollee chooses to elect the full amount of APTC available to that Enrollee"), .no, "be at least one Health Plan available to Plan Types 2B and three Eligible Individuals that will cost the minimum Premium set by the Board in accordance with 956 CMR 12.12(9)", [], (.fact "be at least one Health Plan available to Plan Types 2B and three Eligible Individuals that will cost the minimum Premium set by the Board in accordance with 956 CMR 12.12(9)"), .review, 310114⟩,
  -- (4) Eligibility for Small Group Health Plans.
  ⟨.statement, "", .yes, .no, "(4) Eligibility for Small Group Health Plans.", [], (.fact "(4) Eligibility for Small Group Health Plans."), .nonoperative, 310115⟩,
  -- (a) Small Employer Eligibility to Offer Small Group Health Plans.
  ⟨.statement, "", .yes, .no, "(a) Small Employer Eligibility to Offer Small Group Health Plans.", [], (.fact "(a) Small Employer Eligibility to Offer Small Group Health Plans."), .nonoperative, 310116⟩,
  -- To be an Eligible Small Employer, an Employer must: 1.
  ⟨.duty, "To be an Eligible Small Employer, an Employer", .yes, .no, "1", [], (.fact "1"), .review, 310117⟩,
  -- Be a Small Employer; 2. Be actively engaged in business;
  ⟨.statement, "", .yes, .no, "Be a Small Employer; 2. Be actively engaged in business;", [], (.fact "Be a Small Employer; 2. Be actively engaged in business;"), .nonoperative, 310118⟩,
  -- 3. Offer at a minimum all full-time Employees, defined as all Employees who are employed on average at least 30 hours of service per week, coverage in a Small Group Health Plan;
  ⟨.statement, "", .yes, .no, "3. Offer at a minimum all full-time Employees, defined as all Employees who are employed on average at least 30 hours of service per week, coverage in a Small Group Health Plan;", [⟨"at least 30 hours",.ge,30,1,"hour"⟩], (.fact "3. Offer at a minimum all full-time Employees, defined as all Employees who are employed on average at least 30 hours of service per week, coverage in a Small Group Health Plan;"), .nonoperative, 310119⟩,
  -- 4. Either have its principal business address in the Commonwealth and offer coverage to all its full-time employees through the Health Connector;
  ⟨.statement, "", .yes, .no, "4. Either have its principal business address in the Commonwealth and offer coverage to all its full-time employees through the Health Connector;", [], (.fact "4. Either have its principal business address in the Commonwealth and offer coverage to all its full-time employees through the Health Connector;"), .nonoperative, 310120⟩,
  -- or offer coverage to each eligible employee through a Small Business Health Options Program established under 42 USC § 18031, serving that employee's primary worksite;
  ⟨.statement, "", .yes, .no, "or offer coverage to each eligible employee through a Small Business Health Options Program established under 42 USC § 18031, serving that employee's primary worksite;", [], (.fact "or offer coverage to each eligible employee through a Small Business Health Options Program established under 42 USC § 18031, serving that employee's primary worksite;"), .nonoperative, 310121⟩,
  -- and 5. Meet minimum participation or contribution requirements, or both, as established by Connector policies, except that such participation and contribution requirements shall be waived during the Small Group Open Enrollment Period set forth in 956 CMR 12.11(3).
  ⟨.duty, "and 5. Meet minimum participation or contribution requirements, or both, as established by Connector policies", .yes, (.fact "except that such participation and contribution requirements"), "be waived during the Small Group Open Enrollment Period set forth in 956 CMR 12.11(3)", [], (.fact "be waived during the Small Group Open Enrollment Period set forth in 956 CMR 12.11(3)"), .review, 310122⟩,
  -- (b) A Small Employer that has enrolled in coverage for its Employees shall not cease to be an Eligible Small Employer during a coverage year merelybecause the number of Employees it employs increases over 50.
  ⟨.ban, "A Small Employer", (.fact "that has enrolled in coverage for its Employees"), .no, "cease to be an Eligible Small Employer during a coverage year merelybecause the number of Employees it employs increases over 50", [], (.fact "cease to be an Eligible Small Employer during a coverage year merelybecause the number of Employees it employs increases over 50"), .review, 310123⟩
]
def art17614 : Article := ⟨17614,"956 CMR 12.04",(art17614p0 ++ art17614p1)⟩

-- 956 CMR 12.05 https://www.mass.gov/regulations/956-CMR-1200-eligibility-enrollment-and-hearing-process-for-connector-programs
def art17615p0 : Array Rule := #[
  -- The Connector or its designee initiates information matches with other state and federal agencies and information sources when an Application is received, when eligibility is redetermined, or at other times in the Connector's administrative processes in order to verify eligibility or certain information.
  ⟨.statement, "", .yes, .no, "The Connector or its designee initiates information matches with other state and federal agencies and information sources when an Application is received, when eligibility is redetermined, or at other times in the Connector's administrative processes in order to verify eligibility or certain information.", [], (.fact "The Connector or its designee initiates information matches with other state and federal agencies and information sources when an Application is received, when eligibility is redetermined, or at other times in the Connector's administrative processes in order to verify eligibility or certain information."), .nonoperative, 310124⟩,
  -- These agencies and information sources may include, but are not limited to, the following: the Massachusetts Department of Unemployment Assistance
  ⟨.permission, "These agencies and information sources", .yes, .no, "include, but are not limited to, the following: the Massachusetts Department of Unemployment Assistance", [], (.fact "include, but are not limited to, the following: the Massachusetts Department of Unemployment Assistance"), .review, 310125⟩,
  -- (DUA), MassHealth, Massachusetts Department of Public Health's Registryof Vital Records and Statistics (RVRS), Massachusetts Department of Industrial Accidents, Massachusetts Department of Veteran's Services, Massachusetts Department of Revenue (DOR), Massachusetts Bureau of Special Investigations, Internal Revenue Service, Social Security Administration
  ⟨.statement, "", .yes, .no, "(DUA), MassHealth, Massachusetts Department of Public Health's Registryof Vital Records and Statistics (RVRS), Massachusetts Department of Industrial Accidents, Massachusetts Department of Veteran's Services, Massachusetts Department of Revenue (DOR), Massachusetts Bureau of Special Investigations, Internal Revenue Service, Social Security Administration", [], (.fact "(DUA), MassHealth, Massachusetts Department of Public Health's Registryof Vital Records and Statistics (RVRS), Massachusetts Department of Industrial Accidents, Massachusetts Department of Veteran's Services, Massachusetts Department of Revenue (DOR), Massachusetts Bureau of Special Investigations, Internal Revenue Service, Social Security Administration"), .nonoperative, 310126⟩,
  -- (SSA), Systematic Alien Verification for Entitlements Program (SAVE), Department of Homeland Security, Massachusetts Department of Transitional Assistance (DTA), and Health Carriers.
  ⟨.statement, "", .yes, .no, "(SSA), Systematic Alien Verification for Entitlements Program (SAVE), Department of Homeland Security, Massachusetts Department of Transitional Assistance (DTA), and Health Carriers.", [], (.fact "(SSA), Systematic Alien Verification for Entitlements Program (SAVE), Department of Homeland Security, Massachusetts Department of Transitional Assistance (DTA), and Health Carriers."), .nonoperative, 310127⟩
]
def art17615 : Article := ⟨17615,"956 CMR 12.05",art17615p0⟩

-- 956 CMR 12.06 https://www.mass.gov/regulations/956-CMR-1200-eligibility-enrollment-and-hearing-process-for-connector-programs
def art17616p0 : Array Rule := #[
  -- In making an eligibility determination for Connector Programs, the Connector will require an Applicant to complete an Application and provide the information requested in that Application.
  ⟨.procedure, "In making an eligibility determination for Connector Programs, the Connector", .yes, .no, "require an Applicant to complete an Application and provide the information requested in that Application", [], (.fact "require an Applicant to complete an Application and provide the information requested in that Application"), .review, 310128⟩,
  -- Based on the information supplied in that Application, and, consistent with 45 CFR 155.315 and 155.320, matching information as described in 956 CMR 12.05, additional information may be requested to determine eligibility status.
  ⟨.permission, "Based on the information supplied in", (.fact "that Application, and, consistent with 45 CFR 155.315 and 155.320, matching information as described in 956 CMR 12.05, additional information"), .no, "be requested to determine eligibility status", [], (.fact "be requested to determine eligibility status"), .review, 310129⟩
]
def art17616 : Article := ⟨17616,"956 CMR 12.06",art17616p0⟩

-- 956 CMR 12.07 https://www.mass.gov/regulations/956-CMR-1200-eligibility-enrollment-and-hearing-process-for-connector-programs
def art17617p0 : Array Rule := #[
  -- (1) The Connector or its designee may review eligibility for Connector Programs for Non-Group Health Plans every 12 months, consistent with 45 CFR 155.335, or more frequently as part of a mid-year redetermination, consistent with 45 CFR 155.330.
  ⟨.permission, "The Connector or its designee", .yes, .no, "review eligibility for Connector Programs for Non-Group Health Plans every 12 months, consistent with 45 CFR 155.335, or more frequently as part of a mid-year redetermination, consistent with 45 CFR 155.330", [], (.fact "review eligibility for Connector Programs for Non-Group Health Plans every 12 months, consistent with 45 CFR 155.335, or more frequently as part of a mid-year redetermination, consistent with 45 CFR 155.330"), .review, 310130⟩,
  -- Eligibility may also be reviewed more frequently as a result of an Eligible Individual’s change in circumstances, or a change in Connector Program eligibility rules.
  ⟨.permission, "Eligibility", .yes, .no, "also be reviewed more frequently as a result of an Eligible Individual’s change in circumstances, or a change in Connector Program eligibility rules", [], (.fact "also be reviewed more frequently as a result of an Eligible Individual’s change in circumstances, or a change in Connector Program eligibility rules"), .review, 310131⟩,
  -- The Connector or its designee updates the case file based on information received as the result of such review.
  ⟨.statement, "", .yes, .no, "The Connector or its designee updates the case file based on information received as the result of such review.", [], (.fact "The Connector or its designee updates the case file based on information received as the result of such review."), .nonoperative, 310132⟩,
  -- The Connector reviews eligibility:
  ⟨.statement, "", .yes, .no, "The Connector reviews eligibility:", [], (.fact "The Connector reviews eligibility:"), .nonoperative, 310133⟩,
  -- (a) By information matching with other state and federal agencies, Health Carriers, and information sources as set forth in 956 CMR 12.05;
  ⟨.statement, "", .yes, .no, "(a) By information matching with other state and federal agencies, Health Carriers, and information sources as set forth in 956 CMR 12.05;", [], (.fact "(a) By information matching with other state and federal agencies, Health Carriers, and information sources as set forth in 956 CMR 12.05;"), .nonoperative, 310134⟩,
  -- (b) Based on information obtained from an Applicant, Eligible Individual, or Enrollee, subject to verification.
  ⟨.statement, "", .yes, .no, "(b) Based on information obtained from an Applicant, Eligible Individual, or Enrollee, subject to verification.", [], (.fact "(b) Based on information obtained from an Applicant, Eligible Individual, or Enrollee, subject to verification."), .nonoperative, 310135⟩,
  -- (2) The Connector determines, as a result of this review, whether:
  ⟨.statement, "", .yes, .no, "(2) The Connector determines, as a result of this review, whether:", [], (.fact "(2) The Connector determines, as a result of this review, whether:"), .nonoperative, 310136⟩,
  -- (a) The Eligible Individual continues to be eligible for a Connector Program;
  ⟨.statement, "", .yes, .no, "(a) The Eligible Individual continues to be eligible for a Connector Program;", [], (.fact "(a) The Eligible Individual continues to be eligible for a Connector Program;"), .nonoperative, 310137⟩,
  -- or (b) The Eligible Individual's current circumstances require a change in Connector Program eligibility, including a change in ConnectorCare Plan Type or Premium.
  ⟨.statement, "", .yes, .no, "or (b) The Eligible Individual's current circumstances require a change in Connector Program eligibility, including a change in ConnectorCare Plan Type or Premium.", [], (.fact "or (b) The Eligible Individual's current circumstances require a change in Connector Program eligibility, including a change in ConnectorCare Plan Type or Premium."), .nonoperative, 310138⟩,
  -- (3) The Connector or its designee will notify the Eligible Individual if there is a change in Connector Program eligibility or if the individual is no longer eligible for any Connector Program.
  ⟨.procedure, "The Connector or its designee", (.either (.fact "if there is a change in Connector Program eligibility") (.fact "if the individual is no longer eligible for any Connector Program")), .no, "the Eligible Individual", [], (.fact "the Eligible Individual"), .review, 310139⟩
]
def art17617 : Article := ⟨17617,"956 CMR 12.07",art17617p0⟩

-- 956 CMR 12.08 https://www.mass.gov/regulations/956-CMR-1200-eligibility-enrollment-and-hearing-process-for-connector-programs
def art17618p0 : Array Rule := #[
  -- (1) In general, any eligibility determination for Non-group Health Plans, including a change in eligibility in accordance with 956 CMR 12.07, will be effective on the first day of the month following the month in which the Connector notifies the Eligible Individual of the eligibility determination.
  ⟨.procedure, "In general, any eligibility determination for Non-group Health Plans, including a change in eligibility in accordance with 956 CMR 12.07", .yes, .no, "be effective on the first day of the month following the month in which the Connector notifies the Eligible Individual of the eligibility determination", [], (.fact "be effective on the first day of the month following the month in which the Connector notifies the Eligible Individual of the eligibility determination"), .review, 310140⟩,
  -- (2) The Connector shall provide in written policy a point during the month after which, if an Eligible Individual's eligibility changes, and the Eligible Individual remains eligible for a Connector Program, the effective date of that new eligibility determination will be the first day of the month following the month specified in 956 CMR 12.08(1).
  ⟨.duty, "The Connector", (.fact "if an Eligible Individual's eligibility changes, and the Eligible Individual remains eligible for a Connector Program, the effective date of that new eligibility determination will be the first day of the month following the month specified in 956 CMR 12.08(1)"), .no, "provide in written policy a point during the month after which", [], (.fact "provide in written policy a point during the month after which"), .review, 310141⟩,
  -- (3) Notwithstanding the foregoing, any eligibility determination that results in an Eligible Individual no longer being eligible for any Connector Program for Non-Group Health Plans will be effective on the first day of the month after the month in which the Connector notifies the Eligible Individual of the eligibility determination.
  ⟨.procedure, "any eligibility determination", (.both (.fact "Notwithstanding the foregoing") (.fact "that results in an Eligible Individual no longer being eligible for any Connector Program for Non-Group Health Plans")), .no, "be effective on the first day of the month after the month in which the Connector notifies the Eligible Individual of the eligibility determination", [], (.fact "be effective on the first day of the month after the month in which the Connector notifies the Eligible Individual of the eligibility determination"), .review, 310142⟩
]
def art17618 : Article := ⟨17618,"956 CMR 12.08",art17618p0⟩

-- 956 CMR 12.09 https://www.mass.gov/regulations/956-CMR-1200-eligibility-enrollment-and-hearing-process-for-connector-programs
def art17619p0 : Array Rule := #[
  -- (1) Responsibility to Cooperate. The Applicant, Eligible Individual, Eligible Small Employer, or Enrollee must cooperate with the Connector or its designee in providing information necessary to establish and maintain eligibility and to bill and collect Premiums, and must comply with all the rules and regulations of the Connector or its designee.
  ⟨.duty, "Responsibility to Cooperate. The Applicant, Eligible Individual, Eligible Small Employer, or Enrollee", .yes, .no, "cooperate with the Connector or its designee in providing information necessary to establish and maintain eligibility and to bill and collect Premiums, and must comply with all the rules and regulations of the Connector or its designee", [], (.both (.fact "cooperate with the Connector or its designee in providing information necessary to establish and maintain eligibility and to bill and collect Premiums,") (.fact "comply with all the rules and regulations of the Connector or its designee")), .review, 310143⟩,
  -- An Applicant's failure to provide information requested during the eligibility determination process may result in a delay in the eligibility determination, or a denial of eligibility.
  ⟨.permission, "An Applicant's failure to provide information requested during the eligibility determination process", .yes, .no, "result in a delay in the eligibility determination, or a denial of eligibility", [], (.fact "result in a delay in the eligibility determination, or a denial of eligibility"), .review, 310144⟩,
  -- (2) Responsibility to Report Changes.
  ⟨.statement, "", .yes, .no, "(2) Responsibility to Report Changes.", [], (.fact "(2) Responsibility to Report Changes."), .nonoperative, 310145⟩,
  -- The Applicant, Eligible Individual, Eligible Small Employer, or Enrollee must report to the Connector or its designee, within 30 days, changes that may affect eligibility or Premiums.
  ⟨.duty, "The Applicant, Eligible Individual, Eligible Small Employer, or Enrollee", .yes, .no, "report to the Connector or its designee, within 30 days, changes that may affect eligibility or Premiums", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "report to the Connector or its designee, within 30 days, changes that may affect eligibility or Premiums"), .review, 310146⟩,
  -- Such changes include, but are not limited to, residency, address, income, the availability of health insurance, household composition changes, and immigration status.
  ⟨.inclusion, "Such changes", .yes, .no, "but are not limited to, residency, address, income, the availability of health insurance, household composition changes, and immigration status", [], (.fact "but are not limited to, residency, address, income, the availability of health insurance, household composition changes, and immigration status"), .review, 310147⟩
]
def art17619 : Article := ⟨17619,"956 CMR 12.09",art17619p0⟩

-- 956 CMR 12.10 https://www.mass.gov/regulations/956-CMR-1200-eligibility-enrollment-and-hearing-process-for-connector-programs
def art17620p0 : Array Rule := #[
  -- from Non-group Health Plans (1) Open Enrollment and Special Enrollment Periods for Non-group Health Plans.
  ⟨.statement, "", .yes, .no, "from Non-group Health Plans (1) Open Enrollment and Special Enrollment Periods for Non-group Health Plans.", [], (.fact "from Non-group Health Plans (1) Open Enrollment and Special Enrollment Periods for Non-group Health Plans."), .nonoperative, 310148⟩,
  -- Eligible Individuals may enroll in a Non-group Health Plan, and Enrollees may transfer from one Non-group Health Plan to a different Non-group Health Plan, as made available to that Eligible Individual or Enrollee through the Health Connector, during any open enrollment periods established by state or federal law.
  ⟨.permission, "Eligible Individuals", .yes, .no, "enroll in a Non-group Health Plan, and Enrollees may transfer from one Non-group Health Plan to a different Non-group Health Plan, as made available to that Eligible Individual or Enrollee through the Health Connector, during any open enrollment periods established by state or federal law", [], (.fact "enroll in a Non-group Health Plan, and Enrollees may transfer from one Non-group Health Plan to a different Non-group Health Plan, as made available to that Eligible Individual or Enrollee through the Health Connector, during any open enrollment periods established by state or federal law"), .review, 310149⟩,
  -- Eligible Individuals may enroll in a Non-group Health Plan, and Enrollees may transfer from one Non-group Health Plan to a different available Non-group Health Plan, outside of the open enrollment period only during a special enrollment period established by the Connector for one of the following reasons:
  ⟨.permission, "Eligible Individuals", .yes, .no, "enroll in a Non-group Health Plan, and Enrollees may transfer from one Non-group Health Plan to a different available Non-group Health Plan, outside of the open enrollment period only during a special enrollment period established by the Connector for one of the following reasons", [], (.fact "enroll in a Non-group Health Plan, and Enrollees may transfer from one Non-group Health Plan to a different available Non-group Health Plan, outside of the open enrollment period only during a special enrollment period established by the Connector for one of the following reasons"), .review, 310150⟩,
  -- (a) The Enrollee experiences a triggering event, as set forth in 45 CFR 155.420 and applicable state law including, but not limited to, enrollment waivers available under 958 CMR 4.00: Health Insurance Open Enrollment Waivers;
  ⟨.statement, "", .yes, .no, "(a) The Enrollee experiences a triggering event, as set forth in 45 CFR 155.420 and applicable state law including, but not limited to, enrollment waivers available under 958 CMR 4.00: Health Insurance Open Enrollment Waivers;", [], (.fact "(a) The Enrollee experiences a triggering event, as set forth in 45 CFR 155.420 and applicable state law including, but not limited to, enrollment waivers available under 958 CMR 4.00: Health Insurance Open Enrollment Waivers;"), .nonoperative, 310151⟩,
  -- (b) An individual is determined newly eligible for a ConnectorCare plan in accordance with 956 CMR 12.04(3);
  ⟨.statement, "", .yes, .no, "(b) An individual is determined newly eligible for a ConnectorCare plan in accordance with 956 CMR 12.04(3);", [], (.fact "(b) An individual is determined newly eligible for a ConnectorCare plan in accordance with 956 CMR 12.04(3);"), .nonoperative, 310152⟩,
  -- (c) The Enrollee's eligibility changes Plan Types in accordance with 956 CMR 12.04(3);
  ⟨.statement, "", .yes, .no, "(c) The Enrollee's eligibility changes Plan Types in accordance with 956 CMR 12.04(3);", [], (.fact "(c) The Enrollee's eligibility changes Plan Types in accordance with 956 CMR 12.04(3);"), .nonoperative, 310153⟩,
  -- (d) The Enrollee's eligibility changes from being eligible for ConnectorCare to being eligible for a Non-group Health Plan with APTC Only;
  ⟨.statement, "", .yes, .no, "(d) The Enrollee's eligibility changes from being eligible for ConnectorCare to being eligible for a Non-group Health Plan with APTC Only;", [], (.fact "(d) The Enrollee's eligibility changes from being eligible for ConnectorCare to being eligible for a Non-group Health Plan with APTC Only;"), .nonoperative, 310154⟩,
  -- (e) The Enrollee has been approved for a hardship waiver in accordance with 956 CMR 12.12;
  ⟨.statement, "", .yes, .no, "(e) The Enrollee has been approved for a hardship waiver in accordance with 956 CMR 12.12;", [], (.fact "(e) The Enrollee has been approved for a hardship waiver in accordance with 956 CMR 12.12;"), .nonoperative, 310155⟩,
  -- or (f) The Enrollee's hardship waiver period has ended.
  ⟨.statement, "", .yes, .no, "or (f) The Enrollee's hardship waiver period has ended.", [], (.fact "or (f) The Enrollee's hardship waiver period has ended."), .nonoperative, 310156⟩,
  -- Enrollees will have 60 days to enroll in a Health Plan from the date of one of the events in 956 CMR 12.10(1)(a) through (f).
  ⟨.procedure, "Enrollees", .yes, .no, "have 60 days to enroll in a Health Plan from the date of one of the events in 956 CMR 12.10(1)(a) through (f)", [], (.fact "have 60 days to enroll in a Health Plan from the date of one of the events in 956 CMR 12.10(1)(a) through (f)"), .review, 310157⟩,
  -- (2) Enrollment in Non-group Health Plans.
  ⟨.statement, "", .yes, .no, "(2) Enrollment in Non-group Health Plans.", [], (.fact "(2) Enrollment in Non-group Health Plans."), .nonoperative, 310158⟩,
  -- Eligible Individuals who may enroll under 956 CMR 12.10(1) will be permitted to choose a Health Plan from among those that are made available to them through the Health Connector, and must choose a Health Plan in order to be enrolled.
  ⟨.permission, "Eligible Individuals", (.fact "who"), .no, "enroll under 956 CMR 12.10(1) will be permitted to choose a Health Plan from among those that are made available to them through the Health Connector, and must choose a Health Plan in order to be enrolled", [], (.fact "enroll under 956 CMR 12.10(1) will be permitted to choose a Health Plan from among those that are made available to them through the Health Connector, and must choose a Health Plan in order to be enrolled"), .review, 310159⟩,
  -- Eligible Individuals who are required to pay a Premium must pay the first month's Premium on or before a due date set by the Connector in order to complete the Enrollment process.
  ⟨.duty, "Eligible Individuals", (.fact "who"), .no, "pay a Premium must pay the first month's Premium on or before a due date set by the Connector in order to complete the Enrollment process", [], (.fact "pay a Premium must pay the first month's Premium on or before a due date set by the Connector in order to complete the Enrollment process"), .review, 310160⟩,
  -- Premiums for a Non-group Health Plan shall be the full cost of such Health Plan, and Premiums for Non-group Health Plans with Financial Assistance shall be the cost of such Health Plans reduced by the amounts of any applicable APTC and Premium Assistance.
  ⟨.construction, "Premiums for a Non-group Health Plan", .yes, .no, "be the full cost of such Health Plan, and Premiums for Non-group Health Plans with Financial Assistance shall be the cost of such Health Plans reduced by the amounts of any applicable APTC and Premium Assistance", [], (.fact "be the full cost of such Health Plan, and Premiums for Non-group Health Plans with Financial Assistance shall be the cost of such Health Plans reduced by the amounts of any applicable APTC and Premium Assistance"), .review, 310161⟩,
  -- (3) Enrollment Effective Date for Non-group Health Plans.
  ⟨.statement, "", .yes, .no, "(3) Enrollment Effective Date for Non-group Health Plans.", [], (.fact "(3) Enrollment Effective Date for Non-group Health Plans."), .nonoperative, 310162⟩,
  -- Eligible Individuals must complete the Enrollment process in order to be covered in a Non-group Health Plan, including paying any required premium by the due date set by the Connector.
  ⟨.duty, "Eligible Individuals", .yes, .no, "complete the Enrollment process in order to be covered in a Non-group Health Plan, including paying any required premium by the due date set by the Connector", [], (.fact "complete the Enrollment process in order to be covered in a Non-group Health Plan, including paying any required premium by the due date set by the Connector"), .draft, 310163⟩,
  -- Coverage will begin on the first day of the month following the completion of Enrollment, including payment of Premium by the due date, except that in the case of the addition of a dependent to an existing enrollment resulting from the birth, adoption or placement for adoption or foster care of the new dependent, the new dependent's effective date may alternately be the date of the birth, adoption or placement for adoption or foster care.
  ⟨.permission, "Coverage will begin on the first day of the month following the completion of Enrollment, including payment of Premium by the due date, adoption or placement for adoption or foster care of the new dependent, the new dependent's effective date", .yes, (.fact "except that in the case of the addition of a dependent to an existing enrollment resulting from the birth"), "alternately be the date of the birth, adoption or placement for adoption or foster care", [], (.fact "alternately be the date of the birth, adoption or placement for adoption or foster care"), .review, 310164⟩,
  -- Eligible Individuals who do not pay any required premium by the due date set by the Connector shall not be enrolled in coverage, unless otherwise permitted to enroll at a future date in accordance with 956 CMR 12.10(4).
  ⟨.ban, "Eligible Individuals", (.fact "who do not pay any required premium by the due date set by the Connector"), (.fact "unless otherwise permitted to enroll at a future date in accordance with 956 CMR 12.10(4)"), "be enrolled in coverage", [], (.fact "be enrolled in coverage"), .review, 310165⟩,
  -- (4) Notification. The Connector will notify an Enrollee in writing of the name and contact information of the Enrollee's Health Plan and enrollment effective date.
  ⟨.procedure, "Notification. The Connector", .yes, .no, "an Enrollee in writing of the name and contact information of the Enrollee's Health Plan and enrollment effective date", [], (.fact "an Enrollee in writing of the name and contact information of the Enrollee's Health Plan and enrollment effective date"), .review, 310166⟩,
  -- (5) Termination of Enrollees. The Connector mayterminate an Enrollee in accordance with any applicable grace periods as set forth in 45 CFR 156.270(d) and (g) and any applicable state law, for the following reasons:
  ⟨.statement, "", .yes, .no, "(5) Termination of Enrollees. The Connector mayterminate an Enrollee in accordance with any applicable grace periods as set forth in 45 CFR 156.270(d) and (g) and any applicable state law, for the following reasons:", [], (.fact "(5) Termination of Enrollees. The Connector mayterminate an Enrollee in accordance with any applicable grace periods as set forth in 45 CFR 156.270(d) and (g) and any applicable state law, for the following reasons:"), .nonoperative, 310167⟩,
  -- (a) For Fraud, including rescissions consistent with 45 CFR 147.128;
  ⟨.statement, "", .yes, .no, "(a) For Fraud, including rescissions consistent with 45 CFR 147.128;", [], (.fact "(a) For Fraud, including rescissions consistent with 45 CFR 147.128;"), .nonoperative, 310168⟩,
  -- (b) For failure to pay Premiums under 956 CMR 12.12;
  ⟨.statement, "", .yes, .no, "(b) For failure to pay Premiums under 956 CMR 12.12;", [], (.fact "(b) For failure to pay Premiums under 956 CMR 12.12;"), .nonoperative, 310169⟩,
  -- or (c) When the Enrollee is no longer eligible for coverage.
  ⟨.statement, "", .yes, .no, "or (c) When the Enrollee is no longer eligible for coverage.", [], (.fact "or (c) When the Enrollee is no longer eligible for coverage."), .nonoperative, 310170⟩,
  -- (6) If the Connector terminates an Enrollee pursuant to 956 CMR 12.10(5), it will provide the enrollee with written notice stating the reason for the action.
  ⟨.procedure, "it", (.fact "If the Connector terminates an Enrollee pursuant to 956 CMR 12.10(5)"), .no, "provide the enrollee with written notice stating the reason for the action", [], (.fact "provide the enrollee with written notice stating the reason for the action"), .review, 310171⟩
]
def art17620p1 : Array Rule := #[
  -- (7) The Connector may recoup any monies paid on behalf of an Enrollee to a Health Carrier for a Health Plan from the Enrollee directly if the enrollee is terminated for Fraud.
  ⟨.permission, "The Connector", (.fact "if the enrollee is terminated for Fraud"), .no, "recoup any monies paid on behalf of an Enrollee to a Health Carrier for a Health Plan from the Enrollee directly", [], (.fact "recoup any monies paid on behalf of an Enrollee to a Health Carrier for a Health Plan from the Enrollee directly"), .draft, 310172⟩,
  -- (8) Voluntary Termination of Coverage.
  ⟨.statement, "", .yes, .no, "(8) Voluntary Termination of Coverage.", [], (.fact "(8) Voluntary Termination of Coverage."), .nonoperative, 310173⟩,
  -- If a Non-group Health Plan Enrollee wishes to voluntarily terminate coverage, it is the Enrollee's responsibility to notify the Connector of such.
  ⟨.statement, "", .yes, .no, "If a Non-group Health Plan Enrollee wishes to voluntarily terminate coverage, it is the Enrollee's responsibility to notify the Connector of such.", [], (.fact "If a Non-group Health Plan Enrollee wishes to voluntarily terminate coverage, it is the Enrollee's responsibility to notify the Connector of such."), .nonoperative, 310174⟩,
  -- The Connector shall establish a date during a month by which an Enrollee must request termination in order for the termination to be effective at the end of the month in which it is requested.
  ⟨.duty, "The Connector", .yes, .no, "establish a date during a month by which an Enrollee must request termination in order for the termination to be effective at the end of the month in which it is requested", [], (.fact "establish a date during a month by which an Enrollee must request termination in order for the termination to be effective at the end of the month in which it is requested"), .review, 310175⟩,
  -- A termination request made after such a date shall be effective at the end of the month following the month in which it was requested, unless coverage is terminated earlier for another reason unrelated to the request to voluntarily terminate.
  ⟨.construction, "A termination request made after such a date", .yes, (.fact "unless coverage is terminated earlier for another reason unrelated to the request to voluntarily terminate"), "be effective at the end of the month following the month in which it was requested", [], (.fact "be effective at the end of the month following the month in which it was requested"), .review, 310176⟩,
  -- Any Enrollee who requests termination of coverage shall be responsible for any Premium owed for all coverage months.
  ⟨.duty, "Any Enrollee", (.fact "who requests termination of coverage"), .no, "be responsible for any Premium owed for all coverage months", [], (.fact "be responsible for any Premium owed for all coverage months"), .review, 310177⟩
]
def art17620 : Article := ⟨17620,"956 CMR 12.10",(art17620p0 ++ art17620p1)⟩

-- 956 CMR 12.11 https://www.mass.gov/regulations/956-CMR-1200-eligibility-enrollment-and-hearing-process-for-connector-programs
def art17621p0 : Array Rule := #[
  -- Small-group Health Plans (1) Enrollment in Small-group Health Plans.
  ⟨.statement, "", .yes, .no, "Small-group Health Plans (1) Enrollment in Small-group Health Plans.", [], (.fact "Small-group Health Plans (1) Enrollment in Small-group Health Plans."), .nonoperative, 310178⟩,
  -- Following a determination of eligibility, Eligible Small Employers will be instructed to select a Small Group Health Plan for their Employees, and Employees must enroll in the plan or waive participation.
  ⟨.duty, "Following a determination of eligibility, Eligible Small Employers will be instructed to select a Small Group Health Plan for their Employees, and Employees", .yes, .no, "enroll in the plan or waive participation", [], (.fact "enroll in the plan or waive participation"), .review, 310179⟩,
  -- Eligible Small Employers will be permitted to choose a Health Plan from among those that the Health Connector makes available to the Small Employer.
  ⟨.procedure, "Eligible Small Employers", .yes, .no, "be permitted to choose a Health Plan from among those that the Health Connector makes available to the Small Employer", [], (.fact "be permitted to choose a Health Plan from among those that the Health Connector makes available to the Small Employer"), .review, 310180⟩,
  -- Eligible Employers may allow Employees to choose among more than one Small Group Health Plan in a manner specified by the Health Connector in accordance with 45 CFR 155.706(b).
  ⟨.permission, "Eligible Employers", .yes, .no, "allow Employees to choose among more than one Small Group Health Plan in a manner specified by the Health Connector in accordance with 45 CFR 155.706(b)", [], (.fact "allow Employees to choose among more than one Small Group Health Plan in a manner specified by the Health Connector in accordance with 45 CFR 155.706(b)"), .review, 310181⟩,
  -- Employees may select a Small Group Health Plan once the Eligible Small Employer completes the employer portion of the application, and must complete plan selection by the deadline determined by the Health Connector.
  ⟨.permission, "Employees", .yes, .no, "select a Small Group Health Plan once the Eligible Small Employer completes the employer portion of the application, and must complete plan selection by the deadline determined by the Health Connector", [], (.fact "select a Small Group Health Plan once the Eligible Small Employer completes the employer portion of the application, and must complete plan selection by the deadline determined by the Health Connector"), .review, 310182⟩,
  -- Eligible Small Employers must satisfy all applicable Connector contribution and participation requirements and must pay the first month's Premium on or before a due date set by the Connector in order to complete the Enrollment process.
  ⟨.duty, "Eligible Small Employers", .yes, .no, "satisfy all applicable Connector contribution and participation requirements and must pay the first month's Premium on or before a due date set by the Connector in order to complete the Enrollment process", [], (.both (.fact "satisfy all applicable Connector contribution and participation requirements") (.fact "pay the first month's Premium on or before a due date set by the Connector in order to complete the Enrollment process")), .review, 310183⟩,
  -- Premiums paid by Small Employers must be the total Premium owed for all of the Small Employer's participating Employees.
  ⟨.construction, "Premiums paid by Small Employers", .yes, .no, "be the total Premium owed for all of the Small Employer's participating Employees", [], (.fact "be the total Premium owed for all of the Small Employer's participating Employees"), .review, 310184⟩,
  -- (2) Enrollment Effective Date for Small-group Health Plans.
  ⟨.statement, "", .yes, .no, "(2) Enrollment Effective Date for Small-group Health Plans.", [], (.fact "(2) Enrollment Effective Date for Small-group Health Plans."), .nonoperative, 310185⟩,
  -- Small Employers and Employees must complete the Enrollment process in order to be covered in a Small Group Health Plan, including paying all Premium owed by the due date set by the Connector.
  ⟨.duty, "Small Employers and Employees", .yes, .no, "complete the Enrollment process in order to be covered in a Small Group Health Plan, including paying all Premium owed by the due date set by the Connector", [], (.fact "complete the Enrollment process in order to be covered in a Small Group Health Plan, including paying all Premium owed by the due date set by the Connector"), .draft, 310186⟩,
  -- Coverage will begin on the first day of the month following the completion of Enrollment, except that in the case of a new enrollment resulting from birth, adoption or placement for adoption or foster care of a child, the new dependent's effective date may be the date of the birth, adoption or placement for adoption or foster care or the first day of the month following the event, at the election of the employee.
  ⟨.permission, "Coverage will begin on the first day of the month following the completion of Enrollment, adoption or placement for adoption or foster care of a child, the new dependent's effective date", .yes, (.fact "except that in the case of a new enrollment resulting from birth"), "be the date of the birth, adoption or placement for adoption or foster care or the first day of the month following the event, at the election of the employee", [], (.fact "be the date of the birth, adoption or placement for adoption or foster care or the first day of the month following the event, at the election of the employee"), .review, 310187⟩,
  -- (3) Annual Open Enrollment for Eligible Small Employers.
  ⟨.statement, "", .yes, .no, "(3) Annual Open Enrollment for Eligible Small Employers.", [], (.fact "(3) Annual Open Enrollment for Eligible Small Employers."), .nonoperative, 310188⟩,
  -- Eligible Small Employers may apply for coverage in a Small Group Health Plan at any time during the year.
  ⟨.permission, "Eligible Small Employers", .yes, .no, "apply for coverage in a Small Group Health Plan at any time during the year", [], (.fact "apply for coverage in a Small Group Health Plan at any time during the year"), .draft, 310189⟩,
  -- From November 15th through December 15th of a given year, Small Employers that would be eligible to participate but for the inability to satisfy any minimum contribution and minimum participation requirements set forth in Connector policy will be considered as eligible without having to satisfy such requirements.
  ⟨.procedure, "From November 15th through December 15th of a given year, Small Employers", (.fact "that would be eligible to participate but for the inability to satisfy any minimum contribution and minimum participation requirements set forth in Connector policy"), .no, "be considered as eligible without having to satisfy such requirements", [], (.fact "be considered as eligible without having to satisfy such requirements"), .review, 310190⟩,
  -- (4) Open Enrollment and Special Enrollment Periods for Employees.
  ⟨.statement, "", .yes, .no, "(4) Open Enrollment and Special Enrollment Periods for Employees.", [], (.fact "(4) Open Enrollment and Special Enrollment Periods for Employees."), .nonoperative, 310191⟩,
  -- Employees may enroll during an annual enrollment period set by the Small Employer or at the time of hiring or qualification for health benefits under the Employer's rules.
  ⟨.permission, "Employees", .yes, .no, "enroll during an annual enrollment period set by the Small Employer or at the time of hiring or qualification for health benefits under the Employer's rules", [], (.fact "enroll during an annual enrollment period set by the Small Employer or at the time of hiring or qualification for health benefits under the Employer's rules"), .review, 310192⟩,
  -- Employees who waived coverage shall be able to enroll in a Small Group Health Plan, and enrolled Employees shall be able to transfer from one Small Group Health Plan to a different Small Group Health Plan, or terminate their Small Group Health Plan, during a special enrollment period established by the Connector if the Enrollee experiences a triggering event, and acts within applicable time frames, as set forth in 45 CFR 155.726(j).
  ⟨.duty, "Employees", (.both (.fact "if the Enrollee experiences a triggering event, and acts within applicable time frames, as set forth in 45 CFR 155.726(j)") (.fact "who waived coverage")), .no, "be able to enroll in a Small Group Health Plan, and enrolled Employees shall be able to transfer from one Small Group Health Plan to a different Small Group Health Plan, or terminate their Small Group Health Plan, during a special enrollment period established by the Connector", [], (.fact "be able to enroll in a Small Group Health Plan, and enrolled Employees shall be able to transfer from one Small Group Health Plan to a different Small Group Health Plan, or terminate their Small Group Health Plan, during a special enrollment period established by the Connector"), .review, 310193⟩,
  -- (5) Termination of Enrollees. The Connector may terminate a Small Employer or Employee from a Small Group Health Plan for the following reasons:
  ⟨.permission, "Termination of Enrollees. The Connector", .yes, .no, "terminate a Small Employer or Employee from a Small Group Health Plan for the following reasons", [], (.fact "terminate a Small Employer or Employee from a Small Group Health Plan for the following reasons"), .review, 310194⟩,
  -- (a) For Fraud, including rescissions consistent with 45 CFR 147.128;
  ⟨.statement, "", .yes, .no, "(a) For Fraud, including rescissions consistent with 45 CFR 147.128;", [], (.fact "(a) For Fraud, including rescissions consistent with 45 CFR 147.128;"), .nonoperative, 310195⟩,
  -- (b) For failure of the Small Employer to pay Premium under 956 CMR 12.12;
  ⟨.statement, "", .yes, .no, "(b) For failure of the Small Employer to pay Premium under 956 CMR 12.12;", [], (.fact "(b) For failure of the Small Employer to pay Premium under 956 CMR 12.12;"), .nonoperative, 310196⟩,
  -- or (c) When the Small Employer is no longer eligible for coverage.
  ⟨.statement, "", .yes, .no, "or (c) When the Small Employer is no longer eligible for coverage.", [], (.fact "or (c) When the Small Employer is no longer eligible for coverage."), .nonoperative, 310197⟩,
  -- (6) If the Connector terminates a Small Employer or an Enrollee pursuant to 956 CMR 12.11(5), it will provide the Small Employer or Enrollee with written notice stating the reason for the action.
  ⟨.procedure, "it", (.fact "If the Connector terminates a Small Employer or an Enrollee pursuant to 956 CMR 12.11(5)"), .no, "provide the Small Employer or Enrollee with written notice stating the reason for the action", [], (.fact "provide the Small Employer or Enrollee with written notice stating the reason for the action"), .review, 310198⟩,
  -- (7) Voluntary Termination of Coverage.
  ⟨.statement, "", .yes, .no, "(7) Voluntary Termination of Coverage.", [], (.fact "(7) Voluntary Termination of Coverage."), .nonoperative, 310199⟩,
  -- If a Small Employer wishes to voluntarily terminate coverage, it is the Small Employer's responsibility to notify the Connector of such.
  ⟨.statement, "", .yes, .no, "If a Small Employer wishes to voluntarily terminate coverage, it is the Small Employer's responsibility to notify the Connector of such.", [], (.fact "If a Small Employer wishes to voluntarily terminate coverage, it is the Small Employer's responsibility to notify the Connector of such."), .nonoperative, 310200⟩,
  -- The Connector shall establish a date during a month by which a Small Employer must request termination in order for the termination to be effective at the end of the month in which it is requested.
  ⟨.duty, "The Connector", .yes, .no, "establish a date during a month by which a Small Employer must request termination in order for the termination to be effective at the end of the month in which it is requested", [], (.fact "establish a date during a month by which a Small Employer must request termination in order for the termination to be effective at the end of the month in which it is requested"), .review, 310201⟩
]
def art17621p1 : Array Rule := #[
  -- A termination request made after such a date shall be effective at the end of the month following the month in which it was requested, unless coverage is terminated earlier for another reason unrelated to the request to voluntarily terminate.
  ⟨.construction, "A termination request made after such a date", .yes, (.fact "unless coverage is terminated earlier for another reason unrelated to the request to voluntarily terminate"), "be effective at the end of the month following the month in which it was requested", [], (.fact "be effective at the end of the month following the month in which it was requested"), .review, 310202⟩,
  -- Any Small Employer who requests termination of coverage shall be responsible for any premium owed for all coverage months.
  ⟨.duty, "Any Small Employer", (.fact "who requests termination of coverage"), .no, "be responsible for any premium owed for all coverage months", [], (.fact "be responsible for any premium owed for all coverage months"), .review, 310203⟩,
  -- As stated in 956 CMR 12.11(4) an Employee or dependent Enrollee may only terminate coverage during a special enrollment period.
  ⟨.permission, "As stated in 956 CMR 12.11(4) an Employee or dependent Enrollee", .yes, .no, "only terminate coverage during a special enrollment period", [], (.fact "only terminate coverage during a special enrollment period"), .review, 310204⟩
]
def art17621 : Article := ⟨17621,"956 CMR 12.11",(art17621p0 ++ art17621p1)⟩

-- 956 CMR 12.12 https://www.mass.gov/regulations/956-CMR-1200-eligibility-enrollment-and-hearing-process-for-connector-programs
def art17622p0 : Array Rule := #[
  -- (1) Enrollee and Small Employer Premiums.
  ⟨.statement, "", .yes, .no, "(1) Enrollee and Small Employer Premiums.", [], (.fact "(1) Enrollee and Small Employer Premiums."), .nonoperative, 310205⟩,
  -- Enrollees who are assessed a Premium and Small Employers are responsible for monthly payments that must be paid on or before a due date set by the Connector.
  ⟨.duty, "Enrollees", (.fact "who are assessed a Premium and Small Employers are responsible for monthly payments that"), .no, "be paid on or before a due date set by the Connector", [], (.fact "be paid on or before a due date set by the Connector"), .review, 310206⟩,
  -- The Connector will establish and maintain multiple convenient payment methods for Enrollees and Small Employers.
  ⟨.procedure, "The Connector", .yes, .no, "establish and maintain multiple convenient payment methods for Enrollees and Small Employers", [], (.fact "establish and maintain multiple convenient payment methods for Enrollees and Small Employers"), .review, 310207⟩,
  -- The Connector will transmit Premium payments received from Enrollees or Small Employers to the Health Plans in which they are enrolled.
  ⟨.procedure, "The Connector", .yes, .no, "transmit Premium payments received from Enrollees or Small Employers to the Health Plans in which they are enrolled", [], (.fact "transmit Premium payments received from Enrollees or Small Employers to the Health Plans in which they are enrolled"), .review, 310208⟩,
  -- (2) Delinquent Enrollee Premiums for Non-group Health Plans without Financial Assistance.
  ⟨.statement, "", .yes, .no, "(2) Delinquent Enrollee Premiums for Non-group Health Plans without Financial Assistance.", [], (.fact "(2) Delinquent Enrollee Premiums for Non-group Health Plans without Financial Assistance."), .nonoperative, 310209⟩,
  -- An Enrollee in a Non-group Health Plan without Financial Assistance who fails to pay a monthly Enrollee Premium in full by the payment due date will be considered delinquent and will be notified when the account is past due.
  ⟨.procedure, "An Enrollee in a Non-group Health Plan without Financial Assistance", (.both (.fact "when the account is past due") (.fact "who fails to pay a monthly Enrollee Premium in full by the payment due date")), .no, "be considered delinquent and will be notified", [], (.fact "be considered delinquent and will be notified"), .review, 310210⟩,
  -- This notice of delinquency will inform the Enrollee that, if payment of all outstanding Premium is not received in full on or before the payment due date indicated in the notice, then the coverage will be terminated retroactively to the last day of the last month for which the Enrollee has paid for coverage in full.
  ⟨.procedure, "This notice of delinquency", (.fact "if payment of all outstanding Premium is not received in full on or before the payment due date indicated in the notice, then the coverage will be terminated retroactively to the last day of the last month for which the Enrollee has paid for coverage in full"), .no, "inform the Enrollee that", [], (.fact "inform the Enrollee that"), .review, 310211⟩,
  -- (3) Termination from a Non-group Health Plans without Financial Assistance for Failure to Pay Enrollee Premiums.
  ⟨.statement, "", .yes, .no, "(3) Termination from a Non-group Health Plans without Financial Assistance for Failure to Pay Enrollee Premiums.", [], (.fact "(3) Termination from a Non-group Health Plans without Financial Assistance for Failure to Pay Enrollee Premiums."), .nonoperative, 310212⟩,
  -- If a delinquent Enrollee in a Non-group Health Plan has not paid outstanding Premiums in full by the due date indicated in the notice of delinquency, then the coverage is terminated retroactively to the last day of the last month for which the Enrollee has paid for coverage in full.
  ⟨.statement, "", .yes, .no, "If a delinquent Enrollee in a Non-group Health Plan has not paid outstanding Premiums in full by the due date indicated in the notice of delinquency, then the coverage is terminated retroactively to the last day of the last month for which the Enrollee has paid for coverage in full.", [], (.fact "If a delinquent Enrollee in a Non-group Health Plan has not paid outstanding Premiums in full by the due date indicated in the notice of delinquency, then the coverage is terminated retroactively to the last day of the last month for which the Enrollee has paid for coverage in full."), .nonoperative, 310213⟩,
  -- The Connector shall notify the Enrollee of the termination.
  ⟨.duty, "The Connector", .yes, .no, "notify the Enrollee of the termination", [], (.fact "notify the Enrollee of the termination"), .draft, 310214⟩,
  -- (4) Delinquent Enrollee Premiums for Non-group Health Plans with Financial Assistance.
  ⟨.statement, "", .yes, .no, "(4) Delinquent Enrollee Premiums for Non-group Health Plans with Financial Assistance.", [], (.fact "(4) Delinquent Enrollee Premiums for Non-group Health Plans with Financial Assistance."), .nonoperative, 310215⟩,
  -- An Enrollee in a Health Plan with APTC Only or in ConnectorCare who fails to pay a monthly Premium in full by the payment due date will be considered delinquent and will be notified when the account is past due.
  ⟨.procedure, "An Enrollee in a Health Plan with APTC Only or in ConnectorCare", (.both (.fact "when the account is past due") (.fact "who fails to pay a monthly Premium in full by the payment due date")), .no, "be considered delinquent and will be notified", [], (.fact "be considered delinquent and will be notified"), .review, 310216⟩,
  -- If an Enrollee's account is delinquent for two consecutive months, the Enrollee will be notified by a notice of delinquency which will inform the Enrollee that, if payment of all outstanding Premium is not received in full on or before the payment due date indicated in the notice, then the coverage will be terminated retroactively to the last day of the first coverage month in which the Enrollee was delinquent.
  ⟨.procedure, "the Enrollee", (.both (.fact "If an Enrollee's account is delinquent for two consecutive months") (.fact "if payment of all outstanding Premium is not received in full on or before the payment due date indicated in the notice, then the coverage will be terminated retroactively to the last day of the first coverage month in which the Enrollee was delinquent")), .no, "be notified by a notice of delinquency which will inform the Enrollee that", [], (.fact "be notified by a notice of delinquency which will inform the Enrollee that"), .review, 310217⟩,
  -- (5) Termination from a Non-group Health Plan with Financial Assistance for Failure to Pay Enrollee Premiums.
  ⟨.statement, "", .yes, .no, "(5) Termination from a Non-group Health Plan with Financial Assistance for Failure to Pay Enrollee Premiums.", [], (.fact "(5) Termination from a Non-group Health Plan with Financial Assistance for Failure to Pay Enrollee Premiums."), .nonoperative, 310218⟩,
  -- If an Enrollee who is delinquent fails to pay all Premiums owed in full by the due date after receiving the second notice described in 956 CMR 12.12(4), then the coverage is terminated retroactively to the last day of the first coverage month in which the Enrollee was delinquent.
  ⟨.statement, "", .yes, .no, "If an Enrollee who is delinquent fails to pay all Premiums owed in full by the due date after receiving the second notice described in 956 CMR 12.12(4), then the coverage is terminated retroactively to the last day of the first coverage month in which the Enrollee was delinquent.", [], (.fact "If an Enrollee who is delinquent fails to pay all Premiums owed in full by the due date after receiving the second notice described in 956 CMR 12.12(4), then the coverage is terminated retroactively to the last day of the first coverage month in which the Enrollee was delinquent."), .nonoperative, 310219⟩,
  -- The Enrollee will be notified of the termination with a notice of termination.
  ⟨.procedure, "The Enrollee", .yes, .no, "be notified of the termination with a notice of termination", [], (.fact "be notified of the termination with a notice of termination"), .review, 310220⟩,
  -- (6) Reinstating Coverage in a Non-Group Health Plan Following Termination for Failure to Pay Premiums.
  ⟨.statement, "", .yes, .no, "(6) Reinstating Coverage in a Non-Group Health Plan Following Termination for Failure to Pay Premiums.", [], (.fact "(6) Reinstating Coverage in a Non-Group Health Plan Following Termination for Failure to Pay Premiums."), .nonoperative, 310221⟩,
  -- An Enrollee in a Non-Group Health Plan who was terminated for non-payment of Premium and who makes a timely request to reinstate coverage may do so, provided that all outstanding Premiums for such terminated Enrollee have been paid in full, as well as the next month’s Premium, by the deadline determined by the Connector.
  ⟨.permission, "An Enrollee in a Non-Group Health Plan", (.both (.fact "provided that all outstanding Premiums for such terminated Enrollee have been paid in full, as well as the next month’s Premium, by the deadline determined by the Connector") (.fact "who was terminated for non-payment of Premium and who makes a timely request to reinstate coverage")), .no, "do so", [], (.fact "do so"), .review, 310222⟩,
  -- (7) Waiver or Reduction of Premium for Extreme Financial Hardship.
  ⟨.statement, "", .yes, .no, "(7) Waiver or Reduction of Premium for Extreme Financial Hardship.", [], (.fact "(7) Waiver or Reduction of Premium for Extreme Financial Hardship."), .nonoperative, 310223⟩,
  -- (a) Extreme financial hardship means that the individual has shown to the satisfaction of the Connector that the individual: 1.
  ⟨.definition, "Extreme financial hardship", .yes, .no, "that the individual has shown to the satisfaction of the Connector that the individual: 1", [], (.fact "that the individual has shown to the satisfaction of the Connector that the individual: 1"), .draft, 310224⟩,
  -- Is homeless, or is more than 30 days in arrears in rent or mortgage payments, or has received an eviction or foreclosure notice within the last 60 days;
  ⟨.statement, "", .yes, .no, "Is homeless, or is more than 30 days in arrears in rent or mortgage payments, or has received an eviction or foreclosure notice within the last 60 days;", [⟨"more than 30 days",.gt,30,1,"day"⟩], (.fact "Is homeless, or is more than 30 days in arrears in rent or mortgage payments, or has received an eviction or foreclosure notice within the last 60 days;"), .nonoperative, 310225⟩,
  -- or 2. Has a shut-off notice, or has been shut off, or has a refusal to deliver essential utilities within the 60 days prior to application (gas, electric, oil, water, or sole telephone);
  ⟨.statement, "", .yes, .no, "or 2. Has a shut-off notice, or has been shut off, or has a refusal to deliver essential utilities within the 60 days prior to application (gas, electric, oil, water, or sole telephone);", [], (.fact "or 2. Has a shut-off notice, or has been shut off, or has a refusal to deliver essential utilities within the 60 days prior to application (gas, electric, oil, water, or sole telephone);"), .nonoperative, 310226⟩,
  -- or 3. Has incurred a significant, unexpected increase in essential expenses within the last six months resulting directly from the consequences of: a.
  ⟨.statement, "", .yes, .no, "or 3. Has incurred a significant, unexpected increase in essential expenses within the last six months resulting directly from the consequences of: a.", [], (.fact "or 3. Has incurred a significant, unexpected increase in essential expenses within the last six months resulting directly from the consequences of: a."), .nonoperative, 310227⟩,
  -- Domestic violence; b. The death of a spouse, family member, or partner with primary responsibility for child care;
  ⟨.statement, "", .yes, .no, "Domestic violence; b. The death of a spouse, family member, or partner with primary responsibility for child care;", [], (.fact "Domestic violence; b. The death of a spouse, family member, or partner with primary responsibility for child care;"), .nonoperative, 310228⟩
]
def art17622p1 : Array Rule := #[
  -- c. The sudden need to provide full-time care for self, for an aging parent or for another family member, including a major, extended illness of a child that requires a working parent to hire a full-time caretaker for the child;
  ⟨.statement, "", .yes, .no, "c. The sudden need to provide full-time care for self, for an aging parent or for another family member, including a major, extended illness of a child that requires a working parent to hire a full-time caretaker for the child;", [], (.fact "c. The sudden need to provide full-time care for self, for an aging parent or for another family member, including a major, extended illness of a child that requires a working parent to hire a full-time caretaker for the child;"), .nonoperative, 310229⟩,
  -- or d. A fire, flood, natural disaster, or other unexpected natural or human-caused event causing substantial household or personal damage for the individual;
  ⟨.statement, "", .yes, .no, "or d. A fire, flood, natural disaster, or other unexpected natural or human-caused event causing substantial household or personal damage for the individual;", [], (.fact "or d. A fire, flood, natural disaster, or other unexpected natural or human-caused event causing substantial household or personal damage for the individual;"), .nonoperative, 310230⟩,
  -- or 4. Has filed for bankruptcy within the last 12 months as long as the debts have not yet been discharged.
  ⟨.statement, "", .yes, .no, "or 4. Has filed for bankruptcy within the last 12 months as long as the debts have not yet been discharged.", [], (.fact "or 4. Has filed for bankruptcy within the last 12 months as long as the debts have not yet been discharged."), .nonoperative, 310231⟩,
  -- (b) If the Connector determines that the requirement to pay a Premium or arrears would result in extreme financial hardship for an individual, the Connector may waive payment of such Premium or arrears;
  ⟨.permission, "the Connector", (.fact "If the Connector determines that the requirement to pay a Premium or arrears would result in extreme financial hardship for an individual"), .no, "waive payment of such Premium or arrears", [], (.fact "waive payment of such Premium or arrears"), .review, 310232⟩,
  -- or reduce the amount of such Premium or arrears assessed to the individual.
  ⟨.statement, "", .yes, .no, "or reduce the amount of such Premium or arrears assessed to the individual.", [], (.fact "or reduce the amount of such Premium or arrears assessed to the individual."), .nonoperative, 310233⟩,
  -- The Connector will assume payment to the Health Carrier of the amount of the individual's Premium that is waived or reduced during the waiver period.
  ⟨.procedure, "The Connector", .yes, .no, "assume payment to the Health Carrier of the amount of the individual's Premium that is waived or reduced during the waiver period", [], (.fact "assume payment to the Health Carrier of the amount of the individual's Premium that is waived or reduced during the waiver period"), .review, 310234⟩,
  -- The Connector will waive or reduce only the portion of Premium that equals the minimum Premium for the individual's ConnectorCare Plan Type.
  ⟨.procedure, "The Connector", .yes, .no, "waive or reduce only the portion of Premium that equals the minimum Premium for the individual's ConnectorCare Plan Type", [], (.fact "waive or reduce only the portion of Premium that equals the minimum Premium for the individual's ConnectorCare Plan Type"), .review, 310235⟩,
  -- (c) An Applicant who has been found eligible for ConnectorCare may request a premium waiver prior to enrollment, although the filing of such request does not entitle such Applicant to enroll at a reduced Premium or without paying the Premium while the request is pending.
  ⟨.permission, "An Applicant", (.fact "who has been found eligible for ConnectorCare"), .no, "request a premium waiver prior to enrollment, although the filing of such request does not entitle such Applicant to enroll at a reduced Premium or without paying the Premium while the request is pending", [], (.fact "request a premium waiver prior to enrollment, although the filing of such request does not entitle such Applicant to enroll at a reduced Premium or without paying the Premium while the request is pending"), .review, 310236⟩,
  -- Further, where any Applicant is approved for a reduced Premium, but must continue to pay a portion of Premium because the Applicant was not approved for a full waiver of Premium, the Applicant has not chosen to enroll in the lowest-cost ConnectorCare Plan, or the Applicant has not chosen to apply all APTC toward the Applicant's ConnectorCare Plan, such Applicant shall not be enrolled, unless the Applicant pays the remaining portion of Premium by the deadline established by the Connector.
  ⟨.duty, "Further, but", (.fact "where any Applicant is approved for a reduced Premium"), (.fact "unless the Applicant pays the remaining portion of Premium by the deadline established by the Connector"), "continue to pay a portion of Premium because the Applicant was not approved for a full waiver of Premium, the Applicant has not chosen to enroll in the lowest-cost ConnectorCare Plan, or the Applicant has not chosen to apply all APTC toward the Applicant's ConnectorCare Plan, such Applicant shall not be enrolled", [], (.fact "continue to pay a portion of Premium because the Applicant was not approved for a full waiver of Premium, the Applicant has not chosen to enroll in the lowest-cost ConnectorCare Plan, or the Applicant has not chosen to apply all APTC toward the Applicant's ConnectorCare Plan, such Applicant shall not be enrolled"), .review, 310237⟩,
  -- (d) Waivers or reduction of premium may be authorized for up to 12 months.
  ⟨.permission, "Waivers or reduction of premium", .yes, .no, "be authorized for up to 12 months", [], (.fact "be authorized for up to 12 months"), .review, 310238⟩,
  -- Waivers or reduction of premium may be retroactive, including where an Enrollee has become delinquent in accordance with 956 CMR 12.12(4) and is seeking to reduce Premium for the period of delinquency, or where an Enrollee has been terminated in accordance with 956 CMR 12.12(5), is seeking to reinstate coverage in accordance with 956 CMR 12.12(6), and is seeking to reduce Premium for the period of reinstated coverage.
  ⟨.permission, "Waivers or reduction of premium", (.either (.fact "where an Enrollee has become delinquent in accordance with 956 CMR 12.12(4) and is seeking to reduce Premium for the period of delinquency,") (.fact "where an Enrollee has been terminated in accordance with 956 CMR 12.12(5), is seeking to reinstate coverage in accordance with 956 CMR 12.12(6), and is seeking to reduce Premium for the period of reinstated coverage")), .no, "be retroactive, including", [], (.fact "be retroactive, including"), .review, 310239⟩,
  -- An individual who is granted a waiver or reduction will be allowed to enroll in a Health Plan, as made available to that individual through the Health Connector.
  ⟨.procedure, "An individual", (.fact "who is granted a waiver or reduction"), .no, "be allowed to enroll in a Health Plan, as made available to that individual through the Health Connector", [], (.fact "be allowed to enroll in a Health Plan, as made available to that individual through the Health Connector"), .review, 310240⟩,
  -- At the end of the waiver or reduction period, the individual may submit another request if the extreme financial hardship persists.
  ⟨.permission, "At the end of the waiver or reduction period, the individual", (.fact "if the extreme financial hardship persists"), .no, "submit another request", [], (.fact "submit another request"), .draft, 310241⟩,
  -- (e) Enrollees who have been approved for a waiver or reduction of premium or whose waiver or reduction period has ended may transfer to a different Health Plan within 60 days.
  ⟨.permission, "Enrollees", (.fact "who have been approved for a waiver or reduction of premium or whose waiver or reduction period has ended"), .no, "transfer to a different Health Plan within 60 days", [⟨"within 60 days",.le,60,1,"day"⟩], (.fact "transfer to a different Health Plan within 60 days"), .review, 310242⟩,
  -- (f) Premiums for Non-group Health Plans with APTC only or Non-group Health Plans without Financial Assistance shall not be eligible for a waiver or reduction of Premium for extreme financial hardship.
  ⟨.ban, "Premiums for Non-group Health Plans with APTC only or Non-group Health Plans without Financial Assistance", .yes, .no, "be eligible for a waiver or reduction of Premium for extreme financial hardship", [], (.fact "be eligible for a waiver or reduction of Premium for extreme financial hardship"), .review, 310243⟩,
  -- (8) Change in Premium for Non-group Health Plans.
  ⟨.statement, "", .yes, .no, "(8) Change in Premium for Non-group Health Plans.", [], (.fact "(8) Change in Premium for Non-group Health Plans."), .nonoperative, 310244⟩,
  -- (a) Premiums for individuals enrolled in Non-group Health Plans may change based on changes in Household composition, eligibility, or Enrollee address, and such Premium changes will follow the eligibility effective date provisions found at 956 CMR 12.08.
  ⟨.permission, "Premiums for individuals enrolled in Non-group Health Plans", .yes, .no, "change based on changes in Household composition, eligibility, or Enrollee address, and such Premium changes will follow the eligibility effective date provisions found at 956 CMR 12.08", [], (.fact "change based on changes in Household composition, eligibility, or Enrollee address, and such Premium changes will follow the eligibility effective date provisions found at 956 CMR 12.08"), .review, 310245⟩,
  -- (b) Premiums for individuals enrolled in Non-group Health Plans may change from year to year.
  ⟨.permission, "Premiums for individuals enrolled in Non-group Health Plans", .yes, .no, "change from year to year", [], (.fact "change from year to year"), .draft, 310246⟩,
  -- (9) Minimum Monthly ConnectorCare Premium Schedule.
  ⟨.statement, "", .yes, .no, "(9) Minimum Monthly ConnectorCare Premium Schedule.", [], (.fact "(9) Minimum Monthly ConnectorCare Premium Schedule."), .nonoperative, 310247⟩,
  -- The Board shall determine annually the minimum monthly Premium for each Plan Type.
  ⟨.duty, "The Board", .yes, .no, "determine annually the minimum monthly Premium for each Plan Type", [], (.fact "determine annually the minimum monthly Premium for each Plan Type"), .draft, 310248⟩,
  -- The Premiums shall be set forth in a schedule that will be published annually.
  ⟨.duty, "The Premiums", .yes, .no, "be set forth in a schedule that will be published annually", [], (.fact "be set forth in a schedule that will be published annually"), .review, 310249⟩,
  -- (10) Monthly ConnectorCare Premium Assistance Payments.
  ⟨.statement, "", .yes, .no, "(10) Monthly ConnectorCare Premium Assistance Payments.", [], (.fact "(10) Monthly ConnectorCare Premium Assistance Payments."), .nonoperative, 310250⟩,
  -- The Connector will make Premium Assistance payments to Health Carriers for Health Plans on behalf of ConnectorCare Enrollees monthly, using funds appropriated bythe Commonwealth for the purpose, or otherwise made available to the Connector.
  ⟨.procedure, "The Connector", .yes, .no, "make Premium Assistance payments to Health Carriers for Health Plans on behalf of ConnectorCare Enrollees monthly, using funds appropriated bythe Commonwealth for the purpose, or otherwise made available to the Connector", [], (.fact "make Premium Assistance payments to Health Carriers for Health Plans on behalf of ConnectorCare Enrollees monthly, using funds appropriated bythe Commonwealth for the purpose, or otherwise made available to the Connector"), .review, 310251⟩,
  -- (11) Delinquent Small Employer Premiums for Small Group Health Plans.
  ⟨.statement, "", .yes, .no, "(11) Delinquent Small Employer Premiums for Small Group Health Plans.", [], (.fact "(11) Delinquent Small Employer Premiums for Small Group Health Plans."), .nonoperative, 310252⟩
]
def art17622p2 : Array Rule := #[
  -- A Small Employer that fails to pay its monthly Premiums in full by the payment due date will be considered delinquent and will be notified when its account is past due.
  ⟨.procedure, "A Small Employer", (.both (.fact "when its account is past due") (.fact "that fails to pay its monthly Premiums in full by the payment due date")), .no, "be considered delinquent and will be notified", [], (.fact "be considered delinquent and will be notified"), .review, 310253⟩,
  -- This notice of delinquency will inform the Small Employer that, if payment of all outstanding monthly Premium is not received in full on or before the payment due date indicated in the notice, then the coverage will be terminated retroactively to the last day of the last month for which the Small Employer has paid for coverage in full.
  ⟨.procedure, "This notice of delinquency", (.fact "if payment of all outstanding monthly Premium is not received in full on or before the payment due date indicated in the notice, then the coverage will be terminated retroactively to the last day of the last month for which the Small Employer has paid for coverage in full"), .no, "inform the Small Employer that", [], (.fact "inform the Small Employer that"), .review, 310254⟩,
  -- (12) Termination from a Small Group Health Plan for Failure to Pay Premiums.
  ⟨.statement, "", .yes, .no, "(12) Termination from a Small Group Health Plan for Failure to Pay Premiums.", [], (.fact "(12) Termination from a Small Group Health Plan for Failure to Pay Premiums."), .nonoperative, 310255⟩,
  -- If a delinquent Small Employer has not paid its outstanding Premiums in full by the due date indicated in the notice of delinquency, then the coverage is terminated retroactively to the last day of the last month for which the Small Employer has paid for coverage in full.
  ⟨.statement, "", .yes, .no, "If a delinquent Small Employer has not paid its outstanding Premiums in full by the due date indicated in the notice of delinquency, then the coverage is terminated retroactively to the last day of the last month for which the Small Employer has paid for coverage in full.", [], (.fact "If a delinquent Small Employer has not paid its outstanding Premiums in full by the due date indicated in the notice of delinquency, then the coverage is terminated retroactively to the last day of the last month for which the Small Employer has paid for coverage in full."), .nonoperative, 310256⟩,
  -- The Small Employer and any Enrolled Employees will be notified of the termination with a notice of termination.
  ⟨.procedure, "The Small Employer and any Enrolled Employees", .yes, .no, "be notified of the termination with a notice of termination", [], (.fact "be notified of the termination with a notice of termination"), .review, 310257⟩,
  -- (13) Reinstating Coverage in a Small Group Health Plan following Termination for Failure to Pay Premiums.
  ⟨.statement, "", .yes, .no, "(13) Reinstating Coverage in a Small Group Health Plan following Termination for Failure to Pay Premiums.", [], (.fact "(13) Reinstating Coverage in a Small Group Health Plan following Termination for Failure to Pay Premiums."), .nonoperative, 310258⟩,
  -- A Small Employer that was terminated for non-payment of Premiums may reinstate coverage within 30 days from the date coverage was terminated.
  ⟨.permission, "A Small Employer", (.fact "that was terminated for non-payment of Premiums"), .no, "reinstate coverage within 30 days from the date coverage was terminated", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "reinstate coverage within 30 days from the date coverage was terminated"), .review, 310259⟩,
  -- All outstanding monthly Premium must be paid in full as well as the Premium for the following month of coverage.
  ⟨.duty, "All outstanding monthly Premium", .yes, .no, "be paid in full as well as the Premium for the following month of coverage", [], (.fact "be paid in full as well as the Premium for the following month of coverage"), .review, 310260⟩
]
def art17622 : Article := ⟨17622,"956 CMR 12.12",(art17622p0 ++ (art17622p1 ++ art17622p2))⟩

-- 956 CMR 12.13 https://www.mass.gov/regulations/956-CMR-1200-eligibility-enrollment-and-hearing-process-for-connector-programs
def art17623p0 : Array Rule := #[
  -- Applicants, Eligible Individuals, Enrollees, and Employers are entitled to appeal the following Appealable Actions:
  ⟨.right, "Applicants, Eligible Individuals, Enrollees, and Employers", .yes, .no, "appeal the following Appealable Actions", [], (.fact "appeal the following Appealable Actions"), .review, 310261⟩,
  -- (1) Any eligibility determination based on any eligibility factor in accordance with 956 CMR 12.04;
  ⟨.statement, "", .yes, .no, "(1) Any eligibility determination based on any eligibility factor in accordance with 956 CMR 12.04;", [], (.fact "(1) Any eligibility determination based on any eligibility factor in accordance with 956 CMR 12.04;"), .nonoperative, 310262⟩,
  -- (2) Any determination of APTC amount, or of ConnectorCare Plan Type;
  ⟨.statement, "", .yes, .no, "(2) Any determination of APTC amount, or of ConnectorCare Plan Type;", [], (.fact "(2) Any determination of APTC amount, or of ConnectorCare Plan Type;"), .nonoperative, 310263⟩,
  -- (3) Any determination regarding a Special Enrollment Period related to a Non-group Health Plan based on the reasons listed at 956 CMR 12.10(4)(1) through (f);
  ⟨.statement, "", .yes, .no, "(3) Any determination regarding a Special Enrollment Period related to a Non-group Health Plan based on the reasons listed at 956 CMR 12.10(4)(1) through (f);", [], (.fact "(3) Any determination regarding a Special Enrollment Period related to a Non-group Health Plan based on the reasons listed at 956 CMR 12.10(4)(1) through (f);"), .nonoperative, 310264⟩,
  -- or (4) The Connector's denial of a financial hardship waiver or reduction of premium, the renewal of a financial hardship waiver or reduction of premium, or the period of time to which a financial hardship waiver or reduction of premium applies, under 956 CMR 12.12.
  ⟨.statement, "", .yes, .no, "or (4) The Connector's denial of a financial hardship waiver or reduction of premium, the renewal of a financial hardship waiver or reduction of premium, or the period of time to which a financial hardship waiver or reduction of premium applies, under 956 CMR 12.12.", [], (.fact "or (4) The Connector's denial of a financial hardship waiver or reduction of premium, the renewal of a financial hardship waiver or reduction of premium, or the period of time to which a financial hardship waiver or reduction of premium applies, under 956 CMR 12.12."), .nonoperative, 310265⟩
]
def art17623 : Article := ⟨17623,"956 CMR 12.13",art17623p0⟩

-- 956 CMR 12.14 https://www.mass.gov/regulations/956-CMR-1200-eligibility-enrollment-and-hearing-process-for-connector-programs
def art17624p0 : Array Rule := #[
  -- (1) The Applicant, Eligible Individual, Enrollee, or Employer will receive a notice in writing of an Appealable Action identified in 956 CMR 12.13 from either MassHealth or the Connector or both.
  ⟨.procedure, "The Applicant, Eligible Individual, Enrollee, or Employer", .yes, .no, "receive a notice in writing of an Appealable Action identified in 956 CMR 12.13 from either MassHealth or the Connector or both", [], (.fact "receive a notice in writing of an Appealable Action identified in 956 CMR 12.13 from either MassHealth or the Connector or both"), .review, 310266⟩,
  -- That notice will also include notice of the right to an appeal, including to a hearing with an independent hearing officer, of the method by which an appeal may be requested, and of the right to use an Appeal Representative.
  ⟨.permission, "That notice will also include notice of the right to an appeal, including to a hearing with an independent hearing officer, of the method by which an appeal", .yes, .no, "be requested, and of the right to use an Appeal Representative", [], (.fact "be requested, and of the right to use an Appeal Representative"), .review, 310267⟩,
  -- The notice will also include a form for appealing the action.
  ⟨.procedure, "The notice", .yes, .no, "also include a form for appealing the action", [], (.fact "also include a form for appealing the action"), .review, 310268⟩,
  -- (2) The request for an appeal must be received within the following time limits:
  ⟨.duty, "The request for an appeal", .yes, .no, "be received within the following time limits", [], (.fact "be received within the following time limits"), .review, 310269⟩,
  -- (a) For any Appealable Action regarding a Connector Program for Non-group Health plans 1.
  ⟨.statement, "", .yes, .no, "(a) For any Appealable Action regarding a Connector Program for Non-group Health plans 1.", [], (.fact "(a) For any Appealable Action regarding a Connector Program for Non-group Health plans 1."), .nonoperative, 310270⟩,
  -- 30 days after the receipt of the notice of the Appealable Action.
  ⟨.statement, "", .yes, .no, "30 days after the receipt of the notice of the Appealable Action.", [], (.fact "30 days after the receipt of the notice of the Appealable Action."), .nonoperative, 310271⟩,
  -- (In the absence of evidence to the contrary, it will be presumed that the notice was received five days after the date on the notice);
  ⟨.procedure, "(In the absence of evidence to the contrary, it", .yes, .no, "be presumed that the notice was received five days after the date on the notice)", [], (.fact "be presumed that the notice was received five days after the date on the notice)"), .review, 310272⟩,
  -- or 2. 120 days from the date of an Appealable Action if the Connector fails to send written notice of such action or fails to act on a request for an eligibility determination.
  ⟨.statement, "", .yes, .no, "or 2. 120 days from the date of an Appealable Action if the Connector fails to send written notice of such action or fails to act on a request for an eligibility determination.", [], (.fact "or 2. 120 days from the date of an Appealable Action if the Connector fails to send written notice of such action or fails to act on a request for an eligibility determination."), .nonoperative, 310273⟩,
  -- (b) For any Appealable Action regarding a Connector Program for Small Group Health plans, 90 days after receipt of the notice of the Appealable Action or from the date of an Appealable Action if the Connector fails to send written notice of such action or fails to act on a request for an eligibility determination.
  ⟨.statement, "", .yes, .no, "(b) For any Appealable Action regarding a Connector Program for Small Group Health plans, 90 days after receipt of the notice of the Appealable Action or from the date of an Appealable Action if the Connector fails to send written notice of such action or fails to act on a request for an eligibility determination.", [], (.fact "(b) For any Appealable Action regarding a Connector Program for Small Group Health plans, 90 days after receipt of the notice of the Appealable Action or from the date of an Appealable Action if the Connector fails to send written notice of such action or fails to act on a request for an eligibility determination."), .nonoperative, 310274⟩,
  -- (In the absence of evidence to the contrary, it will be presumed that the notice was received five days after the date on the notice.)
  ⟨.procedure, "(In the absence of evidence to the contrary, it", .yes, .no, "be presumed that the notice was received five days after the date on the notice.)", [], (.fact "be presumed that the notice was received five days after the date on the notice.)"), .review, 310275⟩,
  -- (3) The time periods in 956 CMR 12.14(2) will expire on the last day of such periods, unless the day falls on a Saturday, Sunday, or legal holiday, in which event the last day of the time period will be deemed to be the following business day.
  ⟨.procedure, "The time periods in 956 CMR 12.14(2)", .yes, (.fact "unless the day falls on a Saturday, Sunday, or legal holiday, in which event the last day of the time period will be deemed to be the following business day"), "expire on the last day of such periods", [], (.fact "expire on the last day of such periods"), .review, 310276⟩,
  -- (4) Upon request by an Applicant, Eligible Individual, Enrollee, or Employer, the Connector will provide a form to request an appeal.
  ⟨.procedure, "Eligible Individual, Enrollee, or Employer, the Connector", (.fact "Upon request by an Applicant"), .no, "provide a form to request an appeal", [], (.fact "provide a form to request an appeal"), .review, 310277⟩,
  -- The Connector and or its agent/designee may not restrict an individual's or an Employer's freedom to request an appeal.
  ⟨.ban, "The Connector and or its agent/designee", .yes, .no, "restrict an individual's or an Employer's freedom to request an appeal", [], (.fact "restrict an individual's or an Employer's freedom to request an appeal"), .review, 310278⟩
]
def art17624 : Article := ⟨17624,"956 CMR 12.14",art17624p0⟩

-- 956 CMR 12.15 https://www.mass.gov/regulations/956-CMR-1200-eligibility-enrollment-and-hearing-process-for-connector-programs
def art17625p0 : Array Rule := #[
  -- (1) Appeal requests will be processed and hearings will be conducted by the Connector using the policies and procedures for informal hearings set forth in 801 CMR 1.02: Informal/Fair Hearing Rules, as well as the procedures set forth in 956 CMR 12.00 or in any administrative bulletins issued by the Connector.
  ⟨.procedure, "Appeal requests", .yes, .no, "be processed and hearings will be conducted by the Connector using the policies and procedures for informal hearings set forth in 801 CMR 1.02: Informal/Fair Hearing Rules, as well as the procedures set forth in 956 CMR 12.00 or in any administrative bulletins issued by the Connector", [], (.fact "be processed and hearings will be conducted by the Connector using the policies and procedures for informal hearings set forth in 801 CMR 1.02: Informal/Fair Hearing Rules, as well as the procedures set forth in 956 CMR 12.00 or in any administrative bulletins issued by the Connector"), .review, 310279⟩,
  -- In addition, regarding appeals of Connector Programs related to Non-group Health Plans, the Connector will use the policies and procedures at 45 CFR 155.500 through 155.550, and regarding appeals of Health Connector Programs related to Small Group Health Plans, the Connector will use the policies and procedures at 45 CFR 155.741.
  ⟨.procedure, "In addition, regarding appeals of Connector Programs related to Non-group Health Plans, the Connector", .yes, .no, "use the policies and procedures at 45 CFR 155.500 through 155.550, and regarding appeals of Health Connector Programs related to Small Group Health Plans, the Connector will use the policies and procedures at 45 CFR 155.741", [], (.fact "use the policies and procedures at 45 CFR 155.500 through 155.550, and regarding appeals of Health Connector Programs related to Small Group Health Plans, the Connector will use the policies and procedures at 45 CFR 155.741"), .review, 310280⟩,
  -- (2) The Connector may dismiss any appeal request if:
  ⟨.permission, "The Connector", (.fact "if"), .no, "dismiss any appeal request", [], (.fact "dismiss any appeal request"), .review, 310281⟩,
  -- (a) It is not received within the time periods specified in 956 CMR 12.14;
  ⟨.statement, "", .yes, .no, "(a) It is not received within the time periods specified in 956 CMR 12.14;", [], (.fact "(a) It is not received within the time periods specified in 956 CMR 12.14;"), .nonoperative, 310282⟩,
  -- (b) It does not state a valid ground for appeal under 956 CMR 12.13;
  ⟨.statement, "", .yes, .no, "(b) It does not state a valid ground for appeal under 956 CMR 12.13;", [], (.fact "(b) It does not state a valid ground for appeal under 956 CMR 12.13;"), .nonoperative, 310283⟩,
  -- (c) The appeal is withdrawn by the appellant or Appeal Representative;
  ⟨.statement, "", .yes, .no, "(c) The appeal is withdrawn by the appellant or Appeal Representative;", [], (.fact "(c) The appeal is withdrawn by the appellant or Appeal Representative;"), .nonoperative, 310284⟩,
  -- (d) The appellant dies while the appeal is pending, except if the executor, administrator, or other duly authorized representative of the estate requests to continue the appeal;
  ⟨.statement, "", .yes, .no, "(d) The appellant dies while the appeal is pending, except if the executor, administrator, or other duly authorized representative of the estate requests to continue the appeal;", [], (.fact "(d) The appellant dies while the appeal is pending, except if the executor, administrator, or other duly authorized representative of the estate requests to continue the appeal;"), .nonoperative, 310285⟩,
  -- or (e) For any reason stated in 801 CMR 1.02: Informal/Fair Hearing Rules.
  ⟨.statement, "", .yes, .no, "or (e) For any reason stated in 801 CMR 1.02: Informal/Fair Hearing Rules.", [], (.fact "or (e) For any reason stated in 801 CMR 1.02: Informal/Fair Hearing Rules."), .nonoperative, 310286⟩,
  -- (3) The Connector may designate a hearing officer to hear any appeals.
  ⟨.permission, "The Connector", .yes, .no, "designate a hearing officer to hear any appeals", [], (.fact "designate a hearing officer to hear any appeals"), .draft, 310287⟩,
  -- The hearing officer may, at the request of a party or on his or her own initiative, order that the hearing be conducted by telephone.
  ⟨.permission, "The hearing officer", .yes, .no, "at the request of a party or on his or her own initiative, order that the hearing be conducted by telephone", [], (.fact "at the request of a party or on his or her own initiative, order that the hearing be conducted by telephone"), .review, 310288⟩,
  -- (4) Basis of Hearing Decisions. (a) The hearing officer's decision is based upon evidence, testimony, materials, and legal rules presented at the Hearing, as well as the Connector's rules, policies, and regulations, of which the hearing officer may take administrative notice.
  ⟨.permission, "Basis of Hearing Decisions. (a) The hearing officer's decision is based testimony, materials, and legal rules presented at the Hearing, as well as the Connector's rules, policies, and regulations, of", (.both (.fact "upon evidence") (.fact "which the hearing officer")), .no, "take administrative notice", [], (.fact "take administrative notice"), .review, 310289⟩,
  -- (b) The decision shall be based upon a preponderance of evidence.
  ⟨.duty, "The decision", (.fact "upon a preponderance of evidence"), .no, "be based", [], (.fact "be based"), .review, 310290⟩,
  -- (c) The decision must be rendered in accordance with the law.
  ⟨.duty, "The decision", .yes, .no, "be rendered in accordance with the law", [], (.fact "be rendered in accordance with the law"), .review, 310291⟩,
  -- 1. The law includes the state and federal constitutions, statutes, and duly promulgated regulations, as well as decisions of the state and federal courts.
  ⟨.inclusion, "1. The law", .yes, .no, "the state and federal constitutions, statutes, and duly promulgated regulations, as well as decisions of the state and federal courts", [], (.fact "the state and federal constitutions, statutes, and duly promulgated regulations, as well as decisions of the state and federal courts"), .review, 310292⟩,
  -- 2. Notwithstanding 956 CMR 12.15(4)(c)1, the hearing officer shall not render a decision regarding the legality of federal or state law including, but not limited to, Connector regulations.
  ⟨.ban, "2. the hearing officer", (.fact "Notwithstanding 956 CMR 12.15(4)(c)1"), .no, "render a decision regarding the legality of federal or state law including, but not limited to, Connector regulations", [], (.fact "render a decision regarding the legality of federal or state law including, but not limited to, Connector regulations"), .review, 310293⟩,
  -- If the legality of such law or regulations is raised by the appellant or is otherwise the subject of consideration when rendering a hearing decision, the hearing officer shall render a decision based on the applicable law or regulation as interpreted by the Connector and as reflected in Connector Rules and Regulations, or other written guidance of the Health Connector.
  ⟨.duty, "the hearing officer", (.fact "If the legality of such law or regulations is raised by the appellant or is otherwise the subject of consideration when rendering a hearing decision"), .no, "render a decision based on the applicable law or regulation as interpreted by the Connector and as reflected in Connector Rules and Regulations, or other written guidance of the Health Connector", [], (.fact "render a decision based on the applicable law or regulation as interpreted by the Connector and as reflected in Connector Rules and Regulations, or other written guidance of the Health Connector"), .review, 310294⟩,
  -- (5) The decision of the hearing officer designated by the Connector will be final, except that within 14 days of the issuance of the hearing officer's decision, the Director of the Appeals Unit for the Connector, or the Director's designee, may, for good cause, and at the request of the appealing party or on his or her own initiative, order a rehearing before another hearing officer.
  ⟨.permission, "The decision of the hearing officer designated by the Connector will be final, the Director of the Appeals Unit for the Connector, or the Director's designee", .yes, (.fact "except that within 14 days of the issuance of the hearing officer's decision"), "for good cause, and at the request of the appealing party or on his or her own initiative, order a rehearing before another hearing officer", [⟨"within 14 days",.le,14,1,"day"⟩], (.fact "for good cause, and at the request of the appealing party or on his or her own initiative, order a rehearing before another hearing officer"), .review, 310295⟩,
  -- In the event that the Director or the Director's designee orders a rehearing, the Director will give notice in writing to all parties of the date, time, and location of the rehearing.
  ⟨.procedure, "the Director", (.fact "In the event that the Director or the Director's designee orders a rehearing"), .no, "give notice in writing to all parties of the date, time, and location of the rehearing", [], (.fact "give notice in writing to all parties of the date, time, and location of the rehearing"), .review, 310296⟩,
  -- The rehearing will be conducted before another hearing officer whom the Director designates.
  ⟨.procedure, "The rehearing", .yes, .no, "be conducted before another hearing officer whom the Director designates", [], (.fact "be conducted before another hearing officer whom the Director designates"), .review, 310297⟩,
  -- Within 30 days after the order requiring rehearing, the designated hearing officer will conduct the rehearing and will either issue a superseding decision or decide not to issue a superseding decision.
  ⟨.procedure, "the designated hearing officer", (.fact "Within 30 days after the order requiring rehearing"), .no, "conduct the rehearing and will either issue a superseding decision or decide not to issue a superseding decision", [⟨"Within 30 days",.le,30,1,"day"⟩], (.fact "conduct the rehearing and will either issue a superseding decision or decide not to issue a superseding decision"), .review, 310298⟩,
  -- A request for rehearing stays the initial decision of the hearing officer, and that initial decision will not be deemed final for purposes of the filing of an action for judicial review under M.G.L. c. 30A, § 14, until the Director or the Director's designee issues a superseding decision or decides not to supersede the initial decision.
  ⟨.construction, "A request for rehearing stays the initial decision of the hearing officer, and", (.fact "that initial decision"), .no, "be deemed final for purposes of the filing of an action for judicial review under M.G.L. c. 30A, § 14, until the Director or the Director's designee issues a superseding decision or decides not to supersede the initial decision", [], (.fact "be deemed final for purposes of the filing of an action for judicial review under M.G.L. c. 30A, § 14, until the Director or the Director's designee issues a superseding decision or decides not to supersede the initial decision"), .review, 310299⟩,
  -- (6) Enrollees who have brought an appeal must continue to pay all required Premiums during the pendency of the appeal.
  ⟨.duty, "Enrollees", (.fact "who have brought an appeal"), .no, "continue to pay all required Premiums during the pendency of the appeal", [], (.fact "continue to pay all required Premiums during the pendency of the appeal"), .review, 310300⟩,
  -- Persons who are appealing a denial of a premium waiver or reduction application must pay any applicable Premiums while the appeal is pending.
  ⟨.duty, "Persons", (.fact "who are appealing a denial of a premium waiver or reduction application"), .no, "pay any applicable Premiums while the appeal is pending", [], (.fact "pay any applicable Premiums while the appeal is pending"), .review, 310301⟩
]
def art17625 : Article := ⟨17625,"956 CMR 12.15",art17625p0⟩

-- Check artificial fact patterns against the actual declarations above.
#eval Bench.checkAll #[art17510, art17511, art17512, art17513, art17514, art17515, art17516, art17517, art17518, art17519, art17520, art17521, art17522, art17523, art17524, art17525, art17526, art17527, art17528, art17529, art17530, art17531, art17532, art17533, art17534, art17535, art17536, art17537, art17538, art17539, art17540, art17541, art17543, art17544, art17545, art17546, art17547, art17548, art17549, art17550, art17551, art17552, art17553, art17554, art17555, art17556, art17557, art17558, art17559, art17560, art17562, art17563, art17564, art17565, art17566, art17567, art17568, art17569, art17570, art17571, art17572, art17573, art17574, art17575, art17576, art17577, art17578, art17579, art17580, art17581, art17582, art17583, art17584, art17585, art17586, art17587, art17588, art17589, art17590, art17591, art17592, art17593, art17594, art17595, art17596, art17597, art17598, art17599, art17600, art17601, art17602, art17603, art17604, art17605, art17606, art17607, art17608, art17609, art17610, art17611, art17612, art17613, art17614, art17615, art17616, art17617, art17618, art17619, art17620, art17621, art17622, art17623, art17624, art17625]
