import Bench
open MADepth
namespace MADepth.Library
set_option maxRecDepth 8000
set_option maxHeartbeats 5000000

-- 950 CMR 53.02 https://www.mass.gov/regulations/950-CMR-5300-voting-and-counting-procedures-for-voting-machines
def art17475p0 : Array Rule := #[
  -- (1) ElectionOfficers Report to Polling Place.
  ⟨.statement, "", .yes, .no, "(1) ElectionOfficers Report to Polling Place.", [], (.fact "(1) ElectionOfficers Report to Polling Place."), .nonoperative, 307519⟩,
  -- All election officers must report to work at the polling place at a time to be determined by the city or town clerk, so as to be able to complete all preliminary work and to allow the polls to open on time.
  ⟨.duty, "All election officers", .yes, .no, "report to work at the polling place at a time to be determined by the city or town clerk, so as to be able to complete all preliminary work and to allow the polls to open on time", [], (.fact "report to work at the polling place at a time to be determined by the city or town clerk, so as to be able to complete all preliminary work and to allow the polls to open on time"), .review, 307520⟩,
  -- They must be sworn in before beginning to work.
  ⟨.duty, "They", .yes, .no, "be sworn in before beginning to work", [], (.fact "be sworn in before beginning to work"), .review, 307521⟩,
  -- They shall open the polling place on time.
  ⟨.duty, "They", .yes, .no, "open the polling place on time", [], (.fact "open the polling place on time"), .review, 307522⟩,
  -- (2) Replacement ofElectionOfficers.
  ⟨.statement, "", .yes, .no, "(2) Replacement ofElectionOfficers.", [], (.fact "(2) Replacement ofElectionOfficers."), .nonoperative, 307523⟩,
  -- Ifanelectionofficer assigned to a polling place fails to appear or leaves, the city or town clerk shall be notified.
  ⟨.duty, "Ifanelectionofficer assigned to a polling place fails to appear or leaves, the city or town clerk", .yes, .no, "be notified", [], (.fact "be notified"), .review, 307524⟩,
  -- Replacements shall be sent, or the corresponding deputy election officer shall be designated as the replacement.
  ⟨.duty, "Replacements", .yes, .no, "be sent, or the corresponding deputy election officer shall be designated as the replacement", [], (.fact "be sent, or the corresponding deputy election officer shall be designated as the replacement"), .review, 307525⟩,
  -- (3) Arrange The Polling Place. The voting machines, the receptacle or receptacles for the voting authority certificates and the ballot box must be in full view at all times.
  ⟨.duty, "Arrange The Polling Place. The voting machines, the receptacle or receptacles for the voting authority certificates and the ballot box", .yes, .no, "be in full view at all times", [], (.fact "be in full view at all times"), .review, 307526⟩,
  -- A guard rail shall be established to prevent unauthorized people from interfering with people who are voting.
  ⟨.duty, "A guard rail", .yes, .no, "be established to prevent unauthorized people from interfering with people who are voting", [], (.fact "be established to prevent unauthorized people from interfering with people who are voting"), .review, 307527⟩,
  -- (4) Signs To Be Posted. The following items shall be posted in a conspicuous place inside the polls but outside the guard rail:
  ⟨.duty, "Signs To Be Posted. The following items", .yes, .no, "be posted in a conspicuous place inside the polls but outside the guard rail", [], (.fact "be posted in a conspicuous place inside the polls but outside the guard rail"), .review, 307528⟩,
  -- (a) Three specimen ballots (for each party in primaries).
  ⟨.statement, "", .yes, .no, "(a) Three specimen ballots (for each party in primaries).", [], (.fact "(a) Three specimen ballots (for each party in primaries)."), .nonoperative, 307529⟩,
  -- (b) three "Instruction To Voters" cards
  ⟨.statement, "", .yes, .no, "(b) three \"Instruction To Voters\" cards", [], (.fact "(b) three \"Instruction To Voters\" cards"), .nonoperative, 307530⟩,
  -- (c) three "Penalties Upon Voter" cards
  ⟨.statement, "", .yes, .no, "(c) three \"Penalties Upon Voter\" cards", [], (.fact "(c) three \"Penalties Upon Voter\" cards"), .nonoperative, 307531⟩,
  -- (5) Set Up Check-In Table. The voting list and the voting authority certificates shall be placed on the check-in table at the entrance.
  ⟨.duty, "Set Up Check-In Table. The voting list and the voting authority certificates", .yes, .no, "be placed on the check-in table at the entrance", [], (.fact "be placed on the check-in table at the entrance"), .review, 307532⟩,
  -- There shall be enough certificates for all registered voters in the precinct.
  ⟨.duty, "There", .yes, .no, "be enough certificates for all registered voters in the precinct", [], (.fact "be enough certificates for all registered voters in the precinct"), .review, 307533⟩,
  -- At the biennial state election, copies of the official information for voters pamphlet, at least one for every hundred registered voters in the precinct, shall be available to voters at the check-in area.
  ⟨.duty, "At the biennial state election, copies of the official information for voters pamphlet, at least one for every hundred registered voters in the precinct", .yes, .no, "be available to voters at the check-in area", [], (.fact "be available to voters at the check-in area"), .review, 307534⟩,
  -- (6) Election Officers. The warden shall appoint two election officers of different parties to be stationed at the entrance to the voting area.
  ⟨.duty, "Election Officers. The warden", .yes, .no, "appoint two election officers of different parties to be stationed at the entrance to the voting area", [], (.fact "appoint two election officers of different parties to be stationed at the entrance to the voting area"), .review, 307535⟩,
  -- Two other election officers of different parties may receive the voting authority certificates and deposit them in the receptacle when escorting the voter to a machine.
  ⟨.permission, "Two other election officers of different parties", (.fact "when escorting the voter to a machine"), .no, "receive the voting authority certificates and deposit them in the receptacle", [], (.fact "receive the voting authority certificates and deposit them in the receptacle"), .review, 307536⟩,
  -- (7) Keys To The Machines. The city or town clerk shall deliver to the warden the keys to each voting machine in the precinct in separate sealed envelopes at least half an hour before the polls open on the day of the election.
  ⟨.duty, "Keys To The Machines. The city or town clerk", .yes, .no, "deliver to the warden the keys to each voting machine in the precinct in separate sealed envelopes at least half an hour before the polls open on the day of the election", [], (.fact "deliver to the warden the keys to each voting machine in the precinct in separate sealed envelopes at least half an hour before the polls open on the day of the election"), .review, 307537⟩,
  -- The number and location of the precinct, the number of the voting machine, the number of the seal which seals it, and the number that is registered on the protective counter shall be on this envelope.
  ⟨.duty, "The number and location of the precinct, the number of the voting machine, the number of the seal", (.fact "which seals it, and the number that is registered on the protective counter"), .no, "be on this envelope", [], (.fact "be on this envelope"), .review, 307538⟩,
  -- (8) Check the Envelope with the Machine.
  ⟨.statement, "", .yes, .no, "(8) Check the Envelope with the Machine.", [], (.fact "(8) Check the Envelope with the Machine."), .nonoperative, 307539⟩,
  -- At least one election officer from each political party must examine the envelope, check the number on the seal of the machine at this time if it is an outside seal, and after opening the machine if it is an inside seal, and compare it with the number on the envelope.
  ⟨.duty, "At least one election officer from each political party", (.fact "if it is an outside seal, and after opening the machine if it is an inside seal, and compare it with the number on the envelope"), .no, "examine the envelope, check the number on the seal of the machine at this time", [], (.fact "examine the envelope, check the number on the seal of the machine at this time"), .review, 307540⟩,
  -- The number on the protective counter must also be compared with that number entered on the envelope.
  ⟨.duty, "The number on the protective counter", .yes, .no, "also be compared with that number entered on the envelope", [], (.fact "also be compared with that number entered on the envelope"), .draft, 307541⟩,
  -- (9) Ifthe Numbers Don't Agree, Notifythe Town or City Clerk.
  ⟨.statement, "", .yes, .no, "(9) Ifthe Numbers Don't Agree, Notifythe Town or City Clerk.", [], (.fact "(9) Ifthe Numbers Don't Agree, Notifythe Town or City Clerk."), .nonoperative, 307542⟩
]
def art17475p1 : Array Rule := #[
  -- If the numbers on the envelope do not correspond with those on the machine then the city or town clerk must be notified.
  ⟨.duty, "", (.fact "If the numbers on the envelope do not correspond with those on the machine then the city or town clerk"), .no, "be notified", [], (.fact "be notified"), .review, 307543⟩,
  -- (10) Open the Front of the Machines to Set Up Voting Booth.
  ⟨.statement, "", .yes, .no, "(10) Open the Front of the Machines to Set Up Voting Booth.", [], (.fact "(10) Open the Front of the Machines to Set Up Voting Booth."), .nonoperative, 307544⟩,
  -- (11) Check That The Machines Have The Proper Voting Machine Strips.
  ⟨.statement, "", .yes, .no, "(11) Check That The Machines Have The Proper Voting Machine Strips.", [], (.fact "(11) Check That The Machines Have The Proper Voting Machine Strips."), .nonoperative, 307545⟩,
  -- Electionofficersshallcheck the ballot strips on the machines against a specimen ballot to see that they are correct.
  ⟨.statement, "", .yes, .no, "Electionofficersshallcheck the ballot strips on the machines against a specimen ballot to see that they are correct.", [], (.fact "Electionofficersshallcheck the ballot strips on the machines against a specimen ballot to see that they are correct."), .nonoperative, 307546⟩,
  -- If they do not correspond, the warden shall call the city or town clerk.
  ⟨.duty, "the warden", (.fact "If they do not correspond"), .no, "call the city or town clerk", [], (.fact "call the city or town clerk"), .review, 307547⟩,
  -- The machine shall not be used until the correct ballot strips are inserted.
  ⟨.ban, "The machine", .yes, .no, "be used until the correct ballot strips are inserted", [], (.fact "be used until the correct ballot strips are inserted"), .review, 307548⟩,
  -- (12) Examine the Write-In Roll. An electionofficer shallopenthe slot or door and shall examine the write-in roll to ensure that it has been marked either with a red strip or a signature, and dated.
  ⟨.duty, "Examine the Write-In Roll. An electionofficer shallopenthe slot or door and", .yes, .no, "examine the write-in roll to ensure that it has been marked either with a red strip or a signature, and dated", [], (.fact "examine the write-in roll to ensure that it has been marked either with a red strip or a signature, and dated"), .review, 307549⟩,
  -- If not, the election officer shall so mark it.
  ⟨.duty, "the election officer", (.fact "If not"), .no, "so mark it", [], (.fact "so mark it"), .draft, 307550⟩,
  -- (13) Check Counters. (a) AVM Printomatic Machines.
  ⟨.statement, "", .yes, .no, "(13) Check Counters. (a) AVM Printomatic Machines.", [], (.fact "(13) Check Counters. (a) AVM Printomatic Machines."), .nonoperative, 307551⟩,
  -- 1. Check Vote Counters. The crank shall be turned to print the numbers recorded on the vote counters.
  ⟨.duty, "1. Check Vote Counters. The crank", .yes, .no, "be turned to print the numbers recorded on the vote counters", [], (.fact "be turned to print the numbers recorded on the vote counters"), .review, 307552⟩,
  -- All the vote counters should read zero.
  ⟨.procedure, "All the vote counters", .yes, .no, "read zero", [], (.fact "read zero"), .review, 307553⟩,
  -- 2. Pull Out the Proof Sheet. An election officer shall pull out the proof sheet.
  ⟨.duty, "2. Pull Out the Proof Sheet. An election officer", .yes, .no, "pull out the proof sheet", [], (.fact "pull out the proof sheet"), .review, 307554⟩,
  -- When the proof sheet is pulled out, at least two election officers of different political parties shall examine the sheet to see that all vote counters and the inside public counter read zero and that the proper machine number is on the sheet.
  ⟨.duty, "at least two election officers of different political parties", (.fact "When the proof sheet is pulled out"), .no, "examine the sheet to see that all vote counters and the inside public counter read zero and that the proper machine number is on the sheet", [], (.fact "examine the sheet to see that all vote counters and the inside public counter read zero and that the proper machine number is on the sheet"), .review, 307555⟩,
  -- Candidates or their representatives authorized in writing shall be allowed to check the numbers within one half hour before the polls open.
  ⟨.duty, "Candidates or their representatives authorized in writing", .yes, .no, "be allowed to check the numbers within one half hour before the polls open", [], (.fact "be allowed to check the numbers within one half hour before the polls open"), .review, 307556⟩,
  -- 3. Keep the Proof Sheets. The warden and clerk shall examine, sign and date the proof sheets.
  ⟨.duty, "3. Keep the Proof Sheets. The warden and clerk", .yes, .no, "examine, sign and date the proof sheets", [], (.fact "examine, sign and date the proof sheets"), .review, 307557⟩,
  -- (b) AVM Non-Printomatic Machines. 1.
  ⟨.statement, "", .yes, .no, "(b) AVM Non-Printomatic Machines. 1.", [], (.fact "(b) AVM Non-Printomatic Machines. 1."), .nonoperative, 307558⟩,
  -- Open the Rear of the Machines to Expose the Vote Counters.
  ⟨.statement, "", .yes, .no, "Open the Rear of the Machines to Expose the Vote Counters.", [], (.fact "Open the Rear of the Machines to Expose the Vote Counters."), .nonoperative, 307559⟩,
  -- 2. Check Counters. At least two election officers of different political parties shall check the counters to be used in the election to see that they all read zero.
  ⟨.duty, "2. Check Counters. At least two election officers of different political parties", .yes, .no, "check the counters to be used in the election to see that they all read zero", [], (.fact "check the counters to be used in the election to see that they all read zero"), .review, 307560⟩,
  -- Candidates or their representatives authorized in writing shall be allowed to check the counters within one half hour before the polls open.
  ⟨.duty, "Candidates or their representatives authorized in writing", .yes, .no, "be allowed to check the counters within one half hour before the polls open", [], (.fact "be allowed to check the counters within one half hour before the polls open"), .review, 307561⟩,
  -- 3. An Election Officer Shall Close and Lock the Rear of the Machine.
  ⟨.duty, "3. An Election Officer", .yes, .no, "Close and Lock the Rear of the Machine", [], (.fact "Close and Lock the Rear of the Machine"), .review, 307562⟩,
  -- (c) Shoup Voting Machines. 1. Check Counters.
  ⟨.statement, "", .yes, .no, "(c) Shoup Voting Machines. 1. Check Counters.", [], (.fact "(c) Shoup Voting Machines. 1. Check Counters."), .nonoperative, 307563⟩,
  -- The machines shall have their candidate and question counters exposed when they are delivered to the polls.
  ⟨.duty, "The machines", (.fact "when they are delivered to the polls"), .no, "have their candidate and question counters exposed", [], (.fact "have their candidate and question counters exposed"), .review, 307564⟩,
  -- At least two electionofficers ofdifferent political parties shall check to make certain the counters are allonzero.
  ⟨.duty, "At least two electionofficers ofdifferent political parties", .yes, .no, "check to make certain the counters are allonzero", [], (.fact "check to make certain the counters are allonzero"), .draft, 307565⟩,
  -- The counters are located at the front of the machine under the candidate's name or question.
  ⟨.statement, "", .yes, .no, "The counters are located at the front of the machine under the candidate's name or question.", [], (.fact "The counters are located at the front of the machine under the candidate's name or question."), .nonoperative, 307566⟩
]
def art17475p2 : Array Rule := #[
  -- Candidates or their representatives authorized inwritingshall be allowed to check the counters within one half hour before the polls open.
  ⟨.statement, "", .yes, .no, "Candidates or their representatives authorized inwritingshall be allowed to check the counters within one half hour before the polls open.", [], (.fact "Candidates or their representatives authorized inwritingshall be allowed to check the counters within one half hour before the polls open."), .nonoperative, 307567⟩,
  -- 2. Close the Candidate and Question Counters.
  ⟨.statement, "", .yes, .no, "2. Close the Candidate and Question Counters.", [], (.fact "2. Close the Candidate and Question Counters."), .nonoperative, 307568⟩,
  -- After all the candidate and question counters are checked, election officers shall close and lock the voting machine.
  ⟨.duty, "election officers", (.fact "After all the candidate and question counters are checked"), .no, "close and lock the voting machine", [], (.fact "close and lock the voting machine"), .review, 307569⟩,
  -- (d) Direct Electronic Voting Machines.
  ⟨.statement, "", .yes, .no, "(d) Direct Electronic Voting Machines.", [], (.fact "(d) Direct Electronic Voting Machines."), .nonoperative, 307570⟩,
  -- 1. An election officer shall cut the seal and remove it from the machine.
  ⟨.duty, "1. An election officer", .yes, .no, "cut the seal and remove it from the machine", [], (.fact "cut the seal and remove it from the machine"), .review, 307571⟩,
  -- 2. An election officer shall open the write-in slot exposing the paper tape.
  ⟨.duty, "2. An election officer", .yes, .no, "open the write-in slot exposing the paper tape", [], (.fact "open the write-in slot exposing the paper tape"), .review, 307572⟩,
  -- The election officer shall cause the vote tabulator to print a listing of all candidates and questions in the order they appear on the ballot.
  ⟨.duty, "The election officer", .yes, .no, "cause the vote tabulator to print a listing of all candidates and questions in the order they appear on the ballot", [], (.fact "cause the vote tabulator to print a listing of all candidates and questions in the order they appear on the ballot"), .review, 307573⟩,
  -- At least two election officers of different political parties shall examine the tape to see that there are no votes already on the vote tabulator for each candidate and question.
  ⟨.duty, "At least two election officers of different political parties", .yes, .no, "examine the tape to see that there are no votes already on the vote tabulator for each candidate and question", [], (.fact "examine the tape to see that there are no votes already on the vote tabulator for each candidate and question"), .review, 307574⟩,
  -- 3. An election officer shall pull the tape out of the machine.
  ⟨.duty, "3. An election officer", .yes, .no, "pull the tape out of the machine", [], (.fact "pull the tape out of the machine"), .review, 307575⟩,
  -- Two election officers who observed the printing of the tape must sign their initials at the bottom of the tape and record the date.
  ⟨.duty, "Two election officers", (.fact "who observed the printing of the tape"), .no, "sign their initials at the bottom of the tape and record the date", [], (.both (.fact "sign their initials at the bottom of the tape") (.fact "record the date")), .review, 307576⟩,
  -- Candidates or their representatives authorized in writing shall be allowed to view the printing of the tape within one half hour before the polls open.
  ⟨.duty, "Candidates or their representatives authorized in writing", .yes, .no, "be allowed to view the printing of the tape within one half hour before the polls open", [], (.fact "be allowed to view the printing of the tape within one half hour before the polls open"), .review, 307577⟩,
  -- 4. The tape shall be posted in a conspicuous place inside the polling place.
  ⟨.duty, "4. The tape", .yes, .no, "be posted in a conspicuous place inside the polling place", [], (.fact "be posted in a conspicuous place inside the polling place"), .review, 307578⟩,
  -- (14) Ifthe Counters Are Not on Zero, Record Information.
  ⟨.statement, "", .yes, .no, "(14) Ifthe Counters Are Not on Zero, Record Information.", [], (.fact "(14) Ifthe Counters Are Not on Zero, Record Information."), .nonoperative, 307579⟩,
  -- If the public counter or any of the vote counters is not on zero, then the number and letter ofthe counter together with the number registered on the counter shall be recorded in the clerk's Election Record and signed by the election officers.
  ⟨.duty, "then the number and letter ofthe counter together with the number registered on the counter", (.fact "If the public counter or any of the vote counters is not on zero"), .no, "be recorded in the clerk's Election Record and signed by the election officers", [], (.fact "be recorded in the clerk's Election Record and signed by the election officers"), .review, 307580⟩,
  -- If any counter cannot be reset to zero on a direct electronic voting machine, the warden shall call a voting machine custodian to service the machine.
  ⟨.ban, "", (.fact "If any counter"), .no, "be reset to zero on a direct electronic voting machine, the warden shall call a voting machine custodian to service the machine", [], (.fact "be reset to zero on a direct electronic voting machine, the warden shall call a voting machine custodian to service the machine"), .review, 307581⟩,
  -- (15) Ballot Box Empty. The warden shall publicly open the ballot box and examine it.
  ⟨.duty, "Ballot Box Empty. The warden", .yes, .no, "publicly open the ballot box and examine it", [], (.fact "publicly open the ballot box and examine it"), .review, 307582⟩,
  -- It shall be shown to be empty and the register set at zero to the satisfaction of all election officers and other persons present.
  ⟨.duty, "It", .yes, .no, "be shown to be empty and the register set at zero to the satisfaction of all election officers and other persons present", [], (.fact "be shown to be empty and the register set at zero to the satisfaction of all election officers and other persons present"), .review, 307583⟩,
  -- The warden shall close and lock the ballot box.
  ⟨.duty, "The warden", .yes, .no, "close and lock the ballot box", [], (.fact "close and lock the ballot box"), .review, 307584⟩,
  -- (16) Election Record. The clerk shall record in the election record:
  ⟨.duty, "Election Record. The clerk", .yes, .no, "record in the election record", [], (.fact "record in the election record"), .review, 307585⟩,
  -- (a) the examination and condition of the ballot box,
  ⟨.statement, "", .yes, .no, "(a) the examination and condition of the ballot box,", [], (.fact "(a) the examination and condition of the ballot box,"), .nonoperative, 307586⟩,
  -- (b) the register number on the ballot box before any ballots are cast, and
  ⟨.statement, "", .yes, .no, "(b) the register number on the ballot box before any ballots are cast, and", [], (.fact "(b) the register number on the ballot box before any ballots are cast, and"), .nonoperative, 307587⟩,
  -- (c) the actual count of the absentee ballots received.
  ⟨.statement, "", .yes, .no, "(c) the actual count of the absentee ballots received.", [], (.fact "(c) the actual count of the absentee ballots received."), .nonoperative, 307588⟩,
  -- (17) Ballot Box Key. The warden shall lock the box and shall give the ballot box key to the police officer.
  ⟨.duty, "Ballot Box Key. The warden", .yes, .no, "lock the box and shall give the ballot box key to the police officer", [], (.both (.fact "lock the box") (.fact "give the ballot box key to the police officer")), .review, 307589⟩,
  -- The officer shall keep the key until the polls close.
  ⟨.duty, "The officer", .yes, .no, "keep the key until the polls close", [], (.fact "keep the key until the polls close"), .draft, 307590⟩
]
def art17475p3 : Array Rule := #[
  -- (18) Ballot Box Locked. The ballot box must remain locked or sealed throughout the day.
  ⟨.duty, "Ballot Box Locked. The ballot box", .yes, .no, "remain locked or sealed throughout the day", [], (.fact "remain locked or sealed throughout the day"), .review, 307591⟩,
  -- (19) Open on Time. The warden shall open the polls on time if necessary materials are available, even if some things usually done beforehand must be done after the polls open.
  ⟨.duty, "Open on Time. The warden", (.fact "if necessary materials are available, even if some things usually done beforehand must be done after the polls open"), .no, "open the polls on time", [], (.fact "open the polls on time"), .review, 307592⟩
]
def art17475 : Article := ⟨17475,"950 CMR 53.02",((art17475p0 ++ art17475p1) ++ (art17475p2 ++ art17475p3))⟩

-- 950 CMR 53.03 https://www.mass.gov/regulations/950-CMR-5300-voting-and-counting-procedures-for-voting-machines
def art17476p0 : Array Rule := #[
  -- (1) Ready Machines for Voting and Declare Polls Open.
  ⟨.statement, "", .yes, .no, "(1) Ready Machines for Voting and Declare Polls Open.", [], (.fact "(1) Ready Machines for Voting and Declare Polls Open."), .nonoperative, 307593⟩,
  -- An election officer shall cut the seal and remove it from the machine if this has not already been done.
  ⟨.duty, "An election officer", (.fact "if this has not already been done"), .no, "cut the seal and remove it from the machine", [], (.fact "cut the seal and remove it from the machine"), .review, 307594⟩,
  -- An election officer shall activate the machine.
  ⟨.duty, "An election officer", .yes, .no, "activate the machine", [], (.fact "activate the machine"), .draft, 307595⟩,
  -- The keys shall be sealed in their proper envelope and the envelope shall be placed in the protective custody of the warden or police officer.
  ⟨.duty, "The keys", .yes, .no, "be sealed in their proper envelope and the envelope shall be placed in the protective custody of the warden or police officer", [], (.fact "be sealed in their proper envelope and the envelope shall be placed in the protective custody of the warden or police officer"), .review, 307596⟩,
  -- The warden shall declare that the polls are open.
  ⟨.duty, "The warden", .yes, .no, "declare that the polls are open", [], (.fact "declare that the polls are open"), .draft, 307597⟩,
  -- (2) Who May Vote. Anyone whose name appears on the voting list shall be qualified to vote.
  ⟨.permission, "Who", .yes, .no, "Vote. Anyone whose name appears on the voting list shall be qualified to vote", [], (.fact "Vote. Anyone whose name appears on the voting list shall be qualified to vote"), .review, 307598⟩,
  -- The election officer shall check the supplementary voting list.
  ⟨.duty, "The election officer", .yes, .no, "check the supplementary voting list", [], (.fact "check the supplementary voting list"), .draft, 307599⟩,
  -- (3) Voter States Name and Address.
  ⟨.statement, "", .yes, .no, "(3) Voter States Name and Address.", [], (.fact "(3) Voter States Name and Address."), .nonoperative, 307600⟩,
  -- The voter must announce his address and name to the election officer in charge of the check-in voting list.
  ⟨.duty, "The voter", .yes, .no, "announce his address and name to the election officer in charge of the check-in voting list", [], (.fact "announce his address and name to the election officer in charge of the check-in voting list"), .review, 307601⟩,
  -- (4) Look for the Name on the Voting List.
  ⟨.statement, "", .yes, .no, "(4) Look for the Name on the Voting List.", [], (.fact "(4) Look for the Name on the Voting List."), .nonoperative, 307602⟩,
  -- The election officer shall find the name and shall repeat it loudly and clearly.
  ⟨.duty, "The election officer", .yes, .no, "find the name and shall repeat it loudly and clearly", [], (.both (.fact "find the name") (.fact "repeat it loudly and clearly")), .review, 307603⟩,
  -- If it is a primary, the officer shall announce the party as well.
  ⟨.duty, "the officer", (.fact "If it is a primary"), .no, "announce the party as well", [], (.fact "announce the party as well"), .draft, 307604⟩,
  -- (5) Name Dropped or Listed Incorrectly.
  ⟨.statement, "", .yes, .no, "(5) Name Dropped or Listed Incorrectly.", [], (.fact "(5) Name Dropped or Listed Incorrectly."), .nonoperative, 307605⟩,
  -- (a) Procedure. If the name, address, or party enrollment of a person claiming the right to vote does not appear on the voting list or is listed incorrectly, the presiding officer must communicate with the office of the registrars of voters to ascertain whether the person is entitled to vote.
  ⟨.duty, "Procedure. address, or party enrollment of a person claiming the right to vote does not appear on the voting list or is listed incorrectly, the presiding officer", (.fact "If the name"), .no, "communicate with the office of the registrars of voters to ascertain whether the person is entitled to vote", [], (.fact "communicate with the office of the registrars of voters to ascertain whether the person is entitled to vote"), .review, 307606⟩,
  -- If the presiding officer or the registrars determine that the person is entitled to vote, the presiding officer shall complete the proper certificate, attach it to the voting list, and allow the voter to vote.
  ⟨.right, "", (.fact "If the presiding officer or the registrars determine that the person"), .no, "vote, the presiding officer shall complete the proper certificate, attach it to the voting list, and allow the voter to vote", [], (.fact "vote, the presiding officer shall complete the proper certificate, attach it to the voting list, and allow the voter to vote"), .review, 307607⟩,
  -- If the presiding officer or the registrars are unable to make this determination, the presiding officer shall direct the person to the registrars' officer.
  ⟨.duty, "the presiding officer", (.fact "If the presiding officer or the registrars are unable to make this determination"), .no, "direct the person to the registrars' officer", [], (.fact "direct the person to the registrars' officer"), .review, 307608⟩,
  -- If the registrars then determine that the person is entitled to vote,thepersonmay vote there immediately by absentee ballot, or may return with the certificate to vote at the polling place.
  ⟨.right, "", (.fact "If the registrars then determine that the person"), .no, "vote,thepersonmay vote there immediately by absentee ballot, or may return with the certificate to vote at the polling place", [], (.fact "vote,thepersonmay vote there immediately by absentee ballot, or may return with the certificate to vote at the polling place"), .review, 307609⟩,
  -- The registrars or their agents shall orally inform each such person at their office of the opportunityto vote there.
  ⟨.duty, "The registrars or their agents", .yes, .no, "orally inform each such person at their office of the opportunityto vote there", [], (.fact "orally inform each such person at their office of the opportunityto vote there"), .draft, 307610⟩,
  -- Ifa voter at a primary proves under 950 CMR 53.03 that his or her party enrollment is listed incorrectly, the voter shall be allowed to vote in the correct party's primary.
  ⟨.duty, "Ifa voter at a primary proves under 950 CMR 53.03", (.fact "that his or her party enrollment is listed incorrectly, the voter"), .no, "be allowed to vote in the correct party's primary", [], (.fact "be allowed to vote in the correct party's primary"), .review, 307611⟩,
  -- Whenever a person is allowed to vote under 950 CMR 53.03(5) and M.G.L. c. 51, § 59, the registrars shall add the current name, address and previously established party enrollment of that person to the register of voters, without requiring further action by the person.
  ⟨.duty, "§ 59, the registrars", (.fact "Whenever a person is allowed to vote under 950 CMR 53.03(5) and M.G.L. c. 51"), .no, "add the current name, address and previously established party enrollment of that person to the register of voters, without requiring further action by the person", [], (.fact "add the current name, address and previously established party enrollment of that person to the register of voters, without requiring further action by the person"), .review, 307612⟩,
  -- If the name, address, or partyenrollment ofa person claiming the right to vote appears on the voting list as an inactive voter, the presiding officer shall allow such inactive voter to vote upon written affirmation by the inactive voter of his current and continuous residence in the municipality, (or, at a state primary or state election, residence in the municipalitywithintheprevious six months,) signed under the penalties of perjury.
  ⟨.duty, "address, or partyenrollment ofa person claiming the right to vote appears on the voting list as an inactive voter, the presiding officer", (.both (.fact "If the name") (.fact "upon written affirmation by the inactive voter of his current and continuous residence in the municipality, (or, at a state primary or state election, residence in the municipalitywithintheprevious six months,) signed under the penalties of perjury")), .no, "allow such inactive voter to vote", [], (.fact "allow such inactive voter to vote"), .review, 307613⟩,
  -- Such written affirmation shall be attached to and be considered part of the voting list, returned and preserved therewith, and such inactive voter shall be restored to the active voting list at his current residence, without requiring further action by the person.
  ⟨.duty, "Such written affirmation", .yes, .no, "be attached to and be considered part of the voting list, returned and preserved therewith, and such inactive voter shall be restored to the active voting list at his current residence, without requiring further action by the person", [], (.fact "be attached to and be considered part of the voting list, returned and preserved therewith, and such inactive voter shall be restored to the active voting list at his current residence, without requiring further action by the person"), .review, 307614⟩,
  -- (b) Standard. The registrars must determine persons to be entitled to vote under 950 CMR 53.03 and M.G.L. c. 51, § 59 whenever such persons have registered to vote inthat cityor town in the past and affirm in writing, signed under the penalties of perjury, that they have continuously resided in the city or town (or, at a state primary or election, resided in the community within the past six months,) unless the registrars affirmatively establish, by evidence other than failure to respond to the street listing under M.G.L. c. 51, § 4, or failure to respond to a notice under M.G.L. c. 51, § 37, that the person has not in fact continuously resided in that city or town, (or, at a state primary or election, resided in the city or town within the past six months.) The written affirmation shall be on a form which must be available at the polling place stating: "I am currently a legal resident of (city or town), and have continuously been a legal resident here since (last date of ascertained registration).
  ⟨.duty, "Standard. The registrars", (.fact "whenever such persons have registered to vote inthat cityor town in the past and affirm in writing, signed under the penalties of perjury, that they have continuously resided in the city or town (or, at a state primary or election, resided in the community within the past six months,) unless the registrars affirmatively establish, by evidence other than failure to respond to the street listing under M.G.L. c. 51, § 4, or failure to respond to a notice under M.G.L. c. 51, § 37, that the person has not in fact continuously resided in that city or town, (or, at a state primary or election, resided in the city or town within the past six months.) The written affirmation shall be on a form which must be available at the polling place stating: \"I am currently a legal resident of (city or town), and have continuously been a legal resident here since (last date of ascertained registration)"), .no, "determine persons to be entitled to vote under 950 CMR 53.03 and M.G.L. c. 51, § 59", [], (.fact "determine persons to be entitled to vote under 950 CMR 53.03 and M.G.L. c. 51, § 59"), .review, 307615⟩,
  -- Signed under the penalties of perjury." For the purpose of ascertaining past registration, the registrars must checkall available records for at least the previous three years.
  ⟨.duty, "Signed under the penalties of perjury.\" For the purpose of ascertaining past registration, the registrars", .yes, .no, "checkall available records for at least the previous three years", [], (.fact "checkall available records for at least the previous three years"), .draft, 307616⟩
]
def art17476p1 : Array Rule := #[
  -- If the inactive voter has moved within the city or town, the voter will write the address at which he or she last registered to vote, as wellas his or her current address.
  ⟨.procedure, "the voter", (.fact "If the inactive voter has moved within the city or town"), .no, "write the address at which he or she last registered to vote, as wellas his or her current address", [], (.fact "write the address at which he or she last registered to vote, as wellas his or her current address"), .review, 307617⟩,
  -- The inactive voter will vote at the polling place which corresponds to his or her address as it appears on the inactive voting list.
  ⟨.procedure, "The inactive voter", .yes, .no, "vote at the polling place which corresponds to his or her address as it appears on the inactive voting list", [], (.fact "vote at the polling place which corresponds to his or her address as it appears on the inactive voting list"), .review, 307618⟩,
  -- After the election, if the voter has moved within the cityor town, the voter shallbe restored to the active voting list at his or her current address, without requiring further action by the person.
  ⟨.statement, "", .yes, .no, "After the election, if the voter has moved within the cityor town, the voter shallbe restored to the active voting list at his or her current address, without requiring further action by the person.", [], (.fact "After the election, if the voter has moved within the cityor town, the voter shallbe restored to the active voting list at his or her current address, without requiring further action by the person."), .nonoperative, 307619⟩,
  -- All inactive voters shall be asked to show suitable identification showing their name and current address.
  ⟨.duty, "All inactive voters", .yes, .no, "be asked to show suitable identification showing their name and current address", [], (.fact "be asked to show suitable identification showing their name and current address"), .review, 307620⟩,
  -- Inactive voters who fail to show suitable identification must be allowed to vote.
  ⟨.duty, "Inactive voters", (.fact "who fail to show suitable identification"), .no, "be allowed to vote", [], (.fact "be allowed to vote"), .review, 307621⟩,
  -- However, an election officer shall, and any other person may, challenge their right to vote under M.G.L. c. 54, § 85 and 950 CMR 53.03(19).
  ⟨.duty, "However, an election officer", .yes, .no, "and any other person may, challenge their right to vote under M.G.L. c. 54, § 85 and 950 CMR 53.03(19)", [], (.fact "and any other person may, challenge their right to vote under M.G.L. c. 54, § 85 and 950 CMR 53.03(19)"), .review, 307622⟩,
  -- For the purpose of 950 CMR 53.03(5)(b) suitable identification shall be defined in 950 CMR 53.03(5B).
  ⟨.duty, "For the purpose of 950 CMR 53.03(5)(b) suitable identification", .yes, .no, "be defined in 950 CMR 53.03(5B)", [], (.fact "be defined in 950 CMR 53.03(5B)"), .review, 307623⟩,
  -- (c) Communications. To carry out the communications required by 950 CMR 53.03 and M.G.L. c. 51, § 59, a properly functioning telephone or other equivalent communications, and a sufficient supply of blank certificate forms, must be immediately available to the presiding officer at every polling place.
  ⟨.duty, "Communications. To carry out the communications required by 950 CMR 53.03 and M.G.L. c. 51, § 59, a properly functioning telephone or other equivalent communications, and a sufficient supply of blank certificate forms", .yes, .no, "be immediately available to the presiding officer at every polling place", [], (.fact "be immediately available to the presiding officer at every polling place"), .review, 307624⟩,
  -- At the registrars' office, at least one properly functioning telephone line for every 10,000 registered voters or fraction thereof in the city or town (including lines entering a main city or town switchboard and connection to the required number of lines in the registrars' office), or other equivalent communications, and sufficient personnel available to staff them continuously, must be available for incoming calls throughout the time when polls are open.
  ⟨.duty, "At the registrars' office, at least one properly functioning telephone line for every 10,000 registered voters or fraction thereof in the city or town (including lines entering a main city or town switchboard and connection to the required number of lines in the registrars' office), or other equivalent communications, and sufficient personnel available to staff them continuously", (.fact "when polls are open"), .no, "be available for incoming calls throughout the time", [], (.fact "be available for incoming calls throughout the time"), .review, 307625⟩,
  -- (5A) Escrow ballots. A person claiming the right to vote in a precinct, but who is not allowed to vote for any reason, must be allowed to mark an escrow ballot.
  ⟨.duty, "Escrow ballots. A person claiming the right to vote in a precinct, but", (.fact "who is not allowed to vote for any reason"), .no, "be allowed to mark an escrow ballot", [], (.fact "be allowed to mark an escrow ballot"), .review, 307626⟩,
  -- Such persons include, but are not limited to, persons who are determined not to be entitled to vote under the certificate procedure of M.G.L. c. 51, § 59 and 950 CMR 53.03(5), voters whose names are already checked on the voting list as having voted, and voters who claim their recorded party enrollment is incorrect, thereby preventing their voting in a party primary.
  ⟨.inclusion, "Such persons", .yes, .no, "but are not limited to, persons who are determined not to be entitled to vote under the certificate procedure of M.G.L. c. 51, § 59 and 950 CMR 53.03(5), voters whose names are already checked on the voting list as having voted, and voters who claim their recorded party enrollment is incorrect, thereby preventing their voting in a party primary", [], (.fact "but are not limited to, persons who are determined not to be entitled to vote under the certificate procedure of M.G.L. c. 51, § 59 and 950 CMR 53.03(5), voters whose names are already checked on the voting list as having voted, and voters who claim their recorded party enrollment is incorrect, thereby preventing their voting in a party primary"), .review, 307627⟩,
  -- An election officer shall orally inform every such person of his right to mark an escrow ballot, of the procedure for doing so, and of the fact that the escrow ballot will not be counted unless the outcome issufficientlyclose and the person is later determined to be entitled to vote;
  ⟨.duty, "An election officer", .yes, (.fact "unless the outcome issufficientlyclose and the person is later determined to be entitled to vote"), "orally inform every such person of his right to mark an escrow ballot, of the procedure for doing so, and of the fact that the escrow ballot will not be counted", [], (.fact "orally inform every such person of his right to mark an escrow ballot, of the procedure for doing so, and of the fact that the escrow ballot will not be counted"), .review, 307628⟩,
  -- in thecaseof such persons determined at the polling place not to be entitled to vote under the certificate procedure, the election officer shall also inform such persons of their option to go to the registrars' office and to vote there under the certificate procedure if determined to be entitled to vote, otherwise to mark an escrow ballot there.
  ⟨.duty, "in thecaseof such persons determined at the polling place not to be entitled to vote under the certificate procedure, the election officer", (.fact "if determined to be entitled to vote, otherwise to mark an escrow ballot there"), .no, "also inform such persons of their option to go to the registrars' office and to vote there under the certificate procedure", [], (.fact "also inform such persons of their option to go to the registrars' office and to vote there under the certificate procedure"), .review, 307629⟩,
  -- In all cases, escrow ballots shall be marked according to the following procedure.
  ⟨.duty, "In all cases, escrow ballots", .yes, .no, "be marked according to the following procedure", [], (.fact "be marked according to the following procedure"), .review, 307630⟩,
  -- An election officer shall write the word "escrow" on the back of a ballot, and the person shall add his or her name and address.
  ⟨.duty, "An election officer", .yes, .no, "write the word \"escrow\" on the back of a ballot, and the person shall add his or her name and address", [], (.fact "write the word \"escrow\" on the back of a ballot, and the person shall add his or her name and address"), .review, 307631⟩,
  -- The election officer shall administer to the person the challenged voter's oath in 950 CMR 53.03(19)(c).
  ⟨.duty, "The election officer", .yes, .no, "administer to the person the challenged voter's oath in 950 CMR 53.03(19)(c)", [], (.fact "administer to the person the challenged voter's oath in 950 CMR 53.03(19)(c)"), .review, 307632⟩,
  -- The person shall mark the ballot as usual, but it shall not be cast in the ballot box.
  ⟨.duty, "The person", .yes, .no, "mark the ballot as usual, but it shall not be cast in the ballot box", [], (.fact "mark the ballot as usual, but it shall not be cast in the ballot box"), .review, 307633⟩,
  -- An election officer shall instead place it in an envelope marked "escrow ballots," and shall note the event in the clerk's election record.
  ⟨.duty, "An election officer", .yes, .no, "instead place it in an envelope marked \"escrow ballots,\" and shall note the event in the clerk's election record", [], (.both (.fact "instead place it in an envelope marked \"escrow ballots,\"") (.fact "note the event in the clerk's election record")), .review, 307634⟩,
  -- (5B) Identification. If so authorized by the city or town clerk or registrars of voters, an election officer may request anyvoter to present written identification.
  ⟨.permission, "Identification. an election officer", (.fact "If so authorized by the city or town clerk or registrars of voters"), .no, "request anyvoter to present written identification", [], (.fact "request anyvoter to present written identification"), .review, 307635⟩,
  -- Such requests shall not discriminate in any way, but shall be entirely random, consistent, or based on reasonable suspicion.
  ⟨.ban, "Such requests", .yes, .no, "discriminate in any way, but shall be entirely random, consistent, or based on reasonable suspicion", [], (.fact "discriminate in any way, but shall be entirely random, consistent, or based on reasonable suspicion"), .review, 307636⟩,
  -- For the purpose of 950 CMR 53.03(5B), of M.G.L. c. 54, § 76B, and of 950 CMR 53.03(5)(b), suitable written identification includes a driver's license, recent utility bill, rent receipt on a landlord's printed letterhead, lease, duplicate copy of a voter registration affidavit, or any other printed identification which contains the voter's name and address.
  ⟨.purpose, "For the", .yes, .no, "950 CMR 53.03(5B), of M.G.L. c. 54, § 76B, and of 950 CMR 53.03(5)(b), suitable written identification includes a driver's license, recent utility bill, rent receipt on a landlord's printed letterhead, lease, duplicate copy of a voter registration affidavit, or any other printed identification which contains the voter's name and address", [], (.fact "950 CMR 53.03(5B), of M.G.L. c. 54, § 76B, and of 950 CMR 53.03(5)(b), suitable written identification includes a driver's license, recent utility bill, rent receipt on a landlord's printed letterhead, lease, duplicate copy of a voter registration affidavit, or any other printed identification which contains the voter's name and address"), .review, 307637⟩,
  -- If voters fail to present suitable written identification when so requested, they must still be allowed to vote, but an election officer or any other person may challenge their right to vote under M.G.L. c. 54, § 85 and 950 CMR 53.03(23).
  ⟨.duty, "they", (.fact "If voters fail to present suitable written identification when so requested"), .no, "still be allowed to vote, but an election officer or any other person may challenge their right to vote under M.G.L. c. 54, § 85 and 950 CMR 53.03(23)", [], (.fact "still be allowed to vote, but an election officer or any other person may challenge their right to vote under M.G.L. c. 54, § 85 and 950 CMR 53.03(23)"), .review, 307638⟩,
  -- (6) Mark the Voting List. The election officer shall check the voter's name by marking it on the voting list.
  ⟨.duty, "Mark the Voting List. The election officer", .yes, .no, "check the voter's name by marking it on the voting list", [], (.fact "check the voter's name by marking it on the voting list"), .review, 307639⟩,
  -- Ina primary, the voter shall vote on the ballot of the party in which he is enrolled.
  ⟨.duty, "Ina primary, the voter", .yes, .no, "vote on the ballot of the party in which he is enrolled", [], (.fact "vote on the ballot of the party in which he is enrolled"), .draft, 307640⟩
]
def art17476p2 : Array Rule := #[
  -- An unenrolled voter may choose to vote on the ballot ofany party.
  ⟨.permission, "An unenrolled voter", .yes, .no, "choose to vote on the ballot ofany party", [], (.fact "choose to vote on the ballot ofany party"), .draft, 307641⟩,
  -- The election officers shall ask unenrolled voters in which party they choose to enroll.
  ⟨.duty, "The election officers", .yes, .no, "ask unenrolled voters in which party they choose to enroll", [], (.fact "ask unenrolled voters in which party they choose to enroll"), .draft, 307642⟩,
  -- The officer shallmark a D(Democratic) or R (Republican) next to the names of unenrolled voters when they indicate a party preference.
  ⟨.statement, "", .yes, .no, "The officer shallmark a D(Democratic) or R (Republican) next to the names of unenrolled voters when they indicate a party preference.", [], (.fact "The officer shallmark a D(Democratic) or R (Republican) next to the names of unenrolled voters when they indicate a party preference."), .nonoperative, 307643⟩,
  -- At a presidential primary, election officers shall explain to voters who inquire that they may change their enrollment after voting by filling out a card available at the polls, which must be transmitted to the city or town clerk.
  ⟨.duty, "At a presidential primary, election officers", .yes, .no, "explain to voters who inquire that they may change their enrollment after voting by filling out a card available at the polls, which must be transmitted to the city or town clerk", [], (.fact "explain to voters who inquire that they may change their enrollment after voting by filling out a card available at the polls, which must be transmitted to the city or town clerk"), .review, 307644⟩,
  -- (7) Voter's Certificate. Anelectionofficer shall hand the voter a numbered voting authority certificate.
  ⟨.duty, "Voter's Certificate. Anelectionofficer", .yes, .no, "hand the voter a numbered voting authority certificate", [], (.fact "hand the voter a numbered voting authority certificate"), .review, 307645⟩,
  -- (8) Direct Voter to Machines. The election officer shall direct the voter to the proper machine.
  ⟨.duty, "Direct Voter to Machines. The election officer", .yes, .no, "direct the voter to the proper machine", [], (.fact "direct the voter to the proper machine"), .review, 307646⟩,
  -- The voter shall give his voting authority certificate to the election officer, who shall deposit it in the container provided.
  ⟨.duty, "The voter", .yes, .no, "give his voting authority certificate to the election officer, who shall deposit it in the container provided", [], (.fact "give his voting authority certificate to the election officer, who shall deposit it in the container provided"), .review, 307647⟩,
  -- If the machine contains ballot labels for both parties in a primary, the officer shall set the primary lever to the proper party.
  ⟨.duty, "the officer", (.fact "If the machine contains ballot labels for both parties in a primary"), .no, "set the primary lever to the proper party", [], (.fact "set the primary lever to the proper party"), .draft, 307648⟩,
  -- The officer shall press the entrance button to the machine.
  ⟨.duty, "The officer", .yes, .no, "press the entrance button to the machine", [], (.fact "press the entrance button to the machine"), .draft, 307649⟩,
  -- The officer shall then allow the voter to enter the machine booth, close the curtain, and vote.
  ⟨.duty, "The officer", .yes, .no, "then allow the voter to enter the machine booth, close the curtain, and vote", [], (.fact "then allow the voter to enter the machine booth, close the curtain, and vote"), .review, 307650⟩,
  -- The curtain may be manually closed.
  ⟨.permission, "The curtain", .yes, .no, "be manually closed", [], (.fact "be manually closed"), .review, 307651⟩,
  -- (9) One Person Per Voting Machine.
  ⟨.statement, "", .yes, .no, "(9) One Person Per Voting Machine.", [], (.fact "(9) One Person Per Voting Machine."), .nonoperative, 307652⟩,
  -- Only one person shall be allowed in a voting machine booth except whenassistance is provided to a physically disabled or blind person or to a voter who cannot read or who cannot read English.
  ⟨.duty, "Only one person", .yes, (.fact "except whenassistance is provided to a physically disabled or blind person or to a voter who cannot read or who cannot read English"), "be allowed in a voting machine booth", [], (.fact "be allowed in a voting machine booth"), .review, 307653⟩,
  -- (10) Time Allowed. Voters shallbe allowed five minutes to vote if others are in line and ten minutes if there are no voters waiting.
  ⟨.statement, "", .yes, .no, "(10) Time Allowed. Voters shallbe allowed five minutes to vote if others are in line and ten minutes if there are no voters waiting.", [], (.fact "(10) Time Allowed. Voters shallbe allowed five minutes to vote if others are in line and ten minutes if there are no voters waiting."), .nonoperative, 307654⟩,
  -- If a line of voters forms, this rule should be equally enforced.
  ⟨.procedure, "this rule", (.fact "If a line of voters forms"), .no, "be equally enforced", [], (.fact "be equally enforced"), .review, 307655⟩,
  -- If there is no line, election officers may be more lenient.
  ⟨.permission, "election officers", (.fact "If there is no line"), .no, "be more lenient", [], (.fact "be more lenient"), .review, 307656⟩,
  -- (11) Instruction and Assistance to Voters.
  ⟨.statement, "", .yes, .no, "(11) Instruction and Assistance to Voters.", [], (.fact "(11) Instruction and Assistance to Voters."), .nonoperative, 307657⟩,
  -- (a) Instruct Voters. An election official may answer questions and instruct the voter on the proper method of voting by machine.
  ⟨.permission, "Instruct Voters. An election official", .yes, .no, "answer questions and instruct the voter on the proper method of voting by machine", [], (.fact "answer questions and instruct the voter on the proper method of voting by machine"), .review, 307658⟩,
  -- Election officers shall use a voting machine or the demonstration model to illustrate voting on the machine and shall direct voters to the specimen ballots.
  ⟨.duty, "Election officers", .yes, .no, "use a voting machine or the demonstration model to illustrate voting on the machine and shall direct voters to the specimen ballots", [], (.both (.fact "use a voting machine or the demonstration model to illustrate voting on the machine") (.fact "direct voters to the specimen ballots")), .review, 307659⟩,
  -- (b) Instruction is Different From Assistance.
  ⟨.statement, "", .yes, .no, "(b) Instruction is Different From Assistance.", [], (.fact "(b) Instruction is Different From Assistance."), .nonoperative, 307660⟩,
  -- Instruction shall consist of informing the voter on the proper method of voting by machine;
  ⟨.construction, "Instruction", .yes, .no, "consist of informing the voter on the proper method of voting by machine", [], (.fact "consist of informing the voter on the proper method of voting by machine"), .review, 307661⟩,
  -- assistance shall consist of actually voting for thevoter.
  ⟨.construction, "assistance", .yes, .no, "consist of actually voting for thevoter", [], (.fact "consist of actually voting for thevoter"), .review, 307662⟩,
  -- Except as the law permits, a voter must vote himself.
  ⟨.duty, "a voter", .yes, (.fact "Except as the law permits"), "vote himself", [], (.fact "vote himself"), .draft, 307663⟩,
  -- (c) Assistance to Voter. If a voter asks for assistance in voting due to blindness, physical disability, or inability to read or to read English, he shallbe assisted bya person of his own choice or if he desires instead by two election officers of different parties.
  ⟨.statement, "", .yes, .no, "(c) Assistance to Voter. If a voter asks for assistance in voting due to blindness, physical disability, or inability to read or to read English, he shallbe assisted bya person of his own choice or if he desires instead by two election officers of different parties.", [], (.fact "(c) Assistance to Voter. If a voter asks for assistance in voting due to blindness, physical disability, or inability to read or to read English, he shallbe assisted bya person of his own choice or if he desires instead by two election officers of different parties."), .nonoperative, 307664⟩
]
def art17476p3 : Array Rule := #[
  -- (d) Do Not Influence Voter. Election officers shall not in any manner request or seek to persuade or influence any voter to vote for or against any person or political party or ballot question.
  ⟨.ban, "Do Not Influence Voter. Election officers", .yes, .no, "in any manner request or seek to persuade or influence any voter to vote for or against any person or political party or ballot question", [], (.fact "in any manner request or seek to persuade or influence any voter to vote for or against any person or political party or ballot question"), .review, 307665⟩,
  -- (12) If a Voter Requests Instruction or Assistance After Entering the Voting Machine Booth.
  ⟨.statement, "", .yes, .no, "(12) If a Voter Requests Instruction or Assistance After Entering the Voting Machine Booth.", [], (.fact "(12) If a Voter Requests Instruction or Assistance After Entering the Voting Machine Booth."), .nonoperative, 307666⟩,
  -- If a voter requests instruction or assistance after entering the voting machine booth two election officers of different political parties may instruct or assist the voter in the voting booth.
  ⟨.permission, "", (.fact "If a voter requests instruction or assistance after entering the voting machine booth two election officers of different political parties"), .no, "instruct or assist the voter in the voting booth", [], (.fact "instruct or assist the voter in the voting booth"), .review, 307667⟩,
  -- (13) Voting Machine Problems. If a voter reports a problem with the machine, two election officers, one representing each party, shall check the machine and attempt to assist the voter in casting his vote.
  ⟨.duty, "Voting Machine Problems. two election officers, one representing each party", (.fact "If a voter reports a problem with the machine"), .no, "check the machine and attempt to assist the voter in casting his vote", [], (.fact "check the machine and attempt to assist the voter in casting his vote"), .review, 307668⟩,
  -- If he has inadvertently opened a write-in slot and the election officers can determine that no write-in vote has been cast, he may be allowed to use another machine.
  ⟨.permission, "he", (.fact "If he has inadvertently opened a write-in slot and the election officers can determine that no write-in vote has been cast"), .no, "be allowed to use another machine", [], (.fact "be allowed to use another machine"), .review, 307669⟩,
  -- The event shall be recorded in the Clerk's Election Record.
  ⟨.duty, "The event", .yes, .no, "be recorded in the Clerk's Election Record", [], (.fact "be recorded in the Clerk's Election Record"), .review, 307670⟩,
  -- (14) Voting Machine Failure. (a) Call Voting Machine Custodian.
  ⟨.statement, "", .yes, .no, "(14) Voting Machine Failure. (a) Call Voting Machine Custodian.", [], (.fact "(14) Voting Machine Failure. (a) Call Voting Machine Custodian."), .nonoperative, 307671⟩,
  -- If the voting machine is not operating properly, it shall immediately be taken out of service, and the warden shall call the voting machine custodian.
  ⟨.duty, "it", (.fact "If the voting machine is not operating properly"), .no, "immediately be taken out of service, and the warden shall call the voting machine custodian", [], (.fact "immediately be taken out of service, and the warden shall call the voting machine custodian"), .review, 307672⟩,
  -- Election officers shall not try to solve the problem themselves.
  ⟨.ban, "Election officers", .yes, .no, "try to solve the problem themselves", [], (.fact "try to solve the problem themselves"), .draft, 307673⟩,
  -- Two election officers each representing a different partyshallbe present while the custodian is repairing the machine.
  ⟨.statement, "", .yes, .no, "Two election officers each representing a different partyshallbe present while the custodian is repairing the machine.", [], (.fact "Two election officers each representing a different partyshallbe present while the custodian is repairing the machine."), .nonoperative, 307674⟩,
  -- These officers must fill out and sign a certificate of voting machine failure.
  ⟨.duty, "These officers", .yes, .no, "fill out and sign a certificate of voting machine failure", [], (.fact "fill out and sign a certificate of voting machine failure"), .review, 307675⟩,
  -- (b) Certificate of Voting Machine Failure.
  ⟨.statement, "", .yes, .no, "(b) Certificate of Voting Machine Failure.", [], (.fact "(b) Certificate of Voting Machine Failure."), .nonoperative, 307676⟩,
  -- A certificate shall contain the following information: 1.
  ⟨.duty, "A certificate", .yes, .no, "contain the following information: 1", [], (.fact "contain the following information: 1"), .review, 307677⟩,
  -- The reason for the failure (according to the custodian) 2.
  ⟨.statement, "", .yes, .no, "The reason for the failure (according to the custodian) 2.", [], (.fact "The reason for the failure (according to the custodian) 2."), .nonoperative, 307678⟩,
  -- That a custodian repaired the machine 3.
  ⟨.statement, "", .yes, .no, "That a custodian repaired the machine 3.", [], (.fact "That a custodian repaired the machine 3."), .nonoperative, 307679⟩,
  -- The number of the machine 4. The number of votes which should be subtracted from the public counter due to the failure.
  ⟨.procedure, "The number of the machine 4. The number of votes", (.fact "which"), .no, "be subtracted from the public counter due to the failure", [], (.fact "be subtracted from the public counter due to the failure"), .review, 307680⟩,
  -- (The custodian shall indicate how many.) This certificate must be preserved with the election records, and the details of the event recorded in the clerk's Election Record.
  ⟨.duty, "(The custodian", .yes, .no, "indicate how many.) This certificate must be preserved with the election records, and the details of the event recorded in the clerk's Election Record", [], (.fact "indicate how many.) This certificate must be preserved with the election records, and the details of the event recorded in the clerk's Election Record"), .review, 307681⟩,
  -- (c) Election Officers Sign Order When Machine is Placed Out of Service.
  ⟨.statement, "", .yes, .no, "(c) Election Officers Sign Order When Machine is Placed Out of Service.", [], (.fact "(c) Election Officers Sign Order When Machine is Placed Out of Service."), .nonoperative, 307682⟩,
  -- If the machine cannot be put back into working order, it shall be placed out of service for that election and a statement that the machine is out of order shall be signed by the election officers and filed with the election returns.
  ⟨.ban, "", (.fact "If the machine"), .no, "be put back into working order, it shall be placed out of service for that election and a statement that the machine is out of order shall be signed by the election officers and filed with the election returns", [], (.fact "be put back into working order, it shall be placed out of service for that election and a statement that the machine is out of order shall be signed by the election officers and filed with the election returns"), .review, 307683⟩,
  -- (d) Use Absentee Ballots if Machine Fails.
  ⟨.statement, "", .yes, .no, "(d) Use Absentee Ballots if Machine Fails.", [], (.fact "(d) Use Absentee Ballots if Machine Fails."), .nonoperative, 307684⟩,
  -- If all voting machines at the polling place fail to operate at any given time, the warden must continue to allow voters to vote using the supply of absentee ballots provided.
  ⟨.duty, "the warden", (.fact "If all voting machines at the polling place fail to operate at any given time"), .no, "continue to allow voters to vote using the supply of absentee ballots provided", [], (.fact "continue to allow voters to vote using the supply of absentee ballots provided"), .draft, 307685⟩,
  -- The warden shall write the words "Cast due to machine failure" on each absentee ballot prior to giving it to the voter.
  ⟨.duty, "The warden", .yes, .no, "write the words \"Cast due to machine failure\" on each absentee ballot prior to giving it to the voter", [], (.fact "write the words \"Cast due to machine failure\" on each absentee ballot prior to giving it to the voter"), .draft, 307686⟩,
  -- These ballots shall be placed in the ballot box and counted along with other absentee ballots.
  ⟨.duty, "These ballots", .yes, .no, "be placed in the ballot box and counted along with other absentee ballots", [], (.fact "be placed in the ballot box and counted along with other absentee ballots"), .review, 307687⟩,
  -- As soon as the voting machines are returned to service, use of the absentee ballots shall be discontinued.
  ⟨.duty, "As soon as the voting machines are returned to service, use of the absentee ballots", .yes, .no, "be discontinued", [], (.fact "be discontinued"), .review, 307688⟩
]
def art17476p4 : Array Rule := #[
  -- The details of this event must be recorded in the clerk's Election Record.
  ⟨.duty, "The details of this event", .yes, .no, "be recorded in the clerk's Election Record", [], (.fact "be recorded in the clerk's Election Record"), .review, 307689⟩,
  -- (15) Write-ins. A voter may cast a write-in or sticker vote in the space provided, for a candidate whose name does not appear on the ballot labels for that office.
  ⟨.permission, "Write-ins. A voter", .yes, .no, "cast a write-in or sticker vote in the space provided, for a candidate whose name does not appear on the ballot labels for that office", [], (.fact "cast a write-in or sticker vote in the space provided, for a candidate whose name does not appear on the ballot labels for that office"), .review, 307690⟩,
  -- (16) Push Handle to Record Vote. The voter shall register his vote by:
  ⟨.duty, "Push Handle to Record Vote. The voter", .yes, .no, "register his vote by", [], (.fact "register his vote by"), .review, 307691⟩,
  -- (a) pushing the handle to open the curtains on an AVM machine;
  ⟨.statement, "", .yes, .no, "(a) pushing the handle to open the curtains on an AVM machine;", [], (.fact "(a) pushing the handle to open the curtains on an AVM machine;"), .nonoperative, 307692⟩,
  -- (b) pushing the red voting switch to open the curtains on a Shoup machine or manually opening the curtains;
  ⟨.statement, "", .yes, .no, "(b) pushing the red voting switch to open the curtains on a Shoup machine or manually opening the curtains;", [], (.fact "(b) pushing the red voting switch to open the curtains on a Shoup machine or manually opening the curtains;"), .nonoperative, 307693⟩,
  -- (c) pushing the "vote" button on a direct electronic machine.
  ⟨.statement, "", .yes, .no, "(c) pushing the \"vote\" button on a direct electronic machine.", [], (.fact "(c) pushing the \"vote\" button on a direct electronic machine."), .nonoperative, 307694⟩,
  -- (17) Number of Voters Allowed. When all the votingmachines are filled, no more voters thantwice the number of voting machines provided shall be permitted inside the guard rail.
  ⟨.duty, "Number of Voters Allowed. no more voters thantwice the number of voting machines provided", (.fact "When all the votingmachines are filled"), .no, "be permitted inside the guard rail", [], (.fact "be permitted inside the guard rail"), .review, 307695⟩,
  -- (18) Candidates' and Their Workers' Rights and Restrictions.
  ⟨.statement, "", .yes, .no, "(18) Candidates' and Their Workers' Rights and Restrictions.", [], (.fact "(18) Candidates' and Their Workers' Rights and Restrictions."), .nonoperative, 307696⟩,
  -- (a) Observers. To achieve the legal requirement that the election be held in public view, observers shall be allowed inside the polling place, outside the guard rail, unless they are disorderly or obstruct the access of voters.
  ⟨.duty, "Observers. To achieve the legal requirement", (.fact "that the election be held in public view, observers"), (.fact "unless they are disorderly or obstruct the access of voters"), "be allowed inside the polling place, outside the guard rail", [], (.fact "be allowed inside the polling place, outside the guard rail"), .review, 307697⟩,
  -- They may keep notes including marked voting lists.
  ⟨.permission, "They", .yes, .no, "keep notes including marked voting lists", [], (.fact "keep notes including marked voting lists"), .review, 307698⟩,
  -- If there are so many observers in the polling place that they obstruct voters, they may be asked to cooperate in collecting information.
  ⟨.permission, "they", (.fact "If there are so many observers in the polling place that they obstruct voters"), .no, "be asked to cooperate in collecting information", [], (.fact "be asked to cooperate in collecting information"), .review, 307699⟩,
  -- The warden may exclude from the polling place any person who is disorderly or who obstructs the access of voters.
  ⟨.permission, "The warden", .yes, .no, "exclude from the polling place any person who is disorderly or who obstructs the access of voters", [], (.fact "exclude from the polling place any person who is disorderly or who obstructs the access of voters"), .review, 307700⟩,
  -- (b) Voting Machines Clear of Campaign Literature.
  ⟨.statement, "", .yes, .no, "(b) Voting Machines Clear of Campaign Literature.", [], (.fact "(b) Voting Machines Clear of Campaign Literature."), .nonoperative, 307701⟩,
  -- Election officers shall check the voting machines regularly to see that no one has left any literature in the booth.
  ⟨.duty, "Election officers", .yes, .no, "check the voting machines regularly to see that no one has left any literature in the booth", [], (.fact "check the voting machines regularly to see that no one has left any literature in the booth"), .draft, 307702⟩,
  -- The polling place must be kept clear of any campaign material.
  ⟨.duty, "The polling place", .yes, .no, "be kept clear of any campaign material", [], (.fact "be kept clear of any campaign material"), .review, 307703⟩,
  -- (c) Campaign Material. No campaign material intended to influence the vote of a voter in the ongoing election, includingcampaignliterature, buttons, signs, and ballot stickers, may be posted, exhibited, circulated, or distributed in the polling place, in the building where it is located, on the building walls, on the premises where the building stands, or within 150 feet of an entrance door to the building.
  ⟨.permission, "Campaign Material. No campaign material intended to influence the vote of a voter in the ongoing election, includingcampaignliterature, buttons, signs, and ballot stickers", (.fact "where it is located, on the building walls, on the premises where the building stands, or within 150 feet of an entrance door to the building"), .no, "be posted, exhibited, circulated, or distributed in the polling place, in the building", [], (.fact "be posted, exhibited, circulated, or distributed in the polling place, in the building"), .review, 307704⟩,
  -- As used in this paragraph and M.G.L. c. 54, § 65, the "premises" where or on which the building stands means only the grounds in the immediate vicinity of the building, and does not include the entirety of a large parcel of real property.
  ⟨.definition, "As used in this paragraph and M.G.L. c. 54, § 65, the \"premises\"", (.fact "where or on which the building stands"), .no, "only the grounds in the immediate vicinity of the building, and does not include the entirety of a large parcel of real property", [], (.fact "only the grounds in the immediate vicinity of the building, and does not include the entirety of a large parcel of real property"), .review, 307705⟩,
  -- No person shall collect or solicit signatures on nomination papers or petitions of any kind within 150 feet of an entrance door to the building.
  ⟨.ban, "person", .yes, .no, "collect or solicit signatures on nomination papers or petitions of any kind within 150 feet of an entrance door to the building", [], (.fact "collect or solicit signatures on nomination papers or petitions of any kind within 150 feet of an entrance door to the building"), .review, 307706⟩,
  -- The police officer shall enforce this rule under the direction of the warden.
  ⟨.duty, "The police officer", .yes, .no, "enforce this rule under the direction of the warden", [], (.fact "enforce this rule under the direction of the warden"), .draft, 307707⟩,
  -- Access to the polling place must be open and unobstructed and the voters may not be hindered.
  ⟨.duty, "Access to the polling place", .yes, .no, "be open and unobstructed and the voters may not be hindered", [], (.fact "be open and unobstructed and the voters may not be hindered"), .review, 307708⟩,
  -- (d) Activities at Polling Place. Within 150 feet of a polling place as defined in 950 CMR 53.03(18)(c), no person shall solicit votes for or against, or otherwise promote or oppose, any person or political party or position on a ballot question, to be voted on at the current election.
  ⟨.duty, "Activities at Polling Place. Within 150 feet of a polling place as defined in 950 CMR 53.03(18)(c), no person", .yes, .no, "solicit votes for or against, or otherwise promote or oppose, any person or political party or position on a ballot question, to be voted on at the current election", [], (.fact "solicit votes for or against, or otherwise promote or oppose, any person or political party or position on a ballot question, to be voted on at the current election"), .review, 307709⟩,
  -- (19) Challenges. (a) Challenges of the Right to vote.
  ⟨.statement, "", .yes, .no, "(19) Challenges. (a) Challenges of the Right to vote.", [], (.fact "(19) Challenges. (a) Challenges of the Right to vote."), .nonoperative, 307710⟩,
  -- Any election officer or other person may challenge a person's right to vote.
  ⟨.permission, "Any election officer or other person", .yes, .no, "challenge a person's right to vote", [], (.fact "challenge a person's right to vote"), .draft, 307711⟩,
  -- The challenger may challenge an absentee ballot as well.
  ⟨.permission, "The challenger", .yes, .no, "challenge an absentee ballot as well", [], (.fact "challenge an absentee ballot as well"), .draft, 307712⟩
]
def art17476p5 : Array Rule := #[
  -- The challenger must state the reason for challenging the right of a person to vote, for example: this personis not old enough to vote;
  ⟨.duty, "The challenger", .yes, .no, "state the reason for challenging the right of a person to vote, for example: this personis not old enough to vote", [], (.fact "state the reason for challenging the right of a person to vote, for example: this personis not old enough to vote"), .review, 307713⟩,
  -- this person is not a citizen; this personshould have beenremoved fromthe voting list;
  ⟨.statement, "", .yes, .no, "this person is not a citizen; this personshould have beenremoved fromthe voting list;", [], (.fact "this person is not a citizen; this personshould have beenremoved fromthe voting list;"), .nonoperative, 307714⟩,
  -- this person has already voted; this person is not the person he claims to be.
  ⟨.statement, "", .yes, .no, "this person has already voted; this person is not the person he claims to be.", [], (.fact "this person has already voted; this person is not the person he claims to be."), .nonoperative, 307715⟩,
  -- (b) Illegal Challenges. Challengers should be aware that any person challenging a voter for the purpose of intimidation or of ascertaining how he voted may be fined up to $100.
  ⟨.permission, "Illegal Challenges. Challengers should be aware", (.fact "that any person challenging a voter for the purpose of intimidation or of ascertaining how he voted"), .no, "be fined up to $100", [], (.fact "be fined up to $100"), .review, 307716⟩,
  -- (c) Challenge Procedure. Election officers shall not permit the challenger and the voter to engage in any arguments.
  ⟨.ban, "Challenge Procedure. Election officers", .yes, .no, "permit the challenger and the voter to engage in any arguments", [], (.fact "permit the challenger and the voter to engage in any arguments"), .review, 307717⟩,
  -- If a voter is challenged, the warden shall administer the following oath to the challenged person: "You do solemnly swear (or affirm) that you are the identical person whom you represent yourself to be, that you are registered in this precinct, and that you have not voted in this primary (or election)." The person who is challenged cannot use the voting machines.
  ⟨.duty, "the warden", (.fact "If a voter is challenged"), .no, "administer the following oath to the challenged person: \"You do solemnly swear (or affirm) that you are the identical person whom you represent yourself to be, that you are registered in this precinct, and that you have not voted in this primary (or election).\" The person who is challenged cannot use the voting machines", [], (.fact "administer the following oath to the challenged person: \"You do solemnly swear (or affirm) that you are the identical person whom you represent yourself to be, that you are registered in this precinct, and that you have not voted in this primary (or election).\" The person who is challenged cannot use the voting machines"), .review, 307718⟩,
  -- Instead the challenged voter shall be given an absentee ballot with the word "challenged" stamped or written on the face.
  ⟨.duty, "Instead the challenged voter", .yes, .no, "be given an absentee ballot with the word \"challenged\" stamped or written on the face", [], (.fact "be given an absentee ballot with the word \"challenged\" stamped or written on the face"), .review, 307719⟩,
  -- The warden shall require the challenged person to write his name and present residence on the outside of the ballot.
  ⟨.duty, "The warden", .yes, .no, "require the challenged person to write his name and present residence on the outside of the ballot", [], (.fact "require the challenged person to write his name and present residence on the outside of the ballot"), .review, 307720⟩,
  -- (If it is an absentee ballot, the warden shall insert this information.) The warden shall add the name and address of the challenger and the stated reason for the challenge, and the voter may cast the ballot in the ballot box.
  ⟨.duty, "( the warden", (.fact "If it is an absentee ballot"), .no, "insert this information.) The warden shall add the name and address of the challenger and the stated reason for the challenge, and the voter may cast the ballot in the ballot box", [], (.fact "insert this information.) The warden shall add the name and address of the challenger and the stated reason for the challenge, and the voter may cast the ballot in the ballot box"), .review, 307721⟩,
  -- No statement shall be made or information given by any person as to how the person voted.
  ⟨.ban, "statement", .yes, .no, "be made or information given by any person as to how the person voted", [], (.fact "be made or information given by any person as to how the person voted"), .review, 307722⟩,
  -- The clerk of the precinct shall record in the clerk's Election Record the name and residence of every person who is challenged and has voted.
  ⟨.duty, "The clerk of the precinct", .yes, .no, "record in the clerk's Election Record the name and residence of every person who is challenged and has voted", [], (.fact "record in the clerk's Election Record the name and residence of every person who is challenged and has voted"), .review, 307723⟩,
  -- The election officers in charge of the voting list shall mark the letters "CV" next to the challenged voter's name on the voting list.
  ⟨.duty, "The election officers in charge of the voting list", .yes, .no, "mark the letters \"CV\" next to the challenged voter's name on the voting list", [], (.fact "mark the letters \"CV\" next to the challenged voter's name on the voting list"), .draft, 307724⟩,
  -- (20) Only the Following Personnel shall be Permitted Within Guard Rail.
  ⟨.duty, "Only the Following Personnel", .yes, .no, "be Permitted Within Guard Rail", [], (.fact "be Permitted Within Guard Rail"), .review, 307725⟩,
  -- (a) Election officials (b) Voters in the process of voting
  ⟨.statement, "", .yes, .no, "(a) Election officials (b) Voters in the process of voting", [], (.fact "(a) Election officials (b) Voters in the process of voting"), .nonoperative, 307726⟩,
  -- (c) Police officers with the permission of the warden
  ⟨.statement, "", .yes, .no, "(c) Police officers with the permission of the warden", [], (.fact "(c) Police officers with the permission of the warden"), .nonoperative, 307727⟩,
  -- (d) Representatives of the clerk's office
  ⟨.statement, "", .yes, .no, "(d) Representatives of the clerk's office", [], (.fact "(d) Representatives of the clerk's office"), .nonoperative, 307728⟩,
  -- (e) Children may accompany a voter within the guardrail, unless the wardendecides that it would disrupt good order.
  ⟨.permission, "Children", .yes, (.fact "unless the wardendecides that it would disrupt good order"), "accompany a voter within the guardrail", [], (.fact "accompany a voter within the guardrail"), .draft, 307729⟩,
  -- (21) Information by Election Officers Prohibited.
  ⟨.statement, "", .yes, .no, "(21) Information by Election Officers Prohibited.", [], (.fact "(21) Information by Election Officers Prohibited."), .nonoperative, 307730⟩,
  -- Before the public declaration of the vote, no election officer shall make any statement regarding the number of votes cast, the number of votes given to any person, the name of any person who has voted or whose name has not been checked, or of any other fact tending to show the state of the polls.
  ⟨.ban, "election officer", (.fact "Before the public declaration of the vote"), .no, "make any statement regarding the number of votes cast, the number of votes given to any person, the name of any person who has voted or whose name has not been checked, or of any other fact tending to show the state of the polls", [], (.fact "make any statement regarding the number of votes cast, the number of votes given to any person, the name of any person who has voted or whose name has not been checked, or of any other fact tending to show the state of the polls"), .review, 307731⟩,
  -- But anofficer shall, ifrequested, make a statement of the numbers on the ballot box register, on the last votingauthoritycertificate, or onthe public counter.
  ⟨.duty, "But anofficer", .yes, .no, "ifrequested, make a statement of the numbers on the ballot box register, on the last votingauthoritycertificate, or onthe public counter", [], (.fact "ifrequested, make a statement of the numbers on the ballot box register, on the last votingauthoritycertificate, or onthe public counter"), .review, 307732⟩,
  -- (22) Processing Absentee Ballots.
  ⟨.statement, "", .yes, .no, "(22) Processing Absentee Ballots.", [], (.fact "(22) Processing Absentee Ballots."), .nonoperative, 307733⟩,
  -- (a) Deliver Absentee Ballots. The absentee ballots shall be delivered during the day, not later than one hour after the polls close.
  ⟨.duty, "Deliver Absentee Ballots. The absentee ballots", .yes, .no, "be delivered during the day, not later than one hour after the polls close", [⟨"not later than one hour",.le,1,1,"hour"⟩], (.both (.fact "be delivered during the day") (.quantity "elapsed | not later than one hour after the polls close" ⟨"not later than one hour",.le,1,1,"hour"⟩)), .review, 307734⟩,
  -- (b) Warden Shall Process Absentees.
  ⟨.duty, "Warden", .yes, .no, "Process Absentees", [], (.fact "Process Absentees"), .draft, 307735⟩,
  -- The warden may process absentee ballots whenever there is free time, fromthe time the polls openinthe morning and throughout the day.
  ⟨.permission, "The warden", (.fact "whenever there is free time, fromthe time the polls openinthe morning and throughout the day"), .no, "process absentee ballots", [], (.fact "process absentee ballots"), .review, 307736⟩
]
def art17476p6 : Array Rule := #[
  -- The warden shall not count any ballots until after the polls close.
  ⟨.ban, "The warden", .yes, .no, "count any ballots until after the polls close", [], (.fact "count any ballots until after the polls close"), .draft, 307737⟩,
  -- No ballots may be removed from the ballot box until the polls are closed.
  ⟨.ban, "ballots", .yes, .no, "be removed from the ballot box until the polls are closed", [], (.fact "be removed from the ballot box until the polls are closed"), .review, 307738⟩,
  -- (c) Absentee Ballots to be Processed.
  ⟨.statement, "", .yes, .no, "(c) Absentee Ballots to be Processed.", [], (.fact "(c) Absentee Ballots to be Processed."), .nonoperative, 307739⟩,
  -- The city or town clerk, and not the election officers, shall determine whether to reject an absentee ballot as defective.
  ⟨.duty, "The city or town clerk, and not the election officers", .yes, .no, "determine whether to reject an absentee ballot as defective", [], (.fact "determine whether to reject an absentee ballot as defective"), .draft, 307740⟩,
  -- If the ballot is transmitted to the polls, election officers shall process it through unless the person's name has been marked on the voting list as having voted in person, or the name is not on the voting list.
  ⟨.duty, "election officers", (.fact "If the ballot is transmitted to the polls"), (.fact "unless the person's name has been marked on the voting list as having voted in person, or the name is not on the voting list"), "process it through", [], (.fact "process it through"), .review, 307741⟩,
  -- Election officers shall verify that the name of the person who signed the absentee ballot envelope is on the voting list.
  ⟨.duty, "Election officers", .yes, .no, "verify that the name of the person who signed the absentee ballot envelope is on the voting list", [], (.fact "verify that the name of the person who signed the absentee ballot envelope is on the voting list"), .draft, 307742⟩,
  -- Election officers must inform the city or town clerk if the name does not appear on the voting list.
  ⟨.duty, "Election officers", (.fact "if the name does not appear on the voting list"), .no, "inform the city or town clerk", [], (.fact "inform the city or town clerk"), .review, 307743⟩,
  -- (d) Mark the Voting List. The letters AV or SAV must have alreadybeenwritteninfront ofthe absent voter's name.
  ⟨.duty, "Mark the Voting List. The letters AV or SAV", .yes, .no, "have alreadybeenwritteninfront ofthe absent voter's name", [], (.fact "have alreadybeenwritteninfront ofthe absent voter's name"), .review, 307744⟩,
  -- A mark shall be made beside the name of the voter to indicate the vote has been cast.
  ⟨.duty, "A mark", .yes, .no, "be made beside the name of the voter to indicate the vote has been cast", [], (.fact "be made beside the name of the voter to indicate the vote has been cast"), .review, 307745⟩,
  -- An election officer shall announce the name and address, and party in a primary, of each absentee voter.
  ⟨.duty, "An election officer", .yes, .no, "announce the name and address, and party in a primary, of each absentee voter", [], (.fact "announce the name and address, and party in a primary, of each absentee voter"), .review, 307746⟩,
  -- (e) Open Ballot Envelope. Election officers shall open the ballot envelope carefully so as not to deface, mark, or tear the ballot or the ballot envelope.
  ⟨.duty, "Open Ballot Envelope. Election officers", .yes, .no, "open the ballot envelope carefully so as not to deface, mark, or tear the ballot or the ballot envelope", [], (.fact "open the ballot envelope carefully so as not to deface, mark, or tear the ballot or the ballot envelope"), .review, 307747⟩,
  -- Election officers shall place the ballot envelopes in the proper container.
  ⟨.duty, "Election officers", .yes, .no, "place the ballot envelopes in the proper container", [], (.fact "place the ballot envelopes in the proper container"), .draft, 307748⟩,
  -- (f) One Ballot Per Envelope. The ballot envelope must not contain more than one ballot.
  ⟨.ban, "One Ballot Per Envelope. The ballot envelope", .yes, .no, "contain more than one ballot", [], (.fact "contain more than one ballot"), .review, 307749⟩,
  -- If more than one ballot is in the envelope, neither ballot shall be counted and those ballots shall be placed back in the ballotenvelope whichshall be marked "Rejected as Defective" and placed in the proper container.
  ⟨.duty, "neither ballot", (.fact "If more than one ballot is in the envelope"), .no, "be counted and those ballots shall be placed back in the ballotenvelope whichshall be marked \"Rejected as Defective\" and placed in the proper container", [], (.fact "be counted and those ballots shall be placed back in the ballotenvelope whichshall be marked \"Rejected as Defective\" and placed in the proper container"), .review, 307750⟩,
  -- (g) Challenging of Absentee Ballots.
  ⟨.statement, "", .yes, .no, "(g) Challenging of Absentee Ballots.", [], (.fact "(g) Challenging of Absentee Ballots."), .nonoperative, 307751⟩,
  -- In the precinct, if an absentee ballot is challenged when cast, the procedure is the same as in 950 CMR 53.03(19)(c) except that the warden shall write the name and address of the absent voter on the ballot.
  ⟨.duty, "In the precinct, the procedure is the same as in 950 CMR 53.03(19)(c)", (.fact "if an absentee ballot is challenged when cast"), (.fact "except that the warden"), "write the name and address of the absent voter on the ballot", [], (.fact "write the name and address of the absent voter on the ballot"), .review, 307752⟩,
  -- After this, the ballot shallbe deposited inthe ballot box.
  ⟨.statement, "", .yes, .no, "After this, the ballot shallbe deposited inthe ballot box.", [], (.fact "After this, the ballot shallbe deposited inthe ballot box."), .nonoperative, 307753⟩,
  -- (h) Remove Ballot and Place in Ballot Box.
  ⟨.statement, "", .yes, .no, "(h) Remove Ballot and Place in Ballot Box.", [], (.fact "(h) Remove Ballot and Place in Ballot Box."), .nonoperative, 307754⟩,
  -- The warden shall remove each ballot from its envelope without unfolding or examining it.
  ⟨.duty, "The warden", .yes, .no, "remove each ballot from its envelope without unfolding or examining it", [], (.fact "remove each ballot from its envelope without unfolding or examining it"), .review, 307755⟩,
  -- The warden shall present the ballot to the ballot box officer who shall wind it into the ballot box face-up with the name of the community, ward and precinct showing.
  ⟨.duty, "The warden", .yes, .no, "present the ballot to the ballot box officer who shall wind it into the ballot box face-up with the name of the community, ward and precinct showing", [], (.fact "present the ballot to the ballot box officer who shall wind it into the ballot box face-up with the name of the community, ward and precinct showing"), .review, 307756⟩,
  -- The envelope shall be kept separate.
  ⟨.duty, "The envelope", .yes, .no, "be kept separate", [], (.fact "be kept separate"), .review, 307757⟩,
  -- (i) Absentee Ballot Envelopes Shall Be Returned to the Election Authority.
  ⟨.duty, "Absentee Ballot Envelopes", .yes, .no, "Be Returned to the Election Authority", [], (.fact "Be Returned to the Election Authority"), .review, 307758⟩,
  -- (23) Absentee Voters Who Seek to Vote in Person.
  ⟨.statement, "", .yes, .no, "(23) Absentee Voters Who Seek to Vote in Person.", [], (.fact "(23) Absentee Voters Who Seek to Vote in Person."), .nonoperative, 307759⟩,
  -- If any person who has been sent an absentee ballot tries to vote in person at the election, election officers should see the letters AV or SAV opposite his name on the voting list.
  ⟨.procedure, "election officers", (.fact "If any person who has been sent an absentee ballot tries to vote in person at the election"), .no, "see the letters AV or SAV opposite his name on the voting list", [], (.fact "see the letters AV or SAV opposite his name on the voting list"), .review, 307760⟩
]
def art17476p7 : Array Rule := #[
  -- This person must present a certificate obtained from the city or town clerk authorizing him to vote in person.
  ⟨.duty, "This person", .yes, .no, "present a certificate obtained from the city or town clerk authorizing him to vote in person", [], (.fact "present a certificate obtained from the city or town clerk authorizing him to vote in person"), .review, 307761⟩,
  -- The city or town clerk shall by telephone authorize the presiding officer to issue such certificate if the clerk determines that a voter at the polling place is entitled to it, and the presiding officer shall then sign and issue the certificate.
  ⟨.duty, "The city or town clerk", (.fact "if the clerk determines that a voter at the polling place is entitled to it, and the presiding officer shall then sign and issue the certificate"), .no, "by telephone authorize the presiding officer to issue such certificate", [], (.fact "by telephone authorize the presiding officer to issue such certificate"), .review, 307762⟩,
  -- The presiding officer shall securely attach the certificate to the voting list and shall duly note that the voter in fact voted in person.
  ⟨.duty, "The presiding officer", .yes, .no, "securely attach the certificate to the voting list and shall duly note that the voter in fact voted in person", [], (.both (.fact "securely attach the certificate to the voting list") (.fact "duly note that the voter in fact voted in person")), .review, 307763⟩,
  -- If no certificate is authorized, election officers must refuse to let himvote and they shall refer him to the city or town clerk.
  ⟨.duty, "election officers", (.fact "If no certificate is authorized"), .no, "refuse to let himvote and they shall refer him to the city or town clerk", [], (.fact "refuse to let himvote and they shall refer him to the city or town clerk"), .review, 307764⟩,
  -- (24) "SpeciallyQualified Voters"and NewCitizens Who Register Late. "Specially qualified voters" and legal residents of the commonwealth who become citizens and register to vote after the regular registration deadline under M.G.L. c. 51, §§ 50-51 shall present their certificates of supplementary registration to the warden at the pollingplace, and these certificates shallbe attached to the voting list.
  ⟨.duty, "\"SpeciallyQualified Voters\"and NewCitizens", (.fact "Who Register Late. \"Specially qualified voters\" and legal residents of the commonwealth who become citizens and register to vote after the regular registration deadline under M.G.L. c. 51, §§ 50-51"), .no, "present their certificates of supplementary registration to the warden at the pollingplace, and these certificates shallbe attached to the voting list", [], (.fact "present their certificates of supplementary registration to the warden at the pollingplace, and these certificates shallbe attached to the voting list"), .review, 307765⟩,
  -- If the specially qualified voters or new citizens are applying for absentee ballots, the certificate shall be attached to the voting list before it goes to the polling place, and the procedure on election day shall be the same as for a regular absentee voter.
  ⟨.duty, "the certificate", (.fact "If the specially qualified voters or new citizens are applying for absentee ballots"), .no, "be attached to the voting list before it goes to the polling place, and the procedure on election day shall be the same as for a regular absentee voter", [], (.fact "be attached to the voting list before it goes to the polling place, and the procedure on election day shall be the same as for a regular absentee voter"), .review, 307766⟩,
  -- (25) Announce the Polls Closed. An election officer shall announce that the polls are closed at the designated time.
  ⟨.duty, "Announce the Polls Closed. An election officer", .yes, .no, "announce that the polls are closed at the designated time", [], (.fact "announce that the polls are closed at the designated time"), .review, 307767⟩,
  -- Each person in line when the polls close must be allowed to vote.
  ⟨.duty, "Each person in line", (.fact "when the polls close"), .no, "be allowed to vote", [], (.fact "be allowed to vote"), .review, 307768⟩,
  -- If possible, all waiting voters shall be inside the polling place.
  ⟨.duty, "all waiting voters", (.fact "If possible"), .no, "be inside the polling place", [], (.fact "be inside the polling place"), .review, 307769⟩,
  -- The police officer shall be directed either to stand at the end of the line and move along toward the inspector until the last person eligible has voted, or to hand out certificates stating that the person was in line when the polls closed.
  ⟨.duty, "The police officer", (.fact "when the polls closed"), .no, "be directed either to stand at the end of the line and move along toward the inspector until the last person eligible has voted, or to hand out certificates stating that the person was in line", [], (.fact "be directed either to stand at the end of the line and move along toward the inspector until the last person eligible has voted, or to hand out certificates stating that the person was in line"), .review, 307770⟩,
  -- (26) Lock Machine Against Voting. Immediately after the polls closeand all voters in line have voted, the machine shall be locked against voting.
  ⟨.duty, "Lock Machine Against Voting. Immediately after the polls closeand all voters in line have voted, the machine", .yes, .no, "be locked against voting", [], (.fact "be locked against voting"), .review, 307771⟩
]
def art17476 : Article := ⟨17476,"950 CMR 53.03",(((art17476p0 ++ art17476p1) ++ (art17476p2 ++ art17476p3)) ++ ((art17476p4 ++ art17476p5) ++ (art17476p6 ++ art17476p7)))⟩

-- 950 CMR 53.04 https://www.mass.gov/regulations/950-CMR-5300-voting-and-counting-procedures-for-voting-machines
def art17477p0 : Array Rule := #[
  -- (1) Votes Counted Continuously. The tabulation of the votes shall take place in the polling place.
  ⟨.duty, "Votes Counted Continuously. The tabulation of the votes", .yes, .no, "take place in the polling place", [], (.fact "take place in the polling place"), .review, 307772⟩,
  -- The tabulation shall continue without interruption until all the votes are counted and the results are announced.
  ⟨.duty, "The tabulation", .yes, .no, "continue without interruption until all the votes are counted and the results are announced", [], (.fact "continue without interruption until all the votes are counted and the results are announced"), .review, 307773⟩,
  -- (2) Public May Observe Counting. The general public must be allowed inside the polling place after the polls close.
  ⟨.permission, "Public", .yes, .no, "Observe Counting. The general public must be allowed inside the polling place after the polls close", [], (.fact "Observe Counting. The general public must be allowed inside the polling place after the polls close"), .review, 307774⟩,
  -- The public must observe from outside the guard rail.
  ⟨.duty, "The public", .yes, .no, "observe from outside the guard rail", [], (.fact "observe from outside the guard rail"), .draft, 307775⟩,
  -- Only election officers may touch voting machines.
  ⟨.permission, "Only election officers", .yes, .no, "touch voting machines", [], (.fact "touch voting machines"), .review, 307776⟩,
  -- All voting machines must be kept in full view of the public while the counting is going on.
  ⟨.duty, "All voting machines", .yes, .no, "be kept in full view of the public while the counting is going on", [], (.fact "be kept in full view of the public while the counting is going on"), .review, 307777⟩,
  -- (3) Take Count of Voters. The election officer in charge of the voting list shall count audibly and distinctly the number of names checked and shall announce the total number.
  ⟨.duty, "Take Count of Voters. The election officer in charge of the voting list", .yes, .no, "count audibly and distinctly the number of names checked and shall announce the total number", [], (.both (.fact "count audibly and distinctly the number of names checked") (.fact "announce the total number")), .review, 307778⟩,
  -- The clerk shall record the number.
  ⟨.duty, "The clerk", .yes, .no, "record the number", [], (.fact "record the number"), .draft, 307779⟩,
  -- (4) Clerk Shall Record Final Ballot Box Register Number in Election Record.
  ⟨.duty, "Clerk", .yes, .no, "Record Final Ballot Box Register Number in Election Record", [], (.fact "Record Final Ballot Box Register Number in Election Record"), .draft, 307780⟩,
  -- (5) Read and Record the Number on the Public Counter.
  ⟨.statement, "", .yes, .no, "(5) Read and Record the Number on the Public Counter.", [], (.fact "(5) Read and Record the Number on the Public Counter."), .nonoperative, 307781⟩,
  -- Election officers shall read and record the number on the public counter.
  ⟨.duty, "Election officers", .yes, .no, "read and record the number on the public counter", [], (.fact "read and record the number on the public counter"), .review, 307782⟩,
  -- The number, less any subtraction for machine failure, shall be recorded on the total precinct tally sheet.
  ⟨.duty, "The number, less any subtraction for machine failure", .yes, .no, "be recorded on the total precinct tally sheet", [], (.fact "be recorded on the total precinct tally sheet"), .review, 307783⟩,
  -- (6) Read and Record the Number on the Protective Counter.
  ⟨.statement, "", .yes, .no, "(6) Read and Record the Number on the Protective Counter.", [], (.fact "(6) Read and Record the Number on the Protective Counter."), .nonoperative, 307784⟩,
  -- The election officers shall read off the number on the protective counter.
  ⟨.duty, "The election officers", .yes, .no, "read off the number on the protective counter", [], (.fact "read off the number on the protective counter"), .draft, 307785⟩,
  -- The clerk shall record the final protective counter number on the proper key envelope.
  ⟨.duty, "The clerk", .yes, .no, "record the final protective counter number on the proper key envelope", [], (.fact "record the final protective counter number on the proper key envelope"), .draft, 307786⟩,
  -- (7) Number of Voters Should Equal the Total of the Votes.
  ⟨.procedure, "Number of Voters", .yes, .no, "Equal the Total of the Votes", [], (.fact "Equal the Total of the Votes"), .review, 307787⟩,
  -- The total number of voters checked in on the voting list should equal the sum of the number of votes recorded on the voting machine public counters (less any subtraction for machine failure) and the number of absentee ballots cast.
  ⟨.procedure, "The total number of voters checked in on the voting list", .yes, .no, "equal the sum of the number of votes recorded on the voting machine public counters (less any subtraction for machine failure) and the number of absentee ballots cast", [], (.fact "equal the sum of the number of votes recorded on the voting machine public counters (less any subtraction for machine failure) and the number of absentee ballots cast"), .review, 307788⟩,
  -- The clerk shall note any discrepancies due to machine failure or other circumstances in the clerk's Election Record.
  ⟨.duty, "The clerk", .yes, .no, "note any discrepancies due to machine failure or other circumstances in the clerk's Election Record", [], (.fact "note any discrepancies due to machine failure or other circumstances in the clerk's Election Record"), .review, 307789⟩,
  -- (8) Seal Checked Voting Lists in Envelope.
  ⟨.statement, "", .yes, .no, "(8) Seal Checked Voting Lists in Envelope.", [], (.fact "(8) Seal Checked Voting Lists in Envelope."), .nonoperative, 307790⟩,
  -- After tallying the voting list, an election officer shall place the tallied votinglist in the envelope provided for that purpose.
  ⟨.duty, "an election officer", (.fact "After tallying the voting list"), .no, "place the tallied votinglist in the envelope provided for that purpose", [], (.fact "place the tallied votinglist in the envelope provided for that purpose"), .review, 307791⟩,
  -- Election officers shall seal the envelope.
  ⟨.duty, "Election officers", .yes, .no, "seal the envelope", [], (.fact "seal the envelope"), .draft, 307792⟩,
  -- The warden and clerk shall sign the certificate.
  ⟨.duty, "The warden and clerk", .yes, .no, "sign the certificate", [], (.fact "sign the certificate"), .draft, 307793⟩,
  -- This envelope shall be kept separate.
  ⟨.duty, "This envelope", .yes, .no, "be kept separate", [], (.fact "be kept separate"), .review, 307794⟩,
  -- (9) Open the Voting Machines and Record the Results on Tally Sheets.
  ⟨.statement, "", .yes, .no, "(9) Open the Voting Machines and Record the Results on Tally Sheets.", [], (.fact "(9) Open the Voting Machines and Record the Results on Tally Sheets."), .nonoperative, 307795⟩
]
def art17477p1 : Array Rule := #[
  -- (a) AVM Printomatic Machines. 1. Remove the Printer Pack.
  ⟨.statement, "", .yes, .no, "(a) AVM Printomatic Machines. 1. Remove the Printer Pack.", [], (.fact "(a) AVM Printomatic Machines. 1. Remove the Printer Pack."), .nonoperative, 307796⟩,
  -- The election officers shall remove the printer pack from the machine.
  ⟨.duty, "The election officers", .yes, .no, "remove the printer pack from the machine", [], (.fact "remove the printer pack from the machine"), .draft, 307797⟩,
  -- They shall tear off the original copy of the printer pack and give it to the clerk.
  ⟨.duty, "They", .yes, .no, "tear off the original copy of the printer pack and give it to the clerk", [], (.fact "tear off the original copy of the printer pack and give it to the clerk"), .review, 307798⟩,
  -- The second copy may be posted for the public to examine.
  ⟨.permission, "The second copy", .yes, .no, "be posted for the public to examine", [], (.fact "be posted for the public to examine"), .review, 307799⟩,
  -- 2. Read the Results Out Loud. One election officer shall read the counter results out loud from the printer pack copy.
  ⟨.duty, "2. Read the Results Out Loud. One election officer", .yes, .no, "read the counter results out loud from the printer pack copy", [], (.fact "read the counter results out loud from the printer pack copy"), .review, 307800⟩,
  -- The officer shall read the number and letter of each voter counter and the number of votes recorded.
  ⟨.duty, "The officer", .yes, .no, "read the number and letter of each voter counter and the number of votes recorded", [], (.fact "read the number and letter of each voter counter and the number of votes recorded"), .review, 307801⟩,
  -- 3. Record Numbers on the Total Tally Sheet.
  ⟨.statement, "", .yes, .no, "3. Record Numbers on the Total Tally Sheet.", [], (.fact "3. Record Numbers on the Total Tally Sheet."), .nonoperative, 307802⟩,
  -- As each number of votes is read aloud, it shall be recorded onthe totaltallysheet, one machine pack at a time, less any subtraction because of an initial non-zero reading under 950 CMR 52.02(15), by an election officer of a different political party than the reader.
  ⟨.duty, "As each number of votes is read aloud, it", .yes, .no, "be recorded onthe totaltallysheet, one machine pack at a time, less any subtraction because of an initial non-zero reading under 950 CMR 52.02(15), by an election officer of a different political party than the reader", [], (.fact "be recorded onthe totaltallysheet, one machine pack at a time, less any subtraction because of an initial non-zero reading under 950 CMR 52.02(15), by an election officer of a different political party than the reader"), .review, 307803⟩,
  -- (b) AVM Non-Printomatic Machines and Shoup Machines.
  ⟨.statement, "", .yes, .no, "(b) AVM Non-Printomatic Machines and Shoup Machines.", [], (.fact "(b) AVM Non-Printomatic Machines and Shoup Machines."), .nonoperative, 307804⟩,
  -- 1. Expose Counters. The election officers shall open the rear of the machine.
  ⟨.duty, "1. Expose Counters. The election officers", .yes, .no, "open the rear of the machine", [], (.fact "open the rear of the machine"), .review, 307805⟩,
  -- They shall read all the counters used in that election.
  ⟨.duty, "They", .yes, .no, "read all the counters used in that election", [], (.fact "read all the counters used in that election"), .review, 307806⟩,
  -- 2. Two Election Officers Read Totals.
  ⟨.statement, "", .yes, .no, "2. Two Election Officers Read Totals.", [], (.fact "2. Two Election Officers Read Totals."), .nonoperative, 307807⟩,
  -- Two election officers, one from each party, shall read the votes from the machines.
  ⟨.duty, "Two election officers, one from each party", .yes, .no, "read the votes from the machines", [], (.fact "read the votes from the machines"), .draft, 307808⟩,
  -- As the officers read the votes aloud, the clerk shall record the votes on the total tally sheet, less anysubtractionbecause of an initial non-zero reading under 950 CMR 52.02(15).
  ⟨.duty, "As the officers read the votes aloud, the clerk", .yes, .no, "record the votes on the total tally sheet, less anysubtractionbecause of an initial non-zero reading under 950 CMR 52.02(15)", [], (.fact "record the votes on the total tally sheet, less anysubtractionbecause of an initial non-zero reading under 950 CMR 52.02(15)"), .review, 307809⟩,
  -- An election officer of the other party may observe the clerk.
  ⟨.permission, "An election officer of the other party", .yes, .no, "observe the clerk", [], (.fact "observe the clerk"), .draft, 307810⟩,
  -- (c) Direct Electronic Voting Machines.
  ⟨.statement, "", .yes, .no, "(c) Direct Electronic Voting Machines.", [], (.fact "(c) Direct Electronic Voting Machines."), .nonoperative, 307811⟩,
  -- 1. Print Results. The election officers shall cause the vote tabulator to print the election results.
  ⟨.duty, "1. Print Results. The election officers", .yes, .no, "cause the vote tabulator to print the election results", [], (.fact "cause the vote tabulator to print the election results"), .review, 307812⟩,
  -- 2. Remove Results Paper Tape. The election officers shall remove the results paper tape from the machine and give it to the clerk.
  ⟨.duty, "2. Remove Results Paper Tape. The election officers", .yes, .no, "remove the results paper tape from the machine and give it to the clerk", [], (.both (.fact "remove the results paper tape from the machine") (.fact "give it to the clerk")), .review, 307813⟩,
  -- 3. Read Results Out Loud. One election officer shall read the results paper tape out loud.
  ⟨.duty, "3. Read Results Out Loud. One election officer", .yes, .no, "read the results paper tape out loud", [], (.fact "read the results paper tape out loud"), .review, 307814⟩,
  -- The officer shall read the name of the candidate, number of each question, the number of votes recorded, and the number of overvotes and undervotes for each office.
  ⟨.duty, "The officer", .yes, .no, "read the name of the candidate, number of each question, the number of votes recorded, and the number of overvotes and undervotes for each office", [], (.fact "read the name of the candidate, number of each question, the number of votes recorded, and the number of overvotes and undervotes for each office"), .review, 307815⟩,
  -- 4. Record Numbers on Total Tally Sheet.
  ⟨.statement, "", .yes, .no, "4. Record Numbers on Total Tally Sheet.", [], (.fact "4. Record Numbers on Total Tally Sheet."), .nonoperative, 307816⟩,
  -- As eachnumber ofvotes is read aloud, it shall be recorded on the total tally sheet by an election officer of a different political party from the reader.
  ⟨.duty, "As eachnumber ofvotes is read aloud, it", .yes, .no, "be recorded on the total tally sheet by an election officer of a different political party from the reader", [], (.fact "be recorded on the total tally sheet by an election officer of a different political party from the reader"), .review, 307817⟩,
  -- (10) Read and Record Write-Ins. Election officers shall open the door to the write-in roll.
  ⟨.duty, "Read and Record Write-Ins. Election officers", .yes, .no, "open the door to the write-in roll", [], (.fact "open the door to the write-in roll"), .review, 307818⟩,
  -- If the signature and date from the morning still show, there are no write-ins.
  ⟨.statement, "", .yes, .no, "If the signature and date from the morning still show, there are no write-ins.", [], (.fact "If the signature and date from the morning still show, there are no write-ins."), .nonoperative, 307819⟩
]
def art17477p2 : Array Rule := #[
  -- If there are write-in votes, election officers shall cut the paper and then read and record the write-in votes on the total tally sheet.
  ⟨.duty, "election officers", (.fact "If there are write-in votes"), .no, "cut the paper and then read and record the write-in votes on the total tally sheet", [], (.fact "cut the paper and then read and record the write-in votes on the total tally sheet"), .review, 307820⟩,
  -- A separate block tally sheet may be used for recording write-in votes and then the totals transferred to the total tally sheet.
  ⟨.permission, "A separate block tally sheet", .yes, .no, "be used for recording write-in votes and then the totals transferred to the total tally sheet", [], (.fact "be used for recording write-in votes and then the totals transferred to the total tally sheet"), .review, 307821⟩,
  -- (11) Total votes. Election officers shall total the machine and write-in votes on the total tally sheet.
  ⟨.duty, "Total votes. Election officers", .yes, .no, "total the machine and write-in votes on the total tally sheet", [], (.fact "total the machine and write-in votes on the total tally sheet"), .review, 307822⟩,
  -- (12) Candidates CanCheck the Votes onthe Machines.
  ⟨.statement, "", .yes, .no, "(12) Candidates CanCheck the Votes onthe Machines.", [], (.fact "(12) Candidates CanCheck the Votes onthe Machines."), .nonoperative, 307823⟩,
  -- A candidate for public office whose name appears on the machine or his representative authorized in writing shall be allowed to check the vote count on the machines, or the printer pack or the results paper tape for one hour after the announcement of the vote for that office.
  ⟨.duty, "A candidate for public office", (.fact "whose name appears on the machine or his representative authorized in writing"), .no, "be allowed to check the vote count on the machines, or the printer pack or the results paper tape for one hour after the announcement of the vote for that office", [], (.fact "be allowed to check the vote count on the machines, or the printer pack or the results paper tape for one hour after the announcement of the vote for that office"), .review, 307824⟩,
  -- (12A) Escrow ballot envelope. Two election officers shall count the number of escrow ballots contained in the escrow ballot envelope, and write this number on the outside of the envelope.
  ⟨.duty, "Escrow ballot envelope. Two election officers", .yes, .no, "count the number of escrow ballots contained in the escrow ballot envelope, and write this number on the outside of the envelope", [], (.fact "count the number of escrow ballots contained in the escrow ballot envelope, and write this number on the outside of the envelope"), .review, 307825⟩,
  -- They shall not count the votes on any escrow ballots.
  ⟨.ban, "They", .yes, .no, "count the votes on any escrow ballots", [], (.fact "count the votes on any escrow ballots"), .review, 307826⟩,
  -- They shall then seal the escrow ballot envelope.
  ⟨.duty, "They", .yes, .no, "then seal the escrow ballot envelope", [], (.fact "then seal the escrow ballot envelope"), .review, 307827⟩,
  -- (13) Remove Absentee and Challenged Ballots From Ballot Box.
  ⟨.statement, "", .yes, .no, "(13) Remove Absentee and Challenged Ballots From Ballot Box.", [], (.fact "(13) Remove Absentee and Challenged Ballots From Ballot Box."), .nonoperative, 307828⟩,
  -- The warden shall unlock the ballot boxwiththe keyreceived fromthe police officer.
  ⟨.duty, "The warden", .yes, .no, "unlock the ballot boxwiththe keyreceived fromthe police officer", [], (.fact "unlock the ballot boxwiththe keyreceived fromthe police officer"), .draft, 307829⟩,
  -- The warden shall remove all ballots in the presence of other election officers.
  ⟨.duty, "The warden", .yes, .no, "remove all ballots in the presence of other election officers", [], (.fact "remove all ballots in the presence of other election officers"), .draft, 307830⟩,
  -- (14) Election Officers ShallSeparate the Ballots into Blocks of a Convenient Number.
  ⟨.statement, "", .yes, .no, "(14) Election Officers ShallSeparate the Ballots into Blocks of a Convenient Number.", [], (.fact "(14) Election Officers ShallSeparate the Ballots into Blocks of a Convenient Number."), .nonoperative, 307831⟩,
  -- In addition, in a primary, electionofficers shallfirst divide the ballots by party and then shall separate each party's ballots into a number which is convenient to handle.
  ⟨.duty, "In addition, in a primary, electionofficers shallfirst divide the ballots by party and then", .yes, .no, "separate each party's ballots into a number which is convenient to handle", [], (.fact "separate each party's ballots into a number which is convenient to handle"), .draft, 307832⟩,
  -- They shall not open the absentee ballots while separating them.
  ⟨.ban, "They", .yes, .no, "open the absentee ballots while separating them", [], (.fact "open the absentee ballots while separating them"), .review, 307833⟩,
  -- (15) Count by Teams. Two tellers of different parties shall make a team;
  ⟨.duty, "Count by Teams. Two tellers of different parties", .yes, .no, "make a team", [], (.fact "make a team"), .review, 307834⟩,
  -- both shall review each absentee ballot.
  ⟨.duty, "both", .yes, .no, "review each absentee ballot", [], (.fact "review each absentee ballot"), .draft, 307835⟩,
  -- One person shall read the vote, and the other shall record the tally.
  ⟨.duty, "One person", .yes, .no, "read the vote, and the other shall record the tally", [], (.fact "read the vote, and the other shall record the tally"), .review, 307836⟩,
  -- Only the teller actually marking the tally sheet shall have any marking device, which must be a red pencil or pen.
  ⟨.duty, "Only the teller actually marking the tally sheet", .yes, .no, "have any marking device, which must be a red pencil or pen", [], (.fact "have any marking device, which must be a red pencil or pen"), .review, 307837⟩,
  -- (16) Blocks of Absentee and Challenged Ballots.
  ⟨.statement, "", .yes, .no, "(16) Blocks of Absentee and Challenged Ballots.", [], (.fact "(16) Blocks of Absentee and Challenged Ballots."), .nonoperative, 307838⟩,
  -- Each team shall receive a block of absentee ballots, thecorrespondingblock tally sheet, and a long manila envelope.
  ⟨.duty, "Each team", .yes, .no, "receive a block of absentee ballots, thecorrespondingblock tally sheet, and a long manila envelope", [], (.fact "receive a block of absentee ballots, thecorrespondingblock tally sheet, and a long manila envelope"), .review, 307839⟩,
  -- The block tally sheet and theenvelope shall have a block number, and D or R on the front if it is a primary.
  ⟨.duty, "The block tally sheet and theenvelope", (.fact "if it is a primary"), .no, "have a block number, and D or R on the front", [], (.fact "have a block number, and D or R on the front"), .review, 307840⟩,
  -- (17) One Teller Reads Ballots Aloud.
  ⟨.statement, "", .yes, .no, "(17) One Teller Reads Ballots Aloud.", [], (.fact "(17) One Teller Reads Ballots Aloud."), .nonoperative, 307841⟩,
  -- Tellers shall count each ballot in its entirety before proceeding to the next ballot.
  ⟨.duty, "Tellers", .yes, .no, "count each ballot in its entirety before proceeding to the next ballot", [], (.fact "count each ballot in its entirety before proceeding to the next ballot"), .draft, 307842⟩,
  -- They shall begin with the office at the top of the ballot reading aloud the name of the candidates selected by the voter.
  ⟨.duty, "They", .yes, .no, "begin with the office at the top of the ballot reading aloud the name of the candidates selected by the voter", [], (.fact "begin with the office at the top of the ballot reading aloud the name of the candidates selected by the voter"), .review, 307843⟩
]
def art17477p3 : Array Rule := #[
  -- They shall continue reading each office aloud in turn.
  ⟨.duty, "They", .yes, .no, "continue reading each office aloud in turn", [], (.fact "continue reading each office aloud in turn"), .review, 307844⟩,
  -- They shall count all offices on one absentee ballot, and then proceed to the next.
  ⟨.duty, "They", .yes, .no, "count all offices on one absentee ballot, and then proceed to the next", [], (.fact "count all offices on one absentee ballot, and then proceed to the next"), .review, 307845⟩,
  -- They shall keep the absentee ballots in the order counted.
  ⟨.duty, "They", .yes, .no, "keep the absentee ballots in the order counted", [], (.fact "keep the absentee ballots in the order counted"), .review, 307846⟩,
  -- (18) Acceptable Method of RecordingVotes.
  ⟨.statement, "", .yes, .no, "(18) Acceptable Method of RecordingVotes.", [], (.fact "(18) Acceptable Method of RecordingVotes."), .nonoperative, 307847⟩,
  -- Tellers shall use red pencil or red pen.
  ⟨.duty, "Tellers", .yes, .no, "use red pencil or red pen", [], (.fact "use red pencil or red pen"), .review, 307848⟩,
  -- A teller shall read absentee ballot #1 and a marker shall record all votes for selected candidates or blanks in column #1.
  ⟨.duty, "A teller", .yes, .no, "read absentee ballot #1 and a marker shall record all votes for selected candidates or blanks in column #1", [], (.fact "read absentee ballot #1 and a marker shall record all votes for selected candidates or blanks in column #1"), .review, 307849⟩,
  -- A teller shall read absentee ballot #2 and a marker shall record vote in first vacant consecutive space on the tally sheet for that candidate.
  ⟨.duty, "A teller", .yes, .no, "read absentee ballot #2 and a marker shall record vote in first vacant consecutive space on the tally sheet for that candidate", [], (.fact "read absentee ballot #2 and a marker shall record vote in first vacant consecutive space on the tally sheet for that candidate"), .review, 307850⟩,
  -- Counting shall continue one ballot at a time working to the right using consecutive boxes as selected candidates are called until the entire stack of ballots is completely tallied.
  ⟨.duty, "Counting", .yes, .no, "continue one ballot at a time working to the right using consecutive boxes as selected candidates are called until the entire stack of ballots is completely tallied", [], (.fact "continue one ballot at a time working to the right using consecutive boxes as selected candidates are called until the entire stack of ballots is completely tallied"), .draft, 307851⟩,
  -- (19) Alternate Method of Recording Votes.
  ⟨.statement, "", .yes, .no, "(19) Alternate Method of Recording Votes.", [], (.fact "(19) Alternate Method of Recording Votes."), .nonoperative, 307852⟩,
  -- Tellers shall use red pencil or red pen.
  ⟨.duty, "Tellers", .yes, .no, "use red pencil or red pen", [], (.fact "use red pencil or red pen"), .review, 307853⟩,
  -- The teller may record votes in the space corresponding to the order in which the ballot appears in the block.
  ⟨.permission, "The teller", .yes, .no, "record votes in the space corresponding to the order in which the ballot appears in the block", [], (.fact "record votes in the space corresponding to the order in which the ballot appears in the block"), .draft, 307854⟩,
  -- The teller shall read absentee ballot #1 and the marker shall record all votes for selected candidates or blanks in column #1.
  ⟨.duty, "The teller", .yes, .no, "read absentee ballot #1 and the marker shall record all votes for selected candidates or blanks in column #1", [], (.fact "read absentee ballot #1 and the marker shall record all votes for selected candidates or blanks in column #1"), .review, 307855⟩,
  -- Teller shall read absentee ballot #2 and marker shall record all votes for selected candidates or blanks in column #2.
  ⟨.duty, "Teller", .yes, .no, "read absentee ballot #2 and marker shall record all votes for selected candidates or blanks in column #2", [], (.fact "read absentee ballot #2 and marker shall record all votes for selected candidates or blanks in column #2"), .review, 307856⟩,
  -- Counting shall continue one ballot at a time working to the right using the box corresponding to the order of the ballot within the block.
  ⟨.duty, "Counting", .yes, .no, "continue one ballot at a time working to the right using the box corresponding to the order of the ballot within the block", [], (.fact "continue one ballot at a time working to the right using the box corresponding to the order of the ballot within the block"), .draft, 307857⟩,
  -- (20) TallyBlank Votes. Ifa voter does not cast a vote for a candidate, that vote for that office shall be tallied as a blank.
  ⟨.duty, "TallyBlank Votes. Ifa voter does not cast a vote for a candidate", (.fact "that vote for that office"), .no, "be tallied as a blank", [], (.fact "be tallied as a blank"), .review, 307858⟩,
  -- If there is more than one position to be filled, there must be a vote tallied for a candidate or for a blank so that the totaltallyfor that office equals the number of positions to be filled.
  ⟨.construction, "there", (.fact "If there is more than one position to be filled"), .no, "be a vote tallied for a candidate or for a blank so that the totaltallyfor that office equals the number of positions to be filled", [], (.fact "be a vote tallied for a candidate or for a blank so that the totaltallyfor that office equals the number of positions to be filled"), .review, 307859⟩,
  -- If a vote for an office is spoiled or defective, it too shall be tallied as a blank.
  ⟨.duty, "it too", (.fact "If a vote for an office is spoiled or defective"), .no, "be tallied as a blank", [], (.fact "be tallied as a blank"), .review, 307860⟩,
  -- Each vote shall be recorded either in a candidate space or in a space for blanks on the tally sheet.
  ⟨.duty, "Each vote", .yes, .no, "be recorded either in a candidate space or in a space for blanks on the tally sheet", [], (.fact "be recorded either in a candidate space or in a space for blanks on the tally sheet"), .review, 307861⟩,
  -- (21) Total the Tally Marks for Each Office.
  ⟨.statement, "", .yes, .no, "(21) Total the Tally Marks for Each Office.", [], (.fact "(21) Total the Tally Marks for Each Office."), .nonoperative, 307862⟩,
  -- The tellers shall record the total number of tally marks in each line for each candidate for each office.
  ⟨.duty, "The tellers", .yes, .no, "record the total number of tally marks in each line for each candidate for each office", [], (.fact "record the total number of tally marks in each line for each candidate for each office"), .draft, 307863⟩,
  -- They shall total all candidates' votes and blank votes in each office.
  ⟨.duty, "They", .yes, .no, "total all candidates' votes and blank votes in each office", [], (.fact "total all candidates' votes and blank votes in each office"), .review, 307864⟩,
  -- For example, if one person is to be elected, the sum of the votes for the candidates plus the blanks should equal 50 when counting a block of fifty absentee ballots.
  ⟨.procedure, "For example, the sum of the votes for the candidates plus the blanks", (.both (.fact "if one person is to be elected") (.fact "when counting a block of fifty absentee ballots")), .no, "equal 50", [], (.fact "equal 50"), .review, 307865⟩,
  -- When two persons are to be elected to an office then all the votes plus the blanks should equal 100 in blocks of 50 absentee ballots.
  ⟨.procedure, "", (.fact "When two persons are to be elected to an office then all the votes plus the blanks"), .no, "equal 100 in blocks of 50 absentee ballots", [], (.fact "equal 100 in blocks of 50 absentee ballots"), .review, 307866⟩,
  -- The last block counted may be incomplete and so may contain fewer votes.
  ⟨.permission, "The last block counted", .yes, .no, "be incomplete and so may contain fewer votes", [], (.fact "be incomplete and so may contain fewer votes"), .review, 307867⟩
]
def art17477p4 : Array Rule := #[
  -- (22) Tellers Sign Blocks. After completing and agreeing to the totals, both tellers shall sign their block sheet and block envelope.
  ⟨.duty, "Tellers Sign Blocks. After completing and agreeing to the totals, both tellers", .yes, .no, "sign their block sheet and block envelope", [], (.fact "sign their block sheet and block envelope"), .review, 307868⟩,
  -- They shall place the ballots and the tally sheet in the manila ballot envelope and return it to the clerk.
  ⟨.duty, "They", .yes, .no, "place the ballots and the tally sheet in the manila ballot envelope and return it to the clerk", [], (.fact "place the ballots and the tally sheet in the manila ballot envelope and return it to the clerk"), .review, 307869⟩,
  -- (23) Count all Valid Absentee and Challenged Ballots.
  ⟨.statement, "", .yes, .no, "(23) Count all Valid Absentee and Challenged Ballots.", [], (.fact "(23) Count all Valid Absentee and Challenged Ballots."), .nonoperative, 307870⟩,
  -- All ballots shall be counted accurately as marked.
  ⟨.duty, "All ballots", .yes, .no, "be counted accurately as marked", [], (.fact "be counted accurately as marked"), .review, 307871⟩,
  -- A ballot may not be rejected for any technical error if it is possible to determine the voter's choice.
  ⟨.ban, "A ballot", (.fact "if it is possible to determine the voter's choice"), .no, "be rejected for any technical error", [], (.fact "be rejected for any technical error"), .review, 307872⟩,
  -- All votes shall be counted for the persons for whom they were intended, so far as the intent can be clearly ascertained from the ballots themselves.
  ⟨.duty, "All votes", .yes, .no, "be counted for the persons for whom they were intended, so far as the intent can be clearly ascertained from the ballots themselves", [], (.fact "be counted for the persons for whom they were intended, so far as the intent can be clearly ascertained from the ballots themselves"), .review, 307873⟩,
  -- (24) Invalidating Marks. Electionofficersshall not count a ballot containing any mark clearly designed to let electionofficers knowthat a certain person voted in a certain way.
  ⟨.statement, "", .yes, .no, "(24) Invalidating Marks. Electionofficersshall not count a ballot containing any mark clearly designed to let electionofficers knowthat a certain person voted in a certain way.", [], (.fact "(24) Invalidating Marks. Electionofficersshall not count a ballot containing any mark clearly designed to let electionofficers knowthat a certain person voted in a certain way."), .nonoperative, 307874⟩,
  -- If a voter writes his name or marks his absentee ballot with the letters of his name, these are distinguishing marks which identify a voter.
  ⟨.statement, "", .yes, .no, "If a voter writes his name or marks his absentee ballot with the letters of his name, these are distinguishing marks which identify a voter.", [], (.fact "If a voter writes his name or marks his absentee ballot with the letters of his name, these are distinguishing marks which identify a voter."), .nonoperative, 307875⟩,
  -- The tellers shall count a blank vote for every office and question on such a ballot.
  ⟨.duty, "The tellers", .yes, .no, "count a blank vote for every office and question on such a ballot", [], (.fact "count a blank vote for every office and question on such a ballot"), .review, 307876⟩,
  -- (25) Over-Voted Offices. No votes shall be counted for an office when a voter marks more candidates than are to be elected.
  ⟨.duty, "Over-Voted Offices. No votes", (.fact "when a voter marks more candidates than are to be elected"), .no, "be counted for an office", [], (.fact "be counted for an office"), .review, 307877⟩,
  -- An over-vote shall be tallied as a blank vote, but the remaining valid votes for other offices on the ballot shall be counted.
  ⟨.duty, "An over-vote", .yes, .no, "be tallied as a blank vote, but the remaining valid votes for other offices on the ballot shall be counted", [], (.fact "be tallied as a blank vote, but the remaining valid votes for other offices on the ballot shall be counted"), .review, 307878⟩,
  -- (26) Write-Ins. A write-in or sticker vote shall be counted whenever the intent of the voter can reasonably be determined, whether or not the voter has omitted the address or has made a mistake in the name or address of the candidate.
  ⟨.duty, "Write-Ins. A write-in or sticker vote", (.fact "whenever the intent of the voter can reasonably be determined, whether or not the voter has omitted the address or has made a mistake in the name or address of the candidate"), .no, "be counted", [], (.fact "be counted"), .review, 307879⟩,
  -- The voter is not required to mark an "X" beside the name.
  ⟨.statement, "", .yes, .no, "The voter is not required to mark an \"X\" beside the name.", [], (.fact "The voter is not required to mark an \"X\" beside the name."), .nonoperative, 307880⟩,
  -- (27) Completing the Tallies. The clerk and warden shall enter the results of each block of absentee ballots on the total tally sheet.
  ⟨.duty, "Completing the Tallies. The clerk and warden", .yes, .no, "enter the results of each block of absentee ballots on the total tally sheet", [], (.fact "enter the results of each block of absentee ballots on the total tally sheet"), .review, 307881⟩,
  -- (28) Separate Tallies. The challenged and absentee votes shall be recorded separately from the voting machine totals on the tally sheets.
  ⟨.duty, "Separate Tallies. The challenged and absentee votes", .yes, .no, "be recorded separately from the voting machine totals on the tally sheets", [], (.fact "be recorded separately from the voting machine totals on the tally sheets"), .review, 307882⟩,
  -- (29) Total Results. To get the total results, the clerk shall add the machine totals, which include any write-in votes on the machines, and the absentee and challenged votes.
  ⟨.duty, "Total Results. To get the total results, the clerk", .yes, .no, "add the machine totals, which include any write-in votes on the machines, and the absentee and challenged votes", [], (.fact "add the machine totals, which include any write-in votes on the machines, and the absentee and challenged votes"), .review, 307883⟩,
  -- The clerk shall record these totals on the total tally sheet.
  ⟨.duty, "The clerk", .yes, .no, "record these totals on the total tally sheet", [], (.fact "record these totals on the total tally sheet"), .draft, 307884⟩,
  -- (30) Warden and Clerk Sign Total Tally Sheet.
  ⟨.statement, "", .yes, .no, "(30) Warden and Clerk Sign Total Tally Sheet.", [], (.fact "(30) Warden and Clerk Sign Total Tally Sheet."), .nonoperative, 307885⟩,
  -- After all votes have been checked and tallied, the clerk shall write the date, ward and precinct, and city or town on the total tally sheet.
  ⟨.duty, "the clerk", (.fact "After all votes have been checked and tallied"), .no, "write the date, ward and precinct, and city or town on the total tally sheet", [], (.fact "write the date, ward and precinct, and city or town on the total tally sheet"), .review, 307886⟩,
  -- The warden and clerk shall then sign the total tally sheet.
  ⟨.duty, "The warden and clerk", .yes, .no, "then sign the total tally sheet", [], (.fact "then sign the total tally sheet"), .draft, 307887⟩,
  -- They shall attach the results paper tape, if any, to the total tally sheet.
  ⟨.duty, "They", (.fact "if any, to the total tally sheet"), .no, "attach the results paper tape", [], (.fact "attach the results paper tape"), .review, 307888⟩,
  -- (31) Place Total Tally Sheet Into Envelope.
  ⟨.statement, "", .yes, .no, "(31) Place Total Tally Sheet Into Envelope.", [], (.fact "(31) Place Total Tally Sheet Into Envelope."), .nonoperative, 307889⟩,
  -- The warden and clerk shall place the total tally sheet and the results paper tape, if any, in an envelope, seal it and sign the outside of the envelope.
  ⟨.duty, "The warden and clerk", (.fact "if any, in an envelope, seal it and sign the outside of the envelope"), .no, "place the total tally sheet and the results paper tape", [], (.fact "place the total tally sheet and the results paper tape"), .review, 307890⟩,
  -- This envelope shall be kept separate.
  ⟨.duty, "This envelope", .yes, .no, "be kept separate", [], (.fact "be kept separate"), .review, 307891⟩
]
def art17477p5 : Array Rule := #[
  -- (32) The Clerk Shall Complete All Official Records.
  ⟨.duty, "The Clerk", .yes, .no, "Complete All Official Records", [], (.fact "Complete All Official Records"), .draft, 307892⟩,
  -- (33) Close the Machines. (a) Election officers shall close up, lock, and seal the machine.
  ⟨.duty, "Close the Machines. (a) Election officers", .yes, .no, "close up, lock, and seal the machine", [], (.fact "close up, lock, and seal the machine"), .review, 307893⟩,
  -- (b) They shall fill out the form on the proper key envelope enteringthe machine number, precinct number, if any, poll location, new seal number and the number on the protective counter.
  ⟨.duty, "They", (.fact "if any, poll location, new seal number and the number on the protective counter"), .no, "fill out the form on the proper key envelope enteringthe machine number, precinct number", [], (.fact "fill out the form on the proper key envelope enteringthe machine number, precinct number"), .review, 307894⟩,
  -- (c) Election officers shall place machine keys in the envelope, seal the envelope, and place the sealed envelope in the container with the official election material, or in the custody of the warden.
  ⟨.duty, "Election officers", .yes, .no, "place machine keys in the envelope, seal the envelope, and place the sealed envelope in the container with the official election material, or in the custody of the warden", [], (.fact "place machine keys in the envelope, seal the envelope, and place the sealed envelope in the container with the official election material, or in the custody of the warden"), .review, 307895⟩,
  -- (34) Announce Final Returns. (34A) Reporting Results to Central Reporting Service.
  ⟨.statement, "", .yes, .no, "(34) Announce Final Returns. (34A) Reporting Results to Central Reporting Service.", [], (.fact "(34) Announce Final Returns. (34A) Reporting Results to Central Reporting Service."), .nonoperative, 307896⟩,
  -- The clerk may report by telephone the results of final precinct tallies for any presidential preference primary, state primary or general election to a central media reporting service in consideration for a contribution, in an amount approved by the state secretary, to the respective state-wide municipal clerks association to be used for continuing education programs for municipal clerks.
  ⟨.permission, "The clerk", .yes, .no, "report by telephone the results of final precinct tallies for any presidential preference primary, state primary or general election to a central media reporting service in consideration for a contribution, in an amount approved by the state secretary, to the respective state-wide municipal clerks association to be used for continuing education programs for municipal clerks", [], (.fact "report by telephone the results of final precinct tallies for any presidential preference primary, state primary or general election to a central media reporting service in consideration for a contribution, in an amount approved by the state secretary, to the respective state-wide municipal clerks association to be used for continuing education programs for municipal clerks"), .review, 307897⟩,
  -- (35) Package all ElectionMaterials.
  ⟨.statement, "", .yes, .no, "(35) Package all ElectionMaterials.", [], (.fact "(35) Package all ElectionMaterials."), .nonoperative, 307898⟩,
  -- Election officers shall place any election materials in the container supplied by the election authority.
  ⟨.duty, "Election officers", .yes, .no, "place any election materials in the container supplied by the election authority", [], (.fact "place any election materials in the container supplied by the election authority"), .draft, 307899⟩,
  -- (36) Election Officers shall not Throw Anything Away.
  ⟨.ban, "Election Officers", .yes, .no, "Throw Anything Away", [], (.fact "Throw Anything Away"), .draft, 307900⟩,
  -- REGULATORY AUTHORITY 950 CMR 53.00: M.G.L. c. 54, § 37.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 53.00: M.G.L. c. 54, § 37.", [], (.fact "REGULATORY AUTHORITY 950 CMR 53.00: M.G.L. c. 54, § 37."), .nonoperative, 307901⟩
]
def art17477 : Article := ⟨17477,"950 CMR 53.04",((art17477p0 ++ (art17477p1 ++ art17477p2)) ++ (art17477p3 ++ (art17477p4 ++ art17477p5)))⟩

-- 950 CMR 54.01 https://www.mass.gov/regulations/950-CMR-5400-voting-and-counting-procedures-for-electronic-voting-systems
def art17478p0 : Array Rule := #[
  -- (1) Election Officers Assigned to Each Polling Place.
  ⟨.statement, "", .yes, .no, "(1) Election Officers Assigned to Each Polling Place.", [], (.fact "(1) Election Officers Assigned to Each Polling Place."), .nonoperative, 307902⟩,
  -- Each precinct must have assigned to it a warden, clerk, and at least two inspectors (in cities, four), unless in a town where five or fewer precincts vote in the same building the selectmen decide otherwise under M.G.L. c. 54, § 24.
  ⟨.duty, "Each precinct", .yes, (.fact "unless in a town where five or fewer precincts vote in the same building the selectmen decide otherwise under M.G.L. c. 54, § 24"), "have assigned to it a warden, clerk, and at least two inspectors (in cities, four)", [], (.fact "have assigned to it a warden, clerk, and at least two inspectors (in cities, four)"), .review, 307903⟩,
  -- In addition, precincts may have a deputy clerk, deputy warden, additional inspectors as are needed to run the election, and as many tellers as are necessary to process the ballots after the election.
  ⟨.permission, "In addition, precincts", .yes, .no, "have a deputy clerk, deputy warden, additional inspectors as are needed to run the election, and as many tellers as are necessary to process the ballots after the election", [], (.fact "have a deputy clerk, deputy warden, additional inspectors as are needed to run the election, and as many tellers as are necessary to process the ballots after the election"), .review, 307904⟩,
  -- (2) Election Officers Must Represent Political Parties.
  ⟨.duty, "Election Officers", .yes, .no, "Represent Political Parties", [], (.fact "Represent Political Parties"), .draft, 307905⟩,
  -- Within each precinct, the election officers must equally represent the two leading political parties.
  ⟨.duty, "the election officers", (.fact "Within each precinct"), .no, "equally represent the two leading political parties", [], (.fact "equally represent the two leading political parties"), .review, 307906⟩,
  -- However, two of the officers in each precinct may be unenrolled.
  ⟨.permission, "However, two of the officers in each precinct", .yes, .no, "be unenrolled", [], (.fact "be unenrolled"), .review, 307907⟩,
  -- The warden and deputy warden must be from the same party and different from that of the clerk and deputy clerk.
  ⟨.duty, "The warden and deputy warden", .yes, .no, "be from the same party and different from that of the clerk and deputy clerk", [], (.fact "be from the same party and different from that of the clerk and deputy clerk"), .review, 307908⟩,
  -- No more than half the inspectors may be from the same party.
  ⟨.ban, "more than half the inspectors", .yes, .no, "be from the same party", [], (.fact "be from the same party"), .review, 307909⟩,
  -- Party representation requirements apply only if the chairman of the city or town committee of each political party or the chairman of the state committee of such party files with the registrars lists of enrolled members of the party who desire appointment as election officers under M.G.L. c. 54, §§ 11B, 12 and 13.
  ⟨.statement, "", .yes, .no, "Party representation requirements apply only if the chairman of the city or town committee of each political party or the chairman of the state committee of such party files with the registrars lists of enrolled members of the party who desire appointment as election officers under M.G.L. c. 54, §§ 11B, 12 and 13.", [], (.fact "Party representation requirements apply only if the chairman of the city or town committee of each political party or the chairman of the state committee of such party files with the registrars lists of enrolled members of the party who desire appointment as election officers under M.G.L. c. 54, §§ 11B, 12 and 13."), .nonoperative, 307910⟩,
  -- (3) Warden: General Duties and Authority.
  ⟨.statement, "", .yes, .no, "(3) Warden: General Duties and Authority.", [], (.fact "(3) Warden: General Duties and Authority."), .nonoperative, 307911⟩,
  -- The warden shall be the chief election officer at the polling place.
  ⟨.construction, "The warden", .yes, .no, "be the chief election officer at the polling place", [], (.fact "be the chief election officer at the polling place"), .review, 307912⟩,
  -- The warden shall supervise the other precinct election officers before the polls open, during the election, and while the ballots are processed.
  ⟨.duty, "The warden", .yes, .no, "supervise the other precinct election officers before the polls open, during the election, and while the ballots are processed", [], (.fact "supervise the other precinct election officers before the polls open, during the election, and while the ballots are processed"), .review, 307913⟩,
  -- The warden is responsible for maintaining order and handling violations of election law by election officers or others.
  ⟨.statement, "", .yes, .no, "The warden is responsible for maintaining order and handling violations of election law by election officers or others.", [], (.fact "The warden is responsible for maintaining order and handling violations of election law by election officers or others."), .nonoperative, 307914⟩,
  -- The warden may use police assistance when necessary.
  ⟨.permission, "The warden", (.fact "when necessary"), .no, "use police assistance", [], (.fact "use police assistance"), .draft, 307915⟩,
  -- If the warden leaves, his deputy shall be in charge, but if there is no deputy, he shall designate a qualified election officer to be in charge.
  ⟨.duty, "his deputy", (.both (.fact "If the warden leaves") (.fact "if there is no deputy, he shall designate a qualified election officer to be in charge")), .no, "be in charge, but", [], (.fact "be in charge, but"), .review, 307916⟩,
  -- (4) Clerk: General Duties. The election clerk shall keep a record of all facts relating to the proceedings of the election required by law to be recorded.
  ⟨.duty, "Clerk: General Duties. The election clerk", .yes, .no, "keep a record of all facts relating to the proceedings of the election required by law to be recorded", [], (.fact "keep a record of all facts relating to the proceedings of the election required by law to be recorded"), .review, 307917⟩,
  -- The clerk shall note any unusual happenings during the conduct of the election.
  ⟨.duty, "The clerk", .yes, .no, "note any unusual happenings during the conduct of the election", [], (.fact "note any unusual happenings during the conduct of the election"), .draft, 307918⟩,
  -- The clerk is responsible for maintaining the Election Record and filling out forms.
  ⟨.statement, "", .yes, .no, "The clerk is responsible for maintaining the Election Record and filling out forms.", [], (.fact "The clerk is responsible for maintaining the Election Record and filling out forms."), .nonoperative, 307919⟩,
  -- The clerk shall read and record the ballot box register before and after the election.
  ⟨.duty, "The clerk", .yes, .no, "read and record the ballot box register before and after the election", [], (.fact "read and record the ballot box register before and after the election"), .review, 307920⟩,
  -- (5) Inspectors: General Duties. Inspectors shall be assigned to duties by the warden.
  ⟨.duty, "Inspectors: General Duties. Inspectors", .yes, .no, "be assigned to duties by the warden", [], (.fact "be assigned to duties by the warden"), .review, 307921⟩,
  -- An inspector or other election officer shall be assigned to the demonstration marking unit to instruct voters on its use and to observe voters in order to offer assistance to those having difficulties.
  ⟨.duty, "An inspector or other election officer", .yes, .no, "be assigned to the demonstration marking unit to instruct voters on its use and to observe voters in order to offer assistance to those having difficulties", [], (.fact "be assigned to the demonstration marking unit to instruct voters on its use and to observe voters in order to offer assistance to those having difficulties"), .review, 307922⟩,
  -- Two election officers of different political parties shall be assigned to the check-in area at the entrance to the voting area.
  ⟨.duty, "Two election officers of different political parties", .yes, .no, "be assigned to the check-in area at the entrance to the voting area", [], (.fact "be assigned to the check-in area at the entrance to the voting area"), .review, 307923⟩,
  -- Two other election officers of different political parties shall be stationed at the voting area exit.
  ⟨.duty, "Two other election officers of different political parties", .yes, .no, "be stationed at the voting area exit", [], (.fact "be stationed at the voting area exit"), .review, 307924⟩,
  -- Party representation requirements may not apply under 950 CMR 54.01(2).
  ⟨.construction, "Party representation requirements", .yes, .no, "apply under 950 CMR 54.01(2)", [], (.fact "apply under 950 CMR 54.01(2)"), .review, 307925⟩
]
def art17478 : Article := ⟨17478,"950 CMR 54.01",art17478p0⟩

-- 950 CMR 54.02 https://www.mass.gov/regulations/950-CMR-5400-voting-and-counting-procedures-for-electronic-voting-systems
def art17479p0 : Array Rule := #[
  -- (1) City or Town Clerk Responsible for Testing.
  ⟨.statement, "", .yes, .no, "(1) City or Town Clerk Responsible for Testing.", [], (.fact "(1) City or Town Clerk Responsible for Testing."), .nonoperative, 307926⟩,
  -- The vendor for each electronic voting system shall conduct a training session before each election which all new city or town clerks shall attend.
  ⟨.duty, "The vendor for each electronic voting system", .yes, .no, "conduct a training session before each election which all new city or town clerks shall attend", [], (.fact "conduct a training session before each election which all new city or town clerks shall attend"), .review, 307927⟩,
  -- The city or town clerk shall be fully responsible for all pre-election testing and for counting the ballots after the election.
  ⟨.duty, "The city or town clerk", .yes, .no, "be fully responsible for all pre-election testing and for counting the ballots after the election", [], (.fact "be fully responsible for all pre-election testing and for counting the ballots after the election"), .review, 307928⟩,
  -- This responsibility shall not be delegated to the vendor.
  ⟨.ban, "This responsibility", .yes, .no, "be delegated to the vendor", [], (.fact "be delegated to the vendor"), .review, 307929⟩,
  -- (2) Ballot Testing. For punch-cards only, no later than two weeks after the delivery of ballots for state elections, the city or town clerk shall randomly select a sufficient number of punchcard ballots to be inserted into at least one marking unit per precinct to test adequately whether the punchcards fit into the marking units.
  ⟨.duty, "Ballot Testing. For punch-cards only, no later than two weeks after the delivery of ballots for state elections, the city or town clerk", .yes, .no, "randomly select a sufficient number of punchcard ballots to be inserted into at least one marking unit per precinct to test adequately whether the punchcards fit into the marking units", [⟨"no later than two weeks",.le,2,1,"week"⟩], (.fact "randomly select a sufficient number of punchcard ballots to be inserted into at least one marking unit per precinct to test adequately whether the punchcards fit into the marking units"), .review, 307930⟩,
  -- The city or town clerk shall immediately notify the Director of Elections if the test demonstrates an improper fit.
  ⟨.duty, "The city or town clerk", (.fact "if the test demonstrates an improper fit"), .no, "immediately notify the Director of Elections", [], (.fact "immediately notify the Director of Elections"), .draft, 307931⟩,
  -- (3) Vendor Responsibility. Any marking units stored by the vendor must be delivered by the vendor to the city or town clerk no later than one week after the delivery of the ballots for the state primary and general elections for the purpose of permitting the city or town clerk to complete the ballot testing requirement.
  ⟨.duty, "Vendor Responsibility. Any marking units stored by the vendor", .yes, .no, "be delivered by the vendor to the city or town clerk no later than one week after the delivery of the ballots for the state primary and general elections for the purpose of permitting the city or town clerk to complete the ballot testing requirement", [⟨"no later than one week",.le,1,1,"week"⟩], (.fact "be delivered by the vendor to the city or town clerk no later than one week after the delivery of the ballots for the state primary and general elections for the purpose of permitting the city or town clerk to complete the ballot testing requirement"), .review, 307932⟩,
  -- Any additional cost incurred by the Secretary as a result of the failure of the vendor to deliver the marking units on time pursuant to 950 CMR 54.02 shall be the responsibility of the vendor.
  ⟨.construction, "Any additional cost incurred by the Secretary as a result of the failure of the vendor to deliver the marking units on time pursuant to 950 CMR 54.02", .yes, .no, "be the responsibility of the vendor", [], (.fact "be the responsibility of the vendor"), .review, 307933⟩,
  -- (4) Computer Program Testing. Under the supervision of the city or town clerk a "test deck" shall be prepared of at least 50 punch cards or optical scanner ballots marked in such a way as to:
  ⟨.duty, "Computer Program Testing. Under the supervision of the city or town clerk a \"test deck\"", .yes, .no, "be prepared of at least 50 punch cards or optical scanner ballots marked in such a way as to", [], (.fact "be prepared of at least 50 punch cards or optical scanner ballots marked in such a way as to"), .review, 307934⟩,
  -- (a) adequately test the computer program;
  ⟨.statement, "", .yes, .no, "(a) adequately test the computer program;", [], (.fact "(a) adequately test the computer program;"), .nonoperative, 307935⟩,
  -- (b) demonstrate rejection of overvoted punchcards or optical scanner ballots;
  ⟨.statement, "", .yes, .no, "(b) demonstrate rejection of overvoted punchcards or optical scanner ballots;", [], (.fact "(b) demonstrate rejection of overvoted punchcards or optical scanner ballots;"), .nonoperative, 307936⟩,
  -- and (c) test any other contents of the program which may have a bearing upon the accuracy of the count.
  ⟨.permission, "and (c) test any other contents of the program", (.both (.fact "upon the accuracy of the count") (.fact "which")), .no, "have a bearing", [], (.fact "have a bearing"), .review, 307937⟩,
  -- The test deck must contain at least the elements provided in a model test deck prepared by the Secretary.
  ⟨.duty, "The test deck", .yes, .no, "contain at least the elements provided in a model test deck prepared by the Secretary", [], (.fact "contain at least the elements provided in a model test deck prepared by the Secretary"), .draft, 307938⟩,
  -- For primaries a "test deck" of cards/ballots must be prepared and tested for each political party.
  ⟨.duty, "For primaries a \"test deck\" of cards/ballots", .yes, .no, "be prepared and tested for each political party", [], (.fact "be prepared and tested for each political party"), .review, 307939⟩,
  -- If more than one punch card or optical scanner ballot format is used in any election, all such formats shall be tested using the proper program and test deck.
  ⟨.duty, "all such formats", (.fact "If more than one punch card or optical scanner ballot format is used in any election"), .no, "be tested using the proper program and test deck", [], (.fact "be tested using the proper program and test deck"), .review, 307940⟩,
  -- Written notice of the time and place of the computer program test shall be given by the city or town clerk to the chairman of the city or town committee of each political party, and shall be posted in the city or town clerk's office, at least three days before the test.
  ⟨.duty, "Written notice of the time and place of the computer program test", .yes, .no, "be given by the city or town clerk to the chairman of the city or town committee of each political party, and shall be posted in the city or town clerk's office, at least three days before the test", [⟨"at least three days",.ge,3,1,"day"⟩], (.both (.fact "be given by the city or town clerk to the chairman of the city or town committee of each political party,") (.fact "be posted in the city or town clerk's office, at least three days before the test")), .review, 307941⟩,
  -- (5) Time of Computer Program Testing.
  ⟨.statement, "", .yes, .no, "(5) Time of Computer Program Testing.", [], (.fact "(5) Time of Computer Program Testing."), .nonoperative, 307942⟩,
  -- The computer program must be tested using the test deck no later than four days before each election.
  ⟨.duty, "The computer program", .yes, .no, "be tested using the test deck no later than four days before each election", [⟨"no later than four days",.le,4,1,"day"⟩], (.fact "be tested using the test deck no later than four days before each election"), .review, 307943⟩,
  -- A copy of the computer print out of the test results, dated and signed by the city or town clerk, shall be filed at once with the Secretary for state elections.
  ⟨.duty, "A copy of the computer print out of the test results, dated and signed by the city or town clerk", .yes, .no, "be filed at once with the Secretary for state elections", [], (.fact "be filed at once with the Secretary for state elections"), .review, 307944⟩,
  -- For punch-cards only, another test must be completed immediately before the program is used to count the ballots, and a final test immediately after the ballots are counted.
  ⟨.duty, "For punch-cards only, another test", .yes, .no, "be completed immediately before the program is used to count the ballots, and a final test immediately after the ballots are counted", [], (.fact "be completed immediately before the program is used to count the ballots, and a final test immediately after the ballots are counted"), .review, 307945⟩,
  -- (6) Computer Program Delivered to Secretary.
  ⟨.statement, "", .yes, .no, "(6) Computer Program Delivered to Secretary.", [], (.fact "(6) Computer Program Delivered to Secretary."), .nonoperative, 307946⟩,
  -- Each vendor or city or town official that prepares a computer program for a state election shall deliver an exact duplicate of the program to the Secretary, along with a certificate signed by the preparer, naming the election jurisdiction for which the program was prepared, and stating that the program is an exact duplicate of the program sent to that jurisdiction.
  ⟨.duty, "Each vendor or city or town official", (.fact "that prepares a computer program for a state election"), .no, "deliver an exact duplicate of the program to the Secretary, along with a certificate signed by the preparer, naming the election jurisdiction for which the program was prepared, and stating that the program is an exact duplicate of the program sent to that jurisdiction", [], (.fact "deliver an exact duplicate of the program to the Secretary, along with a certificate signed by the preparer, naming the election jurisdiction for which the program was prepared, and stating that the program is an exact duplicate of the program sent to that jurisdiction"), .review, 307947⟩,
  -- (7) Security of Computer Programs.
  ⟨.statement, "", .yes, .no, "(7) Security of Computer Programs.", [], (.fact "(7) Security of Computer Programs."), .nonoperative, 307948⟩,
  -- The city or town clerk shall secure all computer programs, test decks, and computer results in a container sealed and stored in a secure location.
  ⟨.duty, "The city or town clerk", .yes, .no, "secure all computer programs, test decks, and computer results in a container sealed and stored in a secure location", [], (.fact "secure all computer programs, test decks, and computer results in a container sealed and stored in a secure location"), .review, 307949⟩
]
def art17479p1 : Array Rule := #[
  -- (8) Reporting Requirements. The city or town clerk shall report all computer problems, including tabulation errors and mechanical failures, to the Secretary.
  ⟨.duty, "Reporting Requirements. The city or town clerk", .yes, .no, "report all computer problems, including tabulation errors and mechanical failures, to the Secretary", [], (.fact "report all computer problems, including tabulation errors and mechanical failures, to the Secretary"), .review, 307950⟩
]
def art17479 : Article := ⟨17479,"950 CMR 54.02",(art17479p0 ++ art17479p1)⟩

-- 950 CMR 54.03 https://www.mass.gov/regulations/950-CMR-5400-voting-and-counting-procedures-for-electronic-voting-systems
def art17480p0 : Array Rule := #[
  -- (1) Election Officers Report to Polling Place.
  ⟨.statement, "", .yes, .no, "(1) Election Officers Report to Polling Place.", [], (.fact "(1) Election Officers Report to Polling Place."), .nonoperative, 307951⟩,
  -- All election officers must report to work at the polling place at a time to be determined by the city or town clerk, so as to be able to complete all preliminary work and to allow the polls to open on time.
  ⟨.duty, "All election officers", .yes, .no, "report to work at the polling place at a time to be determined by the city or town clerk, so as to be able to complete all preliminary work and to allow the polls to open on time", [], (.fact "report to work at the polling place at a time to be determined by the city or town clerk, so as to be able to complete all preliminary work and to allow the polls to open on time"), .review, 307952⟩,
  -- They must be sworn in before beginning to work.
  ⟨.duty, "They", .yes, .no, "be sworn in before beginning to work", [], (.fact "be sworn in before beginning to work"), .review, 307953⟩,
  -- Election officers shall open the polling place on time.
  ⟨.duty, "Election officers", .yes, .no, "open the polling place on time", [], (.fact "open the polling place on time"), .draft, 307954⟩,
  -- (2) Replacement of Election Officers.
  ⟨.statement, "", .yes, .no, "(2) Replacement of Election Officers.", [], (.fact "(2) Replacement of Election Officers."), .nonoperative, 307955⟩,
  -- If an election officer assigned to a polling place fails to appear or leaves, the city or town clerk shall be notified.
  ⟨.duty, "the city or town clerk", (.fact "If an election officer assigned to a polling place fails to appear or leaves"), .no, "be notified", [], (.fact "be notified"), .review, 307956⟩,
  -- Replacements shall be sent, or the corresponding deputy election officer shall be designated as the replacement.
  ⟨.duty, "Replacements", .yes, .no, "be sent, or the corresponding deputy election officer shall be designated as the replacement", [], (.fact "be sent, or the corresponding deputy election officer shall be designated as the replacement"), .review, 307957⟩,
  -- (3) Arrange the Polling Place. The voting booths, ballot box, fiberboard boxes with punch cards and ballot envelopes, and the metal transportation box must be in full view at all times.
  ⟨.duty, "Arrange the Polling Place. The voting booths, ballot box, fiberboard boxes with punch cards and ballot envelopes, and the metal transportation box", .yes, .no, "be in full view at all times", [], (.fact "be in full view at all times"), .review, 307958⟩,
  -- A guard rail shall be arranged to prevent unauthorized people from interfering with or observing people who are voting.
  ⟨.duty, "A guard rail", .yes, .no, "be arranged to prevent unauthorized people from interfering with or observing people who are voting", [], (.fact "be arranged to prevent unauthorized people from interfering with or observing people who are voting"), .review, 307959⟩,
  -- (4) Place Demonstration Marking Units at Entrance.
  ⟨.statement, "", .yes, .no, "(4) Place Demonstration Marking Units at Entrance.", [], (.fact "(4) Place Demonstration Marking Units at Entrance."), .nonoperative, 307960⟩,
  -- One or more marking units must be outside the guard rail for providing instruction to voters.
  ⟨.duty, "One or more marking units", .yes, .no, "be outside the guard rail for providing instruction to voters", [], (.fact "be outside the guard rail for providing instruction to voters"), .review, 307961⟩,
  -- (5) Signs to be Posted. The following items shall be posted in a conspicuous place inside the polls but outside the guard rail:
  ⟨.duty, "Signs to be Posted. The following items", .yes, .no, "be posted in a conspicuous place inside the polls but outside the guard rail", [], (.fact "be posted in a conspicuous place inside the polls but outside the guard rail"), .review, 307962⟩,
  -- (a) Three specimen ballots (for each party in also, put in required return primaries).
  ⟨.statement, "", .yes, .no, "(a) Three specimen ballots (for each party in also, put in required return primaries).", [], (.fact "(a) Three specimen ballots (for each party in also, put in required return primaries)."), .nonoperative, 307963⟩,
  -- (b) three "Instructions to Voters" cards
  ⟨.statement, "", .yes, .no, "(b) three \"Instructions to Voters\" cards", [], (.fact "(b) three \"Instructions to Voters\" cards"), .nonoperative, 307964⟩,
  -- (c) three "Penalties Upon Voter" cards
  ⟨.statement, "", .yes, .no, "(c) three \"Penalties Upon Voter\" cards", [], (.fact "(c) three \"Penalties Upon Voter\" cards"), .nonoperative, 307965⟩,
  -- (6) Ballots or Booklets Correct. Election officers shall check the punch-card ballots or booklets or the optical scanner ballots against a specimen ballot to see that they are the correct ballots or booklets for the polling place.
  ⟨.duty, "Ballots or Booklets Correct. Election officers", .yes, .no, "check the punch-card ballots or booklets or the optical scanner ballots against a specimen ballot to see that they are the correct ballots or booklets for the polling place", [], (.fact "check the punch-card ballots or booklets or the optical scanner ballots against a specimen ballot to see that they are the correct ballots or booklets for the polling place"), .review, 307966⟩,
  -- The name (and number, if any) of each office and candidate shall be checked.
  ⟨.duty, "The name (and number", (.fact "if any) of each office and candidate"), .no, "be checked", [], (.fact "be checked"), .review, 307967⟩,
  -- If the ballots or booklets are incorrect, the warden shall call the city or town clerk.
  ⟨.duty, "the warden", (.fact "If the ballots or booklets are incorrect"), .no, "call the city or town clerk", [], (.fact "call the city or town clerk"), .review, 307968⟩,
  -- Incorrect ballots or booklets shall not be used.
  ⟨.ban, "Incorrect ballots or booklets", .yes, .no, "be used", [], (.fact "be used"), .review, 307969⟩,
  -- (7) Marking units in Working Order.
  ⟨.statement, "", .yes, .no, "(7) Marking units in Working Order.", [], (.fact "(7) Marking units in Working Order."), .nonoperative, 307970⟩,
  -- Where punch-cards are used, a marking unit shall be provided for every 125 voters in the precinct, with an implement attached for punching the punch-card ballots.
  ⟨.duty, "a marking unit", (.fact "Where punch-cards are used"), .no, "be provided for every 125 voters in the precinct, with an implement attached for punching the punch-card ballots", [], (.fact "be provided for every 125 voters in the precinct, with an implement attached for punching the punch-card ballots"), .review, 307971⟩,
  -- Election officers shall test punch a demonstrator card in each marking unit to ensure it is in working order.
  ⟨.duty, "Election officers", .yes, .no, "test punch a demonstrator card in each marking unit to ensure it is in working order", [], (.fact "test punch a demonstrator card in each marking unit to ensure it is in working order"), .draft, 307972⟩,
  -- Marking units shall be tested frequently throughout the day.
  ⟨.duty, "Marking units", .yes, .no, "be tested frequently throughout the day", [], (.fact "be tested frequently throughout the day"), .review, 307973⟩,
  -- If a marking unit is not working properly or a booklet is defaced, the light shall be turned off and the unit turned upside down until it can be repaired.
  ⟨.duty, "the light", (.fact "If a marking unit is not working properly or a booklet is defaced"), .no, "be turned off and the unit turned upside down until it can be repaired", [], (.fact "be turned off and the unit turned upside down until it can be repaired"), .review, 307974⟩
]
def art17480p1 : Array Rule := #[
  -- The city or town clerk shall be notified if additional books are needed.
  ⟨.duty, "The city or town clerk", (.fact "if additional books are needed"), .no, "be notified", [], (.fact "be notified"), .review, 307975⟩,
  -- (8) Count and Record the Number of Ballots.
  ⟨.statement, "", .yes, .no, "(8) Count and Record the Number of Ballots.", [], (.fact "(8) Count and Record the Number of Ballots."), .nonoperative, 307976⟩,
  -- Election officers shall count and record the actual number of punch cards or optical scanner ballots received in the polling place.
  ⟨.duty, "Election officers", .yes, .no, "count and record the actual number of punch cards or optical scanner ballots received in the polling place", [], (.fact "count and record the actual number of punch cards or optical scanner ballots received in the polling place"), .review, 307977⟩,
  -- (9) Set Up Check-In and Check-Out Tables.
  ⟨.statement, "", .yes, .no, "(9) Set Up Check-In and Check-Out Tables.", [], (.fact "(9) Set Up Check-In and Check-Out Tables."), .nonoperative, 307978⟩,
  -- An election officer shall lay out the voting list and one stack of punch cards or optical scanner ballots, for each party in a primary, and envelopes or ballot sleeves on the check-in table.
  ⟨.duty, "An election officer", .yes, .no, "lay out the voting list and one stack of punch cards or optical scanner ballots, for each party in a primary, and envelopes or ballot sleeves on the check-in table", [], (.fact "lay out the voting list and one stack of punch cards or optical scanner ballots, for each party in a primary, and envelopes or ballot sleeves on the check-in table"), .review, 307979⟩,
  -- An election officer shall also set up the voting list on the check-out table near the ballot box.
  ⟨.duty, "An election officer", .yes, .no, "also set up the voting list on the check-out table near the ballot box", [], (.fact "also set up the voting list on the check-out table near the ballot box"), .draft, 307980⟩,
  -- At the biennial state election, copies of the official information for voters pamphlet, at least one for every 100 registered voters in the precinct, shall be available to voters at the check-in area.
  ⟨.duty, "At the biennial state election, copies of the official information for voters pamphlet, at least one for every 100 registered voters in the precinct", .yes, .no, "be available to voters at the check-in area", [], (.fact "be available to voters at the check-in area"), .review, 307981⟩,
  -- (10) Ballot Box. The ballot box shall be placed away from the door, inside the rail, next to the check-out table so it is available to the voters as they leave the polling place.
  ⟨.duty, "Ballot Box. The ballot box", .yes, .no, "be placed away from the door, inside the rail, next to the check-out table so it is available to the voters as they leave the polling place", [], (.fact "be placed away from the door, inside the rail, next to the check-out table so it is available to the voters as they leave the polling place"), .review, 307982⟩,
  -- (11) Ballot Clerks. The warden shall appoint two election officers of different political parties to be stationed at the entrance to the voting area.
  ⟨.duty, "Ballot Clerks. The warden", .yes, .no, "appoint two election officers of different political parties to be stationed at the entrance to the voting area", [], (.fact "appoint two election officers of different political parties to be stationed at the entrance to the voting area"), .review, 307983⟩,
  -- Two other election officers of different parties shall be stationed at the check-out table.
  ⟨.duty, "Two other election officers of different parties", .yes, .no, "be stationed at the check-out table", [], (.fact "be stationed at the check-out table"), .review, 307984⟩,
  -- (12) Ballot Box Empty. The warden shall publicly open the ballot box and examine it.
  ⟨.duty, "Ballot Box Empty. The warden", .yes, .no, "publicly open the ballot box and examine it", [], (.fact "publicly open the ballot box and examine it"), .review, 307985⟩,
  -- It should be shown to be empty and the register set at zero to the satisfaction of all election officers and other persons present.
  ⟨.procedure, "It", .yes, .no, "be shown to be empty and the register set at zero to the satisfaction of all election officers and other persons present", [], (.fact "be shown to be empty and the register set at zero to the satisfaction of all election officers and other persons present"), .review, 307986⟩,
  -- The warden shall close and lock the ballot box.
  ⟨.duty, "The warden", .yes, .no, "close and lock the ballot box", [], (.fact "close and lock the ballot box"), .review, 307987⟩,
  -- (13) Check Printer Tape on Optical Scanner Systems.
  ⟨.statement, "", .yes, .no, "(13) Check Printer Tape on Optical Scanner Systems.", [], (.fact "(13) Check Printer Tape on Optical Scanner Systems."), .nonoperative, 307988⟩,
  -- Where optical scanner systems are used:
  ⟨.statement, "", .yes, .no, "Where optical scanner systems are used:", [], (.fact "Where optical scanner systems are used:"), .nonoperative, 307989⟩,
  -- (a) An election officer shall cause the vote tabulator to print a listing of all candidates and questions in the order they appear on the ballot.
  ⟨.duty, "An election officer", .yes, .no, "cause the vote tabulator to print a listing of all candidates and questions in the order they appear on the ballot", [], (.fact "cause the vote tabulator to print a listing of all candidates and questions in the order they appear on the ballot"), .review, 307990⟩,
  -- (b) At least two election officers of different political parties shall examine the tape to see that there are no votes already on the vote tabulator for each candidate or question.
  ⟨.duty, "At least two election officers of different political parties", .yes, .no, "examine the tape to see that there are no votes already on the vote tabulator for each candidate or question", [], (.fact "examine the tape to see that there are no votes already on the vote tabulator for each candidate or question"), .review, 307991⟩,
  -- (c) An election officer shall pull the tape out of the machine.
  ⟨.duty, "An election officer", .yes, .no, "pull the tape out of the machine", [], (.fact "pull the tape out of the machine"), .draft, 307992⟩,
  -- Two election officers who observed the printing of the tape must sign their initials at the bottom of the tape and record the date.
  ⟨.duty, "Two election officers", (.fact "who observed the printing of the tape"), .no, "sign their initials at the bottom of the tape and record the date", [], (.both (.fact "sign their initials at the bottom of the tape") (.fact "record the date")), .review, 307993⟩,
  -- Any person present shall be allowed to view the printing of the tape within one half hour before the polls open.
  ⟨.duty, "Any person present", .yes, .no, "be allowed to view the printing of the tape within one half hour before the polls open", [], (.fact "be allowed to view the printing of the tape within one half hour before the polls open"), .review, 307994⟩,
  -- (d) The tape shall be posted in a conspicuous place inside the polling place.
  ⟨.duty, "The tape", .yes, .no, "be posted in a conspicuous place inside the polling place", [], (.fact "be posted in a conspicuous place inside the polling place"), .review, 307995⟩,
  -- (e) If any of the vote tabulators is not on zero, the warden shall call a technician to service the machine and this event shall be recorded in the clerk's Election Record and signed by the election officers.
  ⟨.duty, "the warden", (.fact "If any of the vote tabulators is not on zero"), .no, "call a technician to service the machine and this event shall be recorded in the clerk's Election Record and signed by the election officers", [], (.fact "call a technician to service the machine and this event shall be recorded in the clerk's Election Record and signed by the election officers"), .review, 307996⟩,
  -- (14) Election Record. The clerk shall record in the election record:
  ⟨.duty, "Election Record. The clerk", .yes, .no, "record in the election record", [], (.fact "record in the election record"), .review, 307997⟩,
  -- (a) the examination and condition of the ballot box,
  ⟨.statement, "", .yes, .no, "(a) the examination and condition of the ballot box,", [], (.fact "(a) the examination and condition of the ballot box,"), .nonoperative, 307998⟩
]
def art17480p2 : Array Rule := #[
  -- (b) the register number on the ballot box before any punch card or optical scanner ballots are cast, and
  ⟨.statement, "", .yes, .no, "(b) the register number on the ballot box before any punch card or optical scanner ballots are cast, and", [], (.fact "(b) the register number on the ballot box before any punch card or optical scanner ballots are cast, and"), .nonoperative, 307999⟩,
  -- (c) the actual count of punch-card or optical scanner ballots received.
  ⟨.statement, "", .yes, .no, "(c) the actual count of punch-card or optical scanner ballots received.", [], (.fact "(c) the actual count of punch-card or optical scanner ballots received."), .nonoperative, 308000⟩,
  -- (15) Ballot Box Key. The warden shall lock the box and give the ballot box key to the police officer.
  ⟨.duty, "Ballot Box Key. The warden", .yes, .no, "lock the box and give the ballot box key to the police officer", [], (.fact "lock the box and give the ballot box key to the police officer"), .review, 308001⟩,
  -- The officer shall keep the key until the polls close.
  ⟨.duty, "The officer", .yes, .no, "keep the key until the polls close", [], (.fact "keep the key until the polls close"), .draft, 308002⟩,
  -- (16) Ballot Box Locked. The ballot box must remain locked or sealed throughout the day.
  ⟨.duty, "Ballot Box Locked. The ballot box", .yes, .no, "remain locked or sealed throughout the day", [], (.fact "remain locked or sealed throughout the day"), .review, 308003⟩,
  -- It may not be opened nor ballots removed until after the close of the polls, unless the ballot is returned to the voter in an optical scanner system.
  ⟨.ban, "It", .yes, (.fact "unless the ballot is returned to the voter in an optical scanner system"), "be opened nor ballots removed until after the close of the polls", [], (.fact "be opened nor ballots removed until after the close of the polls"), .review, 308004⟩,
  -- (The ballot will be returned if it cannot be read by the vote tabulator.).
  ⟨.ban, "(The ballot will be returned", (.fact "if it"), .no, "be read by the vote tabulator.)", [], (.fact "be read by the vote tabulator.)"), .review, 308005⟩,
  -- If the box becomes too full to operate, see 950 CMR 54.04(26).
  ⟨.statement, "", .yes, .no, "If the box becomes too full to operate, see 950 CMR 54.04(26).", [], (.fact "If the box becomes too full to operate, see 950 CMR 54.04(26)."), .nonoperative, 308006⟩,
  -- (17) Open on Time. The warden shall open the polls on time if necessary materials are available, even if some things usually done beforehand must be done after the polls open.
  ⟨.duty, "Open on Time. The warden", (.fact "if necessary materials are available, even if some things usually done beforehand must be done after the polls open"), .no, "open the polls on time", [], (.fact "open the polls on time"), .review, 308007⟩
]
def art17480 : Article := ⟨17480,"950 CMR 54.03",(art17480p0 ++ (art17480p1 ++ art17480p2))⟩

-- 950 CMR 54.04 https://www.mass.gov/regulations/950-CMR-5400-voting-and-counting-procedures-for-electronic-voting-systems
def art17481p0 : Array Rule := #[
  -- (1) Declare Polls Open. The warden shall declare that the polls are open.
  ⟨.duty, "Declare Polls Open. The warden", .yes, .no, "declare that the polls are open", [], (.fact "declare that the polls are open"), .review, 308008⟩,
  -- (2) Instruct Voter in Use of Equipment.
  ⟨.statement, "", .yes, .no, "(2) Instruct Voter in Use of Equipment.", [], (.fact "(2) Instruct Voter in Use of Equipment."), .nonoperative, 308009⟩,
  -- Election officers at the demonstration unit shall ask the voter if he wishes to have instruction or a review of how to use the equipment.
  ⟨.duty, "Election officers at the demonstration unit", (.fact "if he wishes to have instruction or a review of how to use the equipment"), .no, "ask the voter", [], (.fact "ask the voter"), .review, 308010⟩,
  -- (3) Who May Vote. Anyone whose name appears on the voting list is qualified to vote.
  ⟨.permission, "Who", .yes, .no, "Vote. Anyone whose name appears on the voting list is qualified to vote", [], (.fact "Vote. Anyone whose name appears on the voting list is qualified to vote"), .review, 308011⟩,
  -- The election officer shall check the supplementary voting list.
  ⟨.duty, "The election officer", .yes, .no, "check the supplementary voting list", [], (.fact "check the supplementary voting list"), .draft, 308012⟩,
  -- (4) Voter States Name and Address.
  ⟨.statement, "", .yes, .no, "(4) Voter States Name and Address.", [], (.fact "(4) Voter States Name and Address."), .nonoperative, 308013⟩,
  -- The voter must announce his address and name to the election officer in charge of the check-in voting list.
  ⟨.duty, "The voter", .yes, .no, "announce his address and name to the election officer in charge of the check-in voting list", [], (.fact "announce his address and name to the election officer in charge of the check-in voting list"), .review, 308014⟩,
  -- (5) Look for the Name on the Voting List.
  ⟨.statement, "", .yes, .no, "(5) Look for the Name on the Voting List.", [], (.fact "(5) Look for the Name on the Voting List."), .nonoperative, 308015⟩,
  -- The election officer shall find the name and shall repeat it loudly and clearly.
  ⟨.duty, "The election officer", .yes, .no, "find the name and shall repeat it loudly and clearly", [], (.both (.fact "find the name") (.fact "repeat it loudly and clearly")), .review, 308016⟩,
  -- If it is a primary, the officer shall announce the party as well.
  ⟨.duty, "the officer", (.fact "If it is a primary"), .no, "announce the party as well", [], (.fact "announce the party as well"), .draft, 308017⟩,
  -- (6) Name Dropped or Listed Incorrectly.
  ⟨.statement, "", .yes, .no, "(6) Name Dropped or Listed Incorrectly.", [], (.fact "(6) Name Dropped or Listed Incorrectly."), .nonoperative, 308018⟩,
  -- (a) Procedure. If the name, address, or party enrollment of a person claiming the right to vote does not appear on the voting list or is listed incorrectly, the presiding officer must communicate with the office of the registrars of voters to ascertain whether the person is entitled to vote.
  ⟨.duty, "Procedure. address, or party enrollment of a person claiming the right to vote does not appear on the voting list or is listed incorrectly, the presiding officer", (.fact "If the name"), .no, "communicate with the office of the registrars of voters to ascertain whether the person is entitled to vote", [], (.fact "communicate with the office of the registrars of voters to ascertain whether the person is entitled to vote"), .review, 308019⟩,
  -- If the presiding officer or the registrars determine that the person is entitled to vote, the presiding officer shall complete the proper certificate, attach it to the voting list, and allow the voter to vote.
  ⟨.right, "", (.fact "If the presiding officer or the registrars determine that the person"), .no, "vote, the presiding officer shall complete the proper certificate, attach it to the voting list, and allow the voter to vote", [], (.fact "vote, the presiding officer shall complete the proper certificate, attach it to the voting list, and allow the voter to vote"), .review, 308020⟩,
  -- If the presiding officer or the registrars are unable to make this determination, the presiding officer shall direct the person to the registrars' office.
  ⟨.duty, "the presiding officer", (.fact "If the presiding officer or the registrars are unable to make this determination"), .no, "direct the person to the registrars' office", [], (.fact "direct the person to the registrars' office"), .review, 308021⟩,
  -- If the registrars then determine that the person is entitled to vote, the person may vote there immediately by absentee ballot, or may return with the certificate to vote at the polling place.
  ⟨.right, "", (.fact "If the registrars then determine that the person"), .no, "vote, the person may vote there immediately by absentee ballot, or may return with the certificate to vote at the polling place", [], (.fact "vote, the person may vote there immediately by absentee ballot, or may return with the certificate to vote at the polling place"), .review, 308022⟩,
  -- The registrars or their agents shall orally inform each such person at their office of the opportunity to vote there.
  ⟨.duty, "The registrars or their agents", .yes, .no, "orally inform each such person at their office of the opportunity to vote there", [], (.fact "orally inform each such person at their office of the opportunity to vote there"), .draft, 308023⟩,
  -- If a voter at a primary proves under 950 CMR 54.04(6) that his or her party enrollment is listed incorrectly, the voter shall be allowed to vote in the correct party's primary.
  ⟨.duty, "the voter", (.fact "If a voter at a primary proves under 950 CMR 54.04(6) that his or her party enrollment is listed incorrectly"), .no, "be allowed to vote in the correct party's primary", [], (.fact "be allowed to vote in the correct party's primary"), .review, 308024⟩,
  -- Whenever a person is allowed to vote under 950 CMR 54.04 and M.G.L. c. 51, § 59, the registrars shall add the current name, address and previously established party enrollment of that person to the register of voters, without requiring further action by the person.
  ⟨.duty, "§ 59, the registrars", (.fact "Whenever a person is allowed to vote under 950 CMR 54.04 and M.G.L. c. 51"), .no, "add the current name, address and previously established party enrollment of that person to the register of voters, without requiring further action by the person", [], (.fact "add the current name, address and previously established party enrollment of that person to the register of voters, without requiring further action by the person"), .review, 308025⟩,
  -- If the name, address, or party enrollment of a person claiming the right to vote appears on the voting list as an inactive voter, the presiding officer shall allow such inactive voter to vote upon written affirmation by the inactive voter of his current and continuous residence in the municipality, (or, at a state primary or state election, residence in the municipality within the previous six months,) signed under the penalties of perjury.
  ⟨.duty, "address, or party enrollment of a person claiming the right to vote appears on the voting list as an inactive voter, the presiding officer", (.both (.fact "If the name") (.fact "upon written affirmation by the inactive voter of his current and continuous residence in the municipality, (or, at a state primary or state election, residence in the municipality within the previous six months,) signed under the penalties of perjury")), .no, "allow such inactive voter to vote", [], (.fact "allow such inactive voter to vote"), .review, 308026⟩,
  -- Such written affirmation shall be attached to and be considered part of the voting list, returned and preserved therewith, and such inactive voter shall be restored to the active voting list at his current residence, without requiring further action by the person.
  ⟨.duty, "Such written affirmation", .yes, .no, "be attached to and be considered part of the voting list, returned and preserved therewith, and such inactive voter shall be restored to the active voting list at his current residence, without requiring further action by the person", [], (.fact "be attached to and be considered part of the voting list, returned and preserved therewith, and such inactive voter shall be restored to the active voting list at his current residence, without requiring further action by the person"), .review, 308027⟩,
  -- (b) Standard. The registrars must determine persons to be entitled to vote under 950 CMR 54.04 and M.G.L. c. 51, § 59 whenever such persons have registered to vote in that city or town in the past and affirm in writing, signed under the penalties of perjury, that they have continuously resided in the city or town (or, at a state primary or election, resided in the community within the past six months), unless the registrars affirmatively establish, by evidence other than failure to respond to the street listing under M.G.L. c. 51, § 4, or failure to respond to a notice under M.G.L. c. 51, § 37, that the person has not in fact continuously resided in that city or town, (or, at a state primary or election, resided in the city or town within the past six months).
  ⟨.duty, "Standard. The registrars", (.fact "whenever such persons have registered to vote in that city or town in the past and affirm in writing, signed under the penalties of perjury, that they have continuously resided in the city or town (or, at a state primary or election, resided in the community within the past six months), unless the registrars affirmatively establish, by evidence other than failure to respond to the street listing under M.G.L. c. 51, § 4, or failure to respond to a notice under M.G.L. c. 51, § 37, that the person has not in fact continuously resided in that city or town, (or, at a state primary or election, resided in the city or town within the past six months)"), .no, "determine persons to be entitled to vote under 950 CMR 54.04 and M.G.L. c. 51, § 59", [], (.fact "determine persons to be entitled to vote under 950 CMR 54.04 and M.G.L. c. 51, § 59"), .review, 308028⟩,
  -- The written affirmation shall be on a form which must be available at the polling place stating: "I am currently a legal resident of (city or town), and have continuously been a legal resident here since (last date of ascertained registration).
  ⟨.duty, "The written affirmation", .yes, .no, "be on a form which must be available at the polling place stating: \"I am currently a legal resident of (city or town), and have continuously been a legal resident here since (last date of ascertained registration)", [], (.fact "be on a form which must be available at the polling place stating: \"I am currently a legal resident of (city or town), and have continuously been a legal resident here since (last date of ascertained registration)"), .review, 308029⟩,
  -- Signed under the penalties of perjury." For the purpose of ascertaining past registration, the registrars must check all available records for at least the previous three years.
  ⟨.duty, "Signed under the penalties of perjury.\" For the purpose of ascertaining past registration, the registrars", .yes, .no, "check all available records for at least the previous three years", [], (.fact "check all available records for at least the previous three years"), .draft, 308030⟩,
  -- If the inactive voter has moved within the city or town, the voter will write the address at which he or she last registered to vote, as well as his or her current address.
  ⟨.procedure, "the voter", (.fact "If the inactive voter has moved within the city or town"), .no, "write the address at which he or she last registered to vote, as well as his or her current address", [], (.fact "write the address at which he or she last registered to vote, as well as his or her current address"), .review, 308031⟩
]
def art17481p1 : Array Rule := #[
  -- The inactive voter will vote at the polling place which corresponds to his or her address as it appears on the inactive voting list.
  ⟨.procedure, "The inactive voter", .yes, .no, "vote at the polling place which corresponds to his or her address as it appears on the inactive voting list", [], (.fact "vote at the polling place which corresponds to his or her address as it appears on the inactive voting list"), .review, 308032⟩,
  -- After the election, if the voter has moved within the city or town, the voter shall be restored to the active voting list at his or her current address, without requiring further action by the person.
  ⟨.duty, "the voter", (.both (.fact "After the election") (.fact "if the voter has moved within the city or town")), .no, "be restored to the active voting list at his or her current address, without requiring further action by the person", [], (.fact "be restored to the active voting list at his or her current address, without requiring further action by the person"), .review, 308033⟩,
  -- All inactive voters shall be asked to show suitable identification showing their name and current address.
  ⟨.duty, "All inactive voters", .yes, .no, "be asked to show suitable identification showing their name and current address", [], (.fact "be asked to show suitable identification showing their name and current address"), .review, 308034⟩,
  -- Inactive voters who fail to show suitable identification must be allowed to vote.
  ⟨.duty, "Inactive voters", (.fact "who fail to show suitable identification"), .no, "be allowed to vote", [], (.fact "be allowed to vote"), .review, 308035⟩,
  -- However, an election officer shall, and any other person may, challenge their right to vote under M.G.L. c. 54, § 85 and 950 CMR 54.04(23).
  ⟨.duty, "However, an election officer", .yes, .no, "and any other person may, challenge their right to vote under M.G.L. c. 54, § 85 and 950 CMR 54.04(23)", [], (.fact "and any other person may, challenge their right to vote under M.G.L. c. 54, § 85 and 950 CMR 54.04(23)"), .review, 308036⟩,
  -- For the purpose of 950 CMR 54.04(6)(b) suitable identification shall be defined in 950 CMR 54.04(6B).
  ⟨.duty, "For the purpose of 950 CMR 54.04(6)(b) suitable identification", .yes, .no, "be defined in 950 CMR 54.04(6B)", [], (.fact "be defined in 950 CMR 54.04(6B)"), .review, 308037⟩,
  -- (c) Communications. To carry out the communications required by 950 CMR 54.04 and M.G.L. c. 51, § 59, a properly functioning telephone or other equivalent communications, and a sufficient supply of blank certificate forms, must be immediately available to the presiding officer at every polling place.
  ⟨.duty, "Communications. To carry out the communications required by 950 CMR 54.04 and M.G.L. c. 51, § 59, a properly functioning telephone or other equivalent communications, and a sufficient supply of blank certificate forms", .yes, .no, "be immediately available to the presiding officer at every polling place", [], (.fact "be immediately available to the presiding officer at every polling place"), .review, 308038⟩,
  -- At the registrars' office, at least one properly functioning telephone line for every 10,000 registered voters or fraction thereof in the city or town (including lines entering a main city or town switchboard and connecting to the required number of lines in the registrars' office), or other equivalent communications, and sufficient personnel available to staff them continuously, must be available for incoming calls throughout the time when polls are open.
  ⟨.duty, "At the registrars' office, at least one properly functioning telephone line for every 10,000 registered voters or fraction thereof in the city or town (including lines entering a main city or town switchboard and connecting to the required number of lines in the registrars' office), or other equivalent communications, and sufficient personnel available to staff them continuously", (.fact "when polls are open"), .no, "be available for incoming calls throughout the time", [], (.fact "be available for incoming calls throughout the time"), .review, 308039⟩,
  -- (6A) Escrow ballots. A person claiming the right to vote in a precinct, but who is not allowed to vote for any reason, must be allowed to mark an escrow ballot.
  ⟨.duty, "Escrow ballots. A person claiming the right to vote in a precinct, but", (.fact "who is not allowed to vote for any reason"), .no, "be allowed to mark an escrow ballot", [], (.fact "be allowed to mark an escrow ballot"), .review, 308040⟩,
  -- Such persons include, but are not limited to, persons who are determined not to be entitled to vote under the certificate procedure of M.G.L. c. 51, § 59 and 950 CMR 54.04(6), voters whose names are already checked on the voting list as having voted, and voters who claim their recorded party enrollment is incorrect, thereby preventing their voting in a party primary.
  ⟨.inclusion, "Such persons", .yes, .no, "but are not limited to, persons who are determined not to be entitled to vote under the certificate procedure of M.G.L. c. 51, § 59 and 950 CMR 54.04(6), voters whose names are already checked on the voting list as having voted, and voters who claim their recorded party enrollment is incorrect, thereby preventing their voting in a party primary", [], (.fact "but are not limited to, persons who are determined not to be entitled to vote under the certificate procedure of M.G.L. c. 51, § 59 and 950 CMR 54.04(6), voters whose names are already checked on the voting list as having voted, and voters who claim their recorded party enrollment is incorrect, thereby preventing their voting in a party primary"), .review, 308041⟩,
  -- An election officer shall orally inform every such person of his right to mark an escrow ballot, of the procedure for doing so, and of the fact that the escrow ballot will not be counted unless the outcome is sufficiently close and the person is later determined to be entitled to vote;
  ⟨.duty, "An election officer", .yes, (.fact "unless the outcome is sufficiently close and the person is later determined to be entitled to vote"), "orally inform every such person of his right to mark an escrow ballot, of the procedure for doing so, and of the fact that the escrow ballot will not be counted", [], (.fact "orally inform every such person of his right to mark an escrow ballot, of the procedure for doing so, and of the fact that the escrow ballot will not be counted"), .review, 308042⟩,
  -- in the case of such persons determined at the polling place not to be entitled to vote under the certificate procedure, the election officer shall also inform such persons of their option to go to the registrars' office and to vote there under the certificate procedure if determined to be entitled to vote, otherwise to mark an escrow ballot there.
  ⟨.duty, "the election officer", (.both (.fact "in the case of such persons determined at the polling place not to be entitled to vote under the certificate procedure") (.fact "if determined to be entitled to vote, otherwise to mark an escrow ballot there")), .no, "also inform such persons of their option to go to the registrars' office and to vote there under the certificate procedure", [], (.fact "also inform such persons of their option to go to the registrars' office and to vote there under the certificate procedure"), .review, 308043⟩,
  -- In all cases, escrow ballots shall be marked according to the following procedure.
  ⟨.duty, "In all cases, escrow ballots", .yes, .no, "be marked according to the following procedure", [], (.fact "be marked according to the following procedure"), .review, 308044⟩,
  -- An election officer shall write the word "escrow" on the punch-card envelope or optical scanner ballot, and the person shall add his or her name and address.
  ⟨.duty, "An election officer", .yes, .no, "write the word \"escrow\" on the punch-card envelope or optical scanner ballot, and the person shall add his or her name and address", [], (.fact "write the word \"escrow\" on the punch-card envelope or optical scanner ballot, and the person shall add his or her name and address"), .review, 308045⟩,
  -- The election officer shall administer to the person the challenged voter's oath in 950 CMR 54.04(23)(c).
  ⟨.duty, "The election officer", .yes, .no, "administer to the person the challenged voter's oath in 950 CMR 54.04(23)(c)", [], (.fact "administer to the person the challenged voter's oath in 950 CMR 54.04(23)(c)"), .review, 308046⟩,
  -- The person shall mark the ballot as usual, but it shall not be cast in the ballot box.
  ⟨.duty, "The person", .yes, .no, "mark the ballot as usual, but it shall not be cast in the ballot box", [], (.fact "mark the ballot as usual, but it shall not be cast in the ballot box"), .review, 308047⟩,
  -- An election officer shall instead place it in an envelope marked "escrow ballots," and shall note the event in the clerk's election record.
  ⟨.duty, "An election officer", .yes, .no, "instead place it in an envelope marked \"escrow ballots,\" and shall note the event in the clerk's election record", [], (.both (.fact "instead place it in an envelope marked \"escrow ballots,\"") (.fact "note the event in the clerk's election record")), .review, 308048⟩,
  -- (6B) Identification. If so authorized by the city or town clerk or registrars of voters, an election officer may request any voter to present written identification.
  ⟨.permission, "Identification. an election officer", (.fact "If so authorized by the city or town clerk or registrars of voters"), .no, "request any voter to present written identification", [], (.fact "request any voter to present written identification"), .review, 308049⟩,
  -- Such requests shall not discriminate in any way, but shall be entirely random, consistent, or based on reasonable suspicion.
  ⟨.ban, "Such requests", .yes, .no, "discriminate in any way, but shall be entirely random, consistent, or based on reasonable suspicion", [], (.fact "discriminate in any way, but shall be entirely random, consistent, or based on reasonable suspicion"), .review, 308050⟩,
  -- For the purpose of 950 CMR 54.04(6B), of M.G.L. c. 54, § 76B, and of 950 CMR 54.04(6)(b), suitable written identification includes a driver's license, recent utility bill, rent receipt on a landlord's printed letterhead, lease, duplicate copy of a voter registration affidavit, or any other printed identification which contains the voter's name and address.
  ⟨.purpose, "For the", .yes, .no, "950 CMR 54.04(6B), of M.G.L. c. 54, § 76B, and of 950 CMR 54.04(6)(b), suitable written identification includes a driver's license, recent utility bill, rent receipt on a landlord's printed letterhead, lease, duplicate copy of a voter registration affidavit, or any other printed identification which contains the voter's name and address", [], (.fact "950 CMR 54.04(6B), of M.G.L. c. 54, § 76B, and of 950 CMR 54.04(6)(b), suitable written identification includes a driver's license, recent utility bill, rent receipt on a landlord's printed letterhead, lease, duplicate copy of a voter registration affidavit, or any other printed identification which contains the voter's name and address"), .review, 308051⟩,
  -- If voters fail to present suitable written identification when so requested, they must still be allowed to vote, but an election officer or any other person may challenge their right to vote under M.G.L. c. 54, § 85 and 950 CMR 54.04(23).
  ⟨.duty, "they", (.fact "If voters fail to present suitable written identification when so requested"), .no, "still be allowed to vote, but an election officer or any other person may challenge their right to vote under M.G.L. c. 54, § 85 and 950 CMR 54.04(23)", [], (.fact "still be allowed to vote, but an election officer or any other person may challenge their right to vote under M.G.L. c. 54, § 85 and 950 CMR 54.04(23)"), .review, 308052⟩,
  -- (7) Mark the Voting List. The election officer shall check the voter's name by marking it on the voting list.
  ⟨.duty, "Mark the Voting List. The election officer", .yes, .no, "check the voter's name by marking it on the voting list", [], (.fact "check the voter's name by marking it on the voting list"), .review, 308053⟩,
  -- In a primary, the voter shall be given the ballot of the party in which he is enrolled.
  ⟨.duty, "In a primary, the voter", .yes, .no, "be given the ballot of the party in which he is enrolled", [], (.fact "be given the ballot of the party in which he is enrolled"), .review, 308054⟩,
  -- An unenrolled voter may choose the ballot of any party.
  ⟨.permission, "An unenrolled voter", .yes, .no, "choose the ballot of any party", [], (.fact "choose the ballot of any party"), .draft, 308055⟩
]
def art17481p2 : Array Rule := #[
  -- An election officer shall place a D or R next to the voter's name to indicate the choice of party.
  ⟨.duty, "An election officer", .yes, .no, "place a D or R next to the voter's name to indicate the choice of party", [], (.fact "place a D or R next to the voter's name to indicate the choice of party"), .review, 308056⟩,
  -- At a presidential primary, election officers shall explain to voters who inquire that they may change their enrollment after voting by filling out a card available at the polls, which then must be transmitted to the city or town clerk.
  ⟨.duty, "At a presidential primary, election officers", .yes, .no, "explain to voters who inquire that they may change their enrollment after voting by filling out a card available at the polls, which then must be transmitted to the city or town clerk", [], (.fact "explain to voters who inquire that they may change their enrollment after voting by filling out a card available at the polls, which then must be transmitted to the city or town clerk"), .review, 308057⟩,
  -- (8) Hand the Voter a Ballot. As used in 950 CMR 54.00, the term "ballot" means:
  ⟨.definition, "Hand the Voter a Ballot. As used in 950 CMR 54.00, the term \"ballot\"", .yes, .no, "(8) Hand the Voter a Ballot. As used in 950 CMR 54.00, the term \"ballot\" means:", [], (.fact "(8) Hand the Voter a Ballot. As used in 950 CMR 54.00, the term \"ballot\" means:"), .review, 308058⟩,
  -- (a) the proper number of one or more punch cards necessary to record votes for all offices and on all questions, and one envelope for enclosing the punch card or cards, or
  ⟨.statement, "", .yes, .no, "(a) the proper number of one or more punch cards necessary to record votes for all offices and on all questions, and one envelope for enclosing the punch card or cards, or", [], (.fact "(a) the proper number of one or more punch cards necessary to record votes for all offices and on all questions, and one envelope for enclosing the punch card or cards, or"), .nonoperative, 308059⟩,
  -- (b) the proper number of optical scanner ballots necessary to record votes for all offices and on all questions, and any separate sheet or sheets of paper on which ballot questions are printed under 950 CMR 50.06.
  ⟨.statement, "", .yes, .no, "(b) the proper number of optical scanner ballots necessary to record votes for all offices and on all questions, and any separate sheet or sheets of paper on which ballot questions are printed under 950 CMR 50.06.", [], (.fact "(b) the proper number of optical scanner ballots necessary to record votes for all offices and on all questions, and any separate sheet or sheets of paper on which ballot questions are printed under 950 CMR 50.06."), .nonoperative, 308060⟩,
  -- An election officer shall hand the voter a ballot.
  ⟨.duty, "An election officer", .yes, .no, "hand the voter a ballot", [], (.fact "hand the voter a ballot"), .draft, 308061⟩,
  -- Where optical scanner ballots are used, the election officer shall also hand the voter a ballot secrecy sleeve.
  ⟨.duty, "the election officer", (.fact "Where optical scanner ballots are used"), .no, "also hand the voter a ballot secrecy sleeve", [], (.fact "also hand the voter a ballot secrecy sleeve"), .draft, 308062⟩,
  -- In a primary, an election officer shall hand the voter a ballot for the proper party, and direct the voter to any proper marking unit.
  ⟨.duty, "In a primary, an election officer", .yes, .no, "hand the voter a ballot for the proper party, and direct the voter to any proper marking unit", [], (.fact "hand the voter a ballot for the proper party, and direct the voter to any proper marking unit"), .review, 308063⟩,
  -- (9) Instruction and Assistance to Voters.
  ⟨.statement, "", .yes, .no, "(9) Instruction and Assistance to Voters.", [], (.fact "(9) Instruction and Assistance to Voters."), .nonoperative, 308064⟩,
  -- (a) Instruct Voters. An election officer may answer questions and instruct the voter on the proper method of punching or marking the ballot.
  ⟨.permission, "Instruct Voters. An election officer", .yes, .no, "answer questions and instruct the voter on the proper method of punching or marking the ballot", [], (.fact "answer questions and instruct the voter on the proper method of punching or marking the ballot"), .review, 308065⟩,
  -- Election officers shall use the demonstration model provided outside the voting booth.
  ⟨.duty, "Election officers", .yes, .no, "use the demonstration model provided outside the voting booth", [], (.fact "use the demonstration model provided outside the voting booth"), .draft, 308066⟩,
  -- (b) Instruction is Different from Assistance.
  ⟨.statement, "", .yes, .no, "(b) Instruction is Different from Assistance.", [], (.fact "(b) Instruction is Different from Assistance."), .nonoperative, 308067⟩,
  -- Instruction shall consist of informing the voter on the proper method of punching or marking a ballot;
  ⟨.construction, "Instruction", .yes, .no, "consist of informing the voter on the proper method of punching or marking a ballot", [], (.fact "consist of informing the voter on the proper method of punching or marking a ballot"), .review, 308068⟩,
  -- assistance shall consist of actually voting for the voter.
  ⟨.construction, "assistance", .yes, .no, "consist of actually voting for the voter", [], (.fact "consist of actually voting for the voter"), .review, 308069⟩,
  -- Except as the law permits, a voter must punch or mark his ballot in secret.
  ⟨.duty, "a voter", .yes, (.fact "Except as the law permits"), "punch or mark his ballot in secret", [], (.fact "punch or mark his ballot in secret"), .review, 308070⟩,
  -- (c) Assistance to Voter. If a voter asks for assistance in casting his ballot due to blindness, physical disability or inability to read or to read English, he may be assisted by a person of his own choice or if he desires instead by two election officers of different parties.
  ⟨.permission, "Assistance to Voter. physical disability or inability to read or to read English, he", (.both (.fact "If a voter asks for assistance in casting his ballot due to blindness") (.fact "if he desires instead by two election officers of different parties")), .no, "be assisted by a person of his own choice or", [], (.fact "be assisted by a person of his own choice or"), .review, 308071⟩,
  -- (d) Do Not Influence Voter. Election officers shall not in any manner request or seek to persuade or influence any voter to vote for or against any person or political party or ballot question.
  ⟨.ban, "Do Not Influence Voter. Election officers", .yes, .no, "in any manner request or seek to persuade or influence any voter to vote for or against any person or political party or ballot question", [], (.fact "in any manner request or seek to persuade or influence any voter to vote for or against any person or political party or ballot question"), .review, 308072⟩,
  -- (10) Write-Ins. A voter may cast a write-in or sticker vote in the space provided on the optical scanner ballot or on the punch-card ballot envelope for a person not listed on the ballot or in the booklet.
  ⟨.permission, "Write-Ins. A voter", .yes, .no, "cast a write-in or sticker vote in the space provided on the optical scanner ballot or on the punch-card ballot envelope for a person not listed on the ballot or in the booklet", [], (.fact "cast a write-in or sticker vote in the space provided on the optical scanner ballot or on the punch-card ballot envelope for a person not listed on the ballot or in the booklet"), .review, 308073⟩,
  -- The office for which the vote is cast must be included on the punch-card ballot envelope.
  ⟨.duty, "The office for", (.fact "which the vote is cast"), .no, "be included on the punch-card ballot envelope", [], (.fact "be included on the punch-card ballot envelope"), .review, 308074⟩,
  -- (11) Spoiled Ballots. If a voter spoils a punch card or envelope or an optical scanner ballot, the voter may return it and ask for another.
  ⟨.permission, "Spoiled Ballots. the voter", (.fact "If a voter spoils a punch card or envelope or an optical scanner ballot"), .no, "return it and ask for another", [], (.fact "return it and ask for another"), .review, 308075⟩,
  -- Voters shall be allowed up to a total of three ballots.
  ⟨.duty, "Voters", .yes, .no, "be allowed up to a total of three ballots", [], (.fact "be allowed up to a total of three ballots"), .review, 308076⟩,
  -- (12) Spoiled Ballot Envelope. The voter shall return each spoiled punch card or envelope or optical scanner ballot to the ballot inspector who shall mark it "spoiled" and place it in the spoiled ballot envelope.
  ⟨.duty, "Spoiled Ballot Envelope. The voter", .yes, .no, "return each spoiled punch card or envelope or optical scanner ballot to the ballot inspector who shall mark it \"spoiled\" and place it in the spoiled ballot envelope", [], (.fact "return each spoiled punch card or envelope or optical scanner ballot to the ballot inspector who shall mark it \"spoiled\" and place it in the spoiled ballot envelope"), .review, 308077⟩,
  -- A spoiled ballot shall not be placed in the ballot box.
  ⟨.ban, "A spoiled ballot", .yes, .no, "be placed in the ballot box", [], (.fact "be placed in the ballot box"), .review, 308078⟩,
  -- (13) Voter Goes to Check-Out Table.
  ⟨.statement, "", .yes, .no, "(13) Voter Goes to Check-Out Table.", [], (.fact "(13) Voter Goes to Check-Out Table."), .nonoperative, 308079⟩
]
def art17481p3 : Array Rule := #[
  -- Election officers in charge of maintaining the check-out voting list shall ask for the voter's name and address.
  ⟨.duty, "Election officers in charge of maintaining the check-out voting list", .yes, .no, "ask for the voter's name and address", [], (.fact "ask for the voter's name and address"), .review, 308080⟩,
  -- (14) Look for the Name on List. The election officer shall find the name on the list and shall repeat it loudly and clearly.
  ⟨.duty, "Look for the Name on List. The election officer", .yes, .no, "find the name on the list and shall repeat it loudly and clearly", [], (.both (.fact "find the name on the list") (.fact "repeat it loudly and clearly")), .review, 308081⟩,
  -- If it is a primary, the officer shall announce the party as well.
  ⟨.duty, "the officer", (.fact "If it is a primary"), .no, "announce the party as well", [], (.fact "announce the party as well"), .draft, 308082⟩,
  -- (15) Mark Name on Voting List. The election officers shall check the voter's name by marking it on the voting list.
  ⟨.duty, "Mark Name on Voting List. The election officers", .yes, .no, "check the voter's name by marking it on the voting list", [], (.fact "check the voter's name by marking it on the voting list"), .review, 308083⟩,
  -- In a primary, the officers shall mark a D or R next to the name of unenrolled voters, corresponding to the party ballot chosen by the voter.
  ⟨.duty, "In a primary, the officers", .yes, .no, "mark a D or R next to the name of unenrolled voters, corresponding to the party ballot chosen by the voter", [], (.fact "mark a D or R next to the name of unenrolled voters, corresponding to the party ballot chosen by the voter"), .review, 308084⟩,
  -- (16) Tearing Off Stubs on Punch Card Ballots.
  ⟨.statement, "", .yes, .no, "(16) Tearing Off Stubs on Punch Card Ballots.", [], (.fact "(16) Tearing Off Stubs on Punch Card Ballots."), .nonoperative, 308085⟩,
  -- Either an election officer shall instruct the voter how to tear off the stub, or the officer shall tear off the stub.
  ⟨.duty, "Either an election officer", .yes, .no, "instruct the voter how to tear off the stub, or the officer shall tear off the stub", [], (.fact "instruct the voter how to tear off the stub, or the officer shall tear off the stub"), .review, 308086⟩,
  -- If a ballot is to consist of more than one punch card, the election officer must tear off the stubs, and shall immediately count the number of stubs to ensure that it is correct;
  ⟨.duty, "the election officer", (.fact "If a ballot is to consist of more than one punch card"), .no, "tear off the stubs, and shall immediately count the number of stubs to ensure that it is correct", [], (.both (.fact "tear off the stubs,") (.fact "immediately count the number of stubs to ensure that it is correct")), .review, 308087⟩,
  -- if a voter has already torn off the stubs, the officer shall examine the envelope to ensure that it contains the proper number of cards, without ascertaining how the voter has voted.
  ⟨.duty, "the officer", (.fact "if a voter has already torn off the stubs"), .no, "examine the envelope to ensure that it contains the proper number of cards, without ascertaining how the voter has voted", [], (.fact "examine the envelope to ensure that it contains the proper number of cards, without ascertaining how the voter has voted"), .review, 308088⟩,
  -- In all cases, election officers shall ensure that the stub is bent down and then torn cleanly from the card.
  ⟨.duty, "In all cases, election officers", .yes, .no, "ensure that the stub is bent down and then torn cleanly from the card", [], (.fact "ensure that the stub is bent down and then torn cleanly from the card"), .review, 308089⟩,
  -- (17) Placing Ballots in Ballot Box.
  ⟨.statement, "", .yes, .no, "(17) Placing Ballots in Ballot Box.", [], (.fact "(17) Placing Ballots in Ballot Box."), .nonoperative, 308090⟩,
  -- If one side of the ballot card is blank, election officers shall ensure that the blank side of the ballot card shows through the envelope window for proper canceling.
  ⟨.duty, "election officers", (.fact "If one side of the ballot card is blank"), .no, "ensure that the blank side of the ballot card shows through the envelope window for proper canceling", [], (.fact "ensure that the blank side of the ballot card shows through the envelope window for proper canceling"), .draft, 308091⟩,
  -- The voter shall place the ballot envelope with the exposed punch card strip face up into the opening of the ballot box.
  ⟨.duty, "The voter", .yes, .no, "place the ballot envelope with the exposed punch card strip face up into the opening of the ballot box", [], (.fact "place the ballot envelope with the exposed punch card strip face up into the opening of the ballot box"), .draft, 308092⟩,
  -- The ballot box clerk shall wind the ballot into the ballot box.
  ⟨.duty, "The ballot box clerk", .yes, .no, "wind the ballot into the ballot box", [], (.fact "wind the ballot into the ballot box"), .draft, 308093⟩,
  -- In the case of optical scanner systems, the voter shall place the ballot in a ballot secrecy sleeve so that the tip of the ballot extends past the secrecy sleeve.
  ⟨.duty, "the voter", (.fact "In the case of optical scanner systems"), .no, "place the ballot in a ballot secrecy sleeve so that the tip of the ballot extends past the secrecy sleeve", [], (.fact "place the ballot in a ballot secrecy sleeve so that the tip of the ballot extends past the secrecy sleeve"), .review, 308094⟩,
  -- The voter shall then feed the ballot through the vote tabulator and return the ballot secrecy sleeve to the election officer.
  ⟨.duty, "The voter", .yes, .no, "then feed the ballot through the vote tabulator and return the ballot secrecy sleeve to the election officer", [], (.fact "then feed the ballot through the vote tabulator and return the ballot secrecy sleeve to the election officer"), .review, 308095⟩,
  -- Any separate sheet or sheets of paper on which ballot questions are printed under 950 CMR 50.06 shall not be placed in the ballot box, but may be disposed of in any manner.
  ⟨.ban, "Any separate sheet or sheets of paper on", (.fact "which ballot questions are printed under 950 CMR 50.06"), .no, "be placed in the ballot box, but may be disposed of in any manner", [], (.fact "be placed in the ballot box, but may be disposed of in any manner"), .review, 308096⟩,
  -- (18) No One May Take a Ballot from the Voting Place.
  ⟨.ban, "One", .yes, .no, "Take a Ballot from the Voting Place", [], (.fact "Take a Ballot from the Voting Place"), .draft, 308097⟩,
  -- (19) One Person Per Voting Booth. Only one person shall be allowed in a voting booth except in cases of assistance provided to a physically disabled or blind person or a person who cannot read or who cannot read English.
  ⟨.duty, "One Person Per Voting Booth. Only one person", .yes, (.fact "except in cases of assistance provided to a physically disabled or blind person or a person who cannot read or who cannot read English"), "be allowed in a voting booth", [], (.fact "be allowed in a voting booth"), .review, 308098⟩,
  -- (20) Time Allowed. Voters shall be allowed five minutes to vote if others are in line and ten minutes if there are no voters waiting.
  ⟨.duty, "Time Allowed. Voters", (.fact "if others are in line and ten minutes if there are no voters waiting"), .no, "be allowed five minutes to vote", [], (.fact "be allowed five minutes to vote"), .review, 308099⟩,
  -- If a line of voters forms, this rule should be enforced equally.
  ⟨.procedure, "this rule", (.fact "If a line of voters forms"), .no, "be enforced equally", [], (.fact "be enforced equally"), .review, 308100⟩,
  -- If there is no line, election officers can be more lenient.
  ⟨.statement, "", .yes, .no, "If there is no line, election officers can be more lenient.", [], (.fact "If there is no line, election officers can be more lenient."), .nonoperative, 308101⟩,
  -- (21) Number of Voters Allowed. When all the voting booths are filled, no more than four waiting voters shall be permitted inside the guard rail.
  ⟨.duty, "Number of Voters Allowed. no more than four waiting voters", (.fact "When all the voting booths are filled"), .no, "be permitted inside the guard rail", [], (.fact "be permitted inside the guard rail"), .review, 308102⟩,
  -- (22) Candidates' and Their Workers' Rights and Restrictions.
  ⟨.statement, "", .yes, .no, "(22) Candidates' and Their Workers' Rights and Restrictions.", [], (.fact "(22) Candidates' and Their Workers' Rights and Restrictions."), .nonoperative, 308103⟩
]
def art17481p4 : Array Rule := #[
  -- (a) Observers. To achieve the legal requirement that the election be held in public view, observers shall be allowed inside the polling place, outside the guard rail, unless they are disorderly or obstruct the access of voters.
  ⟨.duty, "Observers. To achieve the legal requirement", (.fact "that the election be held in public view, observers"), (.fact "unless they are disorderly or obstruct the access of voters"), "be allowed inside the polling place, outside the guard rail", [], (.fact "be allowed inside the polling place, outside the guard rail"), .review, 308104⟩,
  -- Observers may keep notes including marked voting lists.
  ⟨.permission, "Observers", .yes, .no, "keep notes including marked voting lists", [], (.fact "keep notes including marked voting lists"), .draft, 308105⟩,
  -- If there are so many observers in the polling place that they obstruct voters, they may be asked to cooperate in collecting information.
  ⟨.permission, "they", (.fact "If there are so many observers in the polling place that they obstruct voters"), .no, "be asked to cooperate in collecting information", [], (.fact "be asked to cooperate in collecting information"), .review, 308106⟩,
  -- The warden may exclude from the polling place any person who is disorderly or who obstructs the access of voters.
  ⟨.permission, "The warden", .yes, .no, "exclude from the polling place any person who is disorderly or who obstructs the access of voters", [], (.fact "exclude from the polling place any person who is disorderly or who obstructs the access of voters"), .review, 308107⟩,
  -- (b) Voting Booths Clear of Campaign Literature.
  ⟨.statement, "", .yes, .no, "(b) Voting Booths Clear of Campaign Literature.", [], (.fact "(b) Voting Booths Clear of Campaign Literature."), .nonoperative, 308108⟩,
  -- Election officers shall check the voting booths regularly to see that no one has left any literature.
  ⟨.duty, "Election officers", .yes, .no, "check the voting booths regularly to see that no one has left any literature", [], (.fact "check the voting booths regularly to see that no one has left any literature"), .draft, 308109⟩,
  -- The polling place must be kept clear of any campaign material.
  ⟨.duty, "The polling place", .yes, .no, "be kept clear of any campaign material", [], (.fact "be kept clear of any campaign material"), .review, 308110⟩,
  -- (c) Campaign Material. No campaign material intended to influence the vote of a voter in the ongoing election, including campaign literature, buttons, signs, and ballot stickers, may be posted, exhibited, circulated, or distributed in the polling place, in the building where it is located, on the building walls, on the premises where the building stands, or within 150 feet of an entrance door to the building.
  ⟨.permission, "Campaign Material. No campaign material intended to influence the vote of a voter in the ongoing election, including campaign literature, buttons, signs, and ballot stickers", (.fact "where it is located, on the building walls, on the premises where the building stands, or within 150 feet of an entrance door to the building"), .no, "be posted, exhibited, circulated, or distributed in the polling place, in the building", [], (.fact "be posted, exhibited, circulated, or distributed in the polling place, in the building"), .review, 308111⟩,
  -- As used in 950 CMR 54.04(22)(c) and M.G.L. c. 54, § 65, the "premises" where or on which the building stands means only the grounds in the immediate vicinity of the building, and does not include the entirety of a large parcel of real property.
  ⟨.definition, "As used in 950 CMR 54.04(22)(c) and M.G.L. c. 54, § 65, the \"premises\"", (.fact "where or on which the building stands"), .no, "only the grounds in the immediate vicinity of the building, and does not include the entirety of a large parcel of real property", [], (.fact "only the grounds in the immediate vicinity of the building, and does not include the entirety of a large parcel of real property"), .review, 308112⟩,
  -- No person shall collect or solicit signatures on nomination papers or petitions of any kind within 150 feet of an entrance door to the building.
  ⟨.ban, "person", .yes, .no, "collect or solicit signatures on nomination papers or petitions of any kind within 150 feet of an entrance door to the building", [], (.fact "collect or solicit signatures on nomination papers or petitions of any kind within 150 feet of an entrance door to the building"), .review, 308113⟩,
  -- The police officer shall enforce this rule under the direction of the warden.
  ⟨.duty, "The police officer", .yes, .no, "enforce this rule under the direction of the warden", [], (.fact "enforce this rule under the direction of the warden"), .draft, 308114⟩,
  -- Access to the polling place must be open and unobstructed and the voters may not be hindered.
  ⟨.duty, "Access to the polling place", .yes, .no, "be open and unobstructed and the voters may not be hindered", [], (.fact "be open and unobstructed and the voters may not be hindered"), .review, 308115⟩,
  -- (d) Activities at Polling Place. Within 150 feet of a polling place as defined in 950 CMR 54.04(22)(c), no person shall solicit votes for or against, or otherwise promote or oppose, any person or political party or position on a ballot question, to be voted on at the current election.
  ⟨.duty, "Activities at Polling Place. Within 150 feet of a polling place as defined in 950 CMR 54.04(22)(c), no person", .yes, .no, "solicit votes for or against, or otherwise promote or oppose, any person or political party or position on a ballot question, to be voted on at the current election", [], (.fact "solicit votes for or against, or otherwise promote or oppose, any person or political party or position on a ballot question, to be voted on at the current election"), .review, 308116⟩,
  -- (23) Challenges. (a) Challenges of the Right to Vote.
  ⟨.statement, "", .yes, .no, "(23) Challenges. (a) Challenges of the Right to Vote.", [], (.fact "(23) Challenges. (a) Challenges of the Right to Vote."), .nonoperative, 308117⟩,
  -- Any election officer or other person may challenge a person's right to vote for any legal cause.
  ⟨.permission, "Any election officer or other person", .yes, .no, "challenge a person's right to vote for any legal cause", [], (.fact "challenge a person's right to vote for any legal cause"), .draft, 308118⟩,
  -- The challenger may challenge an absentee ballot as well for reasons allowed by law.
  ⟨.permission, "The challenger", .yes, .no, "challenge an absentee ballot as well for reasons allowed by law", [], (.fact "challenge an absentee ballot as well for reasons allowed by law"), .draft, 308119⟩,
  -- The challenger must state, based upon information particular to that voter, the reason for challenging the right of a person to vote, for example: this person is not old enough to vote;
  ⟨.duty, "The challenger", (.fact "upon information particular to that voter, the reason for challenging the right of a person to vote, for example: this person is not old enough to vote"), .no, "state, based", [], (.fact "state, based"), .review, 308120⟩,
  -- this person is not a citizen; this person should have been removed from the voting list;
  ⟨.procedure, "this person is not a citizen; this person", .yes, .no, "have been removed from the voting list", [], (.fact "have been removed from the voting list"), .review, 308121⟩,
  -- this person has already voted; this person is not the person he claims to be.
  ⟨.statement, "", .yes, .no, "this person has already voted; this person is not the person he claims to be.", [], (.fact "this person has already voted; this person is not the person he claims to be."), .nonoperative, 308122⟩,
  -- When asked by an election officer, the challenger shall be required to briefly set forth factual information specific and personal to the challenged voter as to the reasons that voter is not qualified to vote in the election at that precinct.
  ⟨.duty, "the challenger", (.fact "When asked by an election officer"), .no, "be required to briefly set forth factual information specific and personal to the challenged voter as to the reasons that voter is not qualified to vote in the election at that precinct", [], (.fact "be required to briefly set forth factual information specific and personal to the challenged voter as to the reasons that voter is not qualified to vote in the election at that precinct"), .review, 308123⟩,
  -- If the election officer determines that the challenger has not provided sufficient factual information specific and personal to that voter demonstrating that the voter is not qualified to vote at that precinct, then the election officer shall reject the challenge on the grounds that the challenge was not based upon a legal cause.
  ⟨.duty, "then the election officer", (.both (.fact "If the election officer determines that the challenger has not provided sufficient factual information specific and personal to that voter demonstrating that the voter is not qualified to vote at that precinct") (.fact "upon a legal cause")), .no, "reject the challenge on the grounds that the challenge was not based", [], (.fact "reject the challenge on the grounds that the challenge was not based"), .review, 308124⟩,
  -- (b) Observers Who May Act as Challengers.
  ⟨.permission, "Observers", (.fact "Who"), .no, "Act as Challengers", [], (.fact "Act as Challengers"), .review, 308125⟩,
  -- An observer-challenger shall remain at a fixed location in the polling place designated by the election officer near enough to the check-in table but behind the guard rail so as to hear and see a voter checking in to cast a ballot.
  ⟨.duty, "An observer-challenger", .yes, .no, "remain at a fixed location in the polling place designated by the election officer near enough to the check-in table but behind the guard rail so as to hear and see a voter checking in to cast a ballot", [], (.fact "remain at a fixed location in the polling place designated by the election officer near enough to the check-in table but behind the guard rail so as to hear and see a voter checking in to cast a ballot"), .review, 308126⟩,
  -- If the polling place is not large enough to accommodate all observer-challengers, to the extent possible, priority shall be given to individuals representing candidates and questions appearing on that election’s ballot and to those who provided written notice to the local election official prior to the election.
  ⟨.duty, "to the extent possible, priority", (.fact "If the polling place is not large enough to accommodate all observer-challengers"), .no, "be given to individuals representing candidates and questions appearing on that election’s ballot and to those who provided written notice to the local election official prior to the election", [], (.fact "be given to individuals representing candidates and questions appearing on that election’s ballot and to those who provided written notice to the local election official prior to the election"), .review, 308127⟩
]
def art17481p5 : Array Rule := #[
  -- An observer-challenger may observe and keep notes but shall not converse with others or talk on a mobile phone.
  ⟨.permission, "An observer-challenger", .yes, .no, "observe and keep notes but shall not converse with others or talk on a mobile phone", [], (.fact "observe and keep notes but shall not converse with others or talk on a mobile phone"), .review, 308128⟩,
  -- All challenges shall be directed to the election officer and observer-challengers shall not speak directly to the voter.
  ⟨.duty, "All challenges", .yes, .no, "be directed to the election officer and observer-challengers shall not speak directly to the voter", [], (.fact "be directed to the election officer and observer-challengers shall not speak directly to the voter"), .review, 308129⟩,
  -- A challenger must be prepared to exercise his or her challenge at the time the voter’s name is announced at the check-in table in a manner so as not to cause delay and interference in the voting process.
  ⟨.duty, "A challenger", .yes, .no, "be prepared to exercise his or her challenge at the time the voter’s name is announced at the check-in table in a manner so as not to cause delay and interference in the voting process", [], (.fact "be prepared to exercise his or her challenge at the time the voter’s name is announced at the check-in table in a manner so as not to cause delay and interference in the voting process"), .review, 308130⟩,
  -- (c) Illegal Challenges. A challenger should be aware that any person unlawfully using the challenge procedure for improper purposes, including but not limited to, the intimidation of a voter or to ascertain how he or she voted, may be fined up to $100 and or be subject to other available legal penalties and/or remedies.
  ⟨.permission, "Illegal Challenges. A challenger should be aware", (.both (.fact "subject to other available legal penalties and/or remedies") (.fact "that any person unlawfully using the challenge procedure for improper purposes, including but not limited to, the intimidation of a voter or to ascertain how he or she voted")), .no, "be fined up to $100 and or be", [], (.fact "be fined up to $100 and or be"), .review, 308131⟩,
  -- (d) Challenge Procedure. If a voter is challenged, the warden shall ask the challenger to briefly set forth factual information specific and personal to the challenged voter as to the reasons that voter is not qualified to vote in the election in that precinct.
  ⟨.duty, "Challenge Procedure. the warden", (.fact "If a voter is challenged"), .no, "ask the challenger to briefly set forth factual information specific and personal to the challenged voter as to the reasons that voter is not qualified to vote in the election in that precinct", [], (.fact "ask the challenger to briefly set forth factual information specific and personal to the challenged voter as to the reasons that voter is not qualified to vote in the election in that precinct"), .review, 308132⟩,
  -- If the election officer determines that the challenge is valid the warden shall administer the following oath to the challenged person: “You do solemnly swear (or affirm) that you are the identical person whom you represent yourself to be, that you are registered in this precinct, and that you have not voted in this primary (or election).” The warden shall require the challenged person to write his name and present residence on the outside of the punch-card envelope or the optical scanner ballot.
  ⟨.duty, "", (.fact "If the election officer determines that the challenge is valid the warden"), .no, "administer the following oath to the challenged person: “You do solemnly swear (or affirm) that you are the identical person whom you represent yourself to be, that you are registered in this precinct, and that you have not voted in this primary (or election).” The warden shall require the challenged person to write his name and present residence on the outside of the punch-card envelope or the optical scanner ballot", [], (.fact "administer the following oath to the challenged person: “You do solemnly swear (or affirm) that you are the identical person whom you represent yourself to be, that you are registered in this precinct, and that you have not voted in this primary (or election).” The warden shall require the challenged person to write his name and present residence on the outside of the punch-card envelope or the optical scanner ballot"), .review, 308133⟩,
  -- (If it is an absentee ballot, the warden shall insert this information.) Where punch-cards are used, the warden shall write the precinct number, the letters "CV," and the number of the challenged voter on the punch-card envelope and ballot card, "CV1" on the first envelope and ballot card, "CV2" on the second, etc.
  ⟨.duty, "( the warden", (.both (.fact "If it is an absentee ballot") (.fact "Where punch-cards are used, the warden shall write the precinct number, the letters \"CV,\" and the number of the challenged voter on the punch-card envelope and ballot card, \"CV1\" on the first envelope and ballot card, \"CV2\" on the second, etc")), .no, "insert this information.)", [], (.fact "insert this information.)"), .review, 308134⟩,
  -- The warden shall add the name and address of the challenger and the stated reason for the challenge, and the voter may cast the ballot in the ballot box or feed the ballot through the vote tabulator.
  ⟨.duty, "The warden", .yes, .no, "add the name and address of the challenger and the stated reason for the challenge, and the voter may cast the ballot in the ballot box or feed the ballot through the vote tabulator", [], (.fact "add the name and address of the challenger and the stated reason for the challenge, and the voter may cast the ballot in the ballot box or feed the ballot through the vote tabulator"), .review, 308135⟩,
  -- No statement shall be made or information given by any person as to how the person voted.
  ⟨.ban, "statement", .yes, .no, "be made or information given by any person as to how the person voted", [], (.fact "be made or information given by any person as to how the person voted"), .review, 308136⟩,
  -- The clerk of the precinct shall record in the clerk's Election Record the name and residence of every person who is challenged and has voted.
  ⟨.duty, "The clerk of the precinct", .yes, .no, "record in the clerk's Election Record the name and residence of every person who is challenged and has voted", [], (.fact "record in the clerk's Election Record the name and residence of every person who is challenged and has voted"), .review, 308137⟩,
  -- The election officers in charge of the voting list shall mark the letter "CV" next to the challenged voter's name on the voting list.
  ⟨.duty, "The election officers in charge of the voting list", .yes, .no, "mark the letter \"CV\" next to the challenged voter's name on the voting list", [], (.fact "mark the letter \"CV\" next to the challenged voter's name on the voting list"), .draft, 308138⟩,
  -- If the election officer determines that the challenger has not provided factual information specific and personal to that voter demonstrating that the voter is not qualified to vote at that precinct, the election officer shall reject the challenge on the grounds that the challenge was not based upon a legal cause.
  ⟨.duty, "the election officer", (.both (.fact "If the election officer determines that the challenger has not provided factual information specific and personal to that voter demonstrating that the voter is not qualified to vote at that precinct") (.fact "upon a legal cause")), .no, "reject the challenge on the grounds that the challenge was not based", [], (.fact "reject the challenge on the grounds that the challenge was not based"), .review, 308139⟩,
  -- The election officer shall note in the clerk’s election record the name of the challenged voter, the name of the challenger, the factual basis for the challenge and the reason why the challenge was rejected.
  ⟨.duty, "The election officer", .yes, .no, "note in the clerk’s election record the name of the challenged voter, the name of the challenger, the factual basis for the challenge and the reason why the challenge was rejected", [], (.fact "note in the clerk’s election record the name of the challenged voter, the name of the challenger, the factual basis for the challenge and the reason why the challenge was rejected"), .review, 308140⟩,
  -- (24) Personnel Permitted Within Guard Rail.
  ⟨.statement, "", .yes, .no, "(24) Personnel Permitted Within Guard Rail.", [], (.fact "(24) Personnel Permitted Within Guard Rail."), .nonoperative, 308141⟩,
  -- (a) Election officials (b) Voters in the process of voting
  ⟨.statement, "", .yes, .no, "(a) Election officials (b) Voters in the process of voting", [], (.fact "(a) Election officials (b) Voters in the process of voting"), .nonoperative, 308142⟩,
  -- (c) Police officers with the permission of the warden
  ⟨.statement, "", .yes, .no, "(c) Police officers with the permission of the warden", [], (.fact "(c) Police officers with the permission of the warden"), .nonoperative, 308143⟩,
  -- (d) Representatives of the clerk's office
  ⟨.statement, "", .yes, .no, "(d) Representatives of the clerk's office", [], (.fact "(d) Representatives of the clerk's office"), .nonoperative, 308144⟩,
  -- (e) Children may accompany a voter within the guardrail, unless the warden decides that it would disrupt good order.
  ⟨.permission, "Children", .yes, (.fact "unless the warden decides that it would disrupt good order"), "accompany a voter within the guardrail", [], (.fact "accompany a voter within the guardrail"), .draft, 308145⟩,
  -- (25) Information by Election Officers Prohibited.
  ⟨.statement, "", .yes, .no, "(25) Information by Election Officers Prohibited.", [], (.fact "(25) Information by Election Officers Prohibited."), .nonoperative, 308146⟩,
  -- Before the public declaration of the vote, no election officer shall make any statement regarding the number of ballots cast, the number of votes given to any person, the name of any person who has voted or whose name has not been checked, or of any other fact tending to show the state of the polls.
  ⟨.ban, "election officer", (.fact "Before the public declaration of the vote"), .no, "make any statement regarding the number of ballots cast, the number of votes given to any person, the name of any person who has voted or whose name has not been checked, or of any other fact tending to show the state of the polls", [], (.fact "make any statement regarding the number of ballots cast, the number of votes given to any person, the name of any person who has voted or whose name has not been checked, or of any other fact tending to show the state of the polls"), .review, 308147⟩,
  -- But the officer shall, when requested, make a statement of the figures on the ballot box register.
  ⟨.duty, "But the officer", (.fact "when requested"), .no, "make a statement of the figures on the ballot box register", [], (.fact "make a statement of the figures on the ballot box register"), .draft, 308148⟩,
  -- That statement shall not be considered an official declaration as to the state of the polls or of the number of ballots cast.
  ⟨.construction, "That statement", .yes, .no, "be considered an official declaration as to the state of the polls or of the number of ballots cast", [], (.fact "be considered an official declaration as to the state of the polls or of the number of ballots cast"), .review, 308149⟩,
  -- (26) Opening of the Ballot Box. The ballot box shall not be opened nor any ballot removed until the polls are closed, unless the ballot is returned to the voter in an optical scanner system.
  ⟨.ban, "Opening of the Ballot Box. The ballot box", .yes, (.fact "unless the ballot is returned to the voter in an optical scanner system"), "be opened nor any ballot removed until the polls are closed", [], (.fact "be opened nor any ballot removed until the polls are closed"), .review, 308150⟩,
  -- (The ballot will be returned if it cannot be read by the vote tabulator.) However, in order to make room for more ballots, the warden may, in the presence of all election officers, open the box and press down the ballots.
  ⟨.ban, "(The ballot will be returned", (.fact "if it"), .no, "be read by the vote tabulator.) However, in order to make room for more ballots, the warden may, in the presence of all election officers, open the box and press down the ballots", [], (.fact "be read by the vote tabulator.) However, in order to make room for more ballots, the warden may, in the presence of all election officers, open the box and press down the ballots"), .review, 308151⟩
]
def art17481p6 : Array Rule := #[
  -- If the ballot box is too full to operate, the warden may, in the presence of a police officer, remove the ballots from the ballot box in convenient packages and place them in the fiberboard or other container.
  ⟨.permission, "the warden", (.fact "If the ballot box is too full to operate"), .no, "in the presence of a police officer, remove the ballots from the ballot box in convenient packages and place them in the fiberboard or other container", [], (.fact "in the presence of a police officer, remove the ballots from the ballot box in convenient packages and place them in the fiberboard or other container"), .review, 308152⟩,
  -- The warden shall lock the fiberboard or container securely and shall keep it in public view.
  ⟨.duty, "The warden", .yes, .no, "lock the fiberboard or container securely and shall keep it in public view", [], (.both (.fact "lock the fiberboard or container securely") (.fact "keep it in public view")), .review, 308153⟩,
  -- The ballots shall not be separated from their envelopes or otherwise processed until polls close;
  ⟨.ban, "The ballots", .yes, .no, "be separated from their envelopes or otherwise processed until polls close", [], (.fact "be separated from their envelopes or otherwise processed until polls close"), .review, 308154⟩,
  -- except for automatic counting by an optical scanner system.
  ⟨.statement, "", .yes, .no, "except for automatic counting by an optical scanner system.", [], (.fact "except for automatic counting by an optical scanner system."), .nonoperative, 308155⟩,
  -- If the ballot box becomes impossible to use, the warden shall establish a substitute box, which shall be kept in public view under the same security as the original ballot box;
  ⟨.duty, "the warden", (.fact "If the ballot box becomes impossible to use"), .no, "establish a substitute box, which shall be kept in public view under the same security as the original ballot box", [], (.fact "establish a substitute box, which shall be kept in public view under the same security as the original ballot box"), .review, 308156⟩,
  -- the clerk shall record a statement of the event and of the reason in the election record, and shall also include this statement in the envelope with the ballots cast.
  ⟨.duty, "the clerk", .yes, .no, "record a statement of the event and of the reason in the election record, and shall also include this statement in the envelope with the ballots cast", [], (.both (.fact "record a statement of the event and of the reason in the election record,") (.fact "also include this statement in the envelope with the ballots cast")), .review, 308157⟩,
  -- (27) Processing Absentee Ballots. Absentee ballots used with punch-card systems shall be punch-card ballots;
  ⟨.duty, "Processing Absentee Ballots. Absentee ballots used with punch-card systems", .yes, .no, "be punch-card ballots", [], (.fact "be punch-card ballots"), .review, 308158⟩,
  -- absentee ballots used with optical scanner systems shall be optical scanner ballots.
  ⟨.duty, "absentee ballots used with optical scanner systems", .yes, .no, "be optical scanner ballots", [], (.fact "be optical scanner ballots"), .review, 308159⟩,
  -- (a) Deliver Absentee Ballots. The voted absentee ballots shall be delivered to each polling place during the day, not later than one hour after the polls close.
  ⟨.duty, "Deliver Absentee Ballots. The voted absentee ballots", .yes, .no, "be delivered to each polling place during the day, not later than one hour after the polls close", [⟨"not later than one hour",.le,1,1,"hour"⟩], (.both (.fact "be delivered to each polling place during the day") (.quantity "elapsed | not later than one hour after the polls close" ⟨"not later than one hour",.le,1,1,"hour"⟩)), .review, 308160⟩,
  -- (b) Warden Shall Process Absentees.
  ⟨.duty, "Warden", .yes, .no, "Process Absentees", [], (.fact "Process Absentees"), .draft, 308161⟩,
  -- The warden may process absentee ballots whenever there is free time, from the time the polls open in the morning and throughout the day.
  ⟨.permission, "The warden", (.fact "whenever there is free time, from the time the polls open in the morning and throughout the day"), .no, "process absentee ballots", [], (.fact "process absentee ballots"), .review, 308162⟩,
  -- (c) Absentee Ballots to be Processed.
  ⟨.statement, "", .yes, .no, "(c) Absentee Ballots to be Processed.", [], (.fact "(c) Absentee Ballots to be Processed."), .nonoperative, 308163⟩,
  -- The city or town clerk and not the election officers shall determine whether to reject an absentee ballot as defective.
  ⟨.duty, "The city or town clerk and not the election officers", .yes, .no, "determine whether to reject an absentee ballot as defective", [], (.fact "determine whether to reject an absentee ballot as defective"), .draft, 308164⟩,
  -- If the ballot is transmitted to the polls, election officers shall process it through unless the person's name has been marked on the voting list as having voted in person, or unless the name is not on the voting list.
  ⟨.duty, "election officers", (.fact "If the ballot is transmitted to the polls"), (.either (.fact "unless the person's name has been marked on the voting list as having voted in person,") (.fact "unless the name is not on the voting list")), "process it through", [], (.fact "process it through"), .review, 308165⟩,
  -- Election officers shall make certain that the name of the person who signed the absentee ballot envelope is on the voting list.
  ⟨.duty, "Election officers", .yes, .no, "make certain that the name of the person who signed the absentee ballot envelope is on the voting list", [], (.fact "make certain that the name of the person who signed the absentee ballot envelope is on the voting list"), .draft, 308166⟩,
  -- Election officers shall inform the city or town clerk if the name does not appear on the voting list.
  ⟨.duty, "Election officers", (.fact "if the name does not appear on the voting list"), .no, "inform the city or town clerk", [], (.fact "inform the city or town clerk"), .review, 308167⟩,
  -- (d) Mark the Voting List. The letters AV or SAV shall have already been written in front of the absent voter's name.
  ⟨.duty, "Mark the Voting List. The letters AV or SAV", .yes, .no, "have already been written in front of the absent voter's name", [], (.fact "have already been written in front of the absent voter's name"), .review, 308168⟩,
  -- An election officer shall make a mark beside the name of the voter to indicate the vote has been cast.
  ⟨.duty, "An election officer", .yes, .no, "make a mark beside the name of the voter to indicate the vote has been cast", [], (.fact "make a mark beside the name of the voter to indicate the vote has been cast"), .draft, 308169⟩,
  -- An election officer shall announce the name and address, and party in a primary, of each absentee voter.
  ⟨.duty, "An election officer", .yes, .no, "announce the name and address, and party in a primary, of each absentee voter", [], (.fact "announce the name and address, and party in a primary, of each absentee voter"), .review, 308170⟩,
  -- (e) Open Ballot Envelope. Election officers shall open the absentee ballot envelope carefully so that they do not deface, mark, or tear the ballot or the ballot envelope.
  ⟨.duty, "Open Ballot Envelope. Election officers", .yes, .no, "open the absentee ballot envelope carefully so that they do not deface, mark, or tear the ballot or the ballot envelope", [], (.fact "open the absentee ballot envelope carefully so that they do not deface, mark, or tear the ballot or the ballot envelope"), .review, 308171⟩,
  -- Election officers shall place the absentee ballot envelopes in the proper container.
  ⟨.duty, "Election officers", .yes, .no, "place the absentee ballot envelopes in the proper container", [], (.fact "place the absentee ballot envelopes in the proper container"), .draft, 308172⟩,
  -- (f) One Ballot Per Envelope. The absentee ballot envelope must not contain more than one ballot.
  ⟨.ban, "One Ballot Per Envelope. The absentee ballot envelope", .yes, .no, "contain more than one ballot", [], (.fact "contain more than one ballot"), .review, 308173⟩,
  -- If more than one ballot is in the envelope, neither ballot shall be counted and those ballots shall be placed back in the ballot envelope which shall be marked "Rejected as Defective" and placed in the proper container.
  ⟨.duty, "neither ballot", (.fact "If more than one ballot is in the envelope"), .no, "be counted and those ballots shall be placed back in the ballot envelope which shall be marked \"Rejected as Defective\" and placed in the proper container", [], (.fact "be counted and those ballots shall be placed back in the ballot envelope which shall be marked \"Rejected as Defective\" and placed in the proper container"), .review, 308174⟩,
  -- (g) Challenging of Absentee Ballots.
  ⟨.statement, "", .yes, .no, "(g) Challenging of Absentee Ballots.", [], (.fact "(g) Challenging of Absentee Ballots."), .nonoperative, 308175⟩
]
def art17481p7 : Array Rule := #[
  -- In the precinct, if an absentee ballot is challenged when cast, the warden shall write the name and address of the absent voter on the punch-card ballot envelope or optical scanner ballot.
  ⟨.duty, "In the precinct, the warden", (.fact "if an absentee ballot is challenged when cast"), .no, "write the name and address of the absent voter on the punch-card ballot envelope or optical scanner ballot", [], (.fact "write the name and address of the absent voter on the punch-card ballot envelope or optical scanner ballot"), .review, 308176⟩,
  -- The warden shall write the precinct number, letters "CV," and the number of the challenged voter on the punch-card envelope and ballot card or on the optical scanner ballot.
  ⟨.duty, "The warden", .yes, .no, "write the precinct number, letters \"CV,\" and the number of the challenged voter on the punch-card envelope and ballot card or on the optical scanner ballot", [], (.fact "write the precinct number, letters \"CV,\" and the number of the challenged voter on the punch-card envelope and ballot card or on the optical scanner ballot"), .review, 308177⟩,
  -- The challenger's name and address shall also be recorded and the event shall be noted in the clerk's Election Record, and the letters "CV" shall be placed on the voting list next to the name of the challenged voter.
  ⟨.duty, "The challenger's name and address", .yes, .no, "also be recorded and the event shall be noted in the clerk's Election Record, and the letters \"CV\" shall be placed on the voting list next to the name of the challenged voter", [], (.fact "also be recorded and the event shall be noted in the clerk's Election Record, and the letters \"CV\" shall be placed on the voting list next to the name of the challenged voter"), .review, 308178⟩,
  -- After this, the ballot shall be deposited in the ballot box, or fed through the vote tabulator.
  ⟨.duty, "the ballot", (.fact "After this"), .no, "be deposited in the ballot box, or fed through the vote tabulator", [], (.fact "be deposited in the ballot box, or fed through the vote tabulator"), .review, 308179⟩,
  -- No statement shall be made or information given by any person as to how the person voted.
  ⟨.ban, "statement", .yes, .no, "be made or information given by any person as to how the person voted", [], (.fact "be made or information given by any person as to how the person voted"), .review, 308180⟩,
  -- (h) Placing Absentee Ballots in Ballot Box.
  ⟨.statement, "", .yes, .no, "(h) Placing Absentee Ballots in Ballot Box.", [], (.fact "(h) Placing Absentee Ballots in Ballot Box."), .nonoperative, 308181⟩,
  -- The warden shall remove the punch-card ballot envelope containing the punch card from the absentee ballot envelope.
  ⟨.duty, "The warden", .yes, .no, "remove the punch-card ballot envelope containing the punch card from the absentee ballot envelope", [], (.fact "remove the punch-card ballot envelope containing the punch card from the absentee ballot envelope"), .draft, 308182⟩,
  -- If the plastic foam backing has been included, he shall separate the ballot card from the plastic foam backing and shall place the card in the punch-card ballot envelope.
  ⟨.duty, "he", (.fact "If the plastic foam backing has been included"), .no, "separate the ballot card from the plastic foam backing and shall place the card in the punch-card ballot envelope", [], (.both (.fact "separate the ballot card from the plastic foam backing") (.fact "place the card in the punch-card ballot envelope")), .review, 308183⟩,
  -- The warden shall make certain that the blank side of the card shows through the punch-card envelope window.
  ⟨.duty, "The warden", .yes, .no, "make certain that the blank side of the card shows through the punch-card envelope window", [], (.fact "make certain that the blank side of the card shows through the punch-card envelope window"), .draft, 308184⟩,
  -- He shall present the punch-card ballot envelope window side up to the ballot box officer who shall wind it into the ballot box.
  ⟨.duty, "He", .yes, .no, "present the punch-card ballot envelope window side up to the ballot box officer who shall wind it into the ballot box", [], (.fact "present the punch-card ballot envelope window side up to the ballot box officer who shall wind it into the ballot box"), .review, 308185⟩,
  -- The absentee ballot envelope shall be kept separate.
  ⟨.duty, "The absentee ballot envelope", .yes, .no, "be kept separate", [], (.fact "be kept separate"), .review, 308186⟩,
  -- In the case of optical scanner systems, the warden shall place the absentee ballot in a ballot secrecy sleeve, so that the tip of the ballot extends past the secrecy sleeve.
  ⟨.duty, "the warden", (.fact "In the case of optical scanner systems"), .no, "place the absentee ballot in a ballot secrecy sleeve, so that the tip of the ballot extends past the secrecy sleeve", [], (.fact "place the absentee ballot in a ballot secrecy sleeve, so that the tip of the ballot extends past the secrecy sleeve"), .review, 308187⟩,
  -- The warden shall then feed the ballot through the vote tabulator.
  ⟨.duty, "The warden", .yes, .no, "then feed the ballot through the vote tabulator", [], (.fact "then feed the ballot through the vote tabulator"), .draft, 308188⟩,
  -- (i) Absentee Ballot Envelopes Shall Be Returned to the Election Authority.
  ⟨.duty, "Absentee Ballot Envelopes", .yes, .no, "Be Returned to the Election Authority", [], (.fact "Be Returned to the Election Authority"), .review, 308189⟩,
  -- (28) Absentee Voters Who Seek to Vote in Person.
  ⟨.statement, "", .yes, .no, "(28) Absentee Voters Who Seek to Vote in Person.", [], (.fact "(28) Absentee Voters Who Seek to Vote in Person."), .nonoperative, 308190⟩,
  -- If any person who has been sent an absentee ballot tries to vote in person at the election, precinct officers should see the letters AV or SAV opposite his name on the voting list.
  ⟨.procedure, "precinct officers", (.fact "If any person who has been sent an absentee ballot tries to vote in person at the election"), .no, "see the letters AV or SAV opposite his name on the voting list", [], (.fact "see the letters AV or SAV opposite his name on the voting list"), .review, 308191⟩,
  -- This person must present a certificate obtained from the city or town clerk authorizing him to vote in person.
  ⟨.duty, "This person", .yes, .no, "present a certificate obtained from the city or town clerk authorizing him to vote in person", [], (.fact "present a certificate obtained from the city or town clerk authorizing him to vote in person"), .review, 308192⟩,
  -- The city or town clerk shall by telephone authorize the presiding officer to issue such certificate if the clerk determines that a voter at the polling place is entitled to it, and the presiding officer shall then sign and issue the certificate.
  ⟨.duty, "The city or town clerk", (.fact "if the clerk determines that a voter at the polling place is entitled to it, and the presiding officer shall then sign and issue the certificate"), .no, "by telephone authorize the presiding officer to issue such certificate", [], (.fact "by telephone authorize the presiding officer to issue such certificate"), .review, 308193⟩,
  -- The presiding officer shall securely attach the certificate to the voting list and shall duly note that the voter in fact voted in person.
  ⟨.duty, "The presiding officer", .yes, .no, "securely attach the certificate to the voting list and shall duly note that the voter in fact voted in person", [], (.both (.fact "securely attach the certificate to the voting list") (.fact "duly note that the voter in fact voted in person")), .review, 308194⟩,
  -- If no certificate is authorized, election officers must refuse to let him vote and they shall refer him to the city or town clerk.
  ⟨.duty, "election officers", (.fact "If no certificate is authorized"), .no, "refuse to let him vote and they shall refer him to the city or town clerk", [], (.fact "refuse to let him vote and they shall refer him to the city or town clerk"), .review, 308195⟩,
  -- (29) "Specially Qualified Voters" Who Register Late. "Specially qualified voters" who register to vote after the regular registration deadline under M.G.L. c. 51, §§ 50 - 51 shall present their certificates of supplementary registration to the warden at the polling place, and these certificates shall then be attached to the voting list.
  ⟨.duty, "\"Specially Qualified Voters\"", (.fact "Who Register Late. \"Specially qualified voters\" who register to vote after the regular registration deadline under M.G.L. c. 51, §§ 50 - 51"), .no, "present their certificates of supplementary registration to the warden at the polling place, and these certificates shall then be attached to the voting list", [], (.fact "present their certificates of supplementary registration to the warden at the polling place, and these certificates shall then be attached to the voting list"), .review, 308196⟩,
  -- If the specially qualified voters are applying for absentee ballots, the certificate shall be attached to the voting list before it goes to the polling place, and the procedure on election day shall be the same as for a regular absentee voter.
  ⟨.duty, "the certificate", (.fact "If the specially qualified voters are applying for absentee ballots"), .no, "be attached to the voting list before it goes to the polling place, and the procedure on election day shall be the same as for a regular absentee voter", [], (.fact "be attached to the voting list before it goes to the polling place, and the procedure on election day shall be the same as for a regular absentee voter"), .review, 308197⟩,
  -- (30) Announce the Polls Closed. An election officer shall announce that the polls are closed at the designated time.
  ⟨.duty, "Announce the Polls Closed. An election officer", .yes, .no, "announce that the polls are closed at the designated time", [], (.fact "announce that the polls are closed at the designated time"), .review, 308198⟩,
  -- Each person in line when the polls close must be allowed to vote.
  ⟨.duty, "Each person in line", (.fact "when the polls close"), .no, "be allowed to vote", [], (.fact "be allowed to vote"), .review, 308199⟩
]
def art17481p8 : Array Rule := #[
  -- If possible, all waiting voters shall be inside the polling place.
  ⟨.duty, "all waiting voters", (.fact "If possible"), .no, "be inside the polling place", [], (.fact "be inside the polling place"), .review, 308200⟩,
  -- The police officer shall be directed either to stand at the end of the line and move along toward the inspector until the last person eligible has voted, or to hand out certificates stating that the person was in line when the polls closed.
  ⟨.duty, "The police officer", (.fact "when the polls closed"), .no, "be directed either to stand at the end of the line and move along toward the inspector until the last person eligible has voted, or to hand out certificates stating that the person was in line", [], (.fact "be directed either to stand at the end of the line and move along toward the inspector until the last person eligible has voted, or to hand out certificates stating that the person was in line"), .review, 308201⟩
]
def art17481 : Article := ⟨17481,"950 CMR 54.04",(((art17481p0 ++ art17481p1) ++ (art17481p2 ++ art17481p3)) ++ ((art17481p4 ++ art17481p5) ++ (art17481p6 ++ (art17481p7 ++ art17481p8))))⟩

-- 950 CMR 54.05 https://www.mass.gov/regulations/950-CMR-5400-voting-and-counting-procedures-for-electronic-voting-systems
def art17482p0 : Array Rule := #[
  -- (1) Public May Observe Counting. The general public must be allowed inside the polling place after the polls close.
  ⟨.permission, "Public", .yes, .no, "Observe Counting. The general public must be allowed inside the polling place after the polls close", [], (.fact "Observe Counting. The general public must be allowed inside the polling place after the polls close"), .review, 308202⟩,
  -- The public must observe from outside the guard rail.
  ⟨.duty, "The public", .yes, .no, "observe from outside the guard rail", [], (.fact "observe from outside the guard rail"), .draft, 308203⟩,
  -- Only election officers may handle ballots.
  ⟨.permission, "Only election officers", .yes, .no, "handle ballots", [], (.fact "handle ballots"), .review, 308204⟩,
  -- All ballots cast must be kept in full view of the public while the processing of cards and envelopes is going on and until they are sealed in the boxes provided.
  ⟨.duty, "All ballots cast", .yes, .no, "be kept in full view of the public while the processing of cards and envelopes is going on and until they are sealed in the boxes provided", [], (.fact "be kept in full view of the public while the processing of cards and envelopes is going on and until they are sealed in the boxes provided"), .review, 308205⟩,
  -- (2) The Clerk Shall Record Final Ballot Box Register Number in Election Record.
  ⟨.duty, "The Clerk", .yes, .no, "Record Final Ballot Box Register Number in Election Record", [], (.fact "Record Final Ballot Box Register Number in Election Record"), .draft, 308206⟩,
  -- (3) Take Count of Voters on Both Voting Lists.
  ⟨.statement, "", .yes, .no, "(3) Take Count of Voters on Both Voting Lists.", [], (.fact "(3) Take Count of Voters on Both Voting Lists."), .nonoperative, 308207⟩,
  -- The election officers in charge of each of the two voting lists shall count audibly and distinctly the number of names checked and shall announce the total numbers.
  ⟨.duty, "The election officers in charge of each of the two voting lists", .yes, .no, "count audibly and distinctly the number of names checked and shall announce the total numbers", [], (.both (.fact "count audibly and distinctly the number of names checked") (.fact "announce the total numbers")), .review, 308208⟩,
  -- The clerk shall record the numbers.
  ⟨.duty, "The clerk", .yes, .no, "record the numbers", [], (.fact "record the numbers"), .draft, 308209⟩,
  -- (4) Seal Checked Voting Lists in Envelopes.
  ⟨.statement, "", .yes, .no, "(4) Seal Checked Voting Lists in Envelopes.", [], (.fact "(4) Seal Checked Voting Lists in Envelopes."), .nonoperative, 308210⟩,
  -- After tallying the voting list, an election officer shall place the tallied voting list in the envelope provided for that purpose.
  ⟨.duty, "an election officer", (.fact "After tallying the voting list"), .no, "place the tallied voting list in the envelope provided for that purpose", [], (.fact "place the tallied voting list in the envelope provided for that purpose"), .review, 308211⟩,
  -- The election officer shall seal the envelope.
  ⟨.duty, "The election officer", .yes, .no, "seal the envelope", [], (.fact "seal the envelope"), .draft, 308212⟩,
  -- This envelope shall be kept separately.
  ⟨.duty, "This envelope", .yes, .no, "be kept separately", [], (.fact "be kept separately"), .review, 308213⟩,
  -- The warden and clerk shall sign the certificate.
  ⟨.duty, "The warden and clerk", .yes, .no, "sign the certificate", [], (.fact "sign the certificate"), .draft, 308214⟩,
  -- (4A) Escrow ballot envelope. Two election officers shall count the number of escrow ballots contained in the escrow ballot envelope, and write this number on the outside of the envelope.
  ⟨.duty, "Escrow ballot envelope. Two election officers", .yes, .no, "count the number of escrow ballots contained in the escrow ballot envelope, and write this number on the outside of the envelope", [], (.fact "count the number of escrow ballots contained in the escrow ballot envelope, and write this number on the outside of the envelope"), .review, 308215⟩,
  -- They shall not count the votes on any escrow ballots.
  ⟨.ban, "They", .yes, .no, "count the votes on any escrow ballots", [], (.fact "count the votes on any escrow ballots"), .review, 308216⟩,
  -- They shall then seal the escrow ballot envelope.
  ⟨.duty, "They", .yes, .no, "then seal the escrow ballot envelope", [], (.fact "then seal the escrow ballot envelope"), .review, 308217⟩,
  -- (5) Count the Unused and Spoiled Ballot Cards.
  ⟨.statement, "", .yes, .no, "(5) Count the Unused and Spoiled Ballot Cards.", [], (.fact "(5) Count the Unused and Spoiled Ballot Cards."), .nonoperative, 308218⟩,
  -- An election officer shall announce the total number of unused ballot cards.
  ⟨.duty, "An election officer", .yes, .no, "announce the total number of unused ballot cards", [], (.fact "announce the total number of unused ballot cards"), .draft, 308219⟩,
  -- The total of used and unused and spoiled ballot cards should equal the total number of ballot cards received.
  ⟨.procedure, "The total of used and unused and spoiled ballot cards", .yes, .no, "equal the total number of ballot cards received", [], (.fact "equal the total number of ballot cards received"), .review, 308220⟩,
  -- (6) Open Ballot Box and Remove Ballots.
  ⟨.statement, "", .yes, .no, "(6) Open Ballot Box and Remove Ballots.", [], (.fact "(6) Open Ballot Box and Remove Ballots."), .nonoperative, 308221⟩,
  -- The warden shall unlock the ballot box with a key received from the police officer.
  ⟨.duty, "The warden", .yes, .no, "unlock the ballot box with a key received from the police officer", [], (.fact "unlock the ballot box with a key received from the police officer"), .draft, 308222⟩,
  -- The warden shall remove all cast ballots in the presence of other election officers.
  ⟨.duty, "The warden", .yes, .no, "remove all cast ballots in the presence of other election officers", [], (.fact "remove all cast ballots in the presence of other election officers"), .draft, 308223⟩,
  -- (7) Separate and Check Punch-card Ballots.
  ⟨.statement, "", .yes, .no, "(7) Separate and Check Punch-card Ballots.", [], (.fact "(7) Separate and Check Punch-card Ballots."), .nonoperative, 308224⟩,
  -- Two election officers, of opposite parties, shall examine each ballot card and envelope.
  ⟨.duty, "Two election officers, of opposite parties", .yes, .no, "examine each ballot card and envelope", [], (.fact "examine each ballot card and envelope"), .review, 308225⟩
]
def art17482p1 : Array Rule := #[
  -- If there is no write-in vote on the envelope, they shall separate each card from its envelope.
  ⟨.duty, "they", (.fact "If there is no write-in vote on the envelope"), .no, "separate each card from its envelope", [], (.fact "separate each card from its envelope"), .review, 308226⟩,
  -- If there is a write-in, they shall keep the card inside the envelope and put it aside.
  ⟨.duty, "they", (.fact "If there is a write-in"), .no, "keep the card inside the envelope and put it aside", [], (.fact "keep the card inside the envelope and put it aside"), .review, 308227⟩,
  -- If there has been a challenged ballot, they shall check to see that matching numbers have been written on both the card and envelope before separating them.
  ⟨.duty, "they", (.fact "If there has been a challenged ballot"), .no, "check to see that matching numbers have been written on both the card and envelope before separating them", [], (.fact "check to see that matching numbers have been written on both the card and envelope before separating them"), .review, 308228⟩,
  -- Ballot cards which appear to be damaged or improperly punched shall be put aside to be hand counted.
  ⟨.duty, "Ballot cards", (.fact "which appear to be damaged or improperly punched"), .no, "be put aside to be hand counted", [], (.fact "be put aside to be hand counted"), .review, 308229⟩,
  -- If any kind of written mark appears on an envelope, whether it be valid or not, election officers shall not remove the card but shall place it back in its envelope and put it in a separate pile for further examination by the warden and precinct clerk.
  ⟨.ban, "whether it be valid or not, election officers", (.fact "If any kind of written mark appears on an envelope"), .no, "remove the card but shall place it back in its envelope and put it in a separate pile for further examination by the warden and precinct clerk", [], (.fact "remove the card but shall place it back in its envelope and put it in a separate pile for further examination by the warden and precinct clerk"), .review, 308230⟩,
  -- (8) Invalidating Marks. No ballot shall be counted which contains any mark clearly designed to let election officers know that a certain person voted in a certain way.
  ⟨.duty, "Invalidating Marks. No ballot", .yes, .no, "be counted which contains any mark clearly designed to let election officers know that a certain person voted in a certain way", [], (.fact "be counted which contains any mark clearly designed to let election officers know that a certain person voted in a certain way"), .review, 308231⟩,
  -- If a voter writes his name or marks his ballot with the letters of his name, these are distinguishing marks which identify a voter.
  ⟨.statement, "", .yes, .no, "If a voter writes his name or marks his ballot with the letters of his name, these are distinguishing marks which identify a voter.", [], (.fact "If a voter writes his name or marks his ballot with the letters of his name, these are distinguishing marks which identify a voter."), .nonoperative, 308232⟩,
  -- (9) Prepare Four Separate Groups of Ballot Materials.
  ⟨.statement, "", .yes, .no, "(9) Prepare Four Separate Groups of Ballot Materials.", [], (.fact "(9) Prepare Four Separate Groups of Ballot Materials."), .nonoperative, 308233⟩,
  -- There shall be four separate stacks of:
  ⟨.duty, "There", .yes, .no, "be four separate stacks of", [], (.fact "be four separate stacks of"), .review, 308234⟩,
  -- (a) voted ballot cards (b) unused write-in envelopes
  ⟨.statement, "", .yes, .no, "(a) voted ballot cards (b) unused write-in envelopes", [], (.fact "(a) voted ballot cards (b) unused write-in envelopes"), .nonoperative, 308235⟩,
  -- (c) used write-in envelopes with the ballot card still inside.
  ⟨.statement, "", .yes, .no, "(c) used write-in envelopes with the ballot card still inside.", [], (.fact "(c) used write-in envelopes with the ballot card still inside."), .nonoperative, 308236⟩,
  -- (d) damaged and improperly-punched ballot cards.
  ⟨.statement, "", .yes, .no, "(d) damaged and improperly-punched ballot cards.", [], (.fact "(d) damaged and improperly-punched ballot cards."), .nonoperative, 308237⟩,
  -- (10) The Warden and Clerk Shall Examine the Ballot Materials.
  ⟨.duty, "The Warden and Clerk", .yes, .no, "Examine the Ballot Materials", [], (.fact "Examine the Ballot Materials"), .draft, 308238⟩,
  -- (11) Process Write-ins. The warden and clerk shall place an identification number on each ballot card and envelope that contains a write-in, unless no name appears on the ballot for an office and no writing appears on the punchcard.
  ⟨.duty, "Process Write-ins. The warden and clerk", .yes, (.fact "unless no name appears on the ballot for an office and no writing appears on the punchcard"), "place an identification number on each ballot card and envelope that contains a write-in", [], (.fact "place an identification number on each ballot card and envelope that contains a write-in"), .review, 308239⟩,
  -- This number shall be the precinct number plus a sequential number.
  ⟨.construction, "This number", .yes, .no, "be the precinct number plus a sequential number", [], (.fact "be the precinct number plus a sequential number"), .review, 308240⟩,
  -- This number should be written in red ink on both the card and the envelope.
  ⟨.procedure, "This number", .yes, .no, "be written in red ink on both the card and the envelope", [], (.fact "be written in red ink on both the card and the envelope"), .review, 308241⟩,
  -- In a primary, they shall write the party name on the envelope.
  ⟨.duty, "In a primary, they", .yes, .no, "write the party name on the envelope", [], (.fact "write the party name on the envelope"), .draft, 308242⟩,
  -- (12) Compare Envelope and Ballot Card for Over-Vote.
  ⟨.statement, "", .yes, .no, "(12) Compare Envelope and Ballot Card for Over-Vote.", [], (.fact "(12) Compare Envelope and Ballot Card for Over-Vote."), .nonoperative, 308243⟩,
  -- The warden and clerk shall check the write-in envelope ballot card for a possible over-vote by comparing the write-in vote with the vote cast on the ballot card for the same office.
  ⟨.duty, "The warden and clerk", .yes, .no, "check the write-in envelope ballot card for a possible over-vote by comparing the write-in vote with the vote cast on the ballot card for the same office", [], (.fact "check the write-in envelope ballot card for a possible over-vote by comparing the write-in vote with the vote cast on the ballot card for the same office"), .draft, 308244⟩,
  -- (13) If There is an Over-Vote. If the number of votes for any office exceeds the number allowed, the election officers shall circle the punch on the card and shall write "over-vote for the office of " with a soft point pen on both the card and envelope.
  ⟨.duty, "the election officers", (.fact "If There is an Over-Vote. If the number of votes for any office exceeds the number allowed"), .no, "circle the punch on the card and shall write \"over-vote for the office of \" with a soft point pen on both the card and envelope", [], (.both (.fact "circle the punch on the card") (.fact "write \"over-vote for the office of \" with a soft point pen on both the card and envelope")), .review, 308245⟩,
  -- Over-voted ballots should then be entered on the sheet provided for that purpose.
  ⟨.procedure, "Over-voted ballots", .yes, .no, "then be entered on the sheet provided for that purpose", [], (.fact "then be entered on the sheet provided for that purpose"), .review, 308246⟩,
  -- The card shall be inserted into the write-in envelope and the card and envelope shall be placed in the over-vote ballot tally envelope.
  ⟨.duty, "The card", .yes, .no, "be inserted into the write-in envelope and the card and envelope shall be placed in the over-vote ballot tally envelope", [], (.fact "be inserted into the write-in envelope and the card and envelope shall be placed in the over-vote ballot tally envelope"), .review, 308247⟩,
  -- The rest of the ballot shall be manually tallied either at the polling place or at the tabulation center.
  ⟨.duty, "The rest of the ballot", .yes, .no, "be manually tallied either at the polling place or at the tabulation center", [], (.fact "be manually tallied either at the polling place or at the tabulation center"), .review, 308248⟩,
  -- (14) If There is no Over-Vote. If there is no over-vote and the write-in name is valid, the card shall be separated from the envelope and placed in the stack of cards that shall be tallied by the computer.
  ⟨.duty, "the card", (.fact "If There is no Over-Vote. If there is no over-vote and the write-in name is valid"), .no, "be separated from the envelope and placed in the stack of cards that shall be tallied by the computer", [], (.fact "be separated from the envelope and placed in the stack of cards that shall be tallied by the computer"), .review, 308249⟩
]
def art17482p2 : Array Rule := #[
  -- The used write-in envelopes shall be placed in the envelope provided for them.
  ⟨.duty, "The used write-in envelopes", .yes, .no, "be placed in the envelope provided for them", [], (.fact "be placed in the envelope provided for them"), .review, 308250⟩,
  -- The hand-written number shall remain on both the card and envelope making it possible to reconcile the two at a later date if necessary.
  ⟨.duty, "The hand-written number", (.fact "if necessary"), .no, "remain on both the card and envelope making it possible to reconcile the two at a later date", [], (.fact "remain on both the card and envelope making it possible to reconcile the two at a later date"), .review, 308251⟩,
  -- (15) Write-Ins. A write-in or sticker vote shall be counted whenever the intent of the voter can reasonably be determined, whether or not the voter has omitted the address or has made a mistake in the name or address of the candidate.
  ⟨.duty, "Write-Ins. A write-in or sticker vote", (.fact "whenever the intent of the voter can reasonably be determined, whether or not the voter has omitted the address or has made a mistake in the name or address of the candidate"), .no, "be counted", [], (.fact "be counted"), .review, 308252⟩,
  -- The voter is not required to mark an "X" beside the name.
  ⟨.statement, "", .yes, .no, "The voter is not required to mark an \"X\" beside the name.", [], (.fact "The voter is not required to mark an \"X\" beside the name."), .nonoperative, 308253⟩,
  -- At a presidential primary, a vote both for "no preference" and for a write-in or sticker candidate for president shall be counted as a vote for that write-in or sticker candidate.
  ⟨.duty, "At a presidential primary, a vote both for \"no preference\" and for a write-in or sticker candidate for president", .yes, .no, "be counted as a vote for that write-in or sticker candidate", [], (.fact "be counted as a vote for that write-in or sticker candidate"), .review, 308254⟩,
  -- No write-in or sticker vote shall be counted unless the office title is indicated.
  ⟨.ban, "write-in or sticker vote", .yes, (.fact "unless the office title is indicated"), "be counted", [], (.fact "be counted"), .review, 308255⟩,
  -- If an office is to be filled both for a full term and for the remainder of an unexpired term to fill a vacancy at the same election, a write-in or sticker vote shall be counted for the full term unless the "vacancy" or the length of the unexpired term is indicated.
  ⟨.duty, "a write-in or sticker vote", (.fact "If an office is to be filled both for a full term and for the remainder of an unexpired term to fill a vacancy at the same election"), (.fact "unless the \"vacancy\" or the length of the unexpired term is indicated"), "be counted for the full term", [], (.fact "be counted for the full term"), .review, 308256⟩,
  -- (16) Record Write-In Votes. Election officers shall record write-in votes on a block tally sheet, either at the polling place or at the tabulation center.
  ⟨.duty, "Record Write-In Votes. Election officers", .yes, .no, "record write-in votes on a block tally sheet, either at the polling place or at the tabulation center", [], (.fact "record write-in votes on a block tally sheet, either at the polling place or at the tabulation center"), .review, 308257⟩,
  -- (17) Place Materials in the Metal Carrying Case.
  ⟨.statement, "", .yes, .no, "(17) Place Materials in the Metal Carrying Case.", [], (.fact "(17) Place Materials in the Metal Carrying Case."), .nonoperative, 308258⟩,
  -- Unless the polling place has been designated as a tabulation center under M.G.L. c. 54, § 33F, election officers shall place the voted punch-card ballots, damaged and improperly-punched ballot cards, the write-in tally sheets (if write-in votes have been counted at the polling place), the challenged ballot envelopes, the valid write-in envelopes, and the envelope containing the over-voted write-in ballots and envelopes in the metal carrying case for transportation to the central tabulation center.
  ⟨.duty, "§ 33F, election officers", (.fact "if write-in votes have been counted at the polling place), the challenged ballot envelopes, the valid write-in envelopes, and the envelope containing the over-voted write-in ballots and envelopes in the metal carrying case for transportation to the central tabulation center"), (.fact "Unless the polling place has been designated as a tabulation center under M.G.L. c. 54"), "place the voted punch-card ballots, damaged and improperly-punched ballot cards, the write-in tally sheets (", [], (.fact "place the voted punch-card ballots, damaged and improperly-punched ballot cards, the write-in tally sheets ("), .review, 308259⟩,
  -- (18) Place Remaining Materials in the Fiberboard Box.
  ⟨.statement, "", .yes, .no, "(18) Place Remaining Materials in the Fiberboard Box.", [], (.fact "(18) Place Remaining Materials in the Fiberboard Box."), .nonoperative, 308260⟩,
  -- Unless the polling place has been designated as a tabulation center, election officers shall seal checked voting lists including absentee voters lists in their envelope.
  ⟨.duty, "election officers", .yes, (.fact "Unless the polling place has been designated as a tabulation center"), "seal checked voting lists including absentee voters lists in their envelope", [], (.fact "seal checked voting lists including absentee voters lists in their envelope"), .draft, 308261⟩,
  -- The warden and clerk shall sign the certificate.
  ⟨.duty, "The warden and clerk", .yes, .no, "sign the certificate", [], (.fact "sign the certificate"), .draft, 308262⟩,
  -- They shall return the materials sealed in the fiberboard box, and the sealed voting list envelope, to the city or town clerk's office.
  ⟨.duty, "They", .yes, .no, "return the materials sealed in the fiberboard box, and the sealed voting list envelope, to the city or town clerk's office", [], (.fact "return the materials sealed in the fiberboard box, and the sealed voting list envelope, to the city or town clerk's office"), .review, 308263⟩,
  -- (19) Boxes Are Sealed, Locked and Readied for Transportation.
  ⟨.statement, "", .yes, .no, "(19) Boxes Are Sealed, Locked and Readied for Transportation.", [], (.fact "(19) Boxes Are Sealed, Locked and Readied for Transportation."), .nonoperative, 308264⟩,
  -- Boxes shall be locked in the presence of the warden and the clerk.
  ⟨.duty, "Boxes", .yes, .no, "be locked in the presence of the warden and the clerk", [], (.fact "be locked in the presence of the warden and the clerk"), .review, 308265⟩,
  -- (20) Election Officers Shall Not Throw Anything Away.
  ⟨.ban, "Election Officers", .yes, .no, "Throw Anything Away", [], (.fact "Throw Anything Away"), .draft, 308266⟩,
  -- (21) Accompany Ballots. The warden and the clerk shall accompany the metal carrying case with the police officer to a central tabulation center, or to the clerk's office if the tabulation center is in another municipality.
  ⟨.duty, "Accompany Ballots. The warden and the clerk", (.fact "if the tabulation center is in another municipality"), .no, "accompany the metal carrying case with the police officer to a central tabulation center, or to the clerk's office", [], (.fact "accompany the metal carrying case with the police officer to a central tabulation center, or to the clerk's office"), .review, 308267⟩
]
def art17482 : Article := ⟨17482,"950 CMR 54.05",(art17482p0 ++ (art17482p1 ++ art17482p2))⟩

-- 950 CMR 54.06 https://www.mass.gov/regulations/950-CMR-5400-voting-and-counting-procedures-for-electronic-voting-systems
def art17483p0 : Array Rule := #[
  -- (1) Votes Counted Continuously. The tabulation of the votes shall take place in the polling place.
  ⟨.duty, "Votes Counted Continuously. The tabulation of the votes", .yes, .no, "take place in the polling place", [], (.fact "take place in the polling place"), .review, 308268⟩,
  -- The tabulation shall continue without interruption until all the votes are counted and the results are announced.
  ⟨.duty, "The tabulation", .yes, .no, "continue without interruption until all the votes are counted and the results are announced", [], (.fact "continue without interruption until all the votes are counted and the results are announced"), .review, 308269⟩,
  -- (2) Public May Observe Counting. The general public must be allowed inside the polling place after the polls close.
  ⟨.permission, "Public", .yes, .no, "Observe Counting. The general public must be allowed inside the polling place after the polls close", [], (.fact "Observe Counting. The general public must be allowed inside the polling place after the polls close"), .review, 308270⟩,
  -- The public must observe from outside the guard rail.
  ⟨.duty, "The public", .yes, .no, "observe from outside the guard rail", [], (.fact "observe from outside the guard rail"), .draft, 308271⟩,
  -- Only election officers may touch ballots.
  ⟨.permission, "Only election officers", .yes, .no, "touch ballots", [], (.fact "touch ballots"), .review, 308272⟩,
  -- All ballots must be kept in full view of the public while the counting is going on.
  ⟨.duty, "All ballots", .yes, .no, "be kept in full view of the public while the counting is going on", [], (.fact "be kept in full view of the public while the counting is going on"), .review, 308273⟩,
  -- (3) Take Count of Voters on Both Voting Lists.
  ⟨.statement, "", .yes, .no, "(3) Take Count of Voters on Both Voting Lists.", [], (.fact "(3) Take Count of Voters on Both Voting Lists."), .nonoperative, 308274⟩,
  -- The election officer in charge of each of the two voting lists shall announce the total number.
  ⟨.duty, "The election officer in charge of each of the two voting lists", .yes, .no, "announce the total number", [], (.fact "announce the total number"), .draft, 308275⟩,
  -- The clerk shall record the number.
  ⟨.duty, "The clerk", .yes, .no, "record the number", [], (.fact "record the number"), .draft, 308276⟩,
  -- (4) Clerk Shall Record Final Ballot Box Register Number in Election Record.
  ⟨.duty, "Clerk", .yes, .no, "Record Final Ballot Box Register Number in Election Record", [], (.fact "Record Final Ballot Box Register Number in Election Record"), .draft, 308277⟩,
  -- (5) Number of Voters Should Equal the Total of the Votes.
  ⟨.procedure, "Number of Voters", .yes, .no, "Equal the Total of the Votes", [], (.fact "Equal the Total of the Votes"), .review, 308278⟩,
  -- The total number of voters checked in on the voting list should equal the sum of the number of votes recorded on the final ballot box register.
  ⟨.procedure, "The total number of voters checked in on the voting list", .yes, .no, "equal the sum of the number of votes recorded on the final ballot box register", [], (.fact "equal the sum of the number of votes recorded on the final ballot box register"), .review, 308279⟩,
  -- (6) Seal Checked Voting Lists in Envelope.
  ⟨.statement, "", .yes, .no, "(6) Seal Checked Voting Lists in Envelope.", [], (.fact "(6) Seal Checked Voting Lists in Envelope."), .nonoperative, 308280⟩,
  -- After tallying the voting lists an election officer shall place the tallied voting lists in the envelope provided for that purpose.
  ⟨.duty, "After tallying the voting lists an election officer", .yes, .no, "place the tallied voting lists in the envelope provided for that purpose", [], (.fact "place the tallied voting lists in the envelope provided for that purpose"), .draft, 308281⟩,
  -- Election officers shall seal the envelope.
  ⟨.duty, "Election officers", .yes, .no, "seal the envelope", [], (.fact "seal the envelope"), .draft, 308282⟩,
  -- The warden and clerk shall sign the certificate.
  ⟨.duty, "The warden and clerk", .yes, .no, "sign the certificate", [], (.fact "sign the certificate"), .draft, 308283⟩,
  -- This envelope shall be kept separate.
  ⟨.duty, "This envelope", .yes, .no, "be kept separate", [], (.fact "be kept separate"), .review, 308284⟩,
  -- (7) Print Results and Record them on Tally Sheets.
  ⟨.statement, "", .yes, .no, "(7) Print Results and Record them on Tally Sheets.", [], (.fact "(7) Print Results and Record them on Tally Sheets."), .nonoperative, 308285⟩,
  -- (a) Print Results. The election officer shall cause the vote tabulator to print the results of the election and shall remove the results paper tape from the vote tabulator and give it to the clerk.
  ⟨.duty, "Print Results. The election officer", .yes, .no, "cause the vote tabulator to print the results of the election and shall remove the results paper tape from the vote tabulator and give it to the clerk", [], (.both (.fact "cause the vote tabulator to print the results of the election") (.fact "remove the results paper tape from the vote tabulator and give it to the clerk")), .review, 308286⟩,
  -- (b) Read Results Out Loud. One election officer shall read the results paper tape out loud.
  ⟨.duty, "Read Results Out Loud. One election officer", .yes, .no, "read the results paper tape out loud", [], (.fact "read the results paper tape out loud"), .review, 308287⟩,
  -- The officer shall read the name of each candidate, the number of each question, the number of votes recorded, and the number of overvotes and undervotes/or blanks for each office.
  ⟨.duty, "The officer", .yes, .no, "read the name of each candidate, the number of each question, the number of votes recorded, and the number of overvotes and undervotes/or blanks for each office", [], (.fact "read the name of each candidate, the number of each question, the number of votes recorded, and the number of overvotes and undervotes/or blanks for each office"), .review, 308288⟩,
  -- (c) Record Numbers on Total Tally Sheet.
  ⟨.statement, "", .yes, .no, "(c) Record Numbers on Total Tally Sheet.", [], (.fact "(c) Record Numbers on Total Tally Sheet."), .nonoperative, 308289⟩,
  -- As each number of votes is read aloud, it shall be recorded on the total tally sheet by an election officer of a different political party than the reader.
  ⟨.duty, "As each number of votes is read aloud, it", .yes, .no, "be recorded on the total tally sheet by an election officer of a different political party than the reader", [], (.fact "be recorded on the total tally sheet by an election officer of a different political party than the reader"), .review, 308290⟩,
  -- (8) Examining Ballots. The election officers shall remove all ballots that have been deposited in the ballot box and shall examine each ballot for write-ins or stickers and for any invalidating mark.
  ⟨.duty, "Examining Ballots. The election officers", .yes, .no, "remove all ballots that have been deposited in the ballot box and shall examine each ballot for write-ins or stickers and for any invalidating mark", [], (.both (.fact "remove all ballots that have been deposited in the ballot box") (.fact "examine each ballot for write-ins or stickers and for any invalidating mark")), .review, 308291⟩
]
def art17483p1 : Array Rule := #[
  -- No ballot shall be counted which contains any mark clearly designed to let election officers know that a certain person voted in a certain way.
  ⟨.ban, "ballot", .yes, .no, "be counted which contains any mark clearly designed to let election officers know that a certain person voted in a certain way", [], (.fact "be counted which contains any mark clearly designed to let election officers know that a certain person voted in a certain way"), .review, 308292⟩,
  -- If a voter writes his name or marks his ballot with the letters of his name, this ballot shall be counted as a blank and the election officer must subtract one vote from all candidates and questions marked on the ballot.
  ⟨.duty, "this ballot", (.fact "If a voter writes his name or marks his ballot with the letters of his name"), .no, "be counted as a blank and the election officer must subtract one vote from all candidates and questions marked on the ballot", [], (.fact "be counted as a blank and the election officer must subtract one vote from all candidates and questions marked on the ballot"), .review, 308293⟩,
  -- (9) Read and Record Write-Ins and Ballots Segregated by the Vote Tabulator.
  ⟨.statement, "", .yes, .no, "(9) Read and Record Write-Ins and Ballots Segregated by the Vote Tabulator.", [], (.fact "(9) Read and Record Write-Ins and Ballots Segregated by the Vote Tabulator."), .nonoperative, 308294⟩,
  -- (a) The election officers shall hand count all ballots which have been segregated by the vote tabulator into a separate compartment and any other write-in or sticker vote.
  ⟨.duty, "The election officers", .yes, .no, "hand count all ballots which have been segregated by the vote tabulator into a separate compartment and any other write-in or sticker vote", [], (.fact "hand count all ballots which have been segregated by the vote tabulator into a separate compartment and any other write-in or sticker vote"), .review, 308295⟩,
  -- In the case of a primary, election officers shall first divide the ballots by party before segregating write-in votes.
  ⟨.duty, "election officers", (.fact "In the case of a primary"), .no, "first divide the ballots by party before segregating write-in votes", [], (.fact "first divide the ballots by party before segregating write-in votes"), .review, 308296⟩,
  -- (b) Two tellers of different parties shall make a team;
  ⟨.duty, "Two tellers of different parties", .yes, .no, "make a team", [], (.fact "make a team"), .review, 308297⟩,
  -- both shall review each ballot specified above.
  ⟨.duty, "both", .yes, .no, "review each ballot specified above", [], (.fact "review each ballot specified above"), .draft, 308298⟩,
  -- One person shall read the vote and the other shall record the tally.
  ⟨.duty, "One person", .yes, .no, "read the vote and the other shall record the tally", [], (.fact "read the vote and the other shall record the tally"), .review, 308299⟩,
  -- Only the teller actually marking the tally sheet shall have any marking device, which must be a red pencil or pen.
  ⟨.duty, "Only the teller actually marking the tally sheet", .yes, .no, "have any marking device, which must be a red pencil or pen", [], (.fact "have any marking device, which must be a red pencil or pen"), .review, 308300⟩,
  -- (c) The election officers shall read and record each write-in vote whenever the intent of the voter can reasonably be determined, whether or not the voter has omitted the address, made a mistake in the name or address, or failed to mark the vote indicator for the write-in, sticker candidate, or ballot candidate.
  ⟨.duty, "The election officers", (.fact "whenever the intent of the voter can reasonably be determined, whether or not the voter has omitted the address, made a mistake in the name or address, or failed to mark the vote indicator for the write-in, sticker candidate, or ballot candidate"), .no, "read and record each write-in vote", [], (.fact "read and record each write-in vote"), .review, 308301⟩,
  -- (d) If there is no vote indicator marked for a write-in or ballot candidate but the name of a candidate has been written-in on the ballot, the election officer shall count the write-in vote and make a notation on the write-in tally sheet to subtract one vote from the blank total for that office.
  ⟨.duty, "the election officer", (.fact "If there is no vote indicator marked for a write-in or ballot candidate but the name of a candidate has been written-in on the ballot"), .no, "count the write-in vote and make a notation on the write-in tally sheet to subtract one vote from the blank total for that office", [], (.fact "count the write-in vote and make a notation on the write-in tally sheet to subtract one vote from the blank total for that office"), .review, 308302⟩,
  -- (e) On a ballot segregated by the vote tabulator, if there are no vote indicators marked for any ballot candidate, but the election officer can reasonably determine the intent of the voter, the election officer shall count the vote for the ballot candidate(s), and subtract one ballot from the "uncounted ballots" total of the results paper tape.
  ⟨.duty, "On a ballot segregated by the vote tabulator, but the election officer can reasonably determine the intent of the voter, the election officer", (.fact "if there are no vote indicators marked for any ballot candidate"), .no, "count the vote for the ballot candidate(s), and subtract one ballot from the \"uncounted ballots\" total of the results paper tape", [], (.fact "count the vote for the ballot candidate(s), and subtract one ballot from the \"uncounted ballots\" total of the results paper tape"), .review, 308303⟩,
  -- (f) If there are more vote indicators marked than there are candidates to be elected, then a blank has already been registered on the vote tabulator for that office and the name of a write-in candidate, if any, shall not be counted by the election officer.
  ⟨.ban, "then a blank has already been registered on the vote tabulator for", (.both (.fact "If there are more vote indicators marked than there are candidates to be elected") (.both (.fact "if any") (.fact "that office and the name of a write-in candidate"))), .no, "be counted by the election officer", [], (.fact "be counted by the election officer"), .review, 308304⟩,
  -- The election officer shall indicate this on the write-in tally sheet.
  ⟨.duty, "The election officer", .yes, .no, "indicate this on the write-in tally sheet", [], (.fact "indicate this on the write-in tally sheet"), .draft, 308305⟩,
  -- (g) If (because of write-ins or stickers) the number of votes for an office exceeds the number allowed, but the number of vote indicators marked for an office does not exceed the number allowed, the election officer shall count a blank for that office, make a notation on the write-in tally sheet to subtract a vote from the total of the appropriate ballot candidate(s) and add a vote to the blank total for that office.
  ⟨.duty, "but the number of vote indicators marked for an office does not exceed the number allowed, the election officer", (.fact "If (because of write-ins or stickers) the number of votes for an office exceeds the number allowed"), .no, "count a blank for that office, make a notation on the write-in tally sheet to subtract a vote from the total of the appropriate ballot candidate(s) and add a vote to the blank total for that office", [], (.fact "count a blank for that office, make a notation on the write-in tally sheet to subtract a vote from the total of the appropriate ballot candidate(s) and add a vote to the blank total for that office"), .review, 308306⟩,
  -- (h) A separate block tally sheet shall be used for recording write-in votes and then the totals and necessary subtractions transferred to the total tally sheet.
  ⟨.duty, "A separate block tally sheet", .yes, .no, "be used for recording write-in votes and then the totals and necessary subtractions transferred to the total tally sheet", [], (.fact "be used for recording write-in votes and then the totals and necessary subtractions transferred to the total tally sheet"), .review, 308307⟩,
  -- (10) Total Votes. Election officers shall total the write-in votes and the votes listed on the results paper tape, making all subtractions necessary according to 950 CMR 54.06(8) and (9), on the total tally sheet.
  ⟨.duty, "Total Votes. Election officers", .yes, .no, "total the write-in votes and the votes listed on the results paper tape, making all subtractions necessary according to 950 CMR 54.06(8) and (9), on the total tally sheet", [], (.fact "total the write-in votes and the votes listed on the results paper tape, making all subtractions necessary according to 950 CMR 54.06(8) and (9), on the total tally sheet"), .review, 308308⟩,
  -- (11) Candidates May Check Votes on the Results Paper Tape.
  ⟨.permission, "Candidates", .yes, .no, "Check Votes on the Results Paper Tape", [], (.fact "Check Votes on the Results Paper Tape"), .draft, 308309⟩,
  -- Any person present shall be allowed to check the vote count on the results paper tape for one-half hour after the announcement of the vote for the office.
  ⟨.duty, "Any person present", .yes, .no, "be allowed to check the vote count on the results paper tape for one-half hour after the announcement of the vote for the office", [], (.fact "be allowed to check the vote count on the results paper tape for one-half hour after the announcement of the vote for the office"), .review, 308310⟩,
  -- (12) Escrow Ballot Envelope. Two election officers shall number escrow ballots contained in the escrow ballot envelope, and write this number on the outside of the envelope.
  ⟨.duty, "Escrow Ballot Envelope. Two election officers", .yes, .no, "number escrow ballots contained in the escrow ballot envelope, and write this number on the outside of the envelope", [], (.fact "number escrow ballots contained in the escrow ballot envelope, and write this number on the outside of the envelope"), .review, 308311⟩,
  -- They shall not count the votes on any escrow ballots.
  ⟨.ban, "They", .yes, .no, "count the votes on any escrow ballots", [], (.fact "count the votes on any escrow ballots"), .review, 308312⟩,
  -- They shall then seal the escrow ballot envelope.
  ⟨.duty, "They", .yes, .no, "then seal the escrow ballot envelope", [], (.fact "then seal the escrow ballot envelope"), .review, 308313⟩,
  -- (13) Warden and Clerk Sign Total Tally Sheet.
  ⟨.statement, "", .yes, .no, "(13) Warden and Clerk Sign Total Tally Sheet.", [], (.fact "(13) Warden and Clerk Sign Total Tally Sheet."), .nonoperative, 308314⟩,
  -- After the total tally sheet is correct, the warden and clerk shall write the date, ward and precinct and city or town on the tally sheet.
  ⟨.duty, "the warden and clerk", (.fact "After the total tally sheet is correct"), .no, "write the date, ward and precinct and city or town on the tally sheet", [], (.fact "write the date, ward and precinct and city or town on the tally sheet"), .review, 308315⟩
]
def art17483p2 : Array Rule := #[
  -- They shall attach the results paper tape to the total tally sheet.
  ⟨.duty, "They", .yes, .no, "attach the results paper tape to the total tally sheet", [], (.fact "attach the results paper tape to the total tally sheet"), .review, 308316⟩,
  -- (14) Clerk Shall Complete Election Record.
  ⟨.duty, "Clerk", .yes, .no, "Complete Election Record", [], (.fact "Complete Election Record"), .draft, 308317⟩,
  -- (15) Announce Final Returns. Officials shall wait until tally sheets balance before announcing any vote totals.
  ⟨.duty, "Announce Final Returns. Officials", .yes, .no, "wait until tally sheets balance before announcing any vote totals", [], (.fact "wait until tally sheets balance before announcing any vote totals"), .review, 308318⟩,
  -- The warden or the clerk shall announce the final returns.
  ⟨.duty, "The warden or the clerk", .yes, .no, "announce the final returns", [], (.fact "announce the final returns"), .draft, 308319⟩,
  -- (15A) Reporting Results to Central Reporting Service.
  ⟨.statement, "", .yes, .no, "(15A) Reporting Results to Central Reporting Service.", [], (.fact "(15A) Reporting Results to Central Reporting Service."), .nonoperative, 308320⟩,
  -- The clerk may report by telephone the results of final precinct tallies for any presidential preference primary, state primary or general election to a central media reporting service in consideration for a contribution, in an amount approved by the state secretary, to the respective state-wide municipal clerks association to be used for continuing education programs for municipal clerks.
  ⟨.permission, "The clerk", .yes, .no, "report by telephone the results of final precinct tallies for any presidential preference primary, state primary or general election to a central media reporting service in consideration for a contribution, in an amount approved by the state secretary, to the respective state-wide municipal clerks association to be used for continuing education programs for municipal clerks", [], (.fact "report by telephone the results of final precinct tallies for any presidential preference primary, state primary or general election to a central media reporting service in consideration for a contribution, in an amount approved by the state secretary, to the respective state-wide municipal clerks association to be used for continuing education programs for municipal clerks"), .review, 308321⟩,
  -- (16) Count Spoiled Ballots. The number of ballots spoiled by voters and returned during the day shall be noted in the clerk's Election Record.
  ⟨.duty, "Count Spoiled Ballots. The number of ballots spoiled by voters and returned during the day", .yes, .no, "be noted in the clerk's Election Record", [], (.fact "be noted in the clerk's Election Record"), .review, 308322⟩,
  -- (17) Count Unused Ballots. Election officers shall count all unused ballots.
  ⟨.duty, "Count Unused Ballots. Election officers", .yes, .no, "count all unused ballots", [], (.fact "count all unused ballots"), .review, 308323⟩,
  -- The clerk shall note in the Election Record the number and party of unused ballots.
  ⟨.duty, "The clerk", .yes, .no, "note in the Election Record the number and party of unused ballots", [], (.fact "note in the Election Record the number and party of unused ballots"), .review, 308324⟩,
  -- (18) Spoiled and Unused Ballots. Election officers shall place the spoiled and unused ballots in the container provided under seal.
  ⟨.duty, "Spoiled and Unused Ballots. Election officers", .yes, .no, "place the spoiled and unused ballots in the container provided under seal", [], (.fact "place the spoiled and unused ballots in the container provided under seal"), .review, 308325⟩,
  -- (19) Gather All Counted Ballots. Election officers shall put all cast ballots in envelopes.
  ⟨.duty, "Gather All Counted Ballots. Election officers", .yes, .no, "put all cast ballots in envelopes", [], (.fact "put all cast ballots in envelopes"), .review, 308326⟩,
  -- They shall place all envelopes in the containers provided for the cast ballots.
  ⟨.duty, "They", .yes, .no, "place all envelopes in the containers provided for the cast ballots", [], (.fact "place all envelopes in the containers provided for the cast ballots"), .review, 308327⟩,
  -- (20) Seal Container. The warden shall seal the container with the seal provided and shall attach the proper tag for cast ballots only.
  ⟨.duty, "Seal Container. The warden", .yes, .no, "seal the container with the seal provided and shall attach the proper tag for cast ballots only", [], (.both (.fact "seal the container with the seal provided") (.fact "attach the proper tag for cast ballots only")), .review, 308328⟩,
  -- In addition, an election officer may affix a private seal.
  ⟨.permission, "In addition, an election officer", .yes, .no, "affix a private seal", [], (.fact "affix a private seal"), .draft, 308329⟩,
  -- (21) Sign Cast Ballot Container. The warden and clerk shall sign the container and shall enter the election and the date.
  ⟨.duty, "Sign Cast Ballot Container. The warden and clerk", .yes, .no, "sign the container and shall enter the election and the date", [], (.both (.fact "sign the container") (.fact "enter the election and the date")), .review, 308330⟩,
  -- They also shall fill out and sign a certificate stating that all ballots cast are contained therein.
  ⟨.duty, "They also", .yes, .no, "fill out and sign a certificate stating that all ballots cast are contained therein", [], (.fact "fill out and sign a certificate stating that all ballots cast are contained therein"), .review, 308331⟩,
  -- (22) Total Tally Sheets. The warden and clerk shall place the total tally sheet along with the results paper tape and the write-in tally sheet, in an envelope, seal it and sign the outside of the envelope.
  ⟨.duty, "Total Tally Sheets. The warden and clerk", .yes, .no, "place the total tally sheet along with the results paper tape and the write-in tally sheet, in an envelope, seal it and sign the outside of the envelope", [], (.fact "place the total tally sheet along with the results paper tape and the write-in tally sheet, in an envelope, seal it and sign the outside of the envelope"), .review, 308332⟩,
  -- This envelope shall be kept separate.
  ⟨.duty, "This envelope", .yes, .no, "be kept separate", [], (.fact "be kept separate"), .review, 308333⟩,
  -- (23) Return All Election Materials.
  ⟨.statement, "", .yes, .no, "(23) Return All Election Materials.", [], (.fact "(23) Return All Election Materials."), .nonoperative, 308334⟩,
  -- The election officers shall have all election materials returned to the city or town clerk, as follows:
  ⟨.duty, "The election officers", .yes, .no, "have all election materials returned to the city or town clerk, as follows", [], (.fact "have all election materials returned to the city or town clerk, as follows"), .review, 308335⟩,
  -- (a) the counted ballots and the spoiled and unused ballots sealed in the proper containers;
  ⟨.statement, "", .yes, .no, "(a) the counted ballots and the spoiled and unused ballots sealed in the proper containers;", [], (.fact "(a) the counted ballots and the spoiled and unused ballots sealed in the proper containers;"), .nonoperative, 308336⟩,
  -- (b) the marked voting lists, the write-in and total tally sheets with the results paper tape attached, and escrow ballots in separate envelopes;
  ⟨.statement, "", .yes, .no, "(b) the marked voting lists, the write-in and total tally sheets with the results paper tape attached, and escrow ballots in separate envelopes;", [], (.fact "(b) the marked voting lists, the write-in and total tally sheets with the results paper tape attached, and escrow ballots in separate envelopes;"), .nonoperative, 308337⟩,
  -- (c) all other election supplies. The election officers shall not throw anything away.
  ⟨.ban, "all other election supplies. The election officers", .yes, .no, "throw anything away", [], (.fact "throw anything away"), .review, 308338⟩
]
def art17483 : Article := ⟨17483,"950 CMR 54.06",(art17483p0 ++ (art17483p1 ++ art17483p2))⟩

-- 950 CMR 54.07 https://www.mass.gov/regulations/950-CMR-5400-voting-and-counting-procedures-for-electronic-voting-systems
def art17484p0 : Array Rule := #[
  -- (1) Application. 950 CMR 54.07 applies wherever punch-card ballots are used.
  ⟨.statement, "", .yes, .no, "(1) Application. 950 CMR 54.07 applies wherever punch-card ballots are used.", [], (.fact "(1) Application. 950 CMR 54.07 applies wherever punch-card ballots are used."), .nonoperative, 308339⟩,
  -- As used in 950 CMR 54.07 "computer" means any device for counting or tabulating punch-card ballots.
  ⟨.definition, "As used in 950 CMR 54.07 \"computer\"", .yes, .no, "any device for counting or tabulating punch-card ballots", [], (.fact "any device for counting or tabulating punch-card ballots"), .review, 308340⟩,
  -- (2) Establishment of Tabulation Center.
  ⟨.statement, "", .yes, .no, "(2) Establishment of Tabulation Center.", [], (.fact "(2) Establishment of Tabulation Center."), .nonoperative, 308341⟩,
  -- The city or town clerk must designate a central tabulation center, or must designate all the polling places as tabulation centers, not later than one week before the date of the election.
  ⟨.duty, "The city or town clerk", .yes, .no, "designate a central tabulation center, or must designate all the polling places as tabulation centers, not later than one week before the date of the election", [⟨"not later than one week",.le,1,1,"week"⟩], (.fact "designate a central tabulation center, or must designate all the polling places as tabulation centers, not later than one week before the date of the election"), .review, 308342⟩,
  -- The center must have a barrier of some sort to enclose the counting area so that no unauthorized persons may touch any election materials or be in the counting area at any time.
  ⟨.duty, "The center", .yes, .no, "have a barrier of some sort to enclose the counting area so that no unauthorized persons may touch any election materials or be in the counting area at any time", [], (.fact "have a barrier of some sort to enclose the counting area so that no unauthorized persons may touch any election materials or be in the counting area at any time"), .review, 308343⟩,
  -- (3) Personnel. The center shall be staffed by a warden, a clerk, and as many inspectors as the city or town clerk determines to be necessary.
  ⟨.duty, "Personnel. The center", .yes, .no, "be staffed by a warden, a clerk, and as many inspectors as the city or town clerk determines to be necessary", [], (.fact "be staffed by a warden, a clerk, and as many inspectors as the city or town clerk determines to be necessary"), .review, 308344⟩,
  -- The warden is the presiding officer at the tabulation center, but the city or town clerk is the presiding officer at a central tabulation center.
  ⟨.statement, "", .yes, .no, "The warden is the presiding officer at the tabulation center, but the city or town clerk is the presiding officer at a central tabulation center.", [], (.fact "The warden is the presiding officer at the tabulation center, but the city or town clerk is the presiding officer at a central tabulation center."), .nonoperative, 308345⟩,
  -- The presiding officer shall assign election officers any duties that will assure compliance with this chapter.
  ⟨.duty, "The presiding officer", .yes, .no, "assign election officers any duties that will assure compliance with this chapter", [], (.fact "assign election officers any duties that will assure compliance with this chapter"), .review, 308346⟩,
  -- The warden and clerk must be from different political parties and the inspectors equally divided among the two leading political parties.
  ⟨.duty, "The warden and clerk", .yes, .no, "be from different political parties and the inspectors equally divided among the two leading political parties", [], (.fact "be from different political parties and the inspectors equally divided among the two leading political parties"), .review, 308347⟩,
  -- All tabulation center personnel must be adequately trained in advance in the use of equipment which they will operate.
  ⟨.duty, "All tabulation center personnel", .yes, .no, "be adequately trained in advance in the use of equipment which they will operate", [], (.fact "be adequately trained in advance in the use of equipment which they will operate"), .review, 308348⟩,
  -- (4) Observers. The chairman of each city or town political committee may appoint in writing a computer expert to observe the proceedings at the tabulation center.
  ⟨.permission, "Observers. The chairman of each city or town political committee", .yes, .no, "appoint in writing a computer expert to observe the proceedings at the tabulation center", [], (.fact "appoint in writing a computer expert to observe the proceedings at the tabulation center"), .review, 308349⟩,
  -- The general public must be allowed to observe all proceedings at the tabulation center, but election officers may establish a guard rail or similar device to separate observers from the election officers, ballots, and counting equipment.
  ⟨.duty, "The general public", .yes, .no, "be allowed to observe all proceedings at the tabulation center, but election officers may establish a guard rail or similar device to separate observers from the election officers, ballots, and counting equipment", [], (.fact "be allowed to observe all proceedings at the tabulation center, but election officers may establish a guard rail or similar device to separate observers from the election officers, ballots, and counting equipment"), .review, 308350⟩,
  -- If there are so many observers that they obstruct the proceedings, election officers may take appropriate steps to ensure cooperation in observing and collecting information.
  ⟨.permission, "election officers", (.fact "If there are so many observers that they obstruct the proceedings"), .no, "take appropriate steps to ensure cooperation in observing and collecting information", [], (.fact "take appropriate steps to ensure cooperation in observing and collecting information"), .review, 308351⟩,
  -- (5) Transportation to Central Tabulation Center.
  ⟨.statement, "", .yes, .no, "(5) Transportation to Central Tabulation Center.", [], (.fact "(5) Transportation to Central Tabulation Center."), .nonoperative, 308352⟩,
  -- (a) If a central tabulation center is within the city or town, the container shall immediately be transported to the tabulation center accompanied by the precinct warden, the precinct clerk, and a police officer, who shall exercise constant control and supervision over the locked metal carrying case.
  ⟨.duty, "the container", (.fact "If a central tabulation center is within the city or town"), .no, "immediately be transported to the tabulation center accompanied by the precinct warden, the precinct clerk, and a police officer, who shall exercise constant control and supervision over the locked metal carrying case", [], (.fact "immediately be transported to the tabulation center accompanied by the precinct warden, the precinct clerk, and a police officer, who shall exercise constant control and supervision over the locked metal carrying case"), .review, 308353⟩,
  -- (b) If a central tabulation center is outside the city or town, the locked metal carrying case shall instead first be similarly transported to the office of the city or town clerk and all metal carrying case shall be transported together to the tabulation center in vehicles designated by the city or town clerk and owned by the city or town.
  ⟨.duty, "the locked metal carrying case", (.fact "If a central tabulation center is outside the city or town"), .no, "instead first be similarly transported to the office of the city or town clerk and all metal carrying case shall be transported together to the tabulation center in vehicles designated by the city or town clerk and owned by the city or town", [], (.fact "instead first be similarly transported to the office of the city or town clerk and all metal carrying case shall be transported together to the tabulation center in vehicles designated by the city or town clerk and owned by the city or town"), .review, 308354⟩,
  -- Each presiding officer shall transfer possession of the key to his carrying case to the city or town clerk.
  ⟨.duty, "Each presiding officer", .yes, .no, "transfer possession of the key to his carrying case to the city or town clerk", [], (.fact "transfer possession of the key to his carrying case to the city or town clerk"), .review, 308355⟩,
  -- The carrying cases shall be loaded in full public view and unloaded in the presence of the election officers at the tabulation center.
  ⟨.duty, "The carrying cases", .yes, .no, "be loaded in full public view and unloaded in the presence of the election officers at the tabulation center", [], (.fact "be loaded in full public view and unloaded in the presence of the election officers at the tabulation center"), .review, 308356⟩,
  -- The vehicle transporting the carrying cases outside the city or town shall be accompanied at all times by the city or town clerk or his designee, and the carrying cases shall not be opened at any time before they arrive at the tabulation center.
  ⟨.duty, "The vehicle transporting the carrying cases outside the city or town", .yes, .no, "be accompanied at all times by the city or town clerk or his designee, and the carrying cases shall not be opened at any time before they arrive at the tabulation center", [], (.fact "be accompanied at all times by the city or town clerk or his designee, and the carrying cases shall not be opened at any time before they arrive at the tabulation center"), .review, 308357⟩,
  -- (6) Tabulation by Computer. (a) At the tabulation center, each precinct shall be tabulated separately.
  ⟨.duty, "Tabulation by Computer. (a) At the tabulation center, each precinct", .yes, .no, "be tabulated separately", [], (.fact "be tabulated separately"), .review, 308358⟩,
  -- An inspection team shall examine the punch-card ballots and remove those which cannot be tabulated by the computer and which were not already removed.
  ⟨.duty, "An inspection team", .yes, .no, "examine the punch-card ballots and remove those which cannot be tabulated by the computer and which were not already removed", [], (.fact "examine the punch-card ballots and remove those which cannot be tabulated by the computer and which were not already removed"), .review, 308359⟩,
  -- The inspection team shall also riffle the cards to remove any loose or hanging chads.
  ⟨.duty, "The inspection team", .yes, .no, "also riffle the cards to remove any loose or hanging chads", [], (.fact "also riffle the cards to remove any loose or hanging chads"), .review, 308360⟩,
  -- (b) The cards that are to be tabulated by computer shall be checked by the inspection team to make certain they are in proper condition to be counted.
  ⟨.duty, "The cards", (.fact "that are to be tabulated by computer"), .no, "be checked by the inspection team to make certain they are in proper condition to be counted", [], (.fact "be checked by the inspection team to make certain they are in proper condition to be counted"), .review, 308361⟩,
  -- (c) In the case of a primary, the inspection team must make certain that there is one group of cards for each party, and they shall check the cards in each group to make sure all cards in the group are of the same poltical party.
  ⟨.duty, "the inspection team", (.fact "In the case of a primary"), .no, "make certain that there is one group of cards for each party, and they shall check the cards in each group to make sure all cards in the group are of the same poltical party", [], (.fact "make certain that there is one group of cards for each party, and they shall check the cards in each group to make sure all cards in the group are of the same poltical party"), .review, 308362⟩
]
def art17484p1 : Array Rule := #[
  -- (d) If any ballot cards are rejected by the computer, they shall be counted manually.
  ⟨.duty, "they", (.fact "If any ballot cards are rejected by the computer"), .no, "be counted manually", [], (.fact "be counted manually"), .review, 308363⟩,
  -- (e) After the computer completes the printout of the votes, the tabulation center warden and clerk shall sign the computer printout, but in primaries, sign each of the party computer printouts, and take the computer printout to the tally station.
  ⟨.duty, "the tabulation center warden and clerk", (.fact "After the computer completes the printout of the votes"), .no, "sign the computer printout, but in primaries, sign each of the party computer printouts, and take the computer printout to the tally station", [], (.fact "sign the computer printout, but in primaries, sign each of the party computer printouts, and take the computer printout to the tally station"), .review, 308364⟩,
  -- (f) Where the ballot cards are fed into a computer one-by-one by hand, the ballot cards shall be separated into convenient blocks, and one election officer shall feed the cards into the computer while the other watches the tape.
  ⟨.duty, "the ballot cards", (.fact "Where the ballot cards are fed into a computer one-by-one by hand"), .no, "be separated into convenient blocks, and one election officer shall feed the cards into the computer while the other watches the tape", [], (.fact "be separated into convenient blocks, and one election officer shall feed the cards into the computer while the other watches the tape"), .review, 308365⟩,
  -- A stacker tray must be used to receive ballots counted by the computer.
  ⟨.duty, "A stacker tray", .yes, .no, "be used to receive ballots counted by the computer", [], (.fact "be used to receive ballots counted by the computer"), .review, 308366⟩,
  -- (7) Counting by Hand. (a) The election officers shall place all rejected cards, whether removed by the inspection team or rejected by the computer, in a plainly marked envelope along with the damaged cards and the write-in over-voted cards and envelopes, separated previously.
  ⟨.duty, "Counting by Hand. (a) The election officers", .yes, .no, "place all rejected cards, whether removed by the inspection team or rejected by the computer, in a plainly marked envelope along with the damaged cards and the write-in over-voted cards and envelopes, separated previously", [], (.fact "place all rejected cards, whether removed by the inspection team or rejected by the computer, in a plainly marked envelope along with the damaged cards and the write-in over-voted cards and envelopes, separated previously"), .review, 308367⟩,
  -- At primaries, these rejected, damaged and write-in over-voted cards should be put in separate envelopes for each party.
  ⟨.procedure, "At primaries, these rejected, damaged and write-in over-voted cards", .yes, .no, "be put in separate envelopes for each party", [], (.fact "be put in separate envelopes for each party"), .review, 308368⟩,
  -- (b) The envelope shall then be taken to a tally station which is staffed by election officers equally representing the two leading political parties.
  ⟨.duty, "The envelope", .yes, .no, "then be taken to a tally station which is staffed by election officers equally representing the two leading political parties", [], (.fact "then be taken to a tally station which is staffed by election officers equally representing the two leading political parties"), .draft, 308369⟩,
  -- The officers must manually count any rejected, damaged, and write-in over-voted cards, except for the over-voted office, that have not been counted at the polling place, and record the results on a block tally sheet headed "Rejected Cards".
  ⟨.duty, "The officers", .yes, (.fact "except for the over-voted office, that have not been counted at the polling place, and record the results on a block tally sheet headed \"Rejected Cards\""), "manually count any rejected, damaged, and write-in over-voted cards", [], (.fact "manually count any rejected, damaged, and write-in over-voted cards"), .review, 308370⟩,
  -- At a primary, each party must be counted separately.
  ⟨.duty, "At a primary, each party", .yes, .no, "be counted separately", [], (.fact "be counted separately"), .review, 308371⟩,
  -- (c) When the rejected, damaged and write-in over-voted card count is completed and the votes totaled, the totals from the tally sheets shall be entered on the precinct total tally sheet.
  ⟨.duty, "damaged and write-in over-voted card count is completed and the votes totaled, the totals from the tally sheets", (.fact "When the rejected"), .no, "be entered on the precinct total tally sheet", [], (.fact "be entered on the precinct total tally sheet"), .review, 308372⟩,
  -- (d) The rejected, damaged and write-in over-voted cards shall then be put into an envelope, appropriately marked, and placed in a metal carrying case for delivery to the city or town clerk.
  ⟨.duty, "The rejected, damaged and write-in over-voted cards", .yes, .no, "then be put into an envelope, appropriately marked, and placed in a metal carrying case for delivery to the city or town clerk", [], (.fact "then be put into an envelope, appropriately marked, and placed in a metal carrying case for delivery to the city or town clerk"), .review, 308373⟩,
  -- At a primary, separate envelopes must be used for each party.
  ⟨.duty, "At a primary, separate envelopes", .yes, .no, "be used for each party", [], (.fact "be used for each party"), .review, 308374⟩,
  -- (8) Tallying and Announcing Result.
  ⟨.statement, "", .yes, .no, "(8) Tallying and Announcing Result.", [], (.fact "(8) Tallying and Announcing Result."), .nonoperative, 308375⟩,
  -- (a) The sheet showing the result, as printed by the computer, shall be fastened to the precinct total tally sheet for transmission to the city or town clerk.
  ⟨.duty, "The sheet showing the result, as printed by the computer", .yes, .no, "be fastened to the precinct total tally sheet for transmission to the city or town clerk", [], (.fact "be fastened to the precinct total tally sheet for transmission to the city or town clerk"), .review, 308376⟩,
  -- Each precinct total tally sheet shall show: 1. the total number of names checked on the voting lists, 2. the total number of ballots cast, 3. the names of all persons voted for, 4. the number of votes for each person and the title of the office for which he was a candidate, 5. the number of blank ballots for each office, and, including an allocation of blanks corresponding to any punch cards improperly not cast by voters, 6. the number of yes and no votes in answer to any question to voters.
  ⟨.duty, "Each precinct total tally sheet", .yes, .no, "show: 1. the total number of names checked on the voting lists, 2. the total number of ballots cast, 3. the names of all persons voted for, 4. the number of votes for each person and the title of the office for which he was a candidate, 5. the number of blank ballots for each office, and, including an allocation of blanks corresponding to any punch cards improperly not cast by voters, 6. the number of yes and no votes in answer to any question to voters", [], (.fact "show: 1. the total number of names checked on the voting lists, 2. the total number of ballots cast, 3. the names of all persons voted for, 4. the number of votes for each person and the title of the office for which he was a candidate, 5. the number of blank ballots for each office, and, including an allocation of blanks corresponding to any punch cards improperly not cast by voters, 6. the number of yes and no votes in answer to any question to voters"), .review, 308377⟩,
  -- The electronic machine record, the totals of write-in votes, and the totals of rejected, damaged, and write-in over-voted ballots shall then be signed by the warden and clerk.
  ⟨.duty, "The electronic machine record, the totals of write-in votes, and the totals of rejected, damaged, and write-in over-voted ballots", .yes, .no, "then be signed by the warden and clerk", [], (.fact "then be signed by the warden and clerk"), .review, 308378⟩,
  -- The presiding officer at the tabulation center, or whatever election officer he designates, shall then publicly and in the presence of the other election officers distinctly announce the number of votes cast for each candidate for each office and the number of yes and no votes cast on any question.
  ⟨.duty, "The presiding officer at the tabulation center, or whatever election officer he designates", .yes, .no, "then publicly and in the presence of the other election officers distinctly announce the number of votes cast for each candidate for each office and the number of yes and no votes cast on any question", [], (.fact "then publicly and in the presence of the other election officers distinctly announce the number of votes cast for each candidate for each office and the number of yes and no votes cast on any question"), .review, 308379⟩,
  -- At a central tabulation center, this announcement shall be made for each precinct as soon as the precinct record has been completed.
  ⟨.duty, "At a central tabulation center, this announcement", .yes, .no, "be made for each precinct as soon as the precinct record has been completed", [], (.fact "be made for each precinct as soon as the precinct record has been completed"), .review, 308380⟩,
  -- (b) The warden and clerk shall then sign the precinct total tally sheet, any block or total tally sheet, and the computer printout.
  ⟨.duty, "The warden and clerk", .yes, .no, "then sign the precinct total tally sheet, any block or total tally sheet, and the computer printout", [], (.fact "then sign the precinct total tally sheet, any block or total tally sheet, and the computer printout"), .review, 308381⟩,
  -- They shall then place these items in a separate marked envelope which is then signed by the warden.
  ⟨.duty, "They", .yes, .no, "then place these items in a separate marked envelope which is then signed by the warden", [], (.fact "then place these items in a separate marked envelope which is then signed by the warden"), .review, 308382⟩,
  -- (8A) Reporting Results to Central Reporting Service.
  ⟨.statement, "", .yes, .no, "(8A) Reporting Results to Central Reporting Service.", [], (.fact "(8A) Reporting Results to Central Reporting Service."), .nonoperative, 308383⟩,
  -- The clerk may report by telephone the results of final precinct tallies for any presidential preference primary, state primary or general election to a central media reporting service in consideration for a contribution, in an amount approved by the state secretary, to the respective state-wide municipal clerks association to be used for continuing education programs for municipal clerks.
  ⟨.permission, "The clerk", .yes, .no, "report by telephone the results of final precinct tallies for any presidential preference primary, state primary or general election to a central media reporting service in consideration for a contribution, in an amount approved by the state secretary, to the respective state-wide municipal clerks association to be used for continuing education programs for municipal clerks", [], (.fact "report by telephone the results of final precinct tallies for any presidential preference primary, state primary or general election to a central media reporting service in consideration for a contribution, in an amount approved by the state secretary, to the respective state-wide municipal clerks association to be used for continuing education programs for municipal clerks"), .review, 308384⟩,
  -- (9) Sealing and Transmitting Materials.
  ⟨.statement, "", .yes, .no, "(9) Sealing and Transmitting Materials.", [], (.fact "(9) Sealing and Transmitting Materials."), .nonoperative, 308385⟩,
  -- (a) All official election materials, except tally sheets and voting list envelopes and keys, shall be placed into the precinct's metal container as a part of the election record.
  ⟨.duty, "All official election materials", .yes, (.fact "except tally sheets and voting list envelopes and keys"), "be placed into the precinct's metal container as a part of the election record", [], (.fact "be placed into the precinct's metal container as a part of the election record"), .review, 308386⟩
]
def art17484p2 : Array Rule := #[
  -- The warden shall then lock the metal carrying case.
  ⟨.duty, "The warden", .yes, .no, "then lock the metal carrying case", [], (.fact "then lock the metal carrying case"), .draft, 308387⟩,
  -- (b) The warden shall give the metal carrying case, an envelope containing the tally sheets, an envelope containing the voting lists used at the election, and the keys to the city or town clerk.
  ⟨.duty, "The warden", .yes, .no, "give the metal carrying case, an envelope containing the tally sheets, an envelope containing the voting lists used at the election, and the keys to the city or town clerk", [], (.fact "give the metal carrying case, an envelope containing the tally sheets, an envelope containing the voting lists used at the election, and the keys to the city or town clerk"), .review, 308388⟩,
  -- REGULATORY AUTHORITY 950 CMR 54.00: M.G.L. c. 54, § 37.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 54.00: M.G.L. c. 54, § 37.", [], (.fact "REGULATORY AUTHORITY 950 CMR 54.00: M.G.L. c. 54, § 37."), .nonoperative, 308389⟩
]
def art17484 : Article := ⟨17484,"950 CMR 54.07",(art17484p0 ++ (art17484p1 ++ art17484p2))⟩

-- 950 CMR 55.01 https://www.mass.gov/regulations/950-CMR-5500-certification-of-nomination-papers-and-petitions
def art17485p0 : Array Rule := #[
  -- 950 CMR 55.00 governs the certification, by boards of registrars of voters, of voters' names on all nomination papers and petitions for ballot questions and recounts, under the authority of M.G.L. c. 53, § 7.
  ⟨.scope, "950 CMR 55.00", .yes, .no, "the certification, by boards of registrars of voters, of voters' names on all nomination papers and petitions for ballot questions and recounts, under the authority of M.G.L. c. 53, § 7", [], (.fact "the certification, by boards of registrars of voters, of voters' names on all nomination papers and petitions for ballot questions and recounts, under the authority of M.G.L. c. 53, § 7"), .review, 308390⟩,
  -- 950 CMR 55.00 shall be interpreted to achieve and maintain accuracy, uniformity, and security from forgery and fraud in the procedures of local registrars of voters, and to promote the right of eligible voters to sign such papers and petitions.
  ⟨.duty, "950 CMR 55.00", .yes, .no, "be interpreted to achieve and maintain accuracy, uniformity, and security from forgery and fraud in the procedures of local registrars of voters, and to promote the right of eligible voters to sign such papers and petitions", [], (.fact "be interpreted to achieve and maintain accuracy, uniformity, and security from forgery and fraud in the procedures of local registrars of voters, and to promote the right of eligible voters to sign such papers and petitions"), .review, 308391⟩
]
def art17485 : Article := ⟨17485,"950 CMR 55.01",art17485p0⟩

-- 950 CMR 55.02 https://www.mass.gov/regulations/950-CMR-5500-certification-of-nomination-papers-and-petitions
def art17486p0 : Array Rule := #[
  -- (1) When nomination papers and petitions are submitted for certification, registrars shall mark each page with the date and time of submission.
  ⟨.duty, "registrars", (.fact "When nomination papers and petitions are submitted for certification"), .no, "mark each page with the date and time of submission", [], (.fact "mark each page with the date and time of submission"), .review, 308392⟩,
  -- They shall provide to the person submitting the nomination papers or petitions a receipt showing the number of pages submitted.
  ⟨.duty, "They", .yes, .no, "provide to the person submitting the nomination papers or petitions a receipt showing the number of pages submitted", [], (.fact "provide to the person submitting the nomination papers or petitions a receipt showing the number of pages submitted"), .review, 308393⟩,
  -- They shall certify nomination papers and petitions in the order they were submitted.
  ⟨.duty, "They", .yes, .no, "certify nomination papers and petitions in the order they were submitted", [], (.fact "certify nomination papers and petitions in the order they were submitted"), .review, 308394⟩,
  -- (2) Registrars shall place a check mark (v) in the left column of the nomination paper or petition next to each name they certify.
  ⟨.duty, "Registrars", .yes, .no, "place a check mark (v) in the left column of the nomination paper or petition next to each name they certify", [], (.fact "place a check mark (v) in the left column of the nomination paper or petition next to each name they certify"), .review, 308395⟩,
  -- They shall place the proper capital letter symbol, [N,S,D,R,E,W,T, as indicated in 950 CMR 55.03(1)] next to each name they do not certify.
  ⟨.duty, "They", .yes, .no, "place the proper capital letter symbol, [N,S,D,R,E,W,T, as indicated in 950 CMR 55.03(1)] next to each name they do not certify", [], (.fact "place the proper capital letter symbol, [N,S,D,R,E,W,T, as indicated in 950 CMR 55.03(1)] next to each name they do not certify"), .review, 308396⟩,
  -- (3) For the purpose of checking whether a voter is registered as of the date of certification under 950 CMR 55.03(1)(a), registrars shall consult their records of recent voter registrations since the closing date of the voting list being used for certification.
  ⟨.duty, "For the purpose of checking whether a voter is registered as of the date of certification under 950 CMR 55.03(1)(a), registrars", .yes, .no, "consult their records of recent voter registrations since the closing date of the voting list being used for certification", [], (.fact "consult their records of recent voter registrations since the closing date of the voting list being used for certification"), .review, 308397⟩,
  -- (4) Registrars shall keep the following records and enter such records into the Central Voter Registry:
  ⟨.duty, "Registrars", .yes, .no, "keep the following records and enter such records into the Central Voter Registry", [], (.fact "keep the following records and enter such records into the Central Voter Registry"), .review, 308398⟩,
  -- (a) which nomination papers and petitions each voter signs;
  ⟨.statement, "", .yes, .no, "(a) which nomination papers and petitions each voter signs;", [], (.fact "(a) which nomination papers and petitions each voter signs;"), .nonoperative, 308399⟩,
  -- (b) the voters who have signed a state initiative petition for a law, to check against the additional signers in the following summer;
  ⟨.statement, "", .yes, .no, "(b) the voters who have signed a state initiative petition for a law, to check against the additional signers in the following summer;", [], (.fact "(b) the voters who have signed a state initiative petition for a law, to check against the additional signers in the following summer;"), .nonoperative, 308400⟩,
  -- and (c) the total number of names that they certify on each candidate's nomination paper and on each petition.
  ⟨.statement, "", .yes, .no, "and (c) the total number of names that they certify on each candidate's nomination paper and on each petition.", [], (.fact "and (c) the total number of names that they certify on each candidate's nomination paper and on each petition."), .nonoperative, 308401⟩,
  -- (5) Registrars shall draw a solid line across all unused signature spaces on each page of nomination papers and petitions.
  ⟨.duty, "Registrars", .yes, .no, "draw a solid line across all unused signature spaces on each page of nomination papers and petitions", [], (.fact "draw a solid line across all unused signature spaces on each page of nomination papers and petitions"), .review, 308402⟩,
  -- If the papers or petitions are submitted inperson, this shall occur at the time of submission and in the presence of the submitting person.
  ⟨.duty, "this", (.fact "If the papers or petitions are submitted inperson"), .no, "occur at the time of submission and in the presence of the submitting person", [], (.fact "occur at the time of submission and in the presence of the submitting person"), .review, 308403⟩,
  -- (6) The registrars shall indicate the number of names certified on each page in words as well as numerals.
  ⟨.duty, "The registrars", .yes, .no, "indicate the number of names certified on each page in words as well as numerals", [], (.fact "indicate the number of names certified on each page in words as well as numerals"), .draft, 308404⟩,
  -- (7) Three or more registrars must sign their certificate on eachpage.
  ⟨.duty, "Three or more registrars", .yes, .no, "sign their certificate on eachpage", [], (.fact "sign their certificate on eachpage"), .draft, 308405⟩,
  -- Afacsimile stamp maybe used for this purpose.
  ⟨.statement, "", .yes, .no, "Afacsimile stamp maybe used for this purpose.", [], (.fact "Afacsimile stamp maybe used for this purpose."), .nonoperative, 308406⟩,
  -- (8) Registrars need not certify more than two-fifths more (for a city or town primary or preliminary election, one-fifth more) than the total number of names necessary for nomination or qualificationofa petition.
  ⟨.statement, "", .yes, .no, "(8) Registrars need not certify more than two-fifths more (for a city or town primary or preliminary election, one-fifth more) than the total number of names necessary for nomination or qualificationofa petition.", [], (.fact "(8) Registrars need not certify more than two-fifths more (for a city or town primary or preliminary election, one-fifth more) than the total number of names necessary for nomination or qualificationofa petition."), .nonoperative, 308407⟩,
  -- (9) If a candidate for state office resides in his/her city or town and meets the requirements of M.G.L. c. 53, §§ 6 or 48 and of 950 CMR 55.03(5), three or more registrars shall sign the appropriate certificate ofvoterregistrationorpartyenrollment on one or more of the candidate's nomination papers.
  ⟨.duty, "§§ 6 or 48 and of 950 CMR 55.03(5), three or more registrars", (.fact "If a candidate for state office resides in his/her city or town and meets the requirements of M.G.L. c. 53"), .no, "sign the appropriate certificate ofvoterregistrationorpartyenrollment on one or more of the candidate's nomination papers", [], (.fact "sign the appropriate certificate ofvoterregistrationorpartyenrollment on one or more of the candidate's nomination papers"), .review, 308408⟩,
  -- A facsimile stamp may be used for this purpose.
  ⟨.permission, "A facsimile stamp", .yes, .no, "be used for this purpose", [], (.fact "be used for this purpose"), .review, 308409⟩,
  -- (10) All writing by registrars on a nomination paper or petition shall be only in red ink.
  ⟨.duty, "All writing by registrars on a nomination paper or petition", .yes, .no, "be only in red ink", [], (.fact "be only in red ink"), .review, 308410⟩,
  -- (11) The registrars' failure to comply with any requirement of 950 CMR 55.02, except 950 CMR 55.02(7), shall not invalidate their certification.
  ⟨.ban, "The registrars' failure to comply with any requirement of 950 CMR 55.02", .yes, (.fact "except 950 CMR 55.02(7)"), "invalidate their certification", [], (.fact "invalidate their certification"), .review, 308411⟩,
  -- (12) The registrars may authorize the office employees of the city or town clerk's office, including the city or town clerk, to performallthe actions required by 950 CMR 55.02 and by M.G.L. c. 53, § 7.
  ⟨.permission, "The registrars", .yes, .no, "authorize the office employees of the city or town clerk's office, including the city or town clerk, to performallthe actions required by 950 CMR 55.02 and by M.G.L. c. 53, § 7", [], (.fact "authorize the office employees of the city or town clerk's office, including the city or town clerk, to performallthe actions required by 950 CMR 55.02 and by M.G.L. c. 53, § 7"), .review, 308412⟩,
  -- This authorization may be accomplished by, among other things, a vote of the board of registrars.
  ⟨.permission, "This authorization", .yes, .no, "be accomplished by, among other things, a vote of the board of registrars", [], (.fact "be accomplished by, among other things, a vote of the board of registrars"), .review, 308413⟩,
  -- (13) When certifying names on all petitions for state ballot questions, the registrars, in addition to the requirements set forth in 950 CMR 55.00 et seq., must comply with the requirements set forth in950 CMR 48.06 et seq.
  ⟨.duty, "the registrars, in addition to the requirements set forth in 950 CMR 55.00 et seq", (.fact "When certifying names on all petitions for state ballot questions"), .no, "comply with the requirements set forth in950 CMR 48.06 et seq", [], (.fact "comply with the requirements set forth in950 CMR 48.06 et seq"), .review, 308414⟩
]
def art17486 : Article := ⟨17486,"950 CMR 55.02",art17486p0⟩

-- 950 CMR 55.03 https://www.mass.gov/regulations/950-CMR-5500-certification-of-nomination-papers-and-petitions
def art17487p0 : Array Rule := #[
  -- (1) The registrars shall certify a voter's name signed on a nomination paper or petition unless:
  ⟨.duty, "The registrars", .yes, (.fact "unless"), "certify a voter's name signed on a nomination paper or petition", [], (.fact "certify a voter's name signed on a nomination paper or petition"), .review, 308415⟩,
  -- (a) The name is not that of a registered voter at that address or the address is illegible (N).
  ⟨.statement, "", .yes, .no, "(a) The name is not that of a registered voter at that address or the address is illegible (N).", [], (.fact "(a) The name is not that of a registered voter at that address or the address is illegible (N)."), .nonoperative, 308416⟩,
  -- (b) The name is not signed substantially as registered-the registrars cannot identify the signature as that of a voter because of form of signature (S).
  ⟨.ban, "The name is not signed substantially as registered-the registrars", .yes, .no, "identify the signature as that of a voter because of form of signature (S)", [], (.fact "identify the signature as that of a voter because of form of signature (S)"), .review, 308417⟩,
  -- (c) The name is illegible (S). (d) The voter is enrolled in the wrong party (for primary nomination papers or recount petitions) (D or R).
  ⟨.statement, "", .yes, .no, "(c) The name is illegible (S). (d) The voter is enrolled in the wrong party (for primary nomination papers or recount petitions) (D or R).", [], (.fact "(c) The name is illegible (S). (d) The voter is enrolled in the wrong party (for primary nomination papers or recount petitions) (D or R)."), .nonoperative, 308418⟩,
  -- For primarynominationpapers, the voter must be either enrolled in the proper party or unenrolled (independent) at the time of certification.
  ⟨.duty, "For primarynominationpapers, the voter", .yes, .no, "be either enrolled in the proper party or unenrolled (independent) at the time of certification", [], (.fact "be either enrolled in the proper party or unenrolled (independent) at the time of certification"), .review, 308419⟩,
  -- For primary recount petitions, the voter must be enrolled in the proper partyas ofthe last day to register before the primary (use E if the voter, although not enrolled in the other party, does not meet this requirement).
  ⟨.duty, "For primary recount petitions, the voter", (.fact "if the voter, although not enrolled in the other party, does not meet this requirement)"), .no, "be enrolled in the proper partyas ofthe last day to register before the primary (use E", [], (.fact "be enrolled in the proper partyas ofthe last day to register before the primary (use E"), .review, 308420⟩,
  -- (e) The voter is registered in the wrong voting district or a different city or town (W);
  ⟨.statement, "", .yes, .no, "(e) The voter is registered in the wrong voting district or a different city or town (W);", [], (.fact "(e) The voter is registered in the wrong voting district or a different city or town (W);"), .nonoperative, 308421⟩,
  -- or (f) The voter's name was already certified on the same candidate's nomination paper, or the same petition (including the earlier stage of a state initiative petition) (T).
  ⟨.statement, "", .yes, .no, "or (f) The voter's name was already certified on the same candidate's nomination paper, or the same petition (including the earlier stage of a state initiative petition) (T).", [], (.fact "or (f) The voter's name was already certified on the same candidate's nomination paper, or the same petition (including the earlier stage of a state initiative petition) (T)."), .nonoperative, 308422⟩,
  -- (g) the name is that of an inactive voter whose address is different than the address where he or she is listed as inactive.
  ⟨.statement, "", .yes, .no, "(g) the name is that of an inactive voter whose address is different than the address where he or she is listed as inactive.", [], (.fact "(g) the name is that of an inactive voter whose address is different than the address where he or she is listed as inactive."), .nonoperative, 308423⟩,
  -- (2) Registrars must certify a name even if:
  ⟨.duty, "Registrars", (.fact "if"), .no, "certify a name even", [], (.fact "certify a name even"), .review, 308424⟩,
  -- (a) the voter's ward or precinct number has not been provided, or
  ⟨.statement, "", .yes, .no, "(a) the voter's ward or precinct number has not been provided, or", [], (.fact "(a) the voter's ward or precinct number has not been provided, or"), .nonoperative, 308425⟩,
  -- (b) it is alleged that a voter's signature was forged or obtained by fraud.
  ⟨.statement, "", .yes, .no, "(b) it is alleged that a voter's signature was forged or obtained by fraud.", [], (.fact "(b) it is alleged that a voter's signature was forged or obtained by fraud."), .nonoperative, 308426⟩,
  -- (In cases of alleged forgery or fraud, an objection may be filed, and a hearing willbe held before the State Ballot Law Commissionforstatenominationsand petitions, and before the local registrars forlocalnominations and petitions.
  ⟨.permission, "(In cases of alleged forgery or fraud, an objection", .yes, .no, "be filed, and a hearing willbe held before the State Ballot Law Commissionforstatenominationsand petitions, and before the local registrars forlocalnominations and petitions", [], (.fact "be filed, and a hearing willbe held before the State Ballot Law Commissionforstatenominationsand petitions, and before the local registrars forlocalnominations and petitions"), .review, 308427⟩,
  -- The registrars may also bring alleged forgery or fraud to the attention of the State Secretary, for referral to an appropriate law enforcement agency.)
  ⟨.permission, "The registrars", .yes, .no, "also bring alleged forgery or fraud to the attention of the State Secretary, for referral to an appropriate law enforcement agency.)", [], (.fact "also bring alleged forgery or fraud to the attention of the State Secretary, for referral to an appropriate law enforcement agency.)"), .review, 308428⟩,
  -- (3) In general, a name is "signed substantially as registered" if it can reasonably be determined to be that of a registered voter.
  ⟨.statement, "", .yes, .no, "(3) In general, a name is \"signed substantially as registered\" if it can reasonably be determined to be that of a registered voter.", [], (.fact "(3) In general, a name is \"signed substantially as registered\" if it can reasonably be determined to be that of a registered voter."), .nonoperative, 308429⟩,
  -- For example, registrars shall certify names in which:
  ⟨.duty, "For example, registrars", .yes, .no, "certify names in which", [], (.fact "certify names in which"), .review, 308430⟩,
  -- (a) A middle initial is inserted or omitted.
  ⟨.statement, "", .yes, .no, "(a) A middle initial is inserted or omitted.", [], (.fact "(a) A middle initial is inserted or omitted."), .nonoperative, 308431⟩,
  -- (b) A common or known nickname is used.
  ⟨.statement, "", .yes, .no, "(b) A common or known nickname is used.", [], (.fact "(b) A common or known nickname is used."), .nonoperative, 308432⟩,
  -- (c) Two initials are used with a surname.
  ⟨.statement, "", .yes, .no, "(c) Two initials are used with a surname.", [], (.fact "(c) Two initials are used with a surname."), .nonoperative, 308433⟩,
  -- (d) One initial is used with a surname, if no other registered voter with that initial lives at the indicated address.
  ⟨.statement, "", .yes, .no, "(d) One initial is used with a surname, if no other registered voter with that initial lives at the indicated address.", [], (.fact "(d) One initial is used with a surname, if no other registered voter with that initial lives at the indicated address."), .nonoperative, 308434⟩,
  -- (e) "Jr." or "Sr." is inserted or omitted.
  ⟨.statement, "", .yes, .no, "(e) \"Jr.\" or \"Sr.\" is inserted or omitted.", [], (.fact "(e) \"Jr.\" or \"Sr.\" is inserted or omitted."), .nonoperative, 308435⟩,
  -- (f) Ditto marks are used to indicate a correct address.
  ⟨.statement, "", .yes, .no, "(f) Ditto marks are used to indicate a correct address.", [], (.fact "(f) Ditto marks are used to indicate a correct address."), .nonoperative, 308436⟩,
  -- (g) The name is printed. (4) For example, a name is not "signed substantially as registered", and registrars shall not certify it, if:
  ⟨.ban, "The name is printed. (4) For example, a name is not \"signed substantially as registered\", and registrars", (.fact "if"), .no, "certify it", [], (.fact "certify it"), .review, 308437⟩,
  -- (a) The first name is different from the first name as registered, and no common or known nickname is used.
  ⟨.statement, "", .yes, .no, "(a) The first name is different from the first name as registered, and no common or known nickname is used.", [], (.fact "(a) The first name is different from the first name as registered, and no common or known nickname is used."), .nonoperative, 308438⟩
]
def art17487p1 : Array Rule := #[
  -- (b) The address is different, even if only the house number is different, or if a post office box number rather than a street address appears.
  ⟨.statement, "", .yes, .no, "(b) The address is different, even if only the house number is different, or if a post office box number rather than a street address appears.", [], (.fact "(b) The address is different, even if only the house number is different, or if a post office box number rather than a street address appears."), .nonoperative, 308439⟩,
  -- (c) The name is not that of a registered voter at the indicated address.
  ⟨.statement, "", .yes, .no, "(c) The name is not that of a registered voter at the indicated address.", [], (.fact "(c) The name is not that of a registered voter at the indicated address."), .nonoperative, 308440⟩,
  -- (5) The registrars shall sign certificates under M.G.L. c. 53, §§ 6 and 48 and 950 CMR 55.02(9) for candidates for state office who reside and are registered voters as of the time of certification in their city or town, as follows:
  ⟨.duty, "The registrars", .yes, .no, "sign certificates under M.G.L. c. 53, §§ 6 and 48 and 950 CMR 55.02(9) for candidates for state office who reside and are registered voters as of the time of certification in their city or town, as follows", [], (.fact "sign certificates under M.G.L. c. 53, §§ 6 and 48 and 950 CMR 55.02(9) for candidates for state office who reside and are registered voters as of the time of certification in their city or town, as follows"), .review, 308441⟩,
  -- (a) An independent or minor party candidate for state office shall receive a certificate of voter registration unless the candidate has been enrolled in a political party on the records of the registrars of the certifying city or town during the time prior to the last day for filing nomination papers and on or after the day by which a primary candidate is required by M.G.L. c. 53, § 48 to establish enrollment in a political party.
  ⟨.duty, "An independent or minor party candidate for state office", .yes, (.fact "unless the candidate has been enrolled in a political party on the records of the registrars of the certifying city or town during the time prior to the last day for filing nomination papers and on or after the day by which a primary candidate is required by M.G.L. c. 53, § 48 to establish enrollment in a political party"), "receive a certificate of voter registration", [], (.fact "receive a certificate of voter registration"), .review, 308442⟩,
  -- (b) A state primary candidate shall receive a certificate of party enrollment if, according to the records of the registrars of the certifying city or town: 1. the candidate has not been enrolled in a political party other than the one whose nomination the candidate seeks during the one year preceding the last day for filing nomination papers with the state secretary, and 2. either: a. the candidate has been enrolled in the political party whose nomination the candidate seeks throughout the 90 days before the last day for filing nomination papers with the state secretary;
  ⟨.duty, "A state primary candidate", (.fact "if, according to the records of the registrars of the certifying city or town: 1. the candidate has not been enrolled in a political party other than the one whose nomination the candidate seeks during the one year preceding the last day for filing nomination papers with the state secretary, and 2. either: a. the candidate has been enrolled in the political party whose nomination the candidate seeks throughout the 90 days before the last day for filing nomination papers with the state secretary"), .no, "receive a certificate of party enrollment", [], (.fact "receive a certificate of party enrollment"), .review, 308443⟩,
  -- or b. the candidate is a newly registered voter of the registrars' city or town.
  ⟨.statement, "", .yes, .no, "or b. the candidate is a newly registered voter of the registrars' city or town.", [], (.fact "or b. the candidate is a newly registered voter of the registrars' city or town."), .nonoperative, 308444⟩,
  -- For the purpose of issuing this certificate, a candidate who was not a registered voter of the city or town as of the 90th day before the last day for filing nomination papers with the state secretary, but who later registers and enrolls in the proper party in that city or town before the time of certification, is a newly registered voter.
  ⟨.purpose, "For the", .yes, .no, "issuing this certificate, a candidate who was not a registered voter of the city or town as of the 90th day before the last day for filing nomination papers with the state secretary, but who later registers and enrolls in the proper party in that city or town before the time of certification, is a newly registered voter", [], (.fact "issuing this certificate, a candidate who was not a registered voter of the city or town as of the 90th day before the last day for filing nomination papers with the state secretary, but who later registers and enrolls in the proper party in that city or town before the time of certification, is a newly registered voter"), .review, 308445⟩
]
def art17487 : Article := ⟨17487,"950 CMR 55.03",(art17487p0 ++ art17487p1)⟩

-- 950 CMR 55.04 https://www.mass.gov/regulations/950-CMR-5500-certification-of-nomination-papers-and-petitions
def art17488p0 : Array Rule := #[
  -- Registrars shall return certified nomination papers for state office and petitions for state ballot questions and statewideordistrict-widerecounts only to persons who present acceptable identification and who sign their names and addresses on the registrars' records.
  ⟨.duty, "Registrars", .yes, .no, "return certified nomination papers for state office and petitions for state ballot questions and statewideordistrict-widerecounts only to persons who present acceptable identification and who sign their names and addresses on the registrars' records", [], (.fact "return certified nomination papers for state office and petitions for state ballot questions and statewideordistrict-widerecounts only to persons who present acceptable identification and who sign their names and addresses on the registrars' records"), .review, 308446⟩,
  -- Acceptable identification includes:
  ⟨.inclusion, "Acceptable identification", .yes, .no, "Acceptable identification includes:", [], (.fact "Acceptable identification includes:"), .review, 308447⟩,
  -- (1) the receipt issued by the registrars at the time of submission under 950 CMR 55.02(1).
  ⟨.statement, "", .yes, .no, "(1) the receipt issued by the registrars at the time of submission under 950 CMR 55.02(1).", [], (.fact "(1) the receipt issued by the registrars at the time of submission under 950 CMR 55.02(1)."), .nonoperative, 308448⟩,
  -- (2) written authorization signed by, or onthe printed letterhead of, the candidate, or the organization sponsoring the petition.
  ⟨.statement, "", .yes, .no, "(2) written authorization signed by, or onthe printed letterhead of, the candidate, or the organization sponsoring the petition.", [], (.fact "(2) written authorization signed by, or onthe printed letterhead of, the candidate, or the organization sponsoring the petition."), .nonoperative, 308449⟩,
  -- (3) telephone authorization by the candidate's or organization's headquarters.
  ⟨.statement, "", .yes, .no, "(3) telephone authorization by the candidate's or organization's headquarters.", [], (.fact "(3) telephone authorization by the candidate's or organization's headquarters."), .nonoperative, 308450⟩,
  -- (4) personal recognition by the registrars.
  ⟨.statement, "", .yes, .no, "(4) personal recognition by the registrars.", [], (.fact "(4) personal recognition by the registrars."), .nonoperative, 308451⟩,
  -- REGULATORY AUTHORITY 950 CMR 55.00: M.G.L. c. 53, § 7.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 55.00: M.G.L. c. 53, § 7.", [], (.fact "REGULATORY AUTHORITY 950 CMR 55.00: M.G.L. c. 53, § 7."), .nonoperative, 308452⟩
]
def art17488 : Article := ⟨17488,"950 CMR 55.04",art17488p0⟩

-- 950 CMR 56.01 https://www.mass.gov/regulations/950-CMR-5600-administrative-proceedings-concerning-practices-of-local-election-officials
def art17489p0 : Array Rule := #[
  -- (1) Purpose. 950 CMR 56.00 provides procedures for the Secretary to decide whether a pattern of conduct or a standard, practice or procedure of a local official is contrary to the election laws, under M.G.L. c. 56, § 60 and further provides an administrative complaint procedure in accordance with the requirementsof Section 402 the Help America Vote Act of 2002.
  ⟨.statement, "", .yes, .no, "(1) Purpose. 950 CMR 56.00 provides procedures for the Secretary to decide whether a pattern of conduct or a standard, practice or procedure of a local official is contrary to the election laws, under M.G.L. c. 56, § 60 and further provides an administrative complaint procedure in accordance with the requirementsof Section 402 the Help America Vote Act of 2002.", [], (.fact "(1) Purpose. 950 CMR 56.00 provides procedures for the Secretary to decide whether a pattern of conduct or a standard, practice or procedure of a local official is contrary to the election laws, under M.G.L. c. 56, § 60 and further provides an administrative complaint procedure in accordance with the requirementsof Section 402 the Help America Vote Act of 2002."), .nonoperative, 308453⟩,
  -- These provisions shall be construed to promote the fundamental right to vote and the uniform application of the election laws throughout the Commonwealth.
  ⟨.construction, "These provisions", .yes, .no, "shall be construed to promote the fundamental right to vote and the uniform application of the election laws throughout the Commonwealth", [], (.fact "shall be construed to promote the fundamental right to vote and the uniform application of the election laws throughout the Commonwealth"), .review, 308454⟩,
  -- (2) Definitions. As used in 950 CMR 56.00: Election Laws (as used in 950 CMR 56.00) and General or Special Law concerning administration of elections" (as used in M.G.L. c. 56, § 60) include any provision of M.G.L. chs.
  ⟨.inclusion, "Definitions. As used in 950 CMR 56.00: Election Laws (as used in 950 CMR 56.00) and General or Special Law concerning administration of elections\" (as used in M.G.L. c. 56, § 60)", .yes, .no, "any provision of M.G.L. chs", [], (.fact "any provision of M.G.L. chs"), .review, 308455⟩,
  -- 50 through 54, or of any other general or special law, including the provisions of the Help America Vote Act of 2002, 42 USC 15301, constitutional provision, or home rule charter concerning administration of elections, or of any regulation adopted under authority of any of the preceding provisions, or of any judicial or administrative decision interpreting any of the preceding provisions.
  ⟨.statement, "", .yes, .no, "50 through 54, or of any other general or special law, including the provisions of the Help America Vote Act of 2002, 42 USC 15301, constitutional provision, or home rule charter concerning administration of elections, or of any regulation adopted under authority of any of the preceding provisions, or of any judicial or administrative decision interpreting any of the preceding provisions.", [], (.fact "50 through 54, or of any other general or special law, including the provisions of the Help America Vote Act of 2002, 42 USC 15301, constitutional provision, or home rule charter concerning administration of elections, or of any regulation adopted under authority of any of the preceding provisions, or of any judicial or administrative decision interpreting any of the preceding provisions."), .nonoperative, 308456⟩,
  -- HAVA means the relevant provisions of the Help America Vote Act of 2002, 42 USC 15301, et seq.
  ⟨.definition, "HAVA", .yes, .no, "the relevant provisions of the Help America Vote Act of 2002, 42 USC 15301, et seq", [], (.fact "the relevant provisions of the Help America Vote Act of 2002, 42 USC 15301, et seq"), .draft, 308457⟩,
  -- Local Official includes one or more of a city or town clerk, election commission, board of registrars ofvoters, or anyother municipalor district officer upon whom a duty is imposed by the election laws.
  ⟨.inclusion, "Local Official", (.fact "upon whom a duty is imposed by the election laws"), .no, "one or more of a city or town clerk, election commission, board of registrars ofvoters, or anyother municipalor district officer", [], (.fact "one or more of a city or town clerk, election commission, board of registrars ofvoters, or anyother municipalor district officer"), .review, 308458⟩,
  -- Secretary means the state secretary, or the state secretary's chief legal counsel or another attorney designated to act on the state secretary's behalf.
  ⟨.definition, "Secretary", .yes, .no, "the state secretary, or the state secretary's chief legal counsel or another attorney designated to act on the state secretary's behalf", [], (.fact "the state secretary, or the state secretary's chief legal counsel or another attorney designated to act on the state secretary's behalf"), .review, 308459⟩,
  -- Urgent Circumstances shallbe determined by the Secretary and include, but are not limited to, the time period on or near the day of a primary, caucus, or election, or of a deadline for voter registration or for filing or submitting any relevant document under the election laws.
  ⟨.inclusion, "Urgent Circumstances shallbe determined by the Secretary and", .yes, .no, "but are not limited to, the time period on or near the day of a primary, caucus, or election, or of a deadline for voter registration or for filing or submitting any relevant document under the election laws", [], (.fact "but are not limited to, the time period on or near the day of a primary, caucus, or election, or of a deadline for voter registration or for filing or submitting any relevant document under the election laws"), .review, 308460⟩,
  -- (3) Amendment. 950 CMR 56.00 may be amended at any time in the manner provided by law.
  ⟨.permission, "Amendment. 950 CMR 56.00", .yes, .no, "be amended at any time in the manner provided by law", [], (.fact "be amended at any time in the manner provided by law"), .review, 308461⟩,
  -- Any interested person may petition the Secretary requesting the adoption, amendment, or repeal of any regulation, under M.G.L. c. 30A, § 4.
  ⟨.permission, "Any interested person", .yes, .no, "petition the Secretary requesting the adoption, amendment, or repeal of any regulation, under M.G.L. c. 30A, § 4", [], (.fact "petition the Secretary requesting the adoption, amendment, or repeal of any regulation, under M.G.L. c. 30A, § 4"), .review, 308462⟩,
  -- This petition shall be considered by the Secretary within 30 days after filing.
  ⟨.construction, "This petition", .yes, .no, "be considered by the Secretary within 30 days after filing", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "be considered by the Secretary within 30 days after filing"), .review, 308463⟩
]
def art17489 : Article := ⟨17489,"950 CMR 56.01",art17489p0⟩

-- 950 CMR 56.02 https://www.mass.gov/regulations/950-CMR-5600-administrative-proceedings-concerning-practices-of-local-election-officials
def art17490p0 : Array Rule := #[
  -- Any person may complain to the Secretary that a pattern of conduct, or a standard, practice or procedure, of a local election official is contrary to the election laws.
  ⟨.permission, "Any person", .yes, .no, "complain to the Secretary that a pattern of conduct, or a standard, practice or procedure, of a local election official is contrary to the election laws", [], (.fact "complain to the Secretary that a pattern of conduct, or a standard, practice or procedure, of a local election official is contrary to the election laws"), .review, 308464⟩,
  -- Additionally, a person may complain to the Secretary, in accordance with the provisions of Section 402 of HAVA, that Title III has been violated, is being violated or is about to be violated.
  ⟨.permission, "Additionally, a person", .yes, .no, "complain to the Secretary, in accordance with the provisions of Section 402 of HAVA, that Title III has been violated, is being violated or is about to be violated", [], (.fact "complain to the Secretary, in accordance with the provisions of Section 402 of HAVA, that Title III has been violated, is being violated or is about to be violated"), .review, 308465⟩,
  -- (1) Complaints need not use the language or refer to the relevant provision of the election laws, nor M.G.L. c. 56, § 60, nor 950 CMR 56.00.
  ⟨.statement, "", .yes, .no, "(1) Complaints need not use the language or refer to the relevant provision of the election laws, nor M.G.L. c. 56, § 60, nor 950 CMR 56.00.", [], (.fact "(1) Complaints need not use the language or refer to the relevant provision of the election laws, nor M.G.L. c. 56, § 60, nor 950 CMR 56.00."), .nonoperative, 308466⟩,
  -- The complaint shall be in writing, except in urgent circumstances.
  ⟨.duty, "The complaint", .yes, (.fact "except in urgent circumstances"), "be in writing", [], (.fact "be in writing"), .review, 308467⟩,
  -- The Secretary’s office may initiate a complaint.
  ⟨.permission, "The Secretary’s office", .yes, .no, "initiate a complaint", [], (.fact "initiate a complaint"), .draft, 308468⟩,
  -- (2) Complaints filed in accordance with Section 402 of HAVA, must be in writing and notarized.
  ⟨.duty, "Complaints filed in accordance with Section 402 of HAVA", .yes, .no, "be in writing and notarized", [], (.fact "be in writing and notarized"), .review, 308469⟩,
  -- (3) Any complaints must be made to: Elections Division Office of the Secretary of the Commonwealth One Ashburton Place, Room 1705 Boston, MA 02108
  ⟨.duty, "Any complaints", .yes, .no, "be made to: Elections Division Office of the Secretary of the Commonwealth One Ashburton Place, Room 1705 Boston, MA 02108", [], (.fact "be made to: Elections Division Office of the Secretary of the Commonwealth One Ashburton Place, Room 1705 Boston, MA 02108"), .review, 308470⟩
]
def art17490 : Article := ⟨17490,"950 CMR 56.02",art17490p0⟩

-- 950 CMR 56.03 https://www.mass.gov/regulations/950-CMR-5600-administrative-proceedings-concerning-practices-of-local-election-officials
def art17491p0 : Array Rule := #[
  -- (1) The Secretary shall assign any complaint to an investigator, who shall be an employee of the Secretary’s Elections Division.
  ⟨.duty, "The Secretary", .yes, .no, "assign any complaint to an investigator, who shall be an employee of the Secretary’s Elections Division", [], (.fact "assign any complaint to an investigator, who shall be an employee of the Secretary’s Elections Division"), .review, 308471⟩,
  -- (2) The investigator shall investigate the complaint’s allegations under the supervision of the Secretary or his designee and with the assistance of other employees of the Secretary’s Elections Division.
  ⟨.duty, "The investigator", .yes, .no, "investigate the complaint’s allegations under the supervision of the Secretary or his designee and with the assistance of other employees of the Secretary’s Elections Division", [], (.fact "investigate the complaint’s allegations under the supervision of the Secretary or his designee and with the assistance of other employees of the Secretary’s Elections Division"), .review, 308472⟩,
  -- (3) The investigator shall consult with the local election official complained of, by informing the local election official of the substance of the complaint and requesting a response.
  ⟨.duty, "The investigator", .yes, .no, "consult with the local election official complained of, by informing the local election official of the substance of the complaint and requesting a response", [], (.fact "consult with the local election official complained of, by informing the local election official of the substance of the complaint and requesting a response"), .review, 308473⟩,
  -- (4) The investigator, after review by the Secretary or his designee, may decide that the complaint is without basis, is outside the Secretary’s jurisdiction, or fails to state a claim upon which relief can be granted, and shall so inform the local election official and the complainant in writing.
  ⟨.permission, "The investigator, after review by the Secretary or his designee", (.fact "upon which relief can be granted, and shall so inform the local election official and the complainant in writing"), .no, "decide that the complaint is without basis, is outside the Secretary’s jurisdiction, or fails to state a claim", [], (.fact "decide that the complaint is without basis, is outside the Secretary’s jurisdiction, or fails to state a claim"), .review, 308474⟩,
  -- (5) The investigator shall then prepare a report, including the results of this consultation, and shall present this report to the Secretary.
  ⟨.duty, "The investigator", .yes, .no, "then prepare a report, including the results of this consultation, and shall present this report to the Secretary", [], (.both (.fact "then prepare a report, including the results of this consultation,") (.fact "present this report to the Secretary")), .review, 308475⟩,
  -- (6) The report may recommend an informal resolution or the text of an order.
  ⟨.permission, "The report", .yes, .no, "recommend an informal resolution or the text of an order", [], (.fact "recommend an informal resolution or the text of an order"), .review, 308476⟩,
  -- Except in urgent circumstances, the report shall be in writing and shall be sent to the local official and to the complainant, who may file their written comments on it with the Secretary within ten days after the report was sent.
  ⟨.duty, "the report", .yes, (.fact "Except in urgent circumstances"), "be in writing and shall be sent to the local official and to the complainant, who may file their written comments on it with the Secretary within ten days after the report was sent", [⟨"within ten days",.le,10,1,"day"⟩], (.both (.fact "be in writing") (.fact "be sent to the local official and to the complainant, who may file their written comments on it with the Secretary within ten days after the report was sent")), .review, 308477⟩
]
def art17491 : Article := ⟨17491,"950 CMR 56.03",art17491p0⟩

-- 950 CMR 56.04 https://www.mass.gov/regulations/950-CMR-5600-administrative-proceedings-concerning-practices-of-local-election-officials
def art17492p0 : Array Rule := #[
  -- (1) After reviewing the report and any written comments, the Secretary may render a decision which may incorporate the report in whole or in part.
  ⟨.permission, "the Secretary", (.fact "After reviewing the report and any written comments"), .no, "render a decision which may incorporate the report in whole or in part", [], (.fact "render a decision which may incorporate the report in whole or in part"), .review, 308478⟩,
  -- The Secretary may hold an informal conference before rendering a decision.
  ⟨.permission, "The Secretary", .yes, .no, "hold an informal conference before rendering a decision", [], (.fact "hold an informal conference before rendering a decision"), .draft, 308479⟩,
  -- (2) Before a decision is rendered, hearings may be held.
  ⟨.permission, "hearings", (.fact "Before a decision is rendered"), .no, "be held", [], (.fact "be held"), .review, 308480⟩,
  -- The parties shall include the local official, the Secretary’s investigator, and any complainant who wishes to participate.
  ⟨.inclusion, "The parties", .yes, .no, "the local official, the Secretary’s investigator, and any complainant who wishes to participate", [], (.fact "the local official, the Secretary’s investigator, and any complainant who wishes to participate"), .review, 308481⟩,
  -- (a) After reviewing the report and any written comments, and before rendering a decision, the Secretary may initiate an adjudicatory proceeding by issuing an order to show cause to the local election official under 801 CMR 1.01(6)(d).
  ⟨.permission, "and before rendering a decision, the Secretary", (.fact "After reviewing the report and any written comments"), .no, "initiate an adjudicatory proceeding by issuing an order to show cause to the local election official under 801 CMR 1.01(6)(d)", [], (.fact "initiate an adjudicatory proceeding by issuing an order to show cause to the local election official under 801 CMR 1.01(6)(d)"), .review, 308482⟩,
  -- 1. The decision whether or not to hold an adjudicatory hearing shall be in the Secretary’s unreviewable discretion.
  ⟨.duty, "1. The decision whether or not to hold an adjudicatory hearing", .yes, .no, "be in the Secretary’s unreviewable discretion", [], (.fact "be in the Secretary’s unreviewable discretion"), .review, 308483⟩,
  -- 2. An adjudicatory hearing shall be before the Secretary and shall be governed by 801 CMR 1.01, except as the Secretary may modify these rules because of time restraints.
  ⟨.duty, "2. An adjudicatory hearing", .yes, (.fact "except as the Secretary may modify these rules because of time restraints"), "be before the Secretary and shall be governed by 801 CMR 1.01", [], (.both (.fact "be before the Secretary") (.fact "be governed by 801 CMR 1.01")), .review, 308484⟩,
  -- (b) For complaints filed in accordance with Section 402 of HAVA, the complainant may request a hearing on the record.
  ⟨.permission, "For complaints filed in accordance with Section 402 of HAVA, the complainant", .yes, .no, "request a hearing on the record", [], (.fact "request a hearing on the record"), .review, 308485⟩,
  -- 1. Decisions on complaints filed in accordance with Section 402 of HAVA shall be made within 90 days from the date the complaint is filed, unless the complainant consents to a longer period for making such decision.
  ⟨.duty, "1. Decisions on complaints filed in accordance with Section 402 of HAVA", .yes, (.fact "unless the complainant consents to a longer period for making such decision"), "be made within 90 days from the date the complaint is filed", [⟨"within 90 days",.le,90,1,"day"⟩], (.both (.fact "be made") (.quantity "elapsed | within 90 days from the date the complaint is filed" ⟨"within 90 days",.le,90,1,"day"⟩)), .review, 308486⟩,
  -- 2. If a decision is not made within 90 days as set forth above, the matter shall be referred to the Massachusetts Office on Dispute Resolution for further proceedings.
  ⟨.duty, "2. the matter", (.fact "If a decision is not made within 90 days as set forth above"), .no, "be referred to the Massachusetts Office on Dispute Resolution for further proceedings", [⟨"within 90 days",.le,90,1,"day"⟩], (.fact "be referred to the Massachusetts Office on Dispute Resolution for further proceedings"), .review, 308487⟩,
  -- (c) After any hearing, the Secretary shall render a decision.
  ⟨.duty, "the Secretary", (.fact "After any hearing"), .no, "render a decision", [], (.fact "render a decision"), .review, 308488⟩,
  -- (3) The Secretary's decision shall be in writing, shall state the reasons for the decision, and may include an order to the local official to comply with the relevant provisions of the election laws.
  ⟨.duty, "The Secretary's decision", .yes, .no, "be in writing, shall state the reasons for the decision, and may include an order to the local official to comply with the relevant provisions of the election laws", [], (.fact "be in writing, shall state the reasons for the decision, and may include an order to the local official to comply with the relevant provisions of the election laws"), .review, 308489⟩,
  -- It shall be mailed to the local official and to the complainant.
  ⟨.duty, "It", .yes, .no, "be mailed to the local official and to the complainant", [], (.fact "be mailed to the local official and to the complainant"), .review, 308490⟩,
  -- In urgent circumstances, it shall also be delivered by hand to the local official or communicated by telephone to the local official.
  ⟨.duty, "In urgent circumstances, it", .yes, .no, "also be delivered by hand to the local official or communicated by telephone to the local official", [], (.fact "also be delivered by hand to the local official or communicated by telephone to the local official"), .review, 308491⟩,
  -- (4) Before issuing any order to comply with law, the Secretary shall notify the Attorney General or an assistant attorney general designated by the Attorney General for this purpose.
  ⟨.duty, "the Secretary", (.fact "Before issuing any order to comply with law"), .no, "notify the Attorney General or an assistant attorney general designated by the Attorney General for this purpose", [], (.fact "notify the Attorney General or an assistant attorney general designated by the Attorney General for this purpose"), .review, 308492⟩,
  -- (5) The Secretary's order may require that the local official sign an affidavit giving assurances that the local official will obey the order.
  ⟨.permission, "The Secretary's order", .yes, .no, "require that the local official sign an affidavit giving assurances that the local official will obey the order", [], (.fact "require that the local official sign an affidavit giving assurances that the local official will obey the order"), .draft, 308493⟩
]
def art17492 : Article := ⟨17492,"950 CMR 56.04",art17492p0⟩

-- 950 CMR 56.05 https://www.mass.gov/regulations/950-CMR-5600-administrative-proceedings-concerning-practices-of-local-election-officials
def art17493p0 : Array Rule := #[
  -- The Secretary may notify the Attorney General of any local official's failure to obey an order.
  ⟨.permission, "The Secretary", .yes, .no, "notify the Attorney General of any local official's failure to obey an order", [], (.fact "notify the Attorney General of any local official's failure to obey an order"), .draft, 308494⟩,
  -- The Attorney General may enforce the order by civil action.
  ⟨.permission, "The Attorney General", .yes, .no, "enforce the order by civil action", [], (.fact "enforce the order by civil action"), .draft, 308495⟩,
  -- REGULATORY AUTHORITY 950 CMR 56.00: M.G.L. c. 56, § 60.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 56.00: M.G.L. c. 56, § 60.", [], (.fact "REGULATORY AUTHORITY 950 CMR 56.00: M.G.L. c. 56, § 60."), .nonoperative, 308496⟩
]
def art17493 : Article := ⟨17493,"950 CMR 56.05",art17493p0⟩

-- 950 CMR 57.01 https://www.mass.gov/regulations/950-CMR-5700-voter-registration
def art17494p0 : Array Rule := #[
  -- 950 CMR 57.00 implements the federal National Voter Registration Act, (NVRA) 52 U.S.C. §§ 20501 et seq., and M.G.L. c. 51, which includes Automatic Voter Registration (AVR) as set forth in M.G.L. c. 51, § 42G½.
  ⟨.inclusion, "950 CMR 57.00 implements the federal National Voter Registration Act, (NVRA) 52 U.S.C. §§ 20501 et seq., and M.G.L. c. 51", (.fact "which"), .no, "Automatic Voter Registration (AVR) as set forth in M.G.L. c. 51, § 42G½", [], (.fact "Automatic Voter Registration (AVR) as set forth in M.G.L. c. 51, § 42G½"), .review, 308497⟩,
  -- It applies to voter registration for all federal, state, and municipal elections.
  ⟨.scope, "It", .yes, .no, "voter registration for all federal, state, and municipal elections", [], (.fact "voter registration for all federal, state, and municipal elections"), .review, 308498⟩,
  -- The purposes of these statutes and of 950 CMR 57.00 is to increase the number of eligible citizens who register to vote;
  ⟨.statement, "", .yes, .no, "The purposes of these statutes and of 950 CMR 57.00 is to increase the number of eligible citizens who register to vote;", [], (.fact "The purposes of these statutes and of 950 CMR 57.00 is to increase the number of eligible citizens who register to vote;"), .nonoperative, 308499⟩,
  -- to protect the integrity of the electoral process;
  ⟨.statement, "", .yes, .no, "to protect the integrity of the electoral process;", [], (.fact "to protect the integrity of the electoral process;"), .nonoperative, 308500⟩,
  -- and to ensure that accurate and current voter registration lists are maintained.
  ⟨.statement, "", .yes, .no, "and to ensure that accurate and current voter registration lists are maintained.", [], (.fact "and to ensure that accurate and current voter registration lists are maintained."), .nonoperative, 308501⟩
]
def art17494 : Article := ⟨17494,"950 CMR 57.01",art17494p0⟩

-- 950 CMR 57.02 https://www.mass.gov/regulations/950-CMR-5700-voter-registration
def art17495p0 : Array Rule := #[
  -- (1) Definitions. Terms used in 950 CMR 57.00 shall have the meanings provided in M.G.L. c. 50, § 1.
  ⟨.duty, "Definitions. Terms used in 950 CMR 57.00", .yes, .no, "have the meanings provided in M.G.L. c. 50, § 1", [], (.fact "have the meanings provided in M.G.L. c. 50, § 1"), .review, 308502⟩,
  -- In addition: Acknowledgment Notice means a written notice required by M.G.L. c. 51, § 42H, sent by a registrar to a registrant notifying the registrant of the disposition of the affidavit of voter registration.
  ⟨.definition, "In addition: Acknowledgment Notice", .yes, .no, "a written notice required by M.G.L. c. 51, § 42H, sent by a registrar to a registrant notifying the registrant of the disposition of the affidavit of voter registration", [], (.fact "a written notice required by M.G.L. c. 51, § 42H, sent by a registrar to a registrant notifying the registrant of the disposition of the affidavit of voter registration"), .review, 308503⟩,
  -- Active Voter means a voter whose name and address are in the current annual register of voters.
  ⟨.definition, "Active Voter", .yes, .no, "a voter whose name and address are in the current annual register of voters", [], (.fact "a voter whose name and address are in the current annual register of voters"), .review, 308504⟩,
  -- Agency Form means an affidavit of voter registration that is completed at a registration agency.
  ⟨.definition, "Agency Form", .yes, .no, "an affidavit of voter registration that is completed at a registration agency", [], (.fact "an affidavit of voter registration that is completed at a registration agency"), .draft, 308505⟩,
  -- Such form is designed to provide the applicant with a copy thereof at the time of registration at a registration agency.
  ⟨.purpose, "Such form is", .yes, .no, "provide the applicant with a copy thereof at the time of registration at a registration agency", [], (.fact "provide the applicant with a copy thereof at the time of registration at a registration agency"), .review, 308506⟩,
  -- Applicant means an individual, either a registrant or pre-registrant, who has completed an affidavit of voter registration or who has not opted out of Automatic Voter Registration.
  ⟨.definition, "Applicant", .yes, .no, "an individual, either a registrant or pre-registrant, who has completed an affidavit of voter registration or who has not opted out of Automatic Voter Registration", [], (.fact "an individual, either a registrant or pre-registrant, who has completed an affidavit of voter registration or who has not opted out of Automatic Voter Registration"), .review, 308507⟩,
  -- Automatic Voter Registration (AVR) means a process by which necessary information of an applicant who does not opt out at an Automatic Voter Registration Agency is transmitted by the AVR Agency for the purpose of voter registration.
  ⟨.definition, "Automatic Voter Registration (AVR)", .yes, .no, "a process by which necessary information of an applicant who does not opt out at an Automatic Voter Registration Agency is transmitted by the AVR Agency for the purpose of voter registration", [], (.fact "a process by which necessary information of an applicant who does not opt out at an Automatic Voter Registration Agency is transmitted by the AVR Agency for the purpose of voter registration"), .draft, 308508⟩,
  -- Automatic Voter Registration Agency (AVR Agency) means an agency designated by the Secretary to provide automatic voter registration services to eligible citizens.
  ⟨.definition, "Automatic Voter Registration Agency (AVR Agency)", .yes, .no, "an agency designated by the Secretary to provide automatic voter registration services to eligible citizens", [], (.fact "an agency designated by the Secretary to provide automatic voter registration services to eligible citizens"), .draft, 308509⟩,
  -- These agencies must collect reliable citizenship information during the agency's course of business.
  ⟨.duty, "These agencies", .yes, .no, "collect reliable citizenship information during the agency's course of business", [], (.fact "collect reliable citizenship information during the agency's course of business"), .draft, 308510⟩,
  -- AVR Agencies are limited to Commonwealth Health Insurance Connector Authority, the Office of Medicaid in the Executive Office of Health and Human Services and the Registry of Motor Vehicles.
  ⟨.statement, "", .yes, .no, "AVR Agencies are limited to Commonwealth Health Insurance Connector Authority, the Office of Medicaid in the Executive Office of Health and Human Services and the Registry of Motor Vehicles.", [], (.fact "AVR Agencies are limited to Commonwealth Health Insurance Connector Authority, the Office of Medicaid in the Executive Office of Health and Human Services and the Registry of Motor Vehicles."), .nonoperative, 308511⟩,
  -- Confirmation Notice means a notice, required by M.G.L. c. 51, § 37, sent by forwardable mail to a voter who is believed to have changed their residence to another city or town, by the registrars, which is:
  ⟨.definition, "Confirmation Notice", .yes, .no, "a notice, required by M.G.L. c. 51, § 37, sent by forwardable mail to a voter who is believed to have changed their residence to another city or town, by the registrars, which is", [], (.fact "a notice, required by M.G.L. c. 51, § 37, sent by forwardable mail to a voter who is believed to have changed their residence to another city or town, by the registrars, which is"), .review, 308512⟩,
  -- (a) postage prepaid; (b) contains a postage prepaid and preaddressed return card;
  ⟨.statement, "", .yes, .no, "(a) postage prepaid; (b) contains a postage prepaid and preaddressed return card;", [], (.fact "(a) postage prepaid; (b) contains a postage prepaid and preaddressed return card;"), .nonoperative, 308513⟩,
  -- (c) instructs the voter to return the card if they did not change their residence from the city or town;
  ⟨.statement, "", .yes, .no, "(c) instructs the voter to return the card if they did not change their residence from the city or town;", [], (.fact "(c) instructs the voter to return the card if they did not change their residence from the city or town;"), .nonoperative, 308514⟩,
  -- and (d) contains additional information about remaining eligible to vote.
  ⟨.statement, "", .yes, .no, "and (d) contains additional information about remaining eligible to vote.", [], (.fact "and (d) contains additional information about remaining eligible to vote."), .nonoperative, 308515⟩,
  -- Inactive Voter means a voter whose name and address have not been entered in the annual register of voters but is maintained on an inactive voters list.
  ⟨.definition, "Inactive Voter", .yes, .no, "a voter whose name and address have not been entered in the annual register of voters but is maintained on an inactive voters list", [], (.fact "a voter whose name and address have not been entered in the annual register of voters but is maintained on an inactive voters list"), .review, 308516⟩,
  -- (Mass. Register #1414 4/3/20) Mail-in Agency Form means an affidavit of voter registration that may be completed outside of a voter registration agency, contains the voter registration agency's code and is considered to have originated at an agency.
  ⟨.definition, "(Mass. Register #1414 4/3/20) Mail-in Agency Form", .yes, .no, "an affidavit of voter registration that may be completed outside of a voter registration agency, contains the voter registration agency's code and is considered to have originated at an agency", [], (.fact "an affidavit of voter registration that may be completed outside of a voter registration agency, contains the voter registration agency's code and is considered to have originated at an agency"), .review, 308517⟩,
  -- Mail-in Form means an affidavit of voter registration that may be completed outside of a voter registration agency.
  ⟨.definition, "Mail-in Form", .yes, .no, "an affidavit of voter registration that may be completed outside of a voter registration agency", [], (.fact "an affidavit of voter registration that may be completed outside of a voter registration agency"), .review, 308518⟩,
  -- Mail-in Form includes mail-in agency forms and online mail-in forms.
  ⟨.inclusion, "Mail-in Form", .yes, .no, "mail-in agency forms and online mail-in forms", [], (.fact "mail-in agency forms and online mail-in forms"), .review, 308519⟩,
  -- Online Mail-in Form means an affidavit of voter registration that may be completed as a result of a voter registration transaction that could not be completed and submitted through the online application.
  ⟨.definition, "Online Mail-in Form", .yes, .no, "an affidavit of voter registration that may be completed as a result of a voter registration transaction that could not be completed and submitted through the online application", [], (.fact "an affidavit of voter registration that may be completed as a result of a voter registration transaction that could not be completed and submitted through the online application"), .review, 308520⟩,
  -- Pre-register means the registration process by which an applicant who has reached 16 years of age and who possesses all the qualifications to be registered as a voter, except that of age, may complete a voter registration application to be qualified to vote upon reaching 18 years old on or before the next election or conduct Automatic Voter Registration at an AVR Agency.
  ⟨.definition, "Pre-register", .yes, (.fact "except that of age, may complete a voter registration application to be qualified to vote upon reaching 18 years old on or before the next election or conduct Automatic Voter Registration at an AVR Agency"), "the registration process by which an applicant who has reached 16 years of age and who possesses all the qualifications to be registered as a voter", [], (.fact "the registration process by which an applicant who has reached 16 years of age and who possesses all the qualifications to be registered as a voter"), .review, 308521⟩,
  -- Pre-registrant means an applicant who is 16 years of age or older and has pre-registered to vote, but will not be eligible to vote until the election after which they turn 18 years of age.
  ⟨.definition, "Pre-registrant", .yes, .no, "an applicant who is 16 years of age or older and has pre-registered to vote, but will not be eligible to vote until the election after which they turn 18 years of age", [], (.fact "an applicant who is 16 years of age or older and has pre-registered to vote, but will not be eligible to vote until the election after which they turn 18 years of age"), .review, 308522⟩,
  -- Registrant means a person applying to register as a voter in Massachusetts or a registered voter who is submitting an application to make changes to their voter registration.
  ⟨.definition, "Registrant", .yes, .no, "a person applying to register as a voter in Massachusetts or a registered voter who is submitting an application to make changes to their voter registration", [], (.fact "a person applying to register as a voter in Massachusetts or a registered voter who is submitting an application to make changes to their voter registration"), .review, 308523⟩,
  -- Registration Agency means a location where eligible citizens may register or pre-register as voters including city or town clerk's offices, military recruitment offices, offices of the Registry, all state agencies that provide public assistance or assistance to people with disabilities, offices that provide state-funded programs primarily engaged in providing services to people with disabilities and any other office which the Secretary shall designate by regulation.
  ⟨.definition, "Registration Agency", (.fact "where eligible citizens may register or pre-register as voters including city or town clerk's offices, military recruitment offices, offices of the Registry, all state agencies that provide public assistance or assistance to people with disabilities, offices that provide state-funded programs primarily engaged in providing services to people with disabilities and any other office which the Secretary shall designate by regulation"), .no, "a location", [], (.fact "a location"), .review, 308524⟩,
  -- (a) Other offices designated as Registration Agencies shall include Armed Services Recruitment Centers;
  ⟨.inclusion, "Other offices designated as Registration Agencies", .yes, .no, "Armed Services Recruitment Centers", [], (.fact "Armed Services Recruitment Centers"), .review, 308525⟩
]
def art17495p1 : Array Rule := #[
  -- the Elections Division of the Office of the Secretary of the Commonwealth;
  ⟨.statement, "", .yes, .no, "the Elections Division of the Office of the Secretary of the Commonwealth;", [], (.fact "the Elections Division of the Office of the Secretary of the Commonwealth;"), .nonoperative, 308526⟩,
  -- the Southeastern Division of the Office of the Secretary of the Commonwealth and the Western of the Office of the Secretary of the Commonwealth.
  ⟨.statement, "", .yes, .no, "the Southeastern Division of the Office of the Secretary of the Commonwealth and the Western of the Office of the Secretary of the Commonwealth.", [], (.fact "the Southeastern Division of the Office of the Secretary of the Commonwealth and the Western of the Office of the Secretary of the Commonwealth."), .nonoperative, 308527⟩,
  -- (b) State Agencies that Provide Public Assistance shall include those agencies that administer or provide services under the Supplemental Nutrition Assistance Program
  ⟨.inclusion, "State Agencies", (.fact "that Provide Public Assistance"), .no, "those agencies that administer or provide services under the Supplemental Nutrition Assistance Program", [], (.fact "those agencies that administer or provide services under the Supplemental Nutrition Assistance Program"), .review, 308528⟩,
  -- (SNAP), Medicaid, Women, Infants, & Children (WIC), Emergency Aid to Elderly, Disabled and Children (EAEDC), the Aid to Families with Dependent Children (AFDC) programs, and the Health Care Connector.
  ⟨.statement, "", .yes, .no, "(SNAP), Medicaid, Women, Infants, & Children (WIC), Emergency Aid to Elderly, Disabled and Children (EAEDC), the Aid to Families with Dependent Children (AFDC) programs, and the Health Care Connector.", [], (.fact "(SNAP), Medicaid, Women, Infants, & Children (WIC), Emergency Aid to Elderly, Disabled and Children (EAEDC), the Aid to Families with Dependent Children (AFDC) programs, and the Health Care Connector."), .nonoperative, 308529⟩,
  -- (c) State Agencies that Provide Assistance to People with Disabilities shall include: the Commission for the Blind;
  ⟨.inclusion, "State Agencies", (.fact "that Provide Assistance to People with Disabilities"), .no, "the Commission for the Blind", [], (.fact "the Commission for the Blind"), .review, 308530⟩,
  -- the Commission for the Deaf and Hard of Hearing;
  ⟨.statement, "", .yes, .no, "the Commission for the Deaf and Hard of Hearing;", [], (.fact "the Commission for the Deaf and Hard of Hearing;"), .nonoperative, 308531⟩,
  -- the Massachusetts Rehabilitation Commission;
  ⟨.statement, "", .yes, .no, "the Massachusetts Rehabilitation Commission;", [], (.fact "the Massachusetts Rehabilitation Commission;"), .nonoperative, 308532⟩,
  -- the Department of Mental Health; the Department of Developmental Services;
  ⟨.statement, "", .yes, .no, "the Department of Mental Health; the Department of Developmental Services;", [], (.fact "the Department of Mental Health; the Department of Developmental Services;"), .nonoperative, 308533⟩,
  -- and offices that primarily provide disability services at public institutions of higher education.
  ⟨.statement, "", .yes, .no, "and offices that primarily provide disability services at public institutions of higher education.", [], (.fact "and offices that primarily provide disability services at public institutions of higher education."), .nonoperative, 308534⟩,
  -- Registry means the Massachusetts Registry of Motor Vehicles.
  ⟨.definition, "Registry", .yes, .no, "the Massachusetts Registry of Motor Vehicles", [], (.fact "the Massachusetts Registry of Motor Vehicles"), .draft, 308535⟩,
  -- Secretary means the Secretary of the Commonwealth of Massachusetts.
  ⟨.definition, "Secretary", .yes, .no, "the Secretary of the Commonwealth of Massachusetts", [], (.fact "the Secretary of the Commonwealth of Massachusetts"), .draft, 308536⟩
]
def art17495 : Article := ⟨17495,"950 CMR 57.02",(art17495p0 ++ art17495p1)⟩

-- 950 CMR 57.03 https://www.mass.gov/regulations/950-CMR-5700-voter-registration
def art17496p0 : Array Rule := #[
  -- (1) Designation of Coordinators. Each city or town clerk shall designate a person as the local NVRA implementation coordinator who shall be a person in the clerk's office responsible for voter registration.
  ⟨.duty, "Designation of Coordinators. Each city or town clerk", .yes, .no, "designate a person as the local NVRA implementation coordinator who shall be a person in the clerk's office responsible for voter registration", [], (.fact "designate a person as the local NVRA implementation coordinator who shall be a person in the clerk's office responsible for voter registration"), .review, 308537⟩,
  -- Each city or town clerk shall provide the Secretary with the name, address, telephone number and e-mail address of the person so designated.
  ⟨.duty, "Each city or town clerk", .yes, .no, "provide the Secretary with the name, address, telephone number and e-mail address of the person so designated", [], (.fact "provide the Secretary with the name, address, telephone number and e-mail address of the person so designated"), .review, 308538⟩,
  -- The city or town clerk may designate themself for this purpose.
  ⟨.permission, "The city or town clerk", .yes, .no, "designate themself for this purpose", [], (.fact "designate themself for this purpose"), .draft, 308539⟩,
  -- If the designated local NVRA implementation coordinator position becomes vacant, the city or town clerk shall designate a new NVRA coordinator within 15 business days.
  ⟨.duty, "the city or town clerk", (.fact "If the designated local NVRA implementation coordinator position becomes vacant"), .no, "designate a new NVRA coordinator within 15 business days", [⟨"within 15 business days",.le,15,1,"business day"⟩], (.both (.fact "designate a new NVRA coordinator") (.quantity "elapsed | within 15 business days" ⟨"within 15 business days",.le,15,1,"business day"⟩)), .review, 308540⟩,
  -- Each voter registration agency shall designate an NVRA coordinator who shall be a person in the agency who is responsible for voter registration.
  ⟨.duty, "Each voter registration agency", .yes, .no, "designate an NVRA coordinator who shall be a person in the agency who is responsible for voter registration", [], (.fact "designate an NVRA coordinator who shall be a person in the agency who is responsible for voter registration"), .review, 308541⟩,
  -- Each voter registration agency shall provide the Secretary with the name, address, telephone number and e-mail address of the person so designated.
  ⟨.duty, "Each voter registration agency", .yes, .no, "provide the Secretary with the name, address, telephone number and e-mail address of the person so designated", [], (.fact "provide the Secretary with the name, address, telephone number and e-mail address of the person so designated"), .review, 308542⟩,
  -- If the designated NVRA coordinator position becomes vacant, the voter registration agency shall designate a new NVRA coordinator in writing within 15 business days.
  ⟨.duty, "the voter registration agency", (.fact "If the designated NVRA coordinator position becomes vacant"), .no, "designate a new NVRA coordinator in writing within 15 business days", [⟨"within 15 business days",.le,15,1,"business day"⟩], (.both (.fact "designate a new NVRA coordinator in writing") (.quantity "elapsed | within 15 business days" ⟨"within 15 business days",.le,15,1,"business day"⟩)), .review, 308543⟩,
  -- (2) The local implementation and agency coordinators shall be responsible for maintaining sufficient supplies of voter registration materials and providing information relative to the implementation of the NVRA to any person in their Offices about their responsibilities under the NVRA.
  ⟨.duty, "The local implementation and agency coordinators", .yes, .no, "be responsible for maintaining sufficient supplies of voter registration materials and providing information relative to the implementation of the NVRA to any person in their Offices about their responsibilities under the NVRA", [], (.fact "be responsible for maintaining sufficient supplies of voter registration materials and providing information relative to the implementation of the NVRA to any person in their Offices about their responsibilities under the NVRA"), .review, 308544⟩
]
def art17496 : Article := ⟨17496,"950 CMR 57.03",art17496p0⟩

-- 950 CMR 57.04 https://www.mass.gov/regulations/950-CMR-5700-voter-registration
def art17497p0 : Array Rule := #[
  -- The provisions of 970 CMR 57.04 shall apply to Massachusetts Mail-in affidavits, the National Voter Registration Form prepared by the Election Assistance Commission and Mail-in agency forms.
  ⟨.construction, "The provisions of 970 CMR 57.04", .yes, .no, "apply to Massachusetts Mail-in affidavits, the National Voter Registration Form prepared by the Election Assistance Commission and Mail-in agency forms", [], (.fact "apply to Massachusetts Mail-in affidavits, the National Voter Registration Form prepared by the Election Assistance Commission and Mail-in agency forms"), .review, 308545⟩,
  -- (1) Availability of Mail-in Forms.
  ⟨.statement, "", .yes, .no, "(1) Availability of Mail-in Forms.", [], (.fact "(1) Availability of Mail-in Forms."), .nonoperative, 308546⟩,
  -- (a) The Secretary shall prepare blank mail-in affidavits of voter registration and shall supply such mail-in affidavits to all city and town clerks as the Secretary deems necessary.
  ⟨.duty, "The Secretary", .yes, .no, "prepare blank mail-in affidavits of voter registration and shall supply such mail-in affidavits to all city and town clerks as the Secretary deems necessary", [], (.both (.fact "prepare blank mail-in affidavits of voter registration") (.fact "supply such mail-in affidavits to all city and town clerks as the Secretary deems necessary")), .review, 308547⟩,
  -- Mail-in affidavits of voter registration shall be available in English and Spanish and such other languages as the Secretary deems necessary.
  ⟨.duty, "Mail-in affidavits of voter registration", .yes, .no, "be available in English and Spanish and such other languages as the Secretary deems necessary", [], (.fact "be available in English and Spanish and such other languages as the Secretary deems necessary"), .review, 308548⟩,
  -- (b) The Secretary shall, upon request, provide mail-in affidavits of voter registration in quantities he deems sufficient, to nongovernmental and private entities free of charge.
  ⟨.duty, "The Secretary", (.fact "upon request"), .no, "provide mail-in affidavits of voter registration in quantities he deems sufficient, to nongovernmental and private entities free of charge", [], (.fact "provide mail-in affidavits of voter registration in quantities he deems sufficient, to nongovernmental and private entities free of charge"), .review, 308549⟩,
  -- (c) Only mail-in affidavits of voter registration prepared by or with the approval of the Secretary pursuant to 950 CMR 57.04(1)(d) shall be used for any voter registration.
  ⟨.duty, "Only mail-in affidavits of voter registration prepared by or with the approval of the Secretary pursuant to 950 CMR 57.04(1)(d)", .yes, .no, "be used for any voter registration", [], (.fact "be used for any voter registration"), .review, 308550⟩,
  -- (d) The Secretary shall publish on the internet, in a manner accessible to the public, an affidavit of voter registration in a printable electronic document format.
  ⟨.duty, "The Secretary", .yes, .no, "publish on the internet, in a manner accessible to the public, an affidavit of voter registration in a printable electronic document format", [], (.fact "publish on the internet, in a manner accessible to the public, an affidavit of voter registration in a printable electronic document format"), .draft, 308551⟩,
  -- This document shall be a valid affidavit of voter registration under M.G.L. c. 51.
  ⟨.construction, "This document", .yes, .no, "be a valid affidavit of voter registration under M.G.L. c. 51", [], (.fact "be a valid affidavit of voter registration under M.G.L. c. 51"), .review, 308552⟩,
  -- The Secretary shall post the electronic document in every language provided for in M.G.L. c. 51, § 36.
  ⟨.duty, "The Secretary", .yes, .no, "post the electronic document in every language provided for in M.G.L. c. 51, § 36", [], (.fact "post the electronic document in every language provided for in M.G.L. c. 51, § 36"), .draft, 308553⟩,
  -- The electronic affidavit of voter registration shall give applicants the option to enter data directly into the form prior to printing out the affidavit or to print a blank form and manually enter information.
  ⟨.duty, "The electronic affidavit of voter registration", .yes, .no, "give applicants the option to enter data directly into the form prior to printing out the affidavit or to print a blank form and manually enter information", [], (.fact "give applicants the option to enter data directly into the form prior to printing out the affidavit or to print a blank form and manually enter information"), .review, 308554⟩,
  -- The applicant shall personally sign and mail, or deliver personally, or deliver by an authorized person the completed affidavit of voter registration form to the appropriate city elections department or town clerk's office.
  ⟨.duty, "The applicant", .yes, .no, "personally sign and mail, or deliver personally, or deliver by an authorized person the completed affidavit of voter registration form to the appropriate city elections department or town clerk's office", [], (.fact "personally sign and mail, or deliver personally, or deliver by an authorized person the completed affidavit of voter registration form to the appropriate city elections department or town clerk's office"), .review, 308555⟩,
  -- (e) National Voter Registration Forms as prescribed by the Election Assistance Commission shall be accepted for purposes of registering to vote in Massachusetts.
  ⟨.duty, "National Voter Registration Forms as prescribed by the Election Assistance Commission", .yes, .no, "be accepted for purposes of registering to vote in Massachusetts", [], (.fact "be accepted for purposes of registering to vote in Massachusetts"), .review, 308556⟩,
  -- A National Voter Registration Form shall be accepted on regular paper, provided, however, that the form itself is identical to that as prescribed by the Election Assistance Commission.
  ⟨.duty, "A National Voter Registration Form", (.fact "provided, however, that the form itself is identical to that as prescribed by the Election Assistance Commission"), .no, "be accepted on regular paper", [], (.fact "be accepted on regular paper"), .review, 308557⟩,
  -- No National Voter Registration form shall be accepted if it contains any additional verbiage or graphics other than those contained on the official form such as commercial logos, organizational or contact information.
  ⟨.ban, "National Voter Registration form", (.fact "if it contains any additional verbiage or graphics other than those contained on the official form such as commercial logos, organizational or contact information"), .no, "be accepted", [], (.fact "be accepted"), .review, 308558⟩,
  -- (2) Responsibilities of Applicant.
  ⟨.statement, "", .yes, .no, "(2) Responsibilities of Applicant.", [], (.fact "(2) Responsibilities of Applicant."), .nonoperative, 308559⟩,
  -- (a) The applicant shall complete all information on the mail-in affidavit of voter registration, and sign the affidavit.
  ⟨.duty, "The applicant", .yes, .no, "complete all information on the mail-in affidavit of voter registration, and sign the affidavit", [], (.fact "complete all information on the mail-in affidavit of voter registration, and sign the affidavit"), .review, 308560⟩,
  -- If the applicant is prevented by physical disability from completing or signing the mail-in affidavit, the applicant may authorize another person to complete and sign the affidavit on their behalf.
  ⟨.permission, "the applicant", (.fact "If the applicant is prevented by physical disability from completing or signing the mail-in affidavit"), .no, "authorize another person to complete and sign the affidavit on their behalf", [], (.fact "authorize another person to complete and sign the affidavit on their behalf"), .review, 308561⟩,
  -- The assisting person shall then sign the mail-in affidavit in the designated area.
  ⟨.duty, "The assisting person", .yes, .no, "then sign the mail-in affidavit in the designated area", [], (.fact "then sign the mail-in affidavit in the designated area"), .draft, 308562⟩,
  -- (b) The applicant may return the mail-in affidavit of voter registration to the registrars of the city or town where they reside: 1. by mail;
  ⟨.permission, "The applicant", (.fact "where they reside: 1. by mail"), .no, "return the mail-in affidavit of voter registration to the registrars of the city or town", [], (.fact "return the mail-in affidavit of voter registration to the registrars of the city or town"), .review, 308563⟩,
  -- 2. by personal delivery; or 3. by delivery to a third person who delivers the affidavit of voter registration to the registrars on behalf of the applicant.
  ⟨.statement, "", .yes, .no, "2. by personal delivery; or 3. by delivery to a third person who delivers the affidavit of voter registration to the registrars on behalf of the applicant.", [], (.fact "2. by personal delivery; or 3. by delivery to a third person who delivers the affidavit of voter registration to the registrars on behalf of the applicant."), .nonoperative, 308564⟩,
  -- (3) Responsibilities of Registrars.
  ⟨.statement, "", .yes, .no, "(3) Responsibilities of Registrars.", [], (.fact "(3) Responsibilities of Registrars."), .nonoperative, 308565⟩,
  -- (a) The registrars of voters must accept mail-in affidavits of voter registration from registration agencies, from individuals, and from organizations conducting voter registration.
  ⟨.duty, "The registrars of voters", .yes, .no, "accept mail-in affidavits of voter registration from registration agencies, from individuals, and from organizations conducting voter registration", [], (.fact "accept mail-in affidavits of voter registration from registration agencies, from individuals, and from organizations conducting voter registration"), .review, 308566⟩,
  -- (b) Upon receipt of a completed mail-in affidavit of voter registration, the registrars shall add the person's name, residential address, mailing address, if any, date of birth, party selection, if any, and effective date of registration to the annual register of voters, except as provided in 950 CMR 57.04(3)(c).
  ⟨.duty, "the registrars", (.both (.fact "Upon receipt of a completed mail-in affidavit of voter registration") (.fact "if any, date of birth, party selection, if any, and effective date of registration to the annual register of voters, except as provided in 950 CMR 57.04(3)(c)")), .no, "add the person's name, residential address, mailing address", [], (.fact "add the person's name, residential address, mailing address"), .review, 308567⟩,
  -- (c) If, after examination of an affidavit of registration, it appears to the registrars that the person has all the qualifications to be registered as a voter except that of age and the person has obtained 16 years of age, then they shall enter the person's name in the current annual register of voters with the designation "pre-registrant" or other term or code as specified by the Secretary.
  ⟨.duty, "after examination of an affidavit of registration, it appears to the registrars", (.both (.fact "If") (.fact "that the person has all the qualifications to be registered as a voter then they")), (.fact "except that of age and the person has obtained 16 years of age"), "enter the person's name in the current annual register of voters with the designation \"pre-registrant\" or other term or code as specified by the Secretary", [], (.fact "enter the person's name in the current annual register of voters with the designation \"pre-registrant\" or other term or code as specified by the Secretary"), .review, 308568⟩
]
def art17497p1 : Array Rule := #[
  -- The designation shall be removed when the person becomes eligible to vote in next preliminary, primary, special or general election or town meeting.
  ⟨.duty, "The designation", (.fact "when the person becomes eligible to vote in next preliminary, primary, special or general election or town meeting"), .no, "be removed", [], (.fact "be removed"), .review, 308569⟩,
  -- (d) If the mail-in affidavit of voter registration is incomplete, the registrars shall notify the registrant and provide an opportunity to remedy the defect.
  ⟨.duty, "the registrars", (.fact "If the mail-in affidavit of voter registration is incomplete"), .no, "notify the registrant and provide an opportunity to remedy the defect", [], (.both (.fact "notify the registrant") (.fact "provide an opportunity to remedy the defect")), .draft, 308570⟩,
  -- This notification must be oral or written, and the registrant may supply such information, in writing, or in person.
  ⟨.duty, "This notification", .yes, .no, "be oral or written, and the registrant may supply such information, in writing, or in person", [], (.fact "be oral or written, and the registrant may supply such information, in writing, or in person"), .review, 308571⟩,
  -- (e) If the mail-in affidavit of voter registration is not signed by the registrant or by a person assisting a registrant, the registrars shall return the mail-in affidavit of voter registration to the registrant with a written request that it be so signed and returned to the registrars.
  ⟨.duty, "the registrars", (.fact "If the mail-in affidavit of voter registration is not signed by the registrant or by a person assisting a registrant"), .no, "return the mail-in affidavit of voter registration to the registrant with a written request that it be so signed and returned to the registrars", [], (.fact "return the mail-in affidavit of voter registration to the registrant with a written request that it be so signed and returned to the registrars"), .review, 308572⟩,
  -- (f) If the Massachusetts mail-in affidavit of voter registration or National Voter Registration form is on an unauthorized form, the registrars shall notify the applicant that the form is unacceptable, and send the applicant an original mail-in affidavit.
  ⟨.duty, "the registrars", (.fact "If the Massachusetts mail-in affidavit of voter registration or National Voter Registration form is on an unauthorized form"), .no, "notify the applicant that the form is unacceptable, and send the applicant an original mail-in affidavit", [], (.both (.fact "notify the applicant that the form is unacceptable,") (.fact "send the applicant an original mail-in affidavit")), .review, 308573⟩,
  -- (g) If, within 20 days after notification by the registrars, the registrant fails to supply the missing information, other than political party or designation, or fails to return a completed original mail-in form, the mail-in affidavit of voter registration shall be rejected, and the registrant shall be notified in writing of the rejection.
  ⟨.duty, "within 20 days after notification by the registrars, the registrant fails to supply the missing information, or fails to return a completed original mail-in form, the mail-in affidavit of voter registration", (.fact "If"), (.fact "other than political party or designation"), "be rejected, and the registrant shall be notified in writing of the rejection", [⟨"within 20 days",.le,20,1,"day"⟩], (.fact "be rejected, and the registrant shall be notified in writing of the rejection"), .review, 308574⟩,
  -- (h) If the mail-in affidavit of voter registration for a pre-registrant is incomplete or not signed by the pre-registrant, the registrars shall reject the form and notify the pre-registrant in writing.
  ⟨.duty, "the registrars", (.fact "If the mail-in affidavit of voter registration for a pre-registrant is incomplete or not signed by the pre-registrant"), .no, "reject the form and notify the pre-registrant in writing", [], (.fact "reject the form and notify the pre-registrant in writing"), .review, 308575⟩,
  -- (i) If the applicant fails to supply a political party or designation, the applicant shall be registered as "unenrolled".
  ⟨.duty, "the applicant", (.fact "If the applicant fails to supply a political party or designation"), .no, "be registered as \"unenrolled\"", [], (.fact "be registered as \"unenrolled\""), .review, 308576⟩,
  -- (j) The registrars shall send an acknowledgment notice to each registrant upon final disposition of a mail-in affidavit of voter registration.
  ⟨.duty, "The registrars", (.fact "upon final disposition of a mail-in affidavit of voter registration"), .no, "send an acknowledgment notice to each registrant", [], (.fact "send an acknowledgment notice to each registrant"), .draft, 308577⟩,
  -- (k) The registrars shall send a notice of receipt to each pre-registrant upon final disposition of the mail-in affidavit of voter registration.
  ⟨.duty, "The registrars", (.fact "upon final disposition of the mail-in affidavit of voter registration"), .no, "send a notice of receipt to each pre-registrant", [], (.fact "send a notice of receipt to each pre-registrant"), .draft, 308578⟩,
  -- The registrars shall send an acknowledgment notice to each pre-registrant upon the pre-registrant becoming eligible to vote.
  ⟨.duty, "The registrars", (.fact "upon the pre-registrant becoming eligible to vote"), .no, "send an acknowledgment notice to each pre-registrant", [], (.fact "send an acknowledgment notice to each pre-registrant"), .draft, 308579⟩,
  -- (l) If the acknowledgment notice, other than a notice rejecting the affidavit of voter registration, is returned as undeliverable, the registrars shall designate the voter as inactive, send the registrant a confirmation notice, and remove the registrant from the voting list if they fail to respond to the confirmation notice and do not either: 1. vote in at least one of the next two biennial state elections following the mailing of such confirmation notice;
  ⟨.duty, "is returned as undeliverable, the registrars", (.both (.fact "If the acknowledgment notice") (.fact "if they fail to respond to the confirmation notice and do not either: 1. vote in at least one of the next two biennial state elections following the mailing of such confirmation notice")), (.fact "other than a notice rejecting the affidavit of voter registration"), "designate the voter as inactive, send the registrant a confirmation notice, and remove the registrant from the voting list", [], (.fact "designate the voter as inactive, send the registrant a confirmation notice, and remove the registrant from the voting list"), .review, 308580⟩,
  -- or 2. take any other action that restores the voter to "active" status including, but not limited to, signing a nomination paper or petition at the same address, or voting or attempting to vote at a municipal election, or town meeting.
  ⟨.statement, "", .yes, .no, "or 2. take any other action that restores the voter to \"active\" status including, but not limited to, signing a nomination paper or petition at the same address, or voting or attempting to vote at a municipal election, or town meeting.", [], (.fact "or 2. take any other action that restores the voter to \"active\" status including, but not limited to, signing a nomination paper or petition at the same address, or voting or attempting to vote at a municipal election, or town meeting."), .nonoperative, 308581⟩,
  -- (m) If the printed name on the mail-in affidavit of voter registration is not identical to the signed name, the voter shall be registered in accordance with the printed name.
  ⟨.duty, "the voter", (.fact "If the printed name on the mail-in affidavit of voter registration is not identical to the signed name"), .no, "be registered in accordance with the printed name", [], (.fact "be registered in accordance with the printed name"), .review, 308582⟩,
  -- (4) Effective Date for Mail-in Registration.
  ⟨.statement, "", .yes, .no, "(4) Effective Date for Mail-in Registration.", [], (.fact "(4) Effective Date for Mail-in Registration."), .nonoperative, 308583⟩,
  -- (a) A registrant is deemed to be a registered voter as of the date the completed mail-in affidavit of voter registration is postmarked or on the day that it is hand delivered to the registrars.
  ⟨.construction, "A registrant", .yes, .no, "to be a registered voter as of the date the completed mail-in affidavit of voter registration is postmarked or on the day that it is hand delivered to the registrars", [], (.fact "to be a registered voter as of the date the completed mail-in affidavit of voter registration is postmarked or on the day that it is hand delivered to the registrars"), .review, 308584⟩,
  -- A pre-registrant is deemed to be a registered voter as of the date they become eligible to vote.
  ⟨.construction, "A pre-registrant", .yes, .no, "to be a registered voter as of the date they become eligible to vote", [], (.fact "to be a registered voter as of the date they become eligible to vote"), .review, 308585⟩,
  -- (b) Mail-in affidavits of voter registration postmarked before midnight on the last day to register for an election shall be effective for such election.
  ⟨.construction, "Mail-in affidavits of voter registration postmarked before midnight on the last day to register for an election", .yes, .no, "be effective for such election", [], (.fact "be effective for such election"), .review, 308586⟩,
  -- (c) If a postmark is unclear or illegible, a mail-in affidavit of voter registration received by the registrars no later than five days after the final day to register shall be effective for that election.
  ⟨.construction, "a mail-in affidavit of voter registration received by the registrars no later than five days after the final day to register", (.fact "If a postmark is unclear or illegible"), .no, "be effective for that election", [⟨"no later than five days",.le,5,1,"day"⟩], (.fact "be effective for that election"), .review, 308587⟩,
  -- (d) If a mail-in affidavit of voter registration is postmarked after the deadline to register for an election, the registrant's name shall be added to the annual register for all subsequent elections and the registrars shall so notify the registrant in the acknowledgment notice.
  ⟨.duty, "the registrant's name", (.fact "If a mail-in affidavit of voter registration is postmarked after the deadline to register for an election"), .no, "be added to the annual register for all subsequent elections and the registrars shall so notify the registrant in the acknowledgment notice", [], (.fact "be added to the annual register for all subsequent elections and the registrars shall so notify the registrant in the acknowledgment notice"), .review, 308588⟩,
  -- (e) If a mail-in affidavit of voter registration is missing any information, other than a signature, when received by the registrars, or is on an otherwise unauthorized form, the registrant is deemed to be a registered voter as of the time the mail-in affidavit of voter registration is postmarked or hand delivered to the registrars, provided the registrant supplies the missing information, other than political party or designation, or returns an original mail-in affidavit, within 20 days after notification pursuant to 950 CMR 57.04(3)(f).
  ⟨.construction, "or is on an otherwise unauthorized form, the registrant", (.both (.fact "If a mail-in affidavit of voter registration is missing any information") (.fact "when received by the registrars")), (.either (.fact "other than a signature") (.fact "other than political party or designation, or returns an original mail-in affidavit, within 20 days after notification pursuant to 950 CMR 57.04(3)(f)")), "to be a registered voter as of the time the mail-in affidavit of voter registration is postmarked or hand delivered to the registrars, provided the registrant supplies the missing information", [⟨"within 20 days",.le,20,1,"day"⟩], (.fact "to be a registered voter as of the time the mail-in affidavit of voter registration is postmarked or hand delivered to the registrars, provided the registrant supplies the missing information"), .review, 308589⟩,
  -- (f) If a mail-in affidavit of voter registration is missing a signature, and that signature is supplied by the registrant within 20 days after notification by the registrars pursuant to 950 CMR 57.04(3)(f), the registrant is deemed to be a registered voter as of the date the new mail-in affidavit is postmarked or hand delivered to the registrars.
  ⟨.construction, "and", (.both (.fact "If a mail-in affidavit of voter registration is missing a signature") (.fact "that signature is supplied by the registrant within 20 days after notification by the registrars pursuant to 950 CMR 57.04(3)(f), the registrant")), .no, "to be a registered voter as of the date the new mail-in affidavit is postmarked or hand delivered to the registrars", [⟨"within 20 days",.le,20,1,"day"⟩], (.fact "to be a registered voter as of the date the new mail-in affidavit is postmarked or hand delivered to the registrars"), .review, 308590⟩
]
def art17497 : Article := ⟨17497,"950 CMR 57.04",(art17497p0 ++ art17497p1)⟩

-- 950 CMR 57.05 https://www.mass.gov/regulations/950-CMR-5700-voter-registration
def art17498p0 : Array Rule := #[
  -- 950 CMR 57.00 applies to city and town clerk's offices, military recruitment offices, those state agencies that provide public assistance or assistance to people with disabilities and offices that provide state funded programs primarily engaged in providing services to people with disabilities in accordance with the NVRA.
  ⟨.scope, "950 CMR 57.00", .yes, .no, "city and town clerk's offices, military recruitment offices, those state agencies that provide public assistance or assistance to people with disabilities and offices that provide state funded programs primarily engaged in providing services to people with disabilities in accordance with the NVRA", [], (.fact "city and town clerk's offices, military recruitment offices, those state agencies that provide public assistance or assistance to people with disabilities and offices that provide state funded programs primarily engaged in providing services to people with disabilities in accordance with the NVRA"), .review, 308591⟩,
  -- (1) Agency Assistance. (a) At each voter registration agency, a form shall be distributed, as prescribed in 52 U.S.C. 205065(a)(6)(B), with each application for service or assistance, and with each recertification, renewal, or change of address form relating to such service or assistance.
  ⟨.duty, "Agency Assistance. (a) At each voter registration agency, a form", .yes, .no, "be distributed, as prescribed in 52 U.S.C. 205065(a)(6)(B), with each application for service or assistance, and with each recertification, renewal, or change of address form relating to such service or assistance", [], (.fact "be distributed, as prescribed in 52 U.S.C. 205065(a)(6)(B), with each application for service or assistance, and with each recertification, renewal, or change of address form relating to such service or assistance"), .review, 308592⟩,
  -- This form shall be called a voter preference form or a declination form.
  ⟨.duty, "This form", .yes, .no, "be called a voter preference form or a declination form", [], (.fact "be called a voter preference form or a declination form"), .review, 308593⟩,
  -- (b) During an in person transaction, if the applicant declines to register to vote, the voter preference form shall be signed by the applicant, and retained by the registration agency.
  ⟨.duty, "the voter preference form", (.both (.fact "During an in person transaction") (.fact "if the applicant declines to register to vote")), .no, "be signed by the applicant, and retained by the registration agency", [], (.fact "be signed by the applicant, and retained by the registration agency"), .review, 308594⟩,
  -- (c) If the applicant chooses to register to vote, the voter preference form shall be signed by the applicant, and retained by the agency.
  ⟨.duty, "the voter preference form", (.fact "If the applicant chooses to register to vote"), .no, "be signed by the applicant, and retained by the agency", [], (.fact "be signed by the applicant, and retained by the agency"), .review, 308595⟩,
  -- The applicant shall then be provided with an affidavit of voter registration.
  ⟨.duty, "The applicant", .yes, .no, "then be provided with an affidavit of voter registration", [], (.fact "then be provided with an affidavit of voter registration"), .draft, 308596⟩,
  -- (d) If the applicant declines to sign the voter preference form during an in person transaction, they must be provided with a mail-in agency voter registration form.
  ⟨.duty, "they", (.fact "If the applicant declines to sign the voter preference form during an in person transaction"), .no, "be provided with a mail-in agency voter registration form", [], (.fact "be provided with a mail-in agency voter registration form"), .review, 308597⟩,
  -- (e) Each voter registration agency shall provide the applicant with the same level of assistance in filling out the voter registration form as is provided by the agency in completing its own form, unless the applicant refuses such assistance.
  ⟨.duty, "Each voter registration agency", .yes, (.fact "unless the applicant refuses such assistance"), "provide the applicant with the same level of assistance in filling out the voter registration form as is provided by the agency in completing its own form", [], (.fact "provide the applicant with the same level of assistance in filling out the voter registration form as is provided by the agency in completing its own form"), .draft, 308598⟩,
  -- (f) Each voter registration agency must accept the completed affidavit of voter registration for transmittal pursuant to 950 CMR 57.05(3).
  ⟨.duty, "Each voter registration agency", .yes, .no, "accept the completed affidavit of voter registration for transmittal pursuant to 950 CMR 57.05(3)", [], (.fact "accept the completed affidavit of voter registration for transmittal pursuant to 950 CMR 57.05(3)"), .review, 308599⟩,
  -- (g) When a voter registration agency distributes its application for service, recertification, renewal, or change of address form by mail, it shall include in such mailing a mail-in agency voter registration form, supplied by the Secretary.
  ⟨.inclusion, "recertification, renewal, or change of address form by mail, it", (.fact "When a voter registration agency distributes its application for service"), .no, "in such mailing a mail-in agency voter registration form, supplied by the Secretary", [], (.fact "in such mailing a mail-in agency voter registration form, supplied by the Secretary"), .review, 308600⟩,
  -- (2) Voter Registration Affidavit.
  ⟨.statement, "", .yes, .no, "(2) Voter Registration Affidavit.", [], (.fact "(2) Voter Registration Affidavit."), .nonoperative, 308601⟩,
  -- (a) The Secretary shall prepare blank forms for affidavits of voter registration and shall supply sufficient quantities of such forms to each voter registration agency listed in 950 CMR 57.02.
  ⟨.duty, "The Secretary", .yes, .no, "prepare blank forms for affidavits of voter registration and shall supply sufficient quantities of such forms to each voter registration agency listed in 950 CMR 57.02", [], (.both (.fact "prepare blank forms for affidavits of voter registration") (.fact "supply sufficient quantities of such forms to each voter registration agency listed in 950 CMR 57.02")), .review, 308602⟩,
  -- (b) The Secretary shall prepare voter registration preference forms and shall supply such forms in quantities requested to each voter registration agency.
  ⟨.duty, "The Secretary", .yes, .no, "prepare voter registration preference forms and shall supply such forms in quantities requested to each voter registration agency", [], (.both (.fact "prepare voter registration preference forms") (.fact "supply such forms in quantities requested to each voter registration agency")), .review, 308603⟩,
  -- Agencies should request forms through the NVRA coordinator and allow for at least ten business days to receive them.
  ⟨.procedure, "Agencies", .yes, .no, "request forms through the NVRA coordinator and allow for at least ten business days to receive them", [], (.fact "request forms through the NVRA coordinator and allow for at least ten business days to receive them"), .review, 308604⟩,
  -- (c) Each registration agency shall use only the affidavit of voter registration form and a voter preference form prescribed or approved by the Secretary.
  ⟨.duty, "Each registration agency", .yes, .no, "use only the affidavit of voter registration form and a voter preference form prescribed or approved by the Secretary", [], (.fact "use only the affidavit of voter registration form and a voter preference form prescribed or approved by the Secretary"), .review, 308605⟩,
  -- Each agency is encouraged to combine said forms with the agency's own application, renewal, recertification or change of address form, subject to review and approval by the Secretary.
  ⟨.statement, "", .yes, .no, "Each agency is encouraged to combine said forms with the agency's own application, renewal, recertification or change of address form, subject to review and approval by the Secretary.", [], (.fact "Each agency is encouraged to combine said forms with the agency's own application, renewal, recertification or change of address form, subject to review and approval by the Secretary."), .nonoperative, 308606⟩,
  -- (d) Every applicant who registers to vote in person at a registration agency shall be provided with a copy of the completed voter registration affidavit.
  ⟨.duty, "Every applicant", (.fact "who registers to vote in person at a registration agency"), .no, "be provided with a copy of the completed voter registration affidavit", [], (.fact "be provided with a copy of the completed voter registration affidavit"), .review, 308607⟩,
  -- (e) For each in person transaction conducted at an agency, the voter registration agency shall retain an applicant's completed voter preference form.
  ⟨.duty, "For each in person transaction conducted at an agency, the voter registration agency", .yes, .no, "retain an applicant's completed voter preference form", [], (.fact "retain an applicant's completed voter preference form"), .draft, 308608⟩,
  -- The voter preference form shall not be a public record.
  ⟨.construction, "The voter preference form", .yes, .no, "be a public record", [], (.fact "be a public record"), .review, 308609⟩,
  -- (3) Transmission of Voter Registration Affidavits.
  ⟨.statement, "", .yes, .no, "(3) Transmission of Voter Registration Affidavits.", [], (.fact "(3) Transmission of Voter Registration Affidavits."), .nonoperative, 308610⟩,
  -- (a) The voter registration agency shall mail or deliver the original completed affidavit of voter registration for any in person applicant to the board of registrars of voters of the city or town where the applicant resides within five days after it is completed by the applicant at the agency.
  ⟨.duty, "The voter registration agency", (.fact "where the applicant resides within five days after it is completed by the applicant at the agency"), .no, "mail or deliver the original completed affidavit of voter registration for any in person applicant to the board of registrars of voters of the city or town", [⟨"within five days",.le,5,1,"day"⟩], (.fact "mail or deliver the original completed affidavit of voter registration for any in person applicant to the board of registrars of voters of the city or town"), .review, 308611⟩,
  -- (b) The Secretary may, at his or her discretion, accept voter registration applications electronically from voter registration agencies for transmission within five days to the board of registrars of voters of the city or town where the applicant resides.
  ⟨.permission, "The Secretary", (.fact "where the applicant resides"), .no, "at his or her discretion, accept voter registration applications electronically from voter registration agencies for transmission within five days to the board of registrars of voters of the city or town", [⟨"within five days",.le,5,1,"day"⟩], (.fact "at his or her discretion, accept voter registration applications electronically from voter registration agencies for transmission within five days to the board of registrars of voters of the city or town"), .review, 308612⟩,
  -- This shall only apply to voter registration applications submitted electronically through an integrated system approved by the Secretary.
  ⟨.duty, "This", .yes, .no, "only apply to voter registration applications submitted electronically through an integrated system approved by the Secretary", [], (.fact "only apply to voter registration applications submitted electronically through an integrated system approved by the Secretary"), .review, 308613⟩,
  -- (4) Receipt of Agency Voter Registration Affidavits by Registrars.
  ⟨.statement, "", .yes, .no, "(4) Receipt of Agency Voter Registration Affidavits by Registrars.", [], (.fact "(4) Receipt of Agency Voter Registration Affidavits by Registrars."), .nonoperative, 308614⟩
]
def art17498p1 : Array Rule := #[
  -- (a) The registrars of voters shall accept completed affidavits of voter registration from registration agencies.
  ⟨.duty, "The registrars of voters", .yes, .no, "accept completed affidavits of voter registration from registration agencies", [], (.fact "accept completed affidavits of voter registration from registration agencies"), .draft, 308615⟩,
  -- (b) Upon receipt of each completed affidavit of voter registration, the registrars shall add the applicant's name, address, mailing address, if any, date of birth, party affiliation, if any, and effective date of registration to the annual register of voters.
  ⟨.duty, "the registrars", (.both (.fact "Upon receipt of each completed affidavit of voter registration") (.fact "if any, date of birth, party affiliation, if any, and effective date of registration to the annual register of voters")), .no, "add the applicant's name, address, mailing address", [], (.fact "add the applicant's name, address, mailing address"), .review, 308616⟩,
  -- The registrars shall send an acknowledgment notice to the registrant and a notice of receipt to a pre-registrant.
  ⟨.duty, "The registrars", .yes, .no, "send an acknowledgment notice to the registrant and a notice of receipt to a pre-registrant", [], (.fact "send an acknowledgment notice to the registrant and a notice of receipt to a pre-registrant"), .review, 308617⟩,
  -- (c) If, after examination of an affidavit of registration, it appears to the registrars that the person has all the qualifications to be registered as a voter, except that of age, and the person has obtained 16 years of age, then they shall enter the person's name in the current annual register of voters with the designation "pre-registrant" or other term or code as specified by the Secretary.
  ⟨.duty, "after examination of an affidavit of registration, it appears to the registrars", (.both (.fact "If") (.fact "that the person has all the qualifications to be registered as a voter, and the person has obtained 16 years of age, then they")), (.fact "except that of age"), "enter the person's name in the current annual register of voters with the designation \"pre-registrant\" or other term or code as specified by the Secretary", [], (.fact "enter the person's name in the current annual register of voters with the designation \"pre-registrant\" or other term or code as specified by the Secretary"), .review, 308618⟩,
  -- The designation shall be removed when the person becomes eligible to vote in the next preliminary, primary, special or general election or town meeting.
  ⟨.duty, "The designation", (.fact "when the person becomes eligible to vote in the next preliminary, primary, special or general election or town meeting"), .no, "be removed", [], (.fact "be removed"), .review, 308619⟩,
  -- 1. The registrars shall send a notice of receipt to each pre-registrant upon final disposition of the affidavit of voter registration.
  ⟨.duty, "1. The registrars", (.fact "upon final disposition of the affidavit of voter registration"), .no, "send a notice of receipt to each pre-registrant", [], (.fact "send a notice of receipt to each pre-registrant"), .review, 308620⟩,
  -- 2. The registrars shall send an acknowledgement notice to each pre-registrant upon the pre-registrant becoming eligible to vote.
  ⟨.duty, "2. The registrars", (.fact "upon the pre-registrant becoming eligible to vote"), .no, "send an acknowledgement notice to each pre-registrant", [], (.fact "send an acknowledgement notice to each pre-registrant"), .review, 308621⟩,
  -- (d) If the affidavit of voter registration is incomplete, or is on an unauthorized form, the registrars shall follow the provisions of 950 CMR 57.04(3).
  ⟨.duty, "or is on an unauthorized form, the registrars", (.fact "If the affidavit of voter registration is incomplete"), .no, "follow the provisions of 950 CMR 57.04(3)", [], (.fact "follow the provisions of 950 CMR 57.04(3)"), .review, 308622⟩,
  -- (e) The registrars may correct information supplied by the applicant to the extent necessary to maintain the integrity of their records.
  ⟨.permission, "The registrars", .yes, .no, "correct information supplied by the applicant to the extent necessary to maintain the integrity of their records", [], (.fact "correct information supplied by the applicant to the extent necessary to maintain the integrity of their records"), .draft, 308623⟩,
  -- (f) Subject to 950 CMR 57.05(4)(c), the registrant is deemed to be a registered voter at the time of completion of a signed affidavit of registration at a registration agency.
  ⟨.construction, "the registrant", (.fact "Subject to 950 CMR 57.05(4)(c)"), .no, "to be a registered voter at the time of completion of a signed affidavit of registration at a registration agency", [], (.fact "to be a registered voter at the time of completion of a signed affidavit of registration at a registration agency"), .review, 308624⟩,
  -- If the registrant submits a mail-in agency form, the registrant is deemed to be a registered voter as of the date of the postmark on the form or on the date on which the mail-in agency form is hand-delivered to the registrars.
  ⟨.construction, "the registrant", (.fact "If the registrant submits a mail-in agency form"), .no, "to be a registered voter as of the date of the postmark on the form or on the date on which the mail-in agency form is hand-delivered to the registrars", [], (.fact "to be a registered voter as of the date of the postmark on the form or on the date on which the mail-in agency form is hand-delivered to the registrars"), .review, 308625⟩,
  -- A pre-registrant is deemed to be a registered voter as of the date they become eligible to vote.
  ⟨.construction, "A pre-registrant", .yes, .no, "to be a registered voter as of the date they become eligible to vote", [], (.fact "to be a registered voter as of the date they become eligible to vote"), .review, 308626⟩
]
def art17498 : Article := ⟨17498,"950 CMR 57.05",(art17498p0 ++ art17498p1)⟩

-- 950 CMR 57.06 https://www.mass.gov/regulations/950-CMR-5700-voter-registration
def art17499p0 : Array Rule := #[
  -- The provisions of 950 CMR 57.06 apply to non-AVR transactions at the Registry of Motor Vehicles RMV, including registration renewals.
  ⟨.scope, "The provisions of 950 CMR 57.06", .yes, .no, "non-AVR transactions at the Registry of Motor Vehicles RMV, including registration renewals", [], (.fact "non-AVR transactions at the Registry of Motor Vehicles RMV, including registration renewals"), .review, 308627⟩,
  -- (1) Voter Registration Affidavit.
  ⟨.statement, "", .yes, .no, "(1) Voter Registration Affidavit.", [], (.fact "(1) Voter Registration Affidavit."), .nonoperative, 308628⟩,
  -- (a) The Secretary shall prepare blank forms for affidavits of voter registration and shall supply sufficient quantities of such forms to the Registry.
  ⟨.duty, "The Secretary", .yes, .no, "prepare blank forms for affidavits of voter registration and shall supply sufficient quantities of such forms to the Registry", [], (.both (.fact "prepare blank forms for affidavits of voter registration") (.fact "supply sufficient quantities of such forms to the Registry")), .review, 308629⟩,
  -- Said forms shall contain the information and the statements required in 52 USCS § 20504(c)(2).
  ⟨.duty, "Said forms", .yes, .no, "contain the information and the statements required in 52 USCS § 20504(c)(2)", [], (.fact "contain the information and the statements required in 52 USCS § 20504(c)(2)"), .review, 308630⟩,
  -- (b) The Registry shall use the affidavit of voter registration form prescribed by the Secretary;
  ⟨.duty, "The Registry", .yes, .no, "use the affidavit of voter registration form prescribed by the Secretary", [], (.fact "use the affidavit of voter registration form prescribed by the Secretary"), .review, 308631⟩,
  -- provided however, that the Registry may combine said form with its own application, renewal, or change of address form, subject to review and approval by the Secretary.
  ⟨.permission, "provided however", (.both (.fact "subject to review and approval by the Secretary") (.fact "that the Registry")), .no, "combine said form with its own application, renewal, or change of address form", [], (.fact "combine said form with its own application, renewal, or change of address form"), .review, 308632⟩,
  -- (c) Every applicant who applies to register to vote at the Registry shall be provided with a receipt confirming the completion of a voter registration affidavit.
  ⟨.scope, "Every applicant", (.fact "who"), .no, "register to vote at the Registry shall be provided with a receipt confirming the completion of a voter registration affidavit", [], (.fact "register to vote at the Registry shall be provided with a receipt confirming the completion of a voter registration affidavit"), .review, 308633⟩,
  -- (d) When the Registry electronically transmits voter registration information, a copy of the applicant's completed voter registration affidavit shall be maintained electronically at the central voter registry, but shall be available for inspection and copying by the registrars of the applicant's city or town or by summons in a legal proceeding.
  ⟨.duty, "a copy of the applicant's completed voter registration affidavit", (.fact "When the Registry electronically transmits voter registration information"), .no, "be maintained electronically at the central voter registry, but shall be available for inspection and copying by the registrars of the applicant's city or town or by summons in a legal proceeding", [], (.fact "be maintained electronically at the central voter registry, but shall be available for inspection and copying by the registrars of the applicant's city or town or by summons in a legal proceeding"), .review, 308634⟩,
  -- (2) Registering at the Registry of Motor Vehicles.
  ⟨.statement, "", .yes, .no, "(2) Registering at the Registry of Motor Vehicles.", [], (.fact "(2) Registering at the Registry of Motor Vehicles."), .nonoperative, 308635⟩,
  -- (a) AVR applicants applying for or renewing a driver's license shall follow the provisions set for in 950 CMR 58.00: Central Registry of Voters.
  ⟨.duty, "AVR applicants applying for or renewing a driver's license", .yes, .no, "follow the provisions set for in 950 CMR 58.00: Central Registry of Voters", [], (.fact "follow the provisions set for in 950 CMR 58.00: Central Registry of Voters"), .review, 308636⟩,
  -- For other qualifying transactions under the NVRA, the Registry application shall serve as an affidavit of voter registration, unless the applicant fails to sign the voter registration portion of the application.
  ⟨.duty, "For other qualifying transactions under the NVRA, the Registry application", .yes, (.fact "unless the applicant fails to sign the voter registration portion of the application"), "serve as an affidavit of voter registration", [], (.fact "serve as an affidavit of voter registration"), .draft, 308637⟩,
  -- (b) Any change of address form submitted by a registered voter to the Registry shall automatically serve as notification of change of address for voter registration purposes, unless the registrant states on the form that the change of address is not for voter registration, purposes.
  ⟨.duty, "Any change of address form submitted by a registered voter to the Registry", .yes, (.fact "unless the registrant states on the form that the change of address is not for voter registration, purposes"), "automatically serve as notification of change of address for voter registration purposes", [], (.fact "automatically serve as notification of change of address for voter registration purposes"), .draft, 308638⟩,
  -- (c) The Registry shall accept the completed voter registration affidavit for transmittal pursuant to 950 CMR 57.06(3).
  ⟨.duty, "The Registry", .yes, .no, "accept the completed voter registration affidavit for transmittal pursuant to 950 CMR 57.06(3)", [], (.fact "accept the completed voter registration affidavit for transmittal pursuant to 950 CMR 57.06(3)"), .review, 308639⟩,
  -- (3) Transmission of Voter Registration Affidavits.
  ⟨.statement, "", .yes, .no, "(3) Transmission of Voter Registration Affidavits.", [], (.fact "(3) Transmission of Voter Registration Affidavits."), .nonoperative, 308640⟩,
  -- (a) The Registry shall electronically transmit the completed affidavit of voter registration to the registrars of voters in the applicant's city or town within five days after it is completed by the applicant.
  ⟨.duty, "The Registry", .yes, .no, "electronically transmit the completed affidavit of voter registration to the registrars of voters in the applicant's city or town within five days after it is completed by the applicant", [⟨"within five days",.le,5,1,"day"⟩], (.fact "electronically transmit the completed affidavit of voter registration to the registrars of voters in the applicant's city or town within five days after it is completed by the applicant"), .review, 308641⟩,
  -- (b) The Registry shall electronically transmit a change of address notification to the registrars of voters of the registrant's former city or town within five days after it is received by the Registry.
  ⟨.duty, "The Registry", .yes, .no, "electronically transmit a change of address notification to the registrars of voters of the registrant's former city or town within five days after it is received by the Registry", [⟨"within five days",.le,5,1,"day"⟩], (.fact "electronically transmit a change of address notification to the registrars of voters of the registrant's former city or town within five days after it is received by the Registry"), .review, 308642⟩,
  -- (4) Receipt of Registry Voter Registration Affidavit and Change of Address Notification by Registrars.
  ⟨.statement, "", .yes, .no, "(4) Receipt of Registry Voter Registration Affidavit and Change of Address Notification by Registrars.", [], (.fact "(4) Receipt of Registry Voter Registration Affidavit and Change of Address Notification by Registrars."), .nonoperative, 308643⟩,
  -- (a) The registrars of voters shall accept completed affidavits of voter registration from the Registry.
  ⟨.duty, "The registrars of voters", .yes, .no, "accept completed affidavits of voter registration from the Registry", [], (.fact "accept completed affidavits of voter registration from the Registry"), .draft, 308644⟩,
  -- (b) Upon receipt of each completed affidavit of registration, the registrars shall add the registrant's name, address, and effective date of registration to the annual register of voters.
  ⟨.duty, "the registrars", (.fact "Upon receipt of each completed affidavit of registration"), .no, "add the registrant's name, address, and effective date of registration to the annual register of voters", [], (.fact "add the registrant's name, address, and effective date of registration to the annual register of voters"), .review, 308645⟩,
  -- The registrars shall send an acknowledgment notice to the registrant.
  ⟨.duty, "The registrars", .yes, .no, "send an acknowledgment notice to the registrant", [], (.fact "send an acknowledgment notice to the registrant"), .draft, 308646⟩,
  -- (c) If, after examination of an affidavit of registration, it appears to the registrars that the person has all the qualifications to be registered as a voter except that of age and the person has reached 16 years of age, then they shall enter the person's name in the current annual register of voters with the designation "pre-registrant" or other term or code as specified by the Secretary.
  ⟨.duty, "after examination of an affidavit of registration, it appears to the registrars", (.both (.fact "If") (.fact "that the person has all the qualifications to be registered as a voter then they")), (.fact "except that of age and the person has reached 16 years of age"), "enter the person's name in the current annual register of voters with the designation \"pre-registrant\" or other term or code as specified by the Secretary", [], (.fact "enter the person's name in the current annual register of voters with the designation \"pre-registrant\" or other term or code as specified by the Secretary"), .review, 308647⟩,
  -- The designation shall be removed when the person becomes eligible to vote in the next preliminary, primary, special or general election or town meeting.
  ⟨.duty, "The designation", (.fact "when the person becomes eligible to vote in the next preliminary, primary, special or general election or town meeting"), .no, "be removed", [], (.fact "be removed"), .review, 308648⟩,
  -- 1. The registrars shall send a notice of receipt to each pre-registrant upon final disposition of the affidavit of voter registration.
  ⟨.duty, "1. The registrars", (.fact "upon final disposition of the affidavit of voter registration"), .no, "send a notice of receipt to each pre-registrant", [], (.fact "send a notice of receipt to each pre-registrant"), .review, 308649⟩,
  -- 2. The registrars shall send an acknowledgement notice to each pre-registrant upon the pre-registrant becoming eligible to vote.
  ⟨.duty, "2. The registrars", (.fact "upon the pre-registrant becoming eligible to vote"), .no, "send an acknowledgement notice to each pre-registrant", [], (.fact "send an acknowledgement notice to each pre-registrant"), .review, 308650⟩
]
def art17499p1 : Array Rule := #[
  -- (d) If the affidavit of registration is incomplete, the registrars shall follow the provisions of 950 CMR 57.04(3).
  ⟨.duty, "the registrars", (.fact "If the affidavit of registration is incomplete"), .no, "follow the provisions of 950 CMR 57.04(3)", [], (.fact "follow the provisions of 950 CMR 57.04(3)"), .review, 308651⟩,
  -- (e) The registrars may correct information supplied by the applicant to the extent necessary to maintain the integrity of their records.
  ⟨.permission, "The registrars", .yes, .no, "correct information supplied by the applicant to the extent necessary to maintain the integrity of their records", [], (.fact "correct information supplied by the applicant to the extent necessary to maintain the integrity of their records"), .draft, 308652⟩,
  -- (f) Subject to the provisions of 950 CMR 57.06(4)(c), the registrant is deemed to be a registered voter at the time of completion of a signed affidavit of registration at the Registry.
  ⟨.construction, "the registrant", (.fact "Subject to the provisions of 950 CMR 57.06(4)(c)"), .no, "to be a registered voter at the time of completion of a signed affidavit of registration at the Registry", [], (.fact "to be a registered voter at the time of completion of a signed affidavit of registration at the Registry"), .review, 308653⟩,
  -- A pre-registrant is deemed to be a registered voter as of the date they become eligible to vote.
  ⟨.construction, "A pre-registrant", .yes, .no, "to be a registered voter as of the date they become eligible to vote", [], (.fact "to be a registered voter as of the date they become eligible to vote"), .review, 308654⟩,
  -- (g) If the registrars receive a change of address notification from the Registry showing that a voter has moved within the same city or town, the registrars shall change the voter's registration address accordingly.
  ⟨.duty, "the registrars", (.fact "If the registrars receive a change of address notification from the Registry showing that a voter has moved within the same city or town"), .no, "change the voter's registration address accordingly", [], (.fact "change the voter's registration address accordingly"), .review, 308655⟩,
  -- (h) If the registrars receive a change of address notification from the Registry showing that a voter has moved to another city or town, the registrars shall remove the voter from the voting list.
  ⟨.duty, "the registrars", (.fact "If the registrars receive a change of address notification from the Registry showing that a voter has moved to another city or town"), .no, "remove the voter from the voting list", [], (.fact "remove the voter from the voting list"), .review, 308656⟩
]
def art17499 : Article := ⟨17499,"950 CMR 57.06",(art17499p0 ++ art17499p1)⟩

-- 950 CMR 57.07 https://www.mass.gov/regulations/950-CMR-5700-voter-registration
def art17500p0 : Array Rule := #[
  -- (1) Automatic Voter Registration (AVR) Shall Apply Only to AVR Agencies.
  ⟨.construction, "Automatic Voter Registration (AVR)", .yes, .no, "Apply Only to AVR Agencies", [], (.fact "Apply Only to AVR Agencies"), .review, 308657⟩,
  -- (a) For purposes of AVR at the Health Insurance Connector Authority and the Office of Medicaid, an "AVR applicant" shall mean a person who is submitting a completed Massachusetts Application for Health and Dental Coverage and Help Paying Costs ("agency application") online, in person or via telephone to the AVR Agencies and shall not include an Authorized Representative.
  ⟨.definition, "For purposes of AVR at the Health Insurance Connector Authority and the Office of Medicaid, an \"AVR applicant\"", .yes, .no, "a person who is submitting a completed Massachusetts Application for Health and Dental Coverage and Help Paying Costs (\"agency application\") online, in person or via telephone to the AVR Agencies and shall not include an Authorized Representative", [], (.fact "a person who is submitting a completed Massachusetts Application for Health and Dental Coverage and Help Paying Costs (\"agency application\") online, in person or via telephone to the AVR Agencies and shall not include an Authorized Representative"), .review, 308658⟩,
  -- (b) For purposes of AVR at the RMV, an "AVR Applicant" shall mean a person conducting a driver's license or identification card transaction online or in person at the AVR Agency.
  ⟨.definition, "For purposes of AVR at the RMV, an \"AVR Applicant\"", .yes, .no, "a person conducting a driver's license or identification card transaction online or in person at the AVR Agency", [], (.fact "a person conducting a driver's license or identification card transaction online or in person at the AVR Agency"), .review, 308659⟩,
  -- (2) The Secretary shall have the following responsibilities relative to AVR:
  ⟨.duty, "The Secretary", .yes, .no, "have the following responsibilities relative to AVR", [], (.fact "have the following responsibilities relative to AVR"), .review, 308660⟩,
  -- (a) conduct appropriate training of the AVR Agencies staff annually;
  ⟨.statement, "", .yes, .no, "(a) conduct appropriate training of the AVR Agencies staff annually;", [], (.fact "(a) conduct appropriate training of the AVR Agencies staff annually;"), .nonoperative, 308661⟩,
  -- (b) make available voter registration forms;
  ⟨.statement, "", .yes, .no, "(b) make available voter registration forms;", [], (.fact "(b) make available voter registration forms;"), .nonoperative, 308662⟩,
  -- (c) specify all material, language, forms and electronic interfaces necessary for the collection and transmission of the information needed to carry out the automatic voter registration activities;
  ⟨.statement, "", .yes, .no, "(c) specify all material, language, forms and electronic interfaces necessary for the collection and transmission of the information needed to carry out the automatic voter registration activities;", [], (.fact "(c) specify all material, language, forms and electronic interfaces necessary for the collection and transmission of the information needed to carry out the automatic voter registration activities;"), .nonoperative, 308663⟩,
  -- (d) eliminate, to the extent practicable, duplicative entries into the central voter registry;
  ⟨.statement, "", .yes, .no, "(d) eliminate, to the extent practicable, duplicative entries into the central voter registry;", [], (.fact "(d) eliminate, to the extent practicable, duplicative entries into the central voter registry;"), .nonoperative, 308664⟩,
  -- and (e) have oversight responsibility to ensure proper compliance with applicable provisions of federal and state voter registration laws.
  ⟨.statement, "", .yes, .no, "and (e) have oversight responsibility to ensure proper compliance with applicable provisions of federal and state voter registration laws.", [], (.fact "and (e) have oversight responsibility to ensure proper compliance with applicable provisions of federal and state voter registration laws."), .nonoperative, 308665⟩,
  -- (3) The AVR Agencies shall enter into Memorandum of Understanding (MOU) with the Secretary which shall specify the data to be transmitted for each AVR applicant as well as the form and frequency of transmission.
  ⟨.duty, "The AVR Agencies", .yes, .no, "enter into Memorandum of Understanding (MOU) with the Secretary which shall specify the data to be transmitted for each AVR applicant as well as the form and frequency of transmission", [], (.fact "enter into Memorandum of Understanding (MOU) with the Secretary which shall specify the data to be transmitted for each AVR applicant as well as the form and frequency of transmission"), .review, 308666⟩,
  -- The minimum data to be provided shall include:
  ⟨.inclusion, "The minimum data to be provided", .yes, .no, "The minimum data to be provided shall include:", [], (.fact "The minimum data to be provided shall include:"), .review, 308667⟩,
  -- (a) legal name; (b) date of birth;
  ⟨.statement, "", .yes, .no, "(a) legal name; (b) date of birth;", [], (.fact "(a) legal name; (b) date of birth;"), .nonoperative, 308668⟩,
  -- (c) residence, including street number, street name and apartment or unit number, if any, city or town and zip code;
  ⟨.statement, "", .yes, .no, "(c) residence, including street number, street name and apartment or unit number, if any, city or town and zip code;", [], (.fact "(c) residence, including street number, street name and apartment or unit number, if any, city or town and zip code;"), .nonoperative, 308669⟩,
  -- (d) mailing address, if available and if different from residence;
  ⟨.statement, "", .yes, .no, "(d) mailing address, if available and if different from residence;", [], (.fact "(d) mailing address, if available and if different from residence;"), .nonoperative, 308670⟩,
  -- and (e) any other data mutually agreed upon by the Secretary and the AVR Agencies in the MOU.
  ⟨.statement, "", .yes, .no, "and (e) any other data mutually agreed upon by the Secretary and the AVR Agencies in the MOU.", [], (.fact "and (e) any other data mutually agreed upon by the Secretary and the AVR Agencies in the MOU."), .nonoperative, 308671⟩,
  -- (4) The AVR Agencies shall have the following responsibilities relative to AVR:
  ⟨.duty, "The AVR Agencies", .yes, .no, "have the following responsibilities relative to AVR", [], (.fact "have the following responsibilities relative to AVR"), .review, 308672⟩,
  -- (a) work with the Secretary to implement the provisions of the AVR and meet the goals of automatic voter registration;
  ⟨.statement, "", .yes, .no, "(a) work with the Secretary to implement the provisions of the AVR and meet the goals of automatic voter registration;", [], (.fact "(a) work with the Secretary to implement the provisions of the AVR and meet the goals of automatic voter registration;"), .nonoperative, 308673⟩,
  -- (b) attend annual trainings provided by the Secretary;
  ⟨.statement, "", .yes, .no, "(b) attend annual trainings provided by the Secretary;", [], (.fact "(b) attend annual trainings provided by the Secretary;"), .nonoperative, 308674⟩,
  -- and (c) provide notice to each Applicant: 1. explaining that unless the AVR Applicant declines to have the AVR Applicant's information transmitted to the Secretary on the agency application, submission of the AVR Agency application shall serve as an attestation to eligibility and an application to register to vote;
  ⟨.duty, "and (c) provide notice to each Applicant: 1. explaining", (.fact "that submission of the AVR Agency application"), (.fact "unless the AVR Applicant declines to have the AVR Applicant's information transmitted to the Secretary on the agency application"), "serve as an attestation to eligibility and an application to register to vote", [], (.fact "serve as an attestation to eligibility and an application to register to vote"), .review, 308675⟩,
  -- 2. informing the AVR Applicant of the eligibility requirements to register to vote;
  ⟨.statement, "", .yes, .no, "2. informing the AVR Applicant of the eligibility requirements to register to vote;", [], (.fact "2. informing the AVR Applicant of the eligibility requirements to register to vote;"), .nonoperative, 308676⟩,
  -- and 3. advising the AVR Applicant that non-citizens are ineligible to register, and that the AVR Applicant must decline to register, unless the AVR Applicant is a United States citizen and is otherwise eligible to register to vote.
  ⟨.duty, "and 3. advising the AVR Applicant", (.fact "that non-citizens are ineligible to register, and that the AVR Applicant"), (.fact "unless the AVR Applicant is a United States citizen and is otherwise eligible to register to vote"), "decline to register", [], (.fact "decline to register"), .review, 308677⟩,
  -- (5) Transmission of Voter Registration Information.
  ⟨.statement, "", .yes, .no, "(5) Transmission of Voter Registration Information.", [], (.fact "(5) Transmission of Voter Registration Information."), .nonoperative, 308678⟩,
  -- For those AVR applicants who do not opt out and who are confirmed to meet the eligibility requirements for voting, the information required for voter registration collected from their agency application will be sent to the registrars of voters in the applicant's city or town within five days after the applicant's eligibility has been verified.
  ⟨.procedure, "For those AVR applicants", (.fact "who do not opt out and who are confirmed to meet the eligibility requirements for voting, the information required for voter registration collected from their agency application"), .no, "be sent to the registrars of voters in the applicant's city or town within five days after the applicant's eligibility has been verified", [⟨"within five days",.le,5,1,"day"⟩], (.fact "be sent to the registrars of voters in the applicant's city or town within five days after the applicant's eligibility has been verified"), .review, 308679⟩,
  -- (6) Receipt of Automatic Voter Registration Affidavits by Registrars.
  ⟨.statement, "", .yes, .no, "(6) Receipt of Automatic Voter Registration Affidavits by Registrars.", [], (.fact "(6) Receipt of Automatic Voter Registration Affidavits by Registrars."), .nonoperative, 308680⟩
]
def art17500p1 : Array Rule := #[
  -- (a) The registrars of voters shall accept transactions from AVR agencies for eligible AVR applicants.
  ⟨.duty, "The registrars of voters", .yes, .no, "accept transactions from AVR agencies for eligible AVR applicants", [], (.fact "accept transactions from AVR agencies for eligible AVR applicants"), .draft, 308681⟩,
  -- (b) Upon receipt of each completed transaction, the registrars shall add the registrant's name, address, mailing address, if any, date of birth and effective date of registration to the annual register of voters.
  ⟨.duty, "the registrars", (.both (.fact "Upon receipt of each completed transaction") (.fact "if any, date of birth and effective date of registration to the annual register of voters")), .no, "add the registrant's name, address, mailing address", [], (.fact "add the registrant's name, address, mailing address"), .review, 308682⟩,
  -- The registrars shall send an acknowledgment notice to the registrant, which will be in English and Spanish.
  ⟨.duty, "The registrars", .yes, .no, "send an acknowledgment notice to the registrant, which will be in English and Spanish", [], (.fact "send an acknowledgment notice to the registrant, which will be in English and Spanish"), .review, 308683⟩,
  -- (c) If the applicant is currently a registered voter within Massachusetts whose voter information is being updated through AVR, the voter will remain enrolled in the party they were registered in, if any.
  ⟨.procedure, "the voter", (.both (.fact "If the applicant is currently a registered voter within Massachusetts whose voter information is being updated through AVR") (.fact "if any")), .no, "remain enrolled in the party they were registered in", [], (.fact "remain enrolled in the party they were registered in"), .review, 308684⟩,
  -- If the applicant is a newly registered voter, the registrars shall register them as unenrolled, and provide additional information regarding enrolling in a party on the acknowledgment notice.
  ⟨.duty, "the registrars", (.fact "If the applicant is a newly registered voter"), .no, "register them as unenrolled, and provide additional information regarding enrolling in a party on the acknowledgment notice", [], (.both (.fact "register them as unenrolled,") (.fact "provide additional information regarding enrolling in a party on the acknowledgment notice")), .draft, 308685⟩,
  -- (d) If, after examination of transaction information, it appears to the registrars that the person has all the qualifications to be registered as a voter except that of age and the person has reached 16 years of age, then they shall enter the person's name in the current annual register of voters with the designation "pre-registrant" or other term or code as designated by the Secretary.
  ⟨.duty, "after examination of transaction information, it appears to the registrars", (.both (.fact "If") (.fact "that the person has all the qualifications to be registered as a voter then they")), (.fact "except that of age and the person has reached 16 years of age"), "enter the person's name in the current annual register of voters with the designation \"pre-registrant\" or other term or code as designated by the Secretary", [], (.fact "enter the person's name in the current annual register of voters with the designation \"pre-registrant\" or other term or code as designated by the Secretary"), .review, 308686⟩,
  -- The designation will be removed when the person becomes eligible to vote in the next preliminary, primary, special, or general election or town meeting.
  ⟨.procedure, "The designation", (.fact "when the person becomes eligible to vote in the next preliminary, primary, special, or general election or town meeting"), .no, "be removed", [], (.fact "be removed"), .review, 308687⟩,
  -- 1. The registrars shall send a notice of receipt to each pre-registrant upon final disposition of the transaction from the automatic voter registration agency.
  ⟨.duty, "1. The registrars", (.fact "upon final disposition of the transaction from the automatic voter registration agency"), .no, "send a notice of receipt to each pre-registrant", [], (.fact "send a notice of receipt to each pre-registrant"), .review, 308688⟩,
  -- 2. The registrars shall send an acknowledgment notice to each pre-registrant upon the pre-registrant becoming eligible to vote.
  ⟨.duty, "2. The registrars", (.fact "upon the pre-registrant becoming eligible to vote"), .no, "send an acknowledgment notice to each pre-registrant", [], (.fact "send an acknowledgment notice to each pre-registrant"), .review, 308689⟩,
  -- (e) If the affidavit of registration is incomplete, the registrars shall follow the provisions of 950 CMR 57.04(3).
  ⟨.duty, "the registrars", (.fact "If the affidavit of registration is incomplete"), .no, "follow the provisions of 950 CMR 57.04(3)", [], (.fact "follow the provisions of 950 CMR 57.04(3)"), .review, 308690⟩,
  -- (f) The registrars may correct information supplied by the applicant to the extent necessary to maintain the integrity of their records.
  ⟨.permission, "The registrars", .yes, .no, "correct information supplied by the applicant to the extent necessary to maintain the integrity of their records", [], (.fact "correct information supplied by the applicant to the extent necessary to maintain the integrity of their records"), .draft, 308691⟩,
  -- (g) Subject to the provisions of 950 CMR 57.06(4)(c), the registrant is deemed to be a registered voter at the time all required voter registration information is received by the AVR Agency.
  ⟨.construction, "the registrant", (.fact "Subject to the provisions of 950 CMR 57.06(4)(c)"), .no, "to be a registered voter at the time all required voter registration information is received by the AVR Agency", [], (.fact "to be a registered voter at the time all required voter registration information is received by the AVR Agency"), .review, 308692⟩,
  -- A pre-registrant is deemed to be a registered voter as of the date he or she becomes eligible to vote.
  ⟨.construction, "A pre-registrant", .yes, .no, "to be a registered voter as of the date he or she becomes eligible to vote", [], (.fact "to be a registered voter as of the date he or she becomes eligible to vote"), .review, 308693⟩
]
def art17500 : Article := ⟨17500,"950 CMR 57.07",(art17500p0 ++ art17500p1)⟩

-- 950 CMR 57.08 https://www.mass.gov/regulations/950-CMR-5700-voter-registration
def art17501p0 : Array Rule := #[
  -- Provision 950 CMR 57.07 is the implementation of M.G.L. c. 51, § 33A, which requires the Secretary to create and maintain a secure online portal allowing a person to complete an affidavit of registration online.
  ⟨.statement, "", .yes, .no, "Provision 950 CMR 57.07 is the implementation of M.G.L. c. 51, § 33A, which requires the Secretary to create and maintain a secure online portal allowing a person to complete an affidavit of registration online.", [], (.fact "Provision 950 CMR 57.07 is the implementation of M.G.L. c. 51, § 33A, which requires the Secretary to create and maintain a secure online portal allowing a person to complete an affidavit of registration online."), .nonoperative, 308694⟩,
  -- (1) Voter Registration Affidavit.
  ⟨.statement, "", .yes, .no, "(1) Voter Registration Affidavit.", [], (.fact "(1) Voter Registration Affidavit."), .nonoperative, 308695⟩,
  -- (a) The Secretary shall prepare a form for affidavit of voter registration that shall be available online.
  ⟨.duty, "The Secretary", .yes, .no, "prepare a form for affidavit of voter registration that shall be available online", [], (.fact "prepare a form for affidavit of voter registration that shall be available online"), .review, 308696⟩,
  -- Said form shall contain the information and the statements required in 52 USCS § 20504(c)(2).
  ⟨.duty, "Said form", .yes, .no, "contain the information and the statements required in 52 USCS § 20504(c)(2)", [], (.fact "contain the information and the statements required in 52 USCS § 20504(c)(2)"), .review, 308697⟩,
  -- (b) In order to use the online application process, an applicant must consent to use of their signature from the Registry.
  ⟨.duty, "In order to use the online application process, an applicant", .yes, .no, "consent to use of their signature from the Registry", [], (.fact "consent to use of their signature from the Registry"), .draft, 308698⟩,
  -- The registrar of motor vehicles shall make appropriate provisions to facilitate the electronic transfer of the image of the signature to the central voter registry.
  ⟨.duty, "The registrar of motor vehicles", .yes, .no, "make appropriate provisions to facilitate the electronic transfer of the image of the signature to the central voter registry", [], (.fact "make appropriate provisions to facilitate the electronic transfer of the image of the signature to the central voter registry"), .draft, 308699⟩,
  -- If the applicant's signature cannot be found using the online affidavit of registration form, the applicant shall be so informed and given the option to print the online mail-in affidavit of registration, append the applicant's signature and mail or hand deliver the signed affidavit directly to the appropriate registrar of voters.
  ⟨.ban, "", (.fact "If the applicant's signature"), .no, "be found using the online affidavit of registration form, the applicant shall be so informed and given the option to print the online mail-in affidavit of registration, append the applicant's signature and mail or hand deliver the signed affidavit directly to the appropriate registrar of voters", [], (.fact "be found using the online affidavit of registration form, the applicant shall be so informed and given the option to print the online mail-in affidavit of registration, append the applicant's signature and mail or hand deliver the signed affidavit directly to the appropriate registrar of voters"), .review, 308700⟩,
  -- (c) Every applicant who registers to vote online shall be provided with a confirmation of the submission of their completed voter registration application.
  ⟨.duty, "Every applicant", (.fact "who registers to vote online"), .no, "be provided with a confirmation of the submission of their completed voter registration application", [], (.fact "be provided with a confirmation of the submission of their completed voter registration application"), .review, 308701⟩,
  -- (d) When the Secretary electronically transmits voter registration information submitted online, the applicant's voter registration information including image of their signature shall be maintained electronically at the central voter registry, but shall be available for inspection by the registrars of the applicant's city or town or by summons in a legal proceeding.
  ⟨.duty, "the applicant's voter registration information including image of their signature", (.fact "When the Secretary electronically transmits voter registration information submitted online"), .no, "be maintained electronically at the central voter registry, but shall be available for inspection by the registrars of the applicant's city or town or by summons in a legal proceeding", [], (.fact "be maintained electronically at the central voter registry, but shall be available for inspection by the registrars of the applicant's city or town or by summons in a legal proceeding"), .review, 308702⟩,
  -- (2) Registering Online at the Registry of Motor Vehicles.
  ⟨.statement, "", .yes, .no, "(2) Registering Online at the Registry of Motor Vehicles.", [], (.fact "(2) Registering Online at the Registry of Motor Vehicles."), .nonoperative, 308703⟩,
  -- (a) Online Registry transactions other than a motor vehicle driver's license application or renewal application, which are completed online, shall provide the applicant with the opportunity to register to vote.
  ⟨.duty, "Online Registry transactions", (.fact "which are completed online"), (.fact "other than a motor vehicle driver's license application or renewal application"), "provide the applicant with the opportunity to register to vote", [], (.fact "provide the applicant with the opportunity to register to vote"), .review, 308704⟩,
  -- (b) Any change of address submitted to the Registry online shall automatically serve as notification of change of address for voter registration purposes, unless the registrant states that the change of address is not for voter registration purposes.
  ⟨.duty, "Any change of address submitted to the Registry online", .yes, (.fact "unless the registrant states that the change of address is not for voter registration purposes"), "automatically serve as notification of change of address for voter registration purposes", [], (.fact "automatically serve as notification of change of address for voter registration purposes"), .draft, 308705⟩,
  -- (c) The Registry shall accept the completed voter registration affidavit for transmittal pursuant to 950 CMR 57.06(3).
  ⟨.duty, "The Registry", .yes, .no, "accept the completed voter registration affidavit for transmittal pursuant to 950 CMR 57.06(3)", [], (.fact "accept the completed voter registration affidavit for transmittal pursuant to 950 CMR 57.06(3)"), .review, 308706⟩,
  -- (3) Transmission of Voter Registration Affidavits.
  ⟨.statement, "", .yes, .no, "(3) Transmission of Voter Registration Affidavits.", [], (.fact "(3) Transmission of Voter Registration Affidavits."), .nonoperative, 308707⟩,
  -- Voter registration applications and changes of address submitted online through the Registry shall be transmitted electronically by the Registry to the central voter registry within five days.
  ⟨.duty, "Voter registration applications and changes of address submitted online through the Registry", .yes, .no, "be transmitted electronically by the Registry to the central voter registry within five days", [⟨"within five days",.le,5,1,"day"⟩], (.both (.fact "be transmitted electronically by the Registry to the central voter registry") (.quantity "elapsed | within five days" ⟨"within five days",.le,5,1,"day"⟩)), .review, 308708⟩,
  -- The central voter registry shall thereafter make the electronic record available to the appropriate local registrar for processing.
  ⟨.duty, "The central voter registry", .yes, .no, "thereafter make the electronic record available to the appropriate local registrar for processing", [], (.fact "thereafter make the electronic record available to the appropriate local registrar for processing"), .draft, 308709⟩,
  -- (4) Receipt of Online Voter Registration Affidavit and Change of Address Notification by Registrars.
  ⟨.statement, "", .yes, .no, "(4) Receipt of Online Voter Registration Affidavit and Change of Address Notification by Registrars.", [], (.fact "(4) Receipt of Online Voter Registration Affidavit and Change of Address Notification by Registrars."), .nonoperative, 308710⟩,
  -- (a) The registrars of voters shall accept completed online applications of voter registration from the Secretary.
  ⟨.duty, "The registrars of voters", .yes, .no, "accept completed online applications of voter registration from the Secretary", [], (.fact "accept completed online applications of voter registration from the Secretary"), .draft, 308711⟩,
  -- (b) Upon receipt of each completed application of registration, the registrars shall add the applicant's name, address, and effective date of registration to the annual register of voters.
  ⟨.duty, "the registrars", (.fact "Upon receipt of each completed application of registration"), .no, "add the applicant's name, address, and effective date of registration to the annual register of voters", [], (.fact "add the applicant's name, address, and effective date of registration to the annual register of voters"), .review, 308712⟩,
  -- The registrars shall send an acknowledgment notice to the registrant.
  ⟨.duty, "The registrars", .yes, .no, "send an acknowledgment notice to the registrant", [], (.fact "send an acknowledgment notice to the registrant"), .draft, 308713⟩,
  -- The registrars shall certify the receipt of each completed affidavit of registration and shall notify the person of the disposition of the affidavit.
  ⟨.duty, "The registrars", .yes, .no, "certify the receipt of each completed affidavit of registration and shall notify the person of the disposition of the affidavit", [], (.both (.fact "certify the receipt of each completed affidavit of registration") (.fact "notify the person of the disposition of the affidavit")), .review, 308714⟩,
  -- (c) If, after examination of an affidavit of registration, it appears to the registrars that the person has all the qualifications to be registered as a voter except that of age and the person has reached 16 years of age, then they shall enter the person's name in the current annual register of voters with the designation "pre-registrant" or other term or code as specified by the Secretary.
  ⟨.duty, "after examination of an affidavit of registration, it appears to the registrars", (.both (.fact "If") (.fact "that the person has all the qualifications to be registered as a voter then they")), (.fact "except that of age and the person has reached 16 years of age"), "enter the person's name in the current annual register of voters with the designation \"pre-registrant\" or other term or code as specified by the Secretary", [], (.fact "enter the person's name in the current annual register of voters with the designation \"pre-registrant\" or other term or code as specified by the Secretary"), .review, 308715⟩,
  -- The designation shall be removed when the person, becomes eligible to vote in the next preliminary, primary, special or general election or town meeting.
  ⟨.duty, "The designation", (.fact "when the person, becomes eligible to vote in the next preliminary, primary, special or general election or town meeting"), .no, "be removed", [], (.fact "be removed"), .review, 308716⟩,
  -- 1. The registrars shall send a notice of receipt to each pre-registrant upon final disposition of the affidavit of voter registration.
  ⟨.duty, "1. The registrars", (.fact "upon final disposition of the affidavit of voter registration"), .no, "send a notice of receipt to each pre-registrant", [], (.fact "send a notice of receipt to each pre-registrant"), .review, 308717⟩
]
def art17501p1 : Array Rule := #[
  -- 2. The registrars shall send an acknowledgement notice to each pre-registrant upon the pre-registrant becoming eligible to vote.
  ⟨.duty, "2. The registrars", (.fact "upon the pre-registrant becoming eligible to vote"), .no, "send an acknowledgement notice to each pre-registrant", [], (.fact "send an acknowledgement notice to each pre-registrant"), .review, 308718⟩,
  -- (d) If the affidavit of registration is incomplete, the registrars shall follow the provisions of 950 CMR 57.04(3).
  ⟨.duty, "the registrars", (.fact "If the affidavit of registration is incomplete"), .no, "follow the provisions of 950 CMR 57.04(3)", [], (.fact "follow the provisions of 950 CMR 57.04(3)"), .review, 308719⟩,
  -- (e) The registrars may correct information supplied by the applicant to the extent necessary to maintain the integrity of their records.
  ⟨.permission, "The registrars", .yes, .no, "correct information supplied by the applicant to the extent necessary to maintain the integrity of their records", [], (.fact "correct information supplied by the applicant to the extent necessary to maintain the integrity of their records"), .draft, 308720⟩,
  -- (f) Subject to the provisions of 950 CMR 57.06(4)(c), the registrant is deemed to be a registered voter at the time of completion of the online voter registration application.
  ⟨.construction, "the registrant", (.fact "Subject to the provisions of 950 CMR 57.06(4)(c)"), .no, "to be a registered voter at the time of completion of the online voter registration application", [], (.fact "to be a registered voter at the time of completion of the online voter registration application"), .review, 308721⟩,
  -- A pre-registrant is deemed to be a registered voter as of the date they become eligible to vote.
  ⟨.construction, "A pre-registrant", .yes, .no, "to be a registered voter as of the date they become eligible to vote", [], (.fact "to be a registered voter as of the date they become eligible to vote"), .review, 308722⟩,
  -- (g) If the registrars receive a change of address notification from the Registry showing that a registered voter has moved within the same city or town, the registrars shall change the voter's registration address accordingly.
  ⟨.duty, "the registrars", (.fact "If the registrars receive a change of address notification from the Registry showing that a registered voter has moved within the same city or town"), .no, "change the voter's registration address accordingly", [], (.fact "change the voter's registration address accordingly"), .review, 308723⟩,
  -- (h) If the registrars receive a change of address notification from the Registry showing that a voter has moved to another city or town, the registrars shall remove the voter from the voting list.
  ⟨.duty, "the registrars", (.fact "If the registrars receive a change of address notification from the Registry showing that a voter has moved to another city or town"), .no, "remove the voter from the voting list", [], (.fact "remove the voter from the voting list"), .review, 308724⟩,
  -- REGULATORY AUTHORITY 950 CMR 57.00: M.G.L. c. 50, § 1;
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 57.00: M.G.L. c. 50, § 1;", [], (.fact "REGULATORY AUTHORITY 950 CMR 57.00: M.G.L. c. 50, § 1;"), .nonoperative, 308725⟩,
  -- M.G.L. c. 51, § 42H.
  ⟨.statement, "", .yes, .no, "M.G.L. c. 51, § 42H.", [], (.fact "M.G.L. c. 51, § 42H."), .nonoperative, 308726⟩
]
def art17501 : Article := ⟨17501,"950 CMR 57.08",(art17501p0 ++ art17501p1)⟩

-- 950 CMR 58.01 https://www.mass.gov/regulations/950-CMR-5800-central-registry-of-voters
def art17502p0 : Array Rule := #[
  -- 950 CMR 58.00 governs the operation of the central registry of voters, under the authority of M.G.L. c. 51, § 47C.
  ⟨.scope, "950 CMR 58.00", .yes, .no, "the operation of the central registry of voters, under the authority of M.G.L. c. 51, § 47C", [], (.fact "the operation of the central registry of voters, under the authority of M.G.L. c. 51, § 47C"), .review, 308727⟩,
  -- The purpose of the central registry of voters is to maintain a state-wide list of all registered voters in the commonwealth;
  ⟨.purpose, "The", .yes, .no, "the central registry of voters is to maintain a state-wide list of all registered voters in the commonwealth", [], (.fact "the central registry of voters is to maintain a state-wide list of all registered voters in the commonwealth"), .review, 308728⟩,
  -- to maintain, if collected by the municipality, the information contained in M.G.L. c. 51, § 4;
  ⟨.statement, "", .yes, .no, "to maintain, if collected by the municipality, the information contained in M.G.L. c. 51, § 4;", [], (.fact "to maintain, if collected by the municipality, the information contained in M.G.L. c. 51, § 4;"), .nonoperative, 308729⟩,
  -- and to aid in the reporting of information to the Federal Election Commission as required under 11 CFR § 8.7.
  ⟨.statement, "", .yes, .no, "and to aid in the reporting of information to the Federal Election Commission as required under 11 CFR § 8.7.", [], (.fact "and to aid in the reporting of information to the Federal Election Commission as required under 11 CFR § 8.7."), .nonoperative, 308730⟩,
  -- 950 CMR 58.00 shall be interpreted to achieve and maintain accuracy, uniformity, and security from fraud in the procedures of local registrars of voters in obtaining, using, and providing the above information.
  ⟨.duty, "950 CMR 58.00", .yes, .no, "be interpreted to achieve and maintain accuracy, uniformity, and security from fraud in the procedures of local registrars of voters in obtaining, using, and providing the above information", [], (.fact "be interpreted to achieve and maintain accuracy, uniformity, and security from fraud in the procedures of local registrars of voters in obtaining, using, and providing the above information"), .review, 308731⟩,
  -- 950 CMR 58.00 shall also govern the use of the central registry of voters to ascertain the results of state elections in cities and towns in accordance with M.G.L. c. 54, § 104.
  ⟨.duty, "950 CMR 58.00", .yes, .no, "also govern the use of the central registry of voters to ascertain the results of state elections in cities and towns in accordance with M.G.L. c. 54, § 104", [], (.fact "also govern the use of the central registry of voters to ascertain the results of state elections in cities and towns in accordance with M.G.L. c. 54, § 104"), .review, 308732⟩
]
def art17502 : Article := ⟨17502,"950 CMR 58.01",art17502p0⟩

-- 950 CMR 58.02 https://www.mass.gov/regulations/950-CMR-5800-central-registry-of-voters
def art17503p0 : Array Rule := #[
  -- Terms not defined in 950 CMR 58.00 shall have the same meaning as terms defined in 950 CMR 57.00.
  ⟨.duty, "Terms not defined in 950 CMR 58.00", .yes, .no, "have the same meaning as terms defined in 950 CMR 57.00", [], (.fact "have the same meaning as terms defined in 950 CMR 57.00"), .review, 308733⟩,
  -- Central Registry of Voters. A statewide computer system connecting each city and town, the Registry of Motor Vehicles, and the office of the Secretary of the Commonwealth.
  ⟨.definition, "Central Registry of Voters", .yes, .no, "A statewide computer system connecting each city and town, the Registry of Motor Vehicles, and the office of the Secretary of the Commonwealth", [], (.fact "A statewide computer system connecting each city and town, the Registry of Motor Vehicles, and the office of the Secretary of the Commonwealth"), .review, 308734⟩,
  -- Certification of Election Results.
  ⟨.statement, "", .yes, .no, "Certification of Election Results.", [], (.fact "Certification of Election Results."), .nonoperative, 308735⟩,
  -- The process of ascertaining the results of state primaries and state elections in cities and towns in accordance with M.G.L. c. 54, § 104.
  ⟨.statement, "", .yes, .no, "The process of ascertaining the results of state primaries and state elections in cities and towns in accordance with M.G.L. c. 54, § 104.", [], (.fact "The process of ascertaining the results of state primaries and state elections in cities and towns in accordance with M.G.L. c. 54, § 104."), .nonoperative, 308736⟩,
  -- Certification of Voter Registration.
  ⟨.statement, "", .yes, .no, "Certification of Voter Registration.", [], (.fact "Certification of Voter Registration."), .nonoperative, 308737⟩,
  -- The process of accepting a voter registration application by the registrars of voters for inclusion into the central registry of voters.
  ⟨.statement, "", .yes, .no, "The process of accepting a voter registration application by the registrars of voters for inclusion into the central registry of voters.", [], (.fact "The process of accepting a voter registration application by the registrars of voters for inclusion into the central registry of voters."), .nonoperative, 308738⟩,
  -- Computer Record. A voter registration record transmitted through the central registry of voters to the registrars of voters of a city or town.
  ⟨.definition, "Computer Record", .yes, .no, "A voter registration record transmitted through the central registry of voters to the registrars of voters of a city or town", [], (.fact "A voter registration record transmitted through the central registry of voters to the registrars of voters of a city or town"), .review, 308739⟩,
  -- Date of Inactivity. The date that a confirmation mailing is sent out.
  ⟨.definition, "Date of Inactivity", .yes, .no, "The date that a confirmation mailing is sent out", [], (.fact "The date that a confirmation mailing is sent out"), .review, 308740⟩,
  -- Duplicate Registration. A voter registration application that is identical in every respect to one that is already contained in the central registry of voters.
  ⟨.definition, "Duplicate Registration", .yes, .no, "A voter registration application that is identical in every respect to one that is already contained in the central registry of voters", [], (.fact "A voter registration application that is identical in every respect to one that is already contained in the central registry of voters"), .review, 308741⟩,
  -- Pending Queue. The names of voters who have registered to vote and are waiting for certification by the registrars.
  ⟨.definition, "Pending Queue", .yes, .no, "The names of voters who have registered to vote and are waiting for certification by the registrars", [], (.fact "The names of voters who have registered to vote and are waiting for certification by the registrars"), .review, 308742⟩,
  -- Return of Votes. The printed report containing the certified city/town election results.
  ⟨.definition, "Return of Votes", .yes, .no, "The printed report containing the certified city/town election results", [], (.fact "The printed report containing the certified city/town election results"), .review, 308743⟩,
  -- Tally Sheet. The program in the Central Registry of Voters used to report election results.
  ⟨.definition, "Tally Sheet", .yes, .no, "The program in the Central Registry of Voters used to report election results", [], (.fact "The program in the Central Registry of Voters used to report election results"), .review, 308744⟩,
  -- Voter Status. The designation of a voter as active or inactive.
  ⟨.definition, "Voter Status", .yes, .no, "The designation of a voter as active or inactive", [], (.fact "The designation of a voter as active or inactive"), .review, 308745⟩
]
def art17503 : Article := ⟨17503,"950 CMR 58.02",art17503p0⟩

-- 950 CMR 58.03 https://www.mass.gov/regulations/950-CMR-5800-central-registry-of-voters
def art17504p0 : Array Rule := #[
  -- (1) The registrars shall enter into the central registry of voters, all information required to maintain and update the annual register of voters pursuant to M.G.L. c. 51.
  ⟨.duty, "The registrars", .yes, .no, "enter into the central registry of voters, all information required to maintain and update the annual register of voters pursuant to M.G.L. c. 51", [], (.fact "enter into the central registry of voters, all information required to maintain and update the annual register of voters pursuant to M.G.L. c. 51"), .review, 308746⟩,
  -- This includes, but is not limited to:
  ⟨.inclusion, "This", .yes, .no, "but is not limited to", [], (.fact "but is not limited to"), .review, 308747⟩,
  -- (a) The name, residential address, party or political designation, and effective date of registration of all registered voters in their community.
  ⟨.statement, "", .yes, .no, "(a) The name, residential address, party or political designation, and effective date of registration of all registered voters in their community.", [], (.fact "(a) The name, residential address, party or political designation, and effective date of registration of all registered voters in their community."), .nonoperative, 308748⟩,
  -- (MA REG. # 1315, Dated 6-17-16) (b) The designated agency at which the voter registered, the agency code contained on the mail-in agency form, or the type of voter registration affidavit completed by the registrant.
  ⟨.statement, "", .yes, .no, "(MA REG. # 1315, Dated 6-17-16) (b) The designated agency at which the voter registered, the agency code contained on the mail-in agency form, or the type of voter registration affidavit completed by the registrant.", [], (.fact "(MA REG. # 1315, Dated 6-17-16) (b) The designated agency at which the voter registered, the agency code contained on the mail-in agency form, or the type of voter registration affidavit completed by the registrant."), .nonoperative, 308749⟩,
  -- Types of voter registration affidavits include mail-in registration, online registration, and in- person registration.
  ⟨.inclusion, "Types of voter registration affidavits", .yes, .no, "mail-in registration, online registration, and in- person registration", [], (.fact "mail-in registration, online registration, and in- person registration"), .review, 308750⟩,
  -- (c) The name, address, and date of inactivity of all voters designated as inactive in their community.
  ⟨.statement, "", .yes, .no, "(c) The name, address, and date of inactivity of all voters designated as inactive in their community.", [], (.fact "(c) The name, address, and date of inactivity of all voters designated as inactive in their community."), .nonoperative, 308751⟩,
  -- (d) The number of voters sent confirmation mailings pursuant to M.G.L. c. 51, § 37, and the number of responses received from voters to those confirmation mailings.
  ⟨.statement, "", .yes, .no, "(d) The number of voters sent confirmation mailings pursuant to M.G.L. c. 51, § 37, and the number of responses received from voters to those confirmation mailings.", [], (.fact "(d) The number of voters sent confirmation mailings pursuant to M.G.L. c. 51, § 37, and the number of responses received from voters to those confirmation mailings."), .nonoperative, 308752⟩,
  -- (2) The registrars may correct information to the extent necessary to maintain the integrity of their records.
  ⟨.permission, "The registrars", .yes, .no, "correct information to the extent necessary to maintain the integrity of their records", [], (.fact "correct information to the extent necessary to maintain the integrity of their records"), .draft, 308753⟩,
  -- (3) The registrars shall enter into the central registry of voters all information required by M.G.L. c. 51, § 4, if collected by the municipality.
  ⟨.duty, "The registrars", (.fact "if collected by the municipality"), .no, "enter into the central registry of voters all information required by M.G.L. c. 51, § 4", [], (.fact "enter into the central registry of voters all information required by M.G.L. c. 51, § 4"), .draft, 308754⟩,
  -- (4) The registrars shall remove from the central registry of voters all voters who are no longer registered to vote in their community.
  ⟨.duty, "The registrars", .yes, .no, "remove from the central registry of voters all voters who are no longer registered to vote in their community", [], (.fact "remove from the central registry of voters all voters who are no longer registered to vote in their community"), .draft, 308755⟩,
  -- (5) The city or town clerk shall use the tally sheet module to enter state primary, presidential primary and state election results.
  ⟨.duty, "The city or town clerk", .yes, .no, "use the tally sheet module to enter state primary, presidential primary and state election results", [], (.fact "use the tally sheet module to enter state primary, presidential primary and state election results"), .review, 308756⟩
]
def art17504 : Article := ⟨17504,"950 CMR 58.03",art17504p0⟩

-- 950 CMR 58.04 https://www.mass.gov/regulations/950-CMR-5800-central-registry-of-voters
def art17505p0 : Array Rule := #[
  -- (1) The registrars shall review the pending queue of the central registry of voters during each business day.
  ⟨.duty, "The registrars", .yes, .no, "review the pending queue of the central registry of voters during each business day", [], (.fact "review the pending queue of the central registry of voters during each business day"), .draft, 308757⟩,
  -- (2) Upon receipt of a completed computer record, the registrars shall certify such record, and add the person’s name, residential address, party or political designation, and effective date of registration to the central registry of voters.
  ⟨.duty, "the registrars", (.fact "Upon receipt of a completed computer record"), .no, "certify such record, and add the person’s name, residential address, party or political designation, and effective date of registration to the central registry of voters", [], (.fact "certify such record, and add the person’s name, residential address, party or political designation, and effective date of registration to the central registry of voters"), .review, 308758⟩,
  -- (3) If the computer record is incomplete, the registrars shall treat such record as an incomplete mail-in affidavit of registration, and follow the provisions of 950 CMR 57.04(3).
  ⟨.duty, "the registrars", (.fact "If the computer record is incomplete"), .no, "treat such record as an incomplete mail-in affidavit of registration, and follow the provisions of 950 CMR 57.04(3)", [], (.fact "treat such record as an incomplete mail-in affidavit of registration, and follow the provisions of 950 CMR 57.04(3)"), .review, 308759⟩,
  -- (4) If the computer record displays an address that does not exist in the city or town and cannot be corrected by the registrars, the registrars shall reject such record.
  ⟨.ban, "", (.fact "If the computer record displays an address that does not exist in the city or town and"), .no, "be corrected by the registrars, the registrars shall reject such record", [], (.fact "be corrected by the registrars, the registrars shall reject such record"), .review, 308760⟩,
  -- (5) The registrars shall send an acknowledgment notice to each registrant upon final disposition of the computer record.
  ⟨.duty, "The registrars", (.fact "upon final disposition of the computer record"), .no, "send an acknowledgment notice to each registrant", [], (.fact "send an acknowledgment notice to each registrant"), .draft, 308761⟩,
  -- (6) Upon receipt of a duplicate registration, the registrars shall check the voter status.
  ⟨.duty, "the registrars", (.fact "Upon receipt of a duplicate registration"), .no, "check the voter status", [], (.fact "check the voter status"), .draft, 308762⟩,
  -- If the voter is inactive, he shall be restored to active status.
  ⟨.duty, "he", (.fact "If the voter is inactive"), .no, "be restored to active status", [], (.fact "be restored to active status"), .review, 308763⟩,
  -- If the voter is active, the registrars shall reject the record.
  ⟨.duty, "the registrars", (.fact "If the voter is active"), .no, "reject the record", [], (.fact "reject the record"), .draft, 308764⟩,
  -- (7) Upon receipt of a change of name, address, or party, the registrars shall make such change, subject to 950 CMR 58.04(4), and send an acknowledgment notice.
  ⟨.duty, "address, or party, the registrars", (.both (.fact "Upon receipt of a change of name") (.fact "subject to 950 CMR 58.04(4), and send an acknowledgment notice")), .no, "make such change", [], (.fact "make such change"), .review, 308765⟩
]
def art17505 : Article := ⟨17505,"950 CMR 58.04",art17505p0⟩

-- 950 CMR 58.05 https://www.mass.gov/regulations/950-CMR-5800-central-registry-of-voters
def art17506p0 : Array Rule := #[
  -- (1) The city or town clerk shall enter into the Tally Sheet all ballots cast and votes for candidates and questions, including blanks, voted on at state primaries, presidential primaries and state elections that are required to be submitted to the Secretary of the Commonwealth.
  ⟨.duty, "The city or town clerk", .yes, .no, "enter into the Tally Sheet all ballots cast and votes for candidates and questions, including blanks, voted on at state primaries, presidential primaries and state elections that are required to be submitted to the Secretary of the Commonwealth", [], (.fact "enter into the Tally Sheet all ballots cast and votes for candidates and questions, including blanks, voted on at state primaries, presidential primaries and state elections that are required to be submitted to the Secretary of the Commonwealth"), .review, 308766⟩,
  -- This shall not include the offices of ward and town committee, Martha’s Vineyard Commission, Barnstable County Assembly Delegate, and Regional School Committees.
  ⟨.ban, "This", .yes, .no, "include the offices of ward and town committee, Martha’s Vineyard Commission, Barnstable County Assembly Delegate, and Regional School Committees", [], (.fact "include the offices of ward and town committee, Martha’s Vineyard Commission, Barnstable County Assembly Delegate, and Regional School Committees"), .review, 308767⟩,
  -- (2) Results for all candidates and questions shall be entered for each precinct.
  ⟨.duty, "Results for all candidates and questions", .yes, .no, "be entered for each precinct", [], (.fact "be entered for each precinct"), .review, 308768⟩,
  -- Results shall include votes for candidates whose names are printed on the ballot, write-in candidates, questions, and blanks.
  ⟨.inclusion, "Results", .yes, .no, "votes for candidates whose names are printed on the ballot, write-in candidates, questions, and blanks", [], (.fact "votes for candidates whose names are printed on the ballot, write-in candidates, questions, and blanks"), .review, 308769⟩,
  -- (3) Once the results have been entered, the city or town clerk shall certify such results in the system and then shall print and sign the Return of Votes report, and mail such reports to the Elections Division of the Secretary of the Commonwealth.
  ⟨.duty, "Once the results have been entered, the city or town clerk", .yes, .no, "certify such results in the system and then shall print and sign the Return of Votes report, and mail such reports to the Elections Division of the Secretary of the Commonwealth", [], (.fact "certify such results in the system and then shall print and sign the Return of Votes report, and mail such reports to the Elections Division of the Secretary of the Commonwealth"), .review, 308770⟩,
  -- (a) After a state primary or a presidential primary, such results shall be certified in the system and the Return of Votes report signed and postmarked no later than the fourth day after the primary.
  ⟨.duty, "such results", (.fact "After a state primary or a presidential primary"), .no, "be certified in the system and the Return of Votes report signed and postmarked no later than the fourth day after the primary", [], (.fact "be certified in the system and the Return of Votes report signed and postmarked no later than the fourth day after the primary"), .review, 308771⟩,
  -- (b) After a state election, such results shall be certified in the system and the Return of Votes report signed and postmarked no later than the 15th day after the election.
  ⟨.duty, "such results", (.fact "After a state election"), .no, "be certified in the system and the Return of Votes report signed and postmarked no later than the 15th day after the election", [], (.fact "be certified in the system and the Return of Votes report signed and postmarked no later than the 15th day after the election"), .review, 308772⟩,
  -- (4) Once the results have been certified in the system by the election official, they can only be amended by a written statement signed by the election official and submitted to the Elections Division of the Secretary of the Commonwealth.
  ⟨.statement, "", .yes, .no, "(4) Once the results have been certified in the system by the election official, they can only be amended by a written statement signed by the election official and submitted to the Elections Division of the Secretary of the Commonwealth.", [], (.fact "(4) Once the results have been certified in the system by the election official, they can only be amended by a written statement signed by the election official and submitted to the Elections Division of the Secretary of the Commonwealth."), .nonoperative, 308773⟩,
  -- REGULATORY AUTHORITY 950 CMR 58.00: M.G.L. c. 51, § 47C.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 950 CMR 58.00: M.G.L. c. 51, § 47C.", [], (.fact "REGULATORY AUTHORITY 950 CMR 58.00: M.G.L. c. 51, § 47C."), .nonoperative, 308774⟩
]
def art17506 : Article := ⟨17506,"950 CMR 58.05",art17506p0⟩

-- 950 CMR 59.01 https://www.mass.gov/regulations/950-CMR-5900-state-ballot-law-commission-adjudicatory-proceedings
def art17507p0 : Array Rule := #[
  -- (1) Scope and Authority. 950 CMR 59.00 governs adjudicatory proceedings before the State Ballot Law Commission.
  ⟨.scope, "Scope and Authority. 950 CMR 59.00", .yes, .no, "adjudicatory proceedings before the State Ballot Law Commission", [], (.fact "adjudicatory proceedings before the State Ballot Law Commission"), .review, 308775⟩,
  -- 950 CMR 59.00 is promulgated under authority of M.G.L. c. 55B, § 4 and is in conformance with the provisions of M.G.
  ⟨.statement, "", .yes, .no, "950 CMR 59.00 is promulgated under authority of M.G.L. c. 55B, § 4 and is in conformance with the provisions of M.G.", [], (.fact "950 CMR 59.00 is promulgated under authority of M.G.L. c. 55B, § 4 and is in conformance with the provisions of M.G."), .nonoperative, 308776⟩,
  -- L. c. 30A. (2) Construction. 950 CMR 59.00 shall be construed to secure a just and speedy determination for every proceeding before the State Ballot Law Commission.
  ⟨.construction, "L. c. 30A. (2) Construction. 950 CMR 59.00", .yes, .no, "shall be construed to secure a just and speedy determination for every proceeding before the State Ballot Law Commission", [], (.fact "shall be construed to secure a just and speedy determination for every proceeding before the State Ballot Law Commission"), .review, 308777⟩,
  -- (3) Definitions. Terms used in 950 CMR 59.00 shall have the meanings provided in M.G.L. c. 50, § 1 and as follows: Adjudicatory Proceedings.
  ⟨.duty, "Definitions. Terms used in 950 CMR 59.00", .yes, .no, "have the meanings provided in M.G.L. c. 50, § 1 and as follows: Adjudicatory Proceedings", [], (.fact "have the meanings provided in M.G.L. c. 50, § 1 and as follows: Adjudicatory Proceedings"), .review, 308778⟩,
  -- Proceedings before the State Ballot Law Commission regarding matters brought before it in accordance with the provisions of M.G.L. c. 55B.
  ⟨.statement, "", .yes, .no, "Proceedings before the State Ballot Law Commission regarding matters brought before it in accordance with the provisions of M.G.L. c. 55B.", [], (.fact "Proceedings before the State Ballot Law Commission regarding matters brought before it in accordance with the provisions of M.G.L. c. 55B."), .nonoperative, 308779⟩,
  -- Authorized Representative. An attorney, legal guardian or other person authorized by a party to represent him in the adjudicatory proceeding.
  ⟨.definition, "Authorized Representative", .yes, .no, "An attorney, legal guardian or other person authorized by a party to represent him in the adjudicatory proceeding", [], (.fact "An attorney, legal guardian or other person authorized by a party to represent him in the adjudicatory proceeding"), .review, 308780⟩,
  -- Commission The State Ballot Law Commission.
  ⟨.statement, "", .yes, .no, "Commission The State Ballot Law Commission.", [], (.fact "Commission The State Ballot Law Commission."), .nonoperative, 308781⟩,
  -- Commissioner. A member of the State Ballot Law Commission.
  ⟨.definition, "Commissioner", .yes, .no, "A member of the State Ballot Law Commission", [], (.fact "A member of the State Ballot Law Commission"), .review, 308782⟩,
  -- Objection. A challenge made to the legality, validity, completeness and accuracy of all nomination papers and actions required by law to give candidates access to a state ballot or to place an initiative or referendum on the ballot and any other matter within the jurisdiction of the Commission as contained in M.G.L. c. 55B.
  ⟨.definition, "Objection", .yes, .no, "A challenge made to the legality, validity, completeness and accuracy of all nomination papers and actions required by law to give candidates access to a state ballot or to place an initiative or referendum on the ballot and any other matter within the jurisdiction of the Commission as contained in M.G.L. c. 55B", [], (.fact "A challenge made to the legality, validity, completeness and accuracy of all nomination papers and actions required by law to give candidates access to a state ballot or to place an initiative or referendum on the ballot and any other matter within the jurisdiction of the Commission as contained in M.G.L. c. 55B"), .review, 308783⟩,
  -- Objector. A person who initiates the adjudicatory proceeding by filing an objection.
  ⟨.definition, "Objector", .yes, .no, "A person who initiates the adjudicatory proceeding by filing an objection", [], (.fact "A person who initiates the adjudicatory proceeding by filing an objection"), .review, 308784⟩,
  -- Papers. All written communications filed in an adjudicatory proceeding, including objections, motions, pleadings and other documents.
  ⟨.statement, "", .yes, .no, "Papers. All written communications filed in an adjudicatory proceeding, including objections, motions, pleadings and other documents.", [], (.fact "Papers. All written communications filed in an adjudicatory proceeding, including objections, motions, pleadings and other documents."), .nonoperative, 308785⟩,
  -- Party. (a) The specifically named person whose legal rights, duties or privileges are being determined in the adjudicatory proceeding;
  ⟨.statement, "", .yes, .no, "Party. (a) The specifically named person whose legal rights, duties or privileges are being determined in the adjudicatory proceeding;", [], (.fact "Party. (a) The specifically named person whose legal rights, duties or privileges are being determined in the adjudicatory proceeding;"), .nonoperative, 308786⟩,
  -- (b) any other person who as a matter of constitutional right or by any other provision of the General Laws is entitled to participate fully in the proceeding;
  ⟨.right, "any other person", (.fact "who as a matter of constitutional right or by any other provision of the General Laws"), .no, "participate fully in the proceeding", [], (.fact "participate fully in the proceeding"), .review, 308787⟩,
  -- (c) or any person allowed by the Commission to intervene;
  ⟨.statement, "", .yes, .no, "(c) or any person allowed by the Commission to intervene;", [], (.fact "(c) or any person allowed by the Commission to intervene;"), .nonoperative, 308788⟩,
  -- (d) the objector, the respondent, all other candidates for the office (but at a primary for nomination);
  ⟨.statement, "", .yes, .no, "(d) the objector, the respondent, all other candidates for the office (but at a primary for nomination);", [], (.fact "(d) the objector, the respondent, all other candidates for the office (but at a primary for nomination);"), .nonoperative, 308789⟩,
  -- and (e) the state committee of any affected political party.
  ⟨.statement, "", .yes, .no, "and (e) the state committee of any affected political party.", [], (.fact "and (e) the state committee of any affected political party."), .nonoperative, 308790⟩,
  -- Person. An individual, the first ten signers of a state initiative or referendum petition, the state committee of a political party or any other legal entity.
  ⟨.definition, "Person", .yes, .no, "An individual, the first ten signers of a state initiative or referendum petition, the state committee of a political party or any other legal entity", [], (.fact "An individual, the first ten signers of a state initiative or referendum petition, the state committee of a political party or any other legal entity"), .review, 308791⟩,
  -- Presiding Officer. The Chairman of the State Ballot Law Commission.
  ⟨.definition, "Presiding Officer", .yes, .no, "The Chairman of the State Ballot Law Commission", [], (.fact "The Chairman of the State Ballot Law Commission"), .review, 308792⟩,
  -- (MA REG. # 1315, Dated 6-17-16) Respondent.
  ⟨.statement, "", .yes, .no, "(MA REG. # 1315, Dated 6-17-16) Respondent.", [], (.fact "(MA REG. # 1315, Dated 6-17-16) Respondent."), .nonoperative, 308793⟩,
  -- (a) A candidate whose nomination is objected to;
  ⟨.statement, "", .yes, .no, "(a) A candidate whose nomination is objected to;", [], (.fact "(a) A candidate whose nomination is objected to;"), .nonoperative, 308794⟩,
  -- (b) The first ten signers of a state initiative or referendum petition which is objected to;
  ⟨.statement, "", .yes, .no, "(b) The first ten signers of a state initiative or referendum petition which is objected to;", [], (.fact "(b) The first ten signers of a state initiative or referendum petition which is objected to;"), .nonoperative, 308795⟩,
  -- and (c) Any other person against whom an objection is filed.
  ⟨.statement, "", .yes, .no, "and (c) Any other person against whom an objection is filed.", [], (.fact "and (c) Any other person against whom an objection is filed."), .nonoperative, 308796⟩,
  -- Secretary. The Secretary means the Elections Division of the Office of Secretary of the Commonwealth.
  ⟨.definition, "Secretary. The Secretary", .yes, .no, "the Elections Division of the Office of Secretary of the Commonwealth", [], (.fact "the Elections Division of the Office of Secretary of the Commonwealth"), .review, 308797⟩,
  -- (4) Computation of Time. (a) As provided in M.G.L. c. 50, § 4, in computing time periods, Saturdays, Sundays and holidays shall generally be included, unless the term “weekday” is used;
  ⟨.duty, "Computation of Time. (a) As provided in M.G.L. c. 50, § 4, in computing time periods, Saturdays, Sundays and holidays", .yes, (.fact "unless the term “weekday” is used"), "generally be included", [], (.fact "generally be included"), .review, 308798⟩
]
def art17507p1 : Array Rule := #[
  -- but when the last day for performing an act is a Saturday, Sunday or holiday, the next weekday shall be considered the last day instead.
  ⟨.construction, "but Sunday or holiday, the next weekday", (.fact "when the last day for performing an act is a Saturday"), .no, "be considered the last day instead", [], (.fact "be considered the last day instead"), .review, 308799⟩,
  -- (b) Notice is given by the Commission and service is made by mail whenever the paper is deposited in the United States mail, properly addressed and postage paid.
  ⟨.procedure, "Notice is given by the Commission and service", (.fact "whenever the paper is deposited in the United States mail, properly addressed and postage paid"), .no, "mail", [], (.fact "mail"), .review, 308800⟩,
  -- (c) A paper is filed with the Commission whenever it is received in the office of the Secretary.
  ⟨.statement, "", .yes, .no, "(c) A paper is filed with the Commission whenever it is received in the office of the Secretary.", [], (.fact "(c) A paper is filed with the Commission whenever it is received in the office of the Secretary."), .nonoperative, 308801⟩,
  -- (5) Secretary of the Commission. A member of the Elections Division or designee, as determined by the Secretary of the Commonwealth, shall serve as secretary to the Commission.
  ⟨.duty, "Secretary of the Commission. A member of the Elections Division or designee, as determined by the Secretary of the Commonwealth", .yes, .no, "serve as secretary to the Commission", [], (.fact "serve as secretary to the Commission"), .review, 308802⟩,
  -- The Secretary shall transmit all required notices and maintain the files of the Commission.
  ⟨.duty, "The Secretary", .yes, .no, "transmit all required notices and maintain the files of the Commission", [], (.both (.fact "transmit all required notices") (.fact "maintain the files of the Commission")), .draft, 308803⟩
]
def art17507 : Article := ⟨17507,"950 CMR 59.01",(art17507p0 ++ art17507p1)⟩

-- 950 CMR 59.02 https://www.mass.gov/regulations/950-CMR-5900-state-ballot-law-commission-adjudicatory-proceedings
def art17508p0 : Array Rule := #[
  -- (1) Jurisdiction. (a) The Commission has jurisdiction over the following objections: 1.
  ⟨.statement, "", .yes, .no, "(1) Jurisdiction. (a) The Commission has jurisdiction over the following objections: 1.", [], (.fact "(1) Jurisdiction. (a) The Commission has jurisdiction over the following objections: 1."), .nonoperative, 308804⟩,
  -- Objections to state nominations, under M.G.L. c. 55B, § 4;
  ⟨.statement, "", .yes, .no, "Objections to state nominations, under M.G.L. c. 55B, § 4;", [], (.fact "Objections to state nominations, under M.G.L. c. 55B, § 4;"), .nonoperative, 308805⟩,
  -- 2. Objections to signatures on state initiative and referendum petitions under M.G.L. c. 55B, § 4;
  ⟨.statement, "", .yes, .no, "2. Objections to signatures on state initiative and referendum petitions under M.G.L. c. 55B, § 4;", [], (.fact "2. Objections to signatures on state initiative and referendum petitions under M.G.L. c. 55B, § 4;"), .nonoperative, 308806⟩,
  -- and 3. Any other objections over which it has jurisdiction by law.
  ⟨.statement, "", .yes, .no, "and 3. Any other objections over which it has jurisdiction by law.", [], (.fact "and 3. Any other objections over which it has jurisdiction by law."), .nonoperative, 308807⟩,
  -- (b) The Commission has no jurisdiction over matters concerning state ballot questions other than initiative and referendum petitions, concerning city or town nominations or ballot questions or concerning the content of state ballots, including ballot statements and ordering of candidates’ names.
  ⟨.statement, "", .yes, .no, "(b) The Commission has no jurisdiction over matters concerning state ballot questions other than initiative and referendum petitions, concerning city or town nominations or ballot questions or concerning the content of state ballots, including ballot statements and ordering of candidates’ names.", [], (.fact "(b) The Commission has no jurisdiction over matters concerning state ballot questions other than initiative and referendum petitions, concerning city or town nominations or ballot questions or concerning the content of state ballots, including ballot statements and ordering of candidates’ names."), .nonoperative, 308808⟩,
  -- The Commission also has no jurisdiction over nominations or petitions which are not in apparent conformity with law, have accordingly been invalidated by the Secretary, and thus now are seeking access to the ballot.
  ⟨.statement, "", .yes, .no, "The Commission also has no jurisdiction over nominations or petitions which are not in apparent conformity with law, have accordingly been invalidated by the Secretary, and thus now are seeking access to the ballot.", [], (.fact "The Commission also has no jurisdiction over nominations or petitions which are not in apparent conformity with law, have accordingly been invalidated by the Secretary, and thus now are seeking access to the ballot."), .nonoperative, 308809⟩,
  -- (2) Standing. Any registered voter in the appropriate district may file an objection with the Secretary, which objection must include the objector’s voting address as indicated on the current annual register of voters.
  ⟨.permission, "Standing. Any registered voter in the appropriate district", .yes, .no, "file an objection with the Secretary, which objection must include the objector’s voting address as indicated on the current annual register of voters", [], (.fact "file an objection with the Secretary, which objection must include the objector’s voting address as indicated on the current annual register of voters"), .review, 308810⟩,
  -- The objection must be accompanied by a $25 filing fee, which shall be refunded only if the Commission declines jurisdiction of the objection.
  ⟨.duty, "The objection", (.fact "only if the Commission declines jurisdiction of the objection"), .no, "be accompanied by a $25 filing fee, which shall be refunded", [], (.fact "be accompanied by a $25 filing fee, which shall be refunded"), .review, 308811⟩,
  -- The objection must also be accompanied by a certificate of voter registration in substantially the form prescribed by M.G.L. c. 55B, § 5.
  ⟨.duty, "The objection", .yes, .no, "also be accompanied by a certificate of voter registration in substantially the form prescribed by M.G.L. c. 55B, § 5", [], (.fact "also be accompanied by a certificate of voter registration in substantially the form prescribed by M.G.L. c. 55B, § 5"), .draft, 308812⟩,
  -- (3) Time of Filing Objection. An objection must be filed at or before 5:00 P.M. of:
  ⟨.duty, "Time of Filing Objection. An objection", .yes, .no, "be filed at or before 5:00 P.M. of", [], (.fact "be filed at or before 5:00 P.M. of"), .review, 308813⟩,
  -- (a) the third day after the last day to file nomination papers or certificates of nomination with the state secretary;
  ⟨.statement, "", .yes, .no, "(a) the third day after the last day to file nomination papers or certificates of nomination with the state secretary;", [], (.fact "(a) the third day after the last day to file nomination papers or certificates of nomination with the state secretary;"), .nonoperative, 308814⟩,
  -- (b) the 30th day after the last day to file state initiative or referendum petitions with the state secretary;
  ⟨.statement, "", .yes, .no, "(b) the 30th day after the last day to file state initiative or referendum petitions with the state secretary;", [], (.fact "(b) the 30th day after the last day to file state initiative or referendum petitions with the state secretary;"), .nonoperative, 308815⟩,
  -- (c) the seventh day after the last day to file supplemental signatures necessary to place a state initiative questions on the ballot after rejections by the general court;
  ⟨.statement, "", .yes, .no, "(c) the seventh day after the last day to file supplemental signatures necessary to place a state initiative questions on the ballot after rejections by the general court;", [], (.fact "(c) the seventh day after the last day to file supplemental signatures necessary to place a state initiative questions on the ballot after rejections by the general court;"), .nonoperative, 308816⟩,
  -- (d) the sixth day after a state primary;
  ⟨.statement, "", .yes, .no, "(d) the sixth day after a state primary;", [], (.fact "(d) the sixth day after a state primary;"), .nonoperative, 308817⟩,
  -- (4) Notice. (a) Not later than the day after an objection is filed, the objector shall mail a copy of the objection to the respondent by registered or certified mail, return receipt requested.
  ⟨.duty, "Notice. (a) Not later than the day after an objection is filed, the objector", .yes, .no, "mail a copy of the objection to the respondent by registered or certified mail, return receipt requested", [], (.fact "mail a copy of the objection to the respondent by registered or certified mail, return receipt requested"), .review, 308818⟩,
  -- (b) The Secretary shall give written notice to all parties by registered or certified mail, return receipt requested.
  ⟨.duty, "The Secretary", .yes, .no, "give written notice to all parties by registered or certified mail, return receipt requested", [], (.fact "give written notice to all parties by registered or certified mail, return receipt requested"), .review, 308819⟩,
  -- The notice shall contain a copy of the objection, the date, time, and place of the hearing, and a summary of commission procedures.
  ⟨.duty, "The notice", .yes, .no, "contain a copy of the objection, the date, time, and place of the hearing, and a summary of commission procedures", [], (.fact "contain a copy of the objection, the date, time, and place of the hearing, and a summary of commission procedures"), .review, 308820⟩,
  -- In addition, the Secretary shall make a reasonable effort to notify all parties by telephone or email at once.
  ⟨.duty, "In addition, the Secretary", .yes, .no, "make a reasonable effort to notify all parties by telephone or email at once", [], (.fact "make a reasonable effort to notify all parties by telephone or email at once"), .review, 308821⟩,
  -- The written notice must be given not later than 5:00 P.M. of: 1.
  ⟨.duty, "The written notice", .yes, .no, "be given not later than 5:00 P.M. of: 1", [], (.fact "be given not later than 5:00 P.M. of: 1"), .review, 308822⟩,
  -- The Wednesday after the last day to file objections to nomination papers or certificates of nomination for regular elections, or state initiative or referendum petitions;
  ⟨.statement, "", .yes, .no, "The Wednesday after the last day to file objections to nomination papers or certificates of nomination for regular elections, or state initiative or referendum petitions;", [], (.fact "The Wednesday after the last day to file objections to nomination papers or certificates of nomination for regular elections, or state initiative or referendum petitions;"), .nonoperative, 308823⟩,
  -- 2. The Friday after the last day to file objections to supplemental signatures necessary to place a state initiative question on the ballot after rejection by the general court;
  ⟨.statement, "", .yes, .no, "2. The Friday after the last day to file objections to supplemental signatures necessary to place a state initiative question on the ballot after rejection by the general court;", [], (.fact "2. The Friday after the last day to file objections to supplemental signatures necessary to place a state initiative question on the ballot after rejection by the general court;"), .nonoperative, 308824⟩,
  -- 3. The Tuesday after the last day to file objections to nominations made by regular state primaries.
  ⟨.statement, "", .yes, .no, "3. The Tuesday after the last day to file objections to nominations made by regular state primaries.", [], (.fact "3. The Tuesday after the last day to file objections to nominations made by regular state primaries."), .nonoperative, 308825⟩,
  -- (c) Any person that does not file an appearance at or before the first hearing in the proceeding shall not become a party until that person files an appearance.
  ⟨.ban, "Any person", (.fact "that does not file an appearance at or before the first hearing in the proceeding"), .no, "become a party until that person files an appearance", [], (.fact "become a party until that person files an appearance"), .review, 308826⟩,
  -- (d) The date of the hearing contained in the Secretary’s notice may be the dated of an assignment session, at which the Commission may dispose of preliminary matters and continue the hearing to a later date.
  ⟨.permission, "The date of the hearing contained in the Secretary’s notice", .yes, .no, "be the dated of an assignment session, at which the Commission may dispose of preliminary matters and continue the hearing to a later date", [], (.fact "be the dated of an assignment session, at which the Commission may dispose of preliminary matters and continue the hearing to a later date"), .review, 308827⟩
]
def art17508p1 : Array Rule := #[
  -- (5) Withdrawal of Objection. The objector may withdraw an objection at any time by filing a notice in writing with the Secretary.
  ⟨.permission, "Withdrawal of Objection. The objector", .yes, .no, "withdraw an objection at any time by filing a notice in writing with the Secretary", [], (.fact "withdraw an objection at any time by filing a notice in writing with the Secretary"), .review, 308828⟩,
  -- The filing fee shall not be refunded.
  ⟨.ban, "The filing fee", .yes, .no, "be refunded", [], (.fact "be refunded"), .review, 308829⟩,
  -- (6) Hearing. The hearing on an objection shall not be held before:
  ⟨.ban, "Hearing. The hearing on an objection", .yes, .no, "be held before", [], (.fact "be held before"), .review, 308830⟩,
  -- (a) The second Monday after the last day to file objections to certificates of nomination, nomination papers, or state initiative or referendum petitions, except for nomination for special state primaries and elections;
  ⟨.statement, "", .yes, .no, "(a) The second Monday after the last day to file objections to certificates of nomination, nomination papers, or state initiative or referendum petitions, except for nomination for special state primaries and elections;", [], (.fact "(a) The second Monday after the last day to file objections to certificates of nomination, nomination papers, or state initiative or referendum petitions, except for nomination for special state primaries and elections;"), .nonoperative, 308831⟩,
  -- (b) The Wednesday after the last day to file objections to supplemental signatures necessary to place a state initiative question on the ballot after rejection by the general court;
  ⟨.statement, "", .yes, .no, "(b) The Wednesday after the last day to file objections to supplemental signatures necessary to place a state initiative question on the ballot after rejection by the general court;", [], (.fact "(b) The Wednesday after the last day to file objections to supplemental signatures necessary to place a state initiative question on the ballot after rejection by the general court;"), .nonoperative, 308832⟩,
  -- (c) The Monday after the last day to file objections to nominations made by state primaries, except for special state primaries.
  ⟨.statement, "", .yes, .no, "(c) The Monday after the last day to file objections to nominations made by state primaries, except for special state primaries.", [], (.fact "(c) The Monday after the last day to file objections to nominations made by state primaries, except for special state primaries."), .nonoperative, 308833⟩,
  -- (7) Representation. (a) Appearance.
  ⟨.statement, "", .yes, .no, "(7) Representation. (a) Appearance.", [], (.fact "(7) Representation. (a) Appearance."), .nonoperative, 308834⟩,
  -- An individual may appear in his own behalf.
  ⟨.permission, "An individual", .yes, .no, "appear in his own behalf", [], (.fact "appear in his own behalf"), .draft, 308835⟩,
  -- Any party in an adjudicatory proceeding shall have the right to be represented and advised by an attorney licensed to practice in Massachusetts.
  ⟨.duty, "Any party in an adjudicatory proceeding", .yes, .no, "have the right to be represented and advised by an attorney licensed to practice in Massachusetts", [], (.fact "have the right to be represented and advised by an attorney licensed to practice in Massachusetts"), .review, 308836⟩,
  -- Any party in an adjudicatory proceeding shall have the right to be accompanied, represented, and advised by an authorized representative.
  ⟨.duty, "Any party in an adjudicatory proceeding", .yes, .no, "have the right to be accompanied, represented, and advised by an authorized representative", [], (.fact "have the right to be accompanied, represented, and advised by an authorized representative"), .review, 308837⟩,
  -- (b) Notice of Appearance. An appearance shall be made in every adjudicatory proceeding by filing a written notice with the Commission or presiding officer.
  ⟨.duty, "Notice of Appearance. An appearance", .yes, .no, "be made in every adjudicatory proceeding by filing a written notice with the Commission or presiding officer", [], (.fact "be made in every adjudicatory proceeding by filing a written notice with the Commission or presiding officer"), .review, 308838⟩,
  -- Such notice shall contain the name, address and telephone number of the authorized representative.
  ⟨.duty, "Such notice", .yes, .no, "contain the name, address and telephone number of the authorized representative", [], (.fact "contain the name, address and telephone number of the authorized representative"), .review, 308839⟩,
  -- (8) Time. (a) Timely Filing. Papers required or permitted to be filed under 950 CMR 59.00 or any provision of the applicable law must be filed at the Commission or with the Secretary within the time limits for such filing as are set by 950 CMR 59.00 or other provision of law.
  ⟨.duty, "Time. (a) Timely Filing. Papers required or permitted to be filed under 950 CMR 59.00 or any provision of the applicable law", .yes, .no, "be filed at the Commission or with the Secretary within the time limits for such filing as are set by 950 CMR 59.00 or other provision of law", [], (.fact "be filed at the Commission or with the Secretary within the time limits for such filing as are set by 950 CMR 59.00 or other provision of law"), .review, 308840⟩,
  -- (b) Papers filed in the following manner shall be deemed to be filed as set forth in 950 CMR 59.02(8)1. through 3.: 1.
  ⟨.construction, "Papers filed in the following manner", .yes, .no, "shall be deemed to be filed as set forth in 950 CMR 59.02(8)1. through 3.: 1", [], (.fact "shall be deemed to be filed as set forth in 950 CMR 59.02(8)1. through 3.: 1"), .review, 308841⟩,
  -- Hand-delivery During Business Hours: By hand-delivery during regular business hours shall be deemed filed on the day delivered.
  ⟨.construction, "Hand-delivery During Business Hours: By hand-delivery during regular business hours", .yes, .no, "shall be deemed filed on the day delivered", [], (.fact "shall be deemed filed on the day delivered"), .review, 308842⟩,
  -- 2. Hand-delivery During Non-business Hours: By hand-delivery during non-business hours shall be deemed filed on the next regular business day.
  ⟨.construction, "2. Hand-delivery During Non-business Hours: By hand-delivery during non-business hours", .yes, .no, "shall be deemed filed on the next regular business day", [], (.fact "shall be deemed filed on the next regular business day"), .review, 308843⟩,
  -- 3. Mailing: By placing in U.S. Mail shall be deemed filed when received by the Secretary.
  ⟨.construction, "3. Mailing: By placing in U.S. Mail", (.fact "when received by the Secretary"), .no, "shall be deemed filed", [], (.fact "shall be deemed filed"), .review, 308844⟩,
  -- (c) All papers shall show the date received by the Commission and the Commission shall cooperate in giving date receipts to persons filing papers by hand-delivery.
  ⟨.duty, "All papers", .yes, .no, "show the date received by the Commission and the Commission shall cooperate in giving date receipts to persons filing papers by hand-delivery", [], (.fact "show the date received by the Commission and the Commission shall cooperate in giving date receipts to persons filing papers by hand-delivery"), .review, 308845⟩,
  -- (d) Extension of Time. It shall be within the discretion of the Commission or presiding officer, for good cause shown, to extend any time limit contained in 950 CMR 59.02(8).
  ⟨.duty, "Extension of Time. It", .yes, .no, "be within the discretion of the Commission or presiding officer, for good cause shown, to extend any time limit contained in 950 CMR 59.02(8)", [], (.fact "be within the discretion of the Commission or presiding officer, for good cause shown, to extend any time limit contained in 950 CMR 59.02(8)"), .review, 308846⟩,
  -- All requests for extensions of time shall be made by motion before the expiration of the original or previously extended time period.
  ⟨.duty, "All requests for extensions of time", .yes, .no, "be made by motion before the expiration of the original or previously extended time period", [], (.fact "be made by motion before the expiration of the original or previously extended time period"), .review, 308847⟩,
  -- The filing of such motion shall toll the time period sought to be extended until the Commission or presiding officer acts on the motion.
  ⟨.duty, "The filing of such motion", .yes, .no, "toll the time period sought to be extended until the Commission or presiding officer acts on the motion", [], (.fact "toll the time period sought to be extended until the Commission or presiding officer acts on the motion"), .review, 308848⟩,
  -- This division shall not apply to any limitation of time prescribed by the Massachusetts General Laws.
  ⟨.exceptionRule, "This division", .yes, .no, "to any limitation of time prescribed by the Massachusetts General Laws", [], (.fact "to any limitation of time prescribed by the Massachusetts General Laws"), .draft, 308849⟩,
  -- (9) Filings Generally. (a) Title. Papers filed with the Commission shall state the docket number, if any, the title of the proceeding, the name of the person on whose behalf the filing is made and the name of the person whose action is complained of.
  ⟨.duty, "Filings Generally. (a) Title. Papers filed with the Commission", (.fact "if any, the title of the proceeding, the name of the person on whose behalf the filing is made and the name of the person whose action is complained of"), .no, "state the docket number", [], (.fact "state the docket number"), .review, 308850⟩,
  -- (b) Signatures. Papers filed with the Commission shall be signed and dated by the party on whose behalf the filing is made or by party’s authorized representative and shall state the address and telephone number of such party or authorized representative.
  ⟨.duty, "Signatures. Papers filed with the Commission", .yes, .no, "be signed and dated by the party on whose behalf the filing is made or by party’s authorized representative and shall state the address and telephone number of such party or authorized representative", [], (.both (.fact "be signed and dated by the party on whose behalf the filing is made or by party’s authorized representative") (.fact "state the address and telephone number of such party or authorized representative")), .review, 308851⟩
]
def art17508p2 : Array Rule := #[
  -- This signature constitutes a certification by the signer that he has read the document and knows the content thereof, that it is not interposed for delay and that if the document has been signed by an authorized representative that he has full power and authority to do so.
  ⟨.statement, "", .yes, .no, "This signature constitutes a certification by the signer that he has read the document and knows the content thereof, that it is not interposed for delay and that if the document has been signed by an authorized representative that he has full power and authority to do so.", [], (.fact "This signature constitutes a certification by the signer that he has read the document and knows the content thereof, that it is not interposed for delay and that if the document has been signed by an authorized representative that he has full power and authority to do so."), .nonoperative, 308852⟩,
  -- (c) Form. 1. Size and Printing Requirement.
  ⟨.statement, "", .yes, .no, "(c) Form. 1. Size and Printing Requirement.", [], (.fact "(c) Form. 1. Size and Printing Requirement."), .nonoperative, 308853⟩,
  -- All papers, except those submittals and documents which are kept in a larger format during the ordinary course of a party’s business, shall be hand-printed or typewritten on paper eight to 8½ inches wide, by ten to 11 inches long, with left-hand margins not less than 1½ inches wide and other margins not less than one inch.
  ⟨.duty, "All papers", .yes, (.fact "except those submittals and documents which are kept in a larger format during the ordinary course of a party’s business"), "be hand-printed or typewritten on paper eight to 8½ inches wide, by ten to 11 inches long, with left-hand margins not less than 1½ inches wide and other margins not less than one inch", [], (.fact "be hand-printed or typewritten on paper eight to 8½ inches wide, by ten to 11 inches long, with left-hand margins not less than 1½ inches wide and other margins not less than one inch"), .review, 308854⟩,
  -- The impression shall be on only one side of the page, unless there are more than four pages, and shall be double-spaced except that quotations in excess of three lines shall be single-spaced and indented.
  ⟨.duty, "The impression", .yes, (.fact "unless there are more than four pages, and shall be double-spaced except that quotations in excess of three lines shall be single-spaced and indented"), "be on only one side of the page", [], (.fact "be on only one side of the page"), .review, 308855⟩,
  -- Mimeographed, multi-graphed, photo and digital duplicated papers will be accepted as hand-printed or typewritten.
  ⟨.procedure, "Mimeographed, multi-graphed, photo and digital duplicated papers", .yes, .no, "be accepted as hand-printed or typewritten", [], (.fact "be accepted as hand-printed or typewritten"), .review, 308856⟩,
  -- All papers shall be clear and legible.
  ⟨.duty, "All papers", .yes, .no, "be clear and legible", [], (.fact "be clear and legible"), .review, 308857⟩,
  -- Commission Forms. The Commission may provide forms to be used by the parties.
  ⟨.permission, "Commission Forms. The Commission", .yes, .no, "provide forms to be used by the parties", [], (.fact "provide forms to be used by the parties"), .review, 308858⟩,
  -- (d) Copies. The original of all papers shall be filed together with such number of additional copies as the Commission or statute may require.
  ⟨.duty, "Copies. The original of all papers", .yes, .no, "be filed together with such number of additional copies as the Commission or statute may require", [], (.fact "be filed together with such number of additional copies as the Commission or statute may require"), .review, 308859⟩,
  -- (10) Service. Simultaneously with the filing of any and all paper with the Commission, the party filing such papers shall send a copy thereof to all other parties to the proceedings, by delivery in hand, or by United States mail, postage prepaid, properly addressed.
  ⟨.duty, "Service. Simultaneously with the filing of any and all paper with the Commission, the party filing such papers", .yes, .no, "send a copy thereof to all other parties to the proceedings, by delivery in hand, or by United States mail, postage prepaid, properly addressed", [], (.fact "send a copy thereof to all other parties to the proceedings, by delivery in hand, or by United States mail, postage prepaid, properly addressed"), .review, 308860⟩,
  -- If the party is represented by an authorized representative, service on authorized representative constitutes service on the party.
  ⟨.statement, "", .yes, .no, "If the party is represented by an authorized representative, service on authorized representative constitutes service on the party.", [], (.fact "If the party is represented by an authorized representative, service on authorized representative constitutes service on the party."), .nonoperative, 308861⟩,
  -- Under M.G.L. c. 55B, § 5 and 950 CMR § 59.02(4)(a), an objection need not be mailed until the day after filing, and the certificate of service may so specify.
  ⟨.permission, "Under M.G.L. c. 55B, § 5 and 950 CMR § 59.02(4)(a), an objection need not be mailed until the day after filing, and the certificate of service", .yes, .no, "so specify", [], (.fact "so specify"), .review, 308862⟩,
  -- All papers filed with the Commission shall be accompanied by a statement signed under the pains and penalty of perjury that copies have been sent specifying the mode of service, date the party to whom sent, the party’s address, and address of service.
  ⟨.duty, "All papers filed with the Commission", .yes, .no, "be accompanied by a statement signed under the pains and penalty of perjury that copies have been sent specifying the mode of service, date the party to whom sent, the party’s address, and address of service", [], (.fact "be accompanied by a statement signed under the pains and penalty of perjury that copies have been sent specifying the mode of service, date the party to whom sent, the party’s address, and address of service"), .review, 308863⟩,
  -- Failure to comply with 950 CMR 59.02(10) shall be ground for refusal the Commission to accept papers for filing.
  ⟨.duty, "Failure to comply with 950 CMR 59.02(10)", .yes, .no, "be ground for refusal the Commission to accept papers for filing", [], (.fact "be ground for refusal the Commission to accept papers for filing"), .review, 308864⟩
]
def art17508 : Article := ⟨17508,"950 CMR 59.02",(art17508p0 ++ (art17508p1 ++ art17508p2))⟩

-- 950 CMR 59.03 https://www.mass.gov/regulations/950-CMR-5900-state-ballot-law-commission-adjudicatory-proceedings
def art17509p0 : Array Rule := #[
  -- (1) Initiation of Formal Adjudicatory Proceedings.
  ⟨.statement, "", .yes, .no, "(1) Initiation of Formal Adjudicatory Proceedings.", [], (.fact "(1) Initiation of Formal Adjudicatory Proceedings."), .nonoperative, 308865⟩,
  -- (a) Claim for Adjudicatory Hearing.
  ⟨.statement, "", .yes, .no, "(a) Claim for Adjudicatory Hearing.", [], (.fact "(a) Claim for Adjudicatory Hearing."), .nonoperative, 308866⟩,
  -- Any person having a right to initiate an adjudicatory proceeding shall commence such action by filing an objection.
  ⟨.duty, "Any person having a right to initiate an adjudicatory proceeding", .yes, .no, "commence such action by filing an objection", [], (.fact "commence such action by filing an objection"), .draft, 308867⟩,
  -- Such objection shall be filed with the Secretarywithin the time prescribed bythe applicable provision of law or regulation.
  ⟨.duty, "Such objection", .yes, .no, "be filed with the Secretarywithin the time prescribed bythe applicable provision of law or regulation", [], (.fact "be filed with the Secretarywithin the time prescribed bythe applicable provision of law or regulation"), .review, 308868⟩,
  -- (b) Form and Content. The objection shall state clearly and concisely the facts which are grounds for the proceeding, the relief sought, and any additional information required by applicable statutes and regulations.
  ⟨.duty, "Form and Content. The objection", .yes, .no, "state clearly and concisely the facts which are grounds for the proceeding, the relief sought, and any additional information required by applicable statutes and regulations", [], (.fact "state clearly and concisely the facts which are grounds for the proceeding, the relief sought, and any additional information required by applicable statutes and regulations"), .review, 308869⟩,
  -- It shall contain in detail each ground of objection.
  ⟨.duty, "It", .yes, .no, "contain in detail each ground of objection", [], (.fact "contain in detail each ground of objection"), .review, 308870⟩,
  -- The Commission may provide forms to be used for objections.
  ⟨.permission, "The Commission", .yes, .no, "provide forms to be used for objections", [], (.fact "provide forms to be used for objections"), .draft, 308871⟩,
  -- (c) Answer. At any time before the hearing, the respondent shall file an answer to the objection.
  ⟨.duty, "Answer. At any time before the hearing, the respondent", .yes, .no, "file an answer to the objection", [], (.fact "file an answer to the objection"), .review, 308872⟩,
  -- 1. The answer shall contain full, direct and specific answers to each claim set forth in the objection admitting, denying, or explaining material facts.
  ⟨.duty, "1. The answer", .yes, .no, "contain full, direct and specific answers to each claim set forth in the objection admitting, denying, or explaining material facts", [], (.fact "contain full, direct and specific answers to each claim set forth in the objection admitting, denying, or explaining material facts"), .review, 308873⟩,
  -- 2. If there is insufficient knowledge to answer with specificity, it shall so be stated and, thus, shall be treated as a general denial.
  ⟨.duty, "2. it", (.fact "If there is insufficient knowledge to answer with specificity"), .no, "so be stated and, thus, shall be treated as a general denial", [], (.fact "so be stated and, thus, shall be treated as a general denial"), .review, 308874⟩,
  -- 3. The answer shall contain all affirmative defenses which are relied upon and may cite the statute(s) and/or regulation(s) which form the basis of each defense.
  ⟨.duty, "3. The answer", (.fact "upon and may cite the statute(s) and/or regulation(s) which form the basis of each defense"), .no, "contain all affirmative defenses which are relied", [], (.fact "contain all affirmative defenses which are relied"), .review, 308875⟩,
  -- 4. All allegations contained in the objection which are not specifically denied in the answer shall be deemed admitted.
  ⟨.construction, "4. All allegations contained in the objection", (.fact "which are not specifically denied in the answer"), .no, "shall be deemed admitted", [], (.fact "shall be deemed admitted"), .review, 308876⟩,
  -- 5. All new matters contained in the answer shall be treated as if denied by the objector.
  ⟨.duty, "5. All new matters contained in the answer", (.fact "if denied by the objector"), .no, "be treated as", [], (.fact "be treated as"), .review, 308877⟩,
  -- (d) Amendments and Withdrawal of Pleadings.
  ⟨.statement, "", .yes, .no, "(d) Amendments and Withdrawal of Pleadings.", [], (.fact "(d) Amendments and Withdrawal of Pleadings."), .nonoperative, 308878⟩,
  -- The Commission or presiding officer upon his own initiative or upon the motion of any party may, in his discretion, order any party to file an answer or other pleading, or to reply to any pleading and further permit either party to amend its pleadings upon conditions just to all parties.
  ⟨.permission, "The Commission or presiding officer", (.both (.either (.fact "upon his own initiative") (.fact "upon the motion of any party")) (.fact "upon conditions just to all parties")), .no, "in his discretion, order any party to file an answer or other pleading, or to reply to any pleading and further permit either party to amend its pleadings", [], (.fact "in his discretion, order any party to file an answer or other pleading, or to reply to any pleading and further permit either party to amend its pleadings"), .review, 308879⟩,
  -- (2) Motions. (a) General Requirements.
  ⟨.statement, "", .yes, .no, "(2) Motions. (a) General Requirements.", [], (.fact "(2) Motions. (a) General Requirements."), .nonoperative, 308880⟩,
  -- 1. Presentations/Objection to Motion. a.
  ⟨.statement, "", .yes, .no, "1. Presentations/Objection to Motion. a.", [], (.fact "1. Presentations/Objection to Motion. a."), .nonoperative, 308881⟩,
  -- A party may request of the Commission or presiding officer an order or action not inconsistent with law or 950 CMR 59.00.
  ⟨.permission, "A party", .yes, .no, "request of the Commission or presiding officer an order or action not inconsistent with law or 950 CMR 59.00", [], (.fact "request of the Commission or presiding officer an order or action not inconsistent with law or 950 CMR 59.00"), .review, 308882⟩,
  -- Such a request shall be called a motion. b.
  ⟨.duty, "Such a request", .yes, .no, "be called a motion. b", [], (.fact "be called a motion. b"), .review, 308883⟩,
  -- Motions may be made in writing at any time after the commencement of an adjudicatory proceeding, or they may be made orally during a hearing. c. Each motion shall set forth the grounds for the desired order or action and state whether a hearing is desired. d.
  ⟨.permission, "Motions", .yes, .no, "be made in writing at any time after the commencement of an adjudicatory proceeding, or they may be made orally during a hearing. c. Each motion shall set forth the grounds for the desired order or action and state whether a hearing is desired. d", [], (.fact "be made in writing at any time after the commencement of an adjudicatory proceeding, or they may be made orally during a hearing. c. Each motion shall set forth the grounds for the desired order or action and state whether a hearing is desired. d"), .review, 308884⟩,
  -- After a written motion is filed with the Commission or presiding officer, any party may file written objections to the allowance of the motion and shall, if desired, request a hearing within the time as determined by the Commission.
  ⟨.permission, "any party", (.both (.fact "After a written motion is filed with the Commission or presiding officer") (.fact "if desired, request a hearing within the time as determined by the Commission")), .no, "file written objections to the allowance of the motion and shall", [], (.fact "file written objections to the allowance of the motion and shall"), .review, 308885⟩,
  -- 2. Action on Motions. a. The Commission shall hear the motion at the same time as the hearing on the merits, or at another time to be specified by the commission. b.
  ⟨.duty, "2. Action on Motions. a. The Commission", .yes, .no, "hear the motion at the same time as the hearing on the merits, or at another time to be specified by the commission. b", [], (.fact "hear the motion at the same time as the hearing on the merits, or at another time to be specified by the commission. b"), .review, 308886⟩,
  -- The Commission may grant requests for continuances for good cause shown or may in the event of unexcused absence of a party permit the hearing to proceed, and the unexcused party’s motion or objections will be regarded as submitted. c. The Commission may rule on a motion without holding a hearing if delay would seriously injure a party, or if the motion involves a matter as to which the presentation or testimony or oral argument would not advance the Commission’s understanding of the issues involved or if disposition without a hearing would best serve the public interest. d.
  ⟨.permission, "The Commission", (.either (.fact "if delay would seriously injure a party,") (.either (.fact "if the motion involves a matter as to which the presentation or testimony or oral argument would not advance the Commission’s understanding of the issues involved") (.fact "if disposition without a hearing would best serve the public interest. d"))), .no, "grant requests for continuances for good cause shown or may in the event of unexcused absence of a party permit the hearing to proceed, and the unexcused party’s motion or objections will be regarded as submitted. c. The Commission may rule on a motion without holding a hearing", [], (.fact "grant requests for continuances for good cause shown or may in the event of unexcused absence of a party permit the hearing to proceed, and the unexcused party’s motion or objections will be regarded as submitted. c. The Commission may rule on a motion without holding a hearing"), .review, 308887⟩,
  -- The Commission may act on a motion when all parties have responded thereto, or the deadline for response has passed, whichever comes first.
  ⟨.permission, "The Commission", (.fact "when all parties have responded thereto, or the deadline for response has passed, whichever comes first"), .no, "act on a motion", [], (.fact "act on a motion"), .review, 308888⟩
]
def art17509p1 : Array Rule := #[
  -- If the Commission acts on the motion before then, such ruling may be subject to modification or rescission should there be timely filed objections to the motion.
  ⟨.permission, "such ruling", (.both (.fact "If the Commission acts on the motion before then") (.fact "subject to modification or rescission should there be timely filed objections to the motion")), .no, "be", [], (.fact "be"), .review, 308889⟩,
  -- 3. Factual Basis. The parties may offer at a hearing on the motions only such evidence as is relevant to the particular motion.
  ⟨.permission, "3. Factual Basis. The parties", .yes, .no, "offer at a hearing on the motions only such evidence as is relevant to the particular motion", [], (.fact "offer at a hearing on the motions only such evidence as is relevant to the particular motion"), .review, 308890⟩,
  -- This evidence may consist of facts which are presented orally by sworn testimony, supported by allowable affidavits, or which appear in records, files, depositions, or answers to interrogatories.
  ⟨.permission, "This evidence", .yes, .no, "consist of facts which are presented orally by sworn testimony, supported by allowable affidavits, or which appear in records, files, depositions, or answers to interrogatories", [], (.fact "consist of facts which are presented orally by sworn testimony, supported by allowable affidavits, or which appear in records, files, depositions, or answers to interrogatories"), .review, 308891⟩,
  -- (b) Motion for More Definite Statement.
  ⟨.statement, "", .yes, .no, "(b) Motion for More Definite Statement.", [], (.fact "(b) Motion for More Definite Statement."), .nonoperative, 308892⟩,
  -- If a pleading to which a responsive pleading is required is so vague or ambiguous that a party cannot reasonably frame a responsive pleading, the responding party may within the time permitted for such responsive pleading, move for a more definite statement before filing its responsive pleading.
  ⟨.ban, "", (.fact "If a pleading to which a responsive pleading is required is so vague or ambiguous that a party"), .no, "reasonably frame a responsive pleading, the responding party may within the time permitted for such responsive pleading, move for a more definite statement before filing its responsive pleading", [], (.fact "reasonably frame a responsive pleading, the responding party may within the time permitted for such responsive pleading, move for a more definite statement before filing its responsive pleading"), .review, 308893⟩,
  -- The motion shall set forth the defects complained of and the details desired.
  ⟨.duty, "The motion", .yes, .no, "set forth the defects complained of and the details desired", [], (.fact "set forth the defects complained of and the details desired"), .review, 308894⟩,
  -- If the motion is granted, the more definite statement shall be filed within such time as may be ordered.
  ⟨.duty, "the more definite statement", (.fact "If the motion is granted"), .no, "be filed within such time as may be ordered", [], (.fact "be filed within such time as may be ordered"), .review, 308895⟩,
  -- If the more definite statement is not filed within the prescribed deadline, the Commission or presiding officer may either dismiss the adjudicatory proceeding, grant the relief sought, or make such other just orders as may be deemed appropriate.
  ⟨.permission, "the Commission or presiding officer", (.fact "If the more definite statement is not filed within the prescribed deadline"), .no, "either dismiss the adjudicatory proceeding, grant the relief sought, or make such other just orders as may be deemed appropriate", [], (.fact "either dismiss the adjudicatory proceeding, grant the relief sought, or make such other just orders as may be deemed appropriate"), .review, 308896⟩,
  -- (c) Motion to Strike. A party may move to strike, or the Commission on its own motion may strike from any pleading any insufficient allegation or defense or any redundant, immaterial, impertinent or scandalous matter.
  ⟨.permission, "Motion to Strike. A party", .yes, .no, "move to strike, or the Commission on its own motion may strike from any pleading any insufficient allegation or defense or any redundant, immaterial, impertinent or scandalous matter", [], (.fact "move to strike, or the Commission on its own motion may strike from any pleading any insufficient allegation or defense or any redundant, immaterial, impertinent or scandalous matter"), .review, 308897⟩,
  -- (d) Motion to Dismiss. 1. General Grounds.
  ⟨.statement, "", .yes, .no, "(d) Motion to Dismiss. 1. General Grounds.", [], (.fact "(d) Motion to Dismiss. 1. General Grounds."), .nonoperative, 308898⟩,
  -- Any party may move to dismiss for failure of the other party to prosecute or to comply with 950 CMR 59.00 or any order of the Commission or presiding officer. a.
  ⟨.permission, "Any party", .yes, .no, "move to dismiss for failure of the other party to prosecute or to comply with 950 CMR 59.00 or any order of the Commission or presiding officer. a", [], (.fact "move to dismiss for failure of the other party to prosecute or to comply with 950 CMR 59.00 or any order of the Commission or presiding officer. a"), .review, 308899⟩,
  -- Upon completion by the initiating party of the presentation of evidence, the responding party may move to dismiss on the grounds that, upon the facts and/or the law, the initiating party has not sustained its case. b.
  ⟨.permission, "the responding party", (.both (.fact "Upon completion by the initiating party of the presentation of evidence") (.fact "upon the facts and/or the law, the initiating party has not sustained its case. b")), .no, "move to dismiss on the grounds that", [], (.fact "move to dismiss on the grounds that"), .review, 308900⟩,
  -- The Commission may act upon the motion then, or may wait until the close of all the evidence.
  ⟨.permission, "The Commission", (.fact "upon the motion then, or may wait until the close of all the evidence"), .no, "act", [], (.fact "act"), .review, 308901⟩,
  -- The granting of such motion shall be considered a decision and a written decision shall be made as provided 950 CMR 59.00.
  ⟨.construction, "The granting of such motion", .yes, .no, "be considered a decision and a written decision shall be made as provided 950 CMR 59.00", [], (.fact "be considered a decision and a written decision shall be made as provided 950 CMR 59.00"), .review, 308902⟩,
  -- 2. Failure to Prosecute. When the record discloses the failure of the objector to file documents required by applicable law and 950 CMR 59.00, respond to notices or correspondence, comply with orders, or otherwise indicates an intention not to continue with the prosecution of an appeal, the Commission may issue an order requiring that the objector show cause why the objection should not be dismissed for lack of prosecution.
  ⟨.permission, "2. Failure to Prosecute. respond to notices or correspondence, comply with orders, or otherwise indicates an intention not to continue with the prosecution of an appeal, the Commission", (.fact "When the record discloses the failure of the objector to file documents required by applicable law and 950 CMR 59.00"), .no, "issue an order requiring that the objector show cause why the objection should not be dismissed for lack of prosecution", [], (.fact "issue an order requiring that the objector show cause why the objection should not be dismissed for lack of prosecution"), .review, 308903⟩,
  -- If the objector fails to show such cause, the appeal may be dismissed with prejudice.
  ⟨.permission, "the appeal", (.fact "If the objector fails to show such cause"), .no, "be dismissed with prejudice", [], (.fact "be dismissed with prejudice"), .review, 308904⟩,
  -- (e) Motion for Decision on the Pleadings.
  ⟨.statement, "", .yes, .no, "(e) Motion for Decision on the Pleadings.", [], (.fact "(e) Motion for Decision on the Pleadings."), .nonoperative, 308905⟩,
  -- After the pleadings are closed, and with such time as not to delay the proceedings, and party may move for judgment on the pleadings.
  ⟨.permission, "and with such time as not to delay the proceedings, and party", (.fact "After the pleadings are closed"), .no, "move for judgment on the pleadings", [], (.fact "move for judgment on the pleadings"), .review, 308906⟩,
  -- If matters outside the pleadings are presented, the motion shall be treated as one for summary decision.
  ⟨.duty, "the motion", (.fact "If matters outside the pleadings are presented"), .no, "be treated as one for summary decision", [], (.fact "be treated as one for summary decision"), .review, 308907⟩,
  -- (f) Motion for Summary Decision. Any party may, with or without supporting affidavits, move for summary decision in his favor, as to all or part of a matter.
  ⟨.permission, "Motion for Summary Decision. Any party", .yes, .no, "with or without supporting affidavits, move for summary decision in his favor, as to all or part of a matter", [], (.fact "with or without supporting affidavits, move for summary decision in his favor, as to all or part of a matter"), .review, 308908⟩,
  -- If the motion is granted as to part of the matter and further proceedings are necessary to decide the remaining issues, a hearing shall so be held.
  ⟨.duty, "a hearing", (.fact "If the motion is granted as to part of the matter and further proceedings are necessary to decide the remaining issues"), .no, "so be held", [], (.fact "so be held"), .review, 308909⟩,
  -- (g) Substitution of Parties. The Commission or presiding office may, on motion, at any time in the course of an adjudicatory proceeding, permit such substitution of parties as justice or convenience may require.
  ⟨.permission, "Substitution of Parties. The Commission or presiding office", .yes, .no, "on motion, at any time in the course of an adjudicatory proceeding, permit such substitution of parties as justice or convenience may require", [], (.fact "on motion, at any time in the course of an adjudicatory proceeding, permit such substitution of parties as justice or convenience may require"), .review, 308910⟩,
  -- (h) Consolidation of Proceedings. In such cases where there are multiple adjudicatory proceedings and where these adjudicatory proceedings involve common issues, a party shall notify the Commission of this fact, stating with particularity the common issues, and the presiding officer or Commission may in its discretion consolidate the proceedings.
  ⟨.duty, "Consolidation of Proceedings. In such cases a party", (.both (.fact "where there are multiple adjudicatory proceedings") (.fact "where these adjudicatory proceedings involve common issues")), .no, "notify the Commission of this fact, stating with particularity the common issues, and the presiding officer or Commission may in its discretion consolidate the proceedings", [], (.fact "notify the Commission of this fact, stating with particularity the common issues, and the presiding officer or Commission may in its discretion consolidate the proceedings"), .review, 308911⟩
]
def art17509 : Article := ⟨17509,"950 CMR 59.03",(art17509p0 ++ art17509p1)⟩

-- Check artificial fact patterns against the actual declarations above.
#eval Bench.checkAll #[art17475, art17476, art17477, art17478, art17479, art17480, art17481, art17482, art17483, art17484, art17485, art17486, art17487, art17488, art17489, art17490, art17491, art17492, art17493, art17494, art17495, art17496, art17497, art17498, art17499, art17500, art17501, art17502, art17503, art17504, art17505, art17506, art17507, art17508, art17509]
